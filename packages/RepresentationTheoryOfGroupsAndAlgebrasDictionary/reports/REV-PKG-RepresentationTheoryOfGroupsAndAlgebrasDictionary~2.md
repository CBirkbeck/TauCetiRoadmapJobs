<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8040112731 -->
Review (claude) of ffe6897

Verdict: needs_changes

**Source independence:** 16 passages compared with 13 sources (Ber17, Ber21, RY24, Lus03, BDT20, Spa25, Ruh22, CS26, EM10, DWZ08, BW25, AGKRRV, DG16), none shared beyond what the mathematics forces (the clauses of CS26 Definition 2.7, Ruh22 Definition 1.6 and BDT20 §3.4, the ten words defining a pro-scheme in Ber17 §3.1, five words of DG16 Remark 0.2.9); largest share DWZ08, 52 of about 270 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §6.1 names constructible Betti sheaves and holonomic D-modules, with their functors, and cites no section that defines them, although two supplier roadmaps do

   An implementer who starts §6.1 from its *Needs:* line has coherent D-modules on smooth varieties, Kashiwara's equivalence, ind-completion and the étale theory, and nothing for two of the three contexts: the category of constructible sheaves on `X(ℂ)` with `f^!` and `f_*`, and the holonomic subcategory with the D-module operations. The first review asked which section provides them and did not search. I searched: MixedHodgeModulesAndIrregularHodgeTheory §1.2 ("Algebraically constructible Betti complexes and the six operations") constructs `D^b_c(X, Λ)` for a separated complex variety and `Λ ∈ {ℚ, ℂ}` with `f^*`, `Rf_*`, `Rf_!`, `f^!`, duality and base change; SpringerResolutionAndCharacteristicCycles §9.4 ("Holonomic D-modules") defines the holonomic subcategory and its §9.1 ("Transfer modules and D-module operations") the inverse and direct images for maps of smooth varieties. Both roadmaps are on main and are already suppliers of this one (§6.5 cites the first, §6.1 the second for §§8.1 and 9.2), so no order changes. As it stands, §6.1 reads as if this roadmap introduced the two theories on schemes, and the scope section says it owns "the three sheaf theories"; the filed rule (board issue 41466, "Rules for this roadmap", first rule) is that a notion an existing roadmap defines is cited from there.

   The smallest change: in §6.1 say that the Betti context is the category of MixedHodgeModulesAndIrregularHodgeTheory §1.2 with coefficients `ℂ`, extended here to an algebraically closed field `e` of characteristic zero by the same construction and enhanced through EnhancedDerivedSheaves, and that the holonomic objects and the functors `f^!`, `f_*` on smooth varieties are those of SpringerResolutionAndCharacteristicCycles §§9.4 and 9.1; add `MixedHodgeModulesAndIrregularHodgeTheory §1.2` and `SpringerResolutionAndCharacteristicCycles §§9.1 and 9.4` to the *Needs:* line, to the Dependencies paragraph of Layer 6 and to the two supplier contracts, and let the scope sentence say "the three sheaf theories on stacks and prestacks, as DG categories" with the two owners named in the list below it. Tested on the instance: with these citations each clause of "holonomic D-modules, with `f^!` for every morphism" and "constructible sheaves on `X(ℂ)`" has a provider, and the Check `Shv(𝔸¹) ⊊ D(𝔸¹)` is unchanged.

2. **F02** (P2) The target added to §6.5 is stated for every group pro-scheme `K`, and its route and sources give it only when `K` has a Levi decomposition

   §6.5 asks to prove, "for a group ind-pro-scheme `H`, a group pro-scheme `K ⊆ H` with `H/K` of ind-finite type, and `C` with a strong `H`-action", that the convolution functors "make `D(H/K)^K` a monoidal DG category acting on `C^K`". The route then identifies the coinvariants `D^*(H) ⊗_{D^*(K)} Vect` with `D(H/K)` through "coinvariants agree with invariants (Ber17, Theorem 4.2.4)". That theorem is proved for a group pro-scheme with a Levi decomposition `H_r ⋉ H_u`, `H_r` reductive and `H_u` pro-unipotent (Ber17, §4.2, opening; Ber17 line 1285), and the route itself says "when `K` has a Levi decomposition". For other `K` (a pro-torus `lim 𝔾_mⁿ` is a group pro-scheme in the sense §6.5 defines) nothing in the README or in the sources read gives the identification, so the target as quantified is unsupported and an implementer cannot finish it by the route. The group `G` of `G((t))` is also not introduced in §6.5, and the phrase "as `G[[t]] = G ⋉ G_1` does" is a Levi decomposition in Beraldo's sense only after one says what `G` is.

   The smallest change: put the hypothesis in the target sentence, "for `K` with a Levi decomposition `K = K_r ⋉ K_u`, `K_r` reductive and `K_u` pro-unipotent", open the second paragraph with "for an affine algebraic group `G` over `k`", and note that in characteristic zero `G[[t]] = G_r ⋉ (R_u(G) ⋉ G_1)` for a Levi subgroup `G_r` of `G`, so that the loop-group case the filed entry names is covered for every `G`. Tested: for `K = G[[t]]` the statement is unchanged; for `K = 1` it reads "`D(H)` acts on `C`"; for `K = H = G_1` it reads "`Vect` acts on `C^{G_1}`", in agreement with the second Check; the pro-torus is no longer claimed. The statement that `F ⋆ M` lies in `C^K` for `K`-equivariant `F` needs no such hypothesis and can stay general.

