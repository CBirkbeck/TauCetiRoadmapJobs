# Review of GeometricKLRAlgebras (pull request #7184 at aec89ba)
**Verdict:** needs changes

**Summary.** Changes are needed. The six findings are convention and normalization errors that make stated results false. The geometric pairing of §2.5, read with the indexing of §0.1, fails its own shift law and almost-orthogonality. The isomorphism λ of §3.2 does not intertwine that pairing with Lusztig's form, and the README's own Check in §2.5 shows it. §4.2 counts the arrows in the exponent of the crossing operator in the wrong direction, and §4.3 pins Ψ_V to a polynomial representation it cannot intertwine with. The basis claim of §0.4 is refuted by its own Check, and the shift in the gloss on mixedness (§4.5 and the `IsMixedGrading` docstring) has the wrong sign. There are also five small corrections and one format note. Nothing is left for a human to decide.

## R01 (P1) — With the indexing of §0.1, the pairing of §2.5 fails the shift law and the almost-orthogonality that §2.5 states for it

§2.5 defines `{P, Q} = Σ_j dim H^j_(G_V)(E_V, P ⊗ Q) v^j` and cites §0.1. §0.1 (line 158) uses the ordinary indexing, `H^j_G(X, K) = H^j(X_N, K_N)`. With that definition, `{P[n], Q} = v^(−n){P, Q}`, not the stated `vⁿ{P, Q}`, and the positivity of Prop. 1.14 also fails. Take the A₂ example of the §2.2 Check, with `E_V = 𝔸¹` and `G_V = 𝔾_m²`, and `P = ℚ̄_ℓ[1]`, which is simple and self-dual. Then `P ⊗ P = ℚ̄_ℓ[2]`, and `{P, P} = Σ_k (k+1) v^(2k−2) = v⁻²(1 − v²)⁻²`, which is not in the `1 + vℕ[[v]]` that §2.5 claims. Everything in §§3.1–3.3 that goes through `{−,−}` inherits this.

The source uses a different indexing. Schiffmann §1.5 (just before (1.33); Schiffmann2009 line 982) defines `H^j_G(T, X)` as the cohomology of `T_Γ` in degree `2 dim(Γ/G) − j`, the reverse of §0.1's indexing, and that reversal is what makes (1.34) hold. On the mixed spaces this is the same as `{P, Q} = Σ_j dim H^j_(G_V)(E_V, D(P ⊗ Q)) v^j = Σ_j dim Ext^j_(G_V)(P, DQ) v^j`. That formula gives `(1 − v²)⁻²` in the example and `(1 − v²)⁻¹` for `1_α`, as Schiffmann (3.2) does, and it matches the proof route §2.5 already sketches. The fix is to state the pairing in that form and to stop attributing the ordinary indexing of §0.1 to Schiffmann (1.33).

## R02 (P1) — λ of §3.2 does not intertwine the pairing with Lusztig's form under the README's matching of v with the shift

§3.2 (and the summary, line 17) states that λ is 𝒜-linear and that it "intertwines `{−,−}` with Lusztig's form `(−,−)_L`". The Conventions match Lusztig's v with the shift (`vⁿb_P = b_(P[n])`) and fix `(θᵢ, θᵢ)_L = (1 − v⁻²)⁻¹`. The README's own Check in §2.5 computes `{1_α, 1_α} = (1 − v²)⁻¹`. Since `λ[1_α] = θᵢ`, the two values would have to be equal, and they are not: the Check itself has to say "after `v ↦ v⁻¹`". Note that no substitution `v ↦ v⁻¹` repairs it either, because both forms are v-bilinear.

The source states the comparison for the other matching. Schiffmann's Thm. 3.6 "sets ν = v⁻¹" and says Φ maps the form to `{−,−}`, so the quantum parameter is the inverse of the shift. With the README's λ (Varagnolo–Vasserot (4.5) matching, which is `λ = ¯ ∘ Φ⁻¹`), the correct identity is `{x, y} = ‾(λ̄x, λ̄y)_L‾`: the form is applied to bar images and the value is barred. For the classes `b_P` this becomes `{b_P, b_P′}(v) = (λb_P, λb_P′)_L(v⁻¹)`. That is consistent with §3.3 and with the §2.5 Check. The fix is to state the intertwining in that form, or to take λ linear for `v ↦ v⁻¹`, in §3.2 and in the summary.

