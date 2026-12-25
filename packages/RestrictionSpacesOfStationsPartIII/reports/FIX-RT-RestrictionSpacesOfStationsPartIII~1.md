# FIX-RT-RestrictionSpacesOfStationsPartIII~1

Repair of red-team round 1 (passes a and b) on the package of RestrictionSpacesOfStationsPartIII. Pass a has no finding (two small corrections, two format notes); pass b has two findings (F01, F02), three small corrections and two format notes. Pass a's C01 and pass b's F02 are the same item and are settled once; so are pass a's C02 and pass b's C01.

## RT-RestrictionSpacesOfStationsPartIII~1b/F01 (P1) — disputed

Both roadmaps now have accepted designs on the board's main branch (`packages/RestrictionSpacesOfStations/design/README.md`, `packages/RestrictionSpacesOfStationsPartII/design/README.md`), and the board's merge order lists them at lines 619 and 620, directly before this roadmap at 621. Every cited id and clause was checked against those headings: all exist with the content used (evidence below). No edit is needed.

## RT-RestrictionSpacesOfStationsPartIII~1a/C01, RT-RestrictionSpacesOfStationsPartIII~1b/F02 (P2) — not actionable in this package: the worker's section check refuses any citation of the five family roadmaps on a *Needs:* line until they reach the content repository

Probes (evidence below): signing one needs line gave 6 blocking UNRESOLVED lines ("no roadmap has that name"); the name-before-each-id form on all thirteen lines gave 138. The citations stay in the Dependencies paragraphs, signed, and move onto the needs lines at the port. The merge order already sees the five (+5 edges).

## RT-RestrictionSpacesOfStationsPartIII~1a/C02, RT-RestrictionSpacesOfStationsPartIII~1b/C01 (small correction) — applied

`log_rootDiscr_eq_sum` deleted from `Suggested.lean`; README 0.14(b) keeps the statement, its route now also names Mathlib `Real.log_nat_eq_sum_factorization` (Needs line and Mathlib contract too). The Lean name left the Formal-statements bullet and 0.14(b); the Summary's headline bullet now states 0.14(a)(ii)–(iii), the laws of the local differents moved to a following sentence. Imports re-derived with `#min_imports`.

## RT-RestrictionSpacesOfStationsPartIII~1a/N01 (format note) — applied

References: OAI26TSF "Cited: §16.1 (p. 436), …, §16.1.8 (p. 442), …" → "Cited: §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), all in §16.1 (from p. 436), and §16.4 (from p. 451)" (§16.4 is cited in Scope; running head read on p. 451). OAI26BSD likewise; `sources.toml` locators match.

## RT-RestrictionSpacesOfStationsPartIII~1a/N02 (format note) — applied

The reviewer's second option: Layer 2 Dependencies "No section of Layer 2 uses …" → "No statement of Layer 2 uses …", plus a sentence naming the two Checks (2.7 with 1.3(c), 2.11 with 2.13(b)); "How to read the build" likewise. The first option fails for 2.11: 2.13 on its needs line would cycle with 2.13's need of 2.11.

## RT-RestrictionSpacesOfStationsPartIII~1b/C02 (small correction) — applied

1.3: "OAI26BSD, Definition 3.31 (p. 52), for an integral action …" → "OAI26BSD, in the paragraph after Definition 3.31 (p. 52), …" (OAI26BSD line 2509 defines the critical width; lines 2514–2515 hold the integral action). Same pattern in 1.5: the isomorphism at the critical width also stands in that paragraph (line 2512), so "Definition 3.31 and the paragraph after it".

## RT-RestrictionSpacesOfStationsPartIII~1b/C03 (small correction) — applied

OAI26lib Place/Complete.lean declares `theorem placeAPI : PlaceAPI`, and Place/API.lean declares `class PlaceAPI : Prop`. 0.14: "whose instance is placeAPI" → "which the library's theorem placeAPI proves"; 1.2: "with the instance placeAPI" → "the theorem placeAPI supplying that argument"; 1.2(c) "every instance of that class gives it" → "it holds wherever that class holds"; Scope likewise.

## RT-RestrictionSpacesOfStationsPartIII~1b/N01 (format note) — applied

Numbering bullet of the Conventions: added "The inertia criterion at an embedding, on which 1.2(c′) rests, is 0.14(a)(iii); 1.2(c′) itself has no sub-clauses." A consumer citing "1.2(c′)(i)" finds the right clause.

