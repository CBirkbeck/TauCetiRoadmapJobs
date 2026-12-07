<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26548#issuecomment-7478200822 -->
Review (claude) of 89346d1

Verdict: needs_changes

**Source independence:** 41 passages compared with 4 sources (huneke-swanson, stacks-algebra, lejeune-teissier, huneke-swanson-errata), none shared beyond statements the mathematics forces; largest share huneke-swanson, about 182 of 205 locators; contents compared with huneke-swanson: independent.

**Research link:** The headline targets are the valuative criterion, Rees valuations, Ratliff's theorems and the multiplicity theorems of Rees and Böger, as stated in Swanson–Huneke (2006), Chapters 6, 10, 11 and Appendix B; the README names roadmaps on weighted blow-ups, spaces of valuations and toroidal geometry as consumers. Rests on the README and on huneke-swanson.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The dimension inequality of §8.1 (a) and the Rees-algebra bound in §8.2 (a) are already targets of DeformationAndDerivedPatchingAlgebraPartII §K3.6, and the scope section says no other roadmap owns the inequality

   Two roadmaps would each ask an implementer for the same theorem, and the sentence that assigns ownership is untrue. In §8.1 (a) (line 619) the README states, for domains `R ⊆ S` with `R` Noetherian and `S` a finitely generated `R`-algebra, `ht Q + trdeg_{κ(P)} κ(Q) ≤ ht P + trdeg_R S`, citing Stacks 02IJ, with a route by induction on the generators through Mathlib's `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` (line 633). The scope section (lines 1636–1638) then says that "Krull domains, the dimension inequality and formula, graded Noether normalization and formal equidimensionality are general commutative algebra that no other roadmap owns".

   On main, `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebraPartII/README.md`, §K3.6 "Support and dimension", has the target "Finite-type height inequality": for an injective finite-type extension of Noetherian domains `A ⊂ B` and a prime `q` over `p`, the same inequality, with no catenarity hypothesis, from the same Stacks lemma (tag 02IJ), by the same induction and the same Mathlib declaration. The hypotheses agree term by term (`A = R`, `B = S`, `q = Q`). The next target of §K3.6, "The dimension of a Rees algebra", is `dim A[Jt] ≤ dim A + 1` for a Noetherian ring `A` and any ideal `J`, and that roadmap's scope lists "the dimension bound for the Rees algebra" among what it owns. §8.2 (a) here proves the exact value of `dim R[It]`, and its route (line 669) derives the same upper bound again from §8.1 (a). That roadmap is on main and earlier in the merge order, it cites neither the base nor this roadmap, and this README does not cite it anywhere.

   The smallest change keeps everything this roadmap adds. In §8.1 (a): "the inequality is DeformationAndDerivedPatchingAlgebraPartII §K3.6's finite-type height inequality; prove that equality holds when `R` is universally catenary", with the route of (a) reduced to the equality case; (b), Cohen's form for extensions that are not finitely generated, and (c) stay as they are. In the route of §8.2: cite §K3.6 for `dim R[It] ≤ dim R + 1` (the exact values of §8.2 (a) remain this roadmap's statement). In the scope section: "Krull domains, Cohen's dimension inequality for arbitrary extension domains, the dimension formula, …" under what is owned, and one clause under what is imported. Add `DeformationAndDerivedPatchingAlgebraPartII §K3.6` to the *Needs:* lines of §§8.1, 8.2, to the Dependencies of Layer 8, to a supplier-contract subsection, and to the prerequisites of targets 8.1 and 8.2 in `design/plan.json`. I tried the citation on a copy of the README: the dependency check then reports 253 edges and no problem, so no upward or cyclic supply arises.

**Summary.** The finding of the third round is repaired and both of its format notes are applied; the moved statements §12.5 (g), (h) and their new routes survive a fresh adversarial pass, and all fifteen sampled sections agree with their sources. Changes are still needed for one point of ownership that the earlier rounds did not see: the finite-type dimension inequality of §8.1 (a), and the bound `dim R[It] ≤ dim R + 1` inside §8.2 (a), are already targets of DeformationAndDerivedPatchingAlgebraPartII §K3.6 on main, while the scope section says that no other roadmap owns the dimension inequality. The repair is a citation and one changed sentence; no statement of mathematics changes. There are one small correction and two format notes, none blocking.

