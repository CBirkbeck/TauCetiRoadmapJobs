# Review of FubiniStudyMeasure (pull request #10205 at 16a20c1)
**Verdict:** needs changes

**Summary.** Changes are needed: the acceptance test omits the Gaussian descriptions and both moment identities, and two quotient-map definitions contain admitted well-definedness proofs. There are two P2 findings, one small correction and one format note. The source sample has readable support for all nine sections, with six supplementary references still unverified. No additional scope or licence decision is requested.

## R01 (P2) — The Gaussian descriptions and the first and second moments are missing from the acceptance test.

A completed implementation could pass every theorem in `TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean` without delivering the Gaussian comparisons of §1.3 or either moment identity of §3.2. These are explicitly promised in the Summary, lines 3 and 8, and stated in `TauCetiRoadmap/FubiniStudyMeasure/README.md`, lines 83–87 and 191–194. The Lean file ends at the fidelity law, line 107; its module docstring gives no unavailable carrier for these omissions.

All four signatures elaborate against the pins. The ray map needs only `mk n (TauCeti.sphereDirection ⟨EuclideanSpace.single 0 1, by simp⟩ v)`. The matrix integral needs the existing `TauCeti.Topology.ComplexProjectiveSpace.HermitianProjector` import and a matrix norm scope, not a new carrier. For example, in the file's projective-space namespace these two signatures elaborate:

```lean
open scoped Matrix.Norms.Frobenius

theorem reviewFirstMoment (n : ℕ) :
    (∫ p, (hermitianProjector n p : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ)
      ∂fubiniStudyMeasure n) = ((n + 1 : ℝ)⁻¹) •
        (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) := sorry

theorem reviewSecondMoment (n : ℕ) (φ ψ : EuclideanSpace ℂ (Fin (n + 1))) :
    (∫ p, fidelity n φ p * fidelity n ψ p ∂fubiniStudyMeasure n) =
      (‖φ‖ ^ 2 * ‖ψ‖ ^ 2 + ‖inner ℂ φ ψ‖ ^ 2) /
        ((n + 1 : ℝ) * (n + 2)) := sorry
```

Add the two Gaussian pushforward statements and these two moment statements, with the small real definition of the ray map they need. Keep the arbitrary vectors in the second moment and all natural dimensions, including zero.

## R02 (P2) — The squared-moduli and fidelity definitions admit the proofs that make them descend to projective space.

The carriers used by the acceptance theorems still depend on admitted proofs inside definitions. In `TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean`, lines 59–61 and 94–97, the last argument to `ComplexProjectiveSpace.lift` is `sorry`. The pinned declaration in `TauCeti/Topology/ComplexProjectiveSpace/Basic.lean`, line 138, requires invariance under every unit complex scalar. The coordinate formulas are specified; the missing arguments are their well-definedness proofs, rather than unspecified function values.

Replace those two arguments by proofs of unit-scalar invariance using the norm and inner-product scalar laws. This keeps the chosen definitions and the admitted headline theorems while removing admissions from the definitions themselves.

## C01 — Four admitted declarations ask for routine consequences rather than headline results.

In `TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean`, `measurable_mk` at line 33 closes with `exact (continuous_mk n).measurable`; `momentMap_mk` at line 64 and `fidelity_mk` at line 100 each close with `rfl`. The probability assertion at line 40 closes with one `exact inferInstanceAs` for the probability instance of the sphere measure's pushforward; that instance is in `Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`, line 127. All four probes elaborated.

Keep these facts in the README as API facts or sanity checks, rather than admitted acceptance targets. This leaves room for the missing headline statements without asking for their routine wrappers as separate milestones.

## N01 — The suggested declarations use library namespaces instead of the roadmap namespace.

`TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean`, lines 23, 74 and 83, opens `TauCeti` namespaces. Use `TauCetiRoadmap.FubiniStudyMeasure` for the proposed declarations and adjust their README names consistently.

