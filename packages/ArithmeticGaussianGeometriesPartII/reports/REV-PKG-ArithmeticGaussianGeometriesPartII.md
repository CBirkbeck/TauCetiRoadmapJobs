<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38279#issuecomment-7835921638 -->
Review (claude) of 2824563

Verdict: accepted

**Source independence:** 23 passages compared with 1 source (the 26 files of AAC26 that the README cites, all read; they are Lean code without prose, so statements were set against declarations), none shared; largest share AAC26, 50 of 50 locators; contents compared with the folders of AAC26 (FMS, FH, SRI, MDD, LSD and, in project 14, ISS, RPA, GRE, GGG): independent, since Layer 4 alone draws on SRI, MDD, LSD, ISS, RPA, GRE and GGG, and SRI feeds Layers 2, 4, 5 and 6.

**Research link:** the layers are the base-change and residue-geometry part of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), projects 11 (abc, Roth, subspace theorem, class groups) and 14 (zeros of L-functions): its base change of finite-mass systems, its arithmetic Gaussian geometries and their existence from a binary model. Rests on the README's source lines and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository at commit 91ea0fd, whose files carry base change, residue data, arithmetic Gaussian geometries, the rank identity, the pairing bound and the existence chain. Field: mathematics (modular lattices, submodule systems, number theory). Source authors differ from the package author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no finding. Every statement I recomputed holds, every supplier section cited exists and states what is used, the sampled locators are in the source files named (with three slips of attribution), and `packages/ArithmeticGaussianGeometriesPartII/Suggested.lean` elaborates with `sorry` as its only warning and no padding. There are four small corrections and three format notes, none blocking.

Source independence: 23 passages compared with 1 source (the 26 files of AAC26 that the README cites, all read; they are Lean code without prose, so statements were set against declarations), none shared; largest share AAC26, 50 of 50 locators; contents compared with the folders of AAC26 (FMS, FH, SRI, MDD, LSD and, in project 14, ISS, RPA, GRE, GGG): independent, since Layer 4 alone draws on SRI, MDD, LSD, ISS, RPA, GRE and GGG, and SRI feeds Layers 2, 4, 5 and 6.

Research link: the layers are the base-change and residue-geometry part of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), projects 11 (abc, Roth, subspace theorem, class groups) and 14 (zeros of L-functions): its base change of finite-mass systems, its arithmetic Gaussian geometries and their existence from a binary model. Rests on the README's source lines and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository at commit 91ea0fd, whose files carry base change, residue data, arithmetic Gaussian geometries, the rank identity, the pairing bound and the existence chain. Field: mathematics (modular lattices, submodule systems, number theory). Source authors differ from the package author.

## C01 — LSD/SubHI.lean is cited for the calculus of saturated realisations and for the laws of the image defect, and holds neither

A reader who opens the second file named at 3.1 and at 3.2 (README lines 269 and 303) looks for products, split images and defect laws and finds none. In the extraction of that file there is no occurrence of the realisation maps or of the local image defect: its declarations are the closure properties of step-generated subspaces (lines 22–44 of the extraction) and the identities of the reduced filtration (lines 111–128). The statements of 3.1 and 3.2 are all in MDD/RedBound.lean: products at line 75, split images at 83, determinants at 100, left inverses at 114, subadditivity at 131, scalars at 134, block-diagonal sums at 143. The same file is rightly cited at 4.1 and 5.3 for the reduced filtrations.

The smallest change: drop LSD/SubHI.lean from the source lines of 3.1 and 3.2.

## C02 — The source line of 3.2 claims the invariance law (d) for this roadmap, and the source has it for the renaming group

The sentence "The statements for every saturated realisation, and (d), are this roadmap's" (line 303) tells a reader that no file of AAC26 states invariance of the image defect under a group. MDD/RedBound.lean states it at line 164 of its extraction: the local image defect of `(t, g·S)` equals that of `(t, S)` for `g` in the renaming group, at the realisation of an arithmetic Gaussian geometry. What is this roadmap's is the statement for an arbitrary group Γ and an arbitrary saturated realisation.

