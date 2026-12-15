# Review of PermutationRoutingAndRearrangeableNetworks (pull request #3126 at 580c0d3)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked example was recomputed against the Lean definitions (Clos, Slepian–Duguid, Beneš with Waksman's settings, the butterfly, the switch reading of sorting networks) and agrees; the library declarations the routes use exist at the pins with the stated hypotheses, and the two proved theorems of 3.1 elaborate. There are four small corrections (two of them carried over unrepaired from the previous review) and two format notes, none blocking. Left to the human reviewers: Giaccone's lecture notes and the 2018 revision of the textbook could not be read from a legal place, so their slide, theorem and page numbers are unverified, and the scope is theirs to judge.

## C01 — "One output switch of every subnetwork held straight" is true only for subnetworks on at least four wires

Carried over from the previous review, not repaired. A reader who takes the Summary ("even with one output switch of every subnetwork held straight", lines 21–22) or the docstring of `IsWaksman` ("at every level of the recursion the output switch `0` is straight", `Suggested.lean` line 93) literally also holds the single switch of each two-wire subnetwork straight. Then the four-wire network has 3 free switches: I get 8 settings realizing 4 of the 24 permutations, and the count `N log₂ N − N + 1` is off by `N/2`. The definition is right (`IsWaksman 0 = True`: 32 Waksman settings realize all 24 permutations on four wires, `2^17` realize all 40320 on eight). "Of every subnetwork on at least four wires" in the Summary and "at every level `k + 1`" in the docstring would remove the ambiguity; 2.1(a) is already safe, since a two-wire network has no output column.

## C02 — "agrees with the theorem …, except `r = n = 3`" reads as an exception to Clos's theorem

Carried over from the previous review, not repaired. In the first Check of 1.1 (line 125) the phrase means that the case `r = n = 3` was not searched, but it can be read as a case where the theorem fails. It does not (the route covers it, and its blocking state exists for every `r ≥ 2`). "For `r = 2`, `n ≤ 3` and for `r = 3`, `n ≤ 2`, with `m ≤ 5`" says what was computed.

## C03 — 3.1 is called "not a target", but the library has neither its definition nor its statement

Section 3.1 (line 309) and the module docstring say the statement "is not a target: it is a short consequence of" the library. An implementer reads this as "nothing to do", yet the pinned Tau Ceti has no reading of a comparator network as switches and no surjectivity statement: `TauCeti/Combinatorics/ComparatorNetwork/` contains `toCompTree` and `Sorts.eval_toCompTree` only, and `switchPerm` and both theorems exist in this roadmap's `Suggested.lean` alone. The Scope section in turn says the roadmap owns "the reading of comparator networks as switching networks". So the layer does ask for work: one definition and two theorems, whose proofs happen to be known. Saying "a target with a short proof from the library, given in full in `Suggested.lean`" would be accurate; "not a target" would fit only once the library has it.

## C04 — The comparison-tree simulation is ComparisonSortingAndSelection §4.3, not §§4.1–4.2

The first bullet of Scope and ownership (lines 356–357) calls the comparator networks, the zero–one principle "and the simulation of a network by a comparison tree" the library form of ComparisonSortingAndSelection §§4.1–4.2. In that roadmap §4.1 is networks, sorting and depth, §4.2 the zero–one principle, and the simulation tree is the first bullet of §4.3 (its lower bounds for size and depth), realized in `TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.lean`. A reader who opens §§4.1–4.2 for the simulation finds nothing. "§§4.1–4.2 and the first statement of §4.3" would be right.

## N01 — Two theorem names describe one third of what they state

Carried over. `benesPerm_surjective` is a conjunction of the Waksman realization and two counts; `butterflyPerm_injective` of injectivity, a count and "surjective iff `k = 0`". Separate names for the counts would let an implementer find them.

## N02 — The Slepian–Duguid theorem has no published reference

