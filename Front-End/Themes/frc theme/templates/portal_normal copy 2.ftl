<!DOCTYPE html>

<#include init />

<html class="${root_css_class}" dir="<@liferay.language key="lang.dir" />" lang="${w3c_language_id}">

<head>
	<title>${html_title}</title>

	<meta content="initial-scale=1.0, width=device-width" name="viewport" />
    <meta
      content="Financial Reorganization Committee, homepage,"
      name="keywords"
    />
    <meta content="Frc" name="Author" />
    <meta content="information@mof.gov.in" name="Email" />
    <meta content="global" name="distribution" />
    <meta content="all" name="audience" />
    <meta content="all" name="robots" />
    <meta content="index, follow" name="robots" />
	<meta content="United Arab Emirates" name="country" />
    <meta content="(C) ${the_year}" name="copyright" />

   	<link href="${css_folder}/frc/styles/aos.min.css" rel="stylesheet" />

    <link
      rel="shortcut icon"
      type="image/jpg"
      href="${images_folder}/frc/assets/icons/header-icon.png"
    />
    <#--  <link rel="stylesheet" href="${css_folder}/frc/styles/helpful.css" />  -->

	<@liferay_util["include"] page=top_head_include />
</head>

<body class="${css_class}">

<@liferay_ui["quick-access"] contentId="#main-content" />

<@liferay_util["include"] page=body_top_include />

<@liferay.control_menu />

<div class="" id="wrapper">
	<div id="mainLoadingSpinner">
		<div class="main-spinner">
			<div class="main-spinner-item"></div>
			<div class="main-spinner-item"></div>
			<div class="main-spinner-item"></div>
		</div>
	</div>
	<#--  <header class="header">
      <div class="brand d-flex align-items-center justify-content-between">
        <div class="header__top">
          <a href="./index.html">
            <img
              src="${images_folder}/frc/assets/images/logo.jpg"
              alt="logo"
              class="brand__logo"
            />
          </a>
          <div class="header__top-menu" id="headerMobileMenu">
            <svg
              width="18"
              height="12"
              viewBox="0 0 18 12"
              fill="none"
              xmlns="http://www.w3.org/2000/svg"
            >
              <path
                d="M0 12H18V10H0V12ZM0 7H18V5H0V7ZM0 0V2H18V0H0Z"
                fill="black"
              />
            </svg>
          </div>
        </div>
        <a class="advanced-search-btn" href="./advanced-search.html" >Advanced Search</a>

        <ul class="brand__icons d-flex">
          <li class="brand__item mx-4" title="Search" id="searchIcon">
            <svg id="search" width="16" height="16" viewBox="0 0 18 18">
              <path
                d="M12.5 11.3223H11.71L11.43 11.0523C12.41 9.91226 13 8.43227 13 6.82227C13 3.23227 10.09 0.322266 6.5 0.322266C2.91 0.322266 0 3.23227 0 6.82227C0 10.4123 2.91 13.3223 6.5 13.3223C8.11 13.3223 9.59 12.7323 10.73 11.7523L11 12.0323V12.8223L16 17.8123L17.49 16.3223L12.5 11.3223ZM6.5 11.3223C4.01 11.3223 2 9.31227 2 6.82227C2 4.33227 4.01 2.32227 6.5 2.32227C8.99 2.32227 11 4.33227 11 6.82227C11 9.31227 8.99 11.3223 6.5 11.3223Z"
                fill="#747474"
              />
            </svg>
          </li>
          <li class="brand__item mx-4" >
            <a href="./contact-us.html" title="Communication ">
              <svg id="chat" width="16" height="16" viewBox="0 0 20 21">
                <path
                  d="M18 0.322266H2C0.9 0.322266 0 1.22227 0 2.32227V20.3223L4 16.3223H18C19.1 16.3223 20 15.4223 20 14.3223V2.32227C20 1.22227 19.1 0.322266 18 0.322266ZM18 14.3223H4L2 16.3223V2.32227H18V14.3223ZM5 7.32227H7V9.32227H5V7.32227ZM9 7.32227H11V9.32227H9V7.32227ZM13 7.32227H15V9.32227H13V7.32227Z"
                  fill="#747474"
                />
              </svg>
            </a>
          </li>
         <li class="brand__item mx-4" title="Rss">
            <a href="./rss.html">
              <svg width="24" height="25" viewBox="0 0 24 25">
                <path
                  d="M6.18 20.3229C7.38398 20.3229 8.36 19.3469 8.36 18.1429C8.36 16.9389 7.38398 15.9629 6.18 15.9629C4.97602 15.9629 4 16.9389 4 18.1429C4 19.3469 4.97602 20.3229 6.18 20.3229Z"
                  fill="#747474"
                />
                <path
                  d="M4 4.76172V7.59172C11.03 7.59172 16.73 13.2917 16.73 20.3217H19.56C19.56 11.7317 12.59 4.76172 4 4.76172V4.76172ZM4 10.4217V13.2517C7.9 13.2517 11.07 16.4217 11.07 20.3217H13.9C13.9 14.8517 9.47 10.4217 4 10.4217V10.4217Z"
                  fill="#747474"
                />
              </svg>
            </a>
            
          </li>
          <li class="brand__item mx-4">
            <img
              src="${images_folder}/frc/assets/images/wheelchair.png"
              alt="wheelchair"
              width="22px"
            />
          </li>

          <li class="brand__item mx-4" >
            <a class="link" title="Language" href="../ar/index.html"> AR </a>
          </li>
            <li class="brand__item mx-4" title="settings" id="settings">
              <div class="d-flex align-items-center justify-content-center" id="settingTool">
                <svg  width="16" height="16" viewBox="0 0 20 21">
                  <path
                    d="M17.4298 11.3023C17.4698 10.9823 17.4998 10.6623 17.4998 10.3223C17.4998 9.98227 17.4698 9.66227 17.4298 9.34227L19.5398 7.69227C19.7298 7.54227 19.7798 7.27226 19.6598 7.05227L17.6598 3.59227C17.5698 3.43227 17.3998 3.34227 17.2198 3.34227C17.1598 3.34227 17.0998 3.35227 17.0498 3.37227L14.5598 4.37227C14.0398 3.97227 13.4798 3.64227 12.8698 3.39227L12.4898 0.742266C12.4598 0.502266 12.2498 0.322266 11.9998 0.322266H7.99984C7.74984 0.322266 7.53984 0.502266 7.50984 0.742266L7.12984 3.39227C6.51984 3.64227 5.95984 3.98227 5.43984 4.37227L2.94984 3.37227C2.88984 3.35227 2.82984 3.34227 2.76984 3.34227C2.59984 3.34227 2.42984 3.43227 2.33984 3.59227L0.339839 7.05227C0.209839 7.27226 0.26984 7.54227 0.45984 7.69227L2.56984 9.34227C2.52984 9.66227 2.49984 9.99227 2.49984 10.3223C2.49984 10.6523 2.52984 10.9823 2.56984 11.3023L0.45984 12.9523C0.26984 13.1023 0.219839 13.3723 0.339839 13.5923L2.33984 17.0523C2.42984 17.2123 2.59984 17.3023 2.77984 17.3023C2.83984 17.3023 2.89984 17.2923 2.94984 17.2723L5.43984 16.2723C5.95984 16.6723 6.51984 17.0023 7.12984 17.2523L7.50984 19.9023C7.53984 20.1423 7.74984 20.3223 7.99984 20.3223H11.9998C12.2498 20.3223 12.4598 20.1423 12.4898 19.9023L12.8698 17.2523C13.4798 17.0023 14.0398 16.6623 14.5598 16.2723L17.0498 17.2723C17.1098 17.2923 17.1698 17.3023 17.2298 17.3023C17.3998 17.3023 17.5698 17.2123 17.6598 17.0523L19.6598 13.5923C19.7798 13.3723 19.7298 13.1023 19.5398 12.9523L17.4298 11.3023ZM15.4498 9.59227C15.4898 9.90227 15.4998 10.1123 15.4998 10.3223C15.4998 10.5323 15.4798 10.7523 15.4498 11.0523L15.3098 12.1823L16.1998 12.8823L17.2798 13.7223L16.5798 14.9323L15.3098 14.4223L14.2698 14.0023L13.3698 14.6823C12.9398 15.0023 12.5298 15.2423 12.1198 15.4123L11.0598 15.8423L10.8998 16.9723L10.6998 18.3223H9.29984L9.10984 16.9723L8.94984 15.8423L7.88984 15.4123C7.45984 15.2323 7.05984 15.0023 6.65984 14.7023L5.74984 14.0023L4.68984 14.4323L3.41984 14.9423L2.71984 13.7323L3.79984 12.8923L4.68984 12.1923L4.54984 11.0623C4.51984 10.7523 4.49984 10.5223 4.49984 10.3223C4.49984 10.1223 4.51984 9.89227 4.54984 9.59227L4.68984 8.46227L3.79984 7.76227L2.71984 6.92227L3.41984 5.71227L4.68984 6.22227L5.72984 6.64227L6.62984 5.96227C7.05984 5.64227 7.46984 5.40227 7.87984 5.23227L8.93984 4.80227L9.09984 3.67227L9.29984 2.32227H10.6898L10.8798 3.67227L11.0398 4.80227L12.0998 5.23227C12.5298 5.41227 12.9298 5.64227 13.3298 5.94227L14.2398 6.64227L15.2998 6.21227L16.5698 5.70227L17.2698 6.91227L16.1998 7.76227L15.3098 8.46227L15.4498 9.59227ZM9.99984 6.32227C7.78984 6.32227 5.99984 8.11227 5.99984 10.3223C5.99984 12.5323 7.78984 14.3223 9.99984 14.3223C12.2098 14.3223 13.9998 12.5323 13.9998 10.3223C13.9998 8.11227 12.2098 6.32227 9.99984 6.32227ZM9.99984 12.3223C8.89984 12.3223 7.99984 11.4223 7.99984 10.3223C7.99984 9.22227 8.89984 8.32227 9.99984 8.32227C11.0998 8.32227 11.9998 9.22227 11.9998 10.3223C11.9998 11.4223 11.0998 12.3223 9.99984 12.3223Z"
                    fill="#747474"
                  />
                </svg>
              </div>
            <div class="settings-box" id="settingBox">
                <div class="settings-box__head">
                  <button class="settings-box__head-close" id="closeSettings">
                    <svg width="14" height="14" viewBox="0 0 14 14" fill="none" xmlns="http://www.w3.org/2000/svg">
                      <path d="M14 1.41L12.59 0L7 5.59L1.41 0L0 1.41L5.59 7L0 12.59L1.41 14L7 8.41L12.59 14L14 12.59L8.41 7L14 1.41Z" fill="black"/>
                      </svg>                      
                  </button>
                </div>
                <div class="settings-box__wrapper">
                  <div class="settings-box__fonts">
                    <h4 class="settings-box-title">Font Size</h4>
                    <ul class="settings-box__fonts__list">
                      <li class="settings-box__fonts__item" id="decreaseFont">A-</li>
                      <li class="settings-box__fonts__item" id="normalFont">A</li>
                      <li class="settings-box__fonts__item" id="increaseFont">A+</li>
                    </ul>
                  </div>
                  <div class="settings-box__colors">
                    <h4 class="settings-box-title">Colors</h4>
                    <ul class="settings-box__colors__list">
                      <li class="settings-box__colors__item" id="goldColor"></li>
                      <li class="settings-box__colors__item" id="redColor"></li>
                      <li class="settings-box__colors__item" id="greenColor"></li>
                      <li class="settings-box__colors__item" id="blackColor"></li>
                    </ul>
                  </div>
                  <div class="settings-box__theme">
                    <h4 class="settings-box-title">Light / Dark Theme</h4>
                    <div class="settings-box__theme__switch" id="switchTheme">
                      <span class="settings-box__theme__switch-theme "></span>
                      <span class="settings-box__theme__switch-text light">Light</span>
                      <span class="settings-box__theme__switch-text dark">Dark</span>

                    </div>
                  </div>
                </div>
            </div>
          </li>
         <li class="brand__item mx-4 active">
            <a href="./index.html" title="home">
              <svg id="home" width="16" height="16" viewBox="0 0 20 20">
                <path
                  d="M10 3.3884L15 8.06346V16.1773H13V9.94387H7V16.1773H5V8.06346L10 3.3884ZM10 0.59375L0 9.94387H3V18.2551H9V12.0217H11V18.2551H17V9.94387H20L10 0.59375Z"
                  fill="#747474"
                />
              </svg>
            </a>
          </li>
        </ul>
      </div>
      <nav class="nav" id="headerNavbar">
        <ul class="nav__list d-flex align-items-center p-3">
          <li class="nav__item mx-2">
            <a href="./about-us.html">About Us</a>
          </li>
          
          <li class="nav__item mx-2">
            <a href="./listed-experts.html">Approved Experts</a>
          </li>
          <li class="nav__item mx-2">
            <a href="./frc-information.html">FRC Information</a>
          </li>
          <li class="nav__item mx-2">
            <a href="./contact-us.html"> Contact US </a>
          </li>
        </ul>
        <ul class="nav__apps d-flex align-items-center">
          <li class="nav__apps-item">
            <a href="#">
              <svg
                width="24"
                height="24"
                viewBox="0 0 10 19"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M9.15979 10.6945L9.65564 7.3963H6.5537V5.25598C6.5537 4.35365 6.987 3.47413 8.37637 3.47413H9.78673V0.666225C9.78673 0.666225 8.50677 0.443359 7.28312 0.443359C4.72831 0.443359 3.05857 2.02293 3.05857 4.88256V7.3963H0.21875V10.6945H3.05857V18.6676C3.62799 18.7588 4.21162 18.8063 4.80615 18.8063C5.40068 18.8063 5.9843 18.7588 6.5537 18.6676V10.6945H9.15979Z"
                  fill="#FFFFFF"
                />
              </svg>
            </a>
          </li>
          <li class="nav__apps-item">
            <a href="#">
              <svg
                width="24"
                height="24"
                viewBox="0 0 18 16"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M5.66065 15.5702C12.4531 15.5702 16.1683 9.82925 16.1683 4.85068C16.1683 4.68764 16.1683 4.52531 16.1575 4.36371C16.8803 3.83036 17.5042 3.17005 18 2.41358C17.326 2.71825 16.611 2.91802 15.8789 3.00632C16.6496 2.53563 17.2269 1.79473 17.5025 0.922491C16.7776 1.3613 15.9844 1.6706 15.1574 1.83698C14.4592 1.07947 13.4839 0.649414 12.4647 0.649414C10.4368 0.649414 8.76821 2.35171 8.76821 4.42041C8.76821 4.7074 8.80035 4.9935 8.86391 5.27303C5.89609 5.12128 3.12711 3.68919 1.25279 1.33677C0.278121 3.04846 0.782437 5.26672 2.39614 6.36598C1.80851 6.34823 1.23349 6.18648 0.72 5.89443V5.94216C0.720492 7.72874 1.96618 9.28159 3.68279 9.63533C3.13914 9.78657 2.56859 9.80867 2.0153 9.69996C2.49789 11.2309 3.88951 12.2861 5.46553 12.3163C4.15807 13.3645 2.54204 13.9339 0.879117 13.9323C0.585281 13.9317 0.291727 13.9135 0 13.8779C1.6887 14.9834 3.65414 15.57 5.66065 15.5673"
                  fill="#FFFFFF"
                />
              </svg>
            </a>
          </li>
          <li class="nav__apps-item">
            <a href="#">
              <svg
                width="24"
                height="24"
                viewBox="0 0 16 17"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M8.01593 0.756836C5.93016 0.756836 5.66862 0.765855 4.84947 0.803984C4.03202 0.842051 3.47374 0.974476 2.98521 1.16817C2.48018 1.36839 2.05189 1.63629 1.62493 2.07185C1.19798 2.50741 0.935378 2.94434 0.739111 3.45955C0.549246 3.9579 0.419438 4.52744 0.382123 5.36136C0.344748 6.19703 0.335938 6.46384 0.335938 8.59166C0.335938 10.7195 0.344748 10.9863 0.382123 11.8219C0.419438 12.6559 0.549246 13.2254 0.739111 13.7237C0.935378 14.239 1.19798 14.6759 1.62493 15.1115C2.05189 15.547 2.48018 15.8149 2.98521 16.0152C3.47374 16.2088 4.03202 16.3413 4.84947 16.3793C5.66862 16.4174 5.93016 16.4265 8.01593 16.4265C10.1017 16.4265 10.3632 16.4174 11.1824 16.3793C11.9998 16.3413 12.5581 16.2088 13.0466 16.0152C13.5516 15.8149 13.9799 15.547 14.4069 15.1115C14.8338 14.6759 15.0964 14.239 15.2927 13.7237C15.4825 13.2254 15.6124 12.6559 15.6497 11.8219C15.687 10.9863 15.6959 10.7195 15.6959 8.59166C15.6959 6.46384 15.687 6.19703 15.6497 5.36136C15.6124 4.52744 15.4825 3.9579 15.2927 3.45955C15.0964 2.94434 14.8338 2.50741 14.4069 2.07185C13.9799 1.63629 13.5516 1.36839 13.0466 1.16817C12.5581 0.974476 11.9998 0.842051 11.1824 0.803984C10.3632 0.765855 10.1017 0.756836 8.01593 0.756836ZM8.01593 2.16854C10.0665 2.16854 10.3095 2.1765 11.1193 2.2142C11.8681 2.24906 12.2747 2.3767 12.5453 2.48396C12.9038 2.62609 13.1597 2.7959 13.4284 3.07005C13.6972 3.3442 13.8636 3.60522 14.0029 3.9709C14.1081 4.24698 14.2332 4.66183 14.2673 5.42571C14.3043 6.25186 14.3121 6.49967 14.3121 8.59166C14.3121 10.6836 14.3043 10.9314 14.2673 11.7576C14.2332 12.5215 14.1081 12.9363 14.0029 13.2124C13.8636 13.5781 13.6972 13.8391 13.4284 14.1132C13.1597 14.3874 12.9038 14.5572 12.5453 14.6993C12.2747 14.8066 11.8681 14.9343 11.1193 14.9691C10.3096 15.0068 10.0667 15.0148 8.01593 15.0148C5.96512 15.0148 5.72227 15.0068 4.91254 14.9691C4.16375 14.9343 3.7571 14.8066 3.48648 14.6993C3.128 14.5572 2.87216 14.3874 2.6034 14.1132C2.33467 13.8391 2.16822 13.5781 2.02893 13.2124C1.92375 12.9363 1.79864 12.5215 1.76447 11.7576C1.72752 10.9314 1.71971 10.6836 1.71971 8.59166C1.71971 6.49967 1.72752 6.25186 1.76447 5.42571C1.79864 4.66183 1.92375 4.24698 2.02893 3.9709C2.16822 3.60522 2.33467 3.3442 2.6034 3.07005C2.87216 2.7959 3.128 2.62609 3.48648 2.48396C3.7571 2.3767 4.16375 2.24906 4.91254 2.2142C5.72236 2.1765 5.96528 2.16854 8.01593 2.16854Z"
                  fill="#FFFFFF"
                />
                <path
                  d="M8.00628 11.2111C6.59242 11.2111 5.44628 10.0418 5.44628 8.59947C5.44628 7.15709 6.59242 5.98785 8.00628 5.98785C9.42012 5.98785 10.5663 7.15709 10.5663 8.59947C10.5663 10.0418 9.42012 11.2111 8.00628 11.2111ZM8.00628 4.57617C5.82817 4.57617 4.0625 6.37744 4.0625 8.59947C4.0625 10.8215 5.82817 12.6227 8.00628 12.6227C10.1844 12.6227 11.95 10.8215 11.95 8.59947C11.95 6.37744 10.1844 4.57617 8.00628 4.57617Z"
                  fill="#FFFFFF"
                />
                <path
                  d="M13.0424 4.40501C13.0424 4.92426 12.6298 5.34517 12.1208 5.34517C11.6118 5.34517 11.1992 4.92426 11.1992 4.40501C11.1992 3.88576 11.6118 3.46484 12.1208 3.46484C12.6298 3.46484 13.0424 3.88576 13.0424 4.40501Z"
                  fill="#FFFFFF"
                />
              </svg>
            </a>
          </li>
          <li class="nav__apps-item">
            <a href="#">
              <svg
                width="24"
                height="24"
                viewBox="0 0 18 14"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M17.8807 3.23276C17.8807 1.61884 16.717 0.32052 15.2791 0.32052C13.3315 0.227271 11.3451 0.191406 9.31663 0.191406C9.21116 0.191406 9.10569 0.191406 9.00022 0.191406C8.89475 0.191406 8.78928 0.191406 8.68381 0.191406C6.65881 0.191406 4.66897 0.227271 2.72131 0.32052C1.28694 0.32052 0.123266 1.62601 0.123266 3.23994C0.0353757 4.51673 -0.00329615 5.79353 0.000219473 7.07032C-0.00329615 8.34712 0.0353757 9.62391 0.119751 10.9043C0.119751 12.5182 1.28342 13.8273 2.7178 13.8273C4.76389 13.9241 6.86272 13.9672 8.9967 13.9636C11.1342 13.9708 13.226 13.9277 15.2756 13.8273C16.7135 13.8273 17.8772 12.5182 17.8772 10.9043C17.9615 9.62391 18.0002 8.34712 17.9967 7.06674C18.0037 5.78994 17.9651 4.51314 17.8807 3.23276ZM7.27756 10.5887V3.5412L12.3752 7.06315L7.27756 10.5887Z"
                  fill="#FFFFFF"
                />
              </svg>
            </a>
          </li>
          <li class="nav__apps-item">
            <a href="#">
              <svg
                width="24"
                height="24"
                viewBox="0 0 18 19"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M18 18.3371V11.5474C18 7.90922 16.0965 6.21639 13.5585 6.21639C11.5104 6.21639 10.5924 7.36579 10.0811 8.17261V6.4947H6.22238C6.27356 7.60623 6.22238 18.3371 6.22238 18.3371H10.0811V11.7235C10.0811 11.3706 10.1059 11.0166 10.2083 10.7641C10.4867 10.0565 11.1218 9.32431 12.1871 9.32431C13.5838 9.32431 14.1418 10.41 14.1418 12.0019V18.3376H18V18.3371ZM2.15719 4.87819C3.50213 4.87819 4.34081 3.96808 4.34081 2.8313C4.31606 1.66985 3.50269 0.786133 2.18306 0.786133C0.863438 0.786133 0 1.66927 0 2.8313C0 3.96808 0.837563 4.87819 2.133 4.87819H2.15719ZM4.08656 18.3371V6.4947H0.228375V18.3371H4.08656Z"
                  fill="#FFFFFF"
                />
              </svg>
            </a>
          </li>
        </ul>
      </nav>
	</header>	  -->