Source independence: 41 passages compared with 4 sources (huneke-swanson, stacks-algebra, lejeune-teissier, huneke-swanson-errata), none shared beyond statements the mathematics forces; largest share huneke-swanson, about 182 of 205 locators; contents compared with huneke-swanson: independent.

Research link: The headline targets are the valuative criterion, Rees valuations, Ratliff's theorems and the multiplicity theorems of Rees and Böger, as stated in Swanson–Huneke (2006), Chapters 6, 10, 11 and Appendix B; the README names roadmaps on weighted blow-ups, spaces of valuations and toroidal geometry as consumers. Rests on the README and on huneke-swanson.

## C01 — The route of §12.5 (d) names the flat map from `R_P`, where the one that gives the conclusion starts at the completion of `R_P`

An implementer who follows the sentence "descent of equidimensionality along the flat `R_P → (R̂_Q)^` (§10.3 (d))" (line 1323) obtains that `R_P` is equidimensional, which is weaker than the claim that `R_P` is formally equidimensional. §10.3 (d) has to be applied to the map from the completion of `R_P` to `(R̂_Q)^`, and the flatness of that map is a separate step: the source proves it as a claim inside the proof of Theorem B.5.2 (`huneke-swanson` lines 18744–18754), by writing finitely generated modules over the completion as completions of modules over `R_P`. The statement of (d) is true and unchanged.

The smallest change: "descent of equidimensionality along `(R_P)^ → (R̂_Q)^`, which is faithfully flat because `R_P → R̂_Q` is flat and local (§10.3 (d))".

## N01 — The route of §7.5 (c) applies part (b) modulo every minimal prime, but (b) needs a nonzero ideal

For a minimal prime `p ⊇ I` the image of `I` is zero and (b) says nothing (line 566). There the conclusion comes from `Px ⊆ (Iⁿ)‾ ⊆ p` and `P ⊄ p`, hence `x ∈ p`, as in the source's proof of Proposition 6.8.8. Would read: "by (b) modulo each minimal prime not containing `I`, by `Px ⊆ p` modulo the others".

## N02 — The route of §10.1 (b) credits (a) with a step that needs more

That every prime of `R̄` over `m` is contracted from a maximal ideal of `T` (line 938) is the source's Lemma 4.8.3, whose proof passes through a module-finite subalgebra `B ⊆ R̄` and its completion, not through `T ∩ K = R̄` alone. Citing "HS Lemma 4.8.3" beside (a) would let a reader find the argument.

## The third round's finding and notes, one by one

- **The finding on §10.3 (e), (f): repaired.** (e) now reads "if a universally catenary Noetherian local ring `(R, m)` is equidimensional, so is `gr_m(R)` (HS Lemma B.4.6 states an equivalence; the converse fails, see the Checks)", and the tangent-parabola ring is a Check. The former (f), (g) are §12.5 (g), (h); the route of (g) reads "…so that `R` is a complete local domain. Then `R` is universally catenary (SchemeAndStackFoundations §0.21), hence so is the Noetherian domain `R[X]`, and (1) ⇒ (2) ⇒ (3) of (c) makes it locally formally equidimensional." `design/plan.json` 10.3 and 12.5 agree, and the manifest's errata note names B.4.6 and the proof of B.4.7. Recomputed below; the order of proof inside §12.5 has no cycle.
- **N01 (§5.5 route): applied.** "`aM = 0` forces `a·rⁿ = 0` (as `rⁿ ∈ M`)".
- **N02 (§10.3 (d)): applied.** The hypothesis "catenary" is dropped with a note that the source assumes it, and the route gives the argument; I checked it (row below).
- The repaired pattern, an inference from the associated graded ring back to the ring, occurs nowhere else: §§8.2, 9.3, 9.6, 12.5 (f), 12.10 and 13.2 pass only from `R` to `gr`.

## Adversarial table

