# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 82d99be)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 400 changed lines since `21a025e`. Every added or changed passage was checked (1.2, the source lines of 2.1 and 3.2, the gauge comparison of 2.2, 4.2, the new 4.3 and 4.4, the supplier contracts and references): the two findings of the previous review are repaired, the twisted-double identities of 4.2–4.4 were recomputed numerically on `S₃`, `D₄`, `C₂`, `C₃`, `C₂×C₂` and hold, and the locators into [EGNO], [CGR], [GM], [Majid] and [DLN] agree with the texts. Accepted with no finding; six small corrections and two format notes, none blocking. The human reviewers are left the questions on the conditional [DLN] statement, the overlap with an open revision of HopfBraidingAndDoubles, and [Kassel], which could not be read.

## C01 — The description does not say what the pull request changes against `main`

The description's second-last paragraph says "Only §1.2 changes; all other README sections, headings, code declarations, native specifications and metadata are preserved." That holds for the last revision only. Against `main` the pull request also adds sections 4.3 and 4.4, the block "Exact ordinary gauge comparison" in 2.2, the cocycle formula `b_a` and the [Kassel] (5.3)–(5.7) paragraph in 4.2, the supplier subsections for CohomologyOfGroups and BraidedFusionAndModularData, and the references [CGR] and [DLN]; a reader of the description cannot tell that two suppliers and two sections are new.

A sentence that would be right: "Revises the roadmap on `main` (README only, no layer or declaration removed): rewrites 1.2, adds 4.3 and 4.4 and the gauge comparison of 2.2, sharpens the source lines of 2.1, 3.2 and 4.2, and adds CohomologyOfGroups §6.1 and BraidedFusionAndModularData §§2.3, 3.1 as suppliers."

## C02 — The opening summary and the module docstring of `Suggested.lean` do not mention the end results of 4.3 and 4.4

The summary (lines 3–23) and the docstring name two headline equivalences. The change adds two more end results: the modular pair of the twisted double on its complete projective simples (4.3), and the finiteness of pairs `(G, [α])` with at most `R` simples (4.4). Neither is statable at the pins (both need `D^ω(G)` and its simple modules, which the docstring already says are missing), but the docstring does not name them, so a reader cannot tell whether they were forgotten. One sentence in each place would do.

## C03 — In 4.3 "the ordinary-character owner" names nobody

Line 453–455 says "Preserve the ordinary-character owner and derive these projective comparisons from the complete twisted modules or their finite central extension." An implementer cannot tell what is consumed. At the pin, Mathlib has row orthogonality (`FDRep.char_orthonormal`, `Mathlib/RepresentationTheory/Character.lean`); the column relation for a general finite group is not there (the docstring of `TauCeti/RepresentationTheory/Compact/Finite.lean` says it is not treated). Name the declaration that is consumed and say that the column relation with its phase `η(t,a)` is proved in this section.

## C04 — 4.3 uses the canonical spherical structure of `Vec_G^ω` but its needs line cites only PivotalSpherical §8.1

Line 475 uses "its canonical spherical structure" to get `τ±=|G|`. PivotalSpherical §8.1 defines the category and the equivalence under a coboundary; the canonical pivotal structure is its §8.2 and sphericity its §8.3. Add §§8.2–8.3 to the needs line of 4.3 and to the PivotalSpherical paragraph of the supplier contracts.

## C05 — "certificate hypotheses" in the dependency paragraph of Layer 4 refers to nothing

Line 576–577 says "The conditional [DLN] conclusion does not turn certificate hypotheses into a proved congruence theorem." No certificate is defined in the roadmap. What 4.3 says is that the congruence and Galois conclusion assumes [DLN] Theorem II as a hypothesis; say that, or drop the sentence.

## C06 — Untouched text: 2.2, 2.3 and the supplier contracts name NonsymmetricTannakaReconstruction, which is not on `main`

Already in the README on `main` and not altered by this change: the citations of NonsymmetricTannakaReconstruction §4.2 (lines 238–241, 307, 316, 672–677) resolve only at the head of an open pull request, which the description lists as a dependency. Nothing is asked here.

## N01 — Words that describe the editing rather than the mathematics

"The original general one-sided-rigidity target is retained" (1.2, line 166), "retain their original ownership" (line 197), "Keeping duplicates is finite" (4.4, line 524), and "native", "actual", "adapter" throughout the new text: a reader a year from now does not know what was retained from what. Would "native" be "in Tau Ceti" or "in `Suggested.lean`", and "adapter" a "comparison"?

## N02 — `groupCohomology.natCard_nsmul_eq_zero` takes the group and the coefficient ring in one universe

4.4 applies it with coefficient ring `ℤ`; the declaration has `{k G : Type u}`, so for a group in a higher universe the statement is applied after transport to `Fin n` (which 4.4 does anyway). A clause saying so would save an implementer the search.

