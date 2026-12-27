# Review of BastianiCalculus (pull request #8212 at c5c6f82)
**Verdict:** needs changes

**Summary.** Changes are needed, for one sentence: §2.4 says that `Ring.inverse` on a complete normed algebra is `LC.ContDiff`, which is false at the non-units. All fourteen findings of the previous review are repaired at this head, and the statements, the sampled locators and the Lean file otherwise check out. There are five small corrections and three format notes, none blocking. One fact is left for the human reviewers: most locators point into an unpublished book manuscript.

## R01 (P2) — `Ring.inverse` is not `LC.ContDiff` on a complete normed algebra: it is not continuous at the non-units.

In §2.4 of `TauCetiRoadmap/BastianiCalculus/README.md` (lines 460–462) the second bullet ends: "in particular Mathlib's smooth functions (`Real.exp`, `Real.sin`, polynomials, `Ring.inverse` on a complete normed algebra) are `LC.ContDiff`". `LC.ContDiff` is the global predicate (a Taylor series on `univ`), and it implies continuity. On the complete normed algebra `ℝ`, `Ring.inverse x = x⁻¹` for `x ≠ 0` and `Ring.inverse 0 = 0`, so `Ring.inverse (1/n) = n` does not tend to `Ring.inverse 0 = 0`: the function is not continuous at `0` and is not `LC.ContDiff` at any order. An implementer reading the bullet as a target would be asked to prove a false statement.

What Mathlib has is `contDiffAt_ringInverse` (`Mathlib/Analysis/Calculus/ContDiff/Operations.lean`), at a unit. The smallest repair is to say that: "`Ring.inverse` at the units of a complete normed algebra is `LC.ContDiffAt`", or to take it out of the list of globally smooth functions.

## C01 — The chart property takes its arguments in one order in the README and in another in the Lean file.

In §7.3 (line 976) the README defines `LC.ContDiffWithinAtProp I I' n f s x`, which is the order of Mathlib's `ContDiffWithinAtProp I I' n f s x`, and the Conventions promise "the same arguments in the same order". In `TauCetiRoadmap/BastianiCalculus/Suggested.lean` (line 934) the definition is `LC.ContDiffWithinAtProp n I I' f s x`, because `n` is declared before the models in the `variable` line, and the statements below it are written that way (`LC.ContDiffWithinAtProp ⊤ (ofNormed J) (ofNormed J') f s x`). No statement changes; a consumer who writes the README's form gets a type error. Put `(n : ℕ∞)` after the two models in the signature of the definition.

## C02 — The additivity bullet of §1.1 names a third endpoint that the standing hypothesis does not cover.

The bullets of §1.1 are stated for "`γ` continuous on `[[a, b]]`" (lines 239–240), and the second one asserts `∫_a^b + ∫_b^c = ∫_a^c`. With `c` outside `[[a, b]]` nothing is assumed of `γ` on `[[b, c]]`, and the junk value of Mathlib's interval integral then makes the identity fail: for `E = ℝ`, `γ = 1` on `[0, 1]` and `γ(t) = 1/(t − 1)` for `t > 1`, the integrals over `0..1`, `1..2` and `0..2` are `1`, `0` and `0`. Say that `γ` is continuous on the three intervals for this bullet.

## C03 — The scope does not say how the weak integral relates to the Pettis integral of BochnerSpaces.

BochnerSpaces Layer 6 on main (§6.2, `PettisIntegrable`) owns the Pettis integral of a function on a measure space with values in a normed space. For a continuous curve in a Banach space and Lebesgue measure on `[a, b]`, `HasWeakIntervalIntegral` is that integral over the whole interval. The two carriers differ (curves in arbitrary locally convex spaces here; measurable functions into normed spaces there), so nothing is owned twice, but **Owned elsewhere** in `## Scope and ownership` does not mention it. One sentence there, and perhaps a Check in §1.1 beside the one on the Bochner integral, would tell a reader which of the two to use.

