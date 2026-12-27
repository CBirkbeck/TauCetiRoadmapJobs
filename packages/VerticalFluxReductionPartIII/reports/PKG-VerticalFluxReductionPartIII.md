# PKG-VerticalFluxReductionPartIII

The README is the accepted design written out: four layers, eighteen sections (1.1–4.18), every Check, worked example, locator and comparison of the design kept, with no section, clause label or Check removed or renumbered. The review's three small corrections and two format notes are applied (below). The one planned statement for a supplier is written as a unit for RegretMinimizationAndEquilibria (its §1.6) with two Lean declarations. `Suggested.lean` states nothing, because no headline theorem is statable at the pins; its docstring says what each lacks. `design/plan.json` is unchanged: its one `gaps` entry is realised by the unit, so it stays.

## Headline theorems

| Headline | README | Lean name | At the pins |
| --- | --- | --- | --- |
| The vertical flux reduction: the strictification theorem and the extraction theorem imply the flux theorem, (P) ∧ (A) | 4.18 | none | not statable: plates and strictifications (VerticalFluxReduction), the extraction theorem with vertical arrows, recipients, outputs and templates (ExtractionOfGaussianFlags), requests, regimes, setups, answers and the flux theorem (VerticalFluxReductionPartII), inputs and mills (GlobalAndLocalRegisters), pools, paints and Prediction (InterpolationAtRetainedPlaces), and the internal universe, residue fields, length categories and sectors (HyperfiniteLengthCategories I, II, III, VI) |
| Deliveries for every test page under the two hypotheses and a setup | 4.13(b) | none | not statable: jobs, test pages, page bands and the band theorem; templates, outputs, equipment; length categories and sectors |
| The compiled action: compile is additive, multiplicative and unital, injective on small kernels; the compiled housing action is active on the stone, which has no port | 3.11, 3.12 | none | not statable: length categories with maps and rooms; berths and moves; environments, stocks, signed cell tables, readiness (SimultaneousArithmeticRealization); actions of a stock; activity, the veto; ports |
| The modular length of tight strata | 1.2(d) | none | not statable: residue fields at a scale, sectors, scores, potentials and page bands |
| The mixing: deliveries for every test page give an answer | 4.17 | none | not statable: slips over sectors of powers, browsable types and choice, answers |

Grep at the pins (`content/.lake/packages`): no plate, length category or strictification of this kind in Mathlib or Tau Ceti. Tau Ceti's `TauCeti/Algebra/Homology/AInfinity/Algebra/Strictification/*` is the strictification of A∞-algebras, a homonym. Mathlib's `Hyperreal` is not the collection's universe. The statement the mixing transfers (RegretMinimizationAndEquilibria §1.6) is statable. It belongs to that roadmap and is declared in the unit's Lean file, not here.

## What the README could not support

Nothing of the design. Every section keeps its statement, route, Checks, status and locator.

## Notions moved down from later roadmaps

None. Every supplier is on main, earlier in the merge order, or (SimultaneousArithmeticRealization) a board text that no merge-order line constrains (below).

## Duplication removals

None. Sweep by object:
- `roadmaps grep -i --readme-only 'tight code|compiled graph|approachability property|fair slip|vertical flux reduction|pure response|nonpositive orthant|one-cell room|plate of a (page )?band'` over main and 547 open heads. Hits: ExtractionOfGaussianFlagsPartVI's Summary and its consumer note naming this roadmap; RegretMinimizationAndEquilibria (main) lines 272 and 283, i.e. the Check of its §1.5 on regret matching and its Examples (mixed strategies, a comparison).
- Board packages and designs: no other package mentions the nonpositive orthant, pure responses, approachability, tight codes, compiled graphs, the one-cell room or fair slips.
- Pins: Tau Ceti `TauCeti/GameTheory/Regret/{Basic,Matching}.lean` bounds the regret of regret matching, a mixed strategy over a finite set. That is not the pure-response statement. No approachability or Blackwell declaration exists outside the renewal theorem (`TauCeti/Probability/Renewal/...`, a homonym).
- Overlap: VerticalFluxReductionPartII §4.13(e) has a "tray" (the tray mold of a test page). It is a different object from the tray roof/sill of 2.4. Both are the library's names, so the homonym is now recorded in the Conventions table and in Scope and ownership.

