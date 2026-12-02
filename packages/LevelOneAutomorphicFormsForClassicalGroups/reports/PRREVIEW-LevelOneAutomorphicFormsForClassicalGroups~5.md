# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #2285 at bbf27d2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The new rank-16 hypothesis `H₁₆` is used consistently: the two parameters of rank 16 can enter only the weight-24 classification (§5.10(b)) and two weights of genus 8 (§§7.4(b), 7.8), which I recomputed by hand and by enumeration; every statement said to be free of it is. There are two small corrections (one sentence of the pull-request description, one locator in §1.3) and one format note, none blocking. Whether a proved theorem of the source may stand as a named hypothesis because its proof is a large computation is left to the human reviewers, with the undeclared ninth gap.

## C01 — The description still says the masses are recovered exactly for `SO_d`, `d ≤ 17`, and `Sp_{2n}`, `n ≤ 8`

A reader of the description's second paragraph expects the roadmap to determine those masses, and its next sentence ("Together these give the complete classifications … and the regular self-dual ones in weight 24") then reads as unconditional. The head says otherwise: §4.13 determines the masses of `Sp₂, …, Sp₁₂` and of the permitted `SO_d` with `d ≤ 13` only (README lines 1478–1482), and §5.10(b) assumes `H₁₆`. The description's own later paragraph "Large computations" is right, so the two paragraphs disagree.

The sentence would be right as: "… with the spinor obstruction on their characteristic polynomials and exact recovery for `SO_d` (`d ≤ 13`) and `Sp_{2n}` (`n ≤ 6`). Together these give the complete classifications in motivic weight at most 22, of the top-simple classes in weight 23 and, under the rank-16 hypothesis `H₁₆`, of the regular self-dual classes in weight 24."

## C02 — §1.3 cites CT20 §1.4 and §3.1 for the two integral quadratic forms, which are written in CT20 §1.1

A reader who opens the cited sections does not find the forms. They are given in the definition of a split classical group over `ℤ` in CT20 §1.1, pp. 4–5 (CT20 lines 164–166 and 180); §1.4 only refers back to it ("in the sense of §1.1", CT20 line 329) and gives the discrete-series restriction, §3.1 has neither the forms nor the word regular, and "regular" is defined in §3.2 (CT20 line 1172). In §1.3, line 219, "(CT20 §1.1 for the forms, §1.4 for the groups with discrete series, §3.2 for regular forms)" would be exact.

## N01 — Two headings name masses their sections no longer determine

