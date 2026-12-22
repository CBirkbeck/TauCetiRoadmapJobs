<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42518#issuecomment-7954831845 -->
Review (claude) of 63e3c22

Verdict: needs_changes

**Source independence:** 26 passages compared with 20 source texts (the manuscript and 19 library files), none shared beyond formulas and the manuscript's title; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "The Gaussian field" of 2.8 says that (b) asks β ≥ log 2 at each embedding of ℚ(i); the budget of (b) there is β ≥ 2·log 2.

   A reader who uses this Check to calibrate (b) gets the threshold wrong by a factor of two, and an implementer who tests a formal statement of (b) against it would test the wrong inequality. For K = ℚ(i), n_K = 2 and s = ∅, the budget of (b) is Σ_σ β(σ) ≥ 2n_K·log n_K = 4·log 2 ≈ 2.772589. With equal budgets β at the two embeddings this reads 2β ≥ 4·log 2, that is β ≥ 2·log 2 = log 4 ≈ 1.386294, not β ≥ log 2 ≈ 0.693147; at β = log 2 the sum is 2·log 2 ≈ 1.386294 and the hypothesis of (b) fails. The radius in the same sentence moves with it: R_w = e^β/n_K = e^β/2 is then ≥ 2, not ≥ 1.

   The smallest change, in the Check (line 430): "(b) asks 2β ≥ 4·log 2, that is β ≥ 2·log 2 ≈ 1.386294, and then R_w = e^β/2 ≥ 2 exceeds √2/4 ≈ 0.353553, the covering radius of the codifferent (1/2)·ℤ[i]". The covering radius and gap(ℚ(i)) = 16⁴ = 65536 are right as they stand. The design report's own table gives 2.772589 for n_K = 2, so only this sentence slipped.

2. **F02** (P2) On the `*Needs:*` lines and in the Dependencies paragraphs, the sections of ArithmeticTensorProductFormulaPartII are written without a sign, and in that form the section-level reading of the needs does not register that supplier.

   The project schedules work section by section from these lines, so an edge that is not read is a section started before its supplier section exists. Every citation of this supplier on those lines has the form "ArithmeticTensorProductFormulaPartII 3.3" (1.5, 1.13, 2.6, 2.7, 2.9, 3.10, 3.11, and the three Dependencies paragraphs; about ninety occurrences). I ran the section check on the README as it is and on a copy in which only these citations were rewritten as "ArithmeticTensorProductFormulaPartII §3.3". On the README as it is, the check reads the citations of three open roadmaps (PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII) and does not mention ArithmeticTensorProductFormulaPartII; on the copy it adds "ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)" and still reports 0 findings. So the signed form resolves at that roadmap's open head, and the unsigned form is not read as a section citation at all. The design report explains the unsigned form by that roadmap being a board package only; it is now an open pull request that adds the roadmap, and every cited id exists at its head (3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 7.4, 9.1, 1.1).

   The smallest change: write each of these with its sign, and lists and ranges with `§§`, for instance "ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4" on the `*Needs:*` line of 2.9 and "ArithmeticTensorProductFormulaPartII §§6.1–6.5" in 3.10. The prose citations with clause letters (4.2(b), 6.4(f)) may stay as they are.

**Summary.** The design carries the filed text faithfully, its statements agree with the formal library at every declaration I opened, and the added clause 2.8(b) is correct; changes are needed for two reasons. One Check of the headline section 2.8 misstates the budget that (b) asks of the Gaussian field (R01), and the citations of ArithmeticTensorProductFormulaPartII on the `*Needs:*` and Dependencies lines carry no section sign, so the section-level reading of the needs does not see that supplier (R02). There are four small corrections and two format notes, none blocking.

## C01 — The Summary names the three end-goal roadmaps by names that no roadmap on main or open pull request carries, while the names the filed text gives are carried by open pull requests.

The first sentence of the Summary (line 3) names TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses. A search of main and the open roadmap pull requests finds none of the three; they are packages on the board and lines of the merge order. The filed text ("Why it matters for the library", board issue 40893) names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, and each of these is an open pull request that adds a roadmap of that name, whose Summary states the result in question; PressureLawsAndTaggedPackets itself cites RankAndOrderOfVanishing §4.1. The design report's sentence that the filed names "do not exist" does not hold at the heads I read.

Name each end goal by the name under which a reader of the roadmap repository finds it, the filed one, or say in one clause which name is meant where the board holds the text under two.