## C04 — Two declarations of the Lean file hold by unfolding the definitions.

`Convex.isLocallyConvexSet` (line 64 of `Suggested.lean`) is proved by `fun x _ => ⟨s, Subset.rfl, self_mem_nhdsWithin, hs⟩`, and `LC.ContDiffWithinAt.of_le` (line 255) by `fun k hk => h k (hk.trans hmn)`; both terms elaborate against the file. As targets they ask an implementer for nothing. If they are kept as sanity checks of the two definitions, say so in a docstring, as the file already does for `SequentiallyCompleteSpace.completeSpace`; otherwise the README's bullets carry them.

## C05 — The locator for curves in §2.4 includes a lemma that states something else.

The third bullet of §2.4 (line 465) cites "[GN26, 1.4.13, 1.4.14]" for the agreement of `C¹` curves with `LC.ContDiffOn ℝ 1` on intervals. Lemma 1.4.13 (p. 56) is that statement, for every finite order. Lemma 1.4.14 (p. 57) is a different result: a continuous curve that is `C^k` off one point, whose derivatives have limits there, is `C^k`. Cite 1.4.13 alone, or state 1.4.14 if it is wanted.

## N01 — About twenty proposed names stand in code font without a declaration.

Names such as `LC.contDiff_fst`, `LC.contDiffWithinAt_prod_iff` and `LC.ofSet_mem_contDiffGroupoid` (§§2.2–2.3, 3.4, 7.2) are declared nowhere. The Conventions now say that such a name is a proposal, which answers the earlier note; a reader still cannot tell, at the place of use, a proposed name from a declared one. Writing the proposals in prose would remove the doubt.

## N02 — About fifty declarations of `Suggested.lean` have no docstring.

For example `Convex.isLocallyConvexSet`, `LC.ContDiffOn`, `LC.ContDiffAt`, `LC.ContDiff`, `LC.HasFTaylorSeriesUpToOn.mono`, `LC.contDiffOn_zero`, `LC.ContDiffOn.comp`, `LC.contDiffGroupoid_le`.

## N03 — Two points about the references.

The higher-order form of §3.2 cites [BGN04] without a proposition number. [Glö02], [Kel74], [Mil84] and [Nee06] are listed under References and cited nowhere in the text.

## Questions for the author

- §5.4, second chain rule: the README takes `h` to be `C^(k+ℓ)` "on a locally convex set", while [GN26, 1.7.28] asks for a locally convex set with dense interior. Is the weaker hypothesis intended, by the argument of §3.3? I did not work through the mixed-order induction at that generality.

## Verified sound

**Findings of the previous review, at this head.**