**Summary.** The repair of the first round is sound: the finding on strong `G((t))`-actions is repaired with definitions that agree with Beraldo's paper at every locator, and four of the five small corrections are applied in full. Two findings remain, both in Layer 6. §6.1 names the Betti and de Rham sheaf theories without citing the supplier sections that already define them (the first round left this as an open question; the owners exist on main). The target that the repair added to §6.5 is stated for every group pro-scheme `K`, while its route and its sources cover only `K` with a Levi decomposition. There are six small corrections and two format notes, none blocking; `Suggested.lean` elaborates with `sorry` as its only warning and none of its four theorems is padding.

## Repairs of the first round

| first-round remark | status | repaired passage |
|---|---|---|
| F01 (P2), strong `G((t))`-actions have no object `D(G((t)))` | repaired | §6.5 now defines pro-schemes, ind-pro-schemes, `D^*`, "`D^*(G((t)))` is the colimit of the `D(G((t))/G_r)` along the pullbacks", "a **strong action** of `H` on `C` is a module structure over `(D^*(H), ⋆)` (Ber17, §4.1)" and the invariants `C^K = Hom_{D^*(K)}(Vect, C)`; RY24 §1.3 is cited only for the functor `D(H/K) ⊗ C^K → C`. Every locator checked (below). The added target is R02. |
| C01, last sentence of the second Check of §1.1 | repaired | "used the regular character divided by `dim A` … would give `n` in both cases; for `τ` the regular character itself, `n · trace`, the Schur element is `1/n`". Recomputed: dual bases `n E_{ji}` and `n⁻¹ E_{ji}`, Schur elements `n` and `1/n`. |
| C02, the completed path algebra cited two ways | partly repaired | The prose reads `RepresentationTheory/QuiverRepresentations §0.2` throughout; the six *Needs:* and Dependencies citations read "Layer 0 (its section on the completed path algebra, which this roadmap adds)". See C02. |
| C03, docstring silent on the `𝔪/𝔪²` clause | repaired | The module docstring names "the second clause of the corank theorem (README §5.12)" as not statable, with the reason; `TauCeti.gradedCompletion` indeed carries no topology at the pin. |
| C04, E3.1 misdescribed | repaired | §6.2 *Needs:* "EnhancedDerivedSheaves E3.1 (Kan extensions); EnhancedDerivedSheaves E5:presentability.2 (limits of presentable categories)"; both headings exist on main. |
| C05, `δ_e` | repaired | "`δ_1 ⋆ F ≅ F ≅ F ⋆ δ_1`". |
| N01, long lines | repaired | sixteen lines still pass 101 characters, all holding one unbreakable code span or citation. |
| N02, third Check of §1.6 | repaired | "This Check tests little: on `A₁`, `S₃` and `B₂` linking without the `⊗ sgn` clause gives the same partition". |

## C01 — Two facts are attributed to FR25, §2.2.1, which states neither

§6.1 says that the independence of `D(X)` from the closed embedding is "cited from FR25, §2.2.1", and §6.2 that for a prestack locally almost of finite type `D(Y)` depends only on the classical affine schemes of finite type "(FR25, §2.2.1, cited)". That paragraph (FR25 lines 572–576) only says that `D(Y)` is defined as in another reference and names `f^!` and `f_{*,dR}`. Both facts are true. For §6.1 the independence follows from Kashiwara's equivalence (SpringerResolutionAndCharacteristicCycles §9.2) applied to the two embeddings into the product, and can be said so; for §6.2 either cite the work FR25 points to, with a manifest entry, or state the insensitivity as a fact of §6.2 with its one-line reason (a D-module on `S` is a module on a smooth ambient space supported on the underlying reduced classical scheme).

