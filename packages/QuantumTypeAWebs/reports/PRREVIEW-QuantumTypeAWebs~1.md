# Review of QuantumTypeAWebs (pull request #6767 at 8aadf14)

**Verdict:** needs changes

**Summary.** Changes are needed, all of them small. The Summary states the skew Howe functor as fully faithful on Lusztig's `U̇(gl_m)` restricted to the N-bounded weights, where §5.1 proves it only on the N-bounded quotient; and `Suggested.lean` carries a `set_option` and two definitions whose bodies contain `sorry`. The mathematics of the layers held up under every check I made, including the warning about the proof of Brundan's Theorem 8.3. There are four small corrections and two format notes, none blocking, and three facts for the human reviewers.

## R01 (P2) — The Summary's skew Howe statement is false on `U̇(gl_m)` itself; it holds on the quotient by the weights outside `[0, N]^m`

A reader of the Summary is told (lines 24–26 of the README) that "ladders give a fully faithful functor, constructed through τ_N⁻¹, from Lusztig's idempotented U̇(gl_m), restricted to the N-bounded weights [0, N]^m, to OWeb_N over ℚ(q)". Read as written, the domain is the full subcategory of `U̇(gl_m)` on those weights, and on it the functor is not faithful.

Take `m = 2`, `N = 2`, `λ = (2, 0)`. The element `FE1_(2,0)` of `1_λ U̇(gl_2) 1_λ` is nonzero, because `U̇1_λ` has the triangular basis `u⁻1_μu⁺`. Its image is zero, as the last Check of §5.1 itself computes ("Φ(FE1_(2,0)) = 0"), since `E1_(2,0)` has target `(3, −1)`. §5.1 has it right: its domain is `U̇^N_b(gl_m)`, the full subcategory on N-bounded weights of the quotient `U̇^N(gl_m)` by the idempotents `1_λ` with `λ ∉ [0, N]^m`.

The smallest change is in the Summary: "from the quotient of Lusztig's idempotented U̇(gl_m) by the idempotents of the weights outside [0, N]^m, restricted to the N-bounded weights". The Layer 5 line of *Scope and ownership* is unaffected.

## R02 (P2) — `Suggested.lean` contains a `set_option`

Line 44 of `Suggested.lean` reads `set_option autoImplicit false`. The acceptance file is to elaborate under the defaults, with no `set_option` of any kind, so that every statement in it means the same in the library.

The line is not needed. A copy of the file without it elaborates with the same eight `sorry` warnings and no other message. Delete the line.

## R03 (P2) — The coproduct and counit of `O_q(n)` are definitions whose bodies contain `sorry`

`Oq.comulAlgHom` and `Oq.counitAlgHom` (lines 189–198 of `Suggested.lean`) pass `fun _ _ _ => sorry` to `RingQuot.liftAlgHom` as the proof that the map on the free algebra respects the relations (3-5). That proof is a target of §3.1 ("Make it a bialgebra"), but as written it has no name and no statement: an implementer cannot discharge it without editing two definitions, and `Oq.comul_coassoc` is stated about a term built on the hole.

The obligation is true, so the repair is one of form. For `n = 2` with `a, b, c, d = x_(1,1), x_(1,2), x_(2,1), x_(2,2)` the relations are `ab = q ba`, `ac = q ca`, `bc = cb`, `ad − da = (q − q⁻¹) bc`, and the coproduct respects them (it is the coaction check `(1 − q²) bc + q (ad − da) = 0` of §3.2). The counit respects the second relation because `δ_(i,l) δ_(k,j) = 0` when `i > k` and `j > l`.

State the two facts as theorems of their own and use them, for example

    theorem Oq.comul_respects (n : ℕ) ⦃a b : FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n)⦄
        (h : OqRel n a b) :
        FreeAlgebra.lift _ (fun p => ∑ j, Oq.x n p.1 j ⊗ₜ Oq.x n j p.2) a =
          FreeAlgebra.lift _ (fun p => ∑ j, Oq.x n p.1 j ⊗ₜ Oq.x n j p.2) b := by
      sorry

