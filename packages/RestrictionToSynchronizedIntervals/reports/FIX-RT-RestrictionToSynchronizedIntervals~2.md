# FIX-RT-RestrictionToSynchronizedIntervals~2

Repair of red-team round 2 (passes a and b) of `packages/RestrictionToSynchronizedIntervals`. Both passes accept and raise no finding. Pass a raises three small corrections and one format note; pass b raises two of each. I checked each against the supplier texts and applied the six that ask for an edit. Pass b's N02 asks for no change in this package. Pass a's C03 and pass b's N01 overlap, so they share one section. Each item has its own section so the reasoning is on record. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two units are unchanged. Only `README.md` changed.

## RT-RestrictionToSynchronizedIntervals~2a/C01 (small correction) — applied

Old: the Check of 5.15 said the fitting conditions of RestrictionSpacesOfStations §1.7(d) "involve u, the kit and the field only". New: "involve u, the kit, the field and the set primes only".

Verification. RestrictionSpacesOfStations §1.7(d), at the head of its open pull request, says ambient data and settings fit when log dg, rd and the cost of the kit are moderate at u, and every p with Ram(p) lies in primes. So the set primes is a fourth ingredient. The Check's conclusion still holds:
- 5.15(a) replaces only G, so drop(L) keeps primes.
- The only conditions of §1.7(c) that name G are G ≤ sharp and r < h < G. drop(L) keeps both, as h < L ≤ G ≤ sharp.

Why not the reviewer's wording. I wrote "the set primes" instead of "the menu of primes" because 5.16(a) already uses the word menu for a map S → cold zones.

## RT-RestrictionToSynchronizedIntervals~2a/C02 (small correction) — applied

The reviewer's preferred repair: keep `hw` and say which laws use the normalisation. Route (a) of 0.22 gains one sentence: of these laws only U(i ↦ c(b)) = c(b) uses Σ_i w_i = 1. The others use only the four clauses, the linearity of E_w and the cone's calculus. The passage from best points to a stable update uses the normalisation through (trace).

Verification. The claim holds. I recomputed each route of 0.22(a):
- **Shift law.** For a_i ≥ 0, d(U X, U X″) ≤ E_w(a_i√m) = s√m with s = E_w a, and tr U X″ = tr U X + s·m. So d(shift(U X, s), U X″)² = d(U X, U X″)² − s²m. Since 0 ≤ d(U X, U X″) ≤ s√m, this is ≤ 0, and no sign of the w_i is used. The general case uses only E_w(a + |a|) = E_w a + E_w|a|.
- **owe and tail.** These use monotonicity, the shift law, the trace clause and contraction.
- **Constants.** U(i ↦ c(b)) = c(E_w b) = c(b·Σ_i w_i) is the only law that needs Σ_i w_i = 1.
- **Counter-instance.** In the one-point model with ι = {1}, w = (2) and U(X) = 2X_1, the four clauses hold. So do the shift, owe, tail, box, d₁ and norm laws. But U(c(b)) = c(2b) ≠ c(b).

Both statements in `Suggested.lean` stay as they are. `hw` is the standing hypothesis of 0.22, where the README says "w weights on ι", so the README and the Lean file still agree in generality.

## RT-RestrictionToSynchronizedIntervals~2a/C03, RT-RestrictionToSynchronizedIntervals~2b/N01 (small correction) — applied

Two changes:
- Conventions, "Words with two meanings": "the album of a signal of InterpolationAtRetainedPlacesPartIII §4.17" → "the album of a label of …".
- `## Exact supplier contracts`, under GraphConnectivityAndFlows: "§4.5 *Monotone minimisers*" → "§4.5 *Monotone minimizers*", the title as the unit's heading writes it.

Verification:
- **The album.** At the head of its open pull request, InterpolationAtRetainedPlacesPartIII §4.17(a) defines album(b)(a) = replay(lead(a) b) for a label b of Pair(r) and a path a. Signals enter only in its §4.18(b).
- **The title.** The unit `additions/monotone-minimisers.md` is headed "### 4.5 Monotone minimizers", and `additions.json` records that title. It writes "minimizes" throughout, as GraphConnectivityAndFlows does.
- **Prose left alone.** "monotone minimisers" in 0.23, in the Layer 0 Dependencies and in Scope and ownership is a description in prose, not a title, and stays.

