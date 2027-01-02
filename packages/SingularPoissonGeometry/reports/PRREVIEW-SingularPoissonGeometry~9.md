# Review of SingularPoissonGeometry (pull request #10052 at 62d2bec)
**Verdict:** needs changes

**Summary.** DifferentialGeometry §1.6 resolves the Whitney extension issue by supplying the compact scalar case used in Schwarz’s theorem. Changes are needed only because the pull request also edits two generated GRH files. There is one small correction to the description and no format notes. The earlier source access and attribution questions remain for human reviewers.

## R01 (P2) — The pull request changes two generated files outside the two roadmap folders.

The change adds Whitney extension to the GRH work list in addition to specifying the theorem in DifferentialGeometry. Against the merge base, `umbrellas/GRH.toml` line 1464 adds §1.6, and `umbrellas/GRH-targets.md` line 1299 adds the target, with four new references at lines 905, 1300, 1304 and 3702. Restore both files to their merge-base versions. The roadmap changes can stand on their own because the repository regenerates the lists on main (`.github/workflows/umbrellas.yml`, lines 3–9).

## C01 — The description omits the GRH changes.

The last mathematical paragraph names the new supplier but leaves out the regeneration of the GRH section and target lists for DifferentialGeometry §1.6. Removing those two changes as in R01 makes the description accurate without further edits.

## Previous findings

- R01 — repaired: README lines 565–569 and 653–654 cite DifferentialGeometry §1.6. Lines 1116–1117 assign it ownership, and lines 1220–1222 specify the general extension theorem.

## Verified sound

| Statement | Instances tried | Computed on construction | Computed on asserted side | Result | Change |
|---|---|---|---|---|---|
| §3.3(4) compact uniformity | A = [0,1], f(x) = x², m = 1, α = 0 | Remainder (y − x)², ratio ≤ δ for 0 < ‖y − x‖ < δ | Same bound on every compact K ⊆ A. Taking K = A recovers the full bound | Both directions | — |
| §3.3(4) jet condition | A = [0,1], F₀(x) = x, higher entries zero | At x = 0, y = 1/n, first-order remainder = 1/n, ratio = 1 | §1.6 with ε = 1/2 requires 1 ≤ 1/2 | Both exclude it | — |
| §3.3(4) singleton | A = {0}, coefficient of t² is 3 | Second derivative of 3t² is 6. All diagonal remainders vanish | F₂(0) = 2! · 3 = 6 | Agrees with (1) | — |
| §3.4 step 3 | Sign action, σ(x) = x², Δ = [−1,1] | B(t,y) = (t²,t²y). B(±1/2,1) = (1/4,1/4), B(0,y) = (0,0) | L = {(s,z) : 0 ≤ s ≤ 1, −s ≤ z ≤ s}, compact in ℝ². Both points belong | Scalar extension applies | — |
| Supplier contract §1.6 | U = (0,∞), A = (0,1], f(x) = 1/x | On [a,1], a > 0, order-zero difference ≤ ‖y − x‖/a² | For x = 1/n, y = 1/(n+1), difference = 1 despite distance 1/(n(n+1)) | Compact uniformity suffices | — |
| GRH lists | Merge base → head | 0 → 1 DifferentialGeometry.1.6 targets, 0 → 4 references | 0 → 1 entries for §1.6 under DifferentialGeometry in the TOML | Two files outside the folders | R01, C01 |

