# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~4: repair of the design review, round 4

Files changed: `packages/BooleanCircuitsAndBitArithmetic/design/README.md` and
`packages/BooleanCircuitsAndBitArithmetic/design/plan.json`. `sources.toml` is unchanged: no source
was added or relocated.

The review has five findings (F01–F05) and no small corrections or format notes. I checked all five
against the filed text, the sibling roadmaps on main and the sources, and all five hold. F04 is
applied differently, because the section check refuses the citation it asks for. The others are
applied as asked.

## F01 (P1) — applied

Each filed statement is now stated, with its own hypotheses and constants, next to the sharper
statement that implies it ("in particular …"). The same goes for plan.json (target statements, and
`api` theorems where the corollary is a separate result). The filed §2 majority Check and the filed
§11(a) count of 216 circuits are now Checks. Places:

| filed | README | added statement |
|---|---|---|
| §1(b) | 2.1 | n ≥ 1: ≤ 3·2^(n−1) − 2 gates, depth ≤ 2n − 1; n = 0: no gate |
| §2(d) | 2.3 | r ≥ 1, every f: factors 3·2^(r−1) − 2 and 2r − 1; majority Check (4 attained, 10 not) |
| §3(d) | 3.4 | ≤ T·#I·(3·2^((d+1)q−1) − 2) + T·#I − 1 gates |
| §4(d)(iii) | 5.7 | ≤ 2(m + 1)(3·2^11 − 2) gates, depth ≤ 23, m ≥ 1 |
| §5(e) | 5.5 | negation ≤ 2w − 2 gates for every w ≥ 1 |
| §7(b)(i)–(ii) | 7.2 | 4w − 3 for N ≥ 2, w = ⌈log₂ N⌉; full two's-complement range, every word valid; 8n + 11 for n ≥ 0 |
| §8(a)–(c) | 8.1, 8.2, 8.5 | depth e + 2, depth(c)·(e + 2), h(h + 1)(e + 2)/2 for w, e ≥ 1; exactly length(c)·(k + 4w) gates with no self-comparator (Check) |
| §9(b)–(c) | 9.2, 9.3 | odd–even S(h) = 0, 1, (h² − h + 4)·2^(h−2) − 1; output (δ∘σ, σ) as a subfunction (1.2) |
| §10(b)(ii) | 10.2 | integer values, limits ℓ, run ends ↔ per-key totals (Check) |
| §10(c) | 10.3 | ≤ (T − 1)(2w_a + 3w + 2) + w |
| §10(d) | 10.4 | consistent from every μ₀ ↔ v_i = d(q_i); the (address, position) order test with the adjacent condition of 10.3 (Check) |
| §11(a)–(b) | 2.4, 2.5 | 216 > 192 Check; n ≥ 7 |

**Same pattern elsewhere.** I compared every other numbered clause of the filed §§1–11 with the
design. The filed full-range two's-complement encoding (§7(b)(ii)) also survived only implicitly,
and is now the third bullet of 7.2. I found no other filed constant or hypothesis that is replaced
without being stated.

The Conventions line "The exact number of gates of a construction appears only in Checks" now
names 8.2 as the one exception, since that statement now gives an exact count. Needs lines are
updated to match: 9.2 and 9.3 now need §1.2 and ComparisonSortingAndSelection §4.5, and 10.4 needs
§10.3. The Dependencies paragraphs of Layers 9 and 10 follow.

## F02 (P2) — applied

10.1 now uses the filed construction for its general form: the first sort is keyed by the address
alone, with the flag carried as data. So Z₁ = S·(8(w_a + h + 2) + 4w − 3) becomes
S·(8(w_a + h + 1) + 4(w + 1) − 3). The filed theorem (α onto A; w_a, w, M ≥ 1; odd–even network) is
stated after it. The route is written out, and two Checks are added (402 against 422, and the
(1, 2, 0, 3) instance).

