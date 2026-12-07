<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26548#issuecomment-7476044350 -->
Review (claude) of 1409d47

Verdict: needs_changes

**Source independence:** 31 passages compared with 4 sources, none shared beyond a seven-word run in a forced statement; largest share huneke-swanson, about 134 of 163 locators; contents compared with huneke-swanson: independent.

**Research link:** The headline targets are the valuative criterion, Rees valuations, Ratliff's theorems and the multiplicity theorems of Rees and Böger, as stated in Swanson–Huneke (2006), Chapters 6, 10 and 11; the README's downstream consumers are roadmaps on weighted blow-ups, spaces of valuations and toroidal geometry. Rests on the README and on huneke-swanson.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) §12.7 (c) is false for an ideal inside a minimal prime: a Rees valuation ring of the zero ideal of `k[x, y]_(x, y)` need not be divisorial, and the README's own Checks say so

   An implementer is asked to prove a false statement, and the second Check of §12.7 draws a false conclusion from it. Part (c) (lines 1356–1360) is stated "for a Noetherian ring `R`, an ideal `I` and a Rees valuation ring `V` of `I`", and concludes `trdeg_{κ(P)} κ(V) = dim (R_P)^/q − 1`, hence that `V` is divisorial when `R_P` is formally equidimensional and `R` is a domain. Take `R = k[x, y]_(x, y)`, `I = 0`, and `V` the discrete valuation ring of §12.7's second Check (from `x ↦ t`, `y ↦` a transcendental power series; residue field `k`, centre `m`). By the second Check of §12.1 (lines 1179–1181), "every single discrete valuation ring between `R` and `K` is a set of Rees valuation rings" of the zero ideal of a domain that is not a field, so `V` is a Rees valuation ring of `I = 0`. The completion `k[[x, y]]` is a domain, `q = 0`, and (c) gives `trdeg_k κ(V) = 2 − 1 = 1`, while `κ(V) = k` has transcendence degree `0`. The same Check of §12.7 (lines 1374–1377) then says that this `V` is "by (c) not a Rees valuation of any ideal of the regular local ring `k[x, y]_(x, y)`", which contradicts §12.1's Check outright. The route cites the uniqueness of §12.1 (c), which assumes `I` in no minimal prime, so the route never covered this case. The source has the same slip (`huneke-swanson` line 9202, Proposition 10.4.3, stated for any ideal); it is the pattern the first round repaired in §12.2 (a), and the one the author already repaired in §§12.4 and 12.6.

   The smallest change: in (c), "an ideal `I` in no minimal prime" (as §§12.3, 12.4 and 12.6 (a) say); in the second Check, "not a Rees valuation of any nonzero ideal"; in the plan entry for 12.7, the same hypothesis in (c). On the refuting instance the repaired statement says nothing (`I = 0` lies in the minimal prime `0`), and for `I = (x, y)` it gives `ord_{(x, y)}` with `trdeg k(y/x) = 1 = 2 − 1`, as the first Check computes.

2. **F02** (P2) The route of §8.3 says the irrelevant ideal is integral over `(x₁, …, x_m)`, which fails when the chosen elements had to be raised to a common degree

   An implementer following the route would try to prove an integral dependence of ideals that is false. The sentence (lines 685–688) reads: choose homogeneous `xᵢ` avoiding minimal primes, "raise them to a common degree; the irrelevant ideal is then integral over `(x₁, …, x_m)`, so `A` is integral over `k[x]`". In §5.1 "integral over" for ideals means contained in the integral closure. Take `A = k[X, Y]` with `deg X = 1`, `deg Y = 2`: the construction gives `x₁ = X`, `x₂ = Y`, raised to the common degree two as `X²`, `Y`. The irrelevant ideal is `(X, Y)`, and `X ∉ (X², Y)‾`: modulo `Y` the ideal `(X²)` of the normal domain `k[X]` is integrally closed (§5.4 (a)) and does not contain `X`. The theorem itself is unaffected (`A` is integral over `k[X², Y]`). The source reaches the sentence only after replacing the ring by the subalgebra generated in the common degree (`huneke-swanson` lines 2996–2998), a step the route drops.

   The smallest change: "the irrelevant ideal is then the radical of `(x₁, …, x_m)`, so `A/(x₁, …, x_m)` is finite-dimensional over `k` and `A` is a finite `k[x]`-module by the graded Nakayama lemma"; or keep the source's step, "after replacing `A` by its subalgebra generated in that degree, over which `A` is finite, the irrelevant ideal is integral over `(x₁, …, x_m)`". On the instance above the first version gives `A/(X², Y) = k ⊕ kX`, finite, and `A = k[X², Y] ⊕ X·k[X², Y]`.

