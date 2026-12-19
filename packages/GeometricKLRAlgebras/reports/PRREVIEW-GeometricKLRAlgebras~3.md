# Review of GeometricKLRAlgebras (pull request #7184 at 0901e0a)
**Verdict:** accepted

**Summary.** Accepted: the three findings, five small corrections and one format note of the previous review are all repaired at this head, and the repairs introduce no new defect. The rewritten Layer 7 was read against Webster's §2 and its relations recomputed on the polynomial representation (signs and degrees agree); the new statement and route of §8.3 hold. There is one format note and one question for the author, neither blocking; nothing is left for a human to decide.

## N01 — "times that diagram" in the second exception of relation (4) of §7.1 has no clear referent

In §7.1, relation (4), the second exception ends "times that diagram" (line 1018). The diagram meant is the one in which the `n`-th and `(n+1)`-st strands, and so their ghosts, do not cross. Would "times the diagram in which the `n`-th and `(n+1)`-st strands do not cross" say it?

## Questions for the author

- §7.1 gives a crossing of a strand labelled `t(e)` with a ghost for `e` the degree `d_(h(e))c_e`, with dots of degree `2dᵢ`. I checked that this makes relations (1)–(4) homogeneous and agrees with the KLR degrees on `B_s`. Webster's display after Def. 2.3 (WebsterWKLR lines 210–221) prints `−½⟨αᵢ, αⱼ⟩` for that crossing and `⟨αᵢ, αᵢ⟩` for a dot; whether this is the README's grading, half of it, or a slip depends on which of his two forms (§2.4) the bracket denotes, which the text does not settle. Should the sentence "The value `d_(h(e))c_e` is the one that makes relation (2) below homogeneous" say that the normalisation is the README's and may differ from the printed one by a factor?

## Previous findings

