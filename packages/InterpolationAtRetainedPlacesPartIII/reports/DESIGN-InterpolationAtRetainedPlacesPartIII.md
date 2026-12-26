# DESIGN-InterpolationAtRetainedPlacesPartIII

## What the design covers

`packages/InterpolationAtRetainedPlacesPartIII/design/README.md` (974 lines) and `design/plan.json`: 5 layers, 27 README sections, 28 plan targets (2.3(f) split out), 58 Check bullets (57 plan tests), 2 gaps, both owned here (validator: no problems; summary "design of InterpolationAtRetainedPlacesPartIII: 5 layers, 27 targets, 57 tests, 2 gaps (2 for suppliers)", the supplier of both being this roadmap).

- **Layer 1** (1.1–1.2): the integer table of a matrix in kit coordinates, with its Mathlib form on integral matrices (`Matrix.compAlgEquiv` of `AlgHom.mapMatrix` of `Algebra.leftMulMatrix`), its transfer to the grid and the grid-motor identities; racks, wires, banks, the gauge and the chassis of a view.
- **Layer 2** (2.3–2.10): rank queries and the general graph criterion 2.3(f); links, repetition, pull-backs; voices and mills at good worlds; the hall and the booth; play, button, channel; echoes; the laws; the concert, the recital, homes and tops.
- **Layer 3** (3.11–3.12): showpieces, souvenirs, Signed, Premiere, Delivered (∃K0 ∀s ∃z ∃b), and the premiere theorem from six hypotheses, Choreography and Virtuosity, with its WAPI-free primed form.
- **Layer 4** (4.13–4.19, 4.28): the dial inequalities, the strict entropy bound (with 4.14′ unconditional), cores and the still bound, seats and quiet songs, recordings and shades, released albums, sharp masks; 4.28 states the offers on tubes and the moves as clauses.
- **Layer 5** (5.20–5.26): panels and cues, runs, cables and feeds, bare and tapped reads, Span, Guard, Launch and Ledger.
- The filed §27 is the section "What the manuscripts state" after Layer 5.

Ids: k.n with n the filed number (triage C1); Part IV's in-progress design (another worker's board checkout) already cites 1.1, 3.11, 4.15–4.19 and 5.20–5.25 at these ids. No `Suggested.lean` at the design stage; the Conventions name what the Lean file is to state (1.1(a), 4.13, the count of 4.16(a)) and what is not statable at the pins (3.11(f), 3.12(c), 4.14: playhouses, setups and desks).

## Suppliers and their ids (read at their heads, 2026-12-26)

| Supplier | State | Read at | Ids cited |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets | open roadmap PR | `roadmaps show` | §§1.5–1.9, 2.1, 2.3, 2.5, 2.6 |
| PressureLawsAndTaggedPacketsPartIII | open roadmap PR | `roadmaps show` | §§3.7, 3.8, 4.9 |
| PressureLawsAndTaggedPacketsPartIV | open roadmap PR | `roadmaps show` | §§3.4, 3.6 |
| RestrictionSpacesOfStations | open roadmap PR | `roadmaps show` | §§1.4, 1.6, 1.7, 1.21, 3.13, 5.17, 5.18 |
| RestrictionSpacesOfStationsPartII | board design (ORDER) | board main | §§1.1–1.4, 2.7, 3.8, 3.9, 3.13, 3.16, 4.18, 5.19 |
| RestrictionSpacesOfStationsPartIII | open roadmap PR | `roadmaps show` | §§2.7, 2.8, 2.9, 2.12 |
| RestrictionSpacesOfStationsPartVI | open roadmap PR | `roadmaps show` | §§1.1, 1.2, 1.4, 5.31 |
| GlobalAndLocalRegisters | open roadmap PR | `roadmaps show` | §§2.5, 2.6, 3.7, 3.9, 3.10, 4.12, 5.13, 5.15 |
| SimultaneousArithmeticRealization | three board design PRs, identical ids | board PR head 82ffd1f (also 0a2018a, d96a925) | §§1.2, 2.7–2.10, 3.13–3.15, 4.16, 4.17 |
| SimultaneousFeasibilityOfPrices | open roadmap PR | `roadmaps show` | §1.7 |
| ActivationOfProjectedProductsPartII | open roadmap PR | `roadmaps show` | §§1.2, 1.3 |
| HyperfiniteLengthCategories, PartII, PartIII, PartV | board designs (ORDER) | board main | I §§2.4, 2.5, 3.6, 4.12; II §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14; III §§2.4, 2.7, 3.9–3.13, 4.15, 4.17; V §1.2 |
| ObstructionToMixingPartII | board design PR | head e71dad7 | §1.1 |
| ObstructionToMixingPartIII | board design PR | head 826a38b | §6.21 |
| InterpolationAtRetainedPlaces | board design PR | head f39c9e7 | §§1.1, 1.3, 1.4, 2.6, 2.7, 2.9, 6.21 |
| InterpolationAtRetainedPlacesPartII | design in progress (another worker, not yet submitted) | its board checkout, 08:54 | §§1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19, 5.28–5.34 |

