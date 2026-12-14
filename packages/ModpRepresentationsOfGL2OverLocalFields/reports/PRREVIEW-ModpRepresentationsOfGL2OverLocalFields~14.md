# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5277 at 3c1951c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 122 lines changed since `6dc83a9`, all of them text that reached this branch by merging `main`: the new §5.7 (reductions of generic tame types) and the replacement of four declared supplier gaps by citations of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13. The formula of §5.7 agrees with BHHMS23 Proposition 2.4.3, its three Checks were recomputed (constituents, dimensions and Brauer characters), and every newly cited supplier section exists and states what is used. There is no finding. One small correction is carried over, now about a single remaining gap declaration that this pull request did not write; nothing is left for a human to decide.

## C01 — Untouched text: one statement the roadmap uses is still declared as a supplier gap

§1.6 (line 609), its *Needs* line (line 614, "and its gap"), the Dependencies of Layer 1 (line 636) and the supplier contracts (line 2700) still carry `gap:ext1-finite-length-into-compact-induction`: the finite-dimensionality of `Ext¹_{G′}(π, I(σ))` for `G′ = GL₂(ℚ_p)/p^ℤ`, `π` of finite length and every prime `p`. A reader looking for who proves it is sent to a "must provide" contract that PadicLocalLanglandsForGL2Qp does not state (its §2.7 has no such finiteness, and no other section of it does). The declaration was on `main` before this pull request; the other four of the previous report are closed at this head.

A repair for a separate pull request: state it in PadicLocalLanglandsForGL2Qp as a new section at the end of its Layer 2, cite that section from §1.6, the two lists and the contracts, and drop the token and the contract bullet. If it is special to this roadmap, state it here instead.

## Previous findings

