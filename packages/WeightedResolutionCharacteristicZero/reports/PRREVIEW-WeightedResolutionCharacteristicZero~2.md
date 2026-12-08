# Review of WeightedResolutionCharacteristicZero (pull request #4797 at 4918aad)

**Verdict:** accepted

**Summary.** Accepted. The head is the one the previous review read, so its two small corrections stand unrepaired and are repeated here; neither blocks. An independent recomputation of every layer (the order and value sets, derivative and coefficient ideals, the admissibility calculus, unique admissibility, the drop of the invariant, the resolution steps, every Check) found no false statement and no missing hypothesis, and the six theorems of `Suggested.lean` say what the README says. There are three small corrections, all wording, no format notes, and nothing for the human reviewers to decide.

## C01 — WeightedBlowUpsPartII is named as an existing consumer, but no such roadmap exists

The third bullet of Downstream consumers (README line 1272) begins "WeightedBlowUpsPartII, the Part II on destackification that WeightedBlowUps places outside its own scope", and the description's summary block says "WeightedBlowUpsPartII destackifies its output". A reader who looks for that roadmap finds nothing: it is not on main, not among the open roadmap pull requests, not in the merge order, not a package on the board, and the WeightedBlowUps README at its open head does not contain the name. The Scope and ownership section (line 1323) already says "a proposed WeightedBlowUpsPartII". Write "A proposed WeightedBlowUpsPartII, …" at line 1272 and "a proposed WeightedBlowUpsPartII would destackify its output" in the description.

## C02 — `Γ_n` with `n = dim Y` is used in the local theory, where `Y` need not be quasi-compact and `n` can be infinite

The Conventions (lines 77–78) make `n = dim Y` finite only for quasi-compact `Y`, while Layer 3 is stated on every smooth `k`-scheme. Yet 3.1 (line 669) writes `inv_I(p) ∈ Γ_{dim 𝒪_{Y,p}} ⊆ Γ_n`, and the route of 3.4 (line 764) takes the successor of `inv_I(p)` "in the well-ordered `Γ̄_n`". For `Y = ⊔_{m≥1} 𝔸^m_k` there is no `Γ_n`, and the union of all `Γ_m` is not well-ordered (0.2, second Check: `(1) > (1, 1) > ⋯`). The route is sound once read locally. Drop "`⊆ Γ_n`" at line 669, and at line 764 write `Γ̄_m` with `m` the dimension of the affine neighbourhood chosen in that sentence.

## C03 — The second clause of the exchange item of 2.2 does not say whether one parameter or all are replaced

In 2.2 (lines 550–551), "replacing `x_i` by `x_i + Σ_{j ≠ i, a_j ≤ a_i} λ_{ij}x_j` does not change `J`" is true for one index `i` at a time (the new family is again part of a regular system of parameters, and the new `x_i` has the same monomial value). Read as a simultaneous replacement of all `x_i`, it fails when two exponents are equal: for `a₁ = a₂`, `x₁ ↦ x₁ − x₂` and `x₂ ↦ x₂ − x₁` give a linearly dependent pair, which presents no centre. Quek, Remark 3.5, which the item cites, makes the simultaneous substitution triangular (`x_i` absorbs only `x_j` with `j < i`). Write "replacing one `x_i` by …", or restrict the simultaneous form to `j < i`.

## Verified sound