"4.13 Mass tables through SO₁₇ and Sp₁₆" and "4.17 The masses of Sp₁₆" (lines 1476, 1555) stand over text that determines the masses only through `SO₁₃` and `Sp₁₂` and proves a recovery statement for every permitted group. The section numbers are cited elsewhere and should stay; the wording after the number could say "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `bd09c51`) had no finding. The four repairs it confirmed are still in the text: §5.1 "a real `c ≥ A_{F_{ℓ₀}}/m`" (line 1614); §2.11, third Check, "omitting `I = {2}` leaves only `I = {1}`" (line 643); §2.17, fourth Check, "the root term … vanishes" (line 750); §2.8 "the effective elements of the subgroup they span that satisfy the bound form a finite set" (line 576).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 integral models | `x₁x₃ + x₂²`; `x₁x₂`; `SO₆` | polar Gram determinant `−2`; `SO(ℤ_p) = {diag(t, t⁻¹)}`, `t` a unit; `SO₆` excluded; forms at CT20 lines 166, 180 (§1.1) | holds; locator off | C02 |
| §1.5 purity, symmetric weights | `Δ₁₁`, `Sym²Δ₁₁`, `1` | `w = 11, 22, 0`; CT20 line 192 gives `w_{m+1−i} = −w_i`; CL14 lines 8150–8163 give `π∞` self-dual | holds | none |
| §1.7 counts | rank one; `I₂₃`; a dual pair | `N((0)) = 1`; `dim M₂₄ = 3`, `dim S₂₄ = 2`, so `N = 2`; pair gives `N − N⊥ = 2`; CT20 line 203 | holds | none |
| §1.8 type and root numbers | `(Δ₁₁, Δ₁₅)`, `(Δ₁₇, 1)` | `ε(I₂₆ + I₄) = i²⁷·i⁵ = i³² = 1`; `ε(I₁₇) = i¹⁸ = −1`; CT20 lines 597–602, 1664–1671 | holds | none |
| §2.2 Odlyzko functions | `g″` at `0, 1`; `Ĝ_ℓ` at `0`, `i/(4π)` | `g″ = π sin πx − π²(1 − x) cos πx`: `−π²`, `0`; `Ĝ_ℓ(0) = 8ℓ/π²`; `Ĝ_ℓ(i/4π) = 8π²ℓ cosh²(ℓ/4)/(π² + ℓ²/4)²` | holds | none |
| §2.17 exclusion | `S = ∅`, `m = 1`, `δ = 1`; coefficients `1/m` vs `1/√m` | `ε(I_{2w} + 1 + e) = i^{2w+2} = 1`, `w` odd; `1/m`: diagonal `A/m − J`, cross term `J(U_iU_j)`; `1/√m`: `A − mJ`, `√(m_im_j) J` | holds; CT20 lines 955–958 use `1/√m` | none |
| §2.18 covers | `B = I₂ ≤ A = [[1,1],[1,1]]`, `x = (1, −1)`; `B = 0` | `xᵀBx = 2 > 0 = xᵀAx` on a signed vector; `B = 0` admits every effective vector; CT20 lines 881–888 | holds | none |
| §2.21 `PGL₄` vanishing | `w = 23`, `53`; number of odd `w ≤ 53` | `dim S₂₄ = 2`; `dim M₅₄ = 5`, `dim S₅₄ = 4 = dim M₄₂`; `27`; CT20 lines 1037–1043, `ℓ = 5` | holds; source's `|S| = 1` wrong | none |
| §3.2 component group | `[2g+1]`; three odd blocks; `Δ_w[2] ⊕ [1]` | orders `1`, `4`, `2`; `E₁ = ε(Δ_w × 1)^{min(2,1)} = i^{w+1}`; CT20 lines 1653–1673 | holds | none |
| §4.4 index sets | `Sp₂`, `SO₃` | `3` orbits; `5` elements, `P^−` has odd exponent of `Φ₂` in odd degree so `∼` is equality; CT20 lines 1077–1079 | holds | none |
| §4.5 fibres | `SO_{4n}`, `P(±1) ≠ 0`; centre | fibre `0` or `2`, equal masses; `m_{−c} = m_c`; CT20 lines 1085–1128 | holds | none |
| §4.9 sizes | all 8 symplectic and 12 orthogonal groups, by enumeration | `3, 12, 32, 92, 219, 530, 1158, 2521`; `P`: `5, …, 4877`; `P₁`: `3, 6, 12, 34, 40, 99, 244, 211, 598, 1339, 992, 2948` | holds; `1158` not `1157` | none |
| §4.12 `SO₃` calibration | rows `k = 0, 1`; `k = 5` | `−1/12 + 1/4 + 1/3 = 1/2`; `−3/12 − 1/4 = −1/2`; `11/12 + 1/4 + 1/3 − 1/2 = 1 = dim S₁₂` | holds | none |
| §4.13 counts | six symplectic, nine orthogonal groups | `3+12+32+92+219+530 = 888`; `3+6+12+34+40+99+244+211+598 = 1247`; total `2135` | holds | none |
| §4.18 nonvanishing | `SO₃`; `SO₁₃` | `(−1/12, 1/4, 1/3)` nonzero on `P₁(SO₃)`; CT20 lines 1369–1371: six zero for `SO₁₃` (six more for `SO₁₇`, not claimed here) | holds | none |
| §5.3, §5.6 counts | the two lists | `1 + 5 + 4 + 1 = 11`; `2 + 3 + 7 + 1 = 13`; ranks at most 4 and at most 10 | holds | none |
| §5.9 rank bound and `H₁₆` | the four surviving parameters | determinants `e⁶ = 1`, `e⁶ = 1`, `e⁸ = 1`, `e⁸ = 1`; `ε`: three pairs `(−i)(i)`, `i¹²⁴ = 1`, `i¹²⁸ = 1`; CT20 lines 1519–1540 | holds | none |
| §5.9 Check on `SO₁₆` | blocks of a nonsimple parameter of dimension 16 without zero weight | symplectic rank `≤ 8` (`SO₃, …, SO₉`); orthogonal rank `4, 8, 12`; Levi terms `SO_{≤ 12}`, `SO₃`: all in §4.13 | holds | none |
| §5.10 (a), (b) | ranks `≤ 12`, `13`, `16` | odd rank `r` uses `Sp_{r−1} ≤ Sp₁₂`; rank `4, 8, 12` uses `SO₄, SO₈, SO₁₂`; rank `≡ 2 mod 4` has determinant `e`; CT20 lines 272–275 | holds | none |
| §6.3 neighbours | `E₈`, `p = 2` | `(2⁴ − 1)(2³ + 1) = 135` isotropic lines | holds | none |
| §6.4 theta map | `k = 4`, `g = 9`; constant term | `S₄(Γ₉) = 0`, `M₄(Γ₉) = ℂθ₉[E₈]`; coefficient at `0` is `1`; CT20 lines 2081, 2321 | holds | none |
| §6.7 harmonic theta map | `n = 24`, `ν = 1`; `n = 16`, `ν = 5` | weight `13` in both; CT20 lines 2236–2242 | holds | none |
| §6.9 rank-24 table | all 24 rows | each of dimension 24; degrees `(1,1,1,1,2,2,3,3,4,2,2,1,1)`, sum 24 | holds | none |
| §7.3 groups by genus | `g = 6, 7, 8` | `g = 7`: `Sp_{≤14}`, `SO₄, SO₈, SO₁₂`, `SO₃, SO₅, SO₇`; `g = 8` adds `Sp₁₆`, `SO₁₆`, `SO₉` | holds | none |
| §7.4(b) rank-16 blocks | both parameters; every class of `L₂₄` | common weights `1, 6, 7, 9, 10, 11, 12`; `Δ₁₁[d] ∋ 6`, `Δ₁₅[d] ∋ 7`, `[d≥3] ∋ 1`; other tops `8 + d/2, …` in `9..12` | holds | none |
| §7.4 counts | all 4095 weight sets, odd block of length one | `223` candidates, `198` shapes; CT20 lines 1969–1972 give `199` and `59` with genus zero | holds | none |
| §7.5–7.7 without `H₁₆` | `k = 13`: (I), (H1), (H2) | (H1): `g ≥ 14`, `d_{i₀} ≥ 3`, so `w ≤ 22`; (H2): `d_{i₀} ≥ 5`, `w ≤ 20`, `π_{i₀} = 1`; `ψ′ = π ⊕ [1]` has dimension `17 ≠ 24` | holds | none |
| §7.8 two weights of genus 8 | enumeration over `L₂₄` blocks | `12,11,10,9,7,6,2,1`: only `[5] ⊕ Δ₁₉[2] ⊕ Δ₂₃,₁₃[2]`; `12,…,6,4,1`: none; `e = 4` odd positions, `χ = 1 = ε` | holds | none |
| §7.8 table | rows `(13,13,13,12,9,9,9)`, `(13,13,12,12,9,9)` | `12,11,10,8,4,3,2 = Δ₂₁,₅[2] ∪ O^odd`; `12,11,9,8,4,3 = Δ₁₇[2] ∪ Δ₂₃,₇[2]`; `18 + 11 = 29` rows | holds | none |
| §7.9 scalar table | row count; weight 12 | `32 = 29 + 3`; `1,1,1,2,2,3,3,4,2,2,1,1` equals CL14 lines 478–479; CT20 lines 2408–2413 | holds | none |
| §8.4 Mathieu polynomial | orientable sizes from `C + P` | orbits by size: one at `0,1,7,9,11,13,15,17,23,24`, two at `8,12,16`; the absolute coefficients of `t^{24−g}` are the same | holds | none |
| `spinor_charpoly_obstruction` | `n = 0`; `n = 1`; hyperbolic plane; `x₁x₃ + x₂²` with `Φ₁Φ₄` | `P = 1`, `|Q(±1)| = 1`; `Q = 1`; `Q(−1) = (1+t)²/t`; `Φ₄(−1) = 2`, order 4 of `PGL₂` has determinant `2` | holds | none |
| `finrank_invariantAlternatingForms_of_rootless` | `g = 0`; `g > 24`; Leech at the pin | `1`; `0`; hypotheses met by `TauCeti.leechLattice` (Leech/Basic.lean 285, 289, 299; Minimum.lean 189) | holds | none |
| `invariantAlternatingForms_eq_bot_of_roots_span` | reflection in a root; `V = 0`; rank one | `ω(x, y) = ω(−x, y + nx) = −ω(x, y)`; span of `∅` is `⊤`, forms are `0`; `x ↦ −x` | holds | none |
| `exists_thetaCoefficient_ne_zero_of_rootless` | `g = 24`; CT19a line 105 | coefficient `±|O(Leech)| = ±8315553613086720000`; summation set finite for positive definite `L` | holds | none |
| Pull-request description | paragraph 2 against §4.13, §5.10 | says `d ≤ 17`, `n ≤ 8`; head determines `d ≤ 13`, `n ≤ 6` | out of date | C01 |

