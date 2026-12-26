# Review of DerivedDeRhamCohomology (pull request #9181 at dbf164f)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 122 changed lines since `2f47a83`. I checked the added §0.27 *p-bases of rings* clause by clause and computed each of its five Checks. I resolved its title citations of the Layer 0 sections that #7897 and #9170 add, at their heads. I searched Mathlib, Tau Ceti and the roadmaps on main and in open pull requests for an earlier owner and found none. One finding: clause (f) states two results that neither its route nor any cited section or source supports. These are the inequality `[L : L^p] ≤ [K : K^p]` for an algebraic extension of infinite p-degree, with the p-rank inequality built on it, and the separability criterion, whose route assumes MacLane's criterion. Everything else in (a)–(g), and every Check, holds. There are three small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — Clause (f) asserts two results that neither its route nor any cited section or source supports

An implementer who formalises (f) as written is left with a case and an input that nobody supplies. A supplier section with no source line has to derive what it states from what it cites.

1. *The algebraic case for infinite p-degree.* Clause (f), line 454, states "for every algebraic extension `L/K`, `[L : L^p] ≤ [K : K^p]`" with no finiteness hypothesis. The inequality `p-rank(K) ≤ p-rank(k) + trdeg(K/k)` of line 457 rests on it. The route (lines 494–495) offers only "A finite p-independent family of an algebraic `L` is p-independent in a finite subextension". With the finite-extension equality, that bounds `[L : L^p]` when `[K : K^p] = p^r` is finite, and bounds nothing when `[K : K^p]` is infinite. The infinite case is true:
   - A separable algebraic extension keeps a p-basis.
   - A purely inseparable `L` is the union of its parts `L_n` of exponent `n`. For each of them, the identity of the route's first sentence gives `[L_n : L_n^p]·[L_n : K] = [K : K^p]` as cardinals.
   - So each `L_n`, and hence `L`, has a p-spanning family of cardinality at most `[K : K^p]`.

   The section gives none of this.
2. *The separability criterion.* Lines 455–456 state that `L/K` is separable (geometrically reduced) exactly when a p-basis of `K` stays p-independent in `L`. The route reduces this (lines 496–497) to "Separability of `L/K` is the linear disjointness of `L` and `K^(1/p)` over `K`". That is MacLane's criterion, which carries the content of the assertion. Nothing provides it:
   - not §0.23, nor the section *p-bases of local rings and regularity over a perfect field*;
   - not Mathlib or Tau Ceti at the pins: Mathlib has `IntermediateField.LinearDisjoint` but no criterion for separability of a transcendental extension;
   - not any roadmap on main or at an open head;
   - not the Stacks Project's section on p-bases (Section 15.48, Tags 07P1–07P5).

The smallest repair has two parts:
- For (1), either add "when `[K : K^p]` is finite" to the algebraic case and to the p-rank inequality, or add the argument above to the route. The first option is enough for ResolutionInPositiveCharacteristicPartII, whose 8.2 uses (f) only for a field finitely generated over a perfect field.
- For (2), cite a source for the criterion with its locator, or state the criterion as an input that the route cites. The README already cites Matsumura §26 for p-bases in §0.23, and that section would be the natural place to look; I could not open it.

## C01 — The route of (g) borrows a finiteness from (b) that it has not established

At line 507 the route says that the chosen family p-spans `R` "as in (b)". But (b)'s argument (lines 482–483) gets the finiteness of `R` over `R^p[y]`, which Nakayama needs, from a finite p-basis, and at that point of (g) `R` is not yet known to have one. The finiteness does hold: `R` is essentially of finite type over the perfect `k`, so its Frobenius is finite. One clause saying so closes the step. No stated result is affected.

## C02 — DerivedDeRhamCohomology §0.27 is added by five open pull requests

§0.27 is the id of the section added here. It is also the id of the Layer 0 sections that #7897, #9170, #9143 and #9165 add. Whichever merges second renumbers its addition and its citations.

