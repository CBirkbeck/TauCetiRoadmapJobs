<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43645#issuecomment-8018844149 -->
Review (claude) of baedbd0

Verdict: needs_changes

**Source independence:** 22 passages compared with 11 sources (Lus03, Spa25, Ruh22, Ruh25, EM10, BAL24, DWZ08, DG16, AG15, AGKRRV, Ber21), none shared beyond what the mathematics forces (lists of hypotheses such as those of Ruh22, Definition 1.1 and the eight words naming the functors of AGKRRV §1.4.2); largest share DWZ08, about 52 of 217 locators; contents compared with DWZ08: independent (Layer 5 alone draws on it; its twelve sections regroup DWZ08 §§3 to 8 with BW25, §5.9 comes before §5.10 against the source's order, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) §7.8 defines `IndCoh_N(𝒴)` of a quasi-smooth stack as the ind-completion of `Coh_N(𝒴)`; the source defines it by smooth descent, and the two differ

   An implementer who takes the sentence "For a closed conical `N ⊆ Sing(𝒴)`, `IndCoh_N(𝒴)` is the ind-completion of `Coh_N(𝒴)`" (§7.8, line 1729) as the definition builds a category that is not the one of Arinkin and Gaitsgory, and the next sentence, "`QCoh(𝒴) = IndCoh_{0}(𝒴)` for the zero section (cited: AG15, §4.2 for schemes and §8 for stacks)", is then false. This is the defect the first round found for `Shv_N` in §6.3, now on the coherent side.

   AG15 proves `IndCoh_Y(Z) ≃ Ind(Coh_Y(Z))` for an affine quasi-smooth `Z` (Corollary 4.3.3, AG15 line 1597). For a stack it defines `IndCoh_Y(𝒵)` as the limit of the `IndCoh_{Y ×_𝒵 Z}(Z)` over the affine schemes `Z` smooth over `𝒵` ((8.4), AG15 line 3520), and says that there is no reason to expect it to be compactly generated in general, and that this is not known even for `Y = {0}`, that is for `QCoh(𝒵)`, on a quasi-compact stack with affine stabilizers (§8.2.11 and Remark 8.2.13, AG15 lines 3595 to 3608). It is compactly generated when `𝒵` is a global complete intersection (Corollary 9.2.7), which covers `LS_Ǧ` and `(pt ×_ǧ pt)/Ǧ`.

   An instance inside the hypotheses of §7.8 (a quasi-smooth algebraic stack locally almost of finite type, not assumed quasi-compact): `𝒴` the disjoint union of countably many points, `N` the zero section, which is all of `Sing(𝒴)`. Then `IndCoh(𝒴) = QCoh(𝒴) = ∏_n Vect`, and `c = (e, e, e, …)` lies in `Coh_N(𝒴) = Coh(𝒴)`. In `∏_n Vect`, `Hom(c, ⊕_n δ_n) = ∏_n e`, while the colimit of `Hom(c, ⊕_{n ≤ N} δ_n)` is `⊕_n e`: `c` is not compact. In `Ind(Coh(𝒴))` it is compact. So the ind-completion is not the full subcategory of `IndCoh(𝒴)` with singular support in `N`, and it is not `QCoh(𝒴)`; the limit of (8.4) gives `∏_n Vect = QCoh(𝒴)`, as Corollary 8.2.8 says.

   The smallest change: "`IndCoh_N(𝒴)` is the full subcategory of `IndCoh(𝒴)` of the objects whose pullback to every affine scheme `Z` smooth over `𝒴` lies in `IndCoh_{N ×_𝒴 Z}(Z)` (AG15, (8.4)), where for affine `Z` it is the ind-completion of `Coh_N(Z)` (AG15, Corollary 4.3.3); for a global complete intersection stack, such as `LS_Ǧ` and `(pt ×_ǧ pt)/Ǧ`, it is the ind-completion of `Coh_N(𝒴)` (AG15, Corollary 9.2.7), and in general this is not known (AG15, Remark 8.2.13)". The disjoint union of points would serve as the Check that tells the two apart. §7.9 and the spectral side of §7.7 use only the two stacks named, so nothing else changes.

2. **F02** (P2) The identity in step (ii) of the route for the splitting theorem with loops omits a term

   §5.7 is the one place where this roadmap proves a theorem, and step (ii) of its route (lines 1129 to 1132) says that the substitution `x_l ↦ x_l − (2λ_l)⁻¹ w_l`, for `w_l ∈ 𝔪^{d+1}`, "turns `λ_l x_l² + x_l w_l`, up to cyclic equivalence, into `λ_l x_l² − (4λ_l)⁻¹ w_l² + x_l w̃_l` with `w̃_l ∈ 𝔪^{2d+1}`". An implementer who formalises that identity will find it false as soon as `w_l` involves another arrow.

   Take one vertex, loops `x, y`, `char k ≠ 2`, `λ = 1`, `W = x² + x w` with `w = xy + y²` (so `d = 1`), and `φ(x) = x − w/2`, `φ(y) = y`. Then `φ(w) = w − wy/2` and

       φ(W) = (x − w/2)² + (x − w/2)(w − wy/2) ∼ x² − w²/4 − x·wy/2 + w²y/4.

   The stated form accounts for `x² − w²/4 + x w̃` with `w̃ = −wy/2 ∈ 𝔪³`; the term `w²y/4 ∈ 𝔪⁵` remains, and it contains `y⁵/4`, which is cyclically equivalent to nothing of the form `x w̃` and is not part of `−w²/4`. In general the substitution gives `λ x² + x w′ + S₁` with `w′ = φ(w) − w ∈ 𝔪^{2d+1}` (DWZ08, (2.4)) and `S₁ = −(4λ)⁻¹ w² − (2λ)⁻¹ w w′ ∈ 𝔪^{2d+2}`; the second summand of `S₁` is the one left out. It is the analogue of the terms `v_k u′_k + v′_k u_k` of `S₁` in the proof of DWZ08, Lemma 4.8 (DWZ08 lines 626 to 640), which are then regrouped into `Σ(a_k u″_k + v″_k b_k) + S″`.

   The smallest change is to write the identity with both terms: "it turns `λ_l x_l² + x_l w_l`, up to cyclic equivalence, into `λ_l x_l² + x_l w′_l + S_{1,l}` with `w′_l = φ(w_l) − w_l ∈ 𝔪^{2d+1}` and `S_{1,l} = −(4λ_l)⁻¹ w_l² − (2λ_l)⁻¹ w_l w′_l ∈ 𝔪^{2d+2}`, and `S_{1,l}` is regrouped as `S₁` is in the proof of DWZ08, Lemma 4.8". On the instance: `w′ = −wy/2`, `S₁ = −w²/4 + w²y/4`, which is the computed value. The conclusion of the step (a `d`-split potential becomes `2d`-split) is unaffected.

**Summary.** The four findings of the first round are repaired, and each repair holds on the instance that refuted the original and against its source. Two points remain, both in text the repairs touched or left beside them: §7.8 defines `IndCoh_N` of a quasi-smooth stack as an ind-completion, which is not the category of its source and differs from it on an infinite disjoint union of points (the pattern of the first round's finding on `Shv_N`); and the identity in step (ii) of the new route for the splitting theorem with loops (§5.7) omits a term. There are two small corrections (locators), none blocking, and no format note.

## Earlier findings, one by one

- **F01 (reduced exactly when `A_triv = 0`): repaired.** §5.6 now reads "A reduced `(Q, W)` has `A_triv = 0` … Conversely, when `Q` has no loops or `char k ≠ 2`, `A_triv = 0` implies that `(Q, W)` is reduced", with the negative Check on the loop `x`, `W = x²`, characteristic 2. Recomputed: `∂_x x² = 2x = 0`, `k[[x]]` commutative, so `A_triv = 0` and `x² ≁ 0`; the hypothesis excludes it. In the allowed cases the classes of the 2-cycles `ab` (unordered pairs) are a basis of the degree-two trace space and `∂_a W^{(2)}` has coefficient `c_{ab}` on `b ≠ a`, `2c_{aa}` on `a`, so the converse holds.
- **F02 (splitting theorem with loops marked "cited"): repaired**, apart from the slip of R02 in the new route. §5.7 now reads "Without loops, over any field, this is DWZ08, Theorem 4.6 (cited). With loops and `char k ≠ 2` it is a target of this section, the **splitting theorem with loops**", and the Scope paragraph says the same. I read DWZ08, Propositions 4.9 and 4.10 and the proof of 4.9 (DWZ08 lines 687 to 834): they use `J(S) ⊆ 𝔪²` for a reduced potential and `J(S + T) = J ⊕ L` for a trivial `T`, not condition (4.1).
- **F03 (`Shv_N` between two readings): repaired.** §6.3 now reads "`SS(F) ⊆ N` thus means that every perverse cohomology sheaf of `F` … is a filtered colimit of perverse sheaves … with singular support in `N` (AGKRRV, §E.5.4) … `Ind(Shv_N(X)_constr)` … is a full subcategory of `Shv_N(X)`, in general a proper one". This is AGKRRV §E.5.4 and §E.5.5 (lines 14456 to 14484), and the `ℙ¹` Check is Remark E.5.7 with §E.2.6. The same pattern stands in §7.8: R01.
- **F04 (`LS_Ǧ` stated nowhere): repaired.** §7.10 defines `LS_H(X)` by `S ↦ Maps(S × X_dR, pt/H)`, which is AG15 §10.1.1 (line 4315); local finiteness, algebraicity, quasi-compactness and quasi-smoothness for a curve are AG15 Proposition 10.3.8 (b), §10.4.3 and Proposition 10.4.5 (lines 4467 to 4522). §§7.5, 7.6 and 7.7 cite §7.10 on their *Needs:* lines.
- Small corrections C01 to C05 and notes N01, N02 of the first round are applied; I checked C01 (the manifest records DM20, GM20 and Car85 as uncertified, with the locators CS26 line 1046 and Spa25 §2.6 give), C02 (below, under §2.3), C03 ("for `H` connected", twice in §7.5), C04 (DG16 §§1.4.1 and 1.4.2) and C05 (the cotangent stack, AGKRRV §F.6.1).

## C01 — The recursive definition of the families is cited to two passages that only refer to it

§1.6 gives the definition by linking and cites "(Lus14, §0.1; Brunat, Dudas and Taylor, §1.2)". Lus14 §0.1 says that `Irr W` is partitioned into families as in Lusztig's 1984 book, §4.2, with `a_E` as in its §4.1 (Lus14 line 14), and BDT20 §1.2 says that Lusztig defined the partition (BDT20 line 121); neither states the linking relation. A reader who follows the locator finds no definition. The definition in the README is the standard one; cite Lusztig, *Characters of reductive groups over a finite field* (1984), §§4.1 and 4.2, by locator, for it (the manifest's entry for Lus14 already names that place), and keep the two present citations for the use made of the families. The same holds for "Lus14, §0.1" after the definition of `a(E)` in §1.4, where Lus03, Proposition 20.6 already carries the statement.

## C02 — Two locators into Etingof and Ma are off by one item

In §4.1 the definition of a complex reflection is cited to "EM10, §2.3"; §2.3 is on parabolic subgroups, and the definition (a semisimple `s` with `rank(1 − s) = 1`, conjugate to `diag(λ, 1, …, 1)`) is in §2.2 (EM10 lines 240 to 242). In §4.2 the PBW theorem is cited to "EM10, proof of Proposition 3.2"; EM10 states it as Proposition 3.5 (EM10 line 656), whose proof refers back to that of Proposition 3.2.

## Questions for the author

- §7.10 gives the Tannakian description of `LS_H(X)` as right t-exact symmetric monoidal functors and cites both AG15, §10.2 and AGKRRV, §4.1.1. AGKRRV states it in those words; AG15, §10.2.1 also asks that the functor be continuous and send flat objects to flat objects (lines 4344 to 4351). Is the shorter list meant, with the other conditions consequences of it? I did not check the implication.

## Verified sound

Adversarial table (values computed by me; S = sampled target, F = touched by a finding, R = passage changed by the repair).

| statement | instance | computed | result |
|---|---|---|---|
| §1.4 `a`-invariant (S) | `1`, `sgn`, `S₃`, `A₁`; `a(E) = 0` | Lus03 Prop. 20.6 (a): traces in `v^{−a_E} ℂ[v]`; trace of `T_s` is `m₊v − m₋v⁻¹`, in `ℂ[v]` iff `m₋ = 0`; Cor. 20.7 gives `D_E = c v^{2a} + …`; `S₃`: `t + t²`, lowest exponent 1, highest 2; `a(sgn) = L(w₀)` by Lemma 20.18 (a) | agrees |
| §1.6 families (headline of the Summary) | `A₁`; `B₂` | `A₁`: `j_1^W(1) = 1` only, `sgn` in no `j`, so `{1}`, `{sgn}`; `B₂`: `Ind_{⟨s⟩}(sgn) = sgn + ε + ρ` (`1 + 1 + 2 = 4`), `a = 4, 1, 1`, so `ρ` and `ε` linked | agrees |
| §1.3 and Layer 1 examples | `S₃`, `B₂` | `(1+t)(1+t+t²)·t/(1+t+t²) = t + t²`; `1 + t(t+1)² + t(t²+1) + t⁴ = 1 + 2t + 2t² + 2t³ + t⁴ = (1+t)(1+t+t²+t³)` | agrees |
| §2.1 dual pair (S) | `SL₂`/`PGL₂`; graph automorphism | orders `q(q²−1)` both; `α ∘ τ = τ⁻¹(α)`, so `τ* = (τ^∨)⁻¹`, as Spa25 §2.4 (Spa25 line 396) | agrees |
| §2.3 Jordan decomposition (S, R) | `SL₂(q)`, `q` odd, split involution; equivariance | index `(q²−1)/(2(q−1)) = (q+1)/2`; Spa25 (2.9): `χ ∘ σ ∈ E([σ*(s)])`, so `χ ∘ σ⁻¹ ∈ E([σ*⁻¹(s)])` and `J_s(χ) ∘ σ*` lives on `C(σ*⁻¹(s))`; Prop. 3.11: `z.(s, φ) = (s, ω̂_s(z)φ)`, giving `J_s(z·χ) = ω̂_s(z) J_s(χ)` | agrees |
| §3.3 `≥_b` (S) | `ℓ ∤ |A|`; `S₃`, `ℓ = 5` | `C_A(1) = A ≤ H`, `M = X`, `J = X`: `bl(χ′) = bl(χ)` with one character each, so `χ′ = χ`; `(S₃, S₃, 1) ≥_c (S₃, S₃, sgn)` since `Z(S₃) = 1` | agrees with Ruh22 Def. 1.6 |
| §3.6 iAM-bijection (S) | `D ≤ Z(G)`; central characters | `N_G(D) = G`, no proper `M`; `Z(G) ⊆ C_{G⋊Γ_χ}(G)`, so `≥_c` already matches the central characters, and Ruh25 Remark 9.2 agrees with Ruh22 Def. 1.8 | agrees |
| Layer 3 example | `SL₂(5)`, `ℓ = 5` | `1, 2, 2, 3, 3, 4, 4, 6`: 8, four faithful (`2, 2, 4, 6`); `C₅ ⋊ C₄`: 4 linear and 4 of degree 2, four nontrivial on `−1` | agrees |
| §4.2 Cherednik relation (S) | `ℤ/2`; `S₂` on `ℂ²`; EM10 and BAL24 conventions | `t − 2cs`; `[y₁, x₁] = t − c·1·1·s`, `[y₁, x₂] = −c·1·(−1)s = cs`, as EM10 Example 3.4; EM10's family has `ℏ` on the first term only (`H_{ℏ,c}`), BAL24's on both (`H_{ℏ,ℏc}`), as the README says of each | agrees |
| §4.1 | `s(α^∨)`; `ℤ/3` | `α^∨ − ½(1 − λ⁻¹)·2α^∨ = λ⁻¹α^∨`; `λ = ζ⁻¹` and `ζ` | agrees |
| §5.1 trace space (S) | one loop; `a : 1 → 2`, `b : 2 → 1` | `{U, U} = 0`; `(ba)ⁿ ∼ (ab)ⁿ`, DWZ08 Example 3.6 | agrees |
| §5.4 right-equivalence (S) | `x²`, `x² + x³`; a loop with `φ(a) = c e_i + m` | `φ(x)² = x²(1 + x)`; characteristic 2: `k[[x]]` against `k[[x]]/(x²)`; `1 − c⁻¹φ(a)` has degree-zero part `1 − e_i`, not a unit, while `1 − c⁻¹a` is, so `c = 0`: maps fixing `R` preserve `𝔪` also with loops | agrees |
| §5.6 reduced (S, R) | loop, characteristic 2 and 3; `xy + yx` in characteristic 2; `W = x`, `φ(x) = x + x²` | `0` and not reduced (excluded); `2x ≠ 0`; `2y = 0` and `xy + yx ∼ 2xy = 0`, reduced; `φ(W)^{(2)} = x²` | agrees |
| §5.7 step (ii) (R, F) | `W = x² + x(xy + y²)` | extra term `w²y/4`, containing `y⁵/4` | **fails: R02** |
| §5.7 trivial summand (R) | `ℝ`, `±x²` | degree-two part of `φ(x²)` is `c²x²`, never `−x²` | agrees |
| §5.8 mutation (S) | `A₃` at 2; the 3-cycle at 1 | `[ba]a*b*` runs `3 → 2 → 1 → 3`; `c b* + c a** [ba]*` with `c = [[ba]a*] : 2 → 3`, and `b* ↦ b* − a**[ba]*` leaves `3 → 1 → 2`, `W = 0`; (5.1) at `i = k` gives `A_{k,k} = 0` | agrees |
| §5.10, Layer 5 examples | `(abc)²` | `J` generated by `bcabc` and its rotations; `(abc)² = a·bcabc ∈ J`, `abc ∉ J`: dimension 1; premutation at 2 has no quadratic term, the 2-cycle stays | agrees |
| §5.12 corank (headline) | `x²` in characteristic 2; `xy + yx` | `1 − rank(2) = 1 = dim 𝔪/𝔪²` of `k[[x]]`; `C + Cᵀ = (0 2; 2 0)`: corank 0, or 2 in characteristic 2 | agrees |
| §6.3 (R) | `ℙ¹`, zero section; `pt/G` | `IndLisse` against `QLisse`; `H⁰` of `𝔤*[−1]` is 0, `T*(pt/G) = pt/G` | agrees |
| §7.1 spherical Hecke (S) | `Hecke(Ǧ)^spec` | `pt/Ǧ ×_{ǧ/Ǧ} pt/Ǧ = (pt ×_ǧ pt)/Ǧ`, the stack of §7.9 and of Ber21 §1.3.5 | agrees with AG15 §12.2.1, Cor. 12.5.5 |
| §7.2 constant term (S) | `P = G`; adjunction | identities; `Eis_! = p_! q^*` left adjoint of `CT_* = q_* p^!`, sums equal products (DG16 §0.4.1); `p` schematic, quasi-compact, neither smooth nor proper, `q` smooth (Remark 0.2.9) | agrees |
| §7.3 cuspidal (S) | torus | no proper parabolic; right orthogonal of the `Eis_!` images is DG16, after Corollary 1.4.3 | agrees |
| §7.8 `IndCoh_N` (S, F) | disjoint union of countably many points | `(e, e, …)` compact in `Ind(Coh)`, not in `∏ Vect` | **fails: R01** |
| §7.8 Checks | `Spec e[ε]` | `Sing = 𝔸¹`; `Ext^*(e, e)` polynomial, support `𝔸¹` | agrees |
| §7.10 `LS_H` (S, R) | `X = pt`; `𝔾_m`, `d + tω` | `pt_dR = pt`, `pt/H`; `(t − t′)ω = d log f`, `f` constant on a complete connected curve, so `t = t′` | agrees |

Sampled locators read at the text and found to carry the statement: Lus03 Proposition 13.8, §20.1, §20.4 (a), Proposition 20.6, Corollary 20.7, Proposition 20.14, §20.15, Lemma 20.18; Spa25 §§2.1, 2.2, (2.1), §2.4, (2.6) to (2.10), Definitions 3.1 and 3.10, Proposition 3.11, Theorem B; Ruh22 §1.1, Definitions 1.1, 1.2, 1.6, 1.8, 1.9, Theorem 1.3, Lemmas 1.4 and 1.5, Remark 1.7; Ruh25 Definition 9.1, Remark 9.2; EM10 §2.5, Proposition 3.2, Remark 3.3, Example 3.4; EG02 Theorem 1.3 with its remarks, (1.15); BAL24 §2.3; DWZ08 Definitions 2.1, 2.2, (2.2), (2.3), Proposition 2.4, Definitions 3.1, 3.2, 3.4, Propositions 3.3, 3.5, 3.7, Example 3.6, Definitions 4.1 to 4.3, (4.4), Theorem 4.6, Lemmas 4.7, 4.8, Propositions 4.9, 4.10, (5.1) to (5.9), Theorem 5.2, Corollary 5.4, Definition 5.5, Definition 6.10, Corollary 6.11, (7.4), Proposition 8.1; BDT20 §4.1 (no Springer isomorphism for `PGL₂`, `p = 2`), Definition 4.2; DG16 §§0.2.3, 0.3.1, 0.4.1, Theorem 0.3.4, Remark 0.2.9, §§1.4.1, 1.4.2; AG15 §2.3, §4.1, §4.2, §8.2, §10.1.1, Lemma 10.1.6, §10.2, Proposition 10.3.8, §10.4.3, Proposition 10.4.5, §§12.2.1, 12.2.2, Corollary 12.5.5, §12.7; AGKRRV §§1.4.1 to 1.4.3, Main Theorem 1.4.5, §§4.1.1 to 4.1.5, Proposition 4.1.8, §§14.1.2, 14.1.3, E.5.1 to E.5.8, F.6.1 to F.6.3, F.8.1, G.2.1, H.1.2; Ber21 §§1.3.1 to 1.3.11. Exceptions: R01, C01, C02.

The first round's question on §1.2 is settled: Lus03 §15.1 (arXiv version 2; Lus03 line 2611) takes positivity from Soergel bimodules, for every Coxeter group, so P1 to P15 hold in the split case for `H₃`, `H₄` and `I₂(m)` as well, and §20.1 (c) gives the split semisimplicity of `H_{ℂ(v)}`.

Library at the pin: the 46 declarations the first round opened are unchanged in the README; the one added, `LinearMap.BilinForm.exists_orthogonal_basis` (Mathlib/LinearAlgebra/QuadraticForm/Basic.lean), assumes `Invertible (2 : K)` and a symmetric form, as §5.7 uses it.

Supplier citations added by the repair, resolved now: QuasicoherentSheavesOnPrestacks §7.4 "Classical quotient stacks" exists at the head of its open pull request and treats `[X/G]` and the classifying stack; SchemeAndStackFoundations §1.22 "Quasi-coherent modules on stacks" exists on main. DonaldsonThomasTheoryDictionary has a new head since the first round; the section check below reads §4.2 there.

Planned additions. The completed path algebra: RepresentationTheory/QuiverRepresentations is on main, its Layer 0 has the single section §0.1, so §0.2 is free; the statement is in the supplier's generality (any finite quiver over a field); no roadmap on main or open states it (the one "completed path algebra" found, in AnabelianGeometryAndNonabelianChabauty, is the completed enveloping algebra of a unipotent fundamental group, another object); the README lists it under the supplier as a section the package adds. The Hessian corank: stated in §5.11, which says where the notion belongs; RightEquivalenceOfFormalPowerSeries, an open new roadmap that is not a supplier, defines the same corank `n − rank H(f)` in its Conventions.

Dependency check:

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 504 edges, 0 problem(s)
```

Sections check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, TannakaDualityForStacks, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII, KloostermanSheavesAndBesselIsocrystals (the first round's reading; none of their scopes changed for the objects below) and RightEquivalenceOfFormalPowerSeries; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; Gelfand–Graev representations are ReductiveGroups' and the generalized ones this roadmap's; the perverse Satake categories are GlobalShtukasAndFunctionFieldLanglands' and KloostermanSheavesAndBesselIsocrystals' and the full spherical Hecke category this roadmap's; the Hessian corank is RightEquivalenceOfFormalPowerSeries' and §5.11 restates it because that roadmap is not a supplier; nothing else is shared.

Downstream use: Jordan decomposition of characters (the filed definition, used by Spa25), 7 clauses: `(G, F)` → Conventions item 6 and ReductiveGroups Layer 7a; dual pair → §2.1; semisimple `s` → ReductiveGroups Layer 4; `E(G^F, [s])` → §2.2; `Uch` of the disconnected centralizer → §2.2; `R_{T*}^G(s)` and the signs → §2.1 and DeligneLusztigTheory §§1.2, 1.7; the bijection with its two formulas and its equivariance → §2.3.

Downstream use: nondegenerate quiver with potential (the filed definition, used by CG24), 6 clauses: finite quiver over `k` → Layer 5, opening; `k⟨⟨Q⟩⟩` → the planned section of RepresentationTheory/QuiverRepresentations; potential up to cyclic equivalence → §5.1; premutation → §5.8; reduced part → §5.7 (cited without loops, CG24's case; a target with loops); 2-acyclicity along every sequence → §5.9.

Downstream use: the enhanced Whittaker coefficient on tempered D-modules (FR25, §1.2.4), 6 clauses: `D(Bun_G)` → §6.2 and EndoscopicTransferAndUnitaryTraceComparison §3.1; the action of `H^sph_x` → §7.1; `D(Bun_G)^temp` → §§7.8, 7.9 (on `(pt ×_ǧ pt)/Ǧ`, where the reading of R01 does not matter); `coeff` → §7.7; the spectral action → §7.6; `QCoh(LS_Ǧ)` → §7.10.

Filed text: 28 sections compared; departures: none. The rows `corrected: F02` (reduced part, board issue 41466) and `corrected: F03` (sheaves with nilpotent singular support) of the repair's report were checked against those findings: the filed statement of the splitting with loops is kept and given a proof route where no source states it, and the filed Check on the zero section now reads `QLisse`.

Source independence: 22 passages compared with 11 sources (Lus03, Spa25, Ruh22, Ruh25, EM10, BAL24, DWZ08, DG16, AG15, AGKRRV, Ber21), none shared beyond what the mathematics forces (lists of hypotheses such as those of Ruh22, Definition 1.1 and the eight words naming the functors of AGKRRV §1.4.2); largest share DWZ08, about 52 of 217 locators; contents compared with DWZ08: independent (Layer 5 alone draws on it; its twelve sections regroup DWZ08 §§3 to 8 with BW25, §5.9 comes before §5.10 against the source's order, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); a design has no Lean file.
- Digne and Michel §11.5 and Definition 11.1.10, Geck and Malle Definition 1.5.17 and Theorem 2.6.22, Carter Chapter 4 and Lusztig's 1984 book are not readable here (the first three are recorded as uncertified); the statements cited to them were checked on instances only.
- Locators outside this round's sample and the repaired passages (CS26 beyond line 1046, LNY24, RY24, GLC1, Bei16, FGV01, Gec17, BW25, CG24, FR25) were not opened again; the first round read FR25, BW25, Gec17 and part of the others.
- Ownership against open pull requests was checked by search over their heads and by reading the closest roadmaps, not by reading every open roadmap.

## Source issues

- none

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in the filed text and the manifest; the cached texts are the arXiv versions, and AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the design's References as arXiv preprints only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "baedbd0f59d109fc7fb8228473301b19b09c7917", "job": "REV-DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
