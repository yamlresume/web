#set document(
  title: "Margaret Chen - Senior Accountant | Certified Public Accountant",
  author: "Margaret Chen",
  keywords: "Financial Reporting, Audit and Compliance, Tax and Regulatory, Accounting Systems, Accounts Management",
  description: "Résumé of Margaret Chen",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "en", number-type: "old-style",
)

// paragraph spacing equals the leading, so consecutive paragraphs are stacked
// exactly like lines within one paragraph — parity with the LaTeX template's
// default \parskip of 0pt
#set par(
  leading: 0.57em,
  spacing: 0.57em,
)

#set list(indent: 1em, spacing: 0.57em)
#set enum(indent: 1em, spacing: 0.57em)

// accent color
#let accent-color = black

// A two-row subheading with left/right aligned columns, analogous to the
// \resumeSubheading command in the LaTeX template (a tabular* whose rows are
// one baselineskip (~13.5pt) apart; Typst grid rows size tightly to the text
// metrics (~7.8pt), hence the calibrated row gutter)
#let resume-subheading(left-top, right-top, left-bottom, right-bottom) = grid(
  columns: (1fr, auto),
  align: (left, right),
  row-gutter: 0.57em,
  strong(left-top), right-top,
  emph(left-bottom), emph(right-bottom),
)

// Content padding, analogous to \begin{adjustwidth}{6pt}{6pt}
#let resume-pad(body) = pad(left: 6pt, right: 6pt, body)

// Sections formatting: small caps headings with a full-width rule below,
// analogous to \titleformat{\section} in the LaTeX template
#show heading.where(level: 1): it => {
  set text(size: 12pt, fill: accent-color)
  block(above: 1.75em, below: 0.8em, width: 100%)[
    #v(-0.333em)
    #smallcaps(it.body)
    // pull the rule up to tighten the title-to-rule gap, matching the LaTeX
    // template's 	itlerule placement
    #v(-0.858em)
    #line(length: 100%, stroke: 0.4pt + accent-color)
  ]
}

// header
#align(center)[
#text(size: 2.488em, weight: "bold")[#smallcaps[Margaret Chen]] #v(-0.2em)

#text(size: 1.44em)[Senior Accountant | Certified Public Accountant]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:(415) 555-0138")[(415) 555\-0138] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:margaret.chen.cpa@example.com")[margaret\.chen\.cpa\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.margaretchencpa.com")[https\:\/\/www\.margaretchencpa\.com]

218 Harbor View Drive, Oakland, California, United States, 94607

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/margaret-chen-cpa")[margaret\-chen\-cpa]
]

= Basics

#resume-pad[
- Certified Public Accountant with 8\+ years of experience in month\-end close, financial reporting, audit readiness, and tax compliance
- Proven ability to improve reconciliation accuracy, streamline accounting workflows, and deliver actionable financial insights
- Experienced with GAAP reporting, ERP systems, internal controls, and cross\-functional collaboration in fast\-paced environments
]

= Education
#resume-pad[
#resume-subheading[Golden Gate University][#link("https://www.ggu.edu")[https\:\/\/www\.ggu\.edu]][Master, Accounting, Score: 3\.9][Sep 2016–May 2018]
- Completed graduate coursework focused on financial reporting, audit, tax, and accounting systems
- Developed advanced Excel models and case analyses for budgeting, forecasting, and variance reporting
- Graduated with honors and received the Outstanding Graduate Award in Accounting
#strong[Courses]: Financial Accounting Theory, Advanced Managerial Accounting, Auditing and Assurance Services, Corporate Taxation, Accounting Information Systems

#resume-subheading[University of California, Davis][#link("https://www.ucdavis.edu")[https\:\/\/www\.ucdavis\.edu]][Bachelor, Managerial Economics, Score: 3\.7][Sep 2010–Jun 2014]
- Built a strong foundation in economics, finance, and quantitative analysis
- Completed accounting and business coursework that supported a transition into public and corporate accounting
- Served as a peer tutor for introductory accounting and economics courses
#strong[Courses]: Principles of Accounting, Microeconomic Theory, Corporate Finance, Business Statistics, Managerial Economics
]