Carried over. 1.2 cites only lecture slides that, as the README says, omit the proof; nothing rests on it since the route is complete here, but a refereed or book reference for the statement would let a reader check the attribution.

## Verified sound

Previous review (at aa82f12, accepted, no findings): C01 not repaired (the Summary and the `IsWaksman` docstring are unchanged), C02 not repaired (the Check is unchanged), N01 and N02 unchanged. The revision since then replaced the roadmap's own copies of comparator networks by Tau Ceti's and proved 3.1 in the Lean file.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Clos, `strictSenseNonblocking_iff` (sampled) | exhaustive routed states and calls: `(r,n)` = (2,0),(2,1),(2,2),(2,3),(3,1),(3,2),(4,1), `m` up to 5 | (2,2,2) blocking, (2,2,3) nonblocking; (2,3,4) blocking, (2,3,5) nonblocking; (3,2,2) blocking, (3,2,3) not; `n=1,m=0` blocking; `n=0` nonblocking; all 30 cases equal `2n−1 ≤ m` | agrees both directions | C02 (wording) |
| 1.1 hypothesis `r ≥ 2` | `r=0`, `n=2`; `r=1`, `n ≤ 3`, `m ≤ 4` | `r=1`: nonblocking iff `n ≤ m` in all 15 cases, e.g. (1,2,2) yes though `2n−1=3`; (1,3,3) yes though 5>3; `r=0`: always | hypothesis needed; Check true | none |
| 1.1 route, blocking state | by hand, general `n`, `m ≤ 2n−2` | `g=min(n−1,m)`; `m−g ≤ n−1`; switches `0..g−1` busy at input switch 0, `g..m−1` at output switch 1: all `m` blocked | route sound | none |
| 1.2 Slepian–Duguid, `rearrangeable_iff` (sampled) | all permutations for every `r,n,m ≤ 3` with `rn ≤ 8` | 60 cases, each equal to `r=0 ∨ n ≤ m`; (2,2,2): all 24 routed; (2,2,1) fails; `n=0` true with `m=0` | agrees both directions | none |
| Conventions: two notions differ; `m = 0` | (2,2,2); (1,1,0), (2,1,0) | rearrangeable yes, nonblocking no; with `m=0`: blocking, and not rearrangeable | Checks true | none |
| Conventions: `switchCol`, `subnetworkPair` | four wires | `[1,0,2,3]` and `[2,1,0,3]` | agree | none |
| 2.1(a) Beneš with Waksman (sampled) | `k=0,1` all settings; `k=2` Waksman settings | `k=1`: 64 settings → 24 perms, 32 Waksman → 24; `k=2`: 131072 Waksman → 40320; literal reading of C01: 8 settings → 4 perms | agrees | C01 (wording) |
| 2.1(b),(c) counts | `k=0,1,2`; step by hand | 2, 64 = `2^1, 2^6`; Waksman 2, 32, `2^17`; `2M+(2k+1)2^(k+1)=(2k+3)2^(k+1)`; `2M−1+2(k2^(k+1)+1)=(k+1)2^(k+2)+1` | agrees | none |
| 2.1 counting Check | `k ≤ 7` | `⌈log₂ N!⌉` vs `k2^(k+1)+1`: 1/1, 5/5, 16/17, 45/49, 118/129, 296/321, 717/769, 1684/1793 | Check true | none |
| 2.2 butterfly (sampled) | `k=0,1,2` all settings | 2, 16, 4096 settings, all distinct; `N!` = 2, 24, 40320; `2^((k+1)2^k) < N!` for `1 ≤ k ≤ 7`, equality at `k=0` | injective; surjective only `k=0` | none |
| 3.1 `switchPerm_surjective` (sampled) | all networks of length 3, 4, 5 on 2, 3, 4 wires | 28, 192, 16 sort `Bool`; each realizes 2, 6, 24 perms; exchange record of the 5-comparator sorter gives `σ` (not `σ⁻¹`: 10 of 24) for all 24 | agrees; proof elaborates | C03 (wording) |
| 3.1 converse | comparator `(1,0)` on two wires | realizes both perms; sends `(0,1)` to `(1,0)` | Check true | none |
| 3.1 description of `toCompTree` | `CompTree.eval` at the pin | branch on `x i < x j` (strict), keep `π` / `(swap p.1 p.2).trans π` | README matches | none |
| 1.2 route against Kőnig | theorem at the pin | `[Finite E(G)]`, `G.IsBipartition L R`: `Nonempty (G.EdgeColoring (Fin k)) ↔ ∀ x ∈ V(G), incidenceCount x ≤ k`; here every count is `n ≤ m` | input exists as cited | none |
| Examples of Layers 1–3 | (2,2,2),(2,2,3),(2,3,2),(2,3,3); 4 and 8 wires | rearrangeable 2/3 as stated; 6 and 20 Beneš switches, 17 free vs 16; butterfly 12 switches, 4096 perms; 32 settings → 24 perms | true | none |
| One-tactic probe | four sorried theorems with `simp`, `rfl`, `decide`, `aesop`, `exact?` | none closes (4 errors each) | no padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | GraphConnectivityAndFlows §6.7 | yes, on main | yes: defines `IsBipartition` | used through Tau Ceti's `Graph.IsBipartition` |
| Scope and ownership | GraphConnectivityAndFlows §6.9 | yes, on main | yes: Kőnig's edge-colouring theorem for every `k` | used through the Tau Ceti declaration |
| Scope and ownership | ComparisonSortingAndSelection §§4.1–4.2 | yes, on main | networks and zero–one principle yes; simulation tree is in §4.3 | C04 |
| Scope and ownership | ComparisonSortingAndSelection §4.3 | yes, on main | yes: `⌈log₂ n!⌉` bound | named as not used |
| Scope and ownership | ComparisonSortingAndSelection Layer 5 | yes, on main | yes: primitive networks, `n.choose 2` | named as not used |

