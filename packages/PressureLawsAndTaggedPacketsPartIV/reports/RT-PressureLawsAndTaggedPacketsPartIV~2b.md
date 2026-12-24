<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44102#issuecomment-8013665772 -->
Red team round 2 pass b (claude) of 97b1e84

Verdict: needs_changes

**Source independence:** 17 passages compared with 2 sources (4 of OAI26RHE, 13 comments and definitions of OAI26lib, among them all the text added in round 1), none shared beyond what the mathematics forces; largest share OAI26lib, 174 of 196 locators (103 distinct files); it has no table of contents, and against its folders (Flow, DeskTheory, Analytic, Rectangle, Wind) Layer 3 draws on three and Layers 2 and 4 on two each: independent; against OAI26RHE 3.4.18–3.4.34, §3.5 and §3.9 the sections are not in one-to-one order.

**Research link:** The setups built here are the instances of the interface classes of PressureLawsAndTaggedPackets that the OpenAI manuscript (2026) and its Lean library use towards packet estimates and the zeros of L-functions of elliptic curves over ℚ; this rests on the README's Summary and on OAI26RHE Theorem 3.24, 3.4.24 and §3.9, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, unrefereed), whose Lean files I opened for the headlines (exists_estate, Estate.chamber, sectorChamber, weight_eq_mass). Field: number theory. 5.10(g), (h) rest on Tau Ceti's multivariate t law. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII carry no section sign, so the section check reads none of them, although both roadmaps now have their text

   A needs line is what the merge order and the section check are built from, and eight needs lines of this roadmap (2.2, 2.3, 2.12, 3.6, 3.7, 4.9, 4.12, 5.11; lines 150, 188, 209, 315, 346, 422, 447, 535), the four Dependencies paragraphs of Layers 2 to 5 (lines 221, 363, 459, 552) and the Scope list (lines 574 and 576) cite these two roadmaps as "PressureLawsAndTaggedPacketsPartII 1.2", "PressureLawsAndTaggedPacketsPartIII 3.6" and so on, each id bare. Three of the cited ids are also section ids of this roadmap (1.1, 3.6 and 3.7: the needs line of 3.6 cites Part III "3.6" and that of 3.7 cites Part III "3.7"), which is the case in which an unsigned id is read as the roadmap's own or dropped. So four sections of Part II (1.1, 1.2, 1.3, 1.13) and seven of Part III (1.1, 1.2, 1.3, 3.6, 3.7, 3.8, 4.9), on which kits, the pressure laws, the harvest, the rebates and the Gaussian coupons all rest, are supplier edges that no tool checks: a renumbering in either part would break them silently.

   How I know. The section check on the README as it stands lists the roadmaps whose open heads it read (output below): PressureLawsAndTaggedPackets, its Parts XI and XII, ArithmeticTensorProductFormula and its Part II, and MetricUltraproductsOfNormedRings. Parts II and III are absent from that list. On a scratch copy in which only the sign was added after the roadmap's name (99 places of the form "Name id"), the same check reads "PressureLawsAndTaggedPacketsPartII (… at fa88cf9); PressureLawsAndTaggedPacketsPartIII (… at ceecbcd)" as well and reports 0 findings; the dependency check is unchanged (104 roadmaps, 465 edges, 0 problems). I then opened both heads: every cited section exists and states what is used (table of supplier citations below).

   The package's second repair round left the bare form on purpose, with the reason that the two parts were then designs on the board and that a signed id gave nineteen unresolved lines; it said the form "stays until the two parts are content pull requests". They are now, and the signed form resolves, so that reason no longer holds. The last repair round did not touch the point, and added one more bare citation (Part II 1.1).

   The smallest repair: write the sign wherever Part II or Part III is cited with an id. On the needs lines and in the Dependencies paragraphs, `PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3`, `PressureLawsAndTaggedPacketsPartII §1.13`, `PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 4.9`, `PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9`, `PressureLawsAndTaggedPacketsPartIII §3.6`, `PressureLawsAndTaggedPacketsPartIII §§1.3 and 4.9`; in the prose, `PressureLawsAndTaggedPacketsPartIII §4.9(d)`, `§3.6(a)`, `§1.1(c)` and the like. Both parts already write each other's sections this way (Part III cites "PressureLawsAndTaggedPacketsPartII §1.13"), and the module docstring of `Suggested.lean` already writes "PressureLawsAndTaggedPacketsPartII §§1.2–1.3".

