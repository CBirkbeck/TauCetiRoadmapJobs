# Review of ComplexKahlerGeometry (pull request #6706 at 11ff040)

**Verdict:** accepted

**Summary.** Accepted: this folder has not changed since the review of `45d8174`, which found no finding, and none arises at this head. This round read the pull request's title and description against the head: one small correction (the description's clause on this roadmap names the two new sections but not its edits to the existing §§2.1, 2.3, 4.4 and 6.1) and one format note, neither blocking. The deferred point on SingularHermitianMetricsAndL2Methods is settled by this head; the one on ShimuraData stands. Nothing is left for the human reviewers to decide.

## C01 — The description's clause on this roadmap leaves out its edits to four existing sections

A reader of the description takes the change to ComplexKahlerGeometry to be two added sections and nothing else, while for the other roadmaps the description does list edits to existing sections (the corrected *Needs:* lines of AlgebraicModuliForArithmeticGeometry, the renamed Tau Ceti declarations of PDE). The clause reads "ComplexKahlerGeometry (∂̄-equations across analytic sets; curvature of sub- and quotient bundles)". Against `main` the folder also changes existing text:

- §§2.1 and 2.3 name `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` (holomorphy of the Cauchy transform off the closed support of `f`) in place of `TauCeti.differentiableOn_integral_sub_inv_smul_compl`, which the pinned Tau Ceti does not declare;
- the *Needs:* line of §4.4 cites SmoothBundlesConnections Layers 3–4 and Mathlib's `CovariantDerivative.torsion` in place of "Layer 3's covariant-derivative curvature and torsion";
- §6.1 no longer defines Nakano positivity itself and takes it from the new §4.2a. The description says this only indirectly, in its bullet on SingularHermitianMetricsAndL2Methods.

A sentence such as the following after the clause would make the text right: "In ComplexKahlerGeometry, §§2.1 and 2.3 also name the Cauchy-transform holomorphy lemma as it is at the pin, the *Needs:* line of §4.4 cites SmoothBundlesConnections Layers 3–4 and Mathlib's torsion, and §6.1 takes Nakano positivity from §4.2a; no statement changes."

The title (45 sections in eight roadmaps: 31 + 3 + 3 + 2 + 2 + 2 + 1 + 1) and the other sentences that bear on this folder agree with the head: two headings added, none removed or renumbered, `Suggested.lean` unchanged, no supplier roadmap added (DifferentialGeometry, cited by 3.5a, is already a supplier on `main`).

## N01 — §§3.5a and 4.2a are also added, under the same ids, by the pull request this one is a part of

The open pull request from which this part is split adds the same two sections with the same ids; the second to merge renumbers its addition and its citations, unless, as the description says, it no longer carries these files once this part is on `main`. Nothing in this folder needs to change.

## Previous findings

- N01 — not repaired: nothing to repair in this folder; both pull requests still add §§3.5a and 4.2a under the same ids. Written again as N01 above.
- R01 (of the earlier review, carried) — not repaired: deferred (D01); see below, now resolved outside this folder.
- C01 (of the earlier review, carried) — not repaired: deferred (D02)

## Deferred findings

