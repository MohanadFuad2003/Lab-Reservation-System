package com.lab.common;

import java.security.GeneralSecurityException;
import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class PasswordHasher {

    public static String hash(String password) {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        String saltText = Base64.getEncoder().encodeToString(salt);
        return saltText + ":" + createHash(password, salt);
    }

    public static boolean verify(String password, String savedPassword) {
        if (password == null) {
            return false;
        }
        String[] parts = savedPassword.split(":");
        byte[] salt = Base64.getDecoder().decode(parts[0]);
        String savedHash = parts[1];
        return savedHash.equals(createHash(password, salt));
    }

    private static String createHash(String password, byte[] salt) {
        try {
            PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, 120000, 256);
            SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");
            byte[] hash = factory.generateSecret(spec).getEncoded();
            return Base64.getEncoder().encodeToString(hash);
        } catch (GeneralSecurityException e) {
            throw new RuntimeException("Cannot hash the password", e);
        }
    }
}
