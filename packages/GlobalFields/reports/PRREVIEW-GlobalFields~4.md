# Review of GlobalFields (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `7920d6c`. The three changed passages (the number-field sentence of §4.3 and the supplier contracts for AnalyticNumberTheoryPartII §5.3j and AdelicAlgebraicGroups §0.4) were checked against this head's §5.3j and §0.4, with the factor `|d_K|^(1/2)` recomputed for ℚ, ℚ(i), ℚ(√2) and ℚ(√−3); they are right, and no finding remains. The earlier finding about the regenerated GRH lists is settled: this head no longer changes them. Accepted, with one small correction (a sentence of the description) and two format notes in untouched text, none blocking. For the human reviewers: the two main sources could not be read.

## C01 — One sentence of the description is contradicted by §4.3 at this head

A reader of the description expects §4.3 to mention a single multiplicative measure. The description says: "AdelicAlgebraicGroups §0.4, AutomorphicLFunctionsAndLocalFactors AL.1 and GlobalFields §4.3 state one multiplicative measure and carry no conversion between two." At this head §4.3 defines both `μ_K^×` and the measure `μ_ψ^×` built on self-dual additive measures, proves `μ_K^× = D_K^(1/2) · μ_ψ^×` (lines 1466–1477), and its first Check computes that ratio for ℚ(i).

Accurate wording for the GlobalFields part would be: "GlobalFields §4.3 identifies its `μ_K^×` for a number field with the unit-mass measure of §5.3j, and keeps its comparison `μ_K^× = D_K^(1/2) μ_ψ^×` with the measure built on self-dual additive measures."

## N01 — Untouched text: `Suggested.lean`, lines 138, 203, 207, 345 and 349: five theorems have no docstring

`Place.normAbs_mul`, `IsGlobalField.finite_isArchimedean`, `IsGlobalField.finite_mulSupport_normAbs`, `ideleNorm_mul` and `continuous_ideleNorm` have no docstring. One line each, naming the README section, would be enough. This is for a separate pull request.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention the idele class group decomposition

The Summary states `C_K ≅ C_K¹ × ℝ_(>0)` and `C_K ≅ C_K¹ × ℤ` (§3.4). The file neither states the decomposition nor lists it as left to the README. This is for a separate pull request.

## Deferred findings

- D01 — resolved: this head's diff against the merge base no longer contains `goals/GRH-items.md` or `umbrellas/GRH-targets.md`; only roadmap folders change.

## Previous review

- R01 — not repaired: deferred (D01); see the line above, the two generated files have left the diff.
- C01 — repaired: the entry under *From AdelicAlgebraicGroups* now reads "the measures of a number field with `vol(𝒪_v) = 1` and `vol(𝒪_v^×) = 1`, and the volume `|d_K|^(1/2)`" (lines 1761–1762); the clause on a factor between two multiplicative measures is gone, in agreement with §0.4 at this head.
- C02 — not repaired: the description's sentence stands; restated as C01 above.
- N01 — repaired: the §5.3j entry ends "compared in §4.3" (line 1750).
- N02, N03 — not repaired: untouched text the change does not affect; restated as N01 and N02.

## Verified sound

