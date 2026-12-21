# Triage report: TARGET-TwistedBundlesAndHermitianPencilsPartII (board issue #40708)

**Verdict:** part-ii.
- Name: TwistedBundlesAndHermitianPencilsPartII.
- Base: TwistedBundlesAndHermitianPencils, an accepted board package at `c5bbbd0`, merge order 307.
- No merge, no duplicate.

The brief for the design is `packages/TwistedBundlesAndHermitianPencilsPartII/target.md`. Its sources
are in `packages/TwistedBundlesAndHermitianPencilsPartII/sources.toml`; `sources check` reports
0 problems. No text is requested.

## What was searched

**The filed text.** `packages/TwistedBundlesAndHermitianPencilsPartII/filed.md` was read in full:
- Scope;
- filed §§7–16;
- the manuscript comparison;
- the relation to Part III;
- Known sources and licence.

**The base, Part I.**
- Board triage: `packages/TwistedBundlesAndHermitianPencils/target.md`.
- Design: `packages/TwistedBundlesAndHermitianPencils/design/README.md`.
- Accepted package README, at `c5bbbd0` on its package branch.
- Review: REV-PKG~4, verdict accepted.
- The ids this target cites exist in the package:
  - Conventions (iii) (root data);
  - §1.1 (Kummer at finite level);
  - §§1.2–1.3;
  - §3.1 (injectivity at the generic point, with the flat-monomorphism API);
  - §4.3 (pairs, H^i(X, Z; A), π, root data on pairs).
- The package states its own letter convention, "§k(x) = §k.n", so the filed letters §1(a), §3(a) and
  §4(c) resolve.
- Part I's filed §6 (cochain gerbes) was moved to Part IV. This target does not use it.

**RankGapsOnThickCrosses.**
- The board design `packages/RankGapsOnThickCrosses/design/README.md` was read.
- The package README was read at its review head `be7bc8e` (REV-PKG~3, needs changes), through the
  read-only contents API.
- It has:
  - Convention (ii): line bundles are invertible sheaves, and relations are stated through
    isomorphisms;
  - §1.1: flags;
  - §1.2: lying over in degree d, split flags, panels;
  - §1.5: the presentation by families of germs, compared with invertible sheaves.
- Its downstream list names this roadmap as a user of §§1.1–1.2 and Convention (ii).
- Merge order: 169.

**The sibling targets.** Parts III, IV and V were read in full as data: board issues #40712, #40792
and #40793, through a read-only issue view.
- Part III cites Part II §§7, 8 (stated over a base S), 10(d), 11, 12(b)–(e), 13(d), 16(b) and
  16(d)–(e), and the total-space addition ("home: Part II §7, Needs").
- Part V cites §16.
- Part IV cites no section of Part II.
- None of them plans an object of this target.

**The other open targets and designs on the board.** All of them were compared by object. Only these
come near:
- DivisorClassesOnSurfacesOverFiniteFields. Its `target.md` was read. This target uses it for the
  closing paragraph only, around J7, the manuscript's Theorem 3.11.
- RankGapsOnThickCrossesPartII, RankTestsAndBlockApproximationPartII and
  PlanarPricesInPositiveCharacteristic. Their `target.md` files were searched for sheet, spectral
  cover, endpoint, Hermitian, book, blow-up, pencil and Fermat. They share suppliers only.

**Main and the open roadmap pull requests.** Searched with `roadmaps grep` (main at `c1c913c5`) for:
- spectral cover, spectral curve, Hitchin base;
- total space of a line bundle;
- characteristic polynomial of multiplication;
- Hermitian surface, Fermat surface, Hermitian curve;
- unirational;
- self-intersection with blow-up, Veronese;
- connectedness of ample divisors;
- finite and finite flat maps to ℙ², projective Noether normalisation;
- monic polynomial in a total space.

`roadmaps overlaps TwistedBundlesAndHermitianPencilsPartII` and `roadmaps grep --fixed` on the name
report that no roadmap or pull request uses the name.

