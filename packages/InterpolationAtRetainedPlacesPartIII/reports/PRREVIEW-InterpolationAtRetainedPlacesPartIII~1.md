# Review of InterpolationAtRetainedPlacesPartIII (pull request #9349 at 7305053)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns the supply, not the mathematics. The premiere theorem, the action of the hall and the dial inequalities are written in the notions of SimultaneousArithmeticRealization, which has no accepted text anywhere this roadmap may take a supplier from, and its 25 citations sit where no check reads them (R01). I found nothing false: the fifteen sampled sections, the three headlines and the two sections written here (2.29 and 4.28) agree with the formal library at commit 25d68c0 and with the cited supplier sections, and every Check and worked value I recomputed holds. There are four small corrections and two format notes; whether the draft waits for its missing supplier is left to the human reviewers.

## R01 (P1) — The premiere theorem, the hall's action and the dial rest on SimultaneousArithmeticRealization, which this roadmap cannot consume, and its 25 citations are written where no check reads them

Three of the six hypotheses of the headline 3.12(c) are defined there: "Audience (SimultaneousArithmeticRealization §3.15(e)), Hospitality (SimultaneousArithmeticRealization §4.16(a)), some K0 ≥ 10^12 with Uniform(K0) (SimultaneousArithmeticRealization §4.17(a))" (line 414). So are the signed cell tables, scalars and Ready(tol, ·) on which play and button act (2.7, 2.9), the voices read at good worlds (2.5, 2.8) and the dial of 4.13. If this pull request merged now, main would state its headline in terms no roadmap in the repository defines, and nothing orders this roadmap after the one that will.

How I know:
- SimultaneousArithmeticRealization (its Part I) is not on main, has no roadmap pull request and has no line in the merge order, so it is not among the roadmaps this one may consume; its Parts II–V are. On the board it has a filed text, two design reviews that ask for changes, and three competing open design pull requests, none accepted.
- The README cites it 25 times, on the *Needs:* lines of 2.5, 2.7, 2.8, 2.9, 3.12, 4.13, 4.16, 4.17, 4.18, 5.20 and 5.22, in the unsigned form `SimultaneousArithmeticRealization 3.15` that the Conventions prescribe (line 32). The content repository's tools read a name absent from the tree as nothing, so the section check reports no unresolved citation and the dependency check counts no edge.
- The ids themselves exist: all three design drafts have §§1.2, 2.7–2.10, 3.13–3.15, 4.16 and 4.17. They differ in wording, but each states the clauses used here: Ready(tol, ·) with nonnegative entries (§1.2(e)), the bounds of a dial (§2.7), Audience (§3.15(e)), Hospitality and Uniform over Galois fields containing a square root of −1 (§§4.16(a), 4.17(a)) and the uniform fees from Hospitality (§4.17(c)). The mathematics is not in doubt; the supply is.
- The description's merge-order paragraph does not name this supplier, and the description calls everything else a consumer (C01).

The smallest change touches no statement. Either say in the description that this pull request waits for SimultaneousArithmeticRealization and cannot merge before that roadmap does, and keep it in draft (it is a draft now); or, once that roadmap has a pull request, write these 25 citations with the sign (`SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17` on the line of 3.12, and so on) and name that pull request in the merge-order paragraph.

## C01 — The description calls every roadmap that is neither on main nor in its merge-order paragraph a consumer, but six of them are suppliers

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The *Needs:* lines cite HyperfiniteLengthCategories and its Parts II, III and V (35 items) and InterpolationAtRetainedPlaces (11), which exist only as accepted designs on the board, earlier in the merge order, and SimultaneousArithmeticRealization (25, R01). None is on main or in the merge-order paragraph. Text that would be right: "The README also rests on HyperfiniteLengthCategories and its Parts II, III and V and on InterpolationAtRetainedPlaces, which precede it in the merge order but have no pull request yet, and on SimultaneousArithmeticRealization, which has neither; this pull request merges after them."

## C02 — The description says the Lean file states definitions and theorems and builds with `sorry` warnings; it declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". At this head `Suggested.lean` holds its module docstring and an empty namespace, and it elaborates with no message at all. Text that would be right: "`Suggested.lean` declares nothing: none of the three headline theorems is statable at the pins, and its docstring names the carriers each lacks; it elaborates with no message."

