package edelweiss.funds.nav.history.web.portlet;

import edelweiss.funds.nav.history.web.constants.EdelweissFundsNavHistoryWebPortletKeys;
import edelweiss.funds.nav.history.web.util.FundsNavHistoryUtil;
import in.edelweiss.common.util.EdelweissAPIUtil;

import com.liferay.portal.kernel.json.JSONException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCPortlet;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Map;
import java.util.TreeMap;

import javax.portlet.Portlet;
import javax.portlet.PortletException;
import javax.portlet.RenderRequest;
import javax.portlet.RenderResponse;

import org.osgi.service.component.annotations.Component;

/**
 * @author deepanshu.verma
 */
@Component(
	property = {
		"com.liferay.portlet.display-category=category.sample",
		"com.liferay.portlet.header-portlet-css=/css/main.css",
		"com.liferay.portlet.instanceable=true",
		"javax.portlet.display-name=EdelweissFundsNavHistoryWeb",
		"javax.portlet.init-param.template-path=/",
		"javax.portlet.init-param.view-template=/view.jsp",
		"javax.portlet.name=" + EdelweissFundsNavHistoryWebPortletKeys.EDELWEISSFUNDSNAVHISTORYWEB,
		"javax.portlet.resource-bundle=content.Language",
		"javax.portlet.security-role-ref=power-user,user"
	},
	service = Portlet.class
)
public class EdelweissFundsNavHistoryWebPortlet extends MVCPortlet {
	
	
	@Override
	public void render(RenderRequest renderRequest, RenderResponse renderResponse)
			throws IOException, PortletException {
		// TODO Auto-generated method stub
		ThemeDisplay themeDisplay = (ThemeDisplay) renderRequest.getAttribute(WebKeys.THEME_DISPLAY);
		
		TreeMap<String, String> fundsNavHistoryFunds = new TreeMap<>(EdelweissAPIUtil.getPickListKeyValues(themeDisplay.getCompanyId(), "fundsNavHistoryFund"));
		renderRequest.setAttribute("fundsNavHistoryFunds", fundsNavHistoryFunds);
	
		LocalDate currentDate = LocalDate.now();
		String navFundEndDate = currentDate.toString();
		LocalDate previousFifthDay = currentDate.minusDays(5);
	    String navFundStartDate = previousFifthDay.toString();
	    String fundNAVHistoryFund = "ALL";	
		
	    logger.info("navFundStartDate:::::::"+ navFundStartDate);
		logger.info("navFundEndDate:::::::"+ navFundEndDate);
		logger.info("fundNAVHistoryFund:::::::"+ fundNAVHistoryFund);
		renderRequest.setAttribute("navFundStartDate", navFundStartDate);
		renderRequest.setAttribute("navFundEndDate", navFundEndDate);
		renderRequest.setAttribute("fundNAVHistoryFund", fundNAVHistoryFund);
		
		Map<String, Object> fundsNavHistoryResponseMap = FundsNavHistoryUtil.getFundsNavHistoryData(navFundStartDate, navFundEndDate, fundNAVHistoryFund);
		logger.info("fundsNavHistoryResponse:::::::"+ fundsNavHistoryResponseMap);
		String fundsNavHistoryStringResponse =  fundsNavHistoryResponseMap.get("content").toString().replaceAll("\\s{2,}", "").trim();
		renderRequest.setAttribute("fundsNavHistoryStringResponse", fundsNavHistoryStringResponse);
		super.render(renderRequest, renderResponse);
	}
	private Log logger = LogFactoryUtil.getLog(this.getClass());
}