## C02 — The *Needs:* lines of Layer 5 describe the completed path algebra in words and say "which this roadmap adds"

Six places (§§5.1, 5.3, 5.4, 5.6, 5.7 and the Dependencies paragraph) read "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra, which this roadmap adds)". The clause is a remark inside a *Needs:* paragraph and stops being true wording once the unit stands in the supplier. When the unit `0.2` is in RepresentationTheory/QuiverRepresentations, write `RepresentationTheory/QuiverRepresentations §0.2` in the six places. The unit itself was read again: its id `0.2` is still free on main, it follows `### 0.1` in that layer's form, its locators (DWZ08, Definition 2.2, (2.2), (2.3), §2 and Proposition 2.4) are ones this README gives, and its argument that a homomorphism fixing the vertex idempotents maps `𝔪` into `𝔪′` is correct.

## C03 — §6.5 uses two theorems of the literature in its route without the status "cited"

Conventions item 8 says that a theorem the literature proves and a definition needs carries the status "cited" and is not a target. The route of §6.5 uses Ber17, Theorem 4.2.4, and Ber21, §2.5.4, without it, so a reader cannot tell whether they are targets of this roadmap. Write "(cited: Ber17, Theorem 4.2.4)" and "(cited: Ber21, §2.5.4)", or state them as facts of the section if they are meant as targets.

## C04 — The locators for the Hecke action in §7.1 point beside the passages that describe it

The action of `H^sph_x` on `Shv(Bun_G)` is cited to "AG15, §12.7; Ber21, §1.3.1; FR25, §2.6.1". Ber21, §1.3.1, says the definition is recalled in its §5.2 (it is, in §5.2.1), and FR25, §2.6.1, treats an abstract module category; the application to `D(Bun_G)` is its §2.6.2. Write "Ber21, §§1.3.1 and 5.2.1; FR25, §2.6.2".

## C05 — §4.2 says "a finite group acting linearly" where its sources and the scope section mean a finite subgroup of `GL(𝔥)`

EM10 (§2.5, Propositions 3.2 and 3.5) and EG02 take `G ⊂ GL(𝔥)`, and the scope section says "every finite linear group". For an action with a kernel the definition still makes sense, but the PBW theorem is then cited beyond what the two sources state. Say "a finite subgroup `W ⊂ GL(𝔥)`", or keep the wider form and say that the cited PBW theorem is for faithful actions.

## C06 — §3.2 attributes the construction of `σ_J` to Ruh22, Theorem 1.3, which states only that the bijection exists

Ruhstorfer's Theorem 1.3 gives a bijection `σ_J` with `σ_J(Irr(J | θ)) = Irr(J ∩ H | θ′)` and refers to Späth for the proof; the description through `P|_J ⊗ Q` and `P′|_{J∩H} ⊗ Q` is the README's. It is the standard construction and is correct (on `A = X = C₂` it sends `1` to `sgn`). Put the locator on the existence statement and say that the description is the construction through the tensor factorization of RepresentationTheory/InductionRestriction §7.5.

## N01 — Two `version_note` fields of `sources.toml` (FR25, BDT20) say "numbering to be checked against the published version": state which version's numbering the README uses.

## N02 — §1.2 and the scope section cite "the type-`A` Hecke algebra `H_n(q)` of TypeAHeckeAlgebras §1.4"; the algebra is §1.1 there and §1.4 holds its symmetrizing trace. Write "§§1.1 and 1.4".

## Questions for the author

- Is the monoidal action of `D(H/K)^K` on `C^K` (§6.5) true for every group pro-scheme `K`, through an identification of `D^*(H) ⊗_{D^*(K)} Vect` with `D(H/K)` that does not pass through invariants? I could not decide it from the sources read; if it is, a locator would let the target stay general (R02).
- §1.6, product of families: is there a locator in Lus84 §4.2? That text is uncertified and I could not read it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`, run from the content repository: four warnings "declaration uses `sorry`" (lines 79, 182, 201, 222) and nothing else. No `set_option`, no sorried data, no `lemma`; six `TauCeti.*` imports, all existing at the pin. `#check @name` for the 12 declarations on a scratch copy: every binder the README statements need is present (`[Finite V]`, `[∀ i j, Finite (A i j)]`, `[DecidableEq W]`, `(2 : k) ≠ 0 ∨ ∀ i, IsEmpty (A i i)`, `coeff 0 = 0`, `coeff 1` a sum of commutators); nothing changed since the first round except docstrings.

**One-tactic probe, all four theorems.** Each `sorry` replaced by `first | rfl | simp | infer_instance | (intros; trivial) | decide | exact?`: all four fail. No padding. The eight definitions and instances have real bodies and each is used by a theorem.