The smallest change: "The statements for every saturated realisation, and (d) for every group, are this roadmap's."

## C03 — GGE/Diophantine/BinaryGaussianModel.lean, cited for the existence chain of 6.2, states the existence of a binary model and nothing of the chain

At line 647 the first file named for 6.2 has one theorem (line 12 of its extraction): a binary Gaussian model exists, from a certificate. That is the statement the Scope section puts outside this roadmap ("the existence of a binary seed model, which GaussianModelsFromPlanarPricesPartII is planned to construct"). The chain from a binary model to an arithmetic Gaussian geometry is in SRI/SurjectiveIffValuation.lean (line 68 of its extraction) and, with the two-step joins, in project 14's GGE14/Analytic/BinaryGaussianModel.lean (line 25), both already cited.

The smallest change: remove the first file from the source line of 6.2, or say what it is cited for ("for the binary model the chain starts from").

## C04 — The module docstring says every headline is stated, and the Summary's existence headline names two cases that are not

The Summary's third headline lists four inputs: a power-invariant model, a represented model, a seed model on the mixed alphabet and a binary seed model. `Suggested.lean` states the first (`Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry`) and the last (`Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`, for the binary alphabet); its docstring (lines 31–47) says "Every headline theorem of the README is statable at the pins and is stated here". The two middle cases, 6.2(a) and (b), are statable, since `Alphabet.IsRepresentedModel` and `Alphabet.IsSeedModel` are restated in the file; each is the composition of the first statement with one existence theorem of EntropyProfilesAndGaussianModelsPartII (11.4, respectively 9.5 and 11.4), so stating them would add nothing an implementer has to prove.

The smallest change is one clause in the docstring: that 6.2(a) and (b) are not restated because they compose 6.1 with EntropyProfilesAndGaussianModelsPartII 11.4 and 9.5. Stating them is the other option; I would not.

## N01 — In the Conventions (line 20), "Power-invariant, represented and seed models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4" pairs the names with the sections in opposite orders

Seed models are 3.1, represented models 9.1, power-invariant models 11.4. Reorder one of the two lists.

## N02 — Several Dependencies lines name fewer suppliers than the needs lines of their sections

For example 1.2 (needs ContinuousRankLatticesAndFiltrations 9.2), 1.3 (9.2 there), 1.4 (9.3 and 10.2 there), 4.1 (1.3 and 3.2 there, EntropyProfilesAndGaussianModelsPartII 5.2) and 4.4 (LatticeSystemsWithRealScalingAndPlaces 4.2). The needs lines are complete; the Dependencies lines could say "among others" or be completed.

## N03 — Two hypotheses a user of the statements meets are said only at a distance

5.2(b) holds on the mixed alphabet (the Conventions say so; the statement at line 556 does not repeat it). And an implementer who applies `Alphabet.IsResidueData.rank_map_eq_rel` at a prime of an `Alphabet.IsArithmeticGaussianGeometry` must supply `CharP (k P) P`, which the structure does not carry and which follows from `Algebra (ZMod P) (k P)` for a field; one sentence in the docstring of the structure would say so.

## Questions for the author

- The module docstring says that `IsSaturatedRealisation`, `IsClosedSystemHom` and `IsClosedSystemIso` have the bodies of the companion file of ArithmeticGaussianGeometries. I could not open that file (below). Does it declare the realisation over a commutative `A`-algebra `K`, as here, or over `A` alone?

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticGaussianGeometriesPartII/Suggested.lean`, run from the roadmap repository at its pins: 10 warnings, all "declaration uses `sorry`", at lines 1132, 1149, 1184, 1209, 1237, 1301, 1353, 1388, 1533 and 1582; no error. No `set_option`, no `lemma`, no sorry'd data, no line over 100 characters, 1630 lines, a docstring on every declaration.

**Padding probe, all 10 sorried theorems.** On a copy, each `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (constructor <;> simp; done)`. All ten fail (errors at lines 1143, 1177, 1203, 1233, 1247, 1347, 1379, 1434, 1576, 1628 of the copy). None restates a definition, mirrors a Check or treats a boundary case.

**Signatures.** I read the ten theorem statements and the three new structures in full against the README: every hypothesis is an explicit binder of its own declaration (finite mass of `M`, `N`; algebraicity of `K'/K`; the closed system, the saturated realisation, the scalar condition at `P`, `CharP k P`); none depends on a section variable.