| Statement | Instances tried | Source / README side | Computed / Lean side | Result |
|---|---|---|---|---|
| 0.1 invariant order | `(2,3)` vs `(2)`; `(0)` vs `(1,1)`; `(5,15/2)` vs `(6,6)` | ATW §5.1 chain after Remark 5.1.2; prefix larger | `decide`: `[2,3] < [2]`, `[0] < [1,1]`, `[5,15/2] < [6,6]`, `[1,2,1] < [1,2]` all true | holds |
| 0.2 `Γ_n`, `isWF_valueSet` | `(5,15/2)`, `(1,1/2)`, `(4,4,4)`, `n = 0, 1` | ATW recursion `Γ_n = Γ₁ ⊔ ⋃{a}×Γ_{n−1}/(a−1)!` | Lean proofs: `[5,15/2] ∈ valueSet 2` (`4!·15/2 = 180`), `[1,1/2] ∉ valueSet 2`; `b = (4, 24, 24!)`; `valueSet 1` has `t = []` only | holds |
| 1.4 `G(I,a)`, `C(I,a)` | cusp; `(x⁴,y³)`, `a = 3`; `x⁵+x³y³+y^k`; `(x²)`, `a = 1` | ATW Def 4.1.1; Kollár Def 98, Prop 99 (3)–(8), Aside 99.10; Quek Lemma 5.4, Cor 5.5 | `G₂ = (y²,x²y,x³)`; `x⁷y` weight 6, not in `(x⁸,x⁹,x¹²,x¹⁰y,…)`; ratios `8/5, 7/4, 2, 3/2, 2` give `y^180`; `k=7`: `y^168`; `D(G₂)=(x³)≠(x²)` | holds |
| 1.5 homogeneity | cusp, `y ↦ y+x²` and `y ↦ y+x`; generic point of `V(x)` | ATW Thm 4.3.1; Kollár Thm 92, Prop 94, (4′); Włodarczyk 2005 arXiv Lemma 2.9.5 | `x²·D(G₂) = (x²y,x⁴) ⊆ G₂`; `y²+2xy+x²` has `x²` term, not in `G₂`; `1+y` unit at `p` | holds |
| 1.6 formal decomposition | cusp, `x₁ = y`, `j = 1, 2` | ATW Prop 4.4.1, Cor 4.4.2; Quek Prop 5.7 | `C₁ = (x²)`, `C₂ = (x³)`; `Ĝ₂ = (y²)+y(x²)+(x³)`; `C̃₁² = (x⁴) ⊆ (x³)` | holds |
| 2.1 monomial test, `CentrePresentation.ideal` | `(x^{1/2})`; `q ≤ 0`; empty family | ATW Remark 5.2.3 | `b ≥ 1/2 ⇒ b ≥ 1`: `(x)`; Lean proofs: `c.ideal q = ⊤` for `q ≤ 0`, `c.ideal 1 = ⊥` for length 0 | holds |
| 2.2 calculus | `(x²,y³)` and `(x)`; `(x₁)` vs `C((x₁x₂),2)`; `m ≤ a₁` | ATW Lemmas 5.2.6–5.2.10 and the example after 5.2.9 | `(a₁−i)/a₁ ≥ (m−i)/m ⇔ m ≤ a₁`; `J^{2/3}`: `3/4 < 1`; `x₂²`: `0 < 1` | holds |
| 2.4 derivatives under blow-up | cusp `x`-chart, `j = 1`; `H = V(y)`, `c′ = 2` | Quek Lemma 4.6 (ii), 7.4; ATW Lemma 3.4.1 | `(u³y′,u⁴) = u³(y′,u) ⊆ E³`; `C·𝒪 = u⁶(y′²,uy′,1)`; `(x³) ↦ (v⁶)`, exponent `6/2 = 3` | holds |
| 3.1 invariant | cusp; `(x²,y²)`; Whitney umbrella; `x²−y₁y₂y₃`; `(x₁³x₂³)` | ATW Def 5.1.1; Temkin §6.4.18 (`(d_j−1)!`), Example 6.4.17 | `(2,3)`; `(2,2)`; `I[2]=(y²z,y⁴)`, `I[3]=(z⁶)`, `6/2! = 3`: `(2,3,3)`; `720/(1!2!5!) = 3`; `720/5! = 6` | holds |
| 3.3 semicontinuity, `isClosed_setOf_exists_admissible_le` | cusp with `α = (2,−1)`, `(−1/2)`, `(0)`, `(1/2)`; `I_p = 0`, `I_p = 𝒪` | ATW Thm 5.1.3 (2); Quek Lemma 6.3 (ii) | sets `{0}`, `𝔸²`, `𝔸²`, curve; Lean set: `{0}`, curve, curve, curve; unit stalk admits no `c`, zero stalk the empty one | holds |
| 3.4 `exists_maximal_admissible_centre` | `(x²)` with `(x²,y^1000)`, `(y^{1/2},x²)`; `(x₁³x₂³)`; cusp `(y²,x²)` | ATW Thm 5.3.1 (1)–(3), Remark 5.3.2 (2); Quek Thm 6.5 | `(2,1000) < (2)`, `(1/2,2) < (2)`, `(5,15/2) < (6,6)`, `(2,2) < (2,3)`; `I ≠ ⊥` excludes the empty `c` | holds |
| 3.4 `exists_maximal_admissible_centre_nhds` | cusp at origin; points of `U` with unit stalk; other curve points | ATW Thm 5.3.1 (4), 1.2.5 (1) | unit stalk: both sides of the iff false or vacuous; curve points `(1) < (2,3)` and `x, y` not both zero | holds |
| 3.2 `exists_admissible_le_stalkMap_iff` | `I = ⊥`, `I = ⊤`, `𝔸²→𝔸¹` with `(x²)` | ATW Thm 5.1.3 (3) | `⊥`: both sides true by the empty `c` (invariant `()`); `⊤`: both false; `(2) = (2)` | holds |
| 3.3 `finite_setOf_maximal_admissible_inv` | cusp; `⊔_n 𝔸¹` with `(xⁿ)` | ATW Thm 5.1.3 (2) | values `{(2,3),(1)}`; without `CompactSpace` infinitely many `(n)` | holds, hypothesis needed |
| 3.5 powers, coefficient ideals, smooth points | `(x³)` with `m = 2, 3`; `(x)`, `m = 2`; `V(x) ∪ {pt}` | ATW Cor 5.3.3, end of §6.3; Quek Cor 6.8 (`1 ≤ m ≤ a₁`) | `C(I,3) = (x⁶)`, `C(I,2) = (x³)`; `C((x),2) = 𝒪`; `(1,1) < (1)`; both inequalities for general `m ≤ ord` rederived from 2.2 | holds |
| 4.1 maximal centre | cusp; punctured plane; char 2 umbrella | ATW Thm 6.1.1, Def 6.1.2; Temkin Example 6.4.17 | `J = (y²,x³)`; `g⁻¹J = 0`, max inv `(1)`; source: local centres exist along `V(x,y)`, do not glue | holds |
| 5.1 the invariant drops | cusp; `x⁵+x³y³+y^k`, `k = 7, 8, 9`; `x²−y₁y₂y₃`; total transform | ATW Thm 6.2.1, §§7.1–7.2, §1.8; Quek Thm 7.2, Lemma 7.4, Cor 7.5 | `(1) < (2,3)`; `v¹⁵(x′⁵+x′³+v^{2k−15})`, `(3,3) < (5,15/2)`; `u⁶(x′²−y′₁y′₂)`, `(2,2,2) < (2,3,3,3)`; order 7; chain rechecked line by line | holds |
| 5.3 principalization | cusp; `(x^a)`; `x²yz + yz⁴` | ATW Thm 6.3.1 (2), §8.3 | `I[2] = (y,z)^{24}`, `24/3! = 4`: `(4,4,4)`; `z`-chart `z⁴y₃(x₃²+z)`; `y`-chart `y⁴z₂(x₂²+yz₂³)`, order 3 on `x₂=z₂=0` | holds |
| 6.1 one step | cusp; `V(x²)`; component inside `X` | ATW Def 1.2.1, Thm 1.2.2, proof in §6.3 (`I₁ ⊆ I_{X₁}`) | `X₁` smooth, max `(1)`; `X₁ = ∅`; base change misprint `×_Y Y₁` read at the locator | holds |
| 6.2 weighted resolution | node; plane ∪ cuspidal curve; `V(x²)` | ATW Cor 1.2.3, note after proof in §6.3 | `(2,2)`, two disjoint lines; `(1) > (1,2,3)`, `F` empty; `(2)` on all of `X`, `F` empty | holds |
| 6.3 re-embedding | cusp in `x₀ = 0` of `𝔸³` | ATW §8.1; Quek Lemma 1.3 | `(1,2,3)`, weights `ℓ(1,1/2,1/3) = (6,3,2)`, `gcd(ℓ_H,w) = gcd(w) = 1` | holds |
| 6.4 non-embedded resolution | `Spec k ⊔ 𝔸¹`; cusps in `𝔸² ⊔ 𝔸³`; pure `U ⊂ 𝔸^N` | ATW Thm 8.1.1, Remark 8.1.2; Kollár Prop 37, Lemmas 39, 41 | local codimension `N − d` constant for equidimensional `U`; `(2,3) > (1) > (1,2,3)` stops with `C₂` singular | holds |
| 6.5 stabilisers | weights `(1,2)`, `(3,2)`; `[𝔸²/S₃]` | ATW §8.2, Remark 1.2.4; supplier `keel_mori` (lfp, finite inertia) | `μ₃` on `(u,y′)` by `(−1,2) ≡ (2,2)`: `1/3(1,1)`; `μ₂` by `(−1,−1)`: `A₁` | holds |
| C01 | WeightedBlowUpsPartII | Scope line 1323: "proposed" | 0 hits in merge order, main, open heads, board packages, WeightedBlowUps README | slip |
| C02 | `⊔_m 𝔸^m_k` | 0.2 Check: union of `Γ_m` not well-ordered | `dim Y = ∞` | slip |
| C03 | `a₁ = a₂`, `x₁ ↦ x₁−x₂`, `x₂ ↦ x₂−x₁` | Quek Remark 3.5: triangular, `j < i` | new pair linearly dependent in `𝔪/𝔪²` | ambiguous |