The query-coverage hypothesis ("each q_i equals some α_j") stays. It is implied by the filed one
(α onto A and q_i ∈ A), and the new bound is the filed bound, so the variant no longer carries the
larger allowance. plan.json target 10.1 now draws the same distinction, with a separate `api`
theorem for the form with α onto A. Evidence: for the general form, 3000 random tables and queries
were run through stable sort by address, fill and sort back, with 0 failures; for the witness,
185 + 205 + 12 = 402.

## F03 (P2) — applied

The last bullet of 3.3 changes from "if an output of C is an input or a gate, the formula with the
unit clause …" to "for every output o of C …". The constant cases use the constant-literal rule
already given in 3.3: the constant 1 adds nothing and the constant 0 adds the empty clause. A Check
covers the case with no input and no gate. plan.json 3.3 changes the same way. Evidence:
`TauCeti.Propositional.Satisfies τ ∅` is `∃ l ∈ ∅, …`, which is false
(`TauCeti/Logic/Propositional/Clause.lean:101`). An empty CNF has the unique assignment of the empty
variable type as a model.

## F04 (P2) — applied differently

The filed bitonic addition is carried as statements, but in sections of this roadmap. 8.3 and 8.4
keep the statements of the filed addition, in the supplier's generality: networks of
ComparisonSortingAndSelection §4.1 on every linear order. 8.3 now also states the filed form,
monotone first half and antitone second half. A new sentence in 8.3 says that 8.3–8.4 belong in
ComparisonSortingAndSelection Layer 4, after §4.5. Scope and ownership says the same. plan.json
records the addition under `gaps` as `bitonic-merge-and-sort`, with this roadmap as `supplier` and
section "8.3–8.4 (sections of their own; belong with ComparisonSortingAndSelection Layer 4 …)".

**Why not the citation the review asks for.**

- ComparisonSortingAndSelection is on main and has §4.5 as its last unit, so the addition would be
  its §4.6. That section is not on main.
- I put `ComparisonSortingAndSelection §§4.1, 4.2 and 4.6` on the Needs line of 8.4, in a scratch
  copy of the README, and ran the section check:
  `UNRESOLVED: TauCetiRoadmap/BooleanCircuitsAndBitArithmetic/README.md:910: ComparisonSortingAndSelection §4.6: not in the README` and
  `sections: 1 finding(s)`. UNRESOLVED blocks.
- This job may edit only the README, plan.json and sources.toml, so it cannot write an `additions/`
  unit.
- On this board, the accepted form of a supplier addition that the section check cannot resolve is
  a section of the roadmap's own, with a sentence saying where it belongs, and a plan record whose
  `supplier` is this roadmap. Packages with such records include HarmonicMapsDictionary (its 2.4
  belongs with CATZeroSpaces, which is on main) and EffectiveCountsOfNumberFieldsAndClassGroupTorsion.

**Not carried.** The filed addition also edits existing lines of ComparisonSortingAndSelection:

- it deletes "bitonic sorters" from the sentence "Outside the scope";
- it adds the bitonic networks to the first paragraph of that roadmap's Scope and ownership;
- it adds them to the Layer 4 sentence of its How to read the build.

A supplier addition never changes an existing line of the supplier, so no repair of this package
can make these edits. They are listed for the maintainer below.

## F05 (P2) — applied

- **Scope and ownership, comparisons:** a new bullet. The Cook–Levin tableau of
  SatisfiabilityComplexity §5.2 is a machine-specific application of the principle of 3.4, and
  neither section uses the other.
- **Downstream consumers:** "treatments of circuit satisfiability, through 3.3 and 3.4" → a named
  entry for SatisfiabilityComplexity (§5.2, compared with 3.4).
- **Outside the scope:** "(AlgebraicCircuitsAndValiantsClasses, where inputs count as gates)" →
  "(AlgebraicCircuitsAndValiantsClasses §1.1, where inputs count as gates and a circuit stands for a
  polynomial, so that x·x and x differ; …)".

