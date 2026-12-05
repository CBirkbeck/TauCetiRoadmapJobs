# Review of AnnularKhovanovHomology (pull request #3778 at 969845a)

**Verdict:** needs changes

**Summary.** Three statements are false, and so the roadmap needs changes:
- The annular state-sum formula of §3.7 contradicts the README's own Check.
- §5.5 states the Auroux–Grigsby–Wehrli theorem over Tau Ceti's symmetric zigzag algebra instead of the Khovanov–Seidel algebra, which makes it false already for the trivial two-strand braid.
- Every annular theorem in `Suggested.lean` is about a `sorry`'d complex, and three further definitions there also have `sorry` bodies.

Four more findings:
- `khR`, as normalized in §7.2, shifts under a sphere move, so the invariance claimed in §7.3 holds only up to a shift.
- §7.3 states Rozansky's Hochschild description over every ring, though the source proves it over ℚ.
- §4.4 has the Temperley–Lieb sign backwards.
- §6.3 misdescribes the skein module of `F × I`.

There are also five small corrections and four format notes. Nothing is left for a human to decide.

## R01 (P1) — Four definitions in `Suggested.lean` have `sorry` bodies, and every annular theorem in the file is about one of them, so those theorems constrain nothing

As written, the file's acceptance test for Layer 3 tests nothing. A theorem about a complex defined as `sorry` can be neither proved nor refuted, and it does not fix which complex is meant. The four bodies are:
- the seam of `braidClosure` (line 53);
- `isEssential` (lines 59–60);
- `annularKhovanovComplex` (lines 64–65);
- `fullTwist` (line 112).

`annularKhovanovHomology` (line 68) is the homology of the `sorry`'d complex, and all five annular theorems (lines 74–109) are stated through it. `isEssential` is used by no theorem at all.

The smallest repair, piece by piece:
- `fullTwist` has an evident body. In a scratch copy, `(List.replicate m ((List.finRange (m - 1)).map fun i => (i, (1 : ℤˣ)))).flatten` elaborates against the pinned `TauCeti.BraidWord m`, and `decide` confirms lengths 2 and 6 for `m = 2, 3`.
- The seam of `braidClosure` can be written from the last entry of `TauCeti.BraidWord.crossingsAt` on each position, falling back to `TauCeti.BraidWord.crossinglessIndex`.
- `isEssential` can simply be deleted.
- For the annular complex, either construct it (the `d₀` cube of §3.2 with its commuting squares), or move the annular theorems into the module docstring as not statable at the pins, naming the annular complex of §3.3 as the missing carrier.

## R02 (P1) — The annular state sum of §3.7 weights an essential circle by `s + s⁻¹`, but with the README's quantum grading the weight is `q s + q⁻¹ s⁻¹`; the section's own Check refutes the formula

An implementer who proves the formula as stated in §3.7 is proving something false. Convention 3 gives `v₊` bidegree `(q, k) = (1, 1)` and `v₋` bidegree `(−1, −1)`, so each essential circle contributes `q s + q⁻¹ s⁻¹`. Roberts (§2, the map sending the core to `qx + q⁻¹x⁻¹`) uses the same grading and the same substitution.

Take the closure of `σ₁`. The normalization factor is `q`, the A-state has two essential circles, and the B-state has one trivial circle. The stated formula then gives `q s² + q + q s⁻² − q³`. The Check (lines 445–448), which I recomputed from the six enhanced states, gives `q³s² + q + q⁻¹s⁻² − q³`. At `s = 1` the stated formula gives `3q − q³` rather than the unknot's `q + q⁻¹`. That also contradicts the claim, in the same paragraph, that the formula specializes to `TauCeti.OrientedPDCode.enhancedStateSum`.

The fix: replace "`(s + s⁻¹)^(essential circles)`" with "`(q s + q⁻¹ s⁻¹)^(essential circles)`", and "the core sent to `s + s⁻¹`" with "the core sent to `q s + q⁻¹ s⁻¹`". Alternatively, state the formula in the grading `j′ = q − k`, where `s + s⁻¹` is correct.

