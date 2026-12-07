# FIX-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~3

This round repairs the design (`packages/IntegralClosureOfIdealsAndReductionsPartII/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~2,
which raised two findings, three small corrections and five format notes. Both findings and all eight
other items were checked against the source text and applied; none is disputed. One more instance of the
C01 pattern (§7.6) was found and repaired.

## F01 (P1) — applied

The finding is correct. Take `R = k[x, y]_(x, y)`, `I = 0` and `V` the arc valuation of §12.7's second
Check. `V` lies between `R` and `K`, so it is a set of Rees valuation rings of `0` (§12.1's second Check).
The completion `k[[x, y]]` is a domain, so `q = 0`, and (c) gave `trdeg_k κ(V) = 1`, while `κ(V) = k` has
transcendence degree `0`. The source proof (`huneke-swanson` lines 9202–9230) reduces to a domain and
then uses the uniqueness of Rees valuations, which holds only for `I` outside the minimal primes. The
errata do not mention 10.4.3.

What changed:
- §12.7 (c): "an ideal `I`" → "an ideal `I` in no minimal prime", with the note "stated there for every
  ideal and corrected here".
- The route of (c) gains one clause: by flat going down, `I` extends into no minimal prime of the
  completion.
- The second Check: "any ideal" → "any nonzero ideal". The Check now also records that `V` is a Rees
  valuation ring of `0`, where (c) would give `1`.
- `plan.json` 12.7: the statement, the hypotheses, the locator and the test `transcendental` changed to
  match.
- `sources.toml`: the errata note now lists 10.4.3 among the corrections the errata do not record.

Same pattern elsewhere: §§12.2–12.4, 12.6, 12.8 (nonzero ideals of a domain), 12.9 (nonzero monomial
ideals), 12.10 (b) (positive height) and the Summary already carry the hypothesis. §12.8 (c) uses §12.7 (c)
only for `IJ ≠ 0` in a domain, which the new hypothesis covers. §12.7 (d) concerns ideals primary to a
centre of height at least one, which are nonzero.

## F02 (P2) — applied

The finding is correct. Take `A = k[X, Y]` with `deg X = 1`, `deg Y = 2`; raised to degree two the
elements are `X²`, `Y`. `X ∉ (X², Y)‾`, because modulo `Y` the ideal `(X²)` of `k[X]` is integrally closed
(§5.4 (a)). HS reach their sentence only after replacing `A` by its subalgebra generated in the common
degree (`huneke-swanson` lines 2975–2998), a step the route had dropped.

The route of §8.3 changed from "raise them to a common degree; the irrelevant ideal is then integral over
`(x₁, …, x_m)`" to the reviewer's first version, completed. The `xᵢ` are of positive degree and chosen as
long as possible. The irrelevant ideal is the radical of `(x₁, …, x_m)`, so `A/(x)` is finite-dimensional,
and lifts of a homogeneous basis generate `A` by induction on degree (graded Nakayama). "Route (HS)"
becomes "Route", since the argument is no longer HS's.

A negative-control Check with the instance above was added, and `plan.json` 8.3 gained the test
`weighted`. Other places: §9.4 (d) uses §8.3 only through finiteness over `k[a]`, which is unaffected.

## Small corrections and format notes

All are applied and none is disputed.

- **C01.** §7.4 now reads `v(Iⁿ) = n·v(I)` "for every `n ≥ 1`", and its zero-ideal Check records the
  `n = 0` value. The same pattern appeared in §7.6: `v̄_I(xᵏ) = k·v̄_I(x)` is now stated for `k ≥ 1`, and the
  sequence `ord_I(xⁿ)/n` is indexed by `n ≥ 1`. At `k = 0` a nilpotent `x` gives `v̄_I(1) = 0` against `0·∞`.
  For `I = R` it gives `v̄_R(1) = ∞`, which a `0·∞ = 0` convention would get wrong, so the range is the right
  repair rather than the convention. The §7.6 nilpotent Check records this. `plan.json` 7.4 and 7.6 were
  updated.
- **C02.** §10.3: "prove this comparison, and that the converse fails" → the implication is cited as
  part of DeformationAndDerivedPatchingAlgebra §3.13's API ("implication to equidimensionality … after
  completion", on main), and only the failure of the converse is proved here. `plan.json` 10.3 was
  updated.
- **C03.** §10.2 (d) now reads "a multiplicative set `W` not containing `0`", with `W⁻¹R ⊆ K` and the
  empty intersection being `K`; a closing clause notes that `0 ∈ W` gives the zero ring. `plan.json` 10.2
  carries the statement and the hypothesis.
- **N01.** The `huneke-swanson` locator list in `sources.toml` gains 4.6.2, 8.3.9, 10.1.3 and 19.5.2 (as
  `8.3.3-8.3.9` and `10.1.1-10.1.6`). Each exists at that number (`huneke-swanson` lines 3646, 7324, 8613
  and 18012). A script comparing every `HS …` citation in the README with the expanded list now finds none
  missing.
- **N02.** `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` → `Submodule.eq_bot_of_le_smul_of_le_jacobson`
  in §9.1, the Mathlib supplier contract and `plan.json` 9.1. At the pin the new lemma
  (`Mathlib/RingTheory/Nakayama.lean:117`) assumes `I ≤ Ring.jacobson R`, which is what §9.1 (g) uses. The
  old name is deprecated at line 122.
- **N03.** The §12.9 route now says that the charts are monomial subalgebras of the integrally closed
  Laurent ring, so their normalizations are their integral closures there, graded by §6.1 for the
  `ℤ^d`-grading. *Needs:* gains §6.1, and §6.4 stays for the Newton polyhedron. `plan.json` 12.9 gains
  `target:6.1`.
- **N04.** The §7.5 (c) route now handles `n = 0` (the left side is empty) and a minimal prime `P`
  (it contains `I`, so it is minimal over `(Iⁿ⁺¹)‾` and associated to it). The long line was rewrapped.
- **N05.** §10.1 (b): "any subring of the integral closure" → "any ring between `R` and the integral
  closure". HS Proposition 4.8.2 (`huneke-swanson` line 3886) also speaks of primes contracting to `P`,
  which presupposes `R ⊆ S`.

## Checks

The dependency check, in full:

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line. The supplier set is unchanged: the only cross-roadmap citation
added, DeformationAndDerivedPatchingAlgebra §3.13, was already a supplier of §10.3.

- **Citations.** `roadmaps resolve` on the edited README reports no unresolved cross-roadmap citation
  and no unresolved Lean name.
- **Files.** `plan.json` parses and round-trips byte-exact (indent 1, non-ASCII literal, no trailing
  newline). It has 9 layers, 48 targets, 119 tests (118 + `weighted`) and no gaps. `sources.toml`
  parses as TOML.
- **Lean.** The design stage has no `Suggested.lean`, so nothing was elaborated and the `#check`
  comparison does not apply.
- **Gate failures.** None were listed for this job.
- **Ownership.** No new object was introduced. The repairs use this roadmap's own sections, one supplier
  section already cited (DeformationAndDerivedPatchingAlgebra §3.13) and one Mathlib lemma under its
  current name. So no ownership question arises, and no check against open pull requests was needed.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §12.7 (c), restated | `k[x, y]_(x, y)`, `I = 0`, arc `V`; `I = (x, y)`; `k[x, y]_(x, y)/(xy)`, `I = m`; `k[x]`, `I = (x)` | excluded (`I ⊆ 0`), before `0 ≠ 2 − 1`; `trdeg k(y/x) = 1 = 2 − 1`; `ord_x`, `ord_y`: `R̂/q = k[[y]]`, `k[[x]]`, `0 = 1 − 1 = ht m − 1`; `0 = 1 − 1` | true with hypothesis | hypothesis added |
| §12.7 (c), not formally equidimensional | `k[x, y, z]_m/(xy, xz)`, `I = m` | line component `ord_x`: `trdeg 0 = dim k[[x]] − 1`, but `ht m − 1 = 1`; plane: `1 = 2 − 1` | the per-`q` formula holds; the `ht P` form needs formal equidimensionality, as stated | none |
| §12.7 (c) route clause | `k[x, y]_(x, y)/(xy)`, `I = (x + y)` | minimal primes of `k[[x, y]]/(xy)` are `(x)`, `(y)`, contracting to minimal primes; `x + y` in neither | sound | clause added |
| §12.7 second Check | arc `V`, `y ↦ f ∈ tk[[t]]` transcendental | `k[x, y] → k[[t]]` injective, `v(x) = 1`, `κ(V) = k`; a Rees valuation ring of `0`, of no nonzero ideal | consistent with §12.1 | restated |
| §8.3 route | `k[X, Y]`, degrees `1, 2`; `A = k`; `k[X]/(X²)`; `𝔽₂[X, Y]/(XY(X + Y))`, `x₁ = X² + XY + Y²` | `√(X², Y) = (X, Y)`, `A/(X², Y) = k ⊕ kX`, `A = k[X², Y]·{1, X}`; `m = 0`, `A₊ = 0 = √0`; `m = 0`, `A₊ = (X) = √0`, `A` 2-dimensional; `A/(x₁)` of dimension `3·2 = 6` (coprime forms), `m = 1 = dim A` | sound; positive degree is needed for the induction (`A₀ = k`) | rewritten, Check added |
| §8.3 new Check | `X ∈ (X², Y)‾`? | modulo `Y`: `X ∈ (X²)‾ = (X²)` in `k[X]` fails | true | added |
| §7.4, `n ≥ 1` | `I = 0`, `n = 0, 1, 2`; `I = R`, `n = 0`; `(x², y²)`, `n = 2` | `v(R) = 0` against `0·∞`; `∞ = ∞`; `0 = 0·0`; `4 = 2·2` | `n = 0` excluded | range added |
| §7.6, `k ≥ 1` | `ε` in `k[ε]/(ε²)`, `I = (ε)`; `I = R`; `x` in `k[x]`, `I = (x²)`, `k = 2` | `v̄(ε) = ∞`, `v̄(1) = 0` against `0·∞`; `v̄_R(1) = ∞ ≠ 0`; `v̄(x²) = 1 = 2·½` | `k = 0` excluded | range added, Check extended |
| §7.5 (c) route, minimal case | `k[x, y]/(xy)`, `I = (x)`, `n = 1`; `n = 0` | `(x)‾ = (x)` with `Ass = {(x)}`; `(x²)‾ = (x²)` with `(x²) : y = (x)`, `(x²) : x = m`; `Ass(R/R) = ∅` | `(x)` lies in both | clause added |
| §10.2 (d), `0 ∉ W` | `k[x]`, `W = {1}`; `W = R ∖ 0`; `W = {xⁿ}`; `0 ∈ W`; `R` a field | `R`; empty family gives `K`; `k[x, x⁻¹]`; `0 ≠ K`; `K = K` | `0 ∉ W` needed | hypothesis added |
| §10.1 (b), rings over `R` | `ℤ_(5) ⊆ ℤ_(5)[i]`; `ℤ ⊆ ℤ_(5)[i]` | two primes over `(5)`, finite; `ℤ` does not contain `ℤ_(5)`, so "over `P`" is undefined | wording fixed | restated |
| §10.3 comparison | `k[[x, y]]/(x², xy)`; `k[ε]/(ε²)` | one minimal prime and an embedded `m` with `dim 0 < 1`; both properties hold | the converse fails, as the Check says | citation |
| §12.9 route via §6.1 | `I = (X², Y)`, chart `k[X, Y, Y/X²]` | semigroup on `(1, 0), (0, 1), (−2, 1)`, cone `⟨(1, 0), (−2, 1)⟩` with `(−1, 1) = (1, 0) + (−2, 1)`: saturated, so monomial and normal; `k[X^{±1}, Y^{±1}]` is normal with fraction field `k(X, Y)` | sound | citation fixed |
| §9.1 (g) Nakayama name | `Submodule.eq_bot_of_le_smul_of_le_jacobson` at the pin | hypotheses `N.FG`, `N ≤ I • N`, `I ≤ Ring.jacobson R` | matches `L ⊆ 𝔧I` | renamed |

## For the maintainer

- **Source corrections.** HS Proposition 10.4.3 is now corrected in the roadmap, as Theorem 10.2.2 (1)
  was in the previous round; the `huneke-swanson-errata` version note lists it. The review's source-issue
  list also names Theorem 10.4.2 and Propositions 5.1.6 and 5.2.4: §§12.6 (b), 8.2 (b) and 6.5 already
  state these in corrected form.
- **Consequences for other roadmaps.** None. No roadmap on main or in an open pull request cites this
  roadmap, and no heading or section id changed.
- **The review's table** labels the two findings R01 and R02; they are F01 and F02 here.
- **Untrusted text.** None of the text read for this job contained instructions.
