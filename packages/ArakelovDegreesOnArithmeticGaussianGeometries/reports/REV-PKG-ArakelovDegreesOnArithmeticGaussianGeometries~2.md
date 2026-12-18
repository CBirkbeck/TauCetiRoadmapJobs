<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7856587836 -->
Review (claude) of ac02f62

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, none shared (the 50 files of the two source folders hold Lean code with no docstring or prose); largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files with no table of contents; the layers against its two folders): independent.

**Research link:** the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where these degrees feed height estimates; rests on the README's consumers list and the AAC26 files read. No refereed text is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "The correction term" of 1.1 uses r(W²) = o², which needs mass 1, while 1.1 now assumes nothing of the mass; at mass 0 its value 1 is 0.

   Since the repair, the preamble of Layer 1 (line 82) says "1.1 assumes nothing of the mass", and the paragraph after the Checks (line 114) says 1.1 holds for M of every mass. The second Check of 1.1 (lines 105–111) fixes only A = ℤ, K = ℚ and the scalar condition at ℓ, and then asserts `ldef_r(t, W²) = rel(o², o ⊕ ℓ·o) = 1` and `ldef_r(t, 0 ⊕ W) = rel(0 ⊕ o, 0 ⊕ ℓ·o) = 1`, concluding that (b) "reads 0 + 1 = 0 + 1". A reader who takes the Check as a test of the statement in its stated generality is told something untrue, and an implementer who turns it into a test at general mass gets a failing test.

   How I know. The Check replaces r(W) by o. That is ArithmeticGaussianGeometries §2.1(d), which assumes mass 1; without it one has only r(W) ⊆ o with lr(r(W)) = mass (§2.1(e) and its route). In general r(W²) = r(W) ⊕ r(W) by (R2), t·r(W²) = r(W) ⊕ ℓ·r(W), and by the scalar condition `rel(r(W), ℓ·r(W)) = lr(r(W)) = mass(M)`. So both terms equal the mass, and (b) reads 0 + mass = 0 + mass. Instance: M the zero system (W = 0, mass 0) with r = 0, a saturated realisation in any closed system ((R1): 0 is pure of local rank 0; (R2)–(R4) trivially). Then `ldef_r(t, W²) = rel(0, 0) = 0`, not 1, and "subadditivity alone gives the strict 0 < 1" fails as well: there is no strict inequality. The identity 1.1(b) itself is untouched (0 + 0 = 0 + 0), as is the Lean statement.

   The smallest change: add "and let M have mass 1 (so r(W²) = o², ArithmeticGaussianGeometries §2.1(d))" to the opening sentence of that Check, and list §2.1(d) with the Check on the *Needs:* line if you wish. Then the Examples line of Layer 1 ("the kernel term of the cocycle identity is 1", line 199) is read with it. Tested on the instance that refuted it: at mass 0 the Check no longer applies; at mass 1 it reads 0 + 1 = 0 + 1 as before. Alternatively, keep the generality and write the two values as mass(M); at mass 0 this gives 0 + 0 = 0 + 0, which is true but no longer shows the correction term. The third Check ("Scalars") is true at every mass, but the section it cites, ArithmeticGaussianGeometriesPartII §3.2(e), stands under that roadmap's Layer 3 hypothesis of mass 1; the same clause "at mass 1" there makes the citation cover the use.

**Summary.** All seven remarks of the first round are repaired, and the repair of the main one (the two facts about step subspaces on every coordinate alphabet) is sound: one fact now cites a section that states it on every alphabet, the other is derived in the Conventions from cited sections. One change is still needed, and it comes from a repair: dropping the mass-one hypothesis from 1.1 left a Check of 1.1 that computes with r(W²) = o², which holds only at mass 1, so the Check is false in the generality the section now has (R01). Everything else I checked holds: the fifteen sampled sections against the source files, every supplier citation of the changed sections, the elaboration (`sorry` the only warning) and the one-tactic probe (nothing closes). No small correction and no format note.

## Verified sound

**The first round's remarks, one by one.**

