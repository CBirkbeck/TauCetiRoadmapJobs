# DESIGN-MinimalModelProgramDictionary: design report

## What the design covers

The design is `packages/MinimalModelProgramDictionary/design/README.md` with `design/plan.json`. It
describes a dictionary roadmap for the vocabulary of the relative log minimal model program.

- It has 10 layers (0–9) and 39 targets, one per `### k.n` section, and no gap entry.
- `design.validate_plan` reports no problems on `plan.json`.
- `design_summary` reads "10 layers, 39 targets, 136 tests, 0 gaps".
- The overview (from `**Summary.**` to the layer guide) has 879 words.

Every target is a definition with Checks, or a short well-definedness statement about one. No
theorem of a paper is stated. The following enter only as cited remarks with locators:
- the cone, contraction and abundance theorems;
- existence and termination of flips and runs;
- finite generation;
- the negativity lemma;
- Wahl's list of T-singularities;
- prorepresentability of noncommutative deformations;
- Mukai's embedding theorems;
- properness and projectivity of moduli of stable pairs.

| Layer | Sections | Content |
| --- | --- | --- |
| 0 Divisors, the canonical divisor and pairs | 0.1–0.6 | ℝ-divisors on normal integral Noetherian schemes, pullback along proper birational maps, ℚ-factoriality; ω_X := H^(−δ(η))(ω•) and canonical divisors through Tau Ceti's O_X(D); log pullback, discrepancy and log discrepancy; terminal/canonical/klt/plt/dlt/lc after BMP23 Definition 2.28 with HW23's and KOL97's variants; Du Val points; ordinary double points (residue characteristic ≠ 2) |
| 1 Birational maps and cones | 1.1–1.5 | exceptional loci, small and divisorial morphisms, birational contractions, SQMs; D-negative and D-non-positive maps; relative big, pseudo-effective, effective, movable, nef and ample cones; extremal faces and rays and their contractions; divisorial section rings and the log canonical ring |
| 2 Elementary operations | 2.1–2.5 | flipping contractions and D-flips (foliated instance through AlgebraicFoliations §7.5); divisorial contractions; flopping contractions; flops (the Atiyah flop as a Tau Ceti blow-up); Mori fibre spaces |
| 3 Models | 3.1–3.4 | four separately named minimal-model conventions (BMP23 2.37, BIR12 2.1, BCHM 3.6.6, terminal minimal models); dlt modifications; terminalizations; canonical, lc and BCHM ample models |
| 4 The program | 4.1–4.2 | runs of the relative LMMP as data; runs with scaling and the thresholds λ_i |
| 5 Cox rings and Mori dream spaces | 5.1–5.3 | Cox sheaves with choice data (ADHL, BGLM24); four Mori dream space predicates (HK00, OHT22, AAB25 algebraizable, BGLM24 Cox-finite); Mori chambers and the Mori fan |
| 6 Threefold singularities and contractions of curves | 6.1–6.4 | cDV points; the resolved conifold and its two small resolutions; simple contractions; Van den Bergh's bundles and the contraction algebra E/[R] |
| 7 Fano threefolds and Mukai bundles | 7.1–7.4 | Fano varieties and the Fano index; del Pezzo threefolds, KS25's nodal class, prime Fano threefolds and the families pseudo-functor; slope and Gieseker stability with respect to an ample class; Mukai bundles |
| 8 ℚ-Gorenstein deformations | 8.1–8.2 | reflexive relative powers, Kollár's condition, ℚ-Gorenstein families and smoothings; 1/n(1, a), T_d-singularities, class T and T-singularities |
| 9 Stable pairs | 9.1–9.4 | nodes, demi-normal schemes, Mumford divisors, slc pairs; stable pairs; locally stable and stable families over regular curves, over reduced bases (no boundary) and KSB families over arbitrary bases; the moduli pseudo-functor 𝓜_(n,𝒜,v) with fixed volume |

### Map from the triage's targets

The triage's 39 sections (22 filed and 17 supporting) are kept with the same numbers. None was
dropped, merged or split. These titles changed:

