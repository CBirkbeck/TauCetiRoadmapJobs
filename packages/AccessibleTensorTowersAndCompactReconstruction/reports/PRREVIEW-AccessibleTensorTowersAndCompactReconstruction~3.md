# Review of AccessibleTensorTowersAndCompactReconstruction (pull request #6785 at 3b600d7)

**Verdict:** needs changes

**Summary.** Needs changes, for four reasons. §6.1 claims a unique extension of the inverse-braid adjoint to every admissible tower of §3.1, which fails for the full endomorphism tower; §§5.2–5.3 take the free action of the fermion from OcneanuRigidity §9.2, which assumes a balanced structure that Layers 0–5 do not have; §7.3 proves again that the centre of a weakly group-theoretical category is weakly group-theoretical, which FusionArithmeticAndLifting §0.2 owns; and §2.1 cites a finite-index section for a subgroup of infinite index. Both findings of the previous review are repaired. There are five small corrections and one format note, none blocking, and one question; the humans should note that the main source is an unpublished preprint.

## R01 (P2) — §6.1 extends the adjoint "uniquely" to every admissible tower of §3.1, and that is false for the full tower `H_n = M_n`

An implementer of §6.1 is asked to prove, for any `A_n ⊆ H_n ⊆ M_n` satisfying §3.1, a statement that has a counterexample, and §6.2 then builds on it. The sentence is "Extend it uniquely to an admissible tower H_n of §3.1, and in particular to H_n=E_n, by factorization (x⊗e)†=x†⊗e†" (lines 430–433).

Take `M = Vec`, `Y = ℂ²`. Then `A_n` is the image of `ℂ[S_n]` on `(ℂ²)^⊗n` with `σ† = σ⁻¹`, and `H_n = M_n = Mat_(2ⁿ)(ℂ)` satisfies §3.1: juxtaposition holds, `q_n = 1`, and cancellation is vacuous. For `h = diag(1,2)` the map `x ↦ (h^⊗n)⁻¹ x* h^⊗n` is a C*-involution on every `M_n`, compatible with juxtaposition, and it agrees with the standard one on `A_n` because `A_n` commutes with `h^⊗n`; but it sends `E₁₂` to `½E₂₁`, not `E₂₁`. So two extensions exist. The factorization route is also unavailable there: `x⊗e ∈ A_(1+m)` forces `g x g⁻¹ = x` for all `g ∈ GL₂`, so `E₁ = ℂ ≠ M₁` and a non-scalar `x` has no auxiliary idempotent. The source's Proposition 8.3 is about the accessible closure of an intermediate tower of C*-algebras, not about every tower of Theorem 1.3.

Replace the sentence by the source's hypothesis: for unital subalgebras `A_n ⊆ Ã_n ⊆ M_n` closed under juxtaposition, each a C*-algebra with unitary braids and juxtaposition preserving adjoints, the adjoint extends uniquely to `H_n = {x : x⊗e ∈ Ã_(n+m) for some nonzero idempotent e ∈ Ã_m}`; the case `Ã_n = A_n` gives `E_n`.

## R02 (P2) — §§5.2 and 5.3 take the fermion's free action from OcneanuRigidity §9.2 under a hypothesis this roadmap does not have

The sVec case of the finite core rests on `f⊗X ≇ X` for simple `X` and on `Nat(f⊗id, id) = 0`. §5.2 takes "the free action of the transparent fermion on simple objects from OcneanuRigidity §9.2" (lines 365–366) and §5.3 the vanishing "from OcneanuRigidity §9.2" (lines 389–390). That section, as this pull request adds it, states both for `C` "with a balanced structure `θ`" and `θ_f = −id_f`, and proves them by comparing twists. Here `M` is an arbitrary braided fusion category with centre sVec, the conventions say "No pivotal, spherical or unitary structure is assumed for the first five layers" (lines 24–25), and the fermion is known only through its signed symmetry `c_(f,f) = −1`. A braided fusion category is not known to carry a balanced structure, and removing that assumption is the point of §7.3, so the supplier's hypothesis cannot be met.