**Summary.** One finding (P2), one small correction and one format note. Every finding, correction and note of round 1 is repaired at this head, and the repairs introduced no error: I compared each new definition of 2.2 with the library file it names. The finding is new in kind, not in place: the eleven sections of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII that this roadmap cites are written without a section sign, the section check does not read them, and both parts are now open roadmap pull requests against which the signed form resolves. No statement was found false; the filed text is carried without departure.

## C01 — In the hot lab of 2.2 the integer j is said to depend "on l and d only", while the condition that fixes it contains the anchor h

In the bullet *Hot labs, watching and estates* (line 122): "Here j = j(l, d) is an integer, depending on l and d only, with p^j·(d − h)·q₁ ≤ log p on U". For fixed l and d no single j satisfies this for every anchor: with p = 2, U inside {1 < q₁ < 2} and d = 1, the anchor h = 0 allows j ≤ −2 (sup of 2^j·q₁ is 2^(j+1) ≤ log 2 ≈ 0.693147), while h = −100 needs 2^j·101·2 ≤ 0.693147, so j ≤ −9. The library chooses j from l and d − h (OAI26lib DT/Translator.lean, Translator.wick: the dial at (l, d) is a choice for the label l and the depth d − c, c the anchor). Nothing stated depends on it, since the next sentence says the cost does not depend on the integers j. It would be enough to write "depending on l and d − h only", or "for the anchor h, depending on l and d only".

## N01 — Three sections assume WAPI without listing the section that defines it

The statements of 2.3, 2.12(a) and 5.11(a) assume WAPI (PressureLawsAndTaggedPackets §2.1); their needs lines reach §2.1 only through 2.2. Adding `PressureLawsAndTaggedPackets §2.1` to those three lines (3.6 already lists it) would let each statement be read from its own line.

## Round 1: each earlier remark at this head