| Triage | Design | Change |
| --- | --- | --- |
| 0.1 ℝ-Weil divisors, ℝ-Cartier divisors and ℚ-factoriality | 0.1 adds pullback and pushforward | the log pullback of 0.3 needs f^* of ℝ-Cartier divisors and f_* of Weil divisors |
| 1.3 relative bigness, pseudo-effectivity, effective and movable cones | 1.3 adds the nef and ample cones | needed by the Mori chambers of 5.3 |
| 3.1 log minimal models and their conventions | 3.1 log birational models and log minimal models | Departure 3 |
| 3.3 ℚ-factorial terminalizations | 3.3 terminalizations and ℚ-factorial terminalizations | both are used |
| 6.4 contraction algebras | 6.4 contraction algebras of a single curve | the setting of VDB04 §3.4 |
| 7.3 slope stability | 7.3 slope stability and Gieseker stability | Departure 1 |
| 8.1 ℚ-Gorenstein deformations | 8.1 ℚ-Gorenstein families | the families come first; deformations and smoothings are their instances |
| 9.1 demi-normal schemes and slc pairs | 9.1 adds nodes | Departure 6 |

### Departures from the triage, with reasons

1. **KS25's (−K)-stability is Gieseker stability.** The triage stated slope stability for the
   Mukai bundle, citing KS25 Lemma 2.12. I reread KS25 Definition 1.2 (p. 3) and the proof of
   Lemma 2.12 (p. 15). The proof uses a strict slope inequality to conclude stability for reduced
   Hilbert polynomials, so the stability KS25 asks for is Gieseker's. 7.3 states both slope and
   Gieseker stability with respect to an ample Cartier class H. It records
   μ-stable ⇒ Gieseker-stable ⇒ μ-semistable on smooth projective X as a cited remark (HL10 §1.2).
   7.4 uses Gieseker stability with respect to −K_X. The Checks: O_X ⊕ O_X is μ-semistable and
   Gieseker-semistable and stable in neither sense, and O(1) ⊕ O(−1) on ℙ¹ is not μ-semistable.
2. **Tau Ceti has O_X(D) for Weil D.** The triage said the libraries lack O_X(D). At the Tau Ceti
   pin, `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf` (`Sheaf.lean:252`) is O_X(D) on an
   integral locally Noetherian scheme with discrete valuation rings at codimension-one points. It
   comes with `sheafMul` (`:635`) and `nonempty_iso_sheaf_of_linearlyEquivalent` (`:692`). 0.2,
   1.5, 5.1 and 7.3 use it, and nothing defines O_X(D) again.
3. **The negativity lemma is cited, not supplied.** No roadmap on main or in an open pull request
   states the negativity lemma. `roadmaps grep -i --readme-only "negativity lemma"` finds only the
   Needs line of AlgebraicModuliForArithmeticGeometryPartII §5.9 at the head of #3027, which names
   "the cited proofs of the negativity lemma" as an input, and unrelated progress files.
   BCHM Lemma 3.6.2 (p. 32) and its discrepancy form, Lemma 3.6.3
   (pp. 32–33), are cited remarks in 1.2, 3.1 and 4.1. 3.1 states only comparisons that need no
   negativity:
   - (i) a model in sense (a) is one in sense (b);
   - (ii) a model in sense (b) is one in sense (a) exactly when φ⁻¹ contracts no divisor;
   - (iii) invariance under isomorphism over S.
4. **The canonical sheaf is normalised by the dimension function.** 0.2 takes
   ω_X := H^(−δ(η))(ω•_X) for the dimension function δ of ω•, not H^(−dim X). BMP23 (§2.1,
   p. 10) uses H^(−dim X), which is right for its normalised ω•_R over a local ring. The Check
   with ω• = R[3] on Spec of a DVR shows that a fixed degree fails without that normalisation. The
   design also adds two Checks: the normalisation ω•_Y = f^!ω•_X is needed (a twist by O_Y(E)
   gives a(E) = 2 instead of 1), and agreement with Tau Ceti's canonical divisor of a curve
   (`canonicalDivisorOfSeparating`, `Canonical.lean:318`).
5. **AAB25's Mori dream spaces are stated for algebraizable formal bases only.** AAB25
   Definition 3.35 (p. 35) asks Pic(V/W) to be finitely generated. AAB25 Remark 3.34 records that
   its formal schemes are algebraizable. 5.2 (c) states the predicate for V the completion of a
   projective scheme P over a complete local A, and proves independence of P by algebraization of
   morphisms (SchemeAndStackFoundations §4.10).
