# Review of RenewalTheoryInInfiniteMean (pull request #6073 at 7f873f2)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (degenerate cases, constants, the Sibuya Checks to the digits printed), every route was followed step by step against the supplier sections it cites, and the three readable sources support the statements at the cited locators. There are three small corrections (a reference to the wrong book, an example that does not satisfy the theorem it is said to be covered by, inputs of one bullet that are not named) and two format notes, none blocking. Two points are left to the human reviewers (the prior formalization and the sources that were cited without being read).

## C01 — The reference list gives the wrong book for "(7.65), p. 246"

The last entry of the References (line 637) attributes (7.65), p. 246, to Resnick's *Extreme values, regular variation, and point processes* (1987), "cited through InfinitelyDivisibleLawsAndTriangularArrays". That roadmap's reference list contains one book by Resnick, *Heavy-Tail Phenomena: Probabilistic and Statistical Modeling* (Springer, 2007), and its Layer 6 takes all its Resnick locators from it ((7.56), p. 245, and (7.65), p. 246, in the Examples of Layer 6). A reader who opens the 1987 book at p. 246 will not find the renewal-function asymptotic. Replace the entry by the 2007 book.

## C02 — The second Check of 4.2 says a law of bounded support "is covered here"

In the Checks of 4.2 (line 444), the law `(δ₁ + δ_(1+√2))/2` is nonlattice and carried by the coset `1 + √2ℤ`, as stated, but its tail vanishes beyond `1 + √2`, so it is not regularly varying (the definition asks for eventual positivity) and 4.2 does not apply to it. The Check illustrates the nonlattice hypothesis only. Either say "it satisfies the nonlattice hypothesis of 4.2", or use a law to which 4.2 applies: the law of `1 + √2·X` with `X` a Sibuya variable of parameter `α > 1/2` is carried by `1 + √2ℤ`, has no lattice span (it charges `1 + √2` and `1 + 2√2`, whose ratio is irrational), and has a tail of index `−α`.

## C03 — The stable-law bullet of 1.2 uses inputs that no Needs line or contract names

The third bullet of 1.2 (line 115) identifies `ν` with `TauCeti.Probability.stableMeasure α 1 s m` through `TauCeti.Probability.mgf_id_stableMeasure_of_ne_one` and the sentence "two laws on `ℝ` whose transforms are finite and agree on `[0, ∞)` are equal". Neither declaration is in the *Needs:* line of 1.2 or under "From Tau Ceti", and the uniqueness sentence names no provider. The formula is right: at the pin the lemma (`TauCeti/Probability/Distributions/Stable/Laplace.lean`) gives `exp(S₁-location · t − (s|t|)^α / cos(πα/2))` for `β t ≤ 0`, and the `S₁` location is `m − β s tan(πα/2)`, which is `0` for the stated `m`. But the pinned determinacy statement `Measure.ext_of_mgf` (`TauCeti/Probability/Moments/Determinacy.lean`) needs `0` in the interior of the set where the exponential moments are finite, which fails here, so it does not give the uniqueness step. Since both laws are carried by `[0, ∞)`, the step can go through `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq` for measures on `ℝ≥0`. Add the two stable-law declarations to the *Needs:* line, marked as used by this bullet only, and name the uniqueness input (or say that it is proved here, by analytic continuation to the half-plane).

## N01 — The ratio fact for normings is also a consequence of StableLocalLimitTheorems §1.3

The second bullet of 1.2 (`a(mₙ)/aₙ → λ^(1/α)`), used in 3.1 (iv), is proved here from the tail; under (DA), which 1.2 gives, it is also the "in particular" of StableLocalLimitTheorems §1.3 for every norming. A clause saying so would tell an implementer that either route serves.

## N02 — The route of 3.1 uses Mathlib's `ProbabilityTheory.iIndepFun_infinitePi`, which its Needs line omits