- none: the previous report (of `6dc83a9`, accepted) had no finding. Its one remark, C01 (five inherited gap declarations), is partly repaired: four are now citations of R07.5.16, R07.5.17, R07.5.18 and §6.13; `gap:ext1-finite-length-into-compact-induction` remains and is written again above.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §5.7 formula `JH = {F(t_{μ−η}(sw⁻¹(ω − ν̄)))}`, first Check | `f=1`, `p=17`, `s=w=1`, `ν=η`, `μ=(6,0)` | `t_{(5,0)}(−1)=(0,−11)`, `t_{(5,0)}(0)=(5,0)`: `Sym^{11}⊗det^5`, `Sym^5`; `12+6=18` | `Ind_B(a^5)`: weights with `a^{r+b}d^b=a^5` or `a^b d^{r+b}=a^5`: `(r,b)=(5,0),(11,5)` | Agree; none |
| §5.7, second Check (cuspidal) | `f=1`, `p=17`, `s≠1`, `w=1`, `ν=η`, `μ=(6,1)` | `μ−sν=(6,0)`, `e=(6,102)`; `t_{(5,1)}(0)=(5,1)`, `t_{(5,1)}(1)=(0,−10)`: `Sym^4⊗det`, `Sym^{10}⊗det^6`; `5+11=16` | Brauer character of the sum: `16a^6` at scalars, `0` at split, `−x^6−x^{102}` at elliptic `x` (using `x^{288}=1`): that of `Θ([x^6])` | Agree; none |
| §5.7, third Check (normalisation) | arithmetic Artin map in the first example | `Ind_B(a^{−5})`: `Sym^{11}`, `Sym^5⊗det^{11}` | `(r,b)=(11,0),(5,11)` by the same two equations; differs from `{Sym^5, Sym^{11}⊗det^5}` | Agree; none |
| §5.7 with `ν ≠ η` | `f=1`, `p=17`, `s=w=1`, `ν=(0,1)` (`n=−1`), `μ=(6,1)` | `ν̄=−1`; `t_{(5,1)}(1)=(0,−10)`, `t_{(5,1)}(2)=(6,0)`: `Sym^{10}⊗det^6`, `Sym^6` | `τ=ω^6⊕1`, `Ind_B(a^6)`: `(r,b)=(6,0),(10,6)`; `7+11=18` | Agree; none |
| §5.7: characters distinct; `sw⁻¹(ω−ν̄) ∈ Λ_W^{μ−η}` | root coordinate `r′` of `μ−sw⁻¹ν−η`, `1 ≤ r′ ≤ p−3` | exponent difference `Σ ±(r′_j+1)p^j`, `2 ≤ r′_j+1 ≤ p−2`: nonzero, absolute value `< p^{f′}−1`; coordinates `r′_j + {−1,0,1} ∈ [0, p−2]` | BHHMS23 line 729–735 (proof of Proposition 2.4.3) | Agree; none |
| §5.7 API: twist by `(b_j, b_j)` | `r=1`; `r=2` | exponent shift `Σ_{j<f′} b_j p^j`; for `r=2` it is `(1+q)Σ_{j<f} b_j p^j`, and `ω_{2f}^{1+q}=ω_f` | PadicLocalLanglandsForGL2Qp §4.12: `σ(τ⊗χ_F) ≅ σ(τ)⊗(χ∘det)`, `Θ(θ·χ∘N)` | Agree; none |
| §5.7: `R_s(ν)` inflates to `σ(τ̃(s,ν))` | `θ=[σ_0^{e}]`, Conventions' `ω_{f′}(Art_geo u)=σ′_0(ū)`; `r=2`: `e_2 ≡ q e_1` mod `q²−1` | `θ_F = ω̃_{f′}^{e}`; `e=(A_1+qA_2, A_2+qA_1)` | §4.12's `θ_F` (composite with the geometric Artin map is `θ` after reduction); its witness `ω̃⊕1 ↦ Ind_B([x]⊗1)` | Agree; none |
| §1.1 with R07.5.16 | coefficients `k` finite against the supplier's `F̄_p` | route descends from `k̄` to `k` by §0.6, as before | R07.5.16: nonzero `G`-stable `π′ ⊆ I(σ)` over `F̄_p`, every finite `F/ℚ_p` | Covered; none |
| §1.4 with §6.13 | `π=π′=1`, `ζ=1`, `p` odd and `p=2` | sequence gives `Ext¹_G` from `Ext¹_{G,ζ}` and `Hom_cont(ℚ_p^×,k)` of dimension 2 (3 at `p=2`) | §6.13(iii) finite for every `p`; its Check: `Ext¹_{G,1}(1,1)` is `0` for odd `p`, of dimension 3 at `p=2` | Consistent; none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.16 | yes, at this head (from `main`) | yes: finite codimension of `(π′)^{I₁}` in `I(σ)^{I₁}` for nonzero `π′`, every finite `F/ℚ_p` | over `F̄_p`; §1.1 descends by §0.6 |
| §1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.15; PadicLocalLanglandsForGL2Qp §2.7 | yes | yes: `T`, freeness; the `ℚ_p` classification | unchanged citations of the changed line |
| §1.4 | PadicLocalLanglandsForGL2Qp §6.13 | yes | yes: (iii) `Ext¹_{G,ζ}(π, π′)` finite-dimensional, every prime, absolutely irreducible `π, π′` over finite `k` | same hypotheses as §1.4 |
| §1.4 | PadicLocalLanglandsForGL2Qp §§2.7, 5.1, 5.2 | yes | yes: classification, blocks, list of blocks | unchanged citations of the changed line |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.17 | yes | yes: (i) principal series and (ii) Steinberg twists as Hecke quotients, with the finitely generated kernel | (ii) has the weight of dimension `q`, as §2.4's Check says |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.18 | yes | yes: non-supersingular irreducibles with central character over `F̄_p` are characters, Steinberg twists, principal series | supersingular defined as in the README |
| §2.4 | PadicLocalLanglandsForGL2Qp §§2.7, 2.9 | yes | yes: §2.7(iv) admissibility and finite presentation of the irreducibles of `GL₂(ℚ_p)`; §2.9(i) supersingulars of `GL₂(F)`, `F ≠ ℚ_p`, over `𝔽̄_p` are not finitely presented | unchanged citations of the changed line; §2.4 extends scalars to `k̄` before using §2.9(i) |
| §2.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.15, R07.5.17, R07.5.18 | yes | yes, as above | — |
| §5.7 | PadicLocalLanglandsForGL2Qp §4.12 | yes | yes: `σ(τ)=σ^cr(τ)` inflated from `Ind_B(θ₁⊗θ₂)` or `Θ(θ)`, geometric Artin maps, twist rule, order independence | `L` containing the values of characters of `k₂^×` is assumed in §5.7 |
| Dependencies of Layers 1, 2, 5; Scope; supplier contracts | the same sections | yes | yes: each line repeats what the sections state | the contract lines for R07.5.16–18, §4.12 and §6.13 agree with the suppliers' statements |

