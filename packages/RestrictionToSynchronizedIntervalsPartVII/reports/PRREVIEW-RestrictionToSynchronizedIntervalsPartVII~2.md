# Review of RestrictionToSynchronizedIntervalsPartVII (pull request #9545 at 5e421fd)
**Verdict:** accepted

**Summary.** Accepted, with no blocking mathematical, source or dependency finding. Three small corrections remain: the description misidentifies suppliers, the Part VI citations are absent from the individual needs lines, and the source attribution does not distinguish the generalisation to every air. There is one format note; no additional question requires a human decision beyond final approval.

## C01 — The description misidentifies seven prerequisites and omits Part VI from its merge order

The description says “Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite.” None of the twelve suppliers in the README's Exact supplier contracts is on main. Seven are absent from the description's merge-order block: HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartII, and RestrictionToSynchronizedIntervalsPartVI. The last is open as #9546; its §§1.1–1.3, 1.6, 1.10–1.11 and 2.12–2.17 supply the uses listed in this README's layer Dependencies. The other six have board texts and precede this roadmap in the board's order.

Replace the quoted sentence with: “All twelve named suppliers are prerequisites. The six suppliers without open pull requests must also land first; RestrictionToSynchronizedIntervalsPartVI (#9546) belongs after Part V and before this pull request. Part VIII and the three end-goal roadmaps are consumers.” Update the generated `merge-order` block accordingly. Previous C01 is not repaired.

## C02 — The needs lines omit the Part VI section ids that the layer Dependencies already give

In the Conventions of `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVII/README.md`, line 51, Part VI is among the suppliers “named without ids”. The section check consequently resolves the five other open suppliers but not Part VI, although #9546 now supplies a readable head. The actual Part VI sections exist and support these uses; their ids appear in the layer Dependencies, so this is not an unprovided mathematical input.

Copy those exact citations onto the needs lines of 1.1, 1.3, 1.5, 2.8–2.10, 2.12–2.15, 3.18, 4.19 and 4.23. For example, use `RestrictionToSynchronizedIntervalsPartVI §2.15` in 1.1 and `RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.12 and 2.16` in 2.8, and remove Part VI from the convention's list. Previous C02 is not repaired.

## C03 — The source attribution includes an every-air generalisation that the cited declarations do not state

The status paragraph of the README, line 88, says that each unlisted theorem “has a declaration with a closed term in the files its section names”. But line 55 quantifies over every air ω with AirPage(ω). In OAI26lib, RB/Tide.lean, `raise`, `sends_air` and `pour_air` use the chosen air through `z.Sky` and `z.air.fly₂` (lines 26–38); RB/Shade.lean, `clear_shadow` (lines 64–66), and RB/Emits.lean, `muted` (lines 29–33), do likewise.

The routes of 2.12(a)–(b) and 2.13(c)–(d) use only AirPage, and Part VI supplies that general form, so no mathematical change is needed. Add these four every-air forms to the status paragraph's list of results written here, specifying that the collection proves their chosen-air specialisations. Previous C03 is not repaired.

## N01 — The description leaves a colon without its promised continuation

The sentence ending “formal proofs reach from named inputs:” has no list after it. End the sentence or supply the three results already named in the summary block. This part of previous N01 is not repaired. The fresh Lean run emits no warnings; the validation sentence can simply say so.

## Verified sound

The previous review had no findings. Its three corrections were checked against the unchanged head and remain as C01–C03 above; the dangling colon remains N01. The previous limitation on RB/Replace.lean and RB/Value.lean is resolved: both were opened at the cited commit in this round.

The table distinguishes computations inside the abstract identities from illustrative finite-dimensional models. Finite numeric substitutions test the displayed algebra; they are not claimed to realise all Rooted scale hypotheses. In particular, the cyclic module in 2.8 tests the dimension identity, not a continuous rolling action. The four headline groups are the rebased trial, complementary-interval ranks, prices, and the rolling family.

| statement | instances tried | values computed: left side | values computed: right side | result; change |
| --- | --- | --- | --- | --- |
| 1.1(a), (c), (d): quotients and frames | L = U | dim(U/L) = 0 | dim U − dim L = 0 | agrees; none |
| 1.1(c): nonlive hot object | a = 1, B = 2, res(clamp μ) = 1 | window dimension 2 | replacement by empty quotient gives 0 | window branch required; none |
| 1.1(b), 1.3: Pairs, Sight, Shines | bands (1,2), (2,4), p = 2, k = 1; identity restrictions/actions | 2 = 2¹·1; 4 = 2¹·2; induced identity | same bands and same induced identity | agrees; (3,6) would require 3 = 2ᵏ |
| 1.2: section traces | x = 2·ledge; a·res(ledge) = 3 | clamped quotient dimension 3 | unclamped formula would give 6 | Slim bounds necessary; none |
| 1.2: double and window frames | dim quotient = 1, B = 2 | double 4; film 3; window 2 | 2B = 4; 3B/2 = 3; B = 2 | agrees; none |
| 1.4: allot and cost | Board false or Sit false; canonical mode, B = 2, aμ = 1 | allot = 0; cost = 3 − 3 = 0 | canonical cost 0; factor 1/2 would give 1 | agrees; none |
| 1.5: printing | operations grouped as in its table | 3 + 4 + 4 + 3 + 2 + 4 = 20 induced maps | 20 + 7 remaining operations = 27 | source and supplier counts agree; none |
| 1.5: guarded descent | nonlive evaluation; x = y + 2, ht A = 1 | failed guard gives zero map | 0; x + ht A − y = 3 exceeds Near allowance | off-condition value agrees; none |
| 2.6(a)–(b): section page | res x = 1, a = 3; L = U | dimension 3; zero-span dimension 0 | a·res x = 3; 0·res x = 0 | agrees; page laws descend |
| 2.7(a): radial descent | projector diag(1,0), L = 0, U = k² | descended rank 1 | dim P(U) − dim P(L) = 1 − 0 | agrees; none |
| 2.7(b): cold page | empty slot family, res x = 0 | tuple rank 0; target dimension 0 | a·min(0, Σ∅) = 0 | empty family covered; none |
| 2.8(a): mount dimension rule | ℤ/p⁴, S = pX, T = X, B = 2 | dim Z − dim range g = 2 − 1 = 1 | dim T − dim S = 4 − 3 = 1 | illustration valid; a² = p mod p⁴ impossible |
| 2.8(b)–(e): flight, free bars, ledger | zero span; canonical full bar with aμ = 1, B = 2 | zero-span costs 0; double dimension 4; hot dimension 2 | 0; 2Baμ = 4; Baμ = 2 | inherited permit; quotient dimensions agree |
| 2.9(a)–(d): calibration | a = 1, B = 2, res μ = 1, res(fare·ν) = 1/4 | shifted cost −1/4; range dimension 7/4 | 2 − (0 − (−1/4)) = 7/4 | reversed sign gives 9/4 > 2; none |
| 2.9(d), 2.11(b): tray correction | B = 2, aμ = 1, correction c₀ = 1/4 | canonical tray at j has dimension 11/4 | 3 − 1/4 = 11/4 | distinguished-prime subtraction agrees |
| 2.10(a)–(d): roll and power images | τ = 0, τ ≥ B, e = 0 | down(top) = top; down(0) = 0; power is id | Im₀ = top; Imτ = 0; range id = top | both directions and end values agree |
| 2.10(e): hot page | nonlive s; zero span | nonlive window as in 1.1; zero-span ranks and costs 0 | HotPage(18) window; all numeric bounds 0 | guard and junk branches agree |
| 2.11(a): tray kernel | a = 1, B = 2, res x = 3, res μ = 1 | reduced cold kernel dimension 2B·(3 − 1) = 8 | dim V₂′ − dim Y₂′ = 12 − 4 = 8 | kernel normalization agrees |
| 2.12(c)–(e): edge page | t = s; zero span | edge dimension 0; image of zero edge 0 | B(aμ − aμ) = 0; target edge 0 | agrees; none |
| 2.12(a)–(b), 2.13(c)–(d) | air parameter in prose versus cited signatures | one arbitrary AirPage parameter | zero explicit arbitrary-air binders; one chosen air | routes generalise; C03 |
| 2.13(a)–(b): signs and row kernel | ev = id on k, A = 2, char k ≠ 2 | row(1,2) = 2 − 2 = 0 | graph A contains (1,2); wrong sign gives 4 | negative convention necessary |
| 2.13(c)–(e): shadow and mask | zero span; A = 0 | shadow = 0; emitted relation = 0 | graph of the unique zero-object map = 0 | inclusion survives descent; none |
| 2.14(a): kernel within a descent | k², L = K = ke₁, E = ke₂, f(e₂) = e₁ | kernel preimage in quotient has dimension 1 | down(E ∩ ker f) has dimension 0 | hypothesis fails: dimensions 1 ≰ 0; negative control correct |
| 2.14(b)–(d): joint/lens page | zero span; p = 2, paired bands (1,2), (2,4) | lens and joint dimensions 0 | a·res(s.t·ν_t·log p) = 0; joint kernel 0 | 1.3 pairing and source hypotheses retained |
| 2.15(a)–(c): digit page | cut at its own width; α = 0; zero span | cut∘inclusion = id; zero-width range 0 | id; free-bar mass a·res 0 = 0 | cut direction and width hypotheses agree |
| 2.16(a), (c): cost bound | (a,μ,B,T) = (1,1,2,0), (1,1,2,4) | |T − 3Baμ/2| = 3, 1 | aB² = 4, 4 | both endpoints pass |
| 2.16(c): excluded boundary | (1,1,1,0); (1,1/2,1,0) | 3/2; 3/4 | 1; 1 | first violates 2μ ≤ B; second passes |
| 2.16(b): totality off-domain | missing prime; unpaired lens | zero-target map has rank 0 | target dimension 0 | surjective; pour statement retains Live s |
| 3.17(a)–(b): grid and boundedness | g-stable span, res W = 4, masses 2 and 5 | strut unchanged; dim U − dim L = 20 − 8 = 12 | a·res W = 3·4 = 12 | motor and bounding identity agree |
| 3.17(c)–(d): good cuts | T = L; T = U | mass′(L) = 0; mass′(U) = a | mass L − mass L = 0; mass U − mass L = a | both ends agree |
| 3.18(a): rank bound | f first coordinate of k², L = 0, U = ke₁; then U = ke₂ | rank f′ = 1; rank f′ forced 0 | D(U,ker f) − D(0,ker f) = 1; 0 | attained and forced-zero cases |
| 3.18(b)–(c): complementary ranks | masses 2/7, 5/7, unit 1; empty ray family | amounts sum 2/7 + 3/7 + 2/7 = 1; fluencies 0 | unit 1; rank empty tuple 0 | choices precede all ray data |
| 4.19(a)–(b): reduction | E = F = 0, S = 0 | reduced join 0; leakage 0 | 0; (1 + δ)(0 + 0) = 0 | zero case agrees |
| 4.19(c): powers are Full | e = 0; scalar 0 on nonempty lanes | powMat(p,0) = 1, injective | scalar 0 has kernel all lanes | nonzero scalar required |
| 4.19(d)–(f): guard | L = U | guard height 0; a = 0 | lower bound res((y − μ)ν)·0 = 0 | no division by amount |
| 4.20(a), (f): weight inequality | 400 map/subspace triples in 𝔽₂², w = dimension | dim(E ∩ f⁻¹F) + dim(fE ∨ F) | dim E + dim F | equality in all 400 cases |
| 4.20(a), (f): explicit value | f first projection k² → k, E = k², F = 0 | 1 + 1 = 2 | 2 + 0 = 2 | agrees |
| 4.20(b)–(c): comparison | f = g = i = id, dim P = 1, dim Q = 2 | height(P) − height(Q) = −1 | −1 + correction 0 | equality; spelling and onto hypotheses retained |
| 4.20(d)–(e): cart/guard | one zero cart coordinate; L = U | emitCart(u,v) = ev(v); guard height 0 | same evaluation; cost(U) − cost(U) = 0 | agrees |
| 4.21(b), (f): floor separation | N = 2, M = 5, x = .3, y = .45 | floors 0, 0; difference .15 | 1/N = .5 | .15 < .5 |
| 4.21(f): modulus failure | N = 2, M = 4, x = 0, y = 2 | residues 0, 0; difference 2 | 1/N = .5 | M > N² necessary |
| 4.21(c), (g): net count | N = 64; N = 2 | 2308659133705920514; 6250 | 73786976294838206464; 2048 | first passes; second excluded |
| 4.21(d), (h): slot inequality | band (1,2), thickness 1; ν = 0 | μν = .346573590; 0 | 2self = 1.059660101; 0 | agrees |
| 4.21(e): mesh slack | K0 = 10⁹ | cashBound − floor − target/10⁴ ≤ (2 − 990)self | −988self < 0 since self > 0 | constants agree |
| 4.22(a)–(b): gain law | L = U; (L,U) = (0,top) | a = 0, gain = 0; a = unit | 0; bound a ≤ unit attained | sign and amount bound agree |
| 4.23(a)–(b): unplugging | singleton I, fᵢ = 0 | unplug = 1 − 1 = 0; composite = v on last coordinate | copair(0,v) | every replacement gᵢ allowed |
| 4.23(c)–(d): paid helm | a > 0; μν = 1, K0·self = 100 | floor + 50target = yν + 49 | limit = yν + 100 | margin 51; mint excludes a = 0 |
| 4.23(e): descended kernel | f(e₁) = 0, f(e₂) = e₁, K = ke₁ | f⁻¹K = k²; quotient dimension 1 | ker f′ dimension 1; down(ker f) dimension 0 | full preimage essential |
| 4.23(f)–(g): mesh sale | zero helm height; positive minted amount a | height MM′/a = 0 | limit ≥ 0 | no 0/0 in paid estimate |
| 4.24(b), (e): buying gap | N = 100, u = 1.01, α+γ = .5, ε = .01 | 1.52 | v = 1.58 | passes |
| 4.24(e): missing shift | x = y, α = γ = 0, ε = 1/N | u + ε = x + 2/N | v = x − 1/N | fails without shift; Check correct |
| 4.24(c)–(d): upgrade | res μ = 0; A = 0 | dim X(s) = 0; height MM = 0 | nonnegative price bound; height ker ev for zero family | both price clauses have providers |
| 5.25(a)–(c): rolling family | b = (U,U), masses 2/7 and unit 1 | middle fluency 0; other amounts 2/7, 5/7 | total amount 1; scan reduces to outer spans | no positive-amount hypothesis added |
| C01–C02: supplier references | twelve suppliers, Part VI's thirteen uses | twelve off main; seven absent from merge-order block | five open suppliers named by section checker | description/citation corrections only |

- Source checks: all 15 seeded targets, all 25 section locator groups across 30 OAI26lib Rebase files at 25d68c0, and the 11 manuscript comparison locators; printed pages 56–57, 102–104, 443, 477, 489–490 confirmed.
- Pinned declarations opened: Mathlib `Submodule.mapQ`, `ker_mapQ`, `range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean:170, 226, 239), `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173), `Module.length_eq_add_of_exact` (Mathlib/RingTheory/Length.lean:168), the three floor declarations (Mathlib/Algebra/Order/Floor/Semiring.lean:47; Ring.lean:244, 950), `Real.log_two_gt_d9` (Mathlib/Analysis/Complex/ExponentialBounds.lean:86); Tau Ceti `SubquotientPresentation`, `mapInduced`, `MapsTo` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean:118, 868, 960) and `length_eq_add_of_shortExact` (TauCeti/CategoryTheory/Abelian/Length.lean:75). These provide ordinary modules/abelian categories, not legality, scaled length categories or plates.
- Supplier checks: 114 section-to-supplier citation groups across twelve suppliers, read at the provided open heads or board texts; each exists and covers the use, as below.
- Automatic checks: every worker check passed at this head, including the targeted build, dependency, section and supplier-gap checks; independent dependency and section reruns also passed, with their output below.
- Lean: `lake env lean` on the unchanged Suggested.lean exited 0 without warnings; zero declarations means zero padding probes and zero elaborated-signature comparisons. Its docstring names all four unavailable headline groups and their missing carriers; no substitute definitions or imported roadmap modules occur.
- Filed text: 25 sections, the opening and manuscript-comparison paragraphs of board issue 42333 compared; departures: none. The recorded F03 correction restores uniformly moderate primes; F04 cites the owner's client and zero-cut Checks. The filed chosen air remains included explicitly in the every-air statement.
- Repository checks: new folder, no removed base units or fingerprint changes; zero changes outside the folder; math.NT with `core = true`; worktree remains unchanged.

