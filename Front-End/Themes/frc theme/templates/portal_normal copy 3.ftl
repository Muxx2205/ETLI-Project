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
<#--  aux	  -->
<#--  <#assign journalArticlePreferencesMapAuxiliary = {
  "articleId": "38601"
} />

<#assign journalArticlePreferencesAuxiliary = freeMarkerPortletPreferences.getPreferences(journalArticlePreferencesMapAuxiliary) />

<@liferay_portlet["runtime"]
 defaultPreferences="${journalArticlePreferencesAuxiliary}"
 portletName="com_liferay_journal_content_web_portlet_JournalContentPortlet"
 instanceId="auxiliaryEmbeddedContent"
/>  -->

<#--  <#assign journalArticlePreferencesMapSocialMedia = {
  "articleId": "38501"
} />

<#assign journalArticlePreferencesSocialMedia = freeMarkerPortletPreferences.getPreferences(journalArticlePreferencesMapSocialMedia) />

<@liferay_portlet["runtime"]
 defaultPreferences="${journalArticlePreferencesSocialMedia}"
 portletName="com_liferay_journal_content_web_portlet_JournalContentPortlet"
 instanceId="socialMediaEmbeddedContent"
/>  -->

<#--  <#assign VOID = freeMarkerPortletPreferences.reset() />  -->
<#assign VOID =
freeMarkerPortletPreferences.setValue("portletSetupPortletDecoratorId",
"barebone")>
	<#assign VOID = freeMarkerPortletPreferences.setValue("portletSetupPortletDecoratorId", "barebone") />
<#assign theme_groupID = htmlUtil.escape(theme_display.getCompanyGroupId()?string) />
<#assign VOID = freeMarkerPortletPreferences.setValue("groupId", "yourscopegroupid") />
<#assign VOID = freeMarkerPortletPreferences.setValue("articleId", "yourarticleid") />

<@liferay_portlet["runtime"]
defaultPreferences="${freeMarkerPortletPreferences}"
portletProviderAction=portletProviderAction.VIEW
instanceId="anynameyoucangive"
portletName="com_liferay_journal_content_web_portlet_JournalContentPortlet" />
${freeMarkerPortletPreferences.reset()}

</div>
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
		

    
	</section>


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