= Work
#resume-pad[
#resume-subheading[Senior Accountant][#link("https://www.harborlinelogistics.com")[https\:\/\/www\.harborlinelogistics\.com]][Harborline Logistics][Jan 2021–Present]
- Lead the monthly close for a \$120M logistics division, preparing journal entries, accruals, and balance sheet reconciliations with 99\.5% accuracy
- Prepare GAAP\-compliant financial statements and variance analyses for leadership, highlighting cost trends and margin risks
- Coordinate annual audit and tax filings, reducing audit request turnaround by 20% through organized workpapers and documentation
- Partner with operations and procurement to improve expense controls and implement ERP reporting enhancements
- Mentor two staff accountants and document close procedures to strengthen team continuity and knowledge sharing
#strong[Keywords]: Month\-End Close, GAAP Reporting, Audit Coordination, ERP Systems, Financial Analysis

#resume-subheading[Staff Accountant][#link("https://www.redwoodfinancialpartners.com")[https\:\/\/www\.redwoodfinancialpartners\.com]][Redwood Financial Partners][Jun 2017–Dec 2020]
- Managed accounts payable, accounts receivable, bank reconciliations, and fixed asset schedules for multiple client entities
- Prepared journal entries, account analyses, and monthly reporting packages under tight deadlines
- Supported tax preparers with schedules, documentation, and reconciliations for corporate and partnership returns
- Built Excel models and reconciliations that reduced manual review time and improved accuracy
- Collaborated with senior accountants and managers to resolve discrepancies and strengthen internal controls
#strong[Keywords]: Accounts Payable, Accounts Receivable, Reconciliations, Fixed Assets, Tax Support

#resume-subheading[Accounting Associate][#link("https://www.bayareaccu.org")[https\:\/\/www\.bayareaccu\.org]][Bay Area Community Credit Union][Apr 2015–May 2017]
- Processed daily accounting transactions, reconciled cash accounts, and prepared supporting schedules for month\-end close
- Assisted with accounts payable processing, vendor records, and expense report reviews
- Investigated account variances and coordinated with branch staff to resolve transaction discrepancies
- Maintained organized documentation for audits and regulatory examinations
- Supported the accounting team with ad hoc reporting and process improvement projects
#strong[Keywords]: Cash Reconciliation, Accounts Payable, Month\-End Support, Documentation, Process Improvement
]

= Languages
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[English]: Native or Bilingual Proficiency], [#strong[Keywords]: Business writing, CPA exam, Financial presentations])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Spanish]: Limited Working Proficiency], [#strong[Keywords]: Conversational fluency, Client communication, Bilingual support])
]

= Skills
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Financial Reporting]: Expert], [#strong[Keywords]: GAAP, Month\-End Close, Financial Statements, Variance Analysis, Consolidations])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Audit and Compliance]: Advanced], [#strong[Keywords]: Internal Controls, Audit Preparation, SOX Compliance, Risk Assessment])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tax and Regulatory]: Advanced], [#strong[Keywords]: Corporate Tax, Sales and Use Tax, Tax Filings, Regulatory Reporting])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Accounting Systems]: Advanced], [#strong[Keywords]: NetSuite, SAP, QuickBooks, Excel, Power BI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Accounts Management]: Advanced], [#strong[Keywords]: Accounts Payable, Accounts Receivable, Bank Reconciliation, Fixed Assets])
]

= Awards
#resume-pad[
#resume-subheading[Finance Excellence Award][][Harborline Logistics][Nov 2022]
Recognized for leading a successful close process redesign that reduced reconciliation errors and improved reporting timeliness across the finance team\.