## RT-RestrictionToSynchronizedIntervals~2a/N01 (format note) — applied

Old: the Layer 3 and Layer 5 Dependencies listed no HyperfiniteLengthCategoriesPartII section for 3.8, §1.2 only for 3.10, and §1.1 only for 5.13. New:
- 3.8 lists "HyperfiniteLengthCategoriesPartII §2.6";
- 3.10 lists "HyperfiniteLengthCategoriesPartII §§1.2 and 2.6";
- 5.13 lists "HyperfiniteLengthCategoriesPartII §§1.1 and 2.6".

The *Needs:* line of 3.8 now names HyperfiniteLengthCategoriesPartII in its closing clause.

Verification. In the accepted design of HyperfiniteLengthCategoriesPartII, §2.6 "The residue field and the residue map" defines R_G and the inclusion val with its field laws in (a), and res in (b). The README's Conventions already point R_G, val and res to it.
- 3.8 uses res d, res(lo s), res(hi s), res a and res b.
- 3.10 uses res_g and val.
- 5.13 defines Span_σ and Fix through val, and its route (a) needs val to preserve sums and differences. That route now cites "HyperfiniteLengthCategoriesPartII §2.6(a)".

Same pattern elsewhere. I searched every section for res, val, R_G, R_L and R_g:
- **2.6.** Its statement writes prox_0(two(t), X) = seg(X_1, X_2, res t). It gains "HyperfiniteLengthCategoriesPartII §2.6" in the Layer 2 Dependencies, and its *Needs:* clause now names that roadmap.
- **5.16.** Its statement uses val(rate(z)) and val(height …). It gains §2.6 in the Layer 5 Dependencies: "HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14".
- **Unchanged.** 1.1 and 2.3 already list §2.6. 2.5 uses res only through the weights of 2.3(a), which it cites. 6.18 uses res only in its Comparison and its Check, which restate clause (5) of RestrictionSpacesOfStationsPartIII §2.11(a). 1.2, 2.4, 4.11 and 5.15 name R_g, R_G or R_L only as the scalar field of the cones and categories they cite.

## RT-RestrictionToSynchronizedIntervals~2b/C01 (small correction) — applied

Old: 5.16(a) "… such that den ≤ menu(i) ≤ top for every i." New: "… such that den(z) ≤ menu(i) ≤ top for every i, den(z) being the den of the sheets of z (RestrictionSpacesOfStationsPartII §1.4(b))." RestrictionSpacesOfStationsPartII §1.4 is added to the *Needs:* line of 5.16 and to its entry in the Layer 5 Dependencies.

Verification:
- **The definition.** At the head of its open pull request, RestrictionSpacesOfStationsPartII §1.4(b) defines the den of sheets: the liner's den if not plain, ⊥ if plain. Its §2.7(b) makes plates sheets with a printing.
- **The library.** The field `range` of `Ask` in OAI26lib ER/Low/Result.lean reads `z.den ≤ menu i ∧ menu i ≤ top` (worker extraction, line 39), for `z : Plates false`.
- **Fidelity.** The filed text §16(a) has the bare word, so this names the object the filed statement means. It changes nothing in the statement.

## RT-RestrictionToSynchronizedIntervals~2b/C02 (small correction) — applied

Old: 0.23(b) "Its conclusions (i) and (ii) are …", and its route "the inequality of (i) is (gap) …, and (ii) is (contraction)". New: 0.23(b) names "its first statement" and "its second statement", saying in a parenthesis what each asserts. The route reads "the inequality of its first statement is (gap) with e = L(Z), its clause on two minimisers gives (unique) …, and its second statement is (contraction)".

Verification. The unit `additions/penalised-barycentres-ordered-field.md` has two "Prove" paragraphs, `penalizedBarycenter_gap` and `penalizedBarycenter_dist_le`, which it calls "the first statement" and "the second statement". It has no clause labelled (i). I used the unit's own words, not its Lean names, so the README backticks no name of another roadmap.

