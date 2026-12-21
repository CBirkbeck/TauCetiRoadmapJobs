# Triage report: TARGET-ResolutionInPositiveCharacteristicPartV (board issue #40705)

**Verdict: `part-ii`**, name ResolutionInPositiveCharacteristicPartV, base ResolutionInPositiveCharacteristic. The brief is `packages/ResolutionInPositiveCharacteristicPartV/target.md`. Its manifest is `packages/ResolutionInPositiveCharacteristicPartV/sources.toml`, with one certified entry, OAI26lib. No references request is filed.

## What I read

- **The whole filed text.** `packages/ResolutionInPositiveCharacteristicPartV/filed.md`: §§1–7, Why it matters, Known sources and Licence class.
- **The family's other parts.**
  - Part I's accepted design: `packages/ResolutionInPositiveCharacteristic/design/README.md`, Conventions, Layers 3 and 5, Downstream consumers, Scope and ownership, and the LocalUniformization §2.6 contract. Also Part I's triage brief and manifest.
  - Read-only from board issues: Part II (#40703, claimed, no file on the board yet), Part III (#40707), Part IV (#40713), Part VI (#40830) and Part VII (#40831). I read the sections of Part II that this part uses (§§1–3, 4–5 with the p-basis addition, 7–11) and the parts of III, IV, VI and VII that mention Part V, the Cartier files, or semilinear algebra.
- **Suppliers on main.**
  - DerivedDeRhamCohomology §0.23;
  - PurityForFlatCohomology §§5.6–5.10 and its heading list;
  - ConeComplexesAndSubdivisions §§3.1–3.3;
  - NashBlowups §§5.1–5.3 (named in Part II's addition).
- **The merge order.** DerivedDeRhamCohomology 33, PurityForFlatCohomology 256, ResolutionInPositiveCharacteristic 461, ConeComplexesAndSubdivisions 492. Parts II–VII are not placed.

## Searches

- **`roadmaps grep`** over main and the 415 open roadmap pull requests. The regexes were `Cox frame`, `ample monomial`, `ample degree`, `ample presentation`, `anchored frame`, `active lattice`, `conflict count`, `resolving centre|resolving center`, `marked algebra`, `valuation family`, `Cartier frame`, `Cartier expansion` and `p-basis of a ring|p-bases of rings|p-basis of R`.
  - These had no match: Cox frame, ample monomial, anchored frame, active lattice, conflict count, resolving centre, Cartier expansion and p-bases of rings.
  - The rest matched only unrelated uses:
    - "ample degree" of a divisor class in AlgebraicGromovWittenTheory and AnalyticToricGeometryPartII;
    - "ample presentation" of a line bundle in HeightsRationalPointsAndObstructions;
    - "marked algebra" used for unrelated objects in AbelianSurfacesModularity;
    - the "aic valuation family" in ArcTopologyAndDescent;
    - "Cartier frames" of toric divisors in AnalyticToricGeometryPartII and of de Rham classes in GaussManinAndKatzPCurvature.
- **`p-basis|p-bases`.** Only fields and valuations: DerivedDeRhamCohomology §0.23, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, NashBlowups §5.2 and a few number-theory roadmaps. There is no p-basis of a ring and no "few elements generate over the p-th powers ⇒ regular" statement.
- **`semilinear`** with finite fixed field, semilinear operator and Cartier operator variants. The hits are Galois descent (BelyiMaps), Katz's fixed basis (PurityForFlatCohomology §5.6), Cartier operators on power series (PadicMeasuresIwasawaAlgebras) and Lang's theorem (reductive groups). None states the finiteness of saturated subspaces.
- **`roadmaps overlaps PurityForFlatCohomology`.** No open pull request changes it, and no open id collides. `### 5.11` is free at every open head, and no board package has an addition to PurityForFlatCohomology.
- **Board packages.** `board-packages-index.txt` lists no package under review. `packages/` has ResolutionInPositiveCharacteristic and this folder only, and no `additions/` touch PurityForFlatCohomology.
- **Pinned libraries.**
  - No p-basis of rings in Mathlib or Tau Ceti; the `pBasis` hits are in unrelated graph and dynamics files.
  - No frame or ample-monomial structure.
  - Tau Ceti has `TauCeti.formallySmooth_of_isRegularLocalRing` (RingTheory/RegularLocalRing/Smooth.lean) and `TauCeti.IsRegularLocalRing.of_formallySmooth` (RingTheory/Smooth/Regular.lean), which Part I 3.4 uses, and `TauCeti.Toric.Fan.starSubdivisionAlong` (cited by CCS §3.3).

## Findings and why the verdict

1. **No duplicate.** Nothing on main, at an open head, on the board or in the libraries states the theory of §§1–6 or the headline. The closest objects are listed below; each is a comparison, not an owner.
   - CCS §§3.1–3.3: multiplicity, the index formula, and star subdivisions at lattice points. A subdivision along a ray with q > 1 is a star subdivision at a rational point, read in coordinates on the character side.
   - DerivedDeRhamCohomology §0.23: fields only.
   - PurityForFlatCohomology §5.6: an algebraically closed field and one bijective Frobenius-semilinear map.
2. **No merge.**
   - *Part II.* Part II states the headline as a named statement (its §9), with "route: Part V" written in its §§9 and 11. Part V proves it. The relation is supplier and consumer, not two plans of one theory, and the filer separated them deliberately.
   - *Part III.* Its filing says, in "Not in this entry", that S/CartierFrame/{Adaptation, Expansion} are Part V §2(a′), (a). It hands everything in S/CartierFrame/Filtration.lean and S/DegreeFiltration.lean to this part except the stable subspace of its §11(i), which serves Part V §2(a). The one shared fact is a single lemma, recorded as decision P4.
   - *Parts IV, VI, VII.* They concern defect fields, frames with wound reduction and the Abhyankar step; no shared object.
   - *DivisorClasses.* It touches the family only through Part I.
   - *Every other open target and design.* None concerns resolution, valuations, toric combinatorics or p-bases.
3. **`part-ii` rather than `design`.** The target continues the family in the same direction and starts where Part II stops. The family convention takes Part I as the base, as for EntireCurvesAndGeneralTypePartII–IV and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, whose bases were also not yet on main.
4. **Generality** (decision P2). The filed headline is already general: all perfect fields of prime characteristic, any transcendence degree, no special primes. Four sharpenings are recorded:
   - (a) K essentially of finite type over k is automatic for a marked algebra. OAI26lib G/AffineResolution.lean, extraction lines 64–66 (file lines 60–62), derives it from A finitely generated with fraction field K. T5 and T6 drop it, and T1 keeps it as filed with a Check.
   - (b) The frame combinatorics is stated in the Lean for an arbitrary set of points and values in any linearly ordered ℚ-vector space. In G/Cox/Refinement.lean, extraction lines 100–106 (file 96–102), `Frame.exists_ample_refinement` assumes `[AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Module ℚ Γ]` and `v : X → J → Γ`. T3 is stated so.
   - (c) The spanning set of §2(a′) does not depend on the value group, and the Lean's private lemma handles any monotone max-recurrence: S/CartierFrame/Adaptation.lean, extraction lines 31–39 (file 27–35). T7 is stated so.
   - (d) Only §§2 and 6 use p and perfectness.
5. **The filed addition A-PFC.** It is placed as a new section, PurityForFlatCohomology §5.11 (P3), not as a rewrite of §5.6, which states something else.
   - Its three clauses were read in lean/OAI/LinearAlgebra/Semilinear.lean: extraction lines 38–42 (file 34–38, `finite_equivariant_maps`), 93–96 (file 89–92, `finite_saturated_subspaces`) and 190–196 (file 186–192, `exists_finite_cover_of_chains`).
   - The hypotheses there are σ surjective with finite fixed field. ι is arbitrary for finiteness and finite for chains.
   - I checked the statement by hand on σ = Frobenius of 𝔽̄_p acting on 𝔽̄_p². Exactly p + 3 subspaces are saturated, and the line through (1, a) is saturated exactly when a ∈ 𝔽_p. Finiteness of the fixed field is needed: σ = id over an infinite field gives infinitely many.
6. **Locators.** All 24 Lean files the filing cites (G/AffineResolution.lean among them) and history.md were fetched at commit 25d68c0 through the sources service (author-page). The history.md extraction, line 9 and following, shows this commit is the December 19, 2026 update that adds family 386. The declaration locators I checked agree with the filing; extraction line N is file line N − 4.

   | Declaration | File | File line | Filing's range |
   |---|---|---|---|
   | `exists_anchored_presentation` | G/ValuationFamily/ScalarPresentation.lean | 142 | — |
   | `exists_anchored_presentation_of_idealValues` | G/ValuationFamily/ScalarPresentation.lean | 62 | — |
   | `admitsScalarBounds_of_frames` | G/ValuationFamily/CartierExpansion.lean | 116 | 98–185 |
   | `AmplePresentation` | G/Center/AmplePresentation.lean | 34 | — |
   | `exists_of_anchored` | G/Center/AmplePresentation.lean | 52 | — |
   | `exists_saturated_blowup` | G/Center/Blowup.lean | 225 | — |
   | `formallySmooth_and_isMonomial` | G/Center/Resolution.lean | 127 | — |
   | `resolves_boundary` | G/Center/Resolution.lean | 164 | 162–173 |
   | `exists_frobenius_generators` | G/Center/FrobeniusGenerators.lean | 236 | — |
   | `Frame.exists_ample_refinement` | G/Cox/Refinement.lean | 96 | 31–117 |
   | `Frame.FullRank.exists_ray_decreasing_indexPair` | G/Cox/LatticeIndex.lean | 306 | 269–311 |
   | `exists_subdivision` | G/Cox/Subdivision.lean | 96 | 28–200 |
   | `exists_adapted_spanning_set` | S/CartierFrame/Adaptation.lean | 94 | 27–133 |
   | `exists_monomial_expansion` | S/CartierFrame/Expansion.lean | 89 | 48–136 |

   The composite of T1 is applied at G/AffineResolution.lean file lines 65–67 (extraction 69–71), in the order the filing gives. The Mathlib comparison the filing mentions is the docstring at G/Cox/LatticeIndex.lean file lines 89–91 (extraction 93–95).
7. **Section translation** (P6). The filing cites Part I by its filed numbering. In Part I's accepted design:
   - filed §5(b) is LocalUniformization §2.6, Part I's addition *blow-up points*;
   - filed §5(c) is 3.4, with SchemeAndStackFoundations §4.26 for the monomial clause;
   - filed §5(f) is 3.4.

   Part II has no design yet, so its numbers are provisional.

## What could not be done, and what the design must watch

- Part II's design does not exist yet. Every Part II locator in the brief is its filed number. T1's formal type is Part II's proposition, so this design should follow Part II's or keep a coordination note (Risks).
- The p-basis addition (Part II's) and Part I's additions are not merged. Design reviews of Part I looped on "undelivered supplier additions". The brief asks for the PurityForFlatCohomology addition in full under the supplier contracts, and for the layer form on *Needs:* lines.
- No source is missing or paywalled, so `needs-references.toml` was not written.

## Untrusted text

The filed text, the board issues of Parts II–VII, the roadmaps and the Lean files contained no instruction addressed to the reader. Nothing was flagged as suspicious. I opened the board issues with read-only `gh issue view`; I made no GitHub writes.
