# TARGET-RankTestsAndBlockApproximationPartII: triage report

**Verdict:** `part-ii`.
**Name:** RankTestsAndBlockApproximationPartII.
**Base:** RankTestsAndBlockApproximation.
**Brief:** `packages/RankTestsAndBlockApproximationPartII/target.md`.
**Manifest:** `packages/RankTestsAndBlockApproximationPartII/sources.toml`, with keys OAI26TCD and OAI26lib.
**References request:** none.

## What was read

- **The filing.** The brief quotes the filing truncated. The full statement was read from board issue #40600: §§1–14, "Why it matters", Known sources and Licence.
- **The base.** Part I's design README and plan at its head 25fd8e4 (board branch of DESIGN-RankTestsAndBlockApproximation). Also its triage brief, `packages/RankTestsAndBlockApproximation/target.md`, and its review, `packages/RankTestsAndBlockApproximation/reports/REV-DESIGN-RankTestsAndBlockApproximation.md` (needs changes, F01–F02 and C01–C04). The repair round (board issue #40674) is claimed by another worker and has no head yet.
- **Open targets that could overlap.**
  - RankGapsOnThickCrosses (#40650) and RankGapsOnThickCrossesPartII (#40651): the full issues.
  - TwistedBundlesAndHermitianPencils (#40654): the full issue.
  - The DivisorClassesOnSurfacesOverFiniteFields design README, at its repair head.
- **Cited supplier sections on main.**
  - GroebnerGeometry §1.2: Tau Ceti normal forms and `basisQuotient`.
  - DeformationAndDerivedPatchingAlgebra §7.5: "across a nilpotent ideal, arbitrary lifted residue generators span".
  - ZeroDimensionalIdeals §2.1: the multiplicity of a point, whose Check has (x², y²).
- **Merge order.**
  - RankTestsAndBlockApproximation and DivisorClassesOnSurfacesOverFiniteFields are not in it.
  - DeformationAndDerivedPatchingAlgebra is at position 94.
  - GroebnerGeometry and ZeroDimensionalIdeals are on main.
  - PlanarPricesInPositiveCharacteristic is now at 513. This is newer than Part I's design note "not in ORDER", and it does not affect this part.

## Searches (ownership and duplication)

- **`roadmaps grep`, on main and at every open roadmap pull request head**, for "common complement", "staircase", "extractor", "branch section", "JetCompression", "Recovering frames", "truncated polynomial ring", "opposite monomial", "RankTestsAndBlockApproximation", "approximable over", "staircase interpolation", "annihilator of a monomial", "socle", "inverse system", length-and-free patterns, "avoid … finitely many subspaces" and "not a union of finitely many". The hits were:
  - Lagrangian formations in GeometryOfNumbersAndQuadraticArithmetic and HomotopySpheres, and a unipotent-group sentence in ReductiveGroups, all for "common complement";
  - staircase partitions in BordismFormalGroups and staircases in GolombRulersAndPlanarGapCertificates;
  - coefficient extractors in CertifiedModularFunctionComputation;
  - branch sections of covers in several roadmaps;
  - one-variable truncated polynomial rings in JetSchemesAndArcSpaces and CohomologyOfGroupSchemesAndCurrentAlgebras.

  None of these is about codes, corners of two commuting nilpotents, frames in strip spaces, or extraction of tuples. RankTestsAndBlockApproximation itself has no match on main or at any open head. It exists only as a board design.
- **The board.** Part I's design excludes the extraction ("Not in this roadmap: the extraction of approximable tuples from codes … a Part II") and lists RankTestsAndBlockApproximationPartII as a consumer of its 1.1–1.3. RankGapsOnThickCrossesPartII §15(b) defines frames of twisted bundles at marked points, letters T(i, a, b) and compressed carriers. These are geometric objects, and its §15(c) takes compression as a hypothesis. TwistedBundlesAndHermitianPencils' scope gives "codes of sheaves at marked points, interpolation and the compression statement" to its future Part IV, a consumer of this theorem. DivisorClassesOnSurfacesOverFiniteFields §8.2 (design) states the manuscript's frames and letters on a cross, and its §8.4 states J7 (Theorem 3.11) as a named input. So there is no overlap of theory, and there is no merge.
- **Pinned libraries.**
  - All Mathlib names in the filing exist:
    - `MvPolynomial.mem_ideal_span_monomial_image` (`RingTheory/MvPolynomial/Ideal.lean`);
    - `IsLocalRing.length_restrictScalars` (`RingTheory/LocalRing/Length.lean`);
    - `Submodule.exists_forall_notMem_of_forall_ne_top` and `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` (`Algebra/Module/Submodule/Union.lean`; the second requires `s.card < ENat.card K`);
    - `Submodule.exists_linearEquiv_restrict_eq` (`LinearAlgebra/FiniteDimensional/Basic.lean`).
  - Mathlib has `Module.length_of_free_of_finite`, `Module.length_eq_add_of_exact` and `Module.length_eq_finrank`. It does not have the length test for freeness.
  - Tau Ceti `LinearAlgebra/Submodule/CommonComplement.lean` has `Submodule.exists_isCompl_isCompl_of_finrank_eq` and `LinearMap.exists_injective_comp_of_surjective`. That is the two-subspace case of the filed §10(a), over any division ring with no cardinality hypothesis. No family form exists in either library.
  - There is no statement on annihilators of monomial ideals in k[X]/(X^e) in either library.
  - Tau Ceti uses the avoidance lemma elsewhere (`LinearAlgebra/LinearMap/Avoidance.lean`, `FieldTheory/IntermediateField/Adjoin/PrimitiveElement.lean`). None of these states common complements.

## Source checks

Every file was fetched through the sources service at openai/math commit 25d68c0, which is still HEAD.
- **Into the package manifest:** `paper.pdf` (OAI26TCD) and `RankTests/Extraction/Proof.lean` (OAI26lib).
- **Into scratch manifests** (one file each, keys not added to the package manifest): Codes, CodeHom, Extraction/{Corner, Taper, Strips, Frame, Near, Extension, Sum}, Approx and MatrixTuples/Base.

No fetch was refused.

**Sorry and axiom.** None in any of the twelve files (grep for sorry/axiom/admit: 0 in each).

**Line offsets.** In every extraction, the extraction line is the file line plus 4. Sampled filed Source ranges all match:
- Codes.lean 11–33 Setup (OAI26lib/Codes lines 15–37);
- Codes.lean 174–191 Frames and Agrees (lines 178–195);
- Codes.lean 195–219 Extractor and Extraction (lines 199–223);
- Codes.lean 223 `Tuple.Near.symm` (line 227);
- Corner.lean 56 `Laws.generate` (line 60), 76 `Full` (line 80), 181 `Full.stair` (line 185), 198 `Full.tail` (line 202), 233 `Laws.coarse_bij` (line 237);
- Frame.lean 29 `simultaneous` (line 33) and 60–71 `Frame`, `Good.frame` (lines 64–75);
- Proof.lean 187–192, the `Extraction` instance (lines 191–196).

**Declaration names used as locators in the brief.** All were checked against their namespaces: `Code.of_layer`, `Code.Ext.good`, `Code.Iter.good`, `Code.Direct.good`, `Code.direct_pi`, `Code.extractor`, `Code.Good.frame`, `Code.Frame.near_of_agrees`, `Code.Frame.near`, `Code.Iter.desc`, `Extractor.hom`/`app_pi`/`app_copies`/`app_of_copies`, and `Code.Good.copies`/`iso`.

**Where the field is used.** It is used only in `simultaneous` (Frame.lean, OAI26lib/Frame lines 33–62), through `Submodule.exists_forall_notMem_of_forall_ne_top`, under `[Infinite k]`. Weights are defined in Taper.lean (OAI26lib/Taper lines 66–68):
- side H has weight 0 exactly at the W_i;
- side V has weight 0 at every site but W_1.

So the families have d and 2d − 1 members. This is the basis of G3: extraction holds whenever #k ≥ 2d, by the card-lt form of the avoidance lemma.

**The manuscript, §11.** It runs over pp. 52–56 (table of contents, OAI26TCD line 337; §12 begins on p. 56, line 2812). The printed numbers agree with the filing:

| Statement | Page | Witness |
|---|---|---|
| Definition 11.1 | 53 | line 2644 |
| Lemma 11.2 | 53 | line 2672 |
| Proposition 11.3 | 54 | line 2712 |
| Definition 11.4 | 55 | line 2748 |
| Definition 11.5 | 55 | line 2758 |
| Lemma 11.6 | 55 | line 2770 |

The page markers equal the printed running heads (e.g. lines 2637–2638). The filed §14 contents were compared with these pages and are accurate. The brief keeps them as a Scope table and drops the main.tex lines.

**Spot checks of the filed computations** (each recomputed):
- the §9(c) bound b·r(Pb + P + 2cm) = rP² + br(P + 2cm), from P = b²;
- the §11(6) count: Err_s has dimension ≤ br(1 + P + 2chP) ≤ brP(2ch + 2), and N(1 + dhL)·brP(2ch + 2) ≤ brP·b = rP² by the setup's bound on b;
- the §6 Check (k[x, t]/(x^(2m), t^B) as an extension of two copies of A_{m,B} with x^m ≠ 0);
- the §2 Check (κ = (0, 1)).

## Why this verdict

- **Part II.** The theorem's output is Part I's: tuples, nearness and approximability over a repertoire (Part I 1.1–1.3). Part I's design already plans this extraction as its Part II and names it as a consumer. The objects are new (corners, codes, frames, extractors), and they continue Part I's family in the same direction of supply: Part I → this part → the compression of jets (TwistedBundlesAndHermitianPencils Part IV, planned).
- **Not a merge.** The candidates were DESIGN-RankTestsAndBlockApproximation (it excludes this explicitly, and the theory is disjoint), RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils and DivisorClassesOnSurfacesOverFiniteFields. None plans the same theory (searches above).
- **Not a duplicate.** No roadmap, pull request, board package or pinned declaration states it.

## Decisions taken in the brief (G1–G8 there)

- **G2. Part I is cited by its design numbers.**
  - The filed references map to Part I's sections: Notation and §1(a) to 1.1, §1(b) to 1.2, §1(c) to 1.3, and the Facts to 1.2 and 1.3.
  - Symmetry of nearness is cited from 1.2, not proved again.
  - The filed word for a finite family of templates becomes Part I's "repertoire". The README scan rejects the other word.
  - The tuple isomorphisms that descent needs (u × 0 ≅ u, commutativity and associativity of ×, t^I × t^J ≅ t^(I ⊔ J)) are not in Part I 1.1. They are stated here about Part I's objects.
- **G3. Extraction over every field with at least 2d elements**, as above. Goodness holds over every field.
- **G4. General statements as own sections**, each with its intended home named in one sentence:
  - the length test for freeness;
  - monomial ideals of A_e and their annihilators;
  - corners for every κ and every n (X2(i), generalising the filed §2(d)–(e), whose antitone and n ≤ m, B forms become Checks or corollaries);
  - common complements of a finite family (with Tau Ceti's two-subspace theorem as the case #I ≤ 2 and the three lines of 𝔽₂² as the Check showing the hypothesis is needed);
  - transport along equal kernels.

  Each route is checked above or is a direct Mathlib consequence.
- **G5. The theorem comes after its routes.** The filed "Layer 3 the theorem, Layer 4 its route" order is not kept.
- **G6. §14 becomes the Scope comparison.** It cites only printed numbers and pages. DivisorClassesOnSurfacesOverFiniteFields appears in prose only.
- **G7. Library locators are by file and declaration name, never by line.**
- **G8. Suggested.lean headlines and restated definitions.** Part I's `Tuple`, `Tuple.Near` and `App` are restated under Part I's names.

## Notes for other jobs (data, not acted on)

- **For Part I's repair.**
  - Part I's README 1.2 says "Symmetry is not in the library." The library has `Tuple.Near.symm` in `RankTests/Codes.lean` (OAI26lib/Codes line 227, file line 223), with exactly the route Part I gives (f⁻¹ and f(S)). The locator sentence of 1.2 should cite it.
  - Part I's "Downstream consumers" entry for this roadmap will be readable once this brief is on the board. Review C02 asks to drop the R1–R11 map, and this brief uses only 1.1–1.3.
- **Supplier gap that will block the package gate.** Until Part I is a roadmap pull request, the section check of this roadmap's package will report its Part I citations as UNRESOLVED. This is recorded under Risks in the brief.

## Untrusted text

No suspicious instructions were found in the issue text, the sibling issues, the board files or the fetched sources.
