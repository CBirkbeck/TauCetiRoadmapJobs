<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50421#issuecomment-8310573275 -->
Review (claude) of d9bbf43

Verdict: needs_changes

**Source independence:** 11 passages compared with 4 sources (three manuscript passages and eight module or declaration docstrings of OAI26lib), one shared (R01); largest share OAI26lib, 15 of 18 locators; contents compared with OAI26lib (a folder tree with no linear order): independent, the layers do not map onto its folders (BSD/Bound is split between Layers 1 and 3, and Layer 2 gathers six folders).

**Research link:** the growth classes, tame families and graded sums are the uniform bookkeeping of the manuscripts Synthetic arithmetic cohomology II–IV (OpenAI, 2026, not refereed), which the README's Summary says serve a conditional leading-term theorem for L-functions of abelian varieties; rests on the README and on OAI26SAC4 Definition 20.1 and OAI26SAC3 Definition 38.1, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the nine headlines and the central notions are closed declarations of github.com/openai/math, folder lean/OAI, read at commit 0364b3e (not refereed, no venue); this meets the tests of published mathematics, personal mathematics and importance. Field: mathematics (analysis, measure theory, category theory). Fit: the lowest rung stands directly on pinned declarations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence on double sums in "What the manuscripts state" is the source's sentence with three words exchanged

   A roadmap is published under the project's licence and may not carry a source's wording; this sentence does. The third bullet of "What the manuscripts state" (line 437) describes the remark in the proof of OAI26SAC2, Lemma 57.2, and follows it clause by clause: the source's sentence (OAI26SAC2 lines 19641–19642) has eighteen words, of which fifteen recur in the README in the same order, with runs of seven consecutive words ("by grouping by the larger index and") and of four ("the stretched exponential decay"); only "are unconditional" became "converge unconditionally", "retaining" became "keeping", and "half the" became "half of the". The filed text (§16, board issue 50365) is further from the source than the design is.

   The smallest change is to say the same thing in the roadmap's own words, for instance: "OAI26SAC2, Lemma 57.2 (p. 400): the flatness step of its proof sums over two indices in any order; it sorts the terms by the maximum of the two indices and spends only half of the decay doing so." The rest of the bullet (the correspondence with 3.14(e) and 3.15(b)) stays. This rewriting shares no run of more than two words with the source's sentence.

2. **F02** (P2) Two Checks state something false at a boundary instance

   An implementer who turns a Check into a test will find these two unprovable as written.

   In the first Check of 1.6 (line 178), "The system whose good families are exactly the empty ones is not lawful" fails for a preadditive category with no object. There the only families are the empty ones, so this system is the system of all families, which 1.6(a) itself proves lawful (line 166). The argument given ("(M2) makes every zero family good, also on nonempty index sets") needs a nonempty family, hence an object. Smallest change: "On a category with at least one object, the system whose good families are exactly the empty ones is not lawful". Tested: with an object X₀ and I a one-point set, the zero family X₀ → X₀ is good by (M2) and is not empty.

   In the second Check of 2.12 (line 333), "With g = 0 on X = ℝ every sublevel set is ℝ, not compact" is false for negative levels: {g ≤ r} is empty, hence compact, for r < 0, and equals ℝ for r ≥ 0. The conclusion drawn (the hypothesis of (b) fails, and Ball(0, 0) is not compact) is correct. Smallest change: "the sublevel sets {g ≤ r} with r ≥ 0 are ℝ, not compact".

**Summary.** The design is mathematically sound in every stated result: I recomputed all fifteen sections, the two planned supplier sections and the nine headline statements, and found no false theorem, no missing hypothesis and no unowned prerequisite. Changes are needed for two small but real points: one sentence of the comparison with the manuscripts follows a sentence of a source almost word for word (R01), and two Checks say something false at a boundary instance (R02). There are three small corrections and three format notes, none blocking.

## C01 — "Scope and ownership" gives objects to three roadmaps that do not exist yet

The last paragraph of "Scope and ownership" (line 455) says that the weight systems, depth matrices, rank categories and the reconstruction of decaying rows "belong to" GrowthBoundsAndRankEstimatesForDepthMatricesPartII, PartIII and PartIV. None of the three is on main, an open roadmap pull request or a package on the board (I searched the roadmap repository's main, the list of open roadmap pull requests, the board's packages and the merge order), so a reader who looks for the owner finds nothing. Say that these are outside this roadmap and planned as those three Parts. The Summary and "Downstream consumers" name the Parts as consumers, as the filed text gives them, and need no change.

