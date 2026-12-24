# FIX-DESIGN-ValuationsOfOrderedFields~2

Repair of the design after the review `REV-DESIGN-ValuationsOfOrderedFields` (one finding, F01; two
small corrections, C01 and C02; two format notes, N01 and N02). Every item was verified and applied.
Files changed: `packages/ValuationsOfOrderedFields/design/README.md` and
`packages/ValuationsOfOrderedFields/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old → new (README 1.1, first Check; the plan's test "convention witness"): "Under the reversed order
of ADH … positive value, and (a) would put the infinite elements in the valuation ring" → ADH's
standard valuation (reversed order) also has v(t) < v(1); under the unreversed order ADH starts from,
t has positive value and {x : v(x) ≥ 0} contains t, misses 1/t.

Verification. ADH §2.4, p. 84 (ADH lines 4624–4630): the classes are ordered by `[a] < [b]` when
`n|a| < |b|` for all n ≥ 1, so `[1] < [t]` in ℝ(t); the set of classes is then given the reversed
order to make the map a convex valuation (the standard valuation). The Example on p. 149 (ADH line
8144) repeats that the standard valuation takes values in the classes with the reverse ordering.
Hence for the book's valuation v(t) < v(1) = 0, the same sign as Mathlib's `ArchimedeanClass.mk_le_mk`
(`abs(1) ≤ 1·t` gives v(t) ≤ v(1); `t ≤ n·1` for no n gives v(t) ≠ v(1)). The old sentence was false,
and its clause about (a) was misdirected ((a) of 1.1 is the archimedean criterion). The plan's test
of 1.1 ("convention witness") is corrected in the same words.

Pattern. Searched the README and the plan for every statement of ADH's order or a reversal: the
Conventions ("The book ADH orders the classes the other way and reverses that order…") are correct
and unchanged; 1.1(c), its Check and the 2.2 route speak of Mathlib's `ValuationSubring.ValueGroup`,
whose reversal against Γ is correct (t ∉ O_fin puts the class of t above 1 there); the filed §1
parenthesis is correct. No other occurrence.

## C01 (small correction) — applied

Old → new (README, planned QuadraticFormInvariantsPartII §6.6, last Check; the plan's `gaps` entry
`qfi2-maximal-subfields-coefficient-fields`, its `detail`): "no subfield of ℚ_p is contained in ℤ_p"
→ the instance K = 𝔽_p(s)((t)), O = 𝔽_p(s)[[t]]: 𝔽_p(s^p + t) ⊆ O lies in a maximal C that is not a
coefficient field, and in no coefficient field, although 𝔽_p(s) is one.

Verification. The ℤ_p instance satisfies both clauses vacuously (no subfield of ℚ_p lies in ℤ_p), so
it tested §6.1's existence statement, not this section. The new instance: O is a complete discrete
valuation ring, hence henselian, with residue field 𝔽_p(s). For g ∈ 𝔽_p[X] nonzero, the residue of
g(s^p + t) is g(s^p) ≠ 0 (s is transcendental over 𝔽_p), so g(s^p + t) is a unit of O and
𝔽_p(s^p + t) ⊆ O. Zorn (the section's last clause, which uses no characteristic) gives a maximal C
containing it. A y ∈ C with residue s would make y^p and s^p + t two elements of C with residue s^p;
the residue map is injective on C, so y^p = s^p + t. But `(Σ a_n t^n)^p = Σ a_n^p t^(np)`, so every
p-th power in K is a Laurent series in t^p, while s^p + t has t-coefficient 1. So the implication
"maximal ⇒ coefficient field" and the last clause both fail in residue characteristic p; the
implication "coefficient field ⇒ maximal" still holds there (𝔽_p(s) is maximal), consistent with the
route. This is the reviewer's instance, recomputed.

## C02 (small correction) — applied

Old → new (README, `### From Mathlib`): "submodules over an ordered scalar field" → "submodules over
an archimedean ordered scalar ring".

Verification. Mathlib Algebra/Order/Module/Archimedean.lean, line 24, declares the scalars with
`[Ring K] [LinearOrder K] [IsOrderedRing K] [Archimedean K]`, and `FiniteArchimedeanClass.closedBall`
(line 74) and `ball` (line 69) are built under them. The hypothesis is needed: in ℝ(t) the closed
ball at the class of 1 is O_fin, and t·1 = t ∉ O_fin. Statement 2.3(b) itself asks only for
ℝ-subspaces when ℝ ⊆ K, which is right and unchanged. No other occurrence of the phrase.

## N01 (format note) — applied

Old → new (README, `### From Mathlib`): `Filter.Germ.coe_nonneg` listed under
Order/Filter/FilterProduct.lean → listed separately under Order/Filter/Germ/Basic.lean.

Verification. `theorem coe_nonneg` is at Mathlib Order/Filter/Germ/Basic.lean line 682;
`Filter.Germ.coe_pos` (line 72) and `Filter.Germ.const_lt_iff` (line 79) are in
Order/Filter/FilterProduct.lean. The plan names declarations without files, so it needs no change.

## N02 (format note) — applied

