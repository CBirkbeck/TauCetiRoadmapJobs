# FIX-RT-RestrictionToSynchronizedIntervalsPartII~1

Repair of red-team round 1: pass a (verdict accepted; C01–C04, N01) and pass b (verdict needs_changes; F01, C01–C02, N01–N03). Each item was checked against the suppliers as they stand now (open heads, board designs), the manuscript and the pinned libraries before it was applied. Where items of the two passes overlap, one section settles both. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-RestrictionToSynchronizedIntervalsPartII~1b/F01 (P2) — applied

Summary, bullet "Station fields": "the internal station field has log-degree ≼ J^8 and root discriminant moderate at QS_200" → "… and logarithmic root discriminant rd = log|disc|/degree moderate at QS_200". This is now what 3.8(b), (d), (h) and (d′) state. Nothing in 3.8 changes.

Evidence that the old sentence was false. A field adequate for k contains every z with z^(d^(256+ℓ)) = 1 (EllipticCurveEnvironments §4.13(b), read at the head of its open pull request), so S_k ⊇ ℚ(ζ_(ℓ^m)) with m = k·(256 + ℓ). The root discriminant cannot decrease in an extension: d_L = ±N(𝔡_(L/K))·d_K^[L:K], so |d_L|^(1/[L:ℚ]) ≥ |d_K|^(1/[K:ℚ]). For ℚ(ζ_(p^m)), log|disc|/degree = (m − 1/(p − 1))·log p. This was checked on ℚ(ζ_3) (disc −3, degree 2, value (log 3)/2) and on ℚ(ζ_9) (disc −3^9, degree 6, value 1.5·log 3). At k = J^8 and ℓ = 11 it gives rd ≥ (267·J^8 − 0.1)·log 11 ≥ J^8, so the root discriminant itself is at least exp(J^8) = expJ(7). Its logarithm Q_200^8 exceeds n·log Q_200 for every standard n, so it is not moderate at QS_200. rd itself is at most (★log C + ★C·primeLog)·J^8 + ★Σ_(p∈𝔅) log p ≼ Q_200^8, which is moderate (3.8(h); HyperfiniteLengthCategoriesPartII §1.2(d)).

Pattern: "root discriminant" occurs at seven places of the README. Every other one is either the logarithmic form (item 3 of the Relation, 3.8(b)–(d′)) or the name of the bound (R) or of Serre's bound. `Suggested.lean` does not use the phrase.

## RT-RestrictionToSynchronizedIntervalsPartII~1a/C01, RT-RestrictionToSynchronizedIntervalsPartII~1b/N02 (small correction) — applied

