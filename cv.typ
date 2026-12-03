// Source for the CV. Build both lengths with the commands in README.md.
#let long = sys.inputs.at("long", default: "0") == "1"

#set document(title: "Arman Aydemir, CV", author: "Arman Aydemir")
#set page(paper: "us-letter", margin: if long { (x: 0.9in, y: 0.85in) } else { (x: 0.75in, y: 0.45in) }, footer: [])
#set text(font: "Libertinus Serif", size: if long { 10.5pt } else { 10pt }, hyphenate: false)
#set par(justify: false, leading: 0.58em, spacing: 0.58em)
#set list(indent: 0.4em, body-indent: 0.55em, spacing: 0.5em, marker: [•])
#show link: it => it

#let gap = if long { 11pt } else { 9.5pt }
#let section(t) = block(above: if long { 17pt } else { 13pt }, below: 7pt, sticky: true, width: 100%, inset: (bottom: 3.5pt), stroke: (bottom: 0.5pt))[
  #text(size: 0.95em, weight: "bold", tracking: 0.06em, upper(t))
]
// Bold title on the left, dates on the right, organisation underneath
#let entry(title, org, dates, body) = block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, strong(title), dates)
  #emph(org)
  #body
]

#align(center)[
  #text(size: 21pt, weight: "bold")[Arman Aydemir]
  #v(2pt)
  #link("mailto:arman@aydemir.us")[arman\@aydemir.us] #h(0.3em)|#h(0.3em)
  #link("https://linkedin.com/in/arman-aydemir")[linkedin.com/in/arman-aydemir] #h(0.3em)|#h(0.3em)
  #link("https://github.com/armanaydemir")[github.com/armanaydemir]
]

#section("Profile")
Full-stack engineer and published AI researcher. I lead AI engineering at MIX, and before that founded OpenProBono, an open-source legal research platform acquired by Courtroom5. I'm interested in LLMs, evaluation, and open-source and community-built tools.

#section("Education")
#block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, [*Purdue University* | PhD Student, Computer Science], [Aug 2021 – May 2022])
  One year in the PhD program researching NLP for legal text. Teaching Assistant for Machine Learning.
]
#block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, [*University of Colorado Boulder* | B.S. Computer Science, Minor in Philosophy], [May 2021])
  Graduate coursework in Neural Networks, Data Mining and Natural Language Processing.#if long [ Senior thesis on Predictive Scrolling, advised by Michael Mozer.]
]

#section("Publications & Talks")
#if long [
  #block(breakable: false, above: gap, below: gap)[
    Aparna Komarla, *Arman Aydemir*, Nicholas Colvin. #link("https://facctconference.org/2025/acceptedtutorials.html")[_Building Transparent AI Systems for Justice: From Criminal Reform to Legal Access._] Tutorial at the ACM Conference on Fairness, Accountability, and Transparency (FAccT), Athens, Greece, 2025.
  ]
  #block(breakable: false, above: gap, below: gap)[
    *Arman Aydemir*, Pedro de Castro Souza, Andrew Gelfman. _Using BERT and TF-IDF to Predict Entailment in Law-Based Queries._ COLIEE 2020. In _New Frontiers in Artificial Intelligence_, Lecture Notes in Computer Science, Springer, 2021, pp. 286–293. #link("https://doi.org/10.1007/978-3-030-79942-7_19")[doi.org/10.1007/978-3-030-79942-7_19]
  ]
] else [
  #block(breakable: false, above: gap, below: gap)[
    *Building Transparent AI Systems for Justice: From Criminal Reform to Legal Access* \
    Tutorial at ACM FAccT 2025, Athens, with Aparna Komarla and Nicholas Colvin
  ]
  #block(breakable: false, above: gap, below: gap)[
    *Using BERT and TF-IDF to Predict Entailment in Law-Based Queries* \
    COLIEE 2020, with Pedro de Castro Souza and Andrew Gelfman. #link("https://doi.org/10.1007/978-3-030-79942-7_19")[doi.org/10.1007/978-3-030-79942-7_19]
  ]
]

#if long [
  #section("Teaching")
  - *University of Sheffield.* Co-ran a semester program teaching law students about AI, through OpenProBono
  - *Purdue University.* Teaching Assistant, Machine Learning, 2021 – 2022
  - *University of Colorado Boulder.* Course Assistant, CSCI 3104 Algorithms
]