- Downstream use: weighted embedded resolution (6.2; ATW Cor 1.2.3; the description's headline), 11 clauses: DM stack smooth of finite type → SchemeAndStackFoundations §§1.19, 1.20; closed substack and its ideal → StackPointsAndResidualGerbes §0.4; nowhere dense → §1.20 `Stacks.points`; generically reduced, constant codimension → 6.2; `inv`, `J(I)` → 4.2; reduced centre → WeightedBlowUps §6.5; blow-up → WeightedBlowUps §§4.7, 6.5; strict transform → gap wbu-stack-strict-transform; proper → WeightedBlowUps §4.7; birational → gap ssf-birational-stack-morphisms; smooth functoriality → 6.1 with 5.2.
- Downstream use: the invariant drops (5.1, global form; ATW Thm 6.2.1), 8 clauses: coherent nowhere-zero ideal → StackPointsAndResidualGerbes §0.4; `max inv` → 4.2; `J(I)` → 4.2; `J̄`, weights → WeightedBlowUps §6.5; `Bl_{J̄^{1/c}}` → WeightedBlowUps §6.5; `E_c` Cartier → WeightedBlowUps §4.7; `E^{−m}I𝒪` → 2.3; smoothness and finite type of the blow-up → WeightedBlowUps §§6.2, 4.7.
- Downstream use: unique admissibility in the local ring (`exists_maximal_admissible_centre`, in `Suggested.lean`), 6 clauses: smooth `k`-scheme → Mathlib `AlgebraicGeometry.Smooth`; stalk → Mathlib presheaf stalk; presentation → `CentrePresentation`; monomial ideal → `CentrePresentation.ideal`; order → `Invariant`; value set → `valueSet`. Scratch probes against the file elaborated with no extra hypothesis.
- Previous review: no findings to repair. The folder is unchanged since the head it read (0 changed lines), so its C01 and C02 are unrepaired and repeated; its source issue on Quek, Remark 3.5, is not repeated (the remark's substitution is triangular, hence invertible).
- Source locators checked against the text: 61 (ATW 2024: 31; Quek 2022: 17; Kollár 2007: 9; Temkin 2023: 2; ATW 2020 arXiv v1: 2). All hold; the README already flags ATW's two misprints.
- Library declarations opened at the pins: 11 in Tau Ceti (`AlgebraicGeometry/Morphisms/Smooth/Regular.lean`, `…/EtaleCoordinates.lean`, `RingTheory/LocalRing/CoefficientField.lean`, `RingTheory/LocalRing/Coordinates.lean`, `RingTheory/RegularLocalRing/Basic.lean`, `…/Quotient.lean`, `RingTheory/AdicCompletion/Flat.lean`, `RingTheory/Smooth/Field.lean`, `RingTheory/MvPowerSeries/Evaluation.lean`), each in the namespace and with the hypotheses the README states; 5 in Mathlib (`Ideal.iInf_pow_eq_bot_of_isLocalRing`, `upperSemicontinuous_iff_isClosed_preimage`, `MvPowerSeries.pderiv`, `Scheme.IdealSheafData`, `Scheme.Hom.stalkMap`). Neither pin has algebraic stacks or Zariski–Riemann spaces.
- Cross-roadmap citations resolved: WeightedBlowUps at its open head (§§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5 all present; §§1.5, 4.4, 4.7, 6.2, 6.3, 6.5 read in full); on main ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and worked examples, SchemeAndStackFoundations §§1.3–1.8, 1.18–1.23 with the 14 named members (§1.23 read), StackPointsAndResidualGerbes §§0.1–0.5, 1.3, VirtualFundamentalClass §0.2 (read).
- Declared gaps: the three slugs agree between the plan and the README contracts; each is precise and none is provided today (WeightedBlowUps §4.4 has strict transforms over schemes only; SchemeAndStackFoundations has no birational or generically representable morphisms of stacks; its `tame_local_structure` does not identify the group with the stabiliser).
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. `#check @` of the six theorems shows every binder (`CharZero k`, `Smooth f`, `CompactSpace Y`) present, at the README's generality. None of the six theorems closes with `simp`, `rfl`, `infer_instance` or `aesop`: no padding.

Overlap check: read WeightedBlowUps, VirtualFundamentalClassPartII, ResolutionOfSingularitiesCharacteristicZero, StackPointsAndResidualGerbes; centres, reduced centres, admissibility as a definition and weighted blow-ups are owned by WeightedBlowUps and cited (§§5.1, 6.5, 4.7), which does not name this roadmap's objects; derivative ideals, stalk order and the tangent ideal are owned by ResolutionOfSingularitiesCharacteristicZero and cited (§§1.2, 2.15, 4.1), its coefficient ideal being a different ideal that 1.4 compares; closed substacks and their ideals are owned by StackPointsAndResidualGerbes (§0.4); nothing shared with VirtualFundamentalClassPartII.

Source independence: 20 passages compared with 4 sources (ATW 2024, Quek 2022, Kollár 2007, Temkin 2023), none shared beyond forced formulas and short standard phrases; largest share abramovich-temkin-wlodarczyk2024, about 54 of about 110 locators; contents compared with abramovich-temkin-wlodarczyk2024: independent (Layer 0 and 1.1–1.2 have no counterpart section, Layer 2 gathers its §5.2 with Quek's §4 and stands before the invariant, Layer 3 merges its §§5.1 and 5.3, Layers 4–5 split its §6, Layer 6 joins its §§1.2 and 8; the order is forced by the `*Needs:*` chain 1.4 → 2.2 → 3.4 → 4.1 → 5.1 → 6.1).

Research link: The headline targets are Theorems 1.2.2, 5.3.1, 6.2.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk 2024, found independently by McQuillan 2020, and the trivial-logarithmic case of Quek 2022, Theorem 6.5, on which logarithmic weighted resolution (Quek 2022; Abramovich–Quek 2024) builds; README Summary and Downstream consumers, and abramovich-temkin-wlodarczyk2024.

## Not verifiable

- none of the sample. Włodarczyk 2023 (uncertified) is cited by title only, in the scope section, with no locator.
- The cited Tau Ceti declarations were read in their source files at the pin; they were not elaborated with `#check`, their object files not being built.

Automatic checks set aside as false positives: the citation resolver reported `Stacks.points.atlasOpenSurjective` as found nowhere; it is the proposed member `.atlasOpenSurjective` of `Stacks.points` in SchemeAndStackFoundations §1.20.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), p. 1559: the source writes the pulled-back step as a fibre product over `Y` with the blown-up stack `Y₁`; it should be the base change along `Y′ → Y`; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), p. 1574, and Theorem 1.2.5 (3), p. 1560: the source normalises with `b_j!`; it should be `(b_j − 1)!`, as its own recursion after Remark 5.1.2 and its §7.1 use; affects a stated result (as printed, `a₁ ≤ a₂` fails for `x⁵ + x³y³ + y⁸`).

## For the human reviewers

- none