<div class="main-search" id="mainSearchBox">
      <div class="main-search__wrapper">
        <div class="main-search-close">
          <button id="closeMainSearchBox">
            <svg width="14" height="14" viewBox="0 0 14 14" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M14 1.41L12.59 0L7 5.59L1.41 0L0 1.41L5.59 7L0 12.59L1.41 14L7 8.41L12.59 14L14 12.59L8.41 7L14 1.41Z" fill="black"/>
              </svg> 
          </button>         
        </div>
        <form action="" class="main-search__form">
            <div class="main-search__form__field">
              <input type="search" name="search" id="search" placeholder="Search">
              <div class="main-search__form__action">
                <button class="main-search__form__action-button" type="submit">
                  <svg width="18" height="18" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12.5 11H11.71L11.43 10.73C12.41 9.59 13 8.11 13 6.5C13 2.91 10.09 0 6.5 0C2.91 0 0 2.91 0 6.5C0 10.09 2.91 13 6.5 13C8.11 13 9.59 12.41 10.73 11.43L11 11.71V12.5L16 17.49L17.49 16L12.5 11ZM6.5 11C4.01 11 2 8.99 2 6.5C2 4.01 4.01 2 6.5 2C8.99 2 11 4.01 11 6.5C11 8.99 8.99 11 6.5 11Z" fill="#747474"/>
                    </svg>                  
                </button>
              </div>
            </div>
         
        </form>
        <div class="main-search__popular">
          <h4 class="main-search-title">Popular Search</h4>
          <ul class="main-search__popular__list">
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 1</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 2</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 3</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 4</a>
            </li>
          </ul>
        </div>
        <div class="main-search__advanced">
          <div class="main-search__advanced-title">
            <a href="#">
             <a href="./advanced-search.html">Advanced Search </a>
              <svg width="24" height="15" viewBox="0 0 24 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M1 7.5H23M23 7.5L16.5 1M23 7.5L16.5 14" stroke="#4D4D4D" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
            </a>
          </div>
          <h4 class="main-search-title">User of advanced Search</h4>
          <p class="main-search__advanced-text">If you find that your search produced too many results, and you want to improve it, you can add other keywords to your search or use a keyword filter that filters the results, in a way to reflect more accurately the information you are searching for.</p>

        </div>
      </div>
    </div>
<div class="main-search" id="mainSearchBox">
      <div class="main-search__wrapper">
        <div class="main-search-close">
          <button id="closeMainSearchBox">
            <svg width="14" height="14" viewBox="0 0 14 14" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M14 1.41L12.59 0L7 5.59L1.41 0L0 1.41L5.59 7L0 12.59L1.41 14L7 8.41L12.59 14L14 12.59L8.41 7L14 1.41Z" fill="black"/>
              </svg> 
          </button>         
        </div>
        <form action="" class="main-search__form">
            <div class="main-search__form__field">
              <input type="search" name="search" id="search" placeholder="Search">
              <div class="main-search__form__action">
                <button class="main-search__form__action-button" type="submit">
                  <svg width="18" height="18" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12.5 11H11.71L11.43 10.73C12.41 9.59 13 8.11 13 6.5C13 2.91 10.09 0 6.5 0C2.91 0 0 2.91 0 6.5C0 10.09 2.91 13 6.5 13C8.11 13 9.59 12.41 10.73 11.43L11 11.71V12.5L16 17.49L17.49 16L12.5 11ZM6.5 11C4.01 11 2 8.99 2 6.5C2 4.01 4.01 2 6.5 2C8.99 2 11 4.01 11 6.5C11 8.99 8.99 11 6.5 11Z" fill="#747474"/>
                    </svg>                  
                </button>
              </div>
            </div>
         
        </form>
        <div class="main-search__popular">
          <h4 class="main-search-title">Popular Search</h4>
          <ul class="main-search__popular__list">
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 1</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 2</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 3</a>
            </li>
            <li class="main-search__popular__item">
              <a href="#">Popular Search Content 4</a>
            </li>
          </ul>
        </div>
        <div class="main-search__advanced">
          <div class="main-search__advanced-title">
            <a href="#">
             <a href="./advanced-search.html">Advanced Search </a>
              <svg width="24" height="15" viewBox="0 0 24 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M1 7.5H23M23 7.5L16.5 1M23 7.5L16.5 14" stroke="#4D4D4D" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
            </a>
          </div>
          <h4 class="main-search-title">User of advanced Search</h4>
          <p class="main-search__advanced-text">If you find that your search produced too many results, and you want to improve it, you can add other keywords to your search or use a keyword filter that filters the results, in a way to reflect more accurately the information you are searching for.</p>

        </div>
      </div>
    </div>
