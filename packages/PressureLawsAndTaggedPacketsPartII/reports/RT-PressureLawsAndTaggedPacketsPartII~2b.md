<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-8006875433 -->
Red team round 2 pass b (claude) of 4e16140

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (11 files of the formal library, 4 places of the manuscript), none shared beyond formulas, standard terms and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8, read in this order in the text): independent, the three layers being the dependency order cost class → product formula → costs, which the needs lines force; the library is a set of Lean files with no table of contents.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026, unrefereed); 2.8 rests on the transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and on OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, commit 25d68c0, files opened) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted; no finding, no small correction, and three format notes, none blocking. All eight remarks of round 1 are settled at this head (seven repaired or needing nothing, one format note disputed with a reason that holds), and no repair introduced an error. The full pass was run again: every statement of 1.1–3.12, the four theorems and three definitions of `Suggested.lean` and the unit added to AmenableGroups were recomputed, and the definitions were set beside the formal library's files.

Source independence: 15 passages compared with 2 sources (11 files of the formal library, 4 places of the manuscript), none shared beyond formulas, standard terms and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8, read in this order in the text): independent, the three layers being the dependency order cost class → product formula → costs, which the needs lines force; the library is a set of Lean files with no table of contents.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026, unrefereed); 2.8 rests on the transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and on OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, commit 25d68c0, files opened) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

## Earlier remarks, one by one

Round 1 raised no finding. Its small corrections and format notes at this head:

| Remark of round 1 | State | Witness at this head |
| --- | --- | --- |
| pass a, C01: the kernel step of 2.8(b) used the number of embeddings K → ℂ_p over a prime without a reason | repaired | route of 2.8(b), *The kernel* (README line 423): "some x ∈ O_K has v_𝔭(x) = 1 and v_𝔮(x) = 0 at every other prime 𝔮 over p … hence p^(−m/e_𝔭) = p^(−f_𝔭) and m = e_𝔭·f_𝔭". Recomputed below on ℚ(i) at 2, 3 and 5; the three Mathlib names exist at the pin with the stated content. |
| pass a, N01: docstring wrote the threshold ambiguously | repaired | module docstring of `Suggested.lean`, line 19: "the number of places times `log (16 ^ (2 n_K))`", which is the hypothesis `Real.log ((16 : ℝ) ^ (2 * Module.finrank ℚ K))` of the theorem. |
| pass a, N02: three Checks point forward to sections outside their needs lines | disputed, settled | The three pointers (1.1 Check to 1.13; 2.6 Check to 1.4 and 2.7; 1.3 Status to 3.11) stand outside the `*Needs:*` paragraphs and create no cycle; the reason holds, and it is not raised again. |
| pass b, C01: the first roadmap of the family describes another "Part II" | repaired | Boundaries, line 658: "The Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the family's parts in another way …". True at that roadmap's open head (its lines 1307 and 1345–1347), and PressureLawsAndTaggedPacketsPartXI says the same of the two groupings. |
| pass b, C02: three supplier sections named in the text stood in no contract | repaired | contract lines "named …; not used" for ArithmeticTensorProductFormulaPartII §§1.1 and 7.4, ConvexAnalysisAndDuality §3.2, and four more of the same kind (PressureLawsAndTaggedPackets §§1.9 and 2.10, ArithmeticTensorProductFormula §3.3, ArithmeticTensorPricesPartII §2.2). All seven headings exist where cited. |
| pass b, C03: the route through AmenableGroups §9.7 was confined to (b) | repaired | 1.4, line 188: "(b) and (c), first route. Apply AmenableGroups §9.7 … to the nonempty commutative semigroup M"; the sentence after the needs line, the Status, the Layer 1 Dependencies and the contract line agree. |
| pass b, N01: the needs line of 1.4 names the added section by layer and in words | nothing to do before the port | line 191 still reads "AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)"; the supplier on main has 9.1–9.6, so 9.7 is the id the unit takes. |
| pass b, N02: the Check *A constant round* omitted the condition that makes its card a card | repaired | 2.7, line 391: "a card of such rounds, with scores sc(t) bounded above for large t". With sc(t) = t the play is unbounded along every representative (t → ∞), so the condition is needed; with it the last condition of a card holds. |