The statement is true without a twist. For the Drinfeld isomorphism `u_X : X → X**` one has `u_(f⊗X) = u_f ⊗ u_X` when `f` is transparent; the double-dual trace is multiplicative and invariant under isomorphism, its value on `u_f` is `−1` when `c_(f,f) = −1`, and it is a unit on a simple object (PivotalSpherical §6.1). An isomorphism `f⊗X ≅ X` would give `Tr(u_X) = −Tr(u_X)`, so `Tr(u_X) = 0`, a contradiction outside characteristic 2. Either state OcneanuRigidity §9.2 in that form as well (an invertible transparent `f` with `c_(f,f) = −id`, no balanced structure), or prove it in §5.2 with PivotalSpherical §6.1 on its `*Needs:* ` line.

## R03 (P2) — §7.3 proves that the centre of a weakly group-theoretical category is weakly group-theoretical, which FusionArithmeticAndLifting §0.2 already states

Two roadmaps would each carry the definition of the class and its closure under centres. §7.3 says "prove first that Z(C) is weakly group-theoretical: … carry a weakly group-theoretical witness along the Deligne product and along that Morita equivalence" (lines 554–558). FusionArithmeticAndLifting §0.2, an open new roadmap in the pull request that also carries BasedRingsAndFusionGradings (already a declared supplier here), constructs the weakly group-theoretical predicate with its Morita witnesses and proves that such categories "are closed under tensor products, opposites, centres, fusion subcategories and dominant tensor images". WeaklyGroupTheoreticalBraidImages §§2.1–2.2, which §7.3 cites, takes the class from the same place.

Cite FusionArithmeticAndLifting §0.2 for the closure under centres, add it to the `*Needs:* ` line of §7.3, and drop the proof sketch; what stays as this roadmap's target is the unitarization of `Z(C)` and its transport to `C`.

## R04 (P2) — §2.1 cites InductionRestriction §5.4 for restriction to the meridian subgroup, which has infinite index

§2.1 says "restrict them to the meridian groups by InductionRestriction §5.4" (lines 163–164). That section's standing hypothesis is a subgroup `H` of finite index, and its restriction statement goes through `H.normalCore` with `[K.FiniteIndex]`. The meridian subgroup `N_m ⊲ PB_(m+1)` has quotient `PB_m`, infinite for `m ≥ 2`, so the section does not cover the use. The statement needed is the semisimplicity of the restriction of a finite-dimensional semisimple representation to an arbitrary normal subgroup, which is InductionRestriction §5.2 on main ("No finiteness of `G`"), applied to simple summands.

Cite InductionRestriction §5.2 in the sentence and on the `*Needs:* ` line of §2.1. §5.4 is then needed only where finite-index ascent from `PB_n` to `B_n` is used (§6.4).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | BraidImageFiniteness §0.1 | yes, open new roadmap | yes | `ρ : B_n → Aut(T_n(X))`, n = 0, 1, reparenthesisation |
| 0.1 | TensorEndomorphismLocalizations §0.1 | yes, open new roadmap | yes | `A_n` as a subalgebra, equal-kernel localization, injective `A_n → End(Wⁿ)`, juxtaposition |
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes, main | yes | |
| 0.2 | TensorEndomorphismLocalizations §0.2 | yes | yes | positive-power generation; uniqueness of the normalized positive trace on the full tower |
| 0.2, 2.3 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 2.1 | GeometricBraidedFunctorsAndSemisimplicity §§0.1, 3.3, 4.1 | yes, open new roadmap | yes | §4.1: faithful semisimple `A_n`-module, blocks, central idempotents |
| 2.1 | InductionRestriction §5.4 | only at an open revision, which the description names | no | finite index assumed; the meridian subgroup needs §5.2 (R04) |
| 2.1 | ModularSchurWeyl Layer 0 | yes, main | yes | `S(d,n) ≅ End_(S_n)(T)`, orbit-indicator basis |
| 2.3 | TensorGroupActionsAndEquivariantization §§1.1, 2.1–2.2, 3.2 | yes, main | yes | §3.2: braiding descends when `Rep(G)` lies in the centre |
| 2.3, 3.2, 5.1, 5.3 | TannakianCategories §§1.2, 2.2, 4.4 | yes, main | yes | §4.4: super fibre functors, Schur functors, `Rep(G, ε)` |
| 2.3 | BraidedFusionAndModularData §1.2 | yes, main | yes | transparent centre |
| 4.1, 4.2 | UniversalAbelianTensorFactorizations §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.3 | yes, open new roadmap | yes for §4.1 | §4.2 also uses §1.2 and a stage comparison (C02) |
| 5.1 | FiniteTensorAndExactModuleCategories §3.1 | yes, main | yes | internal Hom |
| 5.2, 5.3 | OcneanuRigidity §9.2 | yes, added by this pull request | finiteness of `π₀ Aut_⊗`: yes; fermion: no | balanced structure assumed there (R02) |
| 5.2 | TensorMoritaAndCentres §0.1 | yes, main | yes | |
| 5.3, 6.3 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2 | yes, main | yes | |
| 5.4, 7.1 | BasedRingsAndFusionGradings §§3.1–3.3 | yes, open new roadmap | yes | §3.3: weak integrality, square classes |
| 6.1, 6.2, 6.4, 7.3 | CategoricalOperatorAlgebras CA1a, CA2a | yes, main | yes | |
| 6.3, 6.4, 7.2, 7.3 | CategoricalOperatorAlgebras CA2c, CA2d | yes, added by this pull request | yes | crossed product by an even symmetric kernel in the centre; unitary braiding, Morita and equivariantization transport |
| 6.4 | InductionRestriction §5.4 | only at the open revision | yes | ascent from `PB_n` to `B_n`, index `n!` |
| 7.1, 7.2 | TensorEndomorphismLocalizations §§3.1, 4.1 | yes | yes | sufficient localization; unitary form and transport along a tensor equivalence |
| 7.3 | WeaklyGroupTheoreticalBraidImages §§2.1–2.2 | yes, open new roadmap | yes | §2.2: property F for every weakly group-theoretical braided category |
| 7.3 | TensorMoritaAndCentres §§1.1, 2.2, 3.1 | yes, main | yes | `Z(C)` as the dual of `C ⊠ C^rev`; closure of the class is FusionArithmeticAndLifting §0.2 (R03) |
| 7.3, 7.4 | PivotalSpherical §§6.1–6.3 | yes, main | partly | §6.3 gives the positive pivotal structure; "unitary implies pseudo-unitary" is not there (C05) |

