# Review of ToricMirrorTheorem (pull request #10666 at 4d00be4)
**Verdict:** needs changes

**Summary.** Changes are needed: trivial stabilizers do not remove the extension variables from the extended I-series, and §1.1 replans Cox and Picard identifications already owned by a supplier. There are three small corrections and two format notes, none blocking. The dependency checks and Lean elaboration pass; no separate scope or licence decision remains for human reviewers.

## R01 (P2) — Trivial stabilizers do not make the extended series equal to the unextended series.

The recovery assertion in §4.2, line 240 of `TauCetiRoadmap/ToricMirrorTheorem/README.md`, needs a specialization of the extension parameters. Take X = ℙ¹, rays ρ₁ = 1 and ρ₂ = −1, and S consisting of 2ρ₁. The permitted degree d = 0, k = 1 has λ = (−2, 0, 1) and b(λ) = 0. Set the divisor parameters to zero and write H² = 0. The coefficient of Q⁰x in the displayed series is z·H(H−z)/z = −Hz, whereas the series of §1.2 has coefficient zero in x. All stabilizers of X are trivial. This uses exactly the degree splitting and product in CCIT Definition 28, equation (19), printed page 18.

Replace “recovery of §1.2 with trivial stabilizers” by recovery with trivial stabilizers **after setting all extension variables to zero**, or equivalently with S empty. Keep the theorem for arbitrary S.

## R02 (P2) — The Cox quotient and Picard cokernel are already targets of the cited supplier.

An implementer would build the same identifications twice. In §1.1, lines 33–40, `TauCetiRoadmap/ToricMirrorTheorem/README.md` asks to identify the fan realization with the Cox quotient and prove the character-to-divisor presentation of Pic(X). `TauCetiRoadmap/ToricLogarithmicAndTropicalGeometryDictionary/README.md`, §2.1, lines 325–332 on main, already identifies the quotient with every smooth toric variety and identifies its grading group A = ℤ^Σ(1)/im(N′∨) with the Picard group. For a complete fan N′ = N, giving precisely the presentation requested here.

Import these two identifications from that section, which §1.1 already cites. Retain the additional curve-degree duality, tangent-weight calculations and comparisons that this roadmap needs, and name the imported identifications in its supplier contract.

## C01 — The Lean declarations test finite-product arithmetic rather than the mirror theorems.

The four theorems in `TauCetiRoadmap/ToricMirrorTheorem/Suggested.lean`, lines 24–47, are auxiliary product identities; the degree −2 and −3/2 declarations reproduce the README's small-value checks. In particular, `rayCoefficient_neg_two` closes with `simp [rayCoefficient, rayFactor, Finset.prod_range_succ]`. The integer comparison merely reindexes the same finite tails. None tests cone membership or a mirror comparison.

Keep these identities as README targets or Checks and omit this auxiliary API from the acceptance-test file. No replacement stand-in is needed: the headline carriers are not available at the pins, as described in N02.

## C02 — The early layers need locators attached to their mathematical targets.

The bibliography alone does not identify where the different assertions in §§1.1–3.2 are supported. For the passages checked, attach Givental §3, printed pages 21–24, to the toric cohomology and fixed-point integration calculations; formula (*) on pages 3–4 to the ordinary I-series; and CCIT Theorem 41, page 21, Propositions 45–47, pages 27–28, and Lemma 49, pages 31–32, to the cone criterion and its verification. The mirror normalization uses Givental Theorems 0.1 and 0.2, pages 4 and 9. These locators refer to the arXiv versions identified below; the source slips listed below should not be carried into the targets.

## C03 — The big-series citation should point to Wang's corrected published formula.

