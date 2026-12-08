# Review of WeightedResolutionCharacteristicZero (pull request #4797 at 4918aad)

**Verdict:** accepted

**Summary.** Accepted. I recomputed the mathematics of every layer and found nothing false and no missing hypothesis. That covers the order and value sets, the derivative and coefficient ideals, the admissibility calculus, unique admissibility, the drop of the invariant (including the chain of inequalities in 5.1), the resolution steps, and every Check. The six theorems of `Suggested.lean` say what the README says at the same generality. All fifteen sampled locators hold. There are two small corrections, both about wording: a consumer roadmap named as if it existed, and `Γ_n` used where `n` may be infinite. There are no format notes and nothing is left for the human reviewers.

## C01 — WeightedBlowUpsPartII is named as an existing consumer, but no such roadmap exists

The third bullet of Downstream consumers (README line 1272) begins "WeightedBlowUpsPartII, the Part II on destackification that WeightedBlowUps places outside its own scope". The description's summary block, under "Why Tau Ceti wants it", says "WeightedBlowUpsPartII destackifies its output". A reader would look for that roadmap and find it nowhere: it is not on main, not among the open roadmap pull requests, not in the merge order and not on the board. The README's own Scope and ownership section (line 1323) correctly calls it "a proposed WeightedBlowUpsPartII". Write "A proposed WeightedBlowUpsPartII, …" at line 1272, and "a proposed WeightedBlowUpsPartII would destackify its output" in the description.

## C02 — `Γ_n` with `n = dim Y` is used where `Y` need not be quasi-compact, so `n` can be infinite

The Conventions (lines 77–78) say that `n = dim Y` is finite only when `Y` is quasi-compact. Yet 3.1 (line 669) writes `inv_I(p) ∈ Γ_{dim 𝒪_{Y,p}} ⊆ Γ_n` for an arbitrary smooth `k`-scheme. The route of 3.4 (line 764) takes a successor "in the well-ordered `Γ̄_n`". For `Y = ⊔_{m≥1} 𝔸^m_k`, `Γ_n` is undefined. Moreover, the union of all the `Γ_m` is not well-ordered, as the second Check of 0.2 shows with `(1) > (1, 1) > ⋯`. The route is sound if `n` is read locally. The smallest fix: drop "`⊆ Γ_n`" at line 669, and at line 764 write `Γ̄_m` with `m` the dimension of the affine neighbourhood already chosen there.

## Verified sound