## C01 — §4.3 asks to split an idempotent that the composite on `Λ` does not induce

"For the possibly nonidentity composite p on Λ, construct its image in D, split its induced idempotent" (lines 326–327). The composite `(β⊗1)(1⊗α)` realizes to `J K` with `J` monic and `K` epic; it is idempotent only when `K J = 1`, and the source takes its image in the abelian category for exactly that reason (Proposition 5.8; an idempotent appears only in Remark 5.9, when `K J` is invertible). Say that the dual is the image of the composite, with the induced cup and cap, and drop the splitting.

## C02 — §4.2 attributes the comparison of `D_ℓ` with its stages to Mathlib

"For a degree-ℓ object represented at stage t" (line 308) uses that every object and every isomorphism of `D_ℓ` occurs at a finite stage, and the `*Needs:* ` line lists "Mathlib … filtered presentation comparisons". Mathlib has no free abelian hull, and UniversalAbelianTensorFactorizations states no such comparison. The transition functors between stages are its §1.2 (compatible lifts), which the line does not list. Add UniversalAbelianTensorFactorizations §1.2 and say that the stage comparison is proved in §4.2.

## C03 — §0.1 has no locator, and the locator of §0.2 covers only what that section imports

The description says "Every target now carries its locator in version 2". §0.1 has none: `A₀ = A₁ = ℂ` and the injectivity of `M_n ⊗ M_m → M_(n+m)` are the opening of the source's §4.1, and `Φ₀ = id` the opening of its §4.2. §0.2 cites Lemma 2.5, the trace uniqueness now taken from TensorEndomorphismLocalizations; its own targets are `z_(V,S)` (source §2.1), `q_V` (Definition 4.9) and the bounded shifts (proof of Proposition 4.5, the display numbered (10)).

## C04 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.QA"`. The roadmap builds algebra (braided fusion categories), and its suppliers of the same topic on main (TensorMoritaAndCentres, PivotalSpherical, OcneanuRigidity, BraidedFusionAndModularData) carry the key. Without it no worker that chooses for itself picks the roadmap up.

## C05 — §7.4 passes from unitarizable to pseudo-unitary without naming what gives it

"prove all C^σ unitarizable and hence pseudo-unitary" (lines 581–582) needs positivity of the dimensions of a unitary fusion category, which is CategoricalOperatorAlgebras CA2a; PivotalSpherical §§6.1–6.3, the only supplier on the `*Needs:* ` line, defines pseudo-unitarity but does not relate it to unitarity. Add CA2a to the line.

