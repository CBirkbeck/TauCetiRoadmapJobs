# Review of GlobalAndLocalRegisters (pull request #9167 at 7c69287)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repaired Check in 1.4 is true as written (the empty joint's additivity ticket holds at every blanket table, computed below). No finding remains; one small correction and two format notes are carried forward, none blocking. The availability of four suppliers and the attribution of adapted formal statements remain for the human reviewers.

## C01 — The description presents four suppliers as non-prerequisites

The description says: “Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite.” HyperfiniteLengthCategories and its Parts II, III and V are suppliers in `TauCetiRoadmap/GlobalAndLocalRegisters/README.md` (the Summary and the supplier contracts), but are neither on main nor in the description's list of open prerequisite pull requests. The supplier-addition sentence also says “new sections” where the change adds one section.

Use: “It also depends on HyperfiniteLengthCategories and its Parts II, III and V, which precede this roadmap in the merge order and must be available before this roadmap is implemented. The supplier addition is DeligneWeightsAndPurity §0.20, appended to Layer DWP.0.”

## N01 — The HyperfiniteLengthCategories citations omit section signs

The Needs lines and Dependencies paragraphs of `TauCetiRoadmap/GlobalAndLocalRegisters/README.md` use forms such as “HyperfiniteLengthCategoriesPartIII 2.4” (and “HyperfiniteLengthCategoriesPartV 1.1” on the Needs line of 1.4). Write “HyperfiniteLengthCategoriesPartIII §2.4”, consistently with the other suppliers.

## N02 — The supplier's reference and consumer lists omit the addition's sources and consumer

DeligneWeightsAndPurity §0.20 cites ECD and Stacks inline, but that roadmap's References and Downstream consumers lists have no entries for those sources or for GlobalAndLocalRegisters. Entries there would make the addition discoverable from those lists.

## Previous findings

- R01 — repaired: “1.3(a) asks no ticket to hold at such a world. Some tickets hold there all the same: for a joint j with no blocks … Adds(p, j) reads |0 − 0| = 0 ≤ 1/M at every blanket table p.”
- C01 — not repaired: the description still says “everything else named in the README is a consumer, not a prerequisite”; written again above.
- N01 — not repaired: the Needs line of 4.11 still has “HyperfiniteLengthCategoriesPartIII 2.4”; written again above.
- N02 — not repaired: DeligneWeightsAndPurity's References and Downstream consumers lists are unchanged; written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.4 Check, first sentence: 1.3(a) asks no ticket at an oversized world | world w with card w = M + 1; card w = M | 1.3(a) requires Holds only when card w ≤ M and x ∈ w: no requirement at M + 1; requirement present at M | true; an absent guarantee, not a guaranteed failure | none |
| 1.4 Check, second sentence: the empty joint | j with no blocks, any mode v, any blanket p; M ≥ 1 | Π∅: empty context, no starts, test = empty sum = 0; Clamp(Π∅, 0) vacuous; Blanket: abs(cost) ≤ 0·M^20 = 0; Σ over no blocks = 0; abs(0 − 0) = 0 ≤ 1/M | true at every blanket table, hence at every world of a reader | none |
| 1.4 Check: is the empty joint a joint | slot list of 0 blocks | 0 ≤ M blocks; Clamp(·, M) and good keys vacuous; product has 0 ≤ M^5 slots | allowed by SimultaneousFeasibilityOfPrices §1.7(g) | none |
| 1.4 Check against the Check “The empty query” of 1.3 | query with empty context and test 0 | 1.3 gives d = 0 and quote = 0; the new sentence gives cost 0 on the same query | the two Checks agree | none |
| 1.4 Check against the route of 1.4 | w with card w > M | route takes x_w from the contract at ∅: Blanket(table(w)), Cap(fee(w)); so Adds(table(w), j) = true for the empty j | Check consistent with the main statement | none |
| 1.4 Check, negative control: a non-empty joint | one block A with Clamp(A, M), A ≠ nil | product over one block has the cost of A up to the reindexing; nothing forces a second ticket kind (menu, cut, trade) to hold at ∅ | “some tickets”, not “all”, is the right quantifier | none |

