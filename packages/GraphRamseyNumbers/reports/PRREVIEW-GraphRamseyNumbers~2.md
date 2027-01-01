# Review of GraphRamseyNumbers (pull request #10880 at 65fb60b)
**Verdict:** accepted

**Summary.** All three previous findings are repaired, and the roadmap is ready for human approval. The path argument now maximises over the shared vertex, Burr’s bound includes the size hypothesis, and the conventions distinguish the two ways the infimum can be zero. There is one nonblocking correction to the pull request description and no format notes. The Lean Pool licence comparison and the comparison with Radziszowski’s survey remain for human review.

## C01 — The description omits the range of the disjoint-triangle formula.

The Contents bullet ends with “and `R(mK₃, nK₃) = 3n + 2m`.” At `m = n = 1` this gives 5, whereas `R(K₃, K₃) = 6`. Append “for `1 ≤ m ≤ n` and `n ≥ 2`” as in the README, lines 19–20 and 312–314, and `Suggested.lean`, line 232.

## Previous findings

- R01 — repaired: §7.1, lines 409–412, maximises over all shared vertices and path pairs and gives the fixed-centre counterexample.
- R02 — repaired: the Summary, line 14, requires connected `H` with `|H| ≥ s(G)`. Section 1.2, lines 202–203, tests the missing hypothesis on `K_{3,3}` against `K₁`.
- R03 — repaired: Conventions, lines 48–51, restrict the equivalence to finite families of finite targets and give zero separately when no order works.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions and §0.1 | No colours, one empty target, one infinite clique | No colours give false, false, true at orders 0, 1, 2. Empty target gives minimum 0. Infinite clique gives infimum of ∅ = 0. | Numbers 2, 0, 0 | R03 repaired |
| §0.1 target containment | One colour, P₃ ⊑ K₄, orders 3 and 4 | Larger target gives false, true. Smaller gives true, true. | Implication holds only in the stated direction in general | New argument |
| §0.2 existence and transfer | One colour, P₃, hosts of orders 2, 3, 4 | Complete comparison gives 3. Copies on hosts number zero at 2 and exist at 3 and 4. | Exactly 3 ≤ host order | Uses §§0.1, 0.3 |
| §0.4 monotonicity | K₂ ⊑ K₃ in one colour, then every colour in ℕ | One colour gives 2 ≤ 3. Distinct colours per edge avoid all triangles, giving 2 > 0 for infinitely many colours. | Finite colours essential | Hypothesis restored |
| §0.4 relabelling | Swap K₂ and K₄ | Both orders give 4. With no edges in the K₂ colour, the other colour must contain K₄. | 4 = 4 | Same number |
| §0.6 single edge | P₃ and K₂ | All first colour avoids both at 2. At 3 the first colour is complete or the second has an edge. | 3 = 3 | Sanity check |
| §0.6 edgeless target | K̄₃ against K₃, then K̄₁ | With K₃ the minimum is 3. With K̄₁ it is 1 = min(3,1). | Edge hypothesis separates 3 from 1 | Sanity check |
| Summary and §1.1 | K₃ against P₃, then empty first target | 2·2 + 1 = 5 = R. Empty target gives 0 versus the natural-number bound 1. | Empty case excluded | Range restored |
| Summary and §1.2 | `K_{3,3}` against K₁ and K₃ against P₃ | Classes 3,3 give 3 > 1 in the excluded case. Classes 1,1,1 give 5 = R in the second. | Size condition works | R02 repaired |
| Summary and §2.2 | P₃ against Kₘ for m = 0,1,3 | R = 0,1,5. Natural-number expression gives 1,1,5. At m = 3 the neighbourhood threshold is 2·1 + 1 = 3. | Agreement for m ≥ 1 | §0.5 supplies symmetry |
| Summary and §4.2 | m = 1, n = 1,2 | Exhaustion gives 6 and 8. Formula gives 5 and 8. | First pair excluded | C01 |
| §5.2 equality | All labelled graphs of orders 0 through 6 | Equality counts 1,1,0,0,0,12,0. At 0 both sides vanish. At 5 the 12 labelled pentagons have degree 2. | Gap equals 3∑ᵥ(2dᵥ−n+1)² | Criterion restricted to n ≥ 1 |
| §7.1 maximum | Star on four vertices, centre p and leaves a,b,c | At p maximum coverage is 3. Paths pa and abc meet at a and cover 4. For P₃,P₃ the bound gives 3 ≤ 4. | Global maximum covers all four | R01 repaired |
| §7.2 induction | (m,n) = (4,5), (4,4) | Long colour needs 4 or 3 vertices before extension, leaving 2 outside. Exhaustion gives 6,5 = n + 2 − 1. | Colour 1 before extension, allowing swap on diagonal | Route corrected |
| §8.2 even cycles | C₄ against C₆ | Clique parts 5 and 1 avoid both on 6. Exhaustion forces a copy at 7 = 6 − 1 + 2. | 7 = 7 | Route named |
| §8.3 mixed parity | C₄ against C₅ and C₇ | Exhaustion gives 7 and 8. Maxima are max(6,7) = 7 and max(8,7) = 8. | Both branches attained | Route named |