Rows for the passages the repair changed, the fifteen sampled sections, the sections the third round's table had no row for, the headline theorems and the finding.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.1 (a) against DeformationAndDerivedPatchingAlgebraPartII §K3.6 | `k ⊆ k[t]`, `q = (t)`; `k[x] ⊆ k[x, t]`, `q = (x, t)`; hypotheses side by side | `1 + 0 ≤ 0 + 1` in both texts; `2 + 0 ≤ 1 + 1`; Noetherian domains, injective, finite type, prime over prime: identical | same theorem, two owners | R01 |
| §8.2 (a) against §K3.6 | `J = A`; `J = 0`; `k[[x]]`, `J = (x)`; `k[x, y]/(xy)` local, `I = (x)` | `dim A[t] = dim A + 1`; `dim A`; `2`; `I ⊄ (y)` with `dim R/(y) = 1`, so `2`: the exact value here refines the bound there | bound owned there, value here | R01 |
| §10.3 (e), one direction | `k[x, y]_(x, y)/(xy)`; tangent parabola `k[x, y, z]_(x, y, z)/(yz, z² − x²z)`; route for a minimal `Q` over `t⁻¹` | `gr = k[x, y]/(xy)`, dimensions `1, 1`; `R`: `2, 1`, `gr = k[x, y, z]/(yz, z²)`, one minimal prime `(z)`, dimension `2`; `ht(M/q) = dim R/p + 1`, `ht(Q/q) = 1`, `dim S/Q = ht(M/Q) = dim R/p` | holds; converse fails as the Check says | none |
| §10.3 (d) without catenarity | `k[[x]] → k[[x, y]]`; `k[[x, y]]/(xy) → R[[z]]`, `p = (x)`; `q` minimal over `pS` | `1 = 2 − 1`; `dim S/pS = 2 = dim S`, `dim R/p = 2 − 1 = 1`; `q ∩ R = p` and `q` minimal in `S` by going down | holds | none |
| §12.5 (g), reduction | `P = Q ∩ R` maximal after localizing; `Q = PR[X]` and `Q = (P, f)` | `PR̂ = m̂`, so `R̂[X]/QR̂[X] = k[X]/Q̄` is a domain; `R[X]/Qⁿ = R̂[X]/(QR̂[X])ⁿ` as `Qⁿ ⊇ PⁿR[X]`; `dim (R̂/pᵢ)[X]_Q = dim R̂ + ε`, the same `ε ∈ {0, 1}` for all `i` | sound | none |
| §12.5 (c), (2) ⇒ (3) | parameter ideal `I` of height `n`, `q ∈ Ass (Iᵐ)‾` | `ht Q′ = 1` in the Krull domain, `ht(Q′ ∩ S) = 1` by §10.1 (f), formula gives `ht q = trdeg_{κ(q)} κ(Q) ≤ n`, and `ht q ≥ n`; inputs §§6.5, 8.1 (c), 10.1 (f), 10.2 (b), (e), none of them (g) or (h) | no cycle | none |
| §12.5 (h), (e) | `R = k[[x, y]]/(xy)`; Nagata's non-catenary domain | `R[X]` l.f.e. by (g), localizations catenary by §10.3 (a); `R(X)^` has minimal quotients of dimension `1`; non-catenary ⇒ not l.f.e. | hold | none |
| §12.5 (d), route | `R_P → R̂_Q` | §10.3 (d) on this map gives `R_P` equidimensional only; on `(R_P)^ → (R̂_Q)^` it gives the claim | statement true, route short | C01 |
| §7.2 (sample) | `ℤ`, `v_p ≥ 2`; `(x², y²)`; non-finitely generated ideal of a valuation ring | `(p²)`; not integrally closed (`xy`), so not `{v ≥ γ}`; an equation involves a principal subideal `(a)`, closed by §5.4 (a), `a = 0` giving `r = 0` | holds | none |
| §7.4 (sample) | `I = (x², y²)`, order valuation; `I = 0`; `n = 0` | `v(I) = 2 = v(Ī)` at `xy`; `∞ = ∞`; `v(R) = 0` against `0·∞` | holds for `n ≥ 1` | none |
| §7.5 (sample) | (b) one `aᵢ = 0`, `J = 0`, `n = 0`; (c) `k[[x, y]]/(xy)`, `I = (x)`; mixed minimal primes; (d) `I = 0` | `(…) : 0 = R` drops out of the intersection, `0 : Iⁿ = 0`, `J̄ : R = J̄`; `Ass(R/(x)) = {(x)} ⊆ Ass(R/(x²)) = {(x), m}`; for `p ⊇ I`, `Px ⊆ p` gives `x ∈ p`; `rᵐ = 0` for large `m` iff `r` nilpotent | holds | N01 |
| §7.6 (sample) | `k[x]`, `I = (x²)`; `I = R`; nilpotent `x`; `c = 0`; `ℤ[X^{ℝ≥0}]`, `I = (X)` | `⌊n/2⌋/n → 1/2`; `∞`; `∞`; `(I⁰)‾ = R` and `v̄ ≥ 0`; `⌊nλ⌋/n → λ` | holds | none |
| §8.2 (sample) | `I = 0`; `I = R`; `k[[x, y]]/(xy)`, `I = m`; `k[[x, y]]`, `I = (x², y²)` | `dim R[0t] = dim R`, `dim R[t⁻¹] = dim R + 1`; `gr = 0`, excluded; `ℓ = max(1, 1) = 1`; `gr ≅ (k[[x, y]]/(x², y²))[X, Y]`, dimension `2`, `F_I = k[X, Y]` | holds | R01 (route) |
| §9.1 (sample) | (e) exponents; (g) Nakayama; (h) `J = (X³, Y³, XY²Z)`; (d) `k[X₁, X₂, …]/(X₁, X₂², …)` | `m + (k − 1)(m − 1) = (m − 1)k + 1`, pigeonhole gives an exponent `≥ m`; `Iⁿ⁺¹ ⊆ J′Iⁿ + 𝔧Iⁿ⁺¹`; `(X, Y, Z)·X²Y² ⊆ J`, `X²Y² ∉ J`, `X²Y² ∈ I`; `X_{n+2}^{n+1} ≠ 0` in `Iⁿ⁺¹` | holds | none |
| §9.3 (sample) | `k[x]`, `I = (x)`; (b) with `y ∈ I` regular; (c) ⇒ superficial for `Iᵐ` | `(xⁿ⁺¹) : x = (xⁿ)`; `(0 : x) ∩ I^cM = 0`, so `y^c(0 : x) = 0`; `(I^{m(n+1)}M : x) ∩ I^{mc}M ⊆ I^{mn}M` for `n ≥ c` | holds | none |
| §9.6 (sample) | `I = 0`; `(x)`, `(x², xy)` in `k[[x, y]]`; `I = R = k` | `0 = 0`; `1 = 1 < 2`, `1 < 2 = 2`; `ℓ(R) = 1 > 0`, excluded | holds for proper ideals | none |
| §10.1 (sample) | cusp; node; `ℤ_(5) ⊆ ℤ_(5)[i]`; (c) with `x ∈ Q` outside the other primes | one prime, completion a domain; two primes, two minimal primes; `5 = (2 + i)(2 − i)`; chains below `P` lift to chains ending at the only prime over `P`, so `ht P = ht Q` | holds | N02 |
| §11.3 (sample) | `k[[x]]`, `S = k((x))`; `R` a field; `z = a/xⁿ` integral over `R[I/x]` | closure `S`; both sides hold; `ra ∈ (Iⁿ)‾ ⊆ Iⁿ⁻ᵏ`, so `r xᵏ z ∈ S` | holds | none |
| §11.4 (sample) | `k[ε]/(ε²)`, `I = 0`; `ℤ[x]`, `I = (2x)`; `A ⊆ R[t]` | `εtⁿ` integral, closure not finite; powers closed, `k = 0`; `R[t]` of finite type over `A ⊇ R`, reduced: Stacks 03GH applies | holds; reducedness needed | none |
| §12.6 (sample) | `d = 0`; `(x)`, `(x², xy)` in `k[[x, y]]`; `I = R`, `dim R = 1` | `ℓ = 0 = dim`, `m ∈ Ass(R/Ī)` as `Ī = m`; `ℓ = 1 < 2` with `Ass = {(x)}`, `ℓ = 2` with `m ∈ Ass(R/xⁿmⁿ)`; `ℓ(R) = 1 = dim R`, no associated primes | holds for proper ideals | none |
| §12.7 (sample) | `ord_{(x, y)}`; arc valuation | residue field `k(y/x)`, `1 = 2 − 1`; residue field `k`, `0 ≠ 1` | holds | none |
| §13.3 (sample) | `I = 0`; `(x², y²) ⊆ (x², xy, y²)` in `k[[x, y, z]]`; `(x², xy) ⊆ (x)` | `e(0_P) = λ(R_P) = e(J_P)` and `J ⊆ √0 = 0̄`; `4 = 4`; `ht 1 < ℓ 2`, equal multiplicities at `(x)`, `x ∉ x(x, y)` | holds; hypothesis sharp | none |
| §5.4 | `f = x`, `I = (x², y²)`; cusp; `J̄ = (x)` in `k[x]` | `x·(x, y)²`; `t³ ∈ (t²)‾ ∖ t²R`; `J = xJ′`, `(J′)‾ = R`, `J′ = R` | holds | none |
| §6.1 Check | characteristic `2`, `S = k[X, Y, Z]/(X³ + Y² + Z²)` | relation of even degree in `Y`; `(Y + Z)² = X³`; `X`, `Z` independent, so `Y` algebraic over `k(X)` would force `Z` algebraic | Check true | none |
| §§6.3, 6.5, 6.6 | `I = 0`; `k[s², s³]`, `I = s²R`; `k[[x, y]]`, `(x², y²)` | `t⁻ⁿS ∩ R = Iⁿ`, `n = 0` gives `Iᵐ`; degree one `s²k[s] ∋ s³ ∉ I`; `I·m²ⁿ = m²ⁿ⁺²` for `n ≥ 1`, `I·R ≠ Ī` | hold | none |
| §§9.2, 9.4, 9.5 | `(x², y²) ⊆ (x, y)²`; `k[X², X³]/(X⁵, X⁶)`; `𝔽₂[[x, y]]/(xy(x + y))` | `JI = I²`, `r_J = 1`; `m³ = 0`, `J ∩ mI = (X⁴) ≠ 0 = mJ`; `x² + xy + y²` and `x + Xy` coprime to `xy(x + y)` | hold | none |
| §§11.1, 11.2 | `k[ε]/(ε²)`, `J = 0`, `J = m`; a field; `k[x, y]_(x, y)/(xy)` | `(0ⁿ)‾ = (ε) ⊄ 0`, `(mⁿ)‾ = m ⊄ m² = 0`; `0 ⊆ 0`; normalization generated by two idempotents | hold | none |
| §§12.2, 12.4, 12.8, 12.10 | `(x², xy)`; `(X, Y)(X, Z)`; `(x², y²)`, `α = 1/2, 3/2, 0` | charts `k[x, y/x]`, `k[x/y, y]` give `ord_{(x, y)}`, `ord_x`; `v₁(IJ) = v₂(IJ) = 1 = vᵢ(X)`, `ord_m(X) = 1 < 2`; `m`, `m³`, `R` | hold | none |
| §13.1 | `k[[x, y]]/(x², xy)`, `J = (y)` | `ym = (y²) = m²`, `e(m) = 1`, `λ(R/yR) = 2` | Check true | none |
| Headline: valuative criterion (§7.3) | `R = k`, `I = 0`, `r = 1`; `xy`, `x` against `(x², y²)` | `0·k ∌ 1` with the field included; `v(xy) ≥ min(v(x²), v(y²))`; `1 < 2` | holds | none |
| Headline: Rees valuations (§§12.1–12.4) | `(x², xy)`; `(x²)` in `k[x]` | `{ord_x, ord_{(x, y)}}`, `v̄(x) = min(1, 1/2)`, centres `(x)`, `(x, y)`; `ord_x(I) = 2`, `v̄(x) = 1/2` | holds | none |
| Headline: Rees and Böger (§§13.2, 13.3) | `d = 0`; `k[[x, y, z]]/(xy, xz)`, `(y, z, x²) ⊆ m` | `e = λ(R)` for every proper ideal and `Ī = m`; `e = 1 = 1` but the image of `I` on the line is `(x²)`, `x ∉ Ī` | holds; hypothesis sharp | none |
| Headline: spread and associated primes (§§9.6, 12.6) | row of §12.6 above; `k[[x, y, z]]/(xy, xz)`, `I = (x + y)` | `ℓ = max(1, 1) = 1 < 2` while `m` is a centre | McAdam needs equidimensionality | none |