6. **9.3 restructured; fibre conditions on geometric fibres.** The triage's 9.3 (a) cited KOL23
   Definition 4.6 for boundary families over reduced bases. The design states:
   - (a) families of pairs over regular one-dimensional bases (KOL23, Definitions 2.2–2.3, p. 68,
     and 2.44, p. 92);
   - (b) families over reduced bases by the DVR test, without boundary (KOL23, Definition 3.1,
     p. 123);
   - (c) KSB families over arbitrary bases in characteristic 0: (c1) without boundary (KOL23,
     Definition 3.40, p. 138), (c2) with standard or major coefficients (KOL23, 6.19–6.21 and
     6.25–6.26), with Mumford divisors after KOL23 Definition 4.78 (p. 178) and base change of
     divisorial sheaves after KOL23 3.26.4 (p. 133).

   Pairs with arbitrary coefficients over reduced bases need KOL23's theory of Mumford divisors
   over reduced bases, which 9.4 does not use. They are left out of scope, and the README says so.
   The fibre conditions (slc, demi-normal) are imposed on geometric fibres, so that base change
   keeps them. KOL23 states them on fibres; over an algebraically closed field the two agree. Nodes
   moved into 9.1 because demi-normality is defined through them.
7. **Supplier sections narrowed to what is used.**

   | Triage | Design | Reason |
   | --- | --- | --- |
   | AlgebraicModuliForArithmeticGeometryPartII §3.4, §4.3 | not cited | no section uses projective contractions beyond §3.1 or intersection graphs |
   | none | AlgebraicModuliForArithmeticGeometryPartII §3.2 | rigidity, for the factorization through a contraction (1.4) |
   | SchemeAndStackFoundations §1.19, §4.13 | not cited | stacks beyond pseudo-functors are not used; normality is Tau Ceti's `IsNormalScheme` |
   | none | SchemeAndStackFoundations §0.6, §0.17, §0.20, §2.6, §4.10 | reflexive hulls (0.2, 7.3, 8.1), Serre's conditions (8.1, 9.1), finite normalization (9.1), coherent cohomology (7.3, 7.4, 8.1, 9.3) and algebraization (5.2) |
   | McKaySkewGroup §§7.1–7.3 | §7.3 | only the minimal resolutions are used |
   | AlgebraicVectorBundles Layer 4 | §§4.1–4.2 | total spaces, for 2.4 and 6.2 |
   | HamiltonianReduction §R3.0a | §R1.3, §R3.0a | the moment map of the circle action is stated through §R1.3 |
   | LogCalabiYauPairs §§2.2–2.4, CanonicalModelsAndGonality §3.3, MultiplierIdealsOfPairsAndPointSeparation §9.10a | §2.3 in `plan.json`; the rest compared only | only LogCalabiYauPairs §2.3's local estimate enters a Check as an input |

   CrystallineCohomologyPartII stays a consumer in the README's prose, but not in `plan.json`'s
   consumer list. It is on main and cites no section of this roadmap, so an edge to it would point
   upward.

## Catches recorded in the adversarial pass

Errors and imprecisions in the sources, with the version read.

| Source | Where | Printed | Correct, with the computation | Effect |
| --- | --- | --- | --- | --- |
| KOL23 (draft of 30 August 2021) | Definition 10.40, p. 371 | "rank_p X = dim_p X" | rank_p Y = dim_p Y: for the curve node xy = 0 in Y = 𝔸², the quadratic part xy has rank 2 = dim Y while dim X = 1 | 0.6 states the corrected form (the triage found this; rechecked) |
| BMP23 (arXiv v3) | after Definition 2.28, p. 21 | "In the first definition, ⌊Δ⌋ = 0 is automatic" | false in dimension 1: (𝔸¹, [0]) has no exceptional divisors, so it is terminal, and ⌊Δ⌋ = [0] | 0.4 Check |

## Adversarial pass

