package edelweiss.funds.nav.history.web.util;

import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.util.Validator;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.Map;

import in.edelweiss.common.contants.EdelweissAPIConstants;
import in.edelweiss.common.contants.ParameterConstants;
import in.edelweiss.common.util.ConfigurationUtil;
import in.edelweiss.common.util.EdelweissAPIUtil;
import in.edelweiss.system.configurations.ApiKeyConfiguration;
import in.edelweiss.system.configurations.ApiURLConfiguration;
import in.edelweiss.system.configurations.OAuthCredentialsConfiguration;

public class FundsNavHistoryUtil {

	// Method for fetching the data form the fundsNavHistory API.
	public static Map<String, Object> getFundsNavHistoryData(String startDate, String endDate, String fundId) {
		Map<String, Object> responseMap = new HashMap<>();
		try {
			Map<String, String> params = new HashMap<>();
			ApiKeyConfiguration apiKeyConfiguration = ConfigurationUtil.getApiKeyConfiguration();
			String xApiKey = apiKeyConfiguration.getXApiKeyForFundsNavHistory();
			String accessToken = FundsNavHistoryUtil.getFundsNavHistroyOAuthToken();
			ApiURLConfiguration apiURLConfiguration =  ConfigurationUtil.getApiURLConfiguration();
			String endpointURL =  apiURLConfiguration.getFundsNavHistoryURL();
			// get the endpointURL of FundsNavHistory API.
			if (Validator.isNotNull(endpointURL)) {
				params.put("startDate", startDate);
				params.put("endDate", endDate);
				params.put("fundId", fundId);
				responseMap = EdelweissAPIUtil.callGetAPI(endpointURL, EdelweissAPIConstants.APPLICATION_JSON, true,
						accessToken, xApiKey, params);
			}
		} catch (Exception exception) {
			_log.error("Error while calling Funds Nav History API : " + exception.getMessage());
			if (_log.isDebugEnabled()) {
				_log.error(ParameterConstants.EXCEPTION, exception);
			}
		}
		_log.info("Funds Nav History response::::" + responseMap);
		return responseMap;
	}

	/**
	 * This method is used to call the Token API and get the Access Token for funds
	 * nav history.
	 **/
	public static String getFundsNavHistroyOAuthToken() {
		try {
			ApiURLConfiguration apiURLConfiguration = ConfigurationUtil.getApiURLConfiguration();
			OAuthCredentialsConfiguration oAuthCredentialsConfiguration = ConfigurationUtil
					.getOAuthCredentialsConfiguration();
			String endpointURL = apiURLConfiguration.getFundsNavHistoryOAuthURL();
			String authorizationToken = StringPool.BLANK;
			String username = StringPool.BLANK;
			String password = StringPool.BLANK;

			username = oAuthCredentialsConfiguration.getFundsNavHistoryOAuthUsername();
			password = oAuthCredentialsConfiguration.getFundsNavHistoryOAuthPassword();
			
			if (Validator.isNotNull(username) && Validator.isNotNull(password)) {
				authorizationToken = EdelweissAPIUtil.getEncodedAuthorizationCredentials(username, password);
			}

			Map<String, Object> responseMap = EdelweissAPIUtil.callPostAPI(endpointURL,
					EdelweissAPIConstants.APPLICATION_X_WWW_FORM_URLENCODED_CHARSET_UTF_8, false, authorizationToken,
					StringPool.BLANK, StringPool.BLANK);

			if (Validator.isNotNull(responseMap)) {
				int status = (Integer) responseMap.get("status");
				if (status == 200) {
					JSONObject jsonObject = (JSONObject) responseMap.get("jsonObject");
					if (Validator.isNotNull(jsonObject)) {
						return jsonObject.get(EdelweissAPIConstants.ACCESS_TOKEN).toString();
					}
				}
			}
			return null;
		} catch (Exception exception) {
			_log.error("Error while calling OAuth API : " + exception.getMessage());
			if (_log.isDebugEnabled()) {
				_log.error(ParameterConstants.EXCEPTION, exception);
			}
		}
		return null;
	}

	public static String convertDateFormate(String dateOfBirth) {
		 // Define the input and output date formats
       DateTimeFormatter inputFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
       DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
       // Parse the input date
       LocalDate date = LocalDate.parse(dateOfBirth, inputFormatter);
       // Format the date to the desired output format
       String formattedDate = date.format(outputFormatter);
       // Print the formatted date
       _log.info("Formatted Date: " + formattedDate);
       return formattedDate;
	}
	
	
	private static final Log _log = LogFactoryUtil.getLog(FundsNavHistoryUtil.class);

}
