# DESIGN-RankGapsOnThickCrossesPartII: design report

**Result.** The job wrote `packages/RankGapsOnThickCrossesPartII/design/README.md` and `design/plan.json`. The design has 9 layers (0 and 8–15), 39 targets (sections), 92 tests and 0 gaps. The suppliers are:

- RankGapsOnThickCrosses (Part I), with its Conventions (i)–(iv);
- RankTestsAndBlockApproximation (RT);
- PlanarPricesInPositiveCharacteristic §6.4(c) (PC), used only in 15.3(ii);
- SchemeAndStackFoundations (SSF), §§0.29, 2.6 and 2.7;
- Mathlib and Tau Ceti at the pins.

The manifest `packages/RankGapsOnThickCrossesPartII/sources.toml` was updated: locators and `cited_for` now match the README. `sources check` reports 0 problems. The dependency check reports 0 problems. The section check reports 17 UNRESOLVED lines, all for RT and PC, which are designed on the board and not yet on content main (see Checks run).

## What the design covers

The numbering follows the triage's D2. Layers 8–15 are the filed §§8–15, and §k(x) is the k.n at the position of the letter.

| Layer | Sections | Filed ids |
|---|---|---|
| 0 General inputs | 0.11 two-lattice sequence, 0.12 monomial bases over R-th powers, 0.13 factoring through free modules | D3 additions |
| 8 Laurent jets and the two lattices | 8.1 jets and bands, 8.2 tiles, 8.3 the expansion law, 8.4 meromorphic jets, 8.5 the principal law | §8(a)–(e) |
| 9 Slots, splittings, graph defects | 9.1 margins, tips, slots, band graphs; 9.2 splittings, scalar bounds; 9.3 adequacy, detection, slot and graph-defect identities; 9.4 digits; 9.5 scalar spaces and rows | §9(a)–(c); §15(d) steps 1–3 (D11) |
| 10 The detection interface | 10.1 stages, 10.2 pair and graph spans, 10.3 recovery, 10.4 vacuum structures and charge, 10.5 defects and domination | §10(a)–(e) |
| 11 The constraint system and its test | 11.1 the system, 11.2 the test | §11 |
| 12 Bounds and the detection law | 12.1 adapted bases and the charged bound, 12.2 the vacuum bound, 12.3 domination, 12.4 the detection law | §12(i)–(iv), §10(f) |
| 13 Symbols and recovery on a board | 13.1 symbols and the stage, 13.2 existence of symbols and the recovery law | §13(a)–(b) |
| 14 The geometric gap and the score gap | 14.1 the geometric gap law, 14.2 rows, pushes and the round gap, 14.3 the score gap | §14(a)–(c) |
| 15 Frobenius pushes, frames, bounded exponent | 15.1 bases along a map and the push law, 15.2 frames, letters, compressed carriers, 15.3 bounded exponent, 15.4 digit basis, 15.5 transfer, 15.6 the vault, 15.7 read-out, 15.8 contradiction, 15.9 pressing, 15.10 choice of scale | §15(a)–(c); §15(d) steps 4–10 (D11) |

Filed §16 is the comparison paragraph in Scope and ownership (D8). Every section has a statement with its hypotheses, a Locator line, a *Needs:* line and Checks; each layer ends with Examples and Dependencies.

Route status:

- 28 sections carry routes; the other 11 are definitions (9.1, 9.2, 10.1–10.5, 11.1, 13.1, 14.2 and 15.2).
- In full: 24 routes, including 14.1 and 15.3, which are in full given the sections they cite.
- Outlined: 9.3(iv), 12.2, 13.2(ii) and 14.3. Each outline writes out its steps and names the OAI26lib modules that carry the rest (decision 7).

## Decisions, and departures from the triage brief

