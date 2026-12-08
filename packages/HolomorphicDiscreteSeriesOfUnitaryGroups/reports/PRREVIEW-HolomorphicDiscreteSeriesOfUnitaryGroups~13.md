# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 32 lines changed since `803f4cc`, all in 2.6 (b) and 2.8 (c) of the README, and of the pull request's title and description against this head. The two passages now state integration over `𝖴⁰\G₁`, `𝖴\G₁` and `S\G` against the quotient measure of AdelicUnitaryGroupsAndAlgebraicModularForms §1.1, with the cutoff form kept as an equivalent statement; the hypotheses of that section are met and the bound of 2.8 (c) is the same bound as before, read through §1.1 (g). The small correction of the previous review is repaired. There is no finding and no small correction; three format notes are carried over, none blocking. Two points for the human reviewers are unchanged, and one decision of theirs was applied.

## N01 — Two lists of cited roadmaps are incomplete

- The overview (lines 73–76) lists RepresentationTheory/LieGroups only "for Layer 9", although 4.1 has LieGroups §2.2 on its *Needs:* line.
- "Results taken from other roadmaps" omits DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (on the *Needs:* line of 9.8), WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d) (9.9), RowTowerAndRallisIdentities §5.2a (compared in 9.4) and, since this change, AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 (now on the *Needs:* lines of 2.6 and 2.8).

## N02 — `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only with `attribute [local instance] LieRing.ofAssociativeRing`

At the pin `LieRing.ofAssociativeRing` is a `def` made an instance only locally. The README names the declaration (4.2, line 1086); one clause saying that it must be made a local instance would save an implementer a failed elaboration.

## N03 — Untouched text: the *Needs:* line of 9.4 (line 2329) omits 5.3

The route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which is 5.3 (a) and (c); the line reads "*Needs:* 5.4, 6.1, 9.3."

## Previous findings

The previous review, of `803f4cc`, had no finding. Its small correction and format notes:

- C01 — repaired: the description now says "9.5 (b), `d(π_λ) = dim(λ)`, is stated under the standing hypothesis of 9.5, a large gap `A` for every `A ∈ ℕ`, where on main it asks for the large gap `10n⁵`".
- N01 — not repaired: written again above as N01, with the citation the change adds.
- N02 — not repaired: written again above as N02.
- N03 — not repaired: written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 2.8 (c), bound on `S\G` for the quotient measure | `G` trivial, counting measure; `ψ = d`, idempotence forces `d = 1`; `F = f`, `x`, `z` scalars | left `|z|²|x|²|f|²`; right `(|x|²/1)·(|f|²/1)·|z|²` | equality; holds |
| 2.8 (c), same | `G = S = ℤ/2`, counting measures, `μ̄(pt) = 1`; `ψ = 1/2` (`2d² = d`); `F = f`, `x = x₀` constant, `z = (z₀, z₁)` | left `4|x₀|²|f|²|z₀+z₁|²`; right `(4|x₀|²)·(2|f|²)·(|z₀|²+|z₁|²) = 8|x₀|²|f|²(|z₀|²+|z₁|²)` | holds; equality at `z₀ = z₁` |
| 2.8 (c), cutoff form against quotient form | `G = S = ℤ/2`, cutoff `β = (a, 1−a)`, `0 ≤ a ≤ 1` | `∫ c·β dμ = c(a + 1 − a) = c = ∫_{S\G} c dμ̄` for the constant integrands above | the two forms agree, as §1.1 (g) (ii) says |
| 2.8 (c): the integrands live on `S\G` | `F(sy) = c(s)F(y)`, `|c| = 1` | `(F ⋆ x)(sy) = c(s)(F ⋆ x)(y)`, likewise after `⋆ ž`; so `|F|`, `|F|²`, `|(F ⋆ x) ⋆ ž|²` are left `S`-invariant; `F` bounded and `|F|` integrable give `∫|F|² < ∞` | well formed |
| 2.8 (c): hypotheses of §1.1 | `G` Polish locally compact, `S` closed unimodular with Haar measure | Polish gives second countable Hausdorff; `S` second countable locally compact, so its Haar measure is σ-finite, and inversion-invariant by unimodularity: first case of **Quotient measures**, and a cutoff exists by (g) (i) | met; the old hypothesis "`F` integrable for `ν = βμ`" is "`|F|` integrable over `S\G`" by (g) (iii) |
| 2.6 (b): `𝖴⁰\G₁`, `𝖴\G₁` carry quotient measures | `ϱ = 1`, `k = 0`, `r = 3` | free entries of `𝖴`: `u_{e_0,z}` (2 real) and `Im u_{e_0,e*_0}` (1): the Heisenberg group of dimension 3; `𝖴⁰`: `Im u_{e_0,e*_0}` only, its centre; `μ⁰(B(ρ)) = ρ²μ⁰(B(1))`, exponent `2ϱ(k+ϱ) = 2` | closed subgroups cut out by equations on entries; unimodular by (b); `G₁` unimodular by 1.2 (c); first case of §1.1 applies |