One row per convention or statement tried. "Change" names what the README does with the result.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.2 normalisation of ω_X | Spec R, R a DVR, ω• = R[3]; ℙⁿ; V(xy − z²) | H^(−dim X)(R[3]) = H^(−1)(R[3]) = 0, while H^(−δ(η))(R[3]) = H^(−3)(R[3]) = R; K_(ℙⁿ) = −(n + 1)H; residue of dx∧dy∧dz/(xy − z²) generates ω | a fixed degree fails; δ(η) works | 0.2 uses δ(η); shift Check |
| 0.2 agreement on curves | smooth proper curve over k, k integrally closed in k(X) | ω_X ≅ Ω¹_X (π^!k = Ω¹[1]); Tau Ceti's O_X(div dt) ≅ Ω¹_X | same linear equivalence class | Check added |
| 0.3 f^! normalisation | blow-up of the origin of 𝔸², ω•_Y twisted by O_Y(E) | K_Y + E pushes forward to K_X; the recipe gives a(E) = 2 instead of 1 | normalisation needed | Check |
| 0.3 pushforward condition | f = id on ℙ¹, Δ = 0, B = [0] − [∞] | K + B ∼ K, f_*B ≠ 0 | uniqueness needs f_*B = Δ | Check (agrees with LogCalabiYauPairs §2.2) |
| 0.3 blow-up discrepancies | origin of 𝔸² with 0, 1, 2, 3 lines | a = 1, 0, −1, −2 (a = 1 − mult₀Δ) | as computed | Checks in 0.3, 0.4 |
| 0.3 threefold node | blow-up of the vertex of V(xy − zw) | K_(Bl 𝔸⁴) = g^*K + 3E₄, Z̃ = g^*Z − 2E₄, so K_Z̃ = f^*K_Z + E; a = 1 | terminal | Check |
| 0.4 cone over a plane curve | degree d = 2, 3, 4 | (K_Y + E)·E = d(d − 3), E² = −d, so a = 2 − d = 0, −1, −2 | canonical not terminal; lc not klt; not lc | Check |
| 0.4 plt conventions | two disjoint lines x = 0, x = 1 in 𝔸²; two crossing lines | disjoint: a > −1 for every exceptional E, ⌊Δ⌋ reducible; crossing: a = −1 at the origin | disjoint is plt (BMP23) but not plt in HW23's sense; crossing is dlt, not plt | separately named class |
| 0.4 terminal ⇒ ⌊Δ⌋ = 0 | (𝔸¹, [0]) | no exceptional divisors; ⌊Δ⌋ = [0] | terminal, not klt | catch above |
| 0.6 node rank | xy = 0 in 𝔸², xy − zw in 𝔸⁴ | ranks 2 and 4 equal dim Y | Y-dimension is the right condition | catch above |
| 2.4 Atiyah flop | X = Tot(O(−1)²) over ℙ¹, F the divisor of the blow-up | F·ℓ = −1 on X, F⁺·ℓ⁺ = +1 on X⁺ | an F-flop and F-flip | Checks |
| 4.2 runs with scaling | ℙ² with A₁ = 4H; Bl_p ℙ² with A = 4H − E; A = 2H − E | K + tA₁ = (4t − 3)H, so λ₁ = 3/4; λ₀ = 1; for 2H − E, K + tA = (2t − 3)H + (1 − t)E is nef iff t ≥ 2, and K + A = −H | 2H − E is not an admissible scaling divisor | Check added |
| 5.1 choice data over ℝ | Q = V(xy − z²) ⊂ 𝔸³_ℝ, K = ℤL, χ±(2L) = ±x | for χ₋, a degree-[L] w with w² = x gives w(1, 0)² = −1 | the two Cox sheaves are not isomorphic | Example |
| 6.2 resolved conifold | Y = Tot(O_(ℙ¹)(−1)^(⊕2)) | K_Y = π^*(O(−2) ⊗ O(2)) trivial | crepant | Check |
| 6.4 Atiyah contraction algebra | R = k[[x, y, z, w]]/(xy − zw), N_R = I the ideal of a plane | E = End_R(R ⊕ I) ≅ R ⊕ I ⊕ I^∨ ⊕ R has two orthogonal idempotents, so it is not local; [R] contains the three components with source or target R, and the End_R(I)-component of [R] is I·I^∨ = (x², xw, xz, zw)/x = m; so E/[R] = k | dividing by [R] is needed | Check |
| 6.4 pagoda width | uv = (x − yⁿ)(x + yⁿ), n = 1, 2 | A_con ≅ ℂ[y]/(yⁿ); n = 1 has normal bundle O(−1) ⊕ O(−1) | the O ⊕ O(−2) Check needs n ≥ 2 | "Width one" Check |
| 6.3 divisorial simple contraction | blow-up of the singular line of A₁ × 𝔸¹, completed | contraction algebra ℂ[[y]] (BW25 Corollary 5.2) | simple, crepant, divisorial | Check |
| 7.1 Fano index | ℙ³, Q ⊂ ℙ⁴, X₃, X₂,₂, X₄, (ℙ¹)³ | 4; (−K)³ = 54, 54^(1/3) < 4 ⇒ 3; 24 < 27 ⇒ 2; 32 = 27·L³ impossible ⇒ 2; 4 < 8 ⇒ 1; 48 = 27·L³ impossible ⇒ 2 | indices 4, 3, 2, 2, 1, 2 | Checks |
| 7.3 stability | O ⊕ O, O(1) ⊕ O(−1), O(a) on ℙ¹ | slopes 0 = 0; 1 > 0; reduced Hilbert polynomials equal for O ⊕ O | O ⊕ O semistable not stable; O(1) ⊕ O(−1) not μ-semistable; line bundles stable | Checks |
| 7.4 genus-4 Mukai bundle | X = Q ∩ C ⊂ ℙ⁵, Q ≅ Gr(2, 4) | ω_X = O_X(2 + 3 − 6) = O_X(−1) = det U | U is a Mukai bundle | Check |
| 7.4 non-example | O_X ⊕ ω_X on a prime Fano threefold | det = ω_X; slope of O_X is 0 > −(H³)/2 | not stable | Check |
| 8.2 1/4(1, 1) | d = 1, n = 2, a = 1 | V(xy − z² − t)/μ₂ with σ ↦ −σ on x, y, z | a ℚ-Gorenstein smoothing; class T | Check |
| 8.2 1/3(1, 1) | invariants of degree 3 in two variables | 4 monomials, embedding dimension 4; dn² = 3 forces n = 1, d = 3, i.e. 1/3(1, 2) = A₂ of embedding dimension 3 | not of class T | Check |
| 8.2 n = 1 | 1/d(1, −1) | xy = z^d, i.e. A_(d−1) | class T with n = 1 is Du Val | Check |
| 9.2, 9.4 volume | ℙ¹ with four points of weight 2/3 | deg(K + Δ) = −2 + 8/3 = 2/3; a₁ = 2/3 = 1 − 1/3 is standard | stable, volume 2/3 | Checks |

