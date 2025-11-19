package edelweiss.funds.nav.history.web.model;

import com.fasterxml.jackson.annotation.JsonProperty;

public class FundsNavHistoryResponseData {

	@JsonProperty("fundName")
	private String fundName;
	
	@JsonProperty("fundValue")
	private double fundValue;
	
	@JsonProperty("effectiveDate")
	private String effectiveDate;
	
	@JsonProperty("latestNavDate")
	private String latestNavDate;
	
	@JsonProperty("sfinId")
	private String sfinId;

	public String getFundName() {
		return fundName;
	}

	public void setFundName(String fundName) {
		this.fundName = fundName;
	}

	public String getEffectiveDate() {
		return effectiveDate;
	}

	public void setEffectiveDate(String effectiveDate) {
		this.effectiveDate = effectiveDate;
	}

	public String getLatestNavDate() {
		return latestNavDate;
	}

	public void setLatestNavDate(String latestNavDate) {
		this.latestNavDate = latestNavDate;
	}

	public String getSfinId() {
		return sfinId;
	}

	public void setSfinId(String sfinId) {
		this.sfinId = sfinId;
	}

	public double getFundValue() {
		return fundValue;
	}

	public void setFundValue(double fundValue) {
		this.fundValue = fundValue;
	}

	@Override
	public String toString() {
		return "FundsNavHistoryResponseData [fundName=" + fundName + ", fundValue=" + fundValue + ", effectiveDate="
				+ effectiveDate + ", latestNavDate=" + latestNavDate + ", sfinId=" + sfinId + "]";
	}	
}