## C02 — The later parts of the family and ActivationOfProjectedProducts are described in the present tense as existing roadmaps, and none of them is on main, in an open pull request or among the board's packages.

The Downstream consumers section (lines 614–618) says that PressureLawsAndTaggedPacketsPartIII "uses 1.1–1.5", PartIV "uses 1.2 and 1.3", ActivationOfProjectedProducts "Part I uses 1.1–1.3", and so on; the Boundaries (line 651) say that arenas "belong to" PartIII and kits and desks to PartIV; 1.1 and 1.13 say that ArithmeticTensorProductFormulaPartX "cites this section". I found PressureLawsAndTaggedPacketsPartIII to PartXII and ActivationOfProjectedProducts nowhere, and ArithmeticTensorProductFormulaPartX is a board target without a design. A reader cannot tell a plan from a fact. Say that these consumers are planned (ArithmeticTensorProductFormulaPartII does so in its own Downstream consumers: "The consumers below are planned"), and in the Boundaries that arenas, kits and desks are outside this roadmap and planned for those parts.

## C03 — Invariant means on commutative semigroups are offered to other roadmaps from two places, and the `*Needs:*` line of 1.4 lists a comparison and a remark among its prerequisites.

The last bullet of Downstream consumers (line 620) lets a roadmap cite "1.4(c) or the section this roadmap adds to AmenableGroups Layer 9" for the same statement. They differ only in the carrier: the addition gives a normalised positive functional on the bounded functions, 1.4(c) its extension to all real functions in the sense of 1.4. Name one owner for each form (the AmenableGroups section for functionals on bounded functions; 1.4(c) for means in the sense of 1.4).

The `*Needs:*` line of 1.4 (line 189) lists AmenableGroups §6.3, which the text uses only as the comparison "for a commutative group with the discrete topology", and carries the remark "which this roadmap adds"; both belong in the prose beside it. Once the addition has its id, the line reads "AmenableGroups §9.7" (§9.6 is the last unit of Layer 9 on main, and that README mentions no 9.7). Since the second route proves (b) and (c) from (a) alone, the text could also say which of the two routes the needs are those of.

## C04 — Two Checks are stated without the boundary case that makes them literally true.

In the Check "No representatives without determined steps" of 2.6 (line 345), "no filter of states is good" holds for proper filters only: the improper filter tends to every limit and is eventually in every set, so it meets all four conditions. The conclusion drawn (no representative, since an ultrafilter is proper) is right; write "no proper filter".

In the Check "Validity separates" of 1.2 (line 105), where α is any set of labels, "0 is valid only when α has one element" leaves out α = ∅, on which Sep(0) holds vacuously; "at most one element" there. In 1.3 the same sentence is right, α being nonempty.

## N01 — Three sentences narrate the making of the plan.

"which comes later in the order" and "This roadmap is the first to need them, so they are stated here" (1.1, line 51; 1.13, line 278; Scope, line 625) and "which this roadmap adds" (lines 186, 189, 318) describe the state of the board, not the mathematics. One timeless clause would do: "ArithmeticTensorProductFormulaPartX states their calculus; the definitions are stated here".

## N02 — The `*Needs:*` line of 2.8 lists GeometryOfNumbersAndQuadraticArithmetic §4.4.14, which neither route uses directly.

Route (a) uses §4.4.12; route (b) reaches §4.4.14 only through ArithmeticTensorPrices §2.5, and the text names §4.4.14 in the closing comparison alone. It could be dropped from the line.

## Questions for the author

