package edelweiss.funds.nav.history.web.resources;

import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.BaseMVCResourceCommand;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.util.Map;

import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

import edelweiss.funds.nav.history.web.constants.EdelweissFundsNavHistoryWebPortletKeys;
import edelweiss.funds.nav.history.web.constants.MVCCommandNames;
import edelweiss.funds.nav.history.web.util.FundsNavHistoryUtil;

@Component(immediate = true, property = {
		"javax.portlet.name=" + EdelweissFundsNavHistoryWebPortletKeys.EDELWEISSFUNDSNAVHISTORYWEB, "mvc.command.name="
				+ MVCCommandNames.SUBMIT_FUNDS_NAV_HISTORY_MVC_RESOURCE_COMMAND }, service = MVCResourceCommand.class)
public class FundsNavHistoryMVCResourceCommand extends BaseMVCResourceCommand {

	private Log logger = LogFactoryUtil.getLog(this.getClass());

	@Override
	protected void doServeResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws Exception {
		// TODO Auto-generated method stub
		JSONObject response = JSONFactoryUtil.createJSONObject();
		JSONArray fundNavHistoryJSONArray = JSONFactoryUtil.createJSONArray();
		boolean status = false;
		String fundsNavHistoryStringResponse = StringPool.BLANK;
		try {
			// Fetching request parameters
			String fundNAVHistoryFromDate = ParamUtil.getString(resourceRequest, "fundNAVHistoryFromDate");
			String fundNAVHistoryToDate = ParamUtil.getString(resourceRequest, "fundNAVHistoryToDate");
			String fundNAVHistoryFund = ParamUtil.getString(resourceRequest, "fundNAVHistoryFund");
			
			logger.info("fundNAVHistoryFromDate:::::::: " + fundNAVHistoryFromDate);
			logger.info("fundNAVHistoryToDate:::::::::: " + fundNAVHistoryToDate);
			logger.info("fundNAVHistoryFund:::::::::::: " + fundNAVHistoryFund);
			// Formatting dates
			String formattedFundNAVHistoryFromDate = FundsNavHistoryUtil.convertDateFormate(fundNAVHistoryFromDate);
			String formattedFundNAVHistoryToDate = FundsNavHistoryUtil.convertDateFormate(fundNAVHistoryToDate);

			logger.info("formattedFundNAVHistoryFromDate: {}" + formattedFundNAVHistoryFromDate);
			logger.info("formattedFundNAVHistoryToDate: {}" + formattedFundNAVHistoryToDate);

			// Convert formatted dates to LocalDate for comparison
			LocalDate fromDate = LocalDate.parse(formattedFundNAVHistoryFromDate);
			LocalDate toDate = LocalDate.parse(formattedFundNAVHistoryToDate);

			// Condition 1: From date should not be greater than To date
			if (fromDate.isAfter(toDate)) {
				response.put("status", false);
				response.put("errorMessage", "Start Date should not be greater than end Date.");
				sendJsonResponse(resourceResponse, response);
				return;
			}
			// Fetching data from utility method
			Map<String, Object> fundsNavHistoryResponseMap = FundsNavHistoryUtil.getFundsNavHistoryData(
					formattedFundNAVHistoryFromDate, formattedFundNAVHistoryToDate, fundNAVHistoryFund);
			logger.info("fundsNavHistoryResponse: {}" + fundsNavHistoryResponseMap);
			// Check if map contains data
			if (fundsNavHistoryResponseMap != null && !fundsNavHistoryResponseMap.isEmpty()) {
				status = true;
				logger.info("Funds NAV history has values");
				fundsNavHistoryStringResponse = fundsNavHistoryResponseMap.get("content").toString()
						.replaceAll("\\s{2,}", "").trim();
				fundNavHistoryJSONArray = JSONFactoryUtil.createJSONArray(fundsNavHistoryStringResponse);
				response.put("fundNAVHistoryFromDate", formattedFundNAVHistoryFromDate);
				response.put("fundNAVHistoryToDate", formattedFundNAVHistoryToDate);
				response.put("fundNAVHistoryFund", fundNAVHistoryFund);
				// Setting response data
				response.put("status", status);
				response.put("responseData", fundNavHistoryJSONArray);
			}

		} catch (Exception e) {
			logger.error("Error processing Fund NAV History request: ", e);
			response.put("status", false);
			response.put("errorMessage", "An unexpected error occurred while processing the request.");
		}
		// Sending response
		sendJsonResponse(resourceResponse, response);
	}

//  Utility method to send JSON response	
	private void sendJsonResponse(ResourceResponse resourceResponse, JSONObject response) {
		try {
			resourceResponse.setContentType("application/json");
			PrintWriter writer = resourceResponse.getWriter();
			writer.write(response.toString());
			writer.flush();
		} catch (IOException e) {
			logger.error("Error writing response: ", e);
		}
	}
}
