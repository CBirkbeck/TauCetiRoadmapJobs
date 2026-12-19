<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7857775863 -->
Review (claude) of 07cb61c

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, none shared (the 23 files read hold Lean code with no comment, docstring or prose); largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files with no table of contents; the layers against its two folders): independent.

**Research link:** the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where these degrees feed height estimates; rests on the README's consumers list and the AAC26 files read. No refereed text is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: the one finding of round 2 is repaired, and the repair is correct at mass 1, at mass 0 and for the scalars q, q′ ≠ 0. The fifteen sampled sections agree with the source files at their locators, every supplier citation of the changed section resolves and states what is used, `Suggested.lean` elaborates with `sorry` as its only warning, and no sorried theorem closes under the one-tactic probe. No finding, no small correction, one format note, not blocking.

## N01 — The Check "A step subspace" of 4.2 reaches its conclusion through a sentence that the definition of a transport does not force

In the first Check of 4.2 the text says that the transport "must carry every chain to itself". A transport only asks for some chain with X ≤ X′ and y + d ≤ y′, so a reader may doubt the step. The conclusion is right: for μ empty the only chain of U with weight 0 and counter 0 is Ch({k}, U, 0, 0, 0, 0) (3.1, Checks), so the target chain has y′ = 0 and the condition is d ≤ 0, that is B ≥ h(rank U). Saying "for μ empty the only chain has X = 0 and y = 0, so" would make the step visible.

## Verified sound

**The finding of round 2, checked against the text.**

- F01 (the Check "The correction term" of 1.1 used r(W²) = o² without mass 1): repaired. The Check now opens "Let A = ℤ and K = ℚ, let M have mass 1, so that r(W) = o and r(W²) = o² (ArithmeticGaussianGeometries §2.1(d))", and ends with the control "at mass 0 every r(S) is pure of local rank rank(S) = 0 by (R1), hence r(S) = 0 … all four terms are 0, and (b) reads 0 + 0 = 0 + 0". The Check "Scalars" now reads "Let M have mass 1 … for nonzero integers q and q′ … (ArithmeticGaussianGeometriesPartII §3.2(e), under the mass 1 of that layer)", and the Examples line of Layer 1 reads "diag(1, ℓ) and (1 0) at mass 1". I opened ArithmeticGaussianGeometries §2.1 in its package text: (d) is stated "If M has mass 1", (R1) gives lr(r(S)) = rank(S), and the route of (a) gives r(0) = 0 from strict monotonicity on pure subspaces. All three sentences are true as they now stand (rows 1–4 of the table).

**The repaired pattern elsewhere.** A value computed with r(W^ι) = o^ι or with a scalar law, in a section that does not assume mass 1: none left. 1.2 and 1.3 state mass 1 in the preamble of Layer 1; 1.4 and Layers 2–7 work on 𝔄, whose system has mass 1 (ArithmeticGaussianGeometriesPartII §5.1, (A3): Sub_M(1) of total rank 1). The Check "s = 0" of 1.1 uses only r(0) = 0, which holds at every mass. The sentence "1.1 holds for M of every mass" is about the statement, whose route uses (R4), axiom (iii), the rank–nullity identity for nested subspaces and the kernel law; none of the four mentions the mass (opened: ContinuousRankLatticesAndFiltrations §10.1, LatticeSystemsWithRealScalingAndPlaces §3.3(a), ArithmeticGaussianGeometries §2.1(a)).

**Elaboration.** `lake env lean` on `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean` from the content repository: eight `declaration uses sorry` warnings (lines 917, 1009, 1056, 1094, 1106, 1122, 1156, 1198) and nothing else. No `set_option`, no `lemma`, no `#eval`, no sorry'd data, no `variable` or `include` line, no line over 100 characters. The file is unchanged since round 2. I read the eleven declarations of this roadmap's own against the README: the cocycle identity has no mass hypothesis and takes `[Fintype ι] [Fintype κ] [Finite μ]` and `S ∈ DM ι`; the structure of 2.1 has one field per clause (D1)–(D8), with `Function.Injective g.mulVec` for "injective on integer vectors", `Finset.univ.sup` of `natAbs` for max(g) and the row-support sum for cost(g); 2.3 uses `Finset.univ.gcd v`, the largest `natAbs`, the count of nonzero entries and `Fintype.card ι`; 7.2 has every carrier in `Type`. Each binder a statement needs is in its own signature.