| Statement | Instances tried | Source / README side | Computed / Lean side | Result |
|---|---|---|---|---|
| 0.1 invariant order | `(1,2,1)` vs `(1,2)`; `()`; `(2,3)` vs `(2)` | ATW §5.1 chain; prefix larger | `decide`: `[1,2,1] < [1,2]`, `[2,3] < [2]`, `[1,2] < []` true; Mathlib List order reverses | holds |
| 0.2 `Γ_n`, `isWF_valueSet` | `(5,15/2)`, `(2,1)`, `(1,1/2)`, `(4,4,4)` | ATW §5.1 recursion `Γ_n = Γ_1 ⊔ ⋃{a}×Γ_{n−1}/(a−1)!` | `4!·15/2 = 180`; Lean membership proved for `(5,15/2)`, `(2,1)`; `0!·1/2 ∉ ℤ`; `b = (4,24,24!)` | holds |
| 1.1 parameters at any point | generic point of `V(x)` in `𝔸²` | Stacks 06A6: conormal sequence split for formally smooth `C` | `r = 1`, `trdeg κ(p) = 1`, rank of `Ω` = 2 = 1+1; `𝒪̂ = k(y)[[x]]` | holds |
| 1.2 derivative ideals | `(x³)` over ℚ and 𝔽₃; `xy+y³` on `V(x)`; `(xy)` | Kollár Lemma 74 (1)–(5); Quek after Def 5.6 | `D = (x²)`, `D² = (x)`; 𝔽₃: `(x³)`; `D_H = (y²) ⊆ (y)`; `D((xy)) = (x,y)` | holds |
| 1.4 `G(I,a)`, `C(I,a)` | cusp; `(x⁴,y³)`; `x⁵+x³y³+y⁸`, `y⁷` | ATW Def 4.1.1; Kollár Prop 99, Aside 99.10; Quek Lemma 5.4 | cusp `C = (y²,x²y,x³)`; `x⁷y ∈ C`, not in RoS's ideal; `C\|_H = (y^180)`, `(y^168)` | holds |
| 1.6 formal decomposition | cusp, `x₁ = y` | ATW Prop 4.4.1, Cor 4.4.2; Quek Prop 5.7 | `Ĝ₂ = (y²)+y(x²)+(x³)`; `C̃₁² = (x⁴) ⊆ (x³) = C̃₂` | holds |
| 2.1 monomial test | `(x^{1/2})`; `(x⁵,y^{15/2})` vs `y⁷` | ATW Remark 5.2.3; Quek Lemmas 3.9, 4.12 | `b/(1/2) ≥ 1 ⇒ b ≥ 1`, so `I_J = (x)`; `7/(15/2) = 14/15 < 1` | holds |
| 2.2 admissibility calculus | `(x²,y³)` vs `(x²)`; `(x₁)` vs `C((x₁x₂),2)` | ATW Lemmas 5.2.6–5.2.10; Quek Lemma 6.7 | `J^{1/2}` passes `(x)`; `J^{2/3}`: `3/4 < 1`; `x₂²`: `0 < 1` | holds |
| 2.4 derivatives under blow-up | cusp `x`-chart; `H = V(y)`, `c′ = 2` | Quek Lemmas 4.7, 4.9, 4.10, 7.4; ATW Lemma 3.4.1 | `u³(y′,u) ⊆ E³`; `(x³) → (v⁶)`, exponent `6/2 = 3` | holds |
| 3.2 independence, smooth invariance | cusp with `y+x²` and `y+x` | ATW Thm 5.1.3 (1), (3); Quek Lemmas 6.1, 6.3(iii) | `C\|_{y=−x²} = (x³)`, `b₂ = 3`; `y+x` gives `(x²)`, wrong `(2,2)` | holds |
| 4.1 maximal centre | cusp; punctured plane | ATW Thm 6.1.1, Def 6.1.2; Quek Thm 6.9, Lemma 6.12 | `J = (y²,x³)`; `g⁻¹J = 0`, `J(I𝒪)` has max `(1)` | holds |
| 4.1 Check, char 2 | `x²+y²z` over perfect `k`, char 2 | Temkin Example 6.4.17 | centres exist pointwise along `V(x,y)`, do not glue | holds |
| 5.1 the invariant drops | cusp; `x⁵+x³y³+y^k`, `k = 7, 8, 9`; `x²−y₁y₂y₃` | ATW Thm 6.2.1, §7; Quek Thm 7.2 | `max (1) < (2,3)`; `(3,2k−15) < (5,15/2)`; `(2,2,2) < (2,3,3,3)`; displayed chain rechecked step by step | holds |
| 5.2 principalization step | cylinder over the cusp | ATW Thm 6.3.1 (1)(a),(b) | `P₁` of `(y²−x³)𝒪_{𝔸³}` = `P₁(cusp) × 𝔸¹` | holds |
| 6.1 one step, DM pairs | cusp; `V(x²)` | ATW Def 1.2.1, Thm 1.2.2, 1.2.5 | `X₁` smooth, max `(1)`; `F₁` identity, `X₁ = ∅`; source misprint `×_Y Y₁` noted | holds |
| 6.2 weighted resolution | node; plane ∪ cuspidal curve; `V(x²)` | ATW Cor 1.2.3 | node: two disjoint lines; `(1) > (1,2,3)` stops singular; `V(x²)` stops | holds |
| 6.3 re-embedding | cusp in `x₀ = 0` of `𝔸³` | ATW §8.1; Quek Lemma 1.3, §7.5 | `inv = (1,2,3)`, weights `(6,3,2)`, `gcd(3,2) = 1` | holds |
| 6.5 stabilisers | weights `(1,2)`, `(3,2)`; `[𝔸²/S₃]` | ATW §8.2, Remark 1.2.4 | `μ₃` weights `(−1,2) ~ 1/3(1,1)`; `μ₂` by `−1`: `A₁` | holds |
| `exists_maximal_admissible_centre` | `(x₁³x₂³)`; `(x²)` with `(x²,y^1000)`; empty family | ATW Thm 5.3.1; Quek Thm 6.5 | `(5,15/2) < (6,6)`; `(2,1000) < (2)`; empty family: ideal at 1 is `⊥` | holds |
| `exists_maximal_admissible_centre_nhds` | cusp at origin, points of the curve, unit stalks | ATW Thm 5.3.1(4), 1.2.5(1) | curve points: max `(1) < (2,3)`, `x,y` not both zero; unit stalk: no presentation | holds |
| `exists_admissible_le_stalkMap_iff` | `I = ⊥`, `I = ⊤`, `𝔸²→𝔸¹` with `(x²)` | ATW Thm 5.1.3(3) | `⊥`: both sides true (empty family); `⊤`: both false; `(2) = (2)` | holds |
| `isClosed_setOf_exists_admissible_le` | cusp, `α = (2,−1)`, `(−1/2)`, `(0)` | ATW Thm 5.1.3(2); Quek Lemma 6.3(ii) | sets: `{0}`, `V(I)`, `V(I)`; zero-stalk components open and closed | holds |
| `finite_setOf_maximal_admissible_inv` | cusp; `⊔_n 𝔸¹` with `(xⁿ)` | ATW Thm 5.1.3(2) | values `{(2,3),(1)}`; without compactness infinitely many `(n)` | holds; hypothesis needed |
| C01 consumer | WeightedBlowUpsPartII | Scope line 1323: "proposed" | absent from main, open pull requests, board and merge order | slip |
| C02 `Γ_n` | `⊔_m 𝔸^m_k` | 0.2 Check: union of `Γ_m` not well-ordered | `dim Y = ∞`; `Γ_∞` undefined | slip |

