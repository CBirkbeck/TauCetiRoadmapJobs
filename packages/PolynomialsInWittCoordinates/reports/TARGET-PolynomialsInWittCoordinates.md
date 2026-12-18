# TARGET-PolynomialsInWittCoordinates: triage report

**Verdict: `design`**, name PolynomialsInWittCoordinates (kept), Base none, Owner none. The brief is `packages/PolynomialsInWittCoordinates/target.md`. The manifest is `packages/PolynomialsInWittCoordinates/sources.toml`, one key, AAC26. No `needs-references.toml` was written: every cited text was read legally.

## What was read

- The full filed text of board issue #37130, five sections in two layers. The brief truncates it, so it was read from the issue.
- The full texts of the open targets that cite it:
  - #37131, PolynomialsInWittCoordinatesPartII;
  - #37238–#37240, RankDimensionComparisonAndPrimeVanishing and its Parts II and III;
  - #37249, EffectiveAbcInequalities;
  - #37351 and #37352, PrimeVanishingOverNumberFields and its Part II;
  - #37355 and #37356, EffectiveRothRidoutAndSubspaceTheorems and its Part II;
  - #37422 and #37423, EffectiveMordellAndSiegelForPlaneCurves and its Part II.
- For comparison: #37138, #37139, #37161 and #37162, the filtered binary forms and prime-power filtration targets.
- The merge order, the board packages and the open-pull-request index.
- The pinned Mathlib and Tau Ceti.
- The 29 source files named by the filed text (Sources below).

## Consolidation (step 0)

Every open target that mentions this roadmap cites it by filed section number. None plans any of its objects again:

| Target | Filed sections it cites |
|---|---|
| #37131 PolynomialsInWittCoordinatesPartII | §§1–2, §1(a), §2(a), (b), (e), twists and J_c |
| #37238 RankDimensionComparisonAndPrimeVanishing | §§1, 4, 5; §1(g); group-like families, lifts and duality data |
| #37239 RankDimensionComparisonAndPrimeVanishingPartII | §§1, 4, 5; §4(e) |
| #37240 RankDimensionComparisonAndPrimeVanishingPartIII | §§1–2, 4(e), 5 |
| #37249 EffectiveAbcInequalities | §§1(a)–(d), 1(f), 1(g), 2(e) |
| #37351, #37352 PrimeVanishingOverNumberFields and Part II | §§1–2, §1(g), §2(e) |
| #37355 EffectiveRothRidoutAndSubspaceTheorems | §§1–2, 1(d), 2(e) |
| #37356 (its Part II) | only PolynomialsInWittCoordinatesPartII |
| #37422 EffectiveMordellAndSiegelForPlaneCurves | §§1–2, depth 2, Φ |

They are consumers. PolynomialsInWittCoordinatesPartII is a separately filed continuation of this target, not an overlap.

The two open board designs are unrelated: ArakelovDegreesOnArithmeticGaussianGeometries and EntireCurvesAndGeneralType. The remaining open targets are in other areas: elliptic Galois images, theta heights, Fermat surfaces, rational distances, binary polynomials, uniform bounds and others. None names Witt-coordinate rings.

So there is no merge.

## Ownership search (step 1)

Searches with `roadmaps grep` (main, plus the 411 open roadmap pull requests at their heads, with `--limit 100000`):

| Pattern | Result |
|---|---|
| `R\(dep\)`, `digit degree`, `translation by Witt` | no match anywhere |
| `exponential sequence` | about 60 hits on main, all the analytic exact sequence 0 → ℤ → 𝒪 → 𝒪^× (SteinFunctionAlgebras, K3Surfaces, …); a name clash only (G7) |
| `Witt lift` | about 30 hits: lifts of rings and varieties over W(k) (CrystallineCohomology, IgusaVarieties, …); a name clash only |
| `Frobenius image` | about 30 hits with unrelated meanings; a name clash only |
| `ideal of derivatives` | one hit, RelativisticQuantumFieldTheory (a field algebra); unrelated |
| `Witt addition` | FiniteFlatGroupsAndIntegralPadicHodgeTheory, EnhancedDerivedSheaves, RelativeFarguesFontainePartII |
| `truncated Witt` | about 16 roadmaps, among them FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.4 (the Witt group schemes W_n^m over a perfect field, for Dieudonné theory) |
| `Witt coordinate` | about 25 roadmaps: perfectoid, prismatic and crystalline theory, and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.4 (logarithmic Witt coordinates on a PD kernel); none has polynomial rings in the coordinates with weights, or translation operators |
| `artin.hasse` | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 (integrality of E_p and of its inverse; on main); its uses in RD.1.64, PeriodsAndSpecialValues and two Lubin–Tate roadmaps; none has the homomorphism on Witt vectors or residue sequences |
| `hyperalgebra`, `distribution algebra` | ReductiveGroups §9C (distributions of the split reductive groups over ℤ of 9B), QuantumGroupsAtRootsOfUnity, locally analytic distributions; none for Witt groups |
| `Hasse derivative` | DiophantineApproximationAndTranscendence §1.2 (depth 1 of D_I) and its users |
| `group.like` | Hopf-algebraic uses (ReductiveGroups, QuantumGroups, Tannakian roadmaps); none on Witt-coordinate rings |
| `Cartier dua… of W` | InertAnticyclotomicCMMainConjecture only, unrelated |

