# Review of DerivedDeRhamCohomology (pull request #9181 at 7699a7e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 143 changed lines since `2f47a83`. I checked the added §0.27 *p-bases of rings* clause by clause, recomputed the repaired parts of clause (f) and of the route of (g), opened the newly cited Stacks lemma and the Tau Ceti and Mathlib declarations at the pins, and resolved the two title citations at the heads of #7897 and #9170. The previous review's finding on clause (f) is repaired in both parts, and so are its small correction on (g) and its two format notes. Accepted; one small correction (a sentence of the description that is out of date), no format note, none blocking, and nothing is left for a human to decide.

## C01 — The description still lists #9165 among the pull requests that add DerivedDeRhamCohomology §0.27

The description says "DerivedDeRhamCohomology §0.27 by #7897, #9143 and #9165". At #9165's head (`00fcf61`) the README of this folder ends Layer 0 at §0.26 and adds no section; that pull request now cites *p-bases of rings* by title for the clauses it uses (its ResolutionInPositiveCharacteristicPartVI README, Needs of the sections around lines 602 and 651). The adders of §0.27 are #7897, #9170, #9143 and this pull request. Would read: "and DerivedDeRhamCohomology §0.27 by #7897 and #9143".

## Verified sound

Earlier findings (previous review, at `dbf164f`):

- R01(1), algebraic case of infinite p-degree: repaired. The route now has "For an algebraic `L` and `[K : K^p]` infinite, let `L_s` be the separable closure of `K` in `L`; a p-basis of `K` p-spans it", then the fields `L_n` and the union bound. Recomputed below.
- R01(2), separability criterion: repaired. The route cites "[StacksAlg] Lemma 10.44.2, Tag 030W, p.103" and the two Tau Ceti theorems and the Mathlib lemma that give both directions; read at the locator and at the pins.
- C01, finiteness of `R` over `R^p` in (g): repaired ("The finiteness of `R` over `R^p` that Nakayama needs there holds because `R` is essentially of finite type over the perfect `k`").
- C02, five adders of §0.27: the description states the renumbering rule; see C01 above for the list.
- C03, the description and #7897's section: repaired ("*p-bases of rings* also goes on from the section … that ResolutionInPositiveCharacteristicPartV's pull request (#7897), earlier still in the merge order, adds").
- N01 (`F_p`, `Ω¹`) and N02 (`IsAdicComplete`, `Algebra.EssFiniteType`, `Algebra.trdeg` on the Needs line): repaired.
- The earlier question on #9165's p-rank section: that pull request no longer adds it.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| definition (p-independent, p-spanning, p-basis) | `k[η]/(η²)`; `F_p[t]`, `x = (t)`; zero ring | `η^p = 0`, not injective; `F_p[t] = ⊕_(e<p) t^e·F_p[t^p]`; `0 → 0` bijective | agrees with #7897's definition | none |
| (a) reducedness, localisation, local test | empty family; `Σ (a_e/s)^p x^e = 0` | `e = 0` gives `c ↦ c^p`; multiply by `t^p`: relation in `R`; `r/s = r s^(p−1)/s^p`; `(F_*R)_𝔪 = R_𝔪` | true | none |
| (a) `p^r`-bases, independence over perfect `k`, denominators | `r = 2`; `P = Σ Q_e^p X^e` | exponents `e + p f < p²` unique; `deg Q_e < deg P`; `m = s·∏ t_j` clears all generators | true | none |
| (b) differentials, Jacobian criterion | `D(x_i^p x^g) = x_i^p D(x^g)`; local `R`, `R′ = R^p[y]` | product rule survives re-expansion; `Ω¹_(R/R′) = 0`, Nakayama gives `R = R′`; `p^n` generators of rank `p^n` | true | none |
| (c) Frobenius-twisted maps | product with `e + f = g + p h` | `(c d x^h)^p x^g ↦ f(c) f(d) (y^h)^p y^g = f(c) f(d) y^(e+f)` | true | none |
| (d) lifting; power series | `a^p = 0` on `I`; `c = d^(p^m)` | `(ĉ + a)^p = ĉ^p`; `g(c) − f(c) = (g(d) − f(d))^(p^m) ∈ (T)^(p^m)` for all `m`, so `0` | true | none |
| (e) relative smoothness; Check 3 | `F_p(s) → F_p(s)(t)`; `F_p(u)/F_p(s)`, `u^p = s` | lift agrees on `s` and `p`-th powers, so on `k`; `d(u^p) = 0`, not formally smooth | true | none |
| (f) finite extension equality | `[L : K] = n` | `[L:L^p]·n = n·[K:K^p]`; cancel when finite, `λ·n = κ` forces `λ = κ` when infinite | true | none |
| (f) algebraic inequality, finite `[K:K^p] = p^r` | finite p-independent family in `L` | lies in a finite subextension `M` with `[M:M^p] = p^r`: at most `r` members | true | none |
| (f) algebraic inequality, infinite `κ = [K:K^p]` | tower `L_s^(p^(n+1)) ⊆ L_n^(p^(n+1)) ⊆ L_n^(p^n) ⊆ L_s` | `[L_s:L_s^(p^m)] ≤ κ^m = κ`; middle step `≤ [L_s:L_s^(p^(n+1))] ≤ κ`; `L = ∪L_n`; union has `≤ ℵ₀·κ = κ` monomials | true, route now complete | none |
| (f) separability criterion | `K = F_p(t)`: `L = K(t^(1/p))`; `L = K(x)` | `t ∈ L^p`: not p-independent, inseparable; `1, t, …, t^(p−1)` stay `L^p`-independent in `K(x)`: separable | true; Stacks 030W (1)⇔(2)⇔(4) | none |
| (f) Frobenius reading of 030W(2) | `u_i` `K`-independent in `L` | `Σ a_i^p u_i^p = 0 ⇔ Σ a_i u_i = 0`, so (2) is: `L^p`, `K` linearly disjoint over `K^p`; on the basis `x^e` this is p-independence | true | none |
| (f) separable algebraic extensions keep p-bases | `L = L^p·K` | p-spanning from `L = L^p K`; independence from the criterion | true | none |
| (f) p-rank inequality; Check 4 | `k = F_p(s)`, `K = k(t)`; infinite ranks | p-basis `(s, t)`, `2 = 1 + 1`; `t` alone not a p-basis; infinite case from the algebraic inequality over `k(T)` | true | none |
| (g) dimension of derivations; Checks 2 and 5 | `k[t]_(t)`; `k[t², t³]` at origin | `1 + 0 = 1 = trdeg`; `𝔪/𝔪²` spanned by `t², t³`: `2 > 1`, not regular | true | none |
| (g) finiteness of Frobenius | `A = k[z_1, …, z_n]`, `S⁻¹A` | `A = Σ_(e<p) A^p z^e` as `k = k^p`; `r/s = r s^(p−1)/s^p`, same monomials span `S⁻¹A` over its `p`-th powers | true | none |
| (g) regular iff finite p-basis; extension, containment | `k[x,y]_(x,y)`, `z = (x)`, `w = (x, y, x+y)` | `dx` independent in `Ω¹ ⊗ κ` (dim 2), completed by `dy`; `w` contains `(x, y)` | true | none |
| Check 1 | `t + t^p`, `t^(p+1)` in `F_p[t]` | derivatives `1` and `t^p`; exponents `p a + (p+1) b ≠ 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | DerivedDeRhamCohomology §0.23 | yes, main | yes: p-bases of fields and their differentials | own section |
| 0.27 | DerivedDeRhamCohomology *p-bases of local rings and regularity over a perfect field* | at #7897's head (`7146d9a`), its §0.27 | yes: definition, Cartier coefficients, (a) formal smoothness, (b) parameters, (c) dimension and regularity | named in the description's merge order |
| 0.27(b), (d), (f) | DerivedDeRhamCohomology *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | at #9170's head (`3420867`), its §0.27 | yes: pointers only, no statement of §0.27 rests on them | named in the description |

- Filed text: none found.
- Source locators checked: 1. [StacksAlg] Lemma 10.44.2, Tag 030W, printed page 103 (StacksAlg line 4896): separable ⇔ `p`-th powers of independent families independent ⇔ geometrically reduced, as the route uses it. The seeded sample has no target inside the change.
- Library declarations opened at the pins (13): Tau Ceti `TauCeti.linearIndepOn_pow_of_isGeometricallyReduced`, `TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable` (FieldTheory/Separable/GeometricallyReduced.lean), `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (RingTheory/Kaehler/PBasis.lean), `TauCeti.IsRegularLocalRing.of_formallySmooth` (RingTheory/Smooth/Regular.lean); Mathlib `exists_isTranscendenceBasis_and_isSeparable_of_linearIndepOn_pow_of_essFiniteType` (FieldTheory/SeparablyGenerated.lean), `Algebra.IsTranscendentalSeparable`, `separableClosure`, `Algebra.trdeg`, `Algebra.EssFiniteType`, `ringKrullDim`, `IsAdicComplete`, `IsRegularLocalRing`. The three separability declarations together give both directions of the criterion for an arbitrary extension, the hypothesis of the Mathlib lemma passing to finitely generated subextensions.
- Cross-roadmap citations resolved: the 3 above, and the places where ResolutionInPositiveCharacteristicPartII cites §0.27 (its 3.3, 4.5, 8.2 and supplier contract), matched to clauses (a), (d), (f), (g).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 162 roadmaps, 898 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`. No change outside the folders the pull request owns.
- Elaboration: `Suggested.lean` is unchanged by this pull request and elaborates with 8 `sorry` warnings only; no declaration added, so no `#check @name` probe and no padding probe was due.
- Record: 143 insertions, 0 deletions; no layer or item removed, renumbered or retitled; no list line added.