Further changes:
- **Contract entry.** The CATZeroSpaces entry in `## Exact supplier contracts` used the same labels. It now says "by its first statement, …; by its second, …".
- **New citation.** The route of 0.23(b) now says how (unique) follows: two minimisers at distance 0 are equal, by HyperfiniteLengthCategoriesPartVI §0.18(a), where d(X, Y) = 0 if and only if X = Y. The old text claimed (unique) without saying how. So the Layer 0 Dependencies for 0.23 now read "HyperfiniteLengthCategoriesPartVI §§0.18 and 0.19".

## RT-RestrictionToSynchronizedIntervals~2b/N02 (format note) — not actionable in this package: the renumbering falls to VerticalFluxReductionPartII

The note repeats the rule for two adders of one id: the second to merge renumbers its addition and its citations. It says itself that this roadmap is the earlier one.

Verification:
- In `merge-order/ORDER.txt`, RestrictionToSynchronizedIntervals comes before VerticalFluxReductionPartII.
- VerticalFluxReductionPartII is an accepted design with no package, so its unit for GraphConnectivityAndFlows Layer 4 is applied second and takes the next free id.
- The worker's overlap list for this roadmap shows no other adder of 4.5.

So this package's unit keeps 4.5. This is the answer round 1 gave to pass b's C04, which pass b accepted as settled.

## Supplier citations of the changed sections