1. **Fields (D7).** Expansions need the residue field of the strict henselisation at a mark to be k. That holds when k is separably closed, so the following take k separably closed:
   - Layers 8, 9 and 13;
   - 14.1 and 15.7.

   The other parts take:
   - Layers 10–12: any field;
   - 15.1: any scheme;
   - 14.2–14.3, 15.3–15.6 and 15.8–15.10: algebraically closed k, as the supply of Part I §6.2(iii) does.

   Witness against rational marks over any k: over k = 𝔽_p, the strict henselisation at a rational mark has residue field 𝔽̄_p. A cochain with component λ ∈ 𝔽̄_p ∖ 𝔽_p there has no expansion with coefficients in k.

   Generality beyond the library: k = 𝔽_p(t)^sep is separably closed and not perfect, and the laws of Layer 8 hold over it. OAI26lib's algebraically closed form is recorded as a Check of 8.3, 8.5, 9.3 and 14.1.
2. **The constant of a tilt (Conventions).** Part I §1.3 gives a tilt two isomorphisms T^*H ≅ H^r, φ_x and φ; OAI26lib's tilts carry one. Their ratio is a unit c_T ∈ Γ(X, O) = k, and T^*x = c_T·x^r in coordinates. So:
   - inflation along T is Inf_{r,c_T} = thinning ∘ β_r ∘ s_{c_T} (8.1, 8.3(iv));
   - the digits are of type (R, c) (9.4);
   - the digit basis carries s_{c_U} (15.4).

   Composition rule: c_{T∘S} = c_T·c_S^r. Iterates: c_{Q^e} = c^{1+q+⋯+q^{e−1}}. Frobenius tilts have c = 1, which recovers the library's form.
3. **§0.13 (D3).** D3's check was made, and Part I §2.5 already gives frames at the level of representatives: 15.1 builds bases along f from Part I §0.2 and Mathlib `Module.free_of_flat_of_isLocalRing`. So no frames section is needed. The number 0.13 holds the uniform factoring lemma that the splittings of 9.3(i) need: a morphism M ⊗ L^{−a} → M ⊗ L^a factors through a finite free module once a ≥ bound + C. Its home is Part I §0.4.
4. **D6 applied.** Bounded exponent (15.3) drops OAI26lib's hypothesis g|_{D_m} = 1, which a level has by Part I §2.8(i); a Check records this. Hits and compression are defined for calm G only, with OAI26lib's caution in one sentence of 15.2 (D6).
5. **A new general lemma, 12.1(i).** If (P + F_n) ∩ (Q + F_n) ⊆ (P ∩ Q) + F_n for all n, then M has a basis adapted to the filtration F, to P and to Q. The proof uses graded pieces: P_n ∩ Q_n = (P ∩ Q)_n, and a basis is lifted. This is what the charged bound needs at the charged position. Mathlib has `Basis.flag` (flags from a basis), not this. Witness that the hypothesis is needed: M = k², F_1 = k(1,1), P = k(1,0), Q = k(0,1) has no adapted basis.
6. **15.3(ii) (D4).** PC §6.4(c) gives a price system on ℝ² with Euclidean wires over every field, that is Euc(k) (RT §4.1). RT §6.2(a) then gives the recipe exclusion over every algebraically closed field, and 15.3(i) applies through RT §8.7(b). Only the existence statement of PC §6.4(c) is used.
7. **Departure from D10: four routes are outlined, not written in full.** These are 9.3(iv), 12.2, 13.2(ii) and 14.3:
   - 9.3(iv) reduces spanning to generation by products of low pole order.
   - 12.2 is split into VacBasis, kept and anchor coordinates, counting, and the vanishing of hidden answers in three steps.
   - 13.2(ii) has five steps: readers, links, the Frobenius test, glueing and independence.
   - 14.3 has: supply, then the order of choices, then the scale, regularisation, detect, zero and gap.

   Each outline names the OAI26lib modules that carry the remaining detail. This is the main open risk of the design. A reviewer may ask for these four to be written out.