## C02 — The planned SmoothRepresentationsOfLocalGroups section does not name the two existing integrals closest to it

The contract entry for the planned section on integration against an additive content (line 487) lists three instances, but not the two existing statements a reader is likeliest to take for the same thing: Tau Ceti `MeasureTheory.AddContent.integralSimple` (TauCeti/MeasureTheory/Integral/AddContent.lean: real simple functions against a real content on a ring of sets that contains the measurable sets), which the filed text (§9) names as a nearest owner, and StochasticCalculus §0.0, which on main constructs the integral of algebra-simple functions against a finite nonnegative finitely additive content on a set algebra. Both are the case V = W = N = ℝ with β the multiplication; neither states the planned section (monoid values, a ring of sets, a biadditive pairing), so the entry stands. Adding one clause for each to the list of instances lets the package write the unit so that it reads as the common generalisation and not as a third integral.

## C03 — "Allowances are determined by their values" asks an implementer for nothing

The first bullet after 1.1(a) (line 40) holds by unfolding: an allowance is defined in (a) as a function with three properties, so two allowances with the same values are equal by definition. If it records that the bundled structure of the collection has an extensionality lemma, say so in the Status line; as a stated fact of 1.1 it can be dropped from the bullet, which keeps its second half (the bound ℓ(P(x)) ≤ C(1 + ℓ(x))).

## N01 — In the second Check of 2.9 (line 264), "ℤ × ℤ (a ℤ-module, not a ring)" reads as a claim that ℤ × ℤ has no ring structure; "used only as a ℤ-module" says what is meant.

## N02 — The first Example of Layer 1 (line 185) lists exp(u) and exp(u²) and points to the Checks of 1.1, which use 2^i, 2^(i²) and 2^(2^i); use the same families in both places.

## N03 — In the plan, target 1.3d proposes the name `Asymptotics.isBigO_finsetSup`, in Mathlib's namespace, while every other proposed name is under `GrowthBounds`; a name in the roadmap's namespace cannot collide with a later Mathlib declaration.

## Verified sound