## N01 — Two places a reader cannot follow

"Do not route this through a positivity criterion that no target of this roadmap states" (lines 551–552) answers a text that is no longer there; a reader cannot tell which criterion is meant. In the reference list, Terenzi and Müger are cited without a locator.

## Questions for the author

- §6.2 cites the source's Lemma 8.4 and Proposition 8.5, which change the generator to the sum of the simples, adjoin the projections onto them and invert a projection with image `1`. The README instead repeats §3.2 "with orthogonal projections". In §3.2 the corner of `T⊗S*` is cut out by an idempotent `i r` with `r i = 1`, which need not be self-adjoint. Is the step meant to replace it by its range projection, and where is it shown that the cups, caps and independent permutations stay in the new corners? I found no written proof of this route to check it against.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 image algebras, juxtaposition | n = 0, 1; reducible Y | `A₀ = A₁ = ℂ`; source §4.1 gives injectivity of `M_n⊗M_m → M_(n+m)`; §4.2 `Φ₀ = id` | agrees | C03 |
| 0.2 bounded return shifts | `1 ≺ Y^h`; Y of order 2 | `S ≺ Yⁿ ⇒ S ≺ Y^(n+h)`, gaps ≤ h; order 2: gaps = 2 | true | C03 |
| 1.1 accessible algebra | m = 0, e = 1; cancellation | `A_n ⊆ E_n`; `x⊗(p⊗e) ∈ A_(n+m+r)` | agrees with Definition 4.1, Proposition 4.2 | none |
| 1.2 partial-trace extension | e = 1; two auxiliaries | `Θ_n = Φ_n` on `A_n`; `Φ(f⊗x)⊗P_e = P_f⊗Φ(x⊗e)`; `Tr P_e = rank > 0` | agrees with Proposition 4.3 | none |
| 2.1 growth | r = 1; r = 2, t = 2, 3; d = 1 | `binomial(t,0) = 1`; `10 = 3²+1²`; `20 = 4²+2²`, `2 ≥ 8/20`; `multichoose(r²,t) = binomial(t+r²−1, r²−1)` | agrees with Proposition 4.5 | R04 |
| 2.2 common idempotent | S transparent; d = 1 | `K_m(S) = S⊗Y^m`; bound `(d−d⁻¹)^m = 0 < b_m` | agrees with Lemmas 4.7–4.8, Theorem 4.10 | none |
| 2.3 de-equivariantization | kernels; index of `N_m` | `Q(ρ_X(a)) = ρ_Y(a)`, faithful ⇒ equal kernels; `FPdim C = |J|·FPdim M` | agrees with Proposition 2.2 | none |
| 3.3 rectangular words | degree of `C_t(v)` | `h + rk(a−1) + ka(t−r) = ℓ + kat`, `ℓ = h − kr` | agrees with Lemma 5.3 | none |
| 4.1 Serre factorization | grading | no maps between degrees; finite support; `F(L) = Y` | agrees with Proposition 5.5 | none |
| 4.2 rational rank | D = 1; stage t → t+1 | `ν(1) = 1`; dimension multiplies by `w_T`, cancelled by `w_T^(−t)` | agrees with Proposition 5.6 | C02 |
| 4.3 rigidity | degree of Λ; composite on Λ | `−k + (k−1) = −1`; `F(a) = J K`, idempotent iff `K J = 1` | statement agrees with Proposition 5.8 | C01 |
| 5.2 balanced Z | block `ℂ^r`; simple Y | `e^a⊗e_b = δ_ab e^1⊗e_1`: one copy; simple Y: `F(A) = 1`, `Z = L*⊗L` | agrees with Lemma 6.1 | R02 |
| 5.3 finite Γ | character isomorphic to identity; 2-cocycle `t` | `η_(F(Z))π₀ = π₀(g*⁻¹⊗g) = π₀`; `H² = 0` and `C¹ = Nat(f⊗id,id) = 0` give `t = 0` | agrees with Lemma 6.4, Proposition 6.5 | R02 |
| 5.4 trace equality | idempotent onto `1 ≺ Z` | `1/ν(Z) = 1/FPdim F(Z)`; `FPdim C = |J|·FPdim M` | agrees with Proposition 7.1, Lemma 2.4 | none |
| 6.1 adjoints | `M = Vec`, `Y = ℂ²`, `H_n = M_n`; `H_n = E_n` | two involutions agree on `A_n`, give `E₂₁` and `½E₂₁` on `E₁₂`; `E₁ = ℂ` | false for admissible towers; true for accessible closures (Proposition 8.3) | R01 |
| 6.2 unitary duality | route of the source | source: generator `⊕S_i`, projection Π with image 1; README: §3.2 with projections | conclusion agrees with Proposition 8.5; route not checked | question |
| 6.4 compact images | finite image; `Hom(1,Xⁿ) = 0`; three conditions | finite ⊂ compact; empty condition; Haar average invariant and positive | agrees with Corollary 8.10, Lemma 8.2 | none |
| 7.1 necessity, simple equivalence | X = 1 | `(ℂ, 1)` localizes; `FPdim² = 1 ∈ ℤ` | agrees with Theorems 1.1, 1.2 | none |
| 7.2 unitary localization | X = 1 in a non-unitarizable C | `⟨1⟩ = Vec` unitarizable; conclusion is about `⟨X⟩` only | agrees with Corollary 8.7 | none |
| 7.3 property F | route to weak integrality; centre of a WGT category | finite ⇒ compact in every `C^σ` ⇒ §7.4; `Z(C) ≃ (C⊠C^rev)*_C` | agrees with Corollaries 8.8–8.9 and the chain after 8.10 | R03 |
| 7.4 Galois-compact | σ = id; general σ | `dim C = FPdim C`; `σ(FPdim C) = FPdim C`, rational algebraic integer | agrees with Remark 8.11 | C05 |
| fermion freeness (OcneanuRigidity §9.2) | sVec; `Rep(S₃)` sign; no twist | `Tr(u_f) = −1` gives `Tr(u_X) = 0`; sign has `c = +1`, fixes the 2-dimensional simple | true with `c_(f,f) = −1` alone | R02 |
| Checks: `q_k ∉ A_k` | `Y = 1⊕U`, k = 1 | `A₁ = ℂ` acts by one scalar; `q₁` by 0 on U and 1 on 1 | true | none |
| `partial_trace_recovers_factor` | `simp` | reduces to `(Σ_j U i k · P j j)/tr P = U i k`; not closed | true, not one tactic; marked a sanity check | none |
| `nonzero_idempotent_trace` | `simp`, `exact?` | no progress; no library lemma closes it | true; marked a sanity check | none |

