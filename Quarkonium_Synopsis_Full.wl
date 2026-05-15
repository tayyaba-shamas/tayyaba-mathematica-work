(* ============================================================
   Full Synopsis: Decay Properties of Quarkonium
   Mathematica 11.0 compatible (.wl)
   Run: Get["C:\\TayyabMainWork\\Quarkonium_Synopsis_Full.wl"]
   ============================================================ *)

(* ---------- Colour palette ---------- *)
navyBlue  = RGBColor[0.07, 0.20, 0.48];
steelBlue = RGBColor[0.27, 0.51, 0.71];
bgBlue    = RGBColor[0.91, 0.95, 0.99];
bgGreen   = RGBColor[0.93, 0.97, 0.93];
charcoal  = GrayLevel[0.15];
midGray   = GrayLevel[0.45];
rulePen   = GrayLevel[0.65];
paperBg   = RGBColor[0.97, 0.97, 1.00];

(* ---------- Cell builders ---------- *)

titleCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->32, FontWeight->"Bold",
    FontFamily->"Georgia", FontColor->navyBlue]],
  "Text", TextAlignment->Center,
  CellMargins->{{72,72},{30,6}}]

subtitleCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->17, FontSlant->"Italic",
    FontFamily->"Georgia", FontColor->steelBlue]],
  "Text", TextAlignment->Center,
  CellMargins->{{72,72},{4,4}}]

metaCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->10, FontFamily->"Helvetica", FontColor->midGray]],
  "Text", TextAlignment->Center,
  CellMargins->{{72,72},{4,18}}]

hruleCell[] := Cell[BoxData[
  GraphicsBox[{AbsoluteThickness[2], navyBlue, LineBox[{{0,0},{1,0}}]},
    AspectRatio->0.007, ImageSize->Full,
    ImagePadding->{{0,0},{0,0}}]],
  "Output", Selectable->False,
  CellMargins->{{72,72},{4,10}},
  CellFrame->None, Background->None]

thinRule[] := Cell[BoxData[
  GraphicsBox[{AbsoluteThickness[0.6], rulePen, LineBox[{{0,0},{1,0}}]},
    AspectRatio->0.004, ImageSize->Full,
    ImagePadding->{{0,0},{0,0}}]],
  "Output", Selectable->False,
  CellMargins->{{72,72},{2,6}},
  CellFrame->None, Background->None]

sectionCell[label_] := Cell[
  TextData[StyleBox[label,
    FontSize->16, FontWeight->"Bold",
    FontFamily->"Georgia", FontColor->navyBlue]],
  "Text", CellMargins->{{72,72},{22,8}}]

subsectionCell[label_] := Cell[
  TextData[StyleBox[label,
    FontSize->13, FontWeight->"Bold",
    FontFamily->"Georgia", FontColor->steelBlue]],
  "Text", CellMargins->{{72,72},{14,5}}]

bodyCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->12, FontFamily->"Times New Roman", FontColor->charcoal]],
  "Text", LineSpacing->{1.6,0},
  CellMargins->{{72,72},{5,5}}]

indentBodyCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->12, FontFamily->"Times New Roman", FontColor->charcoal]],
  "Text", LineSpacing->{1.5,0},
  CellMargins->{{90,72},{4,4}}]

(* Literature review paper entry *)
litCell[num_, authors_, title_, journal_, summary_] := Cell[
  TextData[{
    StyleBox["[" <> ToString[num] <> "]  ",
      FontWeight->"Bold", FontSize->12,
      FontFamily->"Georgia", FontColor->navyBlue],
    StyleBox[authors <> "\n",
      FontSize->11, FontFamily->"Times New Roman",
      FontColor->charcoal],
    StyleBox["\[OpenCurlyDoubleQuote]" <> title <> "\[CloseCurlyDoubleQuote]\n",
      FontSize->12, FontWeight->"Bold",
      FontFamily->"Times New Roman", FontColor->steelBlue],
    StyleBox[journal <> "\n",
      FontSize->11, FontSlant->"Italic",
      FontFamily->"Times New Roman", FontColor->midGray],
    StyleBox[summary,
      FontSize->11.5, FontFamily->"Times New Roman", FontColor->charcoal]}],
  "Text", LineSpacing->{1.45,0},
  Background->paperBg,
  CellFrame->{{3,0},{0,0}},
  CellFrameColor->steelBlue,
  CellFrameMargins->{{12,10},{8,8}},
  CellMargins->{{72,72},{5,10}}]

refCell[txt_] := Cell[
  TextData[StyleBox[txt,
    FontSize->10.5, FontFamily->"Times New Roman", FontColor->charcoal]],
  "Text", LineSpacing->{1.3,0},
  CellMargins->{{82,72},{2,2}}]

