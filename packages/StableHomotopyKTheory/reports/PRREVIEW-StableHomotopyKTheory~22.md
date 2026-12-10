# Review of StableHomotopyKTheory (pull request #4811 at 68f6837)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 20 changed lines since `b1afaa5`. The change adds §7.35 to the end of Layer 7, the homotopy-orbit spectral sequence `H_p(G; π_q E) ⇒ π_(p+q)(E_hG)` for a finite group acting on a spectrum, together with its bounded-below finiteness and coinvariant edge isomorphism, and it adds three list lines. I checked the statement, the three Checks and the supplier citations by computation and against BordismFormalGroups F6.5 and GeneralizedCohomology, and found no mathematical error in the change. Changes are needed for one finding that is not mathematical: `Suggested.lean`, which the pull request does not touch, uses a lemma name deprecated at the pinned Mathlib in three places, so the folder does not build with `sorry` as its only warning. A one-word replacement fixes it. There are two small corrections and no format notes: a slip of wording in §7.35, and a misplaced locator in untouched §7.23. Nothing is left for a human to decide.

## R01 (P2) — `Suggested.lean` does not build with `sorry` as its only warning: lines 103, 121 and 212 use `continuous_subtype_val`, which is deprecated at the pinned Mathlib

The acceptance test of the folder has to build at the pins with `sorry` as its only warning. The build covers the whole folder, so this blocks even though the pull request did not write these lines. At the pinned Mathlib, `Mathlib/Topology/Constructions.lean` declares `continuous_subtype_val` as a deprecated alias of `continuous_subtypeVal` (deprecated since 2026-11-10). Elaborating the file at this head gives three deprecation warnings besides the eleven `sorry` warnings. They are in `quillenTheoremB` (line 103), `quillenTheoremB_structuredArrow` (line 121) and `IsPlusConstruction.fiber_universalCentralExtension` (line 212), each in the fibre projection `⟨fun p => p.1.1, continuous_fst.comp continuous_subtype_val⟩`. The pin is the same at the merge base, so `main` has the same warnings.

The smallest repair is to replace `continuous_subtype_val` with `continuous_subtypeVal` at those three places. This pull request already makes that replacement in AlgebraicTopologyPartII. A copy of the file with the replacement elaborates with the eleven `sorry` warnings and nothing else, and no statement changes.

## C01 — §7.35 calls the skeletal filtration a filtered spectrum "under" E_hG, but its maps go to E_hG

A reader who follows §7.21 and §7.25 reads "under" in the wrong direction. The README uses "under E" for maps out of E (§7.25, line 2597: "a tower under E, identify E→L"). §7.21 (line 2522) gives a filtered spectrum "a coherent augmentation to E". The skeletal pieces `EG^(p)₊ ∧_G E′` map to `EG₊ ∧_G E′ ≃ E_hG`, so the filtration is augmented to E_hG, not under it. In the first paragraph of §7.35 (line 2748), "a filtered spectrum under E_hG in the sense of §7.21" would read "a filtered spectrum augmented to E_hG in the sense of §7.21" (or "over E_hG").

## C02 — Untouched text: §7.23 (line 2583) cites W IV Exercise 3.7 for the spectral sequence of a filtered spectrum, but that exercise treats something else

W IV Exercise 3.7 (p. IV.34) builds the double-complex spectral sequence `E²_pq = H_p(D; H_q F⁻¹) ⇒ H_*(C; ℤ)` of a cofibred functor of categories. §2.30 cites it correctly for exactly that. It says nothing about filtered spectra, so a reader of §7.23 who looks there for the construction finds the wrong object. The HA locators in the same parenthesis support the statement. A separate pull request could drop "W IV Exercise 3.7, p. IV.34" from §7.23 or say it is an analogue.

## Verified sound

