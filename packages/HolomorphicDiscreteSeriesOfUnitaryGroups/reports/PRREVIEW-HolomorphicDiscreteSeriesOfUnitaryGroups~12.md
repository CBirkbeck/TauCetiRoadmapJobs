# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 22 lines changed since `a182f34`, and of the pull request's title and description against this head. Both small corrections of the previous review are repaired and the repairs hold: the identification of `λ`, `Λ` and `κ_λ` now stands in the paragraph **In standard terms** of 4.1, and 9.5 (b) is stated under the standing hypothesis of 9.5, which its route supports. There is one small correction (the description does not say that 9.5 (b) lost a hypothesis) and three format notes carried over, none blocking. Two points for the human reviewers, unchanged.

## C01 — The description does not say that 9.5 (b) is now stated without the hypothesis "large gap `10n⁵`"

A reader of the description learns that 9.5 (b) is among the derivations "written out, in the comparison layers", but not that the statement itself changed: on main it reads "if `l` has large gap `10n⁵`, then `d(π_λ) = dim(λ)`", and at this head it is `d(π_λ) = dim(λ)` under the standing hypothesis of 9.5 (large gap `A`, any `A ∈ ℕ`). The change is correct (the route uses 9.5 (a), DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 and 7.1 (b), none of which needs `10n⁵`), and it is the only lettered statement of this roadmap whose hypotheses differ from main. This is read from the part of the description that precedes "Dependencies and the target list"; the text after it was not available. A sentence such as "In HolomorphicDiscreteSeriesOfUnitaryGroups, 9.5 (b) is now stated for every parameter of large gap, without the hypothesis `10n⁵` that its former route through 7.4 (a) needed" would do.

## N01 — Two lists of cited roadmaps are incomplete

- The overview (lines 73–76) lists RepresentationTheory/LieGroups only "for Layer 9", although 4.1 has LieGroups §2.2 on its *Needs:* line.
- "Results taken from other roadmaps" omits DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (on the *Needs:* line of 9.8), WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d) (9.9) and RowTowerAndRallisIdentities §5.2a (compared in 9.4).

## N02 — `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only with `attribute [local instance] LieRing.ofAssociativeRing`

At the pin `LieRing.ofAssociativeRing` is a `def` made an instance only locally. One clause in 4.2 (a), or in the `Suggested.lean` docstring where it names these Lie modules, would save an implementer a failed elaboration.

## N03 — Untouched text: the *Needs:* line of 9.4 (line 2323) omits 5.3

The route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which is 5.3 (a) and (c); the line reads "*Needs:* 5.4, 6.1, 9.3."

## Previous findings

The previous review, of `a182f34`, had no finding. Its small corrections and format notes:

