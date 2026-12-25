# Review of ValuationsOfOrderedFields (pull request #8690 at 9d03372)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The head is the one the previous review read, so I recomputed every statement, Check and Lean headline afresh, and all hold on the instances tried. The ADH locators and the descriptions of the OpenAI library files match the texts, and the two supplier sections state what 2.2 and 3.3 use. There are two small corrections (a file attribution in the supplier contracts, still open from the previous round, and the pull request description's account of its changes outside the folder) and one format note. Nothing is left for a human to decide.

## C01 — The supplier-contract bullet on the balls gives one file for declarations that live in two

In `## Exact supplier contracts`, From Mathlib, the third bullet (lines 897–899) attributes all four declarations to Algebra/Order/Module/Archimedean.lean. That file defines `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball` (in its `FiniteArchimedeanClass` namespace). `ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` and their membership lemmas are the additive forms of `MulArchimedeanClass.closedBallSubgroup` and `ballSubgroup` in Algebra/Order/Archimedean/Class.lean, where the junk value ⊥ at ⊤ is also proved. A reader who opens the named file does not find them. Name both files: Class.lean for the two subgroups, Module/Archimedean.lean for the two submodules. The previous review raised this; the text is unchanged.

## C02 — The description says nothing changes outside the folder beyond new README sections, but four files change

The description's validation sentence ends by saying that the diff outside the roadmap folder has 0 paths, and its paragraph on supplier additions says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". At this head the diff outside the roadmap folder has four paths: the README and the `Suggested.lean` of LocalFieldsRamificationPartII and of QuadraticFormInvariantsPartII. Each Lean file gains one theorem after its namespace (`exists_orderIso_convexSubgroup_overring`, `bijective_residue_iff_maximal`), and the first also gains the import of `TauCeti.Algebra.Order.Group.ConvexSubgroup`.

Text that would be right: "Supplier additions: LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6, new sections at the end of a layer, each with its Lean statement in that roadmap's `Suggested.lean` (and, in the first, the Tau Ceti import it needs); nothing else in those folders changes", and, in the validation sentence, "outside the roadmap folder the diff changes only those four files".

## N01 — The two supplier sections add no entry to their roadmaps' own lists

LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6 cite the book of Aschenbrenner, van den Dries and van der Hoeven inline, in full. Neither roadmap's `## References` lists it, and neither `## Downstream consumers` names ValuationsOfOrderedFields as the user of the new section. One line in each list would let a reader of those roadmaps find the source and the consumer. Raised in the previous round; unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a)–(c) and the convention witness | ℝ(t), t above ℝ; ℚ(t); ℝ | v(t) < 0 = v(1) < v(1/t); Γ(ℚ(t)) = ℤ·v(t), not divisible; t ∉ O_fin so [t] > [1] in Mathlib's value group | holds; reversal correct | none |
| 1.2(a)(b) | ℝ(t); ℚ(t); x infinite | st(t)·st(1/t) = 0 ≠ 1; k_fin(ℚ(t)) = ℚ; `stdPart_eq_zero` is st x = 0 ⇔ mk x ≠ 0, so kernel on O_fin is m_fin | holds | none |
| 2.1(a)–(e) | ℤ_(p) ⊆ ℚ; ℝ(t); A = K | p ≥ 1 in m; an order on 𝔽_p forces π(1) = 0; A = K: m = {0}, identity monotone only for the given order | holds | none |
| 2.2(a)–(d) | ℝ(t,w) lex; 2ℤ·v(t) ⊆ Γ(ℝ(t)); archimedean K | three convex subgroups ↔ O_fin ⊊ P_t ⊊ K; k_Δ = ℝ(t̄), value group ℤ = Δ; 2ℤ·v(t) gives K, as Γ does | holds; convexity needed | none |
| 2.3(a)–(d) | g = 0, 1/2, t; R = 0; y = 0 in (d) | P_0 = P_(1/2) = O_fin; min(v(g),0) = v(s_g) in both cases; O(0) = o(0) = {0}, no 1; x ≺_g 0 never | holds | none |
| 3.1 | ℚ with ℤ_(p); real algebraic numbers over ℤ_(p) | value group ℤ, not divisible; v(p^(1/n)) = 1/n | holds | none |
| 3.2(a)(b)(d) | real closure of ℚ(t), f = X² − (2+t); ℚ(s), s = √2 + ε; ℝ[x]_(x) | f(a + eδ) > \|f(a)\|/2 > 0 > f(a − eδ); b − a = t/(b+a) < t/√2; X² − 2 rootless in ℚ(s); x ≥ 1 in m | holds; each hypothesis needed | none |
| 3.3(a)–(e) | ℚ(s) ↪ ℝ((t)); ℚ((t)); real closure of ℝ(t) with r + t; A = K | valuation ring ℚ[s]_(s²−2), k = ℚ(√2), only maximal subfield ℚ; ℚ only subfield of ℚ[[t]]; C′ ∋ r + t, C′ ≠ ℝ; A = K gives C = K | holds | none |
| 3.4 | principal U; ℚ along nonprincipal U; ℝ along hyperfilter | principal: K₀; ℚ^U semireal, no √2; `IsRealClosed ℝ` is an instance, `IsRealClosed Hyperreal` is not found by instance search | holds; not in library | none |
| 4.1(a)(b) | archimedean K; ℝ(t); ℝ(t,w); g = 3/2, 1/2 | one class; [2] < [t]; classes ⊤ > mk(0,1) > mk(1,0) against [2] < [t] < [w]; s_(3/2) = s_(1/2) = 2 | holds; order-reversing | none |
| 4.2(a)–(c) | ℝ; principal U; hyperreal (n), (n^⌈log₂n⌉), (2ⁿ); t = s_g^(N+1) | ℝ fails on X − n; k·log₂n < ⌈log₂n⌉log₂n and k⌈log₂n⌉log₂n < n eventually; tⁿ = s_g^(n(N+1)) < s_h | holds | none |
| `exists_orderIso_convexSubgroup_convexSubring` | Δ = ⊥, ⊤; x = 0 | v x ≤ 1 ⇔ mk x ≥ 0 ⇔ x finite; ⊤ gives K; v 0 = 0 ≤ δ | matches 2.2(a)(b) | none |
| `ordConnected_of_henselianLocalRing` | O = K; ℝ[x]_(x) ⊆ ℝ(x) | (r₀ − r₁)² = 1 − 4a > 0 for ±a, so \|a\| < 1/4; ℝ[x]_(x) has x ≥ 1 in m | true; one-tactic probe fails | none |
| `tfae_ordConnected_henselian_isSemireal_isRealClosed` | O = K; ℤ_(p)-type ring of real algebraics | O = K: all four hold; residue characteristic p: all four fail | consistent; probe fails | none |
| `maximal_subfield_isFieldOfRepresentatives` | A = K; monotone clause with c > c′ | C = K, nonunits {0}, c = x; 0 < c − c′ ≤ (c − x) + (y − c′) ∈ m forces c − c′ ∈ m | true; matches 3.3(b); probe fails | none |
| `isRealClosed_germ`, `hasPropertyS_germ` | principal U; Hyperreal | `Tendsto n (pure i₀) atTop` false; largest k ≤ n(i) with P_k(i) ≠ ∅ gives a common solution | true; probes fail | none |
| `GrowthLE`, `exists_growthLT_between` | parse; totality; Hyperreal instance | elaborates as `(max 2 \|h\|) ^ n`; totality proved with n = 1 in a probe; statement for `Hyperreal` elaborates | true; probe fails | none |
| LocalFieldsRamificationPartII §5.7 | ℚ_p((t)) composite; V = K; even powers of \|p\| | three overrings ↔ 1, {(0,k)}, ℤ²; maximal ideal {\|x\| < Δ}; non-convex subgroup gives ℚ, as the whole group | true; elaborates | none |
| QuadraticFormInvariantsPartII §6.6 | ℚ((t)); ℚ[x]_(x²−2); 𝔽_p(s)[[t]] | ℚ maximal and a coefficient field; ℚ maximal, residue ℚ(√2); y^p = s^p + t impossible | true; both hypotheses needed; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RealRootCountingAndIsolation §1.1 | main | yes | IVP ⇔ real closed, with p(a)p(b) < 0; unique order |
| 2.2 | LocalFieldsRamificationPartII §5.1 | main | yes | composites, convex kernel of Γ_U → Γ_V |
| 2.2 | LocalFieldsRamificationPartII §5.7 | this pull request | yes | overrings ↔ convex subgroups, units, maximal ideal |
| 3.2 | RealRootCountingAndIsolation §1.1 | main | yes | used in (d) |
| 3.3 | RealRootCountingAndIsolation §1.1 | main | yes | equivalence of the two hypotheses |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main | yes | coefficient fields are algebraically closed in K |
| 3.3 | QuadraticFormInvariantsPartII §6.6 | this pull request | yes | maximal ⇔ coefficient field, henselian, residue characteristic 0 |
| 4.2 | SaturationAndQuantifierElimination §0.1 | main | yes | finitely satisfiable partial types over < κ parameters are realised |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | its open pull request, head bab5dad | yes | diagonal choice for any filter with n → ∞ |