Rows for untouched statements stand as in the previous review, of `0097bca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | DifferentialGeometry §1.6 | yes | yes | README line 1007. Compact A is closed in all of ℝⁿ. |
| 3.4 | DifferentialGeometry §1.6 | yes | yes | Extend the scalar jet on compact L in ℝᵏ⁺¹. |
| 3.4 | SmoothBundlesConnections §B1.4 | yes | yes | Lines 495–500 give the proper-action slice. |
| 3.4 | NoncommutativeGeometry §N1.Tensor | yes | yes | Lines 65–104 cover real projective tensors, maps and Fréchet completeness. |
| 3.4 | SpectralManifolds §3.2 | yes | yes | Lines 571–578 include real F-spaces. |
| 3.4 | SpectralManifolds §3.6 | yes | yes | Lines 705–715 cover real nuclearity and closed subspaces. |
| 3.4 | LocallyConvexDuality §5.2 | yes | yes | Lines 1221–1234 identify the completed tensors with one nuclear factor. |

- Source locators checked against the text: 3 in Michor’s March 2005 draft, §3.4 pp. 13–14, §3.5 pp. 14–15 and §3.14 pp. 21–24.
- Library declarations opened at the pins: 6 in Mathlib (under `Mathlib/Analysis/Calculus/`, `ContDiff/Defs.lean:1066`, `ContDiff/FTaylorSeries.lean:136,802`, `ContDiff/FaaDiBruno.lean:1051`, `InverseFunctionTheorem/FDeriv.lean:116`, plus `Mathlib/LinearAlgebra/Basis/VectorSpace.lean:293`).
- Tau Ceti declarations opened: 6 in `TauCeti/RepresentationTheory/Compact/Invariants.lean:126`, `TauCeti/Geometry/Lie/Subgroup/Embedded.lean:308` and under `TauCeti/Geometry/Manifold/` in `ContMDiff/Borel.lean:151`, `ContMDiffMap/WeakWhitney/Basic.lean:108`, `ContMDiffMap/WeakWhitney/Complete.lean:119`, `GroupAction/Slice/Linear.lean:426`.
- Cross-roadmap citations: 7 uses resolved above. A Lean probe specialized DifferentialGeometry’s admitted theorem (`Suggested.lean` line 260) to compact A, U = univ and E = ℝ, yielding global smoothness.
- Dependency check: `depcheck: 156 roadmaps, 1108 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build and supplier-gap check passed. Direct elaboration gave only 10 `sorry` warnings. All 19 declarations passed `#check @name` with no lost hypotheses. Line 38 is prose. No Lean change in this folder, no fingerprint transitions, `core = true` present.
- Overlap check: read Orbifolds, HamiltonianSystems, GeometricQuantization, LieGroupoidsPoisson, IntegrableSystems, HamiltonianReduction and ConvexityToric. None owns Whitney extension. DifferentialGeometry §1.6 supplies it here and answers MotivicEtaleKTheory’s request on main (line 728). The parallel statement in #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md` §3.5, line 364, belongs with that supplier.
- Filed text: none found.

Source independence: changed passages only, 3 passages compared with 1 source (Michor), no copied wording or examples. Largest share unchanged at Śniatycki, 39 of 77 author-named locator groups. No layer was added, removed or reordered. The previous contents comparison stands, with Śniatycki’s text and subsection order unread.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), build Hamiltonian dynamics on stratified spaces using the reduced Poisson algebra of Arms, Cushman and Gotay (1991). [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), apply compact invariant theory to functions on orbit spaces.

Scope: mainstream mathematics — symplectic geometry. Publisher listings confirm [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991). [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) gives Springer MSRI 22, 1991. No author or repository owner matches tobiasdiez. §1.1 directly uses Mathlib topology and calculus.

## Filed text

Filed text: none found.

## Not verifiable

- Tougeron, pp. 68–78, resolved only to a paywalled Springer source. Michor §3.4 supplies the compact statement directly.

Automatic checks set aside as false positives: README lines 659–660 put both exponents inside one multiline code span. The local instances at `Suggested.lean` lines 150, 167 and 190 fix the action induced by ρ (lines 143–145). An arbitrary action would change the orbit relation.

## Source issues

- **Misprint** in Michor at §3.5, printed p. 14: the source says the two norms coincide on a 1-regular compact set; it should be that they are equivalent (for x² on [0,1] at order one the norms are 2 and 4); affects nothing.
- **Gap** in Michor at §3.14, printed p. 22: the source says the rescaling by negative powers applies down to the lower endpoint; it should be restricted to positive endpoints, handling the zero endpoint by the segment on the axis; affects the proof.
- **Gap** in Michor at §3.14, printed p. 24: the source says the piecewise prescription on the polar image defines a global smooth function; it should be extended off the image by smoothly blending the Whitney extension and the positive branch with a cutoff; affects the proof.

## For the human reviewers

- Can the dominant source, Śniatycki (README References), be checked for wording and subsection order in Chapters 2–4 and 6? Only chapter-level contents were accessible.
- Can the inaccessible primary locators be checked in print, particularly Sjamaar–Lerman for §§4.3–4.5 and Field and Pflaum for §3.4?
- Michor's author copy is marked as a March 2005 draft with no explicit reuse licence; no copied exposition was found. Does the attribution suffice for the proof outline in §3.4?