**Padding probe.** On a copy of the file, each of the eight `sorry` replaced by `first | rfl | trivial | infer_instance | simp | simp_all | tauto | (constructor <;> simp) | decide`: eight errors, one per theorem (five "unsolved goals", three failures of the last alternative), so none closes. No declaration restates a definition, mirrors a Check or computes a value.

**Headline theorems** (from the Summary): the cocycle identity → `IsSaturatedRealisation.imageDefect_cocycle`; lines → `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.deg_columnImage_mem_Icc`; separation over ℤ and its invariant form → `exists_addMonoidHom_le_of_addSubmonoid`, `exists_invariant_le_of_locallyFinite`; existence, unconditional existence, convexity and closedness → `Alphabet.IsArithmeticGaussianGeometry.exists_isArakelovDegree`, `exists_isArithmeticGaussianGeometry_isArakelovDegree`, `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree`; finiteness of gdef (4.3) → `Alphabet.IsArithmeticGaussianGeometry.totalImageDefect_ne_top`. All are stated; the module docstring names none as not statable, which is right.

**Names.** The eleven backticked names the README gives as this roadmap's are declared in `Suggested.lean`. Library names resolved at the pin, each with the module that declares it: `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`), `Finset.gcd_eq_sum_mul` (`Mathlib/RingTheory/PrincipalIdealDomain.lean`), `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`), `tsum_eq_iSup_sum` and `tsum_add` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), `Algebra.GrothendieckAddGroup` (`Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean`), `AddSubmonoid.LocalizationMap.eq_iff_exists` (`Mathlib/GroupTheory/MonoidLocalization/Basic.lean`), `Fintype.induction_empty_option` (`Mathlib/Data/Fintype/Option.lean`), `TauCeti.labelEntropy` (`TauCeti/InformationTheory/LabelEntropy.lean`); and by `#check`, with no error: `Real.binEntropy`, `Real.binEntropy_le_log_two`, `Real.binEntropy_nonneg`, `Real.negMulLog`, `Real.concaveOn_negMulLog`, `ConcaveOn.le_map_sum`, `riesz_extension`, `exists_extension_of_le_sublinear`, `Finsupp.mapDomain`, `Finsupp.linearCombination`, `AddSubgroup.closure`, `Subgroup.closure`, `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.fromBlocks`, `Nat.Primes`, `Finset.gcd`, `Convex`, `IsClosed`.

**Dependency check.** Output: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every cross-roadmap citation on a `*Needs:*` line and in a Dependencies paragraph carries the roadmap's full name and a sign of its own; no shorthand stands for another roadmap.

**Additions.** `additions.json` lists the three planned supplier statements as sections of this roadmap (1.1–1.3, 3.3, 4.1), each with its sentence "belongs with … Layer k". The three suppliers are open pull requests and not on main, so stating them here is what the rule asks. There is no gap wording in the README.

**Maintainer notes.** None were left for this roadmap.

**Sources: the seeded sample.** I read 23 files of AAC26 at the commit of the manifest; none contains `sorry` or an axiom. The author flagged no locator as unverified. Line numbers are those of the extraction of the named file.