## Sources: the sample

The author flagged no locator as unverified. I opened every locator of the fifteen sampled sections in the texts; each has the number given and supports the statement as written, the README's added hypotheses (proper ideals, `I` in no minimal prime, `J ⊆ √I` in Böger's theorem, `n ≥ 1`) being restrictions of what is printed. Opened this round, by `huneke-swanson` line: Proposition 6.8.1 (6223), Corollaries 6.8.5, 6.8.7, Proposition 6.8.8 with its proof (6285–6322), Definition 6.8.9 and Proposition 6.8.10 (6325–6347), Corollaries 6.8.11, 6.8.12 (6348, 6362), Proposition 6.8.14 (6403), Corollary 6.9.1, Lemma 6.9.2, Definition 6.9.3 (6420–6459); Theorem 5.1.4 (1)–(3), Propositions 5.1.6, 5.1.7 (4540–4600); Proposition 1.2.4 (665), Proposition 8.1.1, Lemmas 8.1.3, 8.1.4 with the non-Noetherian example, Proposition 8.1.5, Proposition 8.1.7, Lemmas 8.1.8, 8.1.10, Example 8.1.11 (6988–7128); Definition 8.5.1, Lemmas 8.5.3, 8.5.4, Example 8.5.6, Proposition 8.5.7 (7413–7500); Corollaries 8.3.9, 8.4.3 (7324, 7396); Propositions 4.7.3, 4.8.2 with proof, Lemmas 4.8.3, 4.8.4, Proposition 4.8.6, Lemmas 4.9.4, 4.9.5 (3810–4130); Definition B.4.1 through Theorem B.4.8 with proofs, Theorems B.5.1, B.5.2 with proofs, Definition B.3.3, Lemma B.3.4 (18561–18755); Lemma 5.4.4, Theorems 5.4.5, 5.4.6, Propositions 5.4.7, 5.4.8 with proofs (4881–4960); Theorem 9.2.2 (8316); Definition 9.3.1, Theorem 9.3.2, Lemma 9.3.3 (8395–8456); Propositions 10.4.1, 10.4.3, 10.4.4, Theorem 10.4.2 (9180–9240); Corollary 11.3.2 with proof (10392–10405). Also `lejeune-teissier` Lemme 0.2.1, Remarque 0.2.2, Définition 0.2.3, Exemple 0.2.4 (lines 235–275), and `stacks-algebra` tags 03GH, 032Y, 0331, 0334 (lines 20932, 20995, 21059, 21107). The errata were searched for B.4, B.5 and 5.4 and mention none of them.

