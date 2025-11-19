let faqArr = [
  [
    {
      title: " General Question: how to apply for a job in FRC? 1",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-0",
    },
    {
      title: " General Question: how to apply for a job in FRC? 2",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-1",
    },
    {
      title: " General Question: how to apply for a job in FRC? 3",
      description: `  Skill and Specialization in their Subject Skill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their Subject desc1`,
      id: "faqs-2",
    },
  ],
  [
    {
      title: " General Question: how to apply for a job in FRC? 1",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-3",
    },
    {
      title: " General Question: how to apply for a job in FRC? 2",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-4",
    },
    {
      title: " General Question: how to apply for a job in FRC? 3",
      description: `  Skill and Specialization in their Subject Skill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their Subject desc1`,
      id: "faqs-5",
    },
  ],
  [
    {
      title: " General Question: how to apply for a job in FRC? 1",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-6",
    },
    {
      title: " General Question: how to apply for a job in FRC? 2",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-7",
    },
    {
      title: " General Question: how to apply for a job in FRC? 3",
      description: `  Skill and Specialization in their Subject Skill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their Subject desc1`,
      id: "faqs-8",
    },
  ],
  [
    {
      title: " General Question: how to apply for a job in FRC? 1",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-9",
    },
    {
      title: " General Question: how to apply for a job in FRC? 2",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-10",
    },
    {
      title: " General Question: how to apply for a job in FRC? 3",
      description: `  Skill and Specialization in their Subject Skill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their Subject desc1`,
      id: "faqs-11",
    },
  ],
  [
    {
      title: " General Question: how to apply for a job in FRC? 1",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-12",
    },
    {
      title: " General Question: how to apply for a job in FRC? 2",
      description: `  Skill and Specialization in their Subject Skill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their SubjectSkill and
          Specialization in their Subject desc1`,
      id: "faqs-13",
    },
    {
      title: " General Question: how to apply for a job in FRC? 3",
      description: `  Skill and Specialization in their Subject Skill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their SubjectSkill and
            Specialization in their Subject desc1`,
      id: "faqs-14",
    },
  ],
];

const faqClone = [...faqArr];

$(document).ready(() => {
  $("#faqSearchInput").keyup(({ target }) => {

    const { value } = target;
    if (value) {
      faqArr = faqClone
        .filter((experts) =>
          experts.some((expert) =>
            expert.title.toLowerCase().includes(value.toLowerCase())
          )
        )
        .map((arr) =>
          arr.filter((item) =>
            item.title.toLowerCase().includes(value.toLowerCase())
          )
        );
    } else {
      faqArr = faqClone;
    }

    appendFAQ();
    $("#faqsContent").append(`<div class="loading__spinner" id="loadingSpinner">
    <div id="loading"></div>
  </div>`);
  });

  appendFAQ();
  $("#faqsContent").append(`<div class="loading__spinner" id="loadingSpinner">
  <div id="loading"></div>
</div>`);
});

function appendFAQ() {

  $(".tab-content.faqs__content").empty();
  if (!faqArr.length) {
    
    return $(".tab-content.faqs__content").append(
      `<span class="no-results" >No Results Found</span>`
    );
  }

  faqArr.forEach((faqs, index) => {
    $(".tab-content.faqs__content").append(renderFAQTab(index));
    faqs.forEach((faq, faqIndex) => {
      $(`.know-more__content__faq__tab-list[data-index="${index}"]`).append(
        renderFAQ(faq, faqIndex)
      );
    });
  });
}

function renderFAQTab(index) {
  return `
      <div
      class="know-more__content__faq__tab tab-pane ${index === 0 ? "active" : ""}"
      id="faqs-tab-${index}"
      role="tabpanel"
    >
      <ul data-index="${index}" class="know-more__content__faq__tab-list">
      </ul>
      </div>
      `;
}

function renderFAQ(data, faqIndex) {
  return `
  <div data-toggle="collapse" data-target="#${data.id}" aria-expanded="true" aria-controls="${data.id}" class="faqs__box">
  <div class="faqs__box-head">
    <h2 class="faqs__box-head-question">
${data.title}    </h2>
    <div class="faqs__box-head-icon collapsed">
      <img src="../../assets/icons/golden-arrow.svg" alt="down-arrow">
    </div>
  </div>
  <div id="${data.id}" aria-labelledby="headingOne" data-parent="#accordion" class="faqs__box-answer collapse show">
    <p>
     ${data.description}
    </p>
  </div>
</div>
      `;
}
