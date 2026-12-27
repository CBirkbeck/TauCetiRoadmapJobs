# Review of PrincipalDiagonalHopfLiftings (pull request #6833 at 38c6666)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 38 lines changed since `d71c4d6`. All four small corrections and both format notes of the previous review are repaired, and its question is answered. The new linking-only basis statement of §2.1 with its power and triple guards, its cube-root counterexample, and the rank-three order-two Check of §1.3 were recomputed by hand and agree with the text and with the sources at their locators. There is one small correction (on the description) and one format note, neither blocking. Bergman's and Schauenburg's texts remain unread.

## C01 — The description speaks of a native triple-ambiguity proof that the pull request does not contain

The description says "A native triple-ambiguity proof supports the new source counterexample" and reports "native triple identity/no-solution proofs" and "two new proof axiom reports". The folder holds four Lean modules (`Suggested.lean`, `A2OrderTwo.lean`, `A2PowerCorrection.lean`, `EqualWeightMixing.lean`), none of which states or proves the triple-overlap identity of the new Check of §2.1, and the README cites no module for it. A reader who looks for that proof finds nothing. Either say that the proof was run outside the pull request and is not part of it, or add the module and name it in the Check as the fifth-root Check names `A2PowerCorrection.lean`.

## N01 — The Check of §2.1 names the normal word where the ambiguity is on the reversed word

In "Check (linking triple ambiguity)" (line 140), "the two reductions of y₁y₂y₃" would read better as "of y₃y₂y₁": under the reverse-order rules stated above it, `y₁y₂y₃` is already reduced, and the overlap that yields `(1−q⁻²)y₃=0` is the one on `y₃y₂y₁`.

## Previous findings

The previous review had no finding; its small corrections, format notes and question are accounted for here.

