#set document(
  title: "Morgan Avery Chen - Senior Technical Recruiter and Talent Acquisition Strategist",
  author: "Morgan Avery Chen",
  keywords: "Talent Acquisition, HR Technology, People Analytics, Program Management",
  description: "Résumé of Morgan Avery Chen",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Morgan Avery Chen]] #v(-0.2em)

#text(size: 1.44em)[Senior Technical Recruiter and Talent Acquisition Strategist]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:(415) 555-0142")[(415) 555\-0142] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:morgan.chen@example.com")[morgan\.chen\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.morganchenrecruiting.com")[https\:\/\/www\.morganchenrecruiting\.com]

450 Market Street, Suite 1200, San Francisco, California, United States, 94105

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/morgan-chen-recruits")[morgan\-chen\-recruits] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@morganchenrecruits")[morganchenrecruits]
]

= Basics

#resume-pad[
- Senior technical recruiter with 10\+ years of experience building high\-performing engineering, product, and data teams
- Trusted partner to hiring managers, translating business goals into clear hiring plans and inclusive interview processes
- Skilled in full\-cycle recruiting, talent market research, offer negotiation, and candidate experience improvement
- Data\-informed operator who uses recruiting metrics to reduce time\-to\-fill and improve quality\-of\-hire
]

= Education
#resume-pad[
#resume-subheading[University of California, Berkeley][#link("https://www.berkeley.edu")[https\:\/\/www\.berkeley\.edu]][Bachelor, Psychology and Organizational Behavior, Score: 3\.8\/4\.0][Sep 2008–May 2012]
- Built a strong foundation in behavioral science, assessment, and organizational effectiveness
- Completed group research projects on hiring bias, team motivation, and employee retention
- Developed communication and presentation skills through case competitions and peer workshops
#strong[Courses]: Industrial\-Organizational Psychology, Research Methods in Social Science, Talent Management and Workforce Planning, Negotiation and Conflict Resolution, Human Resource Analytics, Organizational Communication
]

= Work
#resume-pad[
#resume-subheading[Senior Technical Recruiter][#link("https://www.brightpathtalent.com")[https\:\/\/www\.brightpathtalent\.com]][BrightPath Talent Partners][Jan 2021–Present]
- Lead full\-cycle recruiting for engineering, product, and data roles across seed\-stage to Series C clients
- Partner with founders and hiring managers to define role scorecards, interview loops, and hiring timelines
- Manage an average requisition load of 18 roles while maintaining a 92% offer\-acceptance rate
- Coach hiring teams on structured interviewing and inclusive decision\-making practices
- Build talent pipelines through sourcing campaigns, referrals, and community partnerships
#strong[Keywords]: Full\-cycle Recruiting, Technical Hiring, Stakeholder Management, ATS Optimization, Sourcing Strategy

#resume-subheading[Recruiter][#link("https://www.northstardigital.com")[https\:\/\/www\.northstardigital\.com]][Northstar Digital][Mar 2017–Dec 2020]
- Owned recruiting for software engineering, UX, and analytics roles across two product lines
- Reduced average time\-to\-fill from 58 days to 39 days by redesigning screening and scheduling workflows
- Launched a candidate experience survey program and raised satisfaction scores from 3\.9 to 4\.6 out of 5
- Coordinated offer approvals, compensation benchmarking, and pre\-boarding with People Operations
- Supported annual campus recruiting events and intern conversion efforts
#strong[Keywords]: Candidate Experience, Interview Design, Offer Negotiation, Talent Pipelines, Recruiting Operations

#resume-subheading[Recruiting Coordinator][#link("https://www.talentbridgestaffing.com")[https\:\/\/www\.talentbridgestaffing\.com]][TalentBridge Staffing][Jun 2013–Feb 2017]
- Coordinated interviews, travel, and onboarding logistics for 40\+ contract and permanent placements per quarter
- Maintained accurate candidate records in the ATS and produced weekly pipeline reports for account managers
- Supported sourcing for administrative, customer success, and operations roles
- Improved interview scheduling turnaround by 25% through template and calendar automation
#strong[Keywords]: Process Improvement, Vendor Management, Event Coordination, Data Reporting
]

= Languages
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[English]: Native or Bilingual Proficiency], [#strong[Keywords]: Native fluency, Professional writing])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Spanish]: Full Professional Proficiency], [#strong[Keywords]: Bilingual interview support, Candidate screening])
]

