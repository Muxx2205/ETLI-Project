$(document).ready(function () {
  AOS.init();

  const lazyLoadSection = (sectionID, handler) => {
    const sectionElement = $(`#${sectionID}`);
    if (sectionElement.length) {
      const sectionHTML = sectionElement.html();
      sectionElement.empty();

      $(window).scroll((event) => {
        if (
          window.scrollY + window.innerHeight + 300 >=
            sectionElement.position().top &&
          !sectionElement.children().length
        ) {
          sectionElement.append(sectionHTML);
          if (handler) {
            handler();
          }
        }
        if (
          window.scrollY + window.innerHeight / 2 >=
            sectionElement.position().top &&
          sectionElement.children().length
        ) {
          sectionElement.find(".aos-init").addClass("aos-animate");
        }
      });
    }
  };

  function handleScrollArrow (element,leftArrow,rightArrow) {
    $(`#${element}`).scroll(function () {
      const $width =  $(`#${element}`).outerWidth();
      const $scrollWidth =  $(`#${element}`)[0].scrollWidth;
      const $scrollLeft =  $(`#${element}`).scrollLeft();
  
      if ( 0 == $scrollLeft) {
          $(`#${leftArrow}`).addClass('hidden');
      }else{
        $(`#${leftArrow}`).removeClass('hidden');
      }
      if (parseInt($scrollWidth - $width)  <= parseInt($scrollLeft) +5) {
        $(`#${rightArrow}`).addClass('hidden');
      }else{
        $(`#${rightArrow}`).removeClass('hidden');
      }

    });



    $(`#${rightArrow}`).click(function () {
      $(`#${element}`).animate({
          scrollLeft: '+=156px'
      });
  });
  $(`#${leftArrow}`).click(function () {
      $(`#${element}`).animate({
          scrollLeft: '-=156px'
      });
  });

  }
  function handleScrollArrowAr (element,leftArrow,rightArrow) {
    $(`#${element}`).scroll(function () {
      const $width =  $(`#${element}`).outerWidth();
      const $scrollWidth =  $(`#${element}`)[0].scrollWidth;
      const $scrollLeft =  $(`#${element}`).scrollLeft();
      if ( 0 == parseInt($scrollLeft)) {
          $(`#${leftArrow}`).addClass('hidden');
      }else{
        $(`#${leftArrow}`).removeClass('hidden');
      }
      if (parseInt($width - $scrollWidth)  >= parseInt($scrollLeft) -5) {
        $(`#${rightArrow}`).addClass('hidden');
      }else{
        $(`#${rightArrow}`).removeClass('hidden');
      }

    });



    $(`#${rightArrow}`).click(function () {
      $(`#${element}`).animate({
          scrollLeft: '-=156px'
      });
  });
  $(`#${leftArrow}`).click(function () {
      $(`#${element}`).animate({
          scrollLeft: '+=156px'
      });
  });

  }

  function displayArrowsOnScroll(element, leftArrow, rightArrow) {
    $(`#${element}`).scroll(function () {
      var $width = $(`#${element}`).outerWidth();
      var $scrollWidth = $(`#${element}`)[0].scrollWidth;
      var $scrollLeft = $(`#${element}`).scrollLeft();
      if ($scrollLeft === 0) {
        $(`#${leftArrow}`).hide();
        $(`#${rightArrow}`).fadeIn();
      } else {
        $(`#${leftArrow}`).fadeIn();
        $(`#${rightArrow}`).hide();
      }
    });
  }
  function homeAboutHandler() {
    $("#homeAboutTabs li").click(function () {
      const id = $(this).data("target");
      $("#homeAboutTabs li").removeClass("active");
      $(this).addClass("active");

      $("#homeAboutContent .tab-pane").removeClass("active");
      $("#loadingSpinnerAbout").fadeIn();
      setTimeout(() => {
        $("#loadingSpinnerAbout").hide();
        $(`#${id}`).addClass("active");
      }, 1000);
    });
   

  

    handleScrollArrow('homeAboutTabs','leftScrollArrow','rightScrollArrow');
    handleScrollArrowAr('homeAboutTabs','leftScrollArrowAr','rightScrollArrowAr');


    


  }

  function announcementsCheckCarousel() {
    $(".announcements__carousel-controls").click(({ target }) => {
      const carouselLength = $(".announcements__carousel-wrapper").length;
      const currentIndex = $(".announcements__carousel-item.active").data(
        "index"
      );
      const direction =
        $(target).closest("a").data("slide") === "next" ? 1 : -1;

      if (currentIndex + 1 * direction === 0) {
        $(".announcements__carousel-control-prev .long-arrow").removeClass(
          "active-arrow"
        );

        $(".announcements__carousel-control-next .long-arrow").addClass(
          "active-arrow"
        );
      } else if (currentIndex + 2 * direction === carouselLength) {
        $(".announcements__carousel-control-next .long-arrow").removeClass(
          "active-arrow"
        );
        $(".announcements__carousel-control-prev .long-arrow").addClass(
          "active-arrow"
        );
      } else if (
        currentIndex + 1 * direction > 0 &&
        currentIndex + 2 * direction < carouselLength
      ) {
        $(".announcements__carousel-control-next .long-arrow").addClass(
          "active-arrow"
        );
        $(".announcements__carousel-control-prev .long-arrow").addClass(
          "active-arrow"
        );
      }
    });
  }

  function knowMoreHandler() {
    $("#knowMoreMenu a").click(function (e) {
      const tabId = $(this).data("target");
      if (tabId) {
        $("#knowMoreContent .tab-pane").hide();
        $(`#${tabId}`).show();
      }
    });

    $("#knowMoreFAQMenu a").click(function (e) {
      const tabId = $(this).data("target");
      if (tabId) {
        $("#knowMoreFAQTabs .know-more__content__faq__tab").hide();
        $("#loadingSpinner").fadeIn();
        setTimeout(() => {
          $("#loadingSpinner").hide();
          $(`#${tabId}`).fadeIn();
        }, 1000);
      }
    });
    
  }

  function approvedHandler() {
    $("#appExpHomeTabs .approved-experts__card").click(function () {
      const id = $(this).data("target");
      $(".approved-experts__card").removeClass("active");
      $($(this)).addClass("active");

      $("#appExpHomeContent .approved-experts__tabs__carousel").removeClass(
        "active"
      );
      $("#loadingSpinnerAppExp").fadeIn();
      setTimeout(() => {
        $("#loadingSpinnerAppExp").hide();
        $(`.${id}`).addClass("active");
      }, 1000);
    });

 

    handleScrollArrow('appExpHomeTabs','leftApprovedArrow','rightApprovedArrow');
    handleScrollArrowAr('appExpHomeTabs','leftApprovedArrowAr','rightApprovedArrowAr');

  }

  function contactUsHandler() {
    $("#contactLocations a").click(function (e) {
      const tabId = $(this).data("target");
      if (tabId) {
        $("#contactLocationsContent .tab-pane").hide();
        $("#loadingSpinnerContact").fadeIn();
        setTimeout(() => {
          $("#loadingSpinnerContact").hide();
          $(`#${tabId}`).fadeIn();
        }, 1000);
      }
    });
  }

  function frcInformationArticleHandler() {
    $(".articles__controls-events").click(({ target }) => {
      const carouselLength = $(".articles__events__cards").length;
      const currentIndex = $(".articles__events__carousel-item.active").data(
        "index"
      );
      const direction =
        $(target).closest("a").data("slide") === "next" ? 1 : -1;
      if (currentIndex + 1 * direction === 0) {
        $(".articles__controls-events .articles__controls-prev").removeClass(
          "active"
        );

        $(".articles__controls-events .articles__controls-next").addClass(
          "active"
        );
      } else if (currentIndex + 2 * direction === carouselLength) {
        $(".articles__controls-events .articles__controls-next").removeClass(
          "active"
        );
        $(".articles__controls-events .articles__controls-prev").addClass(
          "active"
        );
      } else if (
        currentIndex + 1 * direction > 0 &&
        currentIndex + 2 * direction < carouselLength
      ) {
        $(".articles__controls-events .articles__controls-next").addClass(
          "active"
        );
        $(".articles__controls-events .articles__controls-prev").addClass(
          "active"
        );
      }
    });
    $(".articles__controls-news").click(({ target }) => {
      const carouselLength = $(".articles__news__cards").length;
      const currentIndex = $(".articles__news__carousel-item.active").data(
        "index"
      );
      const direction =
        $(target).closest("a").data("slide") === "next" ? 1 : -1;
      if (currentIndex + 1 * direction === 0) {
        $(".articles__controls-news .articles__controls-prev").removeClass(
          "active"
        );

        $(".articles__controls-news .articles__controls-next").addClass(
          "active"
        );
      } else if (currentIndex + 2 * direction === carouselLength) {
        $(".articles__controls-news .articles__controls-next").removeClass(
          "active"
        );
        $(".articles__controls-news .articles__controls-prev").addClass(
          "active"
        );
      } else if (
        currentIndex + 1 * direction > 0 &&
        currentIndex + 2 * direction < carouselLength
      ) {
        $(".articles__controls-news .articles__controls-next").addClass(
          "active"
        );
        $(".articles__controls-news .articles__controls-prev").addClass(
          "active"
        );
      }
    });
  }

  lazyLoadSection("HomeAboutSection", homeAboutHandler);
  lazyLoadSection("HomeServicesSection");
  lazyLoadSection("HomeApprovedSection", approvedHandler);
  lazyLoadSection("HomeAnnouncementsSection", announcementsCheckCarousel);
  lazyLoadSection("HomeKnowMoreSection", knowMoreHandler);
  lazyLoadSection("aboutCommittee");
  lazyLoadSection("aboutFirstMembers");
  lazyLoadSection("aboutSubCommittee");
  lazyLoadSection("aboutSecondMembers");
  lazyLoadSection("aboutOurPartners");
  lazyLoadSection("committeeBox-1");
  lazyLoadSection("committeeBox-2");
  lazyLoadSection("committeeBox-3");
  lazyLoadSection("committeeBox-4");
  lazyLoadSection("committeeBox-5");
  lazyLoadSection("contactUSLocation", contactUsHandler);
  lazyLoadSection("mainEstablishment");
  lazyLoadSection("expertMembershipBoxes");
  lazyLoadSection("MainFieldsSection");
  lazyLoadSection("financialReorganizationSecretary-1");
  lazyLoadSection("financialReorganizationSecretary-2");
  lazyLoadSection("financialReorganizationSecretary-3");
  lazyLoadSection("financialReorganizationSecretary-4");
  lazyLoadSection("financialReorganizationSecretary-5");
  lazyLoadSection("frcInformationArticles", frcInformationArticleHandler);
  lazyLoadSection("frcInformationGallery");
  lazyLoadSection("legislationDecisionsDocuments");
  lazyLoadSection("listedExpertsMembership");
  lazyLoadSection("listedExpertsArticles");
  lazyLoadSection("newEventsGallery");
  lazyLoadSection("partners-1");
  lazyLoadSection("partners-2");
  lazyLoadSection("subCommitteesMembers-1");
  lazyLoadSection("subCommitteesMembers-2");
  lazyLoadSection("taskGallery");
  lazyLoadSection("trainingQualificationEvents");
  lazyLoadSection("trainingQualificationNews");

  $("#faqsTabs a").click(function (e) {
    const tabId = $(this).data("target");

    const selectedTabText = $(this).data("value");
    $("#faqSearchInput").attr("placeholder", selectedTabText);
    if (tabId) {
      $("#faqsContent .tab-pane").hide();
      $("#loadingSpinner").fadeIn();

      setTimeout(() => {
        $("#loadingSpinner").hide();
        $(`#${tabId}`).fadeIn();
      }, 1000);
    }
  });
  handleScrollArrow('faqsTabs','leftFrcInfoFaqsArrow','rightFrcInfoFaqsArrow');
  handleScrollArrowAr('faqsTabs','leftFrcInfoFaqsArrowAr','rightFrcInfoFaqsArrowAr');



  $("#approvedExpertsNav a").click(function (e) {
    const tabId = $(this).data("target");
    if (tabId) {
      $("#approvedExpertsContent .tab-pane").hide();
      $("#loadingSpinner").fadeIn();
      setTimeout(() => {
        $("#loadingSpinner").hide();
        $(`#${tabId}`).fadeIn();
      }, 1000);
    }
  });
  handleScrollArrow('approvedExpertsNav','leftApprovedExpArrow','rightApprovedExpArrow');
  handleScrollArrowAr('approvedExpertsNav','leftApprovedExpArrowAr','rightApprovedExpArrowAr');

  $(".press-release__tab").click(({ target }) => {
    const dataIndex = $(target).parents("li").data("index");

    $(".active-arrow").addClass(dataIndex === 1 ? "bottom" : "top");
    $(".active-arrow").removeClass(dataIndex === 1 ? "top" : "bottom");
  });

  $("#frcMembersNav a").click(function (e) {
    const tabId = $(this).data("target");
    if (tabId) {
      $("#frcMembersContent .tab-pane").hide();
      $("#loadingSpinner").fadeIn();
      setTimeout(() => {
        $("#loadingSpinner").hide();
        $(`#${tabId}`).fadeIn();
      }, 1000);
    }
  });

  handleScrollArrow('frcMembersNav','leftMembersArrow','rightMembersArrow');
  handleScrollArrowAr('frcMembersNav','leftMembersArrowAr','rightMembersArrowAr');

  $("#pressReleaseTabs a").click(function (e) {
    const tabId = $(this).data("target");
    if (tabId) {
      $("#pressReleaseContent .tab-pane").hide();
      $(`#${tabId}`).show();
    }
  });

  let toggleMobileMenu = false;
  $("#headerMobileMenu").click(function (e) {
    $("#headerNavbar").slideToggle(300);
    toggleMobileMenu = !toggleMobileMenu;
    if (toggleMobileMenu) {
      $("#headerMobileMenu path").css("fill", "#b58a35");
    } else {
      $("#headerMobileMenu path").css("fill", "#030303");
    }
  });

  $(window).on("scroll", () => {
    if (window.pageYOffset > 700) {
      $("#goUp").css("opacity", 1);
    } else {
      $("#goUp").css("opacity", 0);
    }
  });

  $("#goUp").click(() => {
    $("html, body").animate({ scrollTop: 0 }, "500");
  });



  $(".brand__icons li").click(function () {
    $(".brand__icons .brand__item").removeClass("active");
    $(this).addClass("active");
  });
});

