(* ============================================================
   Synopsis: Decay Properties of Quarkonium
   Language : Wolfram Language (.wl)
   Usage    : In Mathematica, run  Get["Quarkonium_Synopsis.wl"]
              A PDF is written to the same directory.
   ============================================================ *)

(* ---------- Colour palette ---------- *)
navyBlue  = RGBColor[0.07, 0.20, 0.48];
steelBlue = RGBColor[0.27, 0.51, 0.71];
bgBlue    = RGBColor[0.91, 0.95, 0.99];
charcoal  = GrayLevel[0.18];
midGray   = GrayLevel[0.45];
rulePen   = GrayLevel[0.65];

(* ---------- Cell-builder helpers ---------- *)

titleCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 30, FontWeight -> "Bold",
    FontFamily -> "Georgia", FontColor -> navyBlue]],
  "Text", TextAlignment -> Center,
  CellMargins -> {{72, 72}, {28, 6}},
  CellFrame -> {{0,0},{0,0}}, Background -> None]

subtitleCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 16, FontSlant -> "Italic",
    FontFamily -> "Georgia", FontColor -> steelBlue]],
  "Text", TextAlignment -> Center,
  CellMargins -> {{72, 72}, {4, 4}}]

metaCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 10, FontFamily -> "Helvetica",
    FontColor -> midGray]],
  "Text", TextAlignment -> Center,
  CellMargins -> {{72, 72}, {4, 20}}]

hruleCell[] := Cell[BoxData[
  GraphicsBox[
    {AbsoluteThickness[1.8], navyBlue, LineBox[{{0,0},{1,0}}]},
    AspectRatio -> 0.007, ImageSize -> Full,
    ImagePadding -> {{0,0},{0,0}}]],
  "Output", Selectable -> False,
  CellMargins -> {{72, 72}, {4, 10}},
  CellFrame -> None, Background -> None]

thinRuleCell[] := Cell[BoxData[
  GraphicsBox[
    {AbsoluteThickness[0.7], rulePen, LineBox[{{0,0},{1,0}}]},
    AspectRatio -> 0.005, ImageSize -> Full,
    ImagePadding -> {{0,0},{0,0}}]],
  "Output", Selectable -> False,
  CellMargins -> {{72, 72}, {2, 6}},
  CellFrame -> None, Background -> None]

sectionCell[num_, txt_] := Cell[
  TextData[StyleBox[
    If[num === "", txt, ToString[num] <> ".  " <> txt],
    FontSize -> 15, FontWeight -> "Bold",
    FontFamily -> "Georgia", FontColor -> navyBlue]],
  "Text",
  CellMargins -> {{72, 72}, {24, 8}}]

subsectionCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 13, FontWeight -> "Bold",
    FontFamily -> "Georgia", FontColor -> steelBlue]],
  "Text",
  CellMargins -> {{72, 72}, {14, 5}}]

bodyCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 12, FontFamily -> "Times New Roman",
    FontColor -> charcoal]],
  "Text", LineSpacing -> {1.5, 0},
  CellMargins -> {{72, 72}, {4, 4}}]

abstractCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 11, FontSlant -> "Italic",
    FontFamily -> "Times New Roman", FontColor -> charcoal]],
  "Text", LineSpacing -> {1.5, 0},
  Background -> bgBlue,
  CellFrame -> {{4, 0}, {0, 0}},
  CellFrameColor -> steelBlue,
  CellFrameMargins -> {{14, 12}, {10, 10}},
  CellMargins -> {{72, 72}, {6, 20}}]

bulletCell[txt_] := Cell[
  TextData[{
    StyleBox["\[FilledSmallSquare]  ",
      FontColor -> steelBlue, FontSize -> 11],
    StyleBox[txt,
      FontSize -> 12, FontFamily -> "Times New Roman",
      FontColor -> charcoal]}],
  "Text", LineSpacing -> {1.4, 0},
  CellMargins -> {{96, 72}, {2, 2}}]

eqCell[boxexpr_] := Cell[
  BoxData[boxexpr], "Output",
  TextAlignment -> Center,
  CellMargins -> {{72, 72}, {10, 10}}]

refCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize -> 11, FontFamily -> "Times New Roman",
    FontColor -> charcoal]],
  "Text", LineSpacing -> {1.3, 0},
  CellMargins -> {{82, 72}, {3, 3}}]

(* ============================================================
   DOCUMENT ASSEMBLY
   ============================================================ *)