Every family citation of the filed text was translated by the rule "family §n = supplier §k.n" and the subject of each id was read in the supplier's README: for instance filed "GLR I §10 (bounded reader)" is GlobalAndLocalRegisters §3.10 (its clause (ii)), "RSS VI §31" is RestrictionSpacesOfStationsPartVI §5.31(a), "HLC V §2(d)" is HyperfiniteLengthCategoriesPartV §1.2(d), and "RSS I §17(a)" (the reduction law) is RestrictionSpacesOfStations §§5.17(a) and 5.18(a). Prose-only mentions (no Needs edge): SimultaneousArithmeticRealizationPartV §5.24(c) (open PR), SimultaneousNearMinimizers §4.21 (open PR), GlobalAndLocalRegistersPartV (triage only, cited as "the family's §16(d) of that part"), InterpolationAtRetainedPlacesPartIV and PartV (consumers), EntropyAndSourceCoding §1.1 (main, comparison).

## Notions moved down, gaps and proposed Part IIs

- **Moved down from a later roadmap:** none.
- **4.28, offers on tubes and moves** (triage C5). PressureLawsAndTaggedPacketsPartIV §3.6 (open PR #8422) uses these steps inside the route of its harvest (steps 2–4 and 7) and does not state them as clauses. Its owner is in a pull request, so by the brief the statements are planned here in a section of their own that says where it belongs (gap `offers-on-tubes-and-moves`, supplier this roadmap, section §4.28). The third step of C5, the bound for one entry, is not a gap: it is Harvest's first clause (PressureLawsAndTaggedPackets §2.6) for the single entry (id, tube, 1) and the map σ∘f, which P has by PressureLawsAndTaggedPacketsPartIV §3.6(b); the library's fresh_tag proves it exactly so (DT/Soil.lean, through high_sep). 4.28(c) (moves) is T1 from the sensor clause of PressureLawsAndTaggedPackets §2.5; 4.28(b) is T2.
- **2.3(f), the graph criterion** (triage G2): HyperfiniteLengthCategoriesPartIII §3.11 states only the elementwise criterion; that roadmap is a board design, not on main, so the criterion is stated here as a clause and said to belong beside §3.11 there (gap `graph-criterion-length-categories`, supplier this roadmap, section §2.3(f)).
- **Proposed Part IIs:** none.

## Ownership against open work

`roadmaps grep` (README text of every open roadmap PR and of main) for showpiece, hall/booth, Delivered, premiere, spool, cartzone/pairzone, rank queries / echo bound, strict entropy bound, released albums and the graph criterion found no other owner: "showpiece", "premiere", "cartzone|pairzone", "rank quer|echo bound", "strict entropy bound" and "released album" match nothing; "spool" matches only unrelated objects (ArithmeticTensorProductFormulaPartVIII stamps, RestrictionSpacesOfStationsPartVI stages); the "booth" hit is ActivationOfProjectedProductsPartII §1.1, a homonym recorded in Conventions; the graph-criterion hits are other subjects (GeometricTopology, TrainTracks). No board design or package README uses these objects. The general statements here (2.3(f), 2.4, 4.14) are owned here for the reasons above; no declaration name is involved, as there is no `Suggested.lean` yet. `roadmaps overlaps InterpolationAtRetainedPlacesPartIII` answers that the roadmap is not on main or in a PR (a design); the result of `overlaps` on the open-PR suppliers is under "Checks run".

## Dependency check

```
candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
depcheck: 143 roadmaps, 752 edges, 0 problem(s)
```

No UPWARD or CYCLE line. (An earlier run on the same README, against an index of 524 open pull requests, gave 153 roadmaps, 802 edges, 0 problems; the counts move with the index.)

## Section check

`gate --sections` against content main 7f5c2cf9f: 135 findings, every one of the form `UNRESOLVED: … <Supplier> §k.n: no roadmap has that name`, for the board-only suppliers: HyperfiniteLengthCategories 5, HyperfiniteLengthCategoriesPartII 5, HyperfiniteLengthCategoriesPartIII 15, HyperfiniteLengthCategoriesPartV 1, InterpolationAtRetainedPlaces 11, InterpolationAtRetainedPlacesPartII 54, ObstructionToMixingPartII 2, ObstructionToMixingPartIII 2, RestrictionSpacesOfStationsPartII 16, SimultaneousArithmeticRealization 24. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no unresolved id of a supplier that is on main or in an open PR (those were read at their heads: RestrictionSpacesOfStations #9131 at 6d21986, RestrictionSpacesOfStationsPartIII #9112 at cd41dea, GlobalAndLocalRegisters #9167 at 7c69287, SimultaneousFeasibilityOfPrices #8975, and the others the tool lists).

These lines are sequencing, not defects of the README (the final run, on the README as submitted, gave the same 135 lines with the same split): the ten suppliers exist only as board designs (or, for InterpolationAtRetainedPlacesPartII, a design in progress), and the brief's fallback "state it here" covers completed or in-PR owners, not board designs whose own designs state these sections. Proof that the ids resolve once those designs are roadmaps: a scratch clone of content (`git clone --shared`) with the ten design READMEs copied to `TauCetiRoadmap/<Name>/README.md` gives **0 findings**; the negative control (one Needs line of 2.3 citing HyperfiniteLengthCategoriesPartIII §3.97) gives exactly 1 finding, `HyperfiniteLengthCategoriesPartIII §3.97: not in the README`. The simulation was run twice; the second run, on the README with its final Needs lines (2.6 added to the Needs of 2.9), again gave 0 findings. Later edits touched only prose and Checks (the build guide, two Checks of 4.14, one Check of 5.25).

## Checks run

- Worker scans (`gates.scan_*` on the README after `sectiontags.strip_tags`): all ok except `scan_no_imports`, which is a Lean-file scan ("no import line") and does not apply to a README.
- `roadmaps resolve`: the only names found nowhere are the ten board-only suppliers (lines 32–48, 186); no Lean name found nowhere. Every Mathlib name was read at the pin: `LinearMap.toMatrix'` (LinearAlgebra/Matrix/ToLin.lean:377), `Algebra.leftMulMatrix` (ToLin.lean:1033), `Algebra.leftMulMatrix_mulVec_repr` (ToLin.lean:1056), `AlgHom.mapMatrix` (Data/Matrix/Basic.lean:698), `Matrix.compAlgEquiv` (Data/Matrix/Composition.lean:182, with `comp m (i, k) (j, l) = m i j k l`), `convexHull_min` (Analysis/Convex/Hull.lean:66), `ZMod.valMinAbs` and `ZMod.coe_valMinAbs` (Data/ZMod/ValMinAbs.lean:27, 39), `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61, into an algebraically closed field), `ge_of_tendsto` (Topology/Order/OrderClosed.lean:132, the dual of `le_of_tendsto`), `Chebyshev.isEquivalent_theta_id` (NumberTheory/LSeries/WeakPNT.lean:104), `Asymptotics.IsEquivalent.comp_tendsto` (Analysis/Asymptotics/AsymptoticEquivalent.lean:473), `Real.tendsto_exp_atTop` (Analysis/SpecialFunctions/Exp.lean:212).
- `roadmaps overlaps` on each supplier in an open roadmap PR (PressureLawsAndTaggedPackets, its Parts III and IV, RestrictionSpacesOfStations, its Parts III and VI, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProductsPartII; index of 2026-12-26T09:38Z): for every one, "Other open pull requests that change this roadmap: None" and no dropped id, so no id cited here is renumbered by an open revision, and nothing here depends on an open revision. (ActivationOfProjectedProductsPartII's own citation of LowRankRandomizedAndTensorApproximation §3.6, which only an open revision defines, concerns that roadmap, not this one.)
- `validate_plan`: no problems. `manifest_text_problems` on `sources.toml`: no problems.
- Library files: every file named in a Locators line (60) was read in the worker's cache at commit 25d68c0; for 4.14 and 4.28 I read Ac/Mortality.lean (low_strict_sep, low_strict), DT/Soil.lean (soil_pay, floor_le, soil_palette, area, fresh_tag), DT/Offer.lean (Offer, Move, Offer.move, Offer.collection), DT/Palette.lean (palette) and DT/Pitch.lean (Pitch: 0 < η ≤ 1/4, tube(t) = (e^t, e^t(1 + η²)), bill = 1 + η² + η/2). They bear out the filed route of §14: soil_palette gives the offer on tube(−t), Offer.collection the move, fresh_tag the one-entry bound, and ge_of_tendsto the limit (OAI26lib, Mortality.lean lines 35–54).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) table identities | ℚ(i), kit (1, i), A = i; ℚ, A = B = 1/2 | table(i) = [[0, −1], [1, 0]], square = −1 = table(−1); table(1/2) = 0, table(1/2 + 1/2) = 1 ≠ 0, table(2·1/2) = 1 ≠ 0 | holds on integral matrices only, as stated | Checks added |
| 1.1(a) Mathlib form | index convention of `Matrix.comp` | entry ((i, τ), (j, τ′)) = R(A_ij)_(τ,τ′) = m i j τ τ′ | agrees with comp | route uses `AlgHom.mapMatrix` |
| 1.1(b) represents ⟺ OK and table | A = 1/2 over ℚ | M = 0 satisfies the identity, A not OK | OK clause needed | Check |
| 1.1(c) slide(d) = track(natMat d) | d = 0, 1 | strut(0) = 0 = track(0); strut(1) = id = track(1) | holds (natMat d OK, table(natMat d) = d·1) | none |
| 1.2(a)–(c) | solo vs big, Chorus = [Ej_12] | unit 1 vs res(Ej_12); dim of Ej_12 copies of a zone of dim m = res(Ej_12)·m | the big unit is forced by SectionPage (2) | Check |
| 1.2(b) δ, lip | GLR §5.13(i), §2.5(d) | δ = res(1/l) = res(1/Ej_15), lip = res(Ej_16) | as filed | none |
| 1.2(d) mesh parameters | K0 ≥ 10^12, bar = v(R) | 10^9 ≤ 10^12; R < SlackS_600000000 | holds | T2 kept |
| 2.3(a) answer in Y | syndrome element | (0, 0, (i, ai), (j, bj), (k, ck), (l, dl)) with k = z₂₁ + ac(ai), l = z₂₂ + bj has syndrome z | dom R = everything, dim 4·dim V | none |
| 2.3(b) add, shift, square, mask | at x = (p, ap) | answers (0, ap + bp − cp), (0, s(ap) − b(tp)), (0, c(ap) − d(bp)); mask (a x₁, b x₂) | conclusions as stated | Check (add on a line: answer (0, 2p)) |
| 2.3(c) twice | X ≤ F(X × X) | u = 0 gives w ∈ F | equality by dims | none |
| 2.3(d)/(f) graph criterion | K × K, 0 × K, diagonal in K-vector spaces | dims 2, 1, 1; dom K, 0, K | only the diagonal is a graph; both hypotheses needed | 2.3(f) added (G2), Check |
| 2.3(e) | a = 0 | dim ker 0 = dim V, hypothesis dim V ≤ e | sharp | Check |
| 2.4(a) links | f = 0, a = 0, b = id on K | (0 × 0)(graph 0) = ⊥ ≠ graph id | surjectivity needed | Check |
| 2.4(a) cancellation | g = 0 | g∘f links a to c for every f | injectivity needed | Check |
| 2.4(b) many | I = ∅ | dim ker many(a) = 0 = res(0)·dim ker a | holds | Check |
| 2.5(a) convexity | (p + q)/2 for affine clauses | each clause u·p + v·q satisfies p's and q's clauses | holds; nonlinear clause would not | Check |
| 2.5(c) audits | e ≈ val c at every good w | both bounds give dim = c | holds | Check |
| 2.6(b)–(d) | pad = 1; pad = 2 | booth = hall; returnTo_0∘part_0 kills pad 1; dim booth = res(width) from res(pad)·res(width) = res(volume) | as stated | Checks |
| 2.7(b) kernel bound | tol = 0; tol = 1; invalid table | dim ker ≤ 0 (injective); ≤ dim hall; play = 0 excluded by Ready ⇒ Valid | holds | Checks |
| 2.7(a) | dim line(gate a) vs dim hall | val dim line ≈ volume, res kills the tiny error, so dim line = res(volume) = dim hall exactly | 2.3(d) applies | none |
| 2.8 | constants | 4·vol(S) ↔ 4·dim hall via dim hall = res(volume) | agree | Check |
| 2.9(a)–(b) | Square(0, 0, 0, 0); play(0) | 0∘0 = 0∘0; Missing(0) gives play(0) = 0; play(0) = id would contradict it | consistent | Check |
| 2.9(a) post order | post(u, a)(z, x, y) = Σ_i u(z, i)a(i, x, y) | acts on the target slot | button on the left | Check |
| 2.10(b) | res(pad) | pad = Ej_14 ≠ 0 at a playhouse, res(pad) > 0 | cancellation valid | Check |
| 2.10(c) | big rack | dim top = res(Ej_12)·res(width) | matches unit of 1.2(c) | Check |
| 3.11(a) scope law | plain sheets | den = ⊥, strut(M)(⊥) = ⊥ | grid action | status (a) T1 |
| 3.11(d) Imprint | ⊥ and Π_Chorus graph(solo) | both satisfy (ear_j × ear_j)(graph(big)) ≤ graph(solo) | inclusion, not equality | Check |
| 3.11(f) Delivered | quantifier order; field without √−1 | ∃K0 ∀s; transfer of ℚ(√−3) excluded | as filed | Checks |
| 3.12(c) premiere | P ≡ false | Virtuosity holds vacuously; Choreography fails once one scenery has Premises | hypotheses not vacuous together | Check |
| 3.12(c) K0 | hypothesis (4) | K0 ≥ 10^12 with Uniform(K0) is the K0 of Delivered | consistent | Check |
| 4.13(a)–(e) | dial constraints; N = 10^6; ε = e^(−N³) | (a) ε ≤ H^(−10^10) ≤ n^(−100); (c) N(nN + 1) ≤ n⁴; (d) N³ ≤ nN^(−10)/2 iff n ≥ 2N^13 = 2·10^78 at N = 10^6; (e) 200·log(1/ε) ≤ 200·N^(1/10000) ≈ 200.3 ≤ N²; with ε = e^(−N³), ε^103/2 < 100e^(−N²) | all hold; (e) uses the log bound | Checks |
| 4.14 strict bound | J = ∅; η = 1/4, w = 10; empty family; tube area at η = 1/4, 1/8 | 0 ≤ 0; 17·100·e^(−10) ≈ 0.0772 per lane vs Harvest’s ≥ 100·log 4 ≈ 138.63; ℓ(e) ≥ 8 forced (an untagged injective signal on a fresh desk has e = log #α); e^(−t)μ_tube(−t) = η²/(1 + η²) = 1/17, 1/65 | holds; strictly stronger than Harvest's second clause | Checks |
| 4.14 step 2 | d = wt_K·μ_tube | a·d = wt·η²/(1 + η²) ≤ 1 ≤ ℓ(e) − 6 − B − w | move condition met | none |
| 4.14 step 4 | single entry (id, tube, 1), map σ∘f | Harvest first clause: wt·μ_tube·H_y(σ∘f) ≤ ht_y, H_y(σ∘f) = e_y (σ injective, letters separated) | = fresh_tag | route cites Harvest, not PL IV's route |
| 4.15(a) cores | ((1, 2), 1) at trim 0.1; (1, 1.2) | core ≈ (1.105171, 1.809675), ℓ ≈ 0.493147; ℓ(1, 1.2) ≈ 0.182322 < 0.2 | ringed / not ringed | Check |
| 4.15(a) Soft | x < fold | e^(n(x − fold)) < 1 ⇒ letter 0 | holds | Check |
| 4.15(b) total | subtraction bound | Σ_ringed t_iℓ(core) ≥ Σ t_iℓ(s_i) − #I·N·2trim ≥ x − 2N²trim | holds | none |
| 4.15(c) still bound | substitution into 4.14 | B + 7 + N² ≤ N + 7 + N² + nx − n·fold ≤ nx − 2nN²trim ≤ ℓ(e) by 4.13(d); 4.13(e) then gives wt·H ≤ #L·ε^101 | holds | none |
| 4.16(a) counts | ℚ(i), #L = 3; one slot at the shard one | rods = 6; attendance = 2N·ω(c), E = 2nN·rods·ω(c) = attendance·par | holds | Checks |
| 4.16(c) | sum over seats | ent ≤ Σ_v mass·par·x = attendance·par·x = E·x | holds | none |
| 4.16(d) | per seat | rods·ε^101 ≤ rods·ε^100 ≤ mass·rods = mass·par/n | holds | none |
| 4.17(a) replay | ℤ/4 | 0, 1, 2, 3 ↦ 0, 1, 2, −1 | valMinAbs | Check |
| 4.17(b) Within | Within(0, s), Within(0, t) | coordinates ≤ 2 ≤ e; 2 > 1 | max + 1 needed | Check |
| 4.17(b) timbre cap | integer boxes | log #values ≤ rods·(x + 2) (InterpolationAtRetainedPlaces §2.7(b)); per seat ≤ mass·par·(x + 2)/n | (x + 2)/n | none |
| 4.17(c) drive | (1/2)·(2) over ℚ | exact action: identity; action through integral entries: 0 | drive must be the action on wires of InterpolationAtRetainedPlaces §1.4 | definition made explicit; Check |
| 4.18(c) silent pads | span = 0 | Within(−n·fold) forces 0 | holds | Check |
| 4.18(d) shortfall, cap, peak | pad = 1, x_0 = 0 | rate ≤ 3/n; e_p = e_d + H_p(entrance), e_d ≤ E/n | holds | Check |
| 4.19(b) | cube(0) | limit (2·Ej_14 + 1)/n, tiny | holds | Check |
| 4.28(b) floor | η = 1/4, ℓ = breadth = 4 | bill = 1.1875 ≤ 1.25; bill·(ℓ − 6) = −2.375 < 0 = ℓ − 4η·breadth | strict, with room | Check |
| 4.28(c) moves | slippage | ht_y″ − ht_y′ ≤ (e_y′ − e_y″)((B + w)/a − wt Σ r_v) + 100e^(−w)/a ≤ −d(e_y′ − e_y″) + 100e^(−w)/a | per lane; #J lanes add | none |
| 4.28 scale | rate (ℓ − 6)/a vs d ≤ 1/a | both ∝ 1/a | condition independent of t | Check |
| 5.20(a) spools | T a point | Sock = Pair(r), spools = the 2·pad components | isomorphism | Check |
| 5.20(b) Cue | table key | not plain, not Cue | as stated | Check |
| 5.21(c) sock volume | solo | 2·volume = rate(full) | holds | Check |
| 5.22(a) | normalisation | n·ent / Z(r) = ent/E(r) | holds | Check |
| 5.23(b) | U = ⊥; f = 0 | Tapped(⊥, f); Tapped(U, 0) fails for a nonzero spool | holds | Checks |
| 5.24(a) clamp | x ≤ 0, x ≥ bar | axis(0) = ⊥, axis(bar) | clamp avoids widths without Size | Check |
| 5.24(e) pair zone | y = μ_s | bound unit·res x | graph over V(x) | Check |
| 5.25(b) empty cart | f = 0, with and without ColdPage | under ColdPage br(c.s, 0) = br(c.s, 0 + 0) = 2·br(c.s, 0), so br(c.s, 0) = 0 and maskCols = Π V(c.x) × ker ev(c.s, c.y); without it br(c.s, 0) is free data | clause 4 meaningful; ColdPage needed | Check |
| 5.25(d) | quota | Ej_14 input sections of width c.x | bound counts them | Check |
| 5.26 | Fair vs Colored | 3 page fields from Colored, 20 from Launch | no double ask | Check |
| Convention: stamp witness | band (1, 2), t = 1 | ℓ = μ = log 2 ≈ 0.693147 | — | Conventions |
| Convention: tube witness | η = 1/4 | e^(−t)μ_tube(−t) = 1/17 ≈ 0.058824 | — | Conventions |

## Filed text

| Filed § | Here | Status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, How to read the build, Conventions, Scope and ownership | reworded; ids translated to the suppliers' L.n ids; "PL §15(b)" is Mathlib (triage C6(a)) |
| §1 | 1.1 | reworded; the route's "regular representation addition in RSS I §4" is Mathlib `Algebra.leftMulMatrix` with RestrictionSpacesOfStations §1.21 (triage C6(c)); the Mathlib form added as a bullet |
| §2 | 1.2 | same (the gauge clause written as a statement, statuses as filed) |
| §3 | 2.3 | reworded: the query slide(s, t) is shift(s, t), the rank criterion Echo is RankEcho (triage C7); 2.3(f) added |
| §4 | 2.4 | same |
| §5 | 2.5 | reworded: the reader's table written p_w |
| §6 | 2.6 | reworded: solo_j written part_j |
| §7 | 2.7 | same |
| §8 | 2.8 | same (its Echo is SimultaneousArithmeticRealization's; the conclusion is RankEcho) |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded: box(v) is stall(v), roof is top(v, r) |
| §11 | 3.11 | reworded: pin, pins written peg, pegs; Signed as a numbered list; status "definitions", with the scope-law clause (a) marked T1 |
| §12 | 3.12 | reworded: pamphlet is the program, sound(z) the soundstage (triage C6(e)); primed clauses added (G1); the "where each hypothesis is proved" paragraph kept as prose; status as filed |
| §13 | 4.13 | same |
| §14 | 4.14 | same statement and status (T2); route steps (1) and (3) cite 4.28, step (4) cites Harvest (PressureLawsAndTaggedPackets §2.6 with PressureLawsAndTaggedPacketsPartIV §3.6(b)); the hypothesis "the qualitative prime number theorem" kept, its proof being Mathlib's; 4.14′ added |
| §15 | 4.15 | same; the filed status "T1 given §14" recorded as (a)–(b) T1, (c) T1 given 4.14; (c′) added |
| §16 | 4.16 | reworded: audience written attendance; (b) cites InterpolationAtRetainedPlaces §2.6(a); (d′) added |
| §17 | 4.17 | reworded: channel(a) of paths written lead(a), Range written Within, play(A) on songs written drive(A), with the action on wires of InterpolationAtRetainedPlaces §1.4 named; (c′) added |
| §18 | 4.18 | same; play(A_j) of flicker written drive(A_j); (c′), (d′) added |
| §19 | 4.19 | same; 4.19′ added |
| §20 | 5.20 | reworded: the solo panel written the single panel |
| §21 | 5.21 | same |
| §22 | 5.22 | reworded: Plain written Bare |
| §23 | 5.23 | same |
| §24 | 5.24 | same; 5.24′ added |
| §25 | 5.25 | reworded: wheel written carousel; Colored as a numbered list; 5.25′ added |
| §26 | 5.26 | reworded: the record Hall written Ledger; (b′), (c′) added |
| §27 | What the manuscripts state (after Layer 5) | moved: a comparison section, not a k.n id; its nine items reworded |

Every filed citation of another roadmap is carried by name, translated to the id the cited roadmap's design gives its section (the family rule "§n = §k.n"); none was re-pointed to another roadmap. The filed end goal (zeros on the central line, rank equal to the order of vanishing, finite Tate–Shafarevich groups, through the family's performance) opens the Summary.

## Beyond the filed text

- 2.3(f), the graph criterion in every length category (triage G2).
- 4.28, offers on tubes and moves as statements (triage C5, third option, in a section of its own).
- The primed clauses 3.12(a′)–(c′), 4.14′, 4.15(c′), 4.16(d′), 4.17(c′), 4.18(c′)–(d′), 4.19′, 5.24′, 5.25′, 5.26(b′)–(c′) (triage G1).
- The Mathlib form of the integer table on integral matrices (1.1(a), third bullet).
- The Checks, the Examples paragraphs and the convention witnesses (stamp, tube).
- The disambiguation of names in Conventions (triage C7) and the Ready bullet.

## Doubts about the filed text

- None on the mathematics. The filed status "every theorem has a declaration with a closed term" is carried; I read the files of §§13–15 and the located DeskTheory files, which bear out §14's route, and did not build the library (nobody did, per the filing).
- Plain slips corrected: the filed "PL §15(b), proved there" for the prime number theorem (PressureLawsAndTaggedPackets leaves it to Mathlib; triage C6(a)); the filed "HLC III §§9–17 (… zones …)" places zones at HyperfiniteLengthCategoriesPartIII §2.6 (triage C6(b)); the filed "the bounded reader e(x, f) (GLR I §10)" is GlobalAndLocalRegisters §3.10(ii), the reader itself being §3.9(b).

## Sources

- No new source. The manifest keeps OAI26TSF, OAI26BSD and OAI26lib with their certified entries; `cited_for` now lists README ids, and OAI26lib's locator adds DT/Palette.lean (read in the cache) and drops the files the README no longer names (Analytic/Zeta/PNT, Perform, Production). No `needs-references.toml` was written: nothing is missing.
- The manuscripts' locators were re-read: Theorem 15.1 and Definition 15.2 under the running head of p. 399, 15.1.1 on p. 398, 15.1.4 and Definition 15.8 on p. 401, Theorem 8.19 on p. 175 (OAI26TSF lines 19872, 19906, 19918, 20017, 20024, 8643).
- The roadmap is written from the collection's manuscripts and formal library, which are the only entries of References. New with them, as far as this roadmap is concerned, are all the collection's objects and statements restated here (tables of a kit in this form, racks, the hall, showpieces, Delivered, the premiere, the strict entropy bound with its tube steps, the still bound, quiet songs, released albums, sharp masks, panels, cables and the contracts). The classical facts used are cited to Mathlib declarations (the matrix of a linear map, the regular representation, block matrices, convex hulls, least absolute residues, the count of embeddings, the qualitative prime number theorem) or to the suppliers.

## Untrusted text

No instruction was found in the filed text, the supplier READMEs, the board files or the library files read.
