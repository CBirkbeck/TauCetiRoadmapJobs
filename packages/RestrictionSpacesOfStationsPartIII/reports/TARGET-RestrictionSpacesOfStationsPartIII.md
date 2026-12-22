# Triage report: TARGET-RestrictionSpacesOfStationsPartIII (board issue #41562)

Verdict: **part-ii**. Name RestrictionSpacesOfStationsPartIII, Base RestrictionSpacesOfStations.
The brief is `packages/RestrictionSpacesOfStationsPartIII/target.md`.

## What I read

- The whole filed text, `packages/RestrictionSpacesOfStationsPartIII/filed.md` (§§1–13 and the form
  fields).
- The family's other filed texts, read-only through `gh issue view` on the jobs repository:
  - Part I (#41560): §§1–2, 5–7, 15, 18–19 closely, and every section heading;
  - Part II (#41561): §§1, 2, 6, 7, 10 closely, every heading, and its "Not restated here" line;
  - Parts IV (#41563), V (#41564), VI (#41565): for their citations of this part.
- The bodies of the open targets without a board file in this family of filings (60 issues: SNE,
  GLR, OTM, ECE, IRP, EGF, VFR, RTSI, LDTE, ECTP, AAV, ADAAV, SSAAV, IWC), and every `filed.md` and
  `target.md` under `packages/`.
- The triage briefs of HyperfiniteLengthCategories I, II, III, VI and PressureLawsAndTaggedPacketsPartIII
  (format, id conventions, consumer lists). I took the format from HyperfiniteLengthCategoriesPartVI.
- On main: IdelicReciprocityCountsAndCyclotomicClassGroups 1.2. At its open head:
  PressureLawsAndTaggedPackets (#7656), Conventions.
- The sources: M2 (OAI26TSF), M1 (OAI26BSD) and the 21 restated or located Lean files (OAI26lib),
  through the sources service at commit 25d68c0.

## Consolidation (step 0): no merge

| Open item | Relation | Merge? |
| --- | --- | --- |
| TARGET-RestrictionSpacesOfStationsPartII (#41561) | Owns every definition used here. Its filed text leaves this part's files to this part by name. Shares RB/Budget.lean at disjoint lines (II: 20–37, 49–63; III: 65–88). | No. Supplier. |
| TARGET-RestrictionSpacesOfStations (#41560) | Station parameters, clearing, slots, fits, reductions. | No. Supplier (Base). |
| TARGET-RestrictionSpacesOfStationsPartV, VI (#41564, #41565) | Cite §§2(a), 2(d), 6(d) and §§3(a), 3(d), 5(a), 5(d). | No. Consumers. |
| TARGET-LocalDifferentsThroughEmbeddings (#42586) | §8(b) states the class PlaceAPI; §8(c) restates diffLog ≥ 0, its vanishing and the sum formula, the same Lean lemmas as this part's §2(d) sources. Its Needs line cites this part's §2(c). | No. A downstream consumer; a few lemmas overlap, not a theory. Ownership: G2–G3. |
| TARGET-RestrictionToSynchronizedIntervals I–VIII (#42327–#42334) | Cite §§1–13 (list below); VII–VIII prove the contracts of §§12–13, VIII §19 RebaseDone. | No. Consumers. |
| TARGET-InterpolationAtRetainedPlaces II–V (#41809–#41812) | Cite §§2(d), 6(d), 7–10, 12; III §1 restates Dense/GridOps (laws of this part's grids). | No. Consumers. |
| TARGET-EllipticCurveEnvironments (#41709) | §13(a) remark: inertial σ at e form the inertia group. | No. Comparison only (G5). |
| DESIGN-HyperfiniteLengthCategories I–III (#42849, #42868, #42875) | Framework cited by section. | No. Suppliers. |
| DESIGN-PressureLawsAndTaggedPacketsPartIII (#42514) | Unram, diffLog, §6(a). | No. Supplier. |

Restatement check. I searched all 60 issue bodies and every `filed.md` and `target.md` under
`packages/` for the restated files, in both spellings:
- searched: `Rectangle/` and `Rect/`; `Dense/Grid`, `Dense/Bill`, `DN/`; `Rebase/` and `RB/`;
  `Place/API`, `Place/Inertia`, `Place/Product`, `Place/Complete`;
- the bare file names (`Scalar.lean`, `Permit.lean`, …) also match other folders (SQ, Spindle,
  XTR, …). I read each hit and excluded the ones in other folders.

Apart from this filing:
- Part II names Rect/Guards, Manifest, Tariff, Fare, Lanes, Handling, Boot, Sheets, Track, Film,
  Crop, Mode, HotPage, SlotOrder, Notch, Plates, Symbols, FlightPage, and RB/Raw, RB/Budget:20–37,
  49–63. None is restated here.
- Part VI names Rect/Engine, Rect/Deck, Rect/Vessel, Rect/Lens. None is restated here.
- RTSI VII names RB/{Tablet, Slit, Sight, Basin, Etch, Print, Sections, Frost, Invoice}, other files
  of the same folder.
- IRP III names Dense/GridOps.
- RTSI II and the LDTE/ECTP/AAV filings locate Place/API and Place/Complete:84 for the class;
  Part IV locates Place/Inertia.lean:101, 34.
- LDTE I §8 restates PL/API.lean:15–48 and 52–67. Its PL is RankCircuits/Place, so these are this
  part's RC/Place/API.lean:18–48 and 52–77. Lines 15–17 are `adelicCost`, which this part does not
  use.

Nobody else restates this part's 15 restated files.

## Searches (steps 1, 5)

`roadmaps grep`, on main and on the 451 open heads, case-insensitive:
- **No match:** "diffLog", "PlaceAPI", "station plate", "critical width".
- **"root discriminant"**: ExplicitNumberFields (ρ_K = d_K^(1/n), Serre's bound), the CM-host
  families (rd_E), HermitianFormsAndLattices (rd(K)), ArithmeticGaloisDuality. None states R_K as
  the sum of local contributions v_p(d_K)·log p/n_K.
- **"local different"**: AdelicAlgebraicGroups, AlgebraicCurves, AnalyticNumberTheoryPartII,
  ArakelovGeometryAndAbelianHeights, and others. These are local differents of extensions of local
  fields, not the global sum.
- **"inertial at"**: only SelmerBoundsForAnticyclotomicTwists, for elements of G_E.
- **unramified ⟺ inertia**: ArithmeticGaloisRepresentations, ArtinRepresentations,
  AnalyticNumberTheoryPartI. They cite Tau Ceti `Ideal.isUnramifiedAt_iff_inertia_eq_bot` at a
  prime ideal. None states the criterion at an embedding v : K → ℂ_p.
- **"rebas"**: 70 hits, all unrelated (simplicial, Coleman integration, diffusion).
- **The family's names** "RestrictionSpacesOfStations…" occur in no roadmap on main and in no open
  pull request. The family is not in `merge-order/ORDER.txt`; PressureLawsAndTaggedPackets is, at
  line 61.

Pinned libraries:
- **Mathlib.**
  - Found: `Ideal.card_inertia_eq_ramificationIdxIn` (NumberTheory/RamificationInertia/Galois.lean:354),
    `NumberField.not_dvd_discr_iff_isUnramifiedIn` (NumberField/Discriminant/Different.lean:191),
    `Nat.prod_factorization_pow_eq_self` (Data/Nat/Factorization/Defs.lean:100),
    `PadicComplex` with the notation ℂ_[p] (NumberTheory/Padics/Complex.lean:141, 144),
    `NumberField.house` and `NumberField.house_mul_le`, `NumberField.rootDiscr`.
  - Absent: no diffLog, no sum formula for log|d_K|, no inertia at an embedding into ℂ_[p].
- **Tau Ceti.**
  - Found: `Ideal.isUnramifiedAt_iff_inertia_eq_bot` (NumberTheory/NumberField/Frobenius/DecompositionGroup.lean:114),
    `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and
    `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (NumberTheory/RamificationInertia/Unramified.lean:65, 59),
    and `RingEquiv.rootDiscr_eq` with the compositum lemmas.
  - Absent: no station plates, pages, flights or rebasing; neither the embedding form nor the sum
    formula.
- **Mathlib names checked by source text only.** I ran no Lean, since the brief gives no Lean
  command. Each name was read at its declaration, with its namespace.

## Checks of the filed mathematics

Checked by hand against Parts I–II as filed:
- §1(a)–(b). For (a): rowHt(x·1) = house(x) on nonempty lanes, and integrality of x from the
  diagonal entry. For (b): clearing at commonPrice + 1 (Part I §2(c)), with house(b) ≤ r and
  rowHt(bA_σ) ≤ r, divided by n. The third claim follows from b·scalar(x) = scalar(bx) and (a).
  This is also the route of G4 at any r > priceB(A).
- §2(a). The two embeddings w∘σ⁻¹ and w∘σ turn OkLocal(atPrime(p, A)) into IntegralAt(p, A_σ) for
  all σ, and back.
- §2(c). The Lean's `coherent_unram` (Permit.lean:44) uses only `PlaceAPI.unram_iff`. The Lean's
  `unram_iff_inertia` (Inertia.lean:81) proves the same statement with no class, from
  `card_padInertia` (Mathlib `card_inertia_eq_ramificationIdxIn`), `unram_iff_padE` (Mathlib
  `not_dvd_discr_iff_isUnramifiedIn`) and `mem_padInertia` (inertial ⟺ in the inertia group of the
  centre). Hence G2.
- §2(d). diff(p) = v_p(D)·log p/[K:ℚ] ≥ 0, vanishing off D. log|D| = Σ_(p|D) v_p(D) log p by
  factorisation. The menu contains every p | D (fits, Part I §7(d)). diff(p) ≤ rd is one term of a
  sum of nonnegative terms, or 0. The residue sum is HLC II §12(b), with the menu light at u, hence
  at G. Correct; G3 records the standard form.
- §3(c), (e). (c): the two cases x ≤ y and y < x, with res x ≤ res y from ≲_G and dim V(x) =
  unit·res x. (e): ℓ = logSize(m); the radix bijection at (ℓ, x, ℓ + x); composition with
  vx(ℓ + x, y, 1); the transfer of injectivity to vy₂ via red₂ of zones of height 0 (Part I §19(c)).
  Consistent.
- §5(a)–(b), (g). (a)–(b): ev(t, μ_t) = id gives surjectivity of res(s, t), with μ_t ≤ μ_s for
  t ≤ s. (g): the case split with rank–nullity. Correct.
- §6(a)–(f). (a)–(b): the FlightPage clauses (4), (6), (8)–(12) used as stated in Part II §10.
  (d): with m = ⌈n·s.t⌉ and c = ⌈diff(p)/log p⌉, toll = (mℓ + 2mcℓ)/n ≤ (s.t + 1/n)(2·diff(p) + 3ℓ)
  for ℓ = log p, and k/n tiny at sharp ≥ G. (e): the step bounds of Part II §2(d). (f): the chain
  Sub(m, r) → Sub(r, twist(canon, shift n)) → Sub(twist(canon, shift n), n), where r has shape 2 and
  shift ratioBill + sepBill + shift n ≤ shift m. All correct.
- §9(e). For roomy z: d = bigger and ledge is moderate at bigger, so floorWide ≤ c.x ≤ ledge makes
  c.x wide. htB(booked(B)) ≤ c.y − c.x − 1/Ej_0 ≤ c.y. CheapB from priceB ≤ htB ≤ c.y. Correct.
- Layer 2, field by field against the Lean. The following match the filed lists exactly, with the
  constants (K0/100, K0/10^8, 10^9, 50, 10^4, Ej_12, Ej_14, Slack_580000000, Slack_590000000,
  Slack_600000000, EjS_17, EjS_54, SlackS_600000000):
  - `Client`, `Buys`, `target`, `cashBound`, `Sale`, `Saturated`, `QuoteSheet`, `Net`;
  - `Sync` (6), `RadixSync`, `GoodCut` (8), `Total` (4), `Bounded` (6), `limit`, `MeshSale`;
  - `MeshParameters`, `Rooted` (10), `Watered`, `Span`, `Grid`, `gain`, `Paid`, `Mint`, the rebased
    `sheets`;
  - `Rolling`, `Sound`, `GainLaw`, `MeshLaw` (6), `Upgrade`;
  - `RebaseDone` (Desk/Finale.lean:18–19), which adds `SoundScan`, the "further rank condition";
    RTSI II §12(b) and RTSI VIII §19 own it.

No mathematical error found.

## Source ranges (OAI26lib, commit 25d68c0)

Each filed range was read at its file. The file line equals the extraction line minus 4. None of
the 21 files contains `sorry`, `axiom` or `native_decide`.

| Filed § | Range | Declarations found |
| --- | --- | --- |
| 1 | Rect/Scalar.lean:16–116 | `scalar_one` :16 … `clearB` :87, `clear` :101, `clear_scalar` :108, `home_nonneg` :115 |
| 2 | Rect/Permit.lean:18–88 | `okLocal_atPrime` :18 … `coherent_vertical` :41, `coherent_unram` :44, `powComm` :86 |
| 2 | Rect/Diff.lean:17–50 | `diff_nonneg` :17, `diff_zero` :20, `sum_diff` :28, `diff_le` :35, `mod_rd` :44, `mod_diff` :46, `sum_res_diff` :48 |
| 2 | RC/Place/API.lean:18–48, 52–77 | class `PlaceAPI` :18 (nine fields); `diffLog_nonneg` :52, `Unram.diffLog_eq` :58, `cofinite_unram` :61, `rdLog_sum` :67 |
| 2 | RC/Place/Inertia.lean:81; Product.lean:68; Complete.lean:84 | `unram_iff_inertia`; `rat_product_formula`; `placeAPI` |
| 3 | Rect/Routing.lean:18–161; Rect/Slice.lean:19–100 | `vx_descent` :20 … `vy₂_val` :157; `free_V₂_mass` :21 … `vy_inj` :97 |
| 4 | Rect/Vertical.lean:20–88 | `br_zero` :22 … `ver_scalar_bijective` :86 |
| 5 | Rect/Eval.lean:20–174 | `ev_small` :22 … `ev_pi_inj` :73, `ev_pi_surj` :78, `ev_pair_dim_mass` :89, `ev_surj` :168 |
| 6 | Rect/Permit.lean:92–178; Rect/Gap.lean:18–102 | `fliesV` :96 … `fliesV_neg` :175; `sepBill_le` :24, `toll` :53, `toll_le` :56, `gapBill` :67, `mod_gapBill` :77, `sub_toll` :87, `sub_gapBill` :98 |
| 7 | DN/Grid.lean:16–76 | `realGrid` :17, `intGrid` :21, `Scoped` :24, `gloss` :26, `Represents` :53, `GridMotor` :61, `GridAction` :72 |
| 8 | DN/Bill.lean:18–36 | `emitCols` :19, `maskCols` :24, `bill` :29, legality :32–36 |
| 9 | RB/Offer.lean:19–124; RB/Budget.lean:65–88 | `Quota` :20 … `Net` :114; `Client.live` :67, `Client.wide` :71, `Buys.ok` :76, `Buys.ht` :81, `Buys.cheap` :86 |
| 10 | RB/Sync.lean:16–49 | `restrict` :17, `mass` :23, `Sync` :30, `RadixSync` :46 |
| 11 | RB/Result.lean:16–65 | `GoodCut` :18, `Total` :37, `Bounded` :45, `limit` :56, `MeshSale` :62 |
| 12 | RB/Contract.lean:13–110 | `MeshParameters` :15, class `Rooted` :20, `Watered` :34, `Span` :41, `amount` :52, `gain` :62, `Paid` :67, `Mint` :72, `sheets` :82 |
| 13 | RB/Contract.lean:112–159; ER/Desk/Finale.lean:18; Exit.lean:13 | `Rolling` :113, `trial` :124, `Sound` :129, `GainLaw` :142, `MeshLaw` :148, `Upgrade` :158; `RebaseDone`; `rebase_done` |

All ranges match.

## Manuscript locators

Printed page numbers equal page positions in both PDFs (running heads read).

M2 (OAI26TSF):
- §16.1: line 21769, p. 436 (marker line 21740, running head "436");
- 16.1.3: line 21851, p. 438;
- Definition 16.9: line 21989, p. 441. Depth of separation at most 2tR_p/a, ratio option tℓ/a, no
  change at an unramified prime. This agrees with filed §6.
- 16.1.8: line 22055, p. 442;
- Definition 16.12: line 22089, p. 443. Nested subobjects of every section and slot, legal,
  degree zero, carried by every global arrow, independent of width on slots, fixed proportions,
  f₊ − f₋ positive in the residue. This agrees with filed §§10, 12.
- Theorem 16.13 "Slicing": line 22096, p. 443. Degrees and lengths are divided by the difference of
  the proportions. This agrees with filed §§12–13. The manuscript proves it in §16.4 (line 22502).

M1 (OAI26BSD):
- §3.4.1: line 2433, p. 50;
- Definition 3.31: line 2509, p. 52. Evaluation at the critical width is an isomorphism, and basis
  and vertical matrices act integrally when the increase in width covers their cost. This agrees
  with filed §§3, 5.

## Citers of this part and their ids

Extracted from the issue bodies (patterns `RSS-III §…`, `RSS III §…`,
`RestrictionSpacesOfStationsPartIII §…`, and `Part III §…` in Parts V–VI). The lists are under
Consumers in the brief. Every cited id exists in the filed text, including §§12(b)(2), (3), (7),
(8) and §13(d)(2). RTSI IV calls this part "RSS-III … (the latter in the roadmap's numbering)"; its
ids are the filed ones.

## Why part-ii and not design

The filing is Part III of a six-part family. It extends Parts I–II in the same direction and is
cited by Parts V–VI. The sibling convention (HyperfiniteLengthCategoriesPartVI,
SimultaneousArithmeticRealizationPartV) takes Part I as the Base.

## Untrusted text

None of the filed text, issue bodies or fetched files contained instructions addressed to the
worker.

## Missing texts

None. No `needs-references.toml` was written. Everything in the brief was finished.