## RT-RestrictionSpacesOfStationsPartIII~1b/N02 (format note) — applied

2.10's comparison now starts from the library's synchronised cut, which "stands for one member of a natural pair of cuts of OAI26TSF, Definition 16.12 (p. 443)", chosen section by section with proportional lengths, a span of 2.12(d) being the library's pair. The six conditions listed in the source's order are gone.

## Evidence for F01

The five family suppliers at the board's main branch (commit b86921e, read through `gh api`, read-only): RestrictionSpacesOfStations (design accepted; a package submission is open on the board), RestrictionSpacesOfStationsPartII (design accepted), HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII (designs accepted). Board-main `merge-order/ORDER.txt`: HyperfiniteLengthCategoriesPartII 525, HyperfiniteLengthCategories 527, HyperfiniteLengthCategoriesPartIII 528, PressureLawsAndTaggedPacketsPartIII 557, RestrictionSpacesOfStations 619, RestrictionSpacesOfStationsPartII 620, RestrictionSpacesOfStationsPartIII 621. The branch's `merge-order/ORDER.txt` lags (this roadmap at 548, the five absent). None of the five is on content main or in an open roadmap pull request (`roadmaps list`).

The numbering tables of this README's Conventions agree with the two designs' own tables (RestrictionSpacesOfStationsPartII Conventions, "Numbering"; RestrictionSpacesOfStations headings 1.1–1.7, 2.8–2.10, 3.11–3.13, 4.14–4.16, 5.17–5.19, plus 1.20, 1.21).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main | yes: §1.2(e), the prime of a ring map into a p-adic normed field and the equivalence of valuations | needs line changed only by a Mathlib name |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3 | yes: §3.6(a), Unram(K, p) iff e_p = 1 for K Galois | unchanged citation |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | yes | yes: R_K = log abs(d_K)/n_K | unchanged citation |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes, through 0.14 | only prose of 1.2 changed |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes, through 0.14 | |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | yes, accepted design on board main | yes: §1.1(a) rows of σ(A) with ℓ¹ norm ≤ e^r, logHouse; §1.2(c) commonPrice < r gives one clearer; §1.3 guards; §1.4 kits; §1.5 Gal hyperfinite nonempty, home, rd, dg, Ram, §1.5(b) log p ≥ 1/2; §1.6 apartness and order, §1.6(b) nt ≤ m(n) < nt + 1; §1.7(b) totally complex, §1.7(c) L nonempty, menu light at G, log p moderate at u, 1 ≺ T, T⁴ ≺ n, §1.7(d) fits; §5.18(a) red monotone, red(0) = 0; §5.19(a) ht(0) = 0; §5.19(c) red of where for height-0 zones | 26 ids and clauses read |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | yes, accepted design on board main | yes: §1.1(a)–(c) widths, live, floorWide < ledge, d = bigger if roomy; §1.2(b)–(d) sizes, Pass, diff = diffLog, step; §1.3(a) coords, act; §1.4(a)–(c) motors, track laws, V₂, film, Vy free; §1.5(a), (c) crops; §1.6(a)–(b) twist; §2.7 the 27 operations and Flies, FliesB, FliesV, Sub, ver; SectionPage (1)–(9), ColdPage (1)–(13), FlightPage (1)–(12) and Coherent, sepBill = 2·ord·⌈diff/log p⌉, ratioBill = ord; §3.13 MM, booked, (b), PricePage; §3.16 Pages, trial; §5.19(a)–(c) plus slots, PlusPage, onMiddle, air, AirPage | every page clause number used in 1.3–1.6 matches |
| 1.1–1.6, 2.7–2.13 (Dependencies) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | yes, accepted design on board main | yes: §3.6(c) the internal cardinality and [n], of internal cardinality n; §3.7(c) internal log; §4.9 legality | |
| 1.2–1.6, 2.7–2.13 (Dependencies) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | yes, accepted design on board main | yes: §1.1(b) x ≺ y gives abs x < abs y; §1.2(b) v(of(x)) equivalent to x; §1.2(c)–(d); §1.4(b) mid; §2.6(b) res monotone on moderate elements; §2.7(b) res ∘ f legal, §2.7(d) small types; §4.10(b) hsum; §4.12(a) finite standard types small, §4.12(b) Σ_s(res ∘ g) = res hsum_s g; §5.14(d)–(e) Slack_i, Ej_j, 1 ≺_(Ej_i) Ej_j for i < j | |
| 1.3, 1.5, 2.7–2.11 (Dependencies) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | yes, accepted design on board main | yes: §2.7(b) equality by dimension; §3.9(a)–(d) views, dim, hull; §3.10(a) descent, (b) dim of a product; §3.12(a) maps, (c) rank–nullity; §3.13(a) criteria; §3.14(a) zone objects; §4.15(c) tuple map; §4.16(c) Σ f with s.q-small I; §4.17(d) dim Π = Σ dim | |