## Previous findings

- R01 (previous, at `1bdeb1c`) — repaired. 1.2 now reads "Consume the existing declarations in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`" and names the three; it "does not reconstruct [EGNO] Propositions 3.3.6(3) and 3.3.13(1) here".
- R02 (previous) — repaired. "Its structure constants are the **nonnegative** Jordan–Hölder multiplicities in [EGNO] (4.7)", and "The resulting positive sums of structure constants do not make every individual constant positive."
- C01, C02, N01 (previous) — repaired: one needs paragraph, one route to bijectivity of `S` in both places, the block in English. C03 (previous) is C06 here.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 one-sided rigidity, transitivity from left duals | `Vec_(C₂)`; [EGNO] 4.5.4 proof | `g·g=1`, coefficient of `g` is 0 (nonnegative only); `1` in `X⊗X*` and `X*⊗X` by `coev, ev ≠ 0` | holds |
| 1.2 pinned character theory | `ringHom_eq_of_nonneg`, `exists_ringHom_apply_pos` | uniqueness uses `ht` only; existence uses `hb`, `ht`, `Nonempty ι` | as README says |
| 1.2 `ker S=0` | `h∈ker S`, regular module `≅V*` | `(hf)(v)=f(S(h)v)=0`, so `h·1=h=0` | holds |
| 2.2 gauge comparison | symbolic, `J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` | `Δᴶ₁(t)(f⊗f)(J₂⁻¹)=J₁⁻¹Δ(t)J₁J₁⁻¹Δ(t⁻¹)(t⊗t)=J₁⁻¹(t⊗t)`; `π(t)π(t⁻¹ut)=π(ut)`; `Rᴶ₂=(t⊗t)Rᴶ₁(t⁻¹⊗t⁻¹)` | holds |
| 4.2 `b_a` normalized, twisted cocycle identity | `S₃`, `D₄`, `C₂`, `C₃`, `C₂×C₂`; random `U(1)` coboundaries, inflated and standard cocycles | max error `1.4e-15`; normalization error `≤5e-17` | holds |
| 4.2/4.3 literal [GM] `θ` denominator | `S₃` ±1 coboundary; abelian groups | sides `−1` and `1`; 606 of 1296 quadruples fail on `S₃`, 0 on abelian | as README says |
| 4.3 `u(x,g)u(y,h)b_a(c,d)=b_x(g,h)u(x,gh)` | same five groups, random transversals | max error `1.5e-15`; `u(x,x)=1` | holds |
| 4.3 `χ(tat⁻¹)=η(t,a)χ(a)`; (5.12) without phase | symbolic; `S₃`, `b=δμ`, `μ(a)=1`, `μ(z)=−1` | `ρ(t)ρ(a)ρ(t)⁻¹b(t,t⁻¹)=b(t,a)b(ta,t⁻¹)ρ(tat⁻¹)`; sum `conj(μ(a))μ(z)·2=−2` | holds |
| 4.3 phase law of `F`, function space | five groups | `e(x,h)e(x',y')=b_x(h,y')/b_x(y,h)·e(x,y)e(x,h)`; `dim` = rank: 8, 9, 4, 16, 22 | holds |
| 4.3 `σ`, `τ`: stability, `S⁴=1`, `(ST)³=S²` | five groups, 12 cocycles | max error `1.6e-15` | holds |
| 4.3 `T^(se)=1`, `C₃` control | `α=ζ₃^(a⌊(h+g)/3⌋)` | `b_1(1,1)b_1(1,2)=ζ₃`, so `χ(1)³=ζ₃`; `ord τ=9`, `e=3`, `s=3` | holds |
| 4.3 [DLN] input | Theorem II(i)–(iv) | level `n=ord t`, `N∣n∣12N`, `ℚ(ζ_n)`, `G_σ=σ(s)s⁻¹`, `G_(σ_a)=t^a s t^b s t^a s⁻¹` | matches |
| 4.4 `μ_n` representative | `αⁿ=δd`, `γⁿ=d⁻¹` | `(α·δγ)ⁿ=δd·δ(d⁻¹)=1` | holds |
| 4.4 `r_α≥2k(G)−1`, `Q=⌊(R+1)/2⌋` | five groups; trivial group; `R=1,2` | ranks 8≥5, 9≥5, 4≥3, 16≥7, 22≥9; `R=1,2`: `Q=1`, bound 1 | holds |
| 4.4 `d_j≤k^(2^(j−1))` | `j=1,2,3`; `k=1`; `S₃` | `d₁≤k`, `d₂≤(k−1)k≤k²`, `d₃≤k·k·k²=k⁴`; `S₃`: `1/2+1/3+1/6=1`, `6≤3⁴` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteTensorAndExactModuleCategories §0.1 | on main | yes: projective generator, `Hom(P,-)` algebra model | |
| 2.2 | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes: R-matrix API, ribbon dictionary | |
| 4.2 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | on main | yes: recovery of `R`, finite double | `D(kG)` itself is in its worked examples |
| 4.3 | InductionRestriction §§7.2–7.4 | on main | yes: factor sets with `ρ(g)ρ(h)=α(g,h)ρ(gh)`, `k_α[G]`, `E_α=kˣ×G` | |
| 4.3 | PivotalSpherical §8.1 | on main | partly: category and coboundary equivalence | spherical structure is §§8.2–8.3: C04 |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main | yes: modular centre over `ℂ`, Gauss sums | |
| 4.3 | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes | |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains, inclusion a quasi-isomorphism | |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main | yes: the ordinary double compared at `α=1` | no bound is taken from it |

