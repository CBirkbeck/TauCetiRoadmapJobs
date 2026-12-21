# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~7: repair of the design review, round 7

Files changed:

- `packages/BooleanCircuitsAndBitArithmetic/design/README.md`;
- `packages/BooleanCircuitsAndBitArithmetic/design/plan.json`.

`sources.toml` is unchanged. No source was added or relocated.

The review has one finding, F01, and one small correction, C01. It has no format notes. Both hold
and both are applied. The section "For the human reviewers" lists no finding, so nothing changed
because of it.

## F01 (P2) — applied

Each filed numerical Check is restored beside its target, as the exact size of the route's circuit:
5.1–5.4 at n = 4 (17, 17, 13, 7 gates; depths 7, 7, 7, 3), 6.2 (38, 81, 140), 7.1 (9, 21), 7.4
(15, 63, 21, 81) and 8.1 (5, 13, 21, 29, 37). Existing Checks are kept; Examples and plan.json
follow.

## C01 (small correction) — applied

The Summary now opens with the filed end goal, stated "conditionally on named inputs": the zeros,
rank and Ш statements of the three roadmaps named in the filed text, and
DivisorClassesOnSurfacesOverFiniteFields through NoPatchRuleByDiagonalization alone. It names the
three roadmaps this one is written for. The old opening follows as its own paragraph. plan.json
`summary` matches.

## Evidence for F01

**The claim holds.** The filed Checks of §§5, 6, 7 and 8(a) give these values. Before this round
the README carried only these:

- the adder at n = 1 and 2;
- the comparison at n = 1;
- equality at n = 3;
- 6.2 division by zero;
- 7.1 at n = 1;
- 8.1 at w = 1.

**Why the Checks test something.** The FIX~6 report left them out as "re-evaluations of a stated
count". That reason does not hold. The README's Conventions say that every count is an upper bound
and that "the exact number of gates of a construction appears in Checks". Each restored Check says
how many gates the route's circuit has. A wrong count formula would fail it, and so would a route
that does not reach its bound. For example, 5n would give 20 at n = 4 against the 17 built, and
restoring steps without their negation gate would give 36 gates at n = 2, not 38. The Checks say
nothing about any earlier run of a program: each states only a size, a depth, and that the circuit
computes its function.

**Computed in this round.** I wrote the circuits of the routes as gate lists over B₂: one gate per
B₂ function, constants free, depth the longest chain of gates. Each was evaluated on all inputs.

| target | instances | size / depth built | stated bound | failures |
|---|---|---|---|---|
| 5.1 adder | n = 1, …, 6 | 2, 7, 12, 17, 22, 27 / 1, 3, 5, 7, 9, 11 | 5n − 3, 2n − 1 | 0 |
| 5.2 subtractor | n = 1, …, 6 | same as 5.1 | 5n − 3, 2n − 1 | 0 |
| 5.3 [x < y], [x ≤ y] | n = 1, …, 6 | 1, 5, 9, 13, 17, 21 / 1, 3, …, 11 (both) | 4n − 3, 2n − 1 | 0 |
| 5.4 equality | n = 1, …, 6 | 1, 3, 5, 7, 9, 11 / 1, 2, 3, 3, 4, 4 | 2n − 1, 1 + ⌈log₂ n⌉ | 0 |
| 6.1 product | all 1 ≤ a, b ≤ 4 | ab + (b − 1)(5a − 3) in every case | same | 0 |
| 6.2 restoring division | n = 1, …, 5 | 11, 38, 81, 140, 215 | 8n² + 3n | 0 (d ≥ 1); output (2^n − 1, x) at d = 0 |
| 7.1 lookup, w = 1 | n = 0, 1, 2, 3 | 0, 3, 9, 21 / 0, 2, 4, 6 | 3w(2^n − 1), 2n | 0 |
| 7.4 rational order | (a, b) = (1,1), (1,2), (2,1), (2,2) | 15, 63, 21, 81 | 2(Wb + (b − 1)(5W − 3)) + 4W − 3 | 0 on 9, 49, 49, 225 code pairs |
| 8.1 compare–exchange | w = 1, …, 5 | 5, 13, 21, 29, 37 / 3, 5, 7, 9, 11 | 8w − 3, 2w + 1 | 0 |

**Same pattern elsewhere.** I compared every filed Check that gives a number with the README.

- **Odd–even counts (§8).** The filed §8 Check also lists the odd–even counts 5, 19 and 63 for
  h = 2, 3 and 4, with depths 3, 6 and 10. 8.5 had only h = 2. Its Check now gives h = 2, 3 and 4
  for both networks. These counts also stand in the Checks of ComparisonSortingAndSelection §4.5.
  - I built both networks for h ≤ 4 and ran them on all inputs of zeros and ones: 0, 1, 5, 19, 63
    and 0, 1, 6, 24, 80 comparators, depth 0, 1, 3, 6, 10, all sorting.
  - At h = 10: 24,063 and 28,160 comparators, depth 55.
- **Already carried:**
  - §1's sizes 1, 4 and 10: the 2.1 Check, against 3·2^(n−1) − 2;
  - §6(a)'s 11, 33 and 67: the 6.1 Check;
  - the bitonic counts for h ≤ 4: the 8.4 Check;
  - §11's bound at n = 6: the 2.5 Check;
  - §9's case N = 1: 9.3.
- **Not numbers.** The other filed Checks report exhaustive or random runs: §4 (ii)–(iii), §6
  "(a) for all a, b ≤ 4", and the §§9–10 runs. The review asks that these not become claims of
  runs, so none was added.