- Source locators checked against the text: 38 locators of Galindo–Rowell–Ruan v2 on the 24 `Source:` lines, each read at its statement; Rowell–Wang Conjecture 4.1 and Theorem 4.5.
- Library declarations opened at the pin: `TauCeti.SchurAlgebra.finrank` (`TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`), `Nat.multichoose_eq` (`Mathlib/Data/Nat/Choose/Basic.lean`), `TauCeti.tensorPowShiftIso` (`TauCeti/CategoryTheory/Monoidal/Braided/TensorPow.lean`, no braid-group action there), `TauCeti.CStarCategory` (`TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`).
- Cross-roadmap citations resolved: 16 roadmaps, the rows of the table; 6 at open heads, 1 at an open revision, 2 added by this pull request, the rest on main.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic line. Section check: 28 citations not resolvable on main, no cycle, no held need, no section without needs, no unsectioned layer.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else; the elaborated types of both declarations carry every binder (the file has no section variables).
- Description against the head: 25 targets counted; the two supplier additions, the absence of a SchurWeyl change and the 17 reclassified sections confirmed.
- Downstream use: necessity (source Theorem 1.2), 6 clauses: nonzero X in a complex braided fusion category → conventions; localization `(W, R)` → TensorEndomorphismLocalizations §0.1; `⟨X⟩` → its §0.2; weakly integral → BasedRingsAndFusionGradings §3.3; reduction to centre Vec or sVec → §2.3; fermion acting freely in the sVec case → no provider under the roadmap's hypotheses (R02).
- Downstream use: compact-image criterion (source Corollary 8.10), 4 clauses: tensor generator X ≠ 0 → conventions; unitarizable → CategoricalOperatorAlgebras CA2a; relatively compact image in `End(Xⁿ)^×` → §6.4 with BraidImageFiniteness §0.1; adjoint on accessible endomorphisms → §6.1 as repaired by R01. Neither is statable at the pins: no braid-group representation on tensor powers of a braided category exists there or in a roadmap on main.

