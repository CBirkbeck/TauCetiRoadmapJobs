# TARGET-DimensionModulesAndDefinableSubspaces: triage report

**Verdict: design. Name: DimensionModulesAndDefinableSubspaces (kept). No base.**

The roadmap's suppliers are ContinuousRankLatticesAndFiltrations (CRLF, #6941), ContinuousRankLatticesAndFiltrationsPartIII (CRLF3, board design #39815) and RealisationOfMatrixRankFunctionals (RMRF, #7014). Much of filed §§3, 5, 6 and 7 is imported from them through two bridge statements. Its own core is:

- element-free submodule calculi;
- the module of points and the representation theorem;
- the relative calculus without ⊥ or ⊤;
- the codimension count;
- maps along ring maps;
- clearing denominators.

## What was read

- **The full filed text.** The brief truncates it. The full text is board issue #39767 in the jobs repository, read with a read-only `gh issue view`. That issue has 7 sections, Instances, Notation, Known sources and Licence. The Part II issue #39768 was read in full too.
- **The full texts of the open sibling targets** #39751 (now CRLF3), #39776, #39802, #39807 and #39820.
- **The suppliers' READMEs.**
  - CRLF at the head of #6941: all of Layers 9–13, Conventions and Summary.
  - RMRF at the head of #7014: Summary, Conventions, Layers 1–2.
  - LatticeSystemsWithRealScalingAndPlaces (LSRSP) at the head of #7030: Summary, §3.1, Layer 9.
  - The CRLF3 design README and design report at the head of board PR #39815, including its filed→design table.
- **The source.** LSABC26, lsernau/abc-lean at commit 6b1a33c (unchanged as of today: `gh api …/commits/HEAD` gives 6b1a33c, "Initial release"). The README is in the package manifest. Eighteen files were read through the sources service under scratch keys, all raw, with no refusal:
  - RM/{Premodule, Points, Defs, Operations, Products, Continuity, Dimension, Hom, Definable, Completion, Subquotient, LogVolume, GeneratedHom, Levels, Filtration}.lean;
  - Lib/LinearAlgebra/{MatrixOnTuples, Denominator/FractionField}.lean;
  - Lib/ValuedLattice/Basic.lean.

  Here RM = src/New/Foundations/RankModule. Extraction line = repository line + 4.
- **Li21.** arXiv 1901.07158v2, fetched into the manifest as a classical comparison.

## Consolidation with the board

None of the listed open jobs plans submodule calculi.

- **Consumers of this target.** All cite it by filed § number.
  - #39768 (Part II): completion, extension, reductions from generators, subquotients, log-volume functions.
  - #39802 and #39820 (LogVolumes… Parts I–II): labelled formulas and exact maps.
  - #39807 (LatticeSystemsAtAPlace…): strict calculi of lattices, exact maps π^s.
- **#39815, DESIGN-ContinuousRankLatticesAndFiltrationsPartIII.** This is the filed "ML", which the target cites as a supplier. It plans lattice valuations, not calculi.
- **#39776 (MetricLattices…PartII).** Filtrations of a complete metric lattice. No calculus.
- **The remaining jobs** treat entire curves, prime-power filtration systems, optimal subvarieties, Galois images, theta heights, Fermat surfaces, rational distance sets, binary polynomials, uniform bounds, pointed curves, good reduction, Bombieri–Lang, Vojta, Artin holomorphy, Frobenius prime sums, zero-free continuation, Mordell–Siegel, Roth–Ridout, prime vanishing, abc and rank–dimension comparison. None of them defines a submodule calculus, a dimension module or a labelled formula.

So there is no merge.

## Ownership searches

**Vocabulary.** `roadmaps grep -i --fixed --readme-only` was run on main and the 414 open heads, with these results:

| Term | Hits |
| --- | --- |
| "submodule calcul" | only "submodule calculation" in ArithmeticGaloisRepresentations and GlobalGaloisDeformations |
| "module of points" | only FunctionFieldArithmetic §0.2 (adic points) |
| "relative preimage", "definable subspace", "pp-definable", "premodule" | none |
| "relative image" | Galois deformations, Lie groups, quantum circuits |
| "dimension module" | only "finite-projective-dimension modules" and "finite-global-dimension modules" |
| "labelled formula" | KatoEulerSystems only |
| "codimension count" | patching, Lie groupoids, automorphic congruences |
| "positive primitive" | primitive vectors and solutions, Polylogarithms, and CRLF 9.4(b) |
| "valued module" | HilbertModules, CompletedCohomology |
| "rank module" | constant-rank and infinite-rank modules |
| "submodule system" | CRLF (28 lines), LSRSP and RMRF (10 each), then consumers: ArakelovDegrees… I–II, ArithmeticGaussianGeometriesPartII, EntropyAndSourceCoding, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModelsPartII, CRLF PartII |

