<%@page import="java.util.Date"%>
<%@page import="edelweiss.funds.nav.history.web.constants.MVCCommandNames"%>
<%@ include file="init.jsp"%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css">

<%
	Map<String, String> fundsNavHistoryFundValues = new TreeMap<String, String>();
	if (Validator.isNotNull(renderRequest.getAttribute("fundsNavHistoryFunds"))) {
		fundsNavHistoryFundValues = (TreeMap<String, String>) renderRequest
				.getAttribute("fundsNavHistoryFunds");
	}
	String fundsNavHistoryStringResponse = (String) renderRequest.getAttribute("fundsNavHistoryStringResponse");

	String navFundStartDate = (String) renderRequest.getAttribute("navFundStartDate");
	String navFundEndDate = (String) renderRequest.getAttribute("navFundEndDate");
	String fundNAVHistoryFund = (String) renderRequest.getAttribute("fundNAVHistoryFund");
%>
<portlet:resourceURL
	id="<%=MVCCommandNames.SUBMIT_FUNDS_NAV_HISTORY_MVC_RESOURCE_COMMAND%>"
	var="fundsNavHistoryURL">
</portlet:resourceURL>

<portlet:resourceURL var="exportFundsNavHistoryCSVURL"
	id="<%=MVCCommandNames.DOWNLOAD_FUNDS_NAV_HISTORY_REPORT_MVC_RESOURCE_COMMAND%>">
	<portlet:param name="export" value="exportCSVFile" />
</portlet:resourceURL>
<main class="page-wrapper our-fund-page">
<section class="banner1-wrapper term-insurance-wrapper">
	<div class="term-insurance">
		<div class="container">
			<div class="card banner1-text">
				<div class="card-body">
					<aui:form method="post" id="fundNAVHistory" name="fundNAVHistory"
						action="#">
						<div class="col-12">
							<div class="row">
								<div class="card-header-wrapper">
									<h4 class="heading h2 ft-semibold"><liferay-ui:message key="label-fund-nav-history" /></h4>
								</div>
							</div>
							<div class="row investment-form-view contact-us">
								<div class="col-md-5">
									<div class="row">
										<div class="col-md-6 formbox1">
											<div class="form-group mb-4">
												<aui:input type="text" class="form-control from-date"
													maxlength="10" placeholder="From Date (DD/MM/YYYY)"
													id="fundNAVHistoryFromDate" name="fundNAVHistoryFromDate"
													label="" value="" oninput="formatDate(this)">
													<aui:validator name="required"
														errorMessage="this-field-is-required" />
												</aui:input>
											</div>
										</div>
										<div class="col-md-6 formbox1">
											<div class="form-group mb-4">
												<aui:input type="text" class="form-control to-date"
													maxlength="10" placeholder="To Date (DD/MM/YYYY)"
													id="fundNAVHistoryToDate" name="fundNAVHistoryToDate"
													value="" label="" oninput="formatDate(this)">
													<aui:validator name="required"
														errorMessage="this-field-is-required" />
												</aui:input>
											</div>
										</div>
										<div class="col-md-12 formbox1">
											<div class="form-group custom-select-drop nav-select mb-4">
												<aui:select class="select-drop-cust form-control" label=""
													id="fundNAVHistoryFund" name="fundNAVHistoryFund">
													<%
														for (Map.Entry<String, String> entry : fundsNavHistoryFundValues.entrySet()) {
													%>
													<aui:option value="<%=entry.getKey().toUpperCase()%>"
														label="<%=entry.getValue()%>">
													</aui:option>
													<%
														}
													%>
												</aui:select>
												<aui:input type="hidden" id="fundNAVHistory_FundText"
													name="fundNAVHistory.FundText" value=""></aui:input>
												<span class="error error-text field-validation-valid"
													data-valmsg-for="fundNAVHistory.Fund"
													data-valmsg-replace="true"></span>
											</div>
										</div>
										<div class="col-md-6 formbox1">
											<div class="form-group mb-4">
												<div class="text-left">
													<div class="get-started-group">
														<aui:button type="button"
															cssClass="btn btn-primary btn-fund-nav" id="submitNow"
															onClick="submitFundNavHistoryForm()" value="Submit Now"></aui:button>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>

								<div class="col-md-7">
									<div class="rhs table-wrap col-md-16 col-sm-24">
										<div class="table-wrap nav-history-table">
											<table width="100%" border="0" cellspacing="0"
												cellpadding="0" id="fundTable" class="display">
												<thead>
													<tr style="background-color: #354b60; color: #fff;">
														<th style="padding: 10px; width: 94px;"><liferay-ui:message key="label-date" /></th>
														<th style="padding: 10px;"><liferay-ui:message key="label-fund-name-sfin-id" /></th>
														<th style="padding: 10px;"><liferay-ui:message key="label-nav" /></th>
													</tr>
												</thead>
												<tbody>
													<!-- Data will be loaded dynamically using jQuery -->
												</tbody>
											</table>
										</div>
									</div>
								</div>
							</div>
						</div>
					</aui:form>
					<%-- <aui:form method="post" id="exportFundNavHistory" name="exportFundNavHistory" action="#" > --%>
					<div class="action-wrapper d-flex justify-content-center">
						<div class="row">
							<aui:input name="navFundStartDate" id="navFundStartDate"
								type="hidden" value="<%=navFundStartDate%>" label=""></aui:input>
							<aui:input name="navFundEndDate" id="navFundEndDate"
								type="hidden" value="<%=navFundEndDate%>" label=""></aui:input>
							<aui:input name="fundNAVHistoryFund" id="fundNAVHistoryFund"
								type="hidden" value="<%=fundNAVHistoryFund%>" label=""></aui:input>
							<a type="button" id="downloadLink"
								class="btn btn-primary btn-fund-nav" href="#"><liferay-ui:message key="label-download-details" /></a>
						</div>
					</div>
					<%-- </aui:form> --%>
				</div>
			</div>
		</div>
	</div>
