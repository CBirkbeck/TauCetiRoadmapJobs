# Package report: PKG-InterpolationAtRetainedPlacesPartIV

The package was written from the accepted design (REV-DESIGN~4: 0 findings, one small correction C01, no format note).

Deliverables:
- `packages/InterpolationAtRetainedPlacesPartIV/README.md`: the design's README written out in full, with 28 sections in six layers (0.27; 1.1–1.3; 2.4–2.11; 3.12–3.14; 4.15–4.18; 5.19–5.26 and 5.28). Every target, Check and worked example of the design is kept.
- `packages/InterpolationAtRetainedPlacesPartIV/Suggested.lean`: the acceptance test. It declares nothing, because no headline theorem is statable at the pins (see below).
- `packages/InterpolationAtRetainedPlacesPartIV/metadata.toml`: `topic = "math.NT"` and `core = true`, the same as the family's other packages and the number-theory roadmaps on main.
- `packages/InterpolationAtRetainedPlacesPartIV/additions.json`: one record, for the plan's one `gaps` entry. It is realised as this roadmap's own section 0.27, so there is no unit file.
- `packages/InterpolationAtRetainedPlacesPartIV/sources.toml`: unchanged. `sources check` reports 0 problems.
- `design/plan.json`: unchanged. Its one `gaps` entry is realised, not stated elsewhere, so it stays.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The sections theorem: for a run with OffBook, Bound holds for the run's sheets and Span holds | 2.11 (under PrismAPI), 5.28(a) (without it) | not statable at the pins |
| The cold-slot theorem: for a run with OffBook, Guard holds, so the cold printing jazz(p) satisfies Colored | 5.26 (under PrismAPI and WAPI), 5.28(b) | not statable at the pins |
| A coloured printing for every run with OffBook | 5.28(c) | not statable at the pins |
| The second isomorphism theorem for zones of a length category at a scale | 0.27 | not statable at the pins |

What each one lacks is named in the module docstring of `Suggested.lean`:
- **The sections theorem** lacks:
  - the internal universe and transfer (HyperfiniteLengthCategories);
  - scales, ≲, ≈ and the residue field R_G with res (HyperfiniteLengthCategoriesPartII);
  - length categories at a scale, with their zones, objects, maps and dimensions (HyperfiniteLengthCategoriesPartIII);
  - sheets, printings and the section page (RestrictionSpacesOfStationsPartII);
  - grid motors and grid actions (RestrictionSpacesOfStationsPartIII);
  - playhouses, OffBook, rolls and Canopy (InterpolationAtRetainedPlacesPartII);
  - runs, cables, axes, scope laws, Starry and Span (InterpolationAtRetainedPlacesPartIII);
  - PrismAPI (PressureLawsAndTaggedPacketsPartIII).
- **The cold-slot theorem** lacks all of the above, and also:
  - the cold and plus pages;
  - column masks, carts and the raw sale;
  - NilSale and the adverts;
  - pair zones, cart zones, Colored and Guard;
  - restriction systems with their dial;
  - WAPI.
- **The coloured printing** lacks the carriers of the two theorems above.
- **The second isomorphism theorem for zones** lacks length categories at a scale (HyperfiniteLengthCategoriesPartIII §2.4). These have pins graded by precision, lengths in R_G, and objects and quotients (§§3.9 and 3.14 of that roadmap).
  - I grepped the pinned Tau Ceti for length categories, hyperfinite objects and hyperreal or ultrafilter carriers. It has none of these carriers. Its finite-length abelian categories (TauCeti/CategoryTheory/Abelian/HaradaSai.lean) are another notion.
  - The classical statement for submodules is Mathlib `LinearMap.quotientInfEquivSupQuotient`. It is the one import of `Suggested.lean`, and it is not restated.

Statable at the pins but not headline theorems, so they stay README targets:
- 1.1(b), radix decoding by least absolute residues;
- 1.3(b), separation of a radix join over the integers;
- 2.7(b), the inequality n ≤ ⌊n/log 2⌋·log 2 + 1.

## What the README could not support

- **No Lean statement.** No headline can be stated in Lean, as listed above. The README carries every statement with its hypotheses.
- **Plan prerequisites.** REV-DESIGN~4 C01 asked for the plan's prerequisites to be updated too. The brief treats `design/plan.json` as an input that changes only in its `gaps`, so the four prerequisite lists (0.27, 2.9, 5.20, 5.25) still lack the sections C01 added. The README carries them on the Needs lines, in the Dependencies and in the contracts.