**Summary.** The four findings of the first round are repaired, and the repaired passages survive a second adversarial pass. Changes are still needed for two sentences in sections the first round passed without computed values: §12.7 (c) asserts that every Rees valuation ring is divisorial over a formally equidimensional ring, which the roadmap's own Check in §12.1 refutes for the zero ideal, and the route of §8.3 asserts an integral dependence of ideals that fails as soon as the generators have different degrees. Each repair is a clause. There are three small corrections and five format notes, none blocking.

## C01 — §7.4 states `v(Iⁿ) = n·v(I)` with no range for `n`, and at `n = 0`, `I = 0` it needs `0·∞ = 0`

This is the reading problem the first round raised for §12.1 (a), in a section that repair did not visit. In §7.4 (line 533) take `I = 0` in a domain, which the section's own first Check admits with `v(0) = ∞`: for `n = 0`, `v(I⁰) = v(R) = 0`, and the right side is `0·∞`. State it for `n ≥ 1`, as §12.1 (a) now does, or fix `0·∞ = 0` in the Conventions.

## C02 — The comparison "formally unmixed implies formally equidimensional" asked for in §10.3 is already part of the supplier's API

§10.3 (lines 1006–1008) says "prove this comparison". DeformationAndDerivedPatchingAlgebra §3.13 lists, in the API of its formally unmixed rings, the "implication to equidimensionality and absence of embedded primes after completion", which is this implication under the present roadmap's name for the conclusion. Cite §3.13 for the implication and keep here only what is new: that the converse fails (the Check with `k[[x, y]]/(x², xy)`).

## C03 — §10.2 (d) needs `0 ∉ W`

For a multiplicative set `W` containing `0`, `W⁻¹R` is the zero ring, while no member of the family has `0` as a unit, so the intersection on the right is the empty one, the fraction field. The source's exercise (`huneke-swanson` line 4472) has the same silence. Add "not containing `0`" (equivalently, `W⁻¹R` taken inside the fraction field).

## N01 — The manifest's locator list for the main source omits four numbers the README cites

`sources.toml` lists the cited statements of `huneke-swanson` one by one, but not Corollary 4.6.2 (cited in §11.2), Corollary 8.3.9 (§9.6), Discussion 10.1.3 (§12.4) and Corollary 19.5.2 (§6.7). All four exist in the text at those numbers.

## N02 — A cited Mathlib name is deprecated at the pin

`Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (§9.1 and the supplier contract) is marked deprecated in `Mathlib/RingTheory/Nakayama.lean` in favour of `Submodule.eq_bot_of_le_smul_of_le_jacobson`.

## N03 — The route of §12.9 cites §6.4 for "normalizations of monomial algebras are monomial"

That fact is the graded integral closure of §6.1 (for the `ℤ^d`-grading); §6.4 is about closures of monomial ideals. The *Needs:* line reaches §6.1 only through §6.4.

## N04 — The route of §7.5 (c) treats primes "of positive height after localizing" and does not say what happens otherwise

The remaining case is one clause: a minimal prime `P` associated to `(Iⁿ)‾`, `n ≥ 1`, contains `I` and is minimal over every `(Iᵐ)‾`, `m ≥ 1`. The line (562) is also unwrapped.

## N05 — In §10.1 (b), "any subring of the integral closure of `R` in a finite extension of `K`" means a subring containing `R`

As written it admits subrings over which "primes over `P`" has no meaning.

## The first round's findings, one by one

- **F01 (P1), §12.2 (a): repaired.** "Every ideal `I` of a Noetherian ring that lies in no minimal prime `P` with `R/P` a field (no prime both minimal and maximal) has a set of Rees valuation rings … (HS Theorem 10.2.2 (1), (2), corrected here …)". The route now uses the zero ideal only when `R/P` is not a field, *Needs:* has §7.1, and a third Check shows the hypothesis is sharp. Recomputed below.
- **F02 (P2), §12.1: repaired.** "each `vᵢ(I)` is a positive integer when `I ⊄ Pᵢ` (a member with `IVᵢ = Vᵢ` could be omitted), and `∞` when `I ⊆ Pᵢ`", and (a) is "for every `n ≥ 1` … (for `n = 0` the defining condition reads `R = R`)". The pattern recurs once, in §7.4 (C01).
- **F03 (P2), §10.1 (b): repaired.** "for `R̄` itself their number is at most the number of minimal primes of the completion of `R_P`", with the Check `ℤ_(5) ⊆ ℤ_(5)[i]`.
- **F04 (P2), §12.5: repaired.** "(then, in a Noetherian ring, exactly `n` when the ideal is proper, by Krull's height theorem, Mathlib's `Ideal.height_le_spanFinrank`; the unit ideal has height `∞`)".
- **C01, §7.5 (a) route: applied** (now through §7.3 (d) on `R/P`, with the Artinian case). **C02, §6.1 route: applied** (the coefficient `±1` of a monomial of the leading coefficient; checked against `huneke-swanson` lines 1902–1906 in the first-round repair and recomputed below). **N01, N02: applied.**
- The two questions led to edits: §8.1 (c) is now stated for extension domains, with the general clause in §12.5 (c); §12.1 defines a set of Rees valuation rings as a finite set of pairs `(Pᵢ, Vᵢ)`. Both are checked below.
- The repaired pattern of F01 (a statement about "a Rees valuation ring of `I`" with `I` allowed inside a minimal prime) was searched in the rest of the design: §§12.3, 12.4, 12.6, 12.8, 12.9, 12.10 (b) and the Summary carry the hypothesis; §12.7 (c) does not (R01).

## Adversarial table

Rows for the passages the repairs changed, the sampled targets, the sections the first round passed without computed values, the headline theorems and the two findings.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §12.2 (a), repaired | `R = k`, `I = 0`; `k[x] × k`, `I = (x) × k`; `k[x] × k[y]`, `I = (x) × 0`; `I ⊆ P` minimal and maximal | excluded; `{((0 × k), k[x]_(x))}`, preimage `(xⁿ) × k = (Iⁿ)‾`; two pairs, `((xⁿ) × k[y]) ∩ (k[x] × 0) = (xⁿ) × 0`; an `x` in the other minimal primes and not in `P` exists (if `⋂Q ⊆ P` some `Q = P`), maps to `0` in every candidate, `x ∉ Ī ⊆ P` | true, hypothesis sharp | none |
| §12.2 (b) | `I = (1)`; `I = (1, x)`; `I = (x², xy)` | `S̄₁ = R̄`, no prime over `1`: empty set; `x` a unit of `R[1/x]`: empty; `ord_{(x,y)}` and `ord_x` | holds | none |
| §12.1 definition and (a) | `I = R`; `I = 0` in `k[x]`, `n = 1`; `k[x] × k[x]`, `I = (x) × (x)` | empty set, `R = R`; `x ∈ 0̄` iff `v(x) ≥ ∞` iff `x = 0`; two pairs with the same ring `k[x]_(x)` over different minimal primes | holds; pairs needed | none |
| §12.1 (b) | `w(x) = p/q` | `w(x^q) = p` gives `x^q ∈ (I^p)‾`, so `min vᵢ(x)/vᵢ(I) ≥ p/q`; conversely `min = a/b` gives `x^b ∈ (I^a)‾`, `w(x) ≥ a/b` | holds, `vᵢ(I)` finite since `I` in no minimal prime | none |
| §12.1 (c) against the definition | omit `vⱼ` from `w` | then `{w ≥ n}` is the intersection without `j`, so the definition's irredundancy implies that of `w` | consistent; no Noetherian hypothesis, as the errata say | none |
| §12.4 | `I = R`; `I = (x², xy)`; grouping by centre | no valuations, no associated primes; `{(x), (x, y)}`; omitting a whole group of equal centre enlarges the intersection beyond the one omitting `j`, so the centre is associated | holds | none |
| §12.5 parameter ideals | `(x, 1 − x)`; zero generators | height `∞`, not proper; `(0ᵐ)‾ = √0`, no embedded primes | holds as repaired | none |
| §12.5 (c), (d), new clauses | a localization `T` of a finitely generated algebra over a universally catenary `R` | `T` universally catenary, then §8.1 (a) gives equality | holds | none |
| §8.1 (c), restated | `R ⊆ S ⊆ T`, `Q ⊆ T`, `q = Q ∩ S`, `p = q ∩ R` | `(ht Q + trdeg_{κ(p)}κ(Q)) − (ht q + trdeg_{κ(p)}κ(q)) = trdeg_R T − trdeg_R S`, i.e. `ht Q + trdeg_{κ(q)}κ(Q) = ht q + trdeg_S T`; every finitely generated extension of `S_W` is `T_W` | holds | none |
| §6.1 route, rewritten | leading coefficient `t₁t₂(t₂ − t₁)`; characteristic 2 | monomial `t₁t₂²` has coefficient `1`; extracting that coefficient is `A`-linear and gives `±s^N + …` over `A` | sound | none |
| §7.5 (a) route, rewritten | `v(r) < v(I)`, `n·v(m) > v(r)` | `v((I + mⁿ)V) = min(v(I), n·v(m)) > v(r)` | sound | none |
| §12.7 (c) | `R = k[x, y]_(x, y)`, `I = 0`, `V` from `y ↦` transcendental series | `V` is a set of Rees valuation rings of `0` (§12.1 Check); `trdeg_k κ(V) = 0`, `dim k[[x, y]] − 1 = 1` | false | R01 |
| §12.7 definition, (a), (d) | `V = K`; `ord_{(x,y)}`; `R` a field | `0 ≠ ht 0 − 1`; `1 = 2 − 1`; no divisorial ring | holds | none |
| §8.3 statement | `A = k`; `A = k[X]/(X²)`; `𝔽₂[X, Y]/(XY(X + Y))` | `m = 0`; `m = 0`, `A` finite over `k`; no linear form works, `X² + XY + Y²` irreducible and coprime | holds | none |
| §8.3 route | `A = k[X, Y]`, degrees `1, 2`, `x = (X², Y)` | `X ∉ (X², Y)‾` (image `X ∉ (X²)` in `k[X]`); `A/(X², Y) = k ⊕ kX` | sentence false | R02 |
| §5.3 | `I = 0` in `k[ε]/(ε²)`, `r = ε`; `M = (J + (r))ⁿ⁻¹`; `M = 0` | no faithful `M` has `εM = 0`, so the nonzerodivisor is needed; `aM = 0` gives `arⁿ⁻¹ = 0`; `a = 1` gives `r ∈ √0` | holds | none |
| §6.3 (e), (f) | degree `m` of `(t⁻ⁿS)‾`, `m + n ≤ 0`; `Q = (t⁻ⁿS)‾ : xtʳ` | `(I^{m+n})‾ = R`, component `Iᵐtᵐ = Rtᵐ`; `Q ∩ R = (I^{r+n})‾ : x`, proper only if `r + n ≥ 1` | holds (`m ≥ 1`; the source has `m ≥ n`, which §7.5 (c) recovers) | none |
| §6.3 (a) Checks | `I = 0`, reduced; `k[x]`, `I = (x)` | `R[t⁻¹]`; `t⁻ⁿS ∩ R = (xⁿ)` | hold | none |
| §6.5 | `I = 0`; `k[s², s³]`, `I = (s²)`; the formula `(Iⁿ)‾ = t⁻ⁿS′ ∩ R` | `R̄` in degree `0`, `0` above; `s³ ∈ s²k[s]`, `s³ ∉ I`; `(IⁿR̄)‾ ∩ R = (Iⁿ)‾` by §5.5 | holds for domains | none |
| §7.1 | field; `k[x, y]`, `P = (x, y)` | no discrete valuation ring; two with centre `P` (`ord`, weights `(1, 2)`) | holds; agrees with Stacks 00PH, 00P8 | none |
| §9.2 | `J = I`; `J = 0`, `I` nilpotent with `I^{n+1} = 0 ≠ Iⁿ`; generators of degree `≤ d` | `r = 0`, generated by `1`; `R[It] = R ⊕ ⋯ ⊕ Iⁿtⁿ` needs degree `n`; `I^{d+1} = Σ J^{d+1−i}Iⁱ ⊆ JI^d` | holds | none |
| §11.1 | `R` a field, `J = 0`; `k[ε]/(ε²)` | `(0ⁿ)‾ = 0 ⊆ 0^{f(n)}`; `(Jⁿ)‾ = (ε) ⊄ J^{f(n)} = 0` once `f(n) ≥ 2` | holds | none |
| §11.2 (a) | `P = 0 : c` in a reduced ring | `PR̂ = 0 :_{R̂} c`, an annihilator in the reduced `R̂`, hence radical | holds | none |
| §11.3 | `R` a field; `k[[x]]`, `S = k((x))` | `S = R`, finite; closure `S` | holds | none |
| §11.4 | `A ⊇ R`; `k[ε]/(ε²)`, `I = 0`; `ℤ[x]`, `I = (2x)` | `R[t]` is generated over `A` by the `tᵢ` and is reduced, so 03GH applies to the Nagata ring `A`; closure contains every `εtⁿ`; `k = 0` | holds; reducedness needed | none |
| §12.9 | unit ideal; `(Xⁿ)` in `k[X]`; `(X³, XY, Y²)`, `X³Y²` | only coordinate facets, empty set; facet `{n}`, `w = 1`, `c = n` (excluded for `n = 0`); `9 ≥ 9`, `8 ≥ 6`, `v₁ = 5 < 6`; a facet with `c = 0` and `w ≥ 0` lies in coordinate hyperplanes | holds | none |
| §12.10 | `α = 0`; `I = 0` in a domain; `I = R`; `x uⁱ ∈ T` | `I₀ = R`; `I_α = 0`, `I_{>0} = 0 = √0`; `e = 1`, `T/u⁻¹T = 0 = R/√R`; `(xuⁱ)ᵉ = xᵉtⁱ`, so `x ∈ I_{i/e}` | holds | none |
| §13.2 | `d = 0`; base's §3.3 exponent | `e(I) = λ(R)` for all `I`, `Ī = m ⊇ J`; `((I^{kl})‾)ⁿ = ((I^l)‾)^{kn} = (I^{kln})‾`; `e(IR̄) = e(I)/[k′ : k]` on both sides | holds | none |
| §5.1 colon | `I = (x², y²)`, `J = (x, y)` | `I : J = (x, y)²`, `Ī : J = (x, y)`; `(ra)ⁿ + Σ cᵢaⁱ(ra)ⁿ⁻ⁱ`, `cᵢaⁱ ∈ Īⁱ` | holds | none |
| §6.2 | `J = 0`; `ℤ·(1/2) ⊆ ℚ`; `(J̄)‾` | nilradical; `2s ∈ ℤ`; `R[J̄t]` lies in the closure of `R[Jt]`, transitivity | holds | none |
| §6.6 | `k[ε]/(ε²)`, `I = 0`; `(x², y²)` | `0·(ε) ≠ (ε)`; degree `2n + 2 ≥ 4` forces an exponent `≥ 2` | holds | none |
| §7.4 | `I = 0`, `n = 0` | `v(R) = 0` against `0·∞` | reading | C01 |
| §7.5 (b), (c), (e) | `n = 0`; minimal `P`; `e ∈ ⋂Q ∖ ⋃P` | `J̄ : R = J̄`; `Ix ⊄ (Iⁿ⁺¹)‾` gives `P = (Iⁿ⁺¹)‾ : xy`, else `x ∈ (Iⁿ)‾`; `e^N(⋂P)^N = 0`, `d + e` in no minimal prime | holds | N04 |
| §8.2 | `I = 0`; `I = R`; `k[[x, y]]/(xy)` | `dim R[0t] = dim R`, `dim R[t⁻¹] = dim R + 1`; `gr = 0`; `ℓ(m) = 1 = max(1, 1)` | holds | none |
| §9.1 (e), (f), (g) | exponent count; `I₁ᵃI₂ᵇ`, `a + b = n + m + 1` | `(k − 1)(m − 1) + m = (m − 1)k + 1`; `a ≥ n + 1` or `b ≥ m + 1`; `I^{n+1} ⊆ J′Iⁿ + 𝔧I^{n+1}` | holds | none |
| §9.3 (b), (c) | `I = 0`; `x ∈ Iᵐ` | `x = 0` works, both sides `0` for large `c`; `(I^{m(n+1)}M : x) ∩ I^{mc′}M = I^{mn}M` | holds | none |
| §9.5 | `𝔽₂[[x, y]]/(xy(x + y))` | `x + Xy` coprime to `xy(x + y)` over `𝔽₂(X)` | holds | none |
| §10.1 (a), (b), (c) | `x/y ∈ T ∩ K`; a unit of `T` in `R̄`; only prime over `P` | `x ∈ (yR̂)‾ ∩ R = (yR)‾`; its inverse lies in `T ∩ K = R̄`, so prime avoidance puts each maximal ideal over `m` in a contraction; going up gives `ht P = ht Q` | holds | N05 |
| §10.2 | field; rank-two valuation ring; `W ∋ 0` | Krull (empty intersection is `K`); `R ≠ R_P`; `W⁻¹R = 0 ≠ K` | holds except (d) at `0 ∈ W` | C03 |
| §10.3 (b), (d), Checks | `k[[x, y, z]]/(xy, xz)`; `k[[x, y]]/(x², xy)`; flat local `R → S` | dimensions `2` and `1`; one minimal prime, embedded `m`; `dim S = dim S/Q′ ≤ dim R/q + dim S/mS` | holds | C02 |
| Headline: valuative criterion (§7.3) | `R = k`, `I = 0`, `r = 1`; `xy`, `x` against `(x², y²)` | `0·k ∌ 1` with the field included; `v(xy) ≥ min`; `ord(x) = 1 < 2` | holds | none |
| Headline: Rees and Böger (§§13.2, 13.3) | `I = 0` in a formally equidimensional local ring; `I` `m`-primary | `ℓ(0) = 0 = ht 0`, `J ⊆ √0 = 0̄`, lengths of `R_P` agree; `ℓ = d = ht` reduces to §13.2 | holds | none |
| Headline: spread (§§9.6, 12.6) | `I = 0`, `d = 0`; `I = R`, `R = k` | `ℓ = 0 = d`, `m` associated to `√0`; `ℓ(R) = 1 > 0`, excluded | holds for proper ideals | none |

## Sources: the sample

Every locator of the fifteen sampled sections was opened in the texts, and each agrees with the statement as written: HS Corollary 1.1.8 and Proposition 1.1.7 (`huneke-swanson` lines 613, 622); Propositions 5.2.1, 5.3.1, 5.3.2, 5.3.3, Corollaries 5.2.2, 5.2.3 (4616–4763) with the errata's exponent (`huneke-swanson-errata` line 267) and Das–Roy, Lemma 3.1 (`das-roy` line 167); Proposition 5.2.4 (4652, stated there for any ring, corrected in §6.5); Theorems 6.4.2, 6.4.3 (5657, 5677) and Stacks 00PH, 00P8 (`stacks-algebra` lines 13506, 13300); Theorem 4.2.3 with its proof (2970–2998); Theorem 8.2.1, Corollary 8.2.2, Definitions 8.2.3, 8.3.1 (7130–7190) with the errata (line 336); Lemma 9.1.1, Theorem 9.1.2 (4) (8207–8227); Theorem 9.2.2 (8316); Stacks 0334, 03GH (21107, 20932); Definition 10.1.1, Theorem 10.1.6 (8580, 8700) with the errata's removal of the Noetherian hypothesis (line 348); Theorem 10.2.2, Proposition 10.2.5 (8796, 8893) with the errata (lines 349–356); Discussion 10.1.3 and Proposition 10.4.1 (9180); Definition 6.1.4, Proposition 10.3.4, Theorem 10.3.5 and the remark after it (5390, 9092, 9146–9176); Definitions 10.5.1, 10.5.3, Proposition 10.5.2, Example 10.5.4, Proposition 10.5.5, Theorem 10.5.6 (9416–9503); Theorem 11.3.1 by its number, with the route compared in the first round. Outside the sample I opened Corollary 4.6.2 (3646), Definition 4.10.1 and Exercise 4.30 (4146, 4472), Lemma 8.4.2 (7365), Definition 8.5.1, Lemmas 8.5.3, 8.5.4, Example 8.5.6, Proposition 8.5.7 (7413–7493), Definition 9.3.1, Theorem 9.3.2, Propositions 10.4.3, 10.4.4 (8395, 8422, 9202, 9231), Definition B.3.3, Lemmas B.3.4, B.4.6 (18561–18643), Exercises 4.8, 4.9, 4.11 (4349–4367), and Stacks 032Y, 0331 (20995, 21059). The author flagged no locator as unverified.

## Duplication and ownership

Nothing this roadmap states exists in the pinned Mathlib or Tau Ceti: I searched both for the integral closure of an ideal, a valuative criterion for it, Rees valuations, Krull domains, formal equidimensionality and divisorial valuations and found none. The declarations the base roadmap mentions under "Related formal work" (an ideal integral closure, a valuative criterion over valuative relations) live in external repositories that are not dependencies. Where Mathlib has a statement the README cites it (§§6.6, 6.7, 7.1 (a), (b), 7.5 (f)). Against the base at its open head: its Layer 1 states the closure, `I ⊆ Ī ⊆ √I`, idempotence, products, the reduction criterion, the Rees-algebra description, minimal primes and faithfully flat contraction; none of these is restated here, and its scope lists Rees's converse theorem, `ht I ≤ ℓ(I) ≤ dim R`, Rees valuations and the valuative criterion as not treated. §13.1 (a) is a one-step corollary of the base's §§1.3 and 4.1 and says so. One small overlap with DeformationAndDerivedPatchingAlgebra §3.13 is C02.

The overlap facts: no other open pull request changes this roadmap, no cited id is dropped by an open pull request, and none is defined only by an open revision. The base is an open pull request that adds a new roadmap folder, so it may be cited.

Overlap check: read IntegralClosureOfIdealsAndReductions, DeformationAndDerivedPatchingAlgebra, AdicCoefficientsAndComparisonsPartII; nothing shared (the first two are suppliers cited by section; the implication of C02 is the second's and should be cited; the third's normalized blow-ups of monoidal ideals, §4.2, are excluded by name in the scope).

## Supplier order

Output of the dependency check:

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared and none is needed: every *Needs:* item resolves to a section of this README, a section of a supplier as it is now, or a pinned declaration. The move of the general dimension-formula clause from §8.1 (c) to §12.5 (c) removed the only forward dependency the first round asked about; Layer 8 now needs nothing later.

## Copyright, licences and arrangement

Wording: beside the locators above I put the README's text next to the source for the definitions of §§9.3, 10.2, 12.1, 12.7 and 12.10, the statements of §§7.1 (c), 9.5, 11.1 (b), 11.3 and 12.2 (c), and the routes of §§8.3 and 9.3 (b). The longest shared run is about seven words, in the statement of §7.1 (c) ("discrete valuation ring … with fraction field `L`"), which has one natural wording. The route of §8.3 compresses the source's proof and loses a step (R02); it does not reproduce it.

Arrangement: `huneke-swanson` has the largest share. Its chapters against the layers: Layer 5 ↔ Ch. 1 with §2.1; Layer 6 ↔ §§2.3, 1.4, 5.2, 5.3, Ch. 19; Layer 7 ↔ §§6.3, 6.4, 6.8, 6.9; Layer 8 ↔ App. B.2–B.3, §§5.1, 4.2; Layer 9 ↔ Ch. 8; Layer 10 ↔ §§4.7–4.10, App. B.4; Layer 11 ↔ §§9.1, 9.2 with Stacks; Layer 12 ↔ Ch. 10, §§5.4, 9.3, App. B.5; Layer 13 ↔ §§11.1–11.3 in part. Four layers are assembled from several chapters and Chapter 4 material follows Chapter 8 material, so there is no one-to-one run; the stretch Layers 11–13 is forced by §12.7 needing §11.3 and §13.2 needing §§12.5 and 12.10.

Source independence: 31 passages compared with 4 sources, none shared beyond a seven-word run in a forced statement; largest share huneke-swanson, about 134 of 163 locators; contents compared with huneke-swanson: independent.

Research link: The headline targets are the valuative criterion, Rees valuations, Ratliff's theorems and the multiplicity theorems of Rees and Böger, as stated in Swanson–Huneke (2006), Chapters 6, 10 and 11; the README's downstream consumers are roadmaps on weighted blow-ups, spaces of valuations and toroidal geometry. Rests on the README and on huneke-swanson.

## Verified sound

- The four findings, two small corrections and two format notes of the first round: all repaired or applied (list above).
- Locators: the fifteen sampled sections and thirteen further statements, against four source texts; 0 wrong.
- Library declarations opened at the pins, all present under the cited names: `Matrix.det_vandermonde` (`Mathlib/LinearAlgebra/Vandermonde.lean`), `Matrix.adjugate_mul`, `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` (`Mathlib/RingTheory/DiscreteValuationRing/TFAE.lean`), `Ideal.exists_ideal_over_prime_of_isIntegral`, `Algebra.finite_adjoin_of_finite_of_isIntegral`, `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`, `Ideal.exists_pow_inf_eq_pow_smul`, `Ideal.iInf_pow_eq_bot_of_isLocalRing` and `Ideal.Filtration.submodule_fg_iff_stable` (`Mathlib/RingTheory/Filtration.lean`), `MvPolynomial.mem_ideal_span_monomial_image`, `Polynomial.isIntegral_iff_isIntegral_coeff`, `MvPolynomial.isIntegral_iff_isIntegral_coeff`, `Ideal.height_le_spanFinrank` (with `I ≠ ⊤`) and `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`), `TensorProduct.toIntegralClosure_bijective_of_smooth`, `LocalSubring.exists_le_valuationSubring`, `iInf_valuationSubring_superset`, `Valuation.leIdeal`, `convexHull_eq_union`, `IsLocalRing.depth`, `Algebra.trdeg`, `Ideal.IsPrime.comap`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (deprecated, N02); Tau Ceti `TauCeti.coeffSubalgebra`, `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing`, `TauCeti.IsIntegralClosure.isNoetherianRing`, `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, `TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`, `AdicCompletion.faithfullyFlat_of_isLocalRing`, `Ideal.isNoetherianRing_adicCompletion`, `TauCeti.Excellence.IsUniversallyCatenary`, `TauCeti.Excellence.isCatenary_of_finiteType`, `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsNagata`, `TauCeti.Ring.IsNagata.quotient`.
- Cross-roadmap citations resolved as the suppliers are now: the base at its open head (Conventions, §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1, the nine definitions, the Checks cited from §§2.2 and 3.3, the normal-ideal clause of §3.3 that §13.2 uses); on main, DeformationAndDerivedPatchingAlgebra §§3.11–3.13, PadicLocalLanglandsForGL2Qp §0.5, GroebnerGeometry §4.2, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13 with the item names cited, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3, TorsionCohomologyInfrastructure §0.7, LocalFieldsRamificationPartII (Conventions), AdicCoefficientsAndComparisonsPartII §4.2.
- `plan.json`: 9 layers, 48 targets, 118 tests, no gaps, matching the README's sections; the entry for 12.7 repeats the sentence of R01.
- Headline theorems (Summary): each is stated in a layer with the same hypotheses (§§7.3; 12.1–12.4; 13.2, 13.3; 9.6, 12.6). There is no Lean file at the design stage, so the padding probe and the statable-headline check do not apply yet.
- Downstream use: valuative criterion (`r ∈ Ī` iff `φ(r) ∈ φ(I)V` for all ring maps to valuation rings; Noetherian form), 5 clauses: ring, ideal, element → Mathlib; `Ī` → base Conventions `idealIntegralClosure`; valuation ring → Mathlib `ValuationRing`; `φ(I)V` → Mathlib `Ideal.map`; fields and discrete valuation rings → Mathlib `IsDiscreteValuationRing`, §7.1.
- Downstream use: Rees valuations (existence, irredundancy, uniqueness, `v̄_I = min vᵢ/vᵢ(I)`, centres), 7 clauses: Noetherian ring → Mathlib; `I` in no minimal prime → Mathlib `minimalPrimes`; pairs of a minimal prime and a discrete valuation ring between `R/Pᵢ` and `κ(Pᵢ)` → Mathlib `ValuationSubring` of the fraction field of `R/Pᵢ`, §12.1; the defining intersection and irredundancy → §12.1; existence → §12.2; uniqueness → §12.1 (c); `v̄_I` → §§7.6, 12.3; associated primes → §12.4 with Mathlib `associatedPrimes`.
- Downstream use: Rees's multiplicity theorem (`J ⊆ Ī` iff `e(I) = e(J)`), 5 clauses: Noetherian local ring → Mathlib; formally equidimensional → §10.3 on Mathlib `AdicCompletion`; `m`-primary `I ⊆ J` → Mathlib `Ideal.radical`; `e` → Conventions, the base's `multiplicityCoefficient` and `hilbertSamuelFunction` with DeformationAndDerivedPatchingAlgebra §3.11; `Ī` → base.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file; nothing was elaborated.
- Flenner–Manaresi (2001): recorded as uncertified and cited only by name in a scope exclusion.
- EGA III, EGA IV, Illusie–Temkin, Ma–Schwede, Kodiyalam–Verma and Lejeune-Jalabert–Teissier: not reopened this round (the first five appear only in scope exclusions; the last was checked in the first round and its section was not in this sample).
- The consumers named in `plan.json` are targets on the board, not roadmaps that can be read; nothing in the README depends on them.
- Automatic checks set aside as false positives: the name `Ring.IsJapanese.of_complete_local` is not a library declaration and is not presented as one; it is the name SchemeAndStackFoundations §0.20 gives its target, and the README cites it as that section's.

