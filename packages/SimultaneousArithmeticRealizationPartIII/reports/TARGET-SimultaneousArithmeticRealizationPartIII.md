# Triage report: TARGET-SimultaneousArithmeticRealizationPartIII (board issue #41549)

**Verdict: part-ii.** Name SimultaneousArithmeticRealizationPartIII, base
SimultaneousArithmeticRealization. The brief is
packages/SimultaneousArithmeticRealizationPartIII/target.md. Everything could be settled with the
texts at hand, so no references request was filed.

## What I read

- **The filing.** The whole filed text (packages/SimultaneousArithmeticRealizationPartIII/filed.md):
  - Scope, Deep terms and statuses;
  - "Owned elsewhere", Notation and the Reel vocabulary;
  - §§1–17;
  - "why it matters", sources and licence.
- **Sibling filings.** The filed texts of Parts I (#41546), IV (#41550) and V (#41551), read-only
  from their board issues with `gh issue view`. Part II's filing and brief I read from its triage
  commit on the board branch chris-x64/TARGET-SimultaneousArithmeticRealizationPartII.
- **Other open targets.** The issue texts of every open target in the brief's list that has no
  board file and lives in the same library, read-only:
  - ObstructionToMixing I–III;
  - InterpolationAtRetainedPlaces I–V;
  - GlobalAndLocalRegisters;
  - RestrictionSpacesOfStations;
  - SamplingFromExpandingNets;
  - HyperfiniteLengthCategories;
  - InternalWeakCurves;
  - ExtractionOfGaussianFlags;
  - VerticalFluxReduction;
  - RestrictionToSynchronizedIntervals;
  - the elliptic-curve, ambient-abelian-variety, small-section and local-different targets;
  - DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

  I scanned these for this part's library files and objects.
- **Board briefs.** The triage briefs of the board designs this part names:
  - PressureLawsAndTaggedPacketsPartIII (#42514) and PartIV (#42520);
  - ActivationOfProjectedProducts (#42699) and PartII (#42698);
  - SimultaneousFeasibilityOfPrices (#42751) and PartIV (#42772), for their mentions of this part;
  - ActivationOfProjectedProductsPartV (#42753), for its mention of this part.

  Where a boundary needed it, I also read their filed texts: APP I §§2, 6, 7, 14; APP II §§3, 8,
  10, 13; PL-III §9; PL-IV §§2–3.
- **PressureLawsAndTaggedPackets.** README at the head of pull request #7656, read with
  `roadmaps show`: 1.1, 1.3–1.5, 1.9, 2.1, 2.3, 2.4, 2.9, 2.10 and Conventions.
- **On main.** ConvexAnalysisAndDuality 1.4: Farkas' lemma, with the declaration
  `exists_nonneg_mulVec_eq_iff`.
- **Libraries.**
  - Tau Ceti: Matrix.exists_nonneg_mulVec_eq_iff (Geometry/Convex/Cone/Farkas.lean).
  - Mathlib: geometric_hahn_banach_compact_closed and geometric_hahn_banach_closed_point
    (Analysis/LocallyConvex/Separation.lean); ZMod.valMinAbs_spec (Data/ZMod/ValMinAbs.lean).
    All are present at the pins.
- **Board state.** The merge order, the board index (no package under review) and the open pull
  request list.
- **Sources,** through the sources service:
  - OAI26TSF, paper.pdf at commit 25d68c0;
  - OAI26lib, with key file EllipticRank/LEX/Coin.lean, plus 22 files fetched into a scratch
    manifest, so that the package manifest keeps one OAI26lib key.

## Consolidation (step 0)

I compared the target by object with every open target and design listed in the brief. No merge.

**The SimultaneousArithmeticRealization parts.** Each restates different library files.
- Part I: Gate/Hop, Housing, ANG/SKU.
- Part II: Flow/Pack, Pi; Gate/Ord, Lesson, Drum, Move, Wave, Song.
- Part IV: Gate/Ord/{Cut, Double, Grade, Pool, Ramp}, Lesson/{DPI, Triangle}, Gate/Tag/{Line,
  Competition}.
- Part V: Hinge, Trip, Encore, Gate/Tag/{Seal, Print, Poster, Pass, Ink}.
- This part: LEX/{Graft, Multi, Glance, Blank, Mirror, Print, Issue, Parquet, Pairing, Coin, Cash,
  Cast, Tint, Refine}; ANG/{Haze, Shade, Shaded, Grazes, Dye, DyeTheorem, Inherit}; ANG/Paint;
  ANG/Raw/Short; ANG/Spill; ANG/Mask; Gate/Tag/{Preserve, Start, Room}.

There is no overlap. Part IV mentions LEX/Cash.lean:51, 63 "cited by locator for single steps,
not restated", and those are this part's §4(d).

**ActivationOfProjectedProducts I.** Its brief, under Boundaries, says: "The realization belongs to
SimultaneousArithmeticRealization Part III §4 (target #41549) … They stay out." Its filed §14,
items 8 and 10, say the same.

**ActivationOfProjectedProductsPartII.**
- Its brief, under Boundaries, says: "Haze, Shade, Dye, Paint and Spill are
  SimultaneousArithmeticRealization III."
- Its §10(c)–(d) sandwich separates sectors by a face at vertical 1. §8(b) here separates compact
  slices with offsets, by Mathlib's strict separation. These are different statements.

**PressureLawsAndTaggedPacketsPartIV.**
- It owns the §2 definitions: reels, rolls, stocks, stations, credits and tightness, watching,
  estates and traffic (its G4, G5).
- Its filed §2 contains no promotion, scripts or extensions. I checked by grep: "script" there
  means "description", and "upgrade" occurs only in the route of §3(d).
- So the reel vocabulary splits as in G4. Traffic follows SAR II's G3.

**PressureLawsAndTaggedPacketsPartIII.**
- Its filed §9(b) restates W/Tag.lean:77–172 (the tag rule).
- The lemma Tag.subcell, at W/Tag.lean:175, is not in its filing. This part's §5(e) restates it,
  hence G5.

**Every other open target or design.** I found only homonyms:
- "shade" in VerticalFluxReductionPartII, where a shade is a paint;
- "wash(d, s)" in InterpolationAtRetainedPlacesPartIV;
- "costume" and "lit" in unrelated filings;
- PL-IV's filed mentions of DT/Graft.lean and RC/Cash, which are other folders;
- SFP I's PR/Blank.lean and SFP III's TestCast.lean, also other folders.

## Planned already? (step 1)

**`roadmaps grep`** (READMEs on main and at every open head). I searched for: live signal,
realization of a signal, multi-scale attachment, cash-out, haze or hazy, dye theorem or property,
shaded or shade of, minting, pallet, initial supply, starter pile, washed by, costume, grazing,
echoes, promotion of, scripted over, spillage, peeling, broadening.
- No match in this sense.
- Hits were homonyms only: graft (#4629 family), haze (#1813, #2772), shade (#6785), peeling
  (OrthogonalFactorization, IntegerHullsAndChvatalGomoryCuts, GrowthFragmentations, …), promotion
  (InfinityCategoryTheory/Straightening, TableauAlgorithms).

**`roadmaps overlaps SimultaneousArithmeticRealizationPartIII`.** No roadmap of that name exists, so
the name is free. The open pull request list and the board have no package of that name except
this one.

**Mathlib and Tau Ceti** have none of the objects. They have the three Mathlib lemmas the filing
names and Tau Ceti's Farkas lemma.

The target is therefore not a duplicate.

## Part II or new roadmap (step 2)

This is a filed part of the five-part family. It continues Parts I–II in the family's direction:
Parts IV and V cite it, and it cites Parts I and II. By the board's convention the Base is Part I.

## Corrections and why

- **G1 (ids).** I built the table from the issue texts.
  - SAR IV cites §4(a), (b), (d); §7(c); §12(a); §13(a), (b); and §16(b) in its Scope.
  - SAR V cites §7(b), (c); §8; §9, (a), (b); §11(b), (c); §12(c), (d); §13(b), (c); §16(b).
  - Parts I and II cite §16(b) in their Scope only.
  - In SAR V, "Part III §§2, 5–7" and "§§7–9" are SFP III and PL-III. I excluded them.
- **G2 (supplier ids).** These follow the schemes of the suppliers' triages: PL-II G1, PL-III G1,
  PL-IV G1, APP I G1, APP II G1 and SAR II G1/G2.
  - PL §5(b) is PL 2.3 (Grading, with blocks).
  - PL §5(c) is PL 2.4 (Angular: flankFee(n) = (1 + n₁/‖n‖)/2, and the wall clause). I read both
    at the head of #7656.
- **G3 (traffic).** SAR II's brief, G3, says that SAR III's "the traffic of a kit (Part II §4(b))"
  moves to PL-IV §2 and §3(a). I apply that to every "Part II §4(b)" here.
- **G4 (reel vocabulary).**
  - The objects in PL-IV's §2 list are cited.
  - e(x) and H_x are the slope of PL-IV §2 and APP II §3(d). APP II's filed §3(d) defines
    H_x(f) = price_cold(record(core(1), f)), and APP I §2(a) states the identity of slopes.
  - The remaining calculus (promotion, upgrade, scripts and plays, scripted reels, extensions,
    duets, inlets of products, forward worlds of an estate) lives in DT/Flight, Support, Extension,
    Ready, Traffic and Estate. I listed DT/Extension.lean's declarations: Extension at file line
    25, Script at 94, Play, OpenScript, Scripted at 109, Scripted.extension at 194.
  - Two triages already asked PL-IV for a "calculus of reels" clause: APP II (G3) and SAR II (G4).
    This is the third such request. The fallback is a new clause §1(o) here.
  - SAR II's routes name "scripted" only inside T2 steps (its filed §4(c)), so the fallback creates
    no cycle.
- **G5 (Tag.subcell).** OAI26lib W/Tag.lean, extraction lines 179–187 (file lines 175–183):
  `Tag.subcell` uses `PrismAPI.fine v 0 1` and `mem_branch_self`. These are PL-III §7 (fine) and
  §9(a) (branch kernels), right after `tagRules` (extraction line 176). PL-III's filed §9 ends its
  W/Tag.lean range at 172, so the lemma is unowned there.
- **G7 (credit floor).** In OAI26lib LEX/Blank.lean, extraction lines 22–37, `Credit.floor` uses
  only `h.le` (in the induction base) and `h.tight`. Superadditivity and nonnegativity, the other
  fields of a credit, are not read. I checked the route by hand.
  - Induction step: r + (n·r + m(z)) ≤ r + B(n·x + z) ≤ B((n + 1)·x + z), by the hypothesis at
    n·x + z.
  - Then tightness: n·r + m(y) ≤ B(n·x + y) < n(m(x) + ε) + m(y).
  - Negative control: B = 0, m = −1, r = 0 on ℕ satisfies everything except tightness, and the
    conclusion fails.
- **G8 (unconditional headlines).** PL-III proves PrismAPI (§8) and WAPI (§9(d)), by its brief.
  PL-IV's triage G7 added unconditional corollaries in the same way. Only the two headlines that
  Parts IV–V take are required: the dye property and the initial supply. Their library forms carry
  `[WAPI] [PrismAPI]`: DyeTheorem.lean, extraction lines 54–56, and Mask/Initial.lean, extraction
  line 26.
- **G9.** Optional:
  - §1(a) for any prepending-invariant filter: PL-IV's G4 takes the horizon as a parameter.
  - §8(b) for polyhedral cones.
  - §6(d) needs nothing new: Mask/Broad.lean `broaden` (extraction line 84) is stated for
    rect 0 (2u), and §6(c) is already the general form.
- **G10 (Galois).** The tag rule (PL 2.1) and PrismAPI's clause fine take K Galois. So §§5(e), 7(c)–(e),
  8(d), (f), 9(b), 11 and 12(c)–(d) need it, and DyeTheorem.lean has `[IsGalois ℚ E.K]`. SAR II's
  G10 found SAR II free of it and asked Part I to consider separating it. Part I needs to know that
  this part uses it.
- **G11 (homonyms, letters).** All are taken from the filing and the siblings' texts.
  - space(t) in §15 is "the studio of t at D = Z = 1", whereas Part I §9 defines
    space(r) = spaceAt(n, Z(r)).
  - In §11(a) the fee is written "D/Z" while Z is also the rectangle.
- **G13 (checks).** Done by hand:
  - §6(a), Farkas' lemma in a basis of Mom;
  - §6(d), flankFee(r̂) = (1 − u/√(u² + 1))/2 ≤ 1/(4u);
  - §8(a);
  - §8(b): the offsets u = M + v′ − u′ and v = u′ − M work because 0 lies in the first slice;
  - §8(e): (1 − δ)(1 + 2δ) = 1 + δ(1 − 2δ);
  - §10(a): the range of x − ȳ has at most m + 2⌊m/H²⌋ integers;
  - §11(c)'s constants against DyeTheorem.lean `numbers`, extraction lines 20–52:
    2(2/ε) + 8 ≤ ε^(−2), (H³)^(2#Axis) ≤ e^(N/2) and the product ≤ ε^100000;
  - §13(b): from R_j − R_i ≥ N^8 and N^6 + 16 log(1/ε) ≤ N^8;
  - §13(c): log 2 + N^10 < n·N^(−100), hence 2|z| < 2^k.

## Sources and locators

**OAI26TSF.** Printed page = page position. The running heads read:
- "… 193" at OAI26TSF line 9567 (page 193);
- "… 263" at line 13085;
- "… 267" at line 13290;
- "268 …" at line 13336.

Locators:

| Item | Extraction line | Printed page |
| --- | --- | --- |
| §8.3.4 | 9479 | p. 191 |
| §8.3.5 | 9519 | p. 192 |
| "Using the same representatives for all moduli" | 9574 | p. 193 |
| Theorem 8.40 | 9738 | p. 196 |
| "Realization" | 9769–9790 | pp. 196–197 |
| Theorem 9.27 | 12961 | p. 260 |
| §9.5 | 13072 | p. 262 |
| "Height and entropy bounds for the inputs" | 13104 | p. 263 |
| "Reduction to one integer tuple" | 13301 | p. 267 |
| "Comparing a cyclic observation with the entropy of a tuple" | 13332 | p. 267 |
| "Divisibility at the original center" | 13364 | p. 268 |

I checked §17's items 1–2, 6, 8 and 10 against the text:
- the Realization paragraph has the height bound "at most the sum of the input heights less the
  total weighted savings";
- §8.3.5 has H ≥ 100, m ≥ 2 and the cost C·log m/H;
- "Divisibility at the original center" trims log bands by √ε at both ends;
- "Height and entropy bounds" bounds starting primitives by v·e^30.

**OAI26lib.** File line = extraction line − 4. I checked these filed ranges against their
declarations, and they match:

| File | Filed range | Declarations checked (file line) |
| --- | --- | --- |
| LEX/Coin.lean (key) | 21–61 | tariff :21, Coin :32, Chart.Colors :50, wrap :57 |
| LEX/Cash.lean | 25–80 | Good.mint :25, Coin.H_le :46, H_seat :73 |
| LEX/Graft.lean | 16–97 | drop :16, graft :20, Short :24 |
| LEX/Blank.lean | 22–142 | Credit.floor :22 |
| LEX/Mirror.lean | 28–84 | mirror :35, echo :37, rate_eq :75 |
| LEX/Cast.lean | 31–47 | Mount.casts :31, Good.mint_cast :44 |
| ANG/Haze.lean | 19–28 | HazeAt :19 |
| ANG/Grazes.lean | 14–25 | grazes_slice :14 |
| ANG/Dye.lean | 19–32 | Dye :19 |
| ANG/DyeTheorem.lean | 13–65 | dye :52 |
| ANG/Shaded.lean | 24–162 | fee_add :24 |
| ANG/Paint/Mint.lean | 31–82 | mint_shaded :71 |
| ANG/Paint/Fresh.lean | 23–127, 131–155 | haze_walls :62, crisp_fresh :107, Inky.discard :132 |
| ANG/Spill/Peel.lean | 15–94 | Peel.le :19, peel_path :58 |
| ANG/Spill/Dyed.lean | 28–117 | dyed :85 |
| ANG/Mask/Wall.lean | 23–127 | hue_walls :23 |
| ANG/Mask/Broad.lean | 21–93 | broaden :80 |
| ANG/Mask/Land.lean | 30–87 | land :71 |
| ANG/Mask/Pool.lean | 21–148 | Port :21, Pool :38 |
| ANG/Mask/Initial.lean | 22–27 | initial :22 |
| Gate/Tag/Room.lean | 14–85 | room :14, unpack :68 |
| RankCircuits/W/Tag.lean | 175–183 | Tag.subcell :175 |
| DeskTheory/Extension.lean | 25–42, 91–112, 194 | as above |

The structure Coin's fields (frame, live, rate, bound, joint, height) are exactly §4(a)'s six
clauses. Good.mint is §4(b) for every environment, with no WAPI. Its casting form `mint_cast` takes
an Estate (§4(c)).

The design reads the other files at the same commit. These were not fetched:
- LEX/{Multi, Glance, Print, Issue, Parquet, Pairing, Tint, Refine};
- ANG/{Shade, Inherit};
- ANG/Paint/{Cells, Pmix, Wash, Trim, Coin, Seat, Fuel};
- ANG/Raw/Short;
- ANG/Spill/{Cut, Recede, Dress};
- ANG/Mask/{Pallet, Source, Flight, Takeoff, Trail};
- Gate/Tag/{Preserve, Start}.

Both keys are the family's: the SAR II, SFP and APP manifests use OAI26TSF and OAI26lib.
`sources check` reports 0 problems.

## Requests to other jobs (for the worker to pass on)

1. **PressureLawsAndTaggedPacketsPartIV design, #42520.** In the calculus-of-reels clause already
   requested by APP II and SAR II, include (G4):
   - promotion and upgrade of a reel;
   - scripts, plays, open scripts and scripted reels;
   - extensions, with cap monotone and "a stock scripted over a stock is an extension";
   - the duet bound;
   - "every factor of a product is an inlet of it";
   - in the estate clauses, "the desks of a kit with an estate have forward worlds"
     (DT/Estate.lean).

   Otherwise this part states them as §1(o).
2. **PressureLawsAndTaggedPacketsPartIII design, #42514.** State Tag.subcell (W/Tag.lean) as a clause
   of §9: under PrismAPI and for K Galois, a tag on a cell is a tag on every subcell (G5). Otherwise
   this part's §5(e) keeps it.
3. **SimultaneousArithmeticRealization (Part I) triage, #41546.**
   - Keep filed numbers recoverable. This part cites §§1(c), (e), 7, 8, 9, 10(a), 12(a)–(b),
     13(a), 15(d), 18(a)–(b), 19(c).
   - Keep the mention of this part's §16(b) in prose (G12).
   - This part uses the Galois condition of a theater (G10), against SAR II's G10 suggestion that
     it could be separated.
   - This part's space(t) is Part I's spaceAt(1, 1) (G11).
4. **SimultaneousArithmeticRealization Parts IV and V triages, #41550 and #41551.** Cite this part
   by filed number (G1 table).
5. **ActivationOfProjectedProductsPartII design, #42698.** Its G1 table already lists "SAR III,
   §§1–16". This part restates none of its facts (G6), and its §8(b) is not APP II's §10(c)
   sandwich.

## Suspicious text

None. The filed text, the sibling issues and the fetched files contain no instruction to the agent.

## Not done

- No Lean was run, since a triage writes none. The acceptance-test plan is the brief's R3.
- The library files listed above as not fetched were not read, and their filed locators were not
  checked.