**Supplier sections.** Their headings were checked on main:
- SchemeAndStackFoundations §§0.3, 0.9a, 2.22, 3.3, 4.11, 4.13 (`bertini_smoothness`), 5.9 and 5.11;
- StableReduction §§2.5 and 4.1;
- ModularCurves §0.9;
- CyclotomicClassGroupsAndStickelberger §4.3;
- K3Surfaces §0.2;
- NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
- AlgebraicVectorBundles §§4.1–4.2;
- PurityForFlatCohomology §§7.9 and 8.10;
- EtaleCohomologyFoundations §§F.3 and F.10.2;
- LefschetzPencilsAndVanishingCycles §2.5;
- AlgebraicModuliForArithmeticGeometry §1.4;
- AlgebraicModuliForArithmeticGeometryPartII §§0.1, 1.7 and 2.12;
- EllipticSurfacesAndUniruledness §1.5;
- EndoscopicTransferAndUnitaryTraceComparison §3.8.

The contents of the following were read, to confirm that the filed citations match:
- K3Surfaces §0.2 sub-target (i);
- CyclotomicClassGroupsAndStickelberger §4.3: numerical intersection along a subscheme, with the
  projection formula and the function-field degree;
- NeronModelsAndSemistableAbelianVarietiesPartII §4.0: E² = −1, π^*D·E = 0;
- LefschetzPencilsAndVanishingCycles §2.5: the cone proposition, which gives H^i(𝔸^m) = 0;
- AlgebraicModuliForArithmeticGeometry §1.4;
- AlgebraicVectorBundles §§4.1–4.2;
- SchemeAndStackFoundations §0.9a (the hypersurface certificate) and §4.13.

**Pinned libraries.**
- Mathlib:
  - `Nat.sum_four_squares`, in the Nat namespace of NumberTheory/SumFourSquares.lean;
  - `Matrix.aeval_self_charpoly`;
  - `Matrix.det_vandermonde`;
  - `AdjoinRoot.powerBasis'`;
  - `AlgebraicGeometry.IsSchemeTheoreticallyDominant`;
  - Mathlib has no projective space over a base.
- Tau Ceti:
  - `FiniteLocallyFreeSheaf`, `totalSpace` and `totalSpaceHomIso`: the total space with its functor of
    points;
  - `LineBundleClass.intersectionNumber`, with the projection formula for flat maps of constant rank;
  - the `Blowup` and `IntersectionNumber/ExceptionalCurve` modules;
  - ProjectiveSpectrum/ProjectivePlane.lean: miracle flatness for quasi-finite maps to ℙ²;
  - Tau Ceti has no very-ample predicate.

**The formal library, openai/math at 25d68c0.**
- The tree was listed through the read-only API; the recursive listing is truncated, so the folders
  were listed directly.
- Every file the filing cites exists, including the six NumberTheory/Transcendence files that the
  truncated listing had hidden.
- About 40 cited files were read as text, with their declaration names. Spot checks agree with the
  filed statements:
  - Position.lean (position);
  - HermitianSpec.lean (Hermitian: the lattice at every ℓ ≠ p over fields algebraic over 𝔽_p);
  - HermitianSurfaces/Chern.lean (c1);
  - HermitianSurfaces/Param.lean (Model.factor);
  - HermitianSurfaces/Digits.lean (lattice_digits);
  - Book.lean (Book, Casts, Spectral).

## Findings