**Restated definitions.** A normalised comparison of every `def`, `structure`, `abbrev` and `instance` of the file with the companion files of the suppliers at their open heads: 90 of 93 restated declarations are identical to a declaration of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels or its Part II; the other three are those of the question above. No declaration carries the fully qualified name of a declaration of another roadmap (the namespace is this roadmap's).

**Library names at the pin, 24 opened.** `Algebra.leftMulMatrix` and `Algebra.leftMulMatrix_eq_repr_mul` (`Mathlib/LinearAlgebra/Matrix/ToLin.lean`); `IntermediateField`, `IntermediateField.map`, `IntermediateField.equivMap` (`Mathlib/FieldTheory/IntermediateField/Basic.lean`); `IntermediateField.finiteDimensional_adjoin` (`.../Adjoin/Basic.lean`; it asks for integral generators of a finite set, which the route of 1.3 has); `Algebra.IsAlgebraic` (`Mathlib/RingTheory/Algebraic/Defs.lean`); `Module.Basis`, `Module.Basis.map` (`Mathlib/LinearAlgebra/Basis/Defs.lean`); `Submodule.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Tower.lean`); `Submodule.baseChangeOrderEmbedding` (`Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean`); `Module.Flat`; `IsAlgClosed`; `AlgebraicClosure`; the field instance of `ZMod` (`Mathlib/Algebra/Field/ZMod.lean`); `FiniteField.frobeniusAlgEquivOfAlgebraic`, whose coercion is `(· ^ q)` by `rfl` in the same file; `CharP`; `padicValInt`; `Real.log_nat_eq_sum_factorization`; `Nat.factorization_def`; `Nat.Primes` (`Mathlib/Data/Nat/Prime/Defs.lean`); `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`, for a complete lattice with canonical order, which `[0, ∞]` is); `Real.negMulLog`; `TauCeti.labelEntropy` (`TauCeti/InformationTheory/LabelEntropy.lean`). Tau Ceti at the pin has no submodule systems, finite-mass systems or Gaussian geometries (searched by object).

**Backticked names of this roadmap, 13 of 13 declared:** `IsSystemBaseChange`, its four theorems, `IsFiniteMassSystem.exists_isSystemBaseChange`, `Alphabet.IsResidueData`, `IsSaturatedRealisation.exists_isResidueData`, `Alphabet.IsResidueData.rank_map_eq_rel`, `Alphabet.IsResidueData.sqBusemann_le_pairing`, `Alphabet.IsArithmeticGaussianGeometry` and the two existence theorems.

**Headline theorems.** Base change (1.3(b), 1.4(a)–(c), 1.5): five statements. Residue geometries (4.3(b), 4.4(a), 4.6): three. Existence (6.1(b)–(d), 6.2(c)): two; for 6.2(a), (b) see C04. None is forced through a stand-in: the place at ℓ is left out of the structure because (A3), (A4), (A7) determine it (LatticeSystemsWithRealScalingAndPlaces 12.2(a) says Λ is the map of 11.4(c) for every place), and the pairing bound takes the ray and the point `ev z` as the least closed upper bounds that define them.

**Sources, the seeded sample (15 sections) and 5 more, against the files.**