No Needs line names either roadmap. Both sections exist on main and say what is claimed:

- SatisfiabilityComplexity README §5.2 (line 612): the Cook–Levin reduction, with clauses for the
  initial configuration, for each step (each over a bounded number of cells) and for the final one.
- AlgebraicCircuitsAndValiantsClasses README §1.1 (line 97): size counts the inputs, and circuits
  compute polynomials.

## Adversarial pass on the added and changed statements

The pass was computed by a script in the job's scratch directory. It builds the circuits, runs the
constructions, and counts or evaluates them.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 filed form | n = 1, …, 39 | (L, Δ) vs (3·2^(n−1) − 2, 2n − 1): n = 1 (1,1) vs (1,1); n = 2 (1,1) vs (4,3); n = 3 (4,3) vs (10,5); n = 4 (10,5) vs (22,7) | holds | corollary, Check |
| 2.3 filed factors | r = 1, …, 39; f with no B₁ circuit (x ∧ y, r = 1) | L(r) ≤ 3·2^(r−1) − 2, Δ(r) ≤ 2r − 1, all four ≥ 1; r = 3: 4, 3 vs 10, 5; r = 1: right side 1·⊤ = ⊤ while C_(B₂)(x ∧ y) = 1 | holds for every f | corollary ("right sides ⊤", not "both sides") |
| 2.3 majority | the formula on all 8 inputs; search over all circuits over B₂ with ≤ 3 gates | formula correct; no circuit with ≤ 3 gates found; so C_(B₂) = 4 = L(3) | holds | Check |
| 2.4 unary gates | n = 0, s = 1 | (16·4 + 4·2)·3 = 216 against 16·2²·3 = 192 | as stated | Check |
| 2.5 | n ≥ 7 | implied by n ≥ 6; n = 7: log₂ bound ≈ 113.74 < 128 | holds | corollary |
| 3.3 constant outputs | 3000 random circuits over B₂, n, s ≤ 2, arities 1–2, outputs among inputs, constants and gates | models = Sol(C) in all 3000; asserted-output formula satisfiable ↔ output 1 somewhere in all 3000; n = s = 0: constant 1 → 1 model, constant 0 → 0 | holds | bullet, Check |
| 3.4 filed form | d, q ≤ 5, T, #I ≤ 3; T = #I = d = q = 1 | L((d+1)q) ≤ 3·2^((d+1)q−1) − 2 always; witness 1 vs 4 | holds | corollary |
| 5.5 negation | w = 1, …, 49; w = 3 | 2w − 3 ≤ 2w − 2; w = 1: 0 ≤ 0; w = 3: 3 vs 4 | holds | corollary |
| 5.7 filed form | m = 1, 2 | L(12) = 3070 ≤ 6142, Δ(12) = 21 ≤ 23; m = 1: 12280 vs 24568 | holds | corollary |
| 7.2 filed bounds | N = 2, …, 4999; n = 0, 1, 2 | w − 1 ≤ 4w − 3 (N < 2^w), 0 ≤ 4w − 3 (N = 2^w); N = 5: 2 vs 9; n = 0: 1 vs 11; n = 1: 4 vs 19; n = 2: 5 vs 27 | holds | corollaries |
| 7.2 full range | w = 1, …, 8 | toInt takes 2^w distinct values on the 2^w words | every word valid, 0 gates | bullet |
| 8.1, 8.2 exact count | 200 random networks, N ≤ 4 wires, w ≤ 3, no self-comparator, reversed comparators allowed; all inputs | gate lists built with 4w − 3 + 4w gates per comparator: count = length·(8w − 3) in all 200; outputs equal `apply` on all inputs | holds | statement, Check |
| 8.2 Check | w = 1, network (0,1), (1,2), (0,1), then (1,1) appended | 3·5 = 15 gates; depth 3, bound 9; with (1,1): 15 gates, length·5 = 20 | as stated | Check |
| 8.3 filed form | monotone first half, antitone second half | at the middle the sequence either keeps rising (then falls) or falls from the last element of the first half, so it is nondecreasing-then-nonincreasing (rotation 0) | holds | clause |
| 9.2, 9.3 odd–even | h = 0, …, 4; N = 4, w_k = w_d = 1 | S(h) = 0, 1, 5, 19, 63; 5·33 = 165 against 6·33 = 198 (bitonic) | holds | statements, Check |
| 10.1 | 3000 random instances, M ≤ 4, Q ≤ 4, #A ≤ 4, queries in the image of α; witness | 0 failures; witness h = 2, S = 5, Z₁ = 185, Z₂ = 205, fill 12, total 402; tag variant 422; positions (1, 2, 0, 3) | holds | statement, route, Checks |
| 10.2 integer form | keys (0,0,1), z = (2,3,7), ℓ = (5,7); keys (0,0), z = (3,−1), ℓ(0) = 2 | S = (2,5,7), totals 5, 7; S = (3,2): run end 2 ≤ 2 and total 2 ≤ 2 hold, S₀ = 3 > 2 | holds; conditions only at run ends | corollary, Check |
| 10.3 filed bound | T = 2, w_a = w = 1 | 6 vs 8 | holds | corollary |
| 10.4 initial memory and test without the tag | 400 random instances: M ≤ 3, Q ≤ 2, two addresses, one-bit values, all v; all permutations; μ₀ ∈ {0, 1}² | 963 (instance, v) pairs. "Consistent for every μ₀ ↔ v = d∘q": 0 failures. Both test forms ↔ (π = sort, v = d∘q), including the μ₀ variants: 0 failures | holds | bullets, Check |
| 10.4 Check | write(a,1) then read(a,1), or read(a,0) | consistent from μ₀(a) = 0, 1; read 0: consistent from neither | as stated | Check |