## Review notes applied

- **C01 (applied).** The heading of 3.11 now reads "the compiled operator is additive, multiplicative and unital". 3.11(d) adds that compile is a homomorphism of semirings from the mobile endomorphisms of V to the endomorphisms of the stone. The mobile endomorphisms are closed under 0, id, sums and composites (VerticalFluxReductionPartII §3.9(c), now readable, lists no negation). The Summary already said this. Plan target title: unchanged (plan.json is not edited).
- **C02 (applied).** The Classification of 1.2 now says that, for I small at EjS_5, (slack, s^I, n^I) is a slack band at EjS_5 in the sense of ExtractionOfGaussianFlags §2.3(a), by 1.1(a), (c), (d). Its meet-and-join clause for tight sectors is ExtractionOfGaussianFlags §2.3(d). The exchange clause is this roadmap's. It also names ExtractionOfGaussianFlagsPartII §2.3(d) as the neighbour of 2.5(d). I checked both at their heads: §2.3(a) defines a band by legality, val min(slack, 0) tiny, submodularity and tiny slack at south and north; §2.3(d) says tight sectors form a sublattice; Part II §2.3(d) covers joins of legal families of tight sectors.
- **C03 (applied in the README).** Added: 1.1 and HyperfiniteLengthCategoriesPartII 5.14 on the *Needs:* line and in the Dependencies of 4.13; VerticalFluxReductionPartII 1.2 for 4.16; HyperfiniteLengthCategoriesPartII 5.14 for 1.3. The plan's prerequisites were not changed: the brief leaves plan.json as accepted except for a gap removal.
- **N01 (applied).** VerticalFluxReductionPartII now has an accepted design whose headings carry exactly the forecast ids (1.1, 1.2, 1.3, 2.8, 3.9–3.11, 4.12, 4.16, 5.18, 5.19). It is cited like every other supplier. The two phrases about its filed numbering are gone.
- **N02 (applied).** The route of 4.17(c) reads "by (b), the criterion of 4.14(a) and the definition of warn (4.14(b))".
- **Questions for the author.** (1) Is −f a move? VerticalFluxReductionPartII §3.9(c) gives identities, 0, composites and sums of moves and no negation. So the README says semiring, as C01 offered. (2) The forecast ids of VerticalFluxReductionPartII and SimultaneousArithmeticRealization were resolved again: both match their headings (VerticalFluxReductionPartII's accepted design; all three SimultaneousArithmeticRealization design submissions, 82ffd1f, d96a925, 0a2018a, have 1.1 and 1.2 with 1.2(a) signed cell tables and scalars, 1.2(e) activation problems, and Ready in §1.2).

## Corrections beyond the review

- **Vocabulary of VerticalFluxReductionPartII.** That design renames the library's words, and this README now follows it:
  - menu → test page;
  - band → page band;
  - seat → berth;
  - B, D of a menu → the safety score sf and the price score pr (the design's mprice = pr);
  - guards → keepers, with leak_i = spill(keep_i, ·);
  - "synchronised" → "synchronized".

  Each formula was recomputed against VerticalFluxReductionPartII's definitions:
  - left_t = sf + (1 − t)·dim and right_t = sf + pr − (1 + t)·dim give right − left = pr − 2·dim, as 1.3(a) uses;
  - in 1.1(b), sf ≤ 0 gives left(n.lo) ≤ dim V and left(s.lo) ≥ sf(s.lo);
  - for a constant page d_i = j, the 4.15(b) identity: denom = tier_19·target_j and pr = price_j/target_j, so both sides equal tier_19·(price_j(σ.hi) − price_j(σ.lo) − 6·target_j·width).
- **"Stock".** The job's object V is no longer called a stock, because SimultaneousArithmeticRealization's stocks S are other objects. A row in the table records this, and the Layer 3 title is "Compiling endomorphisms of V". The ids are unchanged.
- **Self-contained *Needs:* lines.** The design's *Needs:* lines pointed at the layer's Dependencies paragraph for the board-only suppliers. Each line now lists its needs item by item, as the Dependencies paragraph has them. Three small additions follow the routes: 1.1 to 2.6 (its route cites 1.1 for ⊥ and ⊤), and 2.4 to 2.8 (its route cites 2.4(b)).
- **Citation form.** VerticalFluxReduction, VerticalFluxReductionPartII, HyperfiniteLengthCategories I, II, III, VI and SimultaneousArithmeticRealization have no content pull request. They are written in the bare form `Name id` on the *Needs:* lines and in the Dependencies paragraphs, the name before every id. A Conventions sentence states the form. This is the board's settled form (InterpolationAtRetainedPlacesPartIII's package). Prose keeps the sign.
- **Arrow convention witness.** The convention that matrices have rows indexing the target gains a computed witness: the matrix with entry 1 at row 0, column 1 sends (x₀, x₁) to (x₁, 0), and the transposed reading would give (0, x₀). This is the Check of VerticalFluxReductionPartII §3.9.
- **The addition on *Needs:* lines.** 4.16's *Needs:* line and Dependencies name "RegretMinimizationAndEquilibria Layer 1 (its section on approaching the nonpositive orthant with pure responses)". The section check applies no unit, so `§1.6` there would give UNRESOLVED (precedent: ArithmeticTensorProductFormula Parts IV and VI). The route, Scope and ownership, and the supplier contracts cite `RegretMinimizationAndEquilibria §1.6`, the id the unit carries.

## Supplier addition

`additions.json`: one record, `pure-response-orthant-approachability` → RegretMinimizationAndEquilibria, layer "Layer 1: online learning over the simplex", id 1.6, title "Approaching the nonpositive orthant with pure responses". Units: `additions/pure-response-orthant-approachability.md` and `.lean`.

- **Not stated elsewhere.** See the sweep above. RegretMinimizationAndEquilibria §1.5 is the mixed, expected-payoff form over a finite action set. Neither form is a special case of the other.
- **Id.**
  - Layer 1 on main ends at `### 1.5 Blackwell approachability`, and the README never mentions `1.6`.
  - The two open revisions of the supplier, #8020 and #8033 (the ports of ArithmeticTensorProductFormula Parts VI and IV), leave Layer 1 at 1.1–1.5 and add §2.3 to Layer 2.
  - No board package adds to Layer 1.
  - So 1.6 is the next free id, and no other adder takes it.
- **Form.** A `###` heading like 1.5, in the supplier's style: backticked Lean names, a "Prove:" list, the route, "(Proved here.)", **Checks**, *Needs:* last. It has no source line: the route is derived in the unit, and it cites only Mathlib `Nat.floor`, `Finset.sum` and Tau Ceti `TauCeti.max_add_sq_sub_bounds`, the last read at the pin (`TauCeti/Algebra/Order/Ring/PosPart/Sq.lean:30`, both bounds as used). It has no record line and no gap wording.
- **Generality.** The unit keeps the filed generality: any set C, any finite nonempty X, any R. It keeps the filed hypothesis M ≥ 1 and records in a Check that the implication also holds at M = 0, where it forces R = 0.
- **Lean.** Two theorems with fully qualified names, `TauCetiRoadmap.RegretMinimizationAndEquilibria.pureResponse_approach` and `...pureResponse_of_histogram`, to be appended at the end of that roadmap's `Suggested.lean`. They use no other command and no import (the supplier imports Mathlib).
  - Appended to the file on main and elaborated with `lake env lean`: exit 0, **31** `declaration uses 'sorry'` warnings against the supplier's own 29, and no other message.
  - `#check @` of both declarations shows the unit's hypotheses exactly: `[Fintype X] [Nonempty X]`, `|u c x| ≤ R`, the weight hypothesis, `K : ℕ`, and the conclusion `∑ x, max (∑ k, u (c k) x) 0 ^ 2 ≤ ↑K * ↑(Fintype.card X) * R ^ 2`; for the second, `1 ≤ M`, the histogram hypothesis with `-(↑(Fintype.card X) * R)`, and the weight conclusion.
  - The added Check about the slack (written after this run) changes no Lean.

## Suggested.lean

`module`, then `import Mathlib.Order.ModularLattice`, then one module docstring that names the five headlines as not statable, with what each lacks. It has no declaration, no `set_option` and no sorry'd data.

Elaboration (`lake env lean <abs path>` from the content checkout): exit 0, **0** `sorry` warnings (there is no declaration), and no other message. The mechanical `#check @name` step has nothing to check in this file. For the unit's two declarations it was done as above, and nothing changed.

## Adversarial pass

Rows for the statements written or changed in this package. The design's unchanged statements were recomputed by its review, whose table stands.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| RME §1.6(i), the step | (a, y) = (−3, 2), (1, −3), (2, 1) | max(−1,0)² = 0 ≤ 0 + 0 + 4; max(−2,0)² = 0 ≤ 1 − 6 + 9 = 4; 9 ≤ 4 + 4 + 1 = 9 (equality) | holds | none |
| RME §1.6(i) | K = 0; n = 1, R = 1, u = ±1; X = Fin 2, C = {(1,−1), (−1,1)}, R = 1; C = {c}, u = 1, K = 2 | 0 ≤ 0; ((−K)⁺)² = 0 ≤ K; K = 1: S = (1,−1), Σ(S⁺)² = 1 ≤ 2, K = 2: w = (1,0), response (−1,1), S = (0,0), 0 ≤ 4; K²n = 4n > 2n with hypothesis false (w = 1 gives n > 0) | holds; hypothesis needed | Checks kept |
| RME §1.6(ii) | w = 0; X = Fin 2, M = 3, w = (1,1), u = (1,−1); M = 0 | any c; μ = 3/2, floors (1,1), deficit 1 < 2, h = (2,1), μΣwu = 0 ≤ Σhu + nR = 1 + 2; hypothesis 0 ≤ −nR forces R = 0 | holds | Checks |
| RME §1.6(ii) without the slack | X = Fin 2, M = 1, R = 1, payoffs (0,1), (1,0) | h = (1,0): 0; h = (0,1): 0; w = (1,1): both 1 > 0 | the slack is needed | added as a Check |
| 1.2 Classification (C02) | I = ∅; I = pt; the four band clauses | ∅: one sector, slack 0; slack(n^I) = 0, slack(s^I) ≤ res\|I\|ₕ·(8/tier_6 + ε/step) tiny, min(slack, 0) tiny since 0 ≤ₐ slack | slack band at EjS_5 | text replaced |
| 3.11(d) semiring sentence (C01) | f = 0, id, 2·id | compile(0) = 0 (trace(0) = ⊥); compile(id) = id; compile(2·id) = id + id; no negation in VerticalFluxReductionPartII §3.9(c) | holds | heading and sentence |
| Arrow witness (Conventions) | I = J = {0,1}, entry 1 at (0,1) | (x₀, x₁) ↦ (x₁, 0); transposed (0, x₀) | agrees with VerticalFluxReductionPartII §3.9, Checks | added |
| 1.1(b) route with sf | t = 0, n.lo = V | left(V) = sf(⊤) + dim V = dim V (sf(⊤) = 0), the bound attained; t = 1: left(n.lo) = sf(n.lo) ≤ 0 ≤ dim V | holds | wording |
| 1.3 excess with pr | the formulas of VerticalFluxReductionPartII §4.12(a) | right_t − left_t = pr + (−1 − t)dim − (1 − t)dim = pr − 2dim | holds | wording |
| 4.15(b) with pr | constant page d_i = j | both sides tier_19·(Δprice_j − 6·target_j·width) | holds | wording |
| 4.17(b) with keepers | n = 0 witness of VerticalFluxReductionPartII §3.11 | security ≤ tier_16 ⇒ charge ≤ Ej_16·Ej_19/Ej_21 ≤ Ej_19²/Ej_21 < Ej_17^(−n) for all standard n; leak ≤ Ej_16·Ej_19/(2·Ej_14·Ej_20) ≤ Ej_19²/Ej_20 | holds | wording |
| Suggested.lean docstring | each "lacks" claim | grep of the pins for plates, length categories, strictifications: none of this kind | holds | none |

## Ownership against open work

- Overlaps: `scratch/overlaps.md` lists no pull request that changes this roadmap and no dropped id. Its closest roadmaps (ExtractionOfGaussianFlags I, II, III, VI and ObstructionToMixingPartIII) share only the slack bands of vertical arrows, compared in 1.2.
- The board packages index lists no package under review.
- `Suggested.lean` declares nothing, so no declaration name can collide with another roadmap's.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–4.18 | VerticalFluxReductionPartII (1.1, 1.2, 1.3, 2.8, 3.9, 3.10, 3.11, 4.12, 4.16, 5.18, 5.19) | board design, accepted | yes: regime 1.1(a), good and synchronized 1.1(d), validity and setups 1.2, answers and the flux theorem 1.3, Prediction 2.8, jobs, berths, moves 3.9, scores and packings 3.10, prices, security, test pages, rated 3.11, potentials, peaks, criterion 4.12(a), (b), (e), tinyHorizon and choice 4.16, page bands 5.18(a), band theorem 5.19(e) | read at the design's text |
| 1.2 (Classification) | ExtractionOfGaussianFlags §2.3(a), (d); ExtractionOfGaussianFlagsPartII §2.3(d) | #9330, #9329 heads | yes | comparison |
| 3.12 | SimultaneousArithmeticRealization 1.1, 1.2 | three design submissions | yes: environments and stocks; signed cell tables, scalars 1.2(a); activation 1.2(e) and Ready | not in ORDER.txt |
| 4.16 | RegretMinimizationAndEquilibria §1.6 | the unit of this package | yes | applied in the clone |
| all | every other supplier id (ExtractionOfGaussianFlags §§1.1, 2.3, 2.5, 2.6, 2.8, 2.9; ExtractionOfGaussianFlagsPartVI §5.17; RestrictionSpacesOfStations §3.13; GlobalAndLocalRegisters §§2.5, 4.11, 5.13; ObstructionToMixingPartII §§1.1, 1.2; ObstructionToMixingPartIII §§6.20, 6.21; SamplingFromExpandingNets §§1.1, 1.6; InterpolationAtRetainedPlaces §6.21; ActivationOfProjectedProductsPartII §4.14; DimensionModulesAndDefinableSubspacesPartII §12.1; VerticalFluxReduction §§1.1, 1.2, 2.5, 3.7, 4.10, 5.13; HyperfiniteLengthCategories §§2.5, 3.8, 4.9–4.12; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14; HyperfiniteLengthCategoriesPartIII §§1.1, 2.7, 3.9, 3.12–3.14, 4.15, 4.17; HyperfiniteLengthCategoriesPartVI §4.14) | heading present at the current head or board design | content as checked by the design review; unchanged | |

## Dependency check

```
depcheck: 163 roadmaps, 951 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. SimultaneousArithmeticRealization has no line in ORDER.txt (three competing design submissions), so no edge is made to it. This is the same position as in InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII, which cite it the same way.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixingPartII (#9331 at d6a9503); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against 9864767cb864 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Clone test (a `--shared` clone of content 9864767cb with these texts committed: the six board designs, SimultaneousArithmeticRealization's submission 82ffd1f, the seven open heads, RegretMinimizationAndEquilibria with the unit inserted after §1.5, and this folder):
- `check_sections.py --roadmap VerticalFluxReductionPartIII`: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- Stated edges (`gen_goals.Closure`): 185 for the bare text and 185 for the same text with the 218 bare citations signed, and the two sorted lists are identical. 46 edges are internal, and no bare id is read as this roadmap's own. The 6 edges to RegretMinimizationAndEquilibria are its Layer 1, 1.1–1.6.
- Negative control: `HyperfiniteLengthCategoriesPartIII 3.97` planted on 2.4's *Needs:* line gives exactly `UNRESOLVED: …README.md:191: HyperfiniteLengthCategoriesPartIII §3.97: not in the README`.

Other checks:
- `signs`: 0 problem(s).
- `sources check`: 0 problem(s).
- Full gate on a clean clone with this folder and the unit applied (`gate --base 9864767cb`): every counter 0, `OK`, including section-needs, gaps, outside-folder, imports, residue and private-paths.
- `roadmaps resolve`: the board-only suppliers are expected. "RegretMinimizationAndEquilibria §1.6: has no 1.6 (checked main, #8020, #8033)" is the unit. No Lean name is found nowhere.

## Sources

The manifest is unchanged except for the OAI26lib locator, which now says that Game.lean proves the histogram case of RegretMinimizationAndEquilibria §1.6, where it used to say "planned section". No source was added: the unit cites none. The design's note on Blackwell (1956) stands. RegretMinimizationAndEquilibria cites it itself, and no request was filed. References still has only the collection's texts, and the statements new with them are 1.1–4.18, as the design's report says.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Scope | Summary; How to read the build; layer introductions | reworded |
| Statuses | Conventions, "Statuses and the collection's proofs" | same |
| Owned elsewhere | Conventions ("How the suppliers are cited", "Standing data", "One word, one object"); Scope and ownership; Exact supplier contracts | reworded: each short id at its supplier's heading id; VerticalFluxReductionPartII's words (berth, test page, page band, sf, pr, keepers) |
| Sizes, (Z1)–(Z4) | Conventions, "Sizes" | reworded |
| Standing data | Conventions, "Standing data" | reworded (menu → test page, band → page band, stock V → the object V of p) |
| §1 | 1.1 | reworded (B → sf) |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (D(·) of the menu → pr) |
| §4 | 2.4 | reworded (valid cut → tight code; e → iso) |
| §5 | 2.5 | reworded (f → α) |
| §6 | 2.6 | reworded (slot(A) → tray^A) |
| §7 | 2.7 | reworded (port w → strictification (K, pass)) |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded (cell → pt; Deliver_w → Deliver_K) |
| §10 | 3.10 | reworded (scope → ζ; u → y) |
| §11 | 3.11 | reworded (fork, plot, graph, left, right → pair, Γ, fst, snd) |
| §12 | 3.12 | reworded (r → χ, L′ → L_χ, clock(h) → clock_(EjS_5)) |
| §13 | 4.13 | reworded (t → θ; menu → test page; window ends w₀ ≤ w₁) |
| §14 | 4.14 | reworded (b → β, K → J′) |
| §15 | 4.15 | reworded (menu → test page, D → pr) |
| §16 | 4.16 | reworded (deck → listing, file → histogram) |
| §17 | 4.17 | reworded (guards → keepers) |
| §18 | 4.18 | reworded (ht(read d) → ht(yield(d, m)); stock → object of a) |
| The addition to RME §1.5 (in §16) | RegretMinimizationAndEquilibria §1.6 (unit and Lean); 4.16; Exact supplier contracts | moved: a new section after §1.5 at the end of that roadmap's Layer 1, statement as filed (M ≥ 1) |
| Why it matters for the library | Summary, first two sentences (end goals and the chain through RestrictionToSynchronizedIntervals II and VIII) | reworded |
| Known sources | References; sources.toml | reworded: printed numbers and pages, not lines of build/main.tex |

No filed citation was refused by the dependency check or the section check. No row is `corrected` (no repair report exists), and none is `NOT CARRIED`.

## Beyond the filed text

- The classification lines of 1.2 (ExtractionOfGaussianFlags §2.3(a), (d), ExtractionOfGaussianFlagsPartII §2.3(d), Tau Ceti's uncrossing) and the comparison of 2.4.
- Every Check, the witnesses of the Conventions (the arrow witness added here), and the notation and scales tables.
- The homonym rows for the tray (VerticalFluxReductionPartII §4.13(e)) and for "stock".
- The semiring sentence of 3.11(d).
- The unit's Checks, including the two added here: rounding and the need for the slack −n·R.

## Doubts about the filed text

- None on the mathematics.
- Plain rewordings kept from the design: step ≥ Ej_6^(−3) for the filed Ej_6^(−k−2), and ht(yield(d, m)) for ht(read d).
- SimultaneousArithmeticRealization still has no accepted design and no merge-order line. It is cited as filed, at the ids that all three submissions share.

## Untrusted text

The filed text, the designs, the supplier READMEs at their heads and the SimultaneousArithmeticRealization submissions contain no instruction addressed to the worker. Nothing was quoted as suspicious.