## Adversarial pass on the added and changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 Check, n = 4 | all 256 inputs | 2 + 3·5 = 17 gates; carry depths 1, 3, 5, 7; s₃ has depth 6 < 7 | true; the top output is the deepest | Check added |
| 5.2 Check, n = 4 | all 256 inputs | 17 gates; borrow depth 7, d₃ depth 6; e.g. x = 1, y = 2 gives difference 15, borrow 1 | true | Check added (5.2 had none) |
| 5.3 Check, n = 4 | all 256 inputs, < and ≤ | 1 + 4·3 = 13 gates and depth 7 for both; ≤ starts from ¬x₀ ∨ y₀ | true | Check added |
| 5.4 Check, n = 4 | all 256 inputs | 4 XNOR gates + 3 AND gates = 7; depth 1 + 2 = 3 | true | Check added |
| 6.2 Check | n = 1, …, 5 | per step (5(n+1) − 3) + 1 + 3n = 8n + 3; n·(8n + 3) = 38, 81, 140 at n = 2, 3, 4. At d = 0 the borrow is never set, so q = 2^n − 1 and ρ = x | true. Without the negation it would be 8n + 2 per step, 36 at n = 2: the Check tells the two apart | Check added |
| 7.1 Check | n = 2, 3, w = 1 | 2^n − 1 = 3, 7 selectors; 9, 21 gates; depth 2n = 4, 6 | true | Check added |
| 7.4 Check | (a, b) = (1,1), (1,2), (2,1), (2,2) | W = 3, 4, 4, 5. 2·(3 + 0) + 9 = 15; 2·(8 + 17) + 13 = 63; 2·(4 + 0) + 13 = 21; 2·(10 + 22) + 17 = 81. Codes in lowest terms: 3, 7, 7, 15. All pairs ordered as in ℚ | true. b = 0 stays excluded (existing Check) | Check added |
| 8.1 Check | w = 1, …, 5 | (4w − 3) + 4w = 5, 13, 21, 29, 37; depth (2w − 1) + 2 = 3, 5, 7, 9, 11 | true; consistent with the one-bit Check (5 against 2) | Check added |
| 8.5 Check | h = 2, 3, 4, 10 | (h² − h + 4)·2^(h−2) − 1 = 5, 19, 63, 24,063; (h² + h)·2^(h−2) = 6, 24, 80, 28,160; h(h + 1)/2 = 3, 6, 10, 55 | true; agrees with the 8.4 Check and ComparisonSortingAndSelection §4.5 | Check extended |
| Summary, end goal | filed "Why it matters", first two sentences | 3 roadmaps it is written for; 3 + 1 roadmaps stating the end goals; "for the first, also" means NoPatchRuleByDiagonalization alone serves DivisorClassesOnSurfacesOverFiniteFields | nothing is asserted unconditionally; every named roadmap is the filed one | sentence added |

No statement, hypothesis or Lean name changed. The only object touched is the count of each route,
so beyond the rows above nothing needed recomputing. The 5.1 (n = 2) and 5.4 (n = 3) Checks agree
with the circuits built (7 gates and depth 3; 5 gates and depth 3), and so do the 6.1 values 1,
11, 33 and 67.

## Checks run

Dependency check (`gate --candidate … --only BooleanCircuitsAndBitArithmetic --order … --content …`),
exit 0:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

Section check (`gate --sections … --name BooleanCircuitsAndBitArithmetic --content …`), exit 0:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check printed an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Other checks:

- **Plan validator** (`validate_plan`): `[]`. Design summary: "10 layers, 45 targets, 73 tests, 1
  gap (1 for suppliers)", with 8 tests added this round. The gap is the bitonic record that local
  §§8.3–8.4 settle, unchanged.
- **`roadmaps resolve`** on the README: no cross-roadmap citations found nowhere, and no Lean names
  found nowhere.
- **Lean:** a design has no `Suggested.lean`, so no `#check` comparison was run.

## For the maintainer

- No id, heading, `*Needs:*` line or Lean name changed, so no citation by another roadmap is
  affected.
- The Summary now runs to about 720 words, counted by whitespace, because the filed end goal names
  seven roadmaps. Its other paragraphs are as they were.
- The Summary names ActivationOfProjectedProducts and ArithmeticTensorProductFormula as the filed
  text does. Downstream consumers still lists ArithmeticTensorProductFormula's Parts IV and VIII,
  and the NoPatchRuleByDiagonalization Parts. No downstream entry was added for
  ActivationOfProjectedProducts: the filed text gives no section of this roadmap that it takes.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5 (Check at n = 4) | 5.1–5.4 Checks | same: the filed counts and depths are restored as the exact sizes of the routes' circuits |
| §6 (Check: 38, 81, 140 for (b)) | 6.2 Check | same: restored, with the count of one step |
| §7 (Check: (a) 3, 9, 21; (vi) 15, 63, 21, 81) | 7.1 and 7.4 Checks | same: restored |
| §8 (Check: (a) 5, 13, 21, 29, 37; odd–even 5, 19, 63) | 8.1 and 8.5 Checks | same: restored |
| Why it matters for the library (end goal) | Summary, first two sentences; plan.json `summary` | reworded |

No other filed section was touched.

## Beyond the filed text

- In the restored Checks: the depths 3–11 at 8.1, depth 4 and 6 at 7.1, the number of codes
  (3, 7, 7, 15) at 7.4, and the count of one restoring step at 6.2.
- The Summary's name for each served result is a one-clause description of the filed "(zeros,
  rank, Ш)".

## Doubts about the filed text

None new. The doubts listed in the FIX~6 report about `shield` and `Coeff` stand unchanged.
