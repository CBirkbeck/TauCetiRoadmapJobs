# Review of GeometricKLRAlgebras (pull request #7184 at 0c73017)
**Verdict:** needs changes

**Summary.** Changes are needed. The six findings and five small corrections of the previous review are all repaired at this head, and the repaired passages check out. Three false sentences remain, none of them in a passage the last round changed: the mixedness statement of §8.3 asks for a generator that cannot exist (the README's own nilHecke example refutes it), the smooth pullback of §0.3 is given the wrong degree for the homological grading of §0.1, and the first Check of §4.5 gives the non-equivariant quotient of `NH₂` twice its dimension and the wrong degree-zero part. There are also five small corrections and one format note. Nothing is left for a human to decide.

## R01 (P2) — The generator of §8.3 cannot contain every indecomposable summand of every `W^ϑ e_𝐢`

§8.3 (line 1062) asks for a graded projective generator with no negative-degree endomorphisms and "chosen to contain every indecomposable summand of every `W^ϑ e_𝐢`". Take `ϑ = 0`, one vertex and `ν = 2α`, which lies in the setting of Layer 8: then `W^ϑ(ν) = R(2α) = NH₂` (§8.2 for `ϑ = 0`), and the Check of §5.2 gives `R(2α)e(1,1) ≅ P⟨1⟩ ⊕ P⟨−1⟩`. A generator containing both summands has the endomorphism `P⟨1⟩ → P⟨−1⟩` of degree `−2` (the Check of §4.5 computes the same thing for `P⟨2⟩ ⊕ P⟨−2⟩`, in degree `−4`). So the statement is false as written; read up to shift it is true of every generator and says nothing.

Webster's Cor. 4.7 carries the qualifier that the README drops (WebsterWKLR line 1262): the generator can be chosen to contain a graded projective `P` that is a summand of some `W^ϑ e_𝐢` of which no other shift is a summand. The smallest fix is to restore it: "chosen to contain every indecomposable summand `P` of a `W^ϑ e_𝐢` such that no other grading shift of `P` is a summand of that `W^ϑ e_𝐢`". With the route §8.3 already gives, the generator is the sum of the projectives of the unshifted simple perverse sheaves.

## R02 (P2) — With the homological grading of §0.1, smooth pullback raises the degree by `2d`; §0.3 lowers it

§0.3 (line 198) defines, for `f` smooth of relative dimension `d`, `f^* : H^G_j(Y) → H^G_(j−2d)(X)`. §0.1 grades `H^G_*` homologically, `H^G_j(X) = H^(BM)_(j + 2 dim(U_N/G))(X_N)`, with the fundamental class of a `d`-dimensional variety in degree `2d`. On the mixed spaces `X_N → Y_N` is smooth of relative dimension `d`, so pullback maps `H^(BM)_k(Y_N)` to `H^(BM)_(k+2d)(X_N)`, that is, `H^G_j(Y) → H^G_(j+2d)(X)`. Example: `Y` a point, `X = 𝔸¹` with `GL₁`; `f^*` sends `1 ∈ H^G_0(pt)` to `[𝔸¹]`, which the Check of §0.1 places in degree `2`, not `−2`.

The displayed degree is Varagnolo–Vasserot's (§1.2, VV line 208), whose grading is cohomological (`H^G_j(X)^(VV) = H^G_(−j)(X)` here, as §0.1 says). The cap product in the same sentence and the degree count of convolution in §0.6 are already converted correctly. The fix is `H^G_(j+2d)(X)`.

## R03 (P2) — The first Check of §4.5 is false: `NH₂/(sym⁺)` is `Mat₂(ℚ̄_ℓ)`, not `Mat₂(H^*(ℙ¹))`, and its degree-zero part after regrading is not `ℚ̄_ℓ`

The Check (line 799) says "`R⁰ = NH₂/(sym⁺) ≅ Mat₂(H^*(ℙ¹))`, which is `End(H^*(ℙ¹)[1])`, non-negatively graded after the shift, with degree-zero part `ℚ̄_ℓ`". `NH₂` is free of rank `4` over its centre (the Check of §1.4), so `R⁰` has dimension `4`; `Mat₂(H^*(ℙ¹))` has dimension `8`. The non-equivariant side agrees: `H^(BM)_*(ℙ¹ × ℙ¹)` has dimensions `1, 2, 1` (the Check of §0.6). And `End(H^*(ℙ¹)[1])` has degrees `−2, 0, 0, 2`; after the regrading of §4.5 it is `End(M_L)` with `M_L` two-dimensional, all in degree `0`, so the degree-zero part is `Mat₂(ℚ̄_ℓ)`, as the statement of §4.5 itself says (`⊕_L End(M_L)`). `ℚ̄_ℓ` is the degree-zero part of the basic algebra `End(P)/(sym⁺)`.

A Check that is right: "`R⁰ = NH₂/(sym⁺) ≅ End(H^*(ℙ¹)[1]) = Mat₂(ℚ̄_ℓ)`, with degrees `−2, 0, 0, 2`; after the regrading it is `End(M_L)`, concentrated in degree `0`."

## C01 — Layer 7 says it follows Webster's §2 and gives its definitions only as Webster's item numbers

The opening of Layer 7 (line 963) says the layer "follows Webster … §2, whose numbering is used", and §§7.1–7.3 then define genericity, the degree of a diagram, the local relations, the polynomial action, equivalence of loadings and the hyperplane arrangement only as "Def. 2.1", "relations (1)–(4) of Def. 2.4", "the rules of Prop. 2.7", "Def. 2.9", "Prop. 2.12". A reader cannot tell from the README what `W^ϑ_B` is, although two headline theorems are about it. Elsewhere the roadmap states its objects in its own words and gives the locator after them.

Would the author drop the sentence and state these in the README's own words (the ghost of a strand, when a loading is generic, the degree of a crossing with a ghost, relations (2)–(4), the four rules of the polynomial action, when two loadings are equivalent), keeping the locators? The order of §§7.1–7.3 is forced by their *Needs:* lines and is not in question.

## C02 — §7.1 drops "symmetric" from the condition on loops of weight `0`

§7.1 (line 972) requires `Q_e = (u − v)P_e` for loops of weight `0`. Webster §2.1 requires `P_e` to be a symmetric polynomial (WebsterWKLR line 158). The Conventions restrict quivers to those without loops, while §7.1 admits loops and §7.3 then excludes them again, so it is also unclear whether Layer 7 means to cover loops. Add "with `P_e` symmetric", or say that Layer 7 keeps the standing hypothesis of no loops and drop the clause.

## C03 — §0.4 does not say which Frobenius acts on `H^(BM)_(2j)` by `q^j`

§0.4 (line 222) says "the Frobenius acts on `H^(BM)_(2j)(X)` by `q^j`". With `H^(BM)_j(Y) = H^(−j)(Y, D_Y)` and the twists kept over `𝔽_q` (Conventions), `H^(BM)_(2d)(𝔸^d) = ℚ̄_ℓ(d)`, on which the geometric Frobenius acts by `q^(−d)` and the arithmetic one by `q^d`. EtaleDualityAndPerverseSheaves, whose weights Layer 2 uses, works with the geometric Frobenius. The twist `(−d_b)` of §0.6 is consistent with either. Say "arithmetic Frobenius", or write `q^(−j)` for the geometric one.

## C04 — The CyclotomicHeckeAlgebras line under Downstream consumers describes an earlier form of that roadmap

The line (1088) says its §4.1 "consumes §5.4, and its steps 2–4 there are §§6.1–6.2 here". At the head of the open CyclotomicHeckeAlgebras pull request, §4.1 has two steps and takes §6.2 of this roadmap as its input (resting on §§5.4 and 6.1), and its §3.4 consumes §3.6. Text that would be right: "its §4.1 consumes §6.2 (with §§5.4 and 6.1 behind it), and its §3.4 consumes §3.6".

## C05 — The description counts four arguments written out in the README; the head has more

The description says "Four arguments are written out in the README rather than cited" and lists §§0.6, 4.3, 3.6 and 5.3. At this head §6.2 also says "Route, written out here" (the cyclotomic theorem, which Rouquier and Webster state by other routes), and §2.5 gives its own route for Schiffmann's Prop. 1.14, which the source only cites. Text that would be right: "Six arguments are written out …", adding "the cyclotomic theorem from §§5.4 and 6.1 (§6.2) and the positivity of the pairing (§2.5)".

## N01 — The parenthesis on the transition maps in §0.1 is hard to parse

"(an open immersion into a vector bundle, followed by a smooth pullback)" (line 158): the open subset of `X_(N+1)` where the first `N` coordinates stay injective is a vector bundle over `X_N`, and the transition map is restriction to it followed by the inverse of the bundle pullback. Would "restriction to an open subset that is a vector bundle over `X_N`" say it?

## Earlier findings

- R01 (pairing and indexing): repaired. §2.5 now defines `{P, Q} = Σ_j dim Ext^j_(G_V)(P, DQ) v^j` and says how Schiffmann's indexing differs; `{P[n], Q} = vⁿ{P, Q}` holds.
- R02 (λ and the forms): repaired. §3.2 and the summary state `{x, y}(v) = (λ(x̄), λ(ȳ))_L(v⁻¹)` and `(λ ⊗ λ)(Δx) = (¯ ⊗ ¯)(r(λ(x̄)))`; the question on the coproduct is answered by the new `A₂` Check, which I recomputed.
- R03 (arrow count): repaired. §4.2 now counts "arrows `i_l → i_(l+1)`" with `h_𝐢(l) = −1` when `s_l𝐢 = 𝐢`, as Varagnolo–Vasserot (2.15).
- R04 (Ψ_V): repaired. §4.3 pins `Ψ_V` by the images of the generators and proves faithfulness by the rescaling `g_𝐢`; I checked the rescaling in both cases of a crossing.
- R05 (basis claim of §0.4): repaired. §0.4 now states the rank `|W|` times the number of strata.
- R06 (sign of the shift): repaired in §4.5 and in the docstring of `IsMixedGrading` (`⟨−m_a⟩`).
- C01–C05 and N01: all applied (`finrank_repSpace` is gone, the docstring names `TauCeti.Half`, §5.3 states mixedness, no deprecation warnings, the three locators are corrected, the file imports Tau Ceti modules only).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.2 point and Chern classes | `GL₂`; VV (2.2), (2.3) | `P_T` free of rank 2 over `S_G`, basis `1, χ₁`; source states both isomorphisms | sound | none |
| 0.3 pullback degree | pt ← `𝔸¹`, `GL₁` | `f^*1 = [𝔸¹]` in degree `+2`; README gives `−2` | false | R02 |
| 0.4 pavings | `ℙ¹` with `GL₂`; `𝔸^d` over `𝔽_q` | one stratum, rank `2 = |W|·1`; `H^(BM)_(2d) = ℚ̄_ℓ(d)`: geometric `q^(−d)`, arithmetic `q^d` | sound; Frobenius unnamed | C03 |
| 0.6 Ext ↔ convolution | `ℙ¹ → pt`; diagonal | Ext dims `1,2,1` at `j = −2,0,2`; `H₄,H₂,H₀` dims `1,2,1`; `[Δ]⋆[Δ]` in degree `2d+2d−2d` | sound | none |
| 1.1 representation spaces | `A₂`, `ν = α₁+α₂` | `dim E − dim G = 1 − 2 = −1 = −⟨ν,ν⟩`; Schiffmann Lemma 1.2 | matches | none |
| 1.2 dimension formula | `A₂`: (12), (21) | formula `0`, `1`; geometry: point, `𝔸¹` | sound | none |
| 1.5 extension varieties | fibre count of `p` | `dim G′+dim G″+Σν′ᵢν″ᵢ+Σ_h ν″_s ν′_t = dim G_V − ⟨ν″,ν′⟩` | sound | none |
| 2.1 equivariant perverse sheaves | Schiffmann `r_# = r_♭[−dim r]` | `r_#(r^*L[dim H]) = L` on both sides | matches | none |
| 2.4 restriction | `1_γ`, one arrow `1 → 2` | shift `Σ_h α_sβ_t − Σαᵢβᵢ = −⟨α,β⟩`; `[1]` for `(α₁,α₂)`, `0` for `(α₂,α₁)` | sound | none |
| 2.5 pairing | `1_α`; `ℚ̄_ℓ[1]` on `𝔸¹` | `(1−v²)⁻¹`; `(1−v²)⁻²`; shift law `vⁿ` | sound | none |
| 3.2 λ, form, coproduct | `θ`; `θ₂θ₁` in `A₂` | `(θ,θ)_L(v⁻¹) = (1−v²)⁻¹`; `Δ`: `θ₂⊗θ₁ + vθ₁⊗θ₂`; `r`: `θ₂⊗θ₁ + v⁻¹θ₁⊗θ₂` | sound | none |
| 3.3 almost orthonormality | Schiffmann (3.19)–(3.21), Thm. 3.8 | `{b,b} ∈ 1+ν⁻¹ℕ[[ν⁻¹]]` there; `1+v⁻¹ℕ[[v⁻¹]]` here via 3.2 | matches | none |
| 3.5 integrable modules | Schiffmann Thm. 3.9; `A₂`, `Λ = ϖ₁` | kernel `Σ 𝐟θᵢ^(Λᵢ+1)`; `θ₁θ₂ v = 0` in KacMoodyPartII's convention, `σ` swaps | matches | none |
| 3.6 Kashiwara comparison | pole of order `m`; constants | coefficient of `v^(−2m)` a sum of squares against `0`; constant term `1 + Σc² = 1` | sound | none |
| 3.7 transfer to `ℂ` | Schiffmann Remark 3.27 | source asserts equivalence over `ℂ`; route through restricted specialization | matches | none |
| 4.2–4.3 operators and `Ψ_V` | `A₂` `1 → 2`; `1 ⇄ 2`; rescaling `g_𝐢` | `ψ²e(12) = y₂−y₁ = Q₁₂`; `−(y₁−y₂)² = Q₁₂`; conjugates `Q(y_(r+1),y_r)s_r` and `s_r` | sound | none |
| 4.4 duality | Webster Thm. 4.5; Rouquier §5.4.2 | last sentence of Thm. 4.5; duality `Δ` of `B(Γ)` | matches | none |
| 4.5 mixedness | `NH₂`, `e₁ = 1+y₁ψ₁`, `e₂ = −y₁ψ₁` | `(y₁ψ)² = −y₁ψ`; `gdim Re₁/gdim Re₂ = q²`; vanishing below `−2`, `2` | sound | none |
| 4.5 first Check | `NH₂/(sym⁺)` | dimension `4` against `8`; degree-zero part `Mat₂` against `ℚ̄_ℓ` | false | R03 |
| 5.3 every field of char. 0 | VV §0; KLRAlgebras §4.3 | VV's `k` any field of char. 0; `End L = k`; Hom dims `0` below `0`, `δ` at `0` | sound | none |
| 6.2 cyclotomic | `A₁`, `Λ = 2ϖ`; `A₂`, `Λ = ϖ₁` | `k[y]/y²`, `Mat₂(k)`, `0`; `e(21) ∈ K`, `f₁f₂v_Λ = 0` | sound | none |
| 6.3 positivity, mixedness | Webster *Canonical bases* Lemma 1.15 | full and essentially surjective functor with duality gives mixed | matches | none |
| 7.1 weighted algebra | Webster §2.1, Defs. 2.1–2.6, Prop. 2.5 | data agree except `P_e` symmetric | dropped hypothesis | C01, C02 |
| 7.3 `B_s` | `Q_e = u−v` | `Π = (u−v)^(hⱼᵢ)(v−u)^(hᵢⱼ) = (−1)^(hᵢⱼ)(u−v)^(hᵢⱼ+hⱼᵢ)` | sound | none |
| 8.3 mixedness | `ϑ = 0`, `ν = 2α` | `P⟨1⟩ ⊕ P⟨−1⟩` has an endomorphism of degree `−2` | false as written | R01 |
| Conventions, `Q` | binomial expansion; `n = 0` | coefficient `(−1)^(hᵢⱼ+q)C(n,p)`; ends `tᵢⱼ`, `tⱼᵢ`; `n = 0`: `C 1` both sides | sound | none |
| `geometricParameters_Q` | `simp` with the definitions; `rfl` | neither closes | not padding | none |
| `isMixedGrading_quiverHeckeGrading` | `simp`; `infer_instance`; `n = 0`; `ι` empty | neither closes; `R₀ = K`; zero ring with empty family (`Σe = 1` is a relation) | sound | none |
| `IsMixedGrading` | `k[x]`, `deg x = −2`; `k[x]/x²` in degree 0 | first fails vanishing; second fails right inverse | excludes both | none |
| Headline: Lusztig, Kashiwara | 3.2, 3.6 above | as computed | sound | none |
| Headline: geometric realization | 4.2–4.3 above | as computed | sound | none |
| Headline: VV theorem, cyclotomic | `A₂`, `2α` | `Re(12)`, `Re(21)`; `Re(1,1) = P⟨1⟩ ⊕ P⟨−1⟩`, `θ² = [2]θ^(2)` | sound | none |
| Headline: weighted KLR | Webster Thms. 2.8, 4.5, Cors. 4.7, 4.12 | statements agree except the generator clause | sound but for R01 | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 0.3, 0.6, 2.3, 2.5, 4.4 | EtaleCohomologyFoundations §§F.1, F.2.1–F.2.5, F.2.7, F.5–F.8 | yes | yes | base change, compact supports, duality, purity and Gysin, Künneth, perverse `t`-structures |
| 0.1, 1.2 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | Grassmannians and partial flags |
| 0.1, 0.2, 0.4 | EtaleDualityAndPerverseSheaves §§1.2, 4.4 | yes | yes | Chern classes; projective and flag bundles |
| Conventions, 2.1 | EtaleDualityAndPerverseSheaves §§2.7, 2.10, 3.1, 3.3 | yes | yes | §2.7: `f^*[d]` fully faithful for smooth surjective maps with connected fibres |
| 2.2, 4.5, 8.1, Layer 2 | EtaleDualityAndPerverseSheaves §§5.1–5.6, 5.10 | yes | yes | purity, decomposition theorem |
| 2.2 | DeligneWeightsAndPurity §8.12 | yes | yes | proper direct image of a pure complex |
| 2.6 | FourierDeligneTransform §§3.2, 3.4–3.6, 4.2 | yes | yes | transform, inversion, duality with twist, functoriality, hearts |
| 3.2 | QuantumEnvelopingAlgebras §§1.0, 1.3a | yes | yes | `𝐟`, `r`, the form |
| 3.5, 3.6, 6.2 | KacMoodyPartII §§1.2, 3.3, 5.2–5.6 | yes | yes | §5.5: string property modulo `θᵢ^(a+1)𝐟`, `𝐟θᵢ^m`, `κ(G(b))u_λ`; §5.4: form dictionary |
| 3.7 | EtaleDualityAndPerverseSheaves §§3.5, 5.9, 5.10 | yes | yes | Betti comparison, restricted specialization |
| Conventions, 4.3, 5.3 | KLRAlgebras §§1.1, 1.3, Layer 2 | yes | yes | Layer 2: `P(y_(r+1), y_r)s_r` with the chosen colour first, `−∂_r` on equal colours |
| 7.1 | KLRAlgebras §1.1 | yes | yes | the KLR datum (Cartan datum, `Q` with unit coefficients on the pure powers) and the presentation of `R(ν)` as a `RingQuot` of a free algebra, which the weighted presentation extends |
| 7.3 | KLRAlgebras §1.1 | yes | yes | `R(ν)` for a datum with `Qᵢⱼ = Π Q_e`, the target of the comparison on `B_s`; for `Q_e = u − v` the product is `(−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)`, a datum of §1.1 |
| 5.1, 5.5, 7.2 | KLRAlgebras Layers 0, 3 | yes | yes | Demazure operators; induction, divided-power idempotents |
| 5.2, 5.3, 5.5, 6.1 | KLRAlgebras §§4.2, 4.3, 5.1, 5.2 | yes | yes | §4.3: `End L = k`, simples unchanged by field extension, duality; §5.2: `γ` surjective |
| 3.5, 6.1–6.3 | KLRAlgebras §§6.1, 6.2 | yes | yes | relation `y₁^(Λ_(i₁))e(𝐢)` on the first strand; `x ↦ σ(x)v_Λ` |

- Source locators checked against the text this round: about 90 (Varagnolo–Vasserot about 30, Schiffmann about 24, Webster *Weighted KLR* about 20, Webster *Canonical bases* 9, Rouquier 7). Chriss–Ginzburg Thm. 8.6.7 in §0.6 is cited in Webster's proof of Thm. 4.5 (WebsterWKLR line 1350), as the README says.
- Library declarations opened at the pin: `TauCeti.KLR.Parameters` and `Parameters.Q` (RepresentationTheory/KLR/Parameters/Basic), `TauCeti.KLR.QuiverHeckeAlgebra`, its `Rel`, `mkAlgHom`, `e`, `sum_e` (RepresentationTheory/KLR/Presentation), `TauCeti.SymmetrizableDatum.crossingDegree` (RepresentationTheory/KLR/CrossingDegree), `TauCeti.Half` (QuantumGroups/HalfAlgebra/Basic), `Module.Grassmannian` (Mathlib/RingTheory/Grassmannian). The pin has no grading on `QuiverHeckeAlgebra`, as the docstring says.
- `#check @name` for all nine declarations in one probe file: the types agree with the README; `generatorDegree` does not mention `DecidableEq` and needs none.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. No `set_option`, no sorried data.
- Dependency check: `depcheck: 47 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier is on main. Nothing is changed outside the roadmap's folder.
- Cross-roadmap citations resolved: every section cited, across 9 roadmaps on main, all found. "MacPherson §1" in §0.4 is §1 of the Goresky–Kottwitz–MacPherson paper, not a roadmap.
- Downstream use: Varagnolo–Vasserot theorem over `k`, 8 clauses: quiver → `LooplessQuiver`; `Q` → `geometricParameters`; `R(ν)` → KLRAlgebras §1.1; `γ` → KLRAlgebras §5.1; `𝐁` → §3.2 and KacMoodyPartII §5.3 through §3.6; `#` → Conventions and KLRAlgebras §4.3; indecomposables → KLRAlgebras §4.2; `k` → §5.3.
- Downstream use: cyclotomic theorem (consumed by CyclotomicHeckeAlgebras §4.1), 5 clauses: `R^Λ(ν)` and `V_𝒜(Λ) ≅ K₀(R^Λ)` → KLRAlgebras §6.2; `G_Λ(b)` → KacMoodyPartII §5.3; self-dual indecomposables → §6.1; the map `x ↦ σ(x)v_Λ` → KLRAlgebras §6.2; char. 0 → §5.3. Reduced quotients (consumed by TensorProductAlgebrasAndKnotHomology Layer 10), 4 clauses: `W̄^ϑ(ν̃)` → §7.4 (C01 for the relations); `G′_ν`-equivariant Ext → §§0.6, 8.4; duality → §8.2; mixedness → §8.3 (R01). In Lean: `isMixedGrading_quiverHeckeGrading` is stated on the pinned carrier; the others are named in the docstring with the carriers they lack, which I confirmed absent.

Overlap check: read KLRAlgebras, TwoKacMoodyAlgebras, KacMoodyPartII, CyclotomicHeckeAlgebras, TensorProductAlgebrasAndKnotHomology, and also EquivariantIntersectionTheory and SpringerResolutionAndCharacteristicCycles; nothing shared. KLRAlgebras and TwoKacMoodyAlgebras exclude geometric realizations and weighted KLR algebras; TensorProductAlgebrasAndKnotHomology leaves both to this roadmap and CyclotomicHeckeAlgebras names it as owner of the Varagnolo–Vasserot theorem; EquivariantIntersectionTheory owns equivariant Chow groups and excludes equivariant cohomology.

Source independence: 22 passages compared with 5 sources (the 15 sampled targets and §§0.3, 2.4, 7.3, 8.1, 8.4, the `IsMixedGrading` docstring, §5.5), none shared beyond formulas and hypothesis lists; largest share Varagnolo–Vasserot, 59 of 173 source mentions; contents compared with Varagnolo–Vasserot §§1–4 and Schiffmann Lectures 1, 3: independent. §§7.1–7.3 run parallel to Webster §§2.1–2.3, in the order their *Needs:* lines force (C01).

Research link: Layers 4–6 are Varagnolo–Vasserot 2011 and Rouquier 2012 (the Khovanov–Lauda conjecture in symmetric type); Layer 3 is Lusztig 1991 and Grojnowski–Lusztig 1993; Layers 7–8 are Webster 2019, the geometric input to Webster 2015, Thm. 8.7. Rests on the README and on the texts read.

Scope: mainstream mathematics — Varagnolo–Vasserot, J. reine angew. Math. 659 (2011), and Lusztig, J. Amer. Math. Soc. 4 (1991), both verified in Webster's bibliography; Rouquier, Algebra Colloq. 19 (2012), Webster, Compos. Math. 151 (2015) and Doc. Math. 24 (2019), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- Lusztig 1991 and 1993, Grojnowski–Lusztig, Chriss–Ginzburg, BBD, Goresky–Kottwitz–MacPherson and Bernstein–Lunts were not read; the README cites them through the sources read, and none is a sampled locator.
- Schiffmann: the text read is arXiv v2; the README cites v1. Every cited number exists in v2.
- The venues of Rouquier 2012, Webster 2015 and Webster 2019 do not appear in the arXiv texts read.
- Rouquier §5.3.6 (the graded rank used in §1.4) was located but its dimension count was not recomputed.

## Source issues

- **Misprint** in Schiffmann2009 at (1.34), p. 19: additivity is written with the term for `P` twice; it should be the sum of the terms for `P` and `P′`; affects nothing.
- **Misprint** in Schiffmann2009 at the proof of Theorem 3.9, p. 54: the annihilator of the lowest weight vector is said to be generated by the divided powers of exponent `(λ, εᵢ)`, which is not positive for antidominant `λ`; it should be exponent `1 − (λ, εᵢ)`; affects nothing.
- **Gap** in Schiffmann2009 at the bibliography, p. 99, entry [GL]: the key cited for the positivity of the pairing (Prop. 1.14) and for the comparison of bases (Thm. 4.7) resolves to a paper of Geigle and Lenzing; it should be Grojnowski and Lusztig's comparison of bases, which has no entry; affects nothing.

## For the human reviewers

- none