and likewise for the counit, with `⟨FreeAlgebra.lift …, Oq.comul_respects n⟩` in the definition. The definitions then have real bodies and the two obligations are named targets.

## C01 — Layer 3 says it follows a source

The opening of Layer 3 (line 457) says: "It follows Brundan's paper, whose numbering is cited throughout." A roadmap's arrangement is its own, and this sentence tells a reader the opposite of what the layer does.

The layer is not arranged as the paper is. §3.3 joins the q-Schur algebra of Brundan's §4 with the category of his §5. §3.7 takes Lemma 4.6 and Theorem 4.7 from his §4 and Theorem 5.4 from his §5, and places them after the presentations of his §6. §3.6 has no counterpart there, and §3.8 joins his §7 with Theorem 8.1. The proofs of Theorem 4.7 and of the truncation are the roadmap's own. "Brundan's numbering is cited throughout" says what is true.

## C02 — The two §6.4 declarations of `Suggested.lean` mirror README Checks, and one is an admitted `example`

Lines 222–234 state the Hopf-link value as an `example` closed by `sorry`, and `jimboTrace_one_colour`, the case `N = 1`. Both are Checks of §6.4 written again in Lean. An admitted example tests nothing, and a boundary case asks an implementer for nothing that the README's Check does not.

Both statements are true at the pin. The first follows from `TauCeti.KnotTheory.jimboWeightedTrace_skein` with `b = σ₁`, `c = 1` and `TauCeti.KnotTheory.jimboWeightedTrace_sigma_two`. The second holds because with one colour every generator acts by `q` and the weight is `1`. Neither closes with one tactic (`rfl`, `simp`, `exact?`). The smallest repairs: give the Hopf-link statement a name as a `theorem`, or leave it to the README; and mark `jimboTrace_one_colour` as a sanity check in its docstring, or leave it to the README as well.

## C03 — `Oq.free` holds for any free module, so it does not test the relations

`Oq.free` (line 211) states `Module.Free (LaurentPolynomial ℤ) (Oq n)`. The zero algebra and the commutative polynomial ring both satisfy it, so a wrong sign or a wrong power of `q` in `OqRel` would pass. §3.1's target is sharper: the normally ordered monomials (3-10) are a basis.

That target is statable now, since the monomials are products of the `Oq.x n i j`. It would say that the family of normally ordered monomials is linearly independent and spans, or that the degree-2 part of `Oq 2` has rank 10, the value in §3.1's Check. If the weak form is meant only as a sanity check, the docstring would say so.

## C04 — *Downstream consumers* says EquivariantGlNLinkHomology consumes this roadmap, and that roadmap does not

The section (line 1776) says that functorial link homology, "as in EquivariantGlNLinkHomology, consumes the integral oriented web category, closed-web evaluation and the crossings of Layer 6". The README of EquivariantGlNLinkHomology on main names neither this roadmap nor SpidersAndWebs nor a web category. Its *Scope and ownership* lists the HOMFLY polynomial of braid closures and its `sl(N)` specializations as already in the library.

Say what is the case: that Layer 6's ladder expansions are the decategorified crossing complexes, and that a comparison with the Euler characteristics of that roadmap would use them. The sentence about Foams' *Downstream consumers* is accurate as it stands.

## N01 — Three citations are missing from *Needs* lines or the supplier table

§5.1's *Rungs* route uses SpidersAndWebs §5.2 (the identification of weight spaces), and §6.2(9) uses the rungs of SpidersAndWebs §2.3; neither is in its *Needs* line or in the table. §3.7 and the Layer 3 *Dependencies* list QuantumGroupsAtRootsOfUnity §1.1, which the table row for that roadmap omits.

## N02 — Docstrings in `Suggested.lean`