**Dependency check** (output): `candidate: GrowthBoundsAndRankEstimatesForDepthMatrices is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)`; `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check** (output): `sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`.

**Adversarial table** (values computed by me; all 15 sampled sections, the nine headlines, the two planned supplier sections and the targets of R02).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) closure of allowances | P + Q, P∘Q with P ≤ (2+x)ⁿ, Q ≤ (2+x)ᵐ | P + Q ≤ 2(2+x)^max ≤ (2+x)^(max+1); P(Q(x)) ≤ (2 + (2+x)ᵐ)ⁿ ≤ (2+x)^((m+1)n) | closed | none |
| 1.1(a) ℓ(P(x)) ≤ C(1 + ℓ(x)) | x < 0; x ≥ 0 | ℓ(P(x)) ≤ log(1 + 2ⁿ); log(1 + (2+x)ⁿ) ≤ n log 3 + n ℓ(x) | holds with C = n log 3 + log(1+2ⁿ) | none |
| 1.1(a) ℓ rules | ℓ(exp x) at x = −5, 0, 5 | 0.0067, 0.693, 5.0067 against 1 + \|x\| = 6, 1, 6 | holds | none |
| 1.1(a) top-filter form | f = O((1+\|u\|)ⁿ) | (2+x)ⁿ ≤ 2ⁿ(1+x)ⁿ and C(1+x⁺)ⁿ is an allowance | equivalence both ways | none |
| 1.1(b)(vii) | f ≤ P(\|v\|), ℓ(v) ≤ C(1+\|u\|) | ℓ(f) ≤ C′(1 + ℓ(v)) ≤ C′(1 + C(1+\|u\|)) | exponential-linear | none |
| 1.1(c) | v ≥ 2 | (2+v)ⁿ ≤ 2ⁿvⁿ ≤ v^(2n) < v^(2n+1) | fixed k = 2n+1 | none |
| 1.2 equivalence | ℓ(f) against exp(sc·P) | log(1 + e^(sc·P)) ≤ log 2 + sc·P ≤ sc(log 2 + P) | both directions | none |
| 1.2 Check | u = 0, T_i = i, f_i = e^i | ℓ(f_i)/sc(T_i): 0.693, 1.313, 1.063 (i = 0, 1, 2), ≤ 2; ℓ(f_i) ≥ i | scaled, not unscaled | none |
| 1.3(a), (b) | empty fibre; B = exp(P), #J ≤ Q | sum 0, product 1; \|Π\| ≤ exp(PQ) | holds | none |
| 1.3(c) | one K infinite and one empty; one infinite, all nonempty | Nat.card of the product type 0 and 0; product of cardinalities 0 and 0 | agrees with `Nat.card_pi` | none |
| 1.3(d) | A = ∅ | supremum ⊥, every f is O(g) | holds; instance forces I = ∅ | none |
| 1.4 Checks | ok_n = (\|a\| ≤ \|t\|), a = 1 | accepted at t = 1, rejected at t = 0, and 1 ≤ P(0) for P = 1 | (i) independent | none |
| 1.5 headline (1) | route: v_j = s_j(x_(r(j))) | for j > n, \|R_n(x_(r(j)))\| ≤ v_j; contradiction at j = n; empty I vacuous | proof complete | none |
| 1.5 Check | R_0(a) = a, level 0 and 1 | level 0 needs a ≤ \|b\| ≤ 1; level 1 gives a ≤ \|b\| ≤ a + 2 | as stated | none |
| 1.6(c) headline (2) | F additive | F(0) = 0, F(id) = id, F(Σf) = ΣF(f), F of a chain = chain of F | pullback lawful | none |
| 1.6 Check 1 | C with no object | only empty families; "empty ones only" = "all families", lawful | Check false there | R02 |
| 2.7 | [0, 1], n = 4; L = 1, δ = 1/3; n = 0 | nodes 0, 1/4, 1/2, 3/4, 1; m = 3, length 1/3; all nodes a | holds | none |
| 2.8(a), (b) | parity on {0,1,2,3}; β = ∅ | c = 2, #Out = 2, 2·2¹ = 4, h = log 2 = 2·negMulLog(1/2); h(o∘π₁) = log 0 = 0 | holds | none |
| 2.8 conditional support | o equality, p universal on ℕ | infinitely many values on one fibre | no finite d | none |
| 2.8(c) | ι of 3 points, q = 2, S one point | classes of 2² = 4, 4·2¹ = 8 = #α | #S digits | none |
| 2.9 | μ = (2, 3), f = (5, −1); counting content | ∫f = 7, ∫1 = 5; ∫(1·1) = 2 ≠ 4 | holds | none |
| 2.9 multiplicativity | (rμK)(sμL) | = r(μK·(sμL)) = r(s(μKμL)) = (rs)μ(K∩L) | matches the supplier criterion | none |
| planned SR section | two expansions, common refinement | Σ_i β(v_i, μK_i) = Σ_parts β(f(p), μp); parts off the support give β(0, ·) = 0 | well defined; needs the zero law | none |
| planned SR section, instance | locally constant f with compact support | support clopen, so equal to its closure; finitely many nonzero values; fibres compact clopen | finite sums = such f | none |
| 2.10(a) Check | q(x) = 3^x(x+1) on (ℕ, +) | x+y+1 ≤ (x+1)(y+1); (3^(nx)(nx+1))^(1/n) → 3^x | ρ = 3^x | none |
| 2.10(b) headline (3) | induction on n | q(xⁱyʲzⁿ⁺¹) ≤ f(AB·aⁱ⁺¹bʲFⁿ, AB·aⁱbʲ⁺¹Fⁿ) = AB·aⁱbʲFⁿ⁺¹ | ρ(z) ≤ f(a, b) | none |
| 2.10(b) Check | free commutative monoid, q = 1 on z^k, x, y | support closed under divisors; ρ(z) = 1, ρ(x) = ρ(y) = 0; at w = z, 1 > 0 | monomials needed | none |
| 2.10(c) | K < 0; q(uⁿ) = q(u)ⁿ | hypothesis forces all values 0; σ(u) = q(u), σ(xu) = q(u)σ(x) | holds | none |
| planned BanachAlgebras section | k = 0; E₁₂, E₂₁ in M₂(ℝ); maximality | r(1) = 1 = r(x)⁰; r(E₁₂) = r(E₂₁) = 0, r(E₁₁) = 1; s(x) = s(xⁿ)^(1/n) ≤ p(xⁿ)^(1/n) | commutation needed and stated | none |
| 2.11(a), (4) | 1_(−∞,0]; f = 1_(−∞,0]E, g = 1_(−∞,0)E | T = (−z)⁺, T² = ((−z)⁺)²/2 ≤ e^(−z); Tf = Tg, f(0) ≠ g(0) | holds; continuity needed | none |
| 2.11(c) | h = 1, n = 2, f = E, a = 0 | R = 0.5032, ∫ = 0.8647, difference 0.3615 ∈ [0, 0.8647] | holds | none |
| 2.12 preamble | p = q = 2 in Tau Ceti's Young inequality | εa² + (2ε)⁻¹/2·b² = εa² + b²/(4ε) | as stated | none |
| 2.12(c) headline (5) | μ_n = (1−1/n²)δ_0 + (1/n²)δ_n, g = x² | ∫g = 1; ∫x = 1/n → 0; ∫x² = 1 | continuity for x, not x² | none |
| 2.12 Check 2 | g = 0, r = −1 | {g ≤ −1} = ∅, compact | "every sublevel set is ℝ" false | R02 |
| 3.13(b) headline (6) | code ⟨d, index⟩ | ⟨a, b⟩ < (max(a,b)+1)², index < #{d ≤ d(j)} ≤ exp(P) | moderate and injective | none |
| 3.13 Checks | ℤ by \|j\|; binary words | 2n+1; 2^(n+1) − 1 | grading; not | none |
| 3.14(b) headline (7) | Q ≤ (2+s)ⁿ, t = w^(1/(n+1)) ≥ 3ⁿ + \|u\| | (2+t)ⁿ ≤ 3ⁿtⁿ ≤ t^(n+1) = w | power form both ways | none |
| 3.14(c) padding | R(t) = C + Q(2t) | ℓ(x) ≤ t: Q(t+ℓ(x)) ≤ Q(2t) ≤ x; ℓ(x) > t: Q(2ℓ(x)) ≤ x | cutoff lemma holds | none |
| 3.14(e) headline (8) | a_n = (n+1)(n+2) | Σ 1/a_n = 1; a_n polynomial in max(w_i, n) | sum stretched | none |
| 3.15(b) headline (9) | N = ⌈S(t+1)⌉, B = t⁺ + S(t⁺+1) + 1 | cut: exp(C(B))·exp(−B − C(B)) ≤ e^(−(t+1)); tail ≤ e^(−(t+1)); 2e^(−(t+1)) ≤ e^(−t) | holds | none |
| 3.15 Check | F = exp(−n − s⁺), R(t) = t + 1 | Σ = e^(−t)/(e − 1) ≈ 0.582·e^(−t) | holds | none |

**Library declarations opened at the pins.** Mathlib: `Asymptotics.isBigO_top` (Analysis/Asymptotics/Lemmas.lean), `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.isBigO_sup` (Basic.lean; binary only, no finite-supremum form at the pin), `Asymptotics.IsBigO.add` (Arith.lean), `Asymptotics.IsBigO.mul` (Ring.lean), `Real.posLog_le_log_one_add`, `Real.log_one_add_le_posLog`, `Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero`, `isLittleO_log_rpow_rpow_atTop`, `norm_sum_le`, `Finset.prod_le_pow_card`, `Finset.le_prod_of_submultiplicative_of_nonneg`, `Finset.sum_range_sub` and `tendsto_finsetSum` (additive forms of `Finset.prod_range_div` and `tendsto_finsetProd`), `Nat.card_sigma`, `Nat.card_pi`, `Nat.card_prod`, `Fintype.card_pi`, `Set.ncard_image_le`, `Set.ncard_prod`, `Set.prodMap_image_prod`, `Bornology.ofBounded`, `Filter.IsCountablyGenerated`, `CategoryTheory.Functor.mapAddHom`, `CategoryTheory.Functor.map_sum`, `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`, `Setoid.correspondence`, `Setoid.quotientKerEquivOfSurjective`, `Equiv.sigmaFiberEquiv`, `Equiv.sigmaEquivProdOfEquiv`, `Equiv.piEquivPiSubtypeProd`, `MeasureTheory.AddContent` (values in an additive commutative monoid), `MeasureTheory.IsSetRing`, `MeasureTheory.IsSetRing.addContent_of_union`, `MeasureTheory.addContent_biUnion`, `IsClosed.isCompact`, `LocallyConstant.range_finite`, `Submultiplicative.tendsto_lim` (needs only nonnegativity), `tendsto_atTop_ciInf`, `smoothingFun` (infimum over positive n), `seminormFromConst` and `tendsto_seminormFromConst` (no hypothesis on c in the definition), `gelfandRadius`, `MeasureTheory.integral_smul`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `integral_exp_neg_Ioi`, `intervalIntegral.integral_Ioi_sub_Ioi`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`, `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`, `MeasureTheory.Measure.eqOn_of_ae_eq`, `MeasureTheory.Integrable.mono'`, `MeasureTheory.integrable_const`, `isCompact_closure_of_isTightMeasureSet` (T2 only), `ENNReal.tsum_fiberwise`, `Multipliable.tprod_mul_tprod_compl`, `Nat.pair_eq_pair`, `Nat.pair_lt_max_add_one_sq`. Tau Ceti: `TauCeti.uniformNode` (a + k·((b − a)/N), the filed nodes) with its six lemmas, `TauCeti.exists_lt_mem_Icc_add_natCast_mul`, `Finset.prod_le_prod_of_nonneg_of_le`, `TauCeti.labelEntropy`, `LocallyConstant.eq_sum_indicator_fiberClopens_of_finite_range`, `TauCeti.CompactOpensAddContent` and its `integral` (commutative semiring of values), `TauCeti.iteratedTailIntegral`, `TauCeti.iteratedTailIntegral_succ_eq_integral_Ioi`, `TauCeti.iteratedTailIntegral_exp_neg_mul`, `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero`, `MonotoneOn.eqOn_of_ae_eq`, `AntitoneOn.eqOn_of_ae_eq` (on a bounded open interval), `Real.mul_le_mul_rpow_add_div_mul_rpow`, `TauCeti.isClosed_setOfPred_lintegral_le_probabilityMeasure`, `TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure` (pseudometric space, open sets measurable), `Finpartition.exists_forall_le_or_disjoint`. Every name exists where the README places it; none is missing.