- Downstream use: finiteness of pairs `(G,[α])` with `r_α≤R` (4.4), 5 clauses: `D^ω(G)` → 4.2; complete simples and `r_α` → 4.3; `μ_n` representative → 4.4 with `groupCohomology.natCard_nsmul_eq_zero` and CohomologyOfGroups §6.1; order bound → 4.4 with Mathlib `sum_conjClasses_card_eq_card`; invariance under cochain change → 4.4 with PivotalSpherical §8.1.
- Source locators checked against the text: 24. [EGNO] Exercise 2.10.7(b), Propositions 2.10.8, 4.2.9, 4.2.10, Lemma 4.2.11 (printed pp. 67–68), Definition 4.2.3, (4.7), Lemma 4.5.1, Proposition 4.5.4 (egno lines 2520–2532, 3631–3721, 3895–3927); [CGR] (5.12), (5.15), (5.16), (5.23), (5.27) with the `S`, `T` action, Theorem 4, (6.2)–(6.3), (A.2), the `2k(G)−1` and root-of-unity remarks, printed pages 24, 26, 27, 28, 35 (cgr lines 1026–1196, 1217, 1555–1567); [GM] §2 printed p. 3 (gm lines 83–118); [Majid] Propositions 3.2, 3.3 (majid lines 208–247); [DLN] Theorem II (dln lines 123–137).
- Library declarations opened at the pin: `Module.Basis.ringHom_eq_of_nonneg`, `Module.Basis.exists_ringHom_apply_pos`, `Module.Basis.existsUnique_ringHom_nonneg` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`); `groupCohomology.natCard_nsmul_eq_zero` (`TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`); `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`); `FDRep.char_orthonormal` (`Mathlib/RepresentationTheory/Character.lean`). No class-number bound of Landau type at the pin.
- Cross-roadmap citations resolved: 9 rows above, all on main; TensorFibreFunctorsAndReconstruction §2.3 (untouched) exists and cites 4.2 here.
- Record: 5 layers at the merge base, none removed or retitled; no heading removed; `Suggested.lean` unchanged (6 declarations, elaborated types read, none lost a binder); nothing changed outside the folder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82).
- Pull request text: read against the head and the change; one remark (C01).

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound `d_j≤k^(2^(j−1))` and the simples and `S`, `T` of the untwisted double; 4.3–4.4 here own the twisted family, of which that is the case `α=1` (left to the human reviewers).

Source independence: changed passages only; 9 passages compared with 5 sources ([EGNO] proofs of 4.2.10 and 4.5.4; [CGR] §5.2, the text after (5.27), the Appendix, the two remarks used in 4.4; [GM] §2; [DLN] Theorem II), none shared; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Proposition XV.3.2 to Theorem XV.3.9 (pp. 373–376), equation (3.9), Exercises XV.6.1 and XV.6.4 (p. 381), equations (5.3)–(5.7) (p. 380): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128: only arXiv:1201.6644v7 was read, whose pages are numbered from 1.
- [GM] and [CGR] were read as extracted text, in which fractions are flattened; the denominators of `θ` in [GM] §2 and of (5.27) in [CGR] were inferred from the order of the factors, and (5.27) was confirmed by computation.
- The authors' corrections to [EGNO] cited in 4.1 (untouched text): not read.
- The description's statement that the hosted build passed: not opened; the local elaboration passes.

## Source issues

- **Misprint** in gm at §2, definition of `θ`, printed p. 3: the source says the third factor of `θ_g(x,y)` has the arguments `(x, g, y^g)`, as in `γ`; it should be `(x, g^x, y)`; affects a stated result.
- **Error** in cgr at (5.12), printed p. 24: the source says the column sum of projective characters at `a` and a conjugate `b` equals `|C_G(a)|`; it should carry the phase `η(t,a)` for `b=tat⁻¹`; affects a stated result.
- **Misprint** in cgr at (A.2), printed p. 35: the source says the image vector lies in the coset `x_j` of the input; it should lie in `x_k`, where `x·x_j=x_k·h`; affects a stated result.

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 477–483). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (lines 542–563). Whether this is mathematical background or a computational procedure is yours to judge.