## R03 (P1) — §5.5 (and the summary's Traces bullet) states the Auroux–Grigsby–Wehrli theorem over Tau Ceti's zigzag algebra on `m` vertices, but their `A_m` is the Khovanov–Seidel algebra on `m + 1` vertices; with the README's algebra the isomorphism is false

AGW (§4.2, the setup of Theorem 5.1) and Khovanov–Seidel (§1b) define `A_m` from the quiver with vertices `0, …, m`, with the extra relation `(0|1|0) = 0`; it is free of rank `4m + 1`. By contrast, `TauCeti.zigzagAlgebra` on the path with `m` vertices has rank `4m − 2` (`TauCeti.finrank_zigzagAlgebra`) and is symmetric Frobenius.

A counterexample with `m = 1` and `σ = 1 ∈ B₂`:
- The left side is `AKh` of two concentric essential circles in `k = 0`. It is spanned by `v₊ ⊗ v₋` and `v₋ ⊗ v₊`, so it has rank 2, all in cochain degree 0.
- On the right, the README's `A₁` is `𝔽₂[x]/(x²)` and `M₁ = A₁`. In characteristic 2, both maps of the 2-periodic bimodule resolution become 0 after applying `A₁ ⊗_(A₁ᵉ) −`. So `HH_n(A₁, A₁) ≅ A₁` for every `n`, which is infinite-dimensional in total.

The fix:
- Take `A_m` to be the Khovanov–Seidel algebra, namely the zigzag algebra of the path on `0, …, m` with the loop at the end vertex `0` set to zero.
- Take `M_σ` to be their complexes over it (Khovanov–Seidel §2).
- Neither is in Tau Ceti, and ZigzagPreprojective §8.1 builds its complexes over the symmetric zigzag algebra. So this roadmap owns both objects, and the *Needs:* line of §5.5 changes accordingly.

## R04 (P2) — With the normalization fixed in §7.2, `khR` changes by a grading shift under a sphere move, so the invariance in §7.3 (and "depends only on the isotopy class" in the summary) holds only up to an overall shift

As defined, the bigraded invariant of links in `S¹ × S²` is not well defined. §7.2 shifts the stable bracket by `n₋(T)` and `n₊(T) − 2n₋(T)`, counting the crossings of `T` only.

The README's own example from the Check of §7.1 shows the problem. Let `T` be the identity on two upward strands, and let `T′ = T σ₁²` be its sphere move. Then:
- `T′Δ^(2k) = TΔ^(2k+2)`, so the two unnormalized stable values coincide.
- But `T′` has two positive crossings, so `khR(T′)` is `khR(T)` with quantum degree shifted by 2.
- By the Check of §7.2, `khR(T)` in degree 0 is `R` in quantum degrees 0 and −2, so `khR(T′)` in degree 0 sits in degrees 2 and 0.

With one strand reversed, giving a null-homologous link, both crossings of `σ₁²` are negative and the shift is `(−2, −4)`. Willis proves invariance only up to shifts depending on the algebraic intersection numbers (Willis, Theorems 1.1 and 3.9). His normalization depends on `k` (his equation (32)), and under it the shift vanishes for null-homologous links.

The fix: say "up to an overall bigrading shift" in §7.3, or adopt Willis's normalization and state invariance for null-homologous links. The summary's sentence that the Khovanov homologies "stabilize in each bidegree" also needs the normalization: with the standard normalization `Kh^(0,0)(T(2,2k)) = 0` for `k ≥ 2`, so the limit would be 0, not the Hochschild homology.

## R05 (P2) — §7.3 states Rozansky's Hochschild description over every commutative ring, but the Hochschild homology it uses (§5.4) is defined only over a field, and Rozansky proves the statement over ℚ

Convention 5 puts §7.3 over every commutative ring. But §5.4 is stated "for a graded algebra `A` over a field `𝕜`". Rozansky's stable homology lives in bigraded ℚ-vector spaces (his §5.2.3), and that is where his Theorems 6.3–6.8 are stated.