- F01 (step subspaces W and 0, and stability of the step family, off the mixed alphabet): repaired. The Conventions now read "On every coordinate alphabet F(zero) = const_0 … the clause (chain) is the Gaussian chain law for the finitely supported filtrations, a predicate with the closure conditions (EntropyProfilesAndGaussianModels §8.5), and a map with the chain law for such a predicate sends zero to const_0 (EntropyProfilesAndGaussianModels §10.3)", and "It is also stable under 𝒢 on every coordinate alphabet: φ_g maps the step family onto itself …" with its derivation. I opened both sections at the open head: Layer 10 there fixes a mass-one system over a commutative ring, a predicate Q and a map F, with no alphabet fixed, and §10.3 states F(zero) = const_0 under the closure conditions; §8.5 proves that "finitely supported filtration" satisfies them. The *Needs:* lines of 2.1, 2.2, 3.4, 4.1, 4.2, 6.1 and 6.3 carry the new items.
- C01 (certificate laws with possibly infinite defects): repaired. (ii) now reads "For S ∈ Sub(ι ⊔ κ) with gdef(pr, S) < ∞" and (iii) "and gdef(g, S) < ∞", with the sentence saying where the hypotheses hold. I checked every use: (v) applies (ii) to S ⊕ S′, whose projection defect is 0; (A2) to a regrouped (gS)^N and (A3) to S^(N(q+1)), both step-generated, so 4.3 applies.
- C02 (7.3, the hypothesis `h`): repaired. The docstring says "Only nonemptiness, which is 7.1, uses the hypothesis `h`", and the route of 7.3 says the same.
- C03 (mass one in the cocycle identity): repaired in the statement, the Summary, the Generality bullet and the Lean signature (no mass hypothesis; `IsFiniteMassSystem`, `IsClosedSystem`, `IsSaturatedRealisation` remain). The repair left the Check of R01 behind.
- N01: repaired ("S = W ⊕ U and counters c = 0"). N02: repaired (no line of `Suggested.lean` exceeds 100 characters; counted). N03: repaired (`cited_for` has no 7.3; "None of its machine-made identifiers is used").

**The repaired pattern elsewhere.** Mixed-alphabet-only sections used on every alphabet: none left; ArithmeticGaussianGeometriesPartII says in its Conventions that only its 5.2(b) and Layer 6 take the mixed alphabet, and 7.2 here is on the mixed alphabet. Possibly infinite parameters: 6.2 (val real by 4.3 for step-generated S), 3.5 and 4.2 (X ranges over [0, ∞]) are in order. A mass hypothesis dropped or missing: only the Check of R01; 1.2 and 1.3 state mass 1, and Layers 2–7 work on 𝔄, of mass 1.

**Elaboration.** `lake env lean` on `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean` from the content repository: eight `declaration uses sorry` warnings (lines 917, 1009, 1056, 1094, 1106, 1122, 1156, 1198), nothing else. No `set_option`, no `lemma`, no sorry'd data, no `variable` block: every theorem carries its binders, and I read the eleven declarations of this roadmap's own against the README (the cocycle identity without a mass hypothesis; (D1)–(D8) field by field; the interval of 2.3 with `Finset.univ.gcd`, the largest `natAbs` and the count of nonzero entries; 7.2 with every carrier in `Type`). Nothing differs from the README.

**Padding probe.** Every one of the eight sorried theorems, on a copy of the file, with `rfl`, `trivial`, `infer_instance`, `simp`, `simp_all`, `constructor <;> simp` and `tauto`: none closes any of them. No declaration mirrors a Check or computes a value.

**Headline theorems** (from the Summary): cocycle identity → `IsSaturatedRealisation.imageDefect_cocycle`; lines → `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.deg_columnImage_mem_Icc`; separation → `exists_addMonoidHom_le_of_addSubmonoid`, `exists_invariant_le_of_locallyFinite`; existence, unconditional existence, convexity → `Alphabet.IsArithmeticGaussianGeometry.exists_isArakelovDegree`, `exists_isArithmeticGaussianGeometry_isArakelovDegree`, `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree`; and 4.3 → `Alphabet.IsArithmeticGaussianGeometry.totalImageDefect_ne_top`. All statable and stated; the module docstring names none as not statable, correctly.