8. **D12 (Lean acceptance file).** This job's file list has no Lean file. The README's convention on formal statements names the four pure-algebra headlines (0.12, 8.2, 11.2, 12.4) for the companion Lean file. It also explains why the geometric headlines stay README statements: they need Part I's cochain carriers, which neither pinned library has.
9. **One forward reference (D11).** 15.3 needs 15.9 and 15.10, because numbering 15.1–15.3 is frozen. No cycle results: plan.json has no cycle, and the dependency check passes.
10. **D8 and D9.** OAI26TCD is cited only in the Conventions and the Scope comparison, by printed numbers and pages. DivisorClassesOnSurfacesOverFiniteFields is named in prose under Downstream consumers only, and it is not in plan.json's consumers.
11. **Revisions after Part I's second fix round.** The Part I design was revised during this job (its reports FIX-DESIGN-RankGapsOnThickCrosses~2 and REV-DESIGN-RankGapsOnThickCrosses~2, the latter with verdict "needs changes"). Its section headings are unchanged, and every Part I section cited here exists in the revised text, sub-items included: §§0.4(b), 1.4(i), 2.8(i)–(ii), 3.1(vi), 3.3(ii)–(v), 6.2(iii) and 7.2(iv)–(vi). The README was adjusted to the revised text:
    - **14.1.** The vacuum is V and the family is (E_i)_{i∈Pos q} with its own member E_0 at 0, as in Part I §7.1. The old name E₀ for the vacuum collided with E_0. A Check records that the pair clause compares V(T) ⊗ V(T) with E_0(T) ⊗ E_i(T).
    - **14.1, an unused hypothesis.** "ι₀ nonempty" is dropped. It follows from ρ > 0, since normalised dimensions are now 0 at rank 0 (Part I §6.3).
    - **Marked geometric points.** They are p̄_s : Spec k̄ → X, because Part I §0.3 now indexes cochains by geometric points with algebraically closed fields. The strict henselisation, and so every expansion, is unchanged.
    - **Normalised dimensions.** The convention follows Part I §6.3: they are 0 for the zero bundle.
    - **14.3.** Zero and Gap use Part I §4.2's batches. Balanced members are bounded on X; the members at 0 and i have opposite weights, so their product is balanced; and the barrier of Part I §5.2 takes shore bounds and a product bound.
    - **15.2.** The size of M (rank p^{2e}) is stated for perfect k, as Part I §0.8 now does.

## Notions moved down from later roadmaps

None. The three Layer 0 sections are general inputs stated in their own generality, each with its home named:

| Section | Home | Neighbour there |
|---|---|---|
| 0.11 | SSF §2.7 | the localisation triangle and excision; the curve case in §3.3 |
| 0.12 | SSF §0.29 | scheme Frobenius |
| 0.13 | Part I §0.4 | rules (b) and (c) are used here |

Nothing a route uses is owned by a roadmap later in the merge order.

## Proposed Part IIs

None. The consumers TwistedBundlesAndHermitianPencilsPartIV (15.2) and PartV (8.3, 14.3, 15.1, 15.3, in the form 15.3(ii)) are filed. The arithmetic consequences of bounded exponent (Brauer groups, divisor classes) are named in Scope as not stated here.

## Gaps

None (plan.json `gaps: []`).

## Sources

**OAI26lib**, commit 25d68c0, read as text through the sources service; nothing was built. Files read, all cited by file and declaration name:

- the folders LaurentJets, ThickenedCross, FrobeniusGraphDetection, EvaluationRecovery, BoundedGerbeExponent and JetCompression;
- UniformRankGap: Master, Gap, Supply, Shadow, Barrier, Correct, Motion, MotionCompare, Level and Shift;
- Gerbes/Push.lean and SheafPush.lean;
- HermitianEndpoint/Frob.lean;
- CoherentSheaves/BoundFactor.lean.

OAI26lib library files checked for the declarations named in the README include:

