# FIX-RT-BooleanCircuitsAndBitArithmetic~1: repair of red-team round 1 (passes a and b)

Three findings, all P2, settled in two sections, because RT~1a/F02 and RT~1b/F01 are the same defect.
The small corrections and format notes of both reviews are applied: one is applied in a different
form (RT~1b/C02) and none is disputed.

## RT-BooleanCircuitsAndBitArithmetic~1a/F01 (P2) — applied

The finding holds. Filed §7(b)(iv) gives the option code y ↦ (1, e(y)), ⊥ ↦ (0, 0^w) for w ≥ 1, and
the disjoint-union code as pairs of option codes with exactly one flag set, on w + w′ + 2 bits for
w, w′ ≥ 1. The 7.3 bullets stated other codes, and the filed codes appeared only in the source
parenthesis.

Old → new (packages/BooleanCircuitsAndBitArithmetic/README.md, 7.3): the bullets "Y ∪ {⊥}, coded by
(0, e(y)) …" and "disjoint union … 1 + max(w, w′) bits" → bullets that state the filed codes with
the filed hypotheses and bounds (c + w + 2; c + c′ + w + w′ + 7). The complemented-flag and tag
codes stay beside them with the same bounds. Also added: a route line taken from the filed route,
the parenthesis reworded (Codec.option and Codec.sum are now named as the codes the section states),
a Check that separates the two flag conventions, and an Examples entry. This also applies
RT~1b/C03, which asked for the same bullet.

## RT-BooleanCircuitsAndBitArithmetic~1a/F02, RT-BooleanCircuitsAndBitArithmetic~1b/F01 (P2) — applied

The finding holds. In 8.2 the set Y, its order and its code were fixed before the circuit. The
routes of 9.2 and 9.3 apply 8.2 to a record test that reads no datum. On the set of all records that
test is the strict test of no linear order: (0,0,0,0) and (0,0,0,1) are distinct and give 0 both
ways. So 8.2 as stated gave one circuit for each input, not one circuit for all inputs.

Old → new:
- Layer 8 opening: T, the test circuit, is now fixed first. The circuits of 8.1, 8.2 and 8.5 are
  built from T, w and the network alone.
- 8.1 and 8.2: "the map has a circuit … that computes it on Y × Y (Y^N)" → "there is a circuit, built
  from T (and c) alone, … that computes the map … for every coded linearly ordered set Y on which T
  computes the strict test; in particular, for each such Y …". The second clause keeps the filed
  form.
- 8.2 route: a sentence saying the circuit does not depend on Y.
- 8.5: "built from T alone as in 8.2".
- `exists_circuit_network_apply`: the binders `Y`, `[LinearOrder Y]`, `code` and the hypothesis
  `hT` now come after `∃ C` and the two bounds. The docstring changed with them.
- Module docstring bullet and Summary headline: one circuit for every order on which T is the
  strict test.
- 9.2 route: names the sets the circuit is applied to (the 2^h records of one input, whose
  positions are distinct). The gate count is itemised with two flag gates and four combining gates,
  which applies RT~1a/C02. "Padding records are constants" → "sources", which applies RT~1a/N02 and
  RT~1b/C04. A Check gives the instance from the finding.
- 9.3: the test is the numeral comparison of the L bits (position, key, flag), with 4L − 3 gates,
  and 8.2 is applied on the records of each input. §§5.3 and 8.2 were added to its Needs line and to
  the Dependencies paragraph.

Pattern search: 10.1 rests on 9.3 (both sorts) and needs no further change. 8.5 is repaired as
above. No other section applies 8.1 or 8.2 to a set chosen per input. All bounds are unchanged.

## Small corrections and format notes

- RT~1a/C01 and RT~1b/C01, applied.
  - The opening of Downstream consumers now says the entries are planned uses: what the filed
    target of each roadmap asks of this one.
  - The NEXPNotSubsetPPoly entry moved into the last entry, among the roadmaps that do not cite this
    one.
  - In Scope and ownership, "is to take them from 1.1" became a sentence of fact: that roadmap
    builds circuits of its own in its Layer 1. I read its head: Layer 1 has *Needs:* Mathlib only,
    and its Lean file has `Gate` with `op : Bool → Bool → Bool`.
  - "That roadmap fixes no basis" now holds for its README only, and the sentence says that its Lean
    gates are B₂ at the same sizes.
  - In the Summary, "which take" became "which are planned to take".