## C03 — The Conventions say every theorem of 1.1–5.26 has a declaration at its locator, but the clause table(A) = table(coeff A) of 1.1(a) has none

Line 35 reads "Every theorem of 1.1–5.26 has a declaration with a closed term at its locator", and its list of what is written here names the third bullet of 1.1(a) but not the clause table(A) = table(coeff A) of its first bullet (line 69). The locator, Dense/GridOps.lean, states table_coord, table_eq, table_one, table_add, table_mul and table_nat and nothing about coeff, and no cached file of the library has such a lemma. The clause is true: act(A) multiplies by the entrywise coeff of A (RestrictionSpacesOfStationsPartII §1.3(a)) and coeff is idempotent, so act(coeff A) = act(A). Adding the clause to the list in line 35 would make the sentence true.

## C04 — The cap of 4.18(d) is stated under five hypotheses it does not use

4.18(d) states "span(a) ≥ 0 gives H_p(album(·)(a))/E(r) ≤ span(a) + 2/n" (line 596) under PrismAPI, WAPI, Laws, Curtained(z), t_f ≤ N and y ≤ t_f·ℓ(s_f), and (d′) removes only PrismAPI and WAPI. The library's album_cap (Ac/Cutout.lean) omits PrismAPI and takes only Laws, Released(f, p) and 0 ≤ span(a), and the route written here (4.17(b) with x = n·span(a)) uses nothing more. A consumer of the cap is asked for Curtained and the two bounds on s_f for nothing; stating the cap as a clause of its own under Laws and Released would give it at its generality.

## N01 — 104 citations of five board-design suppliers and of InterpolationAtRetainedPlacesPartII carry no section sign, so the section check reads none of them

The Conventions (line 32) prescribe `HyperfiniteLengthCategoriesPartIII 3.12` for HyperfiniteLengthCategories I, II, III and V, InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII. Each id has the roadmap's name before it, so no edge is misread; I resolved all 56 distinct ids by hand, and every one is a heading of its supplier. InterpolationAtRetainedPlacesPartII already has an open pull request: on a copy of the README with its 58 citations signed (`InterpolationAtRetainedPlacesPartII §1.7`), the section check reads them against that head and reports nothing, so these could carry the sign now; the others once their roadmaps have pull requests.

## N02 — Two homonyms in the same family are missing from the list of words with two meanings

SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartV write hall(i, z) for the site of a row at a colour, and SimultaneousArithmeticRealizationPartIV §3.10 has "the ledger"; the bullet "Homonyms in other roadmaps" (line 54) names neither, although Ledger (5.26(c)) is the name chosen to keep the library's Hall apart from the hall. One more clause in that bullet would do, or another name for the record of the contracts.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 table (sampled) | ℚ(i), b = (1, i); ℚ, A = B = 1/2 | table(i) = [[0, −1], [1, 0]], square −1 = table(−1); table(1/2) = 0, table(1) = 1 ≠ 0 + 0; GridOps: add, mul need Integral | holds; integrality needed | C03 |
| 1.1(a) third bullet | index convention | Mathlib `Matrix.comp` puts M i j k l at ((i, k), (j, l)); then Σ_j Σ_τ′ R(A_ij)_(τ,τ′)·repr(x_j)_τ′ = repr((Ax)_i)_τ | holds | none |
| 1.2 racks, gauge, chassis (sampled) | solo, big; Rack, Gauge, Tuning | unit 1 / res(Ej_12); δ = res(Ej_15⁻¹), lip = res(Ej_16); depth 2B; val δ ≺ 1 at Ej_12 | agrees | none |
| 2.3 Check (add query) | V = K, a = b = id, c = 0 | answer(1, 1) = (0, 2); report (i−x, j−x, k−x, l−j, y, y+i+j); char ≠ 2: image 6 > 5; 𝔽₂: image 5, c = a + b | consistent | none |
| 2.3(a)–(e) | syndrome element; x = (p, ap) | syndrome of (0, 0, (i, ai), …) is z; answers (0, ap+bp−cp), (0, sap−btp), (0, cap−dbp) | holds | none |
| 2.6 hall, booth (sampled) | pad = 1; library hallVol | dim U = res vol + res vol, every zone ≤ res vol, so dim hall = res vol; res(pad)·dim booth = dim hall, booth = hall at pad 1 | agrees | none |
| 2.7 play, button (sampled, headline) | tol = 0, 1; play_active | dim ker ≤ 0 ⇒ injective; res(1)·dim hall = dim hall; library needs Ready, 0 ≤ tol, Mod tol, same | agrees | none |
| 2.8 echoes (sampled) | fee_echo, ensemble, quartet | ent ≤ 4·volume + pulse + e against 4·dim V + dim Y, dim hall = res(volume) | constants match | none |
| 2.9 laws (sampled, headline) | zero tables; hypotheses of play_sum, play_post, play_lane, button_add | Square(0,0,0,0), Missing(0), play(0) = 0; Valid, Admits exactly as stated; lane laws for all a | agrees | none |
| 2.10(a) concert (headline) | OTM II §1.1 laws | scalar id, mul, sum; gate sum, post, pre, Missing, Square ↔ 2.9(a)–(b) one for one | is an action | none |
| 2.29 graph criterion (sampled) | X = Y = K: K × K, 0 × K, diagonal; X = 0 | dim 2 > 1; dom 0 < 1; dim 1, dom K, identity; dim R ≤ 0 ⇒ R = ⊥, graph of 0 | both hypotheses needed; holds | none |
| 3.11(f), 3.12(c) premiere (headline) | library Delivered, premiere; P ≡ false | ∃K0 ≥ 10^12 ∀s (★K0, √−1) ∃z b; hypotheses Goal, Audience, Hospitality, fees, Ready, Delivery, Choreography, Virtuosity, under WAPI; Choreography(false) fails | agrees; 3 hypotheses unsupplied | R01 |
| 4.13 dial (sampled) | N = 10^6; ε = e^(−N³) | (d) needs n ≥ 2N^13 = 2·10^78; 2nN^(−98) ≤ nN^(−10)/2 as 4 ≤ N^88; 200ε^97 ≤ 1; ε^103 < 100e^(−N²) | holds; log bound needed | none |
| 4.14 strict bound (headline) | ℚ, order 26 on (1, 2), η = 1/32, B = 0, w = 10; J = ∅ | ℓ = 18.0218, 0.8125, 0.5632, 17 ≤ 18.02; 1025·100·e^(−10) = 4.6535 against 100·log 48.02 = 387.16; 0 ≤ 0 | holds; low_strict same hypotheses | none |
| 4.15(c) route | B = surcharge + n(x − fold), w = N² | B + 7 + N² ≤ N + 7 + N² + nx − n·fold ≤ nx − 2nN²·trim ≤ ℓ(e) by 4.13(d), (b) | closes | none |
| 4.16 seats (sampled) | ℚ(i), #L = 3; one slot | #(L × Arch K) = 6 = rods; attendance 2N·ω(c), E = 2nN·rods·ω(c) = attendance·par | agrees | none |
| 4.18 albums (sampled) | span(a) = 0; pad = 1, x_0 = 0; album_cap | Within(−n·fold) forces 0; rate ≤ 3/n; cap needs only Laws, Released, 0 ≤ span | holds; extra hypotheses | C04 |
| 4.19 sharp masks (sampled) | Keeps.sharp; cube(0) | limit total + Ej_14·2/n + 1/n; (2·Ej_14 + 1)/n; curtain needs only OffBook | agrees | none |
| 4.28 offers, moves (written here) | η = 1/4, ℓ = breadth = 4; window; ℚ(i), p ≡ 3 mod 4 | bill 1.1875, −2.375 < 0; b + (b−a)/(2η) = e^(−t)(1+η²+η/2); mean (2·coin + 0)/2 = coin, not coin/2 | holds; soil_palette, Offer.collection same | none |
| 5.20 panels (sampled) | T a point; spool_rewind, spool_ext | Sock = Pair(r); tape is a linear isomorphism; Projects refl, fst, snd, trans | agrees | none |
| 5.23 tapped (sampled) | U = ⊥; f = 0, U ≠ ⊥ | dim 0 = 0; a nonzero spool ≠ g∘0, Tapped fails; library disjunction identical | holds | none |
| 5.25 cold contract (sampled) | Colored fields; context of Wheelhouse | 3 pages + Sale + 4 clauses; Print and height under NilSale, the rest also under Starry | agrees | none |
| 5.26 hot contract (sampled) | RestrictionSpacesOfStationsPartVI §1.2 | Fair = 3 pages + fields 1–20; Launch: Provisions → Starry → Colored → ∃k Fair; Hall has 4 fields | agrees | none |


