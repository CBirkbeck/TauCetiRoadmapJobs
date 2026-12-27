# Review of BastianiCalculus (pull request #8212 at 79f9168)
**Verdict:** needs changes

**Summary.** Changes are needed, again for one sentence of §2.4: the repair of the earlier finding on `Ring.inverse` is right in its main clause, but the parenthesis it adds, that `Ring.inverse` is not continuous at the non-units, is false in general (in `C([0, 1], ℝ)` it is constant near `t ↦ t − 1/2`). Every other remark of the previous review is repaired, and the full pass over the statements, the sampled locators and the Lean file found nothing else wrong. There are two small corrections and one format note, none blocking. One fact is left for the human reviewers: most locators point into an unpublished book manuscript.

## R01 (P2) — `Ring.inverse` on a complete normed algebra can be continuous, and smooth, at a non-unit.

In §2.4 of `TauCetiRoadmap/BastianiCalculus/README.md` (lines 461–463) the second bullet now reads: "`Ring.inverse` on a complete normed algebra is `LC.ContDiffAt` at every unit, by Mathlib's `contDiffAt_ringInverse` (it is not continuous at the non-units)". The main clause is true. The parenthesis is false as a statement about complete normed algebras: in the real Banach algebra `C([0, 1], ℝ)` with the supremum norm, take `f(t) = t − 1/2`. Every `g` with `‖g − f‖ < 1/2` has `g(0) < 0 < g(1)`, so it has a zero and is not a unit, and `Ring.inverse g = 0`. So `Ring.inverse` is identically `0` on the ball of radius `1/2` around the non-unit `f`: it is continuous there, and `LC.ContDiffAt` of every order. (The same happens at the unilateral shift in the bounded operators on `ℓ²`.) A reader who takes the parenthesis as a fact would conclude that the units are exactly the points of continuity.

What is true is that `Ring.inverse` fails to be continuous at every non-unit that is a limit of units, for instance at `0` in `ℝ`, where `Ring.inverse (1/n) = n`. The smallest repair is to say that: "(on `ℝ` it is not continuous at `0`)", or "(it need not be continuous at a non-unit)", or to drop the parenthesis.

## C01 — The opening states the inverse function theorem for parameters in a locally convex set; the layer asks for dense interior.

The third headline of the Summary (line 35) says "with parameters in a locally convex set". §6.1 and [GN26, 2.3.34, 2.3.40] take the parameter set `U` locally convex with dense interior, and so does `LC.exists_contDiffOn_localInverse_param` in `TauCetiRoadmap/BastianiCalculus/Suggested.lean`. Add "with dense interior" in the Summary, so that the headline is the statement the layer makes.

## C02 — The non-existence statement of §6.2 assumes the right shift continuous, and does not use it.

§6.2 states the third counterexample "for any vector topology in which the right shift `S` and the coordinates are continuous", and `rightShift_ode_no_solution` carries the hypothesis `hA`. The argument uses only the coordinates: applying the `n`-th coordinate functional to `γ' = S γ` gives `γ₀' = 0`, `γₙ₊₁' = γₙ`, so `γₙ(t) = tⁿ/n!`, which has infinite support for `t ≠ 0`; the continuity of `S` enters nowhere. Either drop the hypothesis, or say in the sentence that it is kept only so that the equation is the one of a continuous linear vector field.

## N01 — Two names in the list of §2.2 are not the names Mathlib uses.

§2.2 asks to port, from `Mathlib/Analysis/Calculus/ContDiff/Defs.lean`, `contDiffWithinAt_top` and `contDiffOn_top`; in Mathlib the lemmas are `contDiffWithinAt_infty` and `contDiffOn_infty`, so a reader who searches for the originals finds nothing. Saying "the counterparts of Mathlib's `contDiffWithinAt_infty` and `contDiffOn_infty`", as the other items of this round now do, would remove the doubt.

## Verified sound

**Remarks of the previous review, at this head.**