**Names.** The 11 backticked names the README attributes to this roadmap are declared. The 63 supplier definitions restated in the file have the bodies of the companion files of ArithmeticGaussianGeometriesPartII and its suppliers at their open heads (compared mechanically with docstrings removed; the two the first pass reported as different were compared line by line and are equal). The three definitions of this roadmap's own (`imageDefect`, `totalImageDefect`, the structure of 2.1) are declared in no other roadmap I can read. Library names opened at the pin: `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`), `Finset.gcd_eq_sum_mul` (`Mathlib/RingTheory/PrincipalIdealDomain.lean`), `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`), `tsum_eq_iSup_sum`, `tsum_add` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), `Algebra.GrothendieckAddGroup` and `AddSubmonoid.LocalizationMap.eq_iff_exists` (both by `#check`; the first is the additive form generated in `Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean`), `Fintype.induction_empty_option` (`Mathlib/Data/Fintype/Option.lean`), `Real.binEntropy_le_log_two`, `Real.binEntropy_nonneg` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`), `Real.concaveOn_negMulLog` (`…/Log/NegMulLog.lean`), `ConcaveOn.le_map_sum` (`Mathlib/Analysis/Convex/Jensen.lean`), `riesz_extension`, `exists_extension_of_le_sublinear` (`Mathlib/Analysis/Convex/Cone/Extension.lean`); `TauCeti.labelEntropy` (`TauCeti/InformationTheory/LabelEntropy.lean`). The pinned Tau Ceti has no image defect, saturated realisation or Arakelov degree in this sense (searched by object), and Mathlib at the pin has no predicate for locally finite groups.