## Duplication and ownership

By object, in the pinned libraries: no Krull domain, formally equidimensional ring, Rees valuation, asymptotic Samuel function, analytic spread, reduction of an ideal, Mori–Nagata theorem, divisorial valuation or Newton polyhedron is declared in Mathlib or Tau Ceti, and neither has the dimension inequality with transcendence degrees or the existence of a dominating discrete valuation ring (Stacks 00PH). What the README takes from the libraries it cites.

By object, in the roadmaps on main and at the open heads: the finite-type dimension inequality and the bound for the dimension of a Rees algebra are targets of DeformationAndDerivedPatchingAlgebraPartII §K3.6 (R01). Nothing else is shared: "Krull domain" occurs elsewhere only as a hypothesis (AutomorphicCongruences); Stacks 00PH is used as a route input by FunctorOfPoints and AlgebraicModuliForArithmeticGeometryPartII, not stated; analytic unramifiedness of Nagata local domains (Stacks 0331) and Ratliff's theorem are stated by no other roadmap; the closure of an ideal in a finite algebra of TorsionCohomologyInfrastructure §0.7 is cited in §6.2.

The overlap facts: no other open pull request changes this roadmap, none drops an id it cites, and no cited id exists only in an open revision. The base is an open pull request that adds a new roadmap folder; its Conventions and §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1 are as cited, and its scope lists Rees's converse theorem, `ht I ≤ ℓ(I) ≤ dim R`, Rees valuations and the valuative criterion as not treated there.