Changed sections that cite another roadmap: 0.23 (wording of (b), its route and its Dependencies), 2.6 (its *Needs:* clause and Dependencies), 3.8 (*Needs:* clause and Dependencies), 3.10 (Dependencies), 5.13 (route and Dependencies), 5.15 (Check) and 5.16 (statement (a), *Needs:* and Dependencies). Every citation of those sections is in the table. Sources:
- **Open pull requests:** ExtractionOfGaussianFlags, RestrictionSpacesOfStations and its Parts II and III, and GlobalAndLocalRegisters, each read at the head given in the open-pull-request list.
- **Accepted designs:** HyperfiniteLengthCategoriesPartII, PartIII, PartIV, PartV and PartVI, read on the board.
- **Main:** CATZeroSpaces and GraphConnectivityAndFlows.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | CATZeroSpaces §3.5 | the unit this package adds; CATZeroSpaces Layer 3 on main ends at §3.4, so 3.5 is free | yes: the first statement gives (gap) and, with W = 1 and d separating points, (unique); the second gives (contraction) | wording of (b) changed only |
| 0.23 | GraphConnectivityAndFlows §4.5 | the unit this package adds; Layer 4 on main ends at §4.4 | yes: both claims, under the exchange inequality for θ ≤ θ′ | title now spelled as the unit's heading |
| 0.23 | HyperfiniteLengthCategoriesPartVI §0.18 | design, §0.18(a) read | yes: d(X, Y) = 0 if and only if X = Y | added for (unique) |
| 0.23 | HyperfiniteLengthCategoriesPartVI §0.19 | design | yes: d is a K-valued pseudometric (0.19(c)), the CAT(0) inequality (0.19(d)) | unchanged |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | design, read | yes: res : ℝˢ → R_g (2.6(b)) | added |
| 2.6 | HyperfiniteLengthCategoriesPartV §§2.7, 2.8, 3.11, 3.13 | design | yes: two-way families, petit families, minted families and their retracts (3.13(a)), minima over stocked families (3.13(c)) | unchanged |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§1.2, 1.3, 2.5, 2.6 | design | yes: detectable families (1.3(d)), maxima (1.3(a), (c)), clip fixing boxed points (2.5(e)) | unchanged |
| 3.8 | ExtractionOfGaussianFlags §3.10 | head; heading "Flags on a grain: cells, step flags, rounding and meshes" | yes: cells and masses (a), cross as a sum over cells (b), meshes (d) | unchanged |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.6 | design, read | yes: res and R_G | added |
| 3.8 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12, 3.14 | design | yes: D increases in its first and decreases in its second argument | unchanged |
| 3.8 | HyperfiniteLengthCategoriesPartIV §§1.2, 2.5, 2.6, 2.7 | design | yes: flags antitone (1.2(a)), pulses and integrals (2.5), the lift formula (2.6(a)) | unchanged |
| 3.10 | ExtractionOfGaussianFlags §3.10 | head | yes: rounding between shift(X, −ε) and shift(X, ε) (c), meshes (d) | unchanged |
| 3.10 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | design | yes: scales and g-tiny elements (1.2); res_g and val (2.6) | §2.6 added |
| 3.10 | HyperfiniteLengthCategoriesPartIV §4.12; HyperfiniteLengthCategoriesPartV §3.13; HyperfiniteLengthCategoriesPartVI §3.9 | design | yes: fitting, images of minted families, projection onto boxed points | unchanged |
| 5.13 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | design, §2.6(a) read | yes: =ₐ closed under sums (1.1); val preserves the field operations (2.6(a)) | §2.6 added |
| 5.13 | HyperfiniteLengthCategoriesPartIII §§1.1, 3.9, 3.12, 3.13, 4.15, 4.16 | design | yes: precisions, elements at a precision, block maps | unchanged |
| 5.15 | RestrictionSpacesOfStations §1.7 | head, read | yes: (c) settings, (d) fitting through log dg, rd, the cost of the kit and the set primes | the Check now names primes |
| 5.15 | RestrictionSpacesOfStations §2.8 | head; heading "Rolls" | yes: rolling actions ρ_t | unchanged |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | head; §1.4 read | yes: motors, liners, the film and its projection (1.4); printings and plates (2.7); onDouble (5.19(b)) | unchanged |
| 5.15 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | design | yes | unchanged |
| 5.16 | GlobalAndLocalRegisters §4.12 | head; heading "Compilers" | yes: compiler pairings and the cold compiler's A (4.12(d), (f)) | unchanged |
| 5.16 | RestrictionSpacesOfStationsPartII §1.1 | head; heading "Widths and live slots" | yes: wide widths, used in the route of (d) | unchanged |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | head, read | yes: the den of sheets, the liner's den when not plain (1.4(b)) | added |
| 5.16 | RestrictionSpacesOfStationsPartII §§3.13, 3.16 | head | yes: PricePage (3.13(c)); pages, trials and factories (3.16(a)) | unchanged |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | head | yes: grid actions (2.7), quotes (2.9), restrict (2.10), good cuts, Total, Bounded and MeshSale (2.11) | unchanged |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14 | design | yes: ≤ₐ (1.1), scales (1.2), val (2.6), Slack_i (5.14(d)) | §2.6 added |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartV §1.1 | design | yes: descending wire maps; thin elements and low scales | unchanged |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.22 route: only U(i ↦ c(b)) = c(b) uses Σ_i w_i = 1 | one-point model, ι = {1}, w = (2), U(X) = 2X_1 | shift: U(X_1 + a) = 2X_1 + 2a = shift(U X, 2a); owe: 2·max(x + a − y, 0) on both sides; tail: max(2x + 2a − 2y, 0) ≤ 2·max(x + a − y, 0); box a gives box 2a; constants: U(c(b)) = c(2b) ≠ c(b) | the sentence holds | none |
| 0.22 route, weights of mixed sign | one-point model, w = (2, −1) | contraction with X, X′ differing in coordinate 2 only: d ≤ −(abs(x₂ − x′₂)) < 0, impossible | no stable update exists, so the laws hold vacuously and no law needs w_i ≥ 0 | none |
| 0.23(b) as reworded | ℝ, L = 0, w = (1/2, 1/2), x = (0, 2), x′ = (0, 4) | minimisers 1 and 2; second statement: 1·1 ≤ (0 + 2)/2 = 1; first statement at y = 3: 1/2 + 2 = 5/2 = (9 + 1)/4 | equalities, true | none |
| 0.23 route, (unique) through d | two best points (Y, c), (Z, e) for the tariff of L | first statement: d(Y, Z) = 0, so Z = Y by 0.18(a); c = L(Y) = L(Z) = e by 0.23(a) | true | HyperfiniteLengthCategoriesPartVI §0.18 added to Dependencies |
| 5.15 Check: drop(L) is station parameters | the clauses of RestrictionSpacesOfStations §1.7(c), (d) | G appears only in G ≤ sharp and r < h < G; drop(L) has h < L ≤ G ≤ sharp; fitting names u, dg, rd, the cost of the kit, Ram and primes, none of them G | true | Check names primes |
| 5.16(a), den(z) ≤ menu(i) ≤ top | den(z) = ⊥ (liner without a given den); the plausible variant den₂(p) | ⊥: the lower bound is empty; den₂(p) is a zone of the hot category, not of lw(z), so it does not typecheck there | determined | den(z) named and cited |
| 5.13(a), Span_σ closed under + | unit 2; x = res 4, x′ = res 6 in R_G; y = res 2, y′ = res 3 in R_L | val((x + x′)/2) = 5 = val(y + y′) | true; uses val additive (§2.6(a)) | route cites §2.6(a) |
| 3.10(c), a = res_g(b′) with b′ = max(val a, 0) | a = 0; a = res_g(1/2) | b′ = 0, res_g(0) = 0 = a; b′ = 1/2, res_g(1/2) = a | true for the boxes b ≥ 0 that box stock asks | Dependencies only |
| 3.8, mass floor res d | mesh(−b, b, 1/v(G)) of the Examples | least width min(2b, 1/(2v(G))), G-moderate; res of it is a mass floor | true | Dependencies only |
| Conventions, album of a label | InterpolationAtRetainedPlacesPartIII §4.17(a) | album(b)(a) = replay(lead(a) b), b a label | true | wording |