Downstream use: ResolutionInPositiveCharacteristicPartII 8.2, step 2 (a p-basis of `K` with `n` members among the generators of `A`), 4 clauses: generators p-span `A_q` → §0.27(a); contains a p-basis of `A_q` → §0.27(g); a p-basis of `A_q` is one of `K` → §0.27(a); `n` members → §0.27(f), finitely generated case.
Downstream use: ResolutionInPositiveCharacteristicPartII 4.5, 2 clauses: `x` is a `P`-basis → §0.27(a); a shift by `0` is the identity → §0.27(d) uniqueness.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII on main; nothing shared. At the open heads, #7897 and #9170 add the two Layer 0 sections §0.27 cites by title and does not restate; #9143 adds a further Layer 0 section under the same id and #9165 adds none: the second to merge renumbers its addition and its citations.

Source independence: changed passages only. 7 passages of §0.27 (definition, (a), (d), (f), (g), the two repaired route passages) compared with 3 texts (StacksAlg at Lemma 10.44.2, #7897's and #9170's sections); shared wording is formulas and standard terms only. The change has one locator, to StacksAlg. No layer is added, so the arrangement was not compared.

Research link: the roadmap's headline comparisons are the derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory; the added §0.27 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. Rests on the README's Summary and references and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: no legal copy was available; wording was not compared with it. No statement of §0.27 cites it.

## Source issues

- none

## For the human reviewers

- none