- 1.2: MDD/RedBound.lean line 114 (defect 0 under an integral left inverse), line 149 (bijections of rows and columns), line 168 (the join defect as the defect of `[1 | 1]` on the direct sum). For the realisations of a geometry, as the README says.
- 1.4: MDD/RedBound.lean line 143 (block-diagonal sums), line 164 (invariance under the renaming group), line 189 (the product formula in [0, ∞]); MDD/LogSum.lean line 20 (restriction), line 45 (left inverses), line 90 (the global cocycle identity, there under summability).
- 2.2: MDD/KerCongr.lean lines 191 (empty index set), 197 and 220 (products), 226 and 233 (0 and W^ι); MDD/AddBound.lean lines 37–42 restate them.
- 3.1: MDD/Count.lean line 25 (the inductive relation: the empty case with X = 0, y = 0; the step with the matrix x ↦ (x_j − v_j·x_k), the bound log abs(v_j) ≤ a_k − a_j, the counters raised where v_j ≠ 0, and the same increments of X and y), line 91 (relabelling), line 109 (shift), line 128 (raising counters); MDD/Matrix2.lean line 21 (constant weights).
- 3.3: MDD/RelBound.lean line 125: the same bound for every c ∈ ℕ^ρ, with lines 69 and 73 for the shape and line 90 for the entropy step.
- 3.4: MDD/Count.lean line 64 (X ≠ ∞ and X + y ≤ Σ_j (a_j·rank U_j + h(rank U_j))), through the unfolding of line 55.
- 3.5: MDD/ToFunElim2.lean line 127 for (a) (X″ ≥ X′ + gdef(pr, S) + X, weights and counters concatenated, y + y′); MDD/Matrix2.lean line 198 for (b) (X′ ≥ X + gdef(g, S), y′ ≥ y − cost(g)).
- 4.1: LSD/SubHI.lean line 44 (the principle on the step family, with the five hypotheses of the README); LSD/SubTopSumPermData.lean lines 126–165 (empty index set, 0 through the ι × ∅ matrix, W^ι by induction, images, preimages with meets, then induction on generation).
- 4.2: MDD/Bound.lean line 19 (the predicate), lines 27 and 32 for (a), 42–47 for (b), 49 and 57 for (c), 64 for (d) with an unnamed constant, 108 for (e).
- 4.3: MDD/Bound.lean line 86 (X ≠ ∞ and X + y − E(V, c) ≤ B), lines 97 and 120 (the reduction of gdef(t, S) to the projection of the stacked image).
- 5.1: LSD/AddSubmonoidMaximal.lean line 17 (Zorn), 24 and 36 (an element or its negative), 60–77 (the envelope), 87 (the statement, for every additive commutative group).
- 5.2: LSD/GramEqDet.lean line 157: the same hypotheses, with equivariance written c(g·a)(g·b) = c(a)(b); lines 86 and 119 for the trace argument.
- 6.2: MDD/WordOneLe.lean lines 43–56 (the structure, with R ≥ 1 and abs(g_ki) ≤ R), 66 (the value), 68–92 (rescaling by q ≥ 1 keeps the value).
- 7.1: LSD/NonemptyArakelovDegree.lean line 18 (deg = f on classes of step-generated subspaces, 0 elsewhere, and the eight clauses); LSD/FinsuppLinearCombinationsInCompletion.lean lines 23–34 (the six kinds of pairs with the constants of 6.1).
- 7.3: no source is cited; the statement is the roadmap's and follows from the form of (D2)–(D8).

**Supplier citations of the changed section** (1.1 with its Checks, and the Examples line of Layer 1).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, Check "The correction term" | ArithmeticGaussianGeometries §2.1 | yes (package on the board) | yes | (d): r(W^ι) = o^ι "if M has mass 1"; (R1): lr(r(S)) = rank(S); route of (a): r(0) = 0 |
| 1.1, Check "The correction term" | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes (open head) | yes | rel(o^ι, p·o^ι) = v(det p) for det p ≠ 0 |
| 1.1, Check "Scalars" | ArithmeticGaussianGeometriesPartII §3.2 | yes (open head) | yes | (e): ldef_r(q·t, S) = ldef_r(t, S) + v(q)·rank(tS) for integer q ≠ 0, A = ℤ, K a ℚ-algebra, under Layer 3's mass 1 |
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a): a finite-mass system over R′ read over R is one over R, with the same rel, rank and mass |
| 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | ldef_r(t, S) = rel_T(r(tS), t·r(S)), defined by (R4) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | a lattice system is a complete strict measured system; a closed system is a lattice system (§4.1 there) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | (a): rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p) for D ⊆ Y, in [0, ∞] |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes (open head) | yes | axiom (iii): C ⊆ B ⊆ A gives rel(A, C) = rel(A, B) + rel(B, C) |

The other supplier sections the README cites were resolved again at their current heads and exist with the cited content: ArithmeticGaussianGeometriesPartII Conventions, §§3.1, 5.1 (with (A5), (A13), (A14) and gdef), 5.3(a), 6.2(c); ArithmeticGaussianGeometries §1.2(c); LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.2 (a v-scalar condition has v additive); ContinuousRankLatticesAndFiltrations §§3.2, 9.1–9.4, 10.2, 12.1, 13.3; EntropyProfilesAndGaussianModels §§1.1, 2.2(c), 4.4, 8.2, 8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §§3.1, 5.1–5.3; GaussianModelsFromPlanarPricesPartII §§3.2, 5.2, 11.2, 11.3; ArakelovGeometryAndAbelianHeights §1.3 (main). ArithmeticGaussianGeometries is a package on the board, earlier in the merge order; I read its README at the head of its board pull request.