= Skills
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Talent Acquisition]: Expert], [#strong[Keywords]: Sourcing Strategy, Interviewing, Offer Negotiation, Pipeline Management, Employer Branding])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[HR Technology]: Advanced], [#strong[Keywords]: Greenhouse, Lever, Workday, LinkedIn Recruiter, Boolean Search])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[People Analytics]: Advanced], [#strong[Keywords]: Excel, Tableau, SQL, Reporting, Workforce Planning])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Program Management]: Intermediate], [#strong[Keywords]: Campus Recruiting, DEI Programs, Event Planning, Vendor Management])
]

= Awards
#resume-pad[
#resume-subheading[Talent Acquisition Excellence Award][][BrightPath Talent Partners][Nov 2023]
Recognized for reducing time\-to\-fill for engineering roles by 30% and improving candidate experience scores across key accounts\.

#resume-subheading[Rising Star Award][][Northstar Digital][Feb 2019]
Honored for exceptional recruiting performance, cross\-functional collaboration, and contributions to the employer branding program\.
]

= Certificates
#resume-pad[
#resume-subheading[SHRM Certified Professional (SHRM\-CP)][#link("https://www.shrm.org/certification")[https\:\/\/www\.shrm\.org\/certification]][SHRM][Jun 2019]

#resume-subheading[AIRS Certified Internet Recruiter (CIR)][][AIRS][Sep 2017]

#resume-subheading[LinkedIn Recruiter Certification][#link("https://learning.linkedin.com")[https\:\/\/learning\.linkedin\.com]][LinkedIn][Mar 2022]
]

= Publications
#resume-pad[
#resume-subheading[The Candidate Experience Advantage][#link("https://www.talentmanagementreview.com/articles/candidate-experience-advantage")[https\:\/\/www\.talentmanagementreview\.com\/articles\/candidate\-experience\-advantage]][Talent Management Review][Mar 2023]
- Practical framework for measuring candidate satisfaction at each stage of the hiring process
- Includes examples of interview logistics, communication templates, and feedback loops that improve offer acceptance
]

= Projects
#resume-pad[
#resume-subheading[Diversity Hiring Playbook][#link("https://www.morganchenrecruiting.com/diversity-hiring-playbook")[https\:\/\/www\.morganchenrecruiting\.com\/diversity\-hiring\-playbook]][A practical guide for inclusive sourcing, interviewing, and hiring decisions\.][Jan 2023–Aug 2023]
- Created a playbook used by 25\+ hiring teams to standardize inclusive interview practices
- Defined sourcing channels, interview panel guidance, and decision\-review checkpoints
- Included metrics for tracking pipeline diversity and stage conversion without compromising candidate privacy
#strong[Keywords]: Inclusive Hiring, Interview Design, Hiring Metrics

#resume-subheading[Candidate Experience Dashboard][#link("https://www.morganchenrecruiting.com/candidate-experience-dashboard")[https\:\/\/www\.morganchenrecruiting\.com\/candidate\-experience\-dashboard]][Recruiting analytics dashboard tracking candidate satisfaction and stage conversion\.][Apr 2022–Dec 2022]
- Built a dashboard that combined survey results, ATS data, and recruiter feedback
- Identified scheduling delays as the largest driver of candidate dissatisfaction
- Supported a workflow change that improved candidate satisfaction scores by 18%
#strong[Keywords]: People Analytics, Candidate Experience, Reporting
]

= Interests
#resume-pad[
#strong[Community Building]: Mentoring, Meetups, Volunteering, Networking

#strong[Outdoor Activities]: Hiking, Cycling, Photography
]

= Volunteer
#resume-pad[
#resume-subheading[Career Mentor][#link("https://www.bawit.org")[https\:\/\/www\.bawit\.org]][Bay Area Women in Technology][Jan 2019–Present]
- Mentor early\-career professionals on resume writing, interview preparation, and career planning
- Facilitate quarterly mock\-interview sessions and recruiting industry panels
- Support the organization\'s annual mentorship program matching and program evaluation

#resume-subheading[Volunteer Coordinator][#link("https://www.sffoodbank.org")[https\:\/\/www\.sffoodbank\.org]][SF Food Bank][Jun 2015–Dec 2018]
- Coordinated volunteer shifts and onboarding for corporate group service days
- Tracked attendance and helped improve volunteer retention through follow\-up communication
]