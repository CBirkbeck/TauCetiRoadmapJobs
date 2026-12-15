# Review of IsotropicConvexBodies (pull request #5737 at 46f7f47)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The change replaces the roadmap's own polar and Kolmogorov distance, and its citations of BanachSpaceTheory §§7.2–7.3 and ConvexAnalysisAndDuality §2.2, by the Tau Ceti declarations that now exist at the pin; each replacement was opened at the pin and states what the roadmap uses, and the two restated Lean theorems say the same as before. There is no finding; one small correction (the description still lists the two dropped supplier citations) and one format note carried over, neither blocking. The two points for the human reviewers stand, with one added on the new paragraph about related Lean work.

## C01 — The description still names BanachSpaceTheory and ConvexAnalysisAndDuality §2.2 as suppliers

The description says "BanachSpaceTheory (John's theorem, concentration on the sphere), ConvexAnalysisAndDuality (§2.2, the one-sided polar, §§3.2–3.3, §4.3)". At this head the README cites neither BanachSpaceTheory nor ConvexAnalysisAndDuality §2.2: John's theorem (2.4), concentration on the sphere (8.3), the one-sided polar (7.3) and the Kolmogorov distance (Conventions, 8.4, 8.5) are taken from Tau Ceti, and the supplier contracts no longer have a BanachSpaceTheory subsection. A reader of the description would expect a dependency that is gone.

Text that would be right: "The roadmap consumes OptimalTransport (Brenier, Caffarelli regularity), MarkovDiffusionOperators (Layer 11, Brascamp–Lieb), ConvexAnalysisAndDuality (§§3.2–3.3, §4.3) and MeanWidthAndCauchyFormulas (Rogers–Shephard); John's theorem, concentration on the sphere, the one-sided polar and the Kolmogorov distance are Tau Ceti's." The description could also say that `Suggested.lean` no longer defines a polar or a Kolmogorov distance of its own, and that the scope section now has a paragraph on related Lean work.

## N01 — Several targets still have no locator finer than a chapter or a whole paper

As in the previous reviews: Borell's lemma and the reverse Hölder inequality (1.3), the bounds of 1.4, 2.1–2.2, Hensley's theorem (3.1) and 8.2 carry only the layer's source line, and [AKM], [Bor75], [Fra], [Hen], [MP] and [PW] are cited without a theorem number or page.

## Previous findings

The previous report had no finding (R); its one other remark is accounted for here.

- N01 — not repaired: the targets named there still carry only a chapter or a whole paper (N01 of this report; a format note, not blocking).

## Verified sound

Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3 and `exists_bourgainMilman`, polar now `TauCeti.convexPolar (innerₗ E) K` | definition at the pin; `K = [−1, 2] ⊂ ℝ`; cube `[−1,1]²` | pin: `y ∈ convexPolar B C ↔ ∀ x ∈ C, B x y ≤ 1`, the removed `polar` verbatim; `K° = [−1, 1/2]`, product `4.5 ≥ c`; `4 · 2 = 8 = 4²/2!` | same set as before; statement unchanged | none |
| Conventions, 8.4, 8.5: `ProbabilityTheory.kolmogorovDist` | definition at the pin; `δ₀` against `δ₁`; a non-probability input | pin: `⨆ t, |cdf μ t − cdf ν t|`, with `cdf μ t = μ.real (Iic t)` for probability measures; both definitions give `1`; `cdf` is junk off probability measures | agrees with the removed definition on the marginals: `∫⁻ f = 1` and the map is measurable, so each marginal is a probability measure | none |
| 2.4, John's theorem through `IsMaxVolumeEllipsoid` | general argument with `F = (E, gauge of K ∩ −K)`; `K ∩ −K = [−1,1]²` | `‖T x‖_F ≤ ‖x‖` gives `T(B_E) ⊆ K ∩ −K`; `‖x‖ ≤ √n ‖T x‖_F` gives `K ∩ −K ⊆ √n T(B_E)`; square: `T = id`, `‖x‖_∞ ≤ ‖x‖₂ ≤ √2 ‖x‖_∞` | both inclusions follow as the README says; `finrank E = finrank F` holds | none |
| 8.3, concentration on the sphere from Tau Ceti | statement at the pin; `L = 0` | pin: `σ.real {t ≤ |f − ∫ f dσ|} ≤ 2 exp(−d t²/(16π²L²))`, `f` `L`-Lipschitz on the unit sphere, `t ≥ 0`; `L = 0`: `0 ≤ 2` | about the mean, as the route of 8.3 uses it; the constant `16π²` is absorbed in the universal `c`; the contract line quotes it correctly | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `f920a59`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | MeanWidthAndCauchyFormulas §2.2 | yes, on main | yes: `vol(K − K) ≤ C(2n, n) vol(K)` for compact convex `K` | unchanged citation in a changed section |

