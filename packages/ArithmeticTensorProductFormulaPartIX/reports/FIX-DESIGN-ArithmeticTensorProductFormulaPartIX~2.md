# FIX-DESIGN-ArithmeticTensorProductFormulaPartIX~2

Repair of the review REV-DESIGN-ArithmeticTensorProductFormulaPartIX of the design at f36aa42 (board pull request #42516). Its tables call the three findings R01–R03; they are F01–F03 below. Files changed: `packages/ArithmeticTensorProductFormulaPartIX/design/README.md` and `design/plan.json`; `sources.toml` is unchanged (no source added or dropped). A design has no `Suggested.lean`, so nothing was elaborated and no `#check` pass applies.

## F01 (P2) — applied

1.3(ii) now assumes |Γ| ≤ E/H·s^360 and an injection pin of the exterior pairs into R × slices with |R| ≤ E/H·s^360, defines the exterior bit as ArithmeticTensorProductFormulaPartIV §6.3 does, and counts rows with both bounds. 1.4 step 5 says the dispatch map meets them. New negative-control Check "Why the guesses are bounded"; plan 1.3/1.4 synced.

## F02 (P2) — applied

Conventions, "Formal statements": the Lean file states the first statement of 3.1 for every dim E ≥ 1, restating the carriers of ArithmeticTensorProductFormulaPartIII §§1.1–1.3 as that roadmap restates Part I's; (AP) and (BAP) are its cases. Only the flats 2.2, 2.3 stay not statable, with a checkable reason.

## F03 (P2) — applied

Every citation of Parts IV–VIII now carries § or §§ (Needs lines, Dependencies, routes, Checks, Conventions, contract bullets, plan prerequisites); so do the bare PlanarPricesInPositiveCharacteristic 2.4/4.3 and ArithmeticTensorProductFormulaPartIII 1.1–1.3/5.2(a). 1.1 also needs ArithmeticTensorProductFormulaPartIV §6.1 (its route now counts the bits of a display). This roadmap is ordered after Parts IV–VIII.

## C01 (small correction) — applied

1.3: a lane rule system now has a subset V₀ of start variables that carry no rule; obedience is asked for v ∈ V ∖ V₀ only. (i) reads "a lane rule system whose start variables are the start signals and which has n further variables". Plan 1.3 synced.

## C02 (small correction) — applied

1.1 fixes the library's placement by lanes: a bijection stripe of ticks with batches {0, …, T/H − 1} × lanes, control bits on lane 0, the setting and addresses of tick t on the lane of stripe(t) at the rows of its batch. The route adds why the rows suffice. Plan 1.1 synced.

## C03 (small correction) — applied

1.2 states |Strips| = (P/q/T)·(n_ex·q/H), one bit each, so |Strips|·H = E − E/r^1000; the route of (i) reads n = E − E/r^1000 − |Chip|·H with |Chip|·H + E/r^1000 ≤ E/r^900. Plan 1.2 synced.

## C04 (small correction) — applied differently

The id stays §8.8 everywhere outside Needs lines, and the contract bullet and the plan gap now say it comes after §§8.6–8.7, which ArithmeticTensorProductFormula adds. The 5.3 Needs line names the section by its title instead of "soft maxima; the section …": a §8.8 there is UNRESOLVED (probe below).

## C05 (small correction) — applied

Conventions: "The family is planned in ten parts". Summary: "the family's planned Parts IV–VIII the rest of the induction". Scope: the class proofs are "planned in" Parts V, VII, VIII; "Not here" says this roadmap does not treat the Part X subjects, which the family plans there; the consumer bullet calls Part X "the family's last planned part".

## N01 (format note) — applied differently

Removed: "The filer searched … and reports" (8.4, now a statement about the chapter, rechecked), "Section the package adds", "because that roadmap is not (yet) on main" (Conventions, Scope), "A search of the tree finds no other section" (1.5) and "The tree states … no flat of dimension 3 or more" (2.2), "is to state". Status read-extents kept (filed statuses).

## N02 (format note) — applied

"Clause labels" now says only that the other parts cite this one by the labels listed there, Layer k holding what they cite as its §k.

## N03 (format note) — applied

8.4 now says Definition 3.22 "fixes, for all configurations at once, the data that its Theorem 3.5 provides and the ultrafilters of its later limits".

## Evidence

### F01

- The finding holds. OAI26lib HeckeWeil/Flats/Diag/Compile.lean, `compile` (OAI26lib line 91 of that file's extraction) takes `r : Nat.card R ≤ budget c`, `g : Nat.card G ≤ budget c` and `e : c.Outer ↪ R × c.Slice` with `budget c = c.E / c.H * c.s ^ 360` (line 88). The exterior bit is `pick` of Net.lean (line 76): `Function.extend p x (fun _ _ => false) (v, (u l).1) (u l).2`, which is the "exterior bit" of a cell in ArithmeticTensorProductFormulaPartIV §6.3 at head 7e5d240 ("the bit υ(l)₂ of x(o) if pin(o) = (v, υ(l)₁), and 0 if no o has this image"); 1.3(ii) now uses those words.
- The counterexample, recomputed: §6.3 gives n ≤ n_net = E·s^400/H rows and a cabling bit per cell and direction (six directions), so at most 2^(6·E·s^400) cablings and |coeff_g| ≤ 2^(6·E·s^400). BooleanCircuitsAndBitArithmetic §1.5 makes constant signals free, so φ ≡ 1 needs no step, and its signed count is the number of a : G → Γ → {0, 1}, 2^(H·|Γ|).
- The row count of the route: the library's variables are `Pin SignType ⊕ Feed c R G ⊕ Fin (budget c)` with `Feed = R ⊕ Fin dH ⊕ Pin GraphIndex ⊕ G` (Compile.lean lines 29–30, 97), three rows each, and `3 * Nat.card V ≤ c.graphSize`; with |R|, |Γ| ≤ E/H·s^360 that is 3·(2 + 3·E/H·s^360 + dH + (bits of j)) ≤ E·s^400/H.
- The bounds are satisfiable: the injection needs |R|·(H/q) ≥ n_pg·n_ex ≈ 2k·E/q, that is |R| ≳ 2k·E/H ≤ E/H·s^360.
- 1.4: `test_graph` (Dispatch.lean line 161) calls `compile u (plaza c) (by oom) (by oom)` with the guess type `Guesses e = Row c ⊕ Hidden c ⊕ Fin e.k ⊕ Option (Fin f.a)` (line 23): a lane's column of the database, its scratch, the local guesses, and the selector with the public bits, which step 5 now names.
- Pattern sweep: no other statement of the README sums over guesses or compiles into a prepared network.

### F02

- The Lean file of ArithmeticTensorProductFormulaPartIII at the head of #7833 declares `IsExactPrice`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity`, `IsThermalFamily` and states `exists_isExactPrice_isThermalFamily_of_finrank_le_two` under `1 ≤ Module.finrank ℝ E` and `Module.finrank ℝ E ≤ 2`, with the conclusion `∃ H, IsExactPrice H ∧ ∀ k, k.DenseAtInfinity → ∀ t (ht : 0 < t), ∃ μ, IsThermalFamily H k t ht μ`. The first statement of 3.1 is that conclusion without the upper bound. No dual-test price occurs in it.
- The old reason "not in … any roadmap's Lean file" was also a sweeping claim. The new reason is checkable: the Lean file of ArithmeticTensorPricesPartII (#6991) lists the dual-test price on the plane (its README 8.4(d)) as not statable at the pins.

### F03

- Section check on the edited README: 40 lines `UNRESOLVED: … no roadmap has that name`, all for Parts IV–VIII (33 for Part IV, 3 for V, 2 for VI, 1 for VII, 1 for VIII), and no other finding. The review's test gave 39; the 40th is the new ArithmeticTensorProductFormulaPartIV §6.1 on the Needs line of 1.1. Parts IV–VIII are designs on the board, in no merge order and no roadmap pull request, so the content repository's reader cannot resolve them yet.
- Admission simulation, in a scratch clone of the content checkout at 018165f with the five designs added as `TauCetiRoadmap/<Part>/README.md` (one local commit) and a scratch ORDER with Parts IV–VIII appended: `sections: 0 finding(s)`, and the dependency check places this roadmap after ArithmeticTensorProductFormulaPartVIII with `80 roadmaps, 302 edges, 0 problem(s)` (297 edges without the parts at that time: the five new edges are the five parts). The clone was deleted.
- No Needs line or Dependencies paragraph of Parts IV–VIII cites this roadmap (grep at the heads below), so the new edges make no cycle.
- `depgraph.sign_problems` on the README: `[]`, for all lines and for the changed ones.

### C04

- ArithmeticTensorPrices on main (018165f) ends Layer 8 at §8.5; `roadmaps grep` finds §8.6 ("Archimedean local prices") and §8.7 ("Soft maxima at large width and countable families") only at the head of #7719 (ArithmeticTensorProductFormula), and no §8.8 anywhere. Neither added section states Hölder's inequality. ArithmeticTensorProductFormula is earlier in the merge order, so §8.8 is the id this addition takes after it; should the order change, the second to merge renumbers its addition and its citations.
- Probe: a copy of the README with `ArithmeticTensorPrices §8.8` on the Needs line of 5.3 gives `UNRESOLVED: …README.md:464: ArithmeticTensorPrices §8.8: not in the README` (41 findings against 40). So the Needs line keeps "ArithmeticTensorPrices Layer 8 (its section on Hölder's inequality for soft maxima, which this roadmap adds)", one form naming that one section; the route, the Dependencies of Layer 5, Scope and the contract cite §8.8.

### N01

- The status read-extents ("Close.lean read in full", "by statement") are part of the filed statuses (filed §1 Source: "Status: T2 (Close.lean read in full here; …)"), and the filed definition of T2 says the proofs beneath "were read only as far as the Status line says". They stay; the README's T2 convention said "the Locators line" and now says "the Status line", as filed.
- The chapter-3 sentence of 8.4 was rechecked before it was stated as a fact: in OAI26RHE pp. 112–308 (extraction lines 5612–15794) "backing" and "Walsh" do not occur, and "strip" occurs only for stripping scales (Definitions 3.17 and 3.52), boundary strips of a box and the open strip of a zeta function.

## Checks

Dependency check (the command of the brief) on the edited README:

```text
candidate: ArithmeticTensorProductFormulaPartIX is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 294 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The totals drifted with the shared board state during the round (80/297 at its start, as in the review); the unedited README gives the same 79/294 in the same run, so the edits add or remove no counted edge.

Section check (the command of the brief), exit 1:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at c84b58a); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormula (#7719 at d367250)
sections: 40 finding(s) against 018165f3a872 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 40 are `UNRESOLVED: … ArithmeticTensorProductFormulaPart{IV,V,VI,VII,VIII} §x.y: no roadmap has that name`; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and none for any other supplier. They are the state F03 asks the README to show: they clear when Parts IV–VIII are admitted (simulation above, 0 findings). No edit of this README clears them: the bare form only hides them from the reader.

Plan: `design.validate_plan` gives `[]`; `design_summary` gives "8 layers, 26 targets, 44 tests, 4 gaps (4 for suppliers)" (one test added). The `*Needs:*` ids of Parts IV–VIII agree section by section with the plan's `roadmap:` prerequisites.

## Questions for the author

- *GaussianModelsFromPlanarPrices.* The bullet is a remark on what 2.3 supplies, not a target. GaussianModelsFromPlanarPrices (board design) defines an E-flat over K for every real inner product space E as a tensor valuation whose pair distance is ‖p − q‖, and its 2.2(a) identifies E-flats with ln 2 times price systems on E with the distance of E; ArithmeticTensorProductFormulaPartIII's Conventions give the passage from dual-test prices to price systems through PlanarPricesInPositiveCharacteristic §1.2. The bullet was left as written.
- *The law class.* It is not exhaustive: the class of OAI26lib Transcendence/Schanuel/TensorPrice/Basic.lean (`Laws`, line 336 of the extraction) has seventeen fields (splice, compare, wirelaws, stretch, plane, compact, lift, profile, summation, wire, label, width_mono, d_width, width_star, cost, colocate, move). 2.1 now says "seventeen statements on dual-test prices, among them …", the filed wording; plan 2.1 synced.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 placement | ticks against batches × lanes; rows needed | T = (T/H)·H, T/H = 2^(S⁴ − 10S²); per tick P/J⁸ + (2k·P/q)(2dT + 1) bits, times T/H: E/(H·J⁸) + 2k(2dT + 1)·p²⁰·E/H² < E/(H·J⁵), as 2k(2dT + 1)·p²⁰ < J⁵ | holds | route sentence added |
| 1.1 loading | empty plan; one command | M = 0; M = w′(m) (Checks unchanged) | holds | none |
| 1.2 strip count | bits of one tip | (P/q/T)·(n_ex·q/H)·H = (P/T)(T² − T²/r^1000) = E − E/r^1000; remainder (P/q/T)(T²/r^1000)q = E/r^1000 | holds | C03 |
| 1.2(i) | n against E | n = E − E/r^1000 − card Chip·H ≤ E; E − n = card Chip·H + E/r^1000 ≤ E/r^900 (Plant.lean length_bound) | holds | route rewritten |
| 1.3(i) | n = 0; G = {0}; the self-rule b(v, l) = ¬b(v, l) | no rule: one obeying assignment, the start signals; G = {0} gives BooleanCircuitsAndBitArithmetic §3.1; the self-rule has 0 obeying assignments and arises from no derivation | holds | C01 |
| 1.3(ii) | φ ≡ 1 with card Γ > 6·E·s^400/H; Γ = ∅; R minimal | 2^(H·card Γ) > 2^(6·E·s^400) ≥ abs(coeff_g): false without the bound; Γ = ∅: one guess family, Σ_a Π_l φ = Π_l φ; card R ≥ 2k·E/H needed for pin, ≤ E/H·s^360 | true with the bounds | F01, Check added |
| 1.3(ii) row count | variables of the library | 3·(2 + card R + dH + width(j) + card Γ + E/H·s^360) ≤ 3·(4·E/H·s^360) ≤ E·s^400/H | holds | route |
| 1.4 step 5 | guess set of the dispatch map | Row ⊕ Hidden ⊕ Fin k ⊕ Option(Fin a); rows E/(H·J⁴) ≤ E/H·s^360; the library proves both bounds | holds | F01 |
| 2.1 (L) | fields of `Laws` | 17 | holds | wording as filed |
| 3.1 as a Lean statement | dim E = 1, 2 against Part III's theorem; dim E = 0 | 1 ≤ finrank ≤ 2 is Part III's case; dim E = 0 excluded by 1 ≤ finrank, as in 3.1 | holds | F02 |
| ATP §8.8 id | ATP Layer 8 on main and at #7719 | main ends at 8.5; #7719 adds 8.6, 8.7; no 8.8 anywhere | 8.8 after #7719 | C04 |
| 8.4 chapter 3 | words in pp. 112–308 | backing 0, Walsh 0, strip only in other senses | holds | N01 |


## Supplier ids at the heads of Parts IV–VIII

Read at their board design heads: ArithmeticTensorProductFormulaPartIV #42387 at 7e5d240 (FIX-DESIGN~2), PartV #42388 at eec8a79, PartVI #42397 at 9604269 (FIX-DESIGN~2), PartVII #42389 at f1821f1, PartVIII #42399 at 739bb55. Parts IV and VI moved since the review read them; every id and clause cited still exists:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 1.3, 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | 7e5d240 | yes | scales, powers of two, exact divisions |
| 1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | 7e5d240 | yes | (i), (ii) present |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | 7e5d240 | yes | (i)–(vii) present |
| 1.1, 1.2, 1.3, 1.4 | ArithmeticTensorProductFormulaPartIV §§3.1–3.3, 4.2 | 7e5d240 | yes | 4.2 (ii)–(iv) present |
| 1.5, 8.1 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | 7e5d240 | yes | (pull), (mix), (i) present |
| 1.1, 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | 7e5d240 | yes | pages, n_ex, slots, ticks, n_set |
| 1.1–1.5 | ArithmeticTensorProductFormulaPartIV §§6.2–6.4, 7.1–7.4, 8.1 | 7e5d240 | yes | 6.3 pin and exterior bit; 6.4(e) Feedback at 10·r·E; 8.1 (F), (S), (D), (B) |
| 2.2 | ArithmeticTensorProductFormulaPartIV §§9.4, 10.4 | 7e5d240 | yes | deployment class; stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii), 10.1 | eec8a79 | yes | unchanged since the review |
| 2.2 | ArithmeticTensorProductFormulaPartVI §§3.8(f), 7.1 (Remark), 7.4(iv′) | 9604269 | yes | labels present |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1(i) | f1821f1 | yes | given strategy, stamp and deployment classes |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §§14.2(c), 8.2(c), 10.2(b), 6.3(d), 7.5(e) | 739bb55 | yes | labels present |

## Maintainer notes

- The section check of this design now reports 40 UNRESOLVED lines, all "no roadmap has that name" for Parts IV–VIII; they are the true state the review asked to make visible and clear when those parts are admitted (simulated). Whether this design is accepted before Parts IV–VIII are ordered is the sequencing question the review leaves to the humans.
- §8.8 of ArithmeticTensorPrices presupposes that ArithmeticTensorProductFormula's §§8.6–8.7 (its pull request #7719) merge first, as the merge order has it.
- No section id of this roadmap changed; 1.3(ii) gained hypotheses that its only consumer, 1.4, meets. The other parts of the family cite this one in prose only.
- Ownership against open pull requests: unchanged by this round (no new object); ArithmeticTensorProductFormulaPartIII's Lean carriers are cited, not owned.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 The diagonal step | 1.1–1.5 | same (1.5); the compilation of route step 2, stated as 1.3(ii), corrected: F01 — filed "a compilation of such a circuit into a prepared network with the same signed count", now with the guess set and the exterior rows bounded by E/H·s^360 as the library's `compile` has them; 1.1 and 1.3(i) reworded (C01, C02) |
| §2 The induction; flats | 2.1–2.3 | same; (L) now carries the filed "seventeen statements on dual-test prices, among them"; citations signed |
| §5 Backings and the strip theorem | Layer 5 | same; the filed addition beside ArithmeticTensorPrices §8.1 is the section §8.8 at the end of its Layer 8 (unchanged by this round), its Needs-line wording changed (C04) |
| §8 What the manuscripts state | 8.1–8.4 | reworded (8.4: N01, N03) |