**Adversarial pass.** The changed passages, the sampled targets and the headlines.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, Check "The correction term", mass 1 | t = diag(1, ℓ), s = (1 0), S = W² | st = (1 0): rel(o, o) = 0; ldef(s, W²) = 0; ldef(t, W²) = rel(o², o ⊕ ℓ·o) = v_ℓ(ℓ) = 1; S ∩ ker(st) = 0 ⊕ W, ldef = rel(o, ℓ·o) = 1; 0 + 1 = 0 + 1 | holds | none |
| the same, mass 0 | W with rank(W) = 0 | rank(S) ≤ card ι·0, so r(S) pure of local rank 0, r(S) = 0; four terms rel(0, 0) = 0; 0 + 0 = 0 + 0 | the control is true | none |
| 1.1, Check "Scalars" | q = 2, q′ = 3 at 2; q = q′ = ℓ | left v(6)·rank S + ldef(3, 0) = rank S, right v(2)·rank S + v(3)·rank S = rank S; left 2·rank S, right rank S + rank S | holds | none |
| 1.1, Check "s = 0" | any mass | ldef(0, ·) = rel(r(0), 0) = 0; both sides ldef(t, S) | holds | none |
| 1.1(b), route | X = t·r(S), Y = r(tS) | X ∩ ker s = t(r(S) ∩ ker(st)) = t·r(S ∩ ker(st)); Y ∩ ker s = r(tS ∩ ker s) = r(t(S ∩ ker(st))); so the last term of §3.3(a) is ldef(t, S ∩ ker(st)) | holds at every mass | none |
| 1.2(a), factor E′ | s := t, t := E′, S := ES in 1.1(b) | E′ES = S; ES ∩ ker(tE′) = E(S ∩ ker t); ldef(E′, ES″) = rel(r(S″), E′E·r(S″)) = 0 | holds | none |
| 1.2, Checks | F = (ℓ), t = 1; S = W ⊕ 0, S′ = (1, ℓ)·W | ldef(ℓ, S) = rank S against ldef(1, S) = 0; r(S) + r(S′) = o ⊕ ℓ·o, rel(o², o ⊕ ℓ·o) = 1 | holds | none |
| 1.3(a), Checks | κ empty; u = (q), S = W ⊕ 0 | 0 = 0; left rel(o², o ⊕ q·o) = v(q), right rel(o, q·o) = v(q) | holds | none |
| 1.4, Checks | S = W ⊕ 0, S′ = (1, ℓ)·W; v = (q, 1)ᵀ | Σ_p log p·v_p(ℓ) = log ℓ; log abs(q) + 0 = gdef(pr, v·W) + 0 | holds | none |
| 2.1, the zero family | (D8) at (5, 1)·W; (D7) at (1, q)·W with g = [[q, −1], [0, q]], q = 7 | 0 ≥ log 5 − 2·log 2 = log(5/4) false; g·(1, q)ᵀ = (0, q²)ᵀ, gdef(g, S) = 2·log q, 0 ≥ log(7/6) false | zero is excluded by both | none |
| 2.2 | ι empty; U = W; U = 0 | 2·deg S = deg S; −h(1) = 0 ≤ deg W ≤ 0; −h(0) = 0 ≤ deg 0 ≤ 0 | holds | none |
| 2.3 lines | v = (q, 1); v = (q); v = e_1 ∈ ℤ^n; v = (0, 1) | lower 0 + log d − log m − z·log 2, upper from 0 ≥ deg + (log m − log d) − n·log 2; (q): −log 2 ≤ deg W = 0 ≤ log 2; e_1: −log 2 ≤ 0 ≤ n·log 2; (0, 1): [−log 2, 2·log 2] ∋ 0 | holds; Lean equals README | none |
| 3.1 chain | ι = {k}; W ⊕ U with v = (q) | X = 0, y = a_k·rank U − log(1 + c_k); X = Σ_ℓ v_ℓ(q)·log ℓ·(1 − u) = (1 − u)·log abs(q), y = (a₂ − log 2) + a₁·u | holds | none |
| 3.2 unfolding | the chain on W ⊕ U | v = [[1, 0], [q, 1]], T_1 = W², y = a₁ + a₂ − a₁·(1 − u) − log 1 − log 2 = a₁·u + a₂ − log 2 | agrees with 3.1 | none |
| 3.3 entropy estimate | ρ = κ = 1, v = (q); v = (1 1), u = 0, w = (0, 1/2, 1/2) | both sides h(u) + (1 − u)·log abs(q); E = 2·η(1/2) = log 2 = h(0) + log 2 | holds; sharp | none |
| 3.4 chain bound | the chain on W ⊕ U | (1 − u)·(log abs(q) − a₁ + a₂) ≤ log 2 + h(u), with log abs(q) ≤ a₁ − a₂ | holds | none |
| 3.5(b) | g = (q), S = W, b = 0, a = log abs(q) | direct chain on W ⊕ 0: X = Σ_ℓ log ℓ·rel(o, q·o) = log abs(q), y = 0 − log 2; claimed X′ ≥ log abs(q), y′ ≥ −log 2 | holds, with equality | none |
| 4.1 induction | W ≠ 0 and the diagonal; preimage formula | a product containing all (w, w) is W² ≠ diagonal, so (iv) is needed; flat(G(S ⊕ S′)) with G(x, z) = (tx − z, x) is {x ∈ S : tx ∈ S′} | holds | none |
| 4.2(a), least constant | μ empty, U with weight 0 | the only chain has X = 0, y = 0; condition 0 + (h(u) − B) ≤ 0 | B ≥ h(rank U) | N01 |
| 4.2(d) | W, g = (q), r = log abs(q) | 0 + log abs(q)·1 + log 2 | holds | none |
| 4.3 finiteness | t, Q = [t; 1]·S | [0 \| 1]·[t; 1] = 1, so gdef(t, S) ≤ gdef(pr, Q) + 0; nonzero column v: gdef(v, W) = log gcd(v) < ∞ | holds | none |
| 5.1 separation | ℤ with ℕ(1, 0) + ℕ(−1, −1); ℤ/2; the (H2) control | (a − b, −b): c ∈ [0, 1]; 2·(v, t) = (0, 2t) gives t ≤ 0; (n, t) with n ≥ 1, t real: no f | holds; both hypotheses needed | none |
| 5.1 route | x, −x ∉ N | k′·(s + k·x) + k·(s′ − k′·x) = (0, k′ε + kε′) ∈ N with positive second entry | contradiction, as claimed | none |
| 5.2 invariant separation | ℤ/2 swapping b₁, b₂; a non-abelian H in the trace | 0 ≤ f(b_i) ≤ 1, (K): Σ n·γ = −Σ n_(m_i) ≤ 0, invariant point (1/2, 1/2); Σ_h (e_(hgb) − e_(hb)) = 0 since h ↦ hg permutes H | holds | none |
| 6.2 composites | g = (q, 1)ᵀ on W; (S, 2g, 2R) | 0 + 0 − log abs(q) − 2·log 2; gdef + rank S·log 2 − rank S·(log 2 + log R) | holds | none |
| 7.1, (Sp) for a flat | e_[flat S] | (cut pair) + e_[S] + (neg pair of [pr S]) = e_[flat S] | holds | none |
| 7.2 | the chain of suppliers | binary model (GaussianModelsFromPlanarPricesPartII §11.3) → binary seed model (EntropyProfilesAndGaussianModelsPartII §3.1) → geometry on the mixed alphabet (ArithmeticGaussianGeometriesPartII §6.2(c)) → 7.1 | each step cited | none |
| 7.3 convexity | data where (D1) fails; two degrees | the set is empty, convex and closed; each of (D2)–(D8) is linear and non-strict in finitely many values; 0 is not in the set (row 10) | holds | none |