`eraseZeroWord_append`, `eraseZeroWord_eraseZeroWord` and the two instances on `Oq` have no docstring. The module docstring says which carrier Layers 1–2 and 4–6 lack, but for the rest of Layer 3 it says only that it is "specified in the README". One clause would do: the q-Schur algebra needs a `Coalgebra` structure on the degree-`r` part of `Oq n`, whose axioms are themselves targets.

## Verified sound

Adversarial table. "Numeric" means exact rational arithmetic on the bases `x_S` of `Λ^k`, with SpidersAndWebs §1.2's `M` and `M′`, for `N = 2, 3, 4` at `q = 2` and `q = 3/5`.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 rank and erasure | merge `1,2→3` at `N = 3, 2`; merge `0,2→2`; `1↑1↑ → ∅` | rank 3 yes, rank 2 no; erasure is `id [2↑]`; weights 2 and 0 | sound (three proved examples elaborate) | none |
| §1.1 relation 7 | all `0 ≤ k, l, r, s ≤ N` under `Γ_N`, numeric | `E^(r)F^(s) = Σ_t [k−l+r−s choose t] F^(s−t)E^(r−t)` in every instance | sound | none |
| §1.1 relation 8 | `(k, l) = (1, N−1)`, `r = s = 1`; `N = 2` | `EF − FE = [2−N]`; at `N = 2`, `R` = turnback, rank ≤ 1; variant `id − R = [2−N]T` gives rank 4 | sound | none |
| §1.1 relation 10 | `φ_k ≫ ψ_k`; `N = 2, k = 1` | bigon value `[N−k choose N−k] = 1` | sound | none |
| §2.1 construction | `N = 2`, `k = l = 1`; circle; theta | `M′(x₁x₂) = q⁻¹x₁⊗x₂ − x₂⊗x₁`; `M∘M′ = q + q⁻¹`; `[k+l choose k][N choose k+l] = [N choose k][N−k choose l]` | sound | none |
| §3.1 `O_q(n)` | `n = 2`; coproduct and counit on each relation | `ab = q ba`, `ac = q ca`, `ad − da = (q−q⁻¹)bc`; `η(v₁)²`: `ac − q ca = 0`; counit: `δ_(i,l)δ_(k,j) = 0` | sound; equals Brundan (3.5)–(3.6) and `OqRel` | R03 |
| §3.2 exterior algebra | `n = 2` | `η(v₁v₂) = v₁v₂ ⊗ (ad − q cb)`; `c` has `q⁻¹` on `v₂⊗v₁ + q v₁⊗v₂`, `−q` on `v₂⊗v₁ − q⁻¹v₁⊗v₂` | sound | none |
| §3.4 Hecke algebra | `τ = −T`; `r = n = 2` | `(τ+q)(τ−q⁻¹) = (T−q)(T+q⁻¹)`; rank `8·1 + 2 = 10` | sound | none |
| §3.5 presentations | Brundan (1.3) against relation 7 | `r = c`, `s = d`: `[a−b+c−d] = [k−l+r−s]`; `d ≤ a`, `c ≤ b+d` are `s ≤ k`, `r ≤ l+s` | sound | none |
| §3.6 conventions | `E ↦ qK⁻¹E`, `F ↦ q⁻¹FK`; split; Baumann | `Δ(E^B) = E^B⊗K⁻¹ + 1⊗E^B`; `E^B x_(i+1) = x_i`; `q^(−ab)(−q)^inv = (−1)^(ab)(−q)^(−ℓ)`; `T = q⁻¹τ` | sound | none |
| §3.6 route | `τ₁` on `V ⊗ V` | `q⁻¹ − M′M`: `x₁⊗x₂ ↦ x₂⊗x₁`, `x₂⊗x₁ ↦ x₁⊗x₂ + (q⁻¹−q)x₂⊗x₁` | sound; equals Brundan (1.5) | none |
| §3.7 truncation and the ⚠ | `μ = κ = (1,1)`; base case and induction | `Row = 2`, `Std = 1`; `F_n^(a)` raises the weight outside the first `n` coordinates; four-lemma step | sound; the source prints Row | source issue |
| §3.7 fields to `A` | complex of finite free modules over a local ring | after splitting, both maps vanish mod `𝔪`; middle homology mod `𝔪` is the residual middle term | sound; Stacks 00MT is the splitting | none |
| §3.8 truncation | `(1,1,1)`, `N = 2`; content `(1, N−1)` | `2² + 1² = 5`, and `6` with shape `(3)`; shapes `(N)`, `(N−1,1)` only | sound | none |
| §3.9 integral realization | `N ≥ 2`, `(1,1)` | rank `1 + 1 = 2`; with Row, `1 + 2² = 5` | sound | none |
| §4.1 restriction | `N = 2`, `2↑ → ∅` | `Hom_(gl_2) = 0`, `Hom_(sl_2) = 𝕜` | sound | none |
| §4.2 images of generators | sign of `τ_N(s_(k,N−k))` | `q^(−k(N−k))(−q)^(inv(Jᶜ,J)+inv(J,Jᶜ)) = (−1)^(k(N−k))` | sound | none |
| §4.3 localization | `σ_(a)`, numeric; flip; ranks | `(−1)^(a(N−a))F^(N−a)1_(N,a)` is the flip; `Δ(E)(d⊗x) = d⊗Ex`; `R = r = 2`; `N = 2`, `n = 3`: `5 = 4 + 1` | sound | none |
| §4.4 presentation theorem | Orzech step; zero ring; `N↑ → ∅` | surjection `𝕜^r → 𝕜^r` injective; `0` versus `𝕜` | sound | none |
| §4.5 completions | `λ = ν + d·(1,…,1)`; `q = i`, `N = 2` | top weight `λ` of multiplicity one; `[2] = 0` | sound | none |
| §5.1 and the Summary | `m = N = 2`, `λ = (2,0)` | `FE1_(2,0) ≠ 0` in `U̇(gl_2)`, image `0`; `[E,F]1_(2,0) = [2]` | §5.1 sound; Summary false as written | R01 |
| §5.2 upward webs | SpidersAndWebs §6.1's relations | bigon removal, square switch, associativity are relations 4, 7, 3 | sound | none |
| §6.1 crossings | `k = l = 1`; all `1 ≤ k, l ≤ N`, numeric | `β = q − ms`, `β⁻ = q⁻¹ − ms`, product `1`; `β ≫ β⁻ = id`; the form `Σ(−q)^(−b)F^(a)E^(b)` is equal | sound | none |
| §6.2 braiding and twist | pitchfork and twist, numeric; `c = τ∘D∘Θ` on `V ⊗ V` | pitchfork holds; `mββ = q^(−2kl)m`; `c(k) = k + k(N−k)`; same matrix as `Γ_N(β_(1,1))`; kink `q[N] − [N−1] = q^N` | sound | none |
| §6.3 Jimbo R-matrix | `jimboGenerator`; weight | correction on `w j > w k`; colours `N−i > N−j` for `i < j`; `q^(N−1−2(N−j)) = q^(2j−N−1)` | sound | none |
| §6.4 braid closures | Hopf link; `N = 1`; normalization | `[N]² + (q−q⁻¹)q^N[N]`; `q⁻²·q² = 1`; GeometricTopology §4.6 has `q^(−N w)tr_N/[N]` | sound | C02 |
| `Oq.free` | zero module; commutative polynomial ring | both free | true, weak | C03 |