The rows of the previous review for untouched statements stand as in that review, of `803f4cc`.

- Source locators checked against the text: 0. The changed passages add no locator; of the seeded sample, 2.6 falls in changed text, and its Origin line (untouched) names two paywalled works without a theorem number.
- Cross-roadmap citations resolved: AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 at this head: **Quotient measures** (two cases), **Cutoffs**, (g) (i) existence of cutoffs, (g) (ii) `μ̄ = q_*(βμ)`, (g) (iii) integrability. Each of the five citations of the changed text says what the section says.
- Places that cite the changed passages, read: the Origin and method lines of 2.6 and 2.8, 2.7 (uses 2.6 (a) only), SecondMomentsOfPoincareSeries *Needs:* lines for §2.6 (lines 498, 1192: Haar measures and free entries, unaffected). None contradicts the new text.
- Record: against main, 2.8 (c) keeps its letter and subject; the statement with a cutoff that main has is kept as the last sentence of (c). 0 headings removed, 0 Lean declarations changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8. The file is unchanged since `803f4cc`; the elaborated type of `integral_mul_translate_eq_zero_of_idempotent_kernel` carries all its binders.
- Dependency check: `depcheck: 45 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. No change outside the family's folders.
- Title and description against the folder's change: the table row "4.1: LieGroups", the sentence on 9.5 (b) and "quotient integration [is] the standard object from the outset" agree with the head.

Overlap check: read SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace, SiegelWeilAndRallisFormulasOnUnitaryGroups and AdelicUnitaryGroupsAndAlgebraicModularForms (the section cited by the change); quotient measures and cutoffs are owned by AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 and cited, not restated, by 2.6 (b) and 2.8 (c).

Source independence: changed passages only; 2 changed passages read (2.6 (b) and 2.8 (c) with their *Needs:* and Origin lines), neither restates a source at a locator; 0 passages compared with source texts. Largest share of pointers: `[ShortProof]`. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`; 9.5 (b) derives its formal degree from Harish-Chandra's formula (Harish-Chandra 1966) for the compact-dual measure. Rests on the README's Origin lines.

## Not verifiable

- Xue, Duke Math. J. 172 (2023), and Beuzart-Plessis, Astérisque 418 (2020), on the Origin line of 2.6: paywalled, and cited without a theorem number; the changed sentences do not rest on them.
- The description of the pull request between its paragraph on SecondMomentsOfPoincareSeries and its end, which holds the section "The six further changes of the reviewers' list": not available to this review, so whether it names 2.6 (b) and 2.8 (c) of this roadmap was not checked.

## Source issues

- none

## For the human reviewers

- Decision applied: 2.6 (b) and 2.8 (c) integrate against the quotient measure of AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 from the outset; the cutoff form is kept as an equivalent statement, not as a second definition. Nothing beyond the decision was changed.
- Not tested: the published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Knapp 1986, Godement 1947, Li 1990) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