Adversarial table (one row per statement of the change, and per remark):

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| §7.35 E² page, trivial action | G=C₂, E=Hℤ | E²_(p,0)=H_p(C₂;ℤ)=ℤ,ℤ/2,0,ℤ/2; π_n(Hℤ∧BC₂₊)=H_n(ℝP^∞)=ℤ,ℤ/2,0,ℤ/2 | agrees; single row, collapses |
| §7.35 E² page, twisted (Check 1) | G=C₂, E=H(ℤ⁻) | periodic resolution ⊗ℤ⁻ has d=2,0,2,0: H_n=ℤ/2,0,ℤ/2,0; untwisted model would give ℤ,ℤ/2,0,ℤ/2 | Check true and separating |
| §7.35 graded pieces | G=C₂; G=C₃; G trivial | nondegenerate p-simplices of BG: 1, 2^p, 0 (p>0); gr_p=Σ^pE wedge of that many; C₂ gives ℝP^∞'s one cell per dimension (§1.30 Check) | consistent |
| §7.35 free orbits of cells | G any finite | ND_p(EG)=G×ND_p(BG) via (x₀;h₁…h_p), h_i≠e; right translation on x₀ free | one free orbit per ND simplex, as stated |
| §7.35 d¹ twist | coefficient on cell (e;h₁,…) | face d₀ moves x₀ to h₁; [σ·h₁,v]=[σ,h₁v], so coefficient transported by h₁ | matches §1.24 d₀ applying M(f₁) |
| §7.35 differential degree | (p,q)→(p−r,q+r−1) | total degree change (p+q)−1 | matches Conventions and §7.23 |
| §7.35 strong convergence, no lower bound on E | E=⋁_(k≥0)Σ^(−k)Hℤ, trivial C₂ (Check 3) | π₀(E_hC₂)=⊕_k H_k(C₂;ℤ)=ℤ⊕⊕_(k odd)ℤ/2; pieces at p=0 and odd p; F_(−1)=0, wedge splitting gives E²=E^∞ | strong, exhaustive, infinite: Check true |
| §7.35 bounded-below vanishing and finiteness | π_qE=0 for q<b | E²_(p,q)≠0 needs p≥0, q≥b; total degree n gives 0≤p≤n−b; n<b empty | π_n=0 for n<b; finite filtration |
| §7.35 edge isomorphism | n=b; G=C₂ on ℤ, ℤ⁻ | only (0,b); d_r into it from q=b−r+1<b, out of it to p<0: zero; π₀=ℤ_(C₂)=ℤ, (ℤ⁻)_(C₂)=ℤ/2 | iso; invariants would give ℤ, 0 instead |
| §7.35 degenerate group | G trivial | EG=point, gr₀=E, gr_p=0 for p>0, E²=E^∞=π_*E, E_hG=E | agrees |
| §7.35 induced spectrum (Check 2) | G₊∧X | π_q=ℤ[G]⊗π_qX; Shapiro: H_p=0 for p>0, H₀=π_qX; (G₊∧X)_hG≃X | Check true |
| §7.35 zero spectrum | E=0 | all pages 0; E_hG=0 | agrees |
| R01 fibre projection in `quillenTheoremB`, `quillenTheoremB_structuredArrow`, `IsPlusConstruction.fiber_universalCentralExtension` | elaboration at this head; copy with `continuous_subtypeVal` | head: 11 `sorry` + 3 deprecation warnings (lines 103, 121, 212); copy: 11 `sorry`, 0 other | build not clean; replacement restores it, statements unchanged |
| C01 augmentation direction | §7.21 line 2522, §7.25 line 2597 | skeletal maps X_p→E_hG; "under" means maps E_hG→X_p | wording slip, no stated result affected |
| Downstream consumers line (2770) | ArithmeticKTheory §3.5, lines 1118–1131, 1154 | consumer uses the sequence at C₂, connective E, for finite generation of π_n(E_hC₂) and GW groups | true |
| Dependencies line (2766) | §7.35 *Needs* | names §§1.3, 1.24, 1.26, 1.28, 1.32, F6.5, `groupHomology`, all in the *Needs* | true, no statement or instruction |
| Supplier line (2867) | BordismFormalGroups F6.5 | F6.5 builds projective BG-diagrams and homotopy orbits for finite G | true |
| C02 locator | W IV Ex. 3.7, p. IV.34 (WeibelKbookIV line 1616) | cofibred-functor double-complex sequence; §7.23 claims filtered-spectrum sequence | misplaced locator (untouched) |

Supplier citations of §7.35:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.35 | BordismFormalGroups F6.5 | yes, §6.5 "Local group actions and completion comparisons" on main | yes: projective model of BG-diagrams for finite G, homotopy orbits | supplier on main, already a supplier here |
| §7.35 | GeneralizedCohomology G2.3 | yes, §2.3 | yes: stable projective model, cofibrant replacement | |
| §7.35 | GeneralizedCohomology G2.4 | yes, §2.4 | yes: stable category, triangles, biproducts (finite wedges, G finite) | |
| §7.35 | GeneralizedCohomology G2.5 | yes, §2.5 | yes: Σ∞, space/spectrum comparisons and smash of spaces | |
| §7.35 | GeneralizedCohomology G2.6 | yes, §2.6 | yes: true homotopy groups | |
| §7.35 | GeneralizedCohomology G3.4 | yes, §3.4 | yes: telescope and Milnor for the colimit of skeleta | |
| §7.35 | Mathlib `groupHomology` | yes, `Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean` | yes, on `Rep k G` | |

