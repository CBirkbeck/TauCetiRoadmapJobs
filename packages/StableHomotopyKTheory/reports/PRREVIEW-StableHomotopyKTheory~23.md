# Review of StableHomotopyKTheory (pull request #4811 at fac0236)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `b1afaa5`. The change adds §7.35 at the end of Layer 7 (the homotopy-orbit spectral sequence `H_p(G; π_q E) ⇒ π_(p+q)(E_hG)` of a finite group acting on a spectrum, with its bounded-below finiteness and coinvariant edge isomorphism), three list sentences naming what §7.35 needs and who uses it, and the pinned Mathlib name `continuous_subtypeVal` at three places of `Suggested.lean`. I recomputed the statement and its three Checks, resolved its supplier citations, and elaborated the Lean file: no finding, so the folder is accepted. Both remarks of the previous review that concerned the change are repaired. There is one small correction, on a misplaced locator in untouched §7.23, and no format note; nothing is left for a human to decide.

## C01 — Untouched text: `README.md` §7.23 (line 2583) cites W IV Exercise 3.7 for the spectral sequence of a filtered spectrum, but that exercise treats another object

A reader who looks up the locator for the construction of §7.23 finds the wrong thing. W IV Exercise 3.7 (p. IV.34; WeibelKbookIV line 1616) builds, for a cofibred functor of small categories F:C→D, a first-quadrant double complex whose row filtration gives `E²_pq = H_p(D; H_q F⁻¹) ⇒ H_*(C; ℤ)`; it says nothing about filtered spectra. §2.30 cites it for exactly that sequence. The HA locators in the same parenthesis are the ones that belong to §7.23. A separate pull request could drop "W IV Exercise 3.7, p. IV.34" from §7.23, or say that it is the category-homology analogue. This pull request did not write the line and is not asked to change it.

## Verified sound

Earlier remarks, at this head:

- R01 of the previous review (three uses of the deprecated `continuous_subtype_val` in `Suggested.lean`): repaired. Lines 103, 121 and 212 now read `⟨fun p => p.1.1, continuous_fst.comp continuous_subtypeVal⟩`; the file elaborates with eleven `sorry` warnings and no other message.
- C01 of the previous review ("a filtered spectrum under E_hG"): repaired. §7.35 (line 2748) now reads "a filtered spectrum with a coherent augmentation to E_hG in the sense of §7.21", the wording of §7.21.
- C02 of the previous review (the W IV locator of §7.23): untouched text, not repaired and not required; it is C01 above.

Adversarial table (one row per statement of the change, and per remark):

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| §7.35 graded pieces | G trivial; C₂; C₃ | nondegenerate p-simplices of the nerve: 0 (p>0), 1, 2^p; gr_p = (EG^p/EG^(p−1))∧_G E′ = that many copies of ΣᵖE | as stated; trivial G gives gr₀=E only |
| §7.35 E¹ page | any finite G | E¹_(p,q)=π_(p+q)(⋁ΣᵖE)=⊕_(ND_p) π_qE, the normalised chains of §1.24 in degree p | matches |
| §7.35 E², trivial action | C₂ on Hℤ | H_p(C₂;ℤ)=ℤ, ℤ/2, 0, ℤ/2; H_n(ℝP^∞;ℤ)=ℤ, ℤ/2, 0, ℤ/2 | single row q=0, agrees |
| §7.35 E², sign action (Check 1) | C₂ on H(ℤ⁻) | periodic resolution ⊗ℤ⁻: d₁=−2, d₂=0, d₃=−2, so H_n=ℤ/2, 0, ℤ/2, 0; untwisted coefficients give ℤ, ℤ/2, 0, ℤ/2 | Check true and separating |
| §7.35 differential | dᵣ:(p,q)→(p−r,q+r−1) | total degree p+q ↦ p+q−1; §7.22 gives degree (−r,r−1) | agrees with §§7.22–7.23 |
| §7.35 strong convergence | hypotheses of §7.24 | filtration zero for p<0 (bounded below), colimit of skeleta is EG₊∧_G E′ (exhaustive); no lower bound on E used | §7.24 applies for every E |
| §7.35 bounded-below vanishing, finiteness | π_qE=0 for q<b | E²_(p,q)≠0 needs p≥0, q≥b; p+q=n gives 0≤p≤n−b; empty for n<b | π_n=0 for n<b; n−b+1 pieces at most |
| §7.35 edge isomorphism | n=b; C₂ on ℤ and ℤ⁻ | only (0,b) survives; incoming dᵣ from q=b−r+1<b, outgoing to p<0; coinvariants ℤ and ℤ/2 (invariants would give ℤ and 0) | isomorphism; H₀ is coinvariants |
| Check 2, induced spectrum | G₊∧X | π_q=ℤ[G]⊗π_qX; Shapiro gives H_p=0 for p>0, H₀=π_qX; (G₊∧X)_hG≃X | true |
| Check 3, not bounded below | E=⋁_(k≥0)Σ^(−k)Hℤ, trivial C₂ | π₀(E_hC₂)=⊕_k H_k(C₂;ℤ), piece at (k,−k): ℤ for k=0, ℤ/2 for k odd, 0 for k even >0 | infinitely many pieces; true |
| §7.35 zero spectrum | E=0 | every page 0; E_hG=0 | agrees |
| Fibre projection in `quillenTheoremB`, `quillenTheoremB_structuredArrow`, `IsPlusConstruction.fiber_universalCentralExtension` | elaboration at this head | 11 `sorry` warnings, 0 others, exit 0; `continuous_subtypeVal` is the theorem, `continuous_subtype_val` its deprecated alias | statements unchanged |
| Dependencies sentence (line 2766) | against §7.35's *Needs* | names F6.5, §§1.3, 1.24, 1.26, 1.28, 1.32 and `groupHomology`, all in the *Needs* line | true; no statement or instruction |
| Downstream consumers sentence (line 2770) | ArithmeticKTheory §3.5 at this head | §3.5 applies §7.35 at G=C₂ to connective E with finitely generated π_qE, then to K(O) for GW finiteness | true |
| Supplier sentence (line 2867) | BordismFormalGroups F6.5 | F6.5 builds the projective model of BG-diagrams for finite G and their homotopy orbits | true |
| C01 locator of §7.23 | W IV Ex. 3.7, p. IV.34 | exercise: cofibred functor, `H_p(D;H_qF⁻¹) ⇒ H_*(C;ℤ)`; §7.23: filtered spectra | misplaced, untouched |