Old → new (README, Conventions, "Finite elements"): added "That declaration is a type, the type of
the valuation subring `(ArchimedeanClass.addValuation K).toValuation.valuationSubring`; where O_fin is
used as a `ValuationSubring K` (in 2.1(a)(iii), in 2.1(b)(iv), and as V = O_fin in the proof route of
2.2) it is that subring."

Verification. Mathlib Algebra/Order/Ring/StandardPart.lean lines 49–51: `def FiniteElement : Type _ :=
(addValuation K).toValuation.valuationSubring`, deriving its ring structure; `Valuation.valuationSubring`
is at RingTheory/Valuation/ValuationSubring.lean line 434, with membership `v x ≤ 1`
(`mem_valuationSubring_iff`, line 442), which for the multiplicative form of the natural valuation is
0 ≤ `ArchimedeanClass.mk x`, that is O_fin. The 2.2 route applies the overring correspondence to
V = O_fin (README, proof route of 2.2).

## Checks

Dependency check (after all edits):

    candidate: ValuationsOfOrderedFields is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 498 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (after all edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Plan validator (`lanes.design.validate_plan`): no problems; summary "design of
ValuationsOfOrderedFields: 4 layers, 11 targets, 38 tests, 2 gaps (2 for suppliers)", unchanged.

Lean: the design stage has no `Suggested.lean`; nothing was elaborated and no `#check @` comparison
applies. No Lean name was added or removed; the one new backticked expression in the README is
Mathlib's own definition body of `ArchimedeanClass.FiniteElement`.

Sources: no new source cited, `sources.toml` unchanged, no `needs-references.toml` request. The
ADH locators used in the evidence above (§2.4, p. 84; Example, p. 149) are those the README already
cites.

Ownership: no construction was added; the two planned supplier sections keep their statements,
suppliers and expected ids (§5.7 and §6.6).

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 convention Check, Mathlib order | ℝ(t), t above ℝ; x = 1, 2, t, 1/t | abs(1) ≤ 1·t so v(t) ≤ v(1); t ≤ n for no n so v(t) < 0; v(1) = v(2) = 0 (`mk_ratCast`); v(1/t) = −v(t) > 0 | true | F01 |
| 1.1 convention Check, ADH reversed order | ℝ(t) | ADH class order: n·1 < t for all n, so [1] < [t]; reversed: v(t) < v(1) | true; old sentence false | F01 |
| 1.1 convention Check, unreversed order | ℝ(t); x = t, 1/t, 0 | [1] ≤ [t] so t ∈ {[x] ≥ [1]}; n·(1/t) < 1 for all n so [1/t] < [1], 1/t ∉; O_fin has 1/t, not t; [0] is least, so 0 ∉ the set | the set is the reverse of O_fin | F01 |
| §6.6 Check, residue characteristic p | 𝔽_p(s)((t)), p = 2 and 3; g = X, X + 1 | residues s^p, s^p + 1, nonzero; t-coefficient of s^p + t is 1, of any p-th power 0 | maximal C ⊇ 𝔽_p(s^p + t) is no coefficient field; clause and converse fail | C01 |
| §6.6 forward implication in char p | 𝔽_p(s) ⊆ 𝔽_p(s)[[t]] | an E′ ⊇ 𝔽_p(s) in O maps injectively onto 𝔽_p(s), so E′ = 𝔽_p(s) | coefficient ⇒ maximal holds; route consistent | none |
| §6.6 old Check (ℤ_p) | ℚ_p, ℤ_p | 1/p ∉ ℤ_p, so no subfield in O; both clauses hold vacuously | tests nothing | C01 |
| closedBall contract | scalars ℝ, ℚ, ℝ(t) acting on K = ℝ(t), ball at the class of 1 | ℝ, ℚ archimedean: closed; scalar t: t·1 = t ∉ O_fin | archimedean scalars needed | C02 |
| O_fin as a `ValuationSubring` | ℝ(t); x = t, 1/t, 0 | mk t < 0: not a member; mk(1/t) > 0: member; mk 0 = ⊤: member | equals O_fin | N02 |

## Beyond the filed text

- The 1.1 convention Check and the Checks of the planned QuadraticFormInvariantsPartII §6.6 were
  design additions; this round corrects the first and replaces the last of the second.
- The Conventions clause naming O_fin as a `ValuationSubring K` is new (N02).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 Archimedean classes and the natural valuation | 1.1 | same as the design carried it; only the design-added convention Check changed (F01), the filed statements, Check and parenthesis on ADH's order are untouched |
| §2 Finite elements, infinitesimals, archimedean residue field, standard part | Conventions and 1.2 | same; a Conventions clause added on how O_fin is named as a valuation subring (N02) |
| §8 Fields of representatives (its Needs line: the addition to QuadraticFormInvariantsPartII §6.1) | planned QuadraticFormInvariantsPartII §6.6 | same statement and route; one design-added Check replaced (C01) |

## For the maintainer

- No name other roadmaps cite changed; no section was renumbered, added or removed.
- The reviewer's note that two other board designs may also plan a LocalFieldsRamificationPartII
  §5.7 stands as written there: the second to merge renumbers its addition and its citations.