</section>


<div class="modal fade show" id="messageModal" tabindex="-1" role="dialog" aria-labelledby="fundNavTitle">
    <div class="modal-dialog modal-dialog-centered custom-modal-width" role="document">
        <div class="modal-content custom-modal-style">
            <div class="modal-body">
                <div class="wealth-form-box text-center w-100">
                  <button type="button" class="close custom-close-btn" data-dismiss="modal" aria-label="Close">
                   <img src="/documents/d/guest/close" alt="Close"> </button>
                    <div class="reset-image">
                        <a href="javascript:void(0)" class="content-center"> 
                            <img src="/documents/d/guest/ok-tick" alt="">
                        </a>
                    </div>
                    <h4 class="text-center mb-3 error-msg"><liferay-ui:message key="label-error" /></h4>
                    <p class="subtext" id="errorMessage"></p>
                </div>
            </div>
        </div>
    </div>
</div>
</main>
<style>
.custom-modal-width {
    max-width: 600px;
    width: 80%;
}
.custom-modal-style {
    border-radius: 25px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
    position: relative;
}
.custom-close-btn {
    position: absolute;
    right: 10px;
    top: 10px;
    background: none;
    border: none;
    cursor: pointer;
}
.btn.btn-primary.btn-fund-nav {
	background-color: #ff4c00;
	border-color: #ff4c00;
	cursor: pointer;
	font-family: 'Montserrat-SemiBold';
	font-size: 14px;
	letter-spacing: 0.6px;
	box-shadow: 1px 1px 13px 0 rgba(0, 0, 0, 0.13);
	padding: 12px 41px;
	border-radius: 20px;
	border: none;
	line-height: 14px;
	text-transform: uppercase;
	-webkit-border-radius: 20px
}
.card-header-wrapper{
margin-left: 15px;
}
.banner1-text{
    border-radius: 35px !important;
    box-shadow: 0 4px 20px 0 rgba(0, 0, 0, 0.15);
    border: solid 1px #ebebeb;
	margin: 70px 0 0 25px;
}

</style>
<script>
//create a function for creating the download link dynamically.
function createDownloadLink(){
	  var namespace = "<portlet:namespace/>";
	  var navFundStartDate = $('#'+ namespace +'navFundStartDate').val();  // Get the navFundStartDate value
      var navFundEndDate = $('#'+ namespace +'navFundEndDate').val();  // Get the navFundEndDate value
      var fundNAVHistoryFund = $('#'+ namespace +'fundNAVHistoryFund').val();  // Get the fundNAVHistoryFund value
      // Construct the URL dynamically
      var baseURL = "<%=exportFundsNavHistoryCSVURL%>";
      var updatedURL = baseURL + '&' + namespace + 'navFundStartDate=' + navFundStartDate + '&' + 
                       namespace + 'navFundEndDate=' + navFundEndDate + '&' + 
                       namespace + 'fundNAVHistoryFund=' + fundNAVHistoryFund;
      // Update the href attribute of the download link
      $('#downloadLink').attr('href', updatedURL);
  }

var table;
$(document).ready(function () {
	// Call createDownlodLink for updating the download details button link.
	createDownloadLink();
	var fundsNavHistoryData = <%=fundsNavHistoryStringResponse%>;
	 // Initialize DataTable
    table =  $('#fundTable').DataTable({
        data: fundsNavHistoryData,  // JSON Data
        pageLength: 20,  // Show 20 rows per page
        pagingType: "simple_numbers",  // Use simple pagination (Previous/Next with < >)
        searching: false,  // Disable search functionality
        lengthChange: false,  // Disable page length change dropdown
        info: true,  
        dom: 'lfrtip', 
        ordering: false,// Only show pagination controls (without search, length change, etc.)
        language: {
        	info: "Showing _START_ to _END_ of _TOTAL_ entries",  // Customize the message at the top
            paginate: {
                previous: '<',  // Left arrow for previous page
                next: '>'  // Right arrow for next page
            }
        },
        columns: [
            { data: "effectiveDate" },
            {
                data: "fundName",
                render: function(data, type, row) {
                    return data + " (" + row.sfinId + ")";
                }
            },
            { data: "fundValue" }
        ]
    });
	 
   $(".custom-close-btn").on("click", function() {
       $("#messageModal").hide(); // Hides the modal
       location.reload();
   });
});
// validate the form
function validateForm(fundNavHistory) {
    var liferayForm = Liferay.Form.get(fundNavHistory);
    if (liferayForm) {
        var validator = liferayForm.formValidator;
        validator.validate();
        var hasErrors = validator.hasErrors();
        if (hasErrors) {
            validator.focusInvalidField();
            return false;
        }
    }
    return true;
}