| Earlier remark | Passage at this head | Status |
|---|---|---|
| R01 `Ring.inverse` is `LC.ContDiff` | "`Ring.inverse` on a complete normed algebra is `LC.ContDiffAt` at every unit … (it is not continuous at the non-units)" | partly: main clause repaired; the parenthesis is R01 above |
| C01 argument order of the chart property | Lean: `LC.ContDiffWithinAtProp (I) (I') (n : ℕ∞) (f) (s) (x)`; README §7.3 the same | repaired |
| C02 additivity of weak integrals | "for `γ` continuous on `[[a, b]]` and on `[[b, c]]`" | repaired |
| C03 Pettis integral of BochnerSpaces | Scope: "The Pettis integral of measurable functions … is BochnerSpaces' (Layer 6)" | repaired |
| C04 two statements true by unfolding | both proved by a term, docstrings "A sanity check of the definition, by unfolding it" | repaired |
| C05 locator for curves | "[GN26, 1.4.13]" | repaired |
| N01 proposed names in code font | most rewritten as "the counterpart of Mathlib's …" | repaired but for N01 above |
| N02 missing docstrings | all 119 declarations carry one | repaired |
| N03 references | "[BGN04], as recalled in [GN26, §1.9]"; uncited entries removed | repaired |
| Question on §5.4 | "locally convex set with dense interior containing the values of `f`. These are the hypotheses of [GN26]"; agrees with 1.7.26 and 1.7.28 | answered |

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 separating dual | indiscrete `ℝ`; `ℂ` over itself | only functional `0`; disc convex for real scalars, circle: midpoint of `1, −1` is `0` | `T2` needed, present in Lean | none |
| §0.2 `IsLocallyConvexSet` | complement of open third quadrant; convex `s` | midpoint of `(ε,−2ε)`, `(−2ε,ε)` is `(−ε/2,−ε/2)`, excluded; `t = s` | definition separates | none |
| §0.2 feasible span | half-line at `0`; segment in `ℝ²`; `E` not locally convex | spans `ℝ`; `ℝ×{0}`; `y − x`, `y` interior near `x`, form an open set of feasible directions | holds with Lean's hypotheses | none |
| §0.3 sequential completeness | `c₀₀`, partial sums of `2⁻ⁿeₙ` | tail norm `2⁻ᴺ`; limit would have infinite support | Cauchy, no limit | none |
| §1.1, §1.3 bump curve | `γ = ∑ 8⁻ⁿβₙeₙ` | term norm `2·4⁻ⁿ sup β → 0`; coordinates of integral `8⁻ⁿ`; slopes `≤ 4·2⁻ⁿ sup|β'|` | continuous, Lipschitz, no weak integral | none |
| §2.1 line derivative | `xy²/(x²+y²)` at `0` | `f(tv)/t = f(v)`; `f(1,0) = f(0,1) = 0`, `f(1,1) = 1/2` | not additive | none |
| §2.2 Taylor series | `{x}`, `v = 0` and `v ≠ 0`; `x²`; `√x` at `0` | preimage `𝕜`, constant, derivative `0`; preimage `{0}`, vacuous; `2xv`, `2v₁v₂`; `1/(2√y)` unbounded | as stated | none |
| §2.3 uniqueness | segment in `ℝ²`; `𝕜 = ℂ`, feasible real ray | vertical coefficient free; a real ray spans `ℂ` over `ℂ`, derivative unique | dense interior needed; `T2 F` suffices | none |
| §2.4 `Ring.inverse` | `C([0,1], ℝ)`, `f = t − 1/2`; `ℝ` at `0` | `Ring.inverse ≡ 0` on the ball of radius `1/2`; `Ring.inverse(1/n) = n` | continuous at one non-unit, not at the other | R01 |
| §3.1 mean value theorem | `x²`, `1 → 3` | `∫₀¹ 2(1+2t)·2 dt = 8 = 9 − 1` | holds | none |
| §3.1 Checks | `x³y/(x⁶+y²)` | `f(ta,tb)/t = t a³b/(t⁴a⁶+b²) → 0`; on `y = x³` value `1/2` | all line derivatives `0`, not continuous | none |
| §3.1 interior criterion | `f(0) = 1`, `0` elsewhere on `[0,∞)` | `d 0` not continuous on `s`: excluded by the `m = 0` clause | continuity is in the statement | none |
| §3.2 slope criterion | `x²`; `s = [0,∞)` | `g = 2xv + tv²`; midpoint of `(0,ε,0)`, `(0,0,−ε)` has `x + tv = −ε²/4` | as stated; open sets for higher order | none |
| §3.3 chain rule | `(x,x)` then `xy`; curve `c(τ) = y + τc₁(τ)` | `2x`; `τ⁻¹(q(cτ) − q(y)) = ∫₀¹ q(y + rτc₁)(m+1)(c₁,·) dr → q y (m+1)(c₁(0),·)` | needs only `G` locally convex and `t` locally convex | none |
| §3.4 products | `aⱼ = 1/(j+1)`, `|x − aⱼ|`; spike at the corner of `[0,∞)²` | corners accumulate at `0`; partials `0`, `f(0,0) = 1` | finite index and continuity needed, as stated | none |
| §4.1 `C^(k+1) ⇒` Fréchet `C^k`; `ℓ²` example | `k = 1`, `x_N = π/(2(N+1)) e_N` | `|sin(n+1)xₙ|/(n+1) ≤ |xₙ|`; `|cos(π/2) − cos 0| = 1`, `‖x_N‖ → 0` | Bastiani `C¹`, not Fréchet `C¹` | none |
| §4.1 `L¹` Check | `sin ∘ γ` | image inside `‖·‖_∞ ≤ 1`, empty interior; `(cos γₙ)ηₙ → (cos γ)η` in `L¹` | `C¹`, `df(0) = id`, not open | none |
| §4.2 finite dimension | segment `[0,1]×{0}` in `ℝ²` | `f(y) − f(x) − p x 1 (y−x) = ∫(p(x+t(y−x)) 1 − p x 1)(y−x)dt = o(‖y−x‖)` | iff holds on locally convex `s` | none |
| §5.1 Schwarz | `x³y` at `(1,1)` | `f_xx = 6`, `f_xy = 3`, `f_yy = 0`: `6ac + 3(ad+bc)` | symmetric | none |
| §5.2 Taylor | `β(x,x)`, `k = 2`; `k = 1` | `β(x,x) + β(x,y) + β(y,x) + ∫₀¹(1−t)·2β(y,y)dt = β(x+y,x+y)`; `k = 1` is the MVT | formula correct | none |
| §5.3 integral sign | `exp(xt)` on `[0,1]` | `g = (eˣ−1)/x = 1 + x/2 + …`, `∫₀¹ t dt = 1/2` | agrees | none |
| §5.4 `C^{k,ℓ}` | `|x|y`; `k = 0` | slopes `∓1` in `x` at `(0,1)`; preimage for `(0,w')` is that of `t` | `C^{0,∞}`, not `C^{1,0}`; two definitions agree | none |
| §6.1 fixed points, inverse, implicit | `x³`; `k = 0`; `E = 0` | inverse `y^(1/3)`, slope unbounded; continuity from 2.3.26(a); 2.3.38 is the case `E = 0` | hypotheses as in GN26 | C01 |
| §6.2 examples | `xₙ = ε^(2⁻ⁿ)`; `h⁽ⁿ⁾`; `tⁿ/n!` | `xₙ − xₙ₊₁² = 0`; `η' = Aη`, `η(0) = 0`; coordinates force infinite support | all three hold; shift continuity unused | C02 |
| §7.1 models | half-line; quadrant; normed `E` | closed range `≠ univ`; `[0,∞)²` convex, not a half-space; real structure on `𝕜` unique | bijection by `ext` | none |
| §7.2 groupoid | `x + x²`, `x²` on `[0,∞)` | inverse `(−1+√(1+4y))/2`; `√y` not `C¹` | laws hold | none |
| §7.3 chart property | `abs` to the half-line within `[0,∞)`; `s ∈ 𝓝 x` | `g'(0) = 1`, `g(0) = 0` force `g < 0`; `g = I' ∘ f ∘ I.symm` has values in `range I'` | four laws checked; iff holds | none |

