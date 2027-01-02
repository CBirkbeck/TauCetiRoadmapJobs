# Review of DifferentialGeometry (pull request #10052 at d6281be)
**Verdict:** needs changes

**Summary.** The Whitney theorem retains both finite-dimensional hypotheses, and the compact scalar case elaborates. One change remains because #7211 still assigns Whitney and relative Borel extension to itself despite the merge order now stated here. There are no small corrections or format notes. The supplementary lecture notes remain a question for human reviewers.

## R01 (P2) — Both open heads still assign the same two extension theorems.

The two roadmaps would schedule the same proofs twice. In #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md`, §3.5, lines 362–364, requires the same compact-uniform jets on relatively closed sets and the same normal derivatives β! F_β as `TauCetiRoadmap/DifferentialGeometry/README.md`, §1.6, lines 1007–1038. Its contract at line 751 explicitly excludes Whitney extension from what it imports.

Keep §1.6 here. Complete the rebase described in #10052 by replacing #7211’s §3.5 proof obligation with a citation of DifferentialGeometry §1.6 and updating its §§3.2, 3.6, Dependencies and supplier contract. The flat-ideal theorem stays in §3.6.

## Previous findings

- R01 — partly repaired: The description puts #10052 first and specifies the citations for #7211. The latter’s §3.5 and contract at line 751 still claim the results.
- R02 — repaired: Both GRH files match the merge base. Only DifferentialGeometry and SingularPoissonGeometry differ from it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 dimensions | Zero jet, V or E = ℓ², other space ℝ | Remainder 0 ≤ ε‖h‖, jet true in both cases, theorem lacks one of two finite-dimensional instances in each | Both excluded | Explicit binders |
| `applyFirst` | B(u,v)=u₁v₂, a=(3,4), b=(2,5) | j=0 keeps B, j=1 gives B(a,b)=15 versus B(b,a)=8, j=2 gives B(a,a)=12 | First slots | Local binders |
| `IsWhitneyJet` | Same B at a singleton, then B+Bᵀ | Permutation compares 1 with 0, then 1 with 1. Diagonal errors 0 in both | Only symmetric choice passes | Local binders |
| Jet of a smooth map | f(x)=x³, m=2, k=1 | 3(x+h)²−3x²−6xh=3h², ratio 3‖h‖→0 uniformly. F₀=x with F₁=0 gives ratio 1 | Distinguishes failure | Reflow |
| Multi-index conversion | f(x,y)=x²y, h=(2,3) at 0 | D³f(h,h,h)/3!=72/6=12, mixed term 2·2²·3/(2!1!)=12 | Equal | Reflow |
| Whitney extension | U=(0,∞), A=(0,1], f(x)=(x,x²) | Closure in U=(0,1], ambient closure=[0,1]. At 1 prescribed and realized jets both start (1,1),(1,2),(0,2) | Relative closure | R01 |
| Empty and zero-dimensional sources | A=∅, then V=0 and F₀=4 | Zero map meets 0 constraints, constant 4 realizes (4,0,0,…) | Both extend | Explicit binders |
| Relative Borel extension | F₂(y)=y³ at y=2, f=y³t² | ∂ₜ²f=16=2!·8, ∂ᵧ∂ₜ²f=24=2!·12 | Equal in both plans | R01 |
| Compact scalar case | A=[−1,1], U=ℝ, f=x³ at −1 | K=A allowed, jets at −1 on both sides (−1,3,−6,6,0,…) | Specialization elaborates | None |