At §5.2, line 288, “Wang’s equation (1.1)” points to a preprint display that omits the Novikov monomial and places a degree-dependent exponential outside the degree sum. The published Definition 3.5, equation (3.3), has the intended sum of q^β times the degree-dependent exponential and product. Cite that formula explicitly, retaining the stated multiplication by z for this roadmap's convention. [Wang, published Definition 3.5](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/mirror-theorem-for-gromovwitten-theory-without-convexity/AA509B3DF91E0C82EB226DCAD890C7B6).

## N01 — The README uses TeX delimiters and commands throughout.

For example, lines 20–25 and 60–68 of `TauCetiRoadmap/ToricMirrorTheorem/README.md` use dollar delimiters and TeX commands. Render the same mathematics in Unicode or code spans/blocks, as the repository requires.

## N02 — The module docstring does not identify the headlines that cannot yet be stated.

In `TauCetiRoadmap/ToricMirrorTheorem/Suggested.lean`, lines 7–11, name the cone theorem (§3.2), normalized mirror comparison (§3.3), extended stack theorem (§4.3) and quasimap theorem (§5.2), and explain that the pins lack their Gromov–Witten cone, I/J-series, orbifold-descendant and quasimap carriers. The existing fan and scheme carriers do not supply these structures.

## Questions for the author

- Which exact source locators support §1.1's wall-curve generation, nef/global-generation equivalence, toric Euler sequence and Chow-to-cohomology cycle-class isomorphism? I located the cohomology and integration descriptions in the cited texts, but not statements covering all four assertions with the roadmap's algebraic hypotheses.

## Verified sound