- 1.1: FMS/BaseChange.lean, the structure at line 20 of the extraction, has (B1)–(B5) as its fields, (B4) with `Algebra.leftMulMatrix` on an intermediate field with a finite basis, (B5) as density. Laws of (b) at lines 62 and 64.
- 1.2: FMS/Length.lean (the system on `K' ⊗ W`, lines 106–136) and FMS/ComapSubmodule.lean (coordinates in a basis, lines 32–100). The README says the explicit `M_E`, its independence of the basis and the towers are its own; I checked them by hand (table).
- 1.3: congruence at lines 78–96 of FMS/BaseChange.lean; the Frobenius case in project 14, GGG/AppRange.lean line 19, whose proof is the README's route with σ the Frobenius.
- 1.4: lines 97 and 126 of FMS/BaseChange.lean (existence and uniqueness of χ; actions); the join form of the extension lemma in FH/AppIdentity.lean lines 37 and 81; the block matrices in FH/Matrix.lean line 79.
- 2.1 and 2.2: SRI/CardIdentity2.lean lines 46–59 (transport, over two fields, equivariance on every one-coordinate subspace, as the README says); SRI/AppEqRel.lean line 35.
- 3.1, 3.2: MDD/RedBound.lean (C01, C02).
- 4.1: SRI/NumberFieldFinrankCondition.lean line 20, over any field, with (N1)–(N5) as its fields; (b)–(d) in MDD/RedBound.lean lines 201–228; (e) in LSD/SubHI.lean lines 111–128.
- 4.2: SRI/IntCastSurjectiveAct.lean line 84 (residue data over `ZMod P` for the local data of a power-invariant model); SRI/DepSubalgebraEndDegreeDepData.lean lines 79–175 (the reduction and induced actions).
- 4.3: SRI/AppEqRel.lean line 48; SRI/SurjectiveEqCone.lean line 21; project 14, GGG/AppRange.lean and GGG/PrimesEqRed.lean line 74.
- 4.4: project 14, ISS/ResRed.lean line 210 (the rank identity), ISS/SupIdem.lean line 25, RPA/PrimesSubCondition.lean line 15 (the meet form).
- 4.5: project 14, RPA/IntegralIdentityRes.lean line 113: the bound by the sum over `b` of local ranks of meets of truncations, under the README's hypotheses.
- 4.6: project 14, GRE/DigitsCore.lean line 28 (the pairing bound, `z` with finite range and `z_a = z_⌈a⌉`), proved in RPA/IntegralIdentityRes.lean line 279.
- 5.1: SRI/ArithmeticGaussianGeometry.lean line 30: the fields are (A1)–(A21); derived notions at lines 71–81. The place in SRI/SurjectiveIffValuation.lean line 27.
- 5.2: lines 86 and 101 of SRI/ArithmeticGaussianGeometry.lean. 5.3: the files above.
- 6.1: SRI/SurjectiveIffValuation.lean line 40; project 14, GGG/PrimesEqRed.lean line 74 and GGG/Pair.lean line 56. 6.2: C03.

No author flagged a locator as unverified. `packages/ArithmeticGaussianGeometriesPartII/sources.toml` records the one cited work, with no local path.