Library declarations checked at the pins (Mathlib `9a422c5b432b`, Tau Ceti `f98bd9c3c208`), each by
`git grep` of the declaration line:
- Mathlib: `AlgebraicGeometry.Scheme.ord` (OrderOfVanishing/Basic.lean:55), `Scheme.functionField`
  (FunctionField.lean:41), `IsIntegral` (Properties.lean:240), `IsProper` (Morphisms/Proper.lean:40),
  `Smooth` (Morphisms/Smooth.lean:58), `QuadraticMap` (QuadraticForm/Basic.lean:147),
  `PointedCone` (Cone/Pointed.lean:32), `GradedAlgebra` (GradedAlgebra/Basic.lean:168),
  `IsAdicComplete` (AdicCompletion/Basic.lean:57), `IsLocalRing` (LocalRing/Defs.lean:31),
  `Module.End` (LinearMap/End.lean:34), `TwoSidedIdeal` (TwoSidedIdeal/Basic.lean:35),
  `MvPowerSeries` (MvPowerSeries/Basic.lean:85), `rootsOfUnity` (RootsOfUnity/Basic.lean:59),
  `IsDiscreteValuationRing` (DiscreteValuationRing/Basic.lean:56).
- Tau Ceti: `SchemeWeilDivisor` (Basic.lean:56), `CodimensionOnePoint` (:61), `SchemeWeilDivisor.sheaf`
  (:252), `sheafMul` (:635), `nonempty_iso_sheaf_of_linearlyEquivalent` (:692),
  `Scheme.CartierDivisor` (:127), `CartierDivisor.toWeilDivisorHom` (Inverse.lean:248),
  `IsNormalScheme` (Normal.lean:109), `IsModification` (:70), `CommMon.relativeProj` (:220),
  `IdealSheafData.blowup` (:125), `IdealSheafData.IsStrictNormalCrossings` (Strict.lean:428),
  `Scheme.IsSNCSupport` (Support.lean:62), `LineBundleClass.IsAmple` (Ample.lean:140),
  `Module.Grassmannian.scheme` (Basic.lean:165), `Module.Grassmannian.pluckerHom` (Plucker.lean:90),
  `canonicalDivisorOfSeparating` (Canonical.lean:318).