## Source issues

- **Error** in huneke-swanson at Proposition 10.4.3, p. 209: the source says every Rees valuation ring of any ideal has residue transcendence degree one less than the dimension of a completed quotient; it should assume the ideal in no minimal prime; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1): the source says every ideal of a Noetherian ring has Rees valuations; it should exclude ideals inside a minimal prime that is maximal; affects a stated result.
- **Error** in huneke-swanson at Proposition 5.2.4, p. 102: the source says the formula for the closure of the Rees algebra in its total ring of fractions holds for any ring; it should be for domains; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2: the source says spread equal to dimension at a prime makes it a Rees centre, for any ideal and prime; it should take the prime to contain the ideal; affects a stated result.
- **Error** in huneke-swanson at Proposition 5.1.6: the source says the spread is at most the dimension for any ideal; it should be for proper ideals; affects a stated result.
- **Gap** in huneke-swanson at Exercise 4.30 (errata addition): the source says the localization formula holds for any multiplicatively closed subset; it should exclude subsets containing zero; affects nothing.
- The remaining entries recorded in the first round (Theorem 6.8.3 (3) with Proposition 6.8.4, Corollary 10.2.4, Theorem 5.4.6 with Proposition 5.4.7, Corollaries 8.3.9 and 8.4.3, the proof of Theorem 11.3.1, Corollary 11.3.2) stand as recorded there; I did not reopen those passages.

## For the human reviewers

- Scope: the subject is refereed commutative algebra (Swanson–Huneke 2006, Cambridge; Lipman 1969, Publ. IHÉS); three cited works are arXiv texts (`lejeune-teissier`, `temkin-2023-relative-log`, `das-roy`), and `kodiyalam-verma` appears only in an exclusion.
- Licence: eleven of thirteen manifest entries are operator-local copies (`sources.toml`); the README cites them by theorem number only, and no passage is reproduced.
- Arrangement: about four in five locators point to one book; the layer-to-chapter comparison is in the arrangement paragraph above.
- Split: the design leaves normal homomorphisms, sheaf forms and normalized blow-ups outside the roadmap and names no owner (README, "Not planned in this roadmap"; `design/plan.json` lists a proposed third part as a consumer); whether it is opened is a planning decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1409d47e9abc01288f7d1a1eb163a6ae6beb3779", "job": "REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~2", "model": "fable", "worker": "chris-x29"} -->
