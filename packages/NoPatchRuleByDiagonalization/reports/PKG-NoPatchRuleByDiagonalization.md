# PKG-NoPatchRuleByDiagonalization

The accepted design (REV-DESIGN~4, no findings, no small corrections, no format notes) is written out as
the roadmap folder: `packages/NoPatchRuleByDiagonalization/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.CO"`, `core = true`: port maps, partition functions and a diagonal
argument are combinatorics), `sources.toml` (unchanged: no source was added) and `additions.json`
(`{"additions": []}`: the plan has no `gaps` entry, and the package found no missing supplier
statement). `design/plan.json` is unchanged.

The README keeps every target, Check and worked example of the design, in the design's five layers
and sixteen sections. The changes are these:

- The Summary was rewritten in the brief's shape and cut from 621 to 530 words. It opens with the
  filed end goal. It lists the four headline groups with their hypotheses, putting the failure in
  every reading first, then the nearest neighbours and a one-line layer guide. It has no Lean names
  and no section locators.
- The Conventions bullet "Formal statements" now describes `Suggested.lean`: what it states, the
  restated supplier objects, and why 5.1(b) is not stated.
- In "Routes and named statements", "Parts II–X are planned as roadmaps … is to write a route"
  became "Parts II–X are roadmaps … writes a route", which reads timelessly.
- Every section that has declarations names them in a closing sentence "Lean: …". All 64
  declarations of `Suggested.lean` are named in the README, and every backticked own name of the
  README is declared there (checked mechanically).
- One correction to a Check, the 3.2 Check "The window modulo m". The design said
  (−L + M)w < 0 < Hw, which is false at w = 0. It now reads "for w ≥ 1, … and H > 2M > 0", and adds
  that at w = 0 the window is empty, but then both widths are 0, so the conclusion still holds.
- Under "From Mathlib" the contracts now also list the Mathlib declarations the Lean file uses:
  `Function.Involutive`, `Relation.ReflTransGen`, `Fin.rev` and `Pi.single`.

## Headline theorems

| Headline (README) | Status at the pins | Lean name |
|---|---|---|
| The patch rule fails in every reading, dyadic and modulo every m ≥ 2 (5.2) | stated | `not_patchRule` |
| The diagonal: HD_φ, PA_φ and PB_φ do not all hold (5.1(a)) | stated | `not_hostDiagonal_and_phaseA_and_phaseB` |
| The conditional failure: given (I1_φ)–(I4_φ) and (OL), (SR), (PC), (CS), (MS), PR_φ fails (5.1(b)) | not stated (see below) | none |
| Pins: C_i(x) = [i = 0] + c_i(x) for all i implies F_φ(x) = 1 + S_φ(x), every reading (3.1(a)) | stated | `Host.value_eq_one_add_of_pinCount` |
| Sockets (i): balanced iff realised by some port map (3.3(a)(i)) | stated | `balanced_iff_exists_realises` |
| Sockets (ii): injective sockets give at most one realising map (3.3(a)(ii)) | stated | `PortMap.Realises.unique` |

5.1(b) is not stated. Given 5.1(a), it is only the composition of its hypotheses: (I2_φ) gives
CP_φ from PR_φ and the classes, (I3_φ) and (I4_φ) give PA_φ and PB_φ, and with (I1_φ) this
contradicts 5.1(a). So it is the kind of statement whose conclusion is algebra on its hypotheses.
Writing those hypotheses would mean restating, besides 5.1(a)'s carriers, everything the pins lack
for the classes and for compression:

- for the seven classes of 4.1 (PlanarPricesInPositiveCharacteristic §2.2): environments and tests,
  name, sum and separator schemes, cuts, panel certificates, limited and sparse maps, open lifts,
  graded budgets and mesoscopic separators;
- for the compression property of 3.4: kits with the assembly condition, configurations, cost gates,
  bundle values and slabs.

Neither Mathlib nor Tau Ceti has any of these. No other statement of the file uses them, so the file
does not restate them. The module docstring says this. PlanarPricesInPositiveCharacteristic's
accepted package treated its 6.4(e), which follows from 6.4(d), the same way.