**Adversarial pass.** Sampled targets, headlines and the roadmap's own additions.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, λ_b | E = ℚ(i), b = (1, i) | columns: i·1 = (0, 1), i·i = (−1, 0), so [[0, −1], [1, 0]] | as stated | none |
| 1.1 (B4), field systems | K′ ⊗ A | rank(λ_b(t)·A^n) = dim_K t(E ⊗ A) = n·dim_E = n·dim_(K′) t(K′ ⊗ A) | holds | none |
| 1.1(c) | E = K, b = (c) | λ_b(x) = (x); (B4) reads rank(t·B A) = rank(tA) | (B2)+(B3) | none |
| 1.1 (B5), field systems | line K′·v, v = Σ c_j w_j | t·B(K·(w_j)) with t_(i,(i′,j)) = δ·c_j gives K′·v | no limits needed | none |
| 1.2 definition | action of c on Σ b_m ⊗ w_m | coordinate m′ becomes Σ_m λ(c)_(m′m) w_m | λ_b(c·1) | none |
| 1.2(a) completeness | limit B of stable A_n | rel(λ(c)B, B) ≤ rel(B, A_n) + 0 + rel(A_n, B) → 0 | stable | none |
| 1.2(b), last claim | x = 1 ⊗ c, c ∈ C_b | t·x = Σ_m b_m ⊗ c_(i,m), the point of C | E-span is C | none |
| 1.2 Check, ℚ(i) over ℚ | J = [[0, −1], [1, 0]] | J(1, −i) = i·(1, −i); J(1, i) = −i·(1, i) | eigenlines V₊, V₋ | none |
| 1.2 Check, (B4) is a condition | weights α, 1 − α; t = (1, i), A = L·(1, −i) | on V₊: u + i(−iu) = 2u; on V₋: u − u = 0; left 2α; right: (p + iq, −i(p + iq)), dim 1 | equal only at α = 1/2 | none |
| 1.2 Check, inseparable | K = F₂(s), b = (1, √s) | columns (0, 1) and (s, 0) | [[0, s], [1, 0]] | none |
| 1.3(b) | σ(E), basis σ∘b | σ(c)σ(b_m) = σ(c·b_m): λ_(σ∘b)(σ t) = λ_b(t); both sides n·rank equal rank(λ_b(t)X^n) | holds, no separability | none |
| 1.3 Check, ranks not subspaces | t = (1, i), σ(t) = (1, −i) | t·B(A) = L × 0, σ(t)·B(A) = 0 × L, ranks 1/2, 1/2 | as stated | none |
| 1.4(a) preimages | s over K′ | both χ(s⁻¹C) and s⁻¹χ(C) have rank(C ∩ sW) + rank(ker s) | equal by strictness | none |
| 1.4 Check, (B5) needed | N₂ = subspaces of K′², rank dim/2 | t·B(A) in one coordinate is 0 or K′²; the line K′·(1, 0) has rank 1/2 | at distance ≥ 1/2 | none |
| 1.4 Check, conjugation | A = L·(1, i) | σ(A) = L·(1, −i) ≠ A; σ(V₊) = V₋ | identity is not the extension | none |
| 1.5 | K′ = F̄_P, field system | N₀ = all subspaces, complete | no completion | none |
| 2.1 against the definition of a Gaussian geometry | each axiom of EntropyProfilesAndGaussianModelsPartII 5.1 | chain and normal use quadrant ranks only, given by (pair); add, lift from box sums at equal distance; power is the hypothesis | all eight axioms supplied | none |
| 3.1 Check | t = (ℓ), A = ℤ, K = ℚ | r(ℓS) = r(S); ℓ·r(S) = scale_1 r(S); rel = lr = rank(S) | differ when rank(S) > 0 | none |
| 3.2(e) | q ≠ 0 | rel(r(tS), scale_v(t·r S)) = ldef + v·rate(t·r S); rate = lr(sat) = rank(tS) | holds; t·r(S) ⊆ o^κ so 5.4(a) applies | none |
| 3.2(f) Check | p = diag(2, 3); [[1, 1], [1, −1]] | v₂(6) = 1; det −2: v₂ = 1, v₃ = 0 | as stated | none |
| 4.1(d) | t = 1; t = 0; general | 0 + rd; general: rd(t̄D, t̄X) + rd(D ∩ ker, X ∩ ker) ≤ rd(D, X) from rank–nullity twice | holds | none |
| 4.2 (pair) | A = r(U), B = r(U′) | lr(A) + lr(B) − lr(A + B) = rank(U) + rank(U′) − rank(U + U′) under (H3) | rank(U ∩ U′) | none |
| 4.3 Check | F₄, t = (1, ω)ᵀ | (w, ωw) = (w, (ω + 1)w) forces w = 0 | meet 0, ranks 1 | none |
| 4.4(a) "≥" | u = [t ∣ P·1] | card κ − rank(t̄ red S) ≤ rel(o^κ, t·r S + scale_1 o^κ) = card κ − rel(t·r S, scale_1 o^κ) | holds | none |
| 4.4(a) "≤" | Y = (S ⊕ W^κ) ∩ ker[t ∣ −P] | p₁·r(Y) = r(S) ∩ t⁻¹(scale_1 o^κ); ldef(p₁, Y) = rel(t·r S, scale_1 o^κ) | holds | none |
| 4.4, wrong characteristic | t = P·1 over P̄ ≠ 0 | left rank(S), right 0 | hypothesis needed, as the Check says | none |
| 4.4(b) | S‴ = S | rel(trunc_1 r S, scale_1 o) = lr(r S) = rank(S) | consistent with (N1) | none |
| 4.5(a) | E = K: S = o, Y_k = o for k ≤ j | h = ind scale_(−j)(o) = j; right side j | equality | none |
| 4.5(a) | K², S = r(ℓ), m = 1, Y₁ = r(ℓ′) | ℓ′ = ℓ: 1/2, 1/2; ℓ′ ≠ ℓ: 0, 0 | equality | none |
| 4.5(a) | K², m = 2, Y₁ = o, Y₂ = r(ℓ′), ℓ′ ≠ ℓ | h = 1 − 1/2 = 1/2; right side 1/2 + 0 | equality | none |
| 4.5(a), route | j-th term | rel(S ∩ scale_j G, scale_1 S), scale_j G ⊆ scale_1 o + scale_(−(m−j)) Y_j, o ∩ that = trunc_1 Y_j | each step checked | none |
| 4.5(b) | k₀ ≥ 0 and k₀ < 0; z = const_1 | Σ_(k>k₀) t_k + k₀·lr(S) both ways; const_1: lr(S) on both sides | holds | none |
| 4.6 | layer-cake with integer jumps | ∫(val(V ⊓ x_a) − [a ≤ 0]val V) da = Σ_k (val(V ⊓ x_k) − [k ≤ 0]val V) | the local bound is M(1_(red y_β), red∘z) | none |
| 4.6 Checks | z = const_0; y = z; y = const_c | 0 ≤ 0; ‖z°‖² on both ends; 0 ≤ 0 | consistent with 12.3(d) | none |
| 4.6 in Lean | t·y°, z° | (t·y°)_a = y_(a/t + m(y)), z°_a = z_(a + m(z)), m = first moments of ν | matches the binders | none |
| 5.1 (A14) Check | ρ one point, v = (q) | left (1 − u)·log∣q∣; right η(u) + (1 − u)log∣q∣ + η(1 − u) | holds | none |
| 5.1 (A14), ρ empty | no rows | both sides 0 | holds | none |
| 5.1 against the source | 21 conditions | each is a field of the source's structure | same object | none |
| 5.2 Check | const_c | const_c° = const_0, ev = o | fixed | none |
| 5.3(a) | gdef(q·1, W) | Σ_ℓ v_ℓ(q)·log ℓ = log∣q∣ | holds in [0, ∞] | none |
| 6.1 (H1)–(H4) | supplier sections | 5.1(c), 5.1(b), 5.3, 4.5 at φ = 1 of ArithmeticGaussianGeometries | each states the hypothesis | none |
| 6.1(b), each (A) | (A1) prod, (A2) generation, (A14) 6.3(b) | 6.3 asks for a normal represented model: 4.1(a) gives it | covered | none |

