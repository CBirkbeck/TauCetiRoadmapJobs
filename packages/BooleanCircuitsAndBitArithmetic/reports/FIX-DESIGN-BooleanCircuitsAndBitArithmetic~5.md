# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~5: repair of the design review, round 5

Files changed: `packages/BooleanCircuitsAndBitArithmetic/design/README.md` and
`packages/BooleanCircuitsAndBitArithmetic/design/plan.json`. `sources.toml` is unchanged: no source
was added or relocated.

The review has one finding, F01, and no small corrections or format notes. In its tables the review
calls the same omission "R01"; this report treats R01 as F01. The finding holds and is applied as
asked.

## F01 (P2) — applied

10.3 now opens "Fix a linear order ≤ on the set A of addresses" (numeral order for coded
addresses), and π = `Tuple.sort` α is taken "for ≤". 10.4 uses the same order: its order test and
`Tuple.sort` are lexicographic, addresses compared by ≤. New Check on two writes; plan.json
10.3/10.4 gain the hypothesis and test.

## Evidence for F01

- **The omission.** `Tuple.sort` takes `[LinearOrder α]` on the codomain
  (`Mathlib/Data/Fin/Tuple/Sort.lean:39`, used at line 82). Before this repair, 10.3 named no order
  on A. Layer 9 fixes ≺ only on the key set Y, and 10.2 fixes an order only on its own keys. The
  filed §10(c) says "Let π = Tuple.sort α for a linear order on A", and the filed §10 opens with
  "Addresses are … compared as numerals".
- **The order changes π, not the truth of the statements.** For the trace write(a, 0), write(b, 0),
  π = (0, 1) under a < b and (1, 0) under b < a. Both are consistent from μ₀ = 0, and the adjacent
  condition holds along each π.
- **Exhaustive check.** Every trace of length T ≤ 5 over two addresses and two values was checked
  against every μ₀, under both orders of {a, b}: 149,796 (trace, μ₀) pairs. Consistency agreed with
  the adjacent condition along that order's stable π in every pair (0 discrepancies under a < b, 0
  under b < a).
- **10.4 under both orders.** 840 instances were run (M ≤ 3, Q ≤ 2, two addresses, one-bit values,
  every q_i in the image of α), each against every permutation of the M + Q records. Both tests
  passing agreed with "π = `Tuple.sort` of the lexicographic keys and v_i = d(q_i)" in every case,
  under both orders.

**Same pattern elsewhere.** I searched the README and plan for every sort and order:

- 9.1–9.3 fix ≺ on Y in the Layer 9 opening, and 9.3 uses the numeral order.
- 10.1 sorts by 9.3, so by the numeral order of the codes, and its statement does not depend on the
  order.
- 10.2 fixes "keys in a linear order".
- The plan.json summary of 9.1 left out "for ≺". It now reads "ordered by (flag, key for ≺,
  position) … σ = `Tuple.sort` κ for ≺". The README text of 9.1 was already right.
- 10.3's circuit bullet now says that the circuit compares addresses only for equality, so it serves
  every linear order. In any sorted list, equal addresses are contiguous.
- The Layer 10 Examples line names the new Check.

No other unordered sort was found.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.3 equivalence, order fixed | all traces with T ≤ 5 over A = {a, b} and V = {0, 1}, every μ₀, orders a < b and b < a | 149,796 pairs, discrepancies 0 and 0 | holds for each fixed order | hypothesis added |
| 10.3 witness | write(a,0), write(b,0), μ₀ = 0 | π = (0,1) for a < b, (1,0) for b < a; consistent = adjacent = true in both | π depends on the order | Check, plan test |
| 10.3 circuit, other orders | traces sorted for a < b and for b < a, T = 2, w_a = w = 1 | the gates test address equality only, so the outputs are the same function of the listed trace; count (T − 1)(2w_a + 3w) + w = 6 ≤ 8 | holds for every order | sentence |
| 10.4 both tests ↔ sort and values | 840 instances, every permutation, both orders | 0 failures under a < b, 0 under b < a | holds | order made explicit |
| 10.4 without the tag | the same instances; (address, tag, position) against (address, position) | writes have positions < M, so within an address tag 0 ↔ position < M: the two lexicographic orders agree, and both sorts agree in every instance | holds | "for ≤" added |
| plan 9.1 wording | keys (1, 0, 1) under the numeral order | σ = (1, 0, 2), as in the README Check | same statement | "for ≺" added |

## Checks run

Dependency check (`gate --candidate`), exit status 0:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

It shows no UPWARD and no CYCLE line.

Section check (`gate --sections`), exit status 0:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:

- **Plan validator** (`validate_plan`): no problems. It reports "design of
  BooleanCircuitsAndBitArithmetic: 10 layers, 45 targets, 62 tests, 1 gap (1 for suppliers)". The
  one new test is the 10.3 witness.
- **Lean:** a design has no `Suggested.lean`, so no `#check` comparison was run.
- **Format:** no line of the README is over 110 bytes, and there are no LaTeX delimiters.
- **Names:** no backticked name was added; `Tuple.sort` was already cited.

The changed sections add no cross-roadmap citation: 10.3 and 10.4 still cite only §10.3, §§1.4 and
5.4, and Mathlib. No supplier-citation table is needed.

## For the maintainer

- No ids, section numbers or proposed names changed. No scheduling edge was added: 10.4 already
  needed 10.3.
- The planned lemmas behind 10.3 and 10.4 (`TauCeti.Trace.consistent_iff_sorted`,
  `TauCeti.lookupCheck_iff`) now take a linear order on the address type as a parameter. An
  implementer states them with `[LinearOrder A]`, and for 10.4 with the lexicographic order on
  (address, tag).
- **Text not acted on:** none was suspicious.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §10, opening ("Addresses are coded on w_a ≥ 1 bits and compared as numerals") | 10.3, 10.4 | reworded: a fixed linear order on A, the numeral order for coded addresses; the filed numeral order is this instance |
| §10(c) | 10.3 | same: "π = Tuple.sort α for a linear order on A" is carried again; the filed bound is unchanged |
| §10(d) | 10.4 | same: the lexicographic order test with addresses compared by the fixed order (numerals for codes) is carried again |

## Beyond the filed text

- A Check in 10.3 (two writes under the two orders of {a, b}), with its plan test.
- The sentence that the circuit of 10.3 serves every linear order on A.

## Doubts about the filed text

None.