## R03 (P1) — The exponent in the crossing operator of §4.2 counts arrows `i_(l+1) → i_l`, but Varagnolo–Vasserot and the geometry count arrows `i_l → i_(l+1)`

§4.2 (line 683) says `σ_𝐢(l)` acts by `(x(l+1) − x(l))^(h_𝐢(l)) s_l`, with "`h_𝐢(l)` the number of arrows `i_(l+1) → i_l` in the convention of Varagnolo–Vasserot". But Varagnolo–Vasserot (2.15) set `h_𝐢(l) = h_(i_l, i_(l+1))`, and their Prop. 2.23(c) and (3.2) use exponent `h_(i_l, i_(l+1))`, where `H_(i,j)` is the set of arrows from i to j (§1.1). Direct check in A₂ with one arrow `1 → 2`: `σ_(12)(1)` is convolution with the point `Z_(21),(12) = {0}`. That is the Gysin map of `{0} ⊂ 𝔸¹ = F̃_(21)`, so it multiplies by the weight of `E_V`, with exponent 1. §4.2 gives exponent `#(2 → 1) = 0`.

The error carries into §4.3. With §4.2's h, the stated images `ψ_r e(𝐢) ↦ (−1)^(h_𝐢(r)) σ_𝐢(r)` send `ψ₁²e(12)` to `−σ_(21)σ_(12) = y₁ − y₂`, while the relation needs `Q₁₂(y₁, y₂) = −(y₁ − y₂) = y₂ − y₁`. With Varagnolo–Vasserot's h the composite is `y₂ − y₁`, as required. The fix is to say "arrows `i_l → i_(l+1)`", and to take `h_𝐢(l) = −1` when `s_l𝐢 = 𝐢`, as in Varagnolo–Vasserot (2.15). Then `(−1)^(h_𝐢(r)) σ_𝐢(r)` is the image of every crossing (Varagnolo–Vasserot §3.3(c)), and the hedge about rescalings in §4.3 is not needed.

## R04 (P2) — No graded isomorphism Ψ_V intertwines KLRAlgebras' polynomial representation with §4.2 when two vertices are joined by arrows in both directions

§4.3 asks for a unique graded Ψ_V "intertwining the polynomial representation of KLRAlgebras Layer 2 with §4.2 under `ℚ̄_ℓ[y]e(𝐢) ↔ ℚ̄_ℓ[x_𝐢]`". KLRAlgebras Layer 2 puts all of `Qᵢⱼ` on one ordering: `ψ e(..ij..)` acts by `Qᵢⱼ(y_(r+1), y_r) s_r` and `ψ e(..ji..)` acts by `s_r`. The geometric operators split `Qᵢⱼ` by orientation, as `(−1)^(hᵢⱼ)(x_(l+1) − x_l)^(hᵢⱼ)` times `s_l`.

Example: one arrow each way between vertices 1 and 2. Put 1 first; then `ψ e(21)` acts by `s`. The block `1_(12) δZ_V 1_(21)` is `F_(12) ⋆ σ_(21)(1)` (Varagnolo–Vasserot Lemma 2.27 and (3.2)), so each of its elements acts by `f · (x₂ − x₁) s`, and none acts by `s`. Putting 2 first fails in the same way. So no Ψ_V intertwines. When the arrows between each pair go one way only, KLRAlgebras' representation with the arrow's source first does agree with §4.2.

The smallest fix is to pin Ψ_V by the images of the generators (R03) and require intertwining only with §4.2's representation, as Varagnolo–Vasserot Thm. 3.6 does with their (3.2). The alternative is to state here the variant of KLRAlgebras' representation with `Pᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ)`.

## R05 (P1) — The basis claim of §0.4 is false, and its own Check refutes it

§0.4 (line 210) claims that "the classes of the closures of the strata form an `S_G`-basis of `H^T_*(X)` over `P_T` and generate `H^G_*(X)` as stated in Varagnolo–Vasserot Lemma 2.18(a)". The Check of §0.4 gives a counterexample: `ℙ¹` with `GL₂` has one stratum (`G/B`), hence one closure class, but `H^T_*(ℙ¹)` has rank 2 over `P_T` and `H^(GL₂)_*(ℙ¹)` has rank 2 over `S_G`. Varagnolo–Vasserot Lemma 2.18(a) states only that `H^T_*` is free over `P_V`.

What is true is the following. Each stratum contributes `H^(B_k)_*` of its fibre, which is free of rank `|W|` over `S_G`. The closure classes form a basis over `H^*_G` of the base, which is the form §1.4 states correctly (Webster Lemma 4.9; Varagnolo–Vasserot Lemma 2.27). The fix is to state that and cite those.