**Duplication.** Mathlib has extension of scalars of one submodule, not base change of systems; no roadmap on main or open states base change of finite-mass systems, image defects or residue data (searched by object in every roadmap on main and at the open heads). ContinuousRankLatticesAndFiltrations puts "base change of finite-mass systems along algebraic field extensions" outside itself; the design of ArithmeticGaussianGeometries hands "base change of Gaussian geometries, residue geometries, arithmetic Gaussian geometries" to this roadmap; LatticeSystemsWithRealScalingAndPlaces states restriction of scalars for submodule, lattice and closed systems (4.5), which 1.1(a) cites and extends to the measured structure. 5.2(b) is cited from EntropyProfilesAndGaussianModelsPartII 5.5, not restated. No overlap fact is listed for this roadmap. Ownership against the 44 open pull requests was checked through their READMEs and Lean files.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations; nothing shared.

**The two sections placed here for other roadmaps.** Layer 3 (with ArithmeticGaussianGeometries Layer 2) and 4.5 (with LatticeSystemsWithRealScalingAndPlaces Layer 13) are stated in this roadmap because neither supplier is on main; each says where it belongs, is stated in the supplier's generality (any commutative ring; any closed system), and `packages/ArithmeticGaussianGeometriesPartII/additions.json` records both under this roadmap with the ids and titles the README carries. No gap is left.