No Check or worked example uses an object whose definition changed. The Checks of 0.22, 0.23, 5.13, 5.15 and 5.16 were recomputed with the instances above and still hold.

## Checks run

Elaboration of `Suggested.lean` (unchanged this round), with `lake env lean` from the content checkout: exit 0. The only messages are eight `declaration uses 'sorry'` warnings, at lines 226, 233, 239, 245, 252, 259, 266 and 272, one per theorem. Since `Suggested.lean` did not change, its elaborated types are the ones in the worker's signature record, which round 2 compared with the README. No `#check @` rerun was needed.

Dependency check:

    depcheck: 169 roadmaps, 961 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
    sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round.

## For the maintainer

- No Lean name changed, and no section id or heading changed. No other roadmap's citation of this roadmap is affected.
- New supplier edges, all into sections the README already cites elsewhere or into accepted designs: RestrictionSpacesOfStationsPartII §1.4 for 5.16; HyperfiniteLengthCategoriesPartII §2.6 for 2.6, 3.8, 3.10, 5.13 and 5.16; HyperfiniteLengthCategoriesPartVI §0.18 for 0.23. Neither the direction check nor the section check reports anything new.
- The supplier units are unchanged. GraphConnectivityAndFlows §4.5 keeps its id (pass b's N02).
- The "For the human reviewers" questions of both passes (licence of the restated structures, the unfilled copyright placeholder) are for the humans. Nothing in this package changed because of them.

## Beyond the filed text

- 0.22, route (a): one sentence on which laws use Σ_i w_i = 1 (pass a, C02).
- 0.23, route (b): the step from the first statement to (unique) through HyperfiniteLengthCategoriesPartVI §0.18(a), with that need added to the Layer 0 Dependencies.
- Dependencies of 2.6, 3.8, 3.10, 5.13 and 5.16: HyperfiniteLengthCategoriesPartII §2.6. Needs of 5.16: RestrictionSpacesOfStationsPartII §1.4.

## Doubts about the filed text

None. The filed §16(a) writes "den" with no object, and I named it from the library's field `range` of `Ask` and RestrictionSpacesOfStationsPartII §1.4(b). That names the object; it does not correct it.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| §16 (a), "den ≤ menu(i) ≤ top" | 5.16(a) | reworded: den is named as den(z), the den of the sheets of z, with its locator; the statement is unchanged |
| §15, the Check on drop(L) | 5.15, Checks | reworded: the Check names primes among the data the fitting conditions involve; its conclusion is as before |
| §5, addition A1, statements (i), (ii) | 0.23(b), its route, and the CATZeroSpaces contract entry | reworded: called the first and second statements of CATZeroSpaces §3.5, as the unit writes them. The route of A1(ii) stays corrected: RT-RestrictionToSynchronizedIntervals~1a/F01 |
| §5 (c), stable updates | 0.22(a), route | same statement; one sentence added to the route on the normalisation |
| Addition A2 | GraphConnectivityAndFlows §4.5 contract entry | same; the title spelled as the unit's heading |
| §§6, 8, 10, 13 | 2.6, 3.8, 3.10, 5.13 | same statements; Dependencies (and the route of 5.13(a)) gain HyperfiniteLengthCategoriesPartII §2.6 |