$(window).on("load", function () {
  // setTimeout(() => {
  //   $("#mainLoadingSpinner").fadeOut();
  //   $("html").css("overflow-y", "auto");
  // }, 3000);







  $(".external-link").click(function (e) {
      e.preventDefault();
      let theURL = $(this).attr("href");
      $('#confirmedExternalLink').off('click');
      $("#confirmedExternalLink").click(function () {
        window.open(theURL, '_blank');
        $("#confirmationModal").modal('hide');
      });

  })








  let showSocialShare = false;
  $("#shareIcon").click(function () {
    $("#socialShare").fadeToggle();
    $("#shareIcon").toggleClass("active");
    showSocialShare = !showSocialShare;

    if(showSocialShare) {
      shareIconTippy[0].disable();
    } else {
      shareIconTippy[0].enable();
    }
  });



  $("#printIcon").click(function () {
    window.print();
  })


  $("#copyIcon").click(function () {
    const pageURL = window.location.href;
    navigator.clipboard.writeText(pageURL);
    copiedUrlTippy[0].enable();
    copyIconTippy[0].disable();
    setTimeout(() => {
      copiedUrlTippy[0].disable();
    }, 1500);
    copiedUrlTippy[0].enable();
    copyIconTippy[0].enable();

  });


  $("#ratingStars").click(function () {
    const ratingStarsTippy = tippy("#ratingStars", {
      content: "Thank you for rating",
      placement: "bottom",
      trigger: 'click',
    });
    setTimeout(() => {
      ratingStarsTippy[0].disable();
    }, 1500);
  })

  
  $("#ratingStarsAr").click(function () {
    const ratingStarsTippyAr = tippy("#ratingStarsAr", {
      content: "شكرا لتقيمك",
      placement: "bottom",
      trigger: 'click',
    });
    setTimeout(() => {
      ratingStarsTippyAr[0].disable();
    }, 1500);
  })





$("#happinessModalForm").click (function (event) {
  const happinessItem = event.target.closest(".happiness-modal__form-item");
  const happinessBtn = event.target.closest("#happinessModalSubmit");

 
  if (happinessItem) {
    $(".happiness-modal__form-item").removeClass('active');
    happinessItem.classList.add('active');
  }
  if (happinessBtn) {
    if($('.happiness-modal__form-item input').is(':checked')) { 
      $("#happinessModalForm").hide();
      $("#happinessMessage").fadeIn();
    }
  }
 
});





$("#settingTool").click( function () {
    $("#settingBox").slideToggle();
});


$("#closeSettings").click( function () {
  $("#settingBox").slideToggle();
  $("#settings").removeClass('active');
});



function changeSiteFontSize (font) {
  $('html').css('fontSize', font);
  $("#settingBox").hide();
};

function changeSiteColors (primary,primaryLight, primaryEffect) {
  $('html').css('--main-gold-primary', primary);
  $('html').css('--main-gold-light', primaryLight);
  $('html').css('--main-effect-primary', primaryEffect);

  $("#settingBox").hide();
}

$("#decreaseFont").click( function () {
  changeSiteFontSize('var(--small-font)');
});

$("#normalFont").click( function () {
  changeSiteFontSize('var(--normal-font)');
});

$("#increaseFont").click( function () {
  changeSiteFontSize('var(--large-font)');
});




$("#goldColor").click(function () {
  changeSiteColors('#B58A35', '#c99b40', '#a17b2f');
});
$("#redColor").click(function () {
  changeSiteColors('#C9202F', '#e62839', '#ba1f2d');
});
$("#greenColor").click(function () {
  changeSiteColors('#0B8441', '#13a654' , '#097a3b');
});
$("#blackColor").click(function () {
  changeSiteColors('#040503', '#1c2117', '#000000');
});


function changeSiteTheme (mainWhite, mainDark,mainDarken, mainLightGray, mainOffWhite) {
  $('html').css('--main-white', mainWhite);
  $('html').css('--main-dark', mainDark);
  $('html').css('--main-darken', mainDarken);
  $('html').css('--main-light-gray', mainLightGray)
  $('html').css('--main-off-white', mainOffWhite)
  $("#settingBox").hide();


}

let darkTheme = false;

$("#switchTheme").click( function () {
  $(this).toggleClass('dark');

  if(darkTheme) {
    $(this).removeClass('dark');
    changeSiteTheme('#FFFFFF', '#333333' ,'#040503', '#797d85', '#f2f2f2');
  } else {
    $(this).addClass('dark');
    changeSiteTheme('#040503', '#FFFFFF' ,'#FAFAFA', '#c4c4c4', '#1c1d1b');

  }

  darkTheme = !darkTheme;
});






$("#searchIcon").click(function () {
  var hidden = $('#mainSearchBox');
      if (hidden.hasClass('visible')) {
         hidden.animate({
            "left": "-1000px"
         }, "slow").removeClass('visible');
      } else {
         hidden.animate({
            "left": "0px"
         }, "slow").addClass('visible');
      }
});

$("#searchIconAr").click(function () {
  var hidden = $('#mainSearchBoxAr');
      if (hidden.hasClass('visible')) {
         hidden.animate({
            "right": "-1000px"
         }, "slow").removeClass('visible');
      } else {
         hidden.animate({
            "right": "0px"
         }, "slow").addClass('visible');
      }
});



$("#closeMainSearchBox").click(function () {
  $('#mainSearchBox').animate({
    "left": "-1000px"
  }, "slow").removeClass('visible');
})

$("#closeMainSearchBoxAr").click(function () {
  $('#mainSearchBoxAr').animate({
    "right": "-1000px"
  }, "slow").removeClass('visible');
});






});