## R06 (P2) — The gloss on mixedness in §4.5, and the docstring of `IsMixedGrading`, use the wrong sign of the shift

§4.5 (line 734) and the docstring of `IsMixedGrading` say the conditions make `End(⊕_a R(ν)e_a⟨m_a⟩)` non-negatively graded with semisimple degree-zero part. Under the README's convention `M⟨1⟩_d = M_(d−1)`, the degree-d maps `Ae_a⟨m_a⟩ → Ae_c⟨m_c⟩` are `e_a A_(d + m_a − m_c) e_c`, while the conditions control `e_a A_(m_c − m_a) e_c`. Take `NH₂ = Ae₁ ⊕ Ae₂ ≅ P⟨1⟩ ⊕ P⟨−1⟩`, where the conditions hold with `m = (1, −1)`. Then `End(P⟨2⟩ ⊕ P⟨−2⟩)` has a nonzero map of degree −4, and its degree-zero part contains the 2-dimensional `End(P)₄` off the diagonal, so it is not semisimple. The definition itself is right, since m is existentially quantified. The fix is to write `⟨−m_a⟩` in both places.

## C01 — `finrank_repSpace` follows in one tactic

`simp [RepSpace, Module.finrank_pi_fintype, Module.finrank_linearMap]` closes it at the pin, so as a target it asks an implementer for nothing. Mark it as a sanity check of `RepSpace`, or keep the dimension count as a README Check only.

## C02 — The module docstring wrongly says Lusztig's 𝐟 is not at the pins

The docstring of `Suggested.lean` lists "Lusztig's algebra 𝐟 and its integral form (QuantumEnvelopingAlgebras §1.0) … none of which is at the pins". But 𝐟 is at the pin as `TauCeti.Half` (`TauCeti.QuantumGroups.HalfAlgebra.Basic`), the object QuantumEnvelopingAlgebras §1.0 names. Say that the integral form `_𝒜𝐟` and γ are what is missing.

## C03 — Mixedness over every field of characteristic 0 is asserted, but no section states it

`isMixedGrading_klrGrading` holds for every `CharZero` field and cites README §§4.5 and 5.3. But §4.5 works over `ℚ̄_ℓ`, and §5.3 extends only "the statement of §5.2", which does not include mixedness. Only §5.5 asserts it over a general field, citing §§4.5 and 5.2. The simplest fix is to add mixedness to the statement of §5.3, whose base-change route gives it because graded Hom spaces commute with field extension, and to cite §5.3 or §5.5 in the docstring.

## C04 — `Suggested.lean` elaborates with warnings other than `sorry`

The proof fields of `geometricParameters` (lines 83, 93, 102) use `if_false`, `if_pos` and `if_neg`, which are deprecated at the pinned Mathlib. Replace them with the names the warnings suggest.

## C05 — Three locators point to the wrong place

§2.2 cites "Lusztig 1991 §2.4 as cited there" for Varagnolo–Vasserot Remark 1.5. That Remark cites Lusztig's book §8.1.6; Lusztig 1991 §2.4 is cited in the proof of Prop. 1.4.

§0.5 attributes "eu(T_xX), the product of the T-weights of the tangent space" to Varagnolo–Vasserot §§2.10 and 2.17, which use the cotangent space. The two differ by the sign `(−1)^(dim X)`, so say which convention is used.

§3.4 calls Schiffmann's `U(n⁺)E_i^(k)` "the right ideal", but that is `𝐟θᵢ^(k)`, a left ideal.

## N01 — `Suggested.lean` imports another roadmap's module

Line 7 imports `TauCetiRoadmap.KLRAlgebras.Suggested`, but the file should import only Mathlib and `TauCeti.*` modules. Without that import, `KLRParameters`, `KLRAlgebra` and `klrGrading` are not available at the pins. `geometricParameters` and the headline would then have to be listed in the docstring as not statable, naming those carriers.

## Questions for the author

