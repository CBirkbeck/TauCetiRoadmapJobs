# Review of AccessibleTensorTowersAndCompactReconstruction (pull request #6785 at 48ba5df)
**Verdict:** needs changes

**Summary.** Needs changes, for two statements that another roadmap already owns: §5.2 now proves the free action of the transparent fermion on simple objects, which FusionArithmeticAndLifting §2.2 states, and §7.4 builds coefficient models and scalar-conjugate categories that are the extraction and entrywise base change of PresentationsOfMonoidalCategories on main. All four findings of the previous review are repaired, and no statement was found false against the source, which was read in full. There are six small corrections and two format notes, none blocking; the humans should note that the main source is an unpublished preprint.

## R01 (P2) — §5.2 proves that the transparent fermion acts freely on simple objects, which FusionArithmeticAndLifting §2.2 already states

Two roadmaps would each carry EGNO Proposition 9.15.4(i). §5.2 says "In sVec prove the free action of the transparent fermion f on simples by [EGNO] Proposition 9.15.4(i), p. 318, without choosing a balanced structure" (lines 392–394) and then gives the proof by the trace of the Drinfeld isomorphism (lines 394–400). FusionArithmeticAndLifting §2.2, in the open pull request that this roadmap already depends on for §7.3, has as a target: "For slightly degenerate categories prove the free action of the central fermion on simple classes", with source "EGNO Propositions and corollaries in §9.15 preceding Theorem 9.15.9". Its conventions are an algebraically closed field of characteristic zero and no pivotal structure, and `M′ ≃ sVec` is its hypothesis, so it covers the use here.