## Suggested.lean

The file has 541 lines and 64 declarations: 5 theorems with `sorry`, 48 definitions, 4
abbreviations, 6 structures and 1 inductive type. Nothing is imported from Tau Ceti:
Tau Ceti has no port maps, soups, derivations or patch rule (a grep for "patch rule", "port map" and
"PortMap" over `TauCeti/` finds only "transport map").

The definitions are those the five theorems need, each with a real body on native carriers:

- readings and nearness (`Reading`, `Reading.weight`, `Reading.modulus`, `Reading.Expands`,
  `Reading.Near`);
- the objects of ArithmeticTensorPricesPartII §8.1 that the diagonal and the pin form use, restated
  because a roadmap file imports no other: `Scale` and its numbers; `Derivable`, `IntDerivable`,
  `Presentation` and its fastness; soups and hosts with their smallness and fastness;
- port maps, flows, areas and disks;
- local rules, partition functions, pieces and `PatchRule`;
- sockets, balance and realisation;
- `PhaseA`, `PhaseB` and `HostDiagonal`.

There is no sorry'd data, no `set_option`, no `lemma`, no `example`, and no `True` placeholder. The
statements use no `.choose` and no `letI`.

The imports came from `#min_imports`. It suggested `Batteries.Data.Int`, another package, for
`Int.testBit`; that line was replaced by `Mathlib.Data.Int.Bitwise`, which imports it. The header is:

```lean
module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.Bitwise
public import Mathlib.Data.Nat.Log
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Order.Filter.AtTopBot.Defs
```

**Elaboration.** `lake env lean <abs path>/packages/NoPatchRuleByDiagonalization/Suggested.lean`,
run from the content checkout, gives exactly 5 warnings `declaration uses 'sorry'`, at lines 388
(`Host.value_eq_one_add_of_pinCount`), 493 (`balanced_iff_exists_realises`), 499
(`PortMap.Realises.unique`), 532 (`not_hostDiagonal_and_phaseA_and_phaseB`) and 538
(`not_patchRule`). There are no other messages, and it takes 4.3 s.

**Binder check.** A scratch copy carries `#check @name` for all 64 declarations, under
`set_option pp.funBinderTypes true` (scratch only), and was elaborated once. Each elaborated type
was compared with its README statement. The comparison led to three changes:

- `totalArea` took no port map but sat in the `PortMap` namespace; it moved to the top level.
- The bits of a processor with its bit moved from `Soup` to `Scale` (`Scale.inputBits`).
- An auxiliary "bits at hand" definition was inlined into `Derivable`.

Every theorem carries its hypotheses in its own signature (`[Fintype V]` on
`balanced_iff_exists_realises`; the injectivity hypothesis on `PortMap.Realises.unique`; the pin
hypothesis `h` on the pin form). No declaration depends on a section `variable` that its type does
not mention.

**Proofs in scratch (not in the deliverable).** To test that the definitions say what the README
says, a scratch copy proves several statements from them:

- the diagonal 5.1(a), with a construction of scales with T ≥ t for every t (1.3) and the nearness
  facts 1.2(b)(i) and (iv);
- the pin form 3.1(a), with the finiteness of the valid multisets of a soup, so the `finsum` in
  `Soup.value` and `Soup.signedCount` is a genuine finite sum and never the junk value 0 of an
  infinite support;
- socket uniqueness 3.3(a)(ii).

It also evaluates these Checks:

- ω_φ(−1) is 1/2 in the dyadic reading and 0 modulo 2;
- 3 expands as ((1, 1), (0, 1)) in the dyadic reading and not modulo 2, and as (0, 1) modulo 2 and
  not in the dyadic reading;
- the empty family expands x exactly when x = 0 in the dyadic reading;
- the areas 2, −2 and 0 of the unit square in port order, reversed, and in the order 0, 2, 1, 3;
- 2.6 is 0.4-near 0 modulo 3;
- the closed partition function of the one-vertex patch of weight −1 is −1 (Check "Why s > 0");
- a stub carrying the message (1, 0) contributes 0 when it is not a leg, and 1 as a leg with value
  (1, 0);