- Under the 𝒜-linear λ, does the restriction Δ go to Lusztig's `r` or to `(¯ ⊗ ¯) ∘ r ∘ ¯`? Schiffmann's Thm. 3.6 proves compatibility for Φ, which is linear for `ν = v⁻¹`. The same question as R02 arises for coproducts, but the twisting depends on the normalization of Δ in §2.4, and I did not settle it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.4 pavings | ℙ¹ with GL₂; 𝔾_m trivial | one closure class against rank 2 of `H^T_*`; `H^BM_1(𝔾_m)=ℚ(−1)≠0`, Euler characteristic 0 | basis claim false | R05 |
| 0.6 Ext ↔ convolution | M=N, π=id; ℙ¹→pt | Poincaré duality; Ext dims 1,2,1 at j=−2,0,2 against H₄,H₂,H₀ dims 1,2,1 | sound | none |
| 0.6 derivation | adjunction, base change, `p_b^!ℚ = D_Z[−2d_b]` | `H^BM_(2d_b−j)`; for shifted L, `d_a+d_b−j` | sound | none |
| 1.5 extension varieties | Schiffmann (1.10), (1.13), Lemma 1.5, (1.14) | `dim p = dim G − ⟨ν′,ν″⟩`; `rank κ = Σν′ᵢν″ᵢ − ⟨ν′,ν″⟩` | matches source | none |
| 2.1 equivariant perverse sheaves | Schiffmann `r_# = r^♭[−dim r]` | `r_#(r^*L[dim H]) = L` | matches | none |
| 2.2 Lusztig's sheaves | one vertex n=2; A₂ | `L_(ii)=ℚ[1]⊕ℚ[−1]`, class `v+v⁻¹=[2]`; unshifted `1+v⁻²`; 𝒫_V has two members | sound | none |
| 2.3 induction | self-duality pins the shift | `K[n]≅DK[n]` forces `K≅K[2n]`, so n=0 | sound | none |
| 2.4 restriction | Schiffmann (1.15), Lemma 1.8 | `Δ(1_γ)=1_α⊠1_β[−⟨β,α⟩]` | matches | none |
| 2.5 pairing | A₂ with P=ℚ[1] on 𝔸¹; `1_α` | README's definition: `v⁻²(1−v²)⁻²`; Schiffmann's: `(1−v²)⁻²`; `{P[1],Q}=v⁻¹{P,Q}` | false as defined | R01 |
| 3.2 λ and forms | `x=[1_α]` | `{x,x}=(1−v²)⁻¹` against `(θ,θ)_L=(1−v⁻²)⁻¹` | false | R02 |
| 3.5 integrable modules | Schiffmann Thm. 3.9 and its proof | basis `b·v` together with the kernel spanned by `B_(i,≥k)` | matches (lowest-weight form) | none |
| 3.6 Kashiwara comparison | pole argument; KacMoodyPartII §5.4 dictionary | coefficient of `v^(−2m)` is a sum of squares; `(b,b)∈1+vℤ[[v]]` | sound | none |
| 4.2 operators | A₂ with 1→2, `σ_(12)` | Gysin exponent 1 against README's 0; Varagnolo–Vasserot exponent `h_(i_l i_(l+1))=1` | false | R03 |
| 4.3 Ψ_V | A₂ ψ²e(12); 1⇄2 | README gives `y₁−y₂` against `Q₁₂=y₂−y₁`; with 1⇄2, the block acts by `f(x₂−x₁)s`, never `s` | false as pinned | R03, R04 |
| 4.5 / `IsMixedGrading` | NH₂, m=(1,−1) | `End(P⟨2⟩⊕P⟨−2⟩)` has degree −4 and a radical in degree 0 | gloss false; definition right | R06 |
| 5.1 functor Y | Varagnolo–Vasserot (4.8), Remark 4.9(a)–(c) | `Y_(L[1])=Y_L⟨−1⟩` because VV's `M[r]_i=M_(i+r)` | sound | none |
| 5.3 char 0 | Varagnolo–Vasserot §0; KLRAlgebras §4.3 | VV work over any char-0 k; `End L = k` | sound; mixedness not stated | C03 |
| 5.4 global-basis form | KacMoodyPartII §5.3 Checks | A₂: `{θ₁θ₂, θ₂θ₁}` on both sides | sound | none |
| 6.2 cyclotomic | A₁ with Λ=2; A₂ with Λ=ϖ₁ | `k[y]/y²`, Mat₂(k), 0; `P(21)/K=0` and `f₁f₂v=0` | sound | none |
| 7.2 basis theorem | Webster Prop. 2.7, Thm. 2.8 | free on `b_π`; faithful | matches | none |
| 7.3 B_s and Kronecker | Webster Prop. 2.14, Ex. 2.10 | `Π Q_e = (−1)^(hᵢⱼ)(u−v)^n`; middle loading gives IC of a line ∉ 𝒫_V | sound | none |
| 7.4 Crawley-Boevey | Webster §3.1, Thm. 3.5 | edges 0→i, `Q=u−v`; reduced quotient kills dots on the 0-strand | matches | none |
| Conventions, Q | binomial expansion | coefficient `(−1)^(hᵢⱼ+q)C(n,p)`; ends `tᵢⱼ`, `tⱼᵢ`; `n=0` gives `C 1` | sound | none |
| `geometricParameters_Q` | one-tactic simp | does not close; a genuine binomial identity | true | none |
| `finrank_repSpace` | one-tactic simp | closes | padding | C01 |
| 1.2 dimension formula | A₂, (12) and (21) | `d=0`, `d=1`; formula gives 0, 1 | sound | none |
| 0.5 localization | ℙ¹ with diagonal torus | `[ℙ¹]=([L₁]−[L₂])/(χ₂−χ₁)`, pushforward 0 | sound | C05 (sign convention) |
| Headline: Lusztig | as in 3.1–3.2 | algebra isomorphism holds; form clause false | partly false | R02 |
| Headline: geometric realization | as in 4.2–4.3 | images and intertwining wrong | false as pinned | R03, R04 |
| Headline: VV theorem | §5.2 route uses only algebra maps and γ | `μ=γ` on `θ_𝐢`, torsion-free | sound | none |
| Headline: cyclotomic, weighted | §§6.2, 8.2–8.4 | Webster Thm. 4.5, Cors. 4.7, 4.12 | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 1.2 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | partial flag schemes |
| 0.1, 0.3, 0.6, 2.3, 2.5, 4.4 | EtaleCohomologyFoundations §§F.1–F.8, F.2.7 | yes | yes | base change, duality, purity, Künneth |
| 0.1, 0.2, 0.4 | EtaleDualityAndPerverseSheaves §§1.2, 4.4 | yes | yes | Chern classes, flag bundles |
| 2.1 | EtaleDualityAndPerverseSheaves §§2.7, 2.10, 3.3 | yes | yes | full faithfulness; descent is this roadmap's own target |
| 2.2, 4.5, 8.1 | EtaleDualityAndPerverseSheaves §§5.3, 5.6, 5.10 | yes | yes | decomposition theorem |
| 2.2 | DeligneWeightsAndPurity §8.12 | yes | yes | |
| 2.6 | FourierDeligneTransform §§3.2, 3.4–3.6, 4.2 | yes | yes | |
| 3.2 | QuantumEnvelopingAlgebras §§1.0, 1.3a | yes | yes | |
| 3.5, 3.6, 6.2 | KacMoodyPartII §§1.2, 3.3, 5.2–5.6 | yes | yes | form dictionary in §5.4 |
| 3.7 | EtaleDualityAndPerverseSheaves §§3.5, 5.9 | yes | yes | |
| 4.3 | KLRAlgebras §§1.1, 1.3, Layer 2 | yes | partly | Layer 2 splitting (R04) |
| 5.1–5.5, 6.1–6.3, 7.1–7.3 | KLRAlgebras Layers 0, 3; §§4.2, 4.3, 5.1, 5.2, 6.1, 6.2 | yes | yes | |
| 3.5 | KLRAlgebras §§6.1, 6.2 | yes | yes | §6.1 gives `V(Λ)` at `v = q⁻¹`, §6.2 the map `x ↦ σ(x)v_Λ`; the *Needs:* line names only §6.1 |
| 5.3 | KLRAlgebras §§1.3, 4.3, 5.2 | yes | yes | §4.3: `End L = k`, simples unchanged by field extension; §5.2: `_𝒜f ≅ K₀(R)`; §1.3: `R(cQ) ≅ R(Q)`, `cᵢⱼ = cⱼᵢ = ±1` is the orientation sign |
| 7.2 | KLRAlgebras Layer 0 | yes | yes | §0.1 Demazure operators on `MvPolynomial (Fin n) k`, any commutative ring, for the same-label crossings |

