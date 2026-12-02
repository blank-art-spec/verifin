package top.talyra42.verifin

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.AtomicFile
import java.io.File
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/** 老虎只读授权及快照的设备密库，密钥由 Android Keystore 管理，密文不进入系统备份。 */
internal object TigerAccountVault {
    private const val alias = "verifin.tiger.account.v1"

    /** 使用应用私有且明确排除备份的目录；AtomicFile 可恢复中断的文件替换。 */
    private fun file(context: Context) = AtomicFile(File(context.noBackupFilesDir, "tiger-accounts.v1"))

    /** 获取不可导出的 AES 密钥；只有首次保存才生成，读取失败不可用新密钥掩盖。 */
    private fun key(create: Boolean): SecretKey {
        val store = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        (store.getKey(alias, null) as? SecretKey)?.let { return it }
        check(create)
        return KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore").apply {
            init(KeyGenParameterSpec.Builder(alias, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).build())
        }.generateKey()
    }

    /** 从 context 对应应用的密库读取；首次使用返回空，认证标签不匹配则向上报告错误。 */
    @Synchronized fun read(context: Context): String? {
        val target = file(context)
        val bytes = try { target.readFully() } catch (error: java.io.FileNotFoundException) {
            if (target.baseFile.exists() || File(target.baseFile.path + ".bak").exists()) throw error
            return null
        }
        require(bytes.size >= 28)
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.DECRYPT_MODE, key(false), GCMParameterSpec(128, bytes.copyOfRange(0, 12)))
        return String(cipher.doFinal(bytes, 12, bytes.size - 12), Charsets.UTF_8)
    }

    /** 账目重置时清除 context 对应的密文和密钥。中断后重复执行仍可安全完成。 */
    @Synchronized fun clear(context: Context) {
        val target = file(context)
        target.delete()
        val store = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        if (store.containsAlias(alias)) store.deleteEntry(alias)
        check(!target.baseFile.exists())
    }

    /** 每次以全新随机 IV 加密 value 并原子替换；写入失败时恢复上次成功文件。 */
    @Synchronized fun write(context: Context, value: String) {
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, key(true))
        val encrypted = cipher.doFinal(value.toByteArray(Charsets.UTF_8))
        check(cipher.iv.size == 12)
        val target = file(context)
        val out = target.startWrite()
        try {
            out.write(cipher.iv)
            out.write(encrypted)
            target.finishWrite(out)
        } catch (error: Exception) {
            target.failWrite(out)
            throw error
        }
    }
}