The fix: state §7.3 over ℚ (Rozansky), or extend §5.4 to rings and give a source for the comparison with other coefficients; then add §7.3 to the exceptions listed in Convention 5.

## R06 (P2) — §4.4 says that under the sign isomorphism, `e_i` at `δ = −2` acts as `1 − sᵢ`; but `1 − sᵢ` satisfies the relation at `δ = 2`

In characteristic zero, `(1 − sᵢ)² = 2 − 2sᵢ = 2(1 − sᵢ)`, so `e ↦ 1 − sᵢ` satisfies `e² = 2e`, not `e² = −2e`. The supplier cited agrees: the Check of §8.9 in the open revision of TemperleyLieb computes the B-form `e₁` at `δ = 2` as `1 − J₂σJ₂`. Grigsby–Licata–Wehrli have the opposite sign: `[KEᵢ] = [KΣᵢ] − id` with `[KEᵢ]² = −2[KEᵢ]` (their Propositions 9–10).

`sᵢ` also has to be the transposition transported through `V* ≅ V`. In label coordinates the plain swap does not work: `1 − swap` sends `v₊ ⊗ v₋` to `v₊ ⊗ v₋ − v₋ ⊗ v₊`, whereas the B-form `e` sends it to `v₊ ⊗ v₋ + v₋ ⊗ v₊`.

The fix: "under which `e_i` at `δ = −2` acts as `sᵢ − 1` (equivalently, at `δ = 2` as `1 − sᵢ`), with `sᵢ` the transposition transported through the identification `V* ≅ V` of Convention 4".

## R07 (P2) — §6.3 (and the summary) call Przytycki's skein module of `F × I` free on multisets of essential classes and equate the Euler characteristic with the image of `L` in it; the description is false in positive genus, and the map that makes the statement true is missing

By APS Theorem 2.1 (after Przytycki), the skein module is free on multicurves: families of pairwise disjoint nontrivial simple closed curves. That is not the same as arbitrary multisets of classes. On the torus, the multiset of classes `(1, 0)` and `(0, 1)` is realized by no multicurve; the Check of §6.1 itself says such curves cannot be disjoint.

The graded Euler characteristic lives in `ℤ[q^±][G(F)]`. APS Theorem 8.1 identifies its `s`-coefficient with the coefficient of `x^s` in `φ([L])`, where `φ` sends an essential curve `γ` to `x_γ + x_γ⁻¹`. For orientable `F`, `φ` is injective (Corollary 8.2). APS use a `j`-grading that excludes essential labels; in the README's `q`, the image of `γ` is `q x_γ + q⁻¹ x_γ⁻¹`, as in R02.

The fix: "its graded Euler characteristic is `φ([L])`, where `φ` is the embedding of the skein module (free on multicurves) into `ℤ[q^±][G(F)]` sending an essential curve `γ` to `q γ + q⁻¹ γ⁻¹` (APS Theorems 2.1 and 8.1, Corollary 8.2)".

## C01 — Several source locators point to sections that do not contain the cited result

- **APS.** The references (line 1016–1017), §3.7 ("§4") and §6.2 ("§2") all miscite the paper. §2 of APS is the skein module (Theorem 2.1) and §§3–4 build the complex. `d² = 0` is Theorem 5.1 (proved in §11.2), invariance is Theorem 6.2, and the Euler characteristic is Theorem 8.1 with Corollary 8.2.
- **BPW.** The twist `Σ_q` is equation (3.30) in §3.7, not "§5" (§5.1). The `U_q(sl₂)` action is Theorem B in §6.3, not "§§7–8"; the paper has no §8.
- **QRS.** The horizontal trace is §4.3, not "§2" (§5.1).

## C02 — Several sampled targets have no source locator