Supplier citations (every *Needs:* item of every section; a new roadmap, so every section is changed):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7, 1.21 | open head, section check | yes | title checked |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2, 1.3 | open head, section check | yes | read: 1.3; others title checked |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | open head, section check | yes | title checked |
| 1.1 | HyperfiniteLengthCategories §2.5 | accepted board design, by hand | yes | title checked |
| 1.2 | RestrictionSpacesOfStations §5.17 | open head, section check | yes | title checked |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head, section check | yes | title checked |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7, 2.12 | open head, section check | yes | title checked |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13, 5.15 | open head, section check | yes | read: 5.13, 5.15; others title checked |
| 1.2 | HyperfiniteLengthCategories §4.12 | accepted board design, by hand | yes | title checked |
| 1.2 | HyperfiniteLengthCategoriesPartII §5.14 | accepted board design, by hand | yes | title checked |
| 1.2 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6, 1.8 | open head, by hand | yes | read: 1.1; others title checked |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.22, 4.17 | accepted board design, by hand | yes | read: 2.22; others title checked |
| 2.3 | RestrictionSpacesOfStations §3.13 | open head, section check | yes | title checked |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.10, 3.11, 3.12, 3.13, 2.22 | accepted board design, by hand | yes | read: 2.22, 3.9, 3.10, 3.11, 3.12, 3.13; others title checked |
| 2.4 | RestrictionSpacesOfStations §3.13 | open head, section check | yes | title checked |
| 2.4 | ObstructionToMixingPartII §1.1 | open head, section check | yes | read: 1.1 |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15, 4.17 | accepted board design, by hand | yes | read: 3.12, 3.13; others title checked |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open head, section check | yes | read: 1.7 |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10, 5.13 | open head, section check | yes | read: 2.6, 3.10, 5.13 |
| 2.5 | SimultaneousArithmeticRealization §§2.7, 3.13, 3.14, 3.15 | unaccepted design drafts only | yes, in the drafts | read: 2.7; others title checked; R01 |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | accepted board design, by hand | yes | title checked |
| 2.5 | InterpolationAtRetainedPlacesPartII §§1.3, 1.7 | open head, by hand | yes | read: 1.7; others title checked |
| 2.6 | GlobalAndLocalRegisters §5.13 | open head, section check | yes | read: 5.13 |
| 2.6 | RestrictionSpacesOfStations §§3.13, 5.17 | open head, section check | yes | title checked |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | accepted board design, by hand | yes | title checked |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 4.17 | accepted board design, by hand | yes | read: 3.9, 3.13; others title checked |
| 2.6 | InterpolationAtRetainedPlacesPartII §§1.5, 1.6, 1.7 | open head, by hand | yes | read: 1.7; others title checked |
| 2.7 | SimultaneousArithmeticRealization §§1.2, 3.15 | unaccepted design drafts only | yes, in the drafts | read: 1.2; others title checked; R01 |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.7 | open head, by hand | yes | read: 1.7 |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | accepted board design, by hand | yes | read: 3.13 |
| 2.8 | GlobalAndLocalRegisters §5.13 | open head, section check | yes | read: 5.13 |
| 2.8 | SimultaneousArithmeticRealization §3.14 | unaccepted design drafts only | yes, in the drafts | title checked; R01 |
| 2.9 | RestrictionSpacesOfStations §3.13 | open head, section check | yes | title checked |
| 2.9 | SimultaneousArithmeticRealization §§1.2, 3.14, 3.15 | unaccepted design drafts only | yes, in the drafts | read: 1.2; others title checked; R01 |
| 2.9 | InterpolationAtRetainedPlacesPartII §§1.6, 1.7 | open head, by hand | yes | read: 1.7; others title checked |
| 2.10 | ObstructionToMixingPartII §1.1 | open head, section check | yes | read: 1.1 |
| 2.10 | HyperfiniteLengthCategoriesPartIII §4.17 | accepted board design, by hand | yes | title checked |
| 2.10 | InterpolationAtRetainedPlacesPartII §§1.6, 1.7, 1.2 | open head, by hand | yes | read: 1.7; others title checked |
| 2.29 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12, 2.22, 3.23 | accepted board design, by hand | yes | read: 2.22, 3.9, 3.11, 3.12, 3.23 |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18, 5.19 | open head, section check | yes | title checked |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9, 2.12 | open head, section check | yes | title checked |
| 3.11 | ObstructionToMixingPartIII §6.21 | open head, section check | yes | read: 6.21 |
| 3.11 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6, 1.7, 1.8, 1.9, 2.13 | open head, by hand | yes | read: 1.1, 1.7, 2.13; others title checked |
| 3.11 | HyperfiniteLengthCategories §3.6 | accepted board design, by hand | yes | title checked |
| 3.12 | ObstructionToMixingPartIII §6.21 | open head, section check | yes | read: 6.21 |
| 3.12 | GlobalAndLocalRegisters §5.15 | open head, section check | yes | read: 5.15 |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | open head, section check | yes | title checked |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head, section check | yes | title checked |
| 3.12 | InterpolationAtRetainedPlacesPartII §§1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | open head, by hand | yes | read: 2.13, 2.15, 3.19; others title checked |
| 3.12 | SimultaneousArithmeticRealization §§3.15, 4.16, 4.17 | unaccepted design drafts only | yes, in the drafts | read: 4.16, 4.17; others title checked; R01 |
| 3.12 | HyperfiniteLengthCategoriesPartV §1.2 | accepted board design, by hand | yes | title checked |
| 3.12 | HyperfiniteLengthCategories §2.5 | accepted board design, by hand | yes | title checked |
| 4.13 | SimultaneousArithmeticRealization §2.7 | unaccepted design drafts only | yes, in the drafts | read: 2.7; R01 |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5, 2.6 | open head, section check | yes | read: 2.3, 2.5, 2.6; others title checked |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | open head, section check | yes | title checked |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | open head, section check | yes | read: 3.6 |
| 4.15 | RestrictionSpacesOfStations §1.6 | open head, section check | yes | title checked |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | open head, section check | yes | read: 1.3 |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | open head, section check | yes | read: 2.6 |
| 4.15 | InterpolationAtRetainedPlaces §§1.3, 2.9 | accepted board design, by hand | yes | title checked |
| 4.15 | InterpolationAtRetainedPlacesPartII §1.2 | open head, by hand | yes | title checked |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | open head, section check | yes | read: 1.3 |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | open head, section check | yes | title checked |
| 4.16 | SimultaneousArithmeticRealization §§2.8, 2.9, 2.10 | unaccepted design drafts only | yes, in the drafts | title checked; R01 |
| 4.16 | InterpolationAtRetainedPlaces §2.6 | accepted board design, by hand | yes | title checked |
| 4.16 | InterpolationAtRetainedPlacesPartII §1.2 | open head, by hand | yes | title checked |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2, 1.3 | open head, section check | yes | title checked |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | open head, section check | yes | read: 2.5 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head, section check | yes | title checked |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | open head, section check | yes | read: 1.3 |
| 4.17 | SimultaneousArithmeticRealization §3.13 | unaccepted design drafts only | yes, in the drafts | title checked; R01 |
| 4.17 | InterpolationAtRetainedPlaces §§1.1, 1.3, 1.4, 2.7 | accepted board design, by hand | yes | title checked |
| 4.17 | InterpolationAtRetainedPlacesPartII §§1.6, 3.16 | open head, by hand | yes | title checked |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | open head, section check | yes | read: 1.3 |
| 4.18 | PressureLawsAndTaggedPackets §§2.3, 2.5 | open head, section check | yes | read: 2.3, 2.5 |
| 4.18 | SimultaneousArithmeticRealization §§2.7, 3.13 | unaccepted design drafts only | yes, in the drafts | read: 2.7; others title checked; R01 |
| 4.18 | InterpolationAtRetainedPlaces §§1.1, 1.4, 2.6 | accepted board design, by hand | yes | title checked |
| 4.18 | InterpolationAtRetainedPlacesPartII §§3.16, 3.17 | open head, by hand | yes | title checked |
| 4.19 | RestrictionSpacesOfStationsPartII §1.3 | open head, section check | yes | read: 1.3 |
| 4.19 | InterpolationAtRetainedPlacesPartII §§1.7, 5.28, 5.29, 5.30, 5.33, 5.34 | open head, by hand | yes | read: 1.7; others title checked |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5, 2.6 | open head, section check | yes | read: 2.5, 2.6; others title checked |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head, section check | yes | title checked |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4, 3.6 | open head, section check | yes | read: 3.4, 3.6 |
| 5.20 | GlobalAndLocalRegisters §3.9 | open head, section check | yes | title checked |
| 5.20 | SimultaneousArithmeticRealization §§2.8, 3.13, 3.15 | unaccepted design drafts only | yes, in the drafts | title checked; R01 |
| 5.20 | InterpolationAtRetainedPlacesPartII §1.6 | open head, by hand | yes | title checked |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9, 5.13 | open head, section check | yes | read: 5.13; others title checked |
| 5.21 | HyperfiniteLengthCategories §2.5 | accepted board design, by hand | yes | title checked |
| 5.21 | InterpolationAtRetainedPlaces §6.21 | accepted board design, by hand | yes | title checked |
| 5.21 | InterpolationAtRetainedPlacesPartII §§1.8, 5.29, 1.7 | open head, by hand | yes | read: 1.7; others title checked |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6, 5.13 | open head, section check | yes | read: 2.6, 5.13; others title checked |
| 5.22 | SimultaneousArithmeticRealization §§2.9, 3.13 | unaccepted design drafts only | yes, in the drafts | title checked; R01 |
| 5.22 | HyperfiniteLengthCategoriesPartII §1.2 | accepted board design, by hand | yes | title checked |
| 5.23 | RestrictionSpacesOfStations §§5.17, 5.18 | open head, section check | yes | title checked |
| 5.23 | HyperfiniteLengthCategoriesPartIII §2.7 | accepted board design, by hand | yes | read: 2.7 |
| 5.24 | GlobalAndLocalRegisters §5.13 | open head, section check | yes | read: 5.13 |
| 5.24 | RestrictionSpacesOfStations §5.17 | open head, section check | yes | title checked |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head, section check | yes | title checked |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | open head, section check | yes | title checked |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | accepted board design, by hand | yes | title checked |
| 5.24 | InterpolationAtRetainedPlacesPartII §§1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | open head, by hand | yes | read: 1.1; others title checked |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13, 5.19 | open head, section check | yes | title checked |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9 | open head, section check | yes | title checked |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head, section check | yes | title checked |
| 5.25 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.32, 5.33, 5.34 | open head, by hand | yes | title checked |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4, 5.31 | open head, section check | yes | read: 1.1, 1.2, 1.4, 5.31 |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head, section check | yes | title checked |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | open head, section check | yes | title checked |
| 5.26 | InterpolationAtRetainedPlacesPartII §§2.15, 5.28 | open head, by hand | yes | read: 2.15; others title checked |