<ul class="main__links main__intro__tools" id="mainLinks">
      <li class="main__links-item" id="messagesIcon">
        <a href="./contact-us.html">
          <svg
            width="24"
            height="24"
            viewBox="0 0 20 20"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M13 2V9H3.17L2.58 9.59L2 10.17V2H13ZM14 0H1C0.45 0 0 0.45 0 1V15L4 11H14C14.55 11 15 10.55 15 10V1C15 0.45 14.55 0 14 0ZM19 4H17V13H4V15C4 15.55 4.45 16 5 16H16L20 20V5C20 4.45 19.55 4 19 4Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__links-item" id="helpIcon">
        <a href="./faqs.html">
          <svg
            width="24"
            height="24"
            viewBox="0 0 19 24"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M9.13158 23.0428V19.4901C4.1875 19.2336 0.25 15.1283 0.25 10.125C0.25 4.95395 4.45395 0.75 9.625 0.75C14.7961 0.75 19 4.95395 19 10.125C19 15.0099 15.6053 19.9243 10.5428 22.3618L9.13158 23.0428ZM9.625 2.72368C5.53947 2.72368 2.22368 6.03947 2.22368 10.125C2.22368 14.2105 5.53947 17.5263 9.625 17.5263H11.1053V19.7961C14.6974 17.5263 17.0263 13.7961 17.0263 10.125C17.0263 6.03947 13.7105 2.72368 9.625 2.72368ZM8.63816 14.0724H10.6118V16.0461H8.63816V14.0724ZM10.6118 12.5921H8.63816C8.63816 9.38487 11.5987 9.63158 11.5987 7.65789C11.5987 6.57237 10.7105 5.68421 9.625 5.68421C8.53947 5.68421 7.65132 6.57237 7.65132 7.65789H5.67763C5.67763 5.47697 7.44408 3.71053 9.625 3.71053C11.8059 3.71053 13.5724 5.47697 13.5724 7.65789C13.5724 10.125 10.6118 10.3717 10.6118 12.5921Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__links-item" id="shareIcon">
          <svg
            width="24"
            height="24"
            viewBox="0 0 19 21"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M15.875 14.6667C15.0833 14.6667 14.375 14.9792 13.8333 15.4687L6.40625 11.1458C6.45833 10.9062 6.5 10.6667 6.5 10.4167C6.5 10.1667 6.45833 9.92708 6.40625 9.6875L13.75 5.40625C14.3125 5.92708 15.0521 6.25 15.875 6.25C17.6042 6.25 19 4.85417 19 3.125C19 1.39583 17.6042 0 15.875 0C14.1458 0 12.75 1.39583 12.75 3.125C12.75 3.375 12.7917 3.61458 12.8437 3.85417L5.5 8.13542C4.9375 7.61458 4.19792 7.29167 3.375 7.29167C1.64583 7.29167 0.25 8.6875 0.25 10.4167C0.25 12.1458 1.64583 13.5417 3.375 13.5417C4.19792 13.5417 4.9375 13.2187 5.5 12.6979L12.9167 17.0312C12.8646 17.25 12.8333 17.4792 12.8333 17.7083C12.8333 19.3854 14.1979 20.75 15.875 20.75C17.5521 20.75 18.9167 19.3854 18.9167 17.7083C18.9167 16.0312 17.5521 14.6667 15.875 14.6667ZM15.875 2.08333C16.4479 2.08333 16.9167 2.55208 16.9167 3.125C16.9167 3.69792 16.4479 4.16667 15.875 4.16667C15.3021 4.16667 14.8333 3.69792 14.8333 3.125C14.8333 2.55208 15.3021 2.08333 15.875 2.08333ZM3.375 11.4583C2.80208 11.4583 2.33333 10.9896 2.33333 10.4167C2.33333 9.84375 2.80208 9.375 3.375 9.375C3.94792 9.375 4.41667 9.84375 4.41667 10.4167C4.41667 10.9896 3.94792 11.4583 3.375 11.4583ZM15.875 18.7708C15.3021 18.7708 14.8333 18.3021 14.8333 17.7292C14.8333 17.1562 15.3021 16.6875 15.875 16.6875C16.4479 16.6875 16.9167 17.1562 16.9167 17.7292C16.9167 18.3021 16.4479 18.7708 15.875 18.7708Z"
              fill="#333333"
            />
          </svg>
          <div class="social-share" id="socialShare">
            <ul class="social-share-list" id="">
              <li class="social-share-item">
                  <a href="#" title="Facebook">
                    <svg width="24" height="24" viewBox="0 0 10 19" fill="none" xmlns="http://www.w3.org/2000/svg">
                      <path d="M9.15979 10.6945L9.65564 7.3963H6.5537V5.25598C6.5537 4.35365 6.987 3.47413 8.37637 3.47413H9.78673V0.666225C9.78673 0.666225 8.50677 0.443359 7.28312 0.443359C4.72831 0.443359 3.05857 2.02293 3.05857 4.88256V7.3963H0.21875V10.6945H3.05857V18.6676C3.62799 18.7588 4.21162 18.8063 4.80615 18.8063C5.40068 18.8063 5.9843 18.7588 6.5537 18.6676V10.6945H9.15979Z" fill="#b58a35"></path>
                    </svg>
                  </a>
              </li>
              <li class="social-share-item">
                <a href="#" title="twitter">
                  <svg width="24" height="24" viewBox="0 0 18 16" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M5.66065 15.5702C12.4531 15.5702 16.1683 9.82925 16.1683 4.85068C16.1683 4.68764 16.1683 4.52531 16.1575 4.36371C16.8803 3.83036 17.5042 3.17005 18 2.41358C17.326 2.71825 16.611 2.91802 15.8789 3.00632C16.6496 2.53563 17.2269 1.79473 17.5025 0.922491C16.7776 1.3613 15.9844 1.6706 15.1574 1.83698C14.4592 1.07947 13.4839 0.649414 12.4647 0.649414C10.4368 0.649414 8.76821 2.35171 8.76821 4.42041C8.76821 4.7074 8.80035 4.9935 8.86391 5.27303C5.89609 5.12128 3.12711 3.68919 1.25279 1.33677C0.278121 3.04846 0.782437 5.26672 2.39614 6.36598C1.80851 6.34823 1.23349 6.18648 0.72 5.89443V5.94216C0.720492 7.72874 1.96618 9.28159 3.68279 9.63533C3.13914 9.78657 2.56859 9.80867 2.0153 9.69996C2.49789 11.2309 3.88951 12.2861 5.46553 12.3163C4.15807 13.3645 2.54204 13.9339 0.879117 13.9323C0.585281 13.9317 0.291727 13.9135 0 13.8779C1.6887 14.9834 3.65414 15.57 5.66065 15.5673" fill="#b58a35"></path>
                  </svg>
                </a>
            </li>
            <li class="social-share-item">
              <a href="#" title="Instagram">
                <svg width="24" height="24" viewBox="0 0 16 17" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <path d="M8.01593 0.756836C5.93016 0.756836 5.66862 0.765855 4.84947 0.803984C4.03202 0.842051 3.47374 0.974476 2.98521 1.16817C2.48018 1.36839 2.05189 1.63629 1.62493 2.07185C1.19798 2.50741 0.935378 2.94434 0.739111 3.45955C0.549246 3.9579 0.419438 4.52744 0.382123 5.36136C0.344748 6.19703 0.335938 6.46384 0.335938 8.59166C0.335938 10.7195 0.344748 10.9863 0.382123 11.8219C0.419438 12.6559 0.549246 13.2254 0.739111 13.7237C0.935378 14.239 1.19798 14.6759 1.62493 15.1115C2.05189 15.547 2.48018 15.8149 2.98521 16.0152C3.47374 16.2088 4.03202 16.3413 4.84947 16.3793C5.66862 16.4174 5.93016 16.4265 8.01593 16.4265C10.1017 16.4265 10.3632 16.4174 11.1824 16.3793C11.9998 16.3413 12.5581 16.2088 13.0466 16.0152C13.5516 15.8149 13.9799 15.547 14.4069 15.1115C14.8338 14.6759 15.0964 14.239 15.2927 13.7237C15.4825 13.2254 15.6124 12.6559 15.6497 11.8219C15.687 10.9863 15.6959 10.7195 15.6959 8.59166C15.6959 6.46384 15.687 6.19703 15.6497 5.36136C15.6124 4.52744 15.4825 3.9579 15.2927 3.45955C15.0964 2.94434 14.8338 2.50741 14.4069 2.07185C13.9799 1.63629 13.5516 1.36839 13.0466 1.16817C12.5581 0.974476 11.9998 0.842051 11.1824 0.803984C10.3632 0.765855 10.1017 0.756836 8.01593 0.756836ZM8.01593 2.16854C10.0665 2.16854 10.3095 2.1765 11.1193 2.2142C11.8681 2.24906 12.2747 2.3767 12.5453 2.48396C12.9038 2.62609 13.1597 2.7959 13.4284 3.07005C13.6972 3.3442 13.8636 3.60522 14.0029 3.9709C14.1081 4.24698 14.2332 4.66183 14.2673 5.42571C14.3043 6.25186 14.3121 6.49967 14.3121 8.59166C14.3121 10.6836 14.3043 10.9314 14.2673 11.7576C14.2332 12.5215 14.1081 12.9363 14.0029 13.2124C13.8636 13.5781 13.6972 13.8391 13.4284 14.1132C13.1597 14.3874 12.9038 14.5572 12.5453 14.6993C12.2747 14.8066 11.8681 14.9343 11.1193 14.9691C10.3096 15.0068 10.0667 15.0148 8.01593 15.0148C5.96512 15.0148 5.72227 15.0068 4.91254 14.9691C4.16375 14.9343 3.7571 14.8066 3.48648 14.6993C3.128 14.5572 2.87216 14.3874 2.6034 14.1132C2.33467 13.8391 2.16822 13.5781 2.02893 13.2124C1.92375 12.9363 1.79864 12.5215 1.76447 11.7576C1.72752 10.9314 1.71971 10.6836 1.71971 8.59166C1.71971 6.49967 1.72752 6.25186 1.76447 5.42571C1.79864 4.66183 1.92375 4.24698 2.02893 3.9709C2.16822 3.60522 2.33467 3.3442 2.6034 3.07005C2.87216 2.7959 3.128 2.62609 3.48648 2.48396C3.7571 2.3767 4.16375 2.24906 4.91254 2.2142C5.72236 2.1765 5.96528 2.16854 8.01593 2.16854Z" fill="#333333"></path>
                  <path d="M8.00628 11.2111C6.59242 11.2111 5.44628 10.0418 5.44628 8.59947C5.44628 7.15709 6.59242 5.98785 8.00628 5.98785C9.42012 5.98785 10.5663 7.15709 10.5663 8.59947C10.5663 10.0418 9.42012 11.2111 8.00628 11.2111ZM8.00628 4.57617C5.82817 4.57617 4.0625 6.37744 4.0625 8.59947C4.0625 10.8215 5.82817 12.6227 8.00628 12.6227C10.1844 12.6227 11.95 10.8215 11.95 8.59947C11.95 6.37744 10.1844 4.57617 8.00628 4.57617Z" fill="#333333"></path>
                  <path d="M13.0424 4.40501C13.0424 4.92426 12.6298 5.34517 12.1208 5.34517C11.6118 5.34517 11.1992 4.92426 11.1992 4.40501C11.1992 3.88576 11.6118 3.46484 12.1208 3.46484C12.6298 3.46484 13.0424 3.88576 13.0424 4.40501Z" fill="#b58a35"></path>
                </svg>
              </a>
            </li>
            <li class="social-share-item">
              <a href="#" title="Email">
                <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" version="1.1" width="24" height="24" viewBox="0 0 256 256" xml:space="preserve">
                  <desc>Created with Fabric.js 1.7.22</desc>
                  <defs>
                  </defs>
                  <g transform="translate(128 128) scale(0.72 0.72)" style="">
                    <g style="stroke: none; stroke-width: 0; stroke-dasharray: none; stroke-linecap: butt; stroke-linejoin: miter; stroke-miterlimit: 10; fill: none; fill-rule: nonzero; opacity: 1;" transform="translate(-175.05 -175.05000000000004) scale(3.89 3.89)" >
                    <path d="M 45 51.648 l 45 -27.845 v -6.422 c 0 -1.595 -1.293 -2.887 -2.887 -2.887 H 2.887 C 1.293 14.494 0 15.786 0 17.381 v 6.422 L 45 51.648 z" style="stroke: none; stroke-width: 1; stroke-dasharray: none; stroke-linecap: butt; stroke-linejoin: miter; stroke-miterlimit: 10; fill: #b58a35; fill-rule: nonzero; opacity: 1;" transform=" matrix(1 0 0 1 0 0) " stroke-linecap="round" />
                    <path d="M 45.789 54.688 c -0.011 0.007 -0.023 0.008 -0.033 0.015 c -0.08 0.047 -0.166 0.08 -0.253 0.111 c -0.04 0.014 -0.077 0.035 -0.118 0.046 c -0.115 0.031 -0.233 0.045 -0.353 0.048 c -0.011 0 -0.021 0.004 -0.031 0.004 c 0 0 -0.001 0 -0.001 0 s -0.001 0 -0.001 0 c -0.011 0 -0.021 -0.004 -0.031 -0.004 c -0.119 -0.003 -0.238 -0.018 -0.353 -0.048 c -0.04 -0.011 -0.078 -0.032 -0.118 -0.046 c -0.087 -0.031 -0.172 -0.064 -0.253 -0.111 c -0.011 -0.006 -0.023 -0.008 -0.033 -0.015 L 0 27.331 v 45.289 c 0 1.594 1.293 2.887 2.887 2.887 h 84.226 c 1.594 0 2.887 -1.293 2.887 -2.887 V 27.331 L 45.789 54.688 z" style="stroke: none; stroke-width: 1; stroke-dasharray: none; stroke-linecap: butt; stroke-linejoin: miter; stroke-miterlimit: 10; fill: #b58a35; fill-rule: nonzero; opacity: 1;" transform=" matrix(1 0 0 1 0 0) " stroke-linecap="round" />
                  </g>
                  </g>
                  </svg>
              </a>
            </li>
    
          </ul>
          </div>
       
      </li>
      <li class="main__intro__links-item" id="printIcon">
          <svg
            width="24"
            height="24"
            viewBox="0 0 19 18"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M16.1875 4.9375H15.25V0.25H4V4.9375H3.0625C1.50625 4.9375 0.25 6.19375 0.25 7.75V13.375H4V17.125H15.25V13.375H19V7.75C19 6.19375 17.7437 4.9375 16.1875 4.9375ZM5.875 2.125H13.375V4.9375H5.875V2.125ZM13.375 13.375V15.25H5.875V11.5H13.375V13.375ZM15.25 11.5V9.625H4V11.5H2.125V7.75C2.125 7.23437 2.54687 6.8125 3.0625 6.8125H16.1875C16.7031 6.8125 17.125 7.23437 17.125 7.75V11.5H15.25Z"
              fill="#333333"
            />
            <path
              d="M15.25 9.15625C15.7678 9.15625 16.1875 8.73652 16.1875 8.21875C16.1875 7.70098 15.7678 7.28125 15.25 7.28125C14.7322 7.28125 14.3125 7.70098 14.3125 8.21875C14.3125 8.73652 14.7322 9.15625 15.25 9.15625Z"
              fill="#333333"
            />
          </svg>
      </li>
      <li class="main__intro__links-item" id="copyIcon">
          <svg
            width="24"
            height="24"
            viewBox="0 0 18 21"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M13.1447 0H2.09211C1.07895 0 0.25 0.828947 0.25 1.84211V14.7368H2.09211V1.84211H13.1447V0ZM15.9079 3.68421H5.77632C4.76316 3.68421 3.93421 4.51316 3.93421 5.52632V18.4211C3.93421 19.4342 4.76316 20.2632 5.77632 20.2632H15.9079C16.9211 20.2632 17.75 19.4342 17.75 18.4211V5.52632C17.75 4.51316 16.9211 3.68421 15.9079 3.68421ZM15.9079 18.4211H5.77632V5.52632H15.9079V18.4211Z"
              fill="#333333"
            />
          </svg>
      </li>
      <li class="main__intro__links-item" id="happinessIcon"  data-toggle="modal"
      data-target="#happinessModal">
          <svg
            width="24"
            height="24"
            viewBox="0 0 24 24"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M15.5 11C16.3284 11 17 10.3284 17 9.5C17 8.67157 16.3284 8 15.5 8C14.6716 8 14 8.67157 14 9.5C14 10.3284 14.6716 11 15.5 11Z"
              fill="#333333"
            />
            <path
              d="M8.5 11C9.32843 11 10 10.3284 10 9.5C10 8.67157 9.32843 8 8.5 8C7.67157 8 7 8.67157 7 9.5C7 10.3284 7.67157 11 8.5 11Z"
              fill="#333333"
            />
            <path
              d="M12 16C10.52 16 9.25 15.19 8.55 14H6.88C7.68 16.05 9.67 17.5 12 17.5C14.33 17.5 16.32 16.05 17.12 14H15.45C14.76 15.19 13.48 16 12 16ZM11.99 2C6.47 2 2 6.48 2 12C2 17.52 6.47 22 11.99 22C17.52 22 22 17.52 22 12C22 6.48 17.52 2 11.99 2ZM12 20C7.58 20 4 16.42 4 12C4 7.58 7.58 4 12 4C16.42 4 20 7.58 20 12C20 16.42 16.42 20 12 20Z"
              fill="#333333"
            />
          </svg>
      </li>
      <!-- <li class="main__intro__links-item" id="notificationsIcon">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 16 20"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M8 20C9.1 20 10 19.1 10 18H6C6 19.1 6.9 20 8 20ZM14 14V9C14 5.93 12.37 3.36 9.5 2.68V2C9.5 1.17 8.83 0.5 8 0.5C7.17 0.5 6.5 1.17 6.5 2V2.68C3.64 3.36 2 5.92 2 9V14L0 16V17H16V16L14 14ZM12 15H4V9C4 6.52 5.51 4.5 8 4.5C10.49 4.5 12 6.52 12 9V15Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li> -->
    </ul>	