| Earlier remark | Repaired passage at this head | Status |
| --- | --- | --- |
| Pass b, F01 (P2): a lab named ten laws and stated two | 2.2, *Labs and kits* (line 119): "*base*, cost(h, x, 0) = C_φ(x) for valid x; *prod*, cost(h, prod(x, y), w∘pr₁ + u∘pr₂) = cost(h, x, w) + cost(h, y, u) …; *pull* … for every bijection e : β → α; *mono* …; *free* …; *convex* …; *anchor* …; *exact* …; *shallow* …; *diff* …". Compared field by field with the structure Lab of OAI26lib DT/Lab.lean (lines 87–124 of the text I read): the ten laws, the hypothesis "legitimate at h", Mix_s on tapes (three constructors) and the tape product agree | repaired |
| F01, mobility through an unstated relation | line 118: "Two configurations on Ω *match* when some configuration is reached from each by finitely many *amendments*, an amendment adding record(m, g) for sites p, q, m with Mix_t(p, q, m) for some t ∈ [0, 1] … such that the configuration already holds g at p and at q". Agrees with Amend (chord, refl, trans), Match and Match.cost of DT/Recover.lean, and with Rail and Mobile of DT/Ready.lean (the slide for a ≥ 0, horizon-most s, against shift_(−a) of the configuration plus send(0, port)) | repaired |
| F01, the hot lab through "the library's translator" | line 122: "each query (d, l, f) of w with l = (F, U, k) becomes the k tests (F, p^j·U, h, ω_(n,j) ∘ f, 0, d − h) of R, n = 0, …, k − 1 … ω_(n+1,j) = p^(−1)·(ω_(n,j) − ω_(n,j−1)^p)". Agrees with Translator.scan (compile at dial, centre c, 0 and d − c) of DT/Translator.lean and with sensorWord, eval_word, Ready, test and compile of RC/WCompiler.lean; see C01 for one phrase | repaired |
| F01, the mounted price | line 119: "the *metered bill* is the lab's cost at h of the configuration c_s + send(h, π) + pull_π(m(t)) and the tape pull_π(w(t)), minus q_s … the *mounted price* … the limit of the metered bills along the horizon … The lab's *price* … the limit of the mounted prices as the anchor h → −∞, minus the price of x at φ under 0". Agrees with stage and meter (DT/Meter.lean), raw and mount (DT/Mount.lean) and pay (DT/Run.lean) | repaired |
| F01, the added Check | line 161, the price C_φ(x) + #w: recomputed, it has base, prod (#(w∘pr₁ + u∘pr₂) = #w + #u), pull, mono, free, convex (the three tapes of Mix_s have equal size, by induction on its constructors), anchor, and fails exact, shallow and diff by 1 | true |
| Pass a, C01: comparisons promised by the contracts and absent from 4.8 and 5.10 | 4.8 (line 389) "Compared, not used: SieveMethodsAndPrimePatterns §0.11a counts the lattice points of convex bodies …"; 5.10 (line 503) "Compared, not used: for a finite set S containing 0 and a unit vector e orthogonal to S …" (recomputed: the limit is ∫ over the half-space of h_S, half the width of S, so w(S ∪ {t·e}) − t → w(S)/2) | repaired |
| Pass a, C02: the far-point case holds only for sets containing 0 | line 672 "Its case N = {e}, U = {0} is the far-point limit of ArithmeticTensorProductFormula §1.2(c) for sets containing 0"; line 578 likewise | repaired |
| Pass a, C03 and pass b, C02: tests, contexts, sites and core not located | needs line of 2.2 (line 150) now lists PressureLawsAndTaggedPackets §§1.3, 1.4, 1.6, 1.7 and Part II 1.1; Conventions (line 39) "Sites, the site 0, core(r) = (r, 0) and Mix_t on sites are those of PressureLawsAndTaggedPacketsPartII 1.1"; contract line 623 | repaired (the form of the id is S01) |
| Pass a, N01 and pass b, N01 | needs line of the unit added to LowRankRandomizedAndTensorApproximation: "Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map`" | repaired |
| Pass a, N02: the rate of the manuscript's entropy bound | line 313 "bounds the final entropy by O(M^(−1/2)) by copying with a mask" | repaired |
| Pass b, C01: the Summary on Parts XI and XII | line 3 names only Parts V and X as planned consumers; line 13 "PressureLawsAndTaggedPacketsPartXI the shift invariance and the entropy calculus of flows; PressureLawsAndTaggedPacketsPartXII the count of the integers of a number field in a Hartley box" | repaired |
| Pass b, C03: the least radius of a tiling of ℤ | line 400 "the least radius the definition allows is its floor 1, attained by [0, 1), while without the floor ρ ≥ 1 the tile [−1/2, 1/2) would give 1/2" | repaired |
| Pass b, N02: consumers described as written | lines 557–558 "is planned to build", "are planned on" | repaired |

## Running table: Suggested.lean declarations

The file has no `variable` or `include` line; every binder is in its declaration. I ran no Lean; I read each signature as typed, with its binders and instance arguments, against the README clause it states.