- C01 — repaired: "AGI Lemma 3.4 requires both E^(j)/⟨γ^(j)(r):r in the piece⟩≠0, with arbitrary earlier parameters and zero parameters on this piece, and B^(j)/⟨r−λ_r:r in the piece⟩≠0"; refined power pieces now rest on the quotient correspondence.
- C02 — repaired: §1.1 now says "process all component strata, including their refined powers, before this linking stratum. Compare this component-first order with the order having the linking stratum before G_ℓ", and §3.4 cites AGI (4.1).
- C03 — repaired: §2.1 states `F(λ)` with power and triple guards and a joined-presentation target for the other admissible parameters; the needs of §1.3 now list §2.1. The repair also corrects the previous review, which had checked only the power overlap.
- C04 — repaired: the description now says the server "completed all four files without errors or warnings and retained one informational `ring_nf` suggestion", which is what elaboration shows.
- N01 — repaired: the module and its namespace are `A2OrderTwo`; no occurrence of the old name remains.
- N02 — repaired: "fix ζ∈k a primitive fifth root of unity".
- Question (AAG Theorem 4.7 beyond rank two) — answered: §1.3 now says "in every rank", states that "the simultaneous map printed in that theorem is not used", and adds the A₃ Check.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.1 `F(λ)`: triple overlaps | word `y_l y_k y_j`, `j<k<l`, rule `y_b y_a → q_ab⁻¹(y_a y_b − λ_ab)` | difference of the two reductions: `y_l`: `λ_jk(1−q_jl q_kl)`; `y_k`: `λ_jl(q_jk−q_kl)`; `y_j`: `λ_kl(q_jk q_jl−1)`, each up to a unit | the three stated guards, exactly | none |
| 2.1 `F(λ)`: power overlaps | `y_k y_j^N`, `y_k^N y_j` | residues `λ_jk·Σ_{a<N_j} q_jk^(−a)·y_j^(N_j−1)` and `λ_jk·Σ_{a<N_k} q_jk^(−a)·y_k^(N_k−1)`; sums equal the stated ones up to `q_jk^(1−N)` | stated guards | none |
| 2.1 power guards follow from a nonzero link | `χ_jχ_k=ε`, `q_jk q_kj=1` | `q_jk=χ_k(g_j)=q_jj⁻¹`; `q_kj=q_kk⁻¹` so `q_jk=q_kk`; `N_j=N_k=ord(q_jk)≥2`, geometric sum 0 | follows | none |
| 2.1 Check (linking triple ambiguity): data | `q³=1`, `(C₉)³`, `χ₁(gᵢ)=q`, `χ₂=χ₃=χ₁⁻¹` | `q_ij=χ_j(g_i)` reproduces all nine entries; `q₂₃q₃₂=q⁻²=q=q₂₂⁻¹` (A₂); `q₁₂q₂₁=q₁₃q₃₁=1`; `g₁g₂, g₁g₃≠1` | admissible | none |
| 2.1 Check: `F(λ)=0` | `λ₁₂=λ₁₃=1`, then `λ₁₂=1, λ₁₃=0` | `y₃` coefficient `−q(q²−1)=q−1≠0`; `y₂`: `λ₁₃(q⁻¹−q⁻¹)=0`; `y₁`: 0; so `y₃=0`, then `1=0` in the first case | `F` zero; basis fails in the second | N01 (wording) |
| 2.1 joined target on the same instance | A₂ component (dim 27) with `D=[y₁,·]_c`, `D(y₂)=D(y₃)=1` | `D` kills `y₂³`, `y₃³` (`1+q⁻¹+q⁻²=0`), the Serre element `y₂²y₃+y₂y₃y₂+y₃y₂²` (three coefficients each `1+q+q²`), and `y₂₃³` (`(1−q)(1+q²+q⁴)y₃y₂₃²`) | skew extension of dimension 81 with product basis: nonzero, as the target says | none |
| 1.3 A₃ Check: coaction of `z_(13)` | AAG Lemma 4.1 with `i=1,j=3` | terms `4χ₁(g_(23))x₁²g²_(23)⊗x²_(23)` and `4χ_(12)(g₃)x²_(12)g₃²⊗x₃²`; with `y₁²=μ₁`, `x₃²=0`, times `v_(13)⊗v_(13)`: `4aμ₁v₁⊗v₁t_(23)` | agrees | none |
| 1.3 A₃ Check: corrected generator colinear | all `μ₁, μ_(13), μ_(23)` | `δ(f(t_(13)))=f(t_(13))⊗v_(13)+1⊗t_(13)`: defect `4aμ₁v₁⊗v₁t_(23)` cancelled by `δ(v₁f(t_(23)))=v₁f(t_(23))⊗v_(13)+v₁⊗v₁t_(23)` | agrees | none |
| 1.3 A₃ Check: realization | `(C₄)³`, `qᵢᵢ=−1`, `q₂₁=q₃₂=−1`, others 1 | `q₁₂q₂₁=q₂₃q₃₂=−1`, `q₁₃q₃₁=1`; `χ₁²=ε`; `g₁²≠1`; `a=q₂₁q₃₁=−1` | `μ₁=1` admissible | none |
| 1.3 nonzeroness paragraph | AGI Lemma 3.4, p. 12 | source hypotheses: `E_{k−1}/⟨γ_{k−1}(r)⟩≠0` and `B_{k−1}/⟨r−λ_r⟩≠0`; README names the same two quotients | agrees | none |
| 1.3 statement on AAG Lemma 4.5 | printed sum, p. 25 | sum starts at `s=j+1`; Lemma 4.1, p. 21, sums from the first index; the `s=j` term is `4χ_j(g_(j+1 k))μ_j g²_(j+1 k)⊗x²_(j+1 k)` | as README says | none |
| 1.1 order comparison | linking commutator `[x_j,x_k]_c`, `q_jk q_kj=1` | primitive in `T(V)`, hence in every quotient; its section value is itself at any position | orders give the same scalar ideal | none |
| 3.4 source line | AGI (4.1), p. 15 | linking stratum `G(0)` stands last in (4.1) | agrees | none |