**Downstream use.** The three statements the consumers list names, unchanged since round 2; each is in `Suggested.lean` and elaborates there with no hypothesis beyond the README's.

- Downstream use: every arithmetic Gaussian geometry has an Arakelov degree (7.1), 6 clauses: geometry on a coordinate alphabet → ArithmeticGaussianGeometriesPartII §5.1 and Conventions; degree → 2.1; step-generated → ContinuousRankLatticesAndFiltrations §9.4; gdef → ArithmeticGaussianGeometriesPartII §5.1 and 1.4; local finiteness of 𝒢 → EntropyProfilesAndGaussianModels §2.2(c); W and 0 as step subspaces and stability of the step family → the Conventions with EntropyProfilesAndGaussianModels §§8.5, 10.3 and 4.4.
- Downstream use: an arithmetic Gaussian geometry with an Arakelov degree exists (7.2), 4 clauses: mixed alphabet → EntropyProfilesAndGaussianModels §1.1; a binary model → GaussianModelsFromPlanarPricesPartII §11.3; the geometry → ArithmeticGaussianGeometriesPartII §6.2(c); the degree → 7.1.
- Downstream use: the interval for deg(v·W) (2.3), 4 clauses: nonzero integer column and its gcd → Mathlib `Finset.gcd`; the line → ContinuousRankLatticesAndFiltrations §9.2; a degree → 2.1; the bounds → (D4), (D7), (D8), 1.4 and ArithmeticGaussianGeometriesPartII §5.3(a).

