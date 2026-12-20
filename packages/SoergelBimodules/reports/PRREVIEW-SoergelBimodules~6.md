# Review of SoergelBimodules (pull request #7172 at 6269e6a)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct against the texts it cites. §2.2 now takes the image of the `2m_st`-valent vertex from Abe's Theorem 3.9, states Elias–Williamson's localization functor as a target, and §2.3 derives linear independence of double leaves from it; the `A₂` root lattice over `𝔽₃` is a Check, recomputed here. There is one small correction (the odd-unbalanced case of the localization functor is in §7 of *Localized calculus*, not §2) and no format note; nothing new is left for a human to decide.

## C01 — For an odd-unbalanced realization the image of the `2m_st`-valent vertex under `Λ` is defined in §7 of *Localized calculus*, not in the §2.5 and Lemma 2.11 that §2.2 cites

The localization-functor bullet of §2.2 (line 640) takes the images of the generators from "Localized calculus §2 (the `2m_st`-valent vertex in §2.5 and Lemma 2.11 there)". The opening of §2 of that paper says that from §2.5 on the realization is assumed balanced and that the unbalanced case is treated in its §7; §7.3 there defines `Λ` on the two shadings of the vertex with the two products of roots `π_{s,t}` and `π_{t,s}`, which differ by a unit when the realization is odd-unbalanced (their Example 2.8: `π_{s,t} = −5 π_{t,s}`). The layer admits such realizations: §0.3 says "Layer 2 does not assume balance", and its Checks give the rank-two realization of `S₃` with `a_st = a_ts = 1`, which satisfies the Abe condition and is not odd-balanced. An implementer who takes the formulas of §2.5 as they stand, with `π_{s,t}` and `π_{t,s}` identified, has the wrong matrix there. Theorem 1.6 covers the case, so the target is right; add "and §7 (§7.3) for odd-unbalanced realizations" to the bullet and to the [EW-Loc] entry of the References.

## Previous findings

- R01 — repaired: "the degree-zero bimodule map `B_{sts⋯} → B_{tst⋯}` sending `1 ⊗ ⋯ ⊗ 1` to `1 ⊗ ⋯ ⊗ 1` whose base change to `Q` is `Λ` of the vertex" (Abe, Theorem 3.9); §2.3: "linearly independent because their images under the localization functor `Λ`".
- C01 — repaired: "For the `gl_n` realization over an infinite field of characteristic `≠ 2`" (§2.5), and the same in the Markov trace bullet of §6.5.

## Verified sound

| target | instances tried | values on each side | result |
|---|---|---|---|
| 2.2 localization functor `Λ` | *Localized calculus* (1.1), (1.2), (2.1), (2.6), Theorem 1.6, Remarks 1.3, 1.5, 5.5 | `Hom([x],[y]) = Q` or `0`; `f ⊗ g = f·x(g)`; `Λ(B_s) = [e] ⊕ [s]`; needs rotatable projectors and no `H₃`, not Demazure surjectivity | sound; C01 for the odd-unbalanced vertex |
| 2.2 functor `ℱ`, the vertex | Abe Theorem 1.2 = 3.9, §3.1 hypotheses, Proposition 3.4, §3.4, Lemma 3.14 | domain, coroots surjective, roots nonzero, binomials `[m choose k] = 0`; `ϕ(b_x) = b_y`; `Λ = (·)_Q ∘ F`, `(·)_Q` faithful | sound; finite `S` in Abe, reduced to three colors in the README |
| 2.2 Check, `A₂` root lattice over `𝔽₃` | `∂_s∂_t∂_s` and `∂_t∂_s∂_t` on `α_t³, α_sα_t², α_s²α_t, α_s³` in `ℤ[x₁,x₂,x₃]` | `−6, 3, 3, −6` for both; `≡ 0 mod 3`; `[3]_s = (−1)(−1) − 1 = 0`; `4 − a_st a_ts = 3` | true; Elias Assumption 3.13, Proposition 3.27 and the sentence before it |
| 2.2 commentary on Claim 5.13 | *Localized calculus* §5 (before §5.1), §5.3; Soergel calculus v1 §5.3, Claim 5.13 | "only assumed Demazure Surjectivity"; Elias's vertex needs `R` Frobenius over `R^{s,t}` | sound |
| 2.3 basis theorem, route | Soergel calculus v1 Propositions 6.6, 6.9, Theorem 6.11, end of §5.4, §7; *Localized calculus* §1, §5.2 | upper triangular, diagonal a product of roots; spanning uses Demazure surjectivity; independence needs no further hypothesis | sound |
| 2.5 Type `A` bullet | hypotheses of §1.3 against the bullet | infinite field, characteristic `≠ 2` on both sides | sound |
| 6.1 internal grading of `K_n` | `n = 1`: `e₁ ↦ x ⊗ 1 − 1 ⊗ x`; dual `θ*`; Poincaré series | degrees `2 ↦ 2`, differential of degree `0`; `θ*` of degree `−2`; `(1 + q⁻²a)/(1 − q²) = U` | sound |