#resume-subheading[Outstanding Graduate Award in Accounting][][Golden Gate University][May 2018]
Awarded for academic excellence, strong analytical work, and leadership among graduate accounting students\.
]

= Certificates
#resume-pad[
#resume-subheading[Certified Public Accountant (CPA)][#link("https://www.dca.ca.gov/cba/")[https\:\/\/www\.dca\.ca\.gov\/cba\/]][California Board of Accountancy][Feb 2020]

#resume-subheading[Certified Management Accountant (CMA)][#link("https://www.imanet.org/")[https\:\/\/www\.imanet\.org\/]][Institute of Management Accountants][Aug 2022]
]

= Publications
#resume-pad[
#resume-subheading[Strengthening Month\-End Close Controls in Mid\-Sized Firms][#link("https://www.bayareafinancereview.com/month-end-controls")[https\:\/\/www\.bayareafinancereview\.com\/month\-end\-controls]][Bay Area Finance Review][Mar 2023]
- Examines practical control improvements for mid\-sized finance teams
- Highlights reconciliation ownership, review checkpoints, and close documentation standards
- Shares methods for reducing close cycle time without increasing risk
]

= References
#resume-pad[
#resume-subheading[Elaine Foster][Controller at Harborline Logistics][elaine\.foster\@harborlinelogistics\.com][(510) 555\-0182]
Margaret consistently delivers accurate financial reporting and has become a trusted partner to operations\. She is detail\-oriented, calm under deadlines, and highly effective at improving accounting processes\.

#resume-subheading[David Kim][Accounting Professor at Golden Gate University][dkim\@ggu\.edu][(415) 555\-0144]
Margaret demonstrated strong analytical ability and professionalism throughout her graduate studies\. She combines technical accounting knowledge with practical problem\-solving skills and a collaborative approach\.
]

= Projects
#resume-pad[
#resume-subheading[ERP Reporting Dashboard][#link("https://www.harborlinelogistics.com/finance-reporting")[https\:\/\/www\.harborlinelogistics\.com\/finance\-reporting]][Power BI dashboard for monthly close metrics][Jan 2022–Jun 2022]
- Designed a reporting dashboard to track close progress, reconciliation status, and key variances
- Reduced manual status reporting by consolidating data from the ERP and Excel workpapers
- Improved visibility for controllers and department leaders during the monthly close
#strong[Keywords]: Power BI, ERP, Reporting, Month\-End Close

#resume-subheading[Expense Policy Automation][][Automated expense review workflow for field teams][Mar 2019–Nov 2019]
- Documented current expense review steps and identified repetitive manual checks
- Built a standardized review workflow with clearer approval thresholds and audit trails
- Improved policy compliance and shortened reimbursement review time
#strong[Keywords]: Expense Reports, Process Improvement, Internal Controls
]

= Interests
#resume-pad[
#strong[Community Finance]: Financial literacy, Volunteer teaching, Budget coaching

#strong[Outdoor Activities]: Hiking, Cycling, Camping

#strong[Professional Development]: Accounting research, Excel modeling, Data analytics
]

= Volunteer
#resume-pad[
#resume-subheading[Financial Literacy Volunteer][#link("https://www.oaklandcfc.org")[https\:\/\/www\.oaklandcfc\.org]][Oakland Community Financial Center][Jan 2019–Present]
- Teach monthly workshops on budgeting, credit management, and personal financial planning
- Help community members understand financial statements and household cash flow
- Create plain\-language materials that make financial concepts accessible to diverse audiences

#resume-subheading[Volunteer Treasurer][#link("https://www.eastbaynonprofitalliance.org")[https\:\/\/www\.eastbaynonprofitalliance\.org]][East Bay Nonprofit Alliance][Sep 2020–Dec 2022]
- Oversaw monthly bookkeeping, bank reconciliations, and financial reporting for a small nonprofit coalition
- Prepared annual budget summaries and supported board review of financial performance
- Improved recordkeeping practices and helped ensure timely filing of required reports
]