## C03 — The description does not say that *p-bases of rings* rests on the section #7897 adds

The description's paragraph on this folder says that the sections added here "go on from those three", meaning Part III's, and calls #9170 "first in the merge order". But §0.27 also goes on from *p-bases of local rings and regularity over a perfect field*, which only #7897 adds. That section is cited in §0.27's opening paragraph, in (g) and on its Needs line. Also, #7897 comes before #9170 both in the chain and in the DerivedDeRhamCohomology order that the same description gives. Would add: "*p-bases of rings* also goes on from the section *p-bases of local rings and regularity over a perfect field* that ResolutionInPositiveCharacteristicPartV's pull request (#7897) adds to the same layer, and cites it by title". Would also replace "first in the merge order" with "earlier in the merge order".

## N01 — §0.27 writes `𝔽_p` and `Ω_(R/𝔽_p)`, where the rest of Layer 0 writes `F_p` and `Ω¹_(k/F_p)`.

## N02 — The Needs line of §0.27 leaves out Mathlib objects its clauses use: `IsAdicComplete` (the complete case of (d)), and `Algebra.EssFiniteType` and `Algebra.trdeg` (in (g)).

## Questions for the author

- #9165's Layer 0 addition *The p-rank in finite and algebraic extensions* states two results of (f): the equality for finite extensions, and the case of finite p-degree of the inequality for algebraic extensions. #9165's own supplier list says that *p-bases of rings* states them. Since this pull request comes earlier in the stated order, is that section to be dropped when #9165 is rebased? This is not a defect of this pull request: here §0.27 is the earlier owner.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| definition (p-independent, p-spanning, p-basis) | `k[η]/(η²)`; `𝔽_p[t]`, `x = (t)`; zero ring | `η^p = 0`, not injective; `𝔽_p[t] = ⊕_(e<p) t^e·𝔽_p[t^p]`, bijective; zero ring `0 → 0` bijective | agrees with #7897's definition | none |
| (a) reducedness | empty family | only `e = 0`: map `c ↦ c^p`; injective iff reduced | true | none |
| (a) localisation | `Σ (a_e/s)^p x^e = 0`, so `t·Σ a_e^p x^e = 0` | multiply by `t^(p−1)`: `Σ (t a_e)^p x^e = 0`, so `a_e/s = 0`; `r/s = r s^(p−1)/s^p` | true | none |
| (a) local test | `Φ` is `R`-linear with Frobenius action on target | `(F_*R)_𝔪` is `R` localised at `{s^p}`, which is `R_𝔪`; `Φ_𝔪` is the map of `R_𝔪` | true | none |
| (a) `p^r`-basis | `r = 2` | `c_e = Σ d_(e,f)^p x^f` gives exponents `e + p f < p²` uniquely; injectivity applied twice | true | none |
| (a) algebraic independence over perfect `k` | `P = Σ_e Q_e(X)^p X^e`; constant `P` | `deg Q_e ≤ (deg P − abs e)/p < deg P` when `deg P ≥ 1`; a constant is nonzero in `R ⊇ k` | true | none |
| (a) clearing denominators | generators `r_j` of `R` over `R^p` | `t_j^p s^p r_j = Σ (t_j b_(j,e))^p x^e`; `m = s·∏ t_j` serves every `Σ a_j^p r_j` | true | none |
| (b) basis of `Ω`, free derivations | `D(Σ c_e^p x^e) = Σ c_e^p D(x^e)` | `D(x_i^p x^g) = x_i^p D(x^g)`, so the product rule survives re-expansion | true | none |
| (b) Jacobian criterion for rings | local `R`, `R′ = R^p[y]` | `Ω_(R/R′) = 0`; `R/𝔪′R` finite, unramified, purely inseparable over `κ′`, so equals `κ′`; Nakayama gives `R = R′`; `p^n` generators of free rank `p^n` | true | none |
| Check 1 | `t + t^p`, `t^(p+1)` in `𝔽_p[t]` | derivatives `1` and `t^p` (not a unit); exponents `p(a+b)+b ≠ 1`, so `t ∉ 𝔽_p[t^p, t^(p+1)]` | true | none |
| (c) Frobenius-twisted maps | product with `e + f = g + p h` | `(c_e d_f x^h)^p x^g ↦ f(c_e) f(d_f) (y^h)^p y^g = f(c_e) f(d_f) y^(e+f)` | true, `S` arbitrary | none |
| (d) lifting | `a^p = 0` on `I`; nilpotent; complete | `(ĉ + a)^p = ĉ^p`, so `h(r) = ĉ(r)^p` is a ring map with `h(x_i) = y_i^p`, then (c); square-zero steps; limit | true | none |
| (d) power series, perfect subring | `c = d^(p^m)` | `g(c) − f(c) = (g(d) − f(d))^(p^m) ∈ (T)^(p^m)` for every `m`, hence `0` | true | none |
| (e) unramified | `𝔽_p[s] → 𝔽_p`, `s ↦ 0` | image family `(0)` p-spans `𝔽_p`; a closed immersion is formally unramified | true | none |
| (e) smooth | `k = 𝔽_p(s)`, `R = k(t)` with p-basis `(s, t)` | lift `g` agrees with `k → S` on `s` and on `p`-th powers, hence on `k = k^p[s]` | true | none |
| Check 3 | `𝔽_p(u)/𝔽_p(s)`, `u^p = s` | image of `s` is `u^p ∈ R^p`; conormal map `f ↦ p u^(p−1) du = 0`, so not formally smooth | true | none |
| (f) finite extension equality | `[L : K] = n` | `[L:L^p]·n = n·[K:K^p]`; cancel if finite; `λ·n = κ` forces `λ = κ` if infinite | true | none |
| (f) algebraic extension inequality | `[K:K^p] = p^r`; infinite `κ` | finite: families bounded by `r`; infinite: the route bounds nothing; true via separable part and `L_n` (`λ·[L_n:K] = κ`) | true, route covers finite only | R01 |
| (f) separable algebraic extensions keep p-bases | `L = L^p·K` | spanning from `L = L^p K`; independence needs (f)'s criterion | true | none |
| (f) separability criterion | `K = 𝔽_p(t)`, `L = K(t^(1/p))`; `L = K(x)` | `t ∈ L^p`, not p-independent, `L/K` inseparable; in `K(x)`, `(t)` stays p-independent, separable | true; MacLane step unsupported | R01 |
| (f) p-rank inequality | `k = 𝔽_p(s)`, `K = k(t)`; infinite rank | `2 ≤ 1 + 1` with equality; infinite case rests on the row above | true | R01 |
| Check 4 | `k = 𝔽_p(s)`, `K = k(t)` | p-basis `(s, t)`; `t` a separating transcendence basis, yet the p-rank is `2 ≠ 1` | true | none |
| (g) dimension of derivations into `κ` | `k[t]_(t)`; `k[t², t³]` at origin | `1 + 0 = 1 = trdeg`; `2 + 0 = 2 > 1` | true | none |
| (g) regular iff finite p-basis | `k[t]_(t)`; the cusp | `(t)` a p-basis, ring regular; cusp: derivation space of dimension `2`, so no family of at most `1` member p-spans | true; route implicit on F-finiteness | C01 |
| (g) derivation test, extension, containment | `k[x,y]_(x,y)`, `z = (x)`, `w = (x, y, x+y)` | `dx` independent in `Ω ⊗ κ` (dim 2); completed by `dy`; `w` contains the p-basis `(x, y)` | true | none |
| Checks 2 and 5 | `k[η]/(η²)`; the cusp | `η^p = 0`; `𝔪/𝔪²` spanned by `t², t³`, `κ = k`, dimension `2 > 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | DerivedDeRhamCohomology §0.23 | yes, main | yes: p-bases of fields of any size and their differentials | field comparison |
| 0.27 | DerivedDeRhamCohomology *p-bases of local rings and regularity over a perfect field* | at #7897's head only (its §0.27) | yes: definition, Cartier coefficients, (a) formal smoothness, (b) parameters, (c) dimension and regularity | named in the description's merge order |
| 0.27(b), (d), (f) | DerivedDeRhamCohomology *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | at #9170's head only (its §0.27) | yes: (a) Jacobian and chain rule, (b) `k`-algebra lifts, (c) separating transcendence bases | pointers only, no statement rests on them |

- Filed text: none found.
- Source locators checked: §0.27 cites none. Stacks Project Section 15.48 (Tags 07P1–07P5) was read to look for the criterion of R01(2); it is not there.
- Library declarations opened at the pins (11): Tau Ceti `TauCeti.IsPBasis` (FieldTheory/Frobenius/PBasis.lean), `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (RingTheory/Kaehler/PBasis.lean), `TauCeti.IsRegularLocalRing.of_formallySmooth` (RingTheory/Smooth/Regular.lean); Mathlib `IsRegularLocalRing`, `Algebra.FormallySmooth`, `Algebra.FormallyUnramified`, `Algebra.FormallyEtale`, `IsTranscendenceBasis`, `PowerSeries`, `Derivation`.
- Cross-roadmap citations resolved: the 3 above, plus all 9 places where ResolutionInPositiveCharacteristicPartII cites §0.27, matched to clauses (a), (d), (f) and (g).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 157 roadmaps, 818 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged by this pull request and elaborates with 8 `sorry` warnings only. No declaration was added, so no `#check @name` probe was needed, and the headline list and the padding probe are unaffected.
- Record: 122 insertions, 0 deletions; no layer or item removed, renumbered or retitled.

