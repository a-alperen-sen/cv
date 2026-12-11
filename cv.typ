// Curriculum vitae, in two lengths from this one file: `make` builds cv.pdf and cv-short.pdf
// (see the Makefile).
#import "template.typ": *

// The one-page version leaves out whatever is wrapped in full-only[...].
#let short = sys.inputs.at("short", default: "false") == "true"
#let full-only(body) = if not short { body }

#show: cv.with(
  given: "Abdullah Alperen",
  family: "Sen",
  contacts: (
    [#envelope #link("mailto:a.alperen.sen@gmail.com")[a.alperen.sen\@gmail.com]],
    [#code #link("https://github.com/a-alperen-sen")[github.com/a-alperen-sen]],
    [#globe #link("https://a-alperen-sen.github.io")[a-alperen-sen.github.io]],
  ),
)

#section[Education][
  #entry(
    [Bachelor of Science in Mathematics & Computer Science],
    date: [2024–2027],
    place: [École Polytechnique (Institut Polytechnique de Paris), France],
  )[
    GPA 3.99 / 4.3
  ]
]

#section[Research][
  #entry(
    [Which Parts of the Harness Matter? Attacks on Multi-Agent LLM Systems],
    date: [Jan–Mar 2027],
    place: [ORAILIX, LIX, École Polytechnique],
    who: [supervised by Prof. Martin #surname("Gubri")],
    note: [bachelor thesis],
  )[
    Will add TAMAS, a benchmark of attacks on multi-agent systems, to the group's MASEval library,
    then vary single harness components (topology, message visibility, tool calling, error
    handling) across models, to measure which decide a system's vulnerability.
  ]

  #entry(
    [Universality of MLPs through Grokking on Modular Addition],
    date: [2026],
  )[
    - Asked whether MLPs that differ only in their training sample reach the same internal solution
      for addition mod 67. Trained 8 seeds at each of five widths (32–8192) and tracked
      functional agreement, linear CKA, Git Re-Basin aligned weight distance and the
      linear-mode-connectivity barrier across the grokking transition.
    - Found behavioral sameness without representational sameness: after grokking the networks
      agree on essentially the whole test set, yet CKA stays near 0.2 and a loss barrier survives
      optimal permutation alignment, at every width.
  ]

  #entry(
    [Formalizing Free Bifibrations in Lean 4],
    tech: [Lean 4],
    date: [2026],
    place: [Partout, LIX, École Polytechnique],
    who: [supervised by Prof. Noam #surname("Zeilberger")],
  )[
    - Formalized the sequent calculus of _The Free Bifibration on a Functor_ (#surname("Clarke"), #surname("Scherer"),
      #surname("Zeilberger")\; #link("https://arxiv.org/abs/2511.07314")[arXiv:2511.07314]): formulas,
      derivations and permutation equivalence as indexed inductive types, interpreted into an
      arbitrary bifibration.
    - Proved that the interpretation respects permutation equivalence, and proved cut admissibility.
  ]

  #entry(
    [Maximal Strains in an Origami Base],
    date: [2022],
    place: [Pioneer Academics],
    who: [supervised by Prof. Frank #surname("Peiris"), Kenyon College],
    note: [grade A],
  )[
    Computed the maximal strain a crease pattern puts on the paper, to choose paper for a model.
  ]
]

#section[Projects][
  #entry([Plain-text Productivity App], tech: [Python #dot JavaScript], date: [2026–present])[
    A to-do system kept in plain Markdown files (tasks, calendar, journal), with a local web app
    over them. The files stay the source of truth, so edits made by hand show up live.
  ]

  #entry([Origami Workbench], tech: [TypeScript], date: [2026–present])[
    Crease-pattern editor that checks the Maekawa and Kawasaki conditions live and computes the
    flat-folded state with a valid layer order; imports and exports FOLD files.
  ]

  #full-only[#entry([#link("https://github.com/a-alperen-sen/lambek-calculus")[Lambek Calculus]], tech: [Haskell], date: [2026])[
    A small natural-language interface built on the Lambek calculus.
  ]

  #entry([Toroidal Tic-Tac-Toe], tech: [C #dot Python], date: [2026])[
    Solved tic-tac-toe on a 4 × 4 torus, where lines wrap around, by minimax: the first player
    has a forced win.
  ]]

  #entry([en-passant], tech: [C++], date: [2025], who: [team of four])[
    UCI chess engine. Personally implemented magic-bitboard move generation, alpha-beta search
    with null-move pruning, transposition tables, and killer and MVV-LVA move ordering.
  ]

  #full-only[#entry([Algorithmic Cryptocurrency Trading], tech: [Python], date: [2024],
    who: [with Emre #surname("Yılmaz")])[
    - Mean-reversion strategy for BTC/USDT futures on polynomial-regression bands, with live
      leveraged execution through the Binance API.
    - Backtesting engine with a simulated exchange and fee model; grid search over 240 parameter
      combinations.
  ]]
]

#section[Honors][
  #entry(
    [Excellence Scholarship],
    date: [2025–present],
    place: [École Polytechnique Foundation],
    note: [merit-based, awarded to a few students each year],
  )
  #entry(
    [Research Science Institute (RSI)],
    date: [2022],
    place: [MIT & Center for Excellence in Education],
    note: [one of about thirty international participants],
  )
  #entry(
    [Bronze Medal, Turkish National Physics Olympiad],
    date: [2021],
  )[#full-only[
    Trained 2018–2022 under Prof. R. V. #surname("Dimitrov"): undergraduate physics and
    mathematics, about thirty hours a week outside school.
  ]]
]

#section[Skills][
  #facts(
    ([Technical], [Python (PyTorch, NumPy, TensorFlow), C, C++, Haskell, Lean 4, Rocq]),
    ([Languages], [Turkish (native), English (fluent), French (B1)]),
  )
]

#section[Activities][
  #entry([Origami Designer], date: [2012–present])[
    Design original models; taught four origami design workshops, in the UK, Germany and France.
  ]
  #full-only[#entry(
    [EXP Experimental Summer Workshop],
    date: [2025],
    place: [Czech Republic],
  )[
    Selective week-long workshop on collective intelligence, cyborgism and memetics, organized
    by researchers from Charles University and ACS.
  ]]
  #entry(
    [European Summer Program on Rationality (ESPR)],
    date: [2023, 2024],
    place: [University of Oxford]
  )[
    Selective workshop on applied rationality and decision-making.
  ]
  #full-only[#entry([Translator], date: [2020–2021])[
    Translated Jaan #surname("Kalda")'s physics olympiad handouts on kinematics, mechanics and thermodynamics
    into Turkish.
  ]]
]