The rows for the untouched statements stand as in the previous review, of `53ac7d2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | open head a3ca37f | yes | shapes and codes (route (a)); unchanged |
| 1.4 | SimultaneousFeasibilityOfPrices §1.2 | open head a3ca37f | yes | tokens and forks; unchanged |
| 1.4 | SimultaneousFeasibilityOfPrices §1.4 | open head a3ca37f | yes | (a): Π_i A_i has the indexed context, joined starts and test Σ_i A_i.t∘pr_i; the changed Check uses the empty case |
| 1.4 | SimultaneousFeasibilityOfPrices §1.6 | open head a3ca37f | yes | palettes and coupons; unchanged |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | open head a3ca37f | yes | (a) Clamp, (b) Blanket with the bound d·M^20, (g) joints and Adds, (h) the contract: all used by the changed Check |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board design, as in the previous review | yes | worlds of oracle tickets; unchanged |

- Change read: one line of the README (the Check “The contract at the empty set” of 1.4); nothing else in the folder, `Suggested.lean` and `metadata.toml` unchanged, no file changed outside the folder since `53ac7d2`; outside the two named folders the pull request changes nothing.
- Supplier definitions opened for the changed Check: SimultaneousFeasibilityOfPrices §1.4(a), §1.7(a), (b), (g), (h) at a3ca37f; the Check uses nothing its Needs line does not list (no use of §1.3 of that roadmap).
- Seeded sample: of the fifteen sampled sections only 1.4 is touched; its changed Check was computed from the cited definitions, the other fourteen stand as previously read.
- Automatic checks: every one passed (the targeted build, the dependency check, the section check, the supplier-gap check); none set aside. Rerun: `depcheck: 150 roadmaps, 783 edges, 0 problem(s)`; `sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with citations of roadmaps not on main read at the open heads of PressureLawsAndTaggedPackets (4300cfd), PressureLawsAndTaggedPacketsPartIV (9924448), SimultaneousFeasibilityOfPrices (a3ca37f) and RestrictionSpacesOfStations (6d21986).
- Elaboration: `Suggested.lean` elaborates at this head with four `sorry` warnings and nothing else; the file is unchanged, so the signatures and the one-tactic probes of the previous review stand.
- Pull request text: title and description read against this head; the change alters nothing they describe, and the only remark is C01, carried.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: one paragraph compared (the changed Check, an addition beyond the filed text of board issue 41566); departures: none.

Overlap check: read RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices, SimultaneousNearMinimizers, SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIII (the five open roadmaps closest in vocabulary; the list of roadmaps on main and the list by results and headings are empty); nothing shared. The diff adds no object. Shapes, bundles, palettes and the contract are owned by SimultaneousFeasibilityOfPrices and cited here; gauges and rolling actions by RestrictionSpacesOfStations and cited here; levels of cardinality (1.1) are owned here and cited by SimultaneousNearMinimizers at its 4.18, which owns the proof of the proposition ready that an input of 2.5 carries as a field.

Source independence: changed passages only: 1 passage compared with 2 texts (the supplier's §1.4 and §1.7 and the roadmap's own 1.3), none shared beyond the formula; largest share OAI26lib, 27 of 50 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered).

Research link: OpenAI (2026), OAI26lib FQ/Finish and OAI26TSF Theorem 10.14, connect the delivery vocabulary to the collection's arithmetic tensor programme. The README and filed text identify its use in assemblies for elliptic rank, elliptic L-function zeros and finiteness of Tate–Shafarevich groups, each from named inputs. The cardinality layer meets Mathlib directly.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the unrefereed OpenAI formal collection and meets the publication, personal-mathematics and fit tests. The central objects and headlines occur in FQ/ShelfSpace, Reader, Good, Wire and Delivery. The field is mathematics: cardinal arithmetic and nonstandard length structures. No cited author matches CBirkbeck; the lowest layer uses pinned Mathlib cardinal arithmetic.

## Not verifiable

- OAI26lib, EllipticRank/FQ/Reader.lean (exists_reader) and IV/Contract.lean (Joint, Adds, Blanket): the text of the library available to this review was a short index without the declarations, so the changed Check was verified against the supplier's stated definitions and not against the formal source again.
- HyperfiniteLengthCategories and Parts II, III and V are readable as accepted board designs, but not as main or open-pull-request files.

## Source issues

- **Gap** in ECD at Remark 4.3, printed p. 20: the source simplifies 2^(λ·ℵ₀) to 2^λ without separating finite λ; it should replace λ by max(#A₀, ℵ₀) in this estimate; affects nothing.

## For the human reviewers

- HyperfiniteLengthCategories and Parts II, III and V are earlier in the permitted merge order but exist only as board designs. Confirm their integration order before implementation; 79 Needs items in this roadmap use them.
- Suggested.lean's HasLevel definition and two specialised theorems adapt Space, Space.sigma and Space.arrow from OAI26lib, EllipticRank/FQ/ShelfSpace.lean, with beth numbers and different universe binders. Confirm attribution and licence treatment for that adaptation.