No repair introduced an error: the added reason in 2.8(b), the Boundaries bullet, the seven contract lines and the relabelled routes of 1.4 were each recomputed or opened (table below).

## Findings

None.

## N01 — The needs line of 3.11 does not list 1.13, which clause (c) is stated with

Clause (c) of 3.11 (line 554) is stated "for every scene S with modular prices (1.13)", while the `*Needs:*` line (577) reaches 1.13 only through 2.9. No cycle and no wrong order results; listing 1.13 beside 2.9, in the needs line and in the Layer 3 Dependencies, would make the line match the statement.

## N02 — The sixth difference of 3.12 places the free operations in Definition 3.56

Definition 3.56 of OAI26RHE is the tap profile; the free operations, with the appeal to linear programming duality, are the numbered list that follows it on the same page (OAI26RHE lines 9105–9111, p. 177). "The free operations stated after Definition 3.56 (p. 177)" would send a reader to the right paragraph.

## N03 — The unit added to AmenableGroups is written additively, where that roadmap's groups are multiplicative

AmenableGroups states its groups multiplicatively (Convention 1) and reads an additive group through `Multiplicative` (§6.3). The new 9.7 is stated for an additive commutative semigroup, which is the form 1.4 uses. The statement is equally general either way; the supplier's own form would be multiplicative with the additive form beside it. Offered, not required.

## The adversarial pass: declarations and targets, with the values computed