## Verified sound

Here `N = n + 1`, `Cᵢ(b)` is the closed replacement cell, and `Φ` is the squared-moduli map. Values are for the stated hypotheses unless a row explicitly tests an excluded input.

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| Conventions: conjugate-linear first argument | φ = i e₀, x = e₀ | inner = −i; fidelity = 1 | conjugate(i) = −i; norm square = 1 | agrees | none |
| Conventions: permutation direction | n = 2, σ = (012), v = (1,2,3) | Pσv = (2,3,1) | v ∘ σ = (2,3,1) | agrees | none |
| 0.1 Borel σ-algebra and measurability of the basic maps | n = 0, any function to a measurable space | every preimage is ∅ or the point | Borel sets are ∅ and the point | both directions agree | none |
| 0.1 quotient measurability criterion | n = 1, coordinate hyperplane | preimage is the circle x₀ = 0 | hyperplane is the closed point [e₁] | agrees with quotient topology | C01 for Lean wrapper |
| 0.1 jointly measurable unitary action | n = 1, coordinate swap | swap • [e₀] = [e₁] | mk(swap e₀) = [e₁] | agrees; continuity supplies measurability | none |
| 0.1 ray map, zero convention | v = 0, v = 2e₁ | ray(0) = [e₀]; ray(2e₁) = [e₁] | base point; ray(e₁) | agrees | none |
| 0.1 scalar invariance and off-zero equivariance | c = i, v = 2e₁; swap | ray(2i e₁) = [e₁]; ray(2e₀) = [e₀] | ray(v); swap • ray(v) | agrees | none |
| 0.1 excluded equivariance at zero | swap, n = 1, v = 0 | ray(swap 0) = [e₀] | swap • ray(0) = [e₁] | exclusion is necessary | none |
| 1.1 Definition and unitary invariance | n = 0 | pushforward gives point mass 1 | δ[e₀](univ) = 1 | agrees | C01 for probability wrapper |
| 1.1 unitary/projective-unitary/diagonal invariance | n = 1, swap and diag(1,i) | coordinate mean remains 1/2 | invariant-law mean 1/2 | agrees | none |
| 1.1 wrong invariant measure: point mass | n = 1, δ[e₀], swap, set {[e₀]} | pushed mass = 0 | original mass = 1 | wrong model excluded | none |
| 1.1 wrong real-sphere construction | p = [(1,1)/√2], diag(1,i) | image coordinate ratio = i | real-locus coordinate ratios are real | supports differ | none |
| 1.2 Uniqueness and the Haar description | n = 0, ν = cδ, c = 0,2,∞ | ν(univ) = 0,2,∞ | (ν(univ)μ)(univ) = 0,2,∞ | agrees; ∞δ is s-finite | none |
| 1.2 Haar orbit, every base point | n = 1, p = [e₀] or [e₁] | respective Haar column mean square = 1/2 | μ coordinate mean = 1/2 | agrees | none |
| 1.3 The Gaussian description | n = 0 | both Gaussian ray laws give mass 1 to [e₀] | μ = δ[e₀] | agrees | R01 |
| 1.3 proper versus real-standard Gaussian | n = 1 | squared-radius means 2 and 4; normalized coordinate means both 1/2 | projective mean 1/2 | radius scale disappears | R01 |
| 1.3 origin and covariance | identity covariance in ℂ² | origin mass 0; U I U* = I | required null mass 0; covariance I | agrees | R01 |
| 2.1 The squared-moduli map: lift | n = 1, x = (1,1)/√2, scalar i | Φ[ix] = (1/2,1/2) | Φ[x] = (1/2,1/2) | formula invariant | R02 |
| 2.1 simplex image and surjectivity | b = (1/2,1/3,1/6), xᵢ = √bᵢ | Φ[x] = b; squared norm = 1 | coordinate sum of b = 1 | agrees | none |
| 2.1 continuity and boundary fibre | n = 1, b = (1,0) | fibre = {[e₀]} | diagonal orbit of [e₀] = {[e₀]} | agrees at boundary | none |
| 2.1 nontrivial fibre | (1,1)/√2 and (1,i)/√2 | both images (1/2,1/2); distinct rays | diagonal unitary relates them | agrees | none |
| 2.1 nonzero-vector formula | v = (2,2i) | Φ[ v ] = (1/2,1/2) | (4/8,4/8) | agrees | none |
| 2.1 excluded zero-vector formula | n = 1, v = 0 | Φ(ray 0) = (1,0) | totalized ratios (0/0,0/0) = (0,0) | nonzero hypothesis necessary | none |
| 2.1 wrong unsquared map | x = (1,1)/√2 | coordinate sum √2 | simplex requires 1 | wrong model excluded | none |
| 2.1 diagonal invariance and permutation equivariance | b = (1/2,1/3,1/6), σ = (012) | diagonal leaves b; permutation gives (1/3,1/6,1/2) | b; b ∘ σ | agrees | none |
| 2.2 The law of the squared moduli | n = 0 and n = 1 | δ₁; coordinate CDF at 1/4 is 1/4 | Dirichlet(1); Beta(1,1) CDF 1/4 | agrees | none |
| 2.2 Gaussian-to-Gamma normalization | standard complex coordinate | norm square mean 1, second moment 2 | Gamma(1,1) moments 1 and 2 | agrees | none |
| 2.2 free-chart density | n = 0,1,2 | chart volumes 1,1,1/2 | densities 1,1,2 give total mass 1 each | agrees | none |
| 2.2 Beta marginal and Haar entry | n = 2, threshold 1/2 | integral from 1/2 to 1 of 2(1−t) = 1/4 | Beta(1,2) upper tail = 1/4 | agrees | none |
| 2.2 coordinate first moments | N = 1,2,3 | 1,1/2,1/3 | 1/N = 1,1/2,1/3 | agrees | none |
| 2.2 coordinate square moments | N = 1,2,3 | 1,1/3,1/6 | 2/[N(N+1)] = 1,1/3,1/6 | agrees | none |
| 2.2 mixed moments | N = 2,3; i ≠ j | 1/6,1/12 | 1/[N(N+1)] = 1/6,1/12 | agrees; no distinct indices for N=1 | none |
| 2.2 sum-of-moments checks | N = 1,2,3 | first-moment sums 1,1,1; quadratic sums 1,1,1 | sum coordinates and its square both 1 | agrees | none |
| 2.2 anisotropic Gaussian negative control | covariance diag(1,2) | ∫₀¹ t/(2−t) dt = 2 log 2−1 ≈ .386294 | invariant mean = .5 | wrong model excluded | none |
| 2.2 real-sphere negative control | uniform circle, threshold t = 1/4 | P(x₀² ≤ 1/4) = 1/3 | uniform CDF = 1/4 | arcsine differs | none |
| 2.3 Cells and squared moduli: closedness and orientation | n = 1, b₀ = 2/3 | C₀ = [0,2/3]; C₁ = [2/3,1] | masses 2/3 and 1/3 | agrees | none |
| 2.3 zero-dimensional and vertex cells | n = 0; n = 2, b = e₀ | mass 1; cell masses (1,0,0) | b₀ = 1; coordinates (1,0,0) | agrees | none |
| 2.3 determinant and chart-volume route | n = 2, b = (1/2,1/3,1/6) | determinants (1/2,1/3,1/6); chart areas (1/4,1/6,1/12) | density 2 gives masses (1/2,1/3,1/6) | agrees | none |
| 2.3 degenerate determinant | n = 2, b = (1,0,0), i = 1 | replacement determinant 0; chart area 0 | claimed mass b₁ = 0 | agrees | none |
| 2.3 cover and null intersections | n = 1, b₀ = 2/3 | union [0,1]; intersection {2/3}, mass 0 | full simplex; overlap mass 0 | agrees | none |
| 2.3 cover criterion | b = (1/2,1/3,1/6), t = (1/4,1/2,1/4) | ratios (1/2,3/2,3/2); t = b/2 + e₁/3 + e₂/6 | t lies in C₀ | agrees | none |
| 2.3 barycentre and pullback theorem | n = 2, bᵢ = 1/3 | each chart area 1/6; each pullback mass 1/3 | bᵢ = 1/3 | agrees | none |
| 2.3 fourth-power negative control | n = 1, squared moduli (2/3,1/3) | original masses (2/3,1/3); new masses (4/5,1/5) | corresponding cut-point coordinates | agrees; no physical uniqueness claim | none |
| 3.1 fidelity definition | x = i e₀; ψ = e₀ or e₁ | fidelity 1 or 0 | squared inner product 1 or 0 | agrees | R02 |
| 3.1 The fidelity law | n = 1,2; unit ψ | CDF at 1/2 is 1/2,3/4 | Beta(1,n) CDF is 1/2,3/4 | agrees | none |
| 3.1 unit-vector restriction | ψ = 0 or 2e₀, n = 1 | zero law; uniform on [0,4] | Beta(1,1) is uniform on [0,1] | norm-one hypothesis necessary | none |
| 3.1 cap formula and endpoints | n = 2; ε = 0,1/2,1 | masses 0,1/4,1 | ε² = 0,1/4,1 | agrees | none |
| 3.1 qubit hemisphere convention | n = 1, t₀ = 0,1/2,1 | first Hopf coordinate −1,0,1 | 2t₀−1 = −1,0,1 | north cap convention agrees | none |
| 3.1 dimension zero | n = 0, unit ψ | fidelity identically 1; singleton mass 1 | stated special case 1; Beta claim excluded | agrees | none |
| 3.2 First and second moments: first moment | N = 1,2,3 | diagonal entries 1,1/2,1/3; off-diagonal 0 | I/N; trace 1 | agrees | R01 |
| 3.2 second moment, equal vectors | N = 1,2,3; φ = ψ = e₀ | 1,1/3,1/6 | 2/[N(N+1)] = 1,1/3,1/6 | agrees | R01 |
| 3.2 second moment, orthogonal vectors | N = 2,3; φ = e₀, ψ = e₁ | 1/6,1/12 | 1/[N(N+1)] = 1/6,1/12 | agrees | R01 |
| 3.2 arbitrary norms and zero vector | N = 2; φ = 2e₀; ψ = 3e₁,3e₀,0 | 6,12,0 | 36/6,72/6,0 | agrees | R01 |
| 3.2 dimension-zero moment | φ = 2, ψ = 3 in ℂ | 4·9 = 36 | (36+36)/(1·2) = 36 | agrees | R01 |
| 3.2 phase cancellation | net exponents 1,−1,2,−2 | multipliers i,−i,−1,−1 | invariant integral equals multiplier times itself, hence 0 | agrees | none |
| C01: evaluation and probability wrappers | unit x = e₀; n = 0 | Φ = (1); fidelity = 1; total mass 1 | defining values (1),1,1 | four one-tactic probes succeed | C01 |

