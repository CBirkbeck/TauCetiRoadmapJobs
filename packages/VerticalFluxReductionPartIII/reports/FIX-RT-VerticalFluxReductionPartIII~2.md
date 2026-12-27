# FIX-RT-VerticalFluxReductionPartIII~2: red-team round 2 repaired

Pass a was accepted (two small corrections, one format note). Pass b raised one finding (P2), and pass a's C01 is the same request. All items are applied. The only lines changed are the 19 *Needs:*/Dependencies lines, one Conventions sentence, one constants row, the 4.16 locator, the §1.6 contract and the OAI26lib locator in `sources.toml`.

## RT-VerticalFluxReductionPartIII~2b/F01, RT-VerticalFluxReductionPartIII~2a/C01 (P2) — applied

The 84 bare ids of VerticalFluxReductionPartII on the 19 *Needs:* lines and in the four Dependencies paragraphs now carry the sign (`VerticalFluxReductionPartII 3.9` → `VerticalFluxReductionPartII §3.9`), with the name still repeated before each id. The Conventions sentence "How the suppliers are cited" drops VerticalFluxReductionPartII from the bare-cited list. The other five stay bare: they are still board designs only.

## RT-VerticalFluxReductionPartIII~2a/C02 (small correction) — applied

Game.lean's responses are `Card X M = X → Fin (M + 1)`, with no condition on the total. 4.16 locator: "histograms of total M" → "maps X → {0, …, M}"; §1.6 contract: "histograms of total EjN_19 as responses" → "histograms as responses"; `sources.toml` locator: "histograms of a fixed total" → "maps X → {0, …, M}".

## RT-VerticalFluxReductionPartIII~2a/N01 (format note) — applied

In the constants table, the EjS_8 row "(1.3(b), 3.10–3.12)" → "(1.3(b), 2.7(c), 3.10–3.12)". 2.7(c) asks that D(x.lo, y.lo) be tiny at EjS_8.

## Checks