Dependency-check output:

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartV (#9491 at 24c3386); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionToSynchronizedIntervalsPartIV (#9534 at 2c081b8)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: sound rolling family and sound scan, nine clauses: rooted input → RestrictionSpacesOfStationsPartIII §2.12(b); spans → §2.12(d); printing/pages/totality → 1.5 and 2.6–2.16; compatible grid → 3.17(a); boundedness → 3.17(b); good cuts → 3.17(d); sale → 4.23(g); complementary choices and rank estimate → 3.18(b)–(c); scan quantifiers → RestrictionToSynchronizedIntervalsPartII §4.12(b). These are exactly the clauses assembled by 5.25 and required by the Summary's Part VIII consumer.

Downstream use: upgrade 4.24(d), seven clauses: plain plates/Pages → RestrictionSpacesOfStationsPartII §§2.7, 3.16; scale/sharp/roomy/unit → §1.1 and the explicit hypotheses of 4.24(d); net → RestrictionSpacesOfStationsPartIII §2.9(d); MeshSale → §2.11(d); peers → RestrictionToSynchronizedIntervalsPartIV §3.8(b)–(c); invariance of MM and its zero-family case → §3.7(b), (d); both price bounds → RestrictionSpacesOfStationsPartII §3.13(c), via 4.24(c)–(d).

Downstream use: gain law 4.22(b), six clauses: watered data → RestrictionSpacesOfStationsPartIII §2.12(c); span and gain → §2.12(d); client/cart → §2.9; mesh estimates → 4.21(e); guard comparison → 4.19(f), 4.20(e); tiny error → HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14 and the explicit product bound in 4.22. The whole statement requires plates, spans and legal residue data absent from both pinned libraries, so a Lean encoding here would be a stand-in.

Overlap check: read RestrictionToSynchronizedIntervalsPartV, RestrictionToSynchronizedIntervalsPartVI, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII and RestrictionToSynchronizedIntervalsPartIV, the distinct names in all three closest-roadmap lists. Owners: Part V owns traces/descent/bindings; Part VI owns their stability and lengths; Stations II owns plates and page predicates; Stations III owns the rebasing contracts as predicates; Part IV owns masks and peers. This roadmap proves those predicates for its constructed rebasing. Also read VerticalFluxReductionPartII #9487, README §2.4, lines 149–171: its charge calculus assumes a mill or a weight with a Lipschitz bound; 4.20 here removes that extra bound and supplies the bill comparisons. No conflicting owner, dropped citation, second copy or shared-folder edit was found. Object searches covered main, the supplied open heads and the board packages.

The citation table records the mathematical content read, not merely matching headings. A board design is a planned supplier, not an available Lean import.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | yes (board design) | yes | zones, maps, length or weights |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (board design) | yes | sector object and its quotient |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.11 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 1.1 | RestrictionToSynchronizedIntervalsPartVI §2.15 | yes (open head #9546) | yes | glaze legal, monotone in U (Definition) |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §§1.3, 2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8, 5.20 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §§1.3, 1.4, 2.6, 2.7 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 1.3 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10, 3.15 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 1.3 | RestrictionToSynchronizedIntervalsPartVI §§1.11, 2.15 | yes (open head #9546) | yes | 1.11(d) local covariance; 2.15 glaze = lo(K) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 1.4 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.12, 5.20 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 2.6, 2.9 | yes (open head #9491) | yes | 2.9(d) drip at a Seat; 1.2(d) desc |
| 1.5 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 1.5 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.11, 3.12 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 1.5 | RestrictionToSynchronizedIntervalsPartVI §§1.6, 1.11, 2.15 | yes (open head #9546) | yes | 1.6(c) ver₂ keeps K₂ for OK A; 2.15(e) hi(K_t) = glaze |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 2.6, 2.7, 2.8, 2.9, 2.10 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 1.2 (Check) | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes | scales, residue arithmetic or small products |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (board design) | yes | scales, residue arithmetic or small products |
| 2.6 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.1, 3.8 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.6 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 1.4, 2.6, 2.7 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.17 | yes (board design) | yes | zones, maps, length or weights |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes | scales, residue arithmetic or small products |
| 2.7 | RestrictionSpacesOfStationsPartIII §§1.5, 2.10 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5, 2.10 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | yes | zones, maps, length or weights |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.8 | RestrictionSpacesOfStationsPartII §§3.10, 3.11, 3.12, 5.20 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.8 | RestrictionSpacesOfStations §§2.8, 2.9 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.8 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.12, 2.16 | yes (open head #9546) | yes | 1.10(d) Sub to twisted mode; 2.12(b) saturation; 2.16(b) half powers |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.9 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.12 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.9 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.16 | yes (open head #9546) | yes | 2.16(d) power cost for valid m, Seat e |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.4 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.10 | RestrictionToSynchronizedIntervalsPartVI §§2.12, 2.16 | yes (open head #9546) | yes | 2.12(b); 2.16(b) |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9, 2.10 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.11 | RestrictionSpacesOfStationsPartII §§1.1, 3.12 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.4, 1.5, 2.7, 2.9 | yes (open head #9491) | yes | 2.7(a) ev(restrict U) for μ_s ≲ x; 2.9(b)–(c) |
| 2.12 | RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.12 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.11, 3.12, 5.19, 5.20 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.12 | RestrictionSpacesOfStations §§1.5, 1.7, 2.10 | yes (open head #9131) | yes | §1.7(c) n > 0 |
| 2.12 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 1.11 | yes (open head #9546) | yes | 1.11(a) climb; 1.11(c) verY onto K_twist |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.13 | RestrictionSpacesOfStationsPartII §§3.12, 3.13 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.13 | RestrictionToSynchronizedIntervalsPartVI §§1.1, 1.2, 1.10, 1.11 | yes (open head #9546) | yes | 1.1(b) rel = row; 1.1(c)–(d) row identities, wide x, y, CheapB |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.14 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.15 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.14 | RestrictionToSynchronizedIntervalsPartVI §§2.14, 2.15 | yes (open head #9546) | yes | 2.14(d) joint image; 2.15(a) with Pairing(w, t, p, k) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 2.15 | RestrictionSpacesOfStationsPartII §§1.2, 3.11, 3.14 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.15 | RestrictionToSynchronizedIntervalsPartVI §2.14 | yes (open head #9546) | yes | 2.14(c) Slim x, SliceOK |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.7, 2.9 | yes (open head #9491) | yes | 2.7(b) cut inclusion; 2.9(e) prefix split |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 | yes (board design) | yes | zones, maps, length or weights |
| 2.16 | RestrictionSpacesOfStationsPartIII §§2.11, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 2.16 | RestrictionSpacesOfStations §1.7 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 3.17 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9 | yes (board design) | yes | zones, maps, length or weights |
| 3.17 | RestrictionSpacesOfStationsPartIII §§2.7, 2.10, 2.11, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 2.7, 2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 3.18 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12 | yes (board design) | yes | zones, maps, length or weights |
| 3.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | §2.10 Check: Sync(⊥); §2.12(b)(3) top |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 3.18 | RestrictionToSynchronizedIntervalsPartVI §2.13 | yes (open head #9546) | yes | 2.13(b) spr_b and Sync(⊥) |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 3.18 | RestrictionToSynchronizedIntervalsPartII §4.12 | yes (board package) | yes | 4.12(a) fluency for plates plain or not |
| 4.19 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.14 | yes (board design) | yes | zones, maps, length or weights |
| 4.19 | RestrictionSpacesOfStationsPartIII §§1.1, 1.4, 2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 3.8, 3.9, 5.19 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 4.19 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 4.19 | RestrictionToSynchronizedIntervalsPartVI §§1.3, 2.17 | yes (open head #9546) | yes | 1.3 wind₂; 2.17(b) span, live s, Seat e |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §§1.5, 2.7, 2.9 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 4.20 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12, 4.17 | yes (board design) | yes | zones, maps, length or weights |
| 4.20 | RestrictionSpacesOfStationsPartIII §§1.5, 2.8, 2.9, 2.10, 2.12 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 4.20 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 4.20 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 4.20 | VerticalFluxReduction §2.3 | yes (board design) | yes | descending wire arrow; closure of spellings |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | scales, residue arithmetic or small products |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes | transfer and legality |
| 4.21 | RestrictionSpacesOfStationsPartIII §§2.9, 2.12, 2.13 | yes (open head #9112) | yes | §2.9 Check: client with band (1, 2) |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 4.21 | RestrictionSpacesOfStations §§1.6, 1.7 | yes (open head #9131) | yes | §1.6(b): 0 < ℓ, ν > 0, tν/2 ≤ self ≤ 2t²/a; b ≤ 2a |
| 4.22 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14 | yes (board design) | yes | scales, residue arithmetic or small products |
| 4.22 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10, 2.12, 2.13 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 4.23 | HyperfiniteLengthCategoriesPartIII §§4.15, 4.16 | yes (board design) | yes | zones, maps, length or weights |
| 4.23 | HyperfiniteLengthCategoriesPartII §§1.1, 5.14 | yes (board design) | yes | scales, residue arithmetic or small products |
| 4.23 | RestrictionSpacesOfStationsPartIII §§1.4, 2.9, 2.10, 2.11, 2.12, 2.13 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | yes | slots, bars, radial views or gauge laws |
| 4.23 | RestrictionToSynchronizedIntervalsPartVI §1.1 | yes (open head #9546) | yes | 1.1(b) for plates plain or not; 1.1(c) width and wide |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3 | yes (open head #9491) | yes | frames, descent and synchronized bindings |
| 4.23 | VerticalFluxReduction §2.3 | yes (board design) | yes | descending wire arrow; closure of spellings |
| 4.24 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes (board design) | yes | scales, residue arithmetic or small products |
| 4.24 | RestrictionSpacesOfStationsPartIII §§1.5, 2.9, 2.11, 2.13 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 4.24 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.13 | yes (open head #9230) | yes | settings, carriers and the indicated page clauses |
| 4.24 | RestrictionToSynchronizedIntervalsPartIV §§3.7, 3.8 | yes (open head #9534) | yes | 3.7(b), (d); 3.8(b) peers; 3.8(c) needs Pages, CheapB |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open head #9112) | yes | station consequences and rebasing contracts |
| 5.25 | RestrictionToSynchronizedIntervalsPartII §4.12 | yes (board package) | yes | 4.12(b) quantifiers match 3.18(b)–(c) |

Beyond the filed text: explicit Checks, supplier locators, every-air forms, the numerical cost bound 2.16(c), arbitrary-weight form 4.20(f), arithmetic bounds 4.21(f)–(h), and buying gap 4.24(e); their stated routes and values were checked above. The chosen-air filed results are retained as specialisations, and the owner citations retain their mathematical content.

Source independence: 31 passage comparisons with three sources (the 25 section statements/routes against OAI26lib and six manuscript comparisons); no non-forced wording or reused table found. Largest share: OAI26lib, 30 of 41 section/comparison locators. Its formal library supplies an import graph rather than a chapter sequence. The roadmap's objects → page descent → grid/rank → price estimates → rolling assembly grouping follows the stated needs; notably 4.24 is independent of 4.22–4.23. No source table-of-contents arrangement is imposed.

Research link: OpenAI (2026), OAI26lib's Rebase development, supplies the rebasing and price results used in the number-theoretic programme named by the README Summary. OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40 supply the manuscript interval comparisons. The README identifies Part VIII as the next consumer toward the zeros, rank and Tate–Shafarevich statements; these sources are unrefereed.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried” by openai/math, covers published mathematics and importance/fit. The sources are OpenAI's 2026 repository preprints and formal development, not refereed publications. Field: number theory. No cited author or repository owner matches CBirkbeck. The lowest rung needs the earlier hyperfinite-length and station roadmaps, well above the pinned ordinary subquotient APIs.

## Not verifiable

- The external OAI26lib development was read at commit 25d68c0, not rebuilt; the successful build here concerns the pinned roadmap module only.
- HyperfiniteLengthCategories, its Parts II, III and VI, and VerticalFluxReduction were checked at their board designs; no completed library implementation was available for testing their planned interfaces.

## Source issues

- none

## For the human reviewers

- none