- Source locators checked against the cached texts: CT20 31 (lines 114–139, 164–180, 185–207, 272–275, 329–331, 515–528, 584–602, 636–670, 705–713, 881–888, 938–959, 1037–1043, 1077–1128, 1172, 1245, 1309–1371, 1376–1383, 1519–1547, 1653–1673, 1969–1972, 2081, 2236–2245, 2296–2309, 2321, 2408–2413), CL14 5 (lines 473–479, 5138–5149, 5251, 5445, 8150–8171), CT19a 3 (lines 105, 246, 1052), Mil02 1 (line 137).
- Library declarations opened at the pin: `TauCeti.IntegralLattice.Isometry` (Isometry/Basic.lean 77), `norm` and `vectorsOfNorm` (Norm.lean 78, 221), the four Leech theorems above; no declaration of the pinned Mathlib or Tau Ceti states an invariant alternating form, a theta coefficient or the spinor obstruction.
- Cross-roadmap citations resolved on main: 31 section ids in 11 roadmaps (ModularityAndLanglandsExtensions §§3.4, 3.8, 3.17, 3.20–3.22; AutomorphicSpectralTheory §§4.5, 4.10, 6.17, 6.19, 6.20; ComputationalNumberTheory §§4.17a, 4.18, 4.34, 5.1; GeometryOfNumbersAndQuadraticArithmetic §2.4.2; AutomorphicFormsOnReductiveGroups §§5.5, 6.8, 7.2a; CFSGBasicProperties P2-L; AutomorphicBundles §§11.16, 12.13; MetaplecticAutomorphicForms §§3.21, 5.6, 6.14; AnalyticNumberTheoryPartI §§1.3, 1.8; SmallRamificationAndAbelianVarietyBaseCases §§1.5–1.7; SymplecticReidemeisterTorsionModSquares `zassenhaus_primary_formula`), none missing. SiegelModularForms on main cites §§6.1, 6.2, 6.4, 6.7, 7.3 and 7.9 here; all six keep their numbers and subjects.
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 34 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: `sorry` the only warning (lines 92, 135, 148, 160). One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`, `aesop`) on a copy: none of the four theorems closes. The eight elaborated signatures were compared with the README statements; no binder is lost and nothing changed (only the module docstring differs from the head reviewed before).
- Declared gaps: the eight slugs of the plan and the ninth of the README (`gap:scalar-lowest-weight-packet-character`) each name a supplier and a section and state one precise need; none asks for what main already provides. The acceptance is conditional on them.
- Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass on main, and searched the open heads (AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, AutomorphicFormsOnReductiveGroups, ThetaSeries, IntegralLattices) for the Stark–Odlyzko inequality, the neighbour operators, the Eichler basis theorem, the spinor obstruction and `H₁₆`; shared: level-one Siegel operator, genus-`g` and harmonic theta maps, singular-range statements (owner this roadmap, SiegelModularForms cites them); the Leech lattice (owner Rank24LatticeConstructions, cited); regular packet character (owner ModularityAndLanglandsExtensions §3.21, cited).
- Source independence: 16 passages compared with 4 sources (CT20, CL14, CT19a, Mil02), none shared beyond formulas, lists of hypotheses and statements of a dozen words; largest share CT20, 122 of 182 source citations; contents compared with CT20: independent (Layer 3 ↔ §§5.1–5.2 comes before Layer 4 ↔ §3 and Layer 5 ↔ §4, forced by §4.11 needing §3.16 and §5.4 needing §4.13; Layers 6 and 8 combine CT20 §§5.3–5.5 with CL14 V and CT19a).
- Research link: The targets are the classification theorems of Chenevier–Lannes (2014, Théorème F) and Chenevier–Taïbi (2020, Theorems 1–5 and Corollary 1), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realizes the weight-13 forms on the Leech lattice. Rests on the README's sources, read at the locators above.

## Not verifiable

- That `H₁₆` follows from the published masses of `SO₁₆`: CT20 Theorems 5 and 6 (lines 272, 515) assert it and refer to data on the authors' web page, which is not a text I could check.
- KT87 (uncertified) for §4.10, and Böcherer 1989, Theorem 5, for §6.12: cited by locator only.
- Tai17, MR18 and BoechererNote were not reopened this round: no sampled target and no changed passage rests on them.
- §6.11 at `ℓ = 7/5`: not recomputed this round; the previous review's floating-point values stand unchecked by rational enclosures.

## Source issues

- **Misprint** in CT20 at §4.2, proof of Theorem 5, p. 38: the source says the count uses `SO_n` for `n ≤ 16` and `Sp_{2n}` for `2n ≤ 8`; it should be `2n ≤ 14`, the odd ranks up to 15 passing through symplectic groups; affects nothing.
- **Misprint** in CT20 at §3.3, p. 33: the source says `P(Sp₁₄)` has 1157 classes under negation (twice); it should be 1158, by enumeration; affects nothing.
- **Misprint** in CT20 at §2.4.5, Output, p. 23: the source says the test vector has coefficients `1/√m` on each group of classes; it should be `1/m`, which gives the diagonal `A/m` of its matrix; affects nothing.
- **Error** in CT20 at §2.4.7, p. 25: the source says the known set has one element for every odd `w ≥ 11` other than 13; it should be `dim S_{w+1}(SL₂(ℤ))` elements, two at `w = 23` and four at `w = 53`; affects nothing.
- **Misprint** in CT20 at Lemma 4.3, proof, p. 37: the source says the known set has 15 elements of rank at most four; it should be 16 classes with 15 distinct parameters; affects nothing.
- **Misprint** in CT20 at §1.2, p. 5, definition of a regular vector: the source says the exception is for all `i ≠ j` with `i = j − 1 = m/2`; it should be for `i < j`; affects nothing.

## For the human reviewers

- **Scope.** CT20 Theorem 5 and Theorem 1 in genus 7–8 are unconditional in the source (Theorems 6–7, masses on the authors' web page). The README states §5.10(b) and two vanishings of §7.8 under `H₁₆` (§5.9), and §7.3(b)–(c) in undetermined masses; no roadmap owns them.
- **Declared gaps.** `gap:scalar-lowest-weight-packet-character` (README line 3123) has no entry in the `gaps` list of `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json`, which has eight slugs.
- **Scope.** The remaining headline theorems are computer-assisted in the source: about 12,000 interval-arithmetic exclusions and rank computations on matrices with up to 598 columns (CT20 §§3.3, 4.1), with data on the authors' web page.
- **Licence.** BoechererNote is an unpublished note on an author's page and the only source of §8.7's orders.
- **Licence.** The tables of §§6.9, 7.8 and 7.9 state the content of CL14 Table C.5 and CT20 Tables 5–6 in the README's own columns; this review re-derived the 223 candidates behind them by enumeration.
- **Source deviation.** §6.11 uses the rational `ℓ = 7/5` where CL14 (proof of IX Proposition 3.38) uses `ℓ = log 4`; the ten negativity checks are therefore not the source's.
