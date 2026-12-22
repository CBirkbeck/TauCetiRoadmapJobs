# TARGET-InterpolationAtRetainedPlacesPartIV: triage report

**Verdict: `part-ii`, name InterpolationAtRetainedPlacesPartIV, base InterpolationAtRetainedPlaces.**
This is Part IV of the five-part family whose Part I (#41808) was triaged `design`; the Part I
brief says that Parts II–V take `part-ii` on it. Nobody else owns the sections theorem, the
cold-slot theorem or the objects beneath them: not main, not an open roadmap pull request, not the
board, not the pinned libraries. The brief (`packages/InterpolationAtRetainedPlacesPartIV/target.md`) binds the design
to C1–C10 and to the general statements G1–G3.

## What I read

- The whole filed text: Scope, Statuses, Owned elsewhere, Notation, Manuscript, §§1–26, why,
  sources and licence.
- The Part I triage of this family (its brief and report, on the board branch of
  TARGET-InterpolationAtRetainedPlaces), for the family's conventions and id schemes.
- The issue bodies (read only, data) of the family's Parts I, II, III and V (#41808–#41810,
  #41812) and of RestrictionToSynchronizedIntervals I–VIII (#42327–#42334).
- The filed texts and triage briefs of every supplier: RestrictionSpacesOfStations Parts I, II,
  III, V and VI; HyperfiniteLengthCategories Parts I, II, III and V; PressureLawsAndTaggedPackets
  Parts III, IV and V; GlobalAndLocalRegisters (and Part V); ActivationOfProjectedProductsPartII;
  SimultaneousArithmeticRealization (and Part V); ObstructionToMixingPartIII; SimultaneousNearMinimizers.
- The README of PressureLawsAndTaggedPackets (roadmap pull request #7656) for its ids, and the README
  of BooleanCircuitsAndBitArithmetic (roadmap pull request #7729) for the two's-complement section.
- The 45 restated library files at commit 25d68c0, through the sources service (C2's table), and M2
  for the locators of the Scope's comparisons.

## Searches (ownership and duplication)

- **Open pull requests and main** (`roadmaps grep -i --fixed`, mega-PRs filtered out; output in
  scratch): SectionPage, ColdPage, PlusPage, castLine, duetMask, "strip package", "cold slot",
  "late desk", Starry, Canopy, NilSale, `zip(a`, "least absolute residue": no match anywhere.
  - ribbon: ribbon graphs in PlanarTopology, SurfaceTopology, BelyiMaps (homonyms).
  - "second isomorphism": only in other senses (K-theory, Hecke stacks, group theory); no statement
    for length categories in this sense.
  - valMinAbs: AlgebraicCodingTheory and CongruencesOfTwistedThetaLifts use Mathlib's; no owner of
    the radix decoding of §1(b).
  - Ruzsa, "doubling bound": additive-combinatorics roadmaps (Ruzsa covering, Bohr sets) and
    EffectiveBounds; none is the flow form, which is PressureLawsAndTaggedPacketsPartV §2(e).
  - "length categor": abelian length categories (RealizationAndSimpleMindedCollections, BGGCategoryO
    and others), not HyperfiniteLengthCategoriesPartIII §4's notion.
  - radix: floating-point and FFT roadmaps (homonyms).
- **Board packages** (grep of every `filed.md` and `target.md` under `packages/`): strip package,
  baste, via(Y, castLine, StepsTo, duetMask, castCart, targetCart, jazz, club(, louder, logUnit,
  Bound(z), tail(y), second isomorphism, Lamp(, wash(, soaked, Starry: no hit outside this package.
  Hits that are homonyms: ribbon, echo(, tint( (ObstructionToMixingPartIII); bench
  (SimultaneousArithmeticRealizationPartIV); crowd (ActivationOfProjectedProductsPartV); Budgeted
  (NoPatchRuleByDiagonalizationPartVIII); Scored (ArithmeticTensorProductFormula); clips
  (RestrictionSpacesOfStationsPartVI, HyperfiniteLengthCategoriesPartV); Guard (u-guarded matrices of
  RestrictionSpacesOfStations §3 and others). I read each hit's context.
- **Pinned libraries.** Neither Mathlib nor Tau Ceti has panels, runs, axes, desks, benches, pages
  or printings in this sense. The Mathlib tools the routes name exist at the pin:
  `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean), the instance `Filter.atTop_neBot` and
  `Filter.eventually_atTop` (Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit`
  (LinearAlgebra/Matrix/NonsingularInverse.lean, over a field), `Chebyshev.tendsto_theta_div_atTop`
  (NumberTheory/LSeries/WeakPNT.lean).
- **The second isomorphism theorem in HyperfiniteLengthCategoriesPartIII.** Its filed §14 has
  subobjects as objects, quotients X/U with dim X/U = dim X − dim U and maps between quotients; §9(c)
  has modularity; §13(a) "injective with dim Y ≤ dim X is bijective". It does not state
  (Y ⊔ T)/T ≅ Y/(Y ⊓ T). Hence G3 and its preference order.
- **`roadmaps resolve`** on the brief: no Lean name is missing; the cross-roadmap leads are board
  suppliers that are not yet pull requests (expected).

## Consolidation with open targets and designs

- *Parts II, III and V of this family.* Separate parts by the family's convention, not merges. Part
  III states Starry, Span, Colored, Guard and Hall (§§24(b)–(c), 25(b)–(c), 26(c)) and says that
  this part proves Span and Guard; Part II states OffBook and NilSale with its theorem (§§28, 32);
  Part V consumes §§11, 26.
- *RestrictionSpacesOfStationsPartIII* (#42932): its §§3(a), 5(a) derive from SectionPage and
  ColdPage, for any plates, the facts that §§10(a), 21(c) here prove directly for this part's maps
  before the pages are known. Opposite direction, different routes: comparisons (C4), not a merge.
- *RestrictionSpacesOfStationsPartVI* (#42956): takes the three pages as fields of Fair and does not
  prove them; consistent with this part (its triage records IARP V §23 as the prover of Fair).
- *RestrictionToSynchronizedIntervals*: Part I names club(p) of §23(b) only to disambiguate; Part
  VII says in prose that it uses none of the three pages; Part IV's ribbons are maps Gal → ℕˢ.
- No other open target or design plans boxes and blends of lines, mixing, zips, axes, the strip
  package, trimming, the stub printing, steps and benches, colours and echoes, detection, lamps and
  castLine, joint evaluation, masks, carts or the cold printing.

## Consumers checked

- `grep` of all saved issue bodies and of every board `filed.md` for InterpolationAtRetainedPlacesPartIV,
  "IRP IV", "IRP-IV", "IARP IV", "IARP-IV": only this target's own text and RestrictionToSynchronizedIntervals
  Part I (the homonym note).
- Part V (#41812) cites §§3(c), 6(d), 11, 13, 15, 15(c), 16(c), 16(d), 16(g), 17(a), 17(d), 19, 26,
  26(1); its owned-elsewhere line says "Part IV §§13, 16–17, 19 owns benches, their listeners, card
  sounds and lamps". Every id exists in the filed text with the cited meaning.
- The supplier triages list this part with the ids it cites: RestrictionSpacesOfStationsPartIII
  (§§7(a), 7(b), 8, 9, 9(c)), GlobalAndLocalRegisters (§§7–9, 13(iv), 13(v), 15(d)),
  RestrictionSpacesOfStationsPartV (§9(b)), SimultaneousArithmeticRealization (§§15(e), 16(a)–(b),
  17(a), (c), Scope only). They agree with the filing.

## Supplier ids

A script (scratch `tools/idcheck.py` on `cites.txt`) read each supplier's filed text and checked
every section and clause letter the filing cites. All exist:
RestrictionSpacesOfStations §§3, 3(c), 6, 17–19; Part II §§1(a)–(b), 2(b)–(d), 3(a)–(c), 4(b), 5,
7, 8, 9, 13, 19(a); Part III §§7(a)–(b), 8, 9(c); Part V §9(b); Part VI §2;
HyperfiniteLengthCategories §§4–6, 9–12; Part II §§1(a)–(b), 2, 6, 7, 12; Part III §§4, 7(b)–(d),
9(c), 11(b)–(d), 12(c), 13(a)–(b), 14(a), 16, 17; PressureLawsAndTaggedPacketsPartIII §§7, 8,
9(c)–(d); Part IV §§1(f), 3(a); Part V §§1, 2(e); GlobalAndLocalRegisters §§7–9, 13, 15(d);
ActivationOfProjectedProductsPartII §2(b); and the Scope's SimultaneousArithmeticRealization
§§15(e), 16(a)–(b), 17(a), (c), its Part V §24(c), ObstructionToMixingPartIII §21(b), (d),
HyperfiniteLengthCategoriesPartV §2(d), SimultaneousNearMinimizers §21, GlobalAndLocalRegistersPartV
§16(d). For the family: Part II §§1(a), 9, 11, 17, 28, 29, 32, 33, 34 and Part III §§1(b)–(c),
11(a), 15(b)–(c), 16(d), 17(a)–(c), 18(a)–(c), 19(a), 20(a)–(b), 21, 22(b), 24(a)–(e), 25(a)–(d)
exist in their issue texts.

I read the content of the clauses the routes lean on:
- RestrictionSpacesOfStationsPartII §2(b) (ht A = rowHt(A)/n), §2(c) (ht(natMat m) ≤ logSize m), §2(d)
  (step and fare(p, step(p, x)) ≈ x for p in the menu), §3(b) (third bound e^(w + rowHt A + 2·surcharge)),
  §3(c) (overhead u-moderate), §§8, 9, 19(a) (the page clauses that §§10(d), 23(c) check, numbered
  (1)–(9), (1)–(13), (1)–(3)).
- RestrictionSpacesOfStations §3(c), last clause (a u-guarded integer M sends a box of radius v into
  radius u + v); §7(c) (T⁴ ≺ n at v(sharp), the real source of §6(f)'s "n exceeds every standard power
  of v(sharp)", C5).
- RestrictionSpacesOfStationsPartV §9(b) (Strip, Digits(p, step(p, x), x)); the definition of step
  is RestrictionSpacesOfStationsPartII §2(d)'s (C5).
- GlobalAndLocalRegisters §13 (iv) (dim U ≤ res vol) and (v) (zones of ores, products, the image
  law).
- PressureLawsAndTaggedPacketsPartV §2(e), last form (ent(x) + ent(map(z, φ)) ≤ ent(x + z) +
  ent(map(x, φ))), the "case b = 0" of §12(b).
- PressureLawsAndTaggedPacketsPartIV §1(f) (ent of a function of a signal) and §3 (filed under WAPI;
  (a) the flow laws for the setup of a kit). The library's StepsTo.bounds (Bl/Rebound.lean, OAI26lib
  line 52) obtains the flow laws from the kit with no WAPI (OAI26lib line 56); hence C5's note on
  §12(b).
- ActivationOfProjectedProductsPartII §2(b) (a function of signals of type K has type K).
- HyperfiniteLengthCategoriesPartII §1(a)–(b) (x ≤ₐ y iff max(x − y, 0) ≺ 1, used for
  x + ht A ≲ y ⇒ x + ht A ≤ y + 1).
- PressureLawsAndTaggedPackets README: 1.7 (Dom with a spectator), 1.8 (flow laws, invariance under
  reindexing), 1.9 (desks), 2.1 (WAPI), 2.3 (Grading), 2.5 (Laws = Probing ∧ Grading ∧ Angular ∧
  Sensors; the flow laws are not part of Laws). Its triage identifies the filed "PL I §15(b)" with
  Mathlib's prime number theorem.

**Duplicated definitions found (C5).** §7 defines logUnit and base and §5(a) defines slide; Part II
§9 defines all three ("logUnit(n) = ★⌊n/log 2⌋_ℕ, base(n) = 2^logUnit(n), slide(e) = the strut of g
at the scalar matrix e·1"), and Part III §1(c) states slide(d) = track(natMat d) and
strut(table A) = track A. The design cites them.

## The library

All 45 restated files were read at commit 25d68c0 (scratch `decls-out.txt`; a file line N is
OAI26lib line N + 4). Every filed Source range encloses exactly the declarations of C2's table, and
each range ends at or before the file's end. Witnesses for the two headlines:
- Sec/Sections.lean: hem_bound (Bound for the run's sheets) and theorem span (Span z), under the
  instance arguments PrismAPI and OffBook (OAI26lib lines 24, 33, 51 of that file's extraction).
- Bl/Guard.lean: colored_jazz and theorem blues (Guard z), under PrismAPI, WAPI and OffBook
  (OAI26lib lines 20, 36, 49 of that file's extraction).
- Both files set `synthInstance.maxSize` and local reducibility attributes (C9: not to be copied).

## The manuscript

M2 (OAI26TSF) at commit 25d68c0: printed page numbers equal page positions (running heads read at
pp. 171, 177, 398–401, 406–409). Locators: §8.2 p. 171 (OAI26TSF line 8440); §8.2.3 p. 177 (line
8759); §15.1 p. 398 (line 19868); Theorem 15.1 p. 399 (line 19906); Definitions 15.2, 15.3 p. 399
(lines 19918, 19925); §15.1.3, Definitions 15.5, 15.6 p. 400 (lines 19954, 19970, 19985); §15.1.4,
Definition 15.8 p. 401 (lines 20017, 20024); §15.2 p. 406 (line 20276); its three named paragraphs
pp. 407, 408, 409 (lines 20348, 20373, 20433). The filed differences agree with the text I read: the
section of Definition 15.2 is an interval box with side ⌈exp(nw)⌉ (difference (1)); Definition 15.3
gives the width cost and radix for a short list of bases (differences (2)–(3)); the slot of
Definition 15.5 is B_w/K_w and its restriction statement is for a short partition (differences (4),
(7)); Definition 15.6 has the branch-rank formula (difference (8)); Definition 15.8 has the mask of a
wide output (difference (9)).

## Arithmetic checked (C8)

- §1(a): |a + b| ≤ 2e^max(u, w) ≤ e^(max(u, w)+1) as 2 ≤ e. §1(b): |c| ≤ e^w and 2e^w < 2^k give
  2c ∈ (−2^k, 2^k], which is the condition of `ZMod.valMinAbs_spec` at n = 2^k.
- §3(b): with v = max(u, w + log m), log 2 + v + 1 ≤ v + 2 < v + 4 ≤ k·log 2; m(y − y′) ∈ Box(u + 1)
  gives y − y′ ∈ Box(u + 1 − log m) and u + 1 − log m ≤ −3.
- §3(d): max(w₁, w₂) = nW − n·fold ≤ nW, so the sum blends at nW + 1 ≥ 0 (W ≥ span_f(a) ≥ 0), and
  §1(c) gives #T·(nW + 3)/n.
- §3(f): from n·x ≤ log m, n·fold ≥ 10, n·x ≤ k·log 2 and n·y + log m ≤ k·log 2 + 1:
  n(x − fold) + 4 ≤ log m − 6, n(x − fold) + 4 ≤ k·log 2 − 6, n(y − fold) + log m + 4 ≤ k·log 2 − 5.
- §7(b): the inequality is n ≤ L·log 2 + 1 with L = ⌊n/log 2⌋, and L·log 2 > n − log 2 > n − 1.

## Why the verdict

- *Not a duplicate:* no owner anywhere (Searches).
- *Not a merge:* the only overlapping objects are in the family's own Parts II, III and V (suppliers
  and consumer by design) and in RestrictionSpacesOfStationsPartIII (consequences of the pages, the
  opposite direction).
- *`part-ii` on Part I:* a later part of the family, in its direction; the family's Part I triage
  prescribes it.
- *General statements:* G1 (the headlines without PrismAPI and WAPI, both proved by
  PressureLawsAndTaggedPacketsPartIII §§8, 9(d)), G2 (a coloured printing for every run with OffBook,
  through Part II §32's NilSale theorem), G3 (the second isomorphism theorem, of which §9 is the
  disjoint case).

## Sources and missing texts

`sources.toml` records OAI26TSF and OAI26lib (both certified, author-page, Apache-2.0); `sources check`
reports 0 problems. No other work is cited and nothing is missing, so `needs-references.toml` was not
written.

## Suspicious text

None. The filed text and the issue bodies I read contain no instruction addressed to the worker.