Rows for untouched statements stand as in the previous review of `62d2bec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | Mathlib `ContDiffOn` | yes | yes | `Mathlib/Analysis/Calculus/ContDiff/Defs.lean` 471, 548, all orders on U |
| 1.6 | Mathlib `iteratedFDeriv` | yes | yes | `Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean` 802, 813, 906, including order zero and open restriction |
| 1.6 | Mathlib `ContinuousMultilinearMap.curryLeft` | yes | yes | `Mathlib/Analysis/Normed/Module/Multilinear/Curry.lean` 114, 119, inserts first argument |
| 1.6 | Mathlib `SmoothPartitionOfUnity` | yes | yes | `Mathlib/Geometry/Manifold/PartitionOfUnity.lean` 128, 566, subordinate to a locally finite relatively compact cover |
| 1.6 | Tau Ceti `TauCeti.exists_contMDiff_iteratedDeriv_fst_eq` | yes | yes | `TauCeti/Geometry/Manifold/ContMDiff/Borel.lean` 139–157, one normal, aₘ=m!Fₘ and δ=1 |
| SingularPoissonGeometry 3.3(4) | DifferentialGeometry §1.6 | yes | yes | Lines 559–569 take U=ℝⁿ and K=A |
| SingularPoissonGeometry 3.4 | DifferentialGeometry §1.6 | yes | yes | Lines 649–654, 713 use the compact scalar case |

- None of the eight seeded passages changed. All 14 layers survive, with zero fingerprint transitions. The description covers the addition and orders both rebases.
- Three locators checked in Burgos, Theorems 3.1 and 3.3, pp. 71–73 (multiply normalized coefficients by α!), and Michor §3.4, pp. 13–14 (compact case and reference [46]).
- Five library inputs, zero outgoing roadmap citations and two consumer citations resolved. `TauCeti/Analysis/Calculus/Jet/Realization.lean` 333 gives finite orders at one point. `TauCeti/Geometry/Manifold/ContMDiffMap/WeakWhitney/Open.lean` 92 starts with an existing map.
- `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD block)`. The targeted build, text and supplier-gap checks passed.
- `lake env lean` passed with only 37 admission warnings. All 64 named declarations elaborated under `#check @name`. The nine binder alerts concern five definitions and four flow theorems whose finite-dimensional models imply completeness.
- None of 37 admissions closed by `rfl`, `infer_instance` or `simp`. The compact specialization used `h.isClosed.preimage continuous_subtypeVal` and `contDiffOn_univ.mp`.
- Filed text: none found.

Overlap check: read DeRhamCohomologyAndDuality (relative comparison), ContactGeometry (contact structures), SmoothBundlesConnections (connections) and RiemannianGeometry (curvature), including #6810, #6771 and #9035 where applicable. DifferentialGeometry supplies forms and flows. Only #7211 also claims the two extensions. The description orders #334 after this head. #6810 and #7229 merge cleanly.

Source independence: changed passages only. Compared five passages on jets, remainders, extension, coordinates and attribution with two sources, Burgos and Michor. No distinctive wording or reused material. Lee heads 59 of 64 named citation groups overall. No layers were added, removed or reordered, so the earlier contents comparison stands. Malgrange and Tougeron were unavailable.

Research link: Burgos (1994) uses relative Borel extension in the logarithmic Dolbeault complex (§3, Theorem 3.3). Michor (2005), §§3.4 and 3.14, uses compact Whitney extension for Schwarz's invariant function theorem, the use named in SingularPoissonGeometry §3.4.

Scope: mainstream mathematics — Burgos, Compositio Mathematica 92 (1994), Theorems 3.1 and 3.3, verified in Numdam's journal scan, gives Whitney extension and relative Borel for a complex hyperplane. The real variants follow by localization and tangential Taylor expansion. No author matches tobiasdiez. Differential calculus starts at Mathlib's iterated derivatives.

## Not verifiable

- Malgrange, Chapter I. The sources service found only a JSTOR record without accessible text.
- Tougeron, pp. 68–78. Springer access was paywalled. Michor §3.4 confirms the page reference and compact statement, without the cube construction.

Automatic checks set aside as false positives: The standalone folder check counted the three SingularPoissonGeometry files as unrelated edits. That roadmap is part of this pull request and has its own review.

## Source issues

- **Error** in Michor at §3.3(2), p. 13: the source says polynomial images of complex affine varieties are always algebraic sets; it should be constructible sets in general, since projecting xy=1 onto x misses precisely zero; affects nothing.
- **Misprint** in Michor at §3.5, p. 14: the source says the two jet norms agree on 1-regular sets; it should be equivalent norms, since the first jet of x² on [0,1] has norms 2 and 4; affects nothing.

## For the human reviewers

- The link at README lines 3300–3303 points to Michor's author-hosted lecture notes dated 21 March 2005. Is that draft acceptable as the supplementary reference for the compact statement in §3.4?