Downstream use: `HasGroupoid M (LC.contDiffGroupoid n I)`, 4 clauses: model `I` → §7.1; `C^n` on `I.symm ⁻¹' s ∩ range I` → §2.2; composition law → §3.3 with §7.1; `HasGroupoid` → Mathlib.

Downstream use: `LiftPropWithinAt (LC.ContDiffWithinAtProp I I' n) f s x`, 5 clauses: two models → §7.1; local extension `g` → §7.3; values in `range I'` → §7.3; invariance → §§3.3, 7.2; lifting → Mathlib.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | LocallyConvexDuality §1.4 | yes, on main | yes: `IsBanachDisk 𝕜 B`; closed bounded absolutely convex sets of sequentially complete spaces | the Mackey equivalence is owned here |

Dependency check: `depcheck: 166 roadmaps, 981 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.

Overlap check: read LocallyConvexDuality, HolderMapsBetweenManifolds, SobolevPolynomialApproximation (the results-and-headings list is empty), and BochnerSpaces Layer 6; Banach disks and direct sums are LocallyConvexDuality's and are cited; the Pettis integral is BochnerSpaces' and is named in the Scope; Mackey completeness, sequential completeness and locally convex subsets occur in no other roadmap; nothing else shared.

Source independence: 37 passages compared with 1 source (GN26), none shared; largest share GN26, 79 of 94 bracketed citations; contents compared with GN26: independent (Layers 0, 2 and 7 have no counterpart; Layer 3 merges its §§1.2 and 1.4; Layer 5 draws on §§1.3, 1.6, 1.7; Layers 4 and 6 split its §2.3).

Research link: the manuscript GN26 and Bertram–Glöckner–Neeb (2004) build infinite-dimensional Lie theory on this calculus, which goes back to Bastiani (1964); the parameter-dependent inverse function theorems are from GN26 §2.3. Rests on GN26 and the README's opening.

Scope: mainstream mathematics — Bastiani, J. Anal. Math. 13 (1964), 1–114; Bertram–Glöckner–Neeb, Expo. Math. 22 (2004), 213–282, both verified in their Crossref records. GN26 is an arXiv book manuscript, counted together with these.

Scope evidence: the field is functional analysis; the central notions are Bastiani's and are restated in the refereed sources; no cited author or repository owner is the pull request's author; the lowest rung uses pinned Mathlib derivatives on topological vector spaces and Tau Ceti's separation lemmas directly.

- Source locators checked against the text: 37 in GN26 (all fifteen sampled sections, and §§1.3, 5.4, 5.5).
- Library declarations opened at the pin: 34, among them `contDiffAt_ringInverse` (`Mathlib/Analysis/Calculus/ContDiff/Operations.lean`), `contDiffWithinAt_infty` (`Mathlib/Analysis/Calculus/ContDiff/Defs.lean`), `Convex.convex_isRCLikeNormedField`, `convex_RCLike_iff_convex_real`, `TauCeti.polynormableSpace_iff_locallyConvexSpace`, `TauCeti.instSeparatingDualOfLocallyConvexSpace`.
- Cross-roadmap citations resolved: 2 (LocallyConvexDuality §§1.4, 3.2), both on main.
- Elaboration: `Suggested.lean` elaborates with 77 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all`) on all 77: none closes. Elaborated signatures compared with the README: the binders reported as dropped are topological-group instances that the types of the definitions do not use.
- Headlines: mean value theorem, chain rule, symmetry, Taylor, difference quotients, both comparisons with the `ℓ²` example, inverse and implicit functions, the three counterexamples, the groupoid and the chart property are all stated; the exponential law is named in the docstring with its missing carrier.
- `metadata.toml`: `topic = "math.FA"`, `core = true`. No change outside the folder.
- The pull request's title and description agree with the head.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- [Ham82, I.5.5]: not opened; the cited example of §6.2 is not a target of the roadmap.
- [BGN04]: paywalled; the higher-order form of §3.2 was checked against the recollection in [GN26, §1.9] only.
- [KM97], [Bas64], [Hn23]: not opened in this round; cited for §1.3's equivalence, for attribution and for an exclusion.
- lc-analysis: its Lean files were not compared with `Suggested.lean`.