- Downstream use: Slepian–Duguid (Summary; the rearrangeable factorization the Scope section's context names), 4 clauses: symmetric Clos network → Conventions; routed state → `IsRoutedState`; all permutations routable → `Rearrangeable`; `r = 0 ∨ n ≤ m` → 1.2 via Tau Ceti's Kőnig theorem.
- Downstream use: Beneš's theorem (Summary), 4 clauses: network on `2^(k+1)` wires → `benesPerm`; settings → `BenesSetting`; Waksman restriction → `IsWaksman`; every permutation realized → 2.1(a) via 1.2 with `n = m = 2`. Both are stated in `Suggested.lean`; nothing further was needed to write them.
- Source locators checked against a text: 4 (two-colouring recursion, the lemma, the unique-path remark, in the 2015 revision of Lehman–Leighton–Meyer, LLM18 lines 12689–12690, 12787, 12859–12861, 12896–12909; Waksman's count and remark, in the Crossref record of the abstract); 6 not checkable (below).
- Library declarations opened at the pins: 22. Tau Ceti: `Graph.IsBipartition` (`Combinatorics/Graph/Bipartition.lean`), `Graph.EdgeColoring` (`Graph/LineGraph.lean`), `Graph.incidenceCount` (`Graph/Incidence/Basic.lean`), the Kőnig theorem (`Graph/Matching/EdgeColoring.lean`), `ComparatorNetwork`, `comparator`, `apply`, `Sorts` (`ComparatorNetwork/Basic.lean`), `toCompTree`, `Sorts.eval_toCompTree`, `clog_factorial_le_length` (`ComparisonTree.lean`), `IsPrimitive`, `IsPrimitive.choose_two_le_length` (`Primitive.lean`), `CompTree.eval`. Mathlib: `finProdFinEquiv`, `Equiv.prodCongrLeft/Right`, `Finset.card_le_card`, `Finset.card_le_card_of_injOn`, `Fintype.card_le_of_surjective`, `Fintype.card_perm`, `Fintype.card_fun`, `Nat.card_prod`, `Fin.consEquiv`, `Equiv.swap`, `Graph`, `Graph.Inc`.
- Cross-roadmap citations resolved on main: 5 (table above).
- Duplication: no file of the pinned Mathlib or Tau Ceti states a Clos, Beneš, Waksman, butterfly-network or switch-reading result; among the open roadmaps and those on main only NetworkCodingAndMulticast uses the word butterfly, for the Ahlswede–Cai–Li–Yeung network, and its Scope says so.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (four); no `set_option`, no sorry'd data; the 17 elaborated signatures agree with the README statements, none lost a binder. Automatic checks: all passed. Pull-request text read against the head: consistent (4 sorried headlines, 2 proved theorems, 11 definitions, both library areas named).

Overlap check: read ComparisonSortingAndSelection, NetworkCodingAndMulticast, SquaredRectanglesAndElectricalNetworks (and GraphConnectivityAndFlows); comparator networks, the zero–one principle and the simulation tree are owned by ComparisonSortingAndSelection (cited, used through Tau Ceti); bipartitions and Kőnig's edge-colouring theorem by GraphConnectivityAndFlows (cited); nothing else shared.

Source independence: 6 passages compared with 2 sources (Lehman–Leighton–Meyer, 2015 revision, five passages; Waksman's abstract, one), none shared, and the README's route (edge-colouring through 1.2) is not the textbook's (two-colouring of a constraint graph); largest share Giaccone, 6 of 10 locators; contents compared with Giaccone: not possible, text and contents unread; against the textbook's chapter (array, butterfly, Beneš) the layers (Clos, Beneš and butterfly, sorting networks) are independent.

Research link: The targets are the classical theorems of switching-network theory, Clos (1953), Beneš (1964) and Waksman (1968), as the README's references give them; the README's Scope section says a 2026 preprint on the matrix multiplication exponent uses a rearrangeable-network factorization and sorting networks. Rests on the README; of these only Waksman's abstract was read.

## Not verifiable

- Giaccone, *Multistage switching fabrics*, slides 7, 22, 24, 26, 36, 38: no legal copy found by title; the text was not read.
- Lehman–Leighton–Meyer, 2018-06-06 revision, Theorem 11.3.2 p. 490, Lemma 11.3.3 p. 492, §11.3.2 pp. 486–488: the copy on an author's page is the 2015-05-18 revision, where the same results are Theorem 10.9.1 (p. 383), Lemma 10.9.2 (p. 385) and §10.8 (p. 380); the mathematics supports the README, the 2018 numbers and pages are unchecked (the course-site copy of the 2018 text is not on an author's own page).
- Waksman (1968): only the abstract, as the bibliographic record gives it; the publisher's page refused access.
- Beneš (1964) and Clos (1953): cited without locators and not read.
- The exhaustive searches of 1.1 for `r = 3`, `n = 3` and of 1.2 for `r = n = 3`: not rerun (size); smaller cases and the routes were checked.

## Source issues

- none

## For the human reviewers

- **Scope.** The located sources are lecture slides (Giaccone) and an undergraduate open textbook; the refereed primaries (Clos 1953, Beneš 1964, Waksman 1968) are cited without locators, Waksman by its abstract. README References.
- **Licence.** Giaccone's notes: no copy could be classified and no licence was seen; the README quotes nothing from them that I could compare.
- **Not tested.** Giaccone has the largest share of locators (6 of 10); wording and arrangement were not checked against it.
- **Context citation.** The README's Scope section names a 2026 preprint and the repository `openai/math`; neither was opened, so similarity of the Lean declarations to that formalisation was not checked.
- **Proved theorems in the Lean file.** `Suggested.lean` carries two fully proved theorems (3.1) beside its four sorried headlines; whether they belong there or in the library is a matter of practice (C03).
