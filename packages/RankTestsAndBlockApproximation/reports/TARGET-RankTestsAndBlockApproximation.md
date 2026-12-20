# TARGET-RankTestsAndBlockApproximation: triage report

**Verdict:** design, under the filed name RankTestsAndBlockApproximation. No base. No references request.

The brief is in `packages/RankTestsAndBlockApproximation/target.md`.

## What was read

- **The filing.** The brief quotes the issue truncated after §5(b). The full text is board issue #40598 in TauCetiProject/TauCetiRoadmapJobs: §§1–12, "Why it matters", "Known sources" and the licence note. The companion filing RankTestsAndBlockApproximationPartII (#40600) was read too: its Scope, §6, §14 and Sources.
- **Open targets and designs on the board.** All of them were compared by object. Three are near:
  - DESIGN-DivisorClassesOnSurfacesOverFiniteFields (#40552). Its README was read on branch `DESIGN-DivisorClassesOnSurfacesOverFiniteFields`, in particular Layer 7 (§§7.1–7.3), "Downstream consumers" and "Scope and ownership".
  - TARGET-PlanarPricesInPositiveCharacteristic (#40596). Its `target.md` was read on branch `TARGET-PlanarPricesInPositiveCharacteristic`: PC1–PC4 and G1–G8.
  - TARGET-RankTestsAndBlockApproximationPartII (#40600).

  The rest (OptimalSubvarieties, UniformLargeGaloisImages, ThetaHeights, FourTermDiagonalSums, RationalDistanceSets, ValuesAndBijections, UniformBounds, HeightsOfPointedCurves, HeightBounds, EffectiveBombieriLang, EffectiveVojta, ArtinHolomorphy, FrobeniusPrimeSum, ZeroFreeContinuation, EffectiveMordell, EffectiveRoth, PrimeVanishing, EffectiveAbc, RankDimensionComparison, PrimePowerFiltrationSystems and EntireCurves) are about other objects. None of them states tuples of matrices, approximation by templates, prices of matrices or rank tests.
- **Suppliers at their heads** (`roadmaps show`):
  - ArithmeticTensorPricesPartII (#6991): §8.4 in full, §8.1, §9.3, and Scope.
  - SpectralPointsOfPlacedTensors (#6836): §§1.3–1.4, 3.1, 4.1–4.3, 4.5, 5.1.
- **Suppliers on main:**
  - AsymptoticSpectra §3.2;
  - RepresentationTheory/QuiverRepresentations §§1.1, 4.1;
  - ElementarySubgroupsOfChevalleyGroups §0.3;
  - StronglyRegularGraphsAndDesigns Layer 5 (§§5.1–5.5).
- **Pinned libraries.** Every Mathlib and Tau Ceti name in the filing was found at the pins:
  - Tau Ceti `Matrix.rank_map`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank` and `Matrix.rank_le_iff_exists_mul_mul_eq`, in `LinearAlgebra/Matrix/Rank.lean`, and `Matrix.kroneckerPi`, in `Kronecker/Pi.lean`. There is no rank lemma for `kroneckerPi`;
  - Mathlib `Matrix.rank_submatrix`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero`, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `one_add_mul_le_pow`, `Nat.exists_infinite_primes` and `GaloisField`.

## Searches for an owner

`roadmaps grep -i --readme-only` was run over main and the 411 open heads for:
- rank test, simultaneous approximation, approximable, catalogue, block approximation;
- matrix tuple, tuples of matrices, rank fraction;
- read-once, reads each cell, dual-test price, price of a matrix, planar input, Euclidean wire, wire pseudometric;
- shear, degeneration of modules or representations, orbit closure;
- affine plane, affine plane of order, AG(2, parallel class, resolvable, lines through a point;
- kroneckerPi, rank of a Kronecker.

Findings:
- Nothing states R1–R11.
- "Rank test" hits are other notions: Bjerhammar's rank test (GeneralizedInversesOfMatrices), rank tests by minors (ComprehensiveGroebnerSystemsAndCovers), statistical rank tests (MathematicalStatisticsAsymptotic; the board package FriedmanAndBlockedRankTests).
- "Tuples of matrices" hits are invariant theory: SchurWeyl Layer 10 and SurfaceGroupCharacterVarieties.
- "Block approximation" is StructuredBlockOperators (#260): best approximation by block-constant operators in the Frobenius norm, a different notion.
- Affine planes appear only as examples: GroupTestingAndDisjunctMatrices (#3359) uses the nine lines over 𝔽₃, and SteinerTripleSystemsAndQuasigroups (#3565) the plane of order three. No roadmap states AG(2, F) as a design, and SRGD §5.4 has projective planes only.
- No roadmap states a degeneration of extensions along a line. QR §4.1 identifies Ext¹ with a Hom cokernel, which is the classification that G7's own section uses.
- The name is unused on main, at the open heads and on the board. It is the name RT2 already cites.

## Why "design"

- **Not a duplicate.** See the searches above.
- **Not a merge.**
  - DC's design states the manuscript's Theorem 2.7 as the named input J6 (DC §7.3). It defines simultaneous approximation in the manuscript's sense (DC §7.1), and puts "the proofs of the joint statements J6–J8" outside its scope. This target proves a different statement, the library's, and the filing says that neither statement is deduced from the other. So the two do not plan the same theory.
  - PC is this target's supplier, and RT2 its consumer.
- **Not a Part II.** No roadmap is continued in its own direction. SP, AP2 and PC are about prices, and this roadmap consumes them.

## Decisions (G1–G9 of the brief), with the evidence

- **G2: drop "prime characteristic"; the hypothesis is Euc(k).**
  - The library's planar class is stated for fields of prime characteristic only, OAI26lib `SpectralPrices/Spec.lean` lines 17–19 (extraction lines; file lines 13–15). Every exclusion inherits the characteristic hypothesis from that class alone:
    - `Rectangles/Shear.lean` line 66 (`shear_hard`, `[Prices.Existence] [Fact (ringChar k).Prime]`);
    - `Decoding/Tester.lean` line 93 (`[Prices.Existence] [Fact (ringChar k).Prime] [Infinite k]`);
    - `Compression/Proof.lean` line 59 (`impossible`, with `[IsAlgClosed k]` as well);
    - `Theorem.lean` line 131 (the class `Theorem`).
  - The tree has the planar statement in characteristic 0. AP2 §9.3(b) gives a Euclidean price system on ℝ² over every field of characteristic 0, and AP2 §8.4(d) the dual-test form.
- **G3: price systems.** SP §4.3 lists the laws of a price that R4–R5 use (label values, tree bound, transport, one-party tensors), and SP §4.2 gives the scale as sum constant. PC4(a)(i) already proves the filing's "specialisation" step, that a dual-test price restricts to a price system with sum constant its width. Re-planning it here would duplicate PC.
- **G4: base change.** This is my own argument, written in the brief. Rank is invariant under field extension. Approximability base-changes rule by rule. Ring automorphisms extend to k(X) and to an algebraic closure. The detector conditions are subspace inclusions, dimensions and injectivity statements, which flat base change keeps. The design must write this out, or drop the every-field corollaries.
- **G5: any finite abelian group.** The library's `triplet` (`Rectangles/Shear.lean` line 36) needs g + g = 0. With bk⁻(x, y) = (x − y, y), the product sh·bk⁻·sh is the swap followed by negation of one register. Negation is a bijection at one site, so cost is unchanged. `Decoding/Letters.lean` line 109 already works over any `[AddCommGroup J]`.
- **G6: DC is a consumer.** The filed "DC §§4, 6, 8, 9, 11" use the numbers of DC's filing, not of its design (planar input §6, J6 §7.3, J7–J8 §§8.4–8.5). This follows the PlanarPrices triage, which made the same choice (its G4).
- **G7: additions become own sections.** The package gate's section check does not apply a package's own additions, so a Needs-line citation of one never resolves.
- **G9: acceptance test.** AP2's package left §8.4(d) out of its Lean file, and PC's triage (its G7) expects PC3 to be unstatable too.

**Spot checks of the filed mathematics.** Each was recomputed by hand and found correct.
- §1: composition of nearness, and the negative-error Check.
- §3(d): the rounding, with b ≤ 2.5s ≤ 3s and r·b ≤ 2d when d > 3s.
- §5(b): the bounds (i)–(iv), including the width ≤ 1 + 3 + √10 < 8, the excess (a − b)²·bits A ≤ 1, and −2000 + 1000 ≤ 0.
- §5(d): the margin, 18·bits G + 100 > 75 + 18·bits G.
- §7(1): L(1 − AX) = 0 with X = RL.
- §8: the injection and its sum. β(p₁) = 0, and Σ_u β(u)·2^(e₂(u)) = val(j).
- §9(c): cells = 3·#R·n⁴, workspace #W^(n²), and #I = n⁴ with bits G = n⁵.

## Sources: witnesses

The page markers of OAI26TCD are its printed pages. The running heads read "… 9" at line 407 and "… 37" at line 1885.

| Statement | OAI26TCD line | Page |
|---|---|---|
| Definitions 2.1, 2.2, 2.3 | 357, 383, 387 | 8 |
| Example 2.4 | 397 | 8 |
| Definitions 2.5, 2.6 | 408, 422 | 9 |
| Theorem 2.7 | 426–431 | 9 |
| Definition 2.11, Lemma 2.12 | 526, 534 | 10 |
| Corollary 2.14 | 674 | 13 |
| Theorem 2.20, Lemma 2.21 | 796, 814 | 15 |
| Corollary 2.22 | 912 | 17 |
| Section 7 | 1810 | 35 |
| Subsections 7.2, 7.3 | 1886, 1934 | 37 |

The filing's "Definitions 2.1–2.6" includes Example 2.4. The brief cites it accordingly.

OAI26lib was read at commit 25d68c0, which is the HEAD of openai/math (2026-12-20). The package manifest's entry is `RankTests/Theorem.lean`. The other 29 files were read into scratch manifests, one per file, as the library-module procedure prescribes. Witnesses, as extraction lines:
- `Theorem.lean`: `Light` at line 42, `Vault` at 48, `Good` at 64, `Correct` at 77, `Gap` at 85, `word` at 100, `Reads` at 107, `Works` at 115, and `class Theorem` at 130–139.
- The filed line locators were checked against the declarations in every file: Approx, Base, Gate, Lift, Border, Pack, Market, Strip, Shear, Recipe, Gang, Letters, Grid, Numbers, Tester, the ten Compression files, Spec, Test, TateSurface, Block and UniformBound. Each matches at extraction line = file line + 4.
- A scan of all 30 files finds no `sorry` and no `axiom`.

Both manifest entries are certified, licence class author-page: the publisher's own repository, Apache-2.0. No text was missing, and `needs-references.toml` was not written.

## Notes for the design and for maintainers

- **Filed→brief ids.** R1–R11 are the filed §§1–11. R1(e) and R10(e) are new (base change). The filed §12 and §9(d) are the Scope's comparison paragraph. RT2 cites R1 by the filed numbers.
- **PC's design.** It should record this roadmap as a consumer of PC4(a)(i) and PC4(c), not only of PC3 (G3).
- **DC.** Its provenance paragraph may cite R11(b) as the library's `Coding.Theorem` and R9(c) as the library's counterpart of J6. This roadmap must not cite DC.
- **Suspicious text.** None. The issue text and the fetched files contain no instructions addressed to the worker.

## Checks run

- `lanes.target.triage_problems`: `[]`. `parse_triage` gives verdict design, the name, and an empty base, owner and into.
- `board.file_problems`, for `target.md` and `sources.toml` with the three deliverables allowed: `[]`.
- `gates.manifest_text_problems`: `[]`.
- `roadmaps resolve` on the brief: no cross-roadmap citation and no Lean name found nowhere.
