# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `efa4dca`. Accepted, with no finding. The change replaces the request to ModularityAndLanglandsExtensions for the root number of a same-type self-dual pair by a citation of its §3.33, which is on `main` and states exactly that assertion (for every number field, under the same premises); §1.8, three Dependencies paragraphs, the scope and the supplier contract cite it consistently. The lines reached this branch through the merge of `main`; the pull request's own change to the folder (the dyadic spinor norm, §4.7) is as the previous review read it. One small correction and one format note, both carried from the previous review and about untouched text, neither blocking. One bookkeeping fact about the declared gaps is left to the human reviewers.

## C01 — Untouched text: README, §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract under "From TauCetiRoadmap.RepresentationTheory and ReductiveGroups" (lines 3230–3233) and §1.3's "ReductiveGroups Layer 9 with the identification requested there" (lines 229–230) present as missing something ReductiveGroups on `main` already supplies, so an implementer waits on a request that is already met. ReductiveGroups §9B.6 identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum and `SO(q_{2n})`, `n ≥ 2`, with that of the `D_n` datum, for the split forms `q_l = Σ_{i≤n} x_i x_{l+1−i}` (plus `x_{n+1}²` for `l` odd): the contract's two forms, for example `x₁x₃ + x₂²` and `x₁x₄ + x₂x₃`. `SO(q)` is a group scheme over `ℤ` there, so the comparison holds on `ℤ₂`-points by base change.

The fix, made as this head now handles the root number and the spinor norm: replace the "What ReductiveGroups must provide" bullet with a citation of ReductiveGroups §9B.6, and in §1.3 replace "with the identification requested there" with "§9B.6".

## N01 — Untouched text: two headings in Layer 4 name masses that their sections do not determine

The heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1476) and the label "4.17 The masses of Sp₁₆" (line 1555) promise more than the text delivers: §4.13 itself says the masses are determined only through `SO₁₃` and `Sp₁₂`. The words after the numbers could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `efa4dca`) had no finding. Its small correction and its format note concern untouched text that this change does not affect; neither is repaired, and both are written again above as C01 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.8 same-type root number, now from ModularityAndLanglandsExtensions §3.33 | `Δ₁₁ × Δ₁₅`, both symplectic (`w` odd) | §1.8 first formula: `ε(I₂₆ + I₄) = i²⁷·i⁵ = i³² = 1`; §3.33: `1` | agree | none |
| Same, orthogonal pair | `Sym²Δ₁₁ × 1`, `L(π∞) = I₂₂ + ε_{ℂ/ℝ}` | `ε(I₂₂)·ε(ε_{ℂ/ℝ}) = i²³·i = i²⁴ = 1`; §3.33: `1` | agree | none |
| Same type needed (negative control) | `Δ₁₇ × 1`, symplectic against orthogonal | `ε(I₁₇) = i¹⁸ = −1`; §3.33's own Check, weight 18: `(−1)^{18/2} = −1`; §3.33 excludes opposite types | consistent; hypothesis needed | none |
| Degenerate rank | `1 × 1` on `GL₁(𝔸_ℚ)` | `ε(1/2, ζ) = 1`; both orthogonal; §3.33 allows `N = N′ = 1` | holds | none |
| Contract bullet "§3.33" against §3.33 | generality, normalisation, premises | bullet: `ℚ`, unitary self-dual cuspidal, `ε(1/2, π × π′) = 1`; §3.33: any number field, `N, N′ ≥ 1`, same; centre `1/2` in both; `ε(s)` constant at level one | special case; holds | none |
| Premises of §1.8 against §3.33 | *Needs:* of §3.33 | §3.33 needs its §3.4, ET §11.0h and the trace inputs; the README's standing premises carry these for "the type and same-type root-number assertions of §1.8" | agree | none |
| §1.8 locator "CT20 §2.2 and footnote 7 … derived from Arthur's classification" | CT20 lines 727–729 | CT20: self-dual `π, π′` both symplectic or both orthogonal, `ε(π × π′) = 1` from Arthur Theorem 1.5.3(b); §3.33 cites the same theorem | matches | none |
| Dependencies of Layers 1, 3 and 5; scope line | §§3.4, 3.33 at this head and on `main` | both headings present in ModularityAndLanglandsExtensions, §3.33 "Root numbers of self-dual cuspidal pairs of the same type" at the end of its Layer 3 | resolve | none |

The rows for the untouched statements stand as in the previous review, of `efa4dca`.

- Source locators checked against the cached text: CT20 §2.2 on the same-type root number (CT20 lines 727–729). No target of the seeded sample lies in the changed or affected passages.
- Library declarations: the changed lines name none.
- Cross-roadmap citations resolved at this head and on `main`: ModularityAndLanglandsExtensions §§3.4 and 3.33; AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 as §3.33 uses it; GeometryOfNumbersAndQuadraticArithmetic §2.10 (2.10.1) and ReductiveGroups §9B.6 still present.
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every file this pull request changes against `main` lies in a folder of its own.
- Elaboration of `Suggested.lean` with `lake env lean`: `sorry` is the only warning (lines 92, 135, 148, 160). The file is unchanged: no signature comparison or one-tactic probe was due.
- The roadmap as a record: eight layers at the merge base and at this head, same titles; no id removed. No open pull request drops an id this README cites; the three open pull requests that touch this pull request's files conflict in other folders only.
- Pull request's text: against `main` this folder's change is still the 18 lines on §4.7, which the description's row "GeometryOfNumbersAndQuadraticArithmetic §2.10, §2.11, §6.12" covers; the §3.33 citations are `main`'s text and need no mention. No sentence is contradicted by this folder.
- Declared gaps: the README declares seven (`sp2g-lowest-weight-modules`, `siegel-adelic-lift`, `gross-volume-rationality`, `scalar-lowest-weight-packet-character`, `boecherer-theta-image`, `conway-group-average-charpoly`, `split-orthogonal-regular-form`); the acceptance is conditional on them.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass on `main` (the closest open roadmaps are revisions of the last; the list by results and headings is empty); the changed passages share nothing with them, and the same-type root number has one owner, ModularityAndLanglandsExtensions §3.33.

Source independence: changed passages only; 5 passages (the §1.8 *Needs:* line, the three Dependencies lines, the scope bullet, the §3.33 contract bullet) compared with 1 source (CT20 §2.2), none shared beyond the forced statement that the root number is 1; largest share CT20, unchanged by the diff; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the classification theorems of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realises the weight-13 forms on the Leech lattice; §4.7 is CT20 Proposition 3.7. Rests on the README's sources.

## Not verifiable

- Arthur, Theorem 1.5.3(b), was not opened (the book is not among the cached texts); the statement was checked through CT20 §2.2, which cites it for the same assertion.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `integral-spinor-norm-units`, which the README no longer declares (§4.7 cites GeometryOfNumbersAndQuadraticArithmetic §2.10), and lacks `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`, which the README declares.