**By mathematical object.** CRLF, RMRF and LSRSP were read in full, and they plan the following.

- **CRLF Layers 9–12: submodule systems with an ambient module W.**
  - 9.1: Sub(ι) closed under ∩, +, images and preimages, containing 0.
  - 9.2: direct sums, products, powers.
  - 9.3: morphisms (bounded-lattice homomorphisms commuting with tA and t⁻¹B).
  - 9.4: the generated family and its normal form p(∏ U_j ∩ ker k).
  - 10.1: measured systems with rel in [0, ∞] and axioms (i)–(iv), where (iv) is rel(tA + D, D) = rel(A, t⁻¹D); complete, strict and finite-mass systems.
  - 10.2: rank–nullity, card formulas, products.
  - 10.3: distinguished lattices as continuous rank lattices.
  - 11.6: completion. 12.1: rank-preserving morphisms. 12.3: sub-quotients. 12.4(a): lax morphisms.

  CRLF has no element-free calculus, no module of points, no relative calculus without 0, no change of ring for maps, and no clearing of denominators.
- **RMRF Layers 1–2.** Right-invertible matrices (1.2); column spans, with the Check that every column span of a rational matrix is one of an integer matrix (1.3); subspace and lattice words, their values, and their normal forms (g; k; p) with [k; p] right-invertible (2.1–2.3).
  - RMRF 2.3's operations on normal-form data are exactly the filed operations tw + w′ and w ∩ t⁻¹w′ on labelled formulas. The sign of p′ differs, which is harmless by unit invariance.
  - RMRF works in a submodule system over one ring. It has no ring map σ and no localisation statement.
- **LSRSP §3.1: lattice systems.** A sublattice L(ι) of Sub(ι), inside a complete strict measured system, closed under A ∩ t⁻¹B, tA + B and ⊕, with finite rel to o^ι. This is a strict calculus without ⊥ or ⊤, embedded in an ambient system. It is a neighbour, not an owner. #39807 must be triaged against it, not this target.
- **Library.**
  - Mathlib has the carriers named in the brief: `Submodule.gc_map_comap`, `Matrix.mulVec_surjective_iff_exists_right_inverse`, `IsLocalization.exist_integer_multiples_of_finite`, `LipschitzWith.uncurry` and `Matrix.Module.matrixModule`, all present at the pin. It has no calculus.
  - Tau Ceti has no submodule system, Sylvester rank function or positive primitive formula. Its "positive primitive" hits are binary quadratic forms and Fuchsian cusps.

## Filed item → owner

T1–T7 are this roadmap's final targets (target.md). "Bridge" means G1 together with T3(d) and T5.