<ul class="main__apps">
      <li class="main__intro__apps-facebook main__intro__links-item">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 10 19"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M9.15979 10.6945L9.65564 7.3963H6.5537V5.25598C6.5537 4.35365 6.987 3.47413 8.37637 3.47413H9.78673V0.666225C9.78673 0.666225 8.50677 0.443359 7.28312 0.443359C4.72831 0.443359 3.05857 2.02293 3.05857 4.88256V7.3963H0.21875V10.6945H3.05857V18.6676C3.62799 18.7588 4.21162 18.8063 4.80615 18.8063C5.40068 18.8063 5.9843 18.7588 6.5537 18.6676V10.6945H9.15979Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__apps-twitter main__intro__links-item">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 18 16"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M5.66065 15.5702C12.4531 15.5702 16.1683 9.82925 16.1683 4.85068C16.1683 4.68764 16.1683 4.52531 16.1575 4.36371C16.8803 3.83036 17.5042 3.17005 18 2.41358C17.326 2.71825 16.611 2.91802 15.8789 3.00632C16.6496 2.53563 17.2269 1.79473 17.5025 0.922491C16.7776 1.3613 15.9844 1.6706 15.1574 1.83698C14.4592 1.07947 13.4839 0.649414 12.4647 0.649414C10.4368 0.649414 8.76821 2.35171 8.76821 4.42041C8.76821 4.7074 8.80035 4.9935 8.86391 5.27303C5.89609 5.12128 3.12711 3.68919 1.25279 1.33677C0.278121 3.04846 0.782437 5.26672 2.39614 6.36598C1.80851 6.34823 1.23349 6.18648 0.72 5.89443V5.94216C0.720492 7.72874 1.96618 9.28159 3.68279 9.63533C3.13914 9.78657 2.56859 9.80867 2.0153 9.69996C2.49789 11.2309 3.88951 12.2861 5.46553 12.3163C4.15807 13.3645 2.54204 13.9339 0.879117 13.9323C0.585281 13.9317 0.291727 13.9135 0 13.8779C1.6887 14.9834 3.65414 15.57 5.66065 15.5673"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__apps-instagram main__intro__links-item">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 16 17"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M8.01593 0.756836C5.93016 0.756836 5.66862 0.765855 4.84947 0.803984C4.03202 0.842051 3.47374 0.974476 2.98521 1.16817C2.48018 1.36839 2.05189 1.63629 1.62493 2.07185C1.19798 2.50741 0.935378 2.94434 0.739111 3.45955C0.549246 3.9579 0.419438 4.52744 0.382123 5.36136C0.344748 6.19703 0.335938 6.46384 0.335938 8.59166C0.335938 10.7195 0.344748 10.9863 0.382123 11.8219C0.419438 12.6559 0.549246 13.2254 0.739111 13.7237C0.935378 14.239 1.19798 14.6759 1.62493 15.1115C2.05189 15.547 2.48018 15.8149 2.98521 16.0152C3.47374 16.2088 4.03202 16.3413 4.84947 16.3793C5.66862 16.4174 5.93016 16.4265 8.01593 16.4265C10.1017 16.4265 10.3632 16.4174 11.1824 16.3793C11.9998 16.3413 12.5581 16.2088 13.0466 16.0152C13.5516 15.8149 13.9799 15.547 14.4069 15.1115C14.8338 14.6759 15.0964 14.239 15.2927 13.7237C15.4825 13.2254 15.6124 12.6559 15.6497 11.8219C15.687 10.9863 15.6959 10.7195 15.6959 8.59166C15.6959 6.46384 15.687 6.19703 15.6497 5.36136C15.6124 4.52744 15.4825 3.9579 15.2927 3.45955C15.0964 2.94434 14.8338 2.50741 14.4069 2.07185C13.9799 1.63629 13.5516 1.36839 13.0466 1.16817C12.5581 0.974476 11.9998 0.842051 11.1824 0.803984C10.3632 0.765855 10.1017 0.756836 8.01593 0.756836ZM8.01593 2.16854C10.0665 2.16854 10.3095 2.1765 11.1193 2.2142C11.8681 2.24906 12.2747 2.3767 12.5453 2.48396C12.9038 2.62609 13.1597 2.7959 13.4284 3.07005C13.6972 3.3442 13.8636 3.60522 14.0029 3.9709C14.1081 4.24698 14.2332 4.66183 14.2673 5.42571C14.3043 6.25186 14.3121 6.49967 14.3121 8.59166C14.3121 10.6836 14.3043 10.9314 14.2673 11.7576C14.2332 12.5215 14.1081 12.9363 14.0029 13.2124C13.8636 13.5781 13.6972 13.8391 13.4284 14.1132C13.1597 14.3874 12.9038 14.5572 12.5453 14.6993C12.2747 14.8066 11.8681 14.9343 11.1193 14.9691C10.3096 15.0068 10.0667 15.0148 8.01593 15.0148C5.96512 15.0148 5.72227 15.0068 4.91254 14.9691C4.16375 14.9343 3.7571 14.8066 3.48648 14.6993C3.128 14.5572 2.87216 14.3874 2.6034 14.1132C2.33467 13.8391 2.16822 13.5781 2.02893 13.2124C1.92375 12.9363 1.79864 12.5215 1.76447 11.7576C1.72752 10.9314 1.71971 10.6836 1.71971 8.59166C1.71971 6.49967 1.72752 6.25186 1.76447 5.42571C1.79864 4.66183 1.92375 4.24698 2.02893 3.9709C2.16822 3.60522 2.33467 3.3442 2.6034 3.07005C2.87216 2.7959 3.128 2.62609 3.48648 2.48396C3.7571 2.3767 4.16375 2.24906 4.91254 2.2142C5.72236 2.1765 5.96528 2.16854 8.01593 2.16854Z"
              fill="#333333"
            />
            <path
              d="M8.00628 11.2111C6.59242 11.2111 5.44628 10.0418 5.44628 8.59947C5.44628 7.15709 6.59242 5.98785 8.00628 5.98785C9.42012 5.98785 10.5663 7.15709 10.5663 8.59947C10.5663 10.0418 9.42012 11.2111 8.00628 11.2111ZM8.00628 4.57617C5.82817 4.57617 4.0625 6.37744 4.0625 8.59947C4.0625 10.8215 5.82817 12.6227 8.00628 12.6227C10.1844 12.6227 11.95 10.8215 11.95 8.59947C11.95 6.37744 10.1844 4.57617 8.00628 4.57617Z"
              fill="#333333"
            />
            <path
              d="M13.0424 4.40501C13.0424 4.92426 12.6298 5.34517 12.1208 5.34517C11.6118 5.34517 11.1992 4.92426 11.1992 4.40501C11.1992 3.88576 11.6118 3.46484 12.1208 3.46484C12.6298 3.46484 13.0424 3.88576 13.0424 4.40501Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__apps-youtube main__intro__links-item">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 18 14"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M17.8807 3.23276C17.8807 1.61884 16.717 0.32052 15.2791 0.32052C13.3315 0.227271 11.3451 0.191406 9.31663 0.191406C9.21116 0.191406 9.10569 0.191406 9.00022 0.191406C8.89475 0.191406 8.78928 0.191406 8.68381 0.191406C6.65881 0.191406 4.66897 0.227271 2.72131 0.32052C1.28694 0.32052 0.123266 1.62601 0.123266 3.23994C0.0353757 4.51673 -0.00329615 5.79353 0.000219473 7.07032C-0.00329615 8.34712 0.0353757 9.62391 0.119751 10.9043C0.119751 12.5182 1.28342 13.8273 2.7178 13.8273C4.76389 13.9241 6.86272 13.9672 8.9967 13.9636C11.1342 13.9708 13.226 13.9277 15.2756 13.8273C16.7135 13.8273 17.8772 12.5182 17.8772 10.9043C17.9615 9.62391 18.0002 8.34712 17.9967 7.06674C18.0037 5.78994 17.9651 4.51314 17.8807 3.23276ZM7.27756 10.5887V3.5412L12.3752 7.06315L7.27756 10.5887Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
      <li class="main__intro__apps-linkedin main__intro__links-item">
        <a href="#">
          <svg
            width="24"
            height="24"
            viewBox="0 0 18 19"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M18 18.3371V11.5474C18 7.90922 16.0965 6.21639 13.5585 6.21639C11.5104 6.21639 10.5924 7.36579 10.0811 8.17261V6.4947H6.22238C6.27356 7.60623 6.22238 18.3371 6.22238 18.3371H10.0811V11.7235C10.0811 11.3706 10.1059 11.0166 10.2083 10.7641C10.4867 10.0565 11.1218 9.32431 12.1871 9.32431C13.5838 9.32431 14.1418 10.41 14.1418 12.0019V18.3376H18V18.3371ZM2.15719 4.87819C3.50213 4.87819 4.34081 3.96808 4.34081 2.8313C4.31606 1.66985 3.50269 0.786133 2.18306 0.786133C0.863438 0.786133 0 1.66927 0 2.8313C0 3.96808 0.837563 4.87819 2.133 4.87819H2.15719ZM4.08656 18.3371V6.4947H0.228375V18.3371H4.08656Z"
              fill="#333333"
            />
          </svg>
        </a>
      </li>
    </ul>			
	<section id="content">
		<h2 class="hide-accessible" role="heading" aria-level="1">${the_title}</h2>

		<#if selectable>
			<@liferay_util["include"] page=content_include />
		<#else>
			${portletDisplay.recycle()}

			${portletDisplay.setTitle(the_title)}

			<@liferay_theme["wrap-portlet"] page="portlet.ftl">
				<@liferay_util["include"] page=content_include />
			</@>
		</#if>
		
    

    
    
    <main class="main">
      <section class="banner">
       
        <div
          id="bannerCarousel"
          class="banner__carousel carousel slide"
          data-ride="carousel"
          data-interval="false"
        >
          <ol class="banner__carousel-indicators carousel-indicators">
            <li
              data-target="#bannerCarousel"
              data-slide-to="0"
              class="active"
            ></li>
            <li data-target="#bannerCarousel" data-slide-to="1"></li>
            <li data-target="#bannerCarousel" data-slide-to="2"></li>
          </ol>
          <div class="banner__carousel-inner carousel-inner">
            <div class="banner__carousel-item carousel-item active">
              <img
                class="d-block w-100"
                src="${images_folder}/frc/assets/images/banner.jpg"
                alt="First slide"
              />
            </div>
            <div class="banner__carousel-item carousel-item">
              <img
                class="d-block w-100"
                src="${images_folder}/frc/assets/images/banner.jpg"
                alt="Second slide"
              />
            </div>
            <div class="banner__carousel-item carousel-item">
              <img
                class="d-block w-100"
                src="${images_folder}/frc/assets/images/banner.jpg"
                alt="Third slide"
              />
            </div>
          </div>
          <div class="banner__info">
            <span class="banner__info-subtitle">SUBTITLE</span>
            <h1 class="banner__heading">
              Show Home Page <span>Banner Title</span>
            </h1>
            <p class="banner__description">
              Preserving the documentary heritage to provide decision makers and
              public with trusted information and to enhance civic spirit and
              national identity.
            </p>

            <div class="d-flex">
              <a
                href="./about-us.html"
                class="frc-btn banner__button frc-btn--primary"
              >
                <span> Explore More </span>
                <svg
                  id="rightArrow"
                  width="12"
                  height="12"
                  viewBox="0 0 12 12"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                    fill="white"
                  />
                </svg>
              </a>
            </div>
            <div class="banner__carousel-controls d-flex">
              <a
                class="banner__carousel-control-prev carousel-control-prev"
                href="#bannerCarousel"
                role="button"
                data-slide="prev"
              >
                <svg
                  id="chevronLeft"
                  width="13"
                  height="13"
                  viewBox="0 0 9 15"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M7 13L2 7.5L7 2"
                    stroke="white"
                    stroke-width="2.5"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  />
                </svg>
              </a>
              <a
                class="banner__carousel-control-next carousel-control-next"
                href="#bannerCarousel"
                role="button"
                data-slide="next"
              >
                <svg
                  id="chevronRight"
                  width="13"
                  height="13"
                  viewBox="0 0 9 15"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M2 13L7 7.5L2 2"
                    stroke="white"
                    stroke-width="2.5"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  />
                </svg>
              </a>
            </div>
          </div>
        </div>
      </section>

      <section data-aos="fade-up" class="about-us d-flex" id="HomeAboutSection">
        <div data-aos="fade-right" class="about-us__left-side">
          <div class="about-us__header">
            <h2 class="about-us__heading">About Us</h2>
            <p class="about-us__description">
              Preserving the documentary heritage to provide decision makers and
              public wit
            </p>
          </div>

          <ul class="about-us__tabs d-flex flex-column" id="homeAboutTabs">
            <li class="about-us__tab-item active" data-target="frc-committee">
              FRC Committee
            </li>
            <li class="about-us__tab-item" data-target="frc-members">
              FRC Members
            </li>
            <li class="about-us__tab-item" data-target="frc-sub-committee">
              FRC Sub Committees
            </li>
            <li class="about-us__tab-item" data-target="frc-frc">
              Financial Reorganization Secretary
            </li>
            <li class="about-us__tab-item" data-target="our-partners">
              Our Partners
            </li>
          </ul>
          <div class="about-us__scroll-icons">
            <div
              id="leftScrollArrow"
              class="about-us__scroll-icons-left hidden"
            >
            <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
            </svg>
            </div>
            <div id="rightScrollArrow" class="about-us__scroll-icons-right">
              <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
              </svg>
            </div>
          </div>
        </div>
        <div class="about-us__right-side tab-content" id="homeAboutContent">
          <div class="loading__spinner" id="loadingSpinnerAbout">
            <div id="loading"></div>
          </div>
          <div
            class="about-us__cards d-flex flex-wrap tab-pane active"
            id="frc-committee"
          >
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="building"
                width="26"
                height="22"
                viewBox="0 0 26 22"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M0.966797 9.82008V21.3352H6.61365V14.4261H11.1311V21.3352H16.778V9.82008L8.87239 4.0625L0.966797 9.82008Z"
                  fill="#040503"
                />
                <path
                  d="M11.1309 0.607422V2.87591L19.0365 8.63348V9.81954H21.2952V12.1226H19.0365V14.4256H21.2952V16.7286H19.0365V21.3347H25.8127V0.607422H11.1309ZM21.2952 7.51651H19.0365V5.21348H21.2952V7.51651Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Establishments</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./establishment.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="map"
                width="24"
                height="24"
                viewBox="0 0 24 24"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M22.9041 0L22.6949 0.04L15.7118 2.8L7.86568 0L0.4903 2.53333C0.215685 2.62667 0.0195312 2.86667 0.0195312 3.17333V23.3333C0.0195312 23.7067 0.307224 24 0.673377 24L0.882608 23.96L7.86568 21.2L15.7118 24L23.0872 21.4667C23.3618 21.3733 23.558 21.1333 23.558 20.8267V0.666667C23.558 0.293333 23.2703 0 22.9041 0ZM15.7118 21.3333L7.86568 18.52V2.66667L15.7118 5.48V21.3333Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Fields</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./fields.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="tasks"
                width="24"
                height="27"
                viewBox="0 0 24 27"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M20.9231 3.00065H15.4569C14.9077 1.45398 13.4692 0.333984 11.7692 0.333984C10.0692 0.333984 8.63077 1.45398 8.08154 3.00065H2.61538C1.17692 3.00065 0 4.20065 0 5.66732V24.334C0 25.8006 1.17692 27.0006 2.61538 27.0006H20.9231C22.3615 27.0006 23.5385 25.8006 23.5385 24.334V5.66732C23.5385 4.20065 22.3615 3.00065 20.9231 3.00065ZM11.7692 3.00065C12.4885 3.00065 13.0769 3.60065 13.0769 4.33398C13.0769 5.06732 12.4885 5.66732 11.7692 5.66732C11.05 5.66732 10.4615 5.06732 10.4615 4.33398C10.4615 3.60065 11.05 3.00065 11.7692 3.00065ZM14.3846 21.6673H5.23077V19.0007H14.3846V21.6673ZM18.3077 16.334H5.23077V13.6673H18.3077V16.334ZM18.3077 11.0007H5.23077V8.33398H18.3077V11.0007Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Task</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./task.html">Details</a>
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="flag"
                width="21"
                height="23"
                viewBox="0 0 21 23"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M12.9075 3.00065L12.3845 0.333984H0.615234V23.0007H3.23062V13.6673H10.5537L11.0768 16.334H20.2306V3.00065H12.9075Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Vision and Mission</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./mission-vision.html"
                >Details</a
              >
            </div>
          </div>
          <div
            class="about-us__cards d-flex flex-wrap tab-pane"
            id="frc-members"
          >
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="building"
                width="26"
                height="22"
                viewBox="0 0 26 22"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M0.966797 9.82008V21.3352H6.61365V14.4261H11.1311V21.3352H16.778V9.82008L8.87239 4.0625L0.966797 9.82008Z"
                  fill="#040503"
                />
                <path
                  d="M11.1309 0.607422V2.87591L19.0365 8.63348V9.81954H21.2952V12.1226H19.0365V14.4256H21.2952V16.7286H19.0365V21.3347H25.8127V0.607422H11.1309ZM21.2952 7.51651H19.0365V5.21348H21.2952V7.51651Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Establishments</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./establishment.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="map"
                width="24"
                height="24"
                viewBox="0 0 24 24"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M22.9041 0L22.6949 0.04L15.7118 2.8L7.86568 0L0.4903 2.53333C0.215685 2.62667 0.0195312 2.86667 0.0195312 3.17333V23.3333C0.0195312 23.7067 0.307224 24 0.673377 24L0.882608 23.96L7.86568 21.2L15.7118 24L23.0872 21.4667C23.3618 21.3733 23.558 21.1333 23.558 20.8267V0.666667C23.558 0.293333 23.2703 0 22.9041 0ZM15.7118 21.3333L7.86568 18.52V2.66667L15.7118 5.48V21.3333Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Fields</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./fields.html"
                >Details</a
              >
            </div>

            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="flag"
                width="21"
                height="23"
                viewBox="0 0 21 23"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M12.9075 3.00065L12.3845 0.333984H0.615234V23.0007H3.23062V13.6673H10.5537L11.0768 16.334H20.2306V3.00065H12.9075Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Vision and Mission</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./mission-vision.html"
                >Details</a
              >
            </div>
          </div>
          <div
            class="about-us__cards d-flex flex-wrap tab-pane"
            id="frc-sub-committee"
          >
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="tasks"
                width="24"
                height="27"
                viewBox="0 0 24 27"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M20.9231 3.00065H15.4569C14.9077 1.45398 13.4692 0.333984 11.7692 0.333984C10.0692 0.333984 8.63077 1.45398 8.08154 3.00065H2.61538C1.17692 3.00065 0 4.20065 0 5.66732V24.334C0 25.8006 1.17692 27.0006 2.61538 27.0006H20.9231C22.3615 27.0006 23.5385 25.8006 23.5385 24.334V5.66732C23.5385 4.20065 22.3615 3.00065 20.9231 3.00065ZM11.7692 3.00065C12.4885 3.00065 13.0769 3.60065 13.0769 4.33398C13.0769 5.06732 12.4885 5.66732 11.7692 5.66732C11.05 5.66732 10.4615 5.06732 10.4615 4.33398C10.4615 3.60065 11.05 3.00065 11.7692 3.00065ZM14.3846 21.6673H5.23077V19.0007H14.3846V21.6673ZM18.3077 16.334H5.23077V13.6673H18.3077V16.334ZM18.3077 11.0007H5.23077V8.33398H18.3077V11.0007Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Task</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./task.html">Details</a>
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="flag"
                width="21"
                height="23"
                viewBox="0 0 21 23"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M12.9075 3.00065L12.3845 0.333984H0.615234V23.0007H3.23062V13.6673H10.5537L11.0768 16.334H20.2306V3.00065H12.9075Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Vision and Mission</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./mission-vision.html"
                >Details</a
              >
            </div>
          </div>
          <div class="about-us__cards d-flex flex-wrap tab-pane" id="frc-frc">
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="building"
                width="26"
                height="22"
                viewBox="0 0 26 22"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M0.966797 9.82008V21.3352H6.61365V14.4261H11.1311V21.3352H16.778V9.82008L8.87239 4.0625L0.966797 9.82008Z"
                  fill="#040503"
                />
                <path
                  d="M11.1309 0.607422V2.87591L19.0365 8.63348V9.81954H21.2952V12.1226H19.0365V14.4256H21.2952V16.7286H19.0365V21.3347H25.8127V0.607422H11.1309ZM21.2952 7.51651H19.0365V5.21348H21.2952V7.51651Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Establishments</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./establishment.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="map"
                width="24"
                height="24"
                viewBox="0 0 24 24"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M22.9041 0L22.6949 0.04L15.7118 2.8L7.86568 0L0.4903 2.53333C0.215685 2.62667 0.0195312 2.86667 0.0195312 3.17333V23.3333C0.0195312 23.7067 0.307224 24 0.673377 24L0.882608 23.96L7.86568 21.2L15.7118 24L23.0872 21.4667C23.3618 21.3733 23.558 21.1333 23.558 20.8267V0.666667C23.558 0.293333 23.2703 0 22.9041 0ZM15.7118 21.3333L7.86568 18.52V2.66667L15.7118 5.48V21.3333Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Fields</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./fields.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="tasks"
                width="24"
                height="27"
                viewBox="0 0 24 27"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M20.9231 3.00065H15.4569C14.9077 1.45398 13.4692 0.333984 11.7692 0.333984C10.0692 0.333984 8.63077 1.45398 8.08154 3.00065H2.61538C1.17692 3.00065 0 4.20065 0 5.66732V24.334C0 25.8006 1.17692 27.0006 2.61538 27.0006H20.9231C22.3615 27.0006 23.5385 25.8006 23.5385 24.334V5.66732C23.5385 4.20065 22.3615 3.00065 20.9231 3.00065ZM11.7692 3.00065C12.4885 3.00065 13.0769 3.60065 13.0769 4.33398C13.0769 5.06732 12.4885 5.66732 11.7692 5.66732C11.05 5.66732 10.4615 5.06732 10.4615 4.33398C10.4615 3.60065 11.05 3.00065 11.7692 3.00065ZM14.3846 21.6673H5.23077V19.0007H14.3846V21.6673ZM18.3077 16.334H5.23077V13.6673H18.3077V16.334ZM18.3077 11.0007H5.23077V8.33398H18.3077V11.0007Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Task</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./task.html">Details</a>
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="flag"
                width="21"
                height="23"
                viewBox="0 0 21 23"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M12.9075 3.00065L12.3845 0.333984H0.615234V23.0007H3.23062V13.6673H10.5537L11.0768 16.334H20.2306V3.00065H12.9075Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Vision and Mission</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./mission-vision.html"
                >Details</a
              >
            </div>
          </div>
          <div
            class="about-us__cards d-flex flex-wrap tab-pane"
            id="our-partners"
          >
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="building"
                width="26"
                height="22"
                viewBox="0 0 26 22"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M0.966797 9.82008V21.3352H6.61365V14.4261H11.1311V21.3352H16.778V9.82008L8.87239 4.0625L0.966797 9.82008Z"
                  fill="#040503"
                />
                <path
                  d="M11.1309 0.607422V2.87591L19.0365 8.63348V9.81954H21.2952V12.1226H19.0365V14.4256H21.2952V16.7286H19.0365V21.3347H25.8127V0.607422H11.1309ZM21.2952 7.51651H19.0365V5.21348H21.2952V7.51651Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Establishments</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./establishment.html"
                >Details</a
              >
            </div>
            <div
              class="
                about-us__card
                d-flex
                flex-column
                align-items-start
                justify-content-center
              "
            >
              <svg
                id="map"
                width="24"
                height="24"
                viewBox="0 0 24 24"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M22.9041 0L22.6949 0.04L15.7118 2.8L7.86568 0L0.4903 2.53333C0.215685 2.62667 0.0195312 2.86667 0.0195312 3.17333V23.3333C0.0195312 23.7067 0.307224 24 0.673377 24L0.882608 23.96L7.86568 21.2L15.7118 24L23.0872 21.4667C23.3618 21.3733 23.558 21.1333 23.558 20.8267V0.666667C23.558 0.293333 23.2703 0 22.9041 0ZM15.7118 21.3333L7.86568 18.52V2.66667L15.7118 5.48V21.3333Z"
                  fill="#040503"
                />
              </svg>

              <h2 class="about-us__card-heading">Fields</h2>
              <p class="about-us__card-description">
                Preserving the documentary heritage to provide decision
              </p>
              <a class="about-us__card-read-more" href="./fields.html"
                >Details</a
              >
            </div>
          </div>
        </div>
      </section>
      <section class="service" id="HomeServicesSection">
        <div data-aos="fade-right" class="service__header">
          <h2 class="service__heading">Services</h2>
        </div>
        <div
          class="
            service__cards
            d-flex
            align-items-center
            justify-content-between
            flex-wrap
          "
        >
          <div
            data-aos="fade-up"
            data-aos-delay="100"
            class="service__card-container"
          >
            <span class="service__card-icon">
              <svg
                id="building"
                width="26"
                height="22"
                viewBox="0 0 26 22"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M0.966797 9.82008V21.3352H6.61365V14.4261H11.1311V21.3352H16.778V9.82008L8.87239 4.0625L0.966797 9.82008Z"
                  fill="#040503"
                />
                <path
                  d="M11.1309 0.607422V2.87591L19.0365 8.63348V9.81954H21.2952V12.1226H19.0365V14.4256H21.2952V16.7286H19.0365V21.3347H25.8127V0.607422H11.1309ZM21.2952 7.51651H19.0365V5.21348H21.2952V7.51651Z"
                  fill="#040503"
                />
              </svg>
            </span>
            <div class="service__card">
              <h2 class="service__card-heading">Financial Reorganization</h2>
              <p class="service__card-description">
                Preserving the documentary heritage to provide decision
                Preserving
              </p>
              <a class="service__card-view-more" href="./service-card.html">
                View Service Card
              </a>
            </div>
            <div class="d-flex">
              <a
                href="./service-card.html"
                class="frc-btn service__card-button frc-btn--primary"
              >
                <span> Start Service </span>
                <svg
                  id="rightArrow"
                  width="12"
                  height="12"
                  viewBox="0 0 12 12"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                    fill="white"
                  />
                </svg>
              </a>
            </div>
          </div>
        </div>
      </section>
      <section class="approved-experts" id="HomeApprovedSection">
        <div data-aos="fade-right" class="approved-experts__header">
          <h2 class="approved-experts__heading">
            <a href="./listed-experts.html">Approved Experts</a>
          </h2>
        </div>
        <div class="approved-experts__container">
          <div class="approved-experts__wrapper">
            <div
              data-aos="fade-up"
              class="
                approved-experts__cards
                d-flex
                align-items-center
                justify-content-between
              "
              id="appExpHomeTabs"
            >
              <div
                class="approved-experts__card active"
                data-target="app-exp-1"
              >
                <div>
                  <h3 class="approved-experts__card-title">
                    Approved Experts List
                  </h3>
                  <p class="approved-experts__card-description">
                    Total <strong>09</strong> approved experts are here.
                  </p>
                </div>
              </div>
              <div class="approved-experts__card" data-target="app-exp-2">
                <div>
                  <h3 class="approved-experts__card-title">
                    Experts Membership
                  </h3>
                  <p class="approved-experts__card-description">
                    Get Cerified by CERT
                  </p>
                </div>
              </div>
              <div class="approved-experts__card" data-target="app-exp-3">
                <div>
                  <h3 class="approved-experts__card-title">
                    Training and Qualification
                  </h3>
                  <p class="approved-experts__card-description">
                    Total <strong>8</strong> Training and
                    <strong>2</strong> qualification
                  </p>
                </div>
              </div>
            </div>
            <div class="about-us__scroll-icons">
              <div
                id="leftApprovedArrow"
                class="about-us__scroll-icons-left hidden"
              >
              <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
              </svg>
              </div>
              <div id="rightApprovedArrow" class="about-us__scroll-icons-right">
                <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
                </svg>
              </div>
            </div>
            <div class="approved-experts__tabs" id="appExpHomeContent">
              <div class="loading__spinner" id="loadingSpinnerAppExp">
                <div id="loading"></div>
              </div>
              <div
                id="approvedExpertsCarousel-1"
                class="
                  approved-experts__tabs__carousel
                  carousel
                  slide
                  active
                  app-exp-1
                "
                data-ride="carousel"
              >
                <div
                  data-aos="zoom-in"
                  class="
                    approved-experts__tabs__carousel-control
                    d-flex
                    align-items-center
                    justify-content-between
                  "
                >
                  <a
                    class="approved-experts__tabs__carousel-control-prev"
                    href="#approvedExpertsCarousel-1"
                    role="button"
                    data-slide="prev"
                  >
                    <svg
                      id="chevronLeft"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M7 13L2 7.5L7 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                  <a
                    class="approved-experts__tabs__carousel-control-next"
                    href="#approvedExpertsCarousel-1"
                    role="button"
                    data-slide="next"
                  >
                    <svg
                      id="chevronRight"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M2 13L7 7.5L2 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                </div>

                <div
                  class="approved-experts__tabs__carousel-inner carousel-inner"
                ></div>
              </div>
              <div
                id="approvedExpertsCarousel-2"
                class="
                  approved-experts__tabs__carousel
                  carousel
                  slide
                  app-exp-2
                "
                data-ride="carousel"
              >
                <div
                  data-aos="zoom-in"
                  class="
                    approved-experts__tabs__carousel-control
                    d-flex
                    align-items-center
                    justify-content-between
                  "
                >
                  <a
                    class="approved-experts__tabs__carousel-control-prev"
                    href="#approvedExpertsCarousel-2"
                    role="button"
                    data-slide="prev"
                  >
                    <svg
                      id="chevronLeft"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M7 13L2 7.5L7 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                  <a
                    class="approved-experts__tabs__carousel-control-next"
                    href="#approvedExpertsCarousel-2"
                    role="button"
                    data-slide="next"
                  >
                    <svg
                      id="chevronRight"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M2 13L7 7.5L2 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                </div>

                <div
                  class="approved-experts__tabs__carousel-inner carousel-inner"
                ></div>
              </div>
              <div
                id="approvedExpertsCarousel-3"
                class="
                  approved-experts__tabs__carousel
                  carousel
                  slide
                  app-exp-3
                "
                data-ride="carousel"
              >
                <div
                  data-aos="zoom-in"
                  class="
                    approved-experts__tabs__carousel-control
                    d-flex
                    align-items-center
                    justify-content-between
                  "
                >
                  <a
                    class="approved-experts__tabs__carousel-control-prev"
                    href="#approvedExpertsCarousel-3"
                    role="button"
                    data-slide="prev"
                  >
                    <svg
                      id="chevronLeft"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M7 13L2 7.5L7 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                  <a
                    class="approved-experts__tabs__carousel-control-next"
                    href="#approvedExpertsCarousel-3"
                    role="button"
                    data-slide="next"
                  >
                    <svg
                      id="chevronRight"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M2 13L7 7.5L2 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                </div>

                <div
                  class="approved-experts__tabs__carousel-inner carousel-inner"
                ></div>
              </div>
            </div>
          </div>
        </div>
      </section>
      <section class="announcements" id="HomeAnnouncementsSection">
        <div
          data-aos="fade-up"
          class="announcements__header d-flex align-items-center"
        >
          <h2 class="announcements__heading mr-4">Announcements</h2>
          <span class="announcements__hint ml-4"
            >Total <span>3</span> Announcements</span
          >
        </div>
        <div
          id="announcementsCarousel"
          class="announcements__carousel carousel slide"
          data-ride="carousel"
          data-wrap="false"
        >
          <div
            class="
              announcements__carousel-controls
              d-flex
              align-items-center
              justify-content-between
            "
          >
            <a
              data-aos="zoom-in"
              class="announcements__carousel-control-prev"
              href="#announcementsCarousel"
              role="button"
              data-slide="prev"
            >
              <span class="long-arrow"></span>
            </a>
            <a
              data-aos="zoom-in"
              class="announcements__carousel-control-next"
              href="#announcementsCarousel"
              role="button"
              data-slide="next"
            >
              <span class="long-arrow right active-arrow"></span>
            </a>
          </div>

          <div class="announcements__carousel-inner carousel-inner">
            <div
              data-index="0"
              class="
                announcements__carousel-item announcements__carousel-wrapper
                carousel-item
                active
              "
            >
              <div
                class="
                  announcements__container
                  d-flex
                  align-items-start
                  justify-content-center
                "
              >
                <img
                  data-aos="fade-right"
                  class="announcements__img"
                  alt="announcements__img"
                  src="${images_folder}/frc/assets/images/announcements.jpg"
                />
                <div data-aos="fade-left" class="announcements__info">
                  <h3 class="announcements__title">Announcement Title 1</h3>
                  <p class="announcements__description">
                    Preserving the documentary heritage to provide decision
                    makers and public with trusted information Preserving the
                    documentary heritage to provide decision makers and public
                    with trusted information Preserving the documentary heritage
                  </p>
                  <div class="d-flex">
                    <a
                      href="./financial-reorganization-secretary.html"
                      class="frc-btn announcements__button frc-btn--primary"
                    >
                      <span> READ MORE </span>
                      <svg
                        id="rightArrow"
                        width="12"
                        height="12"
                        viewBox="0 0 12 12"
                        fill="none"
                        xmlns="http://www.w3.org/2000/svg"
                      >
                        <path
                          d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                          fill="white"
                        />
                      </svg>
                    </a>
                  </div>
                </div>
              </div>
            </div>
            <div
              data-index="1"
              class="
                announcements__carousel-item announcements__carousel-wrapper
                carousel-item
              "
            >
              <div
                class="
                  announcements__container
                  d-flex
                  align-items-start
                  justify-content-center
                "
              >
                <img
                  class="announcements__img"
                  alt="announcements__img"
                  src="${images_folder}/frc/assets/images/announcements.jpg"
                />
                <div class="announcements__info">
                  <h3 class="announcements__title">Announcement Title 2</h3>
                  <p class="announcements__description">
                    Preserving the documentary heritage to provide decision
                    makers and public with trusted information Preserving the
                    documentary heritage to provide decision makers and public
                    with trusted information Preserving the documentary heritage
                  </p>
                  <div class="d-flex">
                    <a
                      href="./financial-reorganization-secretary.html"
                      class="frc-btn announcements__button frc-btn--primary"
                    >
                      <span> READ MORE </span>
                      <svg
                        id="rightArrow"
                        width="12"
                        height="12"
                        viewBox="0 0 12 12"
                        fill="none"
                        xmlns="http://www.w3.org/2000/svg"
                      >
                        <path
                          d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                          fill="white"
                        />
                      </svg>
                    </a>
                  </div>
                </div>
              </div>
            </div>
            <div
              data-index="2"
              class="
                announcements__carousel-item announcements__carousel-wrapper
                carousel-item
              "
            >
              <div
                class="
                  announcements__container
                  d-flex
                  align-items-start
                  justify-content-center
                "
              >
                <img
                  class="announcements__img"
                  alt="announcements__img"
                  src="${images_folder}/frc/assets/images/announcements.jpg"
                />
                <div class="announcements__info">
                  <h3 class="announcements__title">Announcement Title 3</h3>
                  <p class="announcements__description">
                    Preserving the documentary heritage to provide decision
                    makers and public with trusted information Preserving the
                    documentary heritage to provide decision makers and public
                    with trusted information Preserving the documentary heritage
                  </p>
                  <div class="d-flex">
                    <a
                      href="./financial-reorganization-secretary.html"
                      class="frc-btn announcements__button frc-btn--primary"
                    >
                      <span> READ MORE </span>
                      <svg
                        id="rightArrow"
                        width="12"
                        height="12"
                        viewBox="0 0 12 12"
                        fill="none"
                        xmlns="http://www.w3.org/2000/svg"
                      >
                        <path
                          d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                          fill="white"
                        />
                      </svg>
                    </a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
      <section class="know-more" id="HomeKnowMoreSection">
        <div class="know-more__header">
          <h2 class="know-more__header-title">
            Financial Reorganization Committee Information
          </h2>
        </div>
        <div class="know-more__menu" id="knowMoreScrollable">
          <ul
            class="
              nav nav-tabs
              know-more__menu-lis
              d-flex-
              align-items-center
              justify-content-between
            "
            id="knowMoreMenu"
          >
            <li
              data-aos="zoom-in"
              data-aos-delay="100"
              class="know-more__menu-item"
            >
              <a
                data-target="knowMore-legislation"
                data-toggle="tab"
                class="d-flex align-items-center justify-content-center active"
              >
                <div class="know-more__menu-item-box">
                  <div class="know-more__menu-item-icon">
                    <svg
                      width="29"
                      height="30"
                      viewBox="0 0 29 30"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M0.333008 27.0006H16.333V29.6673H0.333008V27.0006ZM5.98634 9.76065L9.75967 5.98732L28.613 24.8406L24.8397 28.614L5.98634 9.76065ZM15.4263 0.333984L22.973 7.88065L19.1997 11.654L11.653 4.10732L15.4263 0.333984ZM4.10634 11.6406L11.653 19.1873L7.87967 22.9606L0.333008 15.414L4.10634 11.6406Z"
                        fill="#333333"
                      />
                    </svg>
                  </div>
                  <h3 class="know-more__menu-item-label">
                    Legislation and <br />
                    Decisions
                  </h3>
                </div>
              </a>
            </li>
            <li
              data-aos="zoom-in"
              data-aos-delay="200"
              class="know-more__menu-item"
            >
              <a
                data-target="knowMore-faq"
                data-toggle="tab"
                class="d-flex align-items-center justify-content-center"
              >
                <div class="know-more__menu-item-box">
                  <div class="know-more__menu-item-icon">
                    <svg
                      width="23"
                      height="28"
                      viewBox="0 0 23 28"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M11.3333 0.666016C5.08 0.666016 0 5.74602 0 11.9993C0 18.2527 5.08 23.3327 11.3333 23.3327H12V27.3327C18.48 24.2127 22.6667 17.9993 22.6667 11.9993C22.6667 5.74602 17.5867 0.666016 11.3333 0.666016ZM12.6667 19.9993H10V17.3327H12.6667V19.9993ZM12.6667 15.3327H10C10 10.9993 14 11.3327 14 8.66602C14 7.19935 12.8 5.99935 11.3333 5.99935C9.86667 5.99935 8.66667 7.19935 8.66667 8.66602H6C6 5.71935 8.38667 3.33268 11.3333 3.33268C14.28 3.33268 16.6667 5.71935 16.6667 8.66602C16.6667 11.9993 12.6667 12.3327 12.6667 15.3327Z"
                        fill="#000"
                      />
                    </svg>
                  </div>
                  <h3 class="know-more__menu-item-label">
                    Frequently Asked <br />
                    Questions
                  </h3>
                </div>
              </a>
            </li>
            <li
              data-aos="zoom-in"
              data-aos-delay="300"
              class="know-more__menu-item"
            >
              <a
                data-target="knowMore-newsEvents"
                data-toggle="tab"
                class="d-flex align-items-center justify-content-center"
              >
                <div class="know-more__menu-item-box">
                  <div class="know-more__menu-item-icon">
                    <svg
                      width="28"
                      height="28"
                      viewBox="0 0 28 28"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M14.0003 0.666016C6.64033 0.666016 0.666992 6.63935 0.666992 13.9993C0.666992 21.3594 6.64033 27.3327 14.0003 27.3327C21.3603 27.3327 27.3337 21.3594 27.3337 13.9993C27.3337 6.63935 21.3603 0.666016 14.0003 0.666016ZM12.667 24.5727C7.40033 23.9193 3.33366 19.4394 3.33366 13.9993C3.33366 13.1727 3.44033 12.386 3.61366 11.6127L10.0003 17.9993V19.3327C10.0003 20.7993 11.2003 21.9993 12.667 21.9993V24.5727ZM21.867 21.186C21.5203 20.106 20.5337 19.3327 19.3337 19.3327H18.0003V15.3327C18.0003 14.5993 17.4003 13.9993 16.667 13.9993H8.66699V11.3327H11.3337C12.067 11.3327 12.667 10.7327 12.667 9.99935V7.33268H15.3337C16.8003 7.33268 18.0003 6.13268 18.0003 4.66602V4.11935C21.907 5.70602 24.667 9.53268 24.667 13.9993C24.667 16.7727 23.6003 19.2927 21.867 21.186Z"
                        fill="#333333"
                      />
                    </svg>
                  </div>
                  <h3 class="know-more__menu-item-label">
                    News and <br />
                    Events
                  </h3>
                </div>
              </a>
            </li>
            <li
              data-aos="zoom-in"
              data-aos-delay="400"
              class="know-more__menu-item"
            >
              <a
                data-target="knowMore-links"
                data-toggle="tab"
                class="d-flex align-items-center justify-content-center"
              >
                <div class="know-more__menu-item-box">
                  <div class="know-more__menu-item-icon">
                    <svg
                      width="28"
                      height="14"
                      viewBox="0 0 28 14"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M3.20033 7.00065C3.20033 4.72065 5.05366 2.86732 7.33366 2.86732H12.667V0.333984H7.33366C3.65366 0.333984 0.666992 3.32065 0.666992 7.00065C0.666992 10.6807 3.65366 13.6673 7.33366 13.6673H12.667V11.134H7.33366C5.05366 11.134 3.20033 9.28065 3.20033 7.00065ZM8.66699 8.33398H19.3337V5.66732H8.66699V8.33398ZM20.667 0.333984H15.3337V2.86732H20.667C22.947 2.86732 24.8003 4.72065 24.8003 7.00065C24.8003 9.28065 22.947 11.134 20.667 11.134H15.3337V13.6673H20.667C24.347 13.6673 27.3337 10.6807 27.3337 7.00065C27.3337 3.32065 24.347 0.333984 20.667 0.333984Z"
                        fill="#333333"
                      />
                    </svg>
                  </div>
                  <h3 class="know-more__menu-item-label">
                    Important <br />
                    Links
                  </h3>
                </div>
              </a>
            </li>
          </ul>
        </div>
        <div class="about-us__scroll-icons">
          <div
            id="leftKnowMoreArrow"
            class="about-us__scroll-icons-left hidden"
          >
          <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
          </svg>
          </div>
          <div id="rightKnowMoreArrow" class="about-us__scroll-icons-right">
            <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
            </svg>
          </div>
        </div>

        <div class="know-more__content tab-content" id="knowMoreContent">
          <div
            class="tab-pane active"
            id="knowMore-legislation"
            role="tabpanel"
          >
            <div data-aos="fade-down" class="know-more__search">
              <input
                type="text"
                id="legSearch"
                name="know-more-search"
                placeholder="Search Legislation and Decisions"
              />
              <div class="know-more__search-icon">
                <img src="${images_folder}/frc//assets/icons/search.svg" alt="search" />
              </div>
            </div>
            <div data-aos="fade-up" class="know-more__content__legislation">
              <ul class="know-more__content__legislation-list"></ul>
              <a
                href="./legislation-decisions.html"
                class="frc-btn know-more__show-all-button frc-btn--primary"
              >
                <span> Show All</span>
                <svg
                  id="rightArrow"
                  width="12"
                  height="12"
                  viewBox="0 0 12 12"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                    fill="white"
                  />
                </svg>
              </a>
            </div>
          </div>
          <div class="tab-pane" id="knowMore-faq" role="tabpanel">
            <div data-aos="fade-down" class="know-more__search">
              <input
                type="text"
                id="searchFAQ"
                name="know-more-search"
                placeholder="Search FAQs"
              />
              <div class="know-more__search-icon">
                <img src="${images_folder}/frc//assets/icons/search.svg" alt="search" />
              </div>
            </div>
            <div data-aos="fade-up" class="know-more__content__faq">
              <ul
                class="
                  nav nav-tabs
                  know-more__content__faq-list
                  d-flex
                  align-items-center
                  justify-content-between
                "
                id="knowMoreFAQMenu"
              >
                <li class="know-more__content__faq-item">
                  <a
                    data-target="knowMoreFAQ0"
                    data-toggle="tab"
                    class="
                      d-flex
                      align-items-center
                      justify-content-between
                      active
                    "
                    >General FAQs</a
                  >
                </li>
                <li class="know-more__content__faq-item">
                  <a
                    data-target="knowMoreFAQ1"
                    data-toggle="tab"
                    class="d-flex align-items-center justify-content-between"
                    >About FRC</a
                  >
                </li>
                <li class="know-more__content__faq-item">
                  <a
                    data-target="knowMoreFAQ2"
                    data-toggle="tab"
                    class="d-flex align-items-center justify-content-between"
                    >The Services</a
                  >
                </li>
                <li class="know-more__content__faq-item">
                  <a
                    data-target="knowMoreFAQ3"
                    data-toggle="tab"
                    class="d-flex align-items-center justify-content-between"
                    >The Experts: Membership</a
                  >
                </li>
                <li class="know-more__content__faq-item">
                  <a
                    data-target="knowMoreFAQ4"
                    data-toggle="tab"
                    class="d-flex align-items-center justify-content-between"
                    >The Experts: Certification</a
                  >
                </li>
              </ul>
              <div class="about-us__scroll-icons">
                <div
                  id="leftFaqsArrow"
                  class="about-us__scroll-icons-left hidden"
                >
                <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
                </svg>
                </div>
                <div id="rightFaqsArrow" class="about-us__scroll-icons-right">
                  <svg id="chevronRight" width="20" height="20" viewBox="0 0 9 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M2 13L7 7.5L2 2" stroke="#b58a35" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path>
                  </svg>
                </div>
              </div>
              <div
                class="know-more__content__faq__tabs"
                id="knowMoreFAQTabs"
              ></div>
              <div class="loading__spinner" id="loadingSpinner">
                <div id="loading"></div>
              </div>
            </div>
          </div>
          <div class="tab-pane" id="knowMore-newsEvents" role="tabpanel">
            <div data-aos="fade-down" class="know-more__search">
              <input
                type="text"
                id="eventsNewsSearch"
                name="know-more-search"
                placeholder="Search Events And News"
              />
              <div class="know-more__search-icon">
                <img src="${images_folder}/frc//assets/icons/search.svg" alt="search" />
              </div>
            </div>
            <div data-aos="fade-top" class="know-more__content__newsEvents">
              <div
                class="
                  know-more__content__newsEvents__header
                  d-flex
                  justify-content-between
                  align-items-center
                "
              >
                <h2 class="know-more__content__newsEvents__header-title">
                  Events
                </h2>
                <div
                  class="
                    know-more__content__newsEvents__carousel-control
                    events
                    d-flex
                    align-items-center
                    justify-content-between
                  "
                >
                  <a
                    class="
                      know-more__content__newsEvents__carousel-control-prev
                    "
                    href="#knowMoreEventsCarousel"
                    role="button"
                    data-slide="prev"
                  >
                    <svg
                      id="chevronLeft"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M7 13L2 7.5L7 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                  <a
                    class="
                      know-more__content__newsEvents__carousel-control-next
                      events
                    "
                    href="#knowMoreEventsCarousel"
                    role="button"
                    data-slide="next"
                  >
                    <svg
                      id="chevronRight"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M2 13L7 7.5L2 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                </div>
              </div>

              <div
                id="knowMoreEventsCarousel"
                class="know-more__content__newsEvents__carousel carousel slide"
                data-ride="s"
                data-wrap="false"
                data-pause="true"
              >
                <div
                  class="
                    know-more__content__newsEvents__carousel-inner
                    carousel-inner
                  "
                ></div>
              </div>
            </div>
            <div
              class="
                know-more__content__newsEvents
                know-more__content__newsEvents-news
              "
            >
              <div
                class="
                  know-more__content__newsEvents__header
                  d-flex
                  justify-content-between
                  align-items-center
                "
              >
                <h2 class="know-more__content__newsEvents__header-title">
                  Latest News
                </h2>
                <div
                  class="
                    know-more__content__newsEvents__carousel-control
                    news
                    d-flex
                    align-items-center
                    justify-content-between
                  "
                >
                  <a
                    class="
                      know-more__content__newsEvents__carousel-control-prev
                    "
                    href="#knowMoreNewsCarousel"
                    role="button"
                    data-slide="prev"
                  >
                    <svg
                      id="chevronLeft"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M7 13L2 7.5L7 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                  <a
                    class="
                      know-more__content__newsEvents__carousel-control-next
                      news
                    "
                    href="#knowMoreNewsCarousel"
                    role="button"
                    data-slide="next"
                  >
                    <svg
                      id="chevronRight"
                      width="13"
                      height="13"
                      viewBox="0 0 9 15"
                      fill="none"
                      xmlns="http://www.w3.org/2000/svg"
                    >
                      <path
                        d="M2 13L7 7.5L2 2"
                        stroke="#b58a35"
                        stroke-width="2.5"
                        stroke-linecap="round"
                        stroke-linejoin="round"
                      />
                    </svg>
                  </a>
                </div>
              </div>

              <div
                id="knowMoreNewsCarousel"
                class="know-more__content__newsEvents__carousel carousel slide"
                data-ride="carousel"
                data-wrap="false"
                data-pause="true"
              >
                <div
                  id="newsCarouselInner"
                  class="
                    know-more__content__newsEvents__carousel-inner
                    carousel-inner
                  "
                ></div>
              </div>
            </div>
          </div>
          <div class="tab-pane" id="knowMore-links" role="tabpanel">
            <div data-aos="fade-down" class="know-more__search">
              <input
                type="text"
                id="linksSearch"
                name="know-more-search"
                placeholder="Search Links"
              />
              <div class="know-more__search-icon">
                <img src="${images_folder}/frc/assets/icons/search.svg" alt="search" />
              </div>
            </div>
            <div data-aos="fade-up" class="know-more__content__links">
              <ul class="know-more__content__links-list"></ul>
              <a
                href="./frc-information.html"
                class="frc-btn know-more__show-all-button frc-btn--primary"
              >
                <span> Show All</span>
                <svg
                  id="rightArrow"
                  width="12"
                  height="12"
                  viewBox="0 0 12 12"
                  fill="none"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path
                    d="M5.99935 11.0996L5.05935 10.123L8.77935 6.25141L0.666016 6.25141L0.666016 4.8662L8.77935 4.8662L5.05935 0.994566L5.99935 0.0179996L11.3327 5.5588L5.99935 11.0996Z"
                    fill="white"
                  />
                </svg>
              </a>
            </div>
          </div>
        </div>
      </section>
      <section class="helpful-content">
        <div
          class="
            helpful-content__wrapper
            d-flex
            align-items-center
            justify-content-between
          "
        >
          <div class="helpful-content__question d-flex align-items-center">
            <p>Did you find this content helpful?</p>
            <div class="helpful-content__question-actions">
              <button
                class="helpful-content__question-actions-button primary"
                data-toggle="modal"
                data-target="#helpfulContentYesModal"
              >
                Yes
              </button>
              <button
                class="helpful-content__question-actions-button"
                data-toggle="modal"
                data-target="#helpfulContentNoModal"
              >
                No
              </button>
            </div>
          </div>
          <div class="helpful-content__last-update d-flex align-items-center">
            <div class="helpful-content__last-update-icon">
              <img src="${images_folder}/frc/assets/icons/clock.svg" alt="clock" />
            </div>
            <div class="helpful-content__last-update-desc">
              <p>
                Page Last Updated: <br /><span
                  >28/November/2021 01:56:11 PM</span
                >
              </p>
            </div>
          </div>
        </div>
      </section>
      <div class="go-up" id="goUp">
        <svg
          id="chevronLeft"
          width="13"
          height="13"
          viewBox="0 0 9 15"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            d="M7 13L2 7.5L7 2"
            stroke="#b58a35"
            stroke-width="2.5"
            stroke-linecap="round"
            stroke-linejoin="round"
          />
        </svg>
      </div>
      <div
        class="modal fade confirmation-modal"
        id="confirmationModal"
        tabindex="-1"
        role="dialog"
        aria-labelledby="exampleModalLabel"
        aria-hidden="true"
      >
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-body confirmation-modal__body text-center">
              <p>
                This is as external link and you will navigate outside the FRC's
                web site.
              </p>
              <p>Do you want to continue?</p>
              <div class="confirmation-modal__action">
                <button id="confirmedExternalLink">Continue</button>
                <button id="cancelExternalLink" data-dismiss="modal">
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div
      class="modal fade"
      id="helpfulContentYesModal"
      tabindex="-1"
      role="dialog"
      aria-labelledby="exampleModalLabel"
      aria-hidden="true"
    >
      <div class="modal-dialog" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <button
              type="button"
              class="close"
              data-dismiss="modal"
              aria-label="Close"
            >
              <img src="${images_folder}/frc/assets/images/close.png" alt="close" />
            </button>
          </div>
          <div
            class="
              modal-body
              d-flex
              align-items-center
              justify-content-center
            "
          >
            <p>Thank you for sharing your opinion</p>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn close-btn" data-dismiss="modal">
              Close
            </button>
          </div>
        </div>
      </div>
    </div>
       <div
        class="modal fade"
        id="helpfulContentNoModal"
        tabindex="-1"
        role="dialog"
        aria-labelledby="exampleModalLabel"
        aria-hidden="true"
      >
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <button
                type="button"
                class="close"
                data-dismiss="modal"
                aria-label="Close"
              >
                <img src="${images_folder}/frc/assets/images/close.png" alt="close" />
              </button>
            </div>
            <div
              class="
                modal-body
               
              "
            >
              <h4>Leave a comment</h4>
              <p>Please fill out the application below if you request additional data not available on the site and your application will be followed up by the concerned department
              <form action="" class="modal__form">
                <div class="modal__form__group form-group">
                  <div class="modal__form__input">
                    <label for="email">Email *</label>
                    <input
                      type="email"
                      class="form-control"
                      placeholder="Email: Test@gmail.com"
                      required

                    />
                  </div>
                </div>
                <div class="modal__form__group form-group">
                  <div class="modal__form__input">
                    <label for="comments">Comments *</label>
                    <textarea
                      name="address"
                      id="comments"
                      rows="3"
                      placeholder="comments"
                      required
                      
                    ></textarea>
                  </div>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn close-btn" data-dismiss="modal">
                    Close
                  </button>
                  <button type="submit" class="btn submit-btn" >
                    Send
                  </button>
                </div>
              </form>
              </p>
            </div>
            
          </div>
        </div>
      </div>





      <div
    class="modal fade"
    id="happinessModal"
    tabindex="-1"
    role="dialog"
    aria-labelledby="happinessModal"
    aria-hidden="true"
  >
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <div class="happiness-modal__logo">
          <img src="${images_folder}/frc/assets/images/smile.png" alt="smile">
        </div>
        <div class="modal-header">
          <button
            type="button"
            class="close"
            data-dismiss="modal"
            aria-label="Close"
          >
            <img src="${images_folder}/frc/assets/images/close.png" alt="close" />
          </button>
        </div>
      
          <div class="modal-body">
            <div class="happiness-modal">
             
              <form class="happiness-modal__form" id="happinessModalForm">
                <h3 class="happiness-modal__form-title">Your Opinion Matters</h3>
                <div class="form-group happiness-modal__form-group">
                  <div class="happiness-modal__form-item">
                    <input type="radio" value="3" id="happiness-3" name="happiness" required>
                    <label for="happiness-3">
                      <img class="active" src="${images_folder}/frc/assets/images/sad.png" alt="sad">
                      <img class="inactive" src="${images_folder}/frc/assets/images/sad-gray.png" alt="sad-gray">

                    </label>
                  </div>
                  <div class="happiness-modal__form-item">
                    <input type="radio" value="2" id="happiness-2" name="happiness" required>
                    <label for="happiness-2">
                      <img class="active" src="${images_folder}/frc/assets/images/normal.png" alt="normal">
                      <img class="inactive" src="${images_folder}/frc/assets/images/normal-gray.png" alt="normal-gray">

                    </label>
                  </div>
                  <div class="happiness-modal__form-item">
                    <input type="radio" value="1" id="happiness-1" name="happiness" required>
                    <label for="happiness-1">
                      <img class="active" src="${images_folder}/frc/assets/images/happy.png" alt="happy">
                      <img class="inactive"  src="${images_folder}/frc/assets/images/happy-gray.png" alt="happy-gray">
                    </label>
                  </div>
                 
                </div>
                
                <div class="form-group happiness-modal__form-action">
                  <button type="button" id="happinessModalSubmit">Submit</button>
                </div>
              </form>
              <div class="happiness-modal__message" id="happinessMessage">
                  <h3>Thank You For Rating</h3>
                  <p>We always strive to be at your best</p>
              </div>
            </div>
          </div>
      </div>
    </div>
  </div>
    


