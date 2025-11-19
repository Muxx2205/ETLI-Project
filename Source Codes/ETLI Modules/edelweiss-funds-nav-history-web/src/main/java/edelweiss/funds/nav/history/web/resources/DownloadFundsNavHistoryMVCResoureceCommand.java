package edelweiss.funds.nav.history.web.resources;

import com.liferay.petra.string.CharPool;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.PortletResponseUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.BaseMVCResourceCommand;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ContentTypes;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.StringBundler;
import com.liferay.portal.kernel.util.StringUtil;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.atomic.AtomicInteger;

import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

import edelweiss.funds.nav.history.web.constants.EdelweissFundsNavHistoryWebPortletKeys;
import edelweiss.funds.nav.history.web.constants.MVCCommandNames;
import edelweiss.funds.nav.history.web.model.FundsNavHistoryResponseData;
import edelweiss.funds.nav.history.web.util.FundsNavHistoryUtil;

@Component(immediate = true, property = {
		"javax.portlet.name=" + EdelweissFundsNavHistoryWebPortletKeys.EDELWEISSFUNDSNAVHISTORYWEB, "mvc.command.name="
				+ MVCCommandNames.DOWNLOAD_FUNDS_NAV_HISTORY_REPORT_MVC_RESOURCE_COMMAND }, service = MVCResourceCommand.class)
public class DownloadFundsNavHistoryMVCResoureceCommand extends BaseMVCResourceCommand {

	private static Log log = LogFactoryUtil.getLog(DownloadFundsNavHistoryMVCResoureceCommand.class);
	public static String[] columnNames = { "S.No.", "FUND NAME", "FUND VALUE", "EFFECTIVE DATE", "LATEST NAV DATE","SFIN ID"};
	public static final String COMMA = ",";
	public static final String DD_MM_YYYY = "dd/MM/yyyy";

	@Override
	protected void doServeResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws Exception {
		// TODO Auto-generated method stub
		 SimpleDateFormat dateFormat = new SimpleDateFormat("M_d_yyyy h_mm_ss a");
	     // Set the timezone to ensure correctness
	     dateFormat.setTimeZone(TimeZone.getTimeZone("Asia/Kolkata")); // Change as per your timezone
	     String fileName = "FundNAVHistory_" + dateFormat.format(new Date()) + ".csv";		
         log.info("File Name ----"+fileName);
		String url = ParamUtil.getString(resourceRequest, "export");
		String navFundStartDate = ParamUtil.getString(resourceRequest, "navFundStartDate");
		String navFundEndDate = ParamUtil.getString(resourceRequest, "navFundEndDate");
		String fundNAVHistoryFund = ParamUtil.getString(resourceRequest, "fundNAVHistoryFund");
		log.info("navFundStartDate::::::"+navFundStartDate+"navFundEndDate::::::"+navFundEndDate+"fundNAVHistoryFund::::::"+fundNAVHistoryFund);
		
		try {
			if (url.equals("exportCSVFile")) {
				StringBundler sb = new StringBundler();
				for (String columnName : columnNames) {
					sb.append(getCSVFormattedValue(String.valueOf(columnName)));
					sb.append(COMMA);
				}
				sb.setIndex(sb.index() - 1);
				sb.append(CharPool.NEW_LINE);
				
				Map<String, Object> fundsNavHistoryResponseMap = FundsNavHistoryUtil
						.getFundsNavHistoryData(navFundStartDate, navFundEndDate, fundNAVHistoryFund);
				log.info("Fund NAV History data in DownloadFundsNav Resource Commnand" + fundsNavHistoryResponseMap);
				
				 if (fundsNavHistoryResponseMap != null && !fundsNavHistoryResponseMap.isEmpty()) {
		                log.info("Funds NAV history has values");
		               	String fundsNavHistoryStringResponse = fundsNavHistoryResponseMap.get("content").toString()
								.replaceAll("\\s{2,}", "").trim();
		              JSONArray fundsNavHistoryJSONArray = JSONFactoryUtil.createJSONArray(fundsNavHistoryStringResponse);
						List<FundsNavHistoryResponseData> fundsNavHistoryResponseDataList = convertJSONArrayToFundNavHistoryList(fundsNavHistoryJSONArray);
						log.info("fundsNAvHistoryResponseDataList>>>>>---------->" + fundsNavHistoryResponseDataList);
						AtomicInteger counter = new AtomicInteger(1); // Initialize the counter

						fundsNavHistoryResponseDataList.forEach(fundsNavHistory -> {

							sb.append(getCSVFormattedValue(String.valueOf(counter.getAndIncrement()))); // Add Sr no.
							sb.append(COMMA);

							sb.append(getCSVFormattedValue(fundsNavHistory.getFundName())); // Add Fund Name
							sb.append(COMMA);

							sb.append(getCSVFormattedValue(String.valueOf(fundsNavHistory.getFundValue()))); // Add Fund Value
							sb.append(COMMA);

							sb.append(getCSVFormattedValue(fundsNavHistory.getEffectiveDate())); // Add  Effective Date																					
							sb.append(COMMA);

							sb.append(getCSVFormattedValue(fundsNavHistory.getLatestNavDate())); // Add Latest Nav Date																					
							sb.append(COMMA);

							sb.append(getCSVFormattedValue(fundsNavHistory.getSfinId())); // Add SFIN Id
							sb.append(COMMA);

							sb.setIndex(sb.index() - 1);
							sb.append(CharPool.NEW_LINE);
						});
						byte[] bytes = sb.toString().getBytes();
						String contentType = ContentTypes.APPLICATION_TEXT;
						PortletResponseUtil.sendFile(resourceRequest, resourceResponse, fileName, bytes, contentType);
						log.info("File sendFile function executed.");
					}
			}
		} 
		catch (Exception e) {
			log.error("Exception While export CSV file : " + e.getMessage());
		}
		}