## Notions moved down from later roadmaps

None. The only later roadmap of the family, InterpolationAtRetainedPlacesPartV, is a consumer. The README cites nothing from it.

## Duplication sweep

**No removals.** I compared every definition and theorem, by object, with the following:
- roadmaps on main;
- the open roadmap pull requests (`roadmaps grep`, at their heads);
- the board's designs and packages, including the family's packages: InterpolationAtRetainedPlacesPartII at its FIX-PKG~2 commit and InterpolationAtRetainedPlacesPartIII at its PKG commit;
- the pinned Mathlib and Tau Ceti.

| Object | Searched | Result |
| --- | --- | --- |
| second isomorphism theorem for zones (0.27) | `roadmaps grep` for `(Y ⊔ T)/T`, "isomorphism theorem" near zone/length category; all board designs; HyperfiniteLengthCategoriesPartIII §§2.7, 3.9–3.14 | no owner. Mathlib has the submodule form (`LinearMap.quotientInfEquivSupQuotient`), cited in 0.27 as its classical counterpart; the carrier differs. The plan's gap entry stays and is realised here, with "belongs beside HyperfiniteLengthCategoriesPartIII §3.14" (that roadmap is not on main) |
| boxes, blends, mixing, radix packing (1.1–1.3) | "radix join", Box/Blend names | no owner. Least absolute residues are Mathlib `ZMod.valMinAbs_spec`, cited; BooleanCircuitsAndBitArithmetic §4.2 is compared only |
| strip package, trimming, stub printing (2.8–2.10) | "strip package", "Bound(z)", "stub printing" | no owner. RestrictionSpacesOfStationsPartIII §§1.3(a), 1.5(a) derive the converse direction from the pages for any plates, compared in Scope |
| steps and the doubling bound (3.12) | "doubling bound" | the hits (AlmostPeriodicityAndBohrSets, GlobalNumberFields, DGFloer, InfinitelyDivisibleLawsAndTriangularArrays) are other objects. The Ruzsa inequality is PressureLawsAndTaggedPacketsPartV §1.2(e), cited, not restated |
| benches and late desks (3.13–3.14) | "late desks", bench | no owner (SimultaneousArithmeticRealizationPartIV's bench is another object, listed in the Conventions) |
| colours, echoes, detection (4.15–4.18) | dye/tint/echo homonyms | other objects of the same name are listed in the Conventions (ObstructionToMixingPartIII, RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces) |
| cold slot maps, joint evaluation, cold printing, masks, carts (5.19–5.25) | "castLine", "duetMask", "cold printing" | no owner. InterpolationAtRetainedPlacesPartIII §§5.24–5.25 state the contracts Span, Guard and Colored, which 2.11 and 5.26 prove; I read its package: Colored has the five items 5.26 unfolds into six conclusions |
| the pages SectionPage, ColdPage, PlusPage | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19 | owned there; proved here for these plates, not restated |

**Ownership against open work.** I checked this by object against all open roadmap pull requests through `roadmaps grep`, and against the board designs and packages. `Suggested.lean` declares no name, so no name of another roadmap can collide.

## Citation forms of the family's suppliers

Six suppliers have accepted board designs and are in the merge order before this roadmap (ORDER 527–530 and 643–645; this roadmap is at 646). They are not on main and not in an open pull request:
- HyperfiniteLengthCategories and its Parts II and III;
- InterpolationAtRetainedPlaces and its Parts II and III.

The design cited them with the section sign, and the section check gave 134 UNRESOLVED lines for that ("no roadmap has that name"). Those lines block at the package stage.

So the package writes these six names in the bare form, with the full name before every id, on every Needs line and in every Dependencies paragraph: 282 citations, plus the 6 new citations of C01. Prose keeps the section sign. The Conventions bullet "The family's suppliers" now says so.

Evidence that no edge is lost:
- **Section check.** It gives 0 findings, and the ten open-pull-request suppliers are all listed as read at their heads.
- **Probe.** A scratch copy with a bogus `RestrictionSpacesOfStationsPartII §1.99` on the Needs line of 1.3 is refused as "not in the README" (1 finding). The check is live.
- **Clone test.** I made a shared clone of content with the six supplier READMEs added, and ran `gen_goals.Closure(...).stated_edges`.
  - The signed design README gives 217 edges and the bare package README gives 223 edges.
  - The difference is exactly the six C01 edges: 0.27 → HyperfiniteLengthCategoriesPartIII 2.4; 2.9 → 2.4; 5.20 → 3.10; 5.25 → 3.9, 3.11, 3.12.
  - No internal edge changed, so no bare id such as `InterpolationAtRetainedPlacesPartIII 4.15` is read as this roadmap's own 4.15.
  - The 84 unresolved lines are the same in both: they are the open-pull-request suppliers absent from the clone.
- **Ids.** A script checked every cited id of the six names against the supplier texts. It found 0 missing (12 ids for InterpolationAtRetainedPlacesPartIII, 9 for its Part II, 7 for InterpolationAtRetainedPlaces, 12 for HyperfiniteLengthCategoriesPartIII, 6 for its Part II, 2 for HyperfiniteLengthCategories). The supplier texts were the packages of InterpolationAtRetainedPlacesPartII and Part III, and the accepted designs of the other four. For §§1.9 and 5.28 of InterpolationAtRetainedPlacesPartII the package's sections match its design's word for word, except for the form of their Needs lines.

When these six open content pull requests, a later round signs their citations.

## Review notes applied (REV-DESIGN~4)

- **C01, applied in the README.** HyperfiniteLengthCategoriesPartIII 2.4 is added to the Needs lines of 0.27 and 2.9. 3.10 is added to that of 5.20, and 3.9, 3.11 and 3.12 to that of 5.25. The same ids go into the Dependencies of Layers 0, 2 and 5.
  - In the contract lines, §2.4 now lists (0.27, 2.7, 2.9), replacing "0.27 through 2.7". §3.9 gains 5.25, §3.10 gains 5.20, §3.11 gains 5.25 and §3.12 gains 5.25.
  - I checked that each section states what is used:
    - §2.4 defines the length category and the zone ker(U, f).
    - §3.10(b): "The object X × Y has wire X.w × Y.w, with num and den the products".
    - §3.9(d) defines the hull.
    - §3.11(a) defines vert R.
    - §3.12 gives kernels.
  - The plan is not changed; see above.
- **The question for the human reviewers** was the admission of InterpolationAtRetainedPlaces and its Parts II and III. It is settled on the board: all three designs are accepted (REV-DESIGN~3 of each) and placed in ORDER at 643–645.

Other edits, none to a statement:
- The Summary says "the collection's formal library" and says what PressureLawsAndTaggedPacketsPartIII proves.
- In the Conventions, "nothing is built here" became "this roadmap restates those statements and imports none of the declarations".
- The HyperfiniteLengthCategoriesPartIII contract line about 0.27 now reads "it is stated in this roadmap, as its Layer 0", replacing a sentence about the package.
- The scope list read "HyperfiniteLengthCategories, Parts I–III". That is a name followed by a locator word, which the content reader takes as a source key. It now reads "HyperfiniteLengthCategories and its Parts II and III".

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | length categories at a scale, zones (C01) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | "Let C be a length category at G" (C01) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, accepted board design | yes | (b) products of objects, num and den the products, so den ⊥ × ⊥ = ⊥ (C01) |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (d) hull, for castCart (C01) |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, accepted board design | yes | (a) vert R, for vert targetCart (C01) |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | kernels, for ker ev (C01) |

No other cited id changed, and no other section's statement or Needs line changed beyond the form of the citations. The section check reads the signed citations of the open-pull-request suppliers at their heads with 0 findings.

## Additions

`additions.json` has one record:
- slug `second-isomorphism-theorem-length-category`;
- supplier `InterpolationAtRetainedPlacesPartIV`;
- layer "Layer 0: The second isomorphism theorem in a length category", id 0.27;
- title "The second isomorphism theorem for zones".

It is a section of this roadmap and has no unit file. Its owner by subject is HyperfiniteLengthCategoriesPartIII Layer 3, beside §3.14, but that roadmap is a board design and is not on main. 0.27 says where it belongs, and so do Scope and ownership and the contracts. `additions.package_problems` gives `[]`.

## Adversarial pass

Every statement was carried over from the accepted design. No statement changed; only the Needs lines, Dependencies and contract lines changed (C01). I recomputed the witnesses below with a script (pure Python, exact or floating-point to 5 places).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) radix decoding | k = 2: −1, 3, 2, −2; every k < 10, every w ∈ [−3, 8] with 2e^w < 2^k, every \|c\| ≤ e^w | replay(rec(−1)) = −1; replay(rec(3)) = −1 (least nonnegative would give 3); rec(2) = rec(−2), replay = +2, while two's complement of 10 is −2; the exhaustive sweep decoded every c correctly | holds; strictness needed (k = 2, w = log 2: 2e^w = 4 = 2^k and 2 ≠ −2 collide) | none |
| 1.1(a) sums | coordinate 1, x + x | 2 ≤ e^1 = 2.71828; 2 > e^0 = 1 | radius grows by one, as stated | none |
| 1.3(b) separation | u = w = 0, m = 55, k = 12 and 11; m = 2 | log 55 = 4.00733 ≥ 4; 4.00733 + 4 = 8.00733 ≤ 12·log 2 = 8.31777; 11·log 2 = 7.62462 < 8.00733; the nine values x + 55y lie in [−56, 56], distinct mod 4096; m = 2: 1 + 2·0 = 1 = −1 + 2·1 | holds; hypotheses needed | none |
| 1.3(f) → 1.3(e) | 5537 random admissible (n ≤ 50, n·fold ≥ 10, log m ≤ 40, k ≤ 100, x, y at the bounds) | n(x − fold) + 4 ≤ log m − 6, ≤ k·log 2 − 6; n(y − fold) + log m + 4 ≤ k·log 2 − 5: 0 failures | holds | none |
| 2.5(c) | bar = 2 | 12·4 + 4 = 52 ≤ 2^6 = 64 ≤ v(R)^6 < rolls ≤ 2·widthTape, so 6·4 + 2 = 26 < widthTape | holds | none |
| 2.7(b) last seat | n = 2, 3, 5, 10, 100, 1001 | L = 2, 4, 7, 14, 144, 1444; L·log 2 + 1 = 2.38629, 3.77259, 5.85203, 10.70406, 100.81319, 1001.90453 ≥ n; with base^rolls the inequality reads n ≤ 1, false for all | holds; rolls − 1 needed | none |
| 4.16(b) radii | master = 4, n = 1; master = 4, n = 3; master = 9, n = 2 | w + 2 = 26 ≤ n·widthTape = 26; 74 ≤ 78; 110 ≤ 112; log 2 + w < w + 2 | holds (equality at n = 1) | none |
| 4.16 Check | loud = 1 | 5·1 + 1 = 6 ≤ 6·1 | differences of Mild readers stay in range | none |
| 5.19 Checks | band (1, 2), t = 1; t = 2·bar, bar = 2 | μ = log 2 = 0.69315 < 1 = t; 2·bar = 4 ≤ bar² = 4 (Spot), 4 > 2 = bar (not Lamp) | Lamp strictly stronger than Spot | none |
| 5.22(b) | one lamp μ = log 2: x = y = 1; x = 0.69315, y = 1 | x = 1: hypothesis 1 ≤ 0.69315 fails (the hypothesis-free claim unit·1 ≤ unit·0.69315 would be false); x = log 2: unit·0.69315 ≤ rank = unit·min(1, 0.69315) = unit·0.69315 | holds as corrected (F01) | none |
| 5.22 Check | one lamp, x = 1 | rank ev(s, 1) = unit·0.69315, kernel dimension unit·0.30685 | consistent with (c) | none |
| 5.23(a) split | band (1, 2), t = 1, split at 3/2 | μ_fore + μ_aft = log(1.5) + log(4/3) = 0.693147 = μ_s | dimensions match | none |
| 5.24(a) | graph of x ↦ 2x on K; T = K × K; X = 0, R = 0 × K, T = ⊥, no sample | 0 + 1 ≤ 1, R = T; 1 + 1 = 2 > 1; 0 + 0 ≤ 1 but R ≠ T | holds; sample(0) needed | none |
| 0.27 | two lines in K²; Y = T a line | dim (Y ⊔ T)/T = 2 − 1 = 1 = 1 − 0 = dim Y − dim(Y ⊓ T); Y = T: (Y ⊔ T)/T and Y/(Y ⊓ T) both of dimension 0, and the map Y → Y/Y of (c) is not injective | (a), (b) hold; (c) needs Y ⊓ T = ⊥ | none |
| 2.9 Check | X = B = K², Y = ⟨e₁⟩, f = id, T = ⟨e₂⟩ and T = ⟨e₁ + e₂⟩ | (3, 5) ↦ (3, 0) along e₂; (3, 5) ↦ (−2, 0) along e₁ + e₂ | baste depends on T | none |
| 5.20(a) with C01's citation | den of X × Y for den X = den Y = ⊥ | HyperfiniteLengthCategoriesPartIII §3.10(b): den(X × Y) = den X × den Y = ⊥ × ⊥ = ⊥ | the cited clause gives what is used | citation added (C01) |
| 5.25(c) with C01's citations | f = 0 | br(c.s, 0) = 0, so targetCart = castBox(c.x) × ker ev(c.s, c.y), vert = ker ev (§3.11(a) vert, §3.12 ker) | holds | citations added (C01) |
| Conventions, Mathlib contracts | elaborated at the pin | `ZMod.valMinAbs_spec`: `[NeZero n]`, `x.valMinAbs = y ↔ x = ↑y ∧ y * 2 ∈ Set.Ioc (-↑n) ↑n`; `Nat.lt_floor_add_one`: `a < ↑⌊a⌋₊ + 1`; `Filter.eventually_atTop` and `Filter.atTop_neBot`: `[IsDirectedOrder α] [Nonempty α]`; `Matrix.mulVec_injective_iff_isUnit`: over a field; `LinearMap.quotientInfEquivSupQuotient`: submodules; `Chebyshev.tendsto_theta_div_atTop` | match the contract lines | none |

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout: exit 0 and no message of any kind, so 0 `sorry` warnings. The file declares nothing, so the per-declaration `#check @name` comparison has nothing to compare. Instead, I ran a scratch file with `#check @name` for every Mathlib name the README backticks, as listed in the last row above. All 7 names exist at the pin with the hypotheses the contracts state.