Needs lines and Dependencies:
- 3.11: "§3.10" → "§§3.9 and 3.10" (the camp's scale G of 3.9(a));
- 4.12: RestrictionSpacesOfStations §§1.5, 1.6 and 1.7 added first (internal primes, slots with their order, the menu of the settings);
- 3.9: InterpolationAtRetainedPlacesPartII §1.1 added, because the statement of 3.9(a) identifies the camp's constants with that section's constants.

The Dependencies of Layers 3 and 4 repeat these additions, and the redundant sentence "The Checks of 3.9 also use InterpolationAtRetainedPlacesPartII §1.1" is gone.

Checked:
- InterpolationAtRetainedPlacesPartII §1.1 (head a2333eb) needs only RestrictionSpacesOfStations §§1.4–1.7 and the HyperfiniteLengthCategories sections, so no section cycle arises.
- Its (a) has U = QS_(2·10^8), R = QS_(3·10^8), H = QS_(4·10^8), floorG = SlackS_(6·10^8) and ceilG = EjS_54, and its (c) has T = QN_(7·10^8). These are the camp's u, r, h, G, sharp and T.

Pattern: a scan of every section for supplier ids cited in its body but missing from its Needs line found two more Check-only uses. Following the README's own form ("Its Checks also use …", as in 3.8), the Dependencies now record them:
- HyperfiniteLengthCategories 3.8 for the Checks of 1.1;
- RestrictionSpacesOfStations §1.4 for the Checks of 3.10.

## RT-RestrictionToSynchronizedIntervalsPartII~1a/C02, RT-RestrictionToSynchronizedIntervalsPartII~1b/C01 (small correction) — applied

The contract "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII" gains "§2.6 (the residue field R_G at a scale G, the ordered field in which fluency takes its values, with its value map val : R_G → ℝˢ)". In that design, §2.6(a) makes R_G an ordered field with val the injective inclusion into ℝˢ. The residue map in the other direction is res, so the entry names val as the value map, not as the residue map.

## RT-RestrictionToSynchronizedIntervalsPartII~1a/C03 (small correction) — applied

Items 3 and 4 of the Relation to the manuscript were reworded and reordered:
- Item 3 now groups the hypotheses as three kinds: the scales first, then the data of Proposition 3.43, then the selection guarantees of Theorem 3.26. The scales item names the range of Theorem 3.65, which the earlier wording left out.
- Item 4 now lists the conclusions in the README's own words: bounds on degrees from above and below, a bound on the dyadic index, cuts matched with computations, and the rules Q for rewards.

Against OAI26BSD Theorem 3.82 (OAI26BSD lines 5269–5279), the longest shared run is now the theorem's quoted title. Apart from that, the longest is four words ("logarithmic root discriminant", "in the range of"). Every hypothesis and conclusion of the theorem is still named.

## RT-RestrictionToSynchronizedIntervalsPartII~1a/C04 (small correction) — applied

Route of 4.12, old: "ray is legal as a composite of legal maps (HyperfiniteLengthCategories §§4.9 and 4.11; …)". New: "ray is a map as the composite of the maps resY and fly, its graph the composite relation (HyperfiniteLengthCategoriesPartIII §3.12(a)), and it is legal in all its arguments as a composite of legal maps (…)". The HyperfiniteLengthCategoriesPartIII design's §3.12(a) gives the composite g∘f with the composite relation as graph, and says composites are legal. The contract for that roadmap now reads "§3.12 (maps and their composites, images and the rank of a map)". This restores the filed route citation (§12 of the filed text: "HLC-III §12(a)").

## RT-RestrictionToSynchronizedIntervalsPartII~1a/N01 (format note) — applied

RestrictionToSynchronizedIntervals now has an open roadmap pull request. At its head 25ea784, `### 4.12`, `### 5.15`, `### 6.17` and `### 6.18` exist with the content cited. Its citations now carry the sign:
- 3.11 cites `RestrictionToSynchronizedIntervals §4.12`;
- 4.14 cites `RestrictionToSynchronizedIntervals §§5.15 and 6.18`;
- the two Dependencies paragraphs match.

The Conventions sentence on unsigned citations no longer lists that roadmap. The section check now reads these citations at that head and finds nothing (below).

## RT-RestrictionToSynchronizedIntervalsPartII~1b/C02 (small correction) — applied

Second Check of 1.1: "[0], [1] and [H], internally finite with cardinalities 0, 1 and H" → "[0], [1] and [horizonN], internally finite with cardinalities 0, 1 and horizonN, …, horizonN ∈ ℕˢ being the hypernatural whose image in ℝˢ is H (HyperfiniteLengthCategories §3.8(a))". [n] = ★(Fin n) needs n ∈ ℕˢ. Values: |[horizonN]|ₕ = horizonN ≤ horizonN¹, so the type is testable with exponent 1.

## RT-RestrictionToSynchronizedIntervalsPartII~1b/N01 (format note) — applied

Conventions, "Sources and statuses": "Every theorem of 1.1–4.14 restated from the filed text" → "… restated from the collection's library". The README no longer refers to a document a reader of the roadmap repository does not have. A search found no other occurrence of "filed" in the README or `Suggested.lean`.

## RT-RestrictionToSynchronizedIntervalsPartII~1b/N03 (format note) — applied

Dependencies of Layer 3, old: "Its Checks also use LocalDifferentsThroughEmbeddings 3.7." New: "Its Checks and its description of the class PlaceAPI also use LocalDifferentsThroughEmbeddings 3.7." The paragraph on PlaceAPI in 3.8 cites LocalDifferentsThroughEmbeddings §3.7(a) for divisors.

## Citations of the changed sections

The sections whose text changed and which cite other roadmaps are 1.1 (a Check), 3.9, 3.11, 4.12 and 4.14 (Needs lines, and the route of 4.12). Every citation on their Needs lines was opened where the roadmap stands now:
- at the head of its open pull request: EllipticCurveEnvironments 597216f, RestrictionSpacesOfStations cbeab32, RestrictionSpacesOfStationsPartII c369113, RestrictionSpacesOfStationsPartIII cd41dea, InterpolationAtRetainedPlacesPartII a2333eb, RestrictionToSynchronizedIntervals 25ea784, ExtractionOfGaussianFlags 33b19a5;
- in the board's accepted design: HyperfiniteLengthCategories and its Parts II and III, whose sections carry L.N ids.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, "2.4 Germs at bounded support; internal types" | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer, ★ with named parameters |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | internal finiteness and cardinality |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | index data |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a), testable types in (b); Check only, in the Dependencies |
| 1.1 | EllipticCurveEnvironments §1.1 | yes, "1.1 The torus and its grids" | yes | G_n, #G_n = n² for n ≥ 1 |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes, "1.5 Station fields and internal primes" | yes | log p ≤ num(p) |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, "1.6 Stamps, slots and cells" | yes | stamps with b ≤ 2a, Good |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes, "1.7 Roofs and the parameters of a station" | yes | the conditions of the settings in (c) |
| 3.9 | EllipticCurveEnvironments §4.12 | yes, "4.12 Bases, levels and heights" | yes | p ∈ 𝔅 has p ≤ C |
| 3.9 | InterpolationAtRetainedPlacesPartII §1.1 | yes, "1.1 Views, stage data and soundstages" | yes | U, R, H, floorG, ceilG in (a), T in (c); added |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes | yes | counts of products |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes | yes | floor and ceiling |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes | yes | products of testable types in (c) |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | ≺_g |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | scales, moderate elements |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, "4.12 Residue sums and averages at a scale" | yes | light sets in (a) |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | the sequences and (C1)–(C5) |
| 3.11 | RestrictionToSynchronizedIntervals §4.12 | yes, "4.12 Pocket scales, solvent chassis, anchorages and stations" | yes | pocket scales in (a), anchorages, stations and box stock below G in (c); now signed |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes, "1.4 Motors, chassis and sheets" | yes | motors, chassis, liners |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, "2.7 Printings and plates" | yes | printings and plates |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes, "3.13 The mask page and the price page" | yes | PricePage |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, "3.16 Pages, trials and factories" | yes | pages, factories |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes, "2.7 Grids and grid actions" | yes | grid actions |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | ≺_g |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | scales, v |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (C3): exp L₀ ≤ H, 1 ≺_(Slack_i) L₀ |
| 4.12 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes; added |
| 4.12 | RestrictionSpacesOfStations §1.6 | yes | yes | slots and their order t ≤ s; added |
| 4.12 | RestrictionSpacesOfStations §1.7 | yes | yes | the menu (primes) of the settings of station parameters; added |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes, "1.1 Widths and live slots" | yes | live slots |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes, "1.2 Matrices at a station" | yes | local families at p in (a) |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes, "1.6 Lattice modes and notches" | yes | the mode canon |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | resY, fly, Flies; printings legal |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes, "2.12 Rooted and watered plates, spans and rebased sheets" | yes | Rooted, spans, amounts, rebased sheets keep G |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes, "2.13 Rolling families and the laws of rebasing" | yes | rolling families, trial(r, b) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, "3.12 Maps, images and kernels" | yes | composites in (a), now named in the route; rank in (b) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, "4.15 Hyperfinite products and meets" | yes | the product map |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes, "2.6 The residue field and the residue map" | yes | R_G; now also in the contract |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes, "2.7 Legal residue families; small types" | yes | small types in (d) |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes, "4.9 Spaces, laws, plots, legal elements" | yes | legal elements |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes, "4.11 Closure rules of legality" | yes | closure rules |
| 4.14 | RestrictionToSynchronizedIntervals §5.15 | yes, "5.15 Scopes, kit parts and renders" | yes | scopes, drop, kit parts, out, renders; now signed |
| 4.14 | RestrictionToSynchronizedIntervals §6.18 | yes, "6.18 Albums" | yes | albums of a station for a concert; now signed |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | plain trials |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes, "4.18 Tensor units, universal orders and the gauge law" | yes | Gauges |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | rooted plates, spans |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | rolling families |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes, "2.9 Templates, concerts and the statement of the stackable test" | yes | concerts in (b) |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes | yes | testable types |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | moderate at a scale |

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, station fields, old wording | S_k contains ℚ(ζ_(ℓ^m)), m = k(256 + ℓ), ℓ = 11, k = J^8 | log of the root discriminant ≥ (267·J^8 − 0.1)·2.398 ≥ J^8; root discriminant ≥ expJ(7); log expJ(7) = Q_200^8 > n·log Q_200 | not moderate: false | reworded |
| Summary, new wording | the same field; ℚ(i) | rd ≤ (★log C + ★C·primeLog)·J^8 + ★Σ log p ≼ Q_200^8, moderate at QS_200; ℚ(i): root discriminant 2, rd = log 2 ≈ 0.693 | holds, as 3.8(h) | none further |
| cyclotomic formula used above | ℚ(ζ_3); ℚ(ζ_9) | (1 − 1/2)·log 3 = (log 3)/2 against disc −3 in degree 2; (2 − 1/2)·log 3 = 1.5·log 3 against disc −3^9 in degree 6 | agrees | none |
| 1.1, second Check | [0], [1], [horizonN]; ℤ/0 | 0 ≤ horizonN⁰ = 1; 1 ≤ 1; horizonN ≤ horizonN¹; ℤ/0 has cardinality 0 ≤ 1 but is not internally finite | first three testable, ℤ/0 not | [H] → [horizonN] |
| 3.9, Needs with InterpolationAtRetainedPlacesPartII §1.1 | its (a), (c) against the camp | U = QS_(2·10^8) = u, R = QS_(3·10^8) = r, H = QS_(4·10^8) = h, floorG = SlackS_(6·10^8) = G, ceilG = EjS_54 = sharp, T = QN_(7·10^8) | identical; its §1.1 needs no section of this roadmap | need added |
| 3.11, Needs with §3.9 | the order of sections | 3.9 needs §§1.2, 1.3, 1.5, 2.7, 3.8; 3.11 comes after 3.9 and 3.10 | no cycle | need added |
| 4.12, Needs with RestrictionSpacesOfStations §§1.5–1.7 | the objects of 4.12(b) | slots and t_i ≤ s (§1.6), internal primes (§1.5), the menu = primes of the settings (§1.7(c)) | each named; supplier earlier, depcheck 0 | needs added |
| 4.12, route | ray = resY(s, t, p, canon)∘fly(s, p, canon, canon, A) | fly : Y(s, p, canon) → Y(s, p, canon), resY : Y(s, p, canon) → Y(t, p, canon), so the composite is defined; the graph is the composite relation by HyperfiniteLengthCategoriesPartIII §3.12(a); empty I: product is 0, inequality 0 ≤ 0 | holds; Checks unchanged | citation restored |
| Relation, items 3–4 | Theorem 3.82, OAI26BSD lines 5269–5279 | hypotheses: P, s, F in the range of Thm 3.65 (line 5273); log n, log[K : ℚ], logarithmic root discriminant and both basis costs P-moderate (5273–5274); data of Prop. 3.43 with tensor functionals from a cited theorem (5269–5271); selection guarantees of Thm 3.26 in range (3.9) (5272–5273). Conclusions: all of Thm 3.80 with the four named ones (5275–5277). Theorem 3.65 on printed p. 88 (line 4317) | every clause named; longest shared run without the title is four words | reworded |
| contract, HyperfiniteLengthCategoriesPartII §2.6 | its (a), (b) | R_G an ordered field; val injective, order preserving; res : ℝˢ → R_G the residue map | val named as the value map | entry added |
| Dependencies sentences | 1.1, 3.8, 3.10 | 1.1's Check cites HLC §3.8(a); 3.8's PlaceAPI paragraph cites LDTE §3.7(a); 3.10's second Check cites RSS §1.4 (Calibrates) | each true | sentences added or reworded |

## Checks

- **Elaboration.** `lake env lean packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean`, run from the content checkout, gave one warning, `declaration uses 'sorry'` at line 101 (the theorem), exit 0. The file did not change in this round.
- **Signatures.** A scratch file of the module plus `#check @` for its four declarations elaborated:
  - `payloadAction` has binders `(I K R) [Ring R] [Fintype I] [DecidableEq I]`;
  - `Payload` has the same binders;
  - `payloadMat` and `payloadMat_mul_injective_range` add `[Fintype K] [DecidableEq K]`.

  These match README 2.6 and the worker's recorded signatures; no binder was lost and nothing changed.
- **Dependency check.** Output on the final README:

```text
depcheck: 168 roadmaps, 982 edges, 0 problem(s)
```

  The check ran three times this round, giving 174, 171 and 168 roadmaps with 0 problems each time. The roadmap count moved with the set of open pull requests the tool reads, not with this README. It shows no UPWARD, CYCLE or moved line.

- **Section check.** Output on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervals (#9486 at 25ea784); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against a04ed7e2317e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Worker checks.** Run with the worker's own library:
  - `depgraph.sign_problems`: 0;
  - `additions.package_problems`: 0;
  - `replies.parse_findings` on this report: 9 sections, all `applied`;
  - `replies.coverage_problems` against both reviews: 0;
  - `additions.citation_table_problems` against the committed README: 0;
  - `board.file_problems` on the README, `Suggested.lean` and this report: 0 each;
  - every `gates.scan_*` on the README: clear, apart from `scan_no_imports` at line 1, a scan meant for Lean files.
- **Gate failures listed in the brief:** none.

## Notes for the maintainer

- RestrictionToSynchronizedIntervals is now cited with the section sign, so the section check reads those citations at that roadmap's open head (#9486, 25ea784). Should that pull request renumber §4.12, §5.15 or §6.18, this roadmap's citations follow it.
- No name that another roadmap cites changed. No Lean name changed.
- Ownership against open pull requests was not re-examined beyond the changed sections: this round adds no target.

## Beyond the filed text

- In the Summary, the gloss rd = log|disc|/degree.
- In the Check of 1.1, the hypernatural horizonN.
- In item 3 of the Relation, the range of Theorem 3.65 among the hypotheses of Theorem 3.82 (OAI26BSD p. 107, read there).
- In the contracts, HyperfiniteLengthCategoriesPartII §2.6 and the composites of HyperfiniteLengthCategoriesPartIII §3.12.
- In the Dependencies, the Check-only uses recorded for 1.1 and 3.10.

Each is true and sourced as above.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §1 | 1.1 | same; a Check (the README's own) corrected, [H] → [horizonN] |
| §8 | 3.8 | same; only the Summary's paraphrase (logarithmic root discriminant) and a Dependencies sentence changed |
| §9 | 3.9 | same; InterpolationAtRetainedPlacesPartII §1.1 added to the Needs line |
| §10 | 3.10 | same; a Dependencies sentence on its Checks added |
| §11 | 3.11 | same; §3.9 added to the Needs line, RestrictionToSynchronizedIntervals §4.12 now signed |
| §12 | 4.12 | reworded: the route names HyperfiniteLengthCategoriesPartIII §3.12(a) for the composite, as the filed route "HLC-III §12(a)" does; RestrictionSpacesOfStations §§1.5–1.7 added to the Needs line |
| §14 | 4.14 | same; RestrictionToSynchronizedIntervals §§5.15 and 6.18 now signed |
| §15 | Relation to the manuscript | reworded: items 3 and 4 in the README's own order and words (C03), every hypothesis and conclusion kept; item 3 also names the range of Theorem 3.65 |
