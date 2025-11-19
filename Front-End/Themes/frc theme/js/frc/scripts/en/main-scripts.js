$(document).ready(() => {
  tippy("#messagesIcon", {
    content: "Messages",
    placement: "right",
  });
  tippy("#helpIcon", {
    content: "Help",
    placement: "right",
  });
  shareIconTippy = tippy("#shareIcon", {
    content: "Share",
    placement: "right",
  });
  tippy("#printIcon", {
    content: "Print",
    placement: "right",
  });
  copyIconTippy = tippy("#copyIcon", {
    content: "Copy",
    placement: "right",
  });
  tippy("#happinessIcon", {
    content: "Happiness Meter",
    placement: "right",
  });
  tippy("#notificationsIcon", {
    content: "Notifications",
    placement: "right",
  });
  copiedUrlTippy = tippy("#copyIcon", {
    content: "Link copied",
    placement: "right",
    trigger: 'click',
  });
  


});
