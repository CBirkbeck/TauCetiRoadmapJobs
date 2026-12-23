<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43645#issuecomment-7993450017 -->
Review (claude) of 54d9647

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources (Lus03, Spa25, BDT20, DWZ08, BW25, AGKRRV, FR25, Ber21, DG16), none shared beyond what the mathematics forces (the longest common run is the eight words naming the functors of AGKRRV §1.4.2); largest share DWZ08, 42 of about 186 locators; contents compared with DWZ08: independent (Layer 5 alone draws on it; its twelve sections regroup DWZ08 §§2 to 8 with BW25, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) "`(Q, W)` is reduced exactly when `A_triv = 0`" is false for a loop in characteristic 2

   An implementer who takes this sentence of §5.6 (the last sentence of the definition paragraph, line 1063) as the working criterion gets a different class of reduced quivers with potential from the one defined two lines above it. Take one loop `x` over a field of characteristic 2 and `W = x²`. Then `W^{(1)} = 0`, and `∂_x W^{(2)} = 2x = 0`, so `A_triv = 0`. But `k⟨⟨Q⟩⟩ = k[[x]]` is commutative, `{U, U} = 0` (the first Check of §5.1), so `x²` is not cyclically equivalent to `0` and `(Q, W)` is not reduced. The layer allows loops and every field, and §5.7 itself uses this very example to show that the reduced part is not defined in characteristic 2.

   The equivalence holds when `Q` has no loops (the cyclic class of `W^{(2)}` is then given by the coefficients `c_{ab}` on the unordered pairs of opposite arrows, and `∂_a W^{(2)} = Σ_b c_{ab} b`) and when `char k ≠ 2`. The smallest change is to add that hypothesis to the sentence and to record the instance as a negative Check: "when `Q` has no loops or `char k ≠ 2`; in characteristic 2 the loop `x` with `W = x²` has `A_triv = 0` and is not reduced". The repaired sentence is true on the instance: the hypothesis fails there.

2. **F02** (P2) The splitting theorem for quivers with loops over a field of characteristic other than 2 is given the status "cited", and no cited source states it

   §5.7 (lines 1084 to 1094) states existence and uniqueness of the splitting for every quiver with potential with loops over every field of characteristic `≠ 2`, and marks it "cited". The sources cover less. Derksen, Weyman and Zelevinsky exclude loops in their definition of a quiver with potential (DWZ08, condition (4.1); DWZ08 line 531), and Theorem 4.6 is for those. Brown and Wemyss work over `ℂ` and say that an algebraically closed field of characteristic zero would do (BW25, §1.8; BW25 line 442); their Theorem 4.5 is for the `d`-loop quiver. For several vertices with loops, or a field that is not algebraically closed, or positive odd characteristic, the README offers one clause ("the proof of DWZ08, Theorem 4.6 applies once the quadratic part on the loops at each vertex is diagonalized"). Conventions item 8 says a cited theorem is one the literature proves; this one has no locator, and the reduced part with loops (§5.7), mutation with loops (§5.8, last sentence of the definition) and the last clause of the corank statement (§5.12, second bullet, and the fourth bullet of the Summary) all rest on it.

   I believe the statement is true: over `ℝ` with one loop, `x² + x³` splits through `x ↦ x(1 + x)^{1/2}`, and `x²` and `−x²` are inequivalent trivial parts with the same (empty) reduced part, as the statement predicts. But a dictionary cannot rest three definitions on an assertion that neither a source nor a target carries. The smallest change keeps the filed generality: in §5.7, separate what is cited (no loops, any field: DWZ08, Theorem 4.6; `d` loops over an algebraically closed field of characteristic `0`: BW25, Theorem 4.5) from the remaining case (loops, `char k ≠ 2`), and state that case as a target of §5.7 with its route (diagonalize the quadratic form on the loops at each vertex, then DWZ08, Lemmas 4.7 and 4.8 for existence and Propositions 4.9 and 4.10 for uniqueness, each checked without condition (4.1)) and its *Needs:*; or name a source that states it. The Scope paragraph's "the splitting theorem … cited" then says "cited without loops; proved here with loops".