- Downstream consumers says that ActivationOfProjectedProducts Part III uses "3.10 and 3.10(a), at every finite inner datum". 3.10(a) is stated for fin(v), of charge 1, and the library's engine asks its datum to be nominal (AE/Chipped.lean, engine). Is the phrase meant of the tolls and assets of 3.10 only? I could not read the consumer.
- 3.12(8) says that the ν_t of Definition 3.57 "has the factor 2/t". In the text extraction of the manuscript the fraction is flattened (OAI26RHE line 9173), so I could not tell 2/t from 2t on the page. Was it read on the PDF?

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head | yes | scenes, apartments from a line, frames, M_F, site_F |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | certificates for (b_i, f_i, r, d) and their bound; r enters only as an argument of L_i, so u : α → B fits |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | w(S) = √(2π)·∫ max ⟨g, x⟩ dγ, w(∅) = 0, w({0, e}) = ‖e‖ |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | yes, open head | yes | hypotheses as restated in the route |
| 1.4 | AmenableGroups §6.3 | yes, main | yes | comparison only (C03) |
| 1.4 | AmenableGroups §9.2 | yes, main | yes | commuting continuous affine self-maps; index type arbitrary |
| 1.4 | AmenableGroups Layer 9, the planned addition | not yet | — | planned as §9.7; next free id after §9.6 |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | Λ({⟨x, ·⟩ > c}) = 1/c |
| 1.5 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII 6.1 | yes, open head | yes | pairs, fitting, profiles, books (R02 on the form) |
| 1.13 | ArithmeticTensorProductFormulaPartII 3.1, 3.2, 4.1 | yes | yes | layouts and powers; prices at W for a nonarchimedean v; 4.1(a) pseudometric |
| 2.6 | ArithmeticTensorProductFormulaPartII 3.3 | yes | yes | crude prices of charge k with a flag, width, distance |
| 2.7 | ArithmeticTensorProductFormulaPartII 3.1, 3.3 | yes | yes | law (2) gives value 0 to the scalar 1 |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | yes, main | yes | λ₁(L) > √n: every translate of L* meets the closed √n-ball |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.14 | yes | yes | not used directly (N02) |
| 2.8 | ArithmeticTensorPrices §2.5 | yes, main | yes | normalised form r^r·abs(d_K) ≤ Π R_v·Π R_w^(m_w) |
| 2.8 | LocallyCompactAbelianGroups §0.5 | yes, main | yes | closed subgroups of ℝⁿ; discrete iff a = 0 |
| 2.8 | LocallyCompactAbelianGroups §1.4 | yes, main | yes | characters extend from closed subgroups; used for discrete groups |
| 2.9 | ArithmeticTensorProductFormulaPartII 3.1–3.5, 4.1–4.6, 5.1–5.4 | yes | yes | 4.2(b), 4.4(d), 4.6(c) hold the clauses named |
| 3.10 | ArithmeticTensorProductFormulaPartII 3.3, 3.5, 4.1, 5.1–5.4, 6.1–6.5 | yes | yes | 3.5(v); ≤, ≡ and hc in 6.2; 6.3(a); 6.4(f) |
| 3.11 | ArithmeticTensorProductFormulaPartII 4.2, 4.4, 4.6, 6.1–6.5, 9.1 | yes | yes | 9.1(a) widths along an air |