- Downstream use: weighted embedded resolution (6.2; ATW Cor 1.2.3; the description's headline), 11 clauses: DM stack smooth of finite type → SchemeAndStackFoundations §§1.19, 1.20; closed substack and ideal → StackPointsAndResidualGerbes §0.4; nowhere dense → §1.20 `Stacks.points`; generically reduced, constant codimension → 6.2; `inv`, `J` → 4.2; reduction → WeightedBlowUps §6.5; blow-up → WeightedBlowUps §§4.7, 6.5; strict transform → gap wbu-stack-strict-transform; proper → WeightedBlowUps §4.7; birational → gap ssf-birational-stack-morphisms; smooth-morphism functoriality → 5.2 with SchemeAndStackFoundations §1.18.
- Downstream use: the invariant drops (5.1 global form; ATW Thm 6.2.1; the drop argument reused by the logarithmic consumer), 8 clauses: coherent nowhere-zero ideal → StackPointsAndResidualGerbes §0.4 and the Conventions; `max inv` → 4.2; `J(I)` → 4.2; `J̄`, weights → WeightedBlowUps §6.5; `Bl_{J̄^{1/c}}` → WeightedBlowUps §6.5; `E_c` Cartier → WeightedBlowUps §4.7; `E^{−m}I𝒪` → 2.3; smoothness and finite type of `𝒴′_c` → WeightedBlowUps §§6.2, 4.7.
- Downstream use: unique admissibility in the local ring (`exists_maximal_admissible_centre`), 6 clauses: smooth `k`-scheme → Mathlib `AlgebraicGeometry.Smooth`; stalk → Mathlib presheaf stalk; presentation → `CentrePresentation` (Mathlib `IsLocalRing.CotangentSpace`); monomial ideal → `CentrePresentation.ideal`; order → `Invariant`; value set → `valueSet`.
- Source locators checked against the text: 88 (ATW 2024: 40; Quek 2022: 35; Kollár 2007: 7; Temkin 2023: 2; ATW 2020: 2; Włodarczyk 2005: 1; Stacks 06A6: 1). All are correct; the README already flags ATW's two misprints itself.
- Library declarations opened at the pins: 11 in Tau Ceti (`AlgebraicGeometry/Morphisms/Smooth/Regular.lean`, `.../EtaleCoordinates.lean`, `RingTheory/LocalRing/CoefficientField.lean`, `RingTheory/LocalRing/Coordinates.lean`, `RingTheory/RegularLocalRing/Basic.lean`, `.../Quotient.lean`, `RingTheory/AdicCompletion/Flat.lean`, `RingTheory/Smooth/Field.lean`, `RingTheory/MvPowerSeries/Evaluation.lean`). There were 7 in Mathlib: `IsRegularLocalRing`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`, `upperSemicontinuous_iff_isClosed_preimage`, `MvPowerSeries.pderiv`, `CategoryTheory.Pseudofunctor.IsStack`, `Scheme.IdealSheafData`, `AlgebraicGeometry.Smooth`. Each says what the README attributes to it. Neither pin has Zariski–Riemann spaces or algebraic stacks (searched).
- Cross-roadmap citations resolved: 36. WeightedBlowUps was read at its open head (§§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5). These were read on main: ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and its worked examples; SchemeAndStackFoundations §§1.3–1.8, 1.19–1.23 with the named members; StackPointsAndResidualGerbes §§0.1–0.5, 1.3; VirtualFundamentalClass §0.2. The resolver's one lead, `Stacks.points.atlasOpenSurjective`, is SchemeAndStackFoundations §1.20's `.atlasOpenSurjective`.
- Declared gaps: wbu-stack-strict-transform, ssf-birational-stack-morphisms and ssf-dm-local-structure. Each has the same slug in the plan and in the README contracts, each is precise, and none is already provided: WeightedBlowUps §4.4 has strict transforms over schemes only; no roadmap defines birational morphisms of stacks; SchemeAndStackFoundations §1.23's `tame_local_structure` does not name the stabiliser.
- Automatic checks: every check passed. Dependency check output: `depcheck: 47 roadmaps, 176 edges, 0 problem(s)`. There is no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. A scratch copy with `#check @` of all 12 declarations matched the README at the same generality. `isWF_valueSet` uses the roadmap's own order instance. The `valueSet` memberships elaborated. `simp` closes none of the theorems, so there is no padding.

Overlap check: I read WeightedBlowUps, VirtualFundamentalClassPartII, ResolutionOfSingularitiesCharacteristicZero and StackPointsAndResidualGerbes.
- Centres, reduced centres, admissibility as a definition and weighted blow-ups are owned by WeightedBlowUps and cited (§§5.1, 6.5, 4.7). WeightedBlowUps' scope excludes the invariant, maximal contact, coefficient ideals and the resolution theorem.
- Derivative ideals, stalk order, the tangent ideal and the homogenisation gluing are owned by ResolutionOfSingularitiesCharacteristicZero and cited (§§1.2, 2.15, 4.1). Its `C(I,d)` is a different ideal, and 1.4 distinguishes the two explicitly.
- Closed substacks and their ideals are owned by StackPointsAndResidualGerbes and cited (§0.4).
- Nothing is shared with VirtualFundamentalClassPartII.
- The open roadmap pull requests and board packages were searched by object; no second owner was found.

Source independence: 16 passages compared with 6 sources (ATW 2024, Quek 2022, Kollár 2007, Temkin 2023, Stacks 06A6, Włodarczyk 2005); no wording is shared beyond forced formulas and short standard phrases. The largest share is abramovich-temkin-wlodarczyk2024, with 55 of about 122 source citations. Contents compared with abramovich-temkin-wlodarczyk2024: independent. Layers 1–6 draw on its §§1.2 and 4–8 but merge, split and add material (1.1, 1.2, 2.3, 2.4, 3.3, 3.5, 6.5). The order follows the `*Needs:*` chain 1.4 → 2.2 → 3.4 → 4.1 → 5.1 → 6.1.

Research link: The headline targets are the main theorems of Abramovich–Temkin–Włodarczyk 2024 (Theorems 1.2.2, 5.3.1, 6.2.1, 8.1.1), found independently by McQuillan 2020. They are also Quek 2022's Theorem 6.5 for the trivial logarithmic structure, which logarithmic weighted resolution (Quek 2022; Abramovich–Quek 2024) builds on. This rests on the README's Summary and Downstream consumers and on abramovich-temkin-wlodarczyk2024.

## Not verifiable

- none. Every sampled locator was read in the cached text. Włodarczyk 2023 (uncertified) is cited only by title, with no locator, in the scope section.

Automatic checks set aside as false positives: the citation resolver reported `Stacks.points.atlasOpenSurjective` as found nowhere. It is a proposed name in SchemeAndStackFoundations §1.20, where the prose writes it as `.atlasOpenSurjective` under `Stacks.points`.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), p. 1559: the source writes the pulled-back step as a base change over the blown-up stack `Y₁`; it should be the base change along `Y′ → Y`; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), p. 1574, and Theorem 1.2.5 (3), p. 1560: the source normalises with `b_j!`; it should be `(b_j − 1)!`, as its own recursion after Definition 5.1.1 and §7.1 use; affects a stated result (as printed, `a₁ ≤ a₂` fails for `x⁵ + x³y³ + y⁸`).
- **Gap** in quek2022 at Remark 3.5, p. 324: the source lets each `x_i` absorb multiples of the parameters of equal exponent in both directions at once; it should require the new family to stay a system of ordinary parameters (the substitution invertible); affects nothing.

## For the human reviewers

- none
