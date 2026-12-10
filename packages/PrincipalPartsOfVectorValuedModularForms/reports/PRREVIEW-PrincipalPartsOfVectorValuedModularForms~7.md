# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at af45864)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the last review of this head, and this round read the pull request's title and description against it: every sentence agrees with the head (a new roadmap, the five headlines, the weight `2−k` inverse-transpose obstruction, the suppliers and sections named, the CI run cited, both open suppliers in the depends-on block). The two small corrections and two format notes of the last review still stand, none blocking; the unread analytic existence sources and the sketch status of Gannon's Theorems 3.2 and 3.3 are left to the human reviewers.

## C01 — §1.2d asks for a proof of the coordinate theorem for `J/1728` that the cited supplier and the pinned library already have

The last paragraph of §1.2d (lines 248–251) says the coarse coordinate, its ramification at 0 and 1 and its simple cusp pole "must also be proved from the compactified quotient and exact J identities", and the `*Needs:*` line of §1.2c names only "exact native J normalization and its elliptic chart/orders". An implementer would re-prove what exists. FuchsianOrbifolds §§6.2–6.4 state it, and the pinned Tau Ceti proves it: `jBiholomorph` with `jBiholomorph_ρ` and `jBiholomorph_I` and `localMultiplicity_jSphere_ofCusp` in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.lean`; `localMultiplicity_jQuotient_ρ` and `localMultiplicity_jQuotient_I` (both 1) in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/ModularInvariant.lean`.

The smallest change: cite FuchsianOrbifolds §§6.2–6.4 in the `*Needs:*` line of §1.2c and reword the paragraph so that only the adapter remains here, namely that multiplicity one downstairs with stabiliser orders 3 and 2 (FuchsianOrbifolds §§1.2, 6.1) gives `z ~ const·(τ−ξ₆)³` and `z−1 ~ const·(τ−i)²` upstairs.

## C02 — The Lean freeness headline does not name the generators that §2.2 names

§2.2 (line 388) states that the specific elements `X(j;0)=P_Λ⁻¹(e_j)` for a bijective Λ freely generate over `ℂ[J]` (Gannon Theorem 3.3(a)); `polynomial_fundamental_basis` asserts only that some `d` weak forms do. The Lean statement is true and is the freeness theorem, but a reader matching §2.2 to it finds the link to the principal-part map missing. If the stronger form is wanted, it can be written with the declarations already in the file: for `e`, `W`, `P` with `ExactPrincipalMap e W P` and `Function.Bijective P`, the forms `X j` with `P (X j) = fun i => if i = j then Finsupp.single 0 1 else 0` have the stated closure and unique-expression properties. Otherwise one sentence in §2.2 saying that the Lean headline is the existence form would do.

## N01 — Residue of drafting

Missing spaces remain ("by2πi" in §1.2b, "order3", "order2" in §1.2c, "weight12 and cusp order1" in §2.1a, "term744" in a Lean docstring); emphatic capitals ("the ONE normalized coordinate", "NO additional +d"); status words ("current mathematical targets" in the References).

## N02 — Planned names in code font, and the module docstring's form

The namespace `TauCeti.PrincipalPartsOfVectorValuedModularForms` and the module names of the implementation table are in code font but exist nowhere, so they read as existing declarations; say they are proposed. The module docstring of `Suggested.lean` does not say that the README is the roadmap nor which headlines (if any) are not statable, and the file has no layer section comments.

## Previous findings

- none: the previous report, of this same head, had no finding (R). Its small corrections C01, C02 and format notes N01, N02 are not repaired (the folder did not change) and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Description: index constant and "dual obstruction is M^(-λ), of weight 2-k" (§§2.1, 3.2; `ellipticIndexConstant`, `principalPart_cokernel_duality`) | trivial ρ, d=1, λ=0, k=2 and k=0 | k=2: α₁=1, β₁=0, β₂=1, c=2/12−1/2−2/3=−1; ker P₀=0, coker=ℂ (constant term of weight-2 forms vanishes), index −1; dual space M⁰₀=constants, dim 1. k=0: c=0=−1−c(1,2) | description and head agree |
| Description: "every integral weight with the compatible central sign" (`CentralCompatible`) | trivial ρ, k=1 | ρ(−I)=1≠−1: excluded, as it must be (M!₁(1)=0) | agrees |
| Description: "five mathematical headlines"; "closure, linearity" as theorems | count in `Suggested.lean` | 8 admitted theorems = 3 (two carriers' closure, linearisation) + 5 headlines; `principalSupport_finite` proved | agrees |

The rows for the remaining statements stand as in the previous review, of `af45864`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| description; Conventions | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | resolved again |
| description; Conventions, §2.1a | VectorValuedModularFunctions §§1.1–1.2 | yes, open head | yes | headings 1.1, 1.2 present; in the depends-on block |
| description; §§2.1, 2.1a | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, open head | yes | "Actual value span", "Wronskian and multiplier"; in the depends-on block |
| description; Layer 1 | ComplexComparisonPartII §C5.6 | yes, main | yes | resolved again |

- The pull request's text against the head: 5 paragraphs and the depends-on block read; title names the roadmap's two subjects; "Adds" matches a folder absent from main (1013 lines added, nothing outside the folder); the four suppliers and sections named are those of the README's Conventions and `*Needs:*` lines, the unnamed ones (FuchsianOrbifolds, ModularForms §10B, ModularFormsPartII §7.3, Mathlib's derivative) are covered by "existing scalar J/derivative and quotient/residue interfaces"; the five targets listed as remaining are §§1.2a–1.2d and §2.1a.
- The CI run the description cites was opened: completed, success, head `af458644d913462ea27c36c15d0957a2ba48a6d8`.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings, no error.
- Library declarations reopened at the pin: the five named in C01 (`Sphere.lean`, `ModularInvariant.lean` under `TauCeti/Analysis/Complex/Fuchsian/LevelOne/`).
- Source locators: none rechecked (no passage changed); 19 in Gannon2013 stand from the previous review.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open) and ModularFormsPartII (main); nothing shared beyond what is cited: the finite key and unitary weight-zero uniqueness are owned by VectorValuedModularFunctions §§2.2, 3.1–3.2, the Wronskian and the scalar indicial recurrence by ModularCovariantDifferentialEquations §§3.1, 3.5, the carrier by QSeriesPartitionsAndMockModularForms §8.1; `P_λ`, the index, the free basis, the right-matrix recurrence and the obstruction are owned here only. No other open pull request changes this folder.

Source independence: changed passages only: none changed, 0 passages compared; as previously found, largest share Gannon2013, about 16 of 18 locators; contents compared with Gannon2013 §§3.1–3.5: independent (no layer added, removed or reordered).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p.23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- "Repairs review 7571195078" in the description: the review it names was not opened; the sentence describes the pull request's history, not the folder.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p.10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p.10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p.22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes two roadmaps that are still open pull requests, VectorValuedModularFunctions and ModularCovariantDifferentialEquations; the description's depends-on block lists both.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