**Headline theorems.** (1) `τ(T_x T_y) = δ_{xy,1}`: stated (`heckeCanonicalTrace_Tw_mul_Tw`); generic degrees and families: named in the docstring as not statable (no Schur elements, no split semisimplicity of `CoxeterMatrix.HeckeAlgebra` over `ℂ(v)` at the pins). (2) Splitting, existence and uniqueness: stated. (3) Corank: the loop count is stated, the `𝔪/𝔪²` clause is named as not statable. The 12 backticked names the README gives as this roadmap's own are all declared.

**Adversarial table** (sampled targets, headlines, the targets of R01 and R02).

| statement | instances | values computed | result |
|---|---|---|---|
| §1.2 trace | `A₁`; coordinate on `T_s`; zero ring | `τ(T_s²) = τ(cT_s + 1) = 1`; central elements `1 + vT_s`, acting by `1 + v²` on `1_v` and `1 + v⁻²` on `sgn_v`; wrong coordinate has form `(0 1; 1 c)`; `0 = 0` | holds; Checks exclude the wrong model |
| §1.7 dual family | `B₂`; `S₃` | `ε′ ⊗ sgn`: values `(−1)(−1), (1)(−1)` on `s, t`, so `ε″`; `ρ ⊗ sgn ≅ ρ`; `N − a(ρ) = 3 ≠ 1`; `(2,1)′ = (2,1)` | holds |
| §2.3 Jordan decomposition | `SL₂(q)`, `s` split of order 2; equivariance convention | `ε_G ε_{C°(s)} = (−1)(−1)`; `⟨π′₀, R⟩ = 1 = ⟨J(π′₀), Ind 1⟩`; degree `(q² − 1)/(2(q − 1)) = (q + 1)/2`; nonsplit class gives `(q − 1)/2`; Späth's `χ^σ = χ ∘ σ ∈ E([σ*(s)])` gives `χ ∘ σ⁻¹ ∈ E([σ*⁻¹(s)])` | formula and `σ`-equivariance as in Spa25, Theorem B |
| §2.4 associated cocharacter | `GL₂`, `e = E₁₂`; `e = 0` | `Ad diag(t, t⁻¹) e = t² e`; `diag(t², 1)` has weight `2` and determinant `t²`, not in `SL₂`; `e = 0`: `L = T`, `T_der = 1`, `U(λ, ±1) = 1` | holds; second clause of the definition needed |
| §3.1 | `(Q₈, Z, χ)` | a degree-one `P` with `P|_Z = χ` has `α(i,j)/α(j,i) = χ(−1) = −1`, a non-symmetric factor set on `V₄` | non-trivial class; `χ` does not extend |
| §3.2 | `A = X = C₂`, `1` and `sgn` | every associated `P, P′` is `1, sgn`; `P(c) = 1`, `P′(c) = −1` | `≥` without `≥_c` |
| §3.3 | `(S₃, S₃, 1)`, `(S₃, S₃, sgn)`, `ℓ = 5` | `Z(S₃) = 1` gives `≥_c`; blocks are singletons, `bl(σ_X(χ))^X = bl(χ)` forces `χ′ = χ` | `≥_b` strictly finer |
| §4.1 | `ℤ/2`; `ℤ/3` by `ζ` | `s(α^∨) = α^∨ − ½(1 − λ⁻¹)·2 α^∨ = λ⁻¹ α^∨`; `s(y) = y − 2y`; `λ_s = ζ⁻¹`, `λ_{s²} = ζ` | holds; agrees with EM10 §§2.2, 2.5 |
| §4.2 | `ℤ/2`; `S₂` on `ℂ²`; contragredient | `⟨y, x⟩⟨2y, x⟩ = 2`, so `[y, x] = t − 2cs`; `[y₁, x₁] = t − cs`, `[y₁, x₂] = cs`; root and coroot of `s` on `𝔥*` are `α^∨, α` (eigenvalue `λ⁻¹` on `𝔥`) | holds; exchanged convention is `H_{t,c}(W, 𝔥*)` |
| §5.6 | loop `W = x`, `φ(x) = x + x²`; `x²` in characteristic 2 | `φ(W)^{(2)} = x²`; `∂_x x² = 2x = 0` while `x² ≁ 0` in `k[[x]]` | both hypotheses needed and present |
| §5.12, Lean corank | `x² + y³`; `x²y`; `xy + yx`; `d = 0` | ranks `1, 0`; `C + Cᵀ = (0 2; 2 0)`, rank `2` or `0`; under `x = Px′`, `C + Cᵀ ↦ Pᵀ(C + Cᵀ)P`; `|B| + |C| = d`, `rank ∂f₂ = |B|`; `0 = 0 − 0` | holds in every characteristic |
| Lean uniqueness | `xy` and `x² + xy + y²` on two loops over `𝔽₂` | both trivial (polar form `(0 1; 1 0)`), quadratic forms not isometric (one is anisotropic) | excluded by `(2 : k) ≠ 0 ∨` no loops; hypothesis needed |
| Lean existence | no arrows; `V` empty; `W^{(1)}` a non-loop arrow | `W = 0`, both summands empty, `span ∅ = grade 1 = 0`; a path `i → j`, `i ≠ j`, is `[e_j, p]` | holds |
| §6.1 (R01) | `D_{𝔸¹}`; providers | compact in `D(𝔸¹)`, so in `Shv` it would be a retract of a holonomic object, and `Ch(D) = T*𝔸¹` has dimension 2 | Check holds; two contexts have no cited provider |
| §6.5 (R02) | `H = K = 𝔾_m`, `X = 𝔸¹`, `M = δ_1`; `K = 1`; `K = H = G_1`; `K = lim 𝔾_mⁿ` | `(h, x) ↦ (hk, k⁻¹x)` moves `𝔾_m × {1}`, no descent without equivariance of `M`; `D(H)` on `C`; `Vect` on `C^{G_1}`; no Levi decomposition | definitions sound; target wider than its route |
| §7.1 | `G = 𝔾_m`; `G = 1` | `δ_m ⋆ δ_n = δ_{m+n}`; `Shv(pt)`; `pt/Ǧ ×_{ǧ/Ǧ} pt/Ǧ = (pt ×_ǧ pt)/Ǧ` | holds; agrees with §§7.8, 7.9 |
| §7.5 | `H = 1`; `X = pt` | `Rep = Vect`, one symmetric monoidal functor; `QLisse(pt) = Vect`, `pt/H` | holds |
| §7.6 | trivial `V`; `𝔾_m` | `O` acts as the identity; `L ↦ L(x)` | holds |
| §7.10 | `X = pt`; `d + tω`, genus `≥ 1` | `pt/H`; `(t − t′)ω = d log f` forces `f` constant | holds |

