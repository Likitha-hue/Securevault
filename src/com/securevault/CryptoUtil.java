package com.securevault;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;
import java.util.Base64;

public class CryptoUtil {
    // existing random/static key used when user does NOT provide one
    private static SecretKey staticKey;

    static {
        try {
            staticKey = KeyGenerator.getInstance("DES").generateKey();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Helper: build a DES SecretKey from an 8-byte string (pad/truncate safely)
    private static SecretKey secretKeyFromString(String keyStr) throws Exception {
        if (keyStr == null) {
            throw new IllegalArgumentException("Key string is null");
        }
        byte[] keyBytes = new byte[8]; // DES requires 8 bytes
        byte[] inputBytes = keyStr.getBytes("UTF-8");
        // copy up to 8 bytes, pad with zeros if shorter
        int len = Math.min(inputBytes.length, 8);
        System.arraycopy(inputBytes, 0, keyBytes, 0, len);
        // If shorter than 8, remaining bytes stay 0 (padding)
        DESKeySpec keySpec = new DESKeySpec(keyBytes);
        SecretKeyFactory kf = SecretKeyFactory.getInstance("DES");
        return kf.generateSecret(keySpec);
    }

    // Existing behavior (no key provided) - keeps previous API
    public static String encrypt(String data) {
        try {
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(Cipher.ENCRYPT_MODE, staticKey);
            byte[] enc = cipher.doFinal(data.getBytes("UTF-8"));
            return Base64.getEncoder().encodeToString(enc);
        } catch (Exception e) {
            return "Encryption Error: " + e.getMessage();
        }
    }

    public static String decrypt(String data) {
        try {
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(Cipher.DECRYPT_MODE, staticKey);
            byte[] dec = cipher.doFinal(Base64.getDecoder().decode(data));
            return new String(dec, "UTF-8");
        } catch (Exception e) {
            return "Decryption Error: " + e.getMessage();
        }
    }

    // New API: use user-supplied key string (will be padded/truncated to 8 bytes)
    public static String encrypt(String data, String keyStr) {
        try {
            SecretKey key = secretKeyFromString(keyStr);
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(Cipher.ENCRYPT_MODE, key);
            byte[] enc = cipher.doFinal(data.getBytes("UTF-8"));
            return Base64.getEncoder().encodeToString(enc);
        } catch (Exception e) {
            return "Encryption Error: " + e.getMessage();
        }
    }

    public static String decrypt(String data, String keyStr) {
        try {
            SecretKey key = secretKeyFromString(keyStr);
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(Cipher.DECRYPT_MODE, key);
            byte[] dec = cipher.doFinal(Base64.getDecoder().decode(data));
            return new String(dec, "UTF-8");
        } catch (Exception e) {
            return "Decryption Error: " + e.getMessage();
        }
    }
}