	private String getCSVFormattedValue(String value) {
		StringBundler sb = new StringBundler(3);
		sb.append(CharPool.QUOTE);
		sb.append(StringUtil.replace(value, CharPool.QUOTE, StringPool.DOUBLE_QUOTE));
		sb.append(CharPool.QUOTE);
		return sb.toString();
	}

	private List<FundsNavHistoryResponseData> convertJSONArrayToFundNavHistoryList(JSONArray jsonArray) {
		 List<FundsNavHistoryResponseData> funNavHistorylist = new ArrayList<>();
	        for (int i = 0; i < jsonArray.length(); i++) {
	            JSONObject jsonObject = jsonArray.getJSONObject(i);
	            FundsNavHistoryResponseData fundsNavHistoryResponsedata = new FundsNavHistoryResponseData();
	            fundsNavHistoryResponsedata.setFundName(jsonObject.getString("fundName"));
	            fundsNavHistoryResponsedata.setFundValue(jsonObject.getDouble("fundValue"));
	            fundsNavHistoryResponsedata.setEffectiveDate(jsonObject.getString("effectiveDate"));
	            fundsNavHistoryResponsedata.setLatestNavDate(convertToCustomFormat(jsonObject.getString("latestNavDate"),"yyyy-MM-dd'T'HH:mm:ss.SSSSSS"));
	            fundsNavHistoryResponsedata.setSfinId(jsonObject.getString("sfinId"));
	            funNavHistorylist.add(fundsNavHistoryResponsedata);
	        }
	        return funNavHistorylist;
	}
	
	 private  String convertToCustomFormat(String inputDate, String inputFormat) {
	        try {
	            // Define input and output date formats
	            SimpleDateFormat inputDateFormat = new SimpleDateFormat(inputFormat, Locale.ENGLISH);
	            SimpleDateFormat outputDateFormat = new SimpleDateFormat("M/d/yyyy h:mm:ss a", Locale.ENGLISH);
	            // Parse the input date
	            Date date = inputDateFormat.parse(inputDate);
	            // Format and return the output date
	            return outputDateFormat.format(date);
	        } catch (ParseException e) {
	            e.printStackTrace();
	            return "Invalid Date Format";
	        }
	    }
    }