- Source locators checked against the text: about 70 (Varagnolo–Vasserot about 30, Schiffmann about 22, Webster wKLR 9, Webster *Canonical bases* 6, Rouquier 8).
- Library declarations opened at the pin: `TauCeti.Half` (QuantumGroups/HalfAlgebra/Basic), `Module.finrank_pi_fintype`, `Module.finrank_linearMap`, and KLRAlgebras `KLRParameters.Q`, `Rel`, `klrGrading`, `KLRParameters.IsHomogeneous`.
- `#check @name` for all nine declarations, elaborated in one scratch file: the types agree with the README, and no section variable was lost (`finrank_repSpace` carries an unused `DecidableEq`).
- Elaboration: only `sorry` and five deprecation warnings (C04).
- Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Cross-roadmap citations resolved: 34 section citations across 9 roadmaps on main, all found. "MacPherson §1" (README line 214) means §1 of the Goresky–Kottwitz–MacPherson paper, not a roadmap.
- Downstream use: VV theorem over K, 8 clauses: quiver → `LooplessQuiver`; Q → `geometricParameters`; R(ν) → KLRAlgebras §1.1; γ → KLRAlgebras §5.1; 𝐁 → §3.2 or KacMoodyPartII §5.3; # → Conventions and KLRAlgebras §4.3; indecomposables → KLRAlgebras §4.2; K → §5.3.
- Downstream use: `isMixedGrading_klrGrading`, 5 clauses: R(ν) → `KLRAlgebra`; Q → `geometricParameters`; grading → `klrGrading`; mixed → `IsMixedGrading` (§4.5); any char-0 K → §5.5 only (C03). Geometric realization, 4 clauses: δZ_V → §§0.6, 4.1; generators → §4.2 (R03); intertwining → (R04); grading → §§1.4, 4.1.
- Overlap check: read KLRAlgebras, CyclotomicHeckeAlgebras, TensorProductAlgebrasAndKnotHomology, TwoKacMoodyAlgebras, KacMoodyPartII, EquivariantIntersectionTheory and QuiverRepresentationsPartII. Results: geometric realizations are excluded by KLRAlgebras, so this roadmap owns them; weighted KLR algebras are excluded by TensorProductAlgebrasAndKnotHomology except as consumed input, so this roadmap owns them; CyclotomicHeckeAlgebras consumes §§3.6, 5.4, 6.1–6.2. EquivariantIntersectionTheory §2.1 owns equivariant Chow groups through mixed spaces, a different object; this roadmap builds its own mixed spaces concretely. Nothing is owned twice.