- Previous remarks: 1 checked (C01, four of five declarations closed, one remains).
- Source locators checked against the text: 6. BHHMS23 Proposition 2.4.3 and proof, p. 16 (line 722–735); §2.4, pp. 15–16, `Λ_W^μ` and (14) for any `μ` (line 680–713); last paragraph of the proof of Lemma 4.1.2, p. 27 (line 1262–1284, residual multiplicity-freeness); LLHL19 Corollary 2.3.5, p. 15 (line 549); DL21 Proposition 2.15, p. 14 (line 923); CDN23 Proposition 1.17 and Remarque 1.18, p. 16 (lines 692, 702; §1.1 is the one seeded target in a changed passage). The other fourteen seeded targets lie in unchanged passages.
- Cross-roadmap citations resolved: 5 sections at this head (R07.5.16, R07.5.17, R07.5.18, §4.12, §6.13), and the new consumer line: LocalGaloisDeformationRingsPartII §0.5 on `main` cites §§3.1, 3.2 and 5.7 of this roadmap for the reduction, as the line says. Both suppliers list this roadmap among their consumers for these sections.
- Change against `main`: this folder differs from `main` only in `README.md` (37 insertions, 22 deletions: §4.2, the two NoncommutativeAndEquivariantIwasawa gaps, the SpectralSequencesAndConvergencePartII subsection), unchanged since the previous review; no heading, layer, item or declaration removed. `Suggested.lean` is now identical to `main`'s.
- Pull request text: the live title and description read against this head. The sentences about this roadmap (the table row for NoncommutativeAndEquivariantIwasawa §§0.16, 0.17; the Notes-for-review bullet on §4.2; the list of other pull requests changing the folder) hold. "README files (24) and eight Lean files": 24 and 7 at `3c1951c`, since `main` now has this folder's `Suggested.lean` line; the branch has since gained a commit in another folder that makes the count eight again, so no correction is asked.
- Dependency check: `depcheck: 24 roadmaps, 110 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, PadicLocalLanglandsForGL2Qp and LocalGaloisDeformationRingsPartII (§0.5, compared now). The tame types and their finite models have one owner, PadicLocalLanglandsForGL2Qp §4.12, which §5.7 cites; the reduction of `R_s(ν)` has one owner, §5.7 here, which LocalGaloisDeformationRingsPartII §0.5 cites and does not restate; nothing else is shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages (the statement, the route and the definition of `R_s(ν)` in §5.7) compared with 3 sources (BHHMS23, LLHL19, DL21) at the locators above: the roadmap's own wording, nothing shared beyond the formulas; largest share BHHMS23; the arrangement was not compared, since the change adds a section to Layer 5 and no layer is added, removed or reordered.

Research link: Layer 4 is the Gelfand–Kirillov dimension theory of Breuil–Herzig–Hu–Morra–Schraen (BHHMS23), whose bound `dim ≤ f` (Layer 7) feeds their results on the mod `p` cohomology of Shimura curves for `GL₂(F)`, `F` unramified; Layers 0–2 carry the finiteness theory of Colmez–Dospinescu–Nizioł (CDN23) and Shotton (SHOTTON20). Rests on the README summary and BHHMS23 §5.

## Not verifiable

- BARTHEL-LIVNE94, Proposition 18, Theorem 30, Theorems 33–34 and Corollary 36 (the sources of R07.5.16–R07.5.18): the paper is not readable here; CDN23, proof of Proposition 1.17 (line 695), witnesses Proposition 18 as used in §1.1.
- Herzig 2009, Appendix, Theorem 3.4, and Diamond 2007, Propositions 1.1 and 1.3, which DL21 and BHHMS23 quote for the reduction formula and its multiplicity one: not among this roadmap's sources and not read; the formula was checked by computing four examples instead.

## Source issues

- none

## For the human reviewers

- none