Downstream use: ResolutionInPositiveCharacteristicPartII 8.2, step 2 (a p-basis of `K` with `n` members among the generators of `A`), 4 clauses: generators p-span `A_q` → §0.27(a) localisation; contains a p-basis of `A_q` → §0.27(g); a p-basis of `A_q` is one of `K` → §0.27(a); `n` members → §0.27(f) equality for finitely generated `K/k`.
Downstream use: ResolutionInPositiveCharacteristicPartII 4.5, 2 clauses: `x` is a `P`-basis → §0.27(a) `p^r`-bases; a shift by `0` is the identity → §0.27(d) uniqueness of lifts.

Overlap check: on main I read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII; none states p-bases of rings, and no roadmap on main does. At the open heads I read the four Layer 0 additions to this roadmap (#7897, #9170, #9143, #9165). §0.27 cites #7897's and #9170's sections by title and does not restate them. #9143 cites §0.27. #9165's p-rank section restates two assertions of (f), and the owner is this pull request, which is earlier in the order.

Source independence: changed passages only. I compared 6 passages of §0.27 (definition, (a), (d), (f), (g), route) with the sections it continues (#7897's and #9170's), with #9165's p-rank section and with Stacks Section 15.48. The shared wording is formulas and standard terms only. The changed text has no locator, so there is no largest share. No layer is added, so the arrangement was not compared.

Research link: the roadmap's headline comparisons are derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory. The added §0.27 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. This rests on the README's Summary and references, and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

Scope tests:
- Field: commutative algebra in characteristic `p`.
- Personal mathematics: no cited author or repository owner matches the pull request's author.
- Fit: p-bases of fields, Kähler differentials and regular local rings are at the pins (`TauCeti.IsPBasis`, `IsRegularLocalRing`), one rung below §0.27.
- A maintainer has decided that this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: no legal copy was available to this review. It is the natural source for (f) and (g), so I could not compare wording with it.
- EGA 0_IV §21 (p-bases and differentials in characteristic `p`): not opened.

## Source issues

- none

## For the human reviewers

- none