- Source locators checked at the text: ADH (arXiv v7; printed page = file page − 18, read from the running heads): §2.4 pp. 83–85, Lemmas 3.1.4–3.1.5 p. 98, Proposition 3.3.8 and Lemma 3.3.9 pp. 117–118, §3.4 p. 134, Theorem 3.5.4 and Proposition 3.5.7(ii) p. 147, Lemmas 3.5.10–3.5.11 p. 148, p. 149 (convex valuations, Example, Lemma 3.5.14), Theorem 3.5.16 and Corollary 3.5.17 p. 150, Theorem B.7.7 p. 646: all exact. OAI26lib: seven files read at the commit the manifest records (Trop/Defs, Trop/Basic, NSA/StdPart, Scale, Coefficient, Residue, Between); the README's descriptions in 1.2, 2.3, 3.3, 4.1(c) and 4.2 match each.
- Library declarations opened at the pins: Mathlib Algebra/Order/Archimedean/Class.lean, Order/Ring/Archimedean.lean, Order/Ring/StandardPart.lean, Order/Module/Archimedean.lean, FieldTheory/IsRealClosed/Basic.lean and Real.lean, Order/Filter/FilterProduct.lean, Analysis/Real/Hyperreal.lean; Tau Ceti Algebra/Order/Group/ConvexSubgroup.lean, RingTheory/Valuation/Coarsen.lean, Composite/ValueGroup.lean, FieldTheory/RealClosure/IVT.lean, ModelTheory/Saturation/Basic.lean. Every name of the supplier contracts sampled exists as described (C01 aside). No overring–convex-subgroup isomorphism, maximal-subfield theorem or real closed germ instance exists at the pins.
- Cross-roadmap citations resolved: the nine of the table, and the comparisons MetricUltraproductsOfNormedRings Conventions, §§3.6 and 5.3, SaturationAndQuantifierElimination §0.4, AxKochenErshov Layer 4, NonstandardExtensionsAndTransfer §§0.13 and 4.7(c), UniformQuantifierEliminationForRealClosedFields, Completed/RealAlgebraicGeometry Layer 1.
- Automatic checks: all passed at this head. Dependency check, rerun: `depcheck: 123 roadmaps, 561 edges, 0 problem(s)`. Section check, rerun: `sections: 0 finding(s) against 15e52f010100`, with MetricUltraproductsOfNormedRings read at bab5dad. Metadata `math.AC`, `core = true`: correct.
- Elaboration: `Suggested.lean` gives seven `sorry` warnings and nothing else; the two supplier `Suggested.lean` files elaborate with `sorry` only. The nine elaborated types match the README statements, no binder lost. One-tactic probes (`infer_instance`, `rfl`, `simp`, `simp_all` with the two definitions unfolded) fail on all seven theorems.
- Downstream use: density of scales in the hyperreals, 5 clauses: field → Mathlib `Hyperreal`; countable incompleteness → Conventions; (S) → 4.2(b) `hasPropertyS_germ`; growth preorder → 4.1 `GrowthLE`; density → 4.2(c) `exists_growthLT_between`.
- Downstream use: fields of representatives at a scale, 7 clauses: K real closed → 3.4; P_g convex → 2.3(a); m_g maximal → 2.3(a); order on k_g → 2.1(d); maximal C exists → 3.3(a); π bijective on C → 3.3(b) through QuadraticFormInvariantsPartII §6.6 and 3.2(a); ρ monotone → 3.3(b). Convexity of m_g, 2 clauses: P_g convex → 2.3(a); maximal ideal convex → 2.1(b)(ii). The uniqueness clause of 3.3(b) for a convex `ValuationSubring Hyperreal` elaborates in a probe.
- Filed text: 10 sections compared; departures: none. Filed §6(a) is carried in the Conventions as a citation; the filed addition to QuadraticFormInvariantsPartII §6.1 is carried as its new §6.6; the filed MetricUltraproductsOfNormedRings §§3(d), 6 and 7 follow that text to its §§3.6, 5.1 and 5.3.

Overlap check: read NonstandardExtensionsAndTransfer, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AxKochenErshov, GaloisCharacterizationOfPadicallyClosedFields and PadicallyClosedFields. Convex subrings and their ordered residue fields: owned here; NonstandardExtensionsAndTransfer §0.13 states them in a section of its own and says they belong to this roadmap, which is earlier in the merge order. Property (S) of ultrapowers: owned here (NonstandardExtensionsAndTransfer §4.7(c) is a comparison). Diagonal choice, finite part of ultraproducts, saturation for norm conditions: MetricUltraproductsOfNormedRings (cited or compared). Lifting of residue fields: AxKochenErshov Layer 4 and QuadraticFormInvariantsPartII §6.1 (compared). GaloisCharacterizationOfPadicallyClosedFields uses "henselian valuation rings are convex" as a route remark in its §3.3 and states no such target. The other two share nothing.

Source independence: 16 passages compared with 2 sources (ADH, OAI26lib), none shared beyond formulas the mathematics forces; largest share ADH, 11 of 19 citation clauses; contents compared with ADH (Chapters 2–3, Appendix B): independent. Sections 2.2, 2.3 and Layer 4 have no counterpart there, and the layer order is forced by the *Needs:* lines of 2.1, 3.2 and 4.1.

Research link: Layers 2–3 are the theory of convex valuations of ordered and real closed fields in Aschenbrenner–van den Dries–van der Hoeven (2017), §3.5 with Proposition 3.3.8, the basis of real closed valued fields. Layer 4 puts in general form the density of scales of the OpenAI collection (2026). Rests on ADH and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the density of growth classes under property (S), which the OpenAI collection carries for its hyperreal field (NSA/Between.lean, read). The other headlines are in ADH, Annals of Mathematics Studies 195, Princeton University Press, 2017 (as its arXiv record gives; arXiv copy read). Field: algebra. No cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