Automatic checks set aside as false positives: the check that every backticked name the README presents as the roadmap's own is declared in the Lean file listed pinned Mathlib declarations that the README names as the originals to port (among them `ContDiff.comp_contDiffOn`, `ContDiffWithinAt.comp_inter`, `IsOpen.contDiffOn_iff`, `contDiffAt_ringInverse`, `contDiffGroupoid_prod`, `contDiffOn_empty`, `contDiffWithinAt_insert`, `contDiff_pi`), which I opened in Mathlib; the one name of that list that is not Mathlib's is N01.

## Source issues

- **Error** in GN26 at Lemma 1.4.5, p. 52: the source says a map is `C^k` when its restriction to the interior is and the differentials of order one and above extend continuously; it should be also require the map itself to be continuous; affects nothing.
- **Error** in GN26 at Theorem 1.6.14, p. 73: the source says the remainder formula holds for every order from zero, though it contains the factorial of the order minus one; it should be restrict the formula to orders at least one; affects nothing.
- **Misprint** in GN26 at Corollary 1.7.35: the source says the smooth exponential map takes values in smooth maps into a space of maps of unspecified finite order; it should be the space of smooth maps on the second factor; affects nothing.

## For the human reviewers

- 79 of the README's 94 bracketed citations are to GN26, an unpublished book manuscript (arXiv:2602.12362). Its central notions are in refereed sources (Bas64, BGN04), but most numbered locators can be checked only against the manuscript.