- RT~1b/C02, applied differently. Savage, Theorem 6.8.2 (savage1998 Chapter 6 extraction, lines
  1930–1935, 1974–1977 and 2020–2026) merges two sorted sequences by even/odd interleaving. Its
  counts are (k + 1)·2^k comparators and depth k + 1 on 2^(k+1) wires, the counts of 8.3. The
  sentence now says exactly this.
  - I did not adopt the suggested wording "obtained from these by permuting the inputs of one
    sequence". The figure permutes inputs only to show the recursion, and I did not verify that the
    two networks are equal up to a permutation.
- RT~1a/N01, applied: the first Check of 3.5 now says that the gate x₀ ⊕ x₁ is the output.
- RT~1b/N01, applied: "'Proved here' means that no published source states …" → "… is cited for …".
- RT~1b/N02, applied: "its §4.1", "its §4.5" and "its Layer 4" (8.3; Scope and ownership) now name
  ComparisonSortingAndSelection in full. The same pattern, "its §2.3", now reads
  PropositionalSatisfiability §2.3: this roadmap has a §2.3 of its own.
- RT~1b/N03, applied: S(h) is now defined in the opening of Layer 9. 9.2 and 9.3 write S = S(h).

The "For the human reviewers" sections were not acted on: the scope question, the ownership of the
circuit carrier against NEXPNotSubsetPPoly, the filed addition to ComparisonSortingAndSelection, and
the licence class of OAI26lib.

## Checks run

- Elaboration: `lake env lean packages/BooleanCircuitsAndBitArithmetic/Suggested.lean`, run from the
  content checkout. Exit 0. The only messages are 17 `declaration uses 'sorry'` warnings, one per
  theorem, as before.
- `#check @name` for `exists_circuit_network_apply` and the 16 other theorems: run in one scratch
  copy, elaborated once. The changed declaration elaborates to
  `∀ {w k e} (T : BoolCircuit (fullBasis 2) (w + w) 1), T.size ≤ k → T.depth ≤ e → ∀ {N} (c), ∃ C,
  C.size ≤ c.length * (k + 4 * w) ∧ C.depth ≤ c.depth * (max e 1 + 2) ∧ ∀ (Y : Type u_1)
  [LinearOrder Y] (code : Y → Fin w → Bool), (∀ u v, T.eval (Fin.append (code u) (code v)) 0 =
  decide (u < v)) → ∀ y, C.eval (flatten (code ∘ y)) = flatten (code ∘ c.apply y)`. This agrees
  with the README's 8.2. No other signature changed, and no section binder was lost.
- Dependency check: `depcheck: 70 roadmaps, 253 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:`
  line.
- Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- Nothing was changed in `additions.json`, `additions/`, `design/plan.json`, `metadata.toml` or
  `sources.toml`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3 option code (filed) | Y = {0,1} identity code (c = 0), w = 1; one-element Y = {(1,0)} with test u₀ ∧ ¬u₁ (c = 1), w = 2; empty Y (test 0) | valid words (0,0),(1,0),(1,1), test f ∨ ¬u, 1 ≤ 3 gates; valid (0,0,0),(1,1,0), route 1 + 1 + 3 = 5 = c + w + 2; only (0,0) valid, 3 gates | holds | stated, Check added |