| Declaration | README | Instances tried, values on each side | Result |
| --- | --- | --- | --- |
| `IsPeriodSource` | 3.5(b) | p_n = n, δ = 1/4, t = k + 1/2: distance 1/2 > δ, no source; A empty: the second conjunct fails (atTop on ℝ is proper), no source | real body; positivity is a conjunct |
| `isPeriodSource_mul_log` | 3.5(b) | D = 2, t = 20, δ = 0.1: e^9.95 = 20952.22 < p ≤ e^10.05 = 23155.79 holds 227 primes, least 20959 (recomputed); G = ∅: `hcofin` fails; a non-prime in G (p = 1, period 0) is excluded by `hG` | true; README generality |
| `exists_colour_period_cover` | 3.5(e) | I empty: `hcol` false; route recomputed: f_j + δ/2 − y_j = z·p_a + η with |η| ≤ δ/4 and |x′ − y_j| < δ/4 give |x′ + z·p_a − (f_j + δ/2)| < δ/2; n is chosen before M | true; quantifier order as README |
| `Mom`, `dir`, `slopeOf` | 5.10 | slopeOf(dir x) = x; ‖dir x‖² = 1 + ‖x‖²; p_∗ = 0: junk 0, multiplied by max(p_∗, 0) = 0 in `lintegral_angular` (0·∞ = 0 in the extended reals) | real bodies |
| `angularConst` | Conventions, 5.10 | (2π)^(−(d+1))·(1/2)·Γ((d+2)/2)·(4π)^((d+2)/2) = Γ((d+2)/2)·π^(−d/2): 1, 1/2, 1/π = 0.318310 at d = 0, 1, 2; 0.189977 at d = 5 (the minimum) | matches |
| `angular` | 5.10 | d = 0: density 1 on a point, unit mass; d = 1: (1/2)(1 + x²)^(−3/2), total [x/√(1+x²)]/2 from −∞ to ∞ = 1 | matches |
| `cutOut` | 5.10 | A = ∅ and A = {0}: all slopes; A = {p ↦ p_∗}: none (value 1 at every dir x) | matches |
| `lintegral_angular` | 5.10(b) | d = 0, g = 1: √(2π)·∫₀^∞ t·e^(−t²/2)/√(2π) dt = 1 = angular(point) | true |
| `angular_eq_multivariateT` | 5.10(g) | `multivariateTMeasure 0 ((1/2) • 1) 2` at the pin is the law of √(2/V)·Z, Z of covariance I/2, V of law χ²(2), since 2 > 0 and I/2 is positive semidefinite (definition read); density Γ((d+2)/2)·π^(−d/2)·(1 + ‖x‖²)^(−(d+2)/2); d = 0: both are the unit mass | true |
| `angular_cutOut` | 5.10(h) | A = {0}: 1 = 1; A = {p_∗}: 0 = 0; d = 1, K = [−1, 1]: 1/√2 = 0.707107 on both sides | true; needs the null hyperplanes, not one step from `lintegral_angular` |
| additions: `card_mul_measure_le_of_tiling`, `measure_le_card_mul_of_tiling` | SieveMethodsAndPrimePatterns §0.12 | ℤ, T = [0, 1), ρ = 1, B = [0, N]: N − 1 ≤ N and N ≤ N + 3; T = [0, 2), ρ = 2, B = [0, 7]: 4·2 ≤ 7 fails, uniqueness needed; ρ < 0: T empty, `htile` false | true |
| addition: `tendsto_gaussianWidth_union_smul_sub` | LowRankRandomizedAndTensorApproximation §3.6 | N = ∅: both sides w(U′) − w(U); N = {0} in ℝ, U = {−1}, U′ = {±1}: difference 0.398942 for every t, formula 0.797885, so `hN` is needed; the supplier's `gaussianWidth` is the integral of the supremum over the subtype, the maximum for the nonempty finite sets used | true |

Headline theorems (README Summary): the pressure laws; harvest and rebates; Gaussian coupons; sectors. The first three, 4.12, 5.11 and 5.10(f) are not statable at the pins (no scenes, flows, setups, costs or arenas in the libraries) and the module docstring names each with what it lacks; the sector headline is stated by the three theorems of Layer 5. No declaration is padding.

## Running table: README targets