| Earlier finding | Passage at this head | Status |
|---|---|---|
| R01 infinite products at a point | §3.4: "at a point, `LC.contDiffWithinAt_pi` for a finite index type"; Lean has `[Fintype ι]`; the accumulating-corners Check is added | repaired |
| R02 partial differentials | §3.4: "a map `f` continuous on `s ×ˢ t` is `C¹` if and only if…", with the negative Check | repaired |
| R03 fixed points | §6.1: "`U ⊆ F` nonempty, closed, convex", "continuously on `p` when `f` is continuous on `P ×ˢ U`" | repaired |
| R04 complex linearity at order 0 | §3.5: "and `1 ≤ n`", "for every `x ∈ s`" | repaired |
| R05 `s^[1]` locally convex | sentence removed; higher-order form "for `s` open"; Check with the midpoint `−ε²/4` | repaired |
| R06 smooth exponential law | §5.5: "when `t` is locally compact, at every order including `k = ℓ = ∞`" | repaired |
| R07 reversed endpoints | §1.2 "if `a ≤ b`", §1.1 "if `a ≤ b`, `γₙ → γ` uniformly" | repaired |
| R08 coordinate zero of the `ℓ²` map | frequencies `(n + 1)` throughout | repaired |
| R09 order of the overview's example | "for every finite `k ≥ 1`" | repaired |
| R10 duplicate of `convex_RCLike_iff_convex_real` | target and Lean statement removed; Mathlib's lemma cited | repaired |
| R11 absent headline signatures | `LC.contDiffOn_weakIntervalIntegral`, `LC.contDiffOn_fixedPoint`, `LC.exists_contDiffOn_localInverse_param`, `LC.exists_implicitFunction` added; docstring names the missing carrier of §5.5 | repaired |
| R12 option override | none in the file | repaired |
| R13 admitted bodies | every `def` and `instance` has a full body; the laws are theorems | repaired |
| R14 owner that does not exist | "a planned roadmap…, not yet in this repository" | repaired |
| C01–C03, N01–N02 | locators corrected; sanity check proved; opening reworded; pull-request numbers gone; names explained in the Conventions | repaired (N02 partly: N01 above) |

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 separating dual | usual `ℝ`; indiscrete `ℝ` | identity functional gives `1 ≠ 0`; indiscrete: only functional `0` | `T2` needed, present in Lean | none |
| §0.2 `IsLocallyConvexSet` | complement of open third quadrant; `∅`; convex `s` | midpoint `(−ε/2, −ε/2)` excluded; `∅` vacuous; `t = s` works | definition separates | C04 |
| §0.2 feasible span | half-line at `0`; segment `[0,1]×{0}`; non-locally-convex `E` | spans `ℝ`, `ℝ×{0}`; proof uses only an open nonempty set of feasible `y − x` | true without `PolynormableSpace E`, as in Lean | none |
| §0.3 sequential completeness | `c₀₀`, partial sums of `2⁻ⁿeₙ` | tail norm `2⁻ᴺ → 0`; limit has infinite support | Cauchy, no limit | none |
| §1.1 weak integral | constant `2` on `[0,3]`; bump curve in `c₀₀` | `φ(6) = ∫φ(2)`; coordinates `8⁻ⁿ ≠ 0` for all `n` | normalisation and non-existence correct | none |
| §1.1 additivity | `γ = 1` on `[0,1]`, `1/(t−1)` after | integrals `1`, `0` (junk), `0` (junk); `1 + 0 ≠ 0` | needs continuity on all three intervals | C02 |
| §1.1 seminorm bound | `a = b`; `γ = 2`, `p = abs` on `[0,3]` | `p(0) = 0 ≤ 0`; `6 ≤ 3·2` | holds; Hahn–Banach on `p` | none |
| §1.2 FTC first part | `γ = t²` on `[0,1]` | `∫2t = 1 = γ(1) − γ(0)`; Lean has `a ≤ b` | agrees with GN26 1.1.5 | none |
| §1.2 FTC second part | constant `2`; `J = {a}` | primitive `2(t − a)`, derivative `2`; singleton trivial | agrees with GN26 1.1.12 | none |
| §1.3 Lipschitz, Mackey | bump curve; KM97 2.2(2),(4), 2.14(1),(5) | slopes `≤ 4·2⁻ⁿ‖β'‖`; KM97 lists both equivalent forms | supported | none |
| §2.1 line derivative | `xy²/(x²+y²)` at `0`, `v = (a,b)` | `f(tv)/t = ab²/(a²+b²) = f(v)`; `(1,0),(0,1) ↦ 0`, `(1,1) ↦ 1/2` | not additive | none |
| §2.2 Taylor series | `x²`; `{x}` with `v = 0` and `v ≠ 0`; `√x` at `0` | `2xv`, `2v₁v₂`, `0`; `T = 𝕜` constant, `T = {0}` trivial; quotient `1/√t → ∞` | definition behaves as Mathlib's | none |
| §2.2 `contDiffOn_zero` | `abs` on `ℝ` | series `p y 0 = f y`, rest `0`; joint continuity is continuity of `f` | iff holds | none |
| §2.3 uniqueness | segment in `ℝ²`; half-line | vertical coefficient free on the segment; forced on the half-line | needs dense interior; `T2 F` suffices | none |
| §2.3 gluing, `contDiffOn_univ` | `n = ⊤` with neighbourhoods depending on `m` | `iteratedFDerivWithin` within `s` and `s ∩ u` have equal defining predicates | global series exists | none |
| §2.4 Fréchet ⇒ Bastiani | `x²` on `[0,∞)` | same terms; `curryLeft v` evaluated at `w` is `p x (m+1)(cons v w)` | holds on every set | none |
| §2.4 "smooth functions" | `Ring.inverse` on `ℝ` | `Ring.inverse(1/n) = n`, `Ring.inverse 0 = 0` | not continuous, not `LC.ContDiff` | R01 |
| §2.4 curves | `γ = t²` on `[0,1]` | `p t 1 (v) = 2tv`; GN26 1.4.13 states it, 1.4.14 does not | true; locator too wide | C05 |
| §3.1 mean value theorem | `x²`, `1 → 3` | `9 − 1 = ∫₀¹ 4(1+2t) dt = 8` | holds; no real structure needed | none |
| §3.1 interior criterion | `f(0)=1`, `0` elsewhere on `[0,∞)` | `d 0` must be continuous on `s`: fails, as it should | continuity is in the statement (GN26 1.4.5 omits it) | none |
| §3.1 recursion | `n = 0`, `n = ⊤` | `C¹ ↔ C¹ ∧ df` continuous; `⊤ + 1 = ⊤` | both sides agree | none |
| §3.2 slope criterion | `x²`; is `f` continuous? | `g = 2xv + tv²`; `f(y) = f(y₀) + g(y₀, y−y₀, 1)` | continuity of `f` follows from `g` | none |
| §3.3 chain rule | diagonal then product at `1`; `g = f = x²` at order 2 | `2 = 1 + 1`; `12 = 2·2² + 2·2` | holds; target only locally convex | none |
| §3.4 products | `aⱼ = 1/(j+1)`, `|x − aⱼ|` | every germ smooth at `0`; corner in every neighbourhood | finite index needed, as stated | none |
| §3.4 partial differentials | spike at the corner of `[0,∞)²` | partials `0` extend; `f(1/n,1/n) = 0 ≠ 1` | continuity needed, as stated | none |
| §3.5 subspaces, complex scalars | conjugation at `n = 0, 1` | continuous; `D(i) = −i ≠ i·D(1)` | `1 ≤ n` needed, as stated | none |
| §4.1 `C^(k+1) ⇒` Fréchet `C^k` | segment in `ℝ²`; `k = ⊤` | MVT on a convex neighbourhood bounds `‖p y (j+1) − p z (j+1)‖ ≤ C‖y − z‖` | true without dense interior | none |
| §4.1 `ℓ²` example | `k = 1`, `x_N = π/(2(N+1)) e_N` | `‖d f(x_N)(e_N) − d f(0)(e_N)‖ = |cos(π/2) − cos 0| = 1`, `‖x_N‖ → 0` | Bastiani `C¹`, not Fréchet `C¹` | none |
| §4.2 finite dimension | `x²`; `s` a segment | joint continuity on a compact unit ball gives operator-norm continuity | iff holds on locally convex `s` | none |
| §5.1 Schwarz | `x³y` at `(1,1)` | `6ac + 3(ad + bc)`, symmetric | agrees with GN26 1.3.17, 1.4.7 | none |
| §5.2 Taylor | `β(x,x)`, `k = 2`; `k = 1` | `β(x,x) + β(x,y) + β(y,x) + β(y,y)`; `k = 1` is the MVT | formula and factorials correct | none |
| §5.3 integral sign | `exp(xt)` on `[0,1]` | `g(0) = 1`, `g'(0) = ∫₀¹ t dt = 1/2` | agrees with GN26 1.3.23, 1.4.15(b) | none |
| §5.4 `C^{k,ℓ}` | `|x| y` | `d(0,1) = |x| w`; slopes `−1, 1` in `x` at `(0,1)` | `C^{0,∞}`, not `C^{1,0}` | question |
| §5.5 exponential law | GN26 1.7.30, 1.7.35; `E` not metrizable, `s` locally compact | embedding always; isomorphism for `t` locally compact; then `E` is finite-dimensional | as stated | none |
| §5.5 Check | finite-dimensional `E` | both topologies are induced by compact-open derivatives; operator norm equals joint evaluation | consistent with Tau Ceti's definition | none |
| §6.1 fixed points | step in `p`; `U = ∅`; `k = 1` | jump `1`; no fixed point; `dφ = Σ (d₂f)ⁿ d₁f`, `‖d₂f‖ ≤ θ` | hypotheses now exclude both | none |
| §6.1 inverse, implicit | `f(p,y) = y + p`; `y − p²`; `x³` | inverse `z − p`; graph `y = p²`; derivative `0` at `0` | agree with GN26 2.3.34, 2.3.38, 2.3.40 | none |
| §6.2 examples | `xₙ = ε^(2⁻ⁿ)`; `h⁽ⁿ⁾`; `tⁿ/n!` | `xₙ − xₙ₊₁² = 0`; `η' = Aη`, `η(0) = 0`; infinite support for `t ≠ 0` | all three hold | none |
| §7.1 models | half-line; quadrant; normed `E` | range closed, not `univ`; `ofNormed` keeps the partial equivalence | bijection by `ext` and `Convex.convex_isRCLikeNormedField` | none |
| §7.2 groupoid | `x + x²`, `x²` on `[0,∞)`; `n = 0` | inverse `(−1 + √(1+4y))/2` smooth; `√y` slope unbounded; `I` is an embedding | laws hold; target set open in `range I` | none |
| §7.3 chart property | `abs` to the half-line within `[0,∞)` | `g'(0) = 1`, `g(0) = 0` force `g < 0` left of `0` | the four laws of `LocalInvariantProp` checked one by one | C01 |