**Dependency check.** Output: `depcheck: 46 roadmaps, 158 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every cross-roadmap citation on a `*Needs:*` line or in a Dependencies paragraph carries the roadmap's full name and a sign of its own.

**Additions.** `additions.json` is unchanged: the three planned supplier statements are sections of this roadmap (1.1–1.3, 3.3, 4.1), each with its sentence "belongs with … Layer k"; the three suppliers are open pull requests, not on main, so that is what the rule asks. No gap wording anywhere.

**Maintainer notes.** None were left for this roadmap.

**Sources: the seeded sample.** All cited files of AAC26 were read at the commit of the manifest; none of those opened contains `sorry` or an axiom. Nothing was flagged by the author as unverified.

- 1.1: MDD/RedBound.lean line 117 (the local cocycle identity, kernel term through the restricted kernel), line 131 (subadditivity derived from it); for the realisations of a geometry, as the README says.
- 1.2: MDD/RedBound.lean line 114 (defect 0 under an integral left inverse), line 149 (bijections of rows and columns), line 168 (join defect as the defect of `[1 | 1]` on the direct sum).
- 2.2: MDD/KerCongr.lean lines 191 (empty index set), 197 and 220 (products), 226 and 233 (0 and W^ι, through the steps ⊥ and ⊤ and the mass).
- 2.3: MDD/AddBound.lean line 151 (an upper bound for the degree defect of a rational matrix by the size of its entries), line 202 (a lower bound for the multiplication matrix of a coprime pair); no bound for deg(v·W) itself, as the README says.
- 3.2: MDD/Index.lean lines 23–50 (the unfolded matrix, with first column e(v) and row counts n_k = 1 and n_j = n_j(v′) + 1 where v_j ≠ 0), line 59 (the index term rel(r(S′), r(S) + v·o)), line 100 (rank of the preimage is rank + 1).
- 3.3: MDD/RelBound.lean line 125: the same bound, with u_j the diagonal entries, for every c ∈ ℕ^ρ.
- 4.1: LSD/SubHI.lean line 44 (the principle on the step family, with the same five hypotheses); LSD/SubTopSumPermData.lean lines 126–158 (empty index set, 0, W^ι, images, preimages with meets, then induction on generation).
- 4.2: MDD/Bound.lean line 19 (the predicate), 27 and 32 for (a), 42–47 for (b), 49 and 57 for (c), 64 for (d) with an unnamed constant, 108 for (e); MDD/Reindex.lean lines 48–68 (transports, monotone and composable).
- 4.3: MDD/Bound.lean line 86 (X ≠ ∞ and X + y − E(V, c) ≤ B), lines 97 and 120; MDD/AddNeTopNeTopOfLeNeTop.lean line 65 (finiteness for every integer matrix and step-generated S).
- 6.1: MDD/IdealInclusion.lean lines 16–60 (classes up to bijections of coordinates, the sum, commutativity); LSD/FinsuppLinearCombinationsInCompletion.lean lines 23–34 (six kinds of pairs, with the constants of (neg), (step), (add), (sub), (image), (cut)), line 44 (stability under 𝒢).
- 6.2: MDD/WordOneLe.lean lines 43–81 (the structure, source, target, value with rank·log R, rescaling by q ≥ 1).
- 6.3: MDD/MvPolynomial.lean line 38 (one round, with the same three-term parameter), line 78 (iteration with Σ_(j<k) (L − 1)^j·L^(k−j)), line 93 (non-positivity); MDD/AddNeTopNeTopOfLeNeTop.lean lines 28–117 (the certificate predicate with "X = ∞ or s ≤ …" and its laws).
- 6.4: MDD/GrothendieckAddGroupSuccNsmul.lean lines 18–87 (step sums, cancellation after scaling by n, the normal form); LSD/FinsuppLinearCombinationsInCompletion.lean line 93.
- 7.1: LSD/NonemptyArakelovDegree.lean line 18 (deg = f on classes of step-generated subspaces, 0 elsewhere); LSD/FinsuppLinearCombinationsInCompletion.lean lines 113 and 135.
- 7.3: no source is cited; the statement is the roadmap's and follows from the form of (D2)–(D8).

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EntropyProfilesAndGaussianModels §8.5 | yes (open head) | yes | "finitely supported filtration" satisfies the closure conditions |
| Conventions | EntropyProfilesAndGaussianModels §10.3 | yes (open head) | yes | F(zero) = const_0 under the chain law for such a predicate; mass-one system over a commutative ring, no alphabet fixed |
| Conventions | EntropyProfilesAndGaussianModels §4.4 | yes | yes | elements of 𝒢 preserve finite support |
| Conventions | EntropyProfilesAndGaussianModels §§1.1, 8.2 | yes | yes | alphabets; row allocations and E(v, w) |
| Conventions | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | const_c is ⊤ for a ≤ c and ⊥ for a > c |
| Conventions | ContinuousRankLatticesAndFiltrations §§9.3, 9.4, 12.1 | yes | yes | morphisms are bounded-lattice maps commuting with images and preimages; the generated family is the least family; actions by rank-preserving automorphisms |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes (open head) | yes, on the mixed alphabet | cited as the mixed-alphabet case; clauses (equivariance) and (chain) are in 5.1 |
| Conventions | ArithmeticGaussianGeometriesPartII (Conventions), §5.1 | yes (open head) | yes | reads the clauses of 5.1 on every coordinate alphabet |
| Layer 1, 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a): a finite-mass system read over a subring |
| Layer 1, 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | the formula of ldef_r; its standing mass 1 is not used by 1.1(b), see R01 for the Checks |
| 1.1 | ArithmeticGaussianGeometries §2.1 | yes (board package) | yes | (a) the kernel law, no mass hypothesis; (d) at mass 1; (e) mass ≤ 1 |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3 | yes (open head) | yes | lattice systems; 3.3(a) for D ⊆ Y |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | Check only: rel(o^ι, p·o^ι) = v(det p) |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iii) |
| 2.1, 6.1 | EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | through the Conventions |
| 2.1 | ArithmeticGaussianGeometriesPartII §§5.1, 5.3 | yes | yes | (A5), (A13), (A14), gdef; the product formula in 5.3(a) |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3 | yes | yes | through the Conventions |
| 2.2, 4.1, 4.2, 6.3 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4, 10.2 | yes | yes | |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1; EntropyProfilesAndGaussianModels §8.2 | yes | yes | (A14) for every finite ρ and every n |
| 6.3 | no further roadmap | | | |
| 7.3 | no roadmap | | | Mathlib only |

ArithmeticGaussianGeometries is a package on the board, earlier in the merge order, neither on main nor an open roadmap pull request; I read §2.1 in its package text.

**Adversarial pass.** Changed passages, the sampled targets and the headlines.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) at every mass | mass 0 (W = 0, r = 0); mass 1 with t = diag(1, ℓ), s = (1 0), S = W² | mass 0: 0 + 0 = 0 + 0; mass 1: 0 + 1 = 0 + 1; general: both nonzero terms equal lr(r(W)) = mass | statement holds; the Check holds only at mass 1 | R01 |
| 1.1, Check "Scalars" | s = (q), t = (q′), any mass | left v(qq′)·rank S + 0, right v(q)·rank S + v(q′)·rank S, by rel(X, scale_u X) = u·lr | holds | citation covered at mass 1 (R01) |
| 1.2(a), (b) | F = (ℓ) over ℤ; S = W ⊕ 0, S′ = (1, ℓ)·W | ldef(ℓ, S) = rank S against ldef(1, S) = 0; r(S) + r(S′) = o ⊕ ℓ·o, rel(o², o ⊕ ℓ·o) = 1 | holds | none |
| F(zero) = const_0 on every alphabet | the chain law at x = x′ = zero | p = q = r = 0, rank((F zero)_a) = P(0 ≥ a): 1 for a ≤ 0, 0 for a > 0 | holds | none |
| stability of the step family under 𝒢 | g and g⁻¹; a step (F x)_a | φ_g(F x)_a = (F(g·x))_a with g·x finitely supported; the S with φ_g(S) step-generated are closed under ∩, +, images, preimages and contain 0, so contain the family; g⁻¹ gives the other inclusion | holds | none |
| 2.2 | ι = ∅; U = W | 2·deg S = deg S; −h(1) = 0 ≤ deg W ≤ 0 | holds | none |
| 2.3 lines | v = (q, 1); general v | (D7): 0 + log d − log m − z·log 2; (D8) with flat = 0, pr = W and gdef(pr, u·W) = log m − log d: deg ≤ −log(m/d) + n·log 2; for q: within 2·log 2 of −log abs(q) | holds | none |
| 3.2 unfolding | the chain on W ⊕ U with v = (q) | matrix [[1, 0], [q, 1]], row counts 1 and 2; y = a₁ + a₂ − a₁(1 − u) − log 1 − log 2 = a₁u + a₂ − log 2, the value of 3.1 | holds | none |
| 3.3 entropy estimate | ρ = κ = 1, v = (q); v = (1 1), u = 0 | both sides h(u) + (1 − u)·log abs(q); E = 2·η(1/2) = log 2 = right side | holds; sharp | none |
| 4.1 induction | preimage formula; the diagonal | G(x, z) = (tx − z, x): flat(G(S ⊕ S′)) = {x ∈ S : tx ∈ S′}; the diagonal of W ≠ 0 is not a product, so (iv) is needed | holds | none |
| 4.2(d) constant | the four composed transports | −cost − r(rank S + rank V) + E(U, a⁰) − B + r(Σ rank U_i + rank V) = E(U, a⁰ + r) − (B + r·rank S + cost) | holds | none |
| 4.3 finiteness | a nonzero column v | gdef(v, W) = log gcd(v) < ∞ | holds; Lean equals README | none |
| 5.1 separation | ℤ with ℕ(1, 0) + ℕ(−1, −1) | elements (a − b, −b): b = 0 gives c ≥ 0, a = 0 gives c ≤ 1 | holds | none |
| 5.2 invariant separation | ℤ/2 swapping b₁, b₂ | constraints 0 ≤ f(b_i) ≤ 1; (K): Σ γ = −Σ n_(m_i) ≤ 0; invariant point (1/2, 1/2) | holds | none |
| 6.1 inequalities | (step) of W plus (neg) of [W] | (0, −h(1)) = (0, 0) | holds | none |
| 6.2 composites | g = (q, 1)ᵀ on W | 0 + 0 − log abs(q) − 2·log 2 | holds | none |
| 6.3 laws (ii), (iii) with finite defects | (v) on S ⊕ S′; (A2), (A3) | projection defect 0; step-generated, finite by 4.3; in (iii) the κ coordinates add (α − r)·0 + h(0) = 0 to E | every use covered | none |
| 6.3 amplification | Step B recomputed; scalar on a step; a line | output of Step A minus the claim = L^k·H ≥ 0, with Σ_(k+1) = L^(k+1) + (L − 1)·Σ_k; −log 2 ≤ 0; −2·log 2 ≤ 0 | holds | none |
| 6.4 consistency | image, cut and neg pairs of a line | c sums to 0; γ = (−log abs(q) − 2·log 2) + (log abs(q) − 2·log 2) + 0 = −4·log 2 | holds | none |
| 7.1 existence | (Sp) for a flat | e_[flat S] = (cut pair) + e_[S] + (neg pair of [pr S]) | holds on every alphabet with the repaired Conventions | none |
| 7.2 | the chain of suppliers | binary model (GaussianModelsFromPlanarPricesPartII §11.3) → binary seed model (EntropyProfilesAndGaussianModelsPartII §3.1) → geometry on the mixed alphabet (ArithmeticGaussianGeometriesPartII §6.2(c)) → 7.1 | holds | none |
| 7.3 convexity | data where (D1) fails; midpoint of two degrees | empty set, convex and closed; every clause of (D2)–(D8) is linear and non-strict in finitely many values | holds; only nonemptiness uses the geometry | none |

**Downstream use.** The statements are unchanged since the first round except for the mass hypothesis of 1.1; I took the same three, from the consumers list.

- Downstream use: every arithmetic Gaussian geometry has an Arakelov degree (7.1), 6 clauses: geometry on a coordinate alphabet → ArithmeticGaussianGeometriesPartII §5.1 and Conventions; degree → 2.1; step-generated → ContinuousRankLatticesAndFiltrations §9.4; gdef → ArithmeticGaussianGeometriesPartII §5.1; 𝒢 locally finite → EntropyProfilesAndGaussianModels §2.2(c); W and 0 as step subspaces and stability of the step family on that alphabet → the Conventions with EntropyProfilesAndGaussianModels §§8.5, 10.3 and 4.4.
- Downstream use: an arithmetic Gaussian geometry with an Arakelov degree exists (7.2), 4 clauses: mixed alphabet → EntropyProfilesAndGaussianModels §1.1; a binary model → GaussianModelsFromPlanarPricesPartII §11.3; geometry from it → ArithmeticGaussianGeometriesPartII §6.2(c); degree → 7.1.
- Downstream use: the interval for deg(v·W) (2.3), 4 clauses: nonzero integer column and its gcd → Mathlib `Finset.gcd`; the line → ContinuousRankLatticesAndFiltrations §9.2; a degree → 2.1; the bounds → (D4), (D7), (D8), 1.4 and ArithmeticGaussianGeometriesPartII §5.3(a).

All three are in `Suggested.lean` and elaborate against the restated carriers; no instance argument or hypothesis beyond the README's is needed.

**Duplication.** No roadmap on main or at an open head states the cocycle identity for image defects, join defects, elimination chains, the amplification lemma, the separation theorems or Arakelov degrees in this sense (searched by object). The source has the cocycle identity also for its rational degree defects (MDD/AddBound.lean line 121), which the README leaves to the planned Part II. The fact F(zero) = const_0 is now cited from its owner and not derived again.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces (open), EntropyAndSourceCoding and ChannelCoding (main); image defects, their subadditivity and gdef: ArithmeticGaussianGeometriesPartII, with the cocycle identity, joins and elimination maps owned here; F(zero) = const_0 under the chain law: EntropyProfilesAndGaussianModels; binary models and their existence: GaussianModelsFromPlanarPricesPartII; seed models: EntropyProfilesAndGaussianModelsPartII; nothing shared with the two roadmaps on main.

**Organisation.** Unchanged: defects, the definition, chains, domination, separation, consistency, existence; Layers 1–4, 6 and 7 are in the order their `*Needs:*` lines force, and Layer 5 is independent. No layer is named after a file or folder of the source.

**Process residue.** No machine path, pull-request number, date or hand-off note in the README, the Lean file or the manifest.

Source independence: 20 passages compared with 1 source, none shared (the 50 files of the two source folders hold Lean code with no docstring or prose); largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files with no table of contents; the layers against its two folders): independent.

Research link: the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where these degrees feed height estimates; rests on the README's consumers list and the AAC26 files read. No refereed text is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

## Not verifiable

- ArithmeticGaussianGeometries was read as a board package whose own review asked for changes; §§1.2 and 2.1 may move before it reaches main.
- Duplication against the pinned libraries rests on my own search by object in Mathlib and Tau Ceti, not on an exhaustive search for each of the 74 declarations.
- Ownership against open pull requests was checked for the roadmaps whose texts I could read through the roadmap tools (the six suppliers and the closest roadmaps); no other open roadmap was read in full.

Automatic checks set aside as false positives: the report that ArithmeticGaussianGeometries §2.1 is found nowhere (the roadmap is a package on the board, earlier in the merge order); the six names of this roadmap reported as occurring nowhere in the pinned libraries (they are this roadmap's own declarations in `Suggested.lean`).

## Source issues

- none

## For the human reviewers

- Own statements: neither Lean development states these as written: 1.1–1.3 for every saturated realisation over a commutative ring (1.1 at every mass), 2.3, 4.1 for every generated family over ℚ, 7.1 off the mixed alphabet, 7.3 (README, "this roadmap's" sentences).
- Licence: AAC26 is an Apache-2.0 GitHub repository of machine-written Lean, unrefereed, recorded as an author's page. (D1)–(D8) follow its structure in LSD/ArakelovDegree.lean (lines 49–62) one for one.
- Licence: three expressions of `Suggested.lean` (lines 948, 994, 995) coincide with AAC26 LSD/ArakelovDegree.lean lines 35, 18, 28, and the hypothesis `hG` (line 1107) with LSD/GramEqDet.lean; declaration names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ac02f62ab612dcc7d140fd31ec88a9396afc6cd9", "job": "REV-PKG-ArakelovDegreesOnArithmeticGaussianGeometries~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