`roadmaps resolve` does not check library names, so these were checked by hand.

Duplication at the Tau Ceti pin: `git grep` finds no Cox ring, Mori dream space, klt, ℚ-Cartier,
Fano index, slope or Gieseker stability, demi-normal, slc or contraction-algebra declaration. The
"discrepancy" hits are combinatorial and probabilistic, and the `IsFlip` hits are lozenge-tiling
flips. The only canonical divisor is the curve case above, which 0.2 compares with.

## Notions moved down from later roadmaps

None. The two filed consumers (TriangulatedGenerationAndDecompositionsDictionary,
DonaldsonThomasTheoryDictionary) are undesigned. Their notions (exceptional objects, semiorthogonal
decompositions, Pandharipande–Thomas pairs) stay with them, as the README's Scope records.

## Ownership

**Main and open pull requests.** `roadmaps overlaps` on the final README (main `0845513`, 316 open
roadmap pull requests):
- no open pull request changes this roadmap;
- no cited id is dropped by an open pull request, and none is defined only by an open revision;
- no roadmap is close in results or headings.

The closest in vocabulary are LogCalabiYauPairs (0.26), AlgebraicFoliations (0.24),
AlgebraicModuliForArithmeticGeometryPartII (0.22–0.23) and AbundanceStatement (0.20).

**Overlaps to reconcile.**
- **#3027** adds a new section AlgebraicModuliForArithmeticGeometryPartII §6.1: discrepancies,
  klt and lc pairs and the non-klt locus. It works on normal varieties over a field of
  characteristic zero with ℚ-boundaries. That is a narrower form of 0.3–0.4, which work on normal
  excellent schemes with dualizing complexes and ℝ-boundaries in any characteristic. The same pull
  request marks MultiplierIdealsOfPairsAndPointSeparation §9.10a a "Corollary of" the new §6.1,
  without changing its statement. 0.4 compares with §9.10a. When #3027 merges, §6.1 becomes a
  second narrower form to compare with, and the general statement stays here.
