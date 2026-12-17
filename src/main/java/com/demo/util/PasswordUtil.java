package com.demo.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * Hashes passwords with SHA-256 so stored credentials match MySQL SHA2(..., 256).
 */
public final class PasswordUtil {

	private PasswordUtil() {
	}

	public static String sha256(String plainText) {
		if (plainText == null) {
			return "";
		}
		try {
			MessageDigest digest = MessageDigest.getInstance("SHA-256");
			byte[] hash = digest.digest(plainText.getBytes(StandardCharsets.UTF_8));
			StringBuilder hex = new StringBuilder(hash.length * 2);
			for (byte b : hash) {
				String part = Integer.toHexString(0xff & b);
				if (part.length() == 1) {
					hex.append('0');
				}
				hex.append(part);
			}
			return hex.toString();
		} catch (NoSuchAlgorithmException e) {
			throw new IllegalStateException("SHA-256 algorithm unavailable", e);
		}
	}
}