**Sources at their locators (the seeded sample).** §1.2: Lus03 §3.2 (a), §10.3, Lemma 10.4 (a)–(b), §15.1, §20.1 (c), §§20.2–20.4 (a). §1.7: BDT20 §1.3. §2.3: Spa25 §§2.1, 2.2, (2.1), §2.4, §2.6 with (2.6)–(2.10), Theorem B, Definitions 3.1 and 3.10, Proposition 3.11; Gec17 Theorem 5.10 and the Example of §3.3. §2.4: BDT20 §3.1, (3.1), (3.2), §3.4, Lemma 3.6. §3.1: Ruh22 §1.1; CS26 §2.B. §3.2: Ruh22 Definitions 1.1, 1.2, Theorem 1.3, Lemma 1.4; CS26 Definition 2.5, Lemma 2.6 (a)–(c). §3.3: Ruh22 Definition 1.6. §4.1: EM10 §§2.2, 2.5; EG02 §4. §4.2: EM10 Proposition 3.2, Remark 3.3, Example 3.4, Proposition 3.5; EG02 (1.15), Theorem 1.3; BAL24 §2.3. §5.6: DWZ08 Definitions 4.1–4.3, (4.4), Theorem 4.6. §5.12: BW25 Definition 4.3, Remark 4.4, Theorem 4.5 (with the paper's standing order-two assumption). §7.1: AG15 §§12.2.1, 12.2.2, Corollary 12.5.5, §12.7; Ber21 §1.3.1, Theorem 1.3.3; FR25 §§2.6.1, 2.6.2 (C04). §7.5: AGKRRV §1.4 (connected `G` for Part I), §1.4.2, Example 1.4.3, Main Theorem 1.4.5, §4.1.3, Lemma 4.1.4, Proposition 4.1.8, §8.4.9. §7.6: AGKRRV Main Theorem 14.3.2, §14.3.3; GLC1 (1.1), Remark 1.1.6, Theorem 1.2.4, §1.2.5. §7.10: AG15 §10.1.1, Lemma 10.1.6, §10.2.5, §10.4.3, Proposition 10.4.5; AGKRRV §4.1.1, Example 4.1.5. The repaired §6.5: Ber17 §1.1, §2.2.1, §§3.1.1–3.1.3, §§3.3.2–3.3.3, Lemmas 3.4.2, 3.4.3, 3.4.5, §4.1, §§4.1.1–4.1.2, §4.2, Theorem 4.2.4, §4.3.4; Ber21 Remark 2.5.3, §2.5.4; RY24 §1.3. Sections the first round did not tabulate, read now: Ruh25 Definition 9.1 and Remark 9.2 (§3.7); BDT20 §4.1 (§2.5); DG16 §0.2.3, Remark 0.2.9, §0.3.1, Theorem 0.3.4, §0.4.1, §§1.4.1–1.4.2 (§§7.2, 7.3); FR25 §§2.2.1–2.2.4, 2.4.1, 2.4.2, 2.5.1, Example 2.5.1.1, §§5.1.1–5.1.3, 5.2.1, 2.7.1 (§§6.1, 6.2, 7.4, 7.7); Ber21 §§1.3.6–1.3.11, Definition 1.3.8 (§7.9); AG15 (8.3), §8.2.2, §8.1.5, §8.3.1, Definitions 4.1.4, 4.1.5, Lemma 4.1.7, Corollary 4.3.3, (8.4), §§9.1.1, 9.2.1, Corollaries 9.2.7, 9.2.8, Proposition 10.6.6, §11.1.6, §8.2.11, Corollary 8.2.12, Remark 8.2.13, Theorem 4.2.6, Corollary 8.2.8 (§7.8). All agree with the README except as C01, C04 and C06 say.

**Library declarations at the pin.** Every backticked Tau Ceti and Mathlib name of the README was resolved again: `CoxeterMatrix.HeckeAlgebra`, `.lift`, `.T_mul_self`, `.Tw_mul_Tw`, `.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` (`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`), `.basisTw` (`Hecke/Basis.lean`), `TauCeti.poincarePolynomial`, `TauCeti.eval_one_poincarePolynomial` (`Coxeter/Poincare.lean`), `CoxeterSystem.parabolic` (`Coxeter/Parabolic/Basic.lean`), `TauCeti.TypeAHeckeAlgebra.canonicalTrace`, `canonicalTrace_Tw_mul_Tw` (`Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean`), `TauCeti.irreducibleCharacters`, `TauCeti.ClassFunction.characterPairing`, `TauCeti.IsProjectiveRep`, `TauCeti.IsProjectiveInertiaExtension`, `.tensorRep`, `Representation.finrank_dvd_card`, `TauCeti.gelfandGraev`, `TauCeti.pathAlgebra`, `TauCeti.PathAlgebra.vertexIdempotent`, `.grade`, `.mapAlgHom`, `.mapAlgHom_mem_gradeBy`, `.gradeBy_const_one`, `.cyclicDerivative`, `.cyclicDerivative_mul_comm`, `.cyclicDerivativeCyclicQuotient`, the cyclic identity, `TauCeti.pathSpan`, `TauCeti.commutatorSubmodule`, `TauCeti.cyclicQuotient`, `TauCeti.cyclicQuotientEquivOfComm`, `TauCeti.gradedCompletion`, `TauCeti.mem_gradedCompletion_iff`, `TauCeti.toGradedCompletion`, `TauCeti.ginzburgThreeDifferential`, `TauCeti.IceQuiver.mutation`; Mathlib `CoxeterSystem.lengthParity`, `LinearMap.BilinForm.dualBasis`, `LinearMap.BilinForm.exists_orthogonal_basis` (it asks `Invertible (2 : K)`), `Representation.ind`, `RootPairing.pairing_same`, `SkewMonoidAlgebra`. All exist.

**Supplier citations.** Every cited section was resolved against main as it is now (heading read); DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks at the heads of the open pull requests that add them, both earlier in the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | Hecke algebra of a finite Weyl group with `(T_s−v)(T_s+v⁻¹)=0` |
| §2.1 | ReductiveGroups Layers 7, 7a, §7a.5; ReductiveGroupsPartII §RG2.5.1; DeligneLusztigTheory §1.2 | yes | yes | |
| §2.2 | DeligneLusztigTheory §§1.2, 1.8; InductionRestriction Layer 5 | yes | yes | the roadmap is nested under RepresentationTheory |
| §2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | |
| §2.4 | ReductiveGroups Layers 4, 7, 7b; NilpotentOrbits §§2.1, 2.2 | yes | yes | |
| §2.5 | ReductiveGroups Layer 4 | yes | yes | |
| §2.6 | ReductiveGroups §7i.1; InductionRestriction Layer 2; FiniteReductiveGroups §2.1 | yes | yes | the roadmap is nested under RepresentationTheory; FiniteReductiveGroups is nested under RiemannHypothesisForDirichletLFunctions |
| §3.1 | InductionRestriction §§7.2, 7.5 | yes | yes | the roadmap is nested under RepresentationTheory |
| §3.2 | InductionRestriction §7.5 | yes | yes | the roadmap is nested under RepresentationTheory |
| §3.3 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is nested under RepresentationTheory |
| §3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | |
| §3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes | yes | |
| §3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2; ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is nested under RepresentationTheory |
| §3.7 | FiniteGroupInvariants §1.5; ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| §4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | |
| §4.2 | McKaySkewGroup §§3.1, 3.2; ReflectionInvariantTheory Layers 2 and 3 | yes | yes | |
| §5.1 | QuiverRepresentations Layer 0 (the unit `0.2` of this package) | the unit is in `additions/` | yes | C02; nested under RepresentationTheory |
| §5.4 | QuiverRepresentations Layer 0 (the unit `0.2` of this package) | the unit is in `additions/` | yes | C02; nested under RepresentationTheory |
| §5.6 | QuiverRepresentations Layer 0 (the unit `0.2` of this package) | the unit is in `additions/` | yes | C02; nested under RepresentationTheory |
| §5.7 | QuiverRepresentations Layer 0 (the unit `0.2` of this package) | the unit is in `additions/` | yes | C02; nested under RepresentationTheory |
| §5.2 | ZigzagPreprojective §6.1 | yes | yes | |
| §5.3 | QuiverRepresentations Layer 0 (the unit `0.2` of this package); DonaldsonThomasTheoryDictionary §4.2 | the unit is in `additions/`; yes (open head) | yes | C02; QuiverRepresentations is nested under RepresentationTheory |
| §5.8 | ClusterAlgebras §1.1 | yes | yes | matrix mutation |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.2; EnhancedDerivedSheaves E5:presentability.1; GlobalShtukasAndFunctionFieldLanglands §1.4; EtaleDualityAndPerverseSheaves Layer 2 | yes | partly | R01: the Betti and holonomic categories are not among them |
| §6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 (open head); SchemeAndStackFoundations §§1.19, 1.21; EnhancedDerivedSheaves E3.1, E5:presentability.2; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| §6.3 | SpringerResolutionAndCharacteristicCycles §8.5; EtaleCohomologyFoundations §F.2.3; SchemeAndStackFoundations §§1.19, 1.22 | yes | yes | |
| §6.4 | ReductiveGroups Layers 7, 7b; SchemeAndStackFoundations §1.21; SpringerResolutionAndCharacteristicCycles §2.1; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| §6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3; FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §1.7; GeometricRepresentationCategories §1.1 | yes | yes | D-modules on the loop group are now stated in §6.5 itself |
| §7.1 | FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7; KloostermanSheavesAndBesselIsocrystals §1.3; GeometricSatakeAndFusion §2.4; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.2 | ReductiveGroups Layer 7b; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.4 | NilpotentOrbits Layer 1; EndoscopicTransferAndUnitaryTraceComparison §3.1; GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | |
| §7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 (open head); EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| §7.6 | QuasicoherentSheavesOnPrestacks §2.2; EnhancedDerivedSheaves E5:presentability.2; AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | |
| §7.7 | VirtualFundamentalClass §0.2; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2; EnhancedDerivedSheaves E5:presentability.1, .2; LanglandsParameterStacks §§1.16, 1.17 | yes | yes | |
| §7.9 | EnhancedDerivedSheaves E5:presentability.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| §7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4; EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |

**Dependency check.** Output: `depcheck: 118 roadmaps, 542 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary; QuasicoherentSheavesOnPrestacks` and `sections: 0 finding(s)`. None of the never-cite roadmaps is cited.

**Duplication audit.** By object, on main and at the open heads: Schur elements (one hit, an unrelated notion in PSHAlgebras), generic degrees of Hecke algebras, character triples, rational Cherednik algebras (a bibliography line in MacdonaldParkingFunctions), right-equivalence of quivers with potential (only the commutative notion of RightEquivalenceOfFormalPowerSeries, an open pull request outside the merge order, which is why §5.11 states the Hessian corank here and says where it belongs), Jordan decomposition of characters, generalized Gelfand–Graev characters, the inductive conditions, restricted local systems, the spherical Hecke category, ind-pro-schemes and strong actions: no second owner. The one object with an owner that the README does not cite is R01. Both planned supplier statements have their record in `additions.json`.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII, KloostermanSheavesAndBesselIsocrystals (TannakaDualityForStacks shares no object); the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; the Hecke algebra of a Weyl group, holonomic D-modules and their operations are SpringerResolutionAndCharacteristicCycles' (the last two uncited, R01) and Schur elements this roadmap's; the Alperin–McKay predicate is ModularCharactersAndBlocksPartII's and the inductive conditions this roadmap's; the perverse Satake category is KloostermanSheavesAndBesselIsocrystals' and GlobalShtukasAndFunctionFieldLanglands' and the full spherical category this roadmap's.

Downstream use: the inductive McKay condition as Cabanes and Späth state it (the filed entry), 6 clauses: Sylow subgroup and `Aut(X)_S` → Mathlib `Sylow`, `MulAut`; `Irr_{ℓ′}` → §3.4; action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → Mathlib `SemidirectProduct`; `≥_c` → §3.2 on §3.1; equivariant bijection → §3.5.

Downstream use: "the reduced part of a quiver with potential is well defined" (the filed entries of Casals and Gao), 5 clauses: completed path algebra → the unit RepresentationTheory/QuiverRepresentations §0.2; cyclic equivalence → §5.1; right-equivalence and direct sum → §5.4; trivial and reduced → §§5.5, 5.6; existence and uniqueness → §5.7, written in Lean in the package's file with no hypothesis the README lacks.

Downstream use: "a category with a strong `G((t))`-action carries an action of `D(Gr_G)^{G[[t]]}` on its `G[[t]]`-invariants" (the filed entry of Raskin and Yang), 4 clauses: `D^*(G((t)))` and strong action → §6.5; invariants → §6.5 with §6.2; `D(Gr_G)^{G[[t]]}` → §7.1; the action → the target of §6.5, for `K = G[[t]]` (R02 concerns other `K`).

Filed text: 28 sections compared; departures: none. Three statements differ from their filed wording and each is a recorded correction: the reduced part and reducedness (`W^{(1)} = 0`, the loop case a target; `corrected: F02`), zero singular support (`QLisse`; `corrected: F03`) and convolution (equivariance on `M`, the loop group through `D^*`; `corrected: F01`), and each correction is right (one loop with `W = x`; `IndLisse(ℙ¹) ≠ QLisse(ℙ¹)`; `𝔾_m` acting on `𝔸¹` with `M = δ_1`). The filed Hessian citation is carried as §5.11, which says where the notion belongs. The filed rule on `Suggested.lean` is carried as the headline statements only. The filed text names no end goal, and the Summary names none.

Source independence: 16 passages compared with 13 sources (Ber17, Ber21, RY24, Lus03, BDT20, Spa25, Ruh22, CS26, EM10, DWZ08, BW25, AGKRRV, DG16), none shared beyond what the mathematics forces (the clauses of CS26 Definition 2.7, Ruh22 Definition 1.6 and BDT20 §3.4, the ten words defining a pro-scheme in Ber17 §3.1, five words of DG16 Remark 0.2.9); largest share DWZ08, 52 of about 270 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

## Not verifiable

- Lus84 (§§4.1, 4.2), DM20 (§11.5, Definition 11.1.10), GM20 (Definition 1.5.17, Theorem 2.6.22) and Car85 (Chapter 4) are recorded as uncertified: the recursive definition of families and the general existence of Jordan decompositions were checked on instances only.
- The published versions of the sources: every text read is the arXiv version the manifest records.
- LNY24 §1.3.2 (§6.4), FGV01 §§4.1.1–4.1.3 (§7.7) and CG24 (Layer 5 opening) were not opened this round; they carry no stated result.

## Source issues

- **Misprint** in Lus03 at §20.15, proof of the transitivity formula (a): the source says the inequality `a_{E″} ≤ a_{E′} ≤ a_E` holds by 2.10(a); it should be 20.14(a); affects nothing.
- **Misprint** in AGKRRV at §H.1.2: the source says `F ∈ Shv(F)` and speaks of irreducible components of constructible sub-objects; it should be `F ∈ Shv(Y)` and the components of the singular supports of those sub-objects; affects nothing.

## For the human reviewers

- §5.7 states the splitting theorem with loops, over any field of characteristic other than 2 and any finite quiver, as this roadmap's own target; the refereed sources read state it without loops (DWZ08, Theorem 4.6) and for one vertex over `ℂ` (BW25, Theorem 4.5).
- §6.5 states as a target that `D(H/K)^K` is monoidal and acts on `C^K`; no source read states it in this form (Ber17, Ber21, RY24 give the ingredients).
- AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the References as arXiv preprints; the venues on the `Scope:` line come from the manifest's DOIs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ffe6897bb04f92b5b73fbe426adeaf9efdebf2db", "job": "REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