- ThickenedCross: WarpSplit.lean (Law, split), WarpApprox.lean (span_eq_of_low), AdequateProof.lean (adequate), Ready.lean (Ready, exists_ready, thin_detect, thin_defect), ScalarSystem.lean, MerSplit.lean, SymbolExists.lean, SymbolBasis.lean, StageSlots.lean, GapInternal.lean (geometric_gap) and Coeff.lean (mu);
- EvaluationRecovery: Readers.lean, Two.lean (pair_links), Last.lean (thin_last), Koszul.lean (glue), Links.lean (recovered), Independent.lean and GraphRelations.lean;
- JetCompression: Frame.lean and Spec.lean;
- BoundedGerbeExponent: Exponent.lean (Synthesis.BoundedExponent) and UniformBound.lean (boundedExponent).

**OAI26TCD** is used only for the Scope comparison, by printed numbers and pages:

- display (2.1), p. 9;
- display (3.2), p. 19;
- Theorem 3.11, p. 21;
- Lemmas 4.3–4.4, pp. 23–24;
- Theorem 5.1, p. 25;
- Corollary 7.2, p. 38.

**StacksDualizing** is cited by tag in the route of 0.11:

- Lemma 0A6R (local cohomology by the extended Čech complex);
- Lemmas 0AM0 and 0956 (completion does not change local cohomology).

No source was unreadable. No new source is cited, and no `needs-references.toml` request was made.

## Library declarations checked at the pins

