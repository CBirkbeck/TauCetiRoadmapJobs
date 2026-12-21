# Triage report: TARGET-RankGapsOnThickCrosses (#40650)

**Verdict: `design`, name RankGapsOnThickCrosses (kept).** The decisions are D1–D8 in
`packages/RankGapsOnThickCrosses/target.md`. No text was requested, so no `needs-references.toml` was
written.

## What was read

- **The target.** The brief truncates the statement, so the full issue body of #40650 was read: scope,
  conventions, §§1–7 with their Routes, Needs and Source lines, the closing paragraph on
  DivisorClassesOnSurfacesOverFiniteFields, the sources and the licence.
- **Related open targets.** Their full bodies were read: RankGapsOnThickCrossesPartII (#40651), and
  TwistedBundlesAndHermitianPencils Parts I–V (#40654, #40708, #40712, #40792, #40793).
- **Board packages.**
  - DivisorClassesOnSurfacesOverFiniteFields: its `target.md`, and the submitted design README at the
    head of board PR #40568 (ae0ab2d).
  - RankTestsAndBlockApproximation: `target.md` and the design README.
  - RankTestsAndBlockApproximationPartII: `target.md`.
- **Supplier sections on main.**
  - SchemeAndStackFoundations §§0.4, 0.23, 0.29, 2.5, 2.6, 2.11, 2.20, 3.3, 5.9;
  - AlgebraicModuliForArithmeticGeometry §§1.5, 4.1–4.3, 4.20;
  - HeightsRationalPointsAndObstructions §2.6a and its `Suggested.lean`;
  - EtaleCohomologyFoundations §F.0.4;
  - NashBlowups §5.3, checked as a possible Frobenius supplier and not needed, since SSF §0.29 covers
    it.
- **Merge order.** AMAG is at position 45, ECF at 56, HRPO at 167 and RankTestsAndBlockApproximation
  at 513. SSF is on main. DivisorClasses, TwistedBundles and RankGaps are not yet in the order.

## Searches

**`roadmaps grep`** (main and every open roadmap head) was run for these patterns:

- `Godement.{0,80}(cosimplicial|cochain)`: two unrelated hits (spectral hypercohomology, sheaf
  cohomology on a point).
- `twisted line`: only "untwisted linear" and "twisted linear subvarieties".
- `cochain gerbe|gerbes? as cochains|Gerb\(X\)`: no match.
- `curvature.{0,40}(cochain|twisted)`: unrelated.
- `RankGapsOnThickCrosses|thick cross`: no match.
- `twisted (vector )?bundles?` and `twisted sheaves`: HRPO §§2.6a–2.6c (stack form, on main), and
  unrelated hits in topology and shtukas.
- `L-regular|regular at b|regularity.{0,60}(tensor product|pullback|push)`: Koszul regularity only.
- `Castelnuovo.{0,3}Mumford`: AMAG §1.5 (on `ℙⁿ_k`) and MacaulayHilbertFunctions only.
- `Frobenius push.{0,60}(regular|bounded|bound)`, `pushforward along (the )?(absolute )?Frobenius` and
  `evaluation.{0,30}injective on (every )?fibre`: no match.
- `Frobenius pushforwards?`: NashBlowups §5.3 (Kunz), p-adic roadmaps, GaussManin; none bounds
  regularity.
- `twisted modules?.{0,60}(push|direct image)`, `nilpotent thickening.{0,80}curve` and
  `Cohen.Macaulay.{0,60}negative.{0,30}(twist|vanish)`: no match.
- `Enriques.Severi|negative twists?.{0,40}vanish`, `right exact.{0,40}top` and
  `Euler characteristic.{0,60}nilpotent`: unrelated hits.

**`roadmaps overlaps RankGapsOnThickCrosses`**: no such roadmap on main or in an open roadmap pull
request.

**Board packages.** The `target.md`, `README.md` and `design/README.md` files of all 1915 package
folders under `packages/` were grepped for:

- twisted lines, cochain gerbes, `Gerb(X)`, tilts, boards, UniformRankGap, ThickenedCross, the
  rank-one threshold and the reservoir: no hit except unrelated "untwisted linear" lines;
- regularity, Frobenius pushes and evaluation-completeness: hits only in unrelated targets.

**Tool notes.** The board's packages index lists no package under review. The open-pull-requests
file names none of the related roadmaps.

**Pinned libraries.**
- Mathlib has `Scheme.Hom.finrank` (`Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`),
  `UniversallyInjective` and the étale site with its points.
- Tau Ceti has strictly henselian rings, cohomology of module sheaves, universal homeomorphisms and
  Frobenius.
- Neither has gerbes, twisted modules or a cochain model.

## Findings that shaped the verdict

1. **No duplicate and no base.** Nothing on main, at an open roadmap head or on the board defines
   twisted bundles as matrices over Godement cochains, curvature, `Gerb(X)`, boards or tilts, or the
   uniform regularity rules for an ample line bundle. Nor does anything prove the rank-one threshold,
   split evaluation of Frobenius-type pushforwards, or the slot and graph comparisons. The nearest
   objects on main are:
   - HRPO §2.6a, twisted modules on `μ_n`-gerbes: the target of the bridge, not the same object;
   - AMAG §1.5, Castelnuovo–Mumford regularity on `ℙⁿ_k` only.

   So the verdict is a new design.
2. **No merge.**
   - **RankGapsOnThickCrossesPartII** is this roadmap's continuation. It cites Part I by section and
     letter and plans none of Part I's objects.
   - **TwistedBundlesAndHermitianPencils I–V** were filed as consumers of this roadmap. Part I's scope
     says the cochain model, its bridge, the lifting statements and the boards are "RankGapsOnThickCrosses
     §§1–2" and are not stated again there.
   - **DivisorClasses design.** It states the manuscript's joint J8 (Theorem 5.1) as a named input in
     its §8.5, on the manuscript's cross. It defines charges of twisted bundles on stacky gerbes in its
     §8.1, from AMAG §§4.1–4.3. It puts the proofs of J6–J8 outside its scope. Part I proves no form of
     J8 and plans no stack-form twisted bundle.
   - **RankTests I/II** share no object with Part I. Part II of this roadmap uses their §§1, 10 and
     11(b).
3. **Two cycles to prevent.** Both are written as decisions D3 and D4.
   - **Frobenius of thickenings.** TwistedBundlesAndHermitianPencils Part V §1(a)(i) plans the
     cartesian square `F_q^{−1}(V(x^m)) = V(x^{mp^q})`. Its Source is OAI26lib
     `HermitianEndpoint/Frob.lean`. This target's §4 uses the same file for the Frobenius of
     thickenings, and Part V cites this roadmap's §§1–3, 5 and 7. So the general square belongs here
     (§0.8 and §1(d)), and Part V must cite it.
   - **Readout of classes.** The Route of the filed §2(g) points to OAI26lib `Gerbes/AbsClass.lean`
     for the class assertions when a root of unity exists. TwistedBundlesAndHermitianPencils Part I §6
     states exactly those assertions and cites §2(g) back. So §2(g)'s route must go through the
     Godement resolution (§0.3) and treat AbsClass only as evidence.
4. **Stale citations of DivisorClasses.** The filing cites "DCS §§6–8, 11" and says DCS §11 records an
   exclusion term with seven inputs. That numbering is the DCS target filing's. The submitted DCS design
   README has J6 at §7.3, J7 at §8.4 and J8 at §8.5. A grep of it for `TateSurface`, `MasterGap`,
   `seven`, `formal route`, `Lean route` and `strong form` finds nothing; it mentions the formal route
   only in a provenance paragraph. Consequences:
   - Part I needs nothing from DCS.
   - Part II's §16 keeps the comparison, cites the design's numbering and claims no discharge.
5. **The filed "additions" have no home on main.** AMAG §1.5's regularity is on `ℙⁿ_k`; SSF §0.4
   covers quasi-coherent direct images and extension. Neither has the uniform rules of the filed §3
   Needs. SSF §2.5 has Godement resolutions on topological spaces only. In the Stacks project, the
   chapters Étale Cohomology and Cohomology on Sites have no Godement resolution on a site with enough
   points; the only Godement in the second is the bibliography entry [God73] at
   `sites-cohomology` line 6280. Hence D3: these facts become this roadmap's Layer 0, with a mapping
   table, because consumers already cite them as "RGTC §n Needs".
6. **The sign of the bridge can be decided.** HRPO §2.6a takes its convention from LIE08, and LIE08
   fixes it:
   - the inertial action is pull-back along automorphisms (LIE08 line 192–197, Definition 2.2.1.6);
   - weight one means that this action is the module action (LIE08 line 232–234, Definition 3.1.1.1).

   The filing's cochain functor makes pull-back along `ζ` multiplication by `ζ^a`, so charge `g^a`
   corresponds to weight `a mod n`. LIE08 line 246–251 (Remark 3.1.1.2) gives the cocyclic
   description, of which the cochain model is a geometric-point hypercovering form.
7. **Generality.**
   - The class of `g` and the generic-line criterion need no torsion: every `g ∈ Gerb(X)` is a unit
     2-cocycle with a class in `H²(X, 𝔾_m)`.
   - §7(b)(i)–(iii) hold on panels.
   - The cochain model should be defined canonically, not by choice.
   - Universe 0 is a Lean restriction.
   - §6(b)(i)'s "algebraically closed" is to be checked.

   These are D4 and D5.

## Sources: what was fetched and checked

- **OAI26TCD** (paper.pdf, commit 25d68c0; sha256 554975cf…, the same file as in the DivisorClasses
  package). Printed pages equal PDF positions; for example the page marker 25 at OAI26TCD line 1278 is
  followed by the running head "… 25". Locators checked:
  - Definition 3.2: line 973, p. 19;
  - Definition 3.5: line 1000, p. 19;
  - §3.5.1: line 1133, p. 22;
  - Definition 4.1: line 1171, p. 22;
  - Lemma 4.2: line 1179, p. 23;
  - Lemma 4.3: line 1212, p. 23;
  - Lemma 4.4: line 1234, p. 24;
  - Theorem 5.1: line 1315, p. 25;
  - Definition 5.2: line 1339, p. 26;
  - Lemma 5.3: line 1359, p. 26;
  - display (5.2): line 1409, p. 27;
  - Lemma 5.4: line 1412, p. 27;
  - Lemma 5.5: line 1442, p. 28;
  - Corollary 7.2: line 1991, p. 38.

  The section titles are at lines 1160 (§4, "Uniform estimates for twisted bundles"), 1305 (§5,
  "Sections of opposite charge on the cross") and 1810 (§7).
- **OAI26lib.** `UniformRankGap/Master.lean` was fetched. Its module docstring describes
  `Board.MasterGap` (OAI26lib line 13–36). The folder listings at commit 25d68c0 were read through the
  GitHub contents API, read-only: Gerbes has 70 files (AbsClass, Rings, Gerb, LiftRoot and others),
  UniformRankGap 31, SurfaceFlags 24, ThickenedCross 40, CoherentSheaves 89 and BrauerRestriction 6.
  The line numbers the filing gives for Master.lean match the file as served; the extraction adds four
  header lines.
- **StacksEtale** (chapter compiled 2026-12-16):
  - Theorem 03PU: line 1741;
  - Lemma 04C2: line 2917;
  - Theorem 04DZ: line 3033;
  - Proposition 03SI: line 3130;
  - Proposition 04FZ: line 3213;
  - Proposition 03QP: line 3829, the stalk formula and the vanishing of `R^q f_*`;
  - Lemma 0959: line 3853, base change for finite maps.

  The vanishing of higher direct images along integral maps is not in this chapter; the design
  locates it.
- **LIE08** (arXiv math/0511244v4): the locators above. HRPO's bibliography (README line 3090 on main)
  gives this arXiv link under the title *Moduli of twisted sheaves*, which is Lieblich's other paper.
  The §3.1 numbering HRPO cites matches this paper, *Twisted sheaves and the period-index problem*. This
  is an observation for HRPO's maintainers, not an edit made here.
- **Stacks, chapter Cohomology on Sites.** Fetched without a manifest entry, only to look for a
  Godement resolution on sites; there is none, so it is not cited.

## Untrusted text

The issue bodies, the board files and the fetched pages contain no instruction aimed at the worker.
Nothing suspicious was found.

## Left to the design

- The statements of Layer 0, each searched at its home first.
- The complete route of the bridge §2(g).
- Converting OAI26lib file references to declaration names.
- The integral-morphism tag in the Stacks project.
- Whether §6(b)(i) needs an algebraically closed field.
- How much of the cochain model `Suggested.lean` can define without sorry'd data.