The source versions read were [Givental, alg-geom/9701016v2](https://arxiv.org/abs/alg-geom/9701016v2), [CCIT, 1310.4163v5](https://arxiv.org/abs/1310.4163v5), and [Wang, 1910.14440v2](https://arxiv.org/abs/1910.14440v2). Page numbers below are printed page numbers. The table records computations and their limits; agreement in an example is not a proof of the general target.

| Statement | Instances tried | Roadmap value | Comparison value | Result / change |
|---|---|---|---|---|
| §1.1 divisor presentation | ℙ¹, rays 1, −1 | m ↦ (m,−m); cokernel ℤ | Dictionary §2.1 gives the same cokernel ℤ | Import supplier; R02 |
| §1.1 curve and Chern conventions | ℙ¹, line degree d | Divisor degrees (d,d); c₁ = 2H | Tangent bundle O(2); integral H = 1 | Signs agree |
| §1.1 rank-zero boundary | Point, fan {0} | Pic = 0; no ray divisors | Point cohomology ℚ; integration 1 ↦ 1 | Empty products have value 1 |
| §1.2 ordinary series | ℙ¹, degree one, H² = 0 | z/(H+z)² = z⁻¹−2Hz⁻² | Expansion of Givental (*) gives z⁻¹−2Hz⁻² | Agreement |
| §1.2 boundary recurrence | u = 3, z = 2; a = −2, −1, 0, 1 | Left sides 3, 3, 5, 35 | Right sides 3, 3, 5, 35 | No inversion of u at a = −1 |
| §1.2 vanishing and degeneration | u = 0, a = −1; zero ring | Step identity 0 = 0; empty product equals 1 = 0 in zero ring | Cross-multiplication gives 0 on both sides | No 0/0 introduced |
| §2.1 fixed-point integration | ℙ¹, weights w, −w; H restrictions 0, −w | 0/w + (−w)/(−w) = 1 | Integral H = 1; integral 1 = 1/w−1/w = 0 | Givental §3, pp. 22–24 |
| §2.2 covering weights | Degree-two cover; target tangent weight 2 | Source tangent 1; cotangent −1; deck factor 1/2 | Local map s ↦ s² gives 2·1 = 2 and automorphism order 2 | Weight and cotangent signs agree |
| §2.2 degree-zero graphs | Three markings, constant map to ℙ¹ | Two fixed vertices; unit integral 1/w−1/w = 0 | Integral of 1 on ℙ¹ is 0 | Stable vertex contribution agrees |
| §3.1 residue sign | ℙ¹, degree one; other divisor weight 2 | Positive-z coefficient 1/(z+2), residue 1 at −2 | Cone coefficient 1/(2−z), residue −1 at 2 | CCIT Theorem 41 convention agrees |
| §3.1 point reconstruction | M₀,₃; M₀,₄; M₀,₅ | Integrals 1, integral ψ₁ = 1, integral ψ₁ψ₂ = 2 | Factorial ratios 0! = 1, 1! = 1, 2!/(1!1!) = 2 | Point J starts z+t+t²/(2z) |
| §3.2 toric cone headline | Point and ℙ¹ at degree zero | I(−z) = −z exp(−t/z) | Point cone gives −z+t−t²/(2z)+… | Required sign agrees |
| §3.2 without nefness | Negative section of ℱ₃, degrees (−3,1,0,1) | Numerator D(D−z)(D−2z); leading degree contribution 2Dz | c₁·d = −1 allows a positive z term | Cone statement does not assert small normalization |
| §3.2 nef Euler modification | Degree-one quintic class | Extra factors ∏ₗ₌₁⁵(5H+lz) | H = 0 gives 5!z⁵ = 120z⁵ | Givental (*) numerator agrees |
| §3.3 normalized mirror headline | Quintic, degree one | F = 1+120q+…; divisor correction 770q+… | 5·120·(H₅−H₁) = 770 | Scalar log F begins 120q |
| §3.3 identity specialization | No equations, ℙ¹ | F = 1; τ = t | No degree-one z⁰ term in z/(H+z)² | Identity mirror map |
| §3.4 examples | ℱ₂ negative section | D(D−z); first divisor contribution −Dq | Denominator leading z² gives z·(−Dz)/z² = −D | Negative factor retained |
| §3.4 quintic invariant | Degree one; H³ integrates to 5 | I coefficient 120z+770H+575H²/z+… | 5·575 = 2875 | Flat-coordinate degree-one invariant agrees |
| §4.1 sectors and stabilizers | Bμ₂ | Two sectors; inverse pairing 1/2 on inverse pairs | Three-point monodromy-compatible integral 1/2, incompatible integral 0 | Torsion sectors remain distinct |
| §4.1 age | ℙ(1,2), rays 1, −2 | Degree 1/2 gives λ = (1,1/2), box element −1, age 1/2 | Local μ₂ action has eigenvalue −1 and age 1/2 | Nonprimitive ray retained |
| §4.2 finite tails | u = 3, z = 2; b = −2, −3/2, −1, −1/2 | Numerator/denominator pairs (3,1), (2,1), (3,1), (1,1) | Cancelled congruence tails give identical pairs | Integral and fractional negative conventions agree |
| §4.2 positive tails | u = 3, z = 2; b = 0, 1/2, 1, 2 | Pairs (1,1), (1,4), (1,5), (1,35) | Positive congruence tails give identical pairs | Zero-degree product is 1 |
| §4.2 extension factorial | Extra index u = 0, k = 2 | Denominator 2z²; reciprocal 1/(2z²) | k!zᵏ = 2z² | Extra factorial agrees |
| §4.2 extension permutation | Two extra indices; degrees 1, 2 | Product 1/(2z³) | Swapped indices give 1/(2z³) | Permutation invariance |
| §4.2 recovery assertion | ℙ¹, S = {2ρ₁}, d = 0, k = 1 | Coefficient Q⁰x = −Hz | Unextended coefficient Q⁰x = 0 | False without x = 0; R01 |
| §4.3 extended stack headline | Bμ₂, one extra generator g | z+x·1_g+x²·1₀/(2z)+… | Gerbe J has the same coefficients by monodromy and factorial weights | CCIT §7.3, equation (38) |
| §4.3 fractional edge sector | ℙ(1,2), degree 1/2 | Factors (u₁+z)⁻¹(u₂+z/2)⁻¹, sector −1 | CCIT (19) with λ = (1,1/2) gives same factors and sector | Denominator and box convention agree |
| §5.1 zero modes | Degree zero, no equations, target ℙ¹ | Fixed class 1; localized Gysin is identity | Z₀ is the full stable locus; class 1 | Zero-degree coordinates must not impose divisors |
| §5.1 negative equation | Pullback line O(−2) on ℙ¹ | h⁰ = 0; h¹ = 1 | Riemann–Roch: h⁰−h¹ = −1 | Moving obstruction factor is necessary |
| §5.1 nonnegative equation | Pullback line O(0) on ℙ¹ | h⁰ = 1; h¹ = 0 | Constant section space has dimension 1 | Fixed zero mode belongs in localized class |
| §5.2 big-series headline | Point, degree zero, constant input t | zI = z exp(t/z); nonnegative input t | J = z+t+t²/(2z)+… | Wang normalization agrees after multiplying by z |
| §5.2 polynomial shift | Input u(c) = c², degree β(c) = 1, restriction c = 0 | Shifted u(c+β(c)z) = z² | Unshifted u(c) = 0 | Degree shift cannot be omitted |
| `rayFactor` | R = ℤ; u = 3, z = 2 | a = −2: (3,1); a = 2: (1,35) | README products: (3,1), (1,35) | Definition matches §1.2 |
| `rayFactor_step` | R = 𝔽₂; u = z = 1; a = 1 | Left side 0 | Right side 0 | No characteristic-zero hypothesis needed |
| `rayCoefficient` | R = ℚ; u = 3, z = 2, a = 1 | Numerator 1 times inverse unit 1/5 = 1/5 | P(3,1) = 1/5 | IsUnit binder retained |
| `rayCoefficient_neg_two` | u = 3, z = 2 | 3 | 3(3−2) = 3 | One `simp` closes; C01 |
| `stackRayFactor` | R = ℚ; u = 3, z = 2, b = −1/2 | (1,1) | No remaining congruence factors: (1,1) | Natural floor does not introduce a spurious factor |
| `stackRayFactor_int` | Integers −2, 0, 2 | (3,1), (1,1), (1,35) | `rayFactor`: (3,1), (1,1), (1,35) | Finite-product reindexing; C01 |
| `stackRayFactor_neg_three_halves` | R = ℚ; u = 3, z = 2 | (2,1) | (3−(1/2)·2,1) = (2,1) | README small-value check; C01 |
| CCIT source polarization | Constant series 1 | Printed positive and negative summands both contain 1 | A direct-sum polarization requires intersection 0 | Source misprint, below |
| CCIT source Lemma 49 | q = s = 0 | Printed I_s = 1 | Dilaton-shifted cone point must specialize to −z | Missing source factor, below |
| CCIT source equation (39) | All s_k = 0 | G(x+z,z)−G(x,z) = 0 | Printed exponential definition gives s(x) = 1 | Source notation misprint, below |
| Wang source equation (1.1) | ℙ¹, t = 0, β = 1, H = 0 | Degree-one term z⁻² without q | Published (3.3) gives qz⁻² | Version pointer needs correction; C03 |
| Wang source Corollary 3.3 | β = 0, ℙ¹, no equations | Printed product includes H² = 0 | Identity localized class is 1 | Source inequality error, below |
| Givental source §3 | Weighted quotient ℙ(1,1,3) | Singular chart 1/3(1,1), canonical index 3 | Gorenstein would require index 1 | Source generality error; smooth roadmap unaffected |

- Sources: all 13 seeded sections examined against three legal source texts; Givental (*), Theorems 0.1–0.2 and §3; CCIT §3, Lemma 25, (19), Theorems 31/41, Corollary 32, Propositions 45–47, Lemma 49; Wang §§2–6 and Theorem 1.1; §1.1's unresolved locators are listed below.
- Libraries: opened `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean:566` (`Finset.prod_range_succ`), `Mathlib/Algebra/Group/Units/Defs.lean:498` (`IsUnit.unit`), and `TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean:99`, `TauCeti/Geometry/Toric/Algebraic/Fan/Scheme.lean:130` and `TauCeti/Geometry/Toric/Algebraic/Fan/DenseTorus.lean:61` (fan, realization, dense-torus map); no headline cone/quasimap carriers were found at the pins.
- Suppliers: 14 direct section/supplier groups resolved below, including AlgebraicGromovWittenTheory #1998 at 834165d and QuantumLefschetz #10664 at 075ea0d; no unresolved supply, cycle or upward edge found.
- Automatic checks: targeted build and supplier-gap check passed; the two reported failures concern TeX form and are retained as N01; no failed check was set aside.
- Lean: original module elaborated with only four `sorry` warnings; all seven `#check @…` signatures were elaborated and compared, with no dropped binder; four one-tactic probes attempted, one closed, three retained goals.
- Change: new folder, 390 added lines, no removed units, no fingerprint classifications required, no changes outside the folder; title, description and dependency block agree with this head; `core = true` is appropriate.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AnalyticToricGeometry Layer 0 | Yes, completed roadmap | Yes | Lattice fans, monoid charts and glued scheme; pinned realization also opened. |
| 1.1 | ToricLogarithmicAndTropicalGeometryDictionary §2.1 | Yes, main | Yes | Cox presentation and Picard cokernel already supplied; R02. |
| 1.1 | AlgebraicGromovWittenTheory §§1.1–1.4 | Yes, #1998 | Yes | Numerical curve classes and completed Novikov coefficients. |
| 1.2 | QuantumLefschetz §1.1 | Yes, #10664 | Yes | Completed loop coefficients and polarizations. |
| 2.1 | QuantumLefschetz §4.3 | Yes, #10664 | Yes | Equivariant virtual localization with its embedding/resolution hypotheses. |
| 2.2 | AlgebraicGromovWittenTheory §§3.2–3.5, 4.1–4.5 | Yes, #1998 | Yes | Stable-map presentations, universal maps, gluing and obstruction theory; equivariant lift is a target here. |
| 2.2 | QuantumLefschetz §§1.3, 2.1 | Yes, #10664 | Yes | Cone and index-bundle twisting setup. |
| 3.1 | QuantumLefschetz §2.2 | Yes, #10664 | Yes | Genus-zero quantum Riemann–Roch for the twisted point calculation. |
| 3.3 | QuantumLefschetz §§3.1–3.3 | Yes, #10664 | Yes | Factorization and convex complete-intersection restriction, including pushed curve variables. |
| 4.1 | ToricLogarithmicAndTropicalGeometryDictionary §§1.1, 1.3 | Yes, main | Yes | Quotient stack and Gale/stacky-fan constructions; box and fixed-gerbe computations remain here. |
| 4.1 | QuantumLefschetz §§4.1–4.3 | Yes, #10664 | Yes | Proper orbifold foundation and localization; the nonproper extension is explicitly built in §4.1. |
| 4.3 | QuantumLefschetz §5.1 | Yes, #10664 | Yes | Orbifold quantum Riemann–Roch applied to proper fixed gerbes. |
| 5.1 | VirtualFundamentalClass §§2.4–2.5, 9.5 | Yes, main | Yes | Refined Gysin operations and virtual composition; quasimap spaces and obstruction theory are targets here. |
| 5.2 | QuantumLefschetz §5.3 | Yes, #10664 | Yes | Common semipositive comparison; the nonconvex theorem is proved here, not imported from that comparison. |

The dependency check returned:

```text
depcheck: 165 roadmaps, 1141 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AlgebraicGromovWittenTheory (#1998 at 834165d); QuantumLefschetz (#10664 at 075ea0d)
sections: 0 finding(s) against a7c14f91cb0e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline inventory: §3.2's toric cone theorem, including nef Euler modifications; §3.3's semipositive I/F = J comparison; §4.3's extended equivariant stack theorem and proper nonequivariant specialization; §5.2's nonconvex big quasimap mirror theorem. None is presently expressible using a few simple definitions on the pinned carriers. The open suppliers' signatures do not supply the missing moduli, descendants or cones either. Their absence is therefore not a missing-statable-headline finding; N02 records the required explanation.

Downstream use: toric and extended-stack cone membership, 8 clauses: fan/quotient → §1.1 and Dictionary §2.1; stack and semiprojectivity → §4.1; sectors → §4.1; effective extended degrees and products → §4.2; completed loops and proper orbifold cone → QuantumLefschetz §§1.1, 4.1–4.2; nonproper residue extension → §4.1; criterion and verification → §§3.1–3.2, 4.3; proper nonequivariant limit → §§3.2, 4.3. The extra recovery assertion fails only as identified in R01.

Downstream use: semipositive complete-intersection mirror map, 6 clauses: ambient nef hypotheses → Conventions and §3.3; nef Euler modification → §3.2; restriction and pushed curve degrees → QuantumLefschetz §§3.1–3.3; zF+G expansion → §3.3; invertible ambient change τ = G/F → §3.3; comparison with J → §3.3. The quintic coefficients above test both scalar and divisor normalization.

Downstream use: nonconvex toric complete-intersection big I theorem, 6 clauses: GIT and smooth complete-intersection hypotheses → §5.1; quasimap graph spaces and obstruction theory → §5.1; localized fixed class → §5.1 and VirtualFundamentalClass §§2.4–2.5, 9.5; degree-shifted polynomial input and moving factors → §5.2; graph recursions → §5.2; cone membership and extraction of descendant input → §5.2, with loop/orbifold machinery from QuantumLefschetz. C03 corrects the formula's version pointer.

Overlap check: read QuantumLefschetz (#10664), KatzKlemmVafa (#10669), ReducedGromovWitten (#10665), AlgebraicGromovWittenTheory (#1998), VirtualFundamentalClassPartII (main and #6810), PositiveSelfSimilarMarkovProcesses (main), and ToricLogarithmicAndTropicalGeometryDictionary (main), covering both vocabulary lists; the results/headings list had no entries. Cox/Picard identifications belong to the Dictionary (R02); ordinary stable maps and curve coefficients to AlgebraicGromovWittenTheory; general cones, twists and localization to QuantumLefschetz; general stack intersection machinery to VirtualFundamentalClassPartII. No shared target was found with KatzKlemmVafa, ReducedGromovWitten or PositiveSelfSimilarMarkovProcesses. Also read AnalyticToricGeometry's completed fan layer and SymplecticGeometry/ConvexityToric's cohomology presentation: the algebraic cycle-class comparison here is additional. No second copy, dropped cited identifier or conflicting open edit was found.

Source independence: 18 passages compared with three sources: the 13 sampled sections plus the Summary, Conventions, equivariant-lift paragraph, point-cone uniqueness paragraph and finite-product docstring; no copied substantive prose or reused tables found. Counting grouped locator occurrences, CCIT and Wang tie at 6 of 14 each. Their contents were read: CCIT's §§2–7 do not map one-to-one to these layers, and Wang's §§2–6 are combined within Layer 5. The needs §1.1 → §1.2 → §3.2 → §3.3, §2.1 → §2.2 → §3.1 → §3.2 and §4.1 → §4.2 → §4.3 explain the mathematical order.

Research link: CCIT (2015), Introduction, connects the toric stack mirror theorem to quantum D-modules, integral structures and crepant-resolution comparisons. Wang (2025), Introduction and Theorem 1.1, extends mirror calculations to complete intersections without convexity. These are enumerative algebraic-geometric theorems, and are the results this README targets.

Scope: mainstream mathematics — algebraic/enumerative geometry; Givental, Birkhäuser Progress in Mathematics 160 (1998); Coates–Corti–Iritani–Tseng, Compositio Mathematica 151 (2015); Wang, Forum of Mathematics, Sigma 13 (2025). Venues verified from publisher pages and article metadata; all headline targets have published sources.

The personal-mathematics test found no match between Paul-Lez and the cited authors Alexander Givental, Tom Coates, Alessio Corti, Hiroshi Iritani, Hsian-Hua Tseng or Jun Wang, and no private manuscript or formalization repository is cited. The lowest rung meets pinned lattice fans and glued toric schemes; divisor/cohomology refinements are additional, while the much larger stable-map and virtual-class prerequisites have named suppliers. The pinned `Fan` definition requires finiteness, face closure and toric cones, but does not itself require completeness, smoothness or nonemptiness; the README supplies the geometric hypotheses, and the dense-torus declaration explicitly requires nonemptiness. [Givental publication](https://link.springer.com/chapter/10.1007/978-1-4612-0705-4_5), [CCIT publication metadata](https://arxiv.org/abs/1310.4163), [Wang publication](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/mirror-theorem-for-gromovwitten-theory-without-convexity/AA509B3DF91E0C82EB226DCAD890C7B6).

## Not verifiable

- Exact source proofs for the four §1.1 assertions named in the author question were not located in the three cited texts; no inaccessible text was substituted or guessed.
- Published corrections to the CCIT slips and to Wang's preprint Corollary 3.3 were not verified; the errata below identify the versions actually read.

## Source issues

- **Misprint** in Wang, arXiv:1910.14440v2, equation (1.1), printed page 3: the source says the degree-dependent exponential precedes the sum and supplies no Novikov monomial; it should be a sum of q^β times that exponential and the degree product; affects a stated result; corrected in print at Definition 3.5, equation (3.3).
- **Misprint** in Wang, arXiv:1910.14440v2, proof of Lemma 3.2, printed page 14: the source says the proof starts with a nonpositive degree; it should be a strictly negative degree, as in the lemma and the vanishing argument; affects the proof; corrected in print at the proof of Lemma 3.2.
- **Error** in Wang, arXiv:1910.14440v2, Corollary 3.3(1)–(2), printed page 14: the source says the coordinate-divisor product includes integral degree zero; it should be over strictly negative integral coordinate degrees, consistent with Z_β; affects a stated result.
- **Misprint** in CCIT, arXiv:1310.4163v5, Corollary 32, printed page 19: the source says the nonequivariant I-function itself belongs to the cone; it should be evaluated at −z, as in Theorem 31 and the proof by specialization; affects a stated result.
- **Misprint** in CCIT, arXiv:1310.4163v5, §2.4, printed page 7: the source says the negative polarization includes constant polynomials in z⁻¹; it should be z⁻¹ times those polynomials, so the two summands have zero intersection; affects the proof.
- **Misprint** in CCIT, arXiv:1310.4163v5, §3.1, printed page 8: the source says N_ℚ is obtained by tensoring N with ℝ; it should be N tensor ℚ; affects nothing.
- **Misprint** in CCIT, arXiv:1310.4163v5, Lemma 49, printed page 31: the source says I_s is the displayed sum without a leading factor; it should include −z, matching equation (38) and the expression for f in the proof; affects a stated result.
- **Misprint** in CCIT, arXiv:1310.4163v5, definition preceding Lemma 49 and equation (39), printed page 31: the source says s^(j)(x) is the exponential of its parameter series; it should be the parameter series itself, with its exponential equal to the inverse Euler factor; affects the proof.
- **Error** in Givental, arXiv:alg-geom/9701016v2, §3, printed page 21: the source says a generic torus reduction has a Gorenstein coarse toric variety; it should require the Gorenstein condition separately, since ℙ(1,1,3) has canonical index three; affects nothing.

## For the human reviewers

- none