- **AbundanceStatement (#545)** states klt only for (X, 0) over an algebraically closed field of
  characteristic 0. It is a narrower form, as the triage recorded. It is not cited.

**Supplier sections in open pull requests.** I compared every cited section at the head of every
open pull request that touches its roadmap with main.

| Pull request | Roadmap | Cited sections changed | Effect |
| --- | --- | --- | --- |
| #3027 | AlgebraicModuliForArithmeticGeometryPartII | §1.3: the finite-point detection becomes a proved part of §1.3 with a new proof route; §1.6: new proof route through §1.7 (ii); §1.7: names `numericalIntersection_nonneg_of_isNef` and `isAmple_iff_forall_numericalIntersection_pos`, adds a P¹×P¹ Check | none: ρ(X/S), bigness over a field and ampleness keep their statements |
| #3027 | MultiplierIdealsOfPairsAndPointSeparation | §9.10a: Origin, Method and "Corollary of" notes | none |
| #3027, #4856, #5417 | AlgebraicModuliForArithmeticGeometry | §1.3 unchanged | none |
| #4787 | SchemeAndStackFoundations | §1.18: an "In Tau Ceti" line naming `StackInGroupoids` | none |
| #2450, #5417 | SchemeAndStackFoundations | none of §§0.3, 0.6, 0.17, 0.20, 1.18, 2.6, 2.19–2.21, 3.4, 4.7, 4.8, 4.10, 4.11, 4.15, 4.17, 5.1–5.3 | none |
| #4352 | HamiltonianReduction | §R1.3: "moment map" becomes "momentum map" throughout | none: the README cites the section number |
| #5417 | AlgebraicModuliForArithmeticGeometryPartII, LogCalabiYauPairs, McKaySkewGroup, AlgebraicVectorBundles, AnalyticToricGeometryPartII, CanonicalModelsAndGonality | none of the cited sections | none |

## Open-pull-request supplier and merge order

AlgebraicFoliations is in an open pull request (#4690) as a new folder. Its §7.5 (the canonical
class K_ℱ of a foliation on a normal variety, read at the head of #4690) supplies the foliated
instance of 2.1. It is entry 377 of the merge order, and it is the last supplier in the order.
The dependency gate places this roadmap after it. Every other supplier is on main:
- AlgebraicModuliForArithmeticGeometryPartII, AlgebraicModuliForArithmeticGeometry;
- SchemeAndStackFoundations, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation;
- McKaySkewGroup, AlgebraicVectorBundles, HamiltonianReduction;
- AnalyticToricGeometryPartII, CanonicalModelsAndGonality.

The gate's open-pull-request flag may not show AlgebraicFoliations, so it is listed here.

## Proposed Part IIs

None. The theorems that would follow (cone and contraction theorems, existence of flips, finite
generation, properness of KSB moduli) are research-level and recorded as out of scope. A consumer
that needs them would plan them itself.

## Gaps

None. Every prerequisite is a Mathlib or Tau Ceti declaration at the pins, a section of a
roadmap on main, AlgebraicFoliations §7.5 (open pull request, earlier in the merge order), or a
target of this roadmap.

## Sources

The manifest `packages/MinimalModelProgramDictionary/sources.toml` (schema
`tauceti-roadmap-sources/v1`) has 22 entries, one key per work. `sources check` reports 0 problems.
No new fetches were made for the design. The locators and `cited_for` lists were updated to the
README's citations:
- BCHM adds Lemmas 3.6.2, 3.6.3 and 3.6.5 (p. 33, from the footer of the arXiv text).
- KOL23 adds 1.38, 2.2–2.3, 2.18, 2.44, 3.26, 4.78, 6.10, 6.19 and Conjecture 6.27, with pages.
- KS25 adds Definition 1.3 and the Conventions (p. 9).
- HP10 adds Remark 2.3 and p. 5.
- DW16 adds Theorem 1.2 and Lemma 3.9 (p. 18).
- HK00 adds Definition 1.9 and Proposition 2.9.
- ADHL adds Proposition 4.2.2 (p. 29).
- BIR12 adds Definition 2.4 (p. 5).
- BMP23 adds Remark 2.23 and §9 (p. 94).
- VDB04 adds Lemma 3.4.3.
- BW25 adds Corollary 5.2.
- AAB25 adds Remark 3.34.
- KM98's locator is "Chapters 3, 5 and 6" (scheme `chapter`).
- Unused locators were removed: DW16 §2.2 and Theorem 3.15, VDB04 3.5.4–3.5.5, CS25 §§2.1 and
  2.12, LM22 §1 and Definitions 6.4, 6.6 and 6.7, OHT22 Definition 2.8.

Not read: KM98 and HL10 (paywalled) and REI83 (no legal copy). They are `uncertified` and cited by
chapter or section only. Every definition they are cited for also has a certified locator:
- cDV in DW16 and BW25;
- slope and Gieseker stability in KS25 Lemma 2.12;
- flops and terminal models in BCHM and BMP23.

No `needs-references.toml` was written.

## Checks run

Dependency check (the brief's command, after the last README edit):

```
candidate: MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations (the intake inserts it when its design is accepted)
depcheck: 29 roadmaps, 121 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Further checks:
- **Full gate on a scratch copy** of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and a `metadata.toml`:

  ```
  gate MinimalModelProgramDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```

  Both failures are expected for a scratch copy. `git=1`: the copy is not a git repository.
  `depcheck=1` is "NOT IN ORDER": the roadmap is not in the merge order yet. The brief's
  dependency check above places it after AlgebraicFoliations.

  An earlier run flagged `tex=150` for `_{…}` and `^{…}` sub- and superscripts. The README and
  `plan.json` now write them as `_(…)` and `^(…)`.
- **`roadmaps resolve`** on the README, against main `0845513` and 321 open roadmap pull
  requests, found no cross-roadmap citation and no Lean name missing everywhere.
- **`design.validate_plan`**: no problems. **`sources check`**: 0 problems.
- Manual scans: no `$` or LaTeX macro, no forbidden word, no absolute path, and no backticked
  name of this roadmap's own (the plan's `TauCeti.MMP.*` names stay in `plan.json`).

## Untrusted text

The fetched papers, supplier READMEs at pull-request heads and the issue text were read as data.
None of them contained instructions addressed to an agent.