Further checks:

- `roadmaps overlaps PolynomialsInWittCoordinates` reports no roadmap of that name on main or in an open pull request.
- The board package names hold no Witt-coordinate package. QWittVectors is on main and owns big Witt vectors and q-Witt rings, not this material. Its §1.10, the prime-to-p decomposition, is cited as an optional route (G3).
- The merge order (510 names) has no entry for this name.

**The libraries carry the following (the basis of G1, G3 and G8).**

Pinned Tau Ceti:

- TauCeti/Algebra/AlgebraicGroup/WittGroup/Basic.lean: `TauCeti.WittGroup.comul` and `coordinateHopfAlgebra`. This is the coordinate Hopf algebra of W_n with X_i ↦ S_i(X ⊗ 1, 1 ⊗ X), over every commutative ring; its docstring says no hypothesis on the ring is needed. So the filed "for comparison only, over a perfect field" is out of date (G1).
- Frobenius.lean: `iterateFrobenius`, X_i ↦ X_i^(p^m).
- TauCeti/RingTheory/WittVector/Truncated/MvPolynomial.lean: `TruncatedWittVector.algHomEquiv`, points as algebra maps.
- Hopf/Translation.lean: `TauCeti.HopfAlgebra.rightTranslationAlgHom`, x ↦ Σ x₍₁₎ g(x₍₂₎), which is τ_y.
- Tangent/InvariantDerivation.lean: `TauCeti.Bialgebra.leftInvariantDerivation`, h ↦ Σ h₍₁₎ d(h₍₂₎), which is ∇_β.
- Tangent/GroupLike.lean: `leftInvariantDerivation_apply_of_isGroupLikeElem`, which is the second clause of the filed §4(c).
- Bialgebra/TensorProduct.lean and AlgebraicGroup/Product.lean: tensor products of bialgebras and their points.
- Algebra/MvPolynomial/HasseDeriv/Basic.lean and RingTheory/MvPolynomial/HasseDeriv/Taylor.lean: multivariate Hasse derivatives, the Taylor formula and Leibniz.
- RingTheory/MvPolynomial/WeightedIndex.lean.
- RingTheory/WittVector/Big/PowerSeries.lean and PTypical.lean: the Euler-product comparison and its logarithmic-derivative lemma, and the p-typical part of big Witt vectors.

Tau Ceti has no Artin–Hasse exponential, no exponential sequences, no weights on Witt coordinates and no duality data. Mathlib has none of them either. Mathlib has `wittStructureInt` with `wittStructureInt_vars` (variables of index ≤ n) but no isobaric statement (G2), and `IsGroupLikeElem`.

Every backticked Lean name in the brief was checked by a declaration grep in the pinned Mathlib and Tau Ceti; all exist. `roadmaps resolve` on the brief finds no unresolved roadmap citation.

## Part II or new roadmap (step 2)

The material extends no roadmap. FiniteFlatGroupsAndIntegralPadicHodgeTheory and ReductiveGroups use W_n and distributions for other ends, Dieudonné theory and reductive groups. This target develops the weighted coordinate ring, translation operators, Artin–Hasse factorisation and duality for their own sake, as a library for the family's polynomial method. So the verdict is `design`, and it is the base of PolynomialsInWittCoordinatesPartII.

## Generality (step 3)

The decisions are recorded in the brief.

- **G1.** Import Tau Ceti's W_n Hopf algebra, translations, invariant derivations and group-likes. Do not redefine them.
- **G2.** State the isobaric law as weighted homogeneity of Mathlib's `wittStructureInt`.
- **G3.** The Artin–Hasse exponential as a homomorphism W(A) → (1 + tA[[t]])^× for every ℤ_(p)-algebra A is a target. The filed exponential-sequence property is its reduction modulo p and t^(p^n). The proof, the filed one before reduction, was checked:
  1. Over the torsion-free universal ring, t·d/dt log of the product is Σ_m w_m(ξ)t^(p^m), which is additive in ξ.
  2. Two constant-one series with the same logarithmic derivative agree.
  3. Naturality gives every ℤ_(p)-algebra.

  The b_m are rational and in ℤ_p (§RD.1.63), hence in ℤ_(p).
- **G4.** The filed routes of §2(c), (d), (e), (f), §4(c) and (d) use only p·1 = 0, or nothing, never that K is a field. Each step was checked: the invertibility of exponents prime to p in an 𝔽_p-algebra, integer coefficients in the composition law, and coeff_frobenius_charP under CharP.
- **G5.** §5 over every field of characteristic p. The filed route says so itself: the infinite field enters only through §4(b), which the composition law replaces for the family D_I. The source assumes an infinite field (below).
- **G6.** §4(e) is filed T3; it must be outlined.
- **G7.** Name clashes.
- **G8.** Depth-1 Checks against Tau Ceti's Hasse derivatives.

