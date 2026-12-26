# Review of HopfCentralQuotients (pull request #6845 at 9958aa8)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the review of `99b4b78`, and the pull request's title and description, read sentence by sentence against this head, are contradicted nowhere: the roadmap has 14 targets, `Suggested.lean` states the four theorems named, the pins are the ones named, and the new dependency of BraidedFusionAndModularData §5.2 on OcneanuRigidity §1.9 is stated. Four small corrections (three carried over, one on the description) and two format notes (both carried over) remain, none blocking. One question is left for a human: which journal article is the published version of the main source.

## C01 — The four Lean theorems are stated over an arbitrary field, while the Conventions fix an algebraically closed field of characteristic zero

Carried over unchanged. `RMat.isFactorizable_quotient_iff` (line 98 of `Suggested.lean`) and the other three theorems assume `[Field k]` alone, where the Conventions say "Fix an algebraically closed field k of characteristic zero", and nothing says which generality is meant. The wider statements are true (1.2: a nontrivial radical element `a` gives the nonzero element `χ_a − ε` of `K∨ ∩ H∨(k[A′])⁺`, and a trivial radical makes `|A|` invertible and the intersection zero by the grading argument; 0.1 is Nichols–Zoeller freeness; 2.3 uses only `S⁴ = Ad_g`; 1.1 is independence of distinct characters). Either add one sentence to the Conventions or to the module docstring saying that these four statements are made over an arbitrary field, where they hold, or add `[IsAlgClosed k] [CharZero k]` to the three Hopf statements.

## C02 — The module docstring's list of what is not stated leaves out 1.3–1.4 and 2.1, 2.2, 2.4

Carried over unchanged. The docstring (lines 15–18) names §§0.2–0.4, the subcategory identifications of 1.2 and §§3.1–3.2. Sections 1.3 and 1.4 are also absent and lack the same carrier (no Drinfeld double at the pins); 2.1, 2.2 and 2.4 are absent although `RMat`, `RMat.g` and `RMat.IsRibbon` suffice to state them. Add 1.3–1.4 to the double clause, and either say that 2.3 stands for the ribbon criteria of Layer 2 or state 2.4 beside it.

## C03 — `metadata.toml` has no `core = true` line

Carried over unchanged. The file is `topic = "math.QA"` alone; the roadmap is algebra (finite-dimensional Hopf algebras and their representation categories), and its suppliers of the same topic carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C04 — The description does not say that the pull request records the fingerprint changes of BraidedFusionAndModularData

The description lists the two roadmap folders it changes and nothing else, but the pull request also adds `goals/fingerprint-changes/BraidedFusionAndModularData-f19e6253.toml`, which classifies as editorial the changes to the opening material, scope, supplier contracts and references of 14 existing sections of that roadmap. A reader of the description learns "Its existing section IDs are retained" and cannot tell that the text around existing sections changed, or that a record of it is part of the change. One sentence would do, for instance: "The opening, scope, supplier contracts and references of BraidedFusionAndModularData are updated for Layer 5; the resulting fingerprint changes of its existing sections are recorded as editorial under `goals/fingerprint-changes/`."

## N01 — In 1.1 the letter `i` names both the tuple and its index

Carried over unchanged: "the set of i with Σ_i i_i m_ij≡0 modulo n_j" (1.1). Write the tuple as `(i_1, …, i_r)` or with another letter, as the third worked example does with `a_i`.

## N02 — FiniteTensorAndExactModuleCategories is named as a supplier with no section and is cited by no section here

Carried over unchanged: the Summary and the supplier contracts say it supplies finite models, adjoints, Deligne products and FP dimension, but no `*Needs:*` line cites it; it enters only through BraidedFusionAndModularData §§5.1–5.7. Either say that it is used through that layer, or name the sections where a target here uses them.

## Previous findings

- The previous report (of `99b4b78`) had no finding (no R01): nothing to repair.
- Its small corrections C01, C02, C03 and format notes N01, N02 are not repaired (the folder changed by 0 lines) and are written again above under the same numbers; none blocks.

## Verified sound

Incremental re-review of 0 changed lines in the folder since `99b4b78`; this round reads the pull request's title and description against the head.

The description, sentence by sentence:

| sentence of the description | what the head shows | result |
|---|---|---|
| title; first paragraph (central quotients, inverse-Drinfeld matrix criterion, ribbon constructions, cyclic-double Fourier quotient in both conventions) | Summary, 1.2, Layer 2, 3.1 (`ζ^(−ab)` and `ζ^(ab)`), 3.2 (twist `ζ^(−a²)` and `ζ^(a²)`) | agrees |
| "has 14 targets" | sections 0.1–0.4, 1.1–1.4, 2.1–2.4, 3.1–3.2: 4+4+4+2 = 14 | agrees |
| seven targets in BraidedFusionAndModularData Layer 5, algebraically closed field of arbitrary characteristic, existing ids retained | headings 5.1–5.7 added, 0 headings removed; the layer's opening says "algebraically closed field of arbitrary characteristic" | agrees |
| §5.2 uses OcneanuRigidity §1.9, which an open pull request adds | §5.2 `*Needs:*` at this head cites OcneanuRigidity §1.9; OcneanuRigidity on main stops Layer 1 at 1.8; the open revision has "1.9 Duals in the relative centre of a rigid inclusion" | agrees |
| `Suggested.lean` states §§1.1, 0.1, 1.2, 2.3 and restates the R-matrix axioms | `det_bicharMatrix_ne_zero_iff`, `finrank_quotient_augIdeal_mul_card`, `RMat.isFactorizable_quotient_iff`, `RMat.isRibbon_of_odd_card`, structure `RMat` | agrees |
| BraidedFusionAndModularData states §5.5 (Shimizu Theorem 4.9) | `centralizer_centralizer`, docstring "README §5.5 (Shimizu, Theorem 4.9)" | agrees |
| pins Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c; `sorry` the only warning | toolchain `v4.37.0-rc1`; manifest revisions `9a422c5b4`, `f98bd9c3c`; elaboration of this folder's file: four `sorry` warnings, nothing else | agrees |
| sources Z v2, S v2, LW v2, EGNO | References of the README name the same versions | agrees |
| changes outside the two folders | one file, the fingerprint-change record; not mentioned | C04 |

