<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-8006762177 -->
Red team round 2 pass a (claude) of 4e16140

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: number theory and functional analysis. Decision 1 covers the cost class, the definitions and 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11, carried by the OpenAI formal library (openai/math, unrefereed). The lead headline 2.8(b) (budget 2n·log n) and 1.4(c) are in neither development and cite no refereed source: (b) is derived here from ArithmeticTensorPrices §2.5, (c) from AmenableGroups §9.2. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 2 sources (five docstrings and definitions of Config/Cost.lean; Theorem 3.5, 3.4.1.2, Definition 3.57, the basis-formula paragraph and the headings of 3.4.7–3.4.8 of the manuscript), none shared beyond formulas and identifiers given as locators; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE 3.1.2–3.1.4 and 3.4.1–3.4.8: independent; the library has no table of contents, and the order of the sections is the one their `*Needs:*` lines force.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 rests on the transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the lead headline 2.8(b) and clause 1.4(c) are carried by neither formal development nor a refereed source; decision 1 covers the rest. Accepted; two format notes, none blocking. Every repair of round 1 is in place at this head and none introduced an error. The full pass was run again: every statement was recomputed on the instances in the table below, the routes of 2.8(a) and 2.8(b) were rederived line by line, every supplier section on a `*Needs:*` line was opened on main or at its open head, and every pinned declaration named was found at the pin. I found no false statement, no missing hypothesis, no supplier citation that does not hold and no departure from the filed text.

## Round 1 findings, verified at this head

Neither pass of round 1 raised a finding (P1 or P2); they raised four small corrections and four format notes.

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| pass a, C01: the count of embeddings K → ℂ_p over a prime in 2.8(b) had no reason | repaired | README, route of 2.8(b), bullet *The kernel* (line 423): "by the norm identity of step 1 of the route of (a) at an element of valuation 1 at 𝔭 and 0 at the other primes over p … hence p^(−m/e_𝔭) = p^(−f_𝔭) and m = e_𝔭·f_𝔭". Recomputed on ℚ(i): p = 2, x = 1 + i, both embeddings give 2^(−1/2), product 1/2 = \|N(x)\|_2, m = 2 = e·f; p = 3, x = 3, product 1/9, m = 2 = 1·2; p = 5, 𝔭 = (2 + i), one embedding gives 1/5 and the other a unit, m = 1. The three Mathlib names it cites exist at the pin (below) and stand on the `*Needs:*` line and under "From Mathlib". |
| pass a, N01: the docstring threshold read as (log 16)^(2n) | repaired | `Suggested.lean` line 19: "`log (16 ^ (2 n_K))`", the theorem's `Real.log ((16 : ℝ) ^ (2 * Module.finrank ℚ K))`. At n = 1: log 256 ≈ 5.545177 against (log 16)² ≈ 7.687248. |
| pass a, N02: three Checks point forward | not changed, disputed by the repair | A format note; the forward pointers stand outside the `*Needs:*` paragraphs and make no cycle (section check below). Settled; not raised again. |
| pass b, C01: the first roadmap of the family names another "Part II" | repaired | Boundaries, fifth bullet (line 658). True against the open head of PressureLawsAndTaggedPackets, whose Downstream consumers and Scope say that PressureLawsAndTaggedPacketsPartII "would prove instances of the world rules", and against the board targets of Parts III (world rules, tag rule) and IV (pressure laws, harvest, rebates, Gaussian coupons). |
| pass b, C02: three supplier sections named in prose stood in no contract | repaired | Contract lines "named …; not used" for ArithmeticTensorProductFormulaPartII §§1.1 and 7.4, ConvexAnalysisAndDuality §3.2, and the four further sections the repair found (PressureLawsAndTaggedPackets §§1.9 and 2.10, ArithmeticTensorProductFormula §3.3, ArithmeticTensorPricesPartII §2.2). Each heading exists where cited. |
| pass b, C03: the route through AmenableGroups §9.7 was confined to (b) | repaired | 1.4, Route: "(b) and (c), first route"; Status: "(b) and (c) T1 given AmenableGroups §9.7 by the first route, and T1 by the second"; the same in the sentence after the `*Needs:*` line, the Layer 1 Dependencies and the contract line. §9.7 is stated for every nonempty commutative semigroup, so the label is true. |
| pass b, N01: the `*Needs:*` line of 1.4 names the added section by its layer | open by design | Unchanged until the unit is applied to the supplier (N02 below keeps it on record). |
| pass b, N02: the Check *A constant round* lacked the bound on scores | repaired | 2.7, Checks: "with scores sc(t) bounded above for large t". With sc(t) = t the play t_i is unbounded along every representative, so the condition is needed. |