- Source sample: all 9 named sections checked; 15 of 20 in-text literature citation groups read across 8 works, plus the pinned APIs for §0.1; unavailable alternatives are listed below.
- Source locators: Kuperberg2006 §§1–2, pp. 1–3; Knapp2002 Theorem 8.36, p. 538; Życzkowski–Sommers2001 §§I, II.A, II.C and Appendix A, Eqs. (2.8)–(2.9), (A1)–(A5); Życzkowski1999 Appendix A, Lemma 2, pp. 11–12; Aerts2005 §§3–4, Theorem 1 and Lemma 1, pp. 6–9; Bäcker–Haque–Khaymovich2019 §III.B, Eq. (25), p. 4; Scott2006 §II, Lemma 1, Eq. (2), Eqs. (6)–(8), pp. 2–3; Renes2004 §II, Eq. (13), p. 3. Preprint pages and versions are those named by the README.
- Pinned foundational declarations opened: `TauCeti/Topology/ComplexProjectiveSpace/Basic.lean:138` (`lift`), `Basic.lean:158` (`continuous_mk`), `Homogeneous.lean:116` (`basePoint`), `HermitianProjector.lean:68` (`hermitianProjector`), `Sphere2.lean:47` (Hopf coordinates); `Mathlib/MeasureTheory/Constructions/Polish/Basic.lean:610`, `Mathlib/MeasureTheory/Constructions/BorelSpace/Basic.lean:614`, `Mathlib/LinearAlgebra/Matrix/Permutation.lean:72`.
- Pinned probability/volume inputs opened: `TauCeti/MeasureTheory/Group/Action.lean:182`; `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85`, `:134`, `:184`, `:297`; `Gaussian/ProperComplex/Product.lean:45`, `Modulus.lean:168`, `Affine.lean:48`, `PDF.lean:186`; `Dirichlet/Moments.lean:143`, `Density.lean:885`; `TauCeti/RepresentationTheory/Compact/Haar.lean:54`; `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean:199`, `:297`.
- Supplier audit: 10 section-specific Needs citations resolved against main, as tabulated below; closest-roadmap scopes and object searches found no competing owner of the proposed projective probability library.
- Lean: the original module elaborated with only `sorry` warnings; all 16 declarations were independently printed with `#check @name`, with no lost required binder; 10 theorem probes yielded 4 one-tactic consequences; all 4 missing headline signatures elaborated. The existing HermitianProjector module was built first; no Lean process remains running.
- Automatic checks: targeted build passed; dependency and section checks passed again; no supplier gap was reported; the two admissions inside definitions are R02. No failed check was set aside. The new-folder diff has no outside changes, no changed pre-existing fingerprint, and the core key is present; PR title and description match that diff.
- Filed text: none found.