The sentence on textual conflicts with four other pull requests concerns BraidedFusionAndModularData and was not tested here.

Adversarial pass (no statement changed; rows for the statements the description cites):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 / `RMat.isFactorizable_quotient_iff` | `A = ⊥`; `D(k[C_N])`, `A = ⟨χx⟩`, `N = 2, 3` | `K = H`, matrix `[1]`, det 1; evaluation `ζ^(2ij)`: `N=2` all ones, det 0, quotient `Q = 1` not bijective; `N=3` circulant Vandermonde in `1, ζ², ζ`, det `≠ 0`, double braiding `ζ^(−2ab)` nondegenerate | both sides agree in each case | none |
| 0.1 / `finrank_quotient_augIdeal_mul_card` | `A = ⊥`; `k[C₂×C₂]`, `A = C₂` | `4·1 = 4`; `2·2 = 4` | holds | none |
| 2.3 / `RMat.isRibbon_of_odd_card` | `m = 1`; `m = 0` | `G(H) = 1`, `g = 1`, `v = u`; `2·0 − 1 = 0 ≠ |G(H)| ≥ 1`, hypothesis empty | holds | none |
| 1.1 / `det_bicharMatrix_ne_zero_iff` | trivial `A`; trivial `b` on `C₂` | `[1]`, injective; all-ones det 0, not injective | holds | none |

The rows for the untouched statements stand as in the previous review, of `99b4b78`.

No section of the folder changed, so no new supplier citation was added; the 14 rows of the previous review's citation table stand. The one supplier section whose text changed since, BraidedFusionAndModularData §5.2 (cited by no `*Needs:*` line here; §§5.1, 5.4–5.7 are), was reread: the sections this roadmap cites are untouched.

Overlap check: read SemisimpleCentralDoubleQuotients, ReducedYetterDrinfeldPrimeRibbonCategories (open), HopfBraidingAndDoubles and BraidedFusionAndModularData (main; Layer 5 of the latter at this head); nothing shared: the two open roadmaps cite this roadmap's sections and restate none, the R-matrix and double stay with HopfBraidingAndDoubles, centralizers with BraidedFusionAndModularData.

Dependency check output: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.

- Source locators checked against the text this round: 0 (no passage changed; the 13 of the previous review stand).
- Library facts checked at the pin: toolchain and the manifest revisions of Mathlib and Tau Ceti, against the description.
- Cross-roadmap citations resolved this round: OcneanuRigidity §1.9 (absent on main, present in its open revision, as the description says); the 14 of the previous review stand.
- Automatic checks: all passed at this head; dependency and section checks reproduced; `Suggested.lean` elaborates with `sorry` as the only warning (four).
- Changes outside the folder: BraidedFusionAndModularData (the pull request's own, reviewed separately) and its fingerprint-change record; nothing else.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Source independence: changed passages only: 0 passages changed, so none compared; the comparison of the previous review (19 passages with 3 sources, none shared; largest share Z, 17 of 20 locators; contents compared with Z: independent) stands, and no layer was added, removed or reordered.

Research link: Layers 0–2 are the general method of Zhou (arXiv 2024) for building non-semisimple modular tensor categories as central quotients of Drinfeld doubles, resting on Shimizu's non-degeneracy theorem (arXiv 2016) and Laugwitz–Walton's centralizer and prime-decomposition results (arXiv 2020); this rests on the README's sources, which were read.

Scope: mainstream mathematics — Hopf algebras and braided finite tensor categories. Headline source K. Zhou, arXiv:2403.02643v2; Crossref lists Commun. Contemp. Math. 29 (2025) and J. Algebra 662 (2025) 832–851 by this author (texts not read). Notions: Schneider, Proc. AMS 129 (2001); EGNO, AMS 2015. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentence that the change conflicts textually with four other open pull requests in BraidedFusionAndModularData: no trial merge was made in this review.
- The published version of Z: paywalled; only arXiv v2, which the README cites, was read (previous review).

## Source issues

- none

## For the human reviewers

- The main source Z was read as arXiv:2403.02643v2. Crossref lists two 2025 articles by its author on this subject (Commun. Contemp. Math. 29; J. Algebra 662, 832–851); which is the published version was not settled and its numbering was not compared with the README's locators.