| Filed item | Owner |
| --- | --- |
| §1 definition, (P0)–(P6), (a)–(d) | T1 (own) |
| §2 strictness, covers, chains, almost all, compatible and null families, W, points, theorem (a)–(e) | T2 (own) |
| §3(a), (c) | T3 (own; relative calculus, no ⊥ or ⊤ assumed) |
| §3(b) | T3 (own); with ⊥, ⊤ the constructions are CRLF 9.2 |
| §3(d) | T3(d): the bridge statement is own; the identities come from CRLF 9.1–9.2 and Mathlib |
| §3(e) | T3(e) (own) |
| §4(a) | T4(a): positivity is own; the metric lattice is CRLF3 3.1, and d = rel + rel is CRLF3 2.2(a) |
| §4(b), (c), (e) | T4 (own; (c) generalised by G2) |
| §4(d) | T4(d) (own inequality; the equality for dimension modules is CRLF 10.2) |
| §5 definition, (R1)–(R4) | T5 (own; (R1) weakened by G5) and the bridge (own) |
| §5(a) | imported: CRLF 10.3, CRLF 1.3(d), CRLF3 2.3(a), 3.1(a), through the bridge |
| §5(b) | imported: CRLF 10.2 (products, powers, card formula) |
| §5(c) | imported: CRLF 10.2 (rank–nullity; images do not increase rank distance) |
| §5(d)–(g) | T5 (own) |
| §6 definitions, (a)–(d) | T6 (own; ring map σ, strict calculi in general); (b)'s Lipschitz bound via CRLF3 2.2(h) |
| §6 for dimension modules, σ = id | T6(e): reductions = CRLF 12.4(a) lax morphisms; exact maps = CRLF 12.1 rank-preserving morphisms |
| §7 formulas, box, relabelling, operations, surjectivity | T7 (own as data); surjective = right-invertible, RMRF 1.2 |
| §7(a) | T7(a); the case σ = id in a submodule system is RMRF 2.3 |
| §7(b) | T7(b) (own; generalised by G4) |
| §7(c) first sentence | imported: CRLF 9.4 and RMRF 2.2(a), through the bridge |
| §7(c) transport by exact maps | T7(c) (own; needs φ⊥ = ⊥ and φ⊤ = ⊤ outside dimension modules) |
| §7(d) | T7(d) (own; generalised by G3) |
| "ML §2", "ML §3", "ML §4" | CRLF3 2.1; CRLF3 2.2, 3.1–3.2; CRLF3 4.1 with CRLF 1.3(d) (CRLF3 design report, filed→design table) |

## Why design and not part-ii