Supplier citations of the changed and affected passages, resolved at this head (AnalyticNumberTheoryPartII and AdelicAlgebraicGroups in this pull request, LocallyCompactAbelianGroups on main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.3, changed sentence (l. 1475) | AnalyticNumberTheoryPartII §5.3j | yes | yes: `d^×x_v` with `O_v^×` of mass 1, `dx/\|x\|`, `2dxdy/\|z\|_ℂ`; `d^×x` their restricted product | holds with this pull request's §5.3j |
| §4.3, Check (l. 1497) | AnalyticNumberTheoryPartII §5.3j | yes | yes: self-dual version is `N(𝔇_v)^(−1/2)d^×x_v`; `4^(−1/2) = 1/2` at ℚ(i) above 2 | |
| §4.3, bullet 2 and *Needs:* | AdelicAlgebraicGroups §0.4, *Normalized Haar measure on the ideles* | yes | yes: §0.4 takes `d^×x` from §5.3j; `vol(𝒪_v^×) = 1`, `dx/\|x\|`, `2 dx dy/(x² + y²)` | |
| §4.3 *Needs:* | AnalyticNumberTheoryPartII §5.3f | yes | yes: restricted products of Haar measures over a countable family | |
| §4.3 *Needs:* | AnalyticNumberTheoryPartII §5.3k | yes | yes: quotient measures, for the volume of `C_K¹` | |
| §4.3 *Needs:* | LocallyCompactAbelianGroups §4.1 | yes, on main | yes: Weil's formula | |
| Contracts, *From AnalyticNumberTheoryPartII* (changed) | AnalyticNumberTheoryPartII §5.3j | yes | yes: the measure, and the product `\|d_F\|^(−1/2)d^×x` built on self-dual measures | |
| Contracts, *From AdelicAlgebraicGroups* (changed) | AdelicAlgebraicGroups §0.4 | yes | yes: `vol(𝒪_v) = 1`, `vol(𝒪_v^×) = 1`, `vol(𝔸_K/K) = \|d_K\|^(1/2)` | |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3: for a number field `μ_K^×` is §5.3j's measure | ℚ(i): `∏O_v^×` × annulus `1 ≤ \|z\| ≤ e`; ℚ: `∏ℤ_p^×` × `[1, e]` | `μ_K^×`: `1 · 4π`; §5.3j at head: unit masses 1, `2·2π·1 = 4π`; ℚ: 1 = 1 | holds | none |
| §4.3: local factor `N(𝔇_v)^(−1/2)` for the standard character | ℚ(i) at 2; ℚ(√2) at 2; ℚ(√−3) at 3; unramified `v` | `4^(−1/2) = 1/2`; `𝔇 = 𝔭³`, `8^(−1/2)`; `3^(−1/2)`; 1; each `q_v^(−d_v/2)` | holds | none |
| §4.3: global factor `\|d_K\|^(1/2)` | ℚ, ℚ(i), ℚ(√2), ℚ(√−3) | `∏N(𝔇_v)^(1/2)` = 1, 2, √8, √3; `\|d_K\|^(1/2)` = 1, 2, √8, √3 | holds | none |
| §4.3: `μ_K^× = D_K^(1/2) μ_ψ^×`, function field | `𝔽_3(t)`, character of `dt` | `μ_ψ^×(O_∞^×) = 3`, others 1; `D_K^(1/2) = 1/3`; `(1/3)·3 = 1`; `q^(g−1) = 1/3` | holds | none |
| §4.3 Check, ℚ(i) above 2 | §5.3j at head | self-dual: `1/2`; `μ_v^×`: 1; ratio `2 = N(𝔇_v)^(1/2) = \|−4\|^(1/2)` | holds | none |
| §4.3: `μ_K^×` is AdelicAlgebraicGroups §0.4's | ℚ box; ℚ(i) annulus | §0.4 Checks: 1, `4π`; here: 1, `4π` | holds | none |
| §4.3: volume of `C_K¹` (affected: same measure as §5.3j) | ℚ; ℚ(i); ℚ(√2) | 1 = `2·1·1/2`; `2π/4 = π/2`; `2 log(1+√2) = 4·log(1+√2)/2` | holds | none |
| Contract *From AnalyticNumberTheoryPartII*, §5.3j | §5.3j text at head | ratio `\|d_F\|^(−1/2)` stated there; §4.3 gives `D_K^(1/2) = \|d_K\|^(1/2)` the other way | holds | none |
| Contract *From AdelicAlgebraicGroups*, §0.4 | §0.4 at head | adele Check: `2^(r₂)·2^(−r₂)\|d_K\|^(1/2)`; ℚ(i): `2·1 = 2 = 4^(1/2)`; no factor between idele measures stated or claimed | holds | none |

- Downstream use: the measures that the explicit formula on `C_K` uses (README, *Downstream consumers*), 5 clauses: `μ_v^×`, `μ_K^×` → §4.3 with AnalyticNumberTheoryPartII §5.3f; number-field identification → AnalyticNumberTheoryPartII §5.3j and AdelicAlgebraicGroups §0.4 under §2.4; `μ_ψ^×` → §4.2, local decomposition; `D_K = |d_K|` → §4.2 with the volume of AdelicAlgebraicGroups §0.4; factor → §4.3, route.
- Record: the README at the merge base and at this head both have 5 layers, none removed or retitled; the diff has three hunks, removes no item and changes no heading.
- Source locators: the change adds or alters none; the seeded sample (§§0.1–4.2) lies outside the changed and affected text, and no locator was checked against a text (see below).
- Library declarations: the change names none; no Lean changed.
- Cross-roadmap citations: the 8 of the first table, resolved at this head; the Conventions' statement that the measures are those of AdelicAlgebraicGroups §0.4 was read against §0.4 as well.
- Changes outside the folder: only the six other roadmap folders of this pull request; nothing else.
- Automatic checks: all passed; the bare `import Mathlib` is form only.
- Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalFields/Suggested.lean` gives 35 `sorry` warnings and nothing else.

Overlap check: read GlobalNumberFields, AdelicAlgebraicGroups, AlgebraicCurves; the number-field idele measure with `O_v^×` of mass 1 is owned by AnalyticNumberTheoryPartII §5.3j (AdelicAlgebraicGroups §0.4 identifies it on Mathlib's idele group), and §4.3 owns only the global-field measure and cites both; number-field adeles and ideles are GlobalNumberFields's (compared here); function-field places are AlgebraicCurves's (consumed). No other open pull request changes this folder's text.

Source independence: changed passages only. Three passages compared (the §4.3 sentence and the two contract entries) with 0 sources: they state normalization constants in the roadmap's own words and add no locator, and no source text was readable. Largest share: Cassels, 14 of 37 locators (Weil 13). The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 1 and 3 are the theorems of Artin and Whaples (1945) and the adelic compactness theorems (Cassels 1967; Weil 1974). Layer 4, including the measures of §4.3, is the measure input to Tate's thesis (1950), which the explicit formula and function-field class field theory use. This line rests on the README.

Scope: mainstream mathematics — headline targets in Artin–Whaples, Bull. Amer. Math. Soc. 51 (1945) 469–492, and Weil, Basic Number Theory, Springer 1974 (both venues verified from Crossref metadata), and Cassels, "Global fields", Academic Press 1967 (not re-verified). The change adds no section, target or source.

## Not verifiable

- Tate's thesis (§§2.3, 3.3, 4.3), cited by §4.3: no legal open copy found; the only copy known is on a third party's page.
- Weil, *Basic Number Theory*, Chapter VII, cited by §4.3: paywalled; recorded as uncertified.
- Cassels, "Global fields", Artin, and the two Artin–Whaples notes: no legal open copy. They carry the seeded sample, which lies outside the change.

## Source issues

- none

## For the human reviewers

- Not tested: Cassels, "Global fields", has the largest share of the locators (14 of 37) and Weil, *Basic Number Theory*, has 13. Neither text, nor Cassels's table of contents, could be read legally, so wording and arrangement were not compared with either. The change adds no locator.
