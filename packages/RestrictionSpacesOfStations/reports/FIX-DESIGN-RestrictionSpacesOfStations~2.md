# Report: FIX-DESIGN-RestrictionSpacesOfStations~2

Repair of the design after REV-DESIGN-RestrictionSpacesOfStations (round 2, board pull request #45063, head 1cfda7c). Files changed: `packages/RestrictionSpacesOfStations/design/README.md` and `packages/RestrictionSpacesOfStations/design/plan.json`. `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — not actionable in this package: it asks for a decision on the order of acceptance (the designs of HyperfiniteLengthCategories and its Parts II and III accepted and placed in the merge order before this roadmap), which no edit of this package can make

The finding's facts hold. HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartIII still have only `filed.md`, `target.md` and a triage report on the board. HyperfiniteLengthCategoriesPartII has a board design under review (branch `chris-x63/DESIGN-HyperfiniteLengthCategoriesPartII`, c84f4eb). None of the three is in `ORDER.txt`, on content main, or in `roadmaps list`. The review itself says the smallest change is one of order and that a human decides it.

Evidence:
- README as written, with bare citations: `sections: 0 finding(s)`.
- Scratch copy with the 62 citations signed: `sections: 62 finding(s)`, every one of them `UNRESOLVED: … no roadmap has that name` (10 for Part I, 13 for Part II, 39 for Part III).

So signing now would trade a hidden edge for 62 blocking lines. The Conventions sentence that states the bare form stays (now for three roadmaps, see F02). I checked the mathematics of these citations again at the Part II design head: 1.1, 1.2(c)–(d), 2.6, 2.7, 3.9(c) and 4.12(a) state what 1.7, 2.9, 3.12 and 5.17–5.19 use.

## F02 (P2) — applied

SimultaneousArithmeticRealizationPartII now adds its folder in open pull request #8905 (31ebd7a); §1.1(a)–(e) and §1.2(d) there state what 4.14(b), (e), 4.15(a)–(c) and 4.16(b) use. Old → new: `SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2` → `SimultaneousArithmeticRealizationPartII §§1.1 and 1.2` on the Needs lines of 4.14 and 4.15, `§1.1` on 4.16, and the same in Layer 4's Dependencies. The Conventions now write "these three roadmaps" for the bare form, and SimultaneousArithmeticRealizationPartII is listed with the roadmaps that are signed everywhere. Result: the section check reads it at #8905, and `supplier_edges` keeps the same five lines.

## F03 (P2) — applied

Verified. In OAI26lib RC/Flow/Rebate.lean, `gap_zero`, `gap_mono`, `gap_nonneg`, `gap_prod`, `gap_block`, `gap_map_inj`, `gap_change`, `charge_change` and `gap_grade` stand under `variable [Laws F]` (line 53 of the extraction); only `gap_le_of_dom` carries `omit [Laws F] in` (line 116). PressureLawsAndTaggedPacketsPartV §1.2 opens "Let F satisfy the flow laws".

The review's instance also checks out: in a flow with every cost 1, gap_m(x, 0) = 0 ≠ 1 = ent x.

Old → new:
- (c) "gap_m(x, 0) = ent x; …" → "Under the flow laws: gap_m(x, 0) = ent x; …", keeping the preorder comparison's parenthesis ("needs no flow law: … monotonicity of sums in the preorder of SimultaneousArithmeticRealizationPartII §1.1(b), which that section proves for every flow").
- (d) "For x full and m ≥ 1" → "Under the flow laws, for x full and m ≥ 1".
- (a) gains a sentence saying that rank and ent are those of PressureLawsAndTaggedPacketsPartV §1.2, defined there under the flow laws.

The same pattern elsewhere: the 4.14 Checks "Point decks" and "The gap at zero", the 4.15 Checks "S = 0 gives the zero height" and "Point decks", and the Layer 4 Examples now say "under the flow laws". The other Layer 4 clauses already carried the hypothesis: 4.14(b), 4.15(b) and 4.16(b) say it, and 4.14(e) and 4.15(c) ask for a good flow, which includes the laws (SimultaneousArithmeticRealizationPartII §1.1(d)). The plan's 4.14 statement and tests follow.

## F04 (P2) — applied

Old → new:
- 1.1(c) (the laws of N) and 1.4(b) (coordinates against conjugates, regular representation) → new sections **1.20 The row-sum size of a matrix over a number field** and **1.21 Coordinates in a basis against conjugates; the regular representation**. They sit at the end of Layer 1 with the next free minor ids. Each has its definition, statement, route, Needs line, status, Checks, and the sentence on where it belongs.
- 1.1(c) and 1.4(b) are now one line each citing 1.20 and 1.21, so citations of §1 and §4 still reach them.
- Needs: 1.1 needs §1.20; 1.4 needs §1.21; 1.21 needs §1.20.
- Plan: target ids 1.1c → 1.20 and 1.4b → 1.21, moved to the end of layer 1. The two `gaps` entries now have `section` 1.20 and 1.21, with `neededBy` updated to match.

Other places repaired:
- Conventions (numbering, formal statements) and the Layer 1 opening, Examples and Dependencies;
- the 1.3 locator ("variant of the row-sum size of 1.20");
- Downstream consumers (InterpolationAtRetainedPlaces);
- Scope and ownership;
- the plan's `consumers` entry.

## C01 (small correction) — applied

The Check of 1.4 "The factor 2 in the last bound is needed" is now "A constant 1 fails in the Hartley step". It adds that √2 would do, since (Re z + Im z)² ≤ 2|z|². The filed factor 2 in 1.4(a) stays: it is true, only weaker. The plan test `har_exceeds_abs` follows.

## C02 (small correction) — applied

The regular-representation bullet (now in 1.21) says that R is Mathlib's `Algebra.leftMulMatrix`, an injective ℚ-algebra map, with the (j, k) entry the j-th coordinate of a·ω_k. This matches `Algebra.leftMulMatrix_eq_repr_mul` (Mathlib LinearAlgebra/Matrix/ToLin.lean, `leftMulMatrix b x i j = b.repr (x * b j) i`) and `Algebra.leftMulMatrix_injective`. The bullet states only the entry bound and the integrality criterion. The route no longer rebuilds the homomorphism. `Algebra.leftMulMatrix_eq_repr_mul` is added to the Needs line of 1.21 and to the Mathlib contract.

## C03 (small correction) — applied

The 2.9 comparison sentence is now in my own words: "where lengths scale by the width of a bar under reduction and splitting a bar at an interior point yields a short exact sequence whose subobject is the later part; here the later part is ρ_t(U)". It is accurate for both sources: OAI26BSD line 2460 (p. 51), and OAI26TSF lines 7964–7966 (p. 160), where 0 → V[b, c] → V[a, c] → V[a, b] → 0.

## C04 (small correction) — applied

2.9's Needs line now ends "and, for the classical comparison and the Checks only, ClassicalArithmeticCompletion §§3.4 and 3.41 and ClassicalArithmeticCompletion Layer 3 (…, the section this roadmap adds at the end of that layer)". The Layer 2 Dependencies say the same.

I kept it as one sentence on purpose. A first try with a second sentence dropped the ClassicalArithmeticCompletion edge of that line (`depgraph.supplier_edges` reads only the first sentence), so the items would no longer be read as needs at all.

## N01 (format note) — applied

"The filed text" is reworded in all four places:
- Conventions: "the other parts of the family call it house" (RestrictionSpacesOfStationsPartIII's filing writes "house(x) (Part I §1)").
- 1.1 and 1.4: the paragraphs moved into 1.20 and 1.21, which now read "It belongs, as an addition, with …".
- Scope and ownership: "that belong, as additions, with …".

## Checks

`gate --sections` (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
    sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`gate --candidate … --only RestrictionSpacesOfStations`:

    candidate: RestrictionSpacesOfStations is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartII (the intake inserts it when its design is accepted)
    depcheck: 134 roadmaps, 663 edges, 0 problem(s)

No UPWARD or CYCLE line.

Other checks:
- `validate_plan`: `[]`. `design_summary`: "design of RestrictionSpacesOfStations: 5 layers, 21 targets, 56 tests, 3 gaps (3 for suppliers)".
- `depgraph.sign_problems`: `[]`. `supplier_edges`, before → after: the same seven suppliers, with the same line counts (ClassicalArithmeticCompletion 4, HyperfiniteLengthCategories 5, PartII 13, PartIII 14, PressureLawsAndTaggedPackets 6, PressureLawsAndTaggedPacketsPartV 4, SimultaneousArithmeticRealizationPartII 5).
- `roadmaps resolve`: the same four leads as before. HyperfiniteLengthCategories I–III have no roadmap (F01), and ClassicalArithmeticCompletion §3.68 is the planned addition. Lean names found nowhere: none. I checked `Algebra.leftMulMatrix_eq_repr_mul` at the pin by hand (namespace `Algebra`, ToLin.lean line 1051).
- A design has no `Suggested.lean`, so there was no elaboration or `#check` pass.
- Ownership: the statements of 1.20 and 1.21 are unchanged in substance. `roadmaps grep --readme-only` for the row-sum size, `leftMulMatrix` and the conjugate comparison finds only uses of Mathlib's `leftMulMatrix` as a tool (ClassicalArithmeticCompletion companion matrices, ArithmeticGaussianGeometriesPartII λ_b, EffectiveDiophantineMethods characteristic polynomials). No roadmap states either result, so this roadmap stays the owner.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.20 N(1) = 1 on a nonempty index set | I = J = ∅; I = {∗} | no rows: N(1) = 0; one row (1): N(1) = 1 | hypothesis needed | Check added |
| 1.20 row sums, not column sums | (1, i)ᵀ and (1, i) over ℚ(i) | N = max(1, 1) = 1; N = 1 + 1 = 2; column sums give 2 and 1 | separates the ℓ¹ variant | Check added |
| 1.20 N(xA) ≤ H(x)N(A); N((x)) = H(x) | x = 0; x = 1 + i, A = (1) | 0 ≤ 0; N((1 + i)) = √2 = H(1 + i) | holds | none |
| 1.20 product with empty inner index | A of size I × ∅, B of size ∅ × J | AB = 0, N = 0 ≤ N(A)N(B) = 0 | holds | none |
| 1.21 Ω invertible, bounds | ℚ(i), ω = (1, i) | det Ω = −2i; Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]]; ‖Ω‖_∞ = 2, ‖Ω⁻¹‖_∞ = 1; x = 3 + 2i: max \|σx\| = √13 = 3.606 ≤ 2·3, max c = 3 ≤ 1·3.606 | holds | none |
| 1.21 regular representation convention | R(i) in (1, i); Mathlib `leftMulMatrix_eq_repr_mul` | i·1 = i → column (0, 1); i·i = −1 → column (−1, 0); R(i) = [[0, −1], [1, 0]]; bound 1·2·1 = 2 ≥ 1 | holds, same convention | C02 |
| 1.21 integrality iff a·Λ ⊆ Λ | Λ = ℤ[i], a = i/2 | R(i/2) = [[0, −1/2], [1/2, 0]] not integral; (i/2)·1 ∉ ℤ[i] | holds both ways | none |
| 1.4 Hartley constant | x = 1 + i | har_id = 2, \|σx\| = 1.414; 2 ≤ √2·1.414 = 2 (√2 is sharp here); 2 ≤ 2·1.414 | constant 1 false, √2 and 2 true | C01 |
| 4.14(c) gap_m(x, 0) = ent x | flow with all costs 1; under the laws | 2·1 − 1 − 1 = 0 ≠ 1; under the laws 2ent x − ent x − ent 0 = ent x since ent 0 = 0 (PressureLawsAndTaggedPacketsPartV §1.2(d)) | needs the laws | F03 |
| 4.14(c) preorder comparison with no laws | flow with all costs 1 | every x ≤ y (ent ≡ 1); gap ≡ 0; 0 ≤ 0 | holds, consistent with `omit [Laws F]` | parenthesis kept |
| 4.14(c) preorder comparison, general | y ≤ z, ent z ≤ ent y | m·y ≤ m·z and x + m·y ≤ x + m·z by SimultaneousArithmeticRealizationPartII §1.1(b) (every flow); 2ent(x + my) − ent y ≤ 2ent(x + mz) − ent z | holds | none |
| 4.14(d) | x = y full | gap_m(x, x) = 2ent((m + 1)x) − 2ent x ≥ 0; charge ≤ charge + mass·gap | holds under the laws | F03 |
| 4.15 Check S = 0 | quote through y = 0 | needs gap_m(x, 0) = ent x and h ≥ 0 (budgets ≥ 0 only under the laws, SimultaneousArithmeticRealizationPartII §1.1(a)) | needs the laws | wording |
| 2.9 Needs | clauses (a)–(d) and their routes | routes use 2.8, HyperfiniteLengthCategoriesPartII 3.9, HyperfiniteLengthCategoriesPartIII 3.9/3.12/3.14 only; ClassicalArithmeticCompletion appears only in the classical paragraph and Checks | marking correct | C04 |

## For the maintainer

- **HyperfiniteLengthCategories I–III.** Once their designs are accepted and placed before this roadmap, sign the 62 bare citations and drop the Conventions sentence on the bare form.
- **HyperfiniteLengthCategoriesPartII's Layer 0.** That roadmap's board design (c84f4eb) now states Part I's facts in its own Layer 0. If that is accepted as their home, the citations of HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7 and 4.9–4.11 would become HyperfiniteLengthCategoriesPartII §§0.4, 0.5, 0.6, 0.7 and 0.9–0.11 (same subjects: internal types, transfer, internal maps, hyper arithmetic, legality).
- **New ids, none removed.** 1.20 and 1.21 are new. 1.1(c) and 1.4(b) remain as recalls, so the family's citations of §1 and §4 (InterpolationAtRetainedPlaces Parts II–V, RestrictionSpacesOfStationsPartII) still land. Plan target ids 1.1c and 1.4b are renamed to 1.20 and 1.21.
- **SimultaneousArithmeticRealizationPartII.** It is now a signed dependency, read at #8905.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 addition (row-sum size N(A)) | 1.20; recalled by 1.1(c) | moved (F04): a section of its own at the end of Layer 1, statement unchanged |
| §4 addition (coordinates against conjugates; regular representation) | 1.21; recalled by 1.4(b) | moved (F04); the regular representation is cited to Mathlib `Algebra.leftMulMatrix` (C02); its bound and integrality criterion are unchanged |
| §4 (kits) | 1.4 | reworded: one Check retitled (C01); statement unchanged |
| §9 Needs (ClassicalArithmeticCompletion §§3.4, 3.41 and the addition) | 2.9 Needs | same citations, marked as used by the classical comparison and the Checks only (C04) |
| §14(a) | 4.14(a) | reworded: adds that rank and ent are those of PressureLawsAndTaggedPacketsPartV §1.2, defined there under the flow laws (F03) |
| §14(c) | 4.14(c) | corrected: F03. Filed: "(c) gap_m(x, 0) = ent x; …; gap_m(x, y) ≤ gap_m(x, z) when y ≤ z and ent z ≤ ent y (no laws needed); …". Now: "(c) Under the flow laws: gap_m(x, 0) = ent x; …", the preorder comparison keeping its "needs no flow law" parenthesis |
| §14(d) | 4.14(d) | corrected: F03. Filed: "(d) For x full and m ≥ 1: …". Now: "(d) Under the flow laws, for x full and m ≥ 1: …" |
| §§14–16 Needs (SAR-II §§1–2) | 4.14–4.16 Needs, Layer 4 Dependencies | same: SimultaneousArithmeticRealizationPartII §§1.1 and 1.2, now with the section sign (F02) |
| Notation (house) | Conventions, words with other meanings | reworded (N01) |

## Beyond the filed text

- Two Checks of 1.20: rows, not columns; the identity on an empty index set.
- The Layer 1 Examples entries for 1.20 and 1.21.
- The Mathlib citation `Algebra.leftMulMatrix_eq_repr_mul`.

## Doubts about the filed text

- §14(c)–(d) omit the flow laws that every clause except the preorder comparison needs (F03). They are corrected above.