**Suppliers.** SmoothRepresentationsOfLocalGroups is on main; its Layer SR.1 "Hecke algebras over rings" has sections SR.1.1 to SR.1.5, and SR.1.1 states compactly supported locally constant functions, Haar measures with values in a ring and finite-sum integration, as 2.9 cites. BanachAlgebras is on main; its Layer 1 "Constructions, ideals and the radical" has sections 1.1 to 1.4. The expected ids SR.1.6 and 1.5 are free in both READMEs, and no other design on the board plans a section in either layer (EntireCurvesAndGeneralTypePartII plans BanachAlgebras §2.3, in Layer 2). Both planned sections are general (any monoid, with commutation only where used; any ring of sets with a biadditive pairing), are listed under their supplier as sections the package adds, are declared in the plan with their `gap:` prerequisites on 2.9, 2.10 and 2.10b, and are stated by no roadmap, by Mathlib or by the pinned Tau Ceti (nearest statements: C02; Mathlib's `gelfandRadius`, `smoothingFun` and `seminormFromConst` are instances, named as such). No sentence says a supplier states a planned section today.

**Sources.** All 26 files of OAI26lib that the Status lines name are in the sources cache; I matched every declaration name of the fifteen Status lines against its file (none absent; none of the files contains `sorry` or an axiom), and read the statements behind the headlines: `Rating.select_spec` with `Counted` and `DepCounted`, the `Law` instance for `pull`, `root_triangle` with `root`, `sat` and `Scale`, `of_B_eq` and `of_iter_eq_decay` with `Fade`, `momentBall`, `Mild` and `Mild.continuousOn`, `Grading`, `exists_code` and `ofCode`, `Stretched`, `stretched_iff`, `tsum_nat`, `mul_moderate`, `decay_sum`. Each agrees with the README in hypotheses and quantifier order, including the limits the Status lines state (index types of the lowest universe in `Requirement`; commutative monoids in the file of 2.10; uniqueness only for tails of fading functions). Manuscripts: OAI26SAC4 Definition 20.1 is on printed page 95 (OAI26SAC4 line 4583, page number from the running head); OAI26SAC3 §38.1 and Definition 38.1 on printed page 269 (OAI26SAC3 lines 13131 and 13136); OAI26SAC2 Lemma 57.2 and its proof on printed page 400 (OAI26SAC2 line 19618 onwards; the sentence on double sums at lines 19641–19642). Each supports what the comparison section says of it.

**Duplication.** By object, in the pinned libraries and on main: no allowances, uniform growth classes, countably tested requirements, tame systems in this sense, gradings with moderate counts, stretched decay or moment balls. Nearest neighbours read: Tau Ceti `TauCeti.isTightMeasureSet_of_lintegral_edist_rpow_le` (tightness from a moment of the distance on a proper space; 2.12(b) allows any continuous nonnegative g with compact sublevel sets), OptimalTransport §§3.3 and 3.4 (as the README compares them), StochasticCalculus §0.0 and `MeasureTheory.AddContent.integralSimple` (C02), PELModuliPartII (its "tame system" is a system of Hecke data, unrelated). The library past the pin: of the 71 directories listed I opened the two likeliest; TauCeti/Analysis/Normed/Module/SubmultiplicativeGrowth.lean on main states exponential growth of submultiplicative functions on a normed space, and TauCeti/Data/Nat/Digits has digit words of natural numbers; neither states a target of this roadmap.

Overlap check: read TwistedBundlesAndHermitianPencilsPartIV (the only roadmap of the three closest-roadmap lists); nothing shared (its "allowance" is an integer bound on Euler characteristics and its "tame" a class of modules).

**Downstream use.** Statements taken from the filed headline list and from the plan's consumers.

Downstream use: the selector (1.5), 6 clauses: scores R_n and fibres β(a) → data; countably tested dependent requirement → 1.4(c) with 1.4(i), (ii); polynomially and linearly bounded → 1.1(a); small index sets and ℕ lifted to the universe → Conventions; nonempty fibres → (H3); the choice sel → 1.5(1).

Downstream use: sums over a grading (3.15(b)), 7 clauses: grading → 3.13(a); moderate size and ℓ → 1.1(a) and Conventions; cost → 3.15; decay along G → 3.15 through 3.14(a); allowances Q and R → 1.1(a); sums in [0, ∞] → Conventions and Mathlib's `tsum`; monotonicity in s → hypothesis.

Downstream use: fibre sums and covers as GrowthBoundsAndRankEstimatesForDepthMatricesPartII cites them (1.3(a), (d) with 1.1(a), (b)), 4 clauses: ΣJ and "in u" → Conventions; classes → 1.1(a); #J → Mathlib's `Nat.card`; scale → 1.2.

**Completeness.** Every section has a `*Needs:*` line, a Status and a locator; every layer ends with its Dependencies; the layers are the roadmap's own (no layer is named after a source, and the three layers cut across the collection's folders). All Checks read; each is true and tests something, except the two of R02. No machine path, pull-request number or process narrative in the README; no `gap:` token or "must provide" line in it.

