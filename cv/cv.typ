// CV source. Build:
//   public: quarto typst compile cv/cv.typ files/cv.pdf --root .
//   full:   ./cv/build-full.sh   (git-ignored; passes full=true, pmail=... and born=... as --input)
#let full = sys.inputs.at("full", default: "false") == "true"
#let pmail = sys.inputs.at("pmail", default: "")
#let born = sys.inputs.at("born", default: "")
#let accent = rgb("#1f4e79")

#set document(title: "CV – Alexander Krause", author: "Alexander Krause")
#set page(paper: "a4", margin: (x: 1.9cm, y: 1.4cm), numbering: "1 / 1")
#set text(font: "Libertinus Serif", size: 10pt, lang: "en")
#set par(justify: false, leading: 0.5em)
#set list(spacing: 0.4em, tight: true)
#show link: set text(fill: accent)

#let section(title) = block(sticky: true, above: 1.3em, below: 0.6em, {
  text(size: 12.5pt, weight: "bold", fill: accent)[#title]
  v(-0.5em)
  line(length: 100%, stroke: 0.6pt + accent)
})

#let entry(dates, title, body, place: none) = {
  grid(
    columns: (3.7cm, 1fr),
    column-gutter: 0.5cm,
    row-gutter: 0.2em,
    text(fill: luma(90))[#dates],
    [*#title*#if place != none [, #place]],
    [], body,
  )
  v(0.4em)
}

// ---------- Header ----------
#grid(
  columns: (1fr, 3.2cm),
  column-gutter: 0.6cm,
  [
    #text(size: 24pt, weight: "bold", fill: accent)[Alexander E. Krause]
    #v(-0.3em)
    PhD Candidate, Chair of Finance, TU Dortmund University
    #v(0.5em)
    Technische Universität Dortmund, Fakultät Wirtschaftswissenschaften, Finance \
    44221 Dortmund, Germany \
    #link("mailto:alexanderelias.krause@udo.edu")[alexanderelias.krause\@udo.edu] \
    #if full [Private: #link("mailto:" + pmail)[#pmail] \ ]
    ORCID: #link("https://orcid.org/0009-0006-9319-2815")[0009-0006-9319-2815] · GitHub: #link("https://github.com/alelkr")[alelkr] · #link("https://www.linkedin.com/in/alexander-krause-970453236/")[LinkedIn]
    #if full [ \ Born #born]
  ],
  align(right, image("../images/profile.jpg", width: 3.2cm)),
)

// ---------- Research interests ----------
#section("Research interests")
Electricity price forecasting · Operations research · Electricity markets · Multimodal CEO characterization

// ---------- Positions ----------
#section("Professional experience")
#entry("Apr 2025 – present", "PhD Candidate", place: "Chair of Finance, TU Dortmund University, Dortmund")[
  - Research on electricity price forecasting, electricity markets and multimodal CEO characterization
  - Process automation at the chair: built an administration application for student assistants and automated the handling of course and thesis registrations, each with its own tailored workflow
]
#entry("Mar 2024 – Feb 2025", "Working Student, Intraday Trading", place: "MVV Trading GmbH, Mannheim")[
  - Analysed how deviations between forecast and actual day-ahead prices affect ID3 and ID1 prices
  - Built a Python module and Streamlit dashboard to automate trading strategies, and a Streamlit app to visualise the evolution of renewable-energy forecasts
  - Built automated evaluations of the intraday desk's value creation and a management cockpit (SQL, Python, Tableau)
  - Developed a trading strategy that exploits deviations between renewable day-ahead forecasts and historical feed-in data
]
#entry("Aug 2023 – Mar 2024", "Working Student, Actuarial Analyst", place: "Meyerthole Siems Kohlruss Gesellschaft für aktuarielle Beratung mbH, Cologne")[
  - Validated and prepared settlement data for the private and commercial property, liability and accident insurance segments
  - Developed and analysed fill-level and anonymity criteria for building pool data, using Python and SQL
  - Created internal Python packages that automate document creation
]
#entry("Jan 2023 – Jun 2023", "Working Student, Consulting – Lighthouse (Center of Excellence for Data & Analytics)", place: "KPMG, Cologne")[]
#entry("Jul 2022 – Dec 2022", "Intern, Consulting – Lighthouse (Center of Excellence for Data & Analytics)", place: "KPMG, Cologne")[
  - Worked on customer and internal projects using KPMG's low-code platform Sofy
  - Designed database structures with SQL, including automated queries
  - Supported internal and external testing and application acceptance before handover to customers
  - Independently built a project-management application
  - Took part in internal project-management trainings (project start, project controlling)
  - Categorised and answered support tickets and documented requests for SLA compliance
  - Documented and developed an authorisation concept
]

// ---------- Education ----------
#section("Education")
#entry("Oct 2021 – Feb 2025", "M.Sc. Business Mathematics (Wirtschaftsmathematik)", place: "TU Dortmund University")[
  Grade: 1.3. Focus: stochastics, optimization, finance, energy trading strategies, trading strategies based on SEC filings
]
#entry("Mar 2023 – Sep 2024", "M.Sc. Business Mathematics (Wirtschaftsmathematik)", place: "University of Cologne")[
  Focus: numerics for partial differential equations, climate modelling, machine learning and neural networks
]
#entry("Oct 2018 – Oct 2021", "B.Sc. Business Mathematics (Wirtschaftsmathematik)", place: "TU Dortmund University")[
  Grade: 1.8
]
#entry("2018", "Abitur", place: "Marie-Curie-Gymnasium, Recklinghausen")[
  Grade: 1.8
]

// ---------- Publications ----------
#section("Publications")
#entry("2026", "Beyond Words in Corporate Social Responsibility: A Linguistic and Visual Multimodal Approach to ESG Performance")[
  A. E. Krause and P. N. Posch. _Corporate Social Responsibility and Environmental Management_. #link("https://doi.org/10.1002/csr.71173")[doi:10.1002/csr.71173]
]

#section("Working papers")
#entry("2026", "Pricing a Cumulative Performance Guarantee by Chance-Constrained Cell Replacement: Alkaline Water Electrolysis Plants")[
  With P. N. Posch and J. Geldermann
]
#entry("2026", "From Information to Profit: Forecasting the German ID30 Price and Evaluating Its Trading Value")[
  With P. N. Posch
]

// ---------- Teaching ----------
#section("Teaching")
#entry("Every summer semester", "Digital Finance", place: "Bachelor, TU Dortmund University (in English)")[]
#entry("Every winter semester", "Financial Econometrics", place: "Master, TU Dortmund University (in English)")[]
#entry("Summer and winter semester", "Master seminars", place: "TU Dortmund University")[
  Finance IV: Applied Equity Research; Finance V: Research Topics in Finance, Risk & Resource Management
]
#entry("", "Thesis supervision", place: "Bachelor and Master")[
  Electricity market modelling, forecasting, insider trading, empirical and literature-based theses
]

// ---------- Service & skills ----------
#section("Voluntary work")
#entry("2023 – present", "Supervisor", place: "fuks e.V. (student consultancy)")[
  Supervision of the annual Mathematics I crash course at KIT (about 280 participants)
]

#section("Skills")
Python, SQL, Streamlit, Tableau, Excel/VBA

#section("Languages")
German: native speaker · English: fluent, negotiation-proficient