The ML triage (#39751) made that target CRLF Part III. There, the filed objects were CRLF's own lattices at a weaker generality, and the filed later parts were CRLF's filtrations.

Here the new objects are not CRLF's systems:

- a calculus has no ambient module;
- it need not contain 0 or be closed under plain images;
- its value can be negative.

The representation theorem builds a module. The CRLF objects appear only after the bridge, as a special case.

The labelled-formula strand sits beside RMRF's words. RMRF and LSRSP, also built on CRLF's submodule systems, were opened as separate designs. A "CRLF Part IV" on element-free calculi would sit badly under a roadmap named for continuous rank lattices and filtrations. Four filed targets also cite the filed name.

## Generality decisions (details)

- **G1, the bridge.** For a strict calculus with ⊥ and ⊤, rel(A, B) = val A − val(A ⊓ B) satisfies CRLF 10.1 (i)–(iii) by the rules of rel. It satisfies (iv) by (P6) with A ∩ t⁻¹D = A ⊓ (⊤ ∩ t⁻¹D), which holds through points.
  - Strictness carries over, and rel(W, 0) = val ⊤ − val ⊥ is finite.
  - Completeness: CRLF 10.1 gives strict complete ⇒ δ = rd complete, and CRLF3 4.1 gives the converse.
  - Conversely, for a strict measured system of finite mass, val = rank turns (iv), (ii) and (iii) into (P6): rank(tA + B) = rel(A, t⁻¹B) + rank B = rank A − rank(A ∩ t⁻¹B) + rank B.
  - Mass 1 is (R4) in arity one, because rank(W^ι) = #ι·mass (CRLF 10.2).
  - Adding an arbitrary constant c_ι to val in each arity preserves (P1)–(P6), since both sides of (P6) gain c_ι + c_κ. That is why (R3) is needed in every arity.
- **G2.** The source's codimension count (RM/Continuity.lean, relVal_le_sum) takes `[LinearOrder α]` and a map g. The induction uses only a ≺-minimal element of a finite set, and on the remaining set (i) still holds because t_j x ∈ B_j on X ∩ t_j⁻¹B_j. So any well-founded relation works.
- **G3.** The source's clearing of denominators (RM/Definable.lean, PPFormula.exists_eval_eq) assumes `[Field K] [IsFractionRing R K]` and a RankModule over K. Its proof (Lib/LinearAlgebra/Denominator/FractionField.lean, Matrix.exists_mapAlgebraMap_eq_smul) uses only `IsLocalization.exist_integer_multiples_of_finite` and `IsLocalization.map_units`, together with unit invariance (RM/Operations.lean, mapSup_smul_of_isUnit, infComap_smul_of_isUnit). Unit invariance holds in every strict calculus (filed §3(c)). Values need ⊥ and ⊤ only.
- **G4.** Let φ be exact between strict calculi with ⊥ and ⊤, and put Z = φ(⊥ of arity one).
  - φ(⊥_ι) = Z^ι by products, and Z ⊆ φU for every U by monotonicity.
  - φ(w(U)) = p(φX ∩ k⁻¹Z^E) + Z^ι. For x ∈ φX with kx ∈ Z^E and z ∈ Z^ι, put u = s(−kx, z) with s a right inverse of [k; p]. Then u ∈ Z^V ⊆ φX, ku = −kx and pu = z. So the value equals p(φX ∩ ker k) = w(φU).
  - The example A ↦ A × F₂^ι is exact (dim rises by #ι in each arity, and (A ∩ t⁻¹B) × F₂^ι = (A × F₂^ι) ∩ t⁻¹(B × F₂^κ)). It sends ⊥ to 0 × F₂^ι, which is not of the form A × A, so not definable from ∅. The transport clause of §7(c) therefore needs φ⊥ = ⊥.
  - For this example, (b) was also checked by hand on the filed example formula with U_a = U_b = 0: both sides are 0 × F₂.
- **G5.** If arity one has a least subspace ⊥₁, a point in points(⊥₁) lies in every subspace of arity one. That is the definition of a null family, so the point is 0. Then ∏ ⊥₁ has points 0 and is least. For ⊤₁, the filed route of §3(d) (x(σ) maps Y_σ into x(σ)Y_σ + ⊤₁ ≤ ⊤₁) uses only ⊤₁.

## Recomputations

- **§1 Check over F₂, arities of at most two elements.** Recounted and rechecked by a script in the job's scratch folder.
  - 8 objects; 30 pairs for (P5); 503 triples for (P6); 40,919 cases each for (P2), (P3) and (P4), with all matrices s. Total 123,298. All hold.
  - (c): 10,891 cases, all hold.
  - So the filed counts are correct.
- **Counted by hand.** The ℤ/4 and arity-three counts were not recomputed.
  - §2: 503 cover cases, and 43 for ℤ/4 with arities of at most one element.
  - §3: 1,728 = 3·3·4³·3 and 96 = 2·2·2³·3.
  - §5: 5, 67 and 15 subspaces in arity two, the subspaces of F₂², F₂⁴ and (ℤ/4)².
  - §6: of the 5 subspaces of F₂², 3 lines are not of the form A × A.
  - §7: 148 formulas = 4 + 48 + 96 (one variable with p = 1; two variables with nonzero p and no equation; two variables with [k; p] ∈ GL₂(F₂)); 43,808 = 148·2·148; 87,616 = 2·43,808.

## Source locator witnesses

All from the worker's extractions of LSABC26, where extraction line = repository line + 4.

- Premodule.lean: structure Premodule at line 92 (filed PM:88), ValuedModule at line 132 (PM:128).
- Points.lean: points_injective at line 322; Carrier at line 270.
- Defs.lean: RankModule at line 111 (DF:107).
- Hom.lean: IsLax at line 43 (HM:39), Reduction at line 119, Hom at line 163.
- Definable.lean: PPFormula at line 46 (DE:42); IsDefinableFrom at line 157 (DE:153); exists_eval_eq at lines 208–211, with `[Field K]` and `[IsFractionRing R K]`.
- FractionField.lean: exists_mapAlgebraMap_eq_smul at lines 35–41.
- Continuity.lean: relVal_le_sum with `[LinearOrder α]` at line 52.

The filed file-line locators agree with these declarations. The Definable.lean docstring of PPFormula (lines 37–45) gives the reason for surjectivity: log volumes in Part II.

## Notes for the Part II triage (#39768)

CRLF 11.6 already owns the completion of measured systems, with a universal property, and CRLF 12.3 the sub-quotients of strict complete measured systems. RMRF Layers 6–9 own the realisation of labelled functionals by column spans. Part II's §§8, 11 and 12 must be compared with these, and imported through this roadmap's bridge wherever ⊥ and ⊤ exist.

## Untrusted text

Nothing in the issue texts, the READMEs or the fetched files asked for any action. The repository README's claims (a build check of types and axioms; no person has read the proof) are recorded as data in the manifest's version_note.

## Submission checks run locally

- `lanes.target.triage_problems`: [].
- `board.file_problems` on target.md and sources.toml: [].
- `gates.manifest_text_problems`: [].
- `sources check`: 0 problems.

No `needs-references.toml` was written: every source was read legally.