These sampled sections carry no locator: §3.3, §§3.5–3.6, the invariance in §6.3, and §7.1. The constructions in §§1.1, 3.1, 3.2, 3.4, 4.1 and 5.4 need none. The following locators support the cited statements, and I checked each one:
- §3.3: Roberts §2.
- §3.7's spectral sequence: Roberts Lemma 1.
- §§3.5–3.6: APS Theorem 6.2 and GLW Proposition 3.
- §6.3: APS Theorem 6.2.
- §7.1 (presentation by conjugation and sphere moves): Rozansky (the `S² × S¹` paper), Theorems 2.2 and 2.4.
- The top annular degree in §3.8: Grigsby–Ni, Proposition 2.5.

## C03 — The README and `Suggested.lean` disagree in two places

- §3.8 (line 454) names `annularKhovanovHomology_braidClosure_nil`, which `Suggested.lean` does not declare; the file declares `finrank_annularKhovanovHomology_braidClosure_nil`.
- §3.3 writes `annularKhovanovHomology D R (q, k) h`, while the Lean signature takes `R h q k`.

Use one name and one argument order in both.

## C04 — `finrank_annularKhovanovHomology_braidClosure_nil` treats a boundary case, and its docstring claims more than its statement

The diagram has no crossings, so once the complex is real, the statement reduces to computing the graded pieces of a circle tensor. The docstring says the homology is "concentrated in cochain degree `0`", but the statement only describes `h = 0`. The fix: mark it as a sanity check, or add the vanishing for `h ≠ 0`.

## C05 — The module docstring leaves three headline results out of both its lists