Supplier citations of the sections the change adds:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | Foams §§0.7, 0.9 | yes | yes | zero-label erasure of closed webs; `WebExpr`, `WebDiagram`, closures |
| 1.1 | SpidersAndWebs §§0.1–0.3 | yes | yes | monoidal `Free`, `tensorIdealSpan`, `Pres_R(Σ, ρ)` |
| 1.1 | TemperleyLieb §§7.2, 8.1 | yes | yes | descent of rigid and pivotal structures; `Mat_` extension |
| 1.1 | Foams §0.9 | yes | yes | |
| 1.2 | SpidersAndWebs §0.3 | yes | yes | base change of presentations |
| 2.1 | SpidersAndWebs §§0.4, 1.2, 1.3 | yes | yes | `FGPHopfModuleCat`; `M`, `M′`, `p_k`; `FundRep_R(GL_n)` |
| 2.2 | PivotalSpherical §2.1 | yes | yes | scalar traces over a ring |
| 3.2 | SpidersAndWebs §1.2 | yes | yes | relations `x_j x_i = −q x_i x_j`, basis `x_S` |
| 3.5 | SpidersAndWebs §0.3 | yes | yes | upward presentations and base change |
| 3.6 | QuantumEnvelopingAlgebras §§1.2, 3.1 | yes | yes | Hopf structure; integral form |
| 3.6 | SpidersAndWebs §§1.2, 1.3 | yes | yes | |
| 3.6 | QuantumGroupsAtRootsOfUnity §§1.3, 3.2, 4.2 | yes | yes | `End Δ = k`, Weyl character; complete reducibility; dimension count |
| 3.6 | SchurWeyl §7.2 | yes | yes | RSK for nonnegative integer matrices; the roadmap RepresentationTheory/SchurWeyl |
| 3.7 | QuantumEnvelopingAlgebras §4.1 | yes | yes | `V_A(λ) = U_A^- · v_λ` |
| 3.7 | SpidersAndWebs §§1.2, 1.3 | yes | yes | `Λ^k = Δ(ε₁+⋯+ε_k)`, tilting |
| 3.7 | QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 4.2, 4.3 | yes | yes | universal property, `Hom(Δ, ∇)`, `Ext¹ = 0`, over every field and `q` |
| 3.7 | SchurWeyl §7.2 | yes | yes | the roadmap RepresentationTheory/SchurWeyl |
| 3.8 | SchurWeyl §7.2 | yes | yes | the roadmap RepresentationTheory/SchurWeyl |
| 4.1 | QuantumEnvelopingAlgebras §§1.1–1.2, 3.1–3.2 | yes | yes | `lift`; integral forms |
| 4.1 | SpidersAndWebs §§1.2–1.3 | yes | yes | weight preservation for both data, every `A`-algebra |
| 4.2 | SpidersAndWebs §§2.1, 3.1, 3.3 | yes | yes | tags and the sign `(−1)^(k(n−k))`; equivalence over every `A`-algebra |
| 4.3 | SpidersAndWebs §§3.2, 3.3 | yes | yes | double ladder basis of the upward Hom modules |
| 4.4 | SpidersAndWebs §§1.3, 2.4, 3.2, 3.3 | yes | yes | `TL(R, −δ) ⥤ Sp_R(SL₂)` |
| 4.4 | TemperleyLieb §§4.1–4.2 | yes | yes | |
| 4.5 | SpidersAndWebs §1.3 | yes | yes | `FundRep_k` inside `Tilt_q` |
| 4.5 | TemperleyLieb §§7.1, 8.1 | yes | yes | recognition criterion for `Karoubi (Mat_ C)` |
| 4.5 | QuantumGroupsAtRootsOfUnity §§8.1, 8.2, 8.4 | yes | yes | `Tilt = Rep` at `ℓ = ∞`, with `q = ±1` in characteristic 0 |
| 5.1 | SpidersAndWebs §§5.1, 5.3, 5.4 | yes | yes | bijection for equal totals only |
| 5.1 | QuantumEnvelopingAlgebras §5.3 | yes | yes | `U̇_A` generated by divided powers |
| 5.2 | SpidersAndWebs §§0.3, 6.1 | yes | yes | upward `Web_R(GL_N)` |
| 5.2 | TemperleyLieb §7.1 | yes | yes | |
| 5.2 | QuantumGroupsAtRootsOfUnity §8.1 | yes | yes | |
| 6.2 | SpidersAndWebs §§1.2, 1.3, 3.2, 3.3, 5.5, 6.2 | yes | yes | braiding over `A[s]`, `sⁿ = q`; super webs with Remark 3.21 |
| 6.2 | QuantumGroupsAtRootsOfUnity §§2.1–2.3 | yes | yes | `c = τ∘D∘Θ`; twist `q^((λ, λ+2ρ))`; `L = 1` for `GL_n` |
| 6.3 | TypeAHeckeAlgebras §§1.1, 2.4 | yes | yes | `jimboWeight q a = q^(N−1−2a)` |
| 6.4 | TypeAHeckeAlgebras §§1.1, 2.4 | yes | yes | `jimboTrace = [N]·` Ocneanu invariant, `z = q^N/[N]` |
| 6.4 | GeometricTopology §4.6 | yes | yes | substituted `P_L = q^(−N w)tr_N/[N]` |