Earlier findings, against this head. R01 (Li–Ruan's theorem unsupplied in §7.3): repaired, "Derive weak integrality through §7.4: a finite subgroup is relatively compact", with §7.4 on the needs line and the invariance of finite images stated in §7.4. R02 (§§0.1, 0.2, 2.1 planning suppliers' objects again): repaired, "Take the braid representations on tensor powers … from BraidImageFiniteness §0.1", "Take positive-power generation … from TensorEndomorphismLocalizations §0.2", "Take semisimplicity of A_n … from GeometricBraidedFunctorsAndSemisimplicity §4.1". C01 (TeX labels): repaired, every section but §0.1 has a `Source:` line (C03). C02 (Lean docstring): repaired, both statements are marked sanity checks and each headline names its missing carrier. C03 (letters in §4.3): repaired, `Λ = S*⊗L^(k−1)` and the letters fixed in the conventions. C04 (PivotalSpherical sections): repaired, §6.3 is cited. C05 (two adders of SchurWeyl §8.4): no longer applies, the pull request does not change SchurWeyl. N01 (process text): repaired. Question 1 (what `H_n` is in §6.1): answered by the text that R01 now concerns. Question 2 (centre of a weakly group-theoretical category): answered by a proof in §7.3 that duplicates another roadmap (R03).

Overlap check: read TensorEndomorphismLocalizations, WeaklyGroupTheoreticalBraidImages, FusionArithmeticAndLifting, BraidedFusionWittAndCores, BraidImageFiniteness, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData; the weakly group-theoretical class and its closure under centres are owned by FusionArithmeticAndLifting §0.2 (R03); the braid representation, `A_n`, localizations and semisimplicity of `A_n` are cited from their owners; accessible algebras, the compact-image criterion and scalar-conjugate categories have no other owner.

Source independence: 14 passages compared with 1 source (Galindo–Rowell–Ruan v2), none shared beyond six consecutive words; largest share Galindo–Rowell–Ruan, 38 of 57 locators; contents compared with its sections 2–8: not one to one (its section 3 is no layer here, sections 4 and 5 each split over two layers, sections 6 and 7 merge into Layer 5, the endpoints are gathered in Layer 7), and the order is the one the needs force (§1.2 on §1.1, §2.2 on §2.1, §3.1 on §2.2, Layer 4 on §3.3, Layer 5 on §4.3).

Research link: The headline targets are Theorems 1.1, 1.2, 8.1 and Corollaries 8.7–8.10 of Galindo–Rowell–Ruan (2026), which settle Conjecture 4.1 of Rowell–Wang (2012) and remove the pivotal hypothesis of Li–Ruan (2026); rests on the two sources read here.

Scope: mainstream mathematics — headline targets are in Galindo–Rowell–Ruan, arXiv:2611.27972v2 (2026), a preprint not yet published; it counts with refereed literature stating the notions and the conjecture: Rowell–Wang, Comm. Math. Phys. 311 (2012), Conjecture 4.1 (arXiv text read; venue from the preprint's bibliography).

## Not verifiable

- The correctness of the proofs in Galindo–Rowell–Ruan beyond agreement of statements: a 42-page preprint, not refereed here.
- The locators of Godfard, Deligne, ENO, EGNO, Doplicher–Roberts, Müger, Galindo, Carpi–Gaudio–Giorgetti–Hillier, Galindo–Hong–Rowell, Green–Nikshych and Terenzi in the reference list: not opened; they agree with the locators the main source gives for the same results.
- The journal of Rowell–Wang: read from the main source's bibliography, not from the publisher.
- The route of §6.2 (the question above).
- Ownership against packages on the board: none are listed for this subject.

Automatic checks set aside as false positives: the 28 citations the section check cannot resolve all name roadmaps that are open pull requests (and one section of an open revision that the description names), and each resolves at its head; the one file changed outside the roadmap folders is the fingerprint classification that the repository's rules require for the two supplier additions.

## Source issues

- **Misprint** in Galindo–Rowell–Ruan (arXiv:2611.27972v2) at Remark 8.11, condition (20), p. 39: the source says the braid images of every conjugate are compact; it should be relatively compact, as in Corollary 8.10 and the sentence before the remark; affects nothing.

## For the human reviewers

- Licence: the main source, arXiv:2611.27972v2 of 15 December 2026, is not published; 38 of the README's 57 locators point to it (README lines 15–16 and 623–625).
- Not tested: none.