- the map on the empty set is connected.

All of these elaborate without error. The socket existence 3.3(a)(i) was not proved in scratch. Its
statement has the same shape as OAI26lib D/GrammarSocket.lean `bal_tab` (extraction lines 249–252),
with `sockets` taken over the multiset `Finset.univ.val.map r`, as `Multiset.tab` is there.

## What the README could not support; notions moved down

- **Moved down from later roadmaps:** none.
- **Not supported:** BooleanCircuitsAndBitArithmetic (a board package, at line 544 of the merge
  order, later than this roadmap at 523) lists this roadmap among its consumers, for its derivations
  (its 1.5) and encodings (7.2–7.4). A roadmap later in the order cannot be a supplier, so this
  roadmap takes derivability, as the design does, from ArithmeticTensorPricesPartII §8.1 (519).
  BooleanCircuitsAndBitArithmetic's own Scope already records that comparison ("the bridge belongs
  to the roadmap that uses both"). See the notes for maintainers.

## Duplication sweep

The sweep was by object, over main (75ec326), the 421 open roadmap pull requests at their heads,
and the pinned Mathlib and Tau Ceti. `roadmaps grep -i` was run for:

- "patch rule": ArithmeticTensorPricesPartII #6991 and PlanarPricesInPositiveCharacteristic #7654
  only;
- "port map": the same two among the roadmaps of this subject; the other hits are "transport map" in
  unrelated roadmaps;
- "socket" and "hypercube of processors|fast host": #6991 and #7654 only;
- "exponent weight|residue reading": #7654 only, among the roadmaps of this subject;
- "AddCircle" and "balanced.*revers": no roadmap of this subject.

Mathlib has no port maps, sockets, soups or derivations. It has no named statement that a multiset
of pairs invariant under swapping is realised by an involution of the index set: the `Prod.swap`
lemmas in `Mathlib/Data/Multiset/` concern antidiagonals and products. The objects each supplier
owns are cited, as the design has them (Scope and ownership; Exact supplier contracts).

- **Removed at the package stage:** none. The design already cites, instead of stating, every object
  of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1–2.5 (the
  Conventions bullet "Inherited objects", 4.1, and the instances of 3.1(b), 3.2, 3.4 and 4.2(a)).
- **Restated in Lean only:** `Suggested.lean` restates the ArithmeticTensorPricesPartII §8.1 objects
  its statements use (scales, derivability, presentations, soups, hosts, smallness, fastness), with
  the bodies that section gives. A roadmap file cannot import another, and the Lean file of
  ArithmeticTensorPricesPartII does not define them (it states `not_crossingRule` only). The README
  keeps them cited and says so under "Formal statements".

## Ownership against open work

- The 72 open roadmap pull requests listed for this job were searched with the grep sweep above.
  Every construction this roadmap could share has its owner cited:
  - ArithmeticTensorPricesPartII §8.1: the dyadic objects and inputs;
  - PlanarPricesInPositiveCharacteristic §§2.1–2.5 and Layer 3: the residue reading, the vocabulary
    and classes of port maps, pieces, the inputs modulo m, the failure modulo m, and exact
    resolutions.