Overlap check: read IntegralClosureOfIdealsAndReductions, DeformationAndDerivedPatchingAlgebra, DeformationAndDerivedPatchingAlgebraPartII, SchemeAndStackFoundations; the finite-type height inequality and the bound `dim R[It] ≤ dim R + 1` are shared with DeformationAndDerivedPatchingAlgebraPartII, owner DeformationAndDerivedPatchingAlgebraPartII §K3.6 (R01); nothing else shared.

## Supplier order

Output of the dependency check on the design as it stands:

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared. Every cited supplier section exists where it is cited: on main, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13 with the item names `exists_linear_normalization`, `Ring.IsJapanese.of_complete_local`, *IsNagata.of_finiteType*, *IsNagata.integralClosure_finite*, `excellent_examples` (which lists complete Noetherian local rings) and *IsCatenary.test_nagata* (Noetherian and not catenary); DeformationAndDerivedPatchingAlgebra §§3.11–3.13 (formally unmixed rings with the implication to equidimensionality, superficial elements over an infinite residue field, `A(t)`); PadicLocalLanglandsForGL2Qp §0.5; GroebnerGeometry §4.2; LogicAndDefinabilityInNumberTheoryPartII §6.3; ClassicalAdicEtaleCohomology §5.3; TorsionCohomologyInfrastructure §0.7; AdicCoefficientsAndComparisonsPartII §4.2; LocalFieldsRamificationPartII, Conventions; and the base at its open head. The one missing supplier is the one of R01.