The proof in §5.2 is correct (it is the book's own proof: `u_(f⊗X) = u_f ⊗ u_X`, trace `−T = T`, `T ≠ 0`), and the earlier review offered it as one of two repairs; the owner was missed then. Replace lines 392–400 by one sentence taking the free action from FusionArithmeticAndLifting §2.2, and put that section on the `*Needs:*` line of §5.2 in place of PivotalSpherical §6.1. §5.3 and §6.2 then use it through §5.2 unchanged.

## R02 (P2) — §7.4 constructs coefficient models and scalar-conjugate categories without the roadmap on main that owns extraction and base change of F- and R-symbols

§7.4 opens "Construct finite coefficient models and scalar-conjugate braided categories" (lines 671–672), and its `*Needs:*` line names no provider for either. PresentationsOfMonoidalCategories, on main, owns exactly these objects: §2.2 extracts the unique F-symbols of a linear monoidal category with a split simple family, §2.3 gives the equivalence of the category with the model of its extracted data, §§4.1–4.2 do the same for R-symbols and the braiding, §0.2 defines the entrywise base change along a ring homomorphism "for both structures" and proves it preserves pentagon and hexagons, and §1.3 gives the induced functor on models. For `σ ∈ Aut(ℂ)` the category `C^σ` is the model of the extracted F- and R-symbols mapped along `σ`; nothing has to be constructed here. As written, an implementer of §7.4 would build a second coefficient presentation of a braided fusion category, and "finite coefficient models" is not defined anywhere in the README.

Define `C^σ` in §7.4 as that model, cite PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3 and 4.1–4.2 in the sentence and on the `*Needs:*` line, and keep as this section's targets what is new: that `σ` carries the braid image of each object onto that of the corresponding object of `C^σ`, the identity `σ(dim C) = dim C^σ` from the squared norms, and the weak-integrality conclusion.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | BraidImageFiniteness §0.1 | yes, open new roadmap | yes | `ρ : B_n → Aut(T_n(X))`, n = 0, 1, reparenthesisation |
| 0.1 | TensorEndomorphismLocalizations §0.1 | yes, open new roadmap | yes | `A_n` as a subalgebra, equal kernels for n ≥ 1, injective `A_n → End(Wⁿ)`, juxtaposition |
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes, main | yes | exact tensoring, duality |
| 0.2 | TensorEndomorphismLocalizations §0.2 | yes | yes | positive-power generation; unique normalized positive trace on the full tower |
| 0.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | FP dimension, positivity |
| 2.1 | GeometricBraidedFunctorsAndSemisimplicity §§0.1, 3.3, 4.1 | yes, open new roadmap | yes | §3.3 coloured pure-braid modules semisimple; §4.1 faithful semisimple `A_n`-module and blocks |
| 2.1 | InductionRestriction §5.2 | yes, main | yes | Clifford over a normal subgroup, "No finiteness of `G`" |
| 2.1 | ModularSchurWeyl Layer 0 | yes, main | yes | orbit-indicator basis of the commutant |
| 2.3 | TensorGroupActionsAndEquivariantization §§1.1, 2.1–2.2, 3.2 | yes, main | yes | §2.1 `FPdim(D_G) = FPdim(D)/|G|`; §3.2 ordinary braiding in the central case |
| 2.3 | TannakianCategories §4.4 | yes, main | yes | super fibre functors |
| 2.3 | BraidedFusionAndModularData §1.2 | yes, main | yes | transparent centre |
| 2.3 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 3.2 | TannakianCategories §4.4 | yes, main | yes | Schur functors, antisymmetrizer |
| 4.1 | UniversalAbelianTensorFactorizations §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.3 | yes, open new roadmap | yes | hull, Serre factorization, tensor lift, grading, idempotents, generation |
| 4.2 | UniversalAbelianTensorFactorizations §§1.1, 2.1 | yes | yes | |
| 4.2 | UniversalAbelianTensorFactorizations §1.2 | yes | yes, under another name | it states compatible lifts, not a finite-presentation criterion (C03) |
| 5.1 | TannakianCategories §§1.2, 2.2, 4.4 | yes, main | yes | |
| 5.1 | FiniteTensorAndExactModuleCategories §3.1 | yes, main | yes | internal Hom |
| 5.2 | PivotalSpherical §6.1 | yes, main | yes | `doubleDualTrace` a unit on a simple object; statement owned elsewhere (R01) |
| 5.2 | TensorMoritaAndCentres §0.1 | yes, main | yes | balanced coequalizer |
| 5.3 | OcneanuRigidity §§3.1, 4.1, 9.1–9.2 | yes, main; §9.2 added by this pull request | yes | §4.1 `H_DYⁿ(F;X,Y) = 0` for all `X, Y ∈ Z(F)`, n ≥ 1; §9.2 finite `π₀ Aut_⊗` |
| 5.3 | TensorGroupActionsAndEquivariantization §§0.1, 1.1 | yes, main | yes | |
| 5.3 | TannakianCategories §§1.2, 4.4 | yes, main | yes | |
| 5.4 | BasedRingsAndFusionGradings §§3.1–3.3 | yes, open new roadmap | yes | §3.3 weak integrality, square classes |
| 6.1 | CategoricalOperatorAlgebras CA1a | yes, main | yes | |
| 6.2 | InductionRestriction Layer 2 | yes, main | yes | finite-index coset model; one paragraph of the layer (N01) |
| 6.2 | CategoricalOperatorAlgebras CA1a, CA2a | yes, main | yes | |
| 6.3 | CategoricalOperatorAlgebras CA2c, CA2d | yes, added by this pull request | yes | CA2c states the complex-linear extension with fixed trivialization and mixed compatibility; CA2d the equivariant unitarization |
| 6.3 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2 | yes, main | yes | |
| 6.4 | InductionRestriction Layer 2 | yes, main | yes | as for 6.2 |
| 6.4 | CategoricalOperatorAlgebras CA2a, CA2d | yes | yes | |
| 7.1 | TensorEndomorphismLocalizations §§3.1, 4.1 | yes | yes | sufficient localization; unitary form |
| 7.1 | BasedRingsAndFusionGradings §§3.1–3.3 | yes | yes | |
| 7.2 | TensorEndomorphismLocalizations §§3.1, 4.1 | yes | yes | §4.1 transports along a tensor equivalence |
| 7.2 | CategoricalOperatorAlgebras CA2d | yes | yes | |
| 7.3 | WeaklyGroupTheoreticalBraidImages §§2.1–2.2 | yes, open new roadmap | yes | property F for every weakly group-theoretical braided category |
| 7.3 | FusionArithmeticAndLifting §0.2 | yes, open new roadmap | yes | closure of the class under centres |
| 7.3 | CategoricalOperatorAlgebras CA2a, CA2d | yes | yes | Morita transport of unitarizability |
| 7.3 | TensorMoritaAndCentres §§1.1, 2.2, 3.1 | yes, main | yes | centre as dual of `C ⊠ C^rev` |
| 7.3 | PivotalSpherical §6.3 | yes, main | yes | positive pivotal structure of a pseudo-unitary category |
| 7.4 | CategoricalOperatorAlgebras CA2a | yes, main | yes | unitary gives pseudo-unitary |
| 7.4 | PivotalSpherical §§6.1–6.3 | yes, main | yes | squared norms, global dimension; coefficient models have no provider (R02) |

## C01 — The locators of §0.1 name a definition and a proposition that do not contain its targets

"Source: [GRR] Definition 4.1 (unit degrees and juxtaposition) and Proposition 4.2 (Φ₀ and tensor-product injectivity)" (lines 92–93). In version 2, Definition 4.1 defines accessible endomorphisms and Proposition 4.2 is the closure of `E_n`; they are the right locators for §1.1, which also cites them. The convention `A₀ = A₁ = ℂ` and the injectivity of `M_n ⊗ M_m → M_(n+m)` are the opening paragraph of §4.1 (p. 11), and `Φ₀ = id` is the opening of §4.2 (p. 13), before Proposition 4.3. Write "§4.1, opening paragraph, and §4.2, opening paragraph".

## C02 — The bounded-shift target of §0.2 is not the inequality that §2.1 uses

§0.2 asks to prove that "the set {n : Hom(S,Yⁿ)≠0} is nonempty and has bounded gaps" (lines 109–111) and cites display (10); §2.1 then says "Use §0.2's bounded return shifts to prove the limsup r_n^(1/n)=d" (line 183). The statement is true (if `1 ≺ Y^h` then `S ≺ Yⁿ` gives `S ≺ Y^(n+h)`), but the limsup does not follow from it. What display (10) rests on is: for `a_S` with `S* ≺ Y^(a_S)`, `r_(n+a_S) ≥ dim Hom(S,Yⁿ)`, whence `dⁿ ≤ (Σ_S FPdim S)·max_S r_(n+a_S)`. State that inequality in §0.2, beside or in place of the bounded gaps.

## C03 — §4.2 calls UniversalAbelianTensorFactorizations §1.2 a finite-presentation criterion

"Use the finite-presentation criterion of UniversalAbelianTensorFactorizations §1.2" (lines 322–323). That section is the lift of compatible functors, transformations and adjunctions to the factorizations, which is what gives the exact transition functors between stages; finite presentations are its §§0.1–0.2 (finitely presented presheaves). A reader who opens §1.2 for a criterion finds none. Say "the exact lifts of the stage inclusions from §1.2" and, if the finite presentation of objects of the hull is meant as well, cite §0.2 for it.

## C04 — §§6.2–6.3 never state the hypothesis under which they work

§6.1 states its hypotheses, but §6.2 begins "First prove the generator change" and uses forms it has not assumed ("pull back invariant forms for pure braids", "From a braid-invariant Hermitian form", lines 493–502), and §6.3 concludes the unitary realization of `M`. Without the hypothesis the conclusion fails: the Yang–Lee category has `dim = 1 + φ⁻² ≠ 1 + φ² = FPdim`, so it is not unitarizable. Open §6.2 with the standing assumption of the source's Theorem 8.1: every braid algebra `A_n` of `Y` carries a C*-structure in which the braids are unitary, equivalently every `Hom(S,Yⁿ)` has a `B_n`-invariant positive definite form; and say in §6.3 that this is the hypothesis of its conclusion.

## C05 — The ownership paragraph still gives the central-coefficient vanishing to OcneanuRigidity §9.2

"OcneanuRigidity §9.2 owns finiteness of tensor-functor classes and the central-coefficient vanishing" (lines 58–59), while §5.3 takes the vanishing "from OcneanuRigidity §§3.1, 4.1 and 9.1" and adds "it does not consume §9.2's chosen-balanced-twist variant" (lines 422–428). The second is the right one: §4.1 there gives `H_DYⁿ = 0` for all central coefficients. Change the conventions sentence to §§4.1 and 9.1 for the vanishing and §9.2 for the finiteness.

## C06 — The description does not say which folders are new and which sections it adds to roadmaps on main

A reader of the description cannot tell that the pull request adds the roadmap AccessibleTensorTowersAndCompactReconstruction (three new files) and adds the sections CA2c and CA2d to CategoricalOperatorAlgebras and §9.2 to OcneanuRigidity, both on main: "CategoricalOperatorAlgebras CA2c refines the embedding" and "OcneanuRigidity §9.2 keeps finiteness of tensor functors" read as edits of existing sections. One opening sentence would do: "Adds the roadmap AccessibleTensorTowersAndCompactReconstruction, and adds CA2c–CA2d to CategoricalOperatorAlgebras and §9.2 to OcneanuRigidity as its supplier sections."

## N01 — Four `*Needs:*` lines are looser than the text

§2.2 uses the Müger centre and that the centralizer of `S` is a fusion subcategory, but lists no BraidedFusionAndModularData §1.2; §6.2 uses `q_(V²) ∈ H₂`, which is §2.2 for the generator `V`, and lists it only through §3.3; §§6.2 and 6.4 cite all of InductionRestriction Layer 2 for its one paragraph on the finite-index coset model; and the index `n!` of `PB_n` in `B_n` is the library's `TauCeti.BraidGroup.index_pureSubgroup`, which could be named.

## N02 — Letters reused after "Letters are fixed once"

§6.2 uses `B_i` for the duals, `D_i` and `L_i` beside the braid group `B_n`, the category `D` and the generator `L`; §4.2 writes `ν(D)` for an object of `D`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 image algebras, juxtaposition | n = 0, 1; reducible Y | `A₀ = A₁ = ℂ` and injectivity at source §4.1 opening; `Φ₀ = id` at §4.2 opening; not in Definition 4.1 or Proposition 4.2 | statement agrees, locator not | C01 |
| 0.2 bounded shifts | Y of order 2; `1 ≺ Y^h` | return set of `1` is the even n, gaps 2; gaps ≤ h in general; (10) is `r_(n+a_S) ≥ dim V_(n,S)` | true, not what 2.1 uses | C02 |
| 1.1 accessible algebra | m = 0, e = 1; cancellation | `A_n ⊆ E_n`; `x⊗(p⊗e) ∈ A_(n+m+r)` | agrees with Definition 4.1, Proposition 4.2 | none |
| 1.2 partial-trace extension | e = 1; two auxiliaries | `Θ_n = Φ_n` on `A_n`; `Φ(f⊗x)⊗P_e = P_f⊗Φ(x⊗e)`; `Tr P_e = rank ≥ 1` | agrees with Proposition 4.3 | none |
| 2.1 growth | r = 1; r = 2, t = 2, 3; d = 1 | `1`; `10 = 3²+1²`; `20 = 4²+2²`, `2 ≥ 8/20`; `b_n = 1`; `Σ dim V ≤ dⁿ` | agrees with (9), Proposition 4.5 | none |
| 2.2 common idempotent | S transparent; d = 1; m = 1 | `K_m(S) = S⊗Y^m`; bound `(d−d⁻¹)^m = 0 < b_m`; `N₁ = PB₂` | agrees with Lemmas 4.7–4.8, Theorem 4.10 | none |
| 2.3 central de-equivariantization | kernels; EGNO locators | `Q(ρ_X(a)) = ρ_Y(a)`; `FPdim C = |J|·FPdim M`; 8.23.3, 8.23.4 on p. 250, 8.23.8 on p. 251 | agrees with Proposition 2.2 | none |
| 3.2 transparent denominators | growth; zero superdimension | `b! > (dim S)^(2b)` eventually; transposition identity has no division by the circle value | agrees with Lemma 5.1 | none |
| 3.3 rectangular words | degree of `C_t(v)` | `h + rk(a−1) + ka(t−r) = ℓ + kat`, `ℓ = h − kr` | agrees with Lemma 5.3 | none |
| 4.1 Serre factorization | grading | no maps between degrees, finite support, `F(L) = Y` | agrees with Proposition 5.5 | none |
| 4.2 rational rank | p = 1 in degree 1; stage t → t+1 | `ν(L) = w⁻¹·w = 1`; dimension multiplies by `w_T`, cancelled by `w_T^(−t)` | agrees with Proposition 5.6, (13) | C03 |
| 4.3 rigidity | degree of Λ; composite | `−k + (k−1) = −1`; `F(a) = J K`, idempotent only if `K J = 1` | agrees with Proposition 5.8, Remark 5.9 | none |
| 5.1 internal Homs | C = 1 | `Hom_D(U,V) ≅ Hom(1, K_(V,U))`; even coinvariants | agrees with Lemma 6.3 | none |
| 5.2 balanced Z, fermion | block `ℂ^r`; simple Y; `f⊗X ≅ X` | `e^a⊗e_b = δ_ab e^1⊗e_1`; `Z = L*⊗L`; `T = −T`, `T ≠ 0`; EGNO 9.15.4(i) on p. 318 | true; owned by another roadmap | R01 |
| 5.3 finite Γ | identity-isomorphic character; 2-cocycle | `η_(F(Z))π₀ = π₀(g*⁻¹⊗g) = π₀`; `H² = 0`, `C¹ = Nat(f⊗id,id) = 0`, so `t = 0` | agrees with Lemma 6.4, Proposition 6.5 | C05 |
| 5.4 trace equality | `M = Vec`, `Y = 1`; unit summand | `Z = 1`, `ν = FPdim = 1`; `1/ν(Z) = 1/FPdim F(Z)` | agrees with Proposition 7.1, Lemma 2.4 | none |
| 6.1 adjoints | `M = Vec`, `Y = ℂ²`, `Ã = A` | `H_n = E_n`, `E₁ = ℂ`; uniqueness from `(x⊗e)† = x†⊗e†`, `e† ≠ 0`; `e p = p` | agrees with Proposition 8.3; earlier counterexample no longer applies | none |
| 6.2 unitary duality | index; unit in `S_i⊗S_j`; Yang–Lee | `[B_n : PB_n] = n!`; multiplicity 1 iff `j = i*`; `h = 2|I|`; `1.38 ≠ 3.62` | agrees with Lemmas 8.2, 8.4, Proposition 8.5; hypothesis unstated | C04 |
| 6.3 crossed product | mixed compatibility | `c_(F(γ),F(ρ))(v⊗1) = 1⊗v` by naturality, after (18) on p. 37 | agrees with Lemma 8.6, Theorem 8.1 | none |
| 6.4 compact images | coset average; Fibonacci | `Hr ↦ Hrg` permutes `H\G`, identity coset gives positivity; Fibonacci unitary with infinite image | agrees with Corollary 8.10, Lemma 8.2 | none |
| 7.1 necessity, simple equivalence | X = 1; Fibonacci τ; Ising σ | `(ℂ,1)`, `FPdim² = 1`; `φ² ∉ ℤ`; `2 ∈ ℤ` | agrees with Theorems 1.1, 1.2 | none |
| 7.2 unitary localization | X = 1 in a non-unitarizable C | `⟨1⟩ = Vec` unitarizable; conclusion about `⟨X⟩` only | agrees with Corollary 8.7 | none |
| 7.3 property F | finite image; Green–Nikshych | finite ⇒ relatively compact in every `C^σ`; Theorem 7.2 on pp. 16–17 with the non-integral case; EGNO 9.8.4 on p. 290 | agrees with Corollaries 8.8–8.9 | none |
| 7.4 Galois-compact | σ = id; Fibonacci and Yang–Lee | `dim C = FPdim C`; `σ(FPdim C) = FPdim C`; one embedding compact, conjugate not | agrees with Remark 8.11; models owned on main | R02 |
| Checks: `q_k ∉ A_k` | `Y = 1⊕U`, k = 1, 3 | every braid fixes `Δ_k` and `η^⊗k`; `q_k` gives 0 and 1 | true | none |
| `partial_trace_recovers_factor` | `simp`, with and without lemmas | goal left: `(U i k · Σ P j j)/Σ P j j = U i k` | true, not one tactic; marked a sanity check | none |
| `nonzero_idempotent_trace` | `simp`, `exact?` | no progress; no single library lemma | true; marked a sanity check | none |

- Source locators checked against the text: 50 of Galindo–Rowell–Ruan v2 (the paper read in full), 6 of EGNO with printed pages, 7 of Müger v3, Green–Nikshych Theorem 7.2, Galindo Theorem 3.2, Carpi–Gaudio–Giorgetti–Hillier Corollary 3.8, Galindo–Hong–Rowell Theorems 5.3 and 5.20, Godfard Theorem 1.1, Rowell–Wang Conjecture 4.1 and Theorem 4.5.
- Library declarations opened at the pin: `TauCeti.SchurAlgebra.finrank` (`TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`), `Nat.multichoose_eq` (`Mathlib/Data/Nat/Choose/Basic.lean`), `TauCeti.BraidGroup.index_pureSubgroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`), `TauCeti.tensorPow` (`TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`), `LinearMap.IsProj.trace` and `LinearMap.IsIdempotentElem.trace_eq_zero_iff` (`Mathlib/LinearAlgebra/Trace.lean`); no file of the pinned Tau Ceti mentions both `BraidGroup` and `BraidedCategory`.
- Cross-roadmap citations resolved: 42 rows over 17 roadmaps; 7 at the heads of open new roadmaps, 3 sections added by this pull request, the rest on main.
- Dependency check: `depcheck: 137 roadmaps, 675 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the seven roadmaps not on main read at the heads of the pull requests that add them. Nothing changes outside the three roadmap folders and the fingerprint record.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else; both elaborated types carry every binder (no section variables); pins `v4.37.0-rc1`, Mathlib `9a422c5b`, Tau Ceti `f98bd9c` as the description says.
- Downstream use: necessity (source Theorem 1.2), 6 clauses: nonzero X in a complex braided fusion category → conventions; localization `(W,R)` → TensorEndomorphismLocalizations §0.1; `⟨X⟩` → its §0.2; weakly integral → BasedRingsAndFusionGradings §3.3; reduction to centre Vec or sVec → §2.3; fermion acting freely → FusionArithmeticAndLifting §2.2 (R01).
- Downstream use: compact-image criterion (source Corollary 8.10), 4 clauses: tensor generator X ≠ 0 → conventions; unitarizable → CategoricalOperatorAlgebras CA2a; relatively compact image in `End(Xⁿ)^×` → §6.4 with BraidImageFiniteness §0.1; C*-structure with unitary braids → §6.1, hypothesis to be stated in §6.2 (C04). Neither statement can be written at the pins: no representation of `BraidGroup n` on a tensor power in a braided category exists there or in a roadmap on main, so no trial statement could be elaborated.
- Filed text: none found.

Earlier findings, against this head. R01 (unique adjoint on every admissible tower): repaired, "Define exactly H_n={x∈M_n : x⊗e∈Ã_(n+m) for some m≥0 and 0≠e=e²∈Ã_m}" with "It makes no uniqueness assertion about an arbitrary admissible H_n". R02 (fermion under a balanced structure): repaired as mathematics, "without choosing a balanced structure", and §5.3 takes the vanishing from OcneanuRigidity §§3.1, 4.1, 9.1; the proof now duplicates another roadmap (R01 above). R03 (closure under centres): repaired, "take closure under centres from FusionArithmeticAndLifting §0.2". R04 (finite-index section for the meridian subgroup): repaired, "InductionRestriction §5.2: these meridian subgroups are normal but need not have finite index". C01 (idempotent in §4.3): repaired, "take the abelian image I=im a in D". C02 (stage comparison): repaired, "These comparisons are targets here, not Mathlib APIs", with a wrong name for §1.2 (C03 above). C03 (locators of Layer 0): §0.2 repaired; §0.1 partly (C01 above). C04 (`core = true`): repaired. C05 (CA2a in §7.4): repaired. N01: repaired. Question on §6.2: answered, the section now changes the generator and inverts a projection with image `1`.

Overlap check: read TensorEndomorphismLocalizations, WeaklyGroupTheoreticalBraidImages, FusionArithmeticAndLifting, BraidedFusionWittAndCores, ExactSequencesOfTensorCategories, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, and PresentationsOfMonoidalCategories; the free action of the fermion is owned by FusionArithmeticAndLifting §2.2 (R01); coefficient presentations and their base change by PresentationsOfMonoidalCategories (R02); braid representations, `A_n`, localizations, semisimplicity, the weakly group-theoretical class and central de-equivariantization are cited from their owners; BraidedFusionWittAndCores §4.1 de-equivariantizes by a maximal Tannakian subcategory of `C`, not of the centre, and is a different object; accessible algebras, the compact-image criterion and the unitary reconstruction have no other owner.

Source independence: 22 passages compared with 4 sources (Galindo–Rowell–Ruan v2, EGNO, Müger, Green–Nikshych), none shared beyond formulas; largest share Galindo–Rowell–Ruan, 50 of about 83 locators; contents compared with its sections 2–8: independent (its section 3 is no layer, sections 4 and 5 each split over two layers, 6 and 7 merge into Layer 5, endpoints gathered in Layer 7; the order is forced by the needs §1.2 → §1.1, §2.2 → §2.1, §3.1 → §2.2, Layer 4 → §3.3, Layer 5 → §4.3).

Research link: The headline targets are Theorems 1.1, 1.2, 8.1 and Corollaries 8.7–8.10 of Galindo–Rowell–Ruan (2026), which settle Conjecture 4.1 of Rowell–Wang (2012) and remove the pivotal hypothesis of Li–Ruan (2026); rests on the sources read here.

Scope: mainstream mathematics — headline targets are in Galindo–Rowell–Ruan, arXiv:2611.27972v2 (2026), an unpublished preprint, counted with refereed literature stating its notions and the conjecture: Rowell–Wang, Comm. Math. Phys. 311 (2012); EGNO, AMS Surveys 205 (2015); venues read from the book's title pages and the preprint's bibliography.

## Not verifiable

- The correctness of the proofs in Galindo–Rowell–Ruan beyond agreement of statements: a 42-page preprint, not refereed here.
- ENO Theorem 2.31 in the reference list: not opened; it agrees with the locator the main source and OcneanuRigidity §9.2 give.
- The journal of Rowell–Wang: read from the main source's bibliography and the arXiv text, not from the publisher.
- Ownership against packages on the board: none are listed for this subject.

## Source issues

- **Misprint** in Galindo–Rowell–Ruan (arXiv:2611.27972v2) at Remark 8.11, condition (20), p. 39: the source says the braid images of every conjugate are compact; it should be relatively compact, as in Corollary 8.10 and the implication displayed after the remark; affects nothing.

## For the human reviewers

- Licence: the main source, arXiv:2611.27972v2 of 15 December 2026, is not published; about 50 of the README's 83 locators point to it, and every headline target rests on it (README lines 15–16 and 720–722).