| Target | Instances tried, values on each side | Result |
| --- | --- | --- |
| Conventions | toll(3, 0) = toll(3, −1) = 1.098612, toll(3, 2) = 0.122068; W(log 10) = log 210 = 5.347108; c₀ = 1, c₁ = 1/2, c₂ = 0.318310 | correct |
| 1.1 | (b) with s′ < s: (a) gives 0, the formula would give (s′ − s)·e < 0; ℤ/3, indicator of 0: (1, 1) and (1, 2) have equal reads (0, 0) and differences read 1 and 0; additive tests closed under shifts (a shift commutes with pull-backs and sums); third clause of (d) from the second at u shifted by −x | sound |
| 2.2(o) | tick(atTop) ≤ atTop; A₀ ∪ A₁ = [0, ∞) lies in slow, so exactly one does, and {now ∈ A} lies in tick(atTop), not in atTop; the Zorn set {proper, tick f ≤ f} is the library's (DT/Clock.lean, exists_fixed); credits: m′(x) ≥ m(x) + ε + m(0) and m(0) = 0; additive B forces m = B | sound |
| 2.2 definitions | compared with OAI26lib: Clock (now, rest, cons, slow, tick, Light), Shot (bill, scale, Adv), Push, Roll (Reel, trial, Ported, Joined, Pulse, Reaches, Roll, Stock, Quote, price, Scaled), Behind (Trail, Behind), Ready, Recover, Chase (H = cold price under send(1, f)), Budget (flux, pot, budget), Lab, Meter, Mount, Run, Kit (ray, Kit, setup), Translator, WCompiler, Traffic (Inlet, Traffic), Estate | each agrees; C01 |
| 2.2(a), (c); 2.3; 2.12 | exists_estate: cold lab simple, hot labs of the arenas, worlds of ready reels; Estate.traffic and Estate.grading; crown(N, t, u) and the reel's shot at (rest(s)(0), s(0)) agree with DT/Crown.lean; weight(∅) = 1, weight({H}) = 0 | sound as outlines |
| 3.4 | 10 < p ≤ 20: log 46189 = 10.740497, ratio 1.074050, limit 1; y ≤ x: 0 | sound |
| 3.5 | (a): |t − x_i·p_i| ≤ p_i/Q < ε, I empty gives y = 1 (the pinned theorem has no nonemptiness hypothesis); (c): terms ε/3, n·δ/L ≤ δ and |n·δ − t| < δ; one period: distance p/2 at t = p/2 + k·p | sound |
| 3.6 | Part III 3.7 has e_j·μ = p^(−j)·log p for every shift and overlap e_(j′) for j < j′: j > 0 gives mesh p^(−j)·log p, j < 0 gives the overlap e₀ of mesh log p; so toll(p, j) and the bound p^(−m) at j < 0; the variant would give p^(−pm) at j = −1 | sound |
| 3.7 | err = 2^(1/10) − 1 = 0.071773; log 1.1 = 0.095310, log(2/1.9) = 0.051293 | sound |
| 4.8 | ℚ(i): rows (1, 1), (1, −1), det −2, 4 = |−4|; (z ↦ (Re z + Im z, Re z − Im z)) has determinant −2, so 2^(r₂)·2^(−r₂)·|d_K|^(1/2); disc: 2π ≤ 2πe = 17.079468 and exp(2gv − 1) = 2π; m! ≥ (m/e)^m and n! ≤ e·n·(n/e)^n (equality at n = 1) | sound |
| 4.9, 4.12 | free(1) = gauge₀(1) = −1/2; Γ′(2) = 1 − γ = 0.422784; 4.12(a) traced to 2.3, 2.12, 3.6(c), 3.7(b), 4.9(b) and PressureLawsAndTaggedPackets §5.8 (WAPI, Laws, Harvest, Rebates) | sound |
| 5.10 | (c) at d = 0: density 1/p² on ℝ, from ∫ g·√(2π) dγ over g > 0 = 1; ArithmeticTensorProductFormulaPartII §1.4(g) at n = d + 1 gives c_d; interval: 1/√2 on both sides, 0.282095 without √(2π); c_d ≥ 0.189977 ≥ 10^(−(d+2)) | sound |
| 5.11 | chamber and wall clauses agree with sectorChamber and sectorWall of WI/Fresh.lean (normal n ∈ N, positive cell with ⟨n, q⟩ ≥ 0; bounded cell with ⟨n, q⟩ ≥ b > 0); (1/√2)·log 2 = 0.490129 | sound |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes | order facts, flows, the flow laws |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes, open head | yes | (a), (c), (d); it does not rest on this roadmap |
| 2.2 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9 and 2.1 | yes | yes | |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.1; 1.2; 1.3 | yes, open head: §1.1 Sites, steps and mixes; §1.2 Configurations; §1.3 The cost class | yes | unsigned: S01 |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.1; 1.2; 4.9 | yes, open head: §1.1(c) compactness; §1.2 tests (F, U, x, w, h, d), arenas, Arenas for C; §4.9(d) WAPI holds | yes | unsigned: S01 |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.2, 2.3, 2.4 and 2.5 | yes | yes | weight(N) and chamber(N) in §2.4 |
| 2.3 | PressureLawsAndTaggedPacketsPartII 1.2; 1.3; PressureLawsAndTaggedPacketsPartIII 1.1; 1.2 | yes | yes | unsigned: S01 |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes, open head | yes | "Compactness" |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | the Gaussian width |
| 2.12 | PressureLawsAndTaggedPackets §2.5; PressureLawsAndTaggedPacketsPartIII 1.2; 4.9 | yes | yes | unsigned: S01 |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes, main | yes | |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6 | yes | yes | |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.6; 3.7; 3.8; 4.9 | yes, open head: §3.6(a); §3.7 with its consequences; §3.8 PrismAPI holds; §4.9(a), (c) | yes | unsigned, and 3.6, 3.7 are also ids here: S01 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes, main (under ShortGRH) | yes | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7 | yes | yes | |
| 3.7 | PressureLawsAndTaggedPacketsPartIII 3.6; 3.7; 3.8; 4.9 | yes | yes | unsigned: S01 |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12 | yes | yes | r_F in §2.12 |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes, open head | yes | (b), the same two hypotheses |
| 4.8 | SieveMethodsAndPrimePatterns Layer 0 (§0.12) | the layer on main, last unit 0.11a; §0.12 is this package's addition and the id is free | yes | reviewed below |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12 | yes | yes | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes: §3.6(b), every number field, p > n | yes | unsigned: S01 |
| 4.12 | PressureLawsAndTaggedPackets §§2.11 and 5.8 | yes | yes | |
| 4.12 | PressureLawsAndTaggedPacketsPartII 1.13; PressureLawsAndTaggedPacketsPartIII 1.3; 4.9 | yes: §1.13 modular prices of a scene; §1.3(c) | yes | unsigned: S01 |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4 | yes | yes | |
| 5.10 | ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §1.4 | yes, open heads | yes | |
| 5.10 | StandardDistributions §§10.4 and 11.1 | yes, main | yes | |
| 5.10 | LowRankRandomizedAndTensorApproximation Layer 3 (§§3.1, 3.6) | §3.1 on main; §3.6 is this package's addition, last unit 3.5 | yes | reviewed below |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5 and 2.4; PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | unsigned: S01 |

