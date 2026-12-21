# FIX-RT-RankGapsOnThickCrossesPartII~1: repair of red-team round 1 (reviews ~1a and ~1b)

Files changed: `packages/RankGapsOnThickCrossesPartII/README.md` only. `Suggested.lean`,
`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are
unchanged.

## RT-RankGapsOnThickCrossesPartII~1b/F01 (P1) — applied

Citations of RankGapsOnThickCrosses §§0.2–0.8 now follow the text to the first part's head. (EB)
becomes its Convention (iii), whose facts are SchemeAndStackFoundations §2.11, that roadmap's Layer 2
section on étale direct images, and EtaleCohomologyFoundations §F.0.4. §0.3 becomes §2.1. §0.4
becomes AlgebraicModuliForArithmeticGeometry Layer 1 (regularity). §0.6 and §0.8 become
SchemeAndStackFoundations sections. The §0.11 remarks are dropped.

Verification. RankGapsOnThickCrosses at the head of its open pull request has no Layer 0 (its
headings run Conventions, Layers 1–7). Its Convention (iii) defines (EB) as facts of
SchemeAndStackFoundations §§2.11 and 2.26 and EtaleCohomologyFoundations §F.0.4, and its supplier
additions in the same pull request are SchemeAndStackFoundations "0.34 Frobenius on line bundles,
thickenings and fibres", "2.26 Étale direct images along integral morphisms: exactness, geometric
lifts and stalks" (whose *finite_pushforward_stalk* is the stalk clause), "2.28 Divisor sequences and
Euler characteristics along nilpotent ideals", and AlgebraicModuliForArithmeticGeometry "1.8
Regularity for an ample line bundle, with uniform constants" with (b) generation and (c) tensor rule.
I read each and checked that it states what is used (table below).

Every place changed:

| place | old | new |
|---|---|---|
| Conventions, *The first part* | "(EB)" names the facts of its §0.2 | names the facts of its Convention (iii), with their three homes and the stalk clause spelled out (the filed wording) |
| Conventions, *Marked geometric points* | RankGapsOnThickCrosses §0.3 | RankGapsOnThickCrosses §2.1 (C⁰ as the product of strict henselisations over geometric points with algebraically closed fields) |
| Conventions, *Section numbers*; Layer 0 opening | "RankGapsOnThickCrosses has a §0.11 of its own …" | dropped; "the numbers 0.1–0.12 are not used in this roadmap" |
| 0.13 opening; Scope (owns) | belongs in RankGapsOnThickCrosses Layer 0 beside §0.4 | belongs in AlgebraicModuliForArithmeticGeometry Layer 1, after its section on regularity for an ample line bundle |
| 0.13 route, *Needs*, Layer 0 Dependencies | §0.4(b), "Koszul step of §0.4", §0.4(c) | generation rule (b), the Koszul derivation written out (1b/C05), tensor rule (c); Needs: AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity …); SchemeAndStackFoundations §2.6 |
| 9.5 route, *Needs*, Dependencies | §0.6 (comparison only) | the comparison names SchemeAndStackFoundations Layer 2's section on divisor sequences; §0.6 leaves the Needs line, which holds prerequisites only |
| 13.2 *Needs*, Dependencies | §0.6 | SchemeAndStackFoundations Layer 2 (its section on divisor sequences and Euler characteristics along nilpotent ideals) |
| 14.2 (rows), *Needs*, Dependencies | §0.8 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres), clause (b) |
| 14.3 *Needs*, Dependencies | §0.2 | SchemeAndStackFoundations §2.11, its Layer 2 section on étale direct images along integral morphisms, EtaleCohomologyFoundations §F.0.4 |
| 15.1 route (i), *Needs*, Dependencies | §0.2 | stalk clause of (EB) (Conventions); Needs: SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) |
| 15.2 route, paragraph on [k : k^p] infinite, Check *The size of M*, *Needs*, Dependencies | §0.8(b), §0.8(c) | the Layer 0 section on Frobenius on line bundles, thickenings and fibres, clauses (b) and (c) |
| Scope, *Stated elsewhere* | — | the SchemeAndStackFoundations item lists the three sections; new items for AlgebraicModuliForArithmeticGeometry and EtaleCohomologyFoundations |
| Exact supplier contracts | §0.2, §0.3, §0.4, §0.6, §0.8 bullets under RankGapsOnThickCrosses | removed; Convention (iii) bullet; §2.1 described; new `From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry` and `From TauCetiRoadmap.EtaleCohomologyFoundations`; three new SchemeAndStackFoundations bullets |

How the repair departs from the reviewer's suggestion, and why. The reviewer asked for the numbers
(§0.34, §2.28, §1.8, and (EB) through §2.26) in the Dependencies paragraphs and the contracts. I
cite the first part's supplier sections by layer and title everywhere instead. (1) The first part's
§2.26 (étale direct images) and this package's own addition §2.26 (the two-lattice sequence) carry
the same number, as do their §§0.32–0.33 (1b/C02); a README that writes "SchemeAndStackFoundations
§2.26" for both is ambiguous, and the port's renumbering of this package's addition would carry the
(EB) citations with it. (2) Those ids are assigned only at the first part's port: two other open
pull requests add SchemeAndStackFoundations §§0.32, 0.33 and 2.26 too, so the first part's §0.34 and
§2.28 can still move. A title is stable. (3) On a `*Needs:*` line a number the supplier on main lacks
is a blocking UNRESOLVED (probe under 1a/C02). AlgebraicModuliForArithmeticGeometry §1.8 is cited the
same way, for (2) and (3).

Why 0.13 stays here rather than becoming an addition to AlgebraicModuliForArithmeticGeometry: an
addition is appended to the supplier as it is on main, and main's Layer 1 ends at §1.7a. It has no
L-regularity or bounds, which 0.13's statement uses. Those come from §1.8, which only the first
part's pull request adds. The unit would rest on a section its supplier lacks on main, so 0.13 is
stated here with the sentence saying where it belongs, as the reviewer proposed.

## RT-RankGapsOnThickCrossesPartII~1a/F01, RT-RankGapsOnThickCrossesPartII~1b/F02 (P2) — applied

Scope and ownership, *Comparison with the manuscript*: the bullets *Its Theorem 5.1 (p. 25)* and
*Its Corollary 7.2 (p. 38)* are rewritten in this roadmap's words, in my own wording rather than
either reviewer's. Every hypothesis, constant and locator is kept, and the arrays of display (5.1)
(p. 25), which the old bullet left implicit, are named.

Evidence. Against OAI26TCD lines 1315–1326 (Theorem 5.1) and 1991–1998 (Corollary 7.2) I counted
the longest common run of words (numbers and symbol letters counted as words). Before: 35 and 15.
After: 4 (the exponent `R^(2(q+1))`) and 5 (the locator "Theorem 3.11(i)–(iii)"). Clause by clause
against the source: (i)–(iii) of Theorem 3.11; P any power of q shared by the symbols; A ∈ ℤ_(>0),
C, δ > 0 independent of P; s → ∞, R powers of q, s/R → 0; d ≥ qAR; t large; display (2.1) (p. 9,
OAI26TCD line 411 under page 9), letters (3.2) (p. 19, line 1016 under page 19); workspace
O(R^(2(q+1))); one row per summand; ≥ 1 − Cs/R at ξ = 0, ≤ 1 − δ at ξ̄ ≠ 0. For the corollary:
geometry and bounds, an upper bound on (log dim M_t)/t, P in (ii), C_* > 0, polynomially bounded
thicknesses with d ≥ C_*·t⁴, (i)–(iv) incompatible, subexponential lists and block dimensions,
errors vanishing on one subspace of relative codimension ≤ η_t ≤ t^(−10) (Definition 2.3(iii),
p. 8).

## RT-RankGapsOnThickCrossesPartII~1a/C02 (correction) — disputed

The correction asks that the `*Needs:*` lines of 8.2, 8.5 and 15.1 cite this package's own additions
by number (SchemeAndStackFoundations §0.32, §2.26, §0.33) instead of in the layer form. The section
check reads SchemeAndStackFoundations as it is on main, where Layer 0 ends at §0.31 and Layer 2 at
§2.25. I tried it on a scratch copy, with 8.2's Needs line changed to `SchemeAndStackFoundations
§0.32`, and the check refused it:
`UNRESOLVED: … SchemeAndStackFoundations §0.32: not in the README` (`sections: 1 finding(s)`), which
blocks. The layer form is the one that passes. The numbers stay in the routes, the Dependencies
paragraphs, Scope and the contracts, where `additions.json` ties them to the units.

## Small corrections and notes

- **1a/C01, 1b/C01** (good pushes) — applied. I removed the Conventions sentence and the Scope
  bullet *Good pushes*. TwistedBundlesAndHermitianPencils at its open head has neither "good push"
  nor "push law". The rest of the Conventions bullet on pushes stays.
- **1a/C03** (Layer 0 numbering) — applied differently. The suggested sentence ("numbered after the
  eleven sections of RankGapsOnThickCrosses Layer 0") is now false, as that layer no longer exists
  (1b/F01). The bullet now says that the numbers 0.1–0.12 are not used here.
- **1a/C04, 1b/C04** (conic flag) — applied. The Examples of Layers 14 and 15 now cite
  "RankGapsOnThickCrosses Layer 1, Examples", where the conic flag on ℙ² over 𝔽̄_p with d = 4 and its
  Frobenius tilt are. 8.4 and the Layer 8 Examples already cite "§1.2, Checks", which is correct, and
  are unchanged.
- **1b/C03** (locator of 12.1) — applied. The locator changes from "Twist.lean (pair_twist,
  full_twist)" to "Pair.lean (pair_twist) and Full.lean (full_twist)". The cached Pair.lean has
  `pair_twist` at line 288 and Full.lean has `full_twist` at line 191; Twist.lean declares
  `unitShift`, `undo` and `twist` and neither lemma. No other locator names either lemma.
- **1b/C05** (Koszul step) — applied. The route of 0.13(i) now derives the surjectivity
  H⁰(L^d) ⊗ H⁰(F ⊗ L^t) → H⁰(F ⊗ L^(t+d)) for t ≥ b + Nd itself, from the exact and locally split
  Koszul complex of s_0, …, s_N twisted by F ⊗ L^(t+d), with C′ = max(Nd, N′(d + 1)). It cites only
  the stated rules (b) and (c) of the regularity section.
- **1b/N01** (Needs omissions) — applied. 9.5 gains 8.1 and 8.3. 14.2 gains RankGapsOnThickCrosses
  §2.5, the direct images behind pushes. 15.3 gains 15.8, the condition Ω. The Dependencies
  paragraphs follow, and there is no cycle (section check: 0 findings).
- **1a/N01, 1b/C02** (ids 0.32, 0.33 and 2.26 shared with other additions) — no change to the units.
  They keep main's next free ids, as the brief requires, and the second to merge renumbers. The README
  no longer writes any id of the first part's additions, so a renumbering of this package's units
  cannot carry a citation of the first part's sections with it (see 1b/F01).
- **1a/N02** (proposed names in italics) — no change, as the note asks for none.

## Checks

- Elaboration: `lake env lean packages/RankGapsOnThickCrossesPartII/Suggested.lean` (run from the
  content checkout) printed only `Suggested.lean:337:8: warning: declaration uses 'sorry'`
  (`detection_law`) and exited 0. The file is unchanged, and so are the README statements of
  Layers 10 and 12 that it states. I did not repeat the `#check @name` pass: the worker's
  `signatures.md` (27 declarations, none missing a binder) still describes the file.