| 7.3 complemented option code | Y = {0,1}, w = 1; w = 0 | valid (0,0),(0,1),(1,0), rejects (1,1); w = 0: test flag ∨ T, 1 ≤ c + 2 | holds | kept beside |
| 7.3 disjoint-union code (filed) | Y = Y′ = {0,1}, w = w′ = 1, c = c′ = 0; injectivity | 4 of 16 words valid: (1,0,0,0),(1,1,0,0),(0,0,1,0),(0,0,1,1); route 3 + 3 + 3 = 9 = c + c′ + w + w′ + 7; flags separate the parts | holds | stated, Check added |
| 7.3 tag code | w = 2, w′ = 1; w = w′ = 0 | test ≤ c + c′ + \|w − w′\| + 3 = c + c′ + 4 ≤ c + c′ + 10; on 1 bit ≤ 3 ≤ 7 | holds | kept beside |
| 8.1 uniform | T = ¬u ∧ v (k = e = 1, w = 1) on Y = {0,1} and on Y = {1} | (1,0) ↦ a = 1, min = 1 ⊕ 1 = 0, max = 0 ⊕ 1 = 1; (1,1) ↦ (1,1); 1 + 4 = 5 gates, depth 3 for both Y | holds, one circuit | restated |
| 8.2 uniform | network (0,1) with the T above on Y = {0,1} and Y = {0}; N = 0; w = 0; T constant 0 with \|Y\| ≤ 1 | same 5-gate circuit for both Y; empty circuit; 0 outputs; identity computed | holds | restated, Lean reordered |
| 8.2, Lean | `#check` | Y, order, code and hT behind `∃ C`, universe `u_1` | agrees with README | done |
| 9.2 route, test count | general; N = 2, w_k = w_d = 1, h = 1 | k + (2w_k − 1) + (4h − 3) + 2 + 4 = k + 2w_k + 4h + 2; 1 + 1 + 1 + 2 + 4 = 9 | holds | itemised |
| 9.2 Check (uniformity witness) | records (0,0,0,0),(0,0,0,1); inputs κ = (0,0) with δ = (0,0) and δ = (1,0) | test 0 both ways on the pair; records of each input (0,0,0,δ₀),(0,0,1,0): test 1 one way, 0 the other | holds | Check added |
| 9.3 route | per-comparator count; N = 4, w_k = w_d = 1 | (4L − 3) + 4(L + w_d) = 8L + 4w_d − 3; L = 4: 33; 6·33 = 198, 5·33 = 165 | holds | sentence added |
| S(h) moved to the opening of Layer 9 | h = 0, …, 4 | 0, 1, 5, 19, 63 (agree with 8.5's Check) | holds | moved |
| 9.3 Check (unchanged) | k = 4w_k − 3 | difference (6w_k + 4h − 1 + 4L + 4w_d) − (4L + 4w_k + 4h + 4w_d + 1) = 2w_k − 2 | holds | none |
| Savage sentence (8.4) | Theorem 6.8.2 with n = 2^k | n(log n + 1) = (k + 1)·2^k, depth k + 1; 8.3 with h = k + 1: h·2^(h−1), depth h | equal counts, different network | reworded |
| NEXP sentence | its Lean `Gate.op : Bool → Bool → Bool` | a unary ω of B₂ is a binary op ignoring one argument: same number of gates | holds | reworded |

## Filed text

| filed section | where | status |
|---|---|---|
| §3 | 3.5 | same; only the wording of a Check changed (the output is named) |
| §7 | 7.1–7.4 | reworded. 7.3 now states the filed option and disjoint-union codes of §7(b)(iv), with the filed hypotheses (w ≥ 1; w, w′ ≥ 1) and bounds (c + w + 2; c + c′ + w + w′ + 7). The complemented-flag and tag codes stand beside them. |
| §8 | 8.1, 8.2, 8.5 (and 8.3, 8.4 for the addition) | reworded. §8(a) and §8(b) are now stated with one circuit, built from the test circuit, for every coded order on which it is the strict test. The filed form, a circuit for a given Y, is said to follow ("in particular") in the same sentence. |
| §9 | 9.2, 9.3 | same statements. The routes now name the sets 8.2 is applied to, as the filed route (c) does ("the triples … are pairwise distinct"). S(h) is defined in the opening of the layer. |
| Relation to the tree (NEXPNotSubsetPPoly) | Scope and ownership, Downstream consumers | reworded as fact: that roadmap builds its own circuits, and they are the one-output circuits of 1.1, as the filed text says |
| Why it matters (end goal) | Summary | same end goal. "Take" → "are planned to take". |

## Beyond the filed text

- 7.3: the route line and the Check that separates the two flag conventions. The complemented and
  tag codes were already there.
- 8.1, 8.2, 8.5: the uniform form, one circuit for every coded order with the same test circuit.
- 9.2: a Check with the uniformity witness. 9.3: a sentence on the record test and the added needs
  §§5.3 and 8.2.

## Doubts about the filed text

- none

## For the maintainer

- `exists_circuit_network_apply` keeps its name, but its quantifier order changed. A consumer that
  applies it now proves the hypothesis on Y after obtaining the circuit. No roadmap on main or at an
  open head cites this name.
- Ownership against open pull requests: I read NEXPNotSubsetPPoly at its head. Its circuits are its
  own, and this roadmap no longer says what that roadmap will do. Which of the two owns the circuit
  carrier is still the question listed for the human reviewers.