In prose: PressureLawsAndTaggedPackets §§1.9 and 2.10, ArithmeticTensorPrices §4.2, ArithmeticTensorPricesPartII §2.2, ConvexAnalysisAndDuality §3.2 and ArithmeticTensorProductFormulaPartII 1.1 and 7.4 exist with the subjects named. The filed clause letters for Layer 6 of ArithmeticTensorProductFormulaPartII (§6(a), (b), (c)) do not match that README's letters, which begin at 6.3; the design maps them by content to 6.1 and 6.2, and the content is there.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Step, Euclidean scene | core 0 and (0, (3, 4)) | √(0 + 9 + 16) = 5 for every apartment | Step is the distance in ℝ³ | none |
| 1.1 Step, linear functionals on Y = ℝ | a(v) = v/d, p = (0, 0), q = (0, d) | a(d) = 1, ‖p − q‖ = d for every d > 0; scene axioms hold (a∘ι is ⟨ι*w, ·⟩) | steps do not determine distances | none |
| 1.1(i) | t·shift_r(x) at t = −1 | (−x₁ − r, (−1)·y) on both sides | holds for every real t; t·core(r) needs t ≥ 0 as stated | none |
| 1.2 rate | (1, 2) | log(9/8) = 0.117783 | as stated | none |
| 1.2 validity of 0 | α of 0, 1, 2 elements | Sep(0) holds, holds, fails | "one element" omits ∅ | C04 |
| 1.2 holding | record(q, id) at p ≠ q | no record at p, so all labels related: only constants held | as stated | none |
| 1.3 diag against pair | two points at distance 5, two labels | w({p, q}) = √(2π)·E(⟨g, q − p⟩⁺) = 5; both give 5·log 2 = 3.465736; without √(2π), 1.382629 | consistent | none |
| 1.3 API, flavours agree | x valid, no sensor | arch_le: each C_σ − C_cold ≤ 0; pf at ∅: sum ≥ 0; so all 0; pf at {v} with fin_le: 0 | holds | none |
| 1.3 API, excess | valid x | 0 ≤ Σ_s ≤ Σ_σ (C_σ − C_cold) ≤ n_K·total | holds | none |
| 1.3 non-example | linear-functional scene, pair at d = 1, 2 | log 2 against 2·log 2 | no costs | none |
| 1.4 means on ∅ | I = ∅ | 0 = 1 as functions, E(0) = 0, E(1) = 1 | I nonempty | none |
| 1.4(a) at f = 0 | upper bound −1 on I = ∅ | vacuous bound −1 < 0 | hypothesis forces I ≠ ∅ | none |
| 1.4(c) telescoping | f = Σ_k (g_k(· + a_k) − g_k) ≤ b, box of N^n points | k-th sum over the box ≥ −2C_k·N^(n−1); average ≥ −Σ 2C_k/N | b ≥ 0; no neutral element used | none |
| 1.4 Check on ℕ | 1_{0}, 1_{k} | 1_{0}(· + 1) = 0; 1_{k}(· + k) = 1_{0} | invariant means vanish on finite sets | none |
| 1.5 tap bill | row (0, 1), other (1, 0), p = (1, 1/2), density 1/k² | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2; ∫_1^∞ dk/(2k²) = 1/2; total 0.693147 | as stated | none |
| 1.5 trivial engines | E ≡ 0 and E ≡ +∞ against all sixteen laws | 0: d ≥ 0, rangeLog ≥ 0, w(r) ≥ w(s), log((2a + b)/(a + b)) > 0, b ≥ 0 from AtMost; ∞: real hypotheses fail, ∞ + x = ∞ | both are engines; neither witnesses agreement (pair gives log 2) | none |
| 1.5 sensor convention | band (1, 2), c = 0, s = 1 | minus = (core(−1), 2), plus = (core(1), −1), −1 < 2 | agrees with the library's minus, plus | none |
| 1.13 reflexivity | kernel Π_s [x ~_s y] | 0/1 entries, height 0, one pure term, equals [x = y] by separation; error 0 | holds; factors outside the finite support are 1 | none |
| 1.13 non-example | entry 1, u = 0, c = 1 | abs(1 − 2^n·z) ≥ 1 > 2^(−n) for n ≥ 1 | fails as stated | none |
| 1.13(e) at x = y | Step(x, x, 0) | d(x, x) = W({x}) = 0 | consistent | none |
| 2.6 no representatives | Step(x, y, 1) and Step(x, y, 2) | a proper filter has one limit; the improper one has all | "no filter" too wide | C04 |
| 2.6 zoom | r = 2 | charge k/(2t); distance d(2x, 2y)/2 → 2ρ/2 = ρ; core: abs(2x − 2y)/2; log-rate condition divided by 2 | a representative at k/r | none |
| 2.7 empty menu | floor φ | c = f = a = φ; pf: 0 ≤ 0; pay and scale change nothing | laws hold | none |
| 2.7 scale_r | play of scale_r m at i | (rate/r)·P_i(layout at r·x) = rate·(zoomed price) | equals the play of m at the zoomed state | none |
| 2.8(a) step 2 | x ≠ 0, G(x) = 0, ‖F(x)‖ < gap | Σ_w (log abs(x)_w + β(w)) < #spots·log gap ≤ Σ β | contradicts step 1 | none |
| 2.8(a) step 3 | n_K = 1, 2 | λ₁(c⁻¹Γ) ≥ 2√r; abs(ℓ) ≤ 2r/gap; 4·n^(3/2) = 4, 11.31 against 16^(2n) = 256, 65536 | ‖u(y)‖ ≤ ‖y‖ | none |
| 2.8(b) reduction | general K | n^n·abs(d) ≤ N(𝔟)·abs(d)·Π (e^(β*)/n)^(m_w) ⟺ log N(𝔟) + Σ m_w β* ≥ 2n·log n; Σ abs(ℓ_σ) ≤ r₁/n + 2r₂/n = 1 | holds | none |
| 2.8(b), log N(𝔟) ≥ Σ_s β | β(v) < 0; several v over one 𝔭 | each β(v) < k_𝔭·log p/e_𝔭 with k_𝔭 ≥ 0; at most e_𝔭f_𝔭 places: sum ≤ k_𝔭f_𝔭·log p | holds | none |
| 2.8 Check, ℚ | χ(x) = x/2, s = ∅ | ‖ψ(1)‖ = 1/2; e^(−1) = 0.367879 < 1/2; log 256 = 5.545177 | as stated | none |
| 2.8 Check, ℚ(i) | equal budgets β | 2β ≥ 4·log 2 gives β ≥ 1.386294, R_w ≥ 2; the text says log 2 and 1 | false as written | R01 |
| 2.8, (a) from (b) | n = 1, 2, 3 | (b): 0, 2.772589, 6.591674; (a) at least 5.545177, 22.180710, 49.906597 | (a) is a case | none |
| 2.9 hypothesis | linear-functional scene | no representative, no mean on Cold(S), no formula; no modular prices | consistent | none |
| 3.10 price of a state | fin(v), p = 3, t = 2; cold | 3^(−1/2) = 0.577350; trivial | nonarchimedean in both | none |
| 3.10 two records | stamps of id at p, q | value [a = b]: wire_pq(α) at score 0; price d_i(p, q)·log#α | agrees with pair | none |
| 3.10 mask | F = ∅ | bundle(∅, X) is the empty product, pure(1) | row(rear, tap(front, z + X)) up to ≡ | none |
| 3.10 coin | D = 2, c = 1; size 0 | 2·(−log(1 − e^(−1/2))) = 1.865504; hc(0, 0) = 0 | as stated | none |
| 3.11 fee | band (1, 2), one value | 4·(log 2 + 0 + 1) = 6.772589 | ≥ 1 | none |
| 3.11(c) | S with modular prices, K a number field | 2.9 gives F; (a) at F | follows | none |