- D01 — resolved: SingularHermitianMetricsAndL2Methods' scope and ComplexKahlerGeometry contract now name §4.2a and §3.5a as the general statements of its 3.2a (a), (b) and 3.4.
- D02 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2a Check 1 (cited by the description's clause) | `O(−1) ⊂ ℂ²⊗O`, frame `(1,w)` | `h = 1+|w|²`; `Θ = ∂̄∂ log h`, `Θ_(11̄) = −(1+|w|²)^(−2) < 0`; quotient `O(1)`: `+(1+|w|²)^(−2)` | true | none |
| 3.5a against SingularHermitianMetricsAndL2Methods 3.4 (D01) | `n=1`, `Z={0}`, `u=1/z`; data `L²_loc` on both sides | `∫|z|^(−2)` diverges, `∂̄(1/z) = πδ₀ ≠ 0`: excluded by `L²_loc`; 3.4 has `u, g ∈ L²_loc ⊂ L¹_loc`, so 3.5a (`v ∈ L¹_loc`, chart by chart) covers it | 3.5a is the general statement | none |
| 4.2a (a), (b) against SingularHermitianMetricsAndL2Methods 3.2a (a), (b) (D01) | the three formulas of (a); `Θ(S)` of (b) | both: `θ_S(ξ⊗v) = θ_E − |β(ξ)v|²`, `θ_S(u) = θ_E(u) − |Σβ_ju_j|²`, `θ_Q = θ_E + |β(ξ)*w|²`; `Θ(S) = −σ*∧σ` | identical; Skoda's inequality 3.2a (c) is not in 4.2a, as that roadmap says | none |
| 2.1 and 2.3, the renamed declaration (C01) | pinned Tau Ceti | `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` is in `TauCeti/Analysis/Complex/Pompeiu/Basic.lean`; the old name occurs nowhere at the pin | as the README says | none |

The rows for the untouched statements stand as in the previous review, of `45d8174`.

- The folder since `45d8174`: 0 changed lines; no section, target or source added, so no changed section cites another roadmap and the citation table has no row.
- Scope sources, venues read from the Numdam title pages: Demailly 1982 (demailly-1982 line 9), Skoda 1972 (skoda-1972 line 9), Griffiths 1970 (griffiths-1970 line 9); Lemme 6.9 found at demailly-1982 line 1023.
- Library declarations opened at the pin: 1 (above); the module `TauCeti/Analysis/Distribution/DeltaSeries.lean` exists.
- Cross-roadmap citations resolved: SingularHermitianMetricsAndL2Methods at this head (its Scope and ownership, Layer 3 bullet, and `From TauCetiRoadmap.ComplexKahlerGeometry`) cites §§3.5a and 4.2a; ShimuraData Layer 3.1 on `main` does not cite §4.2a.
- Record audit: 8 layers at the merge base, none removed or retitled; two headings added, none removed; no Lean declaration removed, added or restated.
- Dependency check output: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else.
- The pull request's text: title and every sentence bearing on this folder compared with the head and with the folder's change against `main` (19 files, 7 `Suggested.lean` files, 45 sections counted by added headings); one omission, C01.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections and RealAnalyticGeometry; ComplexComparisonPartII consumes §§3.5a and 4.2a, whose owner is ComplexKahlerGeometry; nothing else shared. SingularHermitianMetricsAndL2Methods now cites §§3.5a and 4.2a as the general statements (owner: ComplexKahlerGeometry); ShimuraData is D02.

Source independence: changed passages only: the folder has no changed passage since `45d8174`, so nothing was compared this round; the comparison of the previous review stands (9 passages with 4 sources, none shared beyond formulas; largest share demailly-agbook, 5 of 10 locators in the passages this pull request adds); contents not compared, since no layer is added, removed or reordered.

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and of Demailly's `L²` estimates for semipositive bundles (Demailly 1982); 4.2a(b) is the computation behind Griffiths' curvature of Hodge bundles (Griffiths 1970, Theorem 5.2). Rests on the README's citations and the sources read.

Scope: mainstream mathematics — complex geometry; the added §§3.5a and 4.2a are stated in Demailly, Ann. Sci. É.N.S. (4) 15 (1982), Skoda, Ann. Sci. É.N.S. (4) 5 (1972), and Griffiths, Publ. Math. IHÉS 38 (1970), venues read from the Numdam title pages; no cited author matches the pull request's author.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): not held; it is cited only for the attribution of Griffiths positivity, which Demailly's Definition (6.4) confirms, and no stated result rests on it.

Automatic checks set aside as false positives: the citation resolver reported `TauCeti.Analysis.Distribution.DeltaSeries` (5.2, untouched) as found nowhere; it is a module of the pinned Tau Ceti, not a declaration.

## Source issues

- **Misprint** in demailly-agbook at Chapter VIII, Lemma 7.3, p. 382: the source asks only for an analytic subset of the open set; it should require empty interior, since for the whole open set the hypothesis is empty and the conclusion fails; affects nothing.
- **Misprint** in demailly-1982 at Lemme 6.9, p. 485: the source omits the same empty-interior hypothesis on the analytic set; it should be required; affects nothing.

## For the human reviewers

- none
