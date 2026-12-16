# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 840b998)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and the 19 changed lines apply its four small corrections and two format notes correctly. The Lean trace criterion now states both semisimplicity and cosemisimplicity (as semisimplicity of the convolution dual), which is true in every characteristic on the instances computed; the `*Needs:*` lines of §§1.1, 4.1 and 4.2 name sections and declarations that exist and state what is used. No small correction or format note remains; one point is left for a human.

## Previous findings

The previous review, of `0ea6730`, had no finding (R01 and R02 of the review before it were repaired there). Its small corrections and format notes:

- C01 — repaired: `isSemisimpleRing_of_trace_antipode_sq_ne_zero` concludes `IsSemisimpleRing H ∧ IsSemisimpleRing (WithConv (H →ₗ[k] k))`; the docstring and §4.2 say cosemisimplicity is semisimplicity of the convolution dual algebra.
- C02 — repaired: §4.1 "FiniteTensorAndExactModuleCategories §0.2 for tensoring projectives and §0.5 for Jordan–Hölder multiplicities; `TauCeti.doubleDualTrace`; Mathlib `LinearMap.trace`".
- C03 — repaired: §4.2 and the supplier contracts say "the left-integral identity of EGNO Proposition 7.18.12 and the dual coproduct formula of Proposition 7.18.14".
- C04 — repaired: the description no longer names a revision head; its new sentences (both conclusions of the trace criterion, the multiplicity supplier, the two locators) agree with this head.
- N01 — repaired: `TauCeti.leftIntegral`, `TauCeti.finrank_leftIntegral`, `TauCeti.antipode_bijective`, `TauCeti.doubleDualTrace` carry their namespace; the Modular file is given by path; §1.1 cites FiniteTensorAndExactModuleCategories §0.2 for the rigid adjunctions.
- N02 — repaired: §2.3 and §4.2 name the two Lean declarations; the repeated sentence of §4.2 is gone.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (both conclusions) and §4.2 | `H=k`; `k[C_2]` char 0 and char 2; `k^(C_2)` char 2; Sweedler `H₄` | `k`: trace 1, both semisimple. Char 0: trace 2, `k[C_2]` and dual `k×k` semisimple. Char 2 (both): trace 2=0, no conclusion; `k^(C_2)` semisimple, dual `k[C_2]` not. `H₄`: `S²=diag(1,1,−1,−1)`, trace 0 | true; no counterexample in char p since trace vanishes there | none |
| convolution dual as the carrier of cosemisimplicity | `k[C_2]`, any characteristic | `WithConv (H →ₗ[k] k)`: `(f*g)(h)=f(h₁)g(h₂)`; on `k[C_2]` gives pointwise product, `k×k`, semisimple although `k[C_2]` is not in char 2: the two conjuncts are independent | the intended object (the dual algebra `H*`) | none |
| `isSemisimpleRing_iff_counit_ne_zero`, now named in §2.3 | `k[C_2]` char 2 and 0 | char 2: `Λ=1+g`, `ε(Λ)=0`, not semisimple; char 0: `ε(Λ)=2`, semisimple | true; statement unchanged | none |
| §4.1 `*Needs:*` multiplicities | FiniteTensorAndExactModuleCategories §0.5 read | §0.5 supplies the simple-class basis with Jordan–Hölder multiplicities and the projective-cover basis of `K₀(proj C)`: the integers `[P_i:S_j]` of the Cartan matrix | supplied | none |

The rows for the untouched statements stand as in the previous review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FiniteTensorAndExactModuleCategories §0.2 | yes | yes | exactness of tensoring from rigid adjunctions; projective ⊗ any object is projective |
| 2.3 | HopfologicalAlgebra §§1.1–1.3 | yes | yes | §1.1 left integrals `hΛ = ε(h)Λ` (so Λ² = ε(Λ)Λ) and their one-dimensionality; §1.2 Frobenius property and bijective antipode; §1.3 modular character; citation unchanged, on main |
| 4.1 | FiniteTensorAndExactModuleCategories §0.2 | yes | yes | tensoring projectives |
| 4.1 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | simple-class basis with Jordan–Hölder multiplicities |
| 4.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | finite Drinfeld double; unchanged citation |

- Library declarations opened at the pin: `TauCeti.doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), `TauCeti.finrank_leftIntegral`, `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`, namespace `TauCeti`), `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`), Mathlib `convMul`, `convRing` (`Mathlib/RingTheory/Coalgebra/Convolution.lean`). No `IsSemisimpleRing` statement under `TauCeti/Algebra/HopfAlgebra`: neither theorem is already proved.
- Source locators: EGNO Propositions 7.18.12 and 7.18.14 and Corollary 7.18.10 were read at the text in the previous review; the changed passages now cite them as read there. No new locator.
- Elaboration: `Suggested.lean` elaborates; two `sorry` warnings and nothing else. Elaborated types compared with §2.3 and §4.2: every binder (`Field k`, `Ring H`, `HopfAlgebra k H`, `FiniteDimensional k H`) present; nothing lost.
- Padding: the changed theorem is the Larson–Radford criterion; no single library lemma or `simp` closes it.
- Cross-roadmap citations resolved: 5 rows above; all three suppliers on main.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's eight folders is changed.
- Automatic checks: all passed at this head.
- Overlap check: read FiniteTensorAndExactModuleCategories (§§0.2, 0.5 reread), TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical (as in the previous review; no overlap fact changed); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, and this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.

Source independence: changed passages only: 4 passages compared with 1 source (EGNO Corollary 7.18.10, Propositions 7.18.12 and 7.18.14), none shared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the previous comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

## Not verifiable

- Ownership against the open pull request DrinfeldAssociatorsAndQuantization was not checked beyond its name.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version, which is the one read.
- The Tau Ceti module holding `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` has no built object file on this machine; the names and namespaces were read in the source at the pin, not elaborated.

## Source issues

- **Gap** in EGNO at §7.20 (opening paragraph and Proposition 7.20.1, p. 178): the source assumes a unimodular multitensor category and refers to Definition 6.5.7, which defines unimodularity for finite tensor categories only; it should define the multitensor notion or restrict to tensor categories; affects a stated result.
- **Misprint** in EGNO at Remark 7.18.16, p. 176: the source refers to "Theorem 7.18.15"; it should be Proposition 7.18.15; affects nothing.

## For the human reviewers

- Credit: the README no longer carries the contributor's e-mail address and the names of the AI tools used; the pull request's description still does. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
