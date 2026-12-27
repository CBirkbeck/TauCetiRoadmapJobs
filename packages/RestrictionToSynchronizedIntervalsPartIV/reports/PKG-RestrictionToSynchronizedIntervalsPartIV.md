# PKG-RestrictionToSynchronizedIntervalsPartIV

Package of the accepted design (REV-DESIGN~3: accepted, 0 findings, small correction C01 and format note N01).

Deliverables: `packages/RestrictionToSynchronizedIntervalsPartIV/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as the family's packages RestrictionSpacesOfStationsPartIII and InterpolationAtRetainedPlacesPartIII have it), `sources.toml` (unchanged: the three works the README cites, with their `cited_for` ids), and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so there is no unit to write and no entry to remove.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Hearing at every width: for plain plates with the pages and the plus page, a full U and a live heard slot s, ev(s, x)(R_x) ≤ R_(μ_s) for every width x, and ver(s, A) keeps R_(μ_s) for every OK matrix A of height moderate at d | 1.3 | not statable: internal universe, transfer and legality (HyperfiniteLengthCategories); scales, ≼/≺/≲/≈, moderate elements, R_G and res (HyperfiniteLengthCategoriesPartII); length categories at a scale with objects, maps, dimensions and leakage (HyperfiniteLengthCategoriesPartIII); station parameters and slots (RestrictionSpacesOfStations); widths, live and plus slots, matrices and heights, plates, ev, br, the pages and the plus page (RestrictionSpacesOfStationsPartII); marquees, spreads, reaches, full cuts and cues (RestrictionToSynchronizedIntervalsPartIII) |
| Branch stability: under those hypotheses, k fork-ready at G, a ribbon fitting k and the k bit matrices keeping R_(μ_s), every CheapB branch family keeps R_(μ_s) | 2.6(b) | not statable: the carriers above, plus branch families, prices and branch actions (RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII), Z_G acting on objects (VerticalFluxReduction), forks and their descent (RestrictionToSynchronizedIntervalsPartIII) |
| The guard theorem with radix synchronization: a rig, a U of height-zero zone kept by every guard map is attuned; the zone of the spread of an attuned U is radix-synchronized | 4.12, 4.13(c) | not statable: the carriers above, plus heights of zones, the integer grid, grid actions, RadixSync, powers over internal index types, integer tables, logUnit and base, paddles, notches, rows and the dial theorem |
| The probe law: the height of the zone of tube(c, f)⁻¹(U^Ports) is costCart(c, f, zone of spread U) | 4.14(d) | not statable: the carriers above, plus column masks, bills, quotes, clients, carts and costCart (RestrictionSpacesOfStationsPartIII), links and parcels (RestrictionToSynchronizedIntervalsPartIII) |

Mathlib's `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean:45) is an ultrapower of ℝ with none of these structures, and the pinned Tau Ceti's finite-length abelian categories (`TauCeti.CategoryTheory.Abelian.HaradaSai`) carry no scale and no residue-valued dimension; the docstring and the Tau Ceti contract say so. The clauses 2.4(a′) and 2.4(c′) are statable at the pins but are identities of functions on a type with values in a ring, not headlines; the docstring names them and they stay README targets (as the design's Conventions planned).

So `Suggested.lean` declares nothing: one module docstring naming the four headlines and what each lacks, an empty `namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIV`, header `module` then `import Mathlib.Logic.Function.Basic` (where `Function.invFun`, the tool of 2.4(c′), lives).

## Elaboration

`lake env lean <Suggested.lean>` from the content checkout: exit 0, no output. 0 `sorry` warnings (nothing is declared), no other message.

`#check @name` scratch: since the file declares nothing, there is no declaration type to compare. Instead the 17 library names the README cites were checked in one scratch file at the pins (Mathlib 9a422c5, toolchain of the content checkout): `Fintype.equivFin`, `Function.invFun`, `Function.leftInverse_invFun`, `IsGalois.card_aut_eq_finrank`, `Nat.ceil_lt_add_one`, `Nat.floor_le`, `Nat.le_ceil`, `Nat.lt_floor_add_one`, `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.pow_log_le_self`, `Nat.testBit`, `Nat.testBit_eq_decide_div_mod_eq`, `NumberField.Embeddings.card`, `Real.log_le_self`, `Real.log_le_sub_one_of_pos`, `Real.log_nonneg`. All elaborate, none is deprecated, and their hypotheses are the ones the README uses (`Real.log_le_self` needs 0 ≤ x; `Nat.floor_le` and `Nat.ceil_lt_add_one` need 0 ≤ a; `leftInverse_invFun` needs a nonempty domain and injectivity; `NumberField.Embeddings.card` an algebraically closed target of characteristic zero; `IsGalois.card_aut_eq_finrank` finite dimension and Galois). The files named in the Mathlib contract were confirmed: Logic/Function/Basic.lean:521, 546; Algebra/Order/Floor/Semiring.lean:47, 63, 179, 357; Analysis/SpecialFunctions/Log/Basic.lean:215, 309, 318; NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61; FieldTheory/Galois/Basic.lean:106; Data/Nat/Log.lean:170; Data/Fintype/EquivFin.lean:79.