- This roadmap owns:
  - the reading as a parameter and nearness in a reading;
  - flows, disks and open lifts along arbitrary lists, and panels for every b;
  - local rules with integer weights, kits and decks over any Δ, and sockets;
  - looms;
  - the pin form, the named statements and the assembly.

  No open pull request or roadmap on main states any of these (overlaps report: closest are #7654
  at 0.47 and #6991 at 0.33, both suppliers). No declaration of `Suggested.lean` takes the fully
  qualified name of a declaration in a roadmap I could read: all live under
  `TauCetiRoadmap.NoPatchRuleByDiagonalization`.
- LocalCertificationOfGraphProperties (a board triage, not in the merge order) is the general owner
  of k-port certificates. This roadmap cites the four-port classes from
  PlanarPricesInPositiveCharacteristic §2.2, as the accepted design does, and does not cite
  LocalCertificationOfGraphProperties.
- The board-package index given to this job lists no packages, so no board package was read as a
  supplier. BooleanCircuitsAndBitArithmetic was read on the board checkout only to settle the point
  above.

## Adversarial pass

Every row computes values. "Scratch Lean" means the value was checked by elaboration in the scratch
copy, not by hand alone.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 ω_φ | e = −1, 0 in both readings at m = 2 | dyadic 1/2 and 1; modulo 2: 0 and 1; μ = 2 in both (scratch Lean) | readings distinct at m = 2 | none |
| 1.1 product law modulo m | (a, b) = (1, −1), (0, 0) | ω(1)ω(−1) = 0 < ω(0) = 1; 1 = 1 | inequality holds, strict at (1, −1) | none |
| 1.1 expansion | x = 3 with ((1, 1), (0, 1)) and with (0, 1); empty family | dyadic 2 + 1 = 3 holds, modulo 2 fails (exponent 1); modulo 2, 3 ≡ 1 holds, dyadic 1 ≠ 3; empty: x = 0, resp. m divides x (scratch Lean, dyadic empty case) | as stated | none |
| 1.2(a) circle | modulo 3, u − u′ = 2.6 | min over z of abs(2.6 − 3z) = 0.4 at z = 1; `AddCircle.norm_eq`: abs(2.6 − round(2.6/3)·3) = 0.4 | 0.4-near, not 0.3-near | none |
| 1.2(b)(i) | modulo 2: 0, 0.25, 0.5 with ε = δ = 1/4 | abs(0 − 0.5 − 0) = 0.5 ≤ 1/2 | holds | none |
| 1.2(b)(ii) | modulo 4, k = 0, n = l = 0, two terms 1 against 0 | each abs(1) ≤ 1; the sum 2 gives abs(2 − 4z) ≥ 2 > 1 | fails with 2 > 2^0 terms; the count is needed | none |
| 1.2(b)(iii) | modulo 2, a = b = c = 1 | 0 against 1/2 gives 1/2; 1/2 against 1 gives 1/2; 0 against 1 gives min abs(−1 − 2z) = 1 > 1/2 | fails without c < a; attained at a = b = c + 1 | none |
| 1.2(b)(iv) | μ = 2 at z = −1, 0, 1; μ = 1 at z = 1 | 3, 1, 1; and 0 | ε ≥ 1 for μ ≥ 2; fails at m = 1 (excluded) | none |
| 1.3 scales | t = 0; T = f + 1 | T = 2^(4·10^5000) and T^f = 2^(4·10^10000) < 2^T; (10^5000 + 1)^(10^5000) > 2^(16609·10^5000) > 2^(10^5000 + 1) | construction works; T = f + 1 is no scale; existence for every t proved (scratch Lean) | none |
| 1.4 presentations | {0, …, 4}; {0}; the constant −1 | `Nat.clog` 2 5 = 3; the indicator ¬(b₂ ∧ (b₁ ∨ b₀)) is true on 000–100 and false on 101, 110, 111; `Nat.clog` 2 1 = 0; `Int.testBit` (−1) i = true for every i | fast at k ≥ 3; length 0; cost 0 | none |
| 1.4 `Derivable` at k = 0 | E = A ∪ {constants} | the empty list of steps | derivable at cost 0, as the README says | none |
| 2.1(a) | one vertex, ports 0–1 paired: b = ((v, 0)); four stubs: b = ((v, 0), (v, 0), (v, 1)) | flows (a, −a, 0, 0); sums along b are a and a + a − a = a | both hypotheses needed | none |
| 2.1(b) port order | four stubs, edge vectors of the unit square | areas 2 (port order), 0 (order 0, 2, 1, 3), −2 (reversed) (scratch Lean) | disk in port order only | none |
| 2.1 repeated dart | b = ((v, 0), (v, 0)) | only flow 0; the list ((1, 0), (−1, 0)) is not (u0, u0) | disk, not an open lift | none |
| 2.1 non-stub list | ports 0–1 paired, b = ((v, 0), (v, 1)) | total area wedge(a, −a) = 0 = area(a, −a) | disk and open lift | none |
| 2.2(a) | α = (0 1)(2 3) and α = (0 2)(1 3), σ = (0 1 2 3) | σα has 3 faces, χ = 1 − 2 + 3 = 2; one face, χ = 0 | figure eight planar, torus | none |
| 2.2(b) | path u–v–w, blocks {u, v}, {w} and {u, w}, {v} | 2 arcs and 1 edge; {u, w} has no internal dart | as stated; edges = arcs/2 ≤ 100(#s + k) | none |
| 3.1(a) pins | pin counts C_0 = 0, C_1 = 1 | dyadic 2^(−1) = 1/2; modulo 2: 0; all-pins sum 1. Theorem proved from the definitions (scratch Lean) | true in every reading | none |
| 3.1 `Soup.value` | finiteness of valid multisets | injection μ ↦ (count of r, in Fin(cap + 1)) (scratch Lean) | the finsum is a finite sum | none |
| 3.1 empty multiset | valid iff Σ_p q′ ≤ θ at every c | contributes ω(0)·1 = 1 | as stated | none |
| 3.1 wirings | N processors, L cables each, n bits | N·L/2 cables, 2^(n·N·L/2) wirings; the relation of p with its neighbour and back is consistent (rev rev = id) | as stated | none |
| 3.2 s > 0 | one vertex, four stubs, one state of weight −1, message (0, 0) | closed Z = −1 (scratch Lean); Σ 2^(e_j) ≥ 0 | dyadic rule false at s = 0; modulo m: m − 1 empty pieces | none |
| 3.2 matching at stubs | message (1, 0) at port 0, as non-leg and as leg x = (1, 0) | Z = 0 and Z = 1 (scratch Lean) | stub condition and leg override as stated | none |
| 3.2 window modulo m | w = 0 and w = 1, with L = H = 2M + 1 | w = 0: (−L + M)·0 = 0 < 0 is false; w = 1: −M − 1 < 0 < 2M + 1 | Check false at w = 0 as written | **corrected**: "for w ≥ 1"; at w = 0 both widths are 0 |
| 3.2 weight 2 | one vertex, one state of weight 2 | closed Z = 2; 2 ∉ {−1, 0, 1} | small at no width | none |
| 3.3(a)(i) | sockets (a, b), (b, a), (c, c), (c, c) | swap-invariant; two involutions realise | balanced, realised, not unique | none |
| 3.3(a)(ii) | (a, b), (b, a), (c, c), (d, d) with a ≠ b, c ≠ d; and (0, 0)×3, (1, 1) | 1 realisation; 4 realisations (identity and three transpositions) | injectivity needed; uniqueness proved (scratch Lean) | none |
| 3.3(b) full kit | socket ((k, h), (k′, h′)) | reverse ((k′, h′), (k, h)) projects to (k′, k) | deck condition transfers | none |
| 3.4 empty family | r = 0, j = 0 | left side 1; bundle value κ(0, 0) ∈ {0, 1}; 1 is not err(·)-near 0 | every limit l(δ) ≥ 0 | none |
| 3.4 coefficients | c(τ) = 1, j = −1 and −2 | dyadic 1 and 1/2; modulo 2: 1 and 0 | as stated | none |
| 3.4 one-vertex slab | weights ±1, bits 0 and 1 | value 1 at x = 0 and −1 at x = 1; the flows exposed on (v, 0) vanish | panel and values as stated | none |
| 3.4 Δ = ℕ | kit with no records | no configuration; bundle value 0 | kits need no finite Δ | none |
| 3.5 looms | no marked label; the empty multiset | value 0; valid at no input, as N ≥ 1 | as stated | none |
| 4.1 (MS) budget | f(n) = B(10^24·32^n) | f(n)^32 = 2^(32·10^24·32^n·T) = f(n + 1); f(n) ≥ 2^(10^24) ≥ 4096 | a budget | none |
| 4.1 (PC) b ≥ 1 | the vertex with four stubs, b = 0 | a panel with 0 terminals, against the last clause | b ≥ 1 needed | none |
| 4.2 types A and B | caps N·B(10^1000 + 10^20) and N·B(10^1000 − 10^899) | ratio B(10^20 + 10^899); B(1000) ≤ B(30000), B(10^200) ≤ B(10^600) | fast A implies fast B; small A is not small B | none |
| 5.1(a) | thresholds T_A, T_B; budget 1/4 + 1/4 | 1/2 < 1; at μ = 2: abs(1 − 2z) ≥ 1 at z = 0, 1. Theorem proved from the definitions (scratch Lean) | true in every reading | none |
| 5.2 | modulus 2, both readings | two different patch rules (the weights differ at e = −1) | both fail, through ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.5 | none |
| Context (Lean) | all 64 declarations | `#check @` types match the README; no section variable hides a binder | as stated | three relocations (above) |
| Generality README ↔ Lean | finite sets ↔ `Fintype`; soups with possibly empty coordinate sets in both; local rules with integer weights in both; patch vertex sets `V : Type` | same classes of inputs | equal | none |

## Dependency check

```text
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap at line 523, after
its suppliers ArithmeticTensorPricesPartII (519) and PlanarPricesInPositiveCharacteristic (522). The
other two suppliers, PlanarMaps and LaplacianSpectraAndSpanningTrees, are on main.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The check lists only ArithmeticTensorPricesPartII's head. So the PlanarPricesInPositiveCharacteristic
sections cited on Needs lines were confirmed by hand at its head (#7654, 36ed10d, the same text
before and after the index refresh): §§2.1, 2.2, 2.3, 2.4 and 2.5 and Layer 3 are headings there, and
each states what is used, as the design review's table also records.

## Other checks

- **Full gate** on a scratch copy of the three files:
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`.
  The only failure, `git=1` ("not a git repository"), comes from the scratch copy.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.
  Lean names outside TauCetiRoadmap were not checked on this host (no pinned Lake packages there).
  The Mathlib names were checked by hand at the pin: `AddCircle.norm_eq`
  (`Mathlib/Analysis/Normed/Group/AddCircle.lean`), `round_le` (`Mathlib/Algebra/Order/Round.lean`),
  `norm_add_le` (`Mathlib/Analysis/Normed/Group/Basic.lean`, through `to_additive`), `Nat.clog`
  (`Mathlib/Data/Nat/Log.lean`), `Int.testBit` (`Batteries/Data/Int.lean`, imported by
  `Mathlib/Data/Int/Bitwise.lean`) and `TauCeti.PermutationTriple.IsConnected`
  (`TauCeti/Combinatorics/PermutationTriple/Basic.lean`).
- **The worker's checks, run locally**: `additions.package_problems` gives `[]`; `board.file_problems`
  gives `[]` for README, Suggested.lean, metadata.toml, sources.toml and additions.json;
  `gates.manifest_text_problems` gives `[]`; the citation-sign check `depgraph.sign_problems` gives `[]`.

## The accepted review's notes

REV-DESIGN~4 accepted the design with no findings, no small corrections and no format notes. Its
remark on the Lean file was that the socket headline is statable and the host/soup headlines need
carriers absent from the pins. It was applied differently: the host/soup headlines (3.1(a), 5.1(a))
became statable once the supplier's definitions were restated with real bodies, so they are stated.
Only 5.1(b) is left out, for the reason given above. The earlier rounds' repairs (arbitrary lists in
2.1, panels with b = 0, integer weights, arbitrary Δ, the socket uniqueness controls) are unchanged.

## Sources

No new source. OAI26lib (commit 25d68c0) was read from the worker's cache; the modules used are
cached under their own hashes from the same commit, as the key's `version_note` records.
OAI26 is cited for comparison only. `needs-references.toml` is not needed.

## Notes for maintainers

- BooleanCircuitsAndBitArithmetic (a board package, merge order 544) names this roadmap as a
  consumer of its derivations and encodings. This roadmap is earlier (523) and takes derivability
  from ArithmeticTensorPricesPartII §8.1. If the maintainers want this roadmap to cite
  BooleanCircuitsAndBitArithmetic, that roadmap must move before this one in the order.
- The section check reads only ArithmeticTensorPricesPartII's head (see above).
  PlanarPricesInPositiveCharacteristic's sections were checked by hand.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 the two readings: (a) definitions, (b) nearness and the circle, (c) lemma, (d) where the readings differ, Check | 1.1, 1.2, Conventions "Readings" | reworded; the residue API cited: PlanarPricesInPositiveCharacteristic §2.1 (filed "PP §1(a)": the board placed that text at §2.1) |
| §2 scales and the lemma | 1.3 | reworded; the definition cited: ArithmeticTensorPricesPartII §8.1; lemma and route here |
| §3 the bit language (a) derivability, (b) presentations, easy, fast, (c) emissions | 1.4 | reworded; derivability, presentations and fastness cited: ArithmeticTensorPricesPartII §8.1; easy functions, emissions and standard presentations here |
| §4 port maps (a)–(d), flows, disks, open lifts, limited, panels, arcs, k-sparse, cut size, comparisons, Checks | Layer 2 (2.1, 2.2), Conventions | reworded; environments, limited maps, partitions, arcs, k-sparse, cut size and panels with b ≥ 1 cited: PlanarPricesInPositiveCharacteristic §2.2; flows, disks and open lifts along every list, and panels for every b, here |
| §5 soups and hosts (a)–(c), lemma (d), comparison, Checks | 3.1 | reworded; the definitions cited: ArithmeticTensorPricesPartII §8.1; (d) is 3.1(a) |
| §6 local rules and the patch rule | 3.2 | reworded; filed "PP §1(a)(5)" is PlanarPricesInPositiveCharacteristic §2.1(v) |
| §7 sockets, kits, gates, decks, slabs, compression | 3.3, 3.4 | reworded; filed "PP §1(a)(3)" is PlanarPricesInPositiveCharacteristic §2.1(iii) |
| §8 looms | 3.5 | reworded |
| §9 (OL), (SR), (NS), (PC) | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d); named-statement status and routes (Parts II, III) kept |
| §10 (CS), (GA), (MS), Check | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(e)–(g); routes (Parts III, IX) and the remark on K kept |
| §11 phases, host diagonal, the four inputs | 4.2, 4.3 | reworded; filed "PP §1(b)" is PlanarPricesInPositiveCharacteristic §2.4 |
| §12 (a) the conditional failure, (b) unconditional forms, Check | 5.1, 5.2 | reworded; filed "PP §1(c)" is PlanarPricesInPositiveCharacteristic §2.5, and filed "PP §2" is its Layer 3 |
| §13 the manuscripts | Scope and ownership (last paragraph), References | moved |

