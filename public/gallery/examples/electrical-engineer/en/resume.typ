#set document(
  title: "Priya Raman - Electrical Engineer | Power Systems & Embedded Controls",
  author: "Priya Raman",
  keywords: "Power Systems, Embedded Systems, Software and Tools, Hardware Design",
  description: "Résumé of Priya Raman",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Priya Raman]] #v(-0.2em)

#text(size: 1.44em)[Electrical Engineer | Power Systems & Embedded Controls]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:(512) 555-0184")[(512) 555\-0184] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:priya.raman@example.com")[priya\.raman\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://priyaraman.dev")[https\:\/\/priyaraman\.dev]

4501 Congress Avenue, Austin, Texas, United States, 78701

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/priyaraman")[priyaraman] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/priyaraman")[priyaraman]
]

= Basics

#resume-pad[
- Electrical engineer with 7\+ years of experience in power system design, embedded control, and renewable energy integration
- Skilled in grid protection, load flow analysis, and real\-time monitoring for utility and industrial applications
- Hands\-on expertise with microcontrollers, PCB design, and firmware development in C\/C\+\+
- Proven record of leading cross\-functional projects from concept through commissioning and field support
]

= Education
#resume-pad[
#resume-subheading[Georgia Institute of Technology][#link("https://www.gatech.edu")[https\:\/\/www\.gatech\.edu]][Master, Electrical Engineering, Score: 3\.9][Aug 2015–May 2017]
- Focused on power system stability, protection coordination, and embedded control for grid\-connected assets
- Completed graduate research on adaptive protection schemes for microgrids with high renewable penetration
- Developed a real\-time hardware\-in\-the\-loop testbed for evaluating inverter control performance
#strong[Courses]: Power System Analysis, Power Electronics, Embedded Systems Design, Digital Signal Processing, Renewable Energy Systems, Control Systems Engineering, Advanced Microcontrollers

#resume-subheading[University of Illinois Urbana\-Champaign][#link("https://illinois.edu")[https\:\/\/illinois\.edu]][Bachelor, Electrical Engineering, Score: 3\.8][Aug 2011–May 2015]
- Built a strong foundation in circuit theory, power systems, and embedded programming
- Served as lab lead for junior\-level power electronics coursework and mentored underclassmen
#strong[Courses]: Circuit Analysis, Electromagnetic Fields, Signals and Systems, Power Systems Fundamentals, Microprocessor Systems, Engineering Ethics
]

= Work
#resume-pad[
#resume-subheading[Senior Electrical Engineer][#link("https://www.heliosgrid.com")[https\:\/\/www\.heliosgrid\.com]][Helios Grid Solutions][Mar 2020–Present]
- Lead design and commissioning of protection and control packages for utility\-scale substations and microgrids
- Develop relay settings, coordination studies, and arc\-flash assessments using ETAP and SKM PowerTools
- Specify and integrate RTUs, SCADA gateways, and intelligent electronic devices for remote monitoring
- Collaborate with field crews to resolve commissioning issues and reduce outage restoration time
- Mentor junior engineers and review technical deliverables for compliance with IEEE and NEC standards
#strong[Keywords]: Power Systems, Protection Coordination, SCADA Integration, Commissioning, Team Leadership

#resume-subheading[Electrical Engineer][#link("https://www.voltedgesystems.com")[https\:\/\/www\.voltedgesystems\.com]][VoltEdge Systems][Jun 2017–Feb 2020]
- Designed embedded control boards for industrial power converters and battery management systems
- Wrote and validated firmware in C for real\-time monitoring, fault detection, and communication protocols
- Performed PCB layout reviews, EMI\/EMC troubleshooting, and bench testing of prototype hardware
- Supported factory acceptance testing and on\-site commissioning for commercial energy storage projects
- Documented test procedures and design changes in a regulated product development environment
#strong[Keywords]: Embedded Systems, PCB Design, Firmware Development, Energy Storage, EMI\/EMC
]

= Languages
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[English]: Native or Bilingual Proficiency], [#strong[Keywords]: TOEFL 115])

#strong[Spanish]: Full Professional Proficiency

#strong[German]: Limited Working Proficiency
]

= Skills
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Power Systems]: Expert], [#strong[Keywords]: Grid Protection, Load Flow Analysis, Arc Flash Studies, Relay Coordination, Substation Design])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Embedded Systems]: Advanced], [#strong[Keywords]: C, C\+\+, Microcontrollers, RTOS, Communication Protocols])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Software and Tools]: Advanced], [#strong[Keywords]: MATLAB\/Simulink, ETAP, SKM PowerTools, Python Scripting, Git])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Hardware Design]: Intermediate], [#strong[Keywords]: PCB Design, Signal Integrity, Power Electronics, Test Automation, Schematic Capture])
]

= Awards
#resume-pad[
#resume-subheading[Engineer of the Year][][Helios Grid Solutions][Nov 2023]
Recognized for leading the successful commissioning of a 120 MW solar\-plus\-storage substation and reducing protection miscoordination incidents by 35%\.
]

= Certificates
#resume-pad[
#resume-subheading[Professional Engineer (PE) License][#link("https://pels.texas.gov")[https\:\/\/pels\.texas\.gov]][Texas Board of Professional Engineers][Jun 2019]

#resume-subheading[Certified LabVIEW Associate Developer][#link("https://www.ni.com")[https\:\/\/www\.ni\.com]][National Instruments][Feb 2018]
]

= Publications
#resume-pad[
#resume-subheading[Adaptive Protection Coordination for Microgrids with High Renewable Penetration][#link("https://ieeexplore.ieee.org")[https\:\/\/ieeexplore\.ieee\.org]][IEEE Transactions on Power Delivery][Apr 2022]
- Presents an adaptive relay\-setting strategy for microgrids operating in grid\-connected and islanded modes
- Demonstrates reduced nuisance tripping and faster fault clearing through hardware\-in\-the\-loop validation
]

= Projects
#resume-pad[
#resume-subheading[Microgrid Energy Management Controller][#link("https://github.com/priyaraman/microgrid-emc")[https\:\/\/github\.com\/priyaraman\/microgrid\-emc]][Embedded controller for optimizing renewable microgrid dispatch\.][Jan 2021–Dec 2022]
- Designed a Linux\-based controller that coordinates solar inverters, battery storage, and backup generators
- Implemented Modbus and MQTT interfaces for real\-time telemetry and remote dispatch commands
- Reduced diesel generator runtime by 28% during a six\-month pilot at a remote industrial site
- Wrote unit tests and simulation harnesses to validate control logic before field deployment
#strong[Keywords]: Microgrid Control, Renewable Integration, Modbus, MQTT, Energy Management
]

= Interests
#resume-pad[
#strong[Renewable Energy]: Solar PV, Battery Storage, Wind Generation

#strong[Robotics]: ROS, Control Systems, Automation

#strong[Outdoor Activities]: Hiking, Cycling, Trail Running
]

= Volunteer
#resume-pad[
#resume-subheading[Technical Program Reviewer][#link("https://www.ieee-pes.org")[https\:\/\/www\.ieee\-pes\.org]][IEEE Power & Energy Society][Jan 2019–Present]
- Review conference papers on protection, microgrid control, and grid modernization
- Provide constructive feedback to authors and help maintain technical quality of peer\-reviewed sessions
- Support local chapter events and student mentoring activities
]