1. **Not a duplicate.**
   - No roadmap on main or in an open pull request owns any of the following:
     - books or spectral covers over a general base;
     - sheets;
     - positioning of surfaces by point blow-ups and projection to ℙ²;
     - families or pencils of sheets;
     - the endpoint surface;
     - the digit lemma or the lattice.
   - EndoscopicTransferAndUnitaryTraceComparison §3.8 has the spectral curve Y_a only for a curve
     base, as an interface. AutomorphicSpectralTheory §0.21's "spectral cover" concerns compact Lie
     groups.
   - Fermat and Hermitian objects appear only in Checks and comparisons:
     - EllipticSurfacesAndUniruledness §1.5 (Shioda's example);
     - K3Surfaces Layer 0 Examples;
     - SchemeAndStackFoundations §5.11 (the Hermitian curve).
2. **No merge.** Parts III–V consume this target; RankGapsOnThickCrosses and Part I supply it.
3. **Part II, not a new design.** The filing calls itself Part II, and Part I names Parts II–V as its
   planned continuations. The four-line header therefore reads part-ii, with base
   TwistedBundlesAndHermitianPencils.
4. **Numbering.** The filed numbers §§7–16 are cited by Part III. The brief maps them to layered ids
   and freezes an alias table (D2). The alias "§n(x)" with n ≥ 7 cannot clash with the letter
   convention of Part I and RankGapsOnThickCrosses, because Part II has four layers.
5. **Generality (D3).**
   - The general targets, each beside its filed form:
     - covers are finite locally free;
     - the local isomorphism criterion holds over every base;
     - §8 (Part III uses it so) holds over every base S;
     - §10(a) holds over infinite fields;
     - §10(c) holds over every field for a connected cover (StacksVarieties Lemma 0FD9; the depth
       hypothesis is automatic for covers of ℙ²_k);
     - §15 holds for every noetherian integral regular scheme whose Frobenius-twisted generic point
       factors through a scheme with H²(Y, ℤ/n) = 0.
   - §16(c) keeps "algebraic over a finite field", because degree-0 classes must be torsion.
6. **Presentation (D4).**
   - The filing states everything in the Lean's presentation by families of germs: normalised
     gauges, "L|_D = O_D", and corner values read at points.
   - RankGapsOnThickCrosses Convention (ii) uses invertible sheaves and relations through
     isomorphisms, and its §1.5 compares the two. The brief requires invertible sheaves.
7. **Routes (D5, D6).**
   - The filed T2 statements need complete routes from suppliers.
   - The five classes that the Lean takes as hypotheses are cited supplier theorems, as in Part I
     Convention (iv).
8. **Checked by hand.** Each of the following is correct as filed:
   - the polynomial identity behind §14(d);
   - the two-case solution of v^q + v + DU = 0 and its polynomial form over k[t_1, t_2];
   - the four-squares bound of §9(b);
   - the digit induction of §16(a);
   - the mark formula of §13(c) and its d = 2 Check.
9. **Supplier additions (D7).** The filing plans additions to five supplier roadmaps on main:
   - AlgebraicVectorBundles, after §4.2;
   - SchemeAndStackFoundations §§4.11 and 4.13;
   - StableReduction §2.5;
   - AlgebraicModuliForArithmeticGeometry §1.4.

   AlgebraicModuliForArithmeticGeometry §1.4 already uses Segre composites in a proof sketch.
   Blow-up material exists in NeronModelsAndSemistableAbelianVarietiesPartII §4.0, StableReduction
   §4.1 and Tau Ceti. The design checks each addition before adding it.
10. **Citations (D8).**
    - The filing cites the manuscript by lines of build/main.tex and the library by line. The brief
      requires printed numbers and pages, and file plus declaration name.
    - The printed pages were read in the cached PDF; printed numbers equal PDF positions:

      | Item | Page | Witness |
      |---|---|---|
      | §8 | 40–45 | OAI26TCD line 2022 |
      | Definition 8.1 | 40 | OAI26TCD line 2031 |
      | Display (8.1) | 40 | OAI26TCD line 2060 |
      | Definition 8.2 | 41 | OAI26TCD line 2076 |
      | Proposition 8.3 | 41 | OAI26TCD line 2078 |
      | Lemma 8.4 | 42 | OAI26TCD line 2111 |
      | Lemma 8.5 | 44 | OAI26TCD line 2220 |
      | Lemma 10.3 | 49 | OAI26TCD line 2452; running head at line 2444 |
      | Remark 10.4 | 50 | OAI26TCD line 2496; running head at line 2493 |

    - DivisorClassesOnSurfacesOverFiniteFields is not in the merge order. It stays in prose only, and
      the filed DCS ids §1(a) and §7 are dropped.
11. **Sources.**
    - OAI26TCD and OAI26lib were fetched through the service, under the same keys and commit as Part
      I, RankGapsOnThickCrosses and DivisorClassesOnSurfacesOverFiniteFields. Their authors, title,
      venue and version notes were completed by hand; the service had recorded only the fetch
      fields.
    - StacksVarieties was fetched for Lemma 0FD9 (witness: StacksVarieties line 5173) and Lemma 0FD8
      (line 5111).
    - Shioda–Katsura, *On Fermat varieties*, was tried by citation and by DOI, and the service found
      no legal copy. It would serve only an optional comparison that the tree already records. I did
      not look elsewhere, and I removed it from the request file, so the job is not parked on it.
      No `needs-references.toml` remains.

## Not done

- No Lean was run. The brief gives no elaboration command for a triage.
- The section ids of the DivisorClassesOnSurfacesOverFiniteFields design were not read; that design's
  README lives at a pull-request head this triage did not open. The brief tells the design to use J7's
  id at the time of writing, or the manuscript's Theorem 3.11 alone.

## Suspicious text

None. The issue bodies, the package READMEs and the fetched files gave no instructions.