</main>
    
	</section>

	<footer class="footer">
      <div class="footer__wrapper">
        <h4 class="mt-4 text-primary font-weight-bold pt-4 mb-0" >Quick Access Links</h4>
        <nav class="nav footer__nav w-100 mb-4">
          <ul class="footer__nav__menu justify-content-between d-flex w-100 align-items-center">
            <li class="footer__nav__menu-item">
              <a href="./faqs.html">FAQ</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./index.html">Careers</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./index.html">Abbreviations</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./index.html">Archive</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./index.html"> Customer charter </a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./copyrights.html">Copyright</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./contact-us.html">Contact us</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./sitemap.html">Sitemap</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./disclaimer.html"> Disclaimer </a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./accessibility.html">Accessibility</a>
            </li>
            <li class="footer__nav__menu-item">
              <a href="./privacy-policy.html"> Privacy Policy </a>
            </li>

            <li class="footer__nav__menu-item">
              <a href="./terms-conditions.html"> Terms And Conditions </a>
            </li>
          </ul>
          
        </nav>
     
        <div class="d-flex align-items-start ">
          <div class="footer__information p-0 w-50">
            <div class="footer__information__head">
              <ul class="footer__information__head__info d-flex align-items-end justify-content-between w-100">
                <li class="footer__information__head__info-item with-title p-0">
                  <h4>FRC Support</h4>
                  <div
                    class="
                      footer__information__head__info-desc
                      d-flex
                      align-items-center
                    "
                  >
                    <img src="${images_folder}/frc/assets/icons/call.svg" alt="call" />
  
                    <p>
                      Contact Us <br />
                      <a href="mailto: information@mof.gov.in" target="_blank"
                        >information@mof.gov.in
                      </a>
                    </p>
                  </div>
                </li>
  
                <li class="footer__information__head__info-item p-0">
                  <div
                    class="
                      footer__information__head__info-desc
                      d-flex
                      align-items-center
                    "
                  >
                    <img src="${images_folder}/frc/assets/icons/phone.svg" alt="phone" />
  
                    <p>
                      Tollfree Contact Number <br />
                      <a href="tel:+44 256 698 5632" target="_blank"
                        >+44 256 698 5632</a
                      >
                    </p>
                  </div>
                </li>
              </ul>
            </div>
            <div class="footer__information__head__info-item  m-0 mt-4 pt-4 imgs flex-wrap">
              <div class="footer__information__head__info-image">
                <a
                  href="https://www.mof.gov.ae/en"
                  target="_blank"
                  class="external-link"
                  data-toggle="modal"
                  data-target="#confirmationModal"
                >
                  <img src="${images_folder}/frc/assets/images/mof_logo.png" alt="uae" />
                </a>
              </div>
              <div class="footer__information__head__info-image">
                <a
                  href="https://bayanat.ae/"
                  target="_blank"
                  class="external-link"
                  data-toggle="modal"
                  data-target="#confirmationModal"
                >
                  <img src="${images_folder}/frc/assets/images/bayanat.png" alt="bayanat" />
                </a>
              </div>
              <div class="footer__information__head__info-image">
                <a
                  href="https://u.ae/en"
                  target="_blank"
                  class="external-link"
                  data-toggle="modal"
                  data-target="#confirmationModal"
                >
                  <img src="${images_folder}/frc/assets/images/uae.png" alt="uae" />
                </a>
              </div>
            </div>
          </div>
          <div class="footer__info d-flex align-items-center w-50">
            <div class="website-info">
              <h4 class="footer__info-heading font-weight-bold">Website Information</h4>
              <ul class="website-info__list">
                <li class="website-info__list-item">
                  <img src="${images_folder}/frc/assets/icons/website.svg" alt="website" />
                  <span class="website-info__item-title">
                    Website Last Updated on
                  </span>
                  <span class="website-info__item-value">
                    13/October/20201:56:11 PM
                  </span>
                </li>
                <li class="website-info__list-item">
                  <img src="${images_folder}/frc/assets/icons/users.svg" alt="users" />
                  <span class="website-info__item-title"> Visitor Counter </span>
                  <span class="website-info__item-value"> 7608233 </span>
                </li>
                <li class="website-info__list-item">
                  <img src="${images_folder}/frc/assets/icons/earth.svg" alt="earth" />
                  <span class="website-info__item-title"> Site Best Viewd In </span>
                  <span class="website-info__item-value">
                    1920x1080 screen resolution. Opera, Mozzila, IE, Chrome 24.5
                  </span>
                </li>
                <li class="website-info__list-item">
                  <img src="${images_folder}/frc/assets/icons/program.svg" alt="program" />
                  <span class="website-info__item-title"> Supporting Program </span>
                  <span class="website-info__item-value">
                    Google Chrom 1920x1080, Mozzila Firefox, Opera, Safari, IE.
                  </span>
                </li>
                <li class="website-info__list-item">
                  <img src="${images_folder}/frc/assets/icons/tecnologies.svg" alt="" />
                  <span class="website-info__item-title"> Technologies Used </span>
                  <span class="website-info__item-value tech">
                    <img src="${images_folder}/frc/assets/images/print.png" alt="" />
                    <img src="${images_folder}/frc/assets/images/games.png" alt="" />
                    <img src="${images_folder}/frc/assets/images/compound.png" alt="" />
                  </span>
                </li>
              </ul>
            </div>
            
            <!-- <div class="other-info__rating">
              <h5 class="other-info__rating-heading">Rate Content</h5>
              <div
                class="other-info__rating-stars d-flex align-items-center rating"
                id="ratingStars"
              >
                <input type="radio" name="rating" id="rating-1" />
                <label for="rating-1"></label>
                <input type="radio" name="rating" id="rating-2" />
                <label for="rating-2"></label>
                <input type="radio" name="rating" id="rating-3" />
                <label for="rating-3"></label>
                <input type="radio" name="rating" id="rating-4" />
                <label for="rating-4"></label>
                <input type="radio" name="rating" id="rating-5" />
                <label for="rating-5"></label>
              </div>
            </div> -->
          </div>
        </div>
      </div>
  
      <div class="footer__copyright">
        <div
          class="
            footer__copyright__wrapper
            d-flex
            align-items-center
            justify-content-between
          "
        >
          <div class="footer__copyright__text">
            <p>© 2021 FRC copyrights reserved.</p>
          </div>
          <div class="footer__copyright__apps">
            <a href="#">
              <img src="${images_folder}/frc/assets/images/Google Play.png" alt="" />
            </a>
            <a href="#">
              <img src="${images_folder}/frc/assets/images/Play Store.png" alt="" />
            </a>
          </div>
          <ul class="footer__copyright__links d-flex align-items-center">
            <li>
              <a href="#">
                <img src="${images_folder}/frc/assets/icons/facebook.svg" alt="" />
              </a>
            </li>
            <li>
              <a href="#">
                <img src="${images_folder}/frc/assets/icons/twitter.svg" alt="" />
              </a>
            </li>
            <li>
              <a href="#">
                <img src="${images_folder}/frc/assets/icons/insta.svg" alt="" />
              </a>
            </li>
            <li>
              <a href="#">
                <img src="${images_folder}/frc/assets/icons/youtube.svg" alt="" />
              </a>
            </li>
            <li>
              <a href="#">
                <img src="${images_folder}/frc/assets/icons/linkedin.svg" alt="" />
              </a>
            </li>
          </ul>
        </div>
      </div>
    </footer>
</div>

    <script src="${javascript_folder}/frc/scripts/jquery.min.js"></script>
    <script src="${javascript_folder}/frc/scripts/en/home.js"></script>

    <script src="${javascript_folder}/frc/scripts/main.js"></script>

    <script src="${javascript_folder}/frc/scripts/bootstrap.min.js"></script>
    <script src="${javascript_folder}/frc/scripts/aos.min.js"></script>

    <script src="https://unpkg.com/@popperjs/core@2/dist/umd/popper.min.js"></script>

    <script src="https://unpkg.com/tippy.js@6/dist/tippy-bundle.umd.js"></script>
    <script src="${javascript_folder}/frc/scripts/en/main-scripts.js"></script>

<@liferay_util["include"] page=body_bottom_include />

<@liferay_util["include"] page=bottom_include />
<link rel="stylesheet" href="${css_folder}/frc/styles/bootstrap.min.css" />
<link rel="stylesheet" href="${css_folder}/frc/styles/main-en.css" />

</body>

</html>