Mathlib is pinned at 9a422c5 and Tau Ceti at f98bd9c (the content repository's `lake-manifest.json`). Every backticked name of the README was found at its file.

Mathlib:

- `Polynomial.expand`, Algebra/Polynomial/Expand.lean line 42;
- `PowerSeries.expand` and `PowerSeries.order_expand`, RingTheory/PowerSeries/Expand.lean lines 33 and 118;
- `PowerSeries`, RingTheory/PowerSeries/Basic.lean line 56;
- `LaurentSeries`, RingTheory/LaurentSeries.lean line 100;
- `PiTensorProduct`, LinearAlgebra/PiTensorProduct/Basic.lean line 102;
- `Basis.piTensorProduct`, PiTensorProduct/Basis.lean line 36;
- `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker`, LinearAlgebra/FiniteDimensional/Lemmas.lean lines 53 and 173;
- `Module.free_of_flat_of_isLocalRing`, RingTheory/LocalRing/Module.lean line 300;
- `Finset.all_card_le_biUnion_card_iff_exists_injective`, Combinatorics/Hall/Basic.lean.

Tau Ceti:

- `TauCeti.Polynomial.expandBasis`, RingTheory/Polynomial/ExpandBasis.lean line 90;
- `TauCeti.IsStrictlyHenselianLocalRing`, RingTheory/Henselian/Strict.lean;
- `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, AlgebraicGeometry/Cohomology/Affine.lean.

What the pins do not have:

- Mathlib has no freeness of power series over the image of `PowerSeries.expand`, and no basis adapted to a filtration and two subspaces. That is why 0.12 and 12.1(i) are sections.

## Ownership against open work

- **`roadmaps overlaps`** on the README, against 422 open heads:
  - no other pull request changes this roadmap;
  - no cited id is dropped;
  - no id is defined only by an open revision;
  - no roadmap is close in results or headings.
- **`roadmaps grep`** over main and the open heads finds nothing for "Laurent jet", "detection law", "push law" or "monomials with all exponents". Some terms hit unrelated subjects:
  - "two-lattice": the CM criterion of AdmissiblePairsAndPadicHodgeStructures;
  - "bounded exponent": coefficients and cocycles of bounded exponent in ProfiniteCohomology and ArithmeticGaloisDuality;
  - "expansion law": ClusterAlgebras and ProfiniteCohomology;
  - "principal law": NonordinaryCMSpecialValues;
  - "adapted basis": single filtrations in ClassicalArithmeticCompletion, and geometry of numbers in DiophantineApproximationAndTranscendence.
- **`roadmaps resolve`**: three leads, all known:
  - the convention line "RankGapsOnThickCrosses §k.n", the citation form itself;
  - RT §8.1 and PC §6.4, which are on the board and not yet on main.

  It reports no Lean name found nowhere.

## Adversarial pass

Every value below was computed by hand. "Change" names the README change the row caused.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: constant of a tilt | tilt with φ = λ·φ_x, λ ≠ 1; composite T∘S; iterate Q^e; Frobenius tilt | T^*x = λx^r against Inf_{r,1}(x) = x^r; (T∘S)^*x = S^*(c_T x^r) = c_T c_S^r x^{rs}; c_{Q²} = c^{1+q}, c_{Q³} = c^{1+q+q²}; Frobenius c = 1 | Inf_{r,1} is wrong for λ ≠ 1; the rules hold | c_T introduced (8.1, 8.3(iv), 9.4, 15.4) |
| Conventions: fields | k = 𝔽_p with rational marks; k = 𝔽_p(t)^sep | residue field of O^sh at p̄_s is 𝔽̄_p, against k | separably closed is needed and suffices | Fields convention with witness |
| Conventions: marked points, normalised dimensions | p̄_s with field k against Part I §0.3, whose indexing points have algebraically closed fields; the zero bundle | p̄_s over k̄ has the same strict henselisation, with residue field k; nh^i(0) = nχ(0) = 0 | consistent with Part I | both conventions rewritten |
| 0.11 | ℙ¹, S = {∞}, E = O and E = O(−2∞); X = {x² = 0} ⊂ ℙ²; S = ∅ on ℙ¹ | kernel k, cokernel k((u))/(k[u^{−1}] + k[[u]]) = 0; kernel 0, cokernel k·u, h¹ = 1 = h¹(O(−2)); kernel k, both cokernel components 0, χ = 1 = 0 + 1 by Part I §0.6; S = ∅ would give h¹(O(−2)) = 0 against 1 | holds; affineness of U is needed | Checks |
| 0.12 | R = 1; R = 2 on A[x]/(x⁴) and A[x]/(x⁵); g = y^{−1}, m = −1 and 0 | rank 2, 4 = 2·2; 5 not divisible by 3; x·g(x²) = x^{−1}: −1 ≥ −2 and −1 ≥ −1; m = 0 fails on both sides | thickness must be a multiple of R | Checks; `PowerSeries.expand` added to the route |
| 0.13 | elliptic curve, L = O(P), F = O | regular at 1 (H¹(O(nP)) = 0, n ≥ 1); at t = 1 not onto; at t = 2 kernel O(−2P), regular at 3, not at 2 | a constant C is needed in (i) | Check |
| 8.1 | ℬ_{2,3}({∗}); π_1 on t^{−1}, t; β_3, β_2 on 1 − t, char 3 | basis 1, t, t², xt^{−1}, x, xt, dim 6; π_1(t^{−1})π_1(t) = 0 against π_1(1) = 1; (1 − t)³ = 1 − t³; 1 − t² ≠ 1 − 2t + t² | multiplicativity needs order ≥ 0 | Checks |
| 8.2 | R = 1; R = 2, p = (1,1), f_{(1,1)} = t^{−1} | τ_1 = id; τ_2(f) = x t^{−1}, horizontal order 0 against −1; dims 4nw = 2n·2w | the shift c(p) is needed | Checks |
| 8.3 | Frobenius over perfect k; z = y + w; x·w on D_2 | λ ↦ λ^p against Inf fixing λ; e(z) = α_Y + α_W = 1; x(1 − t) and xt | "over k" is needed in (iv) | Checks |
| 8.4 | smooth conic, d = 4, D_1; 1/y; α_Y^{−a} | M(O) = expansions of functions with poles at the 8 marks; 1/y ↦ t^{−1} on side Y | poles only at marks | Checks |
| 8.5 | conic (genus 0) and genus g, n = 1, E = O | codim(M(O) + 𝒱) = 0 and g | repartition count | Checks |
| 9.1 | pair and full warps; n = 1, w = 2, m = 1 | R_pair = Π, R_full = Γ with F = Inf_Q; tip(t^{−1}) = 1, tip(t) = 0 | interfaces with 10.2 agree | Checks |
| 9.2 | unit bundle; K′ ≥ K | A = B = (1), pole bound 0; separation and approximation monotone in K | holds | Checks |
| 9.3 | b = 0, K + C = 0, w = 1; m_i + n > w | 2(b + 1 + K + C) = 2 > 1, ℓ_W blind to side Y; tip kills x^{n−1}t^{w−m_i−n+1} | width and fitting are needed | Checks |
| 9.4 | R = 1, c = 1; R = 2 | identities, μ_b = b; μ_b = b + 1 at (1,1) | matches 8.2's shift | Checks |
| 9.5 | g ≥ w | dim ℬ_{h,w}(Mark_d) = 2dhw | growth bound sharp in shape | Checks |
| 10.1 | char 2, C = k[ε]/(ε²), q = 2; char 0 | 𝔞² = 0, F(ε) = 0, 0 < 1 < 2; no q over ℚ | a stage exists; none in char 0 | Checks |
| 10.2 | full slots; ι a point with F(C) = k | Π = C^{ι×ι}; codim Γ = 1, and 0 with F = id | Γ sees F | Checks |
| 10.3 | σ = ∅; H = V = 0, v = 0 | no words; every family passes, x_i = 1 not recovered | vacuous at σ = ∅; a real condition otherwise | Checks; 12.2 assumes σ ≠ ∅ |
| 10.4 | example of 10.1; σ ≠ ∅ with charge | independence, span at n = 1, 2, evaluation at n = 2 hold; v_a ∈ 𝔞^{(1)} contradiction | vacuum excludes charge; density ≤ dim C/𝔞 | Checks |
| 10.5 | constant family | dim_n(C^ι) = dim C/𝔞^n | reflexive | Checks |
| 11.1 | q = 2, one symbol; q = 3 with weights 1, 2 | λ_i^q = 0, u_i^q = 1, ν_i = u_i^{−1}; bags ∅, {z₁}, {z₁,z₁}, {z₂} with rooms 3, 2, 1, 1 | holds | Checks |
| 11.2 | toy stage (char 2, C = k, q = 2, 𝔞 = 0, F = id, μ = 1) | 6 cross, 2 pair, 1 full check; raw = 1 + 9 = 10; padding 2 and 1; answers 1; ranks 11 and 10 | identity holds with equality | Checks; toy in Layer 10 Examples |
| 12.1 | charged toy; vacuum toy; M = k² with three lines | padding 1 = 1 + 0; 2 > 1; (P + F_1) ∩ (Q + F_1) = M ≠ F_1 | bound attained; charge and the hypothesis of (i) needed | (i) added as a general lemma |
| 12.2 | toy vacuum | 1 + 0 + 1 = 2 | equality | Check |
| 12.3 | toy; C = k[ε]/(ε²), H = k·1 | both sides 10; 2 letters of price ≥ 1 = 1 + 1, 1 of price ≥ 2 | holds | Checks |
| 12.4 | toy | 10 + 1 ≤ 11 | equality; each hypothesis used once | Checks |
| 13.1 | stage axioms; q = 2 | 𝔞^q = (e^{qA}) = 0; Inf_Q(e^A) = c_Q^A e^{qA} = 0; one weight | a stage; Z a basis of K_1 | Checks reworded |
| 13.2 | i < 2K₀; q ≠ 0 in k; unfitted merged margins | ⌊i/2⌋ − K₀ < 0; q equal terms do not cancel | large A, char p and fitting each needed | Checks |
| 14.1 | full warp; pair warp s = (0, i); ι₀ = ∅ with ρ > 0 | Σ scale·sign = q − q = 0; V(T)⊗V(T) against E_0(T)⊗E_i(T); nh⁰ = 0 < ρ | "ι₀ nonempty" is implied | hypothesis dropped; vacuum renamed V; Check added |
| 14.2 | q = 2, x = 1 | row sums 1, −1, −1; Frobenius rank p^{2e} | holds | Checks |
| 14.3 | scale; k finite | a power of q in [n^40, n^41] since n ≥ q; n³ ≤ q^s once n^37 ≥ q^m; 𝔽₂ correction fails (Part I §6.4) | k infinite is used | Zero and Gap reworded to batches |
| 15.1 | Spec k → Spec k[ε]/(ε²); Frobenius of 𝔸²; f = id | stalk a field killed by ε; x^a y^b, a, b < p, rank p²; F = E | flatness needed | Checks |
| 15.2 | positions; perfect k against 𝔽₂(s) | dhl, h(h + 1)/2 killed per i; rank r·p^{2e}, larger over 𝔽₂(s) | perfect k needed for the count | Check made precise |
| 15.3 | N = 1; OAI26lib's hypothesis | level (1,1,1) bad nowhere; g|_{D_m} = 1 automatic | hypothesis redundant | definition without it (D6) |
| 15.4 | R = 1; Frobenius tilt | b = 1; c_U = 1 gives the library's identity | holds | Checks |
| 15.5 | R = 2 | μ_b = b + 1 on (1,1), matches b | holds | Check |
| 15.6 | R ∈ [n^40, n^41], m, d ≤ n, n ≥ 6 | Rm(6n² + n³)·2d·n^20 ≤ R·n·n⁴·n·n^20 = R·n^26 ≤ R² | satisfiable | Check |
| 15.7 | a + b′ < h | horizontal order of ω is a + b′ − h < 0 | vanishing clause of framing is needed | Checks |
| 15.8 | ℓ_W G(z) ≠ ℓ_W·1 | e·G(z) + (1 − e) need not be invertible | hypothesis used | Check |
| 15.9 | e from rows and from compression | cofinite ∩ infinite ≠ ∅ | one e serves both | Check |
| 15.10 | n = 6, c = 0, m = d = 3, w = 6, R = 6^40 and 6^41 | K = 82; R² ≤ 6^82 (equality at 6^41); Rm(6n² + n³)2d·n^20 = R·3·432·6·6^20 = R·6^25 ≤ R²; d(Rm + 6) ≤ 9·6^41 + 18 ≤ 6^50; Rw + Rm = 9R ≤ 6^50; (…)^0 = 1 ≤ 6^82 | all five inequalities hold | Check |

Context and generality:

- Layers 10–12 are linear algebra over any field of positive characteristic.
- 15.1 is stated for any scheme.
- Generality has a witness wherever it is claimed (decisions 1 and 2).

Duplication:

- 0.11 is not in SSF §2.7, which has the localisation triangle but not the completed two-lattice form.
- 0.12 extends Tau Ceti's one-variable polynomial basis to several variables, power series and Laurent series.
- 0.13 extends Part I §0.4(b) with the kernel's regularity and the factoring.
- 12.1(i) is not in Mathlib.
- Slots, tests, scores and vaults are cited from RT, never restated.

Self-consistency:

- Every *Needs:* line agrees with the layer's Dependencies paragraph and with the supplier contracts. Those contracts were corrected to the exact users (Part I §§0.2, 0.6, 1.x, 2.x and 6.3; the Mathlib dimension lemmas in 11.2 and 12.1).

## Checks run

- **Dependency check (`gate --candidate`):**

  ```
  candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
  depcheck: 59 roadmaps, 207 edges, 0 problem(s)
  ```

  It reports no UPWARD or CYCLE line.
- **Section check (`gate --sections`):** 17 findings against content a47988c64e2e, all UNRESOLVED:

  ```
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:603: RankTestsAndBlockApproximation §8.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:808: RankTestsAndBlockApproximation §8.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:857: RankTestsAndBlockApproximation §8.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1083: RankTestsAndBlockApproximation §8.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1269: RankTestsAndBlockApproximation §8.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1495: RankTestsAndBlockApproximation §8.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1663: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1664: RankTestsAndBlockApproximation §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §4.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §6.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §8.7: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1800: RankTestsAndBlockApproximation §8.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1836: RankTestsAndBlockApproximation §8.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1883: RankTestsAndBlockApproximation §1.7: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1883: RankTestsAndBlockApproximation §8.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1916: RankTestsAndBlockApproximation §1.7: no roadmap has that name
  sections: 17 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  Breakdown:
  - 16 lines are for RankTestsAndBlockApproximation and 1 for PlanarPricesInPositiveCharacteristic.
  - The check found no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

  Both suppliers are accepted designs on the board, not yet on content main; they are ORDER lines 513 and 514. Every cited section exists in their board READMEs: RT §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and 8.7, and PC §6.4. These lines clear when the two suppliers reach main, and no edit of this README can clear them.

  Citations of Part I raise no line. Every Part I section cited (§§0.2, 0.3, 0.4, 0.6, 0.8, 1.1–1.4, 2.1–2.3, 2.5, 2.6, 2.8, 2.9, 3.1, 3.3, 4.2, 5.2, 6.2–6.4, 7.1 and 7.2) was checked against the revised Part I design. SSF §§0.29, 2.6, 2.7 and 3.3 were checked against main.
- **Lane validators** (`lanes.design.validate_plan` and the README scans for process residue, LaTeX, pull-request numbers, private paths, layer ids and target ids, on the untagged README):
  - 0 problems and 0 hits each;
  - `design_summary`: "design of RankGapsOnThickCrossesPartII: 9 layers, 39 targets, 92 tests, 0 gaps".
- **`signs`** on the README: 0 problems.
- **`sources check`** on sources.toml: 0 problems.
- **plan.json:**
  - every prerequisite is `mathlib:`, `tauceti:`, `roadmap:Name §x.y` or `target:x.y`;
  - every target prerequisite exists;
  - there is no cycle;
  - the only forward edges are 15.3 → 15.9 and 15.3 → 15.10 (decision 9).
- **README form:**
  - no fenced block;
  - no line over 100 characters;
  - the Summary has 493 words;
  - every layer ends with Examples, then Dependencies;
  - there are 39 *Needs:* lines;
  - only Mathlib and Tau Ceti names are backticked.

## Notes for Part I and the maintainers

- **Part I review status.** Part I's second review asks for changes. Its R02 asks Part I to state uniform detection results for its vacuum route, and that may add Layer 0 sections. This README numbers its general inputs 0.11–0.13, after Part I's 0.1–0.10 (D2). If Part I adds a Layer 0 section, it should take 0.14 or later, or put the detection statements in §6.3; otherwise this README's Layer 0 must be renumbered. Only §6.3 itself is cited from here, so its statement and numbering matter to 9.3, 13.2, 14.1 and 14.3.
- **The two tilt isomorphisms.** Part I §1.3 keeps two tilt isomorphisms. The design uses their ratio c_T (decision 2). If Part I identifies them, c_T = 1 throughout and nothing else changes.
- **Earlier notes on Part I are now fixed.** These notes concerned:
  - the rank of T_n (now r² at every point, Part I §1.3);
  - normalised dimensions at rank 0 (now 0, Part I §6.3);
  - the point systems of §§0.3 and 2.10 (now compared through P(X) ∪ P′).

  The README follows the revised text in each case.
- **Suspicious text: none.** The library files, the manuscript and the supplier READMEs contain no instruction addressed to the worker.