## Checks run

Dependency check (`gate --candidate`), exit status 0:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

It shows no UPWARD and no CYCLE line.

Section check (`gate --sections`), exit status 0:

    sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:

- **Plan validator** (`validate_plan`): no problems. "design of BooleanCircuitsAndBitArithmetic: 10
  layers, 45 targets, 61 tests, 1 gap (1 for suppliers)". The one gap is the own-section record of
  F04: its supplier is this roadmap, and it has no `gap:` prerequisite.
- **`signs`** on the README: 0 problems.
- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. No
  backticked name was added.
- **Manifest** (`sources check`): 0 problems.
- **Lean**: a design has no `Suggested.lean`. No `#check` comparison was run and nothing was
  elaborated.
- **Residue scan**: no hit for process words, gap wording, paths, or LaTeX delimiters or braces.

New supplier citations in changed sections, checked against main (8c9484b):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | ComparisonSortingAndSelection §4.5 | main, README:478 | yes | `Network.exists_isStandard_sorts_two_pow`: standard network that sorts `Bool`, 0, 1 and (k² − k + 4)·2^(k−2) − 1 comparators |
| 9.3 | ComparisonSortingAndSelection §4.5 | main, README:478 | yes | same |
| 3.4 comparison (prose) | SatisfiabilityComplexity §5.2 | main, README:612 | yes | Cook–Levin tableau, step clauses on bounded cells |
| scope comparison (prose) | AlgebraicCircuitsAndValiantsClasses §1.1 | main, README:97 | yes | size counts inputs; polynomials |

**Ownership against open pull requests.** `roadmaps grep -i bitonic` over main and the 413 open
heads finds only ComparisonSortingAndSelection's "Outside the scope" sentence (README:656). No board
package mentions bitonic networks. The bitonic networks have no other owner.

## For the maintainer

- **ComparisonSortingAndSelection.** The filed text puts the bitonic merge and sort in that roadmap
  as a new §4.6. It also deletes "bitonic sorters" from its "Outside the scope" sentence and names
  the networks in its Scope paragraph and in its How to read the build.
  - The statements are in 8.3–8.4 here, with a sentence saying they belong in its Layer 4 after
    §4.5.
  - Moving them there means citing a §4.6 that is not on main, which the section check refuses
    while it is absent.
  - The three edits to existing lines of that README cannot be made by any supplier addition.
  - Both steps are a revision of that roadmap.