- C01 — repaired: the sentences on the Harish-Chandra parameter, `Λ = λ + ρ_n − ρ_c` and `κ_λ` now open the paragraph "**In standard terms.**" of 4.1 (lines 1042–1049); 4.1 (c) keeps definitions and the root-cone criterion only.
- C02 — repaired: "(b) `d(π_λ) = dim(λ)`, the dimension of the irreducible representation of `U(n)` of highest weight `λ − ρ`", under "Let `l` have large gap `A`".
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.
- N03 — not repaired: written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 9.5 (b), `d(π_λ) = dim(λ)` under large gap `A` only | `U(1,1)`, `l = (4001, −4001)`: large gap `0` (gap `4000 = 500·2³`), not large gap `10n⁵ = 320` (needs `4320`) | `dim(λ) = (λ₁ − λ₂)/(0!·1!) = 4001`; §8.3: `⟨λ, α^∨⟩/⟨ρ, α^∨⟩ = 4001/1`; §8.3 Check: `k − 1` with `k = 4002` | agrees; the statement now covers it |
| 9.5 (b): inputs of the route at the weaker hypothesis | each input's own hypothesis | 9.5 (a) and 9.3 (d): large gap `A`; §8.3: every discrete series of a connected group with compact Cartan; 7.1 (b): any gap | no input needs `10n⁵` |
| 9.5 (b) against 7.4 (a) | large gap `10n⁵` | 7.4 (a): `deg_λ = dim(λ)`; 9.5 (a), (b): `deg_λ = d(π_λ) = dim(λ)`; 7.4's paragraph cites "9.5 (b)" for the same value | consistent |
| 4.1, In standard terms: `κ_λ` is the Casimir scalar (moved text) | `n = 2`, `l = (3, 1)`, `μ = λ − ρ = (1, 1)` | `κ_λ = 9/4 + 1/4 − 2·(1/4) = 2`; `|μ|² + 2⟨μ, ρ⟩ = 2 + 0 = 2` | holds |
| 4.1, In standard terms: `Λ = λ + ρ_n − ρ_c` against 4.1 (c) `Λ = λ + ρ − 2ρ_c` | `U(1,1)`, `l = (3, −3)`; `U(2)`, `l = (1, −1)` | `ρ_c = 0`: both `(2, −2)`; `ρ_c = ρ`: both `λ − ρ = (0, 0)`, as (d) says for the compact form | agree |
| 4.1, In standard terms: `λ` regular, in `ρ + ℤ^n` | `n = 2`, `l = (3, −3)`; `n = 3`, `l = (4, 0, −2)` | `λ − ρ = (1, −1)`; `(1, 0, 0)`: integral since `l_a ≡ n − 1 ≡ 2ρ_a mod 2`; entries distinct | holds |

The rows of the previous review for untouched statements stand as in that review, of `a182f34`.

- Source locators checked against the text: 0. The changed passages add no locator; of the seeded sample, 9.5 falls in changed text, and its two text locators (Harish-Chandra 1966, Thm 16; Knapp 1986, Thm 12.7) are paywalled, as before.
- Cross-roadmap citations resolved: DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 on main (hypotheses: connected group, Cartan compact modulo the split centre; formula for every discrete series); AutomorphicFormsOnReductiveGroups §§2.2, 2.4 as cited by the moved paragraph, unchanged from the previous review.
- Places that cite the changed passages, read: the overview (lines 26–28, 50–52), 1.1 (line 175), 4.1 (line 1052), 7.4 (lines 1818–1826), 9.3 (lines 2243–2250, which repeats the identification with its own citations), the list of results taken from other roadmaps (line 2623). None contradicts 9.5 (b) as now stated; no passage refers to the paragraph formerly in 4.1 (c).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8. The file is unchanged since `a182f34`; the elaborated type of `integral_mul_translate_eq_zero_of_idempotent_kernel` carries all its binders.
- Dependency check: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. No change outside the family's folders.
- Record: 0 headings removed, 0 layer ids changed, 0 Lean declarations removed or restated against the merge base.
- Title and description against the folder's change: the table row "4.1: LieGroups", 9.5 (b) among the derivations of the comparison layers, "No section of a proof layer is removed, renumbered or reordered" and "No Lean declaration is removed or restated" agree with the head; C01 is the one omission.

Overlap check: read SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace, SiegelWeilAndRallisFormulasOnUnitaryGroups and DiscreteSeriesCoefficientsAndAutomorphicMetrics (the section cited by the change); nothing shared is added by the change. The formal-degree formula for the compact-dual measure is owned by DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 and cited by 9.5 (b).

Source independence: changed passages only; 2 changed passages read (the paragraph **In standard terms** of 4.1 and 9.5 (b)), neither restates a source at a locator; 0 passages compared with source texts. Largest share of pointers: `[ShortProof]`. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`; 9.5 (b) derives its formal degree from Harish-Chandra's formula (Harish-Chandra 1966) for the compact-dual measure. Rests on the README's Origin lines.

## Not verifiable

- Harish-Chandra, *Discrete series for semisimple Lie groups II*, Acta Math. 116 (1966), Thm 16 (Origin line of 9.5): its DOI resolves only to a paywalled publisher page.
- Knapp, *Representation theory of semisimple groups* (1986), Thm 12.7: a book with no legal open copy.
- The description of the pull request after "Dependencies and the target list": not available to this review.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Knapp 1986, Godement 1947, Li 1990) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