synopsis = Notebook[{

  (* ======================== HEADER / TITLE ======================== *)

  Cell[BoxData[GraphicsBox[
    {RGBColor[0.07,0.20,0.48],
     FilledCurveBox[
       {{{1,4,3},{1,3,3},{1,3,3},{1,3,3}}},
       {{{0,1},{0,0},{1,0},{1,1}}}]},
    PlotRange -> {{0,1},{0,1}},
    AspectRatio -> 0.06, ImageSize -> Full,
    ImagePadding -> {{0,0},{0,0}}]],
  "Output", Selectable -> False,
  CellMargins -> {{0,0},{0,0}},
  CellFrame -> None, Background -> None],

  titleCell["Decay Properties of Quarkonium"],
  subtitleCell["A Synopsis"],
  metaCell["Department of Physics  \[Bullet]  Quantum Chromodynamics  \[Bullet]  Hadron Physics"],
  hruleCell[],

  (* ======================== ABSTRACT ======================== *)

  sectionCell["", "Abstract"],
  abstractCell[
    "Quarkonium \[LongDash] the bound state of a heavy quark q and its own antiquark \
\!\(\*OverscriptBox[\(q\), \("-"\)]\) \[LongDash] occupies a unique niche in particle physics \
as a system where both perturbative and non-perturbative aspects of Quantum Chromodynamics \
(QCD) are simultaneously at play. This synopsis surveys the principal decay properties of \
quarkonium: electromagnetic decays (leptonic, two-photon, radiative), strong-interaction \
decays (gluon annihilation, hadronic transitions, open-flavour modes), and, for the heaviest \
mixed-flavour systems, weak decays. The theoretical tools \[LongDash] Non-Relativistic QCD \
(NRQCD) factorisation, Cornell potential models, and lattice QCD \[LongDash] are outlined, \
and key formulae for partial widths and branching ratios are presented. Experimental \
highlights from BES\[ThinSpace]III, Belle\[ThinSpace]II, CLEO, and LHCb are noted."],

  (* ======================== SECTION 1 ======================== *)

  sectionCell[1, "Introduction"],

  subsectionCell["1.1  What Is Quarkonium?"],
  bodyCell[
    "Quarkonium is a flavour-neutral meson formed when a heavy quark q and its antiquark \
\!\(\*OverscriptBox[\(q\), \("-"\)]\) bind into a colour-singlet state through the strong \
interaction. Because the quark mass \!\(\*SubscriptBox[\(m\), \(q\)]\) > \
\!\(\*SubscriptBox[\(\[CapitalLambda]\), \(QCD\)]\) \[TildeEqual] 200\[ThinSpace]MeV, the \
constituents move non-relativistically (\!\(\*SuperscriptBox[\(v\), \(2\)]\)/c \[LessEqual] 1), \
enabling a systematic expansion in the small velocity parameter \
\!\(\*SuperscriptBox[\(v\), \(2\)]\). Two families dominate the experimental landscape:"],

  bulletCell["Charmonium  (c\!\(\*OverscriptBox[\(c\), \("-"\)]\)):  \!\(\*SubscriptBox[\(m\), \(c\)]\) \[TildeEqual] 1.5 GeV/c\!\(\*SuperscriptBox[\(2\), \(\)]\),  v\!\(\*SuperscriptBox[\(2\), \(\)]\) \[TildeEqual] 0.30"],
  bulletCell["Bottomonium  (b\!\(\*OverscriptBox[\(b\), \("-"\)]\)):  \!\(\*SubscriptBox[\(m\), \(b\)]\) \[TildeEqual] 4.8 GeV/c\!\(\*SuperscriptBox[\(2\), \(\)]\),  v\!\(\*SuperscriptBox[\(2\), \(\)]\) \[TildeEqual] 0.10"],
  bulletCell["Toponium  (t\!\(\*OverscriptBox[\(t\), \("-"\)]\)):  not observed \[LongDash] the top quark decays electroweakly before a bound state can form"],

  bodyCell[
    "The study of quarkonium decays provides clean tests of QCD at the interface of short- and \
long-distance physics, precise measurements of the strong coupling \
\!\(\*SubscriptBox[\(\[Alpha]\), \(s\)]\), and sensitive probes of confinement dynamics."],

  subsectionCell["1.2  Spectrum Overview"],
  bodyCell[
    "The spectrum below open-flavour thresholds is rich: S-wave (\[Eta]c, J/\[Psi], \[Eta]b, \
\[CapitalUpsilon]) and P-wave (\[Chi]cJ, \!\(\*SubscriptBox[\(h\), \(c\)]\), \[Chi]bJ) states have \
all been observed. Above threshold, broad structures such as \[Psi](3770), \[CapitalUpsilon](4S), \
and \[CapitalUpsilon](5S) appear. Since 2003, more than twenty exotic XYZ states have been \
reported whose quantum numbers or masses resist a simple \
q\!\(\*OverscriptBox[\(q\), \("-"\)]\) interpretation."],

  (* ======================== SECTION 2 ======================== *)

  sectionCell[2, "Theoretical Framework"],

  subsectionCell["2.1  Cornell Potential Model"],
  bodyCell[
    "In the non-relativistic limit the q\!\(\*OverscriptBox[\(q\), \("-"\)]\) problem \
reduces to a Schr\[ODoubleDot]dinger equation with the Cornell potential:"],

  eqCell[RowBox[{
    "V", "(", "r", ")", "\[LongEqual]",
    RowBox[{"-", FractionBox["4", "3"]}],
    FractionBox[
      SubscriptBox["\[Alpha]", "s"],
      "r"],
    "+", "\[Sigma]", "\[ThinSpace]", "r"}]],

  bodyCell[
    "Here \!\(\*SubscriptBox[\(\[Alpha]\), \(s\)]\) is the strong coupling at the \
scale of the inverse Bohr radius, and \[Sigma] \[TildeEqual] 0.18\[ThinSpace]GeV\[ThinSpace]\!\(\*SuperscriptBox[\(2\), \(\)]\) \
is the string tension encoding linear confinement. Solving the eigenvalue problem yields \
the bound-state wave functions \
\!\(\*SubscriptBox[\(R\), \(nL\)]\)(r) whose values at the origin, \
|\!\(\*SubscriptBox[\(R\), \(nL\)]\)(0)|\!\(\*SuperscriptBox[\(2\), \(\)]\) (for L = 0) and \
|R'\!\(\*SubscriptBox[\(\), \(nL\)]\)(0)|\!\(\*SuperscriptBox[\(2\), \(\)]\) (for L = 1), appear as key inputs \
to the decay-width formulae."],

  subsectionCell["2.2  NRQCD Factorisation"],
  bodyCell[
    "Non-Relativistic QCD (Caswell\[Dash]Lepage 1986; Bodwin\[Dash]Braaten\[Dash]Lepage 1995) \
provides a rigorous EFT framework. The decay rate of a quarkonium state H into final state F \
is factorised as a sum over operators \!\(\*SubscriptBox[\(\[ScriptCapitalO]\), \(n\)]\):"],

  eqCell[RowBox[{
    "\[CapitalGamma]", "(", RowBox[{"H", "\[Rule]", "F"}], ")",
    "\[LongEqual]",
    UnderoverscriptBox["\[Sum]", "n", ""],
    FractionBox[
      RowBox[{SubscriptBox["C", "n"], "\[LeftDoubleBracket]",
        RowBox[{SubscriptBox["\[Alpha]", "s"], ",", "\[Mu]"}],
        "\[RightDoubleBracket]"}],
      SuperscriptBox["m",
        RowBox[{SubscriptBox["d", "n"], "-", "3"}]]],
    "\[LeftAngleBracket]", "H", "|",
    SubscriptBox["\[ScriptCapitalO]", "n"],
    "|", "H", "\[RightAngleBracket]"}]],

  bodyCell[
    "The short-distance coefficients \!\(\*SubscriptBox[\(C\), \(n\)]\) are computed \
perturbatively, while the long-distance matrix elements \
\!\(\*TemplateBox[{\"H\",SubscriptBox[\"\\[ScriptCapitalO]\",\"n\"],\"H\"},\
\"BraKetSeq\"]\) encode non-perturbative QCD and scale as \
\!\(\*SuperscriptBox[\(v\), \(dn-3\)]\). The velocity counting rules determine the \
relative importance of each operator."],

  subsectionCell["2.3  Lattice QCD"],
  bodyCell[
    "First-principles lattice calculations provide the wave function at the origin \
and radial excitation energies with controlled uncertainties. Current unquenched \
(2+1+1 flavour) results agree with experiment at the 1\[Dash]3% level for mass \
splittings and at 5\[Dash]10% for decay constants, limited by heavy-quark discretisation \
and electro-quenching effects."],

  (* ======================== SECTION 3 ======================== *)

  sectionCell[3, "Electromagnetic Decay Channels"],

  subsectionCell["3.1  Leptonic Decays  (\!\(\*SuperscriptBox[\(J\), \(PC\)]\) = 1\[Dash]\[Dash])"],
  bodyCell[
    "Vector states (J/\[Psi], \[Psi](2S), \[CapitalUpsilon](nS)) carry the photon's \
quantum numbers and annihilate via a single virtual photon into a lepton pair \
\!\(\*SuperscriptBox[\(\[ScriptL]\), \(+\)]\)\!\(\*SuperscriptBox[\(\[ScriptL]\), \(-\)]\). \
The Van\[ThinSpace]Royen\[Dash]Weisskopf formula at leading order reads:"],

  eqCell[RowBox[{
    SubscriptBox["\[CapitalGamma]", "\[ScriptL]\[ScriptL]"],
    "\[LongEqual]",
    FractionBox[
      RowBox[{
        "16\[Pi]",
        SuperscriptBox["\[Alpha]", "2"],
        SuperscriptBox[SubscriptBox["e", "q"], "2"],
        SuperscriptBox["|",  ""],
        SubscriptBox["R", "nS"],
        SuperscriptBox["(0)|", "2"]}],
      SuperscriptBox[SubscriptBox["M", "V"], "2"]],
    "\[Times]",
    RowBox[{"(", RowBox[{"1", "\[LongDash]",
      FractionBox[
        RowBox[{"16", SubscriptBox["\[Alpha]", "s"]}],
        RowBox[{"3\[Pi]"}]],
      "+", "\[Ellipsis]"}], ")"}]}]],

  bodyCell[
    "Here \[Alpha] \[TildeEqual] 1/137 is the fine-structure constant, \
\!\(\*SubscriptBox[\(e\), \(q\)]\) the fractional quark charge (+2/3 for c, \[Dash]1/3 for b), \
and \!\(\*SubscriptBox[\(M\), \(V\)]\) the vector-meson mass. NLO corrections are \
large (\[TildeEqual] \[Minus]20%) and are included in precision extractions. \
Measured values:"],

  bulletCell["\[CapitalGamma](J/\[Psi] \[Rule] e\!\(\*SuperscriptBox[\(^+\),\(\)]\)e\!\(\*SuperscriptBox[\(^-\),\(\)]\)) = 5.55 \[PlusMinus] 0.14\[ThinSpace]keV"],
  bulletCell["\[CapitalGamma](\[CapitalUpsilon](1S) \[Rule] e\!\(\*SuperscriptBox[\(^+\),\(\)]\)e\!\(\*SuperscriptBox[\(^-\),\(\)]\)) = 1.340 \[PlusMinus] 0.018\[ThinSpace]keV"],

  subsectionCell["3.2  Two-Photon Decays  (\!\(\*SuperscriptBox[\(J\), \(PC\)]\) = 0\[PlusMinus]+, 2++)"],
  bodyCell[
    "Pseudoscalar (\[Eta]c, \[Eta]b) states can decay to two real photons. \
The leading-order result is:"],

  eqCell[RowBox[{
    SubscriptBox["\[CapitalGamma]", "\[Gamma]\[Gamma]"],
    "\[LongEqual]",
    FractionBox[
      RowBox[{
        "12\[Pi]",
        SuperscriptBox["\[Alpha]", "2"],
        SuperscriptBox[SubscriptBox["e", "q"], "4"],
        SuperscriptBox["|",  ""],
        SubscriptBox["R", "10"],
        SuperscriptBox["(0)|", "2"]}],
      SuperscriptBox[SubscriptBox["M", "P"], "2"]],
    "\[Times]",
    RowBox[{"(", RowBox[{"1", "+", "\[Ellipsis]"}], ")"}]}]],

  bodyCell[
    "The ratio \!\(\*SubscriptBox[\(\[CapitalGamma]\), \(\[Gamma]\[Gamma]\)]\)/\
\!\(\*SubscriptBox[\(\[CapitalGamma]\), \(ee\)]\) \[Proportional] \
\!\(\*SuperscriptBox[SubscriptBox[\"e\", \"q\"], \"2\"]\) provides a direct test of \
the quark charge assignment. Tensor states \[Chi]c2 and \[Chi]b2 \
(J = 2) also decay to \[Gamma]\[Gamma] with a rate suppressed by an angular factor."],

  subsectionCell["3.3  Radiative Transitions"],
  bodyCell[
    "Electric dipole (E1) transitions connect quarkonium levels differing by \
\[CapitalDelta]L = \[PlusMinus]1, \[CapitalDelta]S = 0, emitting a photon of \
momentum k. The partial width is:"],

  eqCell[RowBox[{
    SubscriptBox["\[CapitalGamma]", "E1"],
    "\[LongEqual]",
    FractionBox["4", "3"],
    SuperscriptBox[SubscriptBox["e", "q"], "2"],
    "\[Alpha]",
    SuperscriptBox["k", "3"],
    RowBox[{"(", RowBox[{"2", SubscriptBox["J", "f"], "+", "1"}], ")"}],
    SuperscriptBox["|", ""],
    SubscriptBox["\[ScriptCapitalE]", "fi"],
    SuperscriptBox["|", "2"]}]],

  bodyCell[
    "Here \!\(\*SubscriptBox[\(\[ScriptCapitalE]\), \(fi\)]\) is the dipole matrix element \
computed from the overlap of initial and final radial wave functions. Magnetic M1 transitions \
(e.g., J/\[Psi] \[Rule] \[Eta]c + \[Gamma], \[CapitalUpsilon] \[Rule] \[Eta]b + \[Gamma]) \
involve a quark-spin flip (\[CapitalDelta]S = 1) and probe the hyperfine splitting directly. \
The photon momentum for J/\[Psi] \[Rule] \[Eta]c + \[Gamma] is k \[TildeEqual] 115\[ThinSpace]MeV, \
and the measured branching fraction is \[ScriptB] \[TildeEqual] 1.7%."],

  (* ======================== SECTION 4 ======================== *)

  sectionCell[4, "Strong Decay Channels"],

  subsectionCell["4.1  Gluon Annihilation (Below Threshold)"],
  bodyCell[
    "Below open-flavour thresholds, quarkonium states annihilate into gluons. \
C-parity and the Landau\[Dash]Yang theorem set the minimum gluon number:"],

  bulletCell["\!\(\*SuperscriptBox[\(J\), \(PC\)]\) = 1\[Dash]\[Dash]  (J/\[Psi], \[CapitalUpsilon])  \[Rule]  3g,  or  2g + \[Gamma]"],
  bulletCell["\!\(\*SuperscriptBox[\(J\), \(PC\)]\) = 0\[PlusMinus]+  (\[Eta]c, \[Eta]b)  \[Rule]  2g"],
  bulletCell["\!\(\*SuperscriptBox[\(J\), \(PC\)]\) = 0++, 2++  (\[Chi]c0, \[Chi]c2)  \[Rule]  2g"],

  bodyCell["The hadronic width of a \!\(\*SuperscriptBox[\(^3S\), \(1\)]\) \
(vector) state at leading order is:"],

  eqCell[RowBox[{
    SubscriptBox["\[CapitalGamma]", "had"],
    "\[LongEqual]",
    FractionBox[
      RowBox[{
        "10\[Pi]",
        RowBox[{"(", RowBox[{SuperscriptBox["\[Pi]","2"], "-", "9"}], ")"}],
        SuperscriptBox[SubscriptBox["\[Alpha]","s"],"3"],
        SuperscriptBox["|",  ""],
        SubscriptBox["R", "nS"],
        SuperscriptBox["(0)|", "2"]}],
      RowBox[{"81\[Pi]",
        SuperscriptBox[SubscriptBox["m", "q"], "2"]}]]}]],

  bodyCell[
    "Higher-order corrections in \!\(\*SubscriptBox[\(\[Alpha]\), \(s\)]\) are \
substantial (\[TildeEqual] 40\[Dash]50%) and are known at NLO. \
The total width \!\(\*SubscriptBox[\(\[CapitalGamma]\), \(tot\)]\)(J/\[Psi]) = 92.9\[ThinSpace]keV \
is overwhelmingly hadronic (\[ScriptB]_had \[TildeEqual] 87.7%)."],

  subsectionCell["4.2  Hadronic Transitions"],
  bodyCell[
    "Higher-lying states cascade to lower-lying ones by emitting light hadrons \
(predominantly \[Pi]\[Pi] or \[Eta]). These transitions are described by the QCD \
multipole expansion (QCDME) in which the emitted gluons are expanded in powers of \
the radiation wavelength divided by the bound-state size. The dipion spectrum in \
\[CapitalUpsilon](2S) \[Rule] \[CapitalUpsilon](1S) + \[Pi]\[Pi] peaks near the \
kinematic boundary, consistent with a scalar resonance \
(\!\(\*SubscriptBox[\(f\), \(0\)]\)(500)/\[Sigma]) contribution. Selected branching fractions:"],

  bulletCell["\[ScriptB](\[CapitalUpsilon](2S) \[Rule] \[CapitalUpsilon](1S) + \[Pi]\!\(\*SuperscriptBox[\(^+\),\(\)]\)\[Pi]\!\(\*SuperscriptBox[\(^-\),\(\)]\)) = 17.9 \[PlusMinus] 0.4%"],
  bulletCell["\[ScriptB](\[CapitalUpsilon](3S) \[Rule] \[CapitalUpsilon](1S) + \[Pi]\!\(\*SuperscriptBox[\(^+\),\(\)]\)\[Pi]\!\(\*SuperscriptBox[\(^-\),\(\)]\)) = 4.37 \[PlusMinus] 0.08%"],
  bulletCell["\[ScriptB](\[Psi](2S) \[Rule] J/\[Psi] + \[Pi]\!\(\*SuperscriptBox[\(^+\),\(\)]\)\[Pi]\!\(\*SuperscriptBox[\(^-\),\(\)]\)) = 34.68 \[PlusMinus] 0.04%"],

  subsectionCell["4.3  Open-Flavour Decays (Above Threshold)"],
  bodyCell[
    "Above the D\!\(\*OverscriptBox[\(D\), \("-"\)]\) or B\!\(\*OverscriptBox[\(B\), \("-"\)]\) \
thresholds, strong decays into meson pairs dominate with widths orders of magnitude larger \
than the sub-threshold states:"],

  bulletCell["\[Psi](3770):  lies 40\[ThinSpace]MeV above D\!\(\*OverscriptBox[\(D\), \("-"\)]\) threshold;  \!\(\*SubscriptBox[\(\[CapitalGamma]\), \(tot\)]\) \[TildeEqual] 27\[ThinSpace]MeV;  \[ScriptB](D\!\(\*OverscriptBox[\(D\), \("-"\)]\)) \[TildeEqual] 93%"],
  bulletCell["\[CapitalUpsilon](4S):  m = 10.58\[ThinSpace]GeV;  \!\(\*SubscriptBox[\(\[CapitalGamma]\), \(tot\)]\) \[TildeEqual] 20\[ThinSpace]MeV;  \[ScriptB](B\!\(\*OverscriptBox[\(B\), \("-"\)]\)) > 96%  \[LongDash] the workhorse for B-physics at \[ScriptB]-factories"],

  bodyCell[
    "The coupling to open-flavour channels also modifies the masses and widths of \
nearby sub-threshold states through hadronic loop corrections, an effect that \
complicates unambiguous spectroscopic assignments for states near threshold."],

  (* ======================== SECTION 5 ======================== *)

  sectionCell[5, "Weak Decays"],
  bodyCell[
    "For quarkonium below open-flavour threshold, weak-interaction decays are negligible \
compared with QCD and QED modes. However, the \!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\) \
meson \[LongDash] a mixed-flavour c\!\(\*OverscriptBox[\(b\), \("-"\)]\) bound state \
with mass 6.274\[ThinSpace]GeV \[LongDash] has no strong or electromagnetic decay to \
lower-mass states and decays exclusively via the weak interaction:"],

  bulletCell["b \[Rule] c + \!\(\*SuperscriptBox[\(W\), \(-\)]\)  (dominant hadronic mode)"],
  bulletCell["c \[Rule] s + \!\(\*SuperscriptBox[\(W\), \(+\)]\)  (sub-dominant)"],
  bulletCell["\!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\) \[Rule] J/\[Psi] + \!\(\*SuperscriptBox[\(\[Pi]\), \(+\)]\)  (\[ScriptB] \[TildeEqual] 0.49%)  \[LongDash] discovery and benchmark channel"],
  bulletCell["Leptonic: \!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\) \[Rule] \!\(\*SubscriptBox[\(\[Tau]\), \(\)]\)\!\(\*SubscriptBox[\(\[Nu]\), \(\[Tau]\)]\)  (\[ScriptB] \[TildeEqual] few %)"],

  bodyCell[
    "The \!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\) lifetime \
\[Tau] = 0.510 \[PlusMinus] 0.009\[ThinSpace]ps is well measured by LHCb. Theoretical \
predictions based on the operator product expansion (OPE) and NRQCD agree with experiment \
at the 10\[Dash]15% level, limited by uncertainties in \!\(\*SubscriptBox[\(m\), \(b\)]\), \
\!\(\*SubscriptBox[\(m\), \(c\)]\), and higher-order colour-octet matrix elements."],

  (* ======================== SECTION 6 ======================== *)

  sectionCell[6, "Key Experimental Results"],
  bodyCell["The table below summarises benchmark decay observables for the \
most important quarkonium states as measured at contemporary facilities."],

  Cell[BoxData[
    TagBox[
      GridBox[{
        {StyleBox["State",       FontWeight->"Bold", FontFamily->"Georgia"],
         StyleBox["\!\(\*SuperscriptBox[\(J\), \(PC\)]\)", FontWeight->"Bold", FontFamily->"Georgia"],
         StyleBox["\!\(\*SubscriptBox[\(\[CapitalGamma]\), \(tot\)]\)", FontWeight->"Bold", FontFamily->"Georgia"],
         StyleBox["Key branching fraction", FontWeight->"Bold", FontFamily->"Georgia"],
         StyleBox["Facility",   FontWeight->"Bold", FontFamily->"Georgia"]},
        {"J/\[Psi](1S)",        "1\[Dash]\[Dash]", "92.9 keV",
         "\[ScriptB](ee) = 5.97%  |  \[ScriptB](had) = 87.7%", "BES\[ThinSpace]III"},
        {"\[Eta]c(1S)",         "0\[Dash]+",       "32.0 MeV",
         "\[ScriptB](\[Gamma]\[Gamma]) = 0.158%", "BES\[ThinSpace]III, Belle"},
        {"\[Chi]c0(1P)",        "0++",             "10.8 MeV",
         "\[ScriptB](\[Gamma]\[Gamma]) = 0.214%", "BES\[ThinSpace]III"},
        {"\[Chi]c2(1P)",        "2++",             "1.97 MeV",
         "\[ScriptB](\[Gamma]\[Gamma]) = 0.273%", "BES\[ThinSpace]III"},
        {"\[CapitalUpsilon](1S)","1\[Dash]\[Dash]", "54.0 keV",
         "\[ScriptB](ee) = 2.38%  |  \[ScriptB](had) = 97.3%", "Belle\[ThinSpace]II"},
        {"\[Eta]b(1S)",         "0\[Dash]+",       "10 MeV (est.)",
         "\[ScriptB](\[Gamma]\[Gamma]) \[TildeEqual] 10\[Minus]4", "BaBar, Belle"},
        {"\!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\)",
         "0\[Minus]",  "\[Tau] = 0.510 ps",
         "\[ScriptB](J/\[Psi]\!\(\*SuperscriptBox[\(\[Pi]\), \(+\)]\)) = 0.49%", "LHCb"}},
      RowSpacings -> 0.9, ColumnSpacings -> 1.8,
      FrameStyle -> midGray, Frame -> True,
      ColumnAlignments -> {Left, Center, Center, Left, Center},
      Background -> {None,
        {RGBColor[0.07,0.20,0.48], bgBlue, None, bgBlue, None, bgBlue, None, bgBlue}}],
    "Grid"]],
  "Output",
  CellMargins -> {{72, 72}, {10, 18}}],

  (* ======================== SECTION 7 ======================== *)

  sectionCell[7, "Open Problems and Outlook"],

  bulletCell[
    "XYZ Exotica:  Since 2003 more than 20 exotic charmonium-like states (X(3872), \
\!\(\*SubscriptBox[\(Z\), \(c\)]\)(3900), \!\(\*SubscriptBox[\(P\), \(c\)]\) pentaquarks, \
\!\(\*SubscriptBox[\(T\), \(cc\)]\)\!\(\*SuperscriptBox[\(^+\), \(\)]\)) resist a simple \
q\!\(\*OverscriptBox[\(q\), \("-"\)]\) assignment. Mapping their decay patterns is essential \
to distinguish tetraquark, hadronic-molecule, and hybrid interpretations."],
  bulletCell[
    "Spin-Singlet Widths:  The decay widths of \[Eta]b(nS) and \[Eta]c(2S) carry \
direct information on the hyperfine interaction and spin-dependent potentials but remain \
experimentally challenging owing to broad natural widths and photon-energy resolution."],
  bulletCell[
    "\!\(\*SubscriptBox[\(\[Alpha]\), \(s\)]\) Extraction:  Leptonic and hadronic \
\[CapitalUpsilon](nS) widths offer competitive extractions of \
\!\(\*SubscriptBox[\(\[Alpha]\), \(s\)]\)(m_b) complementary to event-shape and \
lattice determinations; controlling NRQCD matrix elements is the dominant theory \
uncertainty."],
  bulletCell["Above-Threshold Bottomonium:  The \[CapitalUpsilon](5S) / \[CapitalUpsilon](6S) region exhibits strong coupled-channel effects and anomalous \!\(\*SubscriptBox[\(B\), \(s\)]\)\!\(\*SubscriptBox[\(\!\(\*OverscriptBox[\(B\), \("-"\)]\)\), \(s\)]\) production (the \[OpenCurlyDoubleQuote]\[CapitalUpsilon](5S) anomaly\[CloseCurlyDoubleQuote]). Belle\[ThinSpace]II data at 50\[ThinSpace]ab\[Minus]1 will be decisive."],
  bulletCell[
    "Quark\[Dash]Gluon Plasma Probe:  In heavy-ion collisions, sequential suppression \
of quarkonium states (J/\[Psi], \[CapitalUpsilon](nS)) in the QGP medium provides a \
thermometer for the deconfinement temperature; CMS and ALICE are actively measuring \
nuclear modification factors."],

  (* ======================== SECTION 8 ======================== *)

  sectionCell[8, "Conclusion"],
  bodyCell[
    "Quarkonium decay properties span a remarkable range of physics: electromagnetic \
probes of wave functions and quark charges, hadronic tests of multi-gluon dynamics and \
confinement, exotic states that challenge our picture of hadron spectroscopy, and weak \
decays that isolate the flavour structure of the Standard Model. The combination of \
high-luminosity experiments (Belle\[ThinSpace]II at 50\[ThinSpace]ab\[Minus]1, \
BES\[ThinSpace]III, LHCb Upgrade\[ThinSpace]II) with advances in NRQCD at higher loop \
orders and lattice QCD at physical pion masses promises to deepen both the precision \
and conceptual reach of quarkonium decay physics through the 2030s."],

  hruleCell[],

  (* ======================== REFERENCES ======================== *)

  sectionCell["", "References"],
  thinRuleCell[],

  refCell["[1]  T. Appelquist & H. D. Politzer, \[OpenCurlyDoubleQuote]Heavy Quarks and \
e+e\[Minus] Annihilation,\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 34, 43 (1975)."],
  refCell["[2]  G. T. Bodwin, E. Braaten & G. P. Lepage, \[OpenCurlyDoubleQuote]Rigorous QCD \
Corrections to P-wave Decay Rates,\[CloseCurlyDoubleQuote] Phys. Rev. D 51, 1125 (1995); \
Erratum: PRD 55, 5853 (1997)."],
  refCell["[3]  N. Brambilla et al. (Quarkonium Working Group), \[OpenCurlyDoubleQuote]Heavy \
Quarkonium: Progress, Puzzles and Opportunities,\[CloseCurlyDoubleQuote] Eur. Phys. J. C 71, \
1534 (2011). [arXiv:1010.4831]"],
  refCell["[4]  Particle Data Group (Workman et al.), \[OpenCurlyDoubleQuote]Review of Particle \
Physics,\[CloseCurlyDoubleQuote] PTEP 2022, 083C01 (2022). [pdg.lbl.gov]"],
  refCell["[5]  E. Eichten, K. Gottfried, T. Kinoshita, K. D. Lane & T.-M. Yan, \
\[OpenCurlyDoubleQuote]Charmonium: Comparison with Experiment,\[CloseCurlyDoubleQuote] \
Phys. Rev. D 21, 203 (1980)."],
  refCell["[6]  R. Van Royen & V. F. Weisskopf, \[OpenCurlyDoubleQuote]Hadron Decay Processes \
and the Quark Model,\[CloseCurlyDoubleQuote] Nuovo Cim. A 50, 617 (1967); Erratum: 51, 583 (1967)."],
  refCell["[7]  LHCb Collaboration, \[OpenCurlyDoubleQuote]Observation of \!\(\*SubscriptBox[\(J/\[Psi]\[Phi]\), \(\)]\) \
Structures Consistent with Exotic States,\[CloseCurlyDoubleQuote] \
Phys. Rev. Lett. 118, 022003 (2017)."],
  refCell["[8]  Belle II Collaboration, \[OpenCurlyDoubleQuote]The Belle II Physics Book,\
\[CloseCurlyDoubleQuote] PTEP 2019, 123C01 (2019). [arXiv:1808.10567]"],
  refCell["[9]  C. T. H. Davies et al. (HPQCD), \[OpenCurlyDoubleQuote]Bottomonium and B Mesons \
from Lattice NRQCD,\[CloseCurlyDoubleQuote] Phys. Rev. D 90, 074504 (2014)."]

}, StyleDefinitions -> "Default.nb",
  PrintingOptions -> {
    "PaperSize"              -> {612, 792},
    "PrintingMargins"        -> {{54, 54}, {54, 54}},
    "PrintingStyleEnvironment" -> "Printout",
    "FirstPageHeader"        -> False,
    "FirstPageFooter"        -> False}]

(* ---------- Export ---------- *)
outputPath = "C:\\TayyabMainWork\\Quarkonium_Decay_Synopsis.pdf"
Export[outputPath, synopsis]
Print["PDF written to: ", outputPath]