**Supplier citations, every section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations 9.2, 9.3, 10.1, 10.2, 12.1 | yes | yes | products as preimages; rel = rank − rank of meet; joins, meets, mass |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces 4.5 | yes | yes | restriction of scalars |
| 1.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 10.2 | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | |
| 1.4 | ArithmeticGaussianGeometries 1.1 | yes (design) | yes | (b) and the join form (d) |
| 1.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.2, 10.3, 12.1 | yes | yes | |
| 1.5 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion of a measured system, dense image |
| 2.1 | EntropyProfilesAndGaussianModelsPartII 5.1 | yes | yes | the eight axioms |
| 2.1 | EntropyProfilesAndGaussianModels 4.6 | yes | yes | block copies |
| 2.1 | ContinuousRankLatticesAndFiltrations 4.2, 5.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (a), (b) for monotone rank-preserving f with f(⊤) = ⊤ |
| 2.2 | EntropyProfilesAndGaussianModelsPartII 5.1; ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | (a), (d); mass 1 for (d) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces 13.3 | yes | yes | (c) |
| 3.2 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.2, 5.4, 7.2, 8.1 | yes | yes | 5.2(b) without S ⊆ o; 7.2 for closed Y ⊆ o |
| 3.2 | RealisationOfMatrixRankFunctionalsPartII 1.1 | yes (design) | yes | |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.1 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | |
| 4.1 | EntropyProfilesAndGaussianModelsPartII 5.1, 5.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.3, 3.2, 3.3, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | 1-Lipschitz and the pairing inequality |
| 4.2 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces 8.1, 9.1–9.4 | yes | yes | 9.3(a) over F_P; 9.4 induced action |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | |
| 4.4 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces 4.2 | yes | yes | |
| 4.4 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | 12.3 for a strict complete measured system, which T is |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces 4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1, 13.2 | yes | yes | 13.1(a), (b); 13.2(b); 11.3(b) |
| 4.5 | ContinuousRankLatticesAndFiltrations 3.2, 10.1 | yes | yes | |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces 11.1, 12.2, 12.3, 13.2, 13.5 | yes | yes | 13.5 for finite-step y and ind n = 0 |
| 4.6 | ContinuousRankLatticesAndFiltrations 5.1, 6.4, 8.1 | yes | yes | 8.1(b) |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes | yes | |
| 5.1 | EntropyProfilesAndGaussianModelsPartII 5.1, 5.2 | yes | yes | |
| 5.1 | EntropyProfilesAndGaussianModels 7.1, 8.2 | yes | yes | |
| 5.1 | ArithmeticGaussianGeometries 2.1 | yes (design) | yes | |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces 4.2, 8.1, 8.2, 11.4, 12.2, 12.3 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.4, 10.3 | yes | yes | |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces 8.1, 8.2, 12.2, 12.4 | yes | yes | |
| 5.2 | EntropyProfilesAndGaussianModelsPartII 5.2, 5.5 | yes | yes | 5.5 on the mixed alphabet |
| 6.1 | ArithmeticGaussianGeometries 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 | yes (design) | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII 8.5, 9.1, 11.4, 11.5 | yes | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 11.1, 11.4, 12.2 | yes | yes | |
| 6.1 | RealisationOfMatrixRankFunctionalsPartII 3.1 | yes (design) | yes | (d) |
| 6.2 | EntropyProfilesAndGaussianModelsPartII 4.3, 9.5, 11.4 | yes | yes | |