- **Elaboration.** `lake env lean packages/VerticalFluxReductionPartIII/Suggested.lean`, run from the content checkout: exit 0, no output (5 s). The file declares nothing (it was not changed this round), so the `#check @` comparison has nothing to compare. The two declarations of the unit `additions/pure-response-orthant-approachability.lean` are unchanged since round 1, where their `#check @` was compared with the unit.
- **Sign check** (the worker's `depgraph.sign_problems`, against the README before this round): no problem in the changed lines, and none in the whole README.
- **Probe.** On a scratch copy, the fake id `VerticalFluxReductionPartII §9.99` was added to the *Needs:* line of 1.1. The section check now reports it (`UNRESOLVED: … VerticalFluxReductionPartII §9.99: not in the README`, 1 finding), so the signed citations are read. Before the change, the reviews found a bare fake id passed unreported.
- **Ids at the head.** Every signed id (1.1, 1.2, 1.3, 2.8, 3.9, 3.10, 3.11, 4.12, 4.16, 5.18, 5.19) is a `###` heading of VerticalFluxReductionPartII at head f08ad70, and each states the clause used (table below). The five suppliers left bare (VerticalFluxReduction, HyperfiniteLengthCategories and its Parts II, III and VI) are neither on main nor in `roadmaps list`.
- **Dependency check** (after the edits):

```text
depcheck: 173 roadmaps, 1020 edges, 0 problem(s)
```

The same command on the README before this round gives the same line (1020 edges): signing changes no edge. The reviews' count of 1013 was taken against an older content main. There is no UPWARD, CYCLE or moved line.

- **Section check** (after the edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: VerticalFluxReductionPartII (#9487 at f08ad70); ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against a61b01ecd4ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edits, the same check gave 0 findings but did not list VerticalFluxReductionPartII among the heads it read.

- **Gate failures:** none were listed for this round.

## Supplier citations of the changed sections

The changed text in these sections is the 42 signed citations on their *Needs:* lines. No other citation changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | VerticalFluxReductionPartII §1.1 | yes, open head f08ad70 | yes | (a) regime with Slack_680000000 ≼ A; (d) synchronized subobjects, good endomorphisms, prices, total = V^Big |
| 1.1 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 1.1 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 1.1 | VerticalFluxReductionPartII §3.10 | yes, open head f08ad70 | yes | (a) supermodular with the splice inequality; (d) packings and scaling on powers; (f) packing of powers of base |
| 1.1 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 1.1 | VerticalFluxReductionPartII §4.12 | yes, open head f08ad70 | yes | (a) left_t, right_t, pot_t; (b) peaks pass to EjS_10-small powers, 0 ≤ₐ pot; (e) the potential criterion on rated berths |
| 1.1 | VerticalFluxReductionPartII §5.18 | yes, open head f08ad70 | yes | (a) guarded sectors and page bands with 0 ≤ t ≤ 1 |
| 1.2 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 1.2 | VerticalFluxReductionPartII §3.10 | yes, open head f08ad70 | yes | (a) supermodular with the splice inequality; (d) packings and scaling on powers; (f) packing of powers of base |
| 1.2 | VerticalFluxReductionPartII §4.12 | yes, open head f08ad70 | yes | (a) left_t, right_t, pot_t; (b) peaks pass to EjS_10-small powers, 0 ≤ₐ pot; (e) the potential criterion on rated berths |
| 1.3 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 1.3 | VerticalFluxReductionPartII §4.12 | yes, open head f08ad70 | yes | (a) left_t, right_t, pot_t; (b) peaks pass to EjS_10-small powers, 0 ≤ₐ pot; (e) the potential criterion on rated berths |
| 2.5 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 2.8 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 2.9 | VerticalFluxReductionPartII §1.1 | yes, open head f08ad70 | yes | (a) regime with Slack_680000000 ≼ A; (d) synchronized subobjects, good endomorphisms, prices, total = V^Big |
| 3.10 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 3.10 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 3.10 | VerticalFluxReductionPartII §5.18 | yes, open head f08ad70 | yes | (a) guarded sectors and page bands with 0 ≤ t ≤ 1 |
| 3.11 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 3.12 | VerticalFluxReductionPartII §1.1 | yes, open head f08ad70 | yes | (a) regime with Slack_680000000 ≼ A; (d) synchronized subobjects, good endomorphisms, prices, total = V^Big |
| 3.12 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 3.12 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 4.13 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.13 | VerticalFluxReductionPartII §5.18 | yes, open head f08ad70 | yes | (a) guarded sectors and page bands with 0 ≤ t ≤ 1 |
| 4.13 | VerticalFluxReductionPartII §5.19 | yes, open head f08ad70 | yes | (e) the band theorem |
| 4.14 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 4.14 | VerticalFluxReductionPartII §3.10 | yes, open head f08ad70 | yes | (a) supermodular with the splice inequality; (d) packings and scaling on powers; (f) packing of powers of base |
| 4.14 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.14 | VerticalFluxReductionPartII §4.16 | yes, open head f08ad70 | yes | (a) n ≤ Cloud_2 gives n ≤ tinyHorizon; (c) browsable types, products, images; (d) choice |
| 4.15 | VerticalFluxReductionPartII §1.1 | yes, open head f08ad70 | yes | (a) regime with Slack_680000000 ≼ A; (d) synchronized subobjects, good endomorphisms, prices, total = V^Big |
| 4.15 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 4.15 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |
| 4.15 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.16 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 4.16 | VerticalFluxReductionPartII §4.16 | yes, open head f08ad70 | yes | (a) n ≤ Cloud_2 gives n ≤ tinyHorizon; (c) browsable types, products, images; (d) choice |
| 4.17 | VerticalFluxReductionPartII §1.1 | yes, open head f08ad70 | yes | (a) regime with Slack_680000000 ≼ A; (d) synchronized subobjects, good endomorphisms, prices, total = V^Big |
| 4.17 | VerticalFluxReductionPartII §1.2 | yes, open head f08ad70 | yes | (a) validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000; (b) setups |
| 4.17 | VerticalFluxReductionPartII §1.3 | yes, open head f08ad70 | yes | (a) Answer(a, t); (b) the flux theorem, (P) and (A) |
| 4.17 | VerticalFluxReductionPartII §3.11 | yes, open head f08ad70 | yes | (a) prices, leaks; (b) security, safe closed under ⊓ and ⊔; (c) test pages, sf, pr, denom; (d) rated berths, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.18 | VerticalFluxReductionPartII §1.3 | yes, open head f08ad70 | yes | (a) Answer(a, t); (b) the flux theorem, (P) and (A) |
| 4.18 | VerticalFluxReductionPartII §2.8 | yes, open head f08ad70 | yes | Prediction(m, r) for every input, mill and pool; no regime assumed |
| 4.18 | VerticalFluxReductionPartII §3.9 | yes, open head f08ad70 | yes | (a) jobs with id_V + id_V injective; (b) berths, base^I; (c) moves closed under 0, id, sums, composites, good maps are moves |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.16 locator and §1.6 contract: Game.lean proves the case C = maps X → {0, …, M} | M = 0, 1, 3 with X = Fin 2; w = 0 | `Card X M` has (M + 1)^2 = 1, 4, 16 elements, against 1, 2, 4 histograms of total M; `pick` answers w = 0 with the zero map (total 0, outside "total M"); `strategy` asks the drop for every c, a deck being defined on every c | "total M" was wrong, and "maps X → {0, …, M}" is right | reworded (a/C02) |
| §1.6 contract: "with the histograms as responses" | 4.16 at M = EjN_19 | a histogram is an internal map tests → [EjN_19 + 1] = {0, …, EjN_19}, the transfer of `Card X M`; at h of total M, the response h itself meets the histogram condition | agrees with 4.16(a), with its route and with the filed "responses the files" | reworded (a/C02) |
| EjS_8 row | 1.3(b), 2.7(c), 3.10–3.12 | absorption: D(y.lo, x.lo) tiny at EjS_8 (1.3(b)); post(x) ≤ post(y) for D(x.lo, y.lo) tiny at EjS_8 (2.7(c)); ζ at EjS_8 (3.10), kernels tiny at EjS_8 (3.11(b), 3.12(a)) | every use is now listed | 2.7(c) added (a/N01) |
| Signed citations | 19 lines, 84 ids; probe with §9.99 | 84 signed and 0 bare left (script count); the section check reads the head and catches the fake id; depcheck 1020 → 1020 edges | no edge lost or gained | signed (b/F01) |

## Maintainer notes

- The round-1 note on the bare citations now covers five suppliers: VerticalFluxReduction and HyperfiniteLengthCategories with its Parts II, III and VI. They take the sign when they reach main or an open pull request. VerticalFluxReductionPartII is signed now. If its pull request renumbers a cited section before merging, the section check here will report it.
- The note on the unit `pure-response-orthant-approachability` is unchanged: once the unit is applied, the *Needs:* line of 4.16 can read `RegretMinimizationAndEquilibria §1.6`.
- No name that another roadmap cites changed, and no Lean name changed. Ownership against open pull requests was not re-searched: no object or target was added.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Owned elsewhere | Conventions, "How the suppliers are cited" | same: the filed citations of Part II (VerticalFluxReductionPartII) carry the section sign, as the filed text writes them ("Part II §16") |
| §§1, 2, 3, 5, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18 | *Needs:* lines of 1.1, 1.2, 1.3, 2.5, 2.8, 2.9, 3.10, 3.11, 3.12, 4.13, 4.14, 4.15, 4.17, 4.18 | same: statements unchanged; only the sign is added before each VerticalFluxReductionPartII id |
| §16 | 4.16 (its *Needs:* line and locator) | same: statement unchanged; the locator now describes Game.lean's responses as the maps X → {0, …, M} |
| §16, the addition to RegretMinimizationAndEquilibria | the contract under `### From TauCetiRoadmap.RegretMinimizationAndEquilibria` | same: the unit is unchanged; the contract's "the histograms as responses" matches the filed "responses the files" |

## Beyond the filed text

2.7(c) is named in the constants table, which is the roadmap's own and not in the filed text.

## Doubts about the filed text

None.