## Dependency check and section check

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 175641ae4d9d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The second output does not list ArithmeticTensorProductFormulaPartII: that is R02.

## Verified sound

- **Principles.** No shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm; the design has no Lean file. Elaboration: not available (this lane does not elaborate); nothing to elaborate at the design stage.
- **Sources, the seeded sample (13 of 13 read).** In the cached text of the library I opened Scene.lean, Config/Syntax.lean, Config/Cost.lean, Mean.lean, Chip/Book.lean, Chip/Syntax.lean, Chip/Engine.lean, Chip/Interface.lean, Modular/Comparison.lean, MNP.lean, Scene/Prices.lean, PF/Rep.lean, PF/Menu.lean, PF/Characters.lean, PF.lean, Aero/Inner.lean, Aero/Chipped.lean, Aero/Result.lean and EllipticRank/Apex/Bank/FromScene.lean. 1.1, 1.2, 1.3 (all twenty laws, with their hypotheses), 1.4, 1.5 (all sixteen laws, Free, the bills, TapGood, SplitGood, AtMost, Agree with `I : Type 1` and `[Infinite R]`), 1.13, 2.6, 2.7 (Round, Card, Menu, pay, scale, Formula), 2.8(a) (decompose, gap, spots_log_nonneg, local_admits), 2.9 (exists_formula), 3.10 (engine under the nominal hypothesis, engine_empty, agree) and 3.11 (costs, Config.exists_costs) say what those declarations say. In the manuscript every page locator of 3.12 holds: Theorem 3.5 and (3.1) p. 114, 3.1.2 p. 115, (3.2) p. 116, 3.1.3 p. 117, 3.1.4 p. 119, Definition 3.19 p. 120, 3.4.1 p. 173, 3.4.1.2 p. 174, 3.4.2 p. 175, 3.4.3 p. 176, Definition 3.56 p. 177, 3.4.4 and Definition 3.57 p. 178, the basis formula p. 179, 3.4.5 p. 181, 3.4.6 p. 183, 3.4.7 and 3.4.8 p. 184; the printed number is read from the running head.
- **Library names at the pins.** `NumberField.prod_abs_eq_one` (NumberTheory/NumberField/ProductFormula.lean), `Algebra.norm_eq_prod_embeddings` (RingTheory/Norm/Transitivity.lean), `Module.Baer.of_divisible` (Algebra/Category/Grp/Injective.lean), `Module.Baer.extension_property_addMonoidHom` (Algebra/Module/Injective.lean), `FractionalIdeal.dual` (RingTheory/DedekindDomain/Different.lean), `PadicComplex` (NumberTheory/Padics/Complex.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `WeakDual.isCompact_closedBall` (Analysis/Normed/Module/WeakDual.lean), `Setoid.ker`, `UnitAddCircle`, `NumberField.RingOfIntegers`, `finprod`, `LinearMap.exists_extend`, `Filter.limUnder`; Tau Ceti `TauCeti.Mean` and `TauCeti.Amenable` (GroupTheory/Amenable) are on uniformly continuous bounded functions of a topological group, as the Scope says.
- **Duplication.** No roadmap on main or open pull request states chip agreement, modular tables, modular comparison of rational tensors, good ultrafilters of states or the decomposition of characters of O_K over places (searched by object). Invariant means on commutative semigroups are stated nowhere else; AmenableGroups excludes only Day's theorem for amenable semigroups, and its §9.2 already concerns commutative families of maps.
- **The planned addition.** AmenableGroups Layer 9 ends at §9.6 on main and its README mentions no 9.7. The statement follows from §9.2 on the weak-* compact convex set of means; it is not yet written, which is the package stage's work.
- Overlap check: read ArithmeticTensorProductFormulaPartII, PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormula and ArithmeticTensorPrices; shared objects: means (ArithmeticTensorPricesPartII §4.1 owns the minimax lemma on bounded functions, this roadmap the means on all functions of 1.4), Λ and scenes (PressureLawsAndTaggedPackets §§1.1 and 1.2, cited), pairs, books and devices (ArithmeticTensorProductFormulaPartII 6.1, cited); nothing owned twice.
- Downstream use: chip agreement of costs with an embedding (1.5; what the later parts take), 7 clauses: costs C → 1.3; v : K → ℂ_p → Conventions, Mathlib `PadicComplex`; infinite R, engines over R at v → 1.5; index set and mean → 1.4; valid c → 1.2; real, bounded values at the empty tape → 1.5 with `EReal`; C_fin((p, v)) → 1.3.
- Downstream use: costs with chip agreement from modular prices (3.11(c)), 5 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13, on ArithmeticTensorProductFormulaPartII 3.1 and 3.2; number field → Mathlib; costs → 1.3; chip agreement at every v → 1.5.
- Downstream use: characters over places (2.8), 5 clauses: O_K, ℂ, ℂ_p, ℝ/ℤ → Mathlib; places and spots → Conventions and 2.8; admitted at β → 2.8; the budget → 2.8(a), (b); the sum formula → 2.8.
- The Summary opens with the end goal and the chain to it; see C01 for the names.
- Filed text: 12 sections compared; departures: none. The filed citations of ArithmeticTensorProductFormulaPartX §§4(b) and 5 name a roadmap that cannot be a supplier (a board target with no design, not in the merge order); by the rule for a notion needed from a later roadmap, its definitions are stated here as 1.1 and 1.13, each with a sentence saying whose subject they are, and they agree with the library's Scene.lean, Modular/Comparison.lean, MNP.lean and Scene/Prices.lean. The filed Classification of §8 is carried as the route of the added 2.8(b), with the filed statement kept as (a). Statuses are as filed.

Source independence: 26 passages compared with 20 source texts (the manuscript and 19 library files), none shared beyond formulas and the manuscript's title; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

## Not verifiable

- The files of PF/ and Aero/ named in the outline routes of 2.9, 3.10 and 3.11, other than those listed above, are not in the sources cache; the outline steps (markets, auctions, charts, games, books, germs, boards, tickets, meshes) were not checked against them. The statements and their final declarations were.
- PF/Query.lean (Admits) is not in the cache; its meaning is read from local_admits in PF/Characters.lean.
- The factor of ν_t in Definition 3.57 (see the questions).
- PressureLawsAndTaggedPacketsPartIII to PartXII and ActivationOfProjectedProducts could not be read: they are nowhere I can read.

## Source issues

- none

## For the human reviewers

- Ownership: the triage of ArithmeticTensorProductFormulaPartX (board issue 40876) says that roadmap owns sites, steps, mixes and modular prices of a scene and that this one should cite them; this design states them in 1.1 and 1.13 and expects that roadmap to cite it.
- PressureLawsAndTaggedPackets (open pull request) says in its Downstream consumers and Scope that the planned Part II would prove instances of the world rules, pressure laws, harvest, rebates and Gaussian coupons; this design assigns those to later parts.
- Licence: the definitions restate Lean declarations of openai/math (Apache-2.0, the copyright placeholder unfilled, files without a copyright line); a later `Suggested.lean` would follow those declarations closely.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "63e3c2268477cb7e96243d4e63055c8ced9d59a7", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