The rows for untouched statements stand as in the previous review, of `d71c4d6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.4, 2.1–2.2, 3.1 | yes (open head) | yes | §2.2 defines `U⁺` with the added Serre relations |
| 1.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | Radford projection, bosonization |
| 1.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1 | yes (open head) | yes | presentation; minimal missing relations primitive |
| 3.4 | CoalgebraFiltrationsAndChevalley §1.2 | yes (open head) | yes | first-layer injectivity |
| 3.4 | DiagonalNicholsAlgebrasAndPointedGeneration §3.1 | yes (open head) | yes | primitive relations |

- Source locators checked against the text this round: AGI Lemma 3.4 (p. 12), Lemmas 3.6–3.8 (pp. 12–13), (4.1) (p. 15); AAG Remark 3.13(2) and Lemma 4.1 (p. 21), Lemma 4.5 (p. 25), Theorem 4.7 and (4.6) (p. 26); all agree with the printed numbers.
- Seeded sample: of the fifteen sampled targets, §§1.1, 1.3 and 2.1 have changed passages and were checked as above; the others are untouched.
- Elaboration: `Suggested.lean`, `A2OrderTwo.lean` and `EqualWeightMixing.lean` print nothing; `A2PowerCorrection.lean` prints the one "Try this: ring_nf" suggestion and no error or warning. No `sorry`, no `set_option`. `Suggested.lean` is unchanged and declares nothing, so there is no signature to compare.
- Automatic checks: all passed at this head. Dependency check run again: `depcheck: 167 roadmaps, 940 edges, 0 problem(s)`. Section check run again: `sections: 0 finding(s)`, with the two open suppliers read at their heads; the new need of §1.3 on §2.1 makes no cycle (§2.1 needs §§1.1–1.2 only).
- No change outside the folder; no layer added, removed or reordered; a new folder, so no fingerprint record is due; `core = true` unchanged.
- Pull request text: title and description agree with the head (a new roadmap, 18 sections, the rename, the fixed root of unity, two open suppliers), except the sentence of C01.
- Filed text: none found.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ArithmeticNicholsRigidity, CoalgebraProjectionCocycleDeformations, HopfBiGaloisFoldings, NicholsObstructionsAndIntegralReduction, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, as in the previous review; nothing shared, and the change adds no object another roadmap owns.

Source independence: changed passages only: 6 passages compared with 2 sources (the two new paragraphs and the Check of §2.1, the nonzeroness paragraph and the A₃ Check of §1.3, the order comparison of §1.1), none shared; largest share AGI as before; no layer added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are Theorems 1.1, 3.10 and 5.3 of Angiono–García Iglesias (2019), completing the lifting programme for finite-dimensional pointed Hopf algebras with abelian coradical; the README's Summary and AGI's introduction give the comodule and Yetter–Drinfeld consequences.

Scope: mainstream mathematics — headline targets are in Angiono–García Iglesias, Selecta Mathematica (N.S.) 25 (2019), article 5, and Andruskiewitsch–Angiono–García Iglesias, International Mathematics Research Notices (online 2016); both venues verified in the DOI registry records. None of the cited authors is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The joined-presentation target of §2.1 for every admissible linking parameter: verified on the cube-root instance only (the row above); in general it is the statement of AGI Lemma 3.8, whose printed proof passes through Lemma 3.7.
- Bergman, Theorem 1.2, pp. 181–182, and Schauenburg, Theorem 5.5: no legal open copy, as in the previous review.
- The 44 appendix case proofs: not read, as before.

## Source issues

- **Error** in AGI at Lemma 3.7, p. 13: the source says the quotient by cross-component commutators minus scalars, same-component commutators and generator powers is nonzero by the diamond lemma; it should require the triple-overlap conditions, since one vertex linked to both vertices of an A₂ at a cube root gives the zero algebra; affects the proof.

## For the human reviewers

- Bergman's Theorem 1.2 and Schauenburg's Theorem 5.5 could not be read from a legal open copy; neither carries a headline target and neither is the source cited most.
- The folder holds three proved auxiliary Lean modules beside `Suggested.lean` (`A2PowerCorrection.lean`, `A2OrderTwo.lean`, `EqualWeightMixing.lean`); whether a roadmap folder should carry such modules is the maintainers' call.