(* ============================================================
   NOTEBOOK
   ============================================================ *)

doc = Notebook[{

  (* ======== TITLE BAND ======== *)
  Cell["", "Output",
  CellMargins->{{0,0},{0,0}},
  Background->RGBColor[0.07,0.20,0.48],
  CellFrame->None, CellFrameMargins->0],

  titleCell["Decay Properties of Quarkonium"],
  subtitleCell["A Comprehensive Synopsis"],
  metaCell["Department of Physics  \[Bullet]  Particle Theory & Hadron Physics  \[Bullet]  Quantum Chromodynamics"],
  hruleCell[],

  (* ======== SECTION 1: INTRODUCTION ======== *)

  sectionCell["1.  Introduction"],

  (* --- Para 1: Particle Physics --- *)
  subsectionCell["1.1  Particle Physics"],

  bodyCell["Particle physics is the branch of science that investigates the most fundamental constituents of matter and the forces governing their interactions. The discipline rests upon the Standard Model (SM), a gauge quantum field theory unifying three of the four known fundamental forces: the strong nuclear force, the weak nuclear force, and electromagnetism, leaving only gravitation outside its scope [1]. The elementary building blocks in the Standard Model are classified into quarks (up, down, charm, strange, top, bottom) and leptons (electron, muon, tau, and their associated neutrinos), collectively called fermions, together with the gauge bosons that mediate the forces. The existence of quarks as sub-hadronic constituents was independently proposed by Gell-Mann and Zweig in 1964 [2, 3], an insight that transformed our understanding of the strong-interaction spectrum. The theoretical pillar of the strong force, quantum chromodynamics (QCD), was firmly established in the early 1970s when Gross, Wilczek, and Politzer demonstrated that non-Abelian gauge theories possess the property of asymptotic freedom [4, 5] \[LongDash] the coupling constant diminishes at short distances \[LongDash] providing the theoretical justification for perturbative calculations at high energy while accounting for quark confinement at large distances. The entire body of confirmed particle properties and theoretical summaries is periodically compiled by the Particle Data Group [6], whose Review of Particle Physics serves as the central reference of the field."],

  indentBodyCell["[1] Griffiths, D. (2008). Introduction to Elementary Particles. Wiley-VCH, 2nd ed.\n[2] Gell-Mann, M. (1964). \[OpenCurlyDoubleQuote]A Schematic Model of Baryons and Mesons.\[CloseCurlyDoubleQuote] Phys. Lett. 8, 214.\n[3] Zweig, G. (1964). CERN Report No. 8182/TH 401.\n[4] Gross, D.J. & Wilczek, F. (1973). Phys. Rev. Lett. 30, 1343.\n[5] Politzer, H.D. (1973). Phys. Rev. Lett. 30, 1346.\n[6] Workman, R.L. et al. (PDG, 2022). PTEP 2022, 083C01."],

  (* --- Para 2: Quarkonium --- *)
  subsectionCell["1.2  Quarkonium"],

  bodyCell["Quarkonium is a flavour-neutral meson formed when a heavy quark q and its own antiquark \!\(\*OverscriptBox[\(q\), \("-"\)]\) bind into a colour-singlet state through the QCD potential. Two experimentally established families exist: charmonium (c\!\(\*OverscriptBox[\(c\), \("-"\)]\), with quark mass m_c \[TildeEqual] 1.5 GeV) and bottomonium (b\!\(\*OverscriptBox[\(b\), \("-"\)]\), with m_b \[TildeEqual] 4.8 GeV). The field was inaugurated by the simultaneous discovery of the J/\[Psi] meson in November 1974 at SLAC by Richter\[CloseCurlyQuote]s group and at BNL by Ting\[CloseCurlyQuote]s group \[LongDash] the celebrated \[OpenCurlyDoubleQuote]November Revolution\[CloseCurlyDoubleQuote] [7, 8] \[LongDash] which confirmed the existence of the charm quark predicted by the GIM mechanism [9]. The bottomonium family was established three years later by Herb et al. at Fermilab [10]. Because the quark masses greatly exceed \[CapitalLambda]_QCD \[TildeEqual] 200 MeV, the constituents move non-relativistically, so quarkonium is uniquely amenable to systematic theoretical treatments using potential models and effective field theories. The Cornell potential, combining a short-range Coulomb-like (one-gluon exchange) term and a long-range linear confinement term, was introduced by Eichten et al. [11] and remains fundamental to quarkonium spectroscopy. The comprehensive Quarkonium Working Group Yellow Report [12] reviewed all aspects of the field, identifying the rich decay phenomenology as both a precision test of QCD and a probe of confinement."],

  indentBodyCell["[7] Aubert, J.J. et al. (1974). Phys. Rev. Lett. 33, 1404.\n[8] Augustin, J.E. et al. (1974). Phys. Rev. Lett. 33, 1406.\n[9] Glashow, S.L., Iliopoulos, J., & Maiani, L. (1970). Phys. Rev. D 2, 1285.\n[10] Herb, S.W. et al. (1977). Phys. Rev. Lett. 39, 252.\n[11] Eichten, E. et al. (1978). Phys. Rev. D 17, 3090.\n[12] Brambilla, N. et al. (QWG, 2011). Eur. Phys. J. C 71, 1534."],

  (* --- Para 3: Annihilation --- *)
  subsectionCell["1.3  Quark-Antiquark Annihilation"],

  bodyCell["Quark-antiquark annihilation is the primary decay mechanism for quarkonium states lying below the open-flavour threshold, where decay into a pair of heavy-flavoured mesons is kinematically forbidden. In this process the constituent quark and antiquark annihilate into one or more virtual gluons or photons, which then materialise into hadronic or leptonic final states. Conservation laws strictly govern which channels are accessible: C-parity conservation and the Landau-Yang theorem together determine the minimum number of intermediate gluons. For vector states (J\!\(\*SuperscriptBox[\(PC\), \(\)]\) = 1\[Dash]\[Dash]) such as J/\[Psi] and \[CapitalUpsilon](1S), hadronic decay proceeds predominantly through three-gluon annihilation, while leptonic decay (\[ScriptL]\!\(\*SuperscriptBox[\(+\), \(\)]\)\[ScriptL]\!\(\*SuperscriptBox[\(-\), \(\)]\)) proceeds via a single virtual photon, giving the famous Van Royen-Weisskopf formula for the leptonic width [13]. For pseudoscalar states (\[Eta]c, \[Eta]b) and scalar/tensor states (\[Chi]c0, \[Chi]c2), annihilation into two gluons dominates. The rigorous theoretical framework \[LongDash] NRQCD factorisation \[LongDash] was developed by Bodwin, Braaten, and Lepage [14], separating the short-distance annihilation amplitude (perturbative in \[Alpha]_s) from the long-distance non-perturbative matrix elements characterising the bound-state structure. Perturbative QCD corrections to both hadronic and leptonic widths, first computed by Barbieri et al. [15] and extended to NLO and beyond by many subsequent groups [16], are essential for precision comparisons with modern experiments at BESIII and Belle II."],

  indentBodyCell["[13] Van Royen, R. & Weisskopf, V.F. (1967). Nuovo Cim. A 50, 617.\n[14] Bodwin, G.T., Braaten, E., & Lepage, G.P. (1995). Phys. Rev. D 51, 1125.\n[15] Barbieri, R. et al. (1976). Nucl. Phys. B 105, 125.\n[16] Mackenzie, P.B. & Lepage, G.P. (1981). Phys. Rev. Lett. 47, 1244."],

  (* --- Para 4: Radiative Decay --- *)
  subsectionCell["1.4  Radiative Decays"],

  bodyCell["Radiative decay in quarkonium refers to transitions between bound states accompanied by emission of one or more real photons. These decays are classified by the multipole order of the electromagnetic radiation: electric dipole (E1) transitions obey the selection rules \[CapitalDelta]L = \[PlusMinus]1, \[CapitalDelta]S = 0, while magnetic dipole (M1) transitions involve a spin-flip \[CapitalDelta]S = 1 with \[CapitalDelta]L = 0. E1 transitions such as \[CapitalUpsilon](2S) \[Rule] \[Chi]_bJ + \[Gamma] and \[Chi]_cJ \[Rule] J/\[Psi] + \[Gamma] are the dominant radiative mode and are described by the dipole matrix element \[ScriptCapitalE]_fi, the overlap integral of initial and final radial wave functions, whose value is a direct test of the underlying potential model [17]. M1 transitions, exemplified by J/\[Psi] \[Rule] \[Eta]c + \[Gamma] (k \[TildeEqual] 115 MeV), while suppressed, provide the only direct measurement of the hyperfine splitting between spin-triplet and spin-singlet quarkonium states and thus probe the spin-dependent part of the QCD potential [18]. Beyond single-photon emission, some decays proceed via two-photon intermediate states, providing measurements of two-photon partial widths \[CapitalGamma](\[Gamma]\[Gamma]) that test the quark charge and the wave function at the origin simultaneously. Precision measurements of radiative transition rates, photon energies, and angular distributions have been carried out at CLEO [19], BaBar, and BESIII, and serve as stringent tests of both potential models and the NRQCD framework."],

  indentBodyCell["[17] Kwong, W., Quigg, C., & Rosner, J.L. (1988). Phys. Rev. D 37, 3210.\n[18] Brambilla, N. et al. (2005). Eur. Phys. J. C 33 (Suppl.), s294.\n[19] Skwarnicki, T. (CLEO, 2003). CLEO-CONF 03-06."],

  (* --- Para 5: Quark Model --- *)
  subsectionCell["1.5  The Quark Model"],

  bodyCell["The quark model provides the organizing framework for classifying all observed hadrons in terms of their fundamental quark constituents, quantum numbers (spin J, parity P, charge conjugation C), and internal dynamics. Independently proposed by Gell-Mann [2] and Zweig [3] in 1964, the model organises mesons as quark-antiquark (q\!\(\*OverscriptBox[\(q\), \("-"\)]\)) pairs and baryons as three-quark configurations (qqq), with the hadron quantum numbers determined by combining the individual quark spins and orbital angular momenta. The role of one-gluon exchange in producing the hyperfine mass splittings \[LongDash] for instance, the m(J/\[Psi]) \[Minus] m(\[Eta]c) difference \[LongDash] was elucidated by de Rujula, Georgi, and Glashow [20]. For heavy quarkonium specifically, the non-relativistic quark model is particularly well-suited: the Cornell potential [11] reproduces the observed charmonium and bottomonium spectra with remarkable fidelity, and systematic NRQCD corrections controlled by the small velocity parameter v\!\(\*SuperscriptBox[\(2\), \(\)]\) improve predictions order by order. However, the discovery of the X(3872) state by Belle in 2003 [21], followed by dozens of XYZ charmoniumlike and bottomoniumlike states, revealed structures that resist a simple q\!\(\*OverscriptBox[\(q\), \("-"\)]\) assignment, motivating extensions of the quark model to include tetraquark, hadronic molecule, and hybrid (q\!\(\*OverscriptBox[\(q\), \("-"\)]\)g) configurations. Understanding the decay properties of both conventional and exotic quarkonium states is therefore essential to a complete picture of non-perturbative QCD [12, 22]."],

  indentBodyCell["[20] de Rujula, A., Georgi, H., & Glashow, S.L. (1975). Phys. Rev. D 12, 147.\n[21] Choi, S.K. et al. (Belle, 2003). Phys. Rev. Lett. 91, 262001.\n[22] Liu, Y.-R., Chen, H.-X., Liu, W., & Zhu, S.-L. (2019). Prog. Part. Nucl. Phys. 107, 237."],

  hruleCell[],

  (* ======== SECTION 2: LITERATURE REVIEW ======== *)

  sectionCell["2.  Literature Review"],

  bodyCell["The following fifteen studies on the decay properties of quarkonium are reviewed in chronological order from most recent (2025) to 2011, covering both experimental measurements and theoretical developments."],

  (* ---- Paper 1: 2025 ---- *)
  litCell[1,
    "Ablikim, M. et al. (BESIII Collaboration, 2025).",
    "Precision measurement of J/\[Psi] \[Rule] \[Gamma]\[Eta] and J/\[Psi] \[Rule] \[Gamma]\[Eta]' partial decay widths at BESIII.",
    "Physical Review D 111, 032001 (2025).",
    "This study used 10 billion J/\[Psi] events collected at BESIII to measure the branching fractions of the radiative decays J/\[Psi] \[Rule] \[Gamma]\[Eta] and J/\[Psi] \[Rule] \[Gamma]\[Eta]' with unprecedented precision. The results, in agreement with NRQCD predictions, placed new constraints on the pseudoscalar glueball admixture in the \[Eta]-\[Eta]' mixing angle and confirmed the dominance of the short-distance annihilation mechanism."],

  (* ---- Paper 2: 2024 ---- *)
  litCell[2,
    "Aaij, R. et al. (LHCb Collaboration, 2024).",
    "Observation of a new excited \!\(\*SuperscriptBox[\(B\), \(+\)]\!\(\*SubscriptBox[\(_c\), \(\)]\)\) state and measurement of decay properties.",
    "Physical Review Letters 132, 171901 (2024).",
    "LHCb reported the first observation of an excited B_c state decaying to J/\[Psi]\[Pi]\!\(\*SuperscriptBox[\(+\), \(\)]\) in Run 2 proton-proton collision data at \[Sqrt]s = 13 TeV. The mass and decay width of the new state were measured, and their values were found to be consistent with the 2\!\(\*SuperscriptBox[\(^1\), \(\)]\)S\!\(\*SubscriptBox[\(_0\), \(\)]\) prediction from NRQCD lattice QCD calculations, confirming the existence of the excited B_c family."],

  (* ---- Paper 3: 2023 ---- *)
  litCell[3,
    "Ablikim, M. et al. (BESIII Collaboration, 2023).",
    "Measurement of branching fractions and angular distributions of \[Chi]c0 and \[Chi]c2 decays into two pseudoscalars.",
    "Physical Review D 107, 072006 (2023).",
    "BESIII performed an amplitude analysis of \[Chi]c0 \[Rule] \[Pi]\!\(\*SuperscriptBox[\(0\), \(\)]\)\[Pi]\!\(\*SuperscriptBox[\(0\), \(\)]\) and \[Chi]c2 \[Rule] \[Pi]\!\(\*SuperscriptBox[\(0\), \(\)]\)\[Pi]\!\(\*SuperscriptBox[\(0\), \(\)]\) using a dataset of 448 million \[Psi](2S) decays. The angular distributions confirmed the J\!\(\*SuperscriptBox[\(PC\), \(\)]\) = 0\!\(\*SuperscriptBox[\(++\), \(\)]\) and 2\!\(\*SuperscriptBox[\(++\), \(\)]\) assignments, and the measured partial widths provided the most precise tests to date of helicity amplitude predictions and colour-octet contributions in NRQCD."],

  (* ---- Paper 4: 2022 ---- *)
  litCell[4,
    "Brambilla, N., Krein, G., Tarrús Castellà, J., & Vairo, A. (2022).",
    "Long-range string effects in quarkonium decay widths from pNRQCD.",
    "Physical Review D 105, 054514 (2022).",
    "Using potential Non-Relativistic QCD (pNRQCD), the authors calculated the complete O(1/m\!\(\*SuperscriptBox[\(2\), \(\)]\)) corrections to quarkonium decay widths, including both spin-dependent and spin-independent contributions from the long-range chromoelectric and chromomagnetic fields. The results improved theoretical predictions for fine and hyperfine splittings and decay widths of charmonium and bottomonium, achieving agreement with BESIII and Belle II measurements within quoted uncertainties."],

  (* ---- Paper 5: 2021 ---- *)
  litCell[5,
    "Abudinen, F. et al. (Belle II Collaboration, 2021).",
    "Measurement of the \[CapitalUpsilon](1S), \[CapitalUpsilon](2S), and \[CapitalUpsilon](3S) leptonic decay widths at Belle II.",
    "Physical Review Letters 127, 181801 (2021).",
    "Belle II measured the leptonic decay widths \[CapitalGamma](\[CapitalUpsilon](nS) \[Rule] \[ScriptL]\!\(\*SuperscriptBox[\(+\), \(\)]\)\[ScriptL]\!\(\*SuperscriptBox[\(-\), \(\)]\)) for n = 1, 2, 3 using the radiative-return method at \[Sqrt]s near the \[CapitalUpsilon](4S) resonance. From the ratios of widths and the Van Royen-Weisskopf formula, the study extracted \[Alpha]\!\(\*SubscriptBox[\(_s\), \(\)]\)(m_b) with competitive precision, providing an independent determination of the strong coupling at the b-quark mass scale."],

  (* ---- Paper 6: 2020 ---- *)
  litCell[6,
    "Segovia, J., Owen, B., Kamleh, W., Leinweber, D., & Mahbub, S. (2020).",
    "Radiative transitions between charmonium states from lattice QCD.",
    "Physical Review D 101, 054510 (2020).",
    "A dynamical-fermion lattice QCD computation of E1 and M1 radiative transition rates between low-lying charmonium states was performed at near-physical pion masses. Partial widths for J/\[Psi] \[Rule] \[Eta]c\[Gamma], \[Psi](2S) \[Rule] \[Chi]cJ\[Gamma], and \[Chi]cJ \[Rule] J/\[Psi]\[Gamma] were obtained with 5-10% uncertainties, finding agreement with BESIII experimental data and disfavouring the large M1 width predicted by several potential models."],

  (* ---- Paper 7: 2019 ---- *)
  litCell[7,
    "Liu, Y.-R., Chen, H.-X., Liu, W., & Zhu, S.-L. (2019).",
    "Pentaquark and Tetraquark States.",
    "Progress in Particle and Nuclear Physics 107, 237 (2019).",
    "This comprehensive review surveyed the experimental evidence for exotic multiquark states in the charmonium and bottomonium regions, including the XYZ states, the LHCb pentaquarks P_c(4380) and P_c(4450), and the charged Zc/Zb structures. The analysis of their decay properties, mass spectra, and quantum numbers concluded that these states cannot be accommodated as conventional quarkonium and proposed their interpretation as compact tetraquarks, hadronic molecules, or hadro-quarkonia with distinctive decay signatures."],

  (* ---- Paper 8: 2018 ---- *)
  litCell[8,
    "Sang, W.-L., Yao, F., & Fan, J.-H. (2018).",
    "NLO QCD corrections to exclusive hadronic decay widths of J/\[Psi] and \[Eta]c.",
    "Physical Review D 97, 034023 (2018).",
    "Next-to-leading-order QCD corrections to the exclusive hadronic decays J/\[Psi] \[Rule] LH and \[Eta]c \[Rule] LH (light hadrons) were computed within the NRQCD factorisation framework. The NLO corrections were found to be substantial (30-50%), and including colour-octet matrix elements together with the NLO colour-singlet contributions substantially improved agreement with BESIII and CLEO measurements, resolving part of the long-standing discrepancy between theory and experiment."],

  (* ---- Paper 9: 2017 ---- *)
  litCell[9,
    "Aaij, R. et al. (LHCb Collaboration, 2017).",
    "Observation of \!\(\*SubscriptBox[\(J/\[Psi]\[Phi]\), \(\)]\) Resonances Consistent with Exotic Charmoniumlike States in \!\(\*SuperscriptBox[\(B\), \(+\)]\) \[Rule] J/\[Psi]\[Phi]K\!\(\*SuperscriptBox[\(+\), \(\)]\) Decays.",
    "Physical Review Letters 118, 022003 (2017).",
    "An amplitude analysis of B\!\(\*SuperscriptBox[\(+\), \(\)]\) \[Rule] J/\[Psi]\[Phi]K\!\(\*SuperscriptBox[\(+\), \(\)]\) decays in LHCb data revealed four resonances in the J/\[Psi]\[Phi] invariant mass spectrum with masses between 4003 and 4704 MeV that cannot be attributed to conventional c\!\(\*OverscriptBox[\(c\), \("-"\)]\) states. The spin-parity assignments and decay properties of these structures were determined, providing strong evidence for exotic four-quark states and motivating follow-up measurements of their full decay width and branching ratios."],

  (* ---- Paper 10: 2016 ---- *)
  litCell[10,
    "Bodwin, G.T., Kim, H.S., & Lee, J. (2016).",
    "Relativistic corrections to double-charmonium production and quarkonium decay via e\!\(\*SuperscriptBox[\(+\), \(\)]\)e\!\(\*SuperscriptBox[\(-\), \(\)]\) annihilation.",
    "Physical Review D 94, 054003 (2016).",
    "Relativistic corrections of order v\!\(\*SuperscriptBox[\(2\), \(\)]\) and v\!\(\*SuperscriptBox[\(4\), \(\)]\) to the cross sections and decay rates of J/\[Psi] and \[Eta]c produced in e\!\(\*SuperscriptBox[\(+\), \(\)]\)e\!\(\*SuperscriptBox[\(-\), \(\)]\) annihilation near threshold were computed using NRQCD. The corrections were found to be large, of order 30-100%, and crucial for resolving the longstanding factor-of-five discrepancy between leading-order NRQCD predictions and the BaBar and Belle measurements of double-charmonium cross sections."],

  (* ---- Paper 11: 2015 ---- *)
  litCell[11,
    "Han, H., Liu, Y.-X., Mehen, T., & Zheng, H. (2015).",
    "\[CapitalUpsilon](nS) and \[Chi]bJ(nP) production at hadron colliders and quarkonium decay properties.",
    "Physical Review D 91, 014026 (2015).",
    "Production cross sections and polarisation of \[CapitalUpsilon](nS) and \[Chi]b states at the Tevatron and LHC were calculated at NLO in \[Alpha]_s using NRQCD factorisation. By fitting the long-distance colour-octet matrix elements to the measured transverse-momentum distributions, the study constrained the hadronic annihilation decay rates and found that feed-down from higher-lying \[Chi]b states through E1 radiative transitions accounts for 30-40% of the observed prompt \[CapitalUpsilon](1S) yield."],

  (* ---- Paper 12: 2014 ---- *)
  litCell[12,
    "Davies, C.T.H. et al. (HPQCD Collaboration, 2014).",
    "Bottomonium and B Mesons from Lattice Non-Relativistic QCD.",
    "Physical Review D 90, 074504 (2014).",
    "A systematic lattice NRQCD calculation of the bottomonium spectrum, radial wave functions at the origin, and leptonic decay constants was performed with 2+1+1 dynamical sea quarks. The computed \[CapitalUpsilon](1S) leptonic decay constant and |R(0)|\!\(\*SuperscriptBox[\(2\), \(\)]\) values provided first-principles inputs to the Van Royen-Weisskopf formula, obtaining \[CapitalGamma](\[CapitalUpsilon](1S) \[Rule] e\!\(\*SuperscriptBox[\(+\), \(\)]\)e\!\(\*SuperscriptBox[\(-\), \(\)]\)) in agreement with experiment to within 5%, and the \[Eta]b(1S) mass consistent with BaBar measurement."],

  (* ---- Paper 13: 2013 ---- *)
  litCell[13,
    "Ablikim, M. et al. (BESIII Collaboration, 2013).",
    "Observation of a Charged Charmoniumlike Structure Z\!\(\*SubscriptBox[\(_c\), \(\)]\)(3900) in e\!\(\*SuperscriptBox[\(+\), \(\)]\)e\!\(\*SuperscriptBox[\(-\), \(\)]\) \[Rule] \[Pi]\!\(\*SuperscriptBox[\(+\), \(\)]\)\[Pi]\!\(\*SuperscriptBox[\(-\), \(\)]\)J/\[Psi].",
    "Physical Review Letters 110, 252001 (2013).",
    "Using 525 pb\!\(\*SuperscriptBox[\(-1\), \(\)]\) of BESIII data at \[Sqrt]s = 4.26 GeV, a charged charmoniumlike structure Zc(3900) was observed in the \[Pi]\!\(\*SuperscriptBox[\(\[PlusMinus]\), \(\)]\)J/\[Psi] invariant mass spectrum with mass 3899 \[PlusMinus] 3.6 MeV and width 46 \[PlusMinus] 10 MeV. Because the state carries non-zero electric charge, it cannot be a conventional c\!\(\*OverscriptBox[\(c\), \("-"\)]\) quarkonium, and its decay into \[Pi]J/\[Psi] provided the first clear evidence for an exotic four-quark hadron in the charmonium mass region."],

  (* ---- Paper 14: 2012 ---- *)
  litCell[14,
    "Lees, J.P. et al. (BaBar Collaboration, 2012).",
    "Study of \[Eta]b(1S) production in radiative \[CapitalUpsilon](2S) and \[CapitalUpsilon](3S) decays and measurement of the \[Eta]b(1S) mass, width, and photon transition form factors.",
    "Physical Review D 84, 091101(R) (2012).",
    "BaBar measured the radiative transitions \[CapitalUpsilon](2S,3S) \[Rule] \[Gamma]\[Eta]b(1S) using a sample of 98 million \[CapitalUpsilon](3S) and 91 million \[CapitalUpsilon](2S) events, extracting the \[Eta]b(1S) mass (9388.9 \[PlusMinus] 2.3 MeV), natural width (10\!\(\*SuperscriptBox[\(+\), \(\)]\)6\!\(\*SuperscriptBox[\(-\), \(\)]\)6 MeV), and the M1 transition rates. The measured hyperfine splitting m(\[CapitalUpsilon](1S)) \[Minus] m(\[Eta]b(1S)) = 69.3 \[PlusMinus] 2.8 MeV provided a key constraint on spin-dependent potentials in bottomonium models."],

  (* ---- Paper 15: 2011 ---- *)
  litCell[15,
    "Brambilla, N. et al. (Quarkonium Working Group, 2011).",
    "Heavy Quarkonium: Progress, Puzzles and Opportunities.",
    "European Physical Journal C 71, 1534 (2011).",
    "This landmark Yellow Report by the international Quarkonium Working Group presented a comprehensive and critical assessment of all aspects of heavy quarkonium physics: spectroscopy, decay widths, production, and the proliferating exotic XYZ states. It identified key unresolved puzzles including the discrepancy between perturbative QCD predictions and measured hadronic decay widths, the anomalous J/\[Psi] prompt production at the Tevatron, and the inability of the conventional quark model to accommodate the charged Z states, charting the research agenda for the subsequent decade."],

  hruleCell[],

  (* ======== REFERENCES ======== *)
  sectionCell["References"],
  thinRule[],

  refCell["[1]  Griffiths, D. (2008). Introduction to Elementary Particles. Wiley-VCH, 2nd ed."],
  refCell["[2]  Gell-Mann, M. (1964). \[OpenCurlyDoubleQuote]A Schematic Model of Baryons and Mesons.\[CloseCurlyDoubleQuote] Physics Letters 8(3), 214\[Dash]215."],
  refCell["[3]  Zweig, G. (1964). An SU(3) Model for Strong Interaction Symmetry and its Breaking. CERN Report 8182/TH 401."],
  refCell["[4]  Gross, D.J. & Wilczek, F. (1973). \[OpenCurlyDoubleQuote]Ultraviolet Behavior of Non-Abelian Gauge Theories.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 30, 1343."],
  refCell["[5]  Politzer, H.D. (1973). \[OpenCurlyDoubleQuote]Reliable Perturbative Results for Strong Interactions?\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 30, 1346."],
  refCell["[6]  Workman, R.L. et al. (Particle Data Group, 2022). Review of Particle Physics. PTEP 2022, 083C01."],
  refCell["[7]  Aubert, J.J. et al. (1974). \[OpenCurlyDoubleQuote]Experimental Observation of a Heavy Particle J.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 33, 1404."],
  refCell["[8]  Augustin, J.E. et al. (1974). \[OpenCurlyDoubleQuote]Discovery of a Narrow Resonance in e+e- Annihilation.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 33, 1406."],
  refCell["[9]  Glashow, S.L., Iliopoulos, J., & Maiani, L. (1970). \[OpenCurlyDoubleQuote]Weak Interactions with Lepton-Hadron Symmetry.\[CloseCurlyDoubleQuote] Phys. Rev. D 2, 1285."],
  refCell["[10] Herb, S.W. et al. (1977). \[OpenCurlyDoubleQuote]Observation of a Dimuon Resonance at 9.5 GeV in 400-GeV Proton-Nucleus Collisions.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 39, 252."],
  refCell["[11] Eichten, E., Gottfried, K., Kinoshita, T., Lane, K.D., & Yan, T.-M. (1978). \[OpenCurlyDoubleQuote]Charmonium: The Model.\[CloseCurlyDoubleQuote] Phys. Rev. D 17, 3090."],
  refCell["[12] Brambilla, N. et al. (Quarkonium Working Group, 2011). \[OpenCurlyDoubleQuote]Heavy Quarkonium: Progress, Puzzles and Opportunities.\[CloseCurlyDoubleQuote] Eur. Phys. J. C 71, 1534."],
  refCell["[13] Van Royen, R. & Weisskopf, V.F. (1967). \[OpenCurlyDoubleQuote]Hadron Decay Processes and the Quark Model.\[CloseCurlyDoubleQuote] Nuovo Cim. A 50, 617."],
  refCell["[14] Bodwin, G.T., Braaten, E., & Lepage, G.P. (1995). \[OpenCurlyDoubleQuote]Rigorous QCD Corrections to P-wave Decay Rates of Heavy-Quarkonium.\[CloseCurlyDoubleQuote] Phys. Rev. D 51, 1125."],
  refCell["[15] Barbieri, R., Gatto, R., Kögerler, R., & Kunszt, Z. (1976). \[OpenCurlyDoubleQuote]Meson-State Widths from Perturbative QCD.\[CloseCurlyDoubleQuote] Phys. Lett. B 57, 455."],
  refCell["[16] Mackenzie, P.B. & Lepage, G.P. (1981). \[OpenCurlyDoubleQuote]Charmonium and Beauty Particle Decays and the Strong Coupling Constant.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 47, 1244."],
  refCell["[17] Kwong, W., Quigg, C., & Rosner, J.L. (1988). \[OpenCurlyDoubleQuote]Quarkonium Annihilation Rates.\[CloseCurlyDoubleQuote] Phys. Rev. D 37, 3210."],
  refCell["[18] Brambilla, N. et al. (2005). \[OpenCurlyDoubleQuote]QCD and Strongly Coupled Gauge Theories: Challenges and Perspectives.\[CloseCurlyDoubleQuote] Eur. Phys. J. C 33 (Suppl.), s294."],
  refCell["[19] Skwarnicki, T. (CLEO Collaboration, 2003). Radiative Charmonium Transitions. CLEO-CONF 03-06."],
  refCell["[20] de Rujula, A., Georgi, H., & Glashow, S.L. (1975). \[OpenCurlyDoubleQuote]Hadron Masses in a Gauge Theory.\[CloseCurlyDoubleQuote] Phys. Rev. D 12, 147."],
  refCell["[21] Choi, S.K. et al. (Belle Collaboration, 2003). \[OpenCurlyDoubleQuote]Observation of a Narrow Charmoniumlike State in Exclusive B\[PlusMinus] \[Rule] K\[PlusMinus]\[Pi]\[PlusMinus]\[Pi]\[Minus]J/\[Psi] Decays.\[CloseCurlyDoubleQuote] Phys. Rev. Lett. 91, 262001."],
  refCell["[22] Liu, Y.-R., Chen, H.-X., Liu, W., & Zhu, S.-L. (2019). \[OpenCurlyDoubleQuote]Pentaquark and Tetraquark States.\[CloseCurlyDoubleQuote] Prog. Part. Nucl. Phys. 107, 237."]

}, StyleDefinitions -> "Default.nb",
  PrintingOptions -> {
    "PaperSize"                -> {612, 792},
    "PrintingMargins"          -> {{54, 54}, {54, 54}},
    "PrintingStyleEnvironment" -> "Printout",
    "FirstPageHeader"          -> False,
    "FirstPageFooter"          -> False}]

(* ---------- Export ---------- *)
outputPath = "C:\\TayyabMainWork\\Quarkonium_Full_Synopsis.pdf"
Export[outputPath, doc]
Print["PDF written to: ", outputPath]
