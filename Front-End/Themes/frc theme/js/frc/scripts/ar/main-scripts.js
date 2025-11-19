$(document).ready(() => {
  tippy("#messagesIcon", {
    content: "الرسائل",
    placement: "right",
  });
  tippy("#helpIcon", {
    content: "مساعدة",
    placement: "right",
  });
  shareIconTippy = tippy("#shareIcon", {
    content: "مشاركة",
    placement: "right",
  });
  tippy("#printIcon", {
    content: "طباعة",
    placement: "right",
  });
  copyIconTippy = tippy("#copyIcon", {
    content: "نسخ",
    placement: "right",
  });
  tippy("#happinessIcon", {
    content: "مقياس السعادة",
    placement: "right",
  });
  tippy("#notificationsIcon", {
    content: "الإشعارات",
    placement: "right",
  });
  copiedUrlTippy = tippy("#copyIcon", {
    content: "تم نسخ الرابط",
    placement: "right",
    trigger: 'click',
  });
});