Source independence: 15 sampled passages plus 7 further passages (§§0.2, 1.3, 2.7, 3.6, 5.5, 8.3, the `IsMixedGrading` docstring) compared with 5 sources; no shared wording beyond forced formulas. Largest share is Varagnolo–Vasserot, about 63 of about 180 source mentions. Contents compared with Varagnolo–Vasserot §§1–4 and Schiffmann Lectures 1 and 3: independent. Layers 0–5 interleave both sources, and the order 3 → 4 → 5 is forced by the *Needs:* lines of §§4.1, 5.1 and 5.2.

Research link: Layers 4–6 are Varagnolo–Vasserot 2011 and Rouquier 2012's proof of the Khovanov–Lauda conjecture. §6.2 and Layer 8 are the geometric input to Webster 2015 Thm. 8.7 and Webster 2019 Cor. 4.12, consumed by CyclotomicHeckeAlgebras (Ariki's theorem) and TensorProductAlgebrasAndKnotHomology. This rests on the README and on Webster's texts.

Scope: mainstream mathematics — Varagnolo–Vasserot, J. reine angew. Math. 659 (2011); Lusztig, J. Amer. Math. Soc. 4 (1991); Webster, Compos. Math. 151 (2015), all verified in Webster's bibliographies. Rouquier, Algebra Colloq. 19 (2012), and Webster, Doc. Math. 24 (2019), are as given in the README. None of the sources is by the pull request's author.

## Not verifiable

- Lusztig 1991 and 1993, Grojnowski–Lusztig, Chriss–Ginzburg, BBD, GKM and Bernstein–Lunts: not read. They are cited through other sources and none of them is a sampled locator.
- Schiffmann arXiv v1: the sources service fetched v2. Every cited number exists in v2, but I could not compare it with v1.
- The venues of Rouquier 2012 and Webster 2019 do not appear in the arXiv texts.

## Source issues

- **Misprint** in Schiffmann2009 at (1.34), p. 19: additivity is written with the same term `{P, Q}` twice; it should be `{P, Q} + {P′, Q}`; affects nothing.
- **Misprint** in Schiffmann2009 at §1.3, p. 9: the pair `N ⊂ M` is given `dim M = β`, `dim N = α + β`; the dimensions are swapped (`dim M = α + β`, `dim N = β`, as `p₁` shows); affects nothing.

## For the human reviewers

- none