- Source locators: 13 manuscript locators checked on their pages (OAI26TSF Theorem 8.19 p. 175, §8.2.6 pp. 180–182, 15.1.1 p. 398, Theorem 15.1 and Definition 15.2 p. 399, 15.1.4 and Definition 15.8 p. 401, §15.2 p. 406; OAI26BSD Definition 3.42 and Proposition 3.43 p. 63, Definition 3.44 p. 68), with the nine comparison lines; all 302 names of the 63 library file references in the Locators lines found in the 36 cached files at 25d68c0.
- Library declarations opened at the Mathlib pin: `Matrix.comp` and `Matrix.compAlgEquiv` (Data/Matrix/Composition.lean), `Algebra.leftMulMatrix_mulVec_repr` (LinearAlgebra/Matrix/ToLin.lean), `AlgHom.mapMatrix` (Data/Matrix/Basic.lean), `Chebyshev.isEquivalent_theta_id` (NumberTheory/LSeries/WeakPNT.lean), `Asymptotics.IsEquivalent.comp_tendsto`, `NumberField.Embeddings.card`, `ZMod.valMinAbs`, `ZMod.coe_valMinAbs`, `convexHull_min`, `ge_of_tendsto`, `Real.tendsto_exp_atTop`: all present.
- Cross-roadmap citations: 109 section–supplier pairs; the 12 signed suppliers resolved by the section check at their heads; 56 distinct unsigned ids (258 occurrences) resolved by hand against the designs of HyperfiniteLengthCategories I, II, III, V and InterpolationAtRetainedPlaces, the open head of InterpolationAtRetainedPlacesPartII and the three SimultaneousArithmeticRealization drafts; 34 cited sections read in full.
- Automatic checks: the worker's all passed at this head. My runs: dependency check "163 roadmaps, 884 edges, 0 problem(s)"; section check 0 findings; on a copy with the InterpolationAtRetainedPlacesPartII citations signed, 0 findings with that roadmap read at its head.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare.
- Form: no change outside the folder; no hidden or bidirectional character, machine path, pull-request number or TeX delimiter in the README or the Lean file; `metadata.toml` has topic math.NT and `core = true`, right for number theory.
- Ownership: searched the open heads for offers, moves, the strict bound and the graph criterion; ActivationOfProjectedProductsPartII's Offer.move (ANG/Raw/Type.lean) is another object.