The two layer-level items (4.8 and 5.10) stay as the second repair round of the package left them: the two sections are this package's additions and are not on the suppliers' main yet, so that reason still holds.

The two added units. Each belongs to its supplier and layer, follows the form of the layer's last unit, takes the next free id (0.12 after 0.11a; 3.6 after 3.5; neither id is named anywhere in its supplier's README), is stated at the supplier's generality (every normed additive commutative group with a translation-invariant Borel measure; every finite-dimensional real inner product space), cites no source, carries no record line and no gap, and derives its statement in its own text from Mathlib declarations. Neither statement is in Mathlib, Tau Ceti or another roadmap. All five Checks recomputed (table above).

Dependency check:

    depcheck: 104 roadmaps, 465 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Read: every line of the README (681) and of `Suggested.lean` (155), the two added units with their declarations, and the filed text. Declarations: 12 and 3. Targets: 13 sections with all clauses.
- Round 1: 1 finding, 6 small corrections and 4 format notes checked at this head, all repaired; no repair introduced an error (one phrase of the new text is C01).
- Library files opened for this pass, at commit 25d68c0 through the sources service: DT/Lab, Recover, Ready, Roll, Chase, Meter, Mount, Run, Translator, Kit, Estate, Push, Shot, Clock, Behind, Budget, Traffic, Crown and RC/WCompiler; WI/Sector and WI/Fresh. The definitions of 2.2, the crown of 2.3(c) and the clauses of 5.11(a) agree with them.
- Numerical witnesses recomputed: 24, all correct. Checks tested: 31 in the README, 5 in the additions; none false, none vacuous.
- Pinned declarations opened: `TauCeti.Probability.multivariateTMeasure` and `hasLaw_multivariateT_of_gaussian_chiSquared` (TauCeti/Probability/Distributions/MultivariateT/Basic.lean), `TauCeti.simultaneous_dirichlet`, `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean), and the supplier's `gaussianWidth`.
- Sibling citations: 28 rows above, all found, all stating what is used; Parts II and III were read at their open heads for the first time (the earlier passes had their designs only).
- Locators: OAI26RHE Definitions 3.141 (p. 288), 3.144 (p. 290) and 3.145 (p. 291, read from the running head) and 3.4.24 (p. 209) reopened; the other printed locators were verified in round 1 and are unchanged.
- Ownership: Parts XI and XII state part of the flow calculus and the box count and do not rest on this roadmap, which cites them; Parts II and III name this roadmap only as a planned consumer. No cycle.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path in the README, the Lean file or the additions; `theorem` throughout.
- Filed text: 11 sections compared (with the scope, the conventions and the two additions); departures: none. The citations carried as `cited:` (1.1(c) and clauses of (f) to PressureLawsAndTaggedPacketsPartXI §0.15; the box bounds of 4.8(c) to PressureLawsAndTaggedPacketsPartXII §0.4(b); the prime number theorem to Mathlib) state the filed statements unchanged; the filed §2(b) is 2.12(a), as the numbering table says; the two filed additions are the units of SieveMethodsAndPrimePatterns §0.12 and LowRankRandomizedAndTensorApproximation §3.6.

## Not verifiable

- The library files not opened in either round (among them DT/Current, Grading, Probing, Sensors, Watch, Sees, Palette, Pitch, Offer, Sky, Hush, Soil, Graft; AN/Alphabet, Certificate, Scan, Factor, Gauge, ExpAvg; the files under RP other than Rebate; WI/Chart, Radial, Polar, Tilt, Width, Rect): the steps of the T2 routes of 2.3, 3.6(b), 3.7 and 4.9 were not checked against them.
- The counts "78 files", "22 of them under RP", "47 files", "eleven of them the tactic RC/Cash": not recounted.
- That the collection's development builds: nothing was built, as the README says of itself.
- That the two added declarations elaborate inside their suppliers' files: I ran no Lean.

## Source issues

- none

Source independence: 17 passages compared with 2 sources (4 of OAI26RHE, 13 comments and definitions of OAI26lib, among them all the text added in round 1), none shared beyond what the mathematics forces; largest share OAI26lib, 174 of 196 locators (103 distinct files); it has no table of contents, and against its folders (Flow, DeskTheory, Analytic, Rectangle, Wind) Layer 3 draws on three and Layers 2 and 4 on two each: independent; against OAI26RHE 3.4.18–3.4.34, §3.5 and §3.9 the sections are not in one-to-one order.

Research link: The setups built here are the instances of the interface classes of PressureLawsAndTaggedPackets that the OpenAI manuscript (2026) and its Lean library use towards packet estimates and the zeros of L-functions of elliptic curves over ℚ; this rests on the README's Summary and on OAI26RHE Theorem 3.24, 3.4.24 and §3.9, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, unrefereed), whose Lean files I opened for the headlines (exists_estate, Estate.chamber, sectorChamber, weight_eq_mass). Field: number theory. 5.10(g), (h) rest on Tau Ceti's multivariate t law. No source author matches the pull request's author.

## For the human reviewers

- **Licence.** `exists_colour_period_cover` has the statement of Sweep.cover in openai/math, lean/OAI/NumberTheory/RankCircuits/DeskTheory/Sweep.lean, under other names; `Mom`, `dir` and `angular` share names with EllipticRank/Apex/Wind (there on plain function spaces). The manifest records Apache-2.0.
- **Licence.** Both sources are unrefereed and machine-written, read from the publisher's repository under the class author-page.
- **Not tested.** About 45 of the 103 cited library files were opened over the two rounds; the rest of OAI26lib was not compared for wording.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "97b1e848df094632930ca9943f09e31e44130359", "job": "RT-PressureLawsAndTaggedPacketsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