Context of `Suggested.lean`: one namespace, no `variable` or `include` line, so every binder stands in its own signature; the elaborated types the worker recorded were compared with the README and no binder is lost.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsMean` / mean of 1.4 | I = ∅; I = {1, 2}; E = evaluation at a point; E = 0 | ∅: the constants 0 and 1 are one function, so E 1 = 1 fails for every linear E. {1, 2}: E = λ·ev₁ + (1 − λ)·ev₂, monotone iff λ ∈ [0, 1]. E = 0 fails E 1 = 1. E(c) = c·E(1) = c | the definition fixes the object; nonemptiness follows | none |
| `exists_isMean_of_tests` / 1.4(a) | 𝒯 = {0}; 𝒯 = {0, −1, −2, …}; I = ∅; 𝒯 with unbounded members | {0}: any mean. Constants ≤ 0: −1 has upper bound −1 < 0, hypothesis fails, and E(−1) = −1 < 0 for every mean. I = ∅: at f = 0, b = −1 the premise ∀ i, 0 ≤ −1 is vacuous and 0 ≤ −1 false, so the hypothesis fails. Bounded members are closed under addition, sup f is an upper bound, so ArithmeticTensorPricesPartII §4.1 applies as cited | true; README and Lean agree | none |
| `exists_isMean_add_invariant` / 1.4(b), (c) | ℕ; positive integers; ∅; the two-element semigroup x + y = y | ℕ: E(δ₀) = E(δ₀(· + 1)) = E(0) = 0 and δ_k(· + k) = δ₀, so E(δ_k) = 0. Positive integers: no neutral element, statement applies. ∅: excluded by `Nonempty`. x + y = y: f(· + a) is the constant f(a), invariance would give f(u) = f(w), false for the indicator of {u}: not commutative, excluded. Second route: the average of Σ_k (g_k(· + a_k) − g_k) over N^n points telescopes to ≥ −Σ_k 2C_k/N | true; (b) is the case of (c) | none |
| `PadicEmbedding` | K = ℚ, p = 3 twice; ℚ(i) at 3 | ℚ has one ring map into ℂ₃, and the primality field is a proposition, so a `Finset` holds the 3-adic place once. ℚ(i) has two ring maps into ℂ₃ with the same absolute value and they are distinct terms, as the Conventions say | the carrier is the README's finite place | none |
| `AdmittedAt` | ψ = 0; ψ(z) = Re(z)/2 on ℂ | 0 is admitted at every β. ‖Re(z)/2 mod ℤ‖ ≤ |z|/2, so admitted at β ≥ −log 2 ≈ −0.693147 | as 2.8 | none |
| `exists_decomposition_of_budget` / 2.8(b) | K = ℚ, s = ∅, χ = x/2; K = ℚ, s = {3}, β(∞) = −100, β(3) = 100; K = ℚ(i), s = ∅; the 3-adic place listed twice | n = 1: threshold 2·1·log 1 = 0; ψ(z) = Re(z)/2 works at β ≥ 0, and at β = −1, e^(−1) ≈ 0.367879 < 1/2 = ‖ψ(1)‖, none exists. Budgets (−100, 100): ker G = 3^k ℤ with k the least integer > 100/log 3 ≈ 91.02, so k = 92 and 3^92·e^(−100) ≈ 2.9 ≥ 1/2, so a real form c·Re z with |c| ≤ e^(−100) reaches every value of χ(3^92) mod 1. ℚ(i): 2β ≥ 4 log 2, R_w = e^β/2 ≥ 2 ≥ √2/4 ≈ 0.353553. Twice-listed place: 2e⁴·3^(−6) ≈ 0.1498 < 1/4 and e^(−8)·729 ≈ 0.2446 < 1/2, so no decomposition; a `Finset` excludes it | true; the route's inequality log N(𝔟) + Σ_w m_w β*(w) ≥ 2n log n is the normalised hypothesis of ArithmeticTensorPrices §2.5 with R_w = e^(β*(w))/n | none |
| 2.8(b), the linear form | real σ; a complex pair | real: ℓ_σ·F(x)_σ = c_σ σ(x), |ℓ_σ| = 1/n. Complex: Re(2e^(−β) conj(c_σ)·e^β conj(σ x)) = 2 Re(c_σ σ(x)), the pair's share of the trace, |ℓ_σ| ≤ 2/n at the embedding of larger budget. Σ_σ |ℓ_σ| ≤ (r₁ + 2r₂)/n = 1 | ‖u(y)‖ ≤ ‖y‖ | none |
| 2.8(b), the count m = e·f | ℚ(i) at 2, 3, 5 | 2: |ι(1 + i)| = 2^(−1/2) twice, product 1/2 = 2^(−f), m = 2 = 2·1. 3: |ι(3)| = 1/3 twice, product 1/9, m = 2 = 1·2. 5: 2 + i has absolute values 1/5 and 1, m = 1 | holds; log N(𝔟) ≥ Σ_(v∈s) β(v) also when some β(v) < 0 (then k_𝔭 = 0 and the sum over 𝔭 is < 0 or ≤ e f max β < k f log p) | none |
| `exists_decomposition_of_gap_budget` / 2.8(a) | n = 1, s = ∅; general n | n = 1: log 256 ≈ 5.545177 ≥ 0. General: #spots ≥ n and n log 16 ≥ log n give #spots·2n log 16 ≥ 2n² log 16 ≥ 2n log n. Route of (a): 2r√n/gap ≤ 4n^(3/2)/16^(2n) ≤ 1/64 at n = 1 | follows from (b); the route of (a) is also complete | none |
| 2.8 step 1 | x ∈ O_K nonzero | Σ over all places is 0; the places outside spots(s) are finite with log|x|_w ≤ 0, so the sum over spots(s) is ≥ 0 (not log|N(x)| alone) | holds | none |
| 1.1 Step and Mix | Euclidean scene, core 0 and (0, (3, 4)); linear functionals on Y = ℝ; Y = {0} | Euclidean: distance 5. Functionals: a(v) = v/d gives Step((0, 0), (0, 1), d) for every d > 0. Y = {0}: the zero apartment from ℝ gives Step(core 0, core 0, d) for every d ≥ 0 | Checks true; a scene with a non-injective apartment has undetermined steps | none |
| 1.2 | rate(1, 2); validity of 0; record(q, id) at p ≠ q | log(9/8) ≈ 0.117783, half of it 0.058892. Sep(0) says all labels equal. No record at p, so only constants are held | true | none |
| 1.3 laws and API | diag against pair; one point; no sensors; linear-functional scene | w({p, q}) = √(2π)·‖p − q‖/√(2π) = ‖p − q‖; 5 log 2 ≈ 3.465736, and 3.465736/2.506628 ≈ 1.382629 without the factor. w of a point is 0. arch_le with total 0 and pf at ∅, then fin_le and pf at {v}, give equal flavours. log 2 = 2 log 2 is false | the laws agree with each other and with CF/Cost.lean, Costs, field by field | none |
| 1.5 bills, engines, chip agreement | row (0, 1), pair (1, 0), p = (1, 1/2) on M_F = ℝ; constant engines 0 and +∞; x_n = (−1)^n | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2 ≈ 0.193147, plus (1/2)·Λ(k > 1) = 1/2: total log 2 ≈ 0.693147. 2m half-spaces of mass √m/ρ each. +∞: every law holds since ⊤ + x = ⊤ and the real-valued hypotheses fail. 0: every right side is ≥ 0. AtMost(x, 1) holds, AtMost(x, 0) fails | Checks true; laws equal CH/Engine.lean, Engine, and CH/Interface.lean, Agree | none |
| 1.13 modular comparison | reflexivity; t with an entry 1 against u = 0; t = 2u; the passage to ⪯₂ | Π_s [x ~_s y] is [x = y] because layouts separate (ArithmeticTensorProductFormulaPartII §3.1), height 0, one kernel. |1 − 2^n z| ≥ 1 > 2^(−n). 2u ⪯ u ⪯ 2u with heights n, and a price at the trivial absolute value has P(2u) = P(u): no contradiction. 2^(n/(2c)) ≤ 2^⌊n/c⌋ for n ≥ c (⌊n/c⌋ = 1 ≥ n/(2c) for c ≤ n < 2c) | Checks true; definitions equal Modular/Comparison.lean, MNP.lean and Scene/Prices.lean | none |
| 2.6 goodness, binding, zoom | undetermined steps; zoom by r | no proper filter has two limits. Zoom: d(r x, r y)/r → ρ for Step(x, y, ρ), exact on [−R, R] from exactness on [−rR, rR], charge k/(rt) = (k/r)/t | true; equals PF/Rep.lean, Good | none |
| 2.7 menus and formulas | empty menu; constant round; sc(t) = t, −t, (−1)^t | floor on all three sides, the four laws are equalities. P = 2P with P real (law (1)) gives 0. sc = t is not a card, the other two are | Statement and Checks true; equals PF/Menu.lean, Card and Formula | none |
| 2.9 | scene with undetermined steps | no representative, no mean on Cold(S), no formula; also no modular prices | the Check is true; the route is an outline (below, not verifiable) | none |
| 3.10 | p = 3, t = 2; two records; size 0; hc(2, 1) | 3^(−1/2) ≈ 0.577350. Stamps' product summed is δ_(ab), cost d_i(p, q)·log#α. hc(0, 0) = 0. 2·(−ln(1 − e^(−1/2))) ≈ 1.865504. Score gap of rear and front s(a + b)/t, as the coin uses | Checks true; (a), (b) equal AE/Chipped.lean engine, engine_empty, agree, with K any field in (a) | none |
| 3.11 | band (1, 2), one value | 4(log 2 + log 1 + 1) ≈ 6.772589 | Check true; (a), (b) equal AE/Result.lean, Config.exists_costs; (c) is 2.9 then (a) | none |
| Unit added to AmenableGroups (9.7) | ℕ; ∅; x + y = y | δ_k(· + k + 1) = 0, so m(δ_k) = 0, while evaluation at 0 gives 1 at δ₀. On ∅ the space is 0 and 1 = 0. On {u, w}: m(f) = f(u) = f(w) | statement and three Checks true; the route applies §9.2 to a weak-* compact convex set, as §9.6 of that roadmap does | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes with a real scaling, apartments, frames, M_F, site_F | the last axiom (a point on an apartment from a line) is the one the route uses |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | open head | yes: certificates for (b_i, f_i, r, d) and their bound | L_i depends on r(x) only, so r may map to any set; b_i ≤ p·a_i concerns spread families |
| 1.3 | ArithmeticTensorProductFormula §1.1 | open head | yes: w with the factor √(2π), w(∅) = 0, w({0, e}) = ‖e‖ | |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | open head | yes: the minimax lemma, functional on bounded functions | its "mean" lives on bounded functions; 1.4 extends it |
| 1.4 | AmenableGroups §9.2 | main | yes: Markov–Kakutani, any index set, maps not invertible | |
| 1.4 | AmenableGroups Layer 9, the added section (9.7) | the package's addition; main has 9.1–9.6 | yes | reviewed above |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes: frames; Λ with Λ({⟨x, ·⟩ > c}) = 1/c | |
| 1.5 | ArithmeticTensorProductFormula §1.1 | open head | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, fitting, profiles, books | |
| 1.13 | ArithmeticTensorPrices §§3.1 and 4.1 | main | yes: P-closeness with g ∈ ℤ for reals, dyadic heights, ⪯₂ | §4.2 is named only |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | open head | yes: layouts that separate, prices with laws (1)–(5), d a pseudometric (4.1(a)) | |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes: crude prices of charge k with a flag, width, distance | |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | open head | yes | law (2) gives the constant round |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes: λ₁(L) > √n forces every translate of L* into the closed √n-ball | |
| 2.8 | ArithmeticTensorPrices §2.5 | main | yes: the covering, with its normalised form r^r·|d_K| ≤ Π R_v·Π R_w^(m_w) and arbitrary centres | |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | main | yes: closed subgroups of a finite-dimensional space; extension of characters from a closed subgroup | used for a discrete subgroup and a discrete group |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | open head | headings found; the clauses the outline names, 4.2(b), 4.4(d) and 4.6(c), state what is said | outline |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | open head | yes for 3.5(v), 4.1(a), 5.2(a), 6.1 (devices, rows, masks), 6.2 (≤, ≡, hc), 6.3(a), 6.4(f); the rest by heading | outline |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | open head | yes for 4.2(b), 4.4(d), 4.6(c), 9.1(a); the rest by heading | outline |
| AmenableGroups 9.7 (added) | AmenableGroups §9.2 | main | yes | |

## The two checks

Dependency check:

    depcheck: 99 roadmaps, 423 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 14d131bf4532 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- **Read whole:** the README (739 lines), `Suggested.lean` (134 lines), the added unit with its declaration and its record, and the filed text.
- **Declarations read:** 7 of `Suggested.lean` and 1 of the addition; each compared with its README statement and with its elaborated type as recorded by the worker; no lost binder, no `set_option`, no `lemma`, no sorry'd data. No Lean was run in this pass.
- **Targets read:** 13 sections (1.1–1.5, 1.13, 2.6–2.9, 3.10–3.12) and the added 9.7.
- **Headline theorems:** characters over places (2.8(a), (b)) and means (1.4(a), (c)) are stated; the product formula (2.9), costs with chip agreement (3.11) and the engines of 3.10 are named in the module docstring as not statable, with the missing carriers (scenes, crude prices, the Gaussian width, Λ, certificates, devices). No padding: the four theorems are the two general statements and the two filed forms, none a one-step consequence of the pins.
- **Checks tested:** 38 in the README and 3 in the addition; 39 recomputed (values in the table), the other two (the flag on the core line in 2.6, the reference in 3.11 to the 1.3 API) restate what was computed elsewhere. None false, none vacuous.
- **Locators verified:** all 19 of OAI26RHE against the text, each on the printed page given (Theorem 3.5 and (3.1) p. 114; 3.1.2 p. 115; (3.2) p. 116; 3.1.3 p. 117; 3.1.4 p. 119; Definition 3.19 p. 120; 3.4.1 p. 173; 3.4.1.2 p. 174; 3.4.2 p. 175; 3.4.3 p. 176; Definition 3.56 p. 177; 3.4.4 and Definition 3.57 p. 178; the basis formula p. 179; 3.4.5 p. 181; 3.4.6 p. 183; 3.4.7 and 3.4.8 p. 184). Of OAI26lib, 14 files opened and their declarations set beside the README: Config/Cost.lean, Chip/Engine.lean, Chip/Interface.lean, Modular/Comparison.lean, MNP.lean, Scene/Prices.lean, PF/Rep.lean, PF/Menu.lean, Mean.lean, PF/Characters.lean, PF/Query.lean, Aero/Inner.lean, Aero/Chipped.lean, Aero/Result.lean.
- **Sibling citations checked:** 20 rows above, and the 9 "named; not used" contract lines by heading.
- **Library names at the pins:** 19 of Mathlib (`LinearMap.exists_extend`, `riesz_extension`, `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`, the `DivisibleBy` instance of `AddCircle`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `FractionalIdeal.dual`, `NumberField.FinitePlace.mk`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `Ideal.absNorm_span_singleton`, `Ideal.natAbs_pow_inertiaDeg`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective`, `Filter.limUnder`, `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`, `PadicComplex` with its `IsAlgClosed` instance) and 3 of Tau Ceti (`RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`, in TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean). All exist where named; the statements of the three Tau Ceti theorems and of the Mathlib theorems the route of 2.8 leans on were read and say what the contracts give.
- **Duplication by object:** the pinned Tau Ceti has no structure of a prime with a ring map into ℂ_p, no count of the embeddings over a prime, no mean on all real functions and no invariant mean on a commutative semigroup (its amenability files concern groups). No other roadmap, on main or open, and no other board package states invariant means on commutative semigroups, the decomposition of characters over places, configurations, engines or chip agreement; this package is the only one that adds to AmenableGroups.
- **The addition:** placed at the end of Layer 9 of AmenableGroups after 9.6, as a `###` heading with the next id, in that roadmap's form (statement with its Lean name, needs line at the end of the paragraph, Route, Checks); general, with no source line and a visible derivation from §9.2; no record line, no gap wording.
- **Policy:** nothing outside the folder but the addition; no pull-request number, process narrative or machine path in the README or the docstrings; every target has a locator.
- Filed text: 12 sections compared; departures: none. (§§1 and 9: the filed citation of ArithmeticTensorProductFormulaPartX, which is neither on main, nor open, nor in the merge order, is carried as 1.1 and 1.13 stated here, the move the accepted design recorded; §4: (c) is added beside the filed (b); §8: (b) is added beside the filed statement, which is (a); §10: (a) is stated for every field, as the filed parenthetical gives the library's form, with the number-field case named; §11: (c) is added. Statuses and the end goal of the Summary are as filed.)

## Not verifiable

- The outlines of 2.9, 3.10(a) and 3.11(a), (b) (status T2) were not followed step by step: they name some forty library files, of which the statements of the end results and the definitions were opened, not every intermediate lemma.
- That the library builds, and that its declarations are free of `sorry`, was not checked; the README does not claim it.
- `Suggested.lean` and the addition's declaration were not elaborated in this pass (no Lean build is run here); the worker's recorded types were used.

## Questions for the author

- 2.9 and 3.11(c) assume a scene with modular prices, and the README gives scenes without them (linear functionals; any scene with a non-injective apartment) but none with them. Is there a scene one can name for which 1.13(e) is known to hold, for instance the Euclidean scene of the 1.1 Checks, so that the two theorems are seen not to be vacuous? I could not decide it from the cited sections: it needs a price respecting modular comparison whose pair distance is the Euclidean one, which is the theorem the README says is planned elsewhere.

## Source issues

- none

## For the human reviewers

- Licence: both sources (OAI26RHE, OAI26lib) are unpublished, machine-written texts in the repository openai/math under Apache-2.0, whose copyright line the filed text reports as an unfilled placeholder; the README restates the library's definitions in prose (`sources.toml`, both entries).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4e16140fd8171e3df014fc78bc74c7e9ed7ace59", "job": "RT-PressureLawsAndTaggedPacketsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
