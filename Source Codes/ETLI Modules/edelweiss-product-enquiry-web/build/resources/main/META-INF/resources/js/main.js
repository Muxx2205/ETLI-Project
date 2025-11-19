jQuery(document).ready(function() {
		$('#generalForm').validate({
			errorClass: "error",
			errorElement: "div",
			onfocusout: function(element) {
	           this.element(element);
	        }
		});
		var date = document.getElementById('dateOfBirth');
		
		$(date).inputmask({ alias:"datetime", inputFormat:"dd/mm/yyyy",  prefillYear: false });


		jQuery.validator.addMethod("customEmail",function(value, element) {
					return /^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/
							.test(value);
				},'Please enter valid E-mail id');
		
		jQuery.validator.addMethod("fullName",function(value, element) {
			 return /^[a-zA-Z]+ [a-zA-Z ]+[a-zA-Z ]*$/.test(value);
		},'Please enter your Full Name');
		
		jQuery.validator.addMethod("mobileNumber",function(value, element) {
			
			 return /^(?!1\d{9}|2\d{9}|3\d{9}|4\d{9}|(\d)\1{4})[5-9]\d{9}$/.test(value);
			
		},'Please Enter Valid Mobile Number');
		
		jQuery.validator.addMethod("validDateFormat",function(value, element) {
			
			 return /^\d{2}\/\d{2}\/\d{4}$/.test(value);
			
		},'Please Enter a valid date');
		
		$.validator.addMethod("minAge", function(value, element, min) {
		    var today = moment(new Date(), 'DD/MM/YYYY').toDate();
		    
		    var birthDate = moment(value, 'DD/MM/YYYY').toDate();

		    var age = today.getFullYear() - birthDate.getFullYear();		 	
		    if (age > min+1) { return true; }
		 
		    var m = today.getMonth() - birthDate.getMonth();
		 
		    if (m < 0 || (m === 0 && today.getDate() < birthDate.getDate())) { age--; }

		    return age >= min;
		}, "The age should be between 18 to 55");
		
		$.validator.addMethod("maxAge", function(value, element, max) {
			
			var maxAllowedDob = new Date();
			maxAllowedDob.setHours(0);
			maxAllowedDob.setMinutes(0);
			maxAllowedDob.setSeconds(0);
			maxAllowedDob.setFullYear(maxAllowedDob.getFullYear() - (Number(max) + 1));
			
			var birthDate = moment(value, 'DD/MM/YYYY').toDate();
		    
			return maxAllowedDob < birthDate ;
		   
		}, "The age should be between 18 to 55");
		
		jQuery('.etl').each(function() {
			if(jQuery(this).attr('id') == "email"){
				if(jQuery(this).data('required') == true){

					jQuery(this).rules("add", 
							{
								required: true,
								customEmail: true,
								messages:{                               
									required: jQuery(this).data('errormsg')
								}
							})
					
					
				}else{
					jQuery(this).rules("add", 
							{
								customEmail: true,
								messages:{                               
									customEmail: jQuery(this).data('errormsg')
								}
							})
				}
			}else if(jQuery(this).attr('id') == "fullName"){
				if(jQuery(this).data('required') == true){

					jQuery(this).rules("add", 
							{
								required: true,
								fullName: true,
								messages:{                               
									required: jQuery(this).data('errormsg'),
									fullName: jQuery(this).data('errormsg')
								},
								
							})
					
					
				}else{
					jQuery(this).rules("add", 
							{
								
								 fullName: true,
								 messages:{                               
									fullName: jQuery(this).data('errormsg')
								}
							})
				}
				
			}else if(jQuery(this).attr('id') == "mobileNumber"){
				if(jQuery(this).data('required') == true){
		
					jQuery(this).rules("add", 
							{
								required: true,
								mobileNumber: true,
								messages:{                               
									required: jQuery(this).data('errormsg'),
									mobileNumber: jQuery(this).data('errormsg')
								}
							})
					
					
				}else{
					jQuery(this).rules("add", 
							{
								
								mobileNumber: true,
								messages:{
									mobileNumber: jQuery(this).data('errormsg')
								}
							})
				}
			}else if(jQuery(this).attr('id') == "dateOfBirth"){
				if(jQuery(this).data('required') == true){

					jQuery(this).rules("add", 
							{
								required: true,
								validDateFormat: true,
								minAge:minAge,
								maxAge:maxAge,
								messages:{                               
									required: jQuery(this).data('errormsg'),
									minAge:function(){
										return Liferay.Language.get("age-should-be-between") + ' ' + minAge + ' and ' + maxAge;
									},
									maxAge:function(){
										return Liferay.Language.get("age-should-be-between") + ' ' + minAge + ' and ' + maxAge;
									}
								}
							})
					
					
				}else{
					jQuery(this).rules("add", 
							{
								minAge:minAge,
								maxAge:maxAge,
								messages:{                               
									minAge:function(){
										return Liferay.Language.get("age-should-be-between") + ' ' + minAge + ' and ' + maxAge;
									},
									maxAge:function(){
										return Liferay.Language.get("age-should-be-between") + ' ' + minAge + ' and ' + maxAge;
									}
								}
							})
				}
				
			}else if(jQuery(this).attr('id') == "gender"){
				if(jQuery(this).data('required') == true){

					jQuery(this).rules("add", 
							{
								required: true,
								messages:{                               
									required: jQuery(this).data('errormsg')
								}
							})
				}
			}
			else if(jQuery(this).attr('id') == "annualIncome"){
				if(jQuery(this).data('required') == true){

					jQuery(this).rules("add", 
							{
								required: true,
								messages:{                               
									required: jQuery(this).data('errormsg')
								}
							})
				}
			}
		});
					
		jQuery('#generalForm').on('submit', function(event) {
			
				event.preventDefault();

            if($('#generalForm').validate().form()) {
      
                
                let loader = document.getElementById('lms-loader');
                loader.style.display = 'block';
                var form = document.generalForm;
            
                Liferay.Util.fetch(resuourceURL, {
                    body: new FormData(form),
                    method: 'POST',
                })
                .then(function (response) {  
                    loader.style.display = 'none';
                    if(response.ok){
                       return response.json();
                    }else{
                        showFailureModal();
                    }
                })
                .then(function (response) {
                    if(response?.status == 200){
                        if(response?.showThankYouMessage){
                            showSuccessModal();
                        }else if(response?.redirectURL){
                            Liferay.Util.navigate(response.redirectURL);
                        }else{
                            showSuccessModal();
                        }
                        callWebEngage(response.leadId);
                    }else{
                        showFailureModal(response.message);
                    }   
                })
                .catch(function (e) {   
                	callWebEngage("");
                    loader.style.display = 'none';
                    console.log("error...",e);
                    showFailureModal();
                })               
               
            } else {
                console.log("does not validate");
            }
        })
        
        function showSuccessModal(){
			$('.success-blk').removeClass('hide');
			$('.error-blk').addClass('hide');
			$('.align-items-center').removeClass('hide');
			
			$('#lmsModal').modal('show');
		}
		
        function showFailureModal(msg){
        	if(msg){
        		$('.error-msg').text(msg);
        	}
        	$('.error-blk').removeClass('hide');
        	$('.success-blk').addClass('hide');
        	$('.align-items-center').addClass('hide');
        	$('#lmsModal').modal('show');
		}
     // code for social media sharing  toggle slide-up
		$('.social-open').slideUp();
		   // code for rating toggle slide-up
		$('.review-open').slideUp();
		      // code for rating modal pop up 
		      $('.child-rating li.star').click(function(){
		    	  $("#thankyouRatingModal").modal('show');
		    	});
		      
		      // code for highlight stars on hover
		      $(".child-rating li.star").hover(function() {
		    	  $(this).prevAll().addBack().toggleClass("hovered-star");
		    	});
		      
		       // code for rating star's events   
		        $('.child-rating li.star').on("click", function () {
		        	updateStarRating($(this).data('rate'));
			    	var jqueryEvent = event.type;
			    	
			    		if(jqueryEvent=='mouseout'){
			    			if($(this).index()==0){
	                          $('.review-star-blank').css("fill","");   
			    			}
			    	      }
		             });
		      var cookieValue = getCookie("ratings");
		      if(cookieValue){
		    	  updateStarRating(Number(cookieValue));
		        }
		      
//Start: added by Madhukar for WebEngage
function callWebEngage(leadId){
  	
  	  //set all values from here 
      var firstname ="";
      var lastname="";
      var name="";
      var phone="";
      var gender="";
      var email="";
      var birthdate="";
      var eventname="Product Page";
      var lmsid="";
      var returnurl=window.location.href;
      birthdate=$('#dateOfBirth').val();
      name=$('#fullName').val();
      firstname = name.split(' ')[0];
      lastname = name.split(' ')[1];
      phone=$('#mobileNumber').val();
      gender=$('#gender').val();
      gender = gender.toLocaleLowerCase();
      email=$('#email').val();

      var dateParts = birthdate.split('/');
      var birthdateFormatted = dateParts[2] + "-" + dateParts[1] + "-" + dateParts[0];
      var userDob = birthdateFormatted;
      
      var birthdateFormattedCustAttr = dateParts[1] + "/" + dateParts[0] + "/" + dateParts[2];
      var userDobCustAttr = new Date(birthdateFormatted);
      
      if(leadId === "undefined"){ lmsid="";}
      else{ lmsid=leadId;}
      
      console.log("--lead-lmsId--"+lmsid);
      
      if(lmsid!=""){
      	returnurl=window.location.href+"?lmsid="+lmsid;
      }
      
  	 webengage.user.login(phone);
  	 webengage.user.setAttribute('we_first_name', firstname);
  	 webengage.user.setAttribute('we_last_name', lastname);
  	 webengage.user.setAttribute('we_birth_date', userDob);
  	 webengage.user.setAttribute('we_gender', gender);
  	 webengage.user.setAttribute('name', name);
  	 webengage.user.setAttribute('fullName', name);
  	 webengage.user.setAttribute('dob', userDobCustAttr);
	 webengage.user.setAttribute('Date of Birth', userDobCustAttr);
  	 webengage.user.setAttribute('phone', phone);
  	 webengage.user.setAttribute('mobile', phone);
  	 webengage.user.setAttribute('email', email);
  	 webengage.user.setAttribute('customURL', returnurl);

  	if (productName === 'Wealth Rise Plus') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Wealth Secure Plus') {
  	    webengage.track(eventname, {
  	        "Product_Name": "WSP",
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Wealth Plus') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Guaranteed Income STAR') {
  	    webengage.track(eventname, {
  	        "Product_Name": "GIS",
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Guaranteed Savings Star') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Premier Guaranteed Income') {
  	    webengage.track(eventname, {
  	        "Product_Name": "PGI",
  	        "returnurl": returnurl
  	    });
  	}else if (productName === 'Premier Guaranteed Star') {
  	    webengage.track(eventname, {
  	        "Product_Name": "PGS",
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Active Income') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Flexi Savings Plan') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Capital Secure Plus') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Income Builder') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else if (productName === 'Saral Jeevan Bima') {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	} else {
  	    webengage.track(eventname, {
  	        "Product_Name": productName,
  	        "returnurl": returnurl
  	    });
  	}  
}	
//End: added by Madhukar for Web enagage

});

   // code for rating 
					function updateStarRating(currRating){
						
						var parentRating = $('.demo svg.review-star-blank');  
						var childRating = $('.child-rating svg.review-star-blank');	   


						if(currRating){
									parentRating.each(function(ind) {
										ind++;
								          if (ind <=currRating) {
								          		$(this).css("fill" ,"orange");
												 } else {
								                	 $(this).css("fill","");
									            }
									      });
									 
									 childRating.each(function(index) {
							    		 if (index <=currRating) {
							    		 	$(this).css("fill" ,"orange");
							    		 } 
							           else {

							        	   $(this).css("fill","");
							            }
							             });
								var starValues = setCookie(currRating , "" ,"");
								}
								return currRating;
								}	
		      // setting values of star's feedback in cookie
				function setCookie(ratings, cvalue, exdays) {
				    const d = new Date();
				    d.setTime(d.getTime() + (exdays * 24 * 60 * 60 * 1000));
				    let expires = "expires=" + d.toUTCString();
				    document.cookie = "ratings" + " = " + ratings;
		          } 
				// getting values of star's feedback from cookie
		            function getCookie(ratings) {
				    let name = ratings + "=";
				    let decodedCookie = decodeURIComponent(document.cookie);
				   
				    let ca = decodedCookie.split(';');
				    for (let i = 0; i < ca.length; i++) {
				        let c = ca[i];
				        while (c.charAt(0) == ' ') {
				            c = c.substring(1);
				        }
				        if (c.indexOf(name) == 0) {
				            return c.substring(name.length, c.length);
				        }
				    }
				    return "";
				}    