3. **F03** (P2) §6.3 defines singular support of a non-constructible object only for D-modules, so `Shv_N(Y)` in the Betti and étale contexts is left between two readings that give different categories

   `Shv_N(Y)` is "the full subcategory of objects with `SS ⊆ N`" (line 1345), but `SS(F)` is defined for constructible étale complexes and for Betti sheaves by reference, and extended to all objects only for D-modules ("the union over compact subobjects", which is not a notion for an object of a DG category). For `F ∈ Shv(X) = Ind(Shv(X)_constr)` there are two natural readings: the ind-completion of the constructible objects with `SS ⊆ N`, or the objects whose perverse cohomology sheaves are filtered colimits of perverse sheaves with `SS ⊆ N`. AGKRRV take the second (§E.5.4; AGKRRV line 14456), call the first `Shv_N(Y)^access` (§E.5.5), and show that they differ: for `Y = ℙ¹` and `N` the zero section the first is `IndLisse(ℙ¹)`, modules over `e[η]/η²` with `η` in degree 2, and it is not `QLisse(ℙ¹)` (§E.2.6 and Example E.5.6; AGKRRV lines 14292 to 14303 and 14486). The README's own text points both ways: the bullet "`Shv_{0}(X) = QLisse(X)`" is the second reading, while the first Check ("the lisse objects (ind-local systems)") and the Check of §7.4 read as the first. `Shv_Nilp(Bun_G)`, the category the spectral action of §7.6 acts on, is defined through this section.

   The smallest change is one sentence in §6.3: "for `F ∈ Shv(X)`, `SS(F) ⊆ N` means that every perverse cohomology sheaf of `F` is a filtered colimit of perverse sheaves with singular support in `N` (AGKRRV, §E.5.4); `Ind(Shv_N(X)_constr)` is in general a proper full subcategory (AGKRRV, §E.5.5 and §E.2.6)", the same form for D-modules in place of "compact subobjects", and "`QLisse`" for "ind-local systems" in the two Checks, with `ℙ¹` as the Check that separates the readings. On `ℙ¹` the repaired definition gives `QLisse(ℙ¹)`, in agreement with the bullet.

4. **F04** (P2) The stack `LS_Ǧ` of de Rham local systems, on which the spectral action and the enhanced Whittaker coefficient are defined, is stated nowhere

   §7.5 says that `LS^restr_H` "maps to the stack `LS_H` of de Rham local systems" (line 1570), §7.6 defines a spectral action as an action of `QCoh(LS_Ǧ)` with "the tautological vector bundle `V_x` on `LS_Ǧ`", and §7.7 defines `coeff^enh : D(Bun_G) → QCoh(LS_Ǧ)`. No section of this roadmap defines `LS_H`, no *Needs:* line or supplier contract cites one, and I found no roadmap on main or among the open ones that states the de Rham moduli stack of local systems on a curve (the matches for it on main are p-adic de Rham local systems, a different object). The filed text lists "De Rham local system" among the notions these definitions need and asks that a notion nobody states be stated here, in a section of its own before its first use. As it stands the statement of Færgeman and Raskin that the roadmap is written to make statable (clause list under "Verified sound") cannot be written.

   The repair a design can make: plan the definition as a section of Layer 7 placed before §7.5's use (or as the opening definition of §7.5), "for `X` of finite type over `k` of characteristic `0` and an algebraic group `H`, `LS_H(X)` sends `S` to the space of right t-exact symmetric monoidal functors `Rep(H) → QCoh(S) ⊗ D(X)`" (AGKRRV, §4.1.1; AGKRRV line 2398), with `V_x` the composite with the `!`-fibre at `x`, and cite it on the *Needs:* lines of §§7.5 and 7.6. Tested on `X = pt`: it gives `pt/H`, the value the first Check of §7.5 gives for `LS^restr_H`.

**Summary.** The design is careful and almost all of it survives recomputation: every Check I evaluated in Layers 1 to 5 and 7 gives the stated value, every cited supplier section exists and every pinned declaration resolves. Four points must be repaired before it is accepted: one sentence of §5.6 is false in characteristic 2 with loops; the splitting theorem with loops in characteristic other than 2 is marked "cited" although no cited source states it; §6.3 leaves `Shv_N(Y)` between two readings that differ on `ℙ¹`; and the de Rham stack `LS_Ǧ` used in §§7.5 to 7.7 has no provider. There are five small corrections and two format notes, none blocking.

## C01 — Three statements about dual groups and Jordan decompositions are cited to passages of Späth's paper that treat simple simply connected groups and do not state them

"Such a pair exists and is unique up to isomorphism (cited: Spa25, §2.4)" in §2.1: Spa25 §2.4 sets up the dual of a simple simply connected group and proves nothing about existence or uniqueness (Spa25 lines 382 to 405). In §2.3, the two defining formulas and "Existence … Spa25, §2.6, for arbitrary `G`": Spa25 §2.6 says only that a Jordan decomposition gives a bijection `E(G^F, [s]) → Uch(C(s)^F)` for simple simply connected `G`, with references to Digne–Michel §11.5 and Geck–Malle Theorem 2.6.22 (Spa25 lines 464 to 469); Gec17, Theorem 5.10 states Lusztig's theorem in the combinatorial form `⟨R, ρ⟩ = (−1)^{l(w₁)} m_{x̂,y}`, without the signs `ε_G ε_{C°(s)}` or the degree formula. The mathematics is right (the instance `SL₂(q)` below), so this is a matter of attribution: cite the two formulas and the existence theorem to the texts that state them (by locator, uncertified if they cannot be read), and keep Spa25 for the simply connected case. In §2.2 the display that defines `Uch` of a disconnected group stands after (2.10), not after (2.8).

## C02 — `σ`-equivariance and `Out(G^F)`-equivariance in §2.3 are defined by pointing at the source

"A pair of dual automorphisms `(σ, σ*)`" is defined nowhere in the README, and "`Out(G^F)`-equivariant when the bijection … is equivariant for the action of Spa25, Theorem B" gives the reader no action: that action sends a diagonal automorphism `z` to multiplication by a linear character `ω̂_s(z)` of `C(s)^{F*}`, which the README does not introduce. Either state both (`σ*` is the adjoint of `σ` through `δ`, Spa25 §2.4; the action on pairs `(s, φ)` as in Theorem B), or keep the `σ`-equivariance formula alone with the definition of `σ*`. I checked that the formula as written agrees with Theorem B under the left action of Conventions item 1 (Spa25 writes `χ^σ = χ ∘ σ`, lines 289 to 290, and `σ.(s, φ) = (σ*⁻¹(s), φ ∘ σ*)`, line 145).

## C03 — The structure theorem for `LS^restr_H` is quoted for every affine algebraic group, and its source assumes the group connected

§7.5 takes `H` "an affine algebraic group" and then cites AGKRRV, Main Theorem 1.4.5; AGKRRV fix a connected algebraic group for the whole of their Part I (§1.4, opening sentence; AGKRRV line 1260). The definition needs no connectedness; the cited theorem is stated with it. Add "for `H` connected" to the sentence that cites the theorem.

## C04 — The locator for cuspidality presupposes the definition

FR25, Remark 1.2.7.1 begins from "the definition of cuspidal D-modules" and does not give it. Drinfeld and Gaitsgory do: an object is `*`-cuspidal when `CT^μ_*` kills it for every proper parabolic (DG16, §1.4.1; DG16 line 459), which is the definition of §7.3. Cite that.

## C05 — The cotangent stack `T*Y` of a smooth algebraic stack is used in §§6.3 and 7.4 without a definition or a citation

`SS(F) ⊆ T*Y`, the map `S ×_Y T*Y → T*S` and `T*Bun_G = Higgs_G` all need it; the *Needs:* line of §6.3 cites SchemeAndStackFoundations §1.19 for algebraic stacks only. One sentence defining `T*Y` smooth-locally (the classical stack whose pullback to a smooth chart `S → Y` is the kernel of `T*S → T*(S/Y)`), or the citation of a supplier section that has it, would close this.

## N01 — Two Dependencies paragraphs are looser than the *Needs:* lines they summarise

Layer 2 writes "ReductiveGroups Layers 7, 7a and §7a.5" and "Layers 4, 7, 7b and §7i.1" (the roadmap's name once before layers and a section); Layer 7 writes "the loop-group and Satake sections of FormalConnectionsOpers, …" and omits the suppliers of §§7.2 to 7.4. The *Needs:* lines are exact; the paragraphs would be clearer in the same form.

## N02 — "the closed span `𝔪³` of cycles of length at least three" in §5.6

`𝔪³` is not a span of cycles; "the cyclic part of `𝔪³`" says what is meant.

## Questions for the author

- §1.2 cites Lus03 §15 for P1 to P15 with equal parameters. For the non-crystallographic groups `H₃`, `H₄`, `I₂(m)` this rests on positivity, which Lus03 §15 assumes. Is the statement "for every finite Coxeter group" meant with that input cited? I did not open Lus03 §15.
- §7.2 says `p : Bun_P^μ → Bun_G` is quasi-compact; DG16, Remark 0.2.9 (line 84) says so for the diagram with `μ` fixed. I read only the first line of the remark.

## Verified sound

Adversarial table (values computed by me; S = sampled, F = touched by a finding).

| statement | instance | computed | result |
|---|---|---|---|
| §1.1 Schur element (S) | `K[G]`, `τ = δ_1`; `M_n(K)` with trace and `n⁻¹`trace | `Σ χ(g) g⁻¹` acts by `\|G\|/dim E`; `S₃`: 6, 6, 3; `Σ_i E_ii = 1` gives 1; rescaled gives `n` | agrees |
| §1.2 canonical trace | type `A₁` | `τ(T_s²) = τ((v − v⁻¹)T_s + 1) = 1`; `1 + v·v = 1 + v²`; `1 + v⁻²` | agrees |
| §1.3 generic degree | `1`, `sgn`; `S₃`; `B₂` | `D = 1`, `t^N`; `S₃`: `(1+t)(1+t+t²)·t/(1+t+t²) = t + t²`, sum `1 + 2(t+t²) + t³ = P_W`; `B₂`: `1 + t(t+1)² + t(t²+1) + t⁴ = 1 + 2t + 2t² + 2t³ + t⁴ = (1+t)(1+t+t²+t³)` | agrees |
| §1.4 `a(E) = 0` only for `1` | trace of `T_s` is `m₊v − m₋v⁻¹` | lies in `ℂ[v]` iff `m₋ = 0` | agrees |
| §1.5 truncated induction (S) | `B₂`, `Ind_{⟨s⟩}(sgn)` | constituents `sgn, ε, ρ` (dimensions `1 + 1 + 2 = 4`), `a = 4, 1, 1`, `a(sgn_{⟨s⟩}) = 1`; `j = ρ + ε` | agrees |
| §1.6 families | `A₁`; `A₁ × A₁`; `B₂` | `A₁`: `{1}`, `{sgn}`; `A₁ × A₁`: four singletons, the products; `B₂`: `{1}`, `{sgn}`, `{ρ, ε′, ε″}`; with full induction one class of five | agrees |
| §2.1 dual pair (S) | `GL_n`; `SL₂`, `PGL₂`; `𝔾_m` | `F` acts by `q` on both lattices; orders `q(q² − 1)` both; `q − 1` both | agrees |
| §2.2 series, `Uch` (S) | `GL₂`; `N_{PGL₂}(T)`; involutions of `PGL₂(q)`, `q` odd | `R = 1 ± St`; two characters of `H^F/T^F ≅ ℤ/2` over `1_T`; two rational classes, split and nonsplit | agrees |
| §2.3 Jordan decomposition (S) | `SL₂(q)`, `s` the split involution; torus; `s = 1` on `GL_n` | left side `⟨χ, R_T(θ₀)⟩ = 1`; right side `ε_G ε_{T*} = (−1)(−1)`, `⟨J(χ), Ind_T^{N(T)} 1⟩ = 1`; degree `(q² − 1)/(2(q − 1)) = (q+1)/2`; index 1 and sign 1 | agrees |
| §2.4 associated cocharacter (S) | `e = 0`; `GL₂` regular | `L = T`, `λ` trivial; `diag(t, t⁻¹)` weight 2 and in `SL₂`; `diag(t², 1)` weight 2, not in `L_der` | agrees |
| §2.6 GGGC | `e = 0`; `GL₂` | regular character; degrees `q(q−1)²(q+1)` and `(q−1)²(q+1)` | agrees |
| §3.2 `≥` without `≥_c` | `A = X = C₂`, `1` against `sgn` | scalars `1` and `−1` at the generator | agrees |
| §3.3 `≥_b` finer | `S₃`, `ℓ = 5` | `C_A(1) = A` forces `H = A`, defect zero forces `χ′ = χ`; `(S₃, S₃, 1) ≥_c (S₃, S₃, sgn)` | agrees |
| §3.5, Examples of Layer 3 | `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4` twice; `N_X(S)` of order 20 has degrees `1⁴, 2⁴`; `SL₂(5)` has `1, 2, 2, 3, 3, 4, 4, 6`; four faithful on each side | agrees |
| §4.1 root and coroot | `ℤ/2`; `ℤ/3` | `s(α^∨) = α^∨ − ½(1 − λ⁻¹)·2α^∨ = λ⁻¹α^∨`; `s(y) = −y`; `λ_s = ζ⁻¹, ζ` | agrees |
| §4.2 Cherednik relation | `ℤ/2`; `S₂` on `ℂ²`; scaling; exchanged convention | `t − 2cs`; `[y₁, x₁] = t − cs`, `[y₁, x₂] = cs`; `[λy, x]` gives `H_{λt,λc}`; root and coroot swap for `𝔥*` | agrees |
| Conventions 4, §5.2 | 3-cycle `c, b, a`; `x²y`; `xy − yx` | `abc` a cycle at 1, `cba = 0`; `∂_x = xy + yx`, `∂_y = x²`; `0`; pinned `cyclicDerivative` (path `v`, then `a`, then `u` gives `v·u`) is the same | agrees |
| §5.3 Jacobian algebra | `x^{n+1}`; `xyz − xzy`; `x² − x³` | `(n+1)xⁿ`; three commutators; `x(2 − 3x)`, quotient `k × k` against `k` | agrees |
| §5.4 right-equivalence | `x²`, `x² + x³` | `φ(x²) = x²(1+x)`; characteristic 2: `P = k[[x]]` against `k[[x]]/(x²)` | agrees |
| §5.6 "reduced iff `A_triv = 0`" (F) | one loop, characteristic 2, `W = x²` | `A_triv = 0`; `x² ≁ 0` | **fails: R01** |
| §5.7 splitting (F) | `ℝ`, `x² + x³`; `ℝ`, `±x²`; `xy + x²y` | splits; trivial parts inequivalent, reduced parts equal; rank 2, no arrows left | instance agrees; no source: **R02** |
| §5.8 mutation | `A₃` at 2; back at 1 | `[ba]a*b*`; `c(b* + a**[ba]*)`, after `b* ↦ b* − a**[ba]*` trivial, leaving `3 → 1 → 2` with `W = 0` | agrees |
| §5.9 nondegenerate (S) | Kronecker; 3-cycle with `W = 0` | only reversals; 2-cycle survives | agrees |
| §5.11, §5.12 corank (S) | `x² + y³`; `x²y`; `xy + yx` in characteristic `≠ 2` and 2 | 1; 2; `C + Cᵀ = (0 2; 2 0)`: 0 and 2, equal to the Hessian of `2xy`; `Jac = k[y]/(y²)` | agrees |
| §6.1 `Shv ⊊ D` (S) | `D_{𝔸¹}` | compact, not holonomic, so not in `Ind` of holonomic | agrees |
| §6.3 `Shv_N` (S, F) | `ℙ¹`, zero section | `IndLisse = e[η]/η²`-modules, not `QLisse` | two readings: **R03** |
| §6.3 Check | `D/D(x∂ − 1/2)` | characteristic variety `xξ = 0` | agrees |
| §7.3 cuspidal (S) | torus | no proper parabolic | agrees |
| §7.5 `LS^restr` (S, F) | `X = pt` | `pt/H` | agrees; `LS_H` unowned: **R04** |
| §7.7 Whittaker (S) | torus; `PGL₂` | `0^!(exp) = k` in degree 0, so the `!`-fibre; `⟨α, ρ̌⟩ = 1`, `dim = 1 − g`, shift `g − 1` | agrees |
| §7.8, §7.9 (S) | `Spec e[ε]`; torus | `Sing = 𝔸¹`; nilpotent cone 0, all tempered | agrees |

Sampled locators read at the text: Lus03 §19.1, Proposition 19.2 (b) to (e), §20.1 (c), Corollary 20.7, §20.15 (a); Spa25 §§2.1, 2.4, 2.6, (2.4), (2.6) to (2.10), Theorem B; Gec17 §3.3, Remark 4.1, §§5.3, 5.4, Theorem 5.10; BDT20 §3.1, (3.1), (3.2), §3.4, Lemma 3.6, (6.4), Definition 6.6; DWZ08 (4.1), (4.4), Theorem 4.6, Definition 7.2; BW25 §1.8, Definition 4.3, Remark 4.4, Theorem 4.5; AGKRRV §§1.1.1 to 1.1.4, 1.2.1, 1.2.5 to 1.2.9, 1.4.2, 1.4.3, Main Theorem 1.4.5, §§4.1.1, 4.1.3, Proposition 4.1.8, §§14.1.2, 14.1.3, E.2.6, E.5; FR25 Remark 1.2.7.1, §§1.2.4, 2.2.1 to 2.2.4, 2.6.1, 2.6.2, 2.7.1, 5.1.1 to 5.1.3, 5.2.1; Ber21 Theorem 1.3.3, §§1.3.5 to 1.3.8, Example 1.4.4; DG16 §§0.2.3, 0.3.1, Theorem 0.3.4, §1.4.1. They support the statements, with the exceptions in R02, R03 and C01 to C04. §5.11 has no source: it is the planned statement of the design.

Library at the pin, opened: `CoxeterMatrix.HeckeAlgebra`, `…T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` (for a unit `v`), `…Tw_mul_Tw` (TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean), `…basisTw` (Hecke/Basis.lean), `TauCeti.poincarePolynomial`, `TauCeti.eval_one_poincarePolynomial` (Coxeter/Poincare.lean), `CoxeterSystem.parabolic` (Coxeter/Parabolic/Basic.lean), `TauCeti.irreducibleCharacters`, `TauCeti.ClassFunction.characterPairing` (the pairing with `f₂(g⁻¹)`, as Conventions item 1 says), `TauCeti.IsProjectiveRep` (`ρ g₁ ρ g₂ = α(g₁, g₂) ρ(g₁g₂)`, as §3.1 says), `TauCeti.IsProjectiveInertiaExtension` and its `tensorRep`, `Representation.finrank_dvd_card`, `TauCeti.gelfandGraev`, `TauCeti.pathAlgebra` (later factor first), `TauCeti.commutatorSubmodule`, `TauCeti.cyclicQuotient`, `TauCeti.cyclicQuotientEquivOfComm`, the four `TauCeti.PathAlgebra.cyclicDerivative…` names, `TauCeti.ginzburgThreeDifferential`, `TauCeti.IceQuiver.mutation`, `TauCeti.PathAlgebra.grade`, `TauCeti.gradedCompletion`, `TauCeti.toGradedCompletion`, `TauCeti.pathSpan` (paths of length at least `n`); Mathlib `IsSemisimpleRing`, `LinearMap.BilinForm.dualBasis`, `Representation.ind`, `CoxeterSystem.lengthParity`, `RootPairing.pairing_same`, `SkewMonoidAlgebra`, `Matrix.rank`, `MulAut`. All 46 exist. Neither library has Schur elements, generic degrees, Cherednik algebras, character triples, Jacobian algebras or a completed path algebra.

Supplier citations resolved on main (or at the open head for DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks): all 31 suppliers and every cited section or layer exist. I read the content of SpringerResolutionAndCharacteristicCycles §11.3 (it constructs the equal-parameter Hecke algebra with `(T_s − v)(T_s + v⁻¹) = 0`), GlobalShtukasAndFunctionFieldLanglands §1.7 (its Check is `δ_m ⋆ δ_n = δ_{m+n}`), DonaldsonThomasTheoryDictionary §4.2 (the uncompleted Jacobi algebra), ZigzagPreprojective §6.1, ClusterAlgebras §1.1 and RepresentationTheory/QuiverRepresentations Layer 0 (one section, §0.1, so §0.2 is free).

Planned additions. The completed path algebra: its supplier is on main, Layer 0 is the layer of path algebras, the statement is the supplier's generality, nothing states it already (Tau Ceti has the graded completion and the path-length grading it is built from), and the README lists it under the supplier as a section the package adds. The Hessian corank: stated in §5.11, and the Scope paragraph names RightEquivalenceOfFormalPowerSeries as the roadmap where it also stands; I read that roadmap's Conventions and the two definitions coincide.

Dependency check:

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 92 roadmaps, 395 edges, 0 problem(s)
```

Sections check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at 5bc8f57); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, TannakaDualityForStacks, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII, KloostermanSheavesAndBesselIsocrystals; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; Gelfand–Graev representations are ReductiveGroups' and the generalized ones this roadmap's; the perverse Satake categories are GlobalShtukasAndFunctionFieldLanglands' and KloostermanSheavesAndBesselIsocrystals' and the full spherical Hecke category this roadmap's; nothing has two owners.

Downstream use: Jordan decomposition of characters (the filed definition, used by Spa25), 7 clauses: `(G, F)` → Conventions item 6 and ReductiveGroups Layer 7a; dual pair → §2.1; semisimple `s` → ReductiveGroups Layer 4; `E(G^F, [s])` → §2.2; `Uch` of the disconnected centralizer → §2.2; `R_{T*}^G(s)` and the signs → §2.1 and DeligneLusztigTheory §§1.2, 1.7; the bijection with its two formulas → §2.3.

Downstream use: nondegenerate quiver with potential (the filed definition, used by CG24), 6 clauses: finite quiver over `k` → Layer 5, opening; `k⟨⟨Q⟩⟩` → the planned section of RepresentationTheory/QuiverRepresentations; potential up to cyclic equivalence → §5.1; premutation → §5.8; reduced part → §5.7 (cited without loops, which is CG24's case; with loops see R02); 2-acyclicity along every sequence → §5.9.

Downstream use: the enhanced Whittaker coefficient on tempered D-modules (FR25, §1.2.4 and §1.2.8), 6 clauses: `D(Bun_G)` → §6.2 and EndoscopicTransferAndUnitaryTraceComparison §3.1; the action of `H^sph_x` → §7.1; `D(Bun_G)^temp` → §§7.8, 7.9; `coeff` → §7.7; the spectral action → §7.6; `QCoh(LS_Ǧ)` → no provider (R04).

Filed text: 28 sections compared; departures: none. Three places where the design states a filed definition precisely and the filed wording is inconsistent with its own Check, each recorded by the author and confirmed here on an instance: reducedness with a degree-one term (board issue 41466, "Reduced quiver with potential": `W = x`, `φ(x) = x + x²` refutes the filed invariance Check under the first clause, and the filed "i.e." clause is the one carried); the reduced part needs `W^{(1)} = 0` (`W = x` has Jacobian algebra `0`); mutation needs no loop at `k`. The filed sentence that the rank-one Cherednik algebras stay in McKaySkewGroup cannot be followed, since McKaySkewGroup states no Cherednik algebra; §4.2 covers rank one.

Source independence: 12 passages compared with 9 sources (Lus03, Spa25, BDT20, DWZ08, BW25, AGKRRV, FR25, Ber21, DG16), none shared beyond what the mathematics forces (the longest common run is the eight words naming the functors of AGKRRV §1.4.2); largest share DWZ08, 42 of about 186 locators; contents compared with DWZ08: independent (Layer 5 alone draws on it; its twelve sections regroup DWZ08 §§2 to 8 with BW25, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); a design has no Lean file.
- Digne–Michel §11.5, Geck–Malle Theorem 2.6.22 and Lusztig's 1984 and 1988 texts on the Jordan decomposition are not in the manifest and were not read; C01 asks for locators into them.
- Locators outside the sample (Layer 3's Ruh22, Ruh25 and CS26; Layer 4's EM10, EG02 and BAL24; LNY24; RY24; AG15; GLC1; Bei16 beyond its section headings; FGV01 beyond the headings of §4.1) were not opened.
- Ownership against open pull requests was checked by search over their heads and by reading the seven closest roadmaps, not by reading every open roadmap.

## Source issues

- none

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in the filed text and the manifest; the cached texts are the arXiv versions, and AGKRRV, GLC1 and EM10 are cited as arXiv preprints only (References of the design).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "54d96472e7fe3a364678099dddfb07683180b336", "job": "REV-DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