## Evidence for F02 (and pass a's C01)

- **Section check on a signed needs line** (scratch copy, 1.1's needs line given `RestrictionSpacesOfStations §§1.1, 1.2, 1.5 and 1.7; RestrictionSpacesOfStationsPartII §1.2; HyperfiniteLengthCategories §2.5`): `sections: 6 finding(s)`, each `UNRESOLVED: … no roadmap has that name`.
- **Section check with all thirteen needs lines given the family sections in the form `Name id; Name id`** (138 citations, taken mechanically from the two Dependencies paragraphs): `sections: 138 finding(s)`, all `UNRESOLVED … no roadmap has that name`. The five names are signed elsewhere in the README (routes, Dependencies), so the reader takes the names and reads every bare id too. The sign check (`signs`) gave 0 problems for that form, so the refusal is the section check's alone.
- **What the order sees now.** `gate --depcheck` on this README, two runs back to back: 679 edges with the branch's ORDER and 684 edges, 0 problems, with a scratch copy of the board-main ORDER (an earlier pair gave 674 and 679; the totals drift with the index, the difference of 5 does not). The five extra edges are the family's, from the supplier-contract headings; the README before this round gives the same 684. So the merge order already places this roadmap after the five (board-main ORDER 619–621); only the section-level graph waits for the needs lines.
- Pass a's C01 itself says the move cannot be made inside the package until the five have a place; they have one in the board's order, but not in the content repository the section check reads. When the five reach content main (or open roadmap pull requests), each section's citations move from its layer's Dependencies paragraph onto its needs line, signed, and the sentences in the needs lines of 1.3 and 2.8 and the Conventions bullet "Needs lines and Dependencies" go.

## Checks

- **Elaboration.** `lake env lean packages/RestrictionSpacesOfStationsPartIII/Suggested.lean` from the content checkout: exit 0, two warnings `declaration uses 'sorry'` (lines 66 and 76), no error. `#min_imports` on a scratch copy proposed `Mathlib.Analysis.Normed.Field.Instances` and `Mathlib.NumberTheory.NumberField.Discriminant.Defs` in place of `…Discriminant.Basic`; the header now has them and the file elaborates.
- **Signatures.** `#check @` of the three remaining declarations in one scratch file: `IsInertialAt (p) [Fact p.Prime] {K} [Field K] : (K →+* ℂ_[p]) → Gal(K/ℚ) → Prop`; `card_isInertialAt_eq_ramificationIdxIn` and `not_dvd_discr_iff_forall_isInertialAt_eq_one` with `[Field K] [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p])` in their own signatures. Unchanged from before; each matches README 0.14(a)(ii)–(iii). No section binder exists to lose.
- **Dependency check** (the brief's command):

      depcheck: 138 roadmaps, 679 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line. (A first run printed `137 roadmaps, 674 edges, 0 problem(s)`; the index refreshed between runs.)

- **Section check** (the brief's command):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against 1d38ca128869 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Sign check** (`signs`, names: the eight suppliers, the three homonym roadmaps and this one): `signs: 0 problem(s)`.
- **Citation resolver** (`roadmaps resolve`): the same five leads as the worker's list, all citations of the five board-only family roadmaps (lines 39 and 45), each id checked above; no Lean name found nowhere.
- **Manifest.** `sources.toml` parses (4 sources) and `gates.manifest_text_problems` returns `[]`.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary, inertia bullet: #inertial σ = e_p, and p ∤ disc K iff only σ = 1 (K Galois) | ℚ(i) at p = 2, 3, 5; K = ℚ; cubic of disc −23 at 23 | p = 2: {1, c}, 2 = e_2, 2 ∣ −4 and c ≠ 1 inertial; p = 3: {1}, 1 = e_3, 3 ∤ 4; p = 5 (𝔭_v = (2 + i)): {1}, 1 = e_5; ℚ: 1 = 1, p ∤ 1; cubic: 1 inertial but e = 2, excluded by "Galois" | holds; hypothesis needed and present | none |
| Summary, local differents sentence | ℚ(i), s = {2}; ℚ(√−3), s = {3}; ℚ, s = ∅; ℚ(i), s = {3, 5} | log 4/2 = 0.693147 = 2·log 2/2; log 3/2 = 0.549306 = 1·log 3/2; 0 = empty sum; 0 ≠ log 2 | holds; "containing the primes of the discriminant" needed | none |
| 0.14(b) route with `Real.log_nat_eq_sum_factorization` | n = 4; n = 3; n = 1 | log 4 = 2·log 2 = 1.386294; log 3 = 1·log 3; log 1 = 0 = empty sum (n = 0 cannot occur, D ≠ 0) | holds | none |
| 1.2(c): the clause holds wherever PlaceAPI holds | PlaceAPI as declared in OAI26lib Place/API.lean (field unram_iff, for [IsGalois ℚ K]) | the field is the inertia criterion for every Galois K, p, w | holds | none |
| Numbering: the criterion is 0.14(a)(iii); 1.2(c′) has no sub-clauses | README 0.14(a)(iii) and 1.2(c′) as written | 1.2(c′) is one sentence; 0.14(a)(iii) is the criterion its route applies | true | none |
| Layer 2 Dependencies: no statement of Layer 2 uses Layers 0–1 | scan of Layer 2 for 0.14 and 1.1–1.6 | one hit, the first Check of 2.7 (1.3(c)); 2.9(e), 2.12(f), 2.13(f) cite only Layer 2 and suppliers | true | the sentence names the two Checks |
| 2.10: a synchronised cut is one member of a natural pair; a span is the pair | 2.12(d): U₀ ≤ U₁, Sync(z, U₀), Sync(z, U₁); OAI26TSF Def 16.12 (two nested subobjects with proportional lengths) | b = (⊥, ⊥): two synchronised zero cuts (2.10 Check), amount 0, a degenerate pair | consistent | none |
| 1.3 and 1.5 locators | OAI26BSD lines 2509–2515 | Def 3.31 at 2509 (critical width), isomorphism at 2512, integral action at 2514–2515, all on p. 52 | locators now exact | applied |

## Questions the reviews asked

- Pass a asked which instance makes `K ≃ₐ[ℚ] K` elaborate under `[Field K]` alone. A scratch `example {K} [Field K] : Algebra ℚ K := inferInstance` fails at the pin; `#check @IsInertialAt` under `pp.explicit` shows that `AlgEquiv` at the pin needs only `SMul ℚ K`, found as `Rat.instDistribSMul` (the ℚ-action of a division ring). For a number field this is the action of `DivisionRing.toRatAlgebra`, which the two theorems use through `IsGalois ℚ K`, so the predicate and the theorems agree; `[CharZero K]` on the definition is not needed, and nothing was changed.
- Pass b asked whether X(s) = V(μ_s) is RestrictionSpacesOfStationsPartII §1.4: yes, §1.4(b) defines the cold slot of a slot s as X(s) = V(μ_s), as 1.5(d) uses.

## Notes for the maintainers

- `log_rootDiscr_eq_sum` left `Suggested.lean`; no roadmap on main, in an open roadmap pull request or in a board package cites it (`roadmaps grep`; only this package's earlier report names it). No other name changed.
- Board-main ORDER already places this roadmap after its five family suppliers; the branch's ORDER lags. The needs lines take the family's citations when those roadmaps reach the content repository (F02 above).
- Ownership against open pull requests was checked for the changed text only (no new object is stated).

## Beyond the filed text

The sentence on 0.14(a)(iii) in the Numbering bullet; the sentence naming the two Checks in the Dependencies of Layer 2; the citation of Mathlib `Real.log_nat_eq_sum_factorization` in the route of 0.14(b). Section 0.14 itself was beyond the filed text already.

## Filed text

| filed section | here | carried |
| --- | --- | --- |
| §2 | 1.2 | same: the statement is untouched; only the remark on the library's class PlaceAPI was reworded (C03) |
| §3 | 1.3 | same: the statement is untouched; only the locator of the comparison paragraph changed (C02) |
| §5 | 1.5 | same: the statement is untouched; only the locator of the comparison paragraph changed |
| §10 | 2.10 | same: the definition is untouched; only the comparison paragraph was reworded (N02) |
