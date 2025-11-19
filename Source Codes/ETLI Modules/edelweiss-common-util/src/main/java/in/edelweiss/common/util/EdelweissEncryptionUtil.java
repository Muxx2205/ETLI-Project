package in.edelweiss.common.util;

import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;


import java.util.Base64;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

import in.edelweiss.system.configurations.ApiKeyConfiguration;


public class EdelweissEncryptionUtil {

	private static final String ALGORITHM = "AES";
    private static final String TRANSFORMATION = "AES/ECB/PKCS5Padding"; // PKCS5 = PKCS7 equivalent
   // private static final String KEY = "12345678901234567890123456789012"; // 32-byte key
	
  
    public static String encryptApplicationNumber(String applicationNumber){
        ApiKeyConfiguration apiKeyConfiguration = ConfigurationUtil.getApiKeyConfiguration();
        String KEY = apiKeyConfiguration.getKeyForAES256Encryption();
		
		try {
			Cipher cipher = Cipher.getInstance(TRANSFORMATION);
			SecretKeySpec secretKey = new SecretKeySpec(KEY.getBytes(), ALGORITHM);
			cipher.init(Cipher.ENCRYPT_MODE, secretKey);
			byte[] encryptedBytes = cipher.doFinal(applicationNumber.getBytes());
			log.info(" encrypting application number " + applicationNumber);
			// Base64 encode
			String base64Encoded = Base64.getEncoder().encodeToString(encryptedBytes);  
			// URL Encode to make it fully safe for URLs
			return URLEncoder.encode(base64Encoded, StandardCharsets.UTF_8.toString());
		} catch (Exception e) {
			log.error(e.getMessage());
		}
		return new String("");
	}

	public static String decryptApplicationNumber(String encryptedApplicationNumber) {
		ApiKeyConfiguration apiKeyConfiguration = ConfigurationUtil.getApiKeyConfiguration();
        String KEY = apiKeyConfiguration.getKeyForAES256Encryption();
        try {
        	Cipher cipher = Cipher.getInstance(TRANSFORMATION);
    		SecretKeySpec secretKey = new SecretKeySpec(KEY.getBytes(), ALGORITHM);
    		cipher.init(Cipher.DECRYPT_MODE, secretKey);

    		log.info(" decrypting application number " + encryptedApplicationNumber);

    		// First, URL decode the input string
    		String base64Decoded = URLDecoder.decode(encryptedApplicationNumber, StandardCharsets.UTF_8.toString());

    		// Decode Base64
    		byte[] decryptedBytes = cipher.doFinal(Base64.getDecoder().decode(base64Decoded));
    		
    		return new String(decryptedBytes);
		} catch (Exception e) {
			log.error(e.getMessage());
		}
		return new String("");
	}

      
	private static Log log = LogFactoryUtil.getLog(EdelweissEncryptionUtil.class);
}