Sections 1.3 (within Layer 1), 4.3 and 5.3 cite only sections of this roadmap and Mathlib.

**Supplier order.** The dependency check for this README against the merge order printed `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`: no UPWARD and no CYCLE line. All seven suppliers stand earlier in the merge order; none is on the list of roadmaps never to cite.

**Organisation.** The layers are what the final definition needs, worked backwards (base change, transport, defects, residue data, the definition, existence); each dependency line forces its place, and no layer is named after a folder of the source.

**Text.** No gap token, no machine path, no pull-request number, no TeX delimiter, no process narrative in the README, the Lean file or the manifest.

Downstream use: the definition of an arithmetic Gaussian geometry (5.1; taken from the README's downstream consumers), 21 clauses: Gaussian geometry over ℚ → EntropyProfilesAndGaussianModelsPartII 5.1; (A1) → EntropyProfilesAndGaussianModels 7.1; (A2) → ContinuousRankLatticesAndFiltrations 9.4; (A3), (A4), (A7) → LatticeSystemsWithRealScalingAndPlaces 12.2; (A5) → 4.2 there; (A6), (A8)–(A11) → ArithmeticGaussianGeometries 2.1; (A12), (A13) → LatticeSystemsWithRealScalingAndPlaces 8.1; (A14) → EntropyProfilesAndGaussianModels 8.2; (A15)–(A21) → 4.1 here; in Lean `Alphabet.IsArithmeticGaussianGeometry`.

Downstream use: existence from a binary seed model (6.2(c)), 4 clauses: binary seed model → EntropyProfilesAndGaussianModelsPartII 3.1; chain to a power-invariant model → 4.3, 9.5, 11.4 there; arithmetic Gaussian geometry → 6.1(b); two-step joins and Galois invariance → 6.1(c), (d); in Lean `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`.

Downstream use: the rank identity at every prime of an arithmetic Gaussian geometry (5.3(c)), 5 clauses: closed system, realisation and scalar condition at P → fields of the structure; characteristic P → the algebra structure over `ZMod P` (N03); residue data → field of the structure; conclusion → 4.4(a). Written on a copy of the file as a 12-line theorem whose proof term applies `Alphabet.IsResidueData.rank_map_eq_rel` to the fields `isGaussianGeometry`, `isClosedSystem`, `isSaturatedRealisation`, `isScalarCondition`, `isResidueData`: it elaborates, with the one extra instance `CharP (k P) P`.

## Not verifiable

- The package text of ArithmeticGaussianGeometries and its companion Lean file: the roadmap is neither on main nor in an open roadmap pull request, and the board's folder for it at the head I was given holds its accepted design only. Its sections 1.1, 2.1, 4.1, 4.5, 5.1, 5.3 and 6.3 were resolved against that design; the three Lean definitions attributed to its companion file were not compared.
- RealisationOfMatrixRankFunctionalsPartII: an accepted design on the board, no package yet; 1.1 and 3.1 were resolved against the design.
- The route of LatticeSystemsWithRealScalingAndPlaces 13.5, which 4.6 uses and which that roadmap gives in outline; the Conventions here say so.

Automatic checks set aside as false positives: the citation "ArithmeticGaussianGeometries Layer 2" reported as found nowhere (the roadmap is on the board, earlier in the merge order); the thirteen Lean names of this roadmap reported as absent from the pinned libraries (they are this roadmap's own, declared in its Lean file).

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an Apache-2.0 GitHub repository, unrefereed. `IsSystemBaseChange`, `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` state, under other names and as predicates, the conditions of its structures in FMS/BaseChange.lean, SRI/NumberFieldFinrankCondition.lean and SRI/ArithmeticGaussianGeometry.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "28245634e84cc7f9eec633054085d8eb659e29e2", "job": "REV-PKG-ArithmeticGaussianGeometriesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