The Euler characteristic and state-sum formula (§3.7), the Auroux–Grigsby–Wehrli comparison (§5.5) and Rozansky's Hochschild description (§7.3) are neither stated nor named as not statable. The docstring's reason for leaving out Layer 5 (Foams' Bar-Natan 2-categories) does not cover §5.5, which needs the Khovanov–Seidel algebra and §5.4. The fix: name each, with the carrier it lacks.

## N01 — `Suggested.lean` does not begin with `import Mathlib`

It imports only the two `TauCeti.*` modules.

## N02 — The README cites roadmaps by pull-request number and contains a process word

There are 21 places with a pull-request number, for example "Gl2LinkHomologyFunctoriality (PR 3771) §2.1" in §1.1, "KhovanovArcAlgebras, PR 3776, §5.4" in §7.3, and the heading "From TauCetiRoadmap.Gl2LinkHomologyFunctoriality (open PR 3771)". §1.1 also says Tau Ceti "does not yet state" planarity. Cite roadmaps by name and section, and drop "yet".

## N03 — Some names are in code font without being declared, and some declarations are missing from the README

`LowerTriangular` (§3.1), `annularStateSum` (§3.7) and `rotationFunctor` (§4.3) are written as if declared, against Convention 7; they would read better in prose. Conversely, these declarations do not appear in the README:
- `isPlanar_closure`
- `isEssential`
- `fullTwist`
- `appendFullTwists`
- `isZero_annularKhovanovHomology_braidClosure_top`
- `finrank_khovanovHomology_le_sum_finrank_annular`
- `khovanovBracket_homology_appendFullTwists_stable`

## N04 — Two theorems conclude `Nonempty (… ≅ …)`

These are `annularKhovanovHomology_braidClosure_append_comm` and `annularKhovanovHomology_braidClosure_top`. House style either names such statements `nonempty_*` or states a map and that it is an isomorphism.

## Questions for the author

- In the affine refinement of §4.4: §4.3 draws Temperley–Lieb diagrams in a radial strip, so how do affine diagrams on an annulus give cobordisms between concentric circles? And is the rotation `τ` of TemperleyLiebOperatorAlgebras §4.1 the isotopy that carries the innermost circle outside the others? I could not match the two descriptions.
- In the Check of §5.1: a bicategory with one object and only identity 1-morphisms has a single algebra of 2-morphisms, so where do the objects `x` in `⊕_x End(x)/[f, g]` come from? Is the intended bicategory one whose 1-morphisms are the objects of a monoidal category?

## Verified sound

| Statement | Instances | README side | Computed / source side | Result |
|---|---|---|---|---|
| 1.1 closure convention | empty word, Tau Ceti docstring | strands up on the right, return arcs left, nested, counterclockwise | `closure_nil` = unlink of `true`s; KhovanovHomology §8.7 Check agrees | sound |
| 1.1 planarity target | grep for `IsPlanar` lemmas | Tau Ceti lacks it | no closure planarity lemma at the pin | sound (target genuine) |
| 1.3 nesting by first seam point | nested essential `C ⊂ inside C′` | first(C) < first(C′) | the ray leaves inside(C) through C before meeting C′ | sound |
| 3.1 Check | `ℤ →1 ℤ`, grading 1 → 0 | lower-triangular, diagonal 0 | `k′ = 0 < k = 1`; contraction maps 0 → 1, not lower-triangular | sound |
| 3.2 table | all five edge types | listed parts | from `m(1⊗X) = X`, `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X`: identical | sound |
| 3.3 parity, empty seam | seam of length `m` | `k ≡ m mod 2` | #essential ≡ seam length mod 2; empty seam gives `d₋ = 0` | sound; Lean carrier `sorry` (R01) |
| 3.4 local cobordisms | births, deaths in a disc off the seam | annular degree 0 | they create or remove trivial circles only | sound; no locator (C02) |
| 3.5 conjugation | `β₁β₂` vs `β₂β₁` | isomorphic AKh | winding parity intrinsic; APS Thm 6.2 supports | sound; no locator (C02) |
| 3.6 smooth links | — | invariance | APS Thm 6.2, GLW Prop 3 | sound; no locator (C02) |
| 3.7 state sum | closure of `σ₁` | `q s² + q + q s⁻² − q³`; `3q − q³` at `s = 1` | Check `q³s² + q + q⁻¹s⁻² − q³`; Roberts §2 core ↦ `qx + q⁻¹x⁻¹` | false (R02) |
| 3.7 rank inequality (Lean) | any seam list | `dim Kh^(h,q) ≤ Σ_{abs k ≤ s} dim AKh` | parity additive under merges; number of essential circles ≤ seam length | true; carrier `sorry` (R01) |
| 3.8 σ₁ closure | `m = 2` | rank 4: (0,3,2), (0,1,0), (0,−1,−2), (1,3,0) | `ker d₀` = `v₊v₊`, `v₊v₋ − v₋v₊`, `v₋v₋`; `coker` = `w₊` | sound |
| 3.8 top degree (Lean) | σ₁; σ₁⁻¹; `m = 0, 1` | `(0, m + w)` | (0,3); oriented state B: `h = 0`, `q = 2+1−2 = 1`; (0,0); (0,1) | sound |
| 3.8 only the oriented state has `m` essential circles | TL through-degree | used | any `eᵢ` drops through-degree to `≤ m − 2`; Grigsby–Ni Prop 2.5 | sound |
| 3.8 trivial braid (Lean) | `m = 2` | `C(m, (m−k)/2)` at `q = k` | ranks 1, 2, 1 at `k = 2, 0, −2` | sound; boundary case (C04) |
| 4.1 `V`/`V*` | GLW §4.2.1 | `V` for odd `i` | `ε(Cᵢ) = (−1)^(i−1)`; on `V*`, `e·v₋ = −v₊` | sound |
| 4.2 Checks | σ₁ closure classes | one 3-dim irreducible; `q − k = 1` | `e(v₊v₋ − v₋v₊) = −2v₊v₊`; values 3−2, 1−0, −1+2 | sound |
| 4.3 Check | cap then cup; torus | trace 2; loop 2 | B = [[0,1],[1,0]], cup `e₁⊗e₂ + e₂⊗e₁`; birth-split-merge-death = 2 | sound |
| 4.4 dimensions | `n = 2, 3` | `C₂ = 2`, `C₃ = 5` | `1+1`; `1² + 2²` | sound |
| 4.4 sign isomorphism | `(1 − s)²` | `δ = −2` | `2(1 − s)`: `δ = 2`; TL revision §8.9 Check agrees | false (R06) |
| 5.2 GLW Prop 1 | — | annular complex = `F([P(L)])` | GLW Prop 1 states exactly this | sound |
| 5.3 quantum annular | BPW §§5–6 | `q = 1` gives §5.2 | BPW abstract; §6.3 Theorem B | sound; `Σ_q` locator (C01) |
| 5.4 HH of complexes | HochschildHomologyAndHKR §§1.1, 4.5 | over a field | sections exist; no complex coefficients upstream | sound |
| 5.5 AGW | `m = 1`, `σ = 1` | rank 2 vs `HH(𝔽₂[x]/x²)` | `HH_n = A₁` for all `n`; AGW `A_m` has rank `4m+1`, Tau Ceti `4m−2` | false (R03) |
| 5.5 shifts | AGW Thm 5.1 | `[n₋]{(m−1) + n₊ − 2n₋}` | identical | sound |
| 6.3 skein module | torus, classes (1,0),(0,1) | free on multisets | APS Thm 2.1: multicurves; Thm 8.1 via `φ` | false (R07) |
| 6.3 invariance | APS Thm 6.2 | Reidemeister in `F × I` | supported for orientable `F` | sound |
| 7.1 sphere move | Rozansky Thms 2.2–2.4 | conjugation + `γ` | same generators | sound |
| 7.1 Check | `T`, `Tσ₁²` | `lk` 0 vs 1 | unlink and Hopf link; both two cores in `S¹ × S²` | sound |
| 7.2 Check | `σ₁^(2k)` closure | `H⁰` = R at `q = 0, −2` | `ker`: `X⊗X` (−2), `1⊗X − X⊗1` (0) | sound |
| 7.2 projection | Tau Ceti `cubeState` | all-A face is a quotient | A = degree 0; differential adds B; Rozansky JW §§3–4 bound | sound |
| 7.3 invariance | `T`, `Tσ₁²`; reversed strand | invariant | shift `{2}`; shift `(−2, −4)`; Willis Thm 3.9 only up to shift | overclaim (R04) |
| 7.3 coefficients | Rozansky §5.2.3 | every ring | ℚ-vector spaces; §5.4 over a field | overclaim (R05) |
| Stabilization (Lean) | `m = 0, 1`; positive `Δ²` | `∃ K ∀ k ≥ K ∀ j` iso | `fullTwist = []`; positive crossings A = identity in degree 0 | true; `fullTwist` `sorry` (R01) |

- Source locators checked against the text: 38, in Grigsby–Licata–Wehrli, Auroux–Grigsby–Wehrli, Khovanov–Seidel, Asaeda–Przytycki–Sikora, Beliakova–Putyra–Wehrli, Queffelec–Rose–Sartori, Roberts, Rozansky (both papers), Willis and Grigsby–Ni (all arXiv).
- Library declarations opened at the pin: 15. These include `TauCeti.BraidWord.closure`, `closure_nil`, `writhe_closure`, `crossingSign_closure`, `PDCode.cubeState`, `PDCode.khovanovBracket`, `OrientedPDCode.khovanovComplex`, `OrientedPDCode.khovanovHomology`, `OrientedPDCode.seifertState`, `Khovanov.CircleTensor`, `zigzagAlgebra`, `finrank_zigzagAlgebra`, the `BraidWord` abbreviation and `centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`. All 43 `TauCeti.*` names in the README exist at the pin.
- Cross-roadmap citations resolved: about 45, all present. They span KhovanovHomology, Foams, TemperleyLieb, TemperleyLiebOperatorAlgebras, SpectralSequencesAndConvergence, HochschildHomologyAndHKR, ZigzagPreprojective, GeometricTopology, DiagrammaticCoherence, AlgebraicTopology and SchurWeyl on main, plus Gl2LinkHomologyFunctoriality, KhovanovArcAlgebras, the TemperleyLieb revision (§8.9) and SkeinLasagnaModules (§5.4) at their open heads.
- Dependency check: `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with only the 11 `sorry` warnings. I compared the elaborated signatures of all 14 declarations with the README: no binder is lost. Scratch probe: `fullTwist` with a real body elaborates, and `decide` checks it.
- Automatic checks: the pull-request numbers (N02), the `sorry` bodies (R01), the missing `import Mathlib` (N01), the `Nonempty` conclusions (N04) and the undeclared backticked name (C03) are all real.
- Downstream use: rank inequality `dim Kh^(h,q) ≤ Σ_k dim AKh^(h,q,k)`, 5 clauses: annular code → §1.2 `AnnularPDCode`; field → Mathlib `Field`; `Kh` → `TauCeti.OrientedPDCode.khovanovHomology`; `AKh` → §3.3 (Lean `sorry`, R01); spectral sequence → SpectralSequencesAndConvergence §§5.1, 5.3.
- Downstream use: `AKh^(0,m+w,m)(β̂) ≅ R`, 6 clauses: braid word → `TauCeti.BraidWord`; annular closure → §1.2 `braidClosure` (seam `sorry`, R01); `w` → `TauCeti.BraidWord.writhe_closure`; `AKh` → §3.3 (R01); unique oriented state → §1.3; `R` → Mathlib `ModuleCat.of`.
- Downstream use: stabilization of `H^i` of the closure of `βΔ^(2k)`, 5 clauses: braid word → `TauCeti.BraidWord`; full twist → Convention 6 (`fullTwist` `sorry`, definable, R01); planarity → §1.1 `isPlanar_closure`; bracket → `TauCeti.PDCode.khovanovBracket`; homology → Mathlib `HomologicalComplex.homology`. For invariance in `S¹ × S²`, the normalization clause → §7.2 (R04).

Overlap check: I read the scope of Gl2LinkHomologyFunctoriality, EquivariantKhovanovHomology, KhovanovArcAlgebras, SkeinLasagnaModules and TanglesLongKnotsAndSatellites (open), and of KhovanovHomology, Foams and DiagrammaticCoherence (main). The shared objects and their owners:
- Hochschild homology of complexes of bimodules, and homology of links in `S¹ × S²`: this roadmap (KhovanovArcAlgebras and SkeinLasagnaModules both defer to it).
- Labelled tangle diagrams, Reidemeister moves and Gaussian elimination: Gl2LinkHomologyFunctoriality (cited here).
- The cable braid actions of Grigsby–Licata–Wehrli: SkeinLasagnaModules (excluded here).

Source independence: 12 passages compared with 10 sources, none shared. The largest share is Grigsby–Licata–Wehrli, 7 of about 21 in-text locators. Contents compared with Grigsby–Licata–Wehrli §§1–9: independent.

Research link: Layers 3–5 formalize the annular theory of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Auroux–Grigsby–Wehrli (2015) and Beliakova–Putyra–Wehrli (2019), which Grigsby–Ni (2014) use to detect braids. Layer 7 is Rozansky's (2010) and Willis's (2021) homology of links in `#^r(S¹ × S²)`. This rests on the README's references and the sources I read.

## Not verifiable

- I read the arXiv versions only (Grigsby–Licata–Wehrli v1, Beliakova–Putyra–Wehrli v2), so I could not check whether the numbering in the published versions the README cites (Compos. Math. 2018, Invent. Math. 2019) agrees.
- Morton (1986), Przytycki (1999), Stošić (2007) and Willis (2017) were outside the sample and not opened.
- I did not check the affine refinement in §4.4 against the conventions of TemperleyLiebOperatorAlgebras §4.1 (see the questions for the author).

## Source issues

- **Misprint** in glw at Proposition 10 and the list before it, printed p. 23: the source says the Temperley–Lieb loop relation is `e² = −(a² − a⁻²) e`; it should be `−(a² + a⁻²)`, giving `−2` at `a = 1` as in Proposition 10(1); affects nothing.
- **Misprint** in glw at Proposition 10(3), printed p. 23: the source says distant `[KEᵢ]`, `[KEⱼ]` commute with product `−2[KEᵢ]`; it should say only that they commute; affects nothing.

## For the human reviewers

- none
