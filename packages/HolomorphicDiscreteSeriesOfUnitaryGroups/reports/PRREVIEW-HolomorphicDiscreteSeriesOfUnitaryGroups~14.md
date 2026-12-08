# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `0773b4c`, which read the pull request's title and description against the folder's change from main. No sentence of the description that concerns this roadmap is contradicted by the head; one row of its table of new citations is incomplete. There is no finding, one small correction and three format notes carried over, none blocking. Two points for the human reviewers are unchanged, and one decision of theirs was applied.

## C01 — The description's table of new citations gives "4.1: LieGroups" only, while 4.1 also newly cites RepresentationTheory/ClassicalGroups §3.2

The table is headed "Sections that cite a general roadmap they did not cite before". Against main, 4.1 gains two such citations: LieGroups §2.2, for the smoothness criterion of (e) (on its *Needs:* line, line 1066), and ClassicalGroups §3.2, for the root cone of (c), which the head now defines by the positive roots and identifies with "the cone that defines the dominance order of RepresentationTheory/ClassicalGroups §3.2" (line 1015); main's 4.1 names neither roadmap. A reader of the row does not learn that the definition of the root cone changed from the condition on the vectors `o` to the standard cone, the former being now a criterion to prove. The row would be right as "4.1: LieGroups; ClassicalGroups (the root cone of (c), an identification that creates no dependency)".

## N01 — Two lists of cited roadmaps are incomplete

- The overview (lines 73–76) lists RepresentationTheory/LieGroups only "for Layer 9", although 4.1 has LieGroups §2.2 on its *Needs:* line.
- "Results taken from other roadmaps" omits DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (on the *Needs:* line of 9.8), WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d) (9.9), RowTowerAndRallisIdentities §5.2a (compared in 9.4) and AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 (on the *Needs:* lines of 2.6 and 2.8).

## N02 — `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only with `attribute [local instance] LieRing.ofAssociativeRing`

At the pin `LieRing.ofAssociativeRing` is a `def` made an instance only locally. The README names the declaration in 4.2 (a); one clause saying that it must be made a local instance would save an implementer a failed elaboration.

## N03 — The *Needs:* line of 9.4 omits 5.3

The route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which is 5.3 (a) and (c); the line reads "*Needs:* 5.4, 6.1, 9.3."

## Previous findings

The previous review, of `0773b4c`, had no finding and no small correction. Its format notes:

- N01 — not repaired: the folder is unchanged; written again above as N01.
- N02 — not repaired: written again above as N02.
- N03 — not repaired: written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 9.5 (b), `d(π_λ) = dim(λ)`, as the description states it (standing hypothesis of 9.5, no `10n⁵`) | `n = 1`; `n = 2`, `ε = (1, −1)`; `n = 3` denominator | `n = 1`: empty products, `1 = 1`. `n = 2`: `(λ₁ − λ₂)/1`; `dim U(2)` of weight `λ − ρ`: `(λ₁ − ½) − (λ₂ + ½) + 1 = λ₁ − λ₂`. `n = 3`: `ρ = (1, 0, −1)`, `1·1·2 = 1!·2!` | holds; the README's (b) has no `10n⁵`, and its route cites §8.3, as the description says |
| 4.1 (c), root cone and its criterion (the subject of C01) | `n = 2`, `l = (3, 1)`; `β = (1, −1)`, `(−1, 1)`, `(1, 0)` | cone `= {k(e₁ − e₂), k ≥ 0}`. Criterion, `o₁ < o₂`: `(1, −1)` gives `o₁ − o₂ < 0`, in; `(−1, 1)` gives `> 0`, out; `(1, 0)`: `o = (1, 2)` gives `1 > 0`, out | the two descriptions agree; the description's general paragraph on standard objects covers the change, its table row does not |
| Description, table row "4.1: LieGroups" | *Needs:* line of 4.1 at main and at head | main "*Needs:* 1.1."; head "*Needs:* 1.1; RepresentationTheory/LieGroups §2.2 (the closed-subgroup theorem), for the criterion of (e)." | true, incomplete (C01) |

The rows of the previous review for untouched statements stand as in that review, of `0773b4c`.

- Source locators checked against the text: 0. The folder did not change, so no changed passage carries a locator and the seeded sample falls in no changed text.
- Title and description against the folder's change (213 lines against main, 0 headings and 0 Lean declarations removed or added, 9 layers kept): read the title, the three opening paragraphs, the table, the list of derivations in comparison layers ("HolomorphicDiscreteSeries 9.5 (b)", Layer 9 is "Comparison with the standard theory"), the paragraph on 9.5 (b), and the two sentences of other roadmaps that name this one (PairsOfFramesAtOnePlace on `Λ = λ + ρ_n − ρ_c` of §4.1; SecondMomentsOfPoincareSeries on the Heisenberg elements of §2.3). "The 25 roadmaps of the family": 25 folders. None is contradicted by the head.
- Cross-roadmap citations resolved: RepresentationTheory/ClassicalGroups §3.2 on main ("Dominant weights", constructs the dominance order); AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 at this head still has **Quotient measures**, **Cutoffs** and (g), and its change since `0773b4c` lies outside §1.1.
- Changes outside the folder since `0773b4c`: ten files of the family, none of whose changed lines names this roadmap. No change of the pull request outside the family's folder.
- Record: against main, 0 headings removed, no layer removed or retitled, 0 Lean declarations changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8; the elaborated type of the one declaration carries all its binders.
- Dependency check: `depcheck: 47 roadmaps, 206 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head.

Overlap check: read SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace and SiegelWeilAndRallisFormulasOnUnitaryGroups as in the previous review; nothing shared (no open pull request changes this roadmap, drops an id it cites, or defines one it cites).

Source independence: changed passages only; 0 passages changed, so 0 passages compared with source texts. Largest share of pointers: `[ShortProof]`. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`; 9.5 (b) derives its formal degree from Harish-Chandra's formula (Harish-Chandra 1966) for the compact-dual measure. Rests on the README's Origin lines.

## Not verifiable

- The description of the pull request after its paragraph on SecondMomentsOfPoincareSeries, which holds the section "The six further changes of the reviewers' list": not available to this review, so whether it names 2.6 (b), 2.8 (c), the root cone of 4.1 (c) or the Lie modules of 4.2 (a) of this roadmap was not checked.
- Xue, Duke Math. J. 172 (2023), and Beuzart-Plessis, Astérisque 418 (2020), on the Origin line of 2.6: paywalled, and cited without a theorem number.

## Source issues

- none

## For the human reviewers

- Decision applied: 2.6 (b) and 2.8 (c) integrate against the quotient measure of AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 from the outset; the cutoff form is kept as an equivalent statement, not as a second definition. Nothing beyond the decision was changed.
- Not tested: the published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Knapp 1986, Godement 1947, Li 1990) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