**Duplication.** Searched by object on main and at the open heads: no roadmap states a cocycle identity for image defects, join defects, elimination chains, the two separation theorems or Arakelov degrees in this sense, and no `Suggested.lean` declares `imageDefect`, `totalImageDefect` or either separation theorem. ArithmeticGaussianGeometriesPartII says in its own scope that this roadmap states the cocycle identity and that it keeps only the subadditivity. The pinned Tau Ceti has the Arakelov degree of a hermitian bundle (under `TauCeti/Examples/NumberTheory/NumberField/HermitianBundle/Degree/`), a different object, which the README's Conventions and scope say; it has no image defect, saturated realisation or closed system. Mathlib at the pin has no predicate for locally finite groups.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces (open), EntropyAndSourceCoding and ChannelCoding (main); image defects, their subadditivity and gdef: ArithmeticGaussianGeometriesPartII, with the cocycle identity, joins and elimination maps owned here; F(zero) = const_0 under the chain law: EntropyProfilesAndGaussianModels; binary models and their existence: GaussianModelsFromPlanarPricesPartII; seed models: EntropyProfilesAndGaussianModelsPartII; nothing shared with the two roadmaps on main.

**Organisation.** Defects, the definition, chains, domination, separation, consistency, existence. Layers 1–4, 6 and 7 are in the order their `*Needs:*` lines force, and Layer 5 is independent of the rest. No layer is named after a file or folder of the source, and the source's two folders each feed several layers.

**Process residue.** No machine path, pull-request number, date or hand-off note in the README, the Lean file, `metadata.toml` or the manifest.

Source independence: 20 passages compared with 1 source, none shared (the 23 files read hold Lean code with no comment, docstring or prose); largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files with no table of contents; the layers against its two folders): independent.

Research link: the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where these degrees feed height estimates; rests on the README's consumers list and the AAC26 files read. No refereed text is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

## Not verifiable

- ArithmeticGaussianGeometries is a package on the board whose own review is not finished; §§1.2 and 2.1 may move before it reaches main.
- Duplication against the pinned libraries rests on a search by object in Mathlib and Tau Ceti, not on a search for each of the 74 declarations.
- Ownership against open pull requests was checked for the six suppliers and the closest roadmaps, and by object across all open heads through the search tool; no other open roadmap was read in full.
- Of the eight sections outside the sample, I read the source again for 1.1 (MDD/RedBound.lean line 117, MDD/LogSum.lean line 20), 2.1 (LSD/ArakelovDegree.lean lines 49–62) and 6.1 (LSD/FinsuppLinearCombinationsInCompletion.lean lines 23–34), and recomputed 1.3, 2.3 and 3.2 (table). For 6.3 and 6.4, which no repair touched, the locators and the computations rest on the previous round's rows, which carry line numbers and values; I did not redo them.

Automatic checks set aside as false positives: the report that ArithmeticGaussianGeometries §2.1 is found nowhere (the roadmap is a package on the board, earlier in the merge order, and the section is there); the six names of this roadmap reported as occurring nowhere in the pinned libraries (they are this roadmap's own declarations in `Suggested.lean`).

## Source issues

- none

## For the human reviewers

- Own statements: neither Lean development states these as written: 1.1–1.3 for every saturated realisation over a commutative ring (1.1 at every mass), 2.3, 4.1 for every generated family over ℚ, 7.1 off the mixed alphabet, 7.3 (README, "this roadmap's" sentences).
- Licence: AAC26 is an Apache-2.0 GitHub repository of machine-written Lean, unrefereed, recorded as an author's page. (D1)–(D8) follow its structure in LSD/ArakelovDegree.lean (lines 49–62) one for one.
- Licence: three expressions of `Suggested.lean` (lines 948, 994, 995) coincide with AAC26 LSD/ArakelovDegree.lean lines 35, 18, 28, and the hypothesis `hG` (line 1107) with LSD/GramEqDet.lean line 158; declaration names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "07cb61c8bef9485cb6aa2b08990f19cea44a48f2", "job": "REV-PKG-ArakelovDegreesOnArithmeticGaussianGeometries~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