The rows of the previous review, of `7878061`, stand for the statements the change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | TwoKacMoodyAlgebras §0.3 | yes, on main | yes | universal property of a presented 2-category |
| §6.1 | HochschildHomologyAndHKR §§1.2, 4.4, 4.5, 8.2, 8.4 | yes, on main | yes | §8.2: `K_j` free on the wedges `e_I` over every `k`, ungraded; §4.4 for `A` projective over `k` |
| §2.3 | TemperleyLieb §5.1 | yes, on main | yes | cellular algebras on `TauCeti.CellularBasis` (cell datum, anti-involution, cell modules, Gram forms); §2.3 here extends the notion to object-adapted cellular categories itself |
| §6.4 | TypeAHeckeAlgebras §§2.1, 2.3 and Conventions 1–3 | yes, on main | yes | Conventions 1: `T² = (q − q⁻¹)T + 1`; Conventions 3: Markov trace with `τ(xTₙ) = zτ(x)`, unique; §2.1: `ocneanuTrace`, `existsUnique_isMarkovTrace` over every commutative ring; §2.3: `b = z − (q − q⁻¹)`, so `U b = −q⁻¹ + q⁻¹(1 + q⁻²a) = q⁻³a` for `U = (1 + q⁻²a)/(1 − q²)` |

- Source locators checked against the text this round: 24, in 4 works (*Localized calculus* arXiv v2, Abe arXiv v2, Soergel calculus arXiv v1, Elias arXiv v2).
- Library names opened at the pin: `FractionRing` (`Mathlib/RingTheory/Localization/FractionRing.lean`), `CategoryTheory.Mat_` (`Mathlib/CategoryTheory/Preadditive/Mat.lean`).
- Cross-roadmap citations of the changed sections: 4 rows above, resolved on main. The citation of KhovanovArcAlgebras §6.1 is gone from the README and from the docstring of `Suggested.lean`; no other mention remains in the folder.
- Overlap check: read KhovanovArcAlgebras, HochschildHomologyAndHKR, TwoKacMoodyAlgebras; KhovanovArcAlgebras §6.1 (open) grades the Hochschild chains and cochains of an internally graded algebra and decomposes cochains only for `A` finite free over `k`, which `R_n` is not; the grading of the Koszul resolution of `R_n` stated in §6.1 here is special to this roadmap, and nothing is owned twice.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No file changes outside the two roadmap folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (nine); the change to it is two docstring lines, so no statement and no signature changed.
- The pull request's description was read against the head: it states Abe's map, the localization functor as a target, the `𝔽₃` Check, the internal grading in §6.1 and that every consumed roadmap is on main; no sentence contradicts the head.

Source independence: changed passages only; 6 passages compared with 4 sources (*Localized calculus*, Abe, Soergel calculus, Elias), none shared beyond what the mathematics forces (the definition of `Ω_Q W`); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 4 is Elias–Williamson's proof of Soergel's conjecture and Kazhdan–Lusztig positivity (2014); Layer 5 the `p`-canonical basis of Jensen–Williamson (2017); Layer 6 Khovanov's triply graded homology (2007) in Hogancamp's normalization (2018); BGGCategoryO uses §4.5 for the Kazhdan–Lusztig conjecture. Rests on the README and the sources read.

Scope: mainstream mathematics — Elias–Williamson, Ann. of Math. 180 (2014) and Represent. Theory 20 (2016); Soergel, J. Inst. Math. Jussieu 6 (2007); Khovanov, Int. J. Math. 18 (2007); Hogancamp, Geom. Topol. 22 (2018); Hazi, Bull. Lond. Math. Soc. 56 (2024). The added target is Theorem 1.6 of Elias–Williamson's *Localized calculus*, a repair the previous review asked for; no cited author matches the pull request's author.

## Not verifiable

- The published versions of *Localized calculus* (the README gives Ann. Math. Blaise Pascal 30 (2023)) and of Abe's *A homomorphism between Bott–Samelson bimodules*: only arXiv v2 of each was read, which is the numbering the README cites; the arXiv records carry no journal reference.
- *Localized calculus* (2.30): the text extraction loses the fraction, so the formula of Lemma 2.11 was read from Abe §3.4, which reproduces it as `π_x / ζ_y(f)`.

## Source issues

- none

## For the human reviewers

- Four arguments are written in the README itself and not taken from a source, as it says: base change of the type `A` braid relations (§3.3), the `gl_n` adaptation of Rouquier's proof (§3.3), the characteristic-zero transfer (§4.5), base change of stabilization (§6.3).
- §2.2 extends Abe's Lemma 3.14, stated for finite `S`, to any `S` by restricting each relation to the parabolic subgroup of its at most three colors; this reduction is the README's own sentence (line 656).