- Dependency check: `depcheck: 69 roadmaps, 255 edges, 0 problem(s)`. There is no UPWARD or CYCLE
  line. The edge count rose from 253 because AlgebraicModuliForArithmeticGeometry (order 45) and
  EtaleCohomologyFoundations (order 56) are now named; both are on main.
- Section check: `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankTestsAndBlockApproximation
  (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)` and
  `sections: 0 finding(s) against 18fd259ddd45`. The check now reads RankGapsOnThickCrosses at its
  head, and every §1.x–§7.x citation resolves there.
- Citation resolver: one lead, the format example "RankGapsOnThickCrosses §k.n" in the Conventions,
  which is a placeholder and not a citation. No Lean name was flagged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses Convention (iii) | yes, at its head | yes | (EB): six clauses; "theorems, never hypotheses" |
| Conventions | RankGapsOnThickCrosses §2.1 | yes | yes | C⁰(X) = ∏ O^sh over geometric points with algebraically closed fields |
| 0.13 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity section) | yes, §1.8 at the first part's head | yes | L-regular at b, bounds; (b) for coherent M; (c) with M finite locally free, N coherent |
| 0.13 | SchemeAndStackFoundations §2.6 | yes, on main | yes | finiteness of H⁰ over A; Serre vanishing |
| 9.5 (comparison only) | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes, §2.28 at the first part's head | yes | 0 → M(−nD) → M → M|_(nD) → 0 |
| 13.2 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes | yes | 0 → M|_(bD) ⊗ O(−aD) → M → M|_(aD) → 0 on (a + b)D |
| 14.2 | RankGapsOnThickCrosses §2.5 | yes | yes | f_*[E] for f finite flat of constant rank, Y nonempty |
| 14.2 | SchemeAndStackFoundations Layer 0 (Frobenius on thickenings) | yes, §0.34 at the first part's head | yes | (b) F^(−1)(V(x^m)) = V(x^(m p^e)), cartesian |
| 14.3 | SchemeAndStackFoundations §2.11 | yes, on main | yes | `finite_pushforward_exact`; base change along integral maps |
| 14.3, 15.1 | SchemeAndStackFoundations Layer 2 (étale direct images) | yes, §2.26 at the first part's head | yes | *finite_pushforward_stalk* and the other (EB) clauses |
| 14.3 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | a universal homeomorphism induces an equivalence of étale sites, with `Sheaf.H` invariant |
| 15.2 | SchemeAndStackFoundations Layer 0 (Frobenius on thickenings) | yes | yes | (b) cartesian square; (c) fibre M_x/𝔪_x^[p^e]M_x, κ(x) through p^e-th powers |
| 14 and 15 Examples | RankGapsOnThickCrosses Layer 1, Examples | yes | yes | ℙ² over 𝔽̄_p, conics, d = 4, Frobenius over 𝔽 as the tilt |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.13(i), surjectivity for t ≥ b + Nd | ℙ¹, L = O(1), d = 1, sections x, y (N = 1), F = O, b = −1 | t = 0: H⁰(O(1)) ⊗ k → H⁰(O(1)) onto (2 = 2); t = −1: 0 → H⁰(O) = k, not onto | holds, and the bound is sharp | route written out |
| same | ℙ², L = O(1), d = 1, N = 2, F = O, b = −2 | needs H¹(O(t − 1)) = 0 (always) and H²(O(t − 2)) = 0 iff t ≥ 0; at t = −1, 0 → k not onto | holds, sharp | none |
| same | elliptic curve, L = O(P): d = 2 (h⁰ = 2, N = 1), d + 1 = 3 (h⁰ = 3, N′ = 2), F = O, b = 1 | C′ = max(2, 6) = 6; onto for t ≥ 3 | holds (a sufficient bound) | none |
| Koszul twist | term j of the Koszul complex of L^d twisted by F ⊗ L^(t+d) | (F ⊗ L^(t−(j−1)d))^(N+1 choose j); surjectivity needs H^i(F ⊗ L^(t−id)) = 0, 1 ≤ i ≤ N | as written | none |
| every n ≥ d(d − 1) is a sum of d's and (d + 1)'s | d = 2: 2, 3, 4, 5; d = 3: 6, 7, 8, 9, 10; 5 = d(d − 1) − 1 for d = 3 | representable; 5 is not | holds, threshold exact | none |
| 0.13(ii) via the tensor rule | M^∨ finite locally free regular at b, K coherent regular at C | M^∨ ⊗ K regular at b + C + C_⊗; the rule's hypotheses (first factor locally free) are met | holds | none |
| 0.13 Check (elliptic curve) | t = 1, 2; n = 2, 3 | h⁰(O(P)) = 1, vanishing at P; kernel O(−2P); H¹(O((n − 2)P)) = k at n = 2 and 0 at n = 3 | unchanged, holds | none |
| (EB) stalk clause, as stated in the Conventions | Spec ℂ → Spec ℝ, constant ℤ | stalk ℤ², one summand per lift | matches the supplier's section | none |
| 15.1(i) through the stalk clause; Check *Flatness* | Spec k → Spec k[ε]/(ε²) | one lift; the stalk is a field killed by ε, so it is not free over the strict henselisation | unchanged, holds | none |
| 14.2, Frobenius on D_(RqAp^e) → D_(RqA) | 𝔸¹, m = 1 | F^(−1)(V(t)) = V(t^p), not V(t) | clause (b) gives the map and the cartesian square | none |
| 15.2, fibre formula (c) | k = K(s), char 2, at a k-point of 𝔸²_k | O_x/(u², v²) over k through squares: basis s^a u^b v^c, 8 = 2²·2 = ρ_1 | holds | none |
| 15.2, [k : k^p] infinite | fibre ⊇ k acting through p-th powers | dimension ≥ [k : k^p] = ∞ | holds | none |
| 13.2 kernels K_r through divisor sequences | a = rA, b = (q − r)A on qA·D | 0 → O_((q−r)A·D)(−rA·D) → O_(qA·D) → O_(rA·D) → 0 | the supplier's sequence covers it | none |
| 9.5 comparison, D′ = g·{y = 0} on D_n | local ring at a mark k[[t]][x]/(x^n), y = unit·t | y is a nonzerodivisor, so D′ is effective Cartier | the comparison is meaningful | none |
| 9.5 needs 8.1 | π_1(t^(−1)·t) against π_1(t^(−1))·π_1(t) | 1 against 0 | (a) needs 8.1(b)'s order-≥-0 clause | 8.1 added |
| 15.3 needs 15.8 | Ω(D, δ, K, n) | defined in 15.8; 15.8 needs 9.4, 9.5, 14.2, 15.5 and 15.6, none of them 15.3 | no cycle | 15.8 added |
| Theorem 5.1 bullet | the source lines | longest shared run 35 → 4; 14 clauses matched | faithful | rewritten |
| Corollary 7.2 bullet | the source lines | longest shared run 15 → 5; 9 clauses matched | faithful | rewritten |
| Examples of Layers 14 and 15 | RankGapsOnThickCrosses Layer 1 Examples | d = 4, 8 marks, so Mark_4; Frobenius over 𝔽 with c_U = 1 | consistent | locator only |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Owned elsewhere ("the class (EB) of its Conventions (iii)") | Conventions, *The first part* | same: (EB) again names the facts of the first part's Convention (iii). The citation follows that text to the homes the first part now names |
| §9 | 9.5 | Needs line and route citation only; statement same |
| §13 (b) | 13.2 | Needs line only; statement same |
| §14 (b), (c) | 14.2, 14.3 | Needs lines and one route citation only; statements same |
| §15 (a) | 15.1 | corrected: FT4 (an earlier package round); the stalk-clause citation follows the filed "SSF §2.11 with the addition written in Part I" to the section that addition now is |
| §15 (b) | 15.2 | corrected: FT2 (an earlier package round); citations of Frobenius on thickenings moved to SchemeAndStackFoundations Layer 0 |
| §15 (c) | 15.3 | corrected: FT2 (an earlier package round); Needs adds 15.8 |
| §16 (a) | Scope, *Comparison with the manuscript* | reworded: the two results in this roadmap's words, every clause and locator kept |

## Beyond the filed text

- Two supplier roadmaps are now named: AlgebraicModuliForArithmeticGeometry (its Layer 1
  regularity section, for 0.13, which itself is beyond the filed text) and EtaleCohomologyFoundations
  §F.0.4 (one of the homes of (EB)).
- 0.13's route writes out the Koszul derivation of the multiplication surjectivity.

## Doubts about the filed text

None.

## For the maintainer

- The repaired citations use sections that RankGapsOnThickCrosses adds to SchemeAndStackFoundations
  and AlgebraicModuliForArithmeticGeometry in its own pull request. They are cited by title, which
  adds no dependency beyond the first part itself (merge order 169, before this roadmap at 521).
  Once the first part's port fixes the ids, the titles can be replaced by the numbers.
- No name another roadmap cites changed. No section id of this roadmap changed. 0.13 keeps its
  number. Nothing was added to or removed from `Suggested.lean`.
- Ownership against open pull requests: no new construction was added. The sections now cited are
  owned by the roadmaps named, as the first part's own scope says.