## Completeness, organisation, copyright

Every theorem carries its hypotheses and a locator, every layer its dependencies, and the Checks evaluated above are true and separate the statement from a plausible wrong variant. A design has no Lean file, so the Lean form, the padding probe and the statable-headline check do not apply; nothing was elaborated (this lane does not elaborate).

Wording: the 41 passages are the statements at the locators listed above, set beside the README's sentences, and the routes of §10.3 (d), (e), §12.5 (c), (d), (g), §7.5 (c) and §10.1 (b) beside the source's proofs. Statements coincide only where the mathematics leaves one form (an inequality, a list of three equivalent conditions); the routes are compressions in the README's own words, and the new route of §12.5 (g) is not the source's.

Arrangement: `huneke-swanson` has the largest share. Against its table of contents: Layer 5 ↔ Ch. 1 in part, with Lipman and Temkin; Layer 6 ↔ §§2.3, 1.4, 5.2, 5.3 and part of Ch. 19; Layer 7 ↔ §§6.3, 6.4, 6.8, 6.9; Layer 8 ↔ App. B.2–B.3, §§5.1, 4.2; Layer 9 ↔ Ch. 8 in another internal order; Layer 10 ↔ §§4.7–4.10, App. B.4; Layer 11 ↔ §§9.1, 9.2 with Stacks; Layer 12 ↔ Ch. 10 with §§5.4, 9.3 and App. B.5; Layer 13 ↔ §§11.2, 11.3. Five of nine layers are assembled from several chapters, appendix and Chapter 4 material stands between Chapters 8 and 9, and the order of Layers 11–13 is forced (§12.7 needs §11.3; §13.2 needs §§12.5, 12.10). No table, figure or list of exercises is taken over.

## Verified sound

