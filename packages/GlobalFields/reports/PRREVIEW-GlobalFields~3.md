# Review of GlobalFields (pull request #7167 at 01b395a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `7920d6c`. The change and the passages it affects were checked against this head's AnalyticNumberTheoryPartII §5.3j and AdelicAlgebraicGroups §0.4. The corrected sentence of §4.3 is right: with this pull request's §5.3j, the number-field measure `μ_K^×` is §5.3j's `d^×x`, and its factor to the measure built on self-dual additive measures is `|d_K|^(1/2)` (computed for ℚ, ℚ(i), ℚ(√2), ℚ(√−3)). One finding blocks, and it is not about this roadmap's mathematics: the pull request commits regenerated copies of two generated GRH lists that lie outside every roadmap folder. There are two small corrections (the AdelicAlgebraicGroups contract still credits §0.4 with a factor this pull request removes from it, and one sentence of the description) and three format notes, two of them in untouched text; none of these blocks. For the human reviewers, as in the earlier review: the two main sources could not be read.

## R01 (P2) — The pull request commits regenerated copies of `goals/GRH-items.md` and `umbrellas/GRH-targets.md`, which lie outside every roadmap folder

These two files are not text from any roadmap, and no roadmap review covers them. Main regenerates them on its own schedule, so a committed copy goes stale and has to be redone each time main's copy moves first. The header of `umbrellas/GRH-targets.md` says that `.github/scripts/gen_umbrella.py` generates it and that it is regenerated once a day. `.github/workflows/goals.yml` says the author of a README change is not asked to regenerate the items files, because sync-main regenerates them on main. On main, only the sync bot's commits and the commits that introduced the generators have written to either file. Each file changes by 60 lines here, and neither has a line for GlobalFields. Neither file has moved on main since the merge base, so the copies do not conflict yet.

The smallest change is to drop both files from the pull request, that is, to revert the two regeneration commits. Main's next sync writes the same lists after the merge.

## C01 — The supplier contract for AdelicAlgebraicGroups still credits §0.4 with the factor `|d_K|^(1/2)` between the two multiplicative measures, which this pull request removes from §0.4

A reader looking for where that factor is stated is sent to a section that no longer states it. Meanwhile §4.3 now cites AnalyticNumberTheoryPartII §5.3j for the number-field case. At the merge base, the unit *Normalized Haar measure on the ideles* of AdelicAlgebraicGroups §0.4 said that its measure is `|d_K|^{1/2}` times the `d^×x` of §5.3j, and a ℚ(i) Check rested on that. This head deletes both. What §0.4 keeps is the additive volume `|d_K|^{1/2}` and the idele measure with `vol(𝒪_v^×) = 1`.

In the entry under *From AdelicAlgebraicGroups* (lines 1760–1762), delete "and the factor `|d_K|^(1/2)` between the two multiplicative measures". The §5.3j entry above it already names the ratio. No stated result rests on the stale clause: §4.3 proves the factor place by place from §4.2 and takes the number-field value from §5.3j.

## C02 — One sentence of the description is contradicted by §4.3 at this head

The description says: "AutomorphicLFunctionsAndLocalFactors AL.1 and GlobalFields §4.3 state one multiplicative measure and carry no conversion between two." At this head, §4.3 defines both `μ_K^×` and the measure `μ_ψ^×` built on self-dual additive measures. It proves `μ_K^× = D_K^(1/2) · μ_ψ^×` (lines 1466–1477), and its first Check computes that ratio for ℚ(i). Accurate wording would be: "GlobalFields §4.3 identifies its `μ_K^×` for a number field with the unit-mass measure of §5.3j, and keeps its comparison `μ_K^× = D_K^(1/2) μ_ψ^×` with the measure built on self-dual additive measures."

## N01 — The new contract entry for §5.3j (lines 1748–1750) ends "in §4.3" with no verb

Every other entry in the paragraph says "consumed by" or "compared in". "Compared in §4.3", as before, fits, because §4.3 proves the factor itself. The line also runs well past the paragraph's wrapping.

## N02 — Untouched text: `Suggested.lean`, lines 138, 203, 207, 345 and 349: five theorems have no docstring

`Place.normAbs_mul`, `IsGlobalField.finite_isArchimedean`, `IsGlobalField.finite_mulSupport_normAbs`, `ideleNorm_mul` and `continuous_ideleNorm` have no docstring. One line each, naming the README section, would be enough. This is for a separate pull request.