Supplier citations of §7.35:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.35 | BordismFormalGroups F6.5 | yes, §6.5 "Local group actions and completion comparisons (F6.5)" | yes: Borel finite-group actions on G2's spectra, projective BG-diagrams, homotopy orbits | on main, unchanged by this pull request |
| §7.35 | GeneralizedCohomology G2.3 | yes, §2.3 | yes: stable model structure, cofibrant replacement | on main, unchanged |
| §7.35 | GeneralizedCohomology G2.4 | yes, §2.4 | yes: stable category, triangles, sums | |
| §7.35 | GeneralizedCohomology G2.5 | yes, §2.5 | yes: sphere/space comparisons, smash with spaces | |
| §7.35 | GeneralizedCohomology G2.6 | yes, §2.6 | yes: true homotopy groups | |
| §7.35 | GeneralizedCohomology G3.4 | yes, §3.4 | yes: telescope and Milnor, for the colimit of skeleta | |
| §7.35 | Mathlib `groupHomology` (M) | yes, `Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean` | yes, of a representation, in each degree | |

Downstream use: ArithmeticKTheory §3.5's finite generation of π_n(E_hC₂) for connective E with finitely generated π_qE, 5 clauses: C₂-action and E_hC₂ → BordismFormalGroups F6.5; `E²=H_p(C₂;π_qE)` → §7.35 via §§1.26, 1.32 and Mathlib `groupHomology`; finite generation of each E² term → the consumer's bar-resolution argument; finite filtration in each total degree → §7.35, second paragraph, b=0; strong convergence → §7.35 by §7.24.

- Changed passages read in full: §7.35 (statement, three Checks, *Needs*), the three added list sentences, the three changed Lean lines. Layers at the merge base and at the head agree (7, none removed, retitled or added); no heading or item removed; 7.35 is a new id at the end of Layer 7, in the form of §7.34.
- Seeded sample: none of the fifteen targets lies in changed or affected text. Source locators read against the text: 4 in WeibelKbookIV (Translation categories 3.3.1, p. IV.27; Exercise 3.2, p. IV.34; Application 3.4.2 and (3.5), p. IV.28, on which §§1.28 and 1.32 rest; Exercise 3.7, p. IV.34, of C01).
- Library declarations opened at the pins: `groupHomology` (file above); `continuous_subtypeVal` and its deprecated alias in `Mathlib/Topology/Constructions.lean`.
- Cross-roadmap citations resolved: 7 (BordismFormalGroups F6.5; GeneralizedCohomology G2.3–G2.6, G3.4; ArithmeticKTheory §3.5). Internal: §§1.3, 1.24, 1.26, 1.28, 1.32, 7.21, 7.23, 7.24. The two supplier READMEs are the same at the head, at the merge base and on main.
- Dependency check: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line; the change adds no supplier.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, eleven `sorry` warnings and nothing else; no declaration added or restated, so no signature to compare again.
- Duplication: no roadmap on main and no listed open pull request states the homotopy-orbit spectral sequence as a target (RefinedTraceMethods mentions it inside a proof route; KTheoryFiniteLocalFields owns orbit/fixed/Tate cofibre sequences of TR, another object). Mathlib and Tau Ceti have no spectra with group actions at the pins.
- Pull request text: its sentences on this folder (§7.35 as stated; `continuous_subtypeVal` in five continuity proofs across this file and AlgebraicTopologyPartII's, three here and two there; "no statement changes") agree with the head.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; homotopy orbits of finite-group actions are owned by BordismFormalGroups F6.5 and cited here, the homotopy-orbit spectral sequence is owned here only; nothing else shared. No open pull request drops an id this README cites, and none conflicts in this folder.

Source independence: changed passages only: 5 passages (the §7.35 statement, its Checks, the three added list sentences) compared with 1 source (WeibelKbookIV; §7.35 cites no source and derives its statement from the sections of its *Needs* line), none shared; largest share WeibelKbookIV, about 115 of some 310 locators; contents not compared (the change adds, removes or reorders no layer).

Research link: Layers 1–6 are the homotopy foundations of Quillen's (1973) and Waldhausen's (1985) K-theory, and Layer 7 reaches Burklund's Eₙ-structures on Moore spectra (2022); §7.35 is what ArithmeticKTheory §3.5 uses for finite generation of Grothendieck–Witt groups of number rings (Calmès et al., Hermitian K-theory III, Cor. 2.3.18). Rests on the two READMEs.

## Not verifiable

- Lurie, *Higher Algebra*, Prop. 1.2.2.14 (pp. 52–53), the locator of untouched §7.24 on which §7.35's convergence rests: the text is not among the sources held for this roadmap, and a review records no new source. The convergence step was checked directly (filtration zero in negative degrees, exhaustive, exiting differentials eventually zero).

## Source issues

- none

## For the human reviewers

- none
