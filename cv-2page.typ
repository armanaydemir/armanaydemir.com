// Source for the two-page CV (cv-2page.pdf and cv.pdf). The one-page version is built from cv.typ.
#set document(title: "Arman Aydemir, CV", author: "Arman Aydemir")
#set page(paper: "us-letter", margin: (x: 0.9in, y: 0.8in), footer: context align(right, text(size: 8.5pt)[Arman Aydemir · #counter(page).display() / #counter(page).final().first()]))
#set text(font: "Libertinus Serif", size: 10.5pt, hyphenate: false)
#set par(justify: false, leading: 0.62em, spacing: 0.62em)
#set list(indent: 0.4em, body-indent: 0.55em, spacing: 0.8em, marker: [•])
#show link: underline.with(stroke: 0.4pt, offset: 1.5pt)

#let gap = 13pt
#let section(t) = block(above: 21pt, below: gap, sticky: true, width: 100%, inset: (bottom: 3.5pt), stroke: (bottom: 0.5pt))[
  #text(size: 0.95em, weight: "bold", tracking: 0.06em, upper(t))
]
#let entry(title, org, dates, body) = block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, [*#title*, #org], dates)
  #body
]

#align(center)[
  #text(size: 21pt, weight: "bold")[Arman Aydemir]
  #v(2pt)
  #link("mailto:arman@aydemir.us")[arman\@aydemir.us] #h(0.3em)|#h(0.3em)
  #link("https://github.com/armanaydemir")[github.com/armanaydemir] #h(0.3em)|#h(0.3em)
  #link("https://linkedin.com/in/arman-aydemir")[linkedin.com/in/arman-aydemir]
]

#section("Profile")
AI engineer and NLP researcher interested in LLM evaluation and in open-source and community-built tools. Founded OpenProBono, an open-source legal research platform acquired by Courtroom5, and built its tools for measuring the accuracy and safety of AI outputs. Currently Lead AI Engineer at MIX.

#section("Education")
#block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, [*Purdue University*, PhD program in Computer Science], [2021 – 2022])
  One year in the program, researching NLP for legal text.
]
#block(breakable: false, above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, [*University of Colorado Boulder*, BS in Computer Science, Minor in Philosophy], [2021])
  Senior thesis: Predictive Scrolling, advised by Michael Mozer. Graduate coursework in Neural Networks, Data~Mining and Natural Language Processing.
]

#section("Research Experience")
#entry("NLP Researcher, Mozer Lab", "University of Colorado Boulder", "2018 – 2021")[
  - Researched legal entailment with BERT and TF-IDF; first-author paper at COLIEE 2020
  - Led the #link("https://home.cs.colorado.edu/~mozer/index.php?dir=/Research/Projects/Predictive%20scroller/")[Predictive Scrolling] project (senior thesis): experiment design, data collection and the first versions of the auto-scrolling model
  - Wrote the iOS app and the Node.js and MongoDB backend used to run the study
]

#section("Publications and Tutorials")
#block(breakable: false, above: gap, below: gap)[
  *Arman Aydemir*, Pedro de Castro Souza, Andrew Gelfman. "Using BERT and TF-IDF to Predict Entailment in Law-Based Queries." In _New Frontiers in Artificial Intelligence_ (COLIEE 2020), Lecture Notes in Computer Science, Springer, 2021, pp. 286–293. #link("https://doi.org/10.1007/978-3-030-79942-7_19")[doi.org/10.1007/978-3-030-79942-7_19]
]
#block(breakable: false, above: gap, below: gap)[
  Aparna Komarla, *Arman Aydemir*, Nicholas Colvin. "Building Transparent AI Systems for Justice: From Criminal Reform to Legal Access." Tutorial, _ACM Conference on Fairness, Accountability, and Transparency (FAccT)_, Athens, Greece, 2025. #link("https://facctconference.org/2025/acceptedtutorials.html")[facctconference.org/2025/acceptedtutorials.html]
]

#section("Teaching")
#block(above: gap, below: gap)[
  #grid(columns: (1fr, auto), column-gutter: 1em, row-gutter: 0.62em,
    [*University of Sheffield*, Co-ran a semester program on AI for law students], [],
    [*Purdue University*, Teaching Assistant, Machine Learning], [2021 – 2022],
    [*University of Colorado Boulder*, Course Assistant, CSCI 3104 Algorithms], [],
  )
]

#pagebreak()
#section("Industry Experience")
#entry("Lead AI Engineer", "MIX", "2026 – Present")[
  - Direct AI engineering for an experimental narrative platform built on location-based AR and spatial audio
  - Built a worldwide knowledge graph of places in PostGIS: 12.5M places and 115M+ entities from Wikidata, OpenStreetMap and Wikipedia, served through an API that assembles source material for location-based stories
  - Built a pipeline that compiles structured narratives from hundreds of hours of video, audio and text
  - Designed an AI agent supervision system that continuously improves the quality of ingested content
]
#entry("Chief Technology Officer", "Courtroom5", "2025 – 2026")[
  - Joined through the acquisition of OpenProBono; ran the full technical stack of a legal tech SaaS startup with thousands of users
  - Integrated existing datasets and domain knowledge into new AI features and evaluation tools
  - Built a multi-step case onboarding flow around legal domain needs, working with the CEO
]
#entry("Founder and CEO", "OpenProBono", "2023 – 2025")[
  - Developed automated testing and evaluation tools to measure the accuracy and safety of AI outputs
  - Built and shipped an open-source RAG platform for legal research, used by organizations worldwide through a web app and REST API
  - Worked with lawyers, legal aid staff and universities to identify uses for AI, and iterated on their feedback
  - Completed the UC Hastings Justice Technology Accelerator
]
#entry("Software Engineer, Algorithms and Optimization", "Flock Freight", "2022 – 2023")[
  - Built the first event-driven solver for shipment pooling, cutting compute costs by 90%
  - Restructured the caching layer of the geolocation service, reducing third-party API costs and lookup latency
]
#entry("Software Engineer, CIO Identity Services", "IBM", "2019 – 2021")[
  - Developed components of IdentityX, a security prototype for next-generation identity systems
  - Designed data pipelines feeding ML models that produced real-time risk scores across thousands of users
]

#section("Skills")
*Programming:* Python, TypeScript, JavaScript, Swift, Java, SQL \
*AI/ML:* LLM evaluation, RAG, NLP, TensorFlow, Milvus, Langfuse \
*Engineering:* React, Next.js, SwiftUI, Node.js, FastAPI, Flask, PostgreSQL/PostGIS, AWS, Google Cloud, Docker, Kubernetes \
*Languages:* English, Turkish