## N03 — Untouched text: the module docstring of `Suggested.lean` does not mention the idele class group decomposition

The Summary states `C_K ≅ C_K¹ × ℝ_(>0)` and `C_K ≅ C_K¹ × ℤ` (§3.4). The file neither states the decomposition nor lists it as left to the README. This is for a separate pull request.

## Previous review

- The previous review (at the head that merged as main's text) reported no findings.
- Its C01, on the Checks of §1.2, is repaired on main: "Each of the first four satisfies all of the requirements but one; the last satisfies all of them" (line 507).
- Its N01 and N02 are not repaired. They lie in untouched text that the change does not affect, and are restated above as N02 and N03.

## Verified sound

Supplier citations of the changed and affected passages, resolved at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.3, changed sentence (l. 1475) | AnalyticNumberTheoryPartII §5.3j | yes | yes: `d^×x_v` with `O_v^×` mass 1, `dx/\|x\|`, `2dxdy/\|z\|_ℂ`; self-dual version is `\|d_F\|^(−1/2)d^×x` | true only with this pull request's §5.3j; main's gave mass `N(𝔇_v)^(−1/2)` |
| §4.3, Check (l. 1497) | AnalyticNumberTheoryPartII §5.3j | yes | yes: the ℚ(i) Check gives 1 and 1/2 at the place above 2 | |
| §4.3, bullet 2 and *Needs:* | AdelicAlgebraicGroups §0.4, *Normalized Haar measure on the ideles* | yes | yes: `vol(𝒪_v^×) = 1`, `dx/\|x\|`, `2 dx dy/(x² + y²)` | |
| §4.3 *Needs:* | AnalyticNumberTheoryPartII §5.3f | yes | yes: restricted products of Haar measures, also multiplicative | |
| §4.3 *Needs:* | AnalyticNumberTheoryPartII §5.3k | yes | yes: quotient measures, used for the volume of `C_K¹` | |
| §4.3 *Needs:* | LocallyCompactAbelianGroups §4.1 | yes, on main | yes: Weil's formula | |
| Contracts, *From AnalyticNumberTheoryPartII* (changed) | §5.3j | yes | yes: the measure and its ratio `\|d_F\|^(−1/2)` | N01 |
| Contracts, *From AdelicAlgebraicGroups* (affected) | §0.4 | yes | no: the factor between multiplicative measures is deleted from §0.4 here | C01 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3: for a number field `μ_K^×` is §5.3j's measure | ℚ(i): `∏O_v^×` × annulus `1 ≤ \|z\| ≤ e`; ℚ: `∏ℤ_p^×` × `[1, e]` | `μ_K^×`: 4π; §5.3j at head: `2·(1/2) = 1` at 2, so 4π; main's §5.3j: 2π; ℚ: 1 = 1 | holds at head | none |
| §4.3: local factor `N(𝔇_v)^(−1/2)` for the standard character | ℚ(i) at 2; ℚ(√2) at 2; ℚ(√−3) at 3; unramified `v` | `2^(−2/2) = 4^(−1/2)`; `𝔇 = 𝔭³`, `8^(−1/2)`; `3^(−1/2)`; 1 | holds | none |
| §4.3: global factor `\|d_K\|^(1/2)` | ℚ, ℚ(i), ℚ(√2), ℚ(√−3) | `∏N(𝔇_v)^(1/2)` = 1, 2, √8, √3 = `\|d_K\|^(1/2)` = `D_K^(1/2)` by §4.2 | holds | none |
| §4.3: `μ_K^× = D_K^(1/2) μ_ψ^×` (context) | `𝔽_3(t)`, character of `dt` | `μ_ψ^×(O_∞^×) = 3`, others 1; `(1/3)·3 = 1`; `q^(g−1) = 1/3` | holds | none |
| §4.3 Check at ℚ(i) above 2 (cites §5.3j) | §5.3j at head | built on self-dual: `2·(1/4) = 1/2`; `μ_v^×`: `2·(1/2) = 1`; ratio `2 = 4^(1/2) = \|−4\|^(1/2)` | holds | none |
| §4.3: `μ_K^×` is AdelicAlgebraicGroups §0.4's | ℚ box; ℚ(i) annulus | §0.4 Checks: 1, 4π; here: 1, 4π | holds | none |
| Conventions: the measures are those of AdelicAlgebraicGroups §0.4 | real, complex, finite places | `dx/\|x\|`; `2dxdy/(x²+y²)`; unit mass 1, the same on both sides | holds | none |
| Contract *From AnalyticNumberTheoryPartII*, §5.3j | §5.3j text at head | ratio `\|d_F\|^(−1/2)` stated | holds | N01 |
| Contract *From AdelicAlgebraicGroups*, the factor | §0.4 at merge base and at head | base: "`\|d_K\|^{1/2}` times §5.3j"; head: only the additive volume `\|d_K\|^{1/2}` | fails | C01 |

- Downstream use: the measures that the explicit formula on `C_K` uses (README, *Downstream consumers*), 5 clauses: `μ_v^×`, `μ_K^×` → §4.3 with AnalyticNumberTheoryPartII §5.3f; number-field identification → AnalyticNumberTheoryPartII §5.3j and AdelicAlgebraicGroups §0.4 under §2.4; `μ_ψ^×` → §4.2, local decomposition; `D_K = |d_K|` → §4.2 with the volume of AdelicAlgebraicGroups §0.4; factor → §4.3, route.
- Record: the README at the merge base and at this head both have 5 layers, none removed or retitled. The diff has two hunks and removes no item. Main has not changed this folder since `7920d6c`.
- Source locators: the change adds or alters none. The seeded sample (§§0.1–3.6) lies outside the changed and affected text, and no locator was checked against a text (see below).
- Library declarations: the change names none. The module docstring's list of statements not statable at the pins (the self-dual measure, the factor `D_K^(1/2)`) still holds.
- Cross-roadmap citations: the 8 in the first table were resolved at this head. I also read AnalyticNumberTheoryPartII §5.3g for the standard character (`dx`, `2dxdy`, `N(𝔇_v)^(−1/2)dx_v`).
- Automatic checks: the only failure is the change outside the roadmap folders (R01). The bare `import Mathlib` was noted, as form only.
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalFields/Suggested.lean` gives 35 `sorry` warnings and nothing else. The change touches no Lean.

Overlap check: I read GlobalNumberFields, AdelicAlgebraicGroups and AlgebraicCurves. Their shared objects and owners:

- The number-field idele measure with `O_v^×` of mass 1 is stated by AdelicAlgebraicGroups §0.4 and, at this head, by AnalyticNumberTheoryPartII §5.3j. §4.3 identifies `μ_K^×` with both and owns only the global-field measure.
- Number-field adeles and ideles belong to GlobalNumberFields (compared here).
- Function-field places belong to AlgebraicCurves (consumed).
- The only other open pull request that changes this folder leaves its README identical to main's and merges cleanly.

Source independence: changed passages only. Two passages were compared: the §4.3 sentence and the §5.3j contract entry. Both state normalization constants in the roadmap's own words and add no locator. No source text was readable. Largest share: Cassels, 14 of 37 locators (Weil 13). The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 1 and 3 are the theorems of Artin and Whaples (1945) and the adelic compactness theorems (Cassels 1967; Weil 1974). Layer 4, including the measures of §4.3, is the measure input to Tate's thesis (1950), which the explicit formula and function-field class field theory use. This line rests on the README.

Scope: mainstream mathematics — headline targets in Artin–Whaples, Bull. Amer. Math. Soc. 51 (1945) 469–492, and Weil, Basic Number Theory, Springer 1974 (both venues verified from Crossref metadata), and Cassels, "Global fields", Academic Press 1967 (not re-verified). The change adds no section, target or source.

## Not verifiable

- Tate's thesis (§§2.3, 3.3, 4.3), cited by §4.3: the only copy known is on a third party's page, which is not a legal place to read it.
- Weil, *Basic Number Theory*, Chapter VII, cited by §4.3: paywalled; recorded as uncertified.
- Cassels, "Global fields", Artin, and the two Artin–Whaples notes: no legal open copy. They carry the seeded sample, which lies outside the change.

## Source issues

- none

## For the human reviewers

- Not tested: Cassels, "Global fields", has the largest share of the locators (14 of 37) and Weil, *Basic Number Theory*, has 13. Neither text, nor Cassels's table of contents, could be read legally, so wording and arrangement were not compared with either. The change adds no locator.
