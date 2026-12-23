<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44102#issuecomment-8013302707 -->
Red team round 2 pass a (claude) of 97b1e84

Verdict: needs_changes

**Source independence:** 18 passages compared with 2 sources (6 of OAI26RHE, 12 files of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 173 of 196 locators (file locators against printed numbers of OAI26RHE); contents compared with OAI26lib (its folders Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind) and with OAI26RHE 3.4.18–3.4.34, §3.5, §3.9: independent (DeskTheory is split over Layers 2 and 3, Layer 3 draws on three folders, the manuscript's 3.4.24 and 3.4.30–3.4.31 lie inside the run that Layer 2 is compared with, and the order of the layers is forced by the needs lines of 2.3, 3.6, 4.9, 4.12 and 5.11).

**Research link:** The roadmap restates the instances of the pressure laws, harvest, rebates and Gaussian coupons that OpenAI (2026), manuscript OAI26RHE and its formal library, use toward the Riemann hypothesis for elliptic L-functions; it applies the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law. Rests on the README's Summary and on OAI26RHE §§3.4, 3.5, 3.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26RHE and OAI26lib (openai/math, unrefereed; read at commit 25d68c0, folders RankCircuits and EllipticRank/Apex/Wind, which carry every headline). Field: number theory and probability, mathematics. The author of the sources is OpenAI; no name matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII carry no section sign, so the section check reads none of them, and the reason given for leaving them so no longer holds

   Re-raised: C01 of the round-2 repair of the package, which answered "not actionable in this
   package: PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII are board
   designs, not roadmaps of the repository or of an open roadmap pull request".

   That reason was right when it was written and is wrong now: both roadmaps are open roadmap pull
   requests (PressureLawsAndTaggedPacketsPartII at head fa88cf9, PressureLawsAndTaggedPacketsPartIII
   at head ceecbcd), and both are earlier in the merge order. What is lost while the citations stay
   unsigned: the README cites these two roadmaps 99 times in the form "Name 1.2" (for example the
   needs lines of 2.2, 2.3, 2.12, 3.6, 3.7, 4.9, 4.12 and 5.11 and the Dependencies paragraphs of
   Layers 2 to 5), and the section check, run on the README as it stands, reads the citations of six
   roadmaps at their open heads and neither of these two: its line names PressureLawsAndTaggedPackets,
   PartXI, ArithmeticTensorProductFormula, MetricUltraproductsOfNormedRings, PartXII and
   ArithmeticTensorProductFormulaPartII only. So no tool checks that the cited sections of Parts II
   and III exist, the two supplier edges on which every headline of Layers 2 to 4 rests are invisible
   to the merge order built from these lines, and a later renumbering in either roadmap would break
   this one silently. The two sibling roadmaps themselves write the signed form
   ("PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3" in the needs line of
   PressureLawsAndTaggedPacketsPartIII 1.2).

   How I know the repair is safe: on a copy with a sign put before each of the 99 ids, the section
   check names both roadmaps among those read (PressureLawsAndTaggedPacketsPartII at fa88cf9 and PressureLawsAndTaggedPacketsPartIII at
   ceecbcd) and reports "0 finding(s)", and
   the dependency check reports "0 problem(s)". I also opened every cited section of the two (1.1,
   1.2, 1.3, 1.13 of Part II; 1.1, 1.2, 1.3, 3.6, 3.7, 3.8, 4.9 of Part III) at those heads: each
   exists and states what is used (table below).

   The smallest change: write each of these citations with its sign, "PressureLawsAndTaggedPacketsPartII
   §1.2", and the two lists of the Scope section as lists with a double sign and the full name:
   "PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3" (line 574) and
   "PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9" (line 576); the
   docstring of `Suggested.lean` already has the signed form. No statement changes.

**Summary.** One finding (P2), no small correction, no format note. Every finding, correction and
note of round 1 is repaired at this head, and the repair of 2.2 (the ten laws of a lab, matching,
the hot lab's tests, the mounted price) agrees with the library files it restates, which I opened.
The one finding is about form with a consequence for the tools: the 99 citations of
PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII carry no section sign,
so the section check reads none of them; the reason for which they were left unsigned (both
roadmaps were then only designs on the board) has lapsed, since both are now open roadmap pull
requests. No mathematical statement was found false; all computed values are in the tables below.

Source independence: 18 passages compared with 2 sources (6 of OAI26RHE, 12 files of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 173 of 196 locators (file locators against printed numbers of OAI26RHE); contents compared with OAI26lib (its folders Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind) and with OAI26RHE 3.4.18–3.4.34, §3.5, §3.9: independent (DeskTheory is split over Layers 2 and 3, Layer 3 draws on three folders, the manuscript's 3.4.24 and 3.4.30–3.4.31 lie inside the run that Layer 2 is compared with, and the order of the layers is forced by the needs lines of 2.3, 3.6, 4.9, 4.12 and 5.11).

Research link: The roadmap restates the instances of the pressure laws, harvest, rebates and Gaussian coupons that OpenAI (2026), manuscript OAI26RHE and its formal library, use toward the Riemann hypothesis for elliptic L-functions; it applies the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law. Rests on the README's Summary and on OAI26RHE §§3.4, 3.5, 3.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26RHE and OAI26lib (openai/math, unrefereed; read at commit 25d68c0, folders RankCircuits and EllipticRank/Apex/Wind, which carry every headline). Field: number theory and probability, mathematics. The author of the sources is OpenAI; no name matches the pull request's author.

## Round 1, finding by finding

Pass b, F01 (P2), the laws of a lab named but not stated: **repaired.** 2.2, bullet *Labs and
kits* (line 119), now states each law, for example "*exact*, cost(h, x, w + {(d, l, f)}) ≤ cost(h,
x, w) when x holds f at core(h) and at core(d); *shallow*, … when w contains (e, l, f) with d ≤ e;
*diff*, cost(h, x, w + {(d, l, f − g)}) ≤ cost(h, x, w) when w contains (d, l, f) and (d, l, g)".
I compared all ten with the structure `Lab` of OAI26lib DT/Lab.lean (fields cost, base, prod,
pull, mono, free, convex, anchor, exact, shallow, diff): hypotheses and conclusions agree, the
legitimacy hypotheses included, and Mix_s on tapes is the library's inductive relation (refl, add,
read). The same repair stated matching (DT/Recover.lean, Amend, Match: agrees), the metered bill,
the mounted price and the lab's price (DT/Meter.lean stage and meter, DT/Mount.lean raw and mount,
DT/Run.lean pay: agree, the last being the limit along atBot minus the price at the flavour under
0), and the tests of the hot lab, whose six components fit the tests (F, U, x, w, h, d) with
target r ↦ h + d·r of PressureLawsAndTaggedPacketsPartIII 1.2. No new error: the added Check
"A lab needs exact, shallow and diff" is true (computed below).

Pass a, C01 (comparisons promised by the contracts but absent): **repaired.** 4.8 has "Compared,
not used: SieveMethodsAndPrimePatterns §0.11a counts the lattice points of convex bodies by
successive minima and by volume …" (line 389) and 5.10 has "Compared, not used: for a finite set S
containing 0 and a unit vector e orthogonal to S, the case N = {e}, U = {0}, U′ = S …" (line 503).

Pass a, C02 (the far-point case needs 0 ∈ S): **repaired.** Scope (line 578) and the contract of
LowRankRandomizedAndTensorApproximation §3.6 (line 672) read "Its case N = {e}, U = {0} is the
far-point limit of ArithmeticTensorProductFormula §1.2(c) for sets containing 0."

Pass a, C03 and pass b, C02 (2.2 did not cite where tests, contexts, sites and core are defined):
**repaired.** The needs line of 2.2 (line 150) lists "PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4,
1.5, 1.6, 1.7, 1.8, 1.9 and 2.1; PressureLawsAndTaggedPacketsPartII 1.1; …", and the Conventions
(line 39) say "Sites, the site 0, core(r) = (r, 0) and Mix_t on sites are those of
PressureLawsAndTaggedPacketsPartII 1.1".

Pass a, N01 and pass b, N01 (`stdGaussian` without namespace in the added unit): **repaired.**
The unit's needs line reads "Mathlib `ProbabilityTheory.stdGaussian`,
`ProbabilityTheory.stdGaussian_map`, …"; both are in
Mathlib/Probability/Distributions/Gaussian/Multivariate.lean at the pin.

Pass a, N02 (the manuscript's rate lost): **repaired.** 3.6 (line 313) reads "bounds the final
entropy by O(M^(−1/2)) by copying with a mask"; OAI26RHE line 10762 has that rate.

Pass b, C01 (Parts XI and XII presented as later consumers): **repaired.** The Summary names only
"PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartX" as planned consumers and
line 13 lists Parts XI and XII among the suppliers.

Pass b, C03 (least radius of a tiling of ℤ): **repaired.** The Check (line 400) reads "the least
radius the definition allows is its floor 1, attained by [0, 1), while without the floor ρ ≥ 1 the
tile [−1/2, 1/2) would give 1/2, the least possible".

Pass b, N02 (consumers described as written): **repaired.** Downstream consumers now say "is
planned to build" and "are planned on the sections named" (lines 557–558).

## Running table: Suggested.lean declarations

No section `variable` is in scope anywhere in the file; every binder is in the declaration's own
signature. The elaborated types supplied with the brief agree with the README statements (compared
one by one; the file is unchanged since round 1 and I ran no Lean).

| Declaration | README | Instances tried and values | Result |
| --- | --- | --- | --- |
| `IsPeriodSource` (def) | 3.5(b) | p_n = n on ℕ⁺, δ = 0.4: t = k + 1/2 at distance 0.5 from every period, so not a source; A empty: second clause fails | determines the notion; agrees with DT/Sweep.lean `Source` (pos, late) |
| `isPeriodSource_mul_log` | 3.5(b) | D = 2, t = 20, δ = 0.1: window e^9.95 = 20952.2 < p ≤ e^10.05 = 23155.8 holds 227 primes, least 20959 (counted); log p > 0 for p ≥ 2 gives positivity | true; hypotheses `hG`, `hcofin` are the README's |
| `exists_colour_period_cover` | 3.5(e) | I empty: `hcol` is false (atTop on ℝ is proper), vacuous; A empty: no source; n = 0 cannot be returned since the cover clause needs some j; route recomputed: errors ε/3 + n·δ/L ≤ ε/3 + ε/3 in (c), δ/4 + δ/4 < δ/2 in (e) | true; same quantifier order as DT/Sweep.lean `cover` (i, a, J before M) |
| `Mom`, `dir`, `slopeOf` | 5.10 | slopeOf(dir x) = x; at p_∗ = 0 the value is 0 and is multiplied by max(p_∗, 0) = 0 in `lintegral_angular` (0·∞ = 0 in ℝ≥0∞) | real bodies on `EuclideanSpace` |
| `angularConst` | Conventions, 5.10 | d = 0, 1, 2: (2π)^(−(d+1))·(1/2)·Γ((d+2)/2)·(4π)^((d+2)/2) = 1, 0.5, 0.318310 | body is the stated integral; exponents parse as −(d+1)/2 and −r²/(4π) |
| `angular` | 5.10 | d = 1: density (1/2)(1 + x²)^(−3/2), total mass [x/(2√(1+x²))] from −∞ to ∞ = 1; ι empty: unit mass | ‖dir x‖^(d+2) = (1+‖x‖²)^((d+2)/2); agrees with WI/Angular.lean (normalizer at n = d+1, dens) |
| `cutOut` | 5.10 | A = ∅: all slopes; A = {0}: all slopes; A = {p ↦ p_∗}: none | as README |
| `lintegral_angular` | 5.10(b) | g = 1: left 1, right √(2π)·E[g₁⁺] = √(2π)/√(2π) = 1; ι empty and g = c: c = c | true |
| `angular_eq_multivariateT` | 5.10(g) | t density at ν = 2, S = I/2: Γ((d+2)/2)/((2π)^(d/2)·2^(−d/2))·(1 + ‖x‖²)^(−(d+2)/2) = Γ((d+2)/2)π^(−d/2)(1+‖x‖²)^(−(d+2)/2); `multivariateTMeasure 0 ((1/2)•1) 2` has ν = 2 > 0 and S positive definite, so it is not the junk zero measure | true; argument order (m, S, ν) is the pinned definition's |
| `angular_cutOut` | 5.10(h) | A = ∅ and A = {0}: 1 = √(2π)·∫_(q_∗>0) q_∗ dγ = 1; A = {p ↦ p_∗}: 0 = 0; d = 1, K = [−1, 1]: 1/√2 on both sides (0.707107) | true; the zero form is excluded on the right, as it must be |
| addition `SieveLattice.card_mul_measure_le_of_tiling`, `SieveLattice.measure_le_card_mul_of_tiling` | SieveMethodsAndPrimePatterns §0.12 | ℤ, T = [0,1), ρ = 1, B = [0, N]: N − 1 ≤ N and N ≤ N + 3; T = [0, 2) (no tiling), ρ = 2, B = [0, 7]: 4·2 ≤ 7 fails, so `htile` is needed | true; `[BorelSpace E]` makes translates of T measurable |
| addition `tendsto_gaussianWidth_union_smul_sub` | LowRankRandomizedAndTensorApproximation §3.6 | N = {e}, U = {0}, U′ = S ∪ {0}: limit w(S ∪ {0})/2; N = {0} (excluded by `hN`), U = {−1}, U′ = {−1, 1} in ℝ: difference 0.398942 against 0.797885; n = 0: N = ∅, constant | true; `gaussianWidth` takes a `Set`, as the supplier's definition does |

Padding probe: none of the five theorems follows by one tactic or one library lemma (the first
needs the prime number theorem, the last three a change of variables); the six definitions are
used by the theorems.

## Running table: README targets

| Statement | Instances tried and values | Result | Change |
| --- | --- | --- | --- |
| Conventions: toll, W, c_d | toll(3, 2) = 1.098612/9 = 0.122068; W(log 10) = log 210 = 5.347108; c_0 = 1, c_1 = 0.5, c_2 = 0.318310 | true | none |
| 1.1(o), (a), (b) | one desk, entropy e: Q(s, exact(d, id)) = (d − s)e from the reveal law; s′ < s gives 0, not (s′ − s)e; indicator of 0 on ℤ/3: pairs (1, 1), (1, 2) have equal (f(x), f(y)) = (0, 0) and f(x − y) = 1, 0 | true; "≤" read from PressureLawsAndTaggedPackets §1.6 (Can) | none |
| 1.1(d) | one desk, s = −1, t = 0, u = exact(0, id): second clause (x + 1)e ≤ e + xe, equality; third clause's hypothesis "u shifted by −x ≤ t + reveals(s)" fails at x = 0 exactly where PressureLawsAndTaggedPacketsPartXI §0.15(b) fails without s ≥ 0 | true, consistent with that section's negative control | none |
| 2.2(o), horizons | A₀ = ⋃[2n, 2n+1) or its complement in [0, ∞) lies in slow, neither in atTop; {x : x(0) ∈ A} ∈ tick(atTop) ∖ atTop | true; agrees with DT/Clock.lean (tick, exists_fixed) | none |
| 2.2(o), credits | B additive: tight forces m = B; m = 0 fails tightness when B(x) > 0 at ε < B(x); m′(x) ≥ m(x) + ε + m(0) > m(x) | true; agrees with DT/Credit.lean (Admissible, Credit, exists_credit) | none |
| 2.2 labs | counting model C_φ(x) + #w: sizes equal on Mix_s triples, additive on sums, so 7 laws hold; adding a query raises it by 1, so exact, shallow, diff fail | Check true | none |
| 2.2 matching | x holds g at p, q, Mix_t(p, q, m): C(x) ≤ C(x + record(m, g)) ≤ (1 − t)C(x) + tC(x) by mono, convex, free | equal costs | none |
| 2.2 hot lab | value of ω_(1,j)∘f is (x(j) − x(j−1)^p)/p = (Dx)(j) with D of PressureLawsAndTaggedPackets §1.4; p = 2, U ⊂ {1 < q₁ < 2}, d − h = 1: j = −1 gives 1 > log 2, j = −2 gives 0.5 ≤ 0.693147 | consistent | none |
| 2.2 potential, heights | cold price under 0 is 0 and P_fin ≤ 0, so pot_x(0) ≤ flux at s = ∅; cap ≤ budget ≤ pot_x(0), so ht_x ≥ 0 | consistent with the API | none |
| 2.3 Checks | weight(∅) = √(2π)·E[g₁⁺] = 1; chamber({H}) = {q₁ > 0, q₁ < 0} = ∅ | true, as PressureLawsAndTaggedPackets §2.4 | none |
| 3.4 | 10 < p ≤ 20: log 46189 = 10.740497, /10 = 1.074050 against e^(log 2) − 1 = 1; y < x: 0 = max(0, y − x) | true | none |
| 3.5(a) | one period p: distance of p/2 + kp to pℤ is p/2; \|t − x_i p_i\| ≤ p_i/Q < ε with Q > p_i/ε; I empty: y ≤ Q⁰ = 1 | true; `TauCeti.simultaneous_dirichlet` has this form (real Q > 1, bound Q⁻¹) | none |
| 3.6(a) | j < 0: nodes (j, Frob^j σ), (0, σ), overlap e_0, e_0·μ = log p; j > 0: e_j·μ = p^(−j) log p; variant p^(−j) log p at j = −1 would give p^(−pm) | agrees with PressureLawsAndTaggedPacketsPartIII 3.7 and DT/Shadow.lean (toll, norm_tag) | none |
| 3.7 Checks | 2^(0.1) − 1 = 0.071773; log 1.1 = 0.095310; log(2/1.9) = 0.051293 | true | none |
| 4.8(c) | ℚ(i): matrix ((1, 1), (1, −1)), det −2, 4 = \|−4\|; pairing at x = y = i: −1 − 1 = Tr(−1) | true; agrees with AN/Box.lean (hart_det, integerTiles_exists) | none |
| 4.8(d) | ball of dimension 2n, radius √(2n)·r: lower bound is n! ≤ n^(n+1)e^(1−n), upper is n! ≥ (n/e)^n; n = 1: 2π = 2π ≤ 17.079468; #I = 1: 2 ≤ 4.132731 | true | none |
| 4.9 Checks | free(1) = −1/2 = gauge_0(1); Γ′(2) = 1 − γ = 0.422784 | true | none |
| 4.12 | Destruction from WAPI, Laws, Harvest, Rebates | PressureLawsAndTaggedPackets §5.8 takes exactly these | none |
| 5.10(b), (g) | c_d = Γ((d+2)/2)/π^(d/2) for d = 0, …, 8: 1, 0.5, 0.3183, 0.2387, 0.2026, 0.1900, 0.1935, 0.2117, 0.2464: minimum 0.1900 ≥ 0.18 ≥ (1/10)^(d+2) | true | none |
| 5.10(c) | ArithmeticTensorProductFormulaPartII §1.4(g) at n = d + 1: Γ((d+2)/2)π^(−d/2)‖x‖^(−(d+2)) = c/‖x‖^(d+2) | agrees | none |
| 5.10(f), Checks | K = [−1, 1]: √(2π)·(1/(2π))·√(π/2)·√2 = 0.707107 = ∫(1/2)(1+x²)^(−3/2); without √(2π): 0.282095; ι empty: weight({−e₁}) = 1 | true | none |
| 5.11 Checks | (1/√2)·log 2 = 0.490129 | true | none |

## Supplier citations

Roadmaps not on main were read at the heads of the open pull requests that add them:
PressureLawsAndTaggedPackets (4300cfd), PartII (fa88cf9), PartIII (ceecbcd), PartXI (820666f),
PartXII (496b84b), ArithmeticTensorProductFormula (f8019b2), ArithmeticTensorProductFormulaPartII
(06f62f9), MetricUltraproductsOfNormedRings (7fcc237). The others are on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, determination, Can, ≤, the four cited facts |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, contexts, Q, ent, reveals |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes | yes | the flow laws; nonnegativity of costs and ent |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes | yes | (a) shift invariance, (c) entropy calculus, (d) triangular law; (b) needs s ≥ 0, as 1.1(d) says |
| 2.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, cells, positive cells |
| 2.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal models, words, cuts |
| 2.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | δ, D, ghost_j, A_inf, lifted projection |
| 2.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, proj, N_w, labels (F, U, k) |
| 2.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | probes (d, l, g), Can |
| 2.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts |
| 2.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws |
| 2.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, ports, tickets, certified rays |
| 2.2 | PressureLawsAndTaggedPackets §2.1 | yes | yes | world rules, WAPI |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.1 | yes | yes | sites, core, Mix_t on sites; unsigned (S01) |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.2 | yes | yes | configurations, holding, record, Mix_t; unsigned (S01) |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.3 | yes | yes | costs, flavours, laws mono (y good), free, convex, pf; unsigned (S01) |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.1 | yes | yes | (c) compactness of realizable functions; unsigned (S01) |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.2 | yes | yes | tests (F, U, x, w, h, d), arenas, Arenas for C; unsigned (S01) |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | (d) WAPI holds; unsigned (S01) |
| 2.3 | §2.2 | yes | yes | own section |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.2, 2.3, 2.4 and 2.5 | yes, each | yes | flow laws; Probing; Grading; Angular with weight and chamber; Sensors and Laws |
| 2.3 | PressureLawsAndTaggedPacketsPartII 1.2 | yes | yes | rate; unsigned (S01) |
| 2.3 | PressureLawsAndTaggedPacketsPartII 1.3 | yes | yes | diag, cert, clusters; unsigned (S01) |
| 2.3 | PressureLawsAndTaggedPacketsPartIII 1.1 | yes | yes | (c); unsigned (S01) |
| 2.3 | PressureLawsAndTaggedPacketsPartIII 1.2 | yes | yes | arenas; unsigned (S01) |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes | yes | compactness of norm profiles |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes | yes | w(S) with the factor √(2π), w(∅) = 0 |
| 2.12 | §§2.2 and 2.3 | yes | yes | own sections |
| 2.12 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 2.12 | PressureLawsAndTaggedPacketsPartIII 1.2 | yes | yes | Arenas for C; unsigned (S01) |
| 2.12 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | (d); unsigned (S01) |
| 3.5 | §3.4 | yes | yes | own section |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes | yes | simultaneous Dirichlet approximation; realised by `TauCeti.simultaneous_dirichlet` |
| 3.6 | §§1.1, 2.12, 3.4 and 3.5 | yes | yes | own sections |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6 | yes, each | yes | Tag; desks; world rule (ix); quiet clause; image desk; sensor law and rewards; Harvest |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes | yes | (a) Frobenius elements; unsigned (S01) |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes | yes | prisms, PrismAPI, e_j·μ = p^(−j) log p, overlaps at unramified p; unsigned (S01) |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.8 | yes | yes | PrismAPI holds; unsigned (S01) |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | (a) branch kernels, (c) WAPI from PrismAPI; unsigned (S01) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes (under ShortGRH) | yes | decomposition, inertia, Frobenius elements |
| 3.7 | §1.1 | yes | yes | own section |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7 | yes, each | yes | Tag; PowerTag; batches; Probing; Rebates with overlap and AddBound |
| 3.7 | PressureLawsAndTaggedPacketsPartIII 3.6, 3.7, 3.8, 4.9 | yes, each | yes | as for 3.6; unsigned (S01) |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12 | yes, each | yes | har and Cube; span; r_F, within 1 of the least radius |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes | yes | (b) the two box bounds, same hypotheses |
| 4.8 | SieveMethodsAndPrimePatterns Layer 0 (§0.12) | the unit this package adds | yes | 0.12 is the next free id after 0.11a on main; nothing on main states it |
| 4.9 | §4.8 | yes | yes | own section |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12 | yes, each | yes | batches; edge and target; marker clause; Gaussian, alphabets, feeG; r_K |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes | yes | (b) a place with r : O_K → ℤ/p for every number field; unsigned (S01) |
| 4.12 | §§2.2, 2.3, 2.12, 3.6, 3.7 and 4.9 | yes | yes | own sections |
| 4.12 | PressureLawsAndTaggedPackets §§2.11 and 5.8 | yes, each | yes | Destruction; WAPI, Laws, Harvest, Rebates give it |
| 4.12 | PressureLawsAndTaggedPacketsPartII 1.13 | yes | yes | modular prices of a scene; unsigned (S01) |
| 4.12 | PressureLawsAndTaggedPacketsPartIII 1.3 | yes | yes | (c) costs with Arenas; unsigned (S01) |
| 4.12 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | (d); unsigned (S01) |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4 | yes, each | yes | frames and q₁; Λ; weight(N) = √(2π)∫_chamber q₁ dγ |
| 5.10 | ArithmeticTensorProductFormula §1.1 | yes | yes | the width w |
| 5.10 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (g) the density of Λ |
| 5.10 | StandardDistributions §§10.4 and 11.1 | yes, each | yes | chi law; multivariate t, representation and density |
| 5.10 | LowRankRandomizedAndTensorApproximation Layer 3 (§3.6) | the unit this package adds | yes | 3.6 is the next free id after 3.5 on main; §3.1 on main defines the width |
| 5.11 | §§2.2, 2.3 and 5.10 | yes | yes | own sections |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5 and 2.4 | yes, each | yes | cells; proj; the chamber clause of Angular |
| 5.11 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | (d); unsigned (S01) |

Compared only (opened, each states what the README says of it): AnalyticNumberTheoryPartI §0.8
(x ≥ 319, two-sided 1/(2 log x)), ExplicitPrimeCounting Layer 7, SieveMethodsAndPrimePatterns
§0.11a, GeometryOfNumbersAndQuadraticArithmetic §4.1, ConvexAnalysisAndDuality §1.4,
ArithmeticTensorProductFormula §1.2, SpectralPointsOfPlacedTensors §8.1.

## The two supplier additions

- SieveMethodsAndPrimePatterns §0.12: belongs to Layer 0 beside §0.11a (lattice-point counts); it
  is general (any family of points, any translation-invariant Borel measure on a normed group) and
  not shaped by this roadmap; nothing on main, in the open roadmaps, Mathlib or Tau Ceti states it
  (Mathlib has the fundamental domain and its measure, which the unit cites); it has the form of
  the layer's last unit; its three Checks are true (computed above) and the third is a real
  negative control. No source is cited; the statement follows from the proof sketch given.
- LowRankRandomizedAndTensorApproximation §3.6: belongs to Layer 3 after §3.1; general (any finite
  N of nonzero vectors, any U ⊆ U′); the route (support function max(t·h_N, h_X), difference in
  [0, h_(U′) − h_U], null hyperplanes, dominated convergence) proves it; both Checks true. The
  bullet form follows §§3.1–3.5.

## Checks run

Dependency check on the README as it stands:

    depcheck: 103 roadmaps, 459 edges, 0 problem(s)

Section check on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED, HELD or moved line. The second output is the witness of S01: Parts
II and III are absent from the list of roadmaps read.

## Verified sound

- Declarations read: 12 of `Suggested.lean` and 3 of the two addition files; all match their README
  statements; no `set_option`, no `lemma`, no sorry'd data, imports by module.
- Targets read: 12 sections (1.1, 2.2, 2.3, 2.12, 3.4–3.7, 4.8, 4.9, 4.12, 5.10, 5.11 counted with
  their clauses), every line of the README and of both units.
- Locators verified: 14 of OAI26RHE against its text (Theorem 3.24 p. 122; 3.4.18 p. 200; 3.4.24
  p. 209; 3.4.30 p. 222; 3.4.31 p. 223; 3.4.34 p. 228; §3.5 p. 231; Definitions 3.141 p. 288, 3.144
  p. 290, 3.145 p. 291; 3.9.2.8 p. 300; the rate at 3.4.24), and 26 files of OAI26lib opened at
  commit 25d68c0 with the declarations the README names in them (Lab, Recover, Meter, Mount, Run,
  Kit, Clock, Credit, Sweep, Estate, Laws, Bloom, Shadow, Tiling, Box, Gaussian, Rebate, Sector,
  Angular among them).
- Checks tested: 31 of the README and 5 of the units, all true, none vacuous; values in the tables.
- Sibling citations checked: 62 rows above and 7 comparisons; pinned declarations checked by name
  and file: 24 of Mathlib and 4 of Tau Ceti, all present (`Chebyshev.tendsto_theta_div_atTop` in
  Mathlib/NumberTheory/LSeries/WeakPNT.lean; `TauCeti.Probability.multivariateTMeasure` with
  arguments (m, S, ν)).
- Headline theorems: the pressure laws, harvest, rebates, Gaussian coupons, every interface, fresh
  sector desks and mass as chamber weight in a frame are not statable at the pins (no scenes,
  setups, costs or arenas there) and the module docstring names each with what it lacks; the
  statable ones (3.5(b), 3.5(e), 5.10(b), (g), (h)) are stated.
- Policy: the pull request changes only the package folder; no pull-request number, process word or
  machine path in the README, the Lean file or the units.
- Filed text: 11 sections compared; departures: none

## Not verifiable

- That `Suggested.lean` and the two addition files elaborate: I ran no Lean in this pass; the
  elaborated signatures supplied with the brief are those of the unchanged file.
- The T2 routes of 2.3, 3.6(b), 3.7(a), 4.8(d) and 4.9(a) beyond the assembling theorems: the
  library's files for the intermediate steps were not opened; the roadmap gives
  them as outlines and says so.
- That the library builds: the README makes no claim that rests on it.

## Source issues

- none

## For the human reviewers

- Licence: both sources are machine-written and unrefereed, from the repository openai/math, whose
  licence file is Apache-2.0 with the copyright placeholder unfilled (`sources.toml`, version notes);
  the README restates definitions of its Lean files in prose.
- Reuse: the names `IsPeriodSource`, `exists_colour_period_cover`, `dir`, `Mom`, `angular` echo the
  library's `Source`, `cover`, `dir`, `Mom`, `angular` (DT/Sweep.lean, WI/Sector.lean,
  WI/Angular.lean); statements and binders are written anew on `EuclideanSpace`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "97b1e848df094632930ca9943f09e31e44130359", "job": "RT-PressureLawsAndTaggedPacketsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