PlanarPricesInPositiveCharacteristic was renumbered on the board (filed §§1(a), 1(b), 1(c), 2 and
3 are §§2.1, 2.4, 2.5, Layer 3 and Layers 4–6 at #7654). Every citation follows the text to its
present number in the same roadmap; none is re-pointed to another roadmap. The filed statuses are
carried: T1 sections have "Route detail: in full"; named statements are named with the Part that
writes their route; 5.2 holds "as far as the named statements of Layer 4 do", as filed §12(b) says.
The filed end goal opens the Summary, in this README's own words.

## Beyond the filed text

- `Suggested.lean`, with the 64 declarations listed above.
- Inherited from the accepted design and kept:
  - the elementary weight API and its negative controls;
  - the monotonicity of the bit formats;
  - the boundary-sum fact and the comparisons of 2.2;
  - the controls for arbitrary lists, and panels with no terminal;
  - the finiteness of configurations and loom values, and the uniqueness of a loom's input;
  - 4.2(b), the pin form of the diagonal, and 4.3's relations with the suppliers;
  - 5.1(a) as a theorem of its own.
- Added in the package:
  - the "w ≥ 1" clause of the 3.2 Check;
  - the "Lean: …" sentences;
  - the Mathlib contract line for `Function.Involutive`, `Relation.ReflTransGen`, `Fin.rev` and
    `Pi.single`.

## Doubts about the filed text

None. The filed status "proved in the collection's Lean development" was not re-verified by building
that development; it was read as text, as the filed text and the design say. The one remark the
filed text makes about the library (D/SeparatorSpec.lean calls K polynomial, while the term gives
1025^(32768a)·(8a + 1)) is carried as filed in 4.1 (CS).
