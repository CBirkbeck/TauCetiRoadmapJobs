# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~3: repair of the design review, round 3

Files changed: `packages/BooleanCircuitsAndBitArithmetic/design/README.md` and
`packages/BooleanCircuitsAndBitArithmetic/design/plan.json`. `sources.toml` is unchanged, because
no source was added or relocated.

The review has two findings (F01, F02) and one format note (N01). All three hold. Nothing is
disputed.

## F01 (P2) — applied

What changed (the review's first repair):

- **Scope and ownership:** the NEXPNotSubsetPPoly "comparison" bullet → an ownership paragraph.
  The circuit, evaluation and size are owned here (1.1); NEXPNotSubsetPPoly is to take them from
  1.1, keeping slices, families and P/poly. A finite-basis consequence of 2.3 is added.
- **Downstream consumers:** a new NEXPNotSubsetPPoly entry (1.1, 2.3).
- **plan.json:** a matching `consumers` record.

The paragraph keeps the old content: NEXPNotSubsetPPoly's circuits are the one-output circuits of
1.1 and satisfy its Checks. The added sentence says why its lack of a basis does no harm: for finite
Ω and Ω′, over each of which every function has a circuit, 2.3 with c = max over ω ∈ Ω of C_Ω′(ω)
gives C_Ω′(f) ≤ c·C_Ω(f). NEXPNotSubsetPPoly is also removed from the "without citing this one"
bullet.

**Why this roadmap is the owner, and why the second repair was not taken.** The review's second
option was to place the carrier in NEXPNotSubsetPPoly and cite it here. That is not sound:

- Its Layer 1 is a special case: one output, no basis fixed, no depth, no least values. The objects
  of 1.1 cannot be built on it, so this roadmap would still need its own carrier, and there would
  be two carriers.
- That roadmap's final target is an open problem. It is not on main and not in the merge order.
  Citing it would hold this library roadmap behind it.

I searched by object (`roadmaps grep -i 'boolean circuit'` over main and the open heads, plus a
grep of the main READMEs and of the pinned Tau Ceti for "circuit"):

- Only NEXPNotSubsetPPoly plans Boolean circuits.
- On main, SatisfiabilityComplexity, BooleanFunctionAnalysis and CommunicationComplexity name
  circuits only as outside their scope.
- AlgebraicCircuitsAndValiantsClasses and Tau Ceti's `Computability/AlgebraicCircuit` use the
  semiring model, which is a different object.

**Outside this package.** Two steps of the review's repair cannot be done in this package's files:

- revising NEXPNotSubsetPPoly's Layer 1, on its own open pull request, so that it cites §1.1
  instead of defining circuits;
- ordering the two roadmaps so that this one merges first. NEXPNotSubsetPPoly is not in the merge
  order.

Both are listed for the maintainer below. The README now states the ownership timelessly, with no
reference to a pull request.

**Same pattern elsewhere.** ArithmeticTensorPricesPartII §8.1 also overlaps with this roadmap: its
derivability is §1.5 over B_max(4,w). Unlike NEXPNotSubsetPPoly, it is earlier in the merge order,
and its relation is stated for its own tensor theorems, so the comparison stays as it is. The review
verified it.

## F02 (P2) — applied

The Layer 5 introduction is corrected:

- Old: "For n = 0 every map below is constant or empty and needs no gate."
- New: "At width zero every output is a constant or an input, so no gate is needed; the adder with
  a carry bit c returns c (`BitVec.carry_zero`)."

`BitVec.carry_zero` is added to the Lean-core supplier contract. At the pinned toolchain it is at
Init/Data/BitVec/Bitblast.lean:187 and says `carry 0 x y c = c`.

I checked every other map of Layers 5 and 7 at width zero; they are listed in the table below. All
other zero-width statements in the README were rechecked: 2.1 at n = 0, 3.4 at T·#I = 0, and 7.1 at
n = 0. Each is a constant or an input, and each is already stated correctly. plan.json has no
Layer 5 introduction, so it needed no change.

## Small corrections and format notes

- **N01**, applied. In §1.2 the indices "π(1), …, π(p′)" became "π(0), …, π(p′−1)", to match
  π : Fin p′ → Fin p. Target 1.2 in plan.json is changed the same way. I also checked the other
  one-based lists (G_1…G_s, a_1…a_n, t_1…t_p, ν_(t,i)(1)…ν_(t,i)(d)). None is paired with a `Fin`
  type, so they stay as they are.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 5, width zero | 5.1 sum; 5.1 with carry c = 0, 1; 5.2; 5.3; 5.4; 5.5 at w = 0; 5.6 and 5.7 at m = 0 | sum: one output bit, constant 0. Carry: output = c, 0 for c = 0 and 1 for c = 1; this is the input c, with 0 gates, and `carry 0 x y c = c`. 5.2: (empty word, [0 < 0] = 0). 5.3: 0 and 1. 5.4: 1. 5.5: empty words and slt = 0. 5.6: one-bit word with toInt 0. 5.7: z₀ = t₀ = 0, code (0,0). | the old sentence fails only at the carry; the new one holds | sentence and contract |
| 1.2 indexing | p′ = 0; p′ = 2 with π = (1, 1) and f = (x ∧ y, x ⊕ y) | p′ = 0: the empty tuple. p′ = 2: g = (x ⊕ y, x ⊕ y), read at indices 0 and 1 = p′ − 1, both in Fin 2. The old π(p′) = π(2) lies outside Fin 2. | holds | notation |
| Scope: basis independence through 2.3 | Ω = {∧, ∨, ¬} with Ω′ = B₂, and the reverse; Ω infinite (every function of every arity); Ω′ = {∧, ∨} | Standard → B₂: c = 1, so C_B₂ ≤ C_std. B₂ → standard: c = 4 (from ⊕), and ⊕ gives 4 ≤ 4·1. Infinite Ω: every f has C_Ω ≤ 1, while 2.5 gives C_B₂(f) > 2^n/(2n), so no c exists and "finite" is needed. Ω′ = {∧, ∨}: C_Ω′(¬) = ⊤, so completeness is needed. | holds with both hypotheses | text |
| One-output circuits of 1.1 against NEXPNotSubsetPPoly's Checks | identity; ¬x over B₂; constant with n = 0; (x ∧ y, x ∧ y); a reference to a later gate | identity: 0 gates. ¬x: C = 1, being neither a constant nor a coordinate. Constant: 0 gates. Shared gate: 1 gate. Gate k reads only l < k, so a later reference is not a circuit. | holds | text kept |

## Checks run

Dependency check:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 65 roadmaps, 230 edges, 0 problem(s)

It shows no UPWARD and no CYCLE line.

Section check:

    sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:

- **Plan validator** (`validate_plan`): no problems. "design of BooleanCircuitsAndBitArithmetic:
  10 layers, 45 targets, 53 tests, 0 gaps".
- **Citations** (`roadmaps resolve` on the edited README): no cross-roadmap citation and no Lean
  name found nowhere. The tool did not check library names. I checked the one name added,
  `BitVec.carry_zero`, at the pinned toolchain (v4.37.0-rc1).
- **Lean**: a design has no `Suggested.lean`, so no `#check` comparison was run and nothing was
  elaborated.
- **Ownership against open pull requests**: checked for the Boolean circuit, as described under F01.
  NEXPNotSubsetPPoly was read at its open head with `roadmaps show`.

## For the maintainer

- **NEXPNotSubsetPPoly.** This README now says that NEXPNotSubsetPPoly is to take the Boolean
  circuit, its evaluation and its size from §1.1. NEXPNotSubsetPPoly's README, at its open head,
  still says in Layer 1 "Define and check finite Boolean circuits, their evaluation, size". To end
  the duplication:
  - that roadmap's pull request should change this to a citation of
    BooleanCircuitsAndBitArithmetic §1.1, keeping its slices, families and P/poly;
  - that roadmap should be placed after this one.

  NEXPNotSubsetPPoly is not in the merge order. No edit of this package can do either step.
- **No ids changed.** No section, layer or heading was renumbered or renamed. No name that other
  roadmaps cite was changed.
- **Text not acted on:** none was suspicious.