Source independence: 11 passages compared with 4 sources (three manuscript passages and eight module or declaration docstrings of OAI26lib), one shared (R01); largest share OAI26lib, 15 of 18 locators; contents compared with OAI26lib (a folder tree with no linear order): independent, the layers do not map onto its folders (BSD/Bound is split between Layers 1 and 3, and Layer 2 gathers six folders).

Research link: the growth classes, tame families and graded sums are the uniform bookkeeping of the manuscripts Synthetic arithmetic cohomology II–IV (OpenAI, 2026, not refereed), which the README's Summary says serve a conditional leading-term theorem for L-functions of abelian varieties; rests on the README and on OAI26SAC4 Definition 20.1 and OAI26SAC3 Definition 38.1, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the nine headlines and the central notions are closed declarations of github.com/openai/math, folder lean/OAI, read at commit 0364b3e (not refereed, no venue); this meets the tests of published mathematics, personal mathematics and importance. Field: mathematics (analysis, measure theory, category theory). Fit: the lowest rung stands directly on pinned declarations.

Filed text: 16 sections compared (with the scope, inputs and conventions paragraphs); departures: none. Every filed statement, status and roadmap citation is carried; the routes of 2.7 and 2.11(b) use other pinned Tau Ceti declarations than the filed ones (the filed ones exist at the pin, `Icc_add_natCast_mul_subset_Icc` excepted), which changes no statement.

## Not verifiable

- That every single rule of 1.1(b), 1.2(b) and 3.14(c) has its own closed declaration in OAI26lib: I matched the declaration names the Status lines give and read the headline statements, not each rule against each declaration.
- The licence file of the collection's repository: not opened; the manifest and the filed text give Apache-2.0.
- The library past the pin beyond the two directories named above: 69 listed directories were not opened, being unrelated by name to any target.
- Elaboration: this lane does not elaborate.

## Source issues

- none

## For the human reviewers

- The planned BanachAlgebras section is about a real function on a monoid and uses nothing of BanachAlgebras, whose Conventions restrict it to complex algebras; the filed text (§10, board issue 50365) places it there. Whether that roadmap is its home is a maintainers' choice.
- Licence: all four sources are files of github.com/openai/math, recorded in the manifest as the authors' own page and Apache-2.0; I did not open the repository's LICENSE file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d9bbf43551dd8f16aef90a1dc9be6739eb849a3e", "job": "REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