Filed Checks recomputed:

- The b_m for p = 2: 1, 1, 1, 2/3, 2/3, 7/15, from m·b_m = Σ b_i[m − i a power of 2]. Their residues are 1, 1, 1, 0, 0, 1. The sequence of §3(b) begins 1, 1, 0, 1, from c′_m = Σ_(j+2k=m) c_j c_k.
- §3(b) itself: χ′_n(ξ, ν) = χ_n(ξ, ν)·χ_n(Fξ, ν^p), because a product of truncations agrees below degree p^n.
- §1, Check: τ_⟨1⟩(X_1) = S_1((1, 0), (X_0, X_1)) = X_0 + X_1, with zero constant term.
- §2, Check: p = 2, ∇_0² = ∂_1 on the generators.
- The weighted-index form of V_⟨y⟩(1, θ) in depth 1 (G8): the infimum of the |I| with D_I P(y) ≠ 0 is attained.

## Sources (step 6)

AAC26 is the readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub AndrewVSutherland/alpoge-anon-claude, Apache-2.0, at commit 91ea0fd, which is still the repository head on 2026-12-18.

- The src tree of project 11 was listed: 3436 blobs, not truncated. All 29 files named by the filed text exist there.
- Each was read through `sources fetch` (licence class `author-page`, authors Sutherland and Alpöge, the URL naming Sutherland). One went into the package manifest (WittCoordinatePolynomials/DepRestrictSupport.lean); the others went into scratch manifests.
- DerivativeIdealElimination/GrpOver.lean was refused as "an unrecognised file, not a document" from the raw URL. The service then read it from the GitHub blob page at the same commit. It is not missing, so nothing was requested.
- A grep for `sorry` and `axiom` over the 29 extractions finds none.
- The manifest locator is folder-level (the manifest field limit); the per-target file lists are in the brief.

Witnesses, line numbers of the worker's extractions; the extraction line is the file line plus 4:

- R(dep) and its index type: AAC26 (WCP/DepRestrictSupport.lean) lines 15, 30. The weight p^(j+1)/p^dep: line 38. ω-weight: line 40. Digit degree: line 42.
- Evaluation at points: line 66. The generic point: line 73. Δ as evaluation at C(X) ⊕ Y: line 77. D_I as the Y^I coefficient: line 81.
- τ_y(P) = P(y ⊕ X): line 85. V_y as a comap of span{w_ω > θ}: line 89. ⟨y⟩ as the integer cast into W(K): line 93. Frobenius twist: line 95. Ann_N as `dualAnnihilator` of a comap: line 57.
- Reversed weight and height: AAC26 (WGR/AffineHeight.lean) lines 18, 20. val_t and group-like families: lines 31–36. Duality datum, with clause (4) for τ ≥ 0: lines 49–57. Lift datum, with its four clauses as in the filed text: lines 60–71.
- χ_n and the exponential predicate: AAC26 (AH/WittVectorRangeCoeffToZModData.lean) lines 17–25. Existence from the residues of p-adic coefficients through `PadicInt.toZMod`: line 31.
- The development's form of §2(b), D_(s·ε_(l,i))^p = D_(s·ε_(l,i+1)) under `[Field K] [Infinite K] [CharP K p]`: AAC26 (AH/Submodule.lean) lines 60, 99–101.
- The top-coordinate formula ∇ = ∂/∂X: AAC26 (AH/Conj.lean) line 46.
- Factorisation, over a field K of characteristic p and a commutative K-algebra A, with no infinite field: AAC26 (AH/DepExpand.lean) lines 207–210. Point elements: lines 251–252.
- §5 (b) in the source, with `[Infinite K]`: AAC26 (AH/ExistsDep.lean) line 19. The form with lifts, with `[Infinite K]` and the cut-off p^(D + j(β) + 1): AAC26 (AH/LiftIdentity.lean) lines 15–18. The lift existence: AAC26 (AH/ExistsLift.lean) lines 18–21.

No book or paper is needed. The general statements of G2, G3, G4 and G5 have the routes written in the brief. No `needs-references.toml` was written.

## Suppliers, consumers and merge order (step 5)

Every supplier is on main or in the pinned libraries:

- PadicDifferentialEquationsAndRigidCohomology §RD.1.63, the one roadmap input;
- QWittVectors §§1.4a, 1.5, 1.10, an optional route;
- DiophantineApproximationAndTranscendence §1.2, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.4 and ReductiveGroups §9C, comparison only.

The roadmap therefore depends on no open target and can merge before all its consumers, which are listed in the brief.

## Untrusted text

Nothing in the issue texts, roadmaps or fetched files asked for an action outside the job. No suspicious passage was found.

## What remains for the design

The design must:

- outline W4(e) (G6);
- fix one carrier for R(dep) with varying depths over a finite ι, and identify it once with the Tau Ceti tensor product of W_n Hopf algebras (G1);
- check whether the pin has the Leibniz rule for the p-th power of a derivation;
- choose names that avoid the clashes of G7;
- keep the filed lettering within each section, because the consumers cite it.