Downstream use: ArithmeticKTheory §3.5's finite generation of π_n(E_hC₂) for connective E with finitely generated π_qE, 5 clauses: C₂-action and E_hC₂ → BordismFormalGroups F6.5; E²=H_p(C₂;π_qE) → §7.35 (via §§1.26, 1.32, Mathlib `groupHomology`); finite generation of each E² term → consumer's bar-resolution argument on Mathlib `groupHomology`; finite filtration in each total degree → §7.35 second paragraph (b=0); strong convergence → §7.35 by §7.24.

- Changed passages read in full: §7.35 (statement, three Checks, *Needs*), the added Dependencies, Downstream consumers and supplier sentences. No passage was removed. Layers at the merge base and head agree (7 layers, none removed, retitled or added). Id 7.35 is new: the merge-base README never mentions it.
- Seeded sample: none of the fifteen targets lies in the changed or affected text. §7.23's W IV locator (sample) and §§1.28 and 1.32's W IV locators (3.3.1, p. IV.27; Ex. 3.2, p. IV.34; Application 3.4.2 and (3.5), p. IV.28), on which §7.35 rests, were read against WeibelKbookIV. The pages are right, and the remark is C02.
- Library declarations opened at the pins: Mathlib `groupHomology` (file above). `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`) and its deprecated alias `continuous_subtype_val` in the same file, which the warnings at `Suggested.lean` lines 103, 121 and 212 name.
- Cross-roadmap citations resolved: 7 (BordismFormalGroups F6.5; GeneralizedCohomology G2.3–G2.6, G3.4; ArithmeticKTheory §3.5). Internal citations checked: §§1.3, 1.24, 1.26, 1.28, 1.32, 7.21, 7.23, 7.24. BordismFormalGroups and GeneralizedCohomology are identical at the head and on main.
- Dependency check: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`. There is no UPWARD or CYCLE line, and the change adds no supplier.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request, at an unchanged pin) exits 0 with 11 `sorry` warnings and the 3 deprecation warnings of R01. A scratch copy using `continuous_subtypeVal` gives the 11 `sorry` warnings and nothing else. No declaration was added, so there is no signature to re-check.
- Duplication: no roadmap on main and none of the 36 listed open roadmap pull requests states a homotopy-orbit spectral sequence. KTheoryFiniteLocalFields §4.5 and StableHomotopyKTheoryPartII §1.2 own Tate spectral sequences, which are a different object and come later in the order. Mathlib and Tau Ceti have no spectra with group actions at the pins.
- Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology (closest lists), plus BordismFormalGroups and KTheoryFiniteLocalFields. Shared objects: the homotopy orbits of finite-group actions, owned by BordismFormalGroups F6.5 and cited here; the homotopy-orbit spectral sequence, owned here only. No open pull request drops an id this README cites. None conflicts textually in this folder: #2772 merges cleanly, and the others conflict only in other folders.

Source independence: changed passages only: 4 passages (the §7.35 statement, its Checks, and the three added list lines) compared with 1 source (W IV, the only cached text; §7.35 cites no source and derives its statement from its *Needs* sections), none shared; largest share WeibelKbookIV, about 115 of some 310 locator mentions; contents not compared (the change adds, removes or reorders no layer).

Research link: Layers 1–6 are the homotopy foundations of Quillen's (1973) and Waldhausen's (1985) K-theory; Layer 7 reaches Burklund's Eₙ-structures on Moore spectra (arXiv 2022). The new §7.35 is the input ArithmeticKTheory §3.5 uses for finite generation of Grothendieck–Witt groups of number rings (Calmès et al., Hermitian K-theory III, 2020, Cor. 2.3.18). This rests on the README and ArithmeticKTheory's README.

## Not verifiable

- Lurie, *Higher Algebra*, §1.2.2 (Prop. 1.2.2.14, pp. 52–53), the locator of §7.24, on which §7.35's convergence rests: the text is not in the sources cache and this review records no new source. The mathematics of the convergence step was checked directly (half-plane, exiting differentials, F_(−1)=0).

## Source issues

- none

## For the human reviewers

- none