- **No ids changed.** No section, layer or heading was renumbered or renamed, and no name that
  other roadmaps cite changed. plan.json gains `api` names for the filed corollaries (for example
  `TauCeti.circuitSize_le_three_mul_two_pow` and
  `TauCeti.exists_boolCircuit_batchedLookup_of_surjective`); none is declared anywhere yet.
- **Scheduling edges added:** 9.2 → 1.2, 9.2 → ComparisonSortingAndSelection §4.5, 9.3 → 1.2,
  9.3 → ComparisonSortingAndSelection §4.5, and 10.4 → 10.3. The odd–even network of §4.5 is not
  formalised at the Tau Ceti pin, so 9.2 and 9.3 now wait on that section for their odd–even
  clauses. Their bitonic clauses do not.
- **Text not acted on:** none was suspicious.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(b) | 2.1 | same: the filed bound is stated as the corollary of L(n), Δ(n) |
| §2(d) | 2.3 | same: the filed factors are stated for r ≥ 1 and every f; the filed majority Check is a Check |
| §3(c), unit clause on an output | 3.3 | reworded: stated for every output, constants included, as filed §1 allows |
| §3(d) | 3.4 | same: the filed bound is stated as a corollary |
| §4(d)(iii), the circuit | 5.7 | moved (earlier design) and same: filed constants stated |
| §5(e), negation | 5.5 | same: 2w − 2 stated for w ≥ 1 |
| §7(b)(i)–(ii) | 7.2 | same: 4w − 3, the full two's-complement range and 8n + 11 stated |
| §8(a)–(c) | 8.1, 8.2, 8.5 | same: depth e + 2 for e ≥ 1 and the exact count with no self-comparator stated |
| §8, Needs: the addition to ComparisonSortingAndSelection, new §4.6 | 8.3, 8.4 | moved: stated in sections of their own with the sentence that they belong in ComparisonSortingAndSelection Layer 4. The section check refuses a citation of ComparisonSortingAndSelection §4.6 (recorded as a supplier addition is recorded on this board: plan record `bitonic-merge-and-sort`). The edits to that roadmap's existing scope lines are NOT CARRIED: no supplier addition changes an existing line |
| §9(b)–(c) | 9.2, 9.3 | same: odd–even S(h) and the output (δ∘σ, σ) stated |
| §10(a) | 10.1 | same: filed construction, Z₁, Z₂ and hypotheses stated; the general form keeps query coverage |
| §10(b)(ii) | 10.2 | same: integer values and limits stated |
| §10(c) | 10.3 | same: filed bound stated as a corollary |
| §10(d) | 10.4 | same: the initial-memory statement and the (address, position) test stated |
| §11(a), the 216 circuits | 2.4 | same: a Check |
| §11(b) | 2.5 | same: n ≥ 7 stated as a corollary |
| Relation to the tree: SatisfiabilityComplexity §5.2, AlgebraicCircuitsAndValiantsClasses §1.1 | Scope and ownership; Downstream consumers | cited: SatisfiabilityComplexity §5.2 and AlgebraicCircuitsAndValiantsClasses §1.1, as comparisons |

## Beyond the filed text

- In 10.1, the general form with query coverage now carries the filed Z₁, which is smaller than the
  earlier general bound.
- New Checks: 8.2 (exact count and a self-comparator), 10.1 (the instance with positions
  (1, 2, 0, 3)), 10.2 (the negative value at a run's interior) and 3.3 (constant outputs).
- A plan record for the bitonic networks, with this roadmap as supplier.

## Doubts about the filed text

None. The filed statements restored here are all true. Each follows from the sharper statement
beside it, as the table of the adversarial pass shows.