- The third round's finding and two format notes: repaired or applied, in the README, `design/plan.json` (9 layers, 48 targets, 120 tests, no gaps) and the manifest.
- Locators: fifteen sampled sections, about sixty statements, against three texts and the errata; none misnumbered.
- Library declarations opened at the pins, present under the cited names: Mathlib `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` and `Ideal.height_le_spanFinrank` (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`), `Submodule.eq_bot_of_le_smul_of_le_jacobson` (`Mathlib/RingTheory/Nakayama.lean`), `TensorProduct.toIntegralClosure_bijective_of_smooth` (`Mathlib/RingTheory/Smooth/IntegralClosure.lean`), `Algebra.Smooth.flat` (`Mathlib/RingTheory/Smooth/Flat.lean`), `LocalSubring.exists_le_valuationSubring`, `iInf_valuationSubring_superset` (`Mathlib/RingTheory/Valuation/LocalSubring.lean`), `Valuation.leIdeal` (`Mathlib/RingTheory/Valuation/Integers.lean`), `Ideal.Filtration.submodule_fg_iff_stable`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`, `Ideal.exists_pow_inf_eq_pow_smul` (`Mathlib/RingTheory/Filtration.lean`), `Polynomial.isIntegral_iff_isIntegral_coeff`, `MvPolynomial.isIntegral_iff_isIntegral_coeff` (`Mathlib/RingTheory/Polynomial/IsIntegral.lean`), `MvPolynomial.mem_ideal_span_monomial_image`, `Algebra.finite_adjoin_of_finite_of_isIntegral`, `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`, `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain`, `convexHull_eq_union`, `Matrix.det_vandermonde`, `Matrix.adjugate_mul`, `Ideal.exists_ideal_over_prime_of_isIntegral`, `reesAlgebra.fg`, `IsLocalRing.depth`, `Algebra.trdeg`, `Submodule.spanFinrank`; Tau Ceti `TauCeti.coeffSubalgebra` (`TauCeti/RingTheory/GradedAlgebra/CoeffSubalgebra/Basic.lean`), `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing`, `TauCeti.IsIntegralClosure.isNoetherianRing` (`TauCeti/RingTheory/IntegralClosure/NormalizationFinite.lean`), `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, `TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`, `AdicCompletion.faithfullyFlat_of_isLocalRing`, `Ideal.isNoetherianRing_adicCompletion`, `TauCeti.Excellence.IsUniversallyCatenary`, `TauCeti.Excellence.isCatenary_of_finiteType`, `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsJapanese`, `TauCeti.Ring.IsNagata`, `TauCeti.Ring.IsNagata.quotient`. The pins named in the README (`1b1ccf4`, `2fd255d`) are those of the manifest.
- Headline theorems (Summary): each is stated in a layer with the same hypotheses (§7.3; §§12.1–12.4; §§13.2, 13.3; §§9.6, 12.6).
- Downstream use: valuative criterion (`r ∈ Ī` iff `φ(r) ∈ φ(I)V` for all ring maps to valuation rings; fields and discrete valuation rings suffice over a Noetherian ring), 5 clauses: ring, ideal, element → Mathlib; `Ī` → base Conventions `idealIntegralClosure`; valuation ring → Mathlib `ValuationRing`; `φ(I)V` → Mathlib `Ideal.map`; the Noetherian form → Mathlib `IsDiscreteValuationRing`, §7.1.
- Downstream use: Rees valuations (existence, irredundancy, uniqueness, `v̄_I = min vᵢ/vᵢ(I)`, centres), 7 clauses: Noetherian ring → Mathlib; `I` in no minimal prime → Mathlib `minimalPrimes`; pairs of a minimal prime and a discrete valuation ring between `R/Pᵢ` and `κ(Pᵢ)` → Mathlib `ValuationSubring`, §12.1; the defining intersection and irredundancy → §12.1; existence → §12.2; uniqueness → §12.1 (c); `v̄_I` → §§7.6, 12.3; associated primes → §12.4 with Mathlib `associatedPrimes`.
- Downstream use: Rees's multiplicity theorem (`J ⊆ Ī` iff `e(I) = e(J)`), 5 clauses: Noetherian local ring → Mathlib; formally equidimensional → §10.3 on Mathlib `AdicCompletion`; `m`-primary `I ⊆ J` → Mathlib `Ideal.radical`; `e` → Conventions, the base's `multiplicityCoefficient` and `hilbertSamuelFunction` with DeformationAndDerivedPatchingAlgebra §§3.11–3.12; `Ī` → base. Its route now passes through §12.5 (e), (g), which stand.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- Flenner–Manaresi (2001): recorded as uncertified and cited only by name in a scope exclusion.
- Lipman, Temkin, Das–Roy, EGA III, EGA IV, Illusie–Temkin, Ma–Schwede and Kodiyalam–Verma were not reopened this round: none is cited by a sampled section or a changed passage (the last five appear only in scope exclusions).
- The sections outside the sample were checked by computation (rows above) and not again against the source's text; the earlier rounds' locator checks for them stand as recorded.
- The source corrections recorded by the earlier rounds other than B.4.6 and B.4.7 were not reopened.
- The consumers named in `design/plan.json` are targets on the board, not roadmaps that can be read; nothing in the README depends on them.
- Ownership against open pull requests was checked by search over the READMEs at the open heads; only the base's files were read in full.
- Automatic checks set aside as false positives: none this round.

## Source issues

- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says a universally catenary local ring is equidimensional exactly when its associated graded ring at the maximal ideal is; it should be only that equidimensionality of the ring implies that of the graded ring; affects the proof.
- **Gap** in huneke-swanson at Lemma B.4.7, proof, case `y = 0`, pp. 417–418: the source says the completion is equidimensional because its associated graded ring is, by B.4.6; it should argue otherwise, for instance through Theorem B.5.1 (1) ⇒ (3) for the polynomial ring over a complete local domain; affects the proof.

## For the human reviewers

- Scope: the subject is refereed commutative algebra (Swanson–Huneke 2006, Cambridge; Lipman 1969, Publ. IHÉS); three cited works are arXiv texts (`lejeune-teissier`, `temkin-2023-relative-log`, `das-roy`), and `kodiyalam-verma` appears only in an exclusion.
- Licence: most manifest entries are operator-local copies (`sources.toml`); the README cites them by theorem number only, and no passage is reproduced.
- Arrangement: about nine in ten locators point to one book; the layer-to-chapter comparison is in the section on completeness, organisation and copyright.
- Split: normal homomorphisms, sheaf forms and normalized blow-ups are left outside the roadmap with no owner named (README, "Not planned in this roadmap"); `design/plan.json` lists a proposed third part among the consumers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "89346d1005475e56bd4e10c893109109ed7fa084", "job": "REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~4", "model": "fable", "worker": "chris-x29"} -->