The worker's scans, run read-only with the tool's own Python, all gave empty results:
- `readme_identifiers_missing`;
- `lean_text_hits`: set_option, sorry data, sorry examples, residue, private paths, statement hygiene, empty sections;
- `scan_process_residue` on both files, and `scan_private_paths`;
- `scan_dropped_names` against `dropped-names.txt`;
- `scan_latex`, `scan_pr_numbers`, `scan_tex_residue` and `scan_long_fences`;
- `scan_no_imports`;
- `scan_lean_imports` against the pinned sources;
- `scan_layer_ids` and `scan_target_ids`.

The worker's full gate was also run on a shared scratch clone of content. The roadmap folder (README, `Suggested.lean`, `metadata.toml`) was committed on main's head, and the gate was run with `gate --base <that head> --supplier-gaps add`. It reports `OK`, with every counter 0 (set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids and the rest).

## Dependency check

```text
depcheck: 157 roadmaps, 827 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (PR 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (PR 8422 at 9924448); ActivationOfProjectedProductsPartII (PR 8982 at 63c359e); RestrictionSpacesOfStations (PR 9131 at 6d21986); RestrictionSpacesOfStationsPartII (PR 9230 at c369113); GlobalAndLocalRegisters (PR 9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (PR 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (PR 9112 at cd41dea); RestrictionSpacesOfStationsPartV (PR 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (PR 8425 at aa68aba)
sections: 0 finding(s) against b045b6747995 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The tool prints the pull-request numbers with a number sign; it is dropped here.)

## Sources

No source was added or dropped. OAI26TSF and OAI26lib are as the design recorded them, and `sources check` gives 0 problems.
- **Library locators.** I re-read some locators in the sources cache at commit 25d68c0:
  - Sec/Sections.lean has `widthClamp`, `hem_bound` and `span`;
  - Sec/SectionSeal.lean has `stub` and `page`;
  - Sec/Crochet.lean has `enter`, `approach`, `access`, `baste` and `baste_eq`;
  - Bl/Jazz.lean has `wise`, `jazz`, `club`, `kept_sections`, `club_ev_vx`, `club_cold` and `club_plus`;
  - Bl/Guard.lean has `club_sale`, `colored_jazz` and `blues`.
- **Classical results.**
  - The second isomorphism theorem (0.27) is derived in its route from the cited sections of HyperfiniteLengthCategoriesPartIII, and its classical counterpart is cited at Mathlib.
  - Ruzsa's inequality is cited to PressureLawsAndTaggedPacketsPartV §1.2(e), which carries its literature.
  - Least absolute residues and filters are cited at Mathlib.
  - No further text was fetched, and `needs-references.toml` was not written.

## Downstream consumers and end goal

The Summary's end goal follows the filed "Why it matters" paragraph: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (both open pull requests) and TateShafarevichFiniteness (on main), reached through InterpolationAtRetainedPlacesPartV. Part V's accepted design cites §§1.3, 2.6, 2.11, 3.13, 4.15–4.17 and 5.26 of this roadmap. Its filed text also names §19 (lamps), which the consumers line keeps. All the ids it cites exist here.

## Beyond the filed text

All of these items were added by the design, and the package keeps them:
- section 0.27, the general second isomorphism theorem;
- clause 2.5(c), the tape estimate 6·master + 2 ≤ widthTape;
- section 5.28, the forms without instance arguments;
- the Checks and the convention witnesses;
- the comparisons in Scope;
- the supplier contracts.

The package itself adds two things:
- the C01 citations: HyperfiniteLengthCategoriesPartIII §§2.4, 3.9–3.12 on four Needs lines;
- the Conventions sentence on the citation form of the six board-only suppliers.

## Doubts about the filed text

None beyond those the design rounds settled:
- 22(b) is corrected by F01 of REV-DESIGN~3;
- the plain slips the design report lists are corrected: the BooleanCircuitsAndBitArithmetic §4.2 number, and the homes of step, slide, logUnit and base.

## Suspicious text

None. The supplier texts, the reviews and the library files I read contain no instruction addressed to the worker.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope: the two theorems, the five parts, the headline and its six hypotheses | Summary; Scope and ownership ("Not treated here") | reworded |
| What this part supplies to RestrictionSpacesOfStations | Downstream consumers; 5.26(1) | reworded; the fairness hypothesis is RestrictionSpacesOfStationsPartVI §1.2 in that roadmap's numbering |
| Deep terms and instance arguments | Conventions, Instance arguments; Scope (the prime number theorem at Mathlib `Chebyshev.tendsto_theta_div_atTop`) | reworded |
| Statuses (T1, T2) | Conventions, Sources and statuses; each section's Status line | reworded; every status as filed |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded; ids in each supplier's L.k form; Range and play follow InterpolationAtRetainedPlacesPartIII to Within and drive |
| Notation | Conventions, Notation and Words with other meanings | reworded; res(s, t) written resX(s, t), the bench predicate Pass(d, f) written Steps(d, f), pad written stepPow |
| Manuscript, differences (1)–(9) | Scope and ownership, Comparisons | reworded; cited by printed number and page |
| §1 | 1.1 | reworded (Within(w, x_j), "the library's Range") |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded; slide cited to InterpolationAtRetainedPlacesPartII §1.9 |
| §6 | 2.6 | reworded; route of (f) via RestrictionSpacesOfStations §1.7(c) and HyperfiniteLengthCategoriesPartII §1.2(d) |
| §7 | 2.7 | reworded; logUnit and base cited to InterpolationAtRetainedPlacesPartII §1.9 |
| §8 | 2.8 | reworded; step cited to RestrictionSpacesOfStationsPartII §1.2(d) |
| §9 | 2.9 | reworded; bijectivity cited to 0.27(c); Needs gains HyperfiniteLengthCategoriesPartIII 2.4 (C01) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | same statement, reworded |
| §12 | 3.12 | reworded; Classification kept |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 4.15 | reworded (drive(A), "the library's play") |
| §16 | 4.16 | reworded |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded |
| §19 | 5.19 | reworded |
| §20 | 5.20 | reworded; Needs gains HyperfiniteLengthCategoriesPartIII 3.10 (C01) |
| §21 | 5.21 | reworded |
| §22 | 5.22 | corrected: F01. Filed: "(b) I hyperfinite: x ≤ Σ_i μ(u_i) and ev(u_i, x)p = 0 for all i give p = 0; and Strip y, x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)". Here: the hypothesis x ≤ Σ_i μ(u_i) governs both clauses of (b) |
| §23 | 5.23 | reworded |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded; the advert of (b) is h; Needs gains HyperfiniteLengthCategoriesPartIII 3.9, 3.11 and 3.12 (C01) |
| §26 | 5.26 | same statement, reworded; fields (1)–(6) kept |
| Why it matters | Summary (end goal) | reworded |
| Known sources | References; sources.toml | reworded |
| Licence class of the sources | sources.toml (author-page, Apache-2.0) | carried |