#section("Experience")
#entry("Lead AI Engineer", "MIX", "2026 – Present")[
  - Leading AI engineering for an experimental location-based AR and spatial audio narrative platform
  - Built a worldwide knowledge graph of places in PostGIS: 12.5M places from Wikidata, OpenStreetMap and Wikipedia
  - Built a pipeline that compiles structured narratives from 100s of hours of video, audio and text
  - Designed an AI agent supervision system that continuously improves the quality of ingested content
]
#entry("Chief Technology Officer", "Courtroom5", "2025 – 2026")[
  #if long [
    - Joined as CTO through the acquisition of OpenProBono; owned the full technical stack of a legal tech SaaS startup with thousands of users
    - Drove architecture and build-vs-buy decisions for the next-generation platform
    - Built a multi-step case onboarding flow from scratch, translating legal domain needs into working software directly with the CEO
    - Led code reviews, defined development standards, and wrote the technical documentation for the system architecture and APIs
    - Integrated existing datasets and domain knowledge into new AI features and evaluation tools
  ] else [
    - Owned the full technical stack of a legal tech SaaS with thousands of users after it acquired OpenProBono
    - Drove architecture and build-vs-buy decisions; built the case onboarding flow from legal domain needs
    - Integrated domain datasets into new AI features and evaluation tools
  ]
]
#entry("Founder & CEO", "OpenProBono", "2023 – 2025")[
  #if long [
    - Architected and shipped an open-source RAG platform for legal research, used by organizations worldwide through a web app and REST API
    - Built automated testing and evaluation tools to measure the accuracy and safety of AI outputs
    - Partnered with lawyers, legal aid staff and universities to identify high-impact uses for AI, and iterated quickly on their feedback
    - Completed the UC Hastings Justice Technology Accelerator; presented a tutorial at ACM FAccT 2025
  ] else [
    - Shipped an open-source RAG platform for legal research, used by organizations worldwide (web app and REST API)
    - Built evaluation tools to measure the accuracy and safety of AI outputs
    - Partnered with lawyers, universities and legal aid organizations to identify high-impact use cases
    - Completed the UC Hastings Justice Technology Accelerator; presented a tutorial at ACM FAccT 2025
  ]
]
#entry("Software Engineer, Algorithms & Optimization", "Flock Freight", "2022 – 2023")[
  #if long [
    - Built the first Event-Driven Solver for shipment pooling: an optimized class structure and SQL query interface that cut compute costs by 90%
    - Scaled the core shipment pooling and routing service to handle projected growth in order volume
    - Restructured the GeoService caching layer, reducing third-party API costs and lookup latency
    - Wrote unit and integration tests to validate solver correctness and prevent regressions
  ] else [
    - Built the first Event-Driven Solver for shipment pooling, cutting compute costs by 90%
    - Restructured the GeoService caching layer, reducing API costs and latency
  ]
]
#entry("Software Engineer, CIO Identity Services", "IBM", "2019 – 2021")[
  - Built components of IdentityX, a security prototype for next-generation identity systems
  - Designed data pipelines feeding ML models that produced real-time risk scores from 1,000s of users
]
#entry("NLP Researcher, Mozer Lab", "University of Colorado Boulder", "2018 – 2021")[
  #if long [
    - Published NLP research on BERT and TF-IDF for legal entailment at COLIEE 2020
    - Led the #link("https://home.cs.colorado.edu/~mozer/index.php?dir=/Research/Projects/Predictive%20scroller/")[Predictive Scrolling] project with Michael Mozer: experiment design, data collection and the first versions of the auto-scrolling model
    - Independently built the iOS app and the Node.js and MongoDB backend used to run the study
  ] else [
    - Published NLP research on BERT and TF-IDF for legal entailment at COLIEE 2020
    - Led experiment design, iOS app, backend and models for the #link("https://home.cs.colorado.edu/~mozer/index.php?dir=/Research/Projects/Predictive%20scroller/")[Predictive Scrolling] project
  ]
]

#section("Skills")
#if long [
  *Languages:* TypeScript, JavaScript, Python, Swift, Java, SQL \
  *Frontend:* React, Next.js, SwiftUI \
  *Backend:* Node.js, FastAPI, Flask, Firebase, Express, Pydantic, Zod, PostgreSQL/PostGIS \
  *Cloud & DevOps:* AWS, Google Cloud, Docker, Kubernetes, Terraform, CI/CD, Jenkins \
  *AI/ML:* LLMs, RAG, evaluation, NLP, TensorFlow, vector databases (Milvus), Langfuse \
  *Spoken languages:* English, Turkish
] else [
  *Languages:* TypeScript, JavaScript, Python, Swift, Java, SQL \
  *Engineering:* React, Next.js, SwiftUI, Node.js, FastAPI, Flask, Firebase, AWS, Google Cloud, Docker, Kubernetes, Terraform \
  *AI/ML:* LLMs, RAG, evaluation, NLP, TensorFlow, vector databases (Milvus), Langfuse \
  *Spoken languages:* English, Turkish
]