Sections 2.4 and 8.3 now cite no other roadmap.

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.convexPolar`, `TauCeti.mem_convexPolar` (`TauCeti/Analysis/Convex/Polar/Basic.lean`); `ProbabilityTheory.kolmogorovDist` (`TauCeti/Probability/Cdf/KolmogorovDist.lean`); `TauCeti.exists_isMaxVolumeEllipsoid`, `ContinuousLinearEquiv.IsMaxVolumeEllipsoid`, `…norm_le_sqrt_finrank_mul_norm_apply` (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`); `LipschitzWith.measureReal_uniformSphereMeasure_setOf_le_abs_sub_integral_le` (`TauCeti/Probability/Distributions/Uniform/Sphere/Concentration.lean`). All six exist with the names and files the README gives.
- Cross-roadmap citations resolved: 1 in the changed sections (table above); no mention of BanachSpaceTheory or of ConvexAnalysisAndDuality §2.2 remains in the README.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 theorems); the elaborated types of `exists_bourgainMilman`, `exists_clt_rpow` and `exists_clt` were read and agree with 7.3, 8.4 and 8.5. No `set_option`, no sorry'd data; the two removed definitions were the file's only duplicates of the library.
- Automatic checks: all pass at this head; the bare `import Mathlib` is not raised. Nothing outside the folder changes.
- Source locators: the diff adds none; the seeded sample does not fall in the changed passages (2.4, 7.3, 8.3, the Conventions line, the scope and contract lines), and the README flags no locator as unverified.
- Related Lean work paragraph: the linked directory was opened at the commit given; `Isotropic.lean` (isotropic position proved, the slicing conjecture a `Prop` with no proof) and `SteinKernel.lean` (an `H⁻¹` seminorm, `Var ‖X‖² = 8n` for centred exponentials, the thin-shell bound conditional on two interface hypotheses) agree with the paragraph.
- Overlap check: read MarkovDiffusionOperators, LogConcaveFunctionalInequalities, GaussianIsoperimetryAndClusters; nothing shared.

Source independence: changed passages only; 3 passages (the John sentence of 2.4, the polar sentence of 7.3, the related-work paragraph) compared with the 4 Tau Ceti files and 2 files of the linked repository, none shared; largest share CK, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again. The table of contents of BGVV could not be read.

Research link: the sharp thin-shell inequality is Chen–Klartag (arXiv 2026, [CK]); the slicing theorem follows by Eldan–Klartag (2011) and was first proved by Klartag–Lehec (2024) after Guan; the central limit theorem for convex bodies is Klartag (2007); README summary and [CK] §1, [KL25] §1.

## Not verifiable

- The related-work paragraph's remaining claims (the moments of log-concave measures, a universal lower bound on `L_K`, the convexity of Ball's bodies, the Apache-2.0 licence): two of the directory's fourteen files were read, and these claims are in neither; the directory listing has files of matching names.
- [Roc, Theorem 24.5], [BGVV], [AKM] and the other paywalled sources listed in the earlier reviews: unchanged.

## Source issues

- none

## For the human reviewers

- **Scope.** The first headline theorem and Layer 6 rest on [CK] (arXiv:2607.23307, 2026), an unrefereed preprint whose AI-use statement says a language model produced the initial proof, verified and rewritten by its authors. The subject itself is mainstream.
- **Not tested.** [BGVV], which the summary names for the background of Layers 1–3, could not be read; wording and arrangement were compared with the open sources only.
- **Licence.** The scope section now links google-deepmind/formal-papers, `PaperLib/Geometry/IsotropicConvex`, as related Lean work. Its `IsIsotropic`, `isotropicConstant` and `hMinusOneNormSq` share names with `Suggested.lean`; the statements differ (sets and general measures there, densities on `ℝⁿ` here). The files read carry no licence header.