The rows for untouched statements stand as in the previous review of `0843323`.

- Source locators checked in Gerencsér–Gyárfás, four in all. Theorem 1, its induction and conditions (i)–(iii) are on p. 168. The extremal example and footnote 1 are on p. 169.
- Pinned Mathlib, 11 declarations in `Order/Lattice/Nat.lean` 64 and `Combinatorics/SimpleGraph/` files `Copy.lean` 244, 257, 478, `Clique.lean` 395, `Coloring/EdgeLabeling.lean` 68, 139, 177, 207, `Coloring/Vertex.lean` 96 and `CycleGraph.lean` 174.
- Pinned Tau Ceti, eight declarations in `Combinatorics/Ramsey/Basic.lean` 75, 86–87, 227, 286, 323, `Ramsey/SmallValues.lean` 106 and `SimpleGraph/Coloring/EdgeLabeling.lean` 94, 100.
- Five ownership references resolved, including StructuralRamseyAndTopologicalDynamics §2.4. Zero cross-roadmap citations in changed needs lines. The three apparent missing names are local theorems at lines 62, 135 and 159.
- All automatic checks passed, including the targeted build and supplier-gap check. Zero fingerprint transitions. No edits outside the three declared folders. Metadata gives `math.CO` and `core = true`.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)` and `sections: 0 finding(s) against 01816cc5e2fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean elaborated with only 36 `sorry` warnings. Compared 45 `#check @` types with the README, no lost binders. None of the 36 theorems closed by `rfl`, `simp` or `infer_instance`. The §0.1 implication elaborated by containment transitivity without finiteness.
- Filed text: none found.

Overlap check: read RamseyNumbers, LovaszLocalLemma, GraphColouring, PerfectAndChordalGraphs and BipartiteSpectralInequalities. RamseyNumbers owns complete targets, LovaszLocalLemma the local-lemma bounds and Mathlib the graph carriers. GraphRamseyNumbers owns containment monotonicity for arbitrary target families.

Source independence: changed passages only. Compared five passages in §§7.1–7.2 with one source, Gerencsér–Gyárfás, with no copied prose or material. DS1 has the largest share, 16 of 21 section, theorem or page citations counting repetitions. DS1 was inaccessible. No layer changed order or scope, so arrangement was not rechecked.

Research link: the targets are the exact graph Ramsey values recorded in Radziszowski's survey (EJC DS1): Chvátal 1977, Burr 1981 (goodness), Cockayne–Lorimer 1975, Gerencsér–Gyárfás 1967, Rosta 1973 and Faudree–Schelp 1974, Rousseau–Sheehan 1978; rests on the README's references and the one paper read.

Scope: mainstream mathematics — Gerencsér–Gyárfás, Ann. Univ. Sci. Budapest 10 (1967), read; Cockayne–Lorimer, J. Aust. Math. Soc. 19 and Canad. Math. Bull. 18 (1975), Chvátal, J. Graph Theory 1 (1977), Radziszowski, Electron. J. Combin. DS1: venues confirmed by DOI resolution to the publishers; author's Lean Pool libraries carry no headline.

## Filed text

Filed text: none found.

## Not verifiable

- DS1 revision 18, especially §§1, 4.1.1, 5.1, 5.5, 5.15 and 5.18. The sources service could not classify the journal host. The reported omission in §5.15 remains unconfirmed.
- Károlyi–Rosta, coverage of all three cycle cases. The sources service classified the DOI as paywalled.
- Chvátal 1977, p. 93, and Goodman 1959. Both publishers returned HTTP 403. The equality criterion follows directly from §5.1.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalisations" names the Lean Pool libraries `FiniteRamsey`, `RamseyReservoir` and `GoodmanSupersaturation` (Apache 2.0), which the description calls the author's own; they were not opened, so `Suggested.lean` was not compared with them.
- Not tested: DS1 carries the largest share of the locators (16 of 21 including the repeated citation in References) and could not be read; wording and arrangement were not compared with it.