function submitFundNavHistoryForm() {
    if (validateForm('<portlet:namespace/>fundNAVHistory')) {
        AUI().use('aui-io-request', 'aui-base', 'io', function(A) {
            var form = A.one("#<portlet:namespace/>fundNAVHistory");
            if (!form) {
                console.error("Form not found!");
                return false;
            }
            A.io.request('<%=fundsNavHistoryURL.toString()%>', {
                method: 'POST',
                form: {
                    id: form
                },
                dataType: 'json', // Expect JSON response
                on: {
                    success: function() {
                    	try {
                            var responseJSON = this.get('responseData'); // Get response
                            console.log("Response received:", responseJSON);
                            // Handle the response
                            if (responseJSON.status) {
                                console.log("Response Data:", responseJSON.responseData);
                                var updatedData = responseJSON.responseData;
                                table.clear().rows.add(updatedData).draw();
                                // change the value in form for exporting the file  
                                $("#<portlet:namespace/>navFundStartDate").val(responseJSON.fundNAVHistoryFromDate);
                                $("#<portlet:namespace/>navFundEndDate").val(responseJSON.fundNAVHistoryToDate);
                                $("#<portlet:namespace/>fundNAVHistoryFund").val(responseJSON.fundNAVHistoryFund);
                               // call createDownloadLink method for updating the values of fromDate,ToDate and navHistoryFund .
                                createDownloadLink();
                                // You can also use the data to populate a table or update the UI accordingly.
                            } else {
                            	
                            	showModal(responseJSON.errorMessage);
                            	//alert("Submission failed! " + (responseJSON.errorMessage || "Unknown error."));
                            }
                        } catch (error) {
                        	showModal(error);
                            console.error("Error processing response:", error);
                        }
                    },
                    failure: function() {
                        console.error("Request failed!");
                        showModal("Submission failed! Please try again.");
                    }
                }
            });
        });
    } else {
        return false;
    }
}

//vaildate DOB
function formatDate(input) {
    // Get the raw value and remove all non-numeric characters
    let value = input.value.replace(/\D/g, '');
    let newValue = '';
    for (let i = 0; i < value.length; i++) {
        let char = value.charAt(i);
        if (i === 0) { // First digit of the day
            if (char > '3') {
                continue; // Ignore if the first digit is greater than 3
            }
        } else if (i === 1) { // Second digit of the day
            if (value.charAt(0) === '3' && char > '1') {
                continue; // Ignore if the first digit is 3 and second digit is greater than 1
            }
        } else if (i === 2) { // After the second digit of the day
            if (newValue.length < 3) { // Ensure we add the slash only once
                newValue += '/';
            }
            if (char > '1') {
                continue; // Ignore if the first digit of the month is greater than 1
            }
        } else if (i === 3) { // Second digit of the month
            if (value.charAt(2) === '1' && char > '2') {
                continue; // Ignore if the first digit of the month is 1 and second digit is greater than 2
            }
        } else if (i === 4) { // After the second digit of the month
            if (newValue.length < 6) { // Ensure we add the slash only once
                newValue += '/';
            }
        } else if (i >= 6) { // Year part
            if (newValue.length >= 10) {
                break; // Stop if the formatted value already has 10 characters
            }
        }
        // Append the character to the new value
        newValue += char;
    }
    // Set the formatted value back to the input field
    input.value = newValue;
}

// showModel 

function showModal(errorMessage){
	$("#messageModal").show();
    $("#errorMessage").text(errorMessage);
}


//Attach event listener for input event to the fundNAVHistoryFromDate input field
document.getElementById('<portlet:namespace/>fundNAVHistoryFromDate').addEventListener('input', function() {
    formatDate(this);
});

document.addEventListener("DOMContentLoaded", function() {
    console.log("inside picker for from Date");
	flatpickr("#<portlet:namespace />fundNAVHistoryFromDate", {
        dateFormat: "d/m/Y",
        allowInput: true
    });
});
//Attach event listener for input event to the fundNAVHistoryFromDate input field
document.getElementById('<portlet:namespace/>fundNAVHistoryToDate').addEventListener('input', function() {
    formatDate(this);
});

document.addEventListener("DOMContentLoaded", function() {
    console.log("inside picker for To Date");
	flatpickr("#<portlet:namespace />fundNAVHistoryToDate", {
        dateFormat: "d/m/Y",
        allowInput: true
    });
});

</script>