- Source locators checked against the text: about 120, in Brundan (arXiv v4), CKM, TVW, Elias, Queffelec–Sartori, LTV (HAL copy), Baumann, Stacks 00MT and Wang–Wojciechowski.
- Library declarations opened at the pin f98bd9c: 33, among them `TauCeti.WebExpr` (KnotTheory/Foam/WebExpr/Basic.lean:81), `TauCeti.KnotTheory.jimboGenerator` (KnotTheory/Jimbo/Basic.lean:95), `TauCeti.KnotTheory.jimboWeight` (KnotTheory/Jimbo/Enhancement/Basic.lean:57), `TauCeti.MarkovBraid.homflySpecialization_homfly` (KnotTheory/Homfly/Existence.lean:291), the Hecke relations (Algebra/TypeAHeckeAlgebra/Finite.lean:98).
- Cross-roadmap citations resolved on main: 37 rows above, plus ModularSchurWeyl, DiagrammaticCoherence Layers 7–8, QuantumGroupsAtRootsOfUnity §10.2 and TypeAHeckeAlgebras §4.7 in *Scope and ownership*.
- No monoidal structure on `CategoryTheory.Free` exists in the pinned Mathlib or Tau Ceti, so the docstring's reason for not stating `OWeb_N` holds.
- Automatic checks: three flagged `Suggested.lean` (the `set_option`, R02; `sorry` in two definitions, R03; the admitted example, C02). The targeted build passes.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings and nothing else. `#check @name` on the declarations agrees with the README statements; no binder is lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on `eraseZero_flip`, `Oq.free`, `Oq.comul_coassoc`, `jimboTrace_one_colour` and the Hopf-link example: none closes.
- Dependency check: `depcheck: 39 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Downstream use: integral presentation theorem (Summary; §4.4), 5 clauses: commutative `A`-algebra `𝕜` → *Conventions*; `OWeb_N(𝕜)` → §1.1; `Γ_N` → §2.1; `FundRep_𝕜(GL_N)` → SpidersAndWebs §1.3; equivalence of `𝕜`-linear pivotal categories → §4.4 with `TauCeti.PivotalCategory`. Not statable at the pins (no monoidal `Free`); the docstring says so.

Downstream use: HOMFLYPT comparison (Summary; §6.4), 4 clauses: `MarkovBraid` β → `TauCeti.MarkovBraid`; `P_1(β)` → §6.4 through §§6.1–6.3; `ι : A → RatFunc ℚ` → Mathlib; equality with `homflySpecialization ℚ N (β.homfly ℚ)` → `TauCeti.MarkovBraid.homflySpecialization_homfly` and `TauCeti.MarkovBraid.map_jimboTrace`. The web side is not statable at the pins.

Downstream use: upward webs and the q-Schur category (Summary; §5.2), 4 clauses: `Schur_q^N(𝕜)` → §§3.5, 3.9; `OWeb_N^+(𝕜)` → §4.3; `ι_N` → §4.3; isomorphism over every `𝕜` → §4.3 with base change (§§1.2, 3.8).

Overlap check: read SpidersAndWebs, TwoKacMoodyAlgebras and EquivariantGlNLinkHomology on main, TensorProductAlgebrasAndKnotHomology at its open head, and TypeAHeckeAlgebras §4.7; the upward `gl_N` web category is owned by SpidersAndWebs §6.1 and cited from §5.2; the commutant statement of TypeAHeckeAlgebras §4.7 is over ℂ for `sl_r` and is a different statement from §3.6; nothing else shared. The open revisions of SpidersAndWebs and QuantumGroupsAtRootsOfUnity were not available as files, so ownership against them was not checked beyond the overlap facts, which list no dropped id.

Source independence: 16 passages compared with 8 sources, none shared (the closest is the route of §3.5 beside the closing paragraph of Brundan's §8, 6 consecutive words); largest share Brundan, 67 of 122 locators; contents compared with Brundan (arXiv v4, §§2–8): independent, see C01. The published version of Brundan could not be read.

Research link: Layers 1–5 state the web presentation theorems of Cautis–Kamnitzer–Morrison (2014), Tubbenhauer–Vaz–Wedrich (2017), Elias (2015) and Brundan (2025) integrally for `gl(N)`; Layer 6 gives the coloured `gl(N)` link invariants and HOMFLYPT specializations that functorial `gl(N)` link homology decategorifies to. Rests on the README's sources, which I read.

## Not verifiable

- Brundan, published version (Pacific J. Math. 336): not readable legally; the DOI's landing page is not an open copy. Statements were checked in arXiv v4. The page numbers (pp. 66, 68–69, 85–87, 90, 98, 102, 109, 110) were not checked.
- Brundan's equation numbers (2-2), (4-10)–(4-13), (4-15) and "the display after (5-5)": arXiv v4 numbers these (2.3), (4.11)–(4.14), (4.16) and (5.6). The shift is uniform, which fits a display left unnumbered in print; I could not confirm it.
- LTV, pp. 290–291 and p. 315: Definition 3B.1 and §6G(i) were read in the HAL copy, which has other page numbers.
- Brundan 2006, Dipper–James 1986, Donkin 1998, Brundan–Stroppel 2024, Andersen–Stroppel–Tubbenhauer 2018, Murakami–Ohtsuki–Yamada 1998, Lusztig 1993 and Manin 1988: cited through Brundan, TVW or LTV; not opened. No statement of the roadmap rests on them alone.

## Source issues

- **Error** in Brundan at the proof of Theorem 8.3, arXiv v4 p. 33: the source says the multiplicities of the standard and costandard sections are the numbers of row tableaux; it should be the numbers of semistandard tableaux; affects the proof.
- **Misprint** in Brundan at the proof of Theorem 8.3, arXiv v4 p. 33: the source gives the dimension of the left side as a sum over all partitions of `r`, and writes the second multiplicity for the wrong module; it should be the sum over `κ₁ ≤ n`, and the module of `λ`; affects nothing.
- **Misprint** in Brundan at the proof of Theorem 4.7, arXiv v4 p. 17: the source writes the sign exponent with the length of an unbound `x`; it should be the summation variable `w`; affects nothing.

## For the human reviewers

- Not tested: Brundan's paper carries 67 of the README's 122 source locators. Its published text could not be read; wording and arrangement were compared with arXiv v4 only.
- Licence: [Baumann] is an unpublished preprint on its author's page, used as a dictionary of conventions in §3.6. [WW] (arXiv:2610.29748) is a preprint, cited once in *Scope and ownership*.
- Scope: the README ends with a `## Contributors` section naming three people, and the description asks for expert review of Layer 3 and of §4.3.