Downstream use: the premiere 3.12(c) giving Delivered 3.11(f) (consumed by InterpolationAtRetainedPlacesPartV), 14 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; goal → ObstructionToMixingPartIII §6.21(d); Audience → SimultaneousArithmeticRealization §3.15(e) (R01); Hospitality → SimultaneousArithmeticRealization §4.16(a) (R01); K0 ≥ 10^12 with Uniform → SimultaneousArithmeticRealization §4.17(a) (R01); Ready → HyperfiniteLengthCategoriesPartV §1.2(d); delivery → GlobalAndLocalRegisters §5.15(d); Choreography → InterpolationAtRetainedPlacesPartII §3.19(c); Virtuosity → 3.12(b); soundstage, ★K0, internal √−1 → InterpolationAtRetainedPlacesPartII §1.1(b), HyperfiniteLengthCategories §2.5; playhouse → InterpolationAtRetainedPlacesPartII §1.8; showpiece, Ready(b), Signed → 3.11(b)–(d); Premiere with the veto → 3.11(e), ObstructionToMixingPartIII §6.21(b); Gauges → RestrictionSpacesOfStationsPartII §4.18(c). Not statable at the pins (no roadmap on main declares playhouses or soundstages); the docstring says so.

Downstream use: the strict entropy bound 4.14 and 4.14′, 11 clauses: K Galois → Mathlib `IsGalois`; setup, desk, H_x, e_x, ht_x → PressureLawsAndTaggedPackets §1.9; Laws → §2.5 there; Grading's image desk → §2.3 there; entries, Tagged, separated, breadth, ℓ → §2.6 there; PrismAPI → PressureLawsAndTaggedPacketsPartIII §§3.7–3.8; WAPI → PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §4.9(d); prime number theorem → Mathlib `Chebyshev.isEquivalent_theta_id`; offers and moves → 4.28; Harvest of one entry → PressureLawsAndTaggedPacketsPartIV §3.6(b); wt_K → Conventions. Not statable at the pins (setups and desks are roadmap carriers); the docstring says so.