## Changes from the accepted design

- **C01 applied.** 1.1(a) gains the sentence that the plus-slot condition of RestrictionSpacesOfStationsPartII §5.19(a), stated there for plain plates, involves the station parameters only (loft and slotCap are values of scales built in RestrictionSpacesOfStationsPartII §1.1, bar is a setting of RestrictionSpacesOfStations §1.7(c); both confirmed in those texts) and is read for them; 3.9(d) says the same in a clause. RestrictionSpacesOfStations §1.7 joins 1.1's Needs line and Dependencies.
- **N01 applied.** The Conventions' dictionary of library names gains "the node type Nodes(N) of the mesh Row and its points tick step".
- **Citation form.** Seven suppliers are accepted board designs in the merge order but neither on content main nor in an open pull request: HyperfiniteLengthCategories (ORDER 529), its Parts II (527), III (530) and V (532), VerticalFluxReduction (627), RestrictionToSynchronizedIntervals (638) and RestrictionToSynchronizedIntervalsPartIII (651). Signed, the section check refused them: 73 `UNRESOLVED: … no roadmap has that name`. On the 16 Needs lines and the 5 Dependencies paragraphs they are now written with the full name before every id and no sign (74 citations converted); prose, the Conventions, the contracts and Scope keep the sign, and a Conventions sentence states the form. The six suppliers with open pull requests (RestrictionSpacesOfStations and its Parts II and III, InterpolationAtRetainedPlacesPartII and PartIII, ExtractionOfGaussianFlags) stay signed and are read at their heads. Evidence that no edge is lost: on a scratch clone of content with the 13 supplier texts added (the seven board designs from the board's main branch, the six pull-request heads), `gen_goals.Closure.stated_edges` gives 184 edges for the signed text and 184 for the bare text, identical line for line (28 internal, matching the Needs lines exactly; no bare supplier id is read as an own id although 1.1, 1.2, 1.3, 1.7, 2.5, 2.6, 2.11, 3.12, 3.13, 3.14 and 4.11 are ids of both); `check_sections.py` on that clone gives 0 UNRESOLVED, and a bogus `HyperfiniteLengthCategoriesPartIII 3.97` gives 3 UNRESOLVED ("not in the README"). Depcheck: 964 edges before and after. Re-sign each name when it gets a content pull request.
- **Summary.** Trimmed from 534 to 503 words; the branch-stability headline names the condition exactly ("priceB(A) moderate at d", the definition of CheapB in RestrictionSpacesOfStationsPartII §1.2(b)); the guard and probe headlines say "whose zone has height zero", as 4.12 and 4.14(d) do.
- **Tau Ceti contract.** "the pinned Tau Ceti has no … length categories" became "no length categories at a scale", naming the module whose finite-length abelian categories are another notion (`TauCeti.CategoryTheory.Abelian.HaradaSai`, line 23 of its docstring).

Every target, Check and worked example of the design stays, with its id.

## What the README could not support

Nothing beyond the Lean statements above. Every section's statement and route are carried.

## Notions moved down from later roadmaps

None. RestrictionToSynchronizedIntervalsPartVIII (not in the merge order, filed text only) is named in prose only (Summary, item 1 of What the manuscripts state, Downstream consumers).

## Duplication sweep

Searched main and the open roadmap pull requests (`roadmaps grep -i --readme-only`) by object: attuned, guard menu/guard map, heard/hearing, jingle, ribbon, bit matrices, mesh slot/slot mesh, peers, probe law/probe of a quote, cuff, evaluation leakage, radix-synchroni, unpacking/binary labels/testBit; and the pinned Tau Ceti for hyperfinite, length category, ultrapower, hyperreal, nonstandard, slots.

- No match for attuned, the guard menu, jingles, slot meshes, the probe law, the evaluation leakage.
- radix-synchronized: only RestrictionSpacesOfStationsPartIII §2.10, which defines it and is cited.
- heard/hearing: InterpolationAtRetainedPlaces, its Parts III and V use "heard entropy" (heardEnt), another object.
- bit matrices: ExtractionOfGaussianFlagsPartIII's are 0/1 matrices indexing flags, another object. peers: NoPatchRuleByDiagonalizationPartIII/VII and LocalCertificationOfGraphProperties, other objects. ribbon, cuff: ribbon categories and knot theory.
- Tau Ceti: "length category" occurs only as finite-length abelian categories (HaradaSai); no internal universe, plates, slots or cuts.
- Mathlib: the classical tools of 2.4(a′), (c′), 3.8(a′), 3.9(a), 5.15 are cited (contract), not restated; their hyperfinite transfers are this family's.

Removals: none. Ownership against open pull requests was checked (the job's list of 171 open roadmap pull requests, all searchable through `roadmaps grep`).

**Two owners of pocket scales (not this roadmap's to settle).** RestrictionToSynchronizedIntervals §4.12(a) and RestrictionToSynchronizedIntervalsPartIII §1.7(d) both define a pocket scale as 1 ≺_v(G) log H, in the accepted designs on the board's main branch; Part III's Scope says Part I "comes later", while the merge order has Part I at 638 and Part III at 651. Both are earlier than this roadmap (652). 5.15(a) cites RestrictionToSynchronizedIntervals §4.12(a), as filed ("Part I §12(a)"), and RestrictionToSynchronizedIntervalsPartIII §1.7(d) for the size of function types, as filed.

## Adversarial pass

Script: scratch `adv/adv.py` and `adv/chair.py` (pure Python). Standard numbers test the displayed arithmetic only; the station's parameters are infinite.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⊂ plus; port margin; C01 reading | loft = 0.5, 3, 10; bands (1, 2), (1/bar, 2/bar) | loft + 1 = 1.5, 4, 11 against loft² + 2 = 2.25, 11, 102 and ports = 3, 11, 102; first band 1/a = 1 ≤ slotCap; second 1/a = bar > slotCap, plus not live. loft = v(mid(basic, bigger)), slotCap = v(mid(u, mid(u, basic))) (RestrictionSpacesOfStationsPartII §1.1), bar a setting (RestrictionSpacesOfStations §1.7(c)) | margin > 0; strict inclusion; plus slots depend on the parameters only | C01 sentence added |
| 1.1(b) jingles | i = 0 | base⁰ = 1, jingle(0) = vx(1, ports, 1) | low digit first | none |
| 1.2(d) step law, leakage laws | all subspaces of 𝔽₂³ (16), all 512 linear maps | D(V ⊔ P, P) = D(V, P): 0 failures in 4096 triples; monotone/antitone: 0 failures; D(φS, φW) ≤ D(S, W): 0 failures in 131 072; lines S ≠ P: D(S ⊔ P, P) = 1 = D(S, P), mirror gives 0 and 1 | laws used hold; mirror fails | none |
| 1.3(a) mean value | leakages (0, 1, 0, 1); all nonincreasing sequences of length 5 with values < 3 starting at 0; x = 0, 2.5 | indices with 3(s_i − s_(i+1)) ≤ s_0 − s_3: {0, 2}; 0 nonzero sequences; x̂ = 1, 3 with x < x̂ ≤ x + 1 | step law forces vanishing | none |
| 1.3(b) | ht A = 1/2 | Pass(μ, μ, A) asks μ + 1/2 ≲ μ: false | width enlarged by ht A needed | none |
| 2.4(a), (a′) | 2 × 2 integer matrices (noncommutative), 300 random reels beating at j + 1, labels 0–69; 200 winds with r ∈ [−5, 5] | split: 21 000 checks, 0 failures; wind identity and beat at j: 0 failures; a(i) = i·1 at j = 1, f = 6: a(6) = 6 against 2; E₁₂E₂₁ = E₁₁, E₂₁E₁₂ = E₂₂; bits of 5 at j = 0..3: 1, 0, 1, 0; bit = testBit for x < 512, j < 10; variant "mod 2^j against 2^(j−1)" gives 1, 0, 1 at j = 1, 2, 3 | beat at j + 1 needed; only 0, 1 central | none |
| 2.4(c), (c′) | k ≤ 4, every size m ≤ 2^k of Γ, random injective labels, 2 × 2 matrix values | beat at k, read = A, values among A: 0 failures; equal labels force equal reads | injectivity and Γ ≠ ∅ needed | none |
| 2.5(c) allowances | k = 3, 2, 0; k = j = 0 | x + 0.75, 0.5, 0.25, 0; x + 0.667, 0.333, 0; at k = j = 0: al(x, 0, 1) = x − 1, truncated reading x | difference in ℝˢ | none |
| 2.5(a), (b) | i = 0, 1; bit ≡ 1, ≡ 0; k = 1 | scalar 0 and id; map = child at 1, resp. 0; samples(1) = 8 | consistent | none |
| 2.6 | k = 2; ℚ(i), A = vert(scalar(1/2)) | allowances h, h + 1/3, h + 2/3; 2·A = vert(1), height 0 ≤ (log 2)/n + 1/n | (b) reaches A, (a) does not | none |
| 3.7 | A = 0, y = μ_s; A = vert 1 | MM = v(x) × kernel zone, height 0 + height(kernel zone); kernel of ev(s, μ_s) = ⊥, zone den, height 0; (a, a) ∈ MM for x ≤ y | kernel in the second factor | none |
| 3.8(a), (a′), (b) | x = ε = 10⁻⁹, y = 2ε; bands (1, 2), (1 + ε, 2); bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | log y − log x = 0.693147, 1/x − 1/y = 5·10⁸; Δℓ = 1.0·10⁻⁹ ≈ ε; second pair max a = 1 + 2ε > min b = 1 + ε | moderate 1/x and 1 ≼ μ_s needed | none |
| 3.9(a) rounding | N = 1..29, 200 random x each; N = 10, x = 0.37 | 0 failures; ticks 0.3 ≤ 0.37 ≤ 0.4 and 0.37 ≤ 0.4 ≤ 0.47; x = N gives i = 100 = N² | axis of N² + 1 points needed | none |
| 3.9(c) inward chair; (d) | 20 000 random bands, N ∈ {50, 100, 1000}; (1.05, 2.1), (1, 1.95), (1, 1 + 1/(2N)) at N = 10 | 18 failures, all with b − a < 2/N (excluded: in (c) b − a ≥ v^(−c″) ≫ 1/N), 0 among b − a > 2/N; (1.1, 2.1, 1.0) and rounding a down gives 2.1 > 2.0; (1.0, 1.9, 1.0) below s; last band: no chair | inward, below s; residue 0 excluded | none (3.9(d) clause, C01) |
| 3.10 | res μ_s = 0; res μ_t < res μ_s | dim X(s) = 0 so ⊥ = ⊤; kernel of the surjection has dimension unit·(res μ_s − res μ_t) > 0 | equal residues needed | none |
| 4.11 | depth 2, k 3, N 1, ports 11; k = 0 | 4·24·3·8·121 = 278 784; 0 at k = 0 | count right; [k] empty at k = 0 | none |
| 4.12 | ⊥, V(1); dial at k = 0 | both kept by every endomorphism, zones of height 0; logUnit(10) = 14, so logUnit(n)·W ≥ 2 > 2⁰ | extreme cuts attuned; k ≥ 1 from the dial | none |
| 4.13 | U = ⊥, V(1) | mass 0 = dim ⊥, dim Z = 0; dim Z = res W·unit, mass = unit | RadixSync dimension clause | none |
| 4.14 | loft 3, μ_s = log 2; f = 0 | ports = 11, cuff = 10.3069, μ_s + cuff = 11 exactly; kernel at f = 0 is (V(c.x)^Quota × ker ev(s, c.y)) × ⊥ | probe at zero agrees with 3.7(b) | none |
| 5.15(b) | \|L\| = 3, dg = 2; dg = 4; n = 10, E = 3; brute force | depth 2, 1.386 ≤ 1.792; L, dg < 40: 0 failures; dg ≤ 2^k ⇔ log dg ≤ k log 2 for dg < 300, k < 10: true; logUnit(10) = 14, 42 ≤ 64, log 60 = 4.094, k = 6 (5 log 2 = 3.466 < 4.094); n < 200, E < 50 at the least admissible k: 0 failures | bounds right | none |
| 5.15(a), (c) | k = 0 | log 0 = 0 moderate; \|Guards\| = 0 at k = 0 | junk value right | none |
| 5.16 step (i) | C = 1.5, 5, 100; y = 2 log C + 0.1, 10, 50, 200; x = e^y/C, Ce^y, e^y; y = 10, x = 5e^10 | y/2 ≤ log x ≤ 2y: 0 failures; log x = 11.61 ∈ [5, 20] | factor 2 absorbs log C once y ≥ 2 log C (y infinite) | none |
| Summary headlines | against 1.3, 2.6(b), 4.12–4.13(c), 4.14(d) | each hypothesis list compared clause by clause; "moderate price" made exact (priceB moderate at d = CheapB); "height zero" made "zone of height zero" | agree with the layers | reworded |

## Dependency check

```text
depcheck: 169 roadmaps, 964 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line; the roadmap is at ORDER 652, after RestrictionToSynchronizedIntervalsPartIII (651), its last supplier.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (pull request 9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (9347 at a2333eb); RestrictionSpacesOfStations (9131 at cbeab32); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (9349 at b7018da)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The design's text gave 73 findings, all `no roadmap has that name` for the seven board-only suppliers; see "Citation form" above.)

Full gate on a scratch clone of content with the package as `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/`, `--supplier-gaps add`: every count 0, `OK`. `additions.package_problems`: [].

## Supplier citations

Every cited section was opened where its roadmap is now: the six open pull-request heads above, and the accepted designs of HyperfiniteLengthCategories, its Parts II, III and V, VerticalFluxReduction (and its package branch, where §1.1(a)–(b) is unchanged), RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII on the board's main branch. All 60 cited ids exist as headings (scratch `tools/cites.py`: 0 missing). Spot checks of what is used: RestrictionSpacesOfStationsPartII §5.19(a) (plus slot, PlusPage (1)–(3)), §1.2(b)–(c) (Cheap/CheapB = price moderate at d; priceB ≤ htB on OkB), §1.1 (loft, slotCap, floorWide, d); HyperfiniteLengthCategoriesPartII §1.1(a) (≼_g at s_g, ≺_g as failure of the converse); RestrictionToSynchronizedIntervalsPartIII §5.18(a)–(d) (parcel, full cuts with splice, ports = ⌈loft²⌉ + 2, rows and cues, notches, the dial theorem); VerticalFluxReduction §1.1(b) (scalar(X, a), natural in X).

## Sources

`sources.toml` unchanged: OAI26lib (every section's Locator), OAI26TSF and OAI26BSD (What the manuscripts state). No text was fetched and `needs-references.toml` is not written. The three entries of References are the collection's own texts. Statements new with them: every section 1.1–5.16 is the collection's (its objects — plus slots of a marquee, jingles, voices, heard slots, ribbons, reels, allowances, peers, slot meshes, tuned and attuned cuts, the guard menu, tubes — are defined there); the standard facts the routes use are cited to Mathlib and Lean core at the pins, not to the collection. Written here and not the collection's: 2.4(a′), 2.4(c′), 3.8(a′), the Checks and the comparisons.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary, How to read the build, Conventions, Scope and ownership | reworded |
| Statuses | Conventions ("Statuses and the collection's proofs"), each Status line | same |
| Owned elsewhere | Scope and ownership, Exact supplier contracts | reworded; short ids follow the suppliers' heading ids (Conventions table) |
| Conventions | Conventions | reworded |
| §1 | 1.1 | reworded; (a) now says the plus-slot condition is read for the station parameters (C01) |
| §2 | 1.2 | reworded (noise is spill) |
| §3 | 1.3 | reworded |
| §4 | 2.4, with (a′), (c′) | reworded; (a′), (c′) added beside (a), (c) |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded |
| §7 | 3.7 | reworded |
| §8 | 3.8, with (a′) | reworded; (a′) added |
| §9 | 3.9 | reworded (n, Row, step are N, Nodes, tick); (d) carries the C01 clause |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded |
| §12 | 4.12 | same |
| §13 | 4.13 | same |
| §14 | 4.14 | reworded |
| §15 | 5.15 | reworded (W of the notch span is E) |
| §16 | 5.16 | reworded (L is Λ) |
| §17 (1)–(7) | What the manuscripts state, items 1–7 | moved, reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

No filed statement is dropped, weakened or replaced; no earlier repair recorded a `corrected:` row. Citations of the family follow the suppliers' heading ids through the Conventions concordance.

## Beyond the filed text

As in the design (the general clauses 2.4(a′), 2.4(c′), 3.8(a′); layer titles, Conventions tables, witnesses, junk values, Checks, Examples, Dependencies, Downstream consumers), plus: the C01 sentence of 1.1(a) and clause of 3.9(d); the Conventions sentence on the citation form; the Tau Ceti contract's mention of HaradaSai.

## Doubts about the filed text

None new. The design's notes stand: the filed Needs of §14 names §13, which neither its statement nor its route uses (4.14's Needs omits it); the filed Needs of §15 omits §4 and §11 (5.15's adds 2.4 and 4.11); the rig's k > 0 follows from the dial (kept as filed, recorded in a Check of 4.12).

## For a later round

- Sign HyperfiniteLengthCategories (and Parts II, III, V), VerticalFluxReduction, RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII on the Needs lines and in the Dependencies once each opens a content pull request (probe with a bogus signed id first).
- The review's licence note on plan target names that coincide with openai/math declaration names does not arise: `Suggested.lean` declares nothing.
