# TARGET-StefanichRings — triage report

**Verdict: design**, name **StefanichRings**, no base, no owner. The brief for the design job is
`packages/StefanichRings/target.md`. The cited works are recorded in `packages/StefanichRings/sources.toml`: five
entries, all certified (Gest, Ste23, RC26a, Mat16, Gai15). Nothing was missing, so no `needs-references.toml` was
written.

## What I read

- **The filed target.** Issue #31587 in TauCetiProject/TauCetiRoadmapJobs: its statement, exports, traps and sources
  are the brief's quotation, with nothing truncated.
- **PresentableNCategories** (board package; ported as draft pull request #5451; merge order 468):
  - `target.md` and the triage report;
  - the README's Summary, Conventions, Layers 1, 3–8, "Roadmaps that state cases of these results", Scope and
    ownership, supplier contracts, References;
  - `sources.toml`.
- **RationalAnalyticPrismatization** (main): Summary, How to read, Conventions, all of Layer 0 (§§0.1–0.5,
  Examples, Dependencies), Scope and ownership, and the *Needs* lines of the sections that use Layer 0 (§§2.2, 2.7,
  10.2).
- **EnhancedDerivedSheaves** (main): §E5:abstract.2, §E5:presentability.4, Layer E5:descent.
- **GeneralizedCohomology** (main): §2.11, the relative adjunctions and lax structures.
- **AnalyticStacks** (main): Conventions, §§0.8–0.10, 0.12, 1.2, 1.5, 2.5, 7.2–7.3, Scope and ownership, References.
- **MotivesAndAlgebraicCyclesPartII** (main), which `roadmaps overlaps` ranks near RationalAnalyticPrismatization:
  it has no Stefanich-ring or Gestalt content.
- **The sources**, in the worker's extractions:
  - Gest Lectures I (Theorems 1.8–1.9, Definitions 1.17–1.26), III (Definition 3.13, Remarks 3.14–3.16), IV
    (Corollaries 4.6–4.7, Theorem 4.8, Remark 4.9), V, VI, VII (Theorem 7.1, §7.2, Proposition 7.5, §7.4,
    Proposition 7.9), VIII with its appendix, and the bibliography;
  - Ste23: §1, Definition 2.1.1, §3.3, §5.4;
  - RC26a §2.5.1;
  - Mat16 §3.3;
  - Gai15: introduction and §§1.3, 2.

## Consolidation and duplication searches

- **Board.** The brief lists no other open target or design, so there is nothing to merge. `board/packages/` has no
  Gestalten, PresentableHigherCategories or other Stefanich-ring folder; StefanichRings is this job's own folder. The
  board-packages index lists no package under review.
- **Main.** No roadmap is named StefanichRings, Gestalten, PresentableHigherCategories, EnrichedCategoryTheory,
  HigherCategories or SixFunctorFormalisms. I checked top-level, nested and `Completed/`.
- **`roadmaps grep`** (all open heads and main; #5417, which carries most roadmaps unchanged, filtered out):
  - `Gestalt`: only RationalAnalyticPrismatization, AnalyticStacks (its scope line: Gestalten are outside it) and
    PresentableNCategories (#5451).
  - `Stefanich`: the same three.
  - `0-prim`, `n-suave`: only RationalAnalyticPrismatization and AnalyticStacks §7.3.
  - `1-affine` as a notion: only RationalAnalyticPrismatization. `1-affineness`, `Gai15`, `2QCoh` and `ShvCat`:
    no match anywhere.
  - `Grothendieck prestable`: only #2270 (InfinityCategoryTheory/PrestableInfinityCategories, open and contested).
  - `Tannaka`: Tau Ceti's group-scheme reconstruction (ReductiveGroups, TannakianCategories #3922,
    NonsymmetricTannakaReconstruction #3786). None of them covers Tannaka duality or affineness for geometric stacks
    or sheaves of categories.
  - `StRing` case-insensitively matches only "string"/"docstring" hits.
  - The case-insensitive `n-affine` search hits "non-affine" in unrelated roadmaps.
- **`roadmaps overlaps RationalAnalyticPrismatization`**: the only other pull request changing it is #5417 (meta).
  Its closest roadmaps are AnalyticStacks, MotivesAndAlgebraicCyclesPartII and PresentableNCategories; none plans
  Stefanich rings.
- **Duplicate?** No. RationalAnalyticPrismatization §§0.1–0.4 (main) state most of the filed content. But the
  operator's decision is to move ownership into this general Part, and RationalAnalyticPrismatization is to cite it.
  The target is also broader: arbitrary base A throughout, Lemma 6.15, Proposition 8.1(1), Proposition 7.5, the
  full ambidexterity statements, the rigidity definition, the 1-affineness export and two bridges. So it is
  `design`, with a coincidence table in target.md, as was done for PresentableNCategories.

  One genuine double ownership was found and resolved: **PresentableNCategories §5.3** already proves the existence
  of `StRing` as the colimit in `Pr^L_κ`, its limit and sequence descriptions, the fully faithful
  `CAlg(nPr) → StRing` (Gest Remark 3.14 at n = 1), and the initial and terminal sequences as Checks. That section
  says the Stefanich-ring roadmap "owns its name and further theory". target.md therefore defines `StRing` by
  citing §5.3 (correction 1).
- **Part II?** No. PresentableNCategories is not on main, and this target does not continue it in its own direction.
  It builds a new object, Stefanich rings and their maps, on it. The family's Parts have their own names
  (PresentableNCategories, StefanichRings, Gestalten), as the PresentableNCategories triage also decided.
- **Name.** StefanichRings is unused on main, in the open pull requests (`roadmaps list`, the 30-name scratch list)
  and on the board, apart from this folder.

## Why the corrections (summary; details in target.md)

1. **`StRing` existence and sequences.** These are PresentableNCategories §5.3, read in the board package README; see
   above.
2. **Descendability.** The notes' only use of the notion is Mathew's descendability of `f_{0,*}(1)` in a stable
   `O(X)_1`:
   - Gest Corollary 8.15 (Gest line 2881–2882): "Assume that O(X)_1 is stable, and f_{0,*}(1) ∈ O(X)_1 is
     descendable";
   - Corollary 8.16 (Gest line 2894–2895);
   - the proof of Proposition 8.4 (Gest line 2678);
   - Lectures IX–XIII (Gest line 2924, 4487, 4564).

   Searching the extraction for "descendab" finds nothing else. So there is no non-stable descendability to define.
   The surjectivity corollaries belong to Gestalten (effective epimorphisms), and the export becomes a bridge to
   EnhancedDerivedSheaves §E5:descent.
3. **1-affineness.** Ste23 is set in Grothendieck prestable and abelian categories:
   - Construction 3.3.1 (Ste23 line 1540–1548) builds `Φ_X : Mod_{QCoh(X)^cn}(Groth_comp) → 2QCoh^{PSt_comp}(X)`;
   - Theorem 3.3.2 (Ste23 line 1549–1552) proves it is an equivalence for quasi-compact geometric stacks with
     quasi-affine diagonal;
   - Theorem 5.4.2 (Ste23 line 2475–2478) is the abelian version with affine diagonal.

   These are not statements about Stefanich rings or `Pr^L_κ`. Gest cites Ste23 only for Tannaka duality (Theorem
   1.9, Gest line 149–152), which is out of scope as filed. Gest Warning 6.8 (Gest line 1892–1896) says the
   literature's 1-affineness (Gai15) is a statement at the level of 2-categories only, while the notes ask it at
   all levels. Gai15's definition (Gai15 line 527, Definition 1.3.7) is for DG categories. So export (i) keeps the
   notes' notion and the notes' results (Lemma 6.15, Proposition 8.1(1), Warnings 6.7–6.8, §§8.2–8.5). Ste23 and
   Gai15 are compare-only.
4. **Proposition 8.1(2) moves to Gestalten.** Its proof starts "By Corollary 8.14, the map h : Y → Y′ is surjective"
   (Gest line 2571–2572). Corollary 8.14 assumes f "n-prim, and eventually suave" (Gest line 2840–2841), a hypothesis
   Proposition 8.1 does not print (Gest line 2566–2568). The Lecture VIII convention works in the n-étale slices
   (Gest line 2514–2518).

   Part (1) uses only Lemma 6.15 (Gest line 2570) and stays here. The section for Lemma 6.15 is the projection
   `Y ×_X Y → Y`, a base change of f.
5. **Proposition 7.5 is owned here.** The notes announce it as the suave analogue of Proposition 6.10(ii), "but it
   deals with limits rather than colimits" (Gest line 2141–2143). It concerns n-suave A-algebras only (Gest line
   2358–2363). Theorem 7.1, Theorem 7.7 and Corollary 7.8 (étale slices) stay with Gestalten, as filed.
6. **The projective-line clause.** The first sentence of RationalAnalyticPrismatization's Layer 0 Examples includes
   the projective line. Its §0.4 Check for the projective line (Gest §8.8, Gest line 2604–2611) argues by a cover by
   four copies of `A¹ × A¹`, which is locality on the target (Gest Proposition 7.9, Gest line 2479). It is also
   "a pushout of 1-étale Gestalten", which is Corollary 7.8. So that clause goes to Gestalten with the rest of §0.4
   that the filer leaves there.
7. **Gest Lectures IV–V** (Stefanich rings of fpqc stacks) were assigned by nobody. PresentableNCategories' target
   named "the categories nPr_A of an E∞-ring" for "StefanichRings and Gestalten". They rest on fpqc descent:
   - Theorem 4.8, Gest line 1162–1164, "essentially due to Mathew";
   - Remark 4.9, Gest line 1165–1172, which shows that descent in `Pr^L` and in `Pr^L_κ` differ;
   - Corollary 5.5, Gest line 1676–1678, a functor commuting with countable colimits and finite limits, the
     analogue of transmutation's Corollary 9.8.

   They are assigned to Gestalten as boundaries. This Part needs only Gestalten presented as colimits of affines,
   whose rings are levelwise limits (Gest line 1826–1827: "Limits of Stefanich rings are easy to compute, as they
   are just limits at each level").
8. **Checks the notes assert without proof.**
   - `⋃ Aⁿ` not n-affine: Gest Remark 5.6 says "we will later see" (Gest line 1700–1702). The phrase
     The only other occurrence of "infinite-dimensional" in the extraction (Gest line 170) is about vector spaces, so
     the claim is never proved. target.md asks the
     design to justify it or use Gest §8.5's `⊔ B^{n+1}(ℤ/2)` (Gest line 2545–2560), which is proved.
   - The de Rham claim: Gest line 1968–1970.
   - `∗ → B²G_m` 1-affine: Gest line 1888–1891.
9. **Bridge locator.** RC26a Remark 2.5.2(2) (RC26a line 911–918) states the compatibility with Gest Definition
   6.16 for 1-affine Gestalten over V. Remark 2.5.2(3) (RC26a line 919–925) gives 1-proper, 0-prim and 0-proper for
   κ-presented maps. Remark 2.5.2(1) (RC26a line 906–910) gives the duality between `f_!` and `f^*` that reconciles
   the two 0-suave definitions. RC26a's 1-étale uses the diagonals `Y → Y^{Sⁿ/X}` (RC26a line 901, footnote 8 at
   RC26a line 932); target.md asks the design to identify these with Gest's iterated diagonals.
10. **`Pr^L` versus `Pr^L_κ`.** AnalyticStacks' Conventions define `Pr^L_V = Mod_V(Pr^L)` with all presentable
    categories (AnalyticStacks README, Conventions, "Higher categories"), so its §0.12(d) is a `Pr^L` statement.
    §7.3 instead uses `Mod_V(Pr^L_κ)`. Hence the comparison of 1-affineness with §0.12 is compare-only (Gest Remark
    4.9).

## Sources: what I verified (witness lines are positions in the worker's extractions)

- **Gest** (author page, `--licence-class author-page --authors "Peter Scholze"`; sha a993f882…, the same file as
  PresentableNCategories' entry). Printed page = PDF page (running heads checked). Every locator in target.md was read:

| Result | Page | Witness |
| --- | --- | --- |
| Definition 1.26 | 14 | Gest line 399 |
| Definition 3.13, Remark 3.14 | 28 | Gest line 959, 964 |
| Theorem 4.8, Remark 4.9 | 33 | Gest line 1162, 1165 |
| Remark 5.6 | 46 | Gest line 1696 |
| Definition 6.1, unit, maps, footnote 17 | 47 | Gest line 1712, 1717, 1721–1738, 1742 |
| Proposition 6.2 | 47–48 | Gest line 1740–1753 |
| Lemma 6.3; Proposition 6.4; κ-change remark | 49 | Gest line 1791, 1808, 1819–1823 |
| §6.2 (levelwise limits, spectrification) | 50 | Gest line 1826–1860 |
| Definition 6.5 | 50 | Gest line 1862 |
| Proposition 6.6, Warnings 6.7–6.8 | 51 | Gest line 1878, 1888, 1892 |
| Definition 6.9, Proposition 6.10 | 52 | Gest line 1944, 1952 |
| de Rham claim | 53 | Gest line 1968–1970 |
| Definition 6.12 | 54 | Gest line 2057 |
| Propositions 6.13–6.14, Lemma 6.15 | 55 | Gest line 2061, 2081, 2096 |
| Definition 6.16, Remark 6.17 | 56 | Gest line 2115, 2133 |
| Proposition 6.18 | 57 | Gest line 2147 |
| Definition 6.19, Propositions 6.20–6.21 | 58 | Gest line 2214, 2216, 2225 |
| Lemma 6.22 | 59 | Gest line 2252 |
| paragraph after Theorem 7.1 (κ) | 60 | Gest line 2270–2273 |
| Proposition 7.5 | 62 | Gest line 2358 |
| Corollary 7.8 | 64 | Gest line 2431 |
| §7.4, Proposition 7.9 | 65 | Gest line 2472, 2479 |
| §§8.1–8.5 | 66–67 | Gest line 2520, 2522, 2528, 2539, 2545 |
| Proposition 8.1, §8.6 | 67 | Gest line 2566, 2582 |
| §8.8 | 68 | Gest line 2604 |
| §8.10, Proposition 8.4 | 69–70 | Gest line 2671, 2676 |
| Corollary 8.14 | 74 | Gest line 2840 |
| Corollaries 8.15–8.16 | 75 | Gest line 2881, 2894 |

  The filed locators agree with RationalAnalyticPrismatization's, with one refinement. "§8.1, §8.2, §8.6" are the
  unnumbered subsections of Lecture VIII, distinct from Propositions 8.1–8.16. RationalAnalyticPrismatization's
  "Gest line N" witnesses are translated in target.md into printed pages and section numbers.
- **Ste23**: arXiv:2311.04515v1, open repository. arXiv lists only v1 (abstract page checked 2026-12-11) and no
  journal reference. Printed page = PDF page (running head at Ste23 line 1530 shows 37). Theorems 1.0.3–1.0.5 at
  Ste23 line 88, 122, 140; Definition 2.1.1 at line 290; Theorem 3.3.2 at line 1549 (p. 37); Corollary 3.3.5 at line
  1569 (p. 38); Theorem 5.4.2 at line 2475 and Corollary 5.4.4 at line 2488 (p. 59).
- **RC26a**: arXiv:2512.24967v3, open repository; the key and version AnalyticStacks uses. Definition 2.5.1 at RC26a
  line 897, Remark 2.5.2 at line 906, Lemma 2.5.3 at line 928, all on p. 19.
- **Mat16**: arXiv:1404.2156v2, open repository; the key and version AnalyticStacks uses. Definition 3.18 at Mat16
  line 933, Proposition 3.20 at line 948.
- **Gai15**: arXiv:1306.4304v4, open repository. Definition of 1-affineness in §0.2.4 (Gai15 line 187) and Definition
  1.3.7 (Gai15 line 527, p. 13); Theorems 2.1.1, 2.2.2, 2.2.6 at Gai15 line 623, 628, 641 (p. 15). The published
  version (Contemp. Math. 643) was not compared; the manifest cites the arXiv numbering.
- **Manifest keys.** The service first recorded Ste23 and RC26a under provisional keys. Before writing anything else
  I renamed them in this new manifest to Gest's own label `Ste23` and to AnalyticStacks' key `RC26a`. No work has
  two keys.

## Pinned libraries

At the pins, Mathlib and Tau Ceti have no Stefanich, `StRing`, Gestalt, κ-compact-object, presentable-∞-category or
descendability declarations (grep of both trees). Tau Ceti's `AlgebraicTopology/Quasicategory/` has quasicategories,
`SSet.catInfty`, `SSet.spaces`, cardinal-filtered colimits and ∞-operads only, as PresentableNCategories found. So no
headline is expected to be statable. target.md asks the design to check this and to say so in the Suggested.lean
header.

## Untrusted text

Nothing in the issue, the READMEs or the fetched papers asked for any action outside the job.

## Files written

- `packages/StefanichRings/target.md`
- `packages/StefanichRings/sources.toml`
- `packages/StefanichRings/reports/TARGET-StefanichRings.md`