It is listed under "From Mathlib" for 3.1, 4.1 and 4.2 but in none of their *Needs:* lines.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: tail, `G_t`, `N_t` | `F = δ₀`; atom at `0`; pinned definitions of `renewalCountNat`, `renewalExcess`, `IsLatticeSpan` | `δ₀`: count 0, `G = 0`, excess `0 − t = 0`; README's description equals the pinned bodies | agree | none |
| 1.1 Abelian estimate | Sibuya `α = 1/2`, `s = 1/n`; `α = 0`; Tauberian constant | ratio 1.75079, 1.77024, 1.77223 vs `√π = 1.77245`; `c = Γ(2−α)/(1−α) = Γ(1−α)`; `α = 0` gives `ρ = 1`, limit 1 | true | none |
| 1.2 stable limit | `α = 1/2` Sibuya; `λ = 0`; arbitrary quantile norming; stable parameters | `aₙ = n²/π`, transform `exp(−√λ)`; passage-time law `exp(−√(2λ))` at scale `2n²` agrees; `(sλ)^α/cos = Γ(1−α)λ^α` | true | C03 |
| 1.3 integrated theorem | Sibuya `α = 1/2`, `n = 1, 2, 10, 1000`; `α = 0` | 0.75, 0.703125, 0.651953, 0.636779 vs `2/π = 0.636620`; `α = 0` limit `1`, Tauberian `ρ = 0` allowed | true | none |
| 2.1 decomposition | `F = δ₁`, `t = 1/2`, `y = 1`; `F = δ₀`; Sibuya sums `n = 2, 3, 10`; `y = t` | left 1, right 2 (control); `δ₀`: 0 = 0; sums 1.000; `y = t` is the pinned excess-tail identity | true | none |
| 2.2 Dynkin–Lamperti | `(s, v) = (1, 0)`, `(1, 1)` at `α = 1/2`; Sibuya `α = 0.6`, `t = 2000`; `s = 0` | 1; 1/2 both forms; 0.38426/0.38409, 0.49069/0.49058, 0.28479/0.28466; `s = 0`: both 0 | true | none |
| 2.3 arcsine law | `s < 0`, `s ≥ 1`, `s = 1/2` Sibuya `t = 1000`; Mathlib's Beta density | 0, 1, 0.50032 vs 0.5; density `w^(α−1)(1−w)^(−α)/B(α, 1−α)` at the pin | true | none |
| 3.1 local bound | `n = 0`; `n = 1` (`m = 1`, `n − m = 0`); small `n` with arbitrary `aₙ`; `h = 0` | `δ₀` mass 1 at `x = 0` vs right side 0 (control); fixed `n`: `P(Sₙ ≥ x) ≤ n F̄(x/n⁻) ≤ Cₙ F̄(x)` | true | N01, N02 |
| 3.2 small indices | exponent bookkeeping for `η < α − 1/2`; Potter direction | `−1 < 1 − 1/(α−η) < 0`; `x F̄(x)² K²/a_K → δ^(2α−1)`; `F̄(aₙ)/F̄(a_K) ≥ C₀⁻¹(a_K/aₙ)^(α−η)` | true | none |
| 4.1 arithmetic case | Sibuya `α = 3/4`, `n = 1, 2, 100, 10⁴`; image under `k ↦ 2k`; atom at 0; constant via `E[Y^(−α)]` | 3/16, 105/512, 0.224657, 0.225075 vs 0.225079; odd terms vanish; `U·F̄` unchanged; `α/(α Γ(α)Γ(1−α))` | true | none |
| 4.2 nonlattice case | span-1 law at `h = 1/2`; coset `1 + √2ℤ`; closed vs half-open windows | `U([n+1/4, n+3/4]) = 0`; coset point count `⌊h/v⌋ +` arc indicator, mean `h/v`; source window `(x−h, x]` equivalent | true | C02 |
| 4.3 local arcsine | Sibuya `α = 3/4`, `n = 4000`, `k = 2000`; `ε > 1/2` | 0.450116 vs `2 sin(3π/4)/π = 0.450158`; vacuous, harmless | true | none |
| `IsRegularlyVarying` copy | compared with InfinitelyDivisibleLawsAndTriangularArrays `Suggested.lean` | bodies identical character for character | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2, 6.4 | yes | yes | Karamata for `ρ ≥ −1`; Tauberian for `ρ ≥ 0`, real `c`; integration by parts |
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4 | yes | yes | continuity theorem with convergence at uncharged points |
| 1.3 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4 | yes | yes | `ρ = α ≥ 0` covers `α = 0` |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | uniform convergence for measurable functions; the tail is measurable |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | |
| 3.1 | StableLocalLimitTheorems §4.1 | yes | yes | every `n`, every real `x`, `h > 0`; the route takes `max(h, 1)` |
| 3.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4 | yes | yes | Potter in the two-sided `max` form, measurable `U` |
| 4.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | Karamata at index `α − 1 > −1` |
| 4.1 | StableLocalLimitTheorems §§1.1, 1.4, 2.1, 4.1 | yes | yes | §2.1 is for integer summands with `HasMaximalSpan c d`, any centering |
| 4.2 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | |
| 4.2 | StableLocalLimitTheorems §§1.1, 1.4, 2.1, 3.1, 4.1 | yes | yes | §3.1's nonlattice means carried by no coset, as case (a) assumes |
| 4.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | |

- Source locators checked against the text: 17 (Caravenna–Doney 11, Chi 4, Basrak 2), all at the stated theorem, equation and printed page.
- Library declarations opened at the pins: 22 in Tau Ceti (renewal measure, process, excess, lattice spans, Laplace transform, `charFunDensity`, unique ergodicity, Helly–Bray, stable laws) and 5 in Mathlib; all exist under the cited names and files.
- Cross-roadmap citations resolved on main: 12 rows above, plus §7.4 and the Examples of Layer 6 of InfinitelyDivisibleLawsAndTriangularArrays and the scope sentences about MarkovChainsAndRenewal and StablePopulationTheory.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: succeeds, `sorry` the only warning (11). The elaborated type of each of the 13 declarations was compared with its README statement: same hypotheses and generality, nothing dropped.
- One-tactic probe (`simp`, `rfl`, `infer_instance`) on a copy: none of the 11 theorems closes; no padding.
- Downstream use: strong renewal theorem (4.1, 4.2), 5 clauses: gap law → Mathlib measure on `ℝ≥0`; tail of index `−α` → `tailFn` and §6.1's definition; lattice span or its absence → Tau Ceti `IsLatticeSpan`, `IsLattice`; renewal measure → Tau Ceti; constant → Mathlib.
- Downstream use: Dynkin–Lamperti (2.2), 5 clauses: independent identically distributed gaps → Mathlib; tail → as above; last renewal → Tau Ceti `arrival` at `renewalCountNat`; excess → Tau Ceti `renewalExcess`; limit → Mathlib interval integral. Integrated theorem (1.3), 3 clauses, same providers.

Overlap check: read StableLocalLimitTheorems, MarkovChainsAndRenewal, InfinitelyDivisibleLawsAndTriangularArrays, LocalLimitTheorems, StableLevyTrees, RandomWalksConditionedToStayPositive; regular variation, Karamata and the Tauberian theorem: InfinitelyDivisibleLawsAndTriangularArrays; Potter's bounds, the stable local limit theorems and the uniform bound: StableLocalLimitTheorems; the renewal measure, process and excess: MarkovChainsAndRenewal with Tau Ceti; nothing owned twice. StableLocalLimitTheorems lists the strong renewal theorem and the Caravenna–Doney local large deviations as not treated; no roadmap on main or in an open pull request states the Dynkin–Lamperti theorem, the integrated or the strong renewal theorem. CondensationInRandomTrees, Layer 2, has a local estimate under a finite moment of order `κ > 1`, a different regime.

Source independence: 8 passages compared with 3 sources (the statement and route of 3.1, the route of 3.2, 4.1 (d), 4.2 (b), the statement of 2.2, the lattice conventions, 1.3 against (1.9)), none shared; largest share Caravenna–Doney, 11 of 17 locators; contents compared with Caravenna–Doney: independent (its sections run local large deviations, renewal, random walks, Lévy processes; the layers here run transforms, last renewal, local bounds, strong renewal).

Research link: The headline targets are the `α > 1/2` strong renewal theorem of Garsia–Lamperti (1962) and Erickson (1970) and the local large deviation bound of Caravenna–Doney (2019), whose p. 3 names uses in pinning models, dynamical systems and large deviations; Chi (2015) supplies the lattice-nonarithmetic case. Rests on sources read.

## Not verifiable

- Garsia–Lamperti (1962), Erickson (1970) and Bingham–Goldie–Teugels (1989): cited through Caravenna–Doney and Basrak, not read; no legal copy was looked for beyond the three arXiv texts.
- Resnick, (7.65), p. 246: the book is behind a paywall; only its citation in InfinitelyDivisibleLawsAndTriangularArrays was read.
- The prior-formalization paragraph: the file at the stated commit was fetched once and its declaration list agrees with the paragraph; the statements were not compared line by line and the licence file was not read.

## Source issues

- none

## For the human reviewers

- Licence: the README (Prior formalization) names google-deepmind/formal-papers, `PaperLib/Probability/Renewal/HeavyTail/Basic.lean`, as Apache-2.0 and says nothing is copied; the fetched file has no licence header, and no name or statement of `Suggested.lean` coincides with its declarations.
- Not tested: the classical sources (Garsia–Lamperti, Erickson, Bingham–Goldie–Teugels, Resnick) are cited through other texts and were not read; the statements were checked against Caravenna–Doney, Chi and Basrak only.