- R01 — repaired: §8.3 now reads "every indecomposable summand `P` of a `W^ϑ e_𝐢` such that no other grading shift of `P` is a summand of that `W^ϑ e_𝐢`", with a route by relative hard Lefschetz and the `NH₂` Check.
- R02 — repaired: §0.3 has "`f^* : H^G_j(Y) → H^G_(j+2d)(X)`".
- R03 — repaired: the Check of §4.5 has "`R⁰ = NH₂/(sym⁺) ≅ End(H^*(ℙ¹)[1]) ≅ Mat₂(ℚ̄_ℓ)`, of dimension `4` … in degrees `−2, 0, 0, 2`".
- C01 — repaired: Layer 7 no longer says it follows a source; §§7.1–7.3 state genericity, diagrams, the degree, relations (1)–(4), the polynomial action, equivalence and the hyperplanes in the README's words, with locators.
- C02 — repaired: §7.1 takes "a quiver `(I, Ω)` without loops, as in the Conventions"; the clause on loops is gone, and §7.3 says "for every `ϑ`".
- C03 — repaired: §0.4 has "geometric Frobenius acts on `H^(BM)_(2j)(X)` by `q^(−j)`", with a Check on `𝔸¹`.
- C04 — repaired: the consumer line reads "§4.1 … consumes §6.2 (with §§5.4 and 6.1 behind it) … and its §3.4 consumes §3.6"; the summary now lists Layers 3, 5, 6 and 8.
- C05 — repaired: the description says "Seven arguments are written out" and lists §§0.6, 4.3, 3.6, 5.3, 6.2, 2.5 and 8.3.
- N01 — repaired: §0.1 describes the transition map as restriction to an open subset that is a vector bundle over `X_N`, followed by the inverse of the bundle pullback.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 transition maps | `U′ = U_N × Πᵢ Hom(𝕜^(nᵢ), 𝕜) ⊂ U_(N+1)` | bundle of rank `Σnᵢ` over `X_N`; `dim U_(N+1)/G − dim U_N/G = Σnᵢ`, so the degree `j` is kept | sound | none |
| 0.3 pullback degree | pt ← `𝔸¹`, `GL₁` | `f^*1 = [𝔸¹]` in degree `2 = 0 + 2d`; README `j + 2d` | sound | none |
| 0.4 Frobenius on a paving | `𝔸^d` over `𝔽_q` | `H^(BM)_(2d) = ℚ̄_ℓ(d)`; geometric `q^(−d)`, arithmetic `q^d`; supplier convention `q⁻¹` on `ℚ_ℓ(1)` | sound | none |
| 4.5 first Check | `NH₂/(sym⁺)` | dimension `4`; `End(H^*(ℙ¹)[1])` in degrees `−2, 0, 0, 2`; regraded: `End(M_L)`, `dim M_L = 2`, degree `0` | sound | none |
| 7.1 relation (1) | `∂ = (s−1)/(y₂−y₁)`, dot on left-starting and right-starting strand | `y₂∂ − ∂y₁ = −1`; `y₁∂ − ∂y₂ = +1`; README: subtracts, adds | sound | none |
| 7.1 relation (2) | one passage `Q_e(y_n, y_m)`, the other `1` | bigon acts by `Q_e(y_n, y_m)`; degree `2d_(h(e))c_e` both sides | sound | none |
| 7.1 relation (4), ghost through a crossing | `A = ∂∘Q_e(y_m,y_n)`, `B = Q_e(y_m,y_(n+1))∘∂` | `A − B = (Q_e(y_m,y_n) − Q_e(y_m,y_(n+1)))/(y_n − y_(n+1))`; degree `2d_(h)c_e − 2d_(t)` both sides | sound | none |
| 7.1 relation (4), strand through two ghosts | `A = Q_e(y_n,y_m)∘∂`, `B = ∂∘Q_e(y_(n+1),y_m)` | `A − B = (Q_e(y_n,y_m) − Q_e(y_(n+1),y_m))/(y_n − y_(n+1))`; degree `2d_(h)c_e − 2d_(h)` both sides | sound | none |
| 7.1 genericity, (†), Def. 2.6 | Webster Def. 2.1, (†), Def. 2.6 | point at `a` labelled `t(e)`, point at `a − ϑ_e` labelled `h(e)`; ghosts of different weights; merged arrows with product polynomial | matches | none |
| 7.2 polynomial action and basis | Webster Prop. 2.7, Thm. 2.8; KLRAlgebras Layer 0 | `(s_j − 1)/(y_(j+1) − y_j) = (f − s_j f)/(y_j − y_(j+1))`, the supplier's `∂_j`; free on the `b_π` | matches | none |
| 7.3 equivalence, chambers, `B_s` | Webster Def. 2.9, Props. 2.11, 2.12, 2.14–2.15; `Q_e = u − v` | hyperplanes `x^(t(e)) − x^(h(e)) = ϑ_e`; product over `Ω ∪ Ω̄` gives `Qⱼᵢ(v,u) = Qᵢⱼ(u,v)`; `(−1)^(hᵢⱼ)(u−v)^(hᵢⱼ+hⱼᵢ)` | sound | none |
| 8.3 statement | `ϑ = 0`, `ν = 2α` | `R(2α)e(1,1) = P⟨1⟩ ⊕ P⟨−1⟩`: no summand required; generator `P`, `End(P)` in degrees `≥ 0`, degree-zero part `ℚ̄_ℓ` | sound | none |
| 8.3 route | `Y_(1,1)` on a point, `GL₂` | `u = 1 − 4 = −3`; `Y = L[−4+1] ⊕ L[−4−1]`, symmetric about `−dim G_V`; `r = 0` forced when no other shift occurs | sound | none |
| 8.3 Check | `P⟨1⟩ → P⟨−1⟩` | degree `−2`, half of the `−4` for `P⟨2⟩ → P⟨−2⟩` in the Check of 4.5 | sound | none |