Downstream use: the action of the hall 2.7, 2.9, 2.10(a), 9 clauses: performance, airy → InterpolationAtRetainedPlacesPartII §§1.5(b), 1.6(b); mill → GlobalAndLocalRegisters §5.13; hall, lines → 2.6; signed cell tables, scalars, Ready(tol) → SimultaneousArithmeticRealization §1.2 (R01); Voice → SimultaneousArithmeticRealization §3.15 (R01); graphs → HyperfiniteLengthCategoriesPartIII §3.11(d); maps → §3.12(a) there; moderate tol, res → HyperfiniteLengthCategoriesPartII §§1.2, 2.6; action of a stock → ObstructionToMixingPartII §1.1. Not statable at the pins (length categories at a scale); the docstring says so.

- Filed text: 27 sections compared, with the scope, status, ownership and "Why it matters" paragraphs (board issue 41810); departures: none. The design's plain-slip corrections stand: the prime number theorem cited from Mathlib (PressureLawsAndTaggedPackets itself says Mathlib has it), the bounded reader at GlobalAndLocalRegisters §3.10(ii).

Overlap check: read InterpolationAtRetainedPlacesPartII, RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters and SimultaneousArithmeticRealizationPartII; nothing shared (InterpolationAtRetainedPlacesPartII leaves Delivered, the premiere and the hall's action to this roadmap; the hall(i, z) of SimultaneousArithmeticRealizationPartII and Part V and the ledger of Part IV are other objects, N02).

Source independence: 22 passages compared with 3 sources (the 15 sampled sections and the headlines against the library's statements and docstrings, comparison lines (1)–(5) and (7)–(9) against the manuscripts), none shared beyond forced phrases (Definition 15.2's interval box of side ⌈exp(nw)⌉, 4 words); largest share OAI26lib, 63 of 86 locators; contents compared with OAI26lib's folders: Layers 2, 4 and 5 hold the files of Arrow, Acoustics and Gallery, Layers 1 and 3 split Ambient, the layers are named by their mathematics, and the order of Layers 1–3 and 5 is forced by the needs (2.3–2.10 use 1.1, 3.11 uses 1.2 and 2.6, 5.20–5.24 use 1.2, 3.11 and 4.17).

Research link: Delivered (3.11(f)) formalises "Interpolation at all retained places" (OAI26TSF Theorem 15.1, OpenAI 2026) and 4.14 the wide-output bound of OAI26TSF Theorem 8.19; both serve that collection's proofs of finiteness of Ш and of rank equal to analytic rank over ℚ. Rests on the README Summary and OAI26TSF pp. 175, 399; neither preprint is refereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: OAI26lib at 25d68c0 carries the three headlines (premiere, low_strict, play_active with the operator laws), read. Field: number theory (math.NT). Sources' author OpenAI; none matches CBirkbeck. Lowest rung: Mathlib's matrices of linear maps (1.1).

## Beyond the filed text

The graph criterion 2.29 for every relation of every length category; 4.28 as a statement of its own; the third bullet and the coeff clause of 1.1(a); the primed clauses (3.12(a′)–(c′), 4.14′, 4.15(c′), 4.16(d′), 4.17(c′), 4.18(c′)–(d′), 4.19′, 5.24′, 5.25′, 5.26(b′)–(c′)); the Checks and worked values; the list of words with two meanings.

## Not verifiable

- SimultaneousArithmeticRealization: no accepted text; I read its cited sections in the three open design drafts on the board, which differ in wording but agree on the clauses used here, and may change.
- Supplier sections marked "title checked" in the citation table: existence and title only.
- The T2 steps that defer to the library's scale tactic (1.2(d), 4.18(b), 4.19(b)): checked only against the library's statements, not step by step.

## Source issues

- none

## For the human reviewers

- Sequencing (R01): SimultaneousArithmeticRealization has three competing open design pull requests on the board, no accepted design and no merge-order line; this draft cites it 25 times. Whether it waits is yours to decide.
- HyperfiniteLengthCategories I, II, III, V and InterpolationAtRetainedPlaces exist only as accepted board designs with no roadmap pull request; the merge order puts them first, but no check holds this pull request until they reach main (N01).
- Licence: openai/math is under Apache-2.0 with its copyright placeholder unfilled, and the cited Lean files carry no copyright line (filed text, licence field); Layers 2, 4 and 5 group the files of the library's folders Arrow, Acoustics and Gallery.