No repair changed a statement, a `*Needs:*` citation of another roadmap, or a Lean declaration.

## N01 — Clause (c) of 3.11 is stated with the modular prices of 1.13, which the `*Needs:*` line of 3.11 does not list

The line lists §2.9, which needs §1.13, so nothing is lost for the order; adding 1.13 (and to the Layer 3 Dependencies) would make the line cover what the statement names.

## N02 — At the port the `*Needs:*` line of 1.4 can read `AmenableGroups §§9.2 and 9.7`

The layer-and-words form is right while the supplier on main ends Layer 9 at §9.6; recorded so that the change is not lost once the unit is applied.

## Declarations and targets, with the values computed

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsMean` (1.4) | I = ∅; I = {1, 2}, E = λ·ev₁ + (1 − λ)·ev₂ | ∅: 0 = 1 as functions, E 1 = E 0 = 0 ≠ 1. {1, 2}: λ = 2 gives E(0, 1) = −1 < 0 = E(0, 0), fails; λ ∈ [0, 1] passes | fixes the object | none |
| `exists_isMean_of_tests`, 1.4(a) | I = ∅; T = {0, −1, −2, …}; T the multiples n·(1, −1), n ∈ ℕ, on two points | ∅: −1 bounds 0 vacuously, `hub` false. Constants: −1 ≤ −1 < 0, `hub` false, and E(−1) = −1. Multiples: sup = n ≥ 0, ev₁ gives n ≥ 0. General: integer, rational, then real combinations of bounded members have sup ≥ 0, which is the hypothesis of ArithmeticTensorPricesPartII §4.1 | true | none |
| `exists_isMean_add_invariant`, 1.4(c) | ℕ; positive integers; right-zero {u, w} | ℕ: δ₀(· + 1) = 0, so E δ₀ = 0, and δ_k(· + k) = δ₀. Telescoping over the N^n points x + Σ m_k a_k: the k-th sum is g_k(· + N a_k) − g_k(·), at most 2C_k in size, average ≥ −Σ 2C_k/N. Right-zero: f(· + a) ≡ f(a), forces f(u) = f(w); not commutative | true | none |
| `PadicEmbedding`, `AdmittedAt` | ℚ(i) at p = 2; ψ(z) = Re(z)/2 at β = 0, −1 | two terms over the one prime (1 + i); ‖ψ(1)‖ = 1/2 ≤ 1 and > e^(−1) ≈ 0.3679 | as the README says | none |
| `exists_decomposition_of_budget`, 2.8(b) | ℚ, s = ∅, β = 0; ℚ, s = {3}, β₃ = 8, β_∞ = −8; negative β at a finite place; several places over one prime; general K | β = 0: c ∈ θ + ℤ with \|c\| ≤ 1/2. s = {3}: 3⁷ = 2187 < e⁸ ≈ 2981 < 3⁸, ker G = 3⁸ℤ, c ∈ 1/2 + 3⁻⁸ℤ with \|c\| = 1/13122 ≈ 7.6·10⁻⁵ ≤ e^(−8) ≈ 3.35·10⁻⁴. β(v) < 0: \|x\|_v ≤ 1 < e^(−β), k_𝔭 = 0, the place adds nothing to 𝔟 and lowers the sum. One prime, m ≤ e·f places: Σ β(v) < m·k·log p/e ≤ f·k·log p. General: \|ℓ_σ\| ≤ 1/n (real), 2/n and 0 (complex pair), Σ = (r₁ + 2r₂)/n = 1; Re(2·conj(c_σ σ(x))) = c_σσ(x) + c_σ̄σ̄(x); hypothesis of ArithmeticTensorPrices §2.5 in normalised radii: n^n·\|d\| ≤ N(𝔟)·\|d\|·e^(Σ m_wβ*(w))/n^n | true as typed | none |
| 2.8, the Check on repeated places | 3-adic place twice at budget 4, embedding at −8 | 2e⁴·3⁻⁶ ≈ 0.1498 < 1/4; e^(−8)·729 ≈ 0.2446 < 1/2 = ‖χ(729)‖ | no decomposition; `Finset` excludes it | none |
| `exists_decomposition_of_gap_budget`, 2.8(a) | n = 1, 2; route steps 2, 3, 5 | #spots·2n·log 16 ≥ 2n²·log 16 ≥ 2n·log n (5.545 ≥ 0; 22.18 ≥ 2.77). Step 3: λ₁(c⁻¹Γ) ≥ 2√r, \|ℓ\| ≤ 2r/gap, 2r√n ≤ 4n^(3/2) ≤ 16^(2n). Step 5: off the ball e^β\|z\| ≥ 1 > 1/2 | follows from (b) and by its own route | none |
| 1.1 | Euclidean scene; linear functionals on ℝ; laws (i) | both satisfy the axioms of PressureLawsAndTaggedPackets §1.1 (a(0) = 0, a(tv) = t·a(v) for t ≥ 0, closure, lines). Step(core 0, (0, (3, 4)), 5); v ↦ v/d gives Step((0, 0), (0, 1), d). (st)·a(v) = a(stv) = s·(t·a(v)) | as stated | none |
| 1.2 | rate(1, 2); 0 on two labels; record(q, id) at p ≠ q; prod | log(9/8) ≈ 0.117783; Sep(0) fails; no record at p, only constants held; (a, b) related in both pull-backs forces a = a′, b = b′ | as stated | none |
| 1.3 against Config/Cost.lean | all fields | 19 laws and `fees`, hypotheses included, equal to the library's `Costs` (OAI26lib lines 93–160); `cluster` and `Cert` equal (lines 53–85) | agrees | none |
| 1.3 API and Checks | sensor-free x; two points | pf at ∅ with arch_le: every C_σ − C_cold = 0; pf at {v} with fin_le: equality. √(2π)·E⟨g, e⟩⁺ = ‖e‖; 5·log 2 ≈ 3.465736, /√(2π) ≈ 1.382629. Excess ≤ n_K·total | as stated | none |
| 1.5 | tap bill; constants 0 and +∞; tail of Λ | ∫_(1/2)^1 (k − 1/2)k⁻² dk = log 2 − 1/2, ∫_1^∞ k⁻²/2 dk = 1/2, total log 2. 0: every right side ≥ 0. +∞: ∞ + x = ∞, real hypotheses vacuous. 2m half-spaces of mass √m/ρ | as stated | none |
| 1.13 | t with an entry 1 against 0; c = 3, n = 3, 5, 6; ε = 0.3, c′ = 4 | \|1 − 2^n z\| ≥ 1 > 2^(−n); n/(2c) ≤ ⌊n/c⌋ for n ≥ c (0.5 ≤ 1, 0.83 ≤ 1, 1 ≤ 2); ⌊n/4⌋ ≤ 0.3n. Reflexivity: a layout of a finite set has finite support (ArithmeticTensorProductFormulaPartII §3.1), so the `finprod` is a finite product | as stated; agrees with ⪯₂ of ArithmeticTensorPrices §4.1 | none |
| 2.6, 2.7 | zoom by r; empty menu; scale_r | charge (k/t)/r; d(rx, ry)/r → ρ; (d(core rx, core ry) − \|rx − ry\|)·log t/r → 0. Empty menu: c = f = a = floor. bill/rate unchanged by scale_r | as stated | none |
| 3.10, 3.11 | p = 3, t = 2; hc(2, 1); band (1, 2) | 3^(−1/2) ≈ 0.577350; 2·(−ln(1 − e^(−1/2))) ≈ 1.865504 (the formula of ArithmeticTensorProductFormulaPartII §6.2); 4(log 2 + 1) ≈ 6.772589. (b) of 3.10 from (a): I = Hot(S, p, 1), mean m | as stated | none |
| AmenableGroups §9.7 (the addition) | ℕ; ∅; right-zero {u, w} | δ_k(· + k + 1) = 0; on ∅, 1 = 0; f(· + a) ≡ f(a) | true; follows from §9.2 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes with a real scaling, apartments, frames, M_F, site_F | |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | open head | yes: certificates and their bound | the condition b_i ≤ p·a_i there belongs to spread families, as the README says |
| 1.3 | ArithmeticTensorProductFormula §1.1 | open head | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ, w(∅) = 0 | |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | open head | yes: the minimax lemma with the three hypotheses quoted | |
| 1.4 | AmenableGroups §9.2 | main | yes: Markov–Kakutani for a commuting family, any index type | |
| 1.4 | AmenableGroups Layer 9 (the section this package adds) | the package's addition | yes | main has no 9.7 and mentions none |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes: Λ({⟨x, ·⟩ > c}) = 1/c | |
| 1.5 | ArithmeticTensorProductFormula §1.1 | open head | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | open head | heading "Pairs, books and devices" | text not reread this round |
| 1.13 | ArithmeticTensorPrices §§3.1 and 4.1 | main | yes: P-closeness with g ∈ ℤ for reals, dyadic height, ⪯₂ | |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | open head | yes for §3.1 (layouts, finite support for finite X); headings of §§3.2 and 4.1 | |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes: crude prices of charge k with a flag, width, distance | |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | open head | yes | |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes: λ₁(L) > √n, no translate of L* avoids the closed √n-ball | |
| 2.8 | ArithmeticTensorPrices §2.5 | main | yes: balls with any centres c_v, and the normalised form used | |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | main | yes: closed subgroups of ℝⁿ; extension of characters | |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | open head | headings exist | outline (T2) |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | open head | §6.2 read (hc); the other headings exist | |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | open head | headings exist | outline (T2) |
| AmenableGroups §9.7 | AmenableGroups §9.2 | main | yes | the unit's own needs line |

Dependency check: `depcheck: 99 roadmaps, 423 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)` and `sections: 0 finding(s) against 14d131bf4532 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 7 of 7 in `packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean` (2 definitions, 1 structure, 4 theorems) against the README and their elaborated types; no binder lost, no `set_option`, no `lemma`, no sorry'd data, imports by module. The declaration of the addition was read against its unit; the supplier's `Suggested.lean` imports all of Mathlib, so it needs no import line.
- Targets read: 13 sections and the unit AmenableGroups §9.7, every line.
- Headline theorems: characters over places (stated, 2.8(a) and (b)); means (stated, 1.4(a) and (c)); the product formula from modular prices and costs with chip agreement (not statable at the pins; the module docstring names each and what it lacks). No padding: 2.8(a) is the filed form and stays beside (b); 1.4(b) is not restated in Lean.
- Locators verified: the 18 printed-number locators of OAI26RHE reread (headings 3.1.2–3.1.4 at pp. 115, 117, 119; 3.4.1–3.4.8 at pp. 173–184; Theorem 3.5 and (3.1) p. 114; (3.2) p. 116; Definition 3.19 p. 120; 3.4.1.2 p. 174; Definitions 3.56 and 3.57 pp. 177, 178; the basis formula p. 179; the running head gives the printed page). Of OAI26lib, Config/Cost.lean was read in full against 1.3; the other library files were not reopened this round (round 1 read 18).
- Checks tested: 38 in the README and 3 in the unit; the numerical ones recomputed (table). None false, none vacuous.
- Supplier citations checked: 20 rows above; the "named, not used" sections exist under their headings.
- Pinned declarations found at the pin: `LinearMap.exists_extend`, `riesz_extension`, `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `Ideal.absNorm_span_singleton`, `Ideal.natAbs_pow_inertiaDeg`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective`, `NumberField.FinitePlace.mk`, `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`, the `DivisibleBy` instance of `AddCircle`, `PadicComplex.isAlgClosed`; Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree` (for a ring map into a normed division ring over ℚ_p).
- Ownership: no `Suggested.lean` at an open head declares a mean on a set, a finite place as a prime with an embedding, or one of the seven names; AmenableGroups on main states amenability of commutative groups (§6.3) and nothing for semigroups; ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII and PartIV and ActivationOfProjectedProducts are targets on the board with no roadmap text, so "planned" is accurate and none stands on a `*Needs:*` line.
- The addition: Layer 9 of AmenableGroups on main ends at §9.6, in the form the unit takes; the unit carries no record line and no source, and its statement follows from §9.2 by its route. The supplier's Scope leaves Day's fixed point theorem for amenable semigroups outside; the unit states neither that theorem nor a notion of amenability of semigroups.
- Policy: the pull request changes only the package folder and its reports; no pull-request number, process narrative or machine path in the README, the docstrings or the unit.
- Filed text: 12 sections compared (with the scope, statuses, notation and "owned elsewhere" paragraphs); departures: none. §1 and the modular prices that board issue 40893 cites from ArithmeticTensorProductFormulaPartX are stated here (1.1, 1.13), each saying where it belongs, that roadmap having no text to cite; §4's addition is the unit §9.7 with (c) beside the filed (b); §8 is 2.8(a) as filed with (b) added beside it; §10(a) is stated for every field, as the filed text says the library has it. Every status is as filed.

Source independence: 10 passages compared with 2 sources (five docstrings and definitions of Config/Cost.lean; Theorem 3.5, 3.4.1.2, Definition 3.57, the basis-formula paragraph and the headings of 3.4.7–3.4.8 of the manuscript), none shared beyond formulas and identifiers given as locators; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE 3.1.2–3.1.4 and 3.4.1–3.4.8: independent; the library has no table of contents, and the order of the sections is the one their `*Needs:*` lines force.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 rests on the transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

Scope: POSSIBLY OUT OF SCOPE — field: number theory and functional analysis. Decision 1 covers the cost class, the definitions and 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11, carried by the OpenAI formal library (openai/math, unrefereed). The lead headline 2.8(b) (budget 2n·log n) and 1.4(c) are in neither development and cite no refereed source: (b) is derived here from ArithmeticTensorPrices §2.5, (c) from AmenableGroups §9.2. No source author matches the pull request's author.

## Not verifiable

- Elaboration: this pass runs no Lean. The recorded elaborated types were compared with the README; the addition's declaration was read by hand.
- The T2 routes of 2.9, 3.10(a) and 3.11(a), (b), and the definitions of 1.5, 2.6, 2.7, 3.10 against the library: the library files other than Config/Cost.lean were not reopened this round.
- Definition 3.57 of OAI26RHE: the extraction (OAI26RHE line 9173) prints the factor of ν_t with its fraction bar lost; the Riemann-sum reading for Λ agrees with the README's 2/t.

## Source issues

- none

## For the human reviewers

- Scope: 2.8(b) and 1.4(c), stated in `Suggested.lean`, are the roadmap's own strengthenings of the library's `decompose` and `invariant`; no refereed source is cited for either, and decision 1 does not name them.
- Ownership: the board target of ArithmeticTensorProductFormulaPartX was filed as owner of sites, steps, mixes and modular prices of a scene; this package states them (1.1, 1.13) and says that roadmap is to cite them.
- Licence: `Suggested.lean` restates, under other names and binders, declarations of openai/math (RankCircuits/Mean.lean, RankCircuits/PF/Characters.lean), Apache-2.0 with the copyright placeholder unfilled.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4e16140fd8171e3df014fc78bc74c7e9ed7ace59", "job": "RT-PressureLawsAndTaggedPacketsPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-l"} -->