Downstream use: `HasGroupoid M (LC.contDiffGroupoid n I)`, 4 clauses: model `I` → §7.1; `C^n` on `I.symm ⁻¹' s ∩ range I` → §2.2; composition law → §3.3 with §7.1's local convexity; `HasGroupoid` → Mathlib. A scratch definition elaborates with `[PolynormableSpace 𝕜 E] [T2Space E]`.

Downstream use: `ChartedSpace.LiftPropWithinAt (LC.ContDiffWithinAtProp n I I') f s x`, 5 clauses: two models → §7.1; local extension `g` → §7.3; values in `range I'` → §7.3; invariance → §§3.3, 7.2; lifting → Mathlib. A scratch definition elaborates; the argument order is that of the Lean file (C01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | LocallyConvexDuality §1.4 | yes, on main | yes: `IsBanachDisk 𝕜 B`, and closed bounded absolutely convex sets in sequentially complete spaces | the Mackey equivalence itself is owned here |

Dependency check: `depcheck: 166 roadmaps, 945 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.

Overlap check: read LocallyConvexDuality, HolderMapsBetweenManifolds, SobolevPolynomialApproximation (the results-and-headings list is empty), and BochnerSpaces Layer 6; Banach disks and direct sums are LocallyConvexDuality's and are cited; the Pettis integral on normed spaces is BochnerSpaces', a different carrier (C03); nothing else shared.

Source independence: 44 passages compared with 2 sources (GN26, KM97), none shared; largest share GN26, 77 of 96 bracketed citations; contents compared with GN26: independent (Layers 0, 2 and 7 have no counterpart; each section merges the open-domain material of its §§1.2–1.3 with §1.4; Layer 5 draws on §§1.3, 1.6, 1.7).

Research link: Neeb (2006) and the manuscript GN26 build the theory of locally convex Lie groups on this calculus; the parameter-dependent implicit function theorems are Glöckner's (2006), by GN26's notes to Chapter 2. Rests on GN26 and the README's opening.

Scope: mainstream mathematics — Bastiani, J. Anal. Math. 13 (1964); Bertram–Glöckner–Neeb, Expo. Math. 22 (2004); Neeb, Jpn. J. Math. 1 (2006), each verified in its Crossref record. GN26 is an arXiv book manuscript, counted together with these.

Scope evidence: the field is functional analysis; the central notions are Bastiani's and are restated in the three refereed sources; no cited author or repository owner is the pull request's author; the lowest rung uses pinned Mathlib derivatives on topological vector spaces and Tau Ceti's separation lemmas directly.

- Source locators checked against the text: 46 in GN26 (all fifteen sampled sections, and §§3.1–3.3, 5.2, 5.4, 6.1, 6.2), 2 in KM97.
- Library declarations opened at the pin: 21, among them `HasLineDerivWithinAt` (`Mathlib/Analysis/Calculus/LineDeriv/Basic.lean`), `ContDiffWithinAtProp` (`Mathlib/Geometry/Manifold/ContMDiff/Defs.lean`), `StructureGroupoid.LocalInvariantProp`, `ModelWithCorners`, `contDiffAt_ringInverse`, `uniqueDiffOn_convex_of_isRCLikeNormedField`, `TauCeti.instSeparatingDualOfLocallyConvexSpace`, `ContMDiffMap.weakWhitneyTopology`.
- Cross-roadmap citations resolved: 2 (LocallyConvexDuality §§1.4, 3.2), both on main.
- Elaboration: `Suggested.lean` elaborates with 79 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `infer_instance`, `simp`) on all 79: none closes.
- Headlines: mean value theorem, chain rule, symmetry, Taylor, difference quotients, both comparisons with the `ℓ²` example, inverse and implicit functions, the three counterexamples, the groupoid and the chart property are all stated; the exponential law is named in the docstring with its missing carrier.
- `metadata.toml`: `topic = "math.FA"`, `core = true`. No change outside the folder.
- The pull request's title and description agree with the head.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- [Ham82, I.5.5]: not opened; the cited example of §6.2 is not a target of the roadmap.
- [BGN04]: paywalled; the higher-order form of §3.2 was not checked against it.
- [Bas64], [Hn23]: not opened; cited for attribution and for an exclusion only.
- lc-analysis: its README and licence line were read; its Lean files were not compared with `Suggested.lean` beyond the predicate names, which differ.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in the Lean file also listed five pinned Mathlib declarations (`Convex.closure_interior_eq_closure_of_nonempty_interior`, `IsOpen.contDiffOn_iff`, `contDiffOn_empty`, `contDiffWithinAt_insert`, `contDiffWithinAt_nat`), which I opened in Mathlib; the remaining names are the proposals of N01.

## Source issues

- **Error** in GN26 at Lemma 1.4.5, p. 52: the source says a map is `C^k` when its restriction to the interior is and the differentials of order one and above extend continuously; it should be also require the map itself to be continuous; affects nothing.
- **Error** in GN26 at Theorem 1.6.14, p. 73: the source says the remainder formula holds for every order from zero, though it contains the factorial of the order minus one; it should be restrict the formula to orders at least one; affects nothing.
- **Misprint** in GN26 at Corollary 1.7.35, p. 111: the source says the smooth exponential map takes values in smooth maps into a space of maps of unspecified finite order; it should be the space of smooth maps on the second factor; affects nothing.

## For the human reviewers

- 77 of the README's 96 bracketed citations are to GN26, an unpublished book manuscript (arXiv:2602.12362). Its central notions are in refereed sources (Bas64, BGN04, Nee06), but most numbered locators can be checked only against the manuscript.