The dependency output was `depcheck: 168 roadmaps, 1151 edges, 0 problem(s)`. The section output was `sections: 0 finding(s) against 95d44bdaa37f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StandardDistributions §12.1 | yes, main | yes | Uniform sphere law and real-isometry invariance. |
| 1.2 | RepresentationTheory/CompactGroups §0.1 | yes, main | yes | Haar probability and right invariance, README line 96. |
| 1.3 | StandardDistributions §11.3 | yes, main | yes | Proper complex Gaussian, covariance, affine images and positive-definite density. |
| 1.3 | StandardDistributions §12.1 | yes, main | yes | Standard Gaussian direction has the uniform sphere law. |
| 2.2 | StandardDistributions §1.6 | yes, main | yes | Gamma law, positive shape and rate; shape/rate here both 1. |
| 2.2 | StandardDistributions §1.7 | yes, main | yes | Beta law; n ≥ 1 gives the second positive parameter. |
| 2.2 | StandardDistributions §5.6 | yes, main | yes | Full-vector Dirichlet normalization, marginals, free-chart density and moments. |
| 2.2 | StandardDistributions §11.3 | yes, main | yes | Independent standard coordinates and exponential norm squares. |
| 3.1 | StandardDistributions §1.7 | yes, main | yes | Beta(1,n) law and integrals for positive n. |
| 3.2 | StandardDistributions §5.6 | yes, main | yes | First, square and mixed coordinate moments. |

Headline inventory: invariant probability and s-finite uniqueness; sphere/Haar/Gaussian comparisons; uniform full-vector squared-moduli law; cell pullback measure; fidelity law; first and second moments. The Gaussian comparisons and both moments are the omissions in R01. The cap formula is a consequence of the fidelity law.

Downstream use: unique projective probability with Haar and Gaussian descriptions, 5 clauses: projective carrier/action → pinned Basic/Homogeneous; Borel structure and ray → §0.1; probability/invariance → §1.1; s-finite proportionality and Haar law → §1.2 and pinned Action; both Gaussian laws → §1.3 and StandardDistributions §§11.3, 12.1. Gaussian Lean statements: R01.

Downstream use: squared moduli equal cell volumes, 5 clauses: unit-vector/projective map → §2.1; full-vector uniform law → §2.2; closed replacement cells including boundary → §2.3; determinant and null-frontier input → pinned Haar/convex APIs cited there; pullback equality for every unit ψ and index i → §2.3 and its Lean theorem. No clause is left to a later supplier.

Downstream use: random-pure-state fidelity and moments, 5 clauses: arbitrary-vector fidelity function → the lift formula and §3.2; norm-one restriction and n ≥ 1 for Beta → §3.1; cap integral → §3.1 and StandardDistributions §1.7; native rank-one projector → pinned HermitianProjector; all-dimensional matrix mean and arbitrary-vector second moment → §3.2 and StandardDistributions §5.6. The Lean probes needed only a matrix norm scope, with no additional mathematical hypothesis; moments: R01.

Overlap check: read StandardDistributions on main and open revisions #6810, #7877 and #9330; MeanWidthAndCauchyFormulas #7719; ConjugatePriorsAndPosteriorUpdates and CircularDataInference on main. Shared sphere/Gaussian/Dirichlet/Beta objects belong to StandardDistributions and the pinned library; the other three consume those laws. The results-and-headings list was empty. Also checked ComplexKahlerGeometry §§7.1–7.2 (projective comparison and Fubini–Study form), QuantumFoundations §2.1 (measurement outcome laws), and the symplectic/random-matrix ownership boundaries. FubiniStudyMeasure owns the projective probability and its elementary pushforward laws; it does not duplicate these other constructions.

Source independence: 20 passages compared with 8 readable literature texts, including five further passages from the overview, conventions, Gaussian route, cell route and fidelity docstring; no non-forced copied wording or transferred table found. Kuperberg2006 and Życzkowski–Sommers2001 jointly have the largest share, 4 of 20 in-text citation groups each. Both contents arrangements were compared: neither is followed. §§0.1 → 1.1 → 1.2–1.3 → 2.2 → 2.3/3.1/3.2 give the mathematical order; Kuperberg's later cubature sections and Życzkowski–Sommers's mixed-state sections have no corresponding roadmap layers. The six unread supplementary works could not be compared.

Provenance: `zblore/born-volume-lean` at `f010a36`, notably `BornVolumeLean/Volume/BornWeight.lean`, uses the `BornVolume` namespace, Mathlib's `Projectivization`, free coordinates and images of open simplices. Its names and signatures are not reproduced by Suggested.lean. The cited `zblore/csd-lean4` commit `9d3ab329` adds `CsdLean4/LF4/MomentDirichletN.lean` with the joint free-coordinate law, as the README says. Both repositories belong to the PR author; their copyright names Zayn Blore. No headline relies solely on those repositories: the mathematical statements have the independently cited literature and the pinned s-finite invariant-measure theorem.

Research link: random projective probability and its moments are the inputs to induced random density matrices in Życzkowski–Sommers (2001), §§I–II and Appendix A, and to complex projective designs in Scott (2006), §II. Kuperberg (2006), §2, uses the same pushforward for cubature. These links come from the texts, independently of the roadmap's proposed consumers.

Scope: mainstream mathematics — geometric probability. Verified venues: Knapp2002 (Birkhäuser); Życzkowski1999 (PRA 60); Życzkowski–Sommers2001 (JPhysA 34); Kuperberg2006 (SIAMJNA 44); Scott2006 (JPhysA 39); Renes2004 (JMP 45); Bäcker–Haque–Khaymovich2019 (PRE 100); Aerts2005 (IJTP acceptance). Verification used arXiv journal records and Knapp's author/publisher page; Aerts's volume metadata was unavailable.

The field test concerns geometric probability, not a physical interpretation of measurement. The published-mathematics test is supported by the sources above; Aerts's arXiv record confirms acceptance in the named journal, while the accessible version supplies the cell computation. The personal-mathematics test passes despite the matching repository owner because the targets are independently sourced classical mathematics. The importance-and-fit test is witnessed by induced measures and projective designs, with the lowest rung only a Borel structure on an already formalized compact projective quotient. No maintainers' exception was needed. Venue evidence: [Kuperberg](https://arxiv.org/abs/math/0405366), [Życzkowski–Sommers](https://arxiv.org/abs/quant-ph/0012101), [Życzkowski](https://arxiv.org/abs/quant-ph/9902050), [Scott](https://arxiv.org/abs/quant-ph/0604049), [Renes et al.](https://arxiv.org/abs/quant-ph/0310075), [Bäcker et al.](https://arxiv.org/abs/1905.03099), [Aerts](https://arxiv.org/abs/quant-ph/0212151), [Knapp](https://www.math.stonybrook.edu/~aknapp/books/beyond2.html).

## Not verifiable

- Sommerville1929, VI.4 p. 74 and VIII.4 p. 124: the sources service resolved a JSTOR book review rather than the book; no legal text was obtained. The cell computation was checked through Aerts and the stated determinant route.
- Möbius1827, §§23 and 25: the sources service found no legal text; the historical attribution was not certified.
- Knapp2017, Theorem 6.18: the attempted author-hosted PDF returned HTTP 404; Knapp2002 and the pinned Action theorem were checked instead.
- Bengtsson–Życzkowski2017, §§4.7 and 7.6: the sources service encountered bibliographic rate limiting and an unclassified Cambridge landing page; background text and wording were not checked.
- Kuś–Mostowski–Haake1988: the sources service could not certify access through the IOP landing page; the formula was checked in Bäcker–Haque–Khaymovich2019, Eq. (25).
- Duistermaat–Heckman1982: publisher text was paywalled and recorded as uncertified; it is cited only for the excluded symplectic interpretation.
- Aerts2005: journal acceptance is confirmed by its arXiv record; the publisher page was inaccessible, so volume 44 and pages 999–1009 were not independently certified from the publisher.
- The external Lean developments were read for provenance and signature comparison, not rebuilt; the advertised absence of every extension from those repositories was not exhaustively proved.

## Source issues

- **Misprint** in Aerts2005 at §3.1, p. 7: the source says the segment toward the omitted vertex k stays inside cell k; it should be the segment toward a different vertex r; affects nothing.
- **Error** in Aerts2005 at Lemma 1, p. 8: the source says the proportionality holds for arbitrary Borel measure spaces; it should specify Euclidean simplex volume and sphere surface measure; affects nothing.
- **Error** in Aerts2005 at the proof of Lemma 1, p. 9: the source says every open set is a disjoint countable union of open rectangles; it should extend equality from a generating rectangle family by measure uniqueness; affects the proof.
- **Misprint** in Kuperberg2006 at §2, p. 3: the source says the unnormalized squared-plane map has domain all of ℝ²ⁿ and target the simplex; it should restrict its domain to the unit sphere; affects nothing.
- **Misprint** in Życzkowski1999 at Appendix A, proof of Lemma 2, p. 11: the source says the N=2 squared components are (ξ,1−ξ) after defining φ=arcsin√ξ; it should give (1−ξ,ξ); affects nothing.
- **Error** in Życzkowski–Sommers2001 at Appendix A, after Eq. (A5), p. 12: the source says normalized GOE/GUE eigenvector components squared have a chi-squared law; it should give Beta(β/2,(N−1)β/2) for N≥2, with a scaled chi-squared limit; affects nothing.

## For the human reviewers

- none.