The rows for the statements this change does not touch stand as in the previous review, of `0c73017`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry §1.3; EtaleCohomologyFoundations §§F.2.2, F.2.5, F.5, F.6; EtaleDualityAndPerverseSheaves §4.4 | yes | yes | Grassmannians and partial flags; duality and the dualizing complex; §4.4 (a)–(c), (f): cohomology of projective and complete flag bundles, as the quotients `U_N/G′` need |
| 0.3 | EtaleCohomologyFoundations §§F.2.1, F.5, F.6, F.7 | yes | yes | smooth pullback, duality, purity and Gysin |
| 0.4 | EtaleDualityAndPerverseSheaves §4.4 and Conventions | yes | yes | flag bundles; Conventions: geometric Frobenius acts on `ℚ_ℓ(1)` by `q⁻¹` |
| 4.5 | EtaleDualityAndPerverseSheaves §§2.10, 5.10 | yes | yes | simple perverse sheaves; decomposition over `ℂ` |
| 7.1, 7.3 | KLRAlgebras §1.1 | yes | yes | the KLR datum and `R(ν)` |
| 7.2 | KLRAlgebras Layer 0 | yes | yes | `∂_r f = (f − s_r f)/(x_r − x_(r+1))`, the operator of Prop. 2.7 |
| 8.3, Layer 8 Dependencies | EtaleDualityAndPerverseSheaves §5.10 | yes | yes | relative hard Lefschetz over `ℂ` for a projective map and a semisimple perverse sheaf of geometric origin; `ℚ̄_ℓ[dim X_𝐢]` on the smooth `X_𝐢` qualifies |
| Downstream consumers | CyclotomicHeckeAlgebras §§3.4, 4.1 (open) | yes | yes | its §3.4 needs §3.6 here; its §4.1 takes §6.2 as input |

- Source locators checked against the text this round: 16, all in Webster, *Weighted KLR algebras* (§2.1, Defs. 2.1, 2.3, 2.4, 2.6, 2.9, 2.13, assumption (†), Props. 2.5, 2.7, 2.11, 2.12, 2.14, 2.15, Thm. 2.8, Cor. 4.7 at WebsterWKLR line 1258).
- Sampled targets falling in the changed passages: 0.1, 0.3, 4.5, 7.2; rows above.
- Elaboration of `Suggested.lean` (unchanged since the previous head): two `sorry` warnings and nothing else.
- Dependency check: `depcheck: 50 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`.
- The worker's automatic checks all passed at this head. Nothing is changed outside the roadmap's folder.
- The description was read against the head: its count of written-out arguments and its account of `Suggested.lean` hold.

Overlap check: read KLRAlgebras, TwoKacMoodyAlgebras, KacMoodyPartII, CyclotomicHeckeAlgebras, TensorProductAlgebrasAndKnotHomology; nothing shared. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 9 passages compared with 1 source (Webster, *Weighted KLR algebras*, §§2.1–2.3 and Cor. 4.7), none shared beyond formulas and hypothesis lists; largest share Varagnolo–Vasserot, as in the previous review; the change adds, removes and reorders no layer.

Research link: Layers 4–6 are Varagnolo–Vasserot 2011 and Rouquier 2012 (the Khovanov–Lauda conjecture in symmetric type); Layer 3 is Lusztig 1991 and Grojnowski–Lusztig 1993; Layers 7–8 are Webster 2019, the geometric input to Webster 2015, Thm. 8.7. Rests on the README and on the texts read.

Scope: mainstream mathematics — Varagnolo–Vasserot, J. reine angew. Math. 659 (2011), and Lusztig, J. Amer. Math. Soc. 4 (1991), both verified in Webster's bibliography; Rouquier, Algebra Colloq. 19 (2012), Webster, Compos. Math. 151 (2015) and Doc. Math. 24 (2019), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- Whether the degree of a strand–ghost crossing in §7.1 equals the one Webster prints after Def. 2.3: the printed formula does not say which bilinear form it uses (the question above).
- Lusztig 1991 and 1993, Grojnowski–Lusztig, Chriss–Ginzburg, BBD, Goresky–Kottwitz–MacPherson and Bernstein–Lunts were not read; none is cited by a changed passage.
- The venues of Rouquier 2012, Webster 2015 and Webster 2019 do not appear in the arXiv texts read.

## Source issues

- none

## For the human reviewers

- none
