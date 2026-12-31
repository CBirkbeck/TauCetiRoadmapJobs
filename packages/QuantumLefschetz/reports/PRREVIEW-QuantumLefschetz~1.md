# Review of QuantumLefschetz (pull request #10664 at 075ea0d)
**Verdict:** needs changes

**Summary.** Changes are needed: the orbifold Lefschetz statement drops a hypothesis of its cited theorem, and the intrinsic localization extension needs a source and a virtual-class construction at its weaker hypotheses. The index-bundle paragraph also replans perfectness and base change already owned by VirtualFundamentalClassPartII. There is one small correction and two format notes; no scope or licensing decision remains for a human.

## R01 (P2) — The cited orbifold Lefschetz theorem assumes trivial generic stabilizers.

The last paragraph of §5.1, `TauCetiRoadmap/QuantumLefschetz/README.md`, line 297, applies Tseng’s Theorem 5.1.6 to the targets of §4.1, which explicitly include nontrivial generic stabilizers. In the cited preprint, Assumption 5.1.2(1), printed page 31, requires the generic stabilizer to be trivial; Remark 5.1.7 expressly retains that assumption. For example, `X = Bμ₂` and the trivial line pulled back from its coarse point satisfy the roadmap’s hypotheses, but the generic stabilizer has order 2, rather than 1. This is a gap in the cited support, not a counterexample to the proposed extension.

State the sourced theorem with its hypothesis. To retain the intended generality, give a separate, sourced extension or a precise reduction covering nontrivial generic stabilizers; do not silently attribute that extension to Theorem 5.1.6. The all-genus quantum Riemann–Roch theorem earlier in §5.1 does not have this additional restriction.

## R02 (P2) — The intrinsic localization extension needs virtual classes without a global resolution of the obstruction theory.

Section 4.3, line 260, weakens the assumptions to a global resolution of the moving complex on the fixed locus. The cited Graber–Pandharipande Appendix C, printed page 25, retains a global equivariant smooth embedding. The supplied class in `TauCetiRoadmap/VirtualFundamentalClass/README.md`, §7.4, line 1065, requires a global two-term resolution, as does VirtualFundamentalClassPartII’s relative class in its opening statement. Neither supplies the class on the left side of this weaker localization formula.

Keep the extension, but identify its construction and precise source. Chang–Kiem–Li, *Torus localization and wall crossing for cosection localized virtual cycles*, arXiv:1502.00078v1, Theorem 3.4 and Remark 3.5, printed pages 14–15, give this weakening for `T = C*` when the cosection is zero; the roadmap’s change-of-torus target must cover the passage to a general split torus. Cite that result and its virtual-pullback argument, retain an equivariant **perfect obstruction theory** explicitly, and state the general virtual-class construction without a global resolution as a new section at the end of VirtualFundamentalClassPartII Layer 6 and cite it (or cite an existing owner of that construction). Merely resolving the moving part does not satisfy the existing supplier’s hypothesis.

## R03 (P2) — Perfectness and base change of the ordinary index bundle already have an owner.

The instruction to construct the perfect index and prove base change in §2.1, lines 101–103, schedules a second proof of a supplied general result. `TauCetiRoadmap/VirtualFundamentalClassPartII/README.md`, §9.2, lines 2042–2047, already states that `Rπ_*V` is perfect of amplitude `[0,1]` and commutes with arbitrary base change for every finite-rank locally free `V` on the prestable family. Taking `V = f*E` gives precisely these two assertions, including the stable-map case. The open revision #6810 also contains this unit; the owner used here is the version already on main.

Define the index by this specialization and cite VirtualFundamentalClassPartII §9.2 in §2.1’s needs and supplier contract. Keep the normalization triangle, characteristic-class twisting and metric calculation as this roadmap’s work.

## C01 — The four Lean theorems are finite-product API and sanity checks, rather than headline acceptance tests.

In `TauCetiRoadmap/QuantumLefschetz/Suggested.lean`, lines 24–48, `eulerFactor_add` closes with one `simp` using `Finset.prod_range_add`, casts and distributivity. `modify_map` is preservation of finite products by a ring homomorphism; `orbifoldEulerFactor_nat` reverses a finite product; `orbifoldEulerFactor_half` is the one-factor Check of §5.2. None tests a quantum Riemann–Roch or Lefschetz comparison. Move these statements to the README as API or Checks, retaining their mathematics there. The absence of the deep statements is justified by missing geometric carriers; no surrogate theorem is needed.

## N01 — The module docstring should identify the unavailable headline signatures.

In `TauCetiRoadmap/QuantumLefschetz/Suggested.lean`, lines 8–11, name the quantum Riemann–Roch, Euler-cone/factorization, convex restriction, virtual localization and orbifold Lefschetz headlines, and the missing descendant-potential, cone and equivariant virtual-class carriers that prevent their signatures at these pins. Any retained theorem also needs its mathematical docstring.

## N02 — Write the mathematics using the repository’s supported notation.

Throughout `TauCetiRoadmap/QuantumLefschetz/README.md`, beginning at line 21, replace dollar-delimited TeX and TeX commands with Unicode mathematics or code spans/blocks. This is a form correction only.

## Questions for the author

- What supplies the complete-intersection reduction requested in §5.3, lines 350–352, when partial zero loci are singular? Wang’s proof of Theorem 4.6, printed page 27, reduces by induction to a smooth hypersurface without explaining this step. In `P²`, the sections `xy` and `(x−z)(y−z)` of `O(2) ⊕ O(2)` have a smooth four-point common zero locus, but both individual divisors are singular. The example does not refute the theorem; it prevents using the given partial intersections directly.

## Verified sound

Source versions used below: CG = Coates–Givental, math/0110142v2; Coates = 1405.2893v1; Tseng = math/0506111v4; Wang = 2305.04906v3; GP = alg-geom/9708001v2; CKL = 1502.00078v1. Page numbers below are printed numbers in those versions.

The headline list is: genus-zero and all-genus quantum Riemann–Roch (§§2.2, 5.1); split Euler modification and factorization (§§2.3, 3.1); convex restriction for arbitrary bundles (§3.2); quantum Lefschetz for nef split bundles (§3.3); virtual localization (§4.3); and semipositive orbifold quantum Lefschetz with admissible descendant input (§§5.2–5.3). None is currently statable using a few simple definitions on the pinned geometric APIs. No free predicate or arbitrary scalar stand-in was treated as its signature.

| Statement | Instances tried | Left/construction value | Right/comparison value | Result | Change |
|---|---|---|---|---|---|
| 1.1 filtration and Laurent direction | `Σ Q^d z^d`, quotient modulo `Q³` | `1+Qz+Q²z²` | Positive degree bounded by 2 | Compatible completed series | None |
| 1.1 finite Euler factors; `eulerFactor` | `u=2,z=3,d=0,1,2` | `1,5,40` | Empty product; `5`; `5·8` | Equal | C01 |
| 1.1 signed ratios | Same roots, degrees `−1,−2` | `1/2,−1/2` | `1/u`, `1/((u−z)u)` | Equal; only units inverted | None |
| `eulerFactor_add` | `u=2,z=3,d=e=1` | `40` | `5·8=40` | Equal; single-simp proof also succeeds | C01 |
| `modify` | One summand, `J=7,d=2`; empty summands | `280`; `7` | `7·40`; `7·1` | Equal | C01 |
| `modify_map` | Reduction `ℤ→𝔽₂` of preceding value | `280 mod 2=0` | `1·(0+1)·(0+0)=0` | Equal, including characteristic 2 | C01 |
| Lean ring generality | Zero coefficient ring, empty or nonempty products | All values `0`, including `1=0` | Both sides of each identity `0` | No hidden nonzero-ring assumption | None |
| 1.2 correlator normalization | `X=P¹`, degree zero, three insertions | `(1,1,H)=1`; `(1,1,1)=0` | `∫H=1`; wrong dimension gives 0 | Equal | None |
| 1.2 odd-output convention | Even inputs, odd test class, algebraic virtual cycle | Odd total cohomological degree | Integral `0` | Parity forces zero | None |
| 1.3 symplectic sign | `X=pt`, inputs `1,z⁻¹` in both orders | `Ω(1,z⁻¹)=1`; `Ω(z⁻¹,1)=−1` | Alternating form: `1,−1` | Omitting `−z` would fail | None |
| 1.3 factorial and J-slice | `X=pt`, degree zero | `z+t+t²/(2z)+t³/(6z²)` | `z exp(t/z)` through cubic order | Equal | None |
| 2.1 index and normalization | Trivial rank `r`, two-component genus-zero tree | `χ=r+r−r=r` | Rank formula `r(1−0)+0=r` | Equal; perfectness/base change already supplied | R03 |
| 2.1 inverse twisted metric | Point, characteristic class value `c` a unit | Pairing `c`, inverse `1/c` | Output factor `c·(1/c)=1` | Equal; no division by zero | None |
| 2.2 QRR operator | Zero bundle; trivial line | `Δ=1`; log coefficients `s₁z/12−s₃z³/720` | `B₂/2!=1/12`, `B₄/4!=−1/720` | Equal | None |
| 2.2 symplecticity | Same trivial line, replace `z` by `−z` | Log coefficients change sign | `Δ(−z)Δ(z)=1` | Equal | None |
| 2.3 Euler specialization | One root `ρ`, modulo `ρ³` | `λ exp(ρ/λ−ρ²/(2λ²))=λ+ρ` | Euler class `λ+ρ` | Quadratic term cancels | None |
| 2.3 stationary-phase factors | Integral degree 1 and 2 | `u+z`; `(u+z)(u+2z)` | Ratios after cancelling common tails | Equal | None |
| 3.1 factorization | Zero bundle | `I=J=z+t+O(z⁻¹)` | Normalized slice with `τ=t` | Equal | None |
| 3.2 convex vanishing and evaluation | Lines of degrees `a=0,−1` and double covers | For `a=0`, `h¹(O(−1))=0`; for `a=−1`, double-cover `h¹(O(−2))=1` | Evaluation surjective in first case; second fails convexity | Covers exclude negative splitting degrees | None |
| 3.2 regular zero locus | Rank zero bundle; identity embedding | Index kernel `0`, Euler factor `1` | `J_X=J_X` | Equal | None |
| 3.2 Novikov aggregation | Quadric surface times `P¹` inside `P³×P¹` | Two ruling degrees map to `(1,0)` | Coefficient is sum of both contributions | No false injectivity assumed | None |
| 3.3 quantum Lefschetz | Hyperplane point in `P¹`, restrict `H=0` | `z Σ Q^d/(d! z^d)=z+Q+Q²/(2z)+…` | `J_pt(Q,z)=z exp(Q/z)` | Equal; mirror input `Q` | None |
| 3.3 empty sum | `E=0`, zero locus `X` | Product `1`, `I=J_X` | Identity cone/restriction | Equal | None |
| 4.1 inertia pairing | `Bμ₂`, nontrivial sector | Unrigidified integral `1/2` | Rigidified point weighted `1/2` | Equal | None |
| 4.1 nonabelian pairing | `BS₃`, transposition and 3-cycle sectors | `1/2`, `1/3` | Inverse centralizer orders `1/2`, `1/3` | Equal | None |
| 4.1 balanced node | `μ₃` characters `1,−1` | Product action on smoothing coordinate `1` | Invariant `xy`; coarse parameter `(xy)³` | Correct inverse characters | None |
| 4.2 age and nonconvexity | Sign line, four order-two markings on genus-zero curve | `χ=1−4/2=−1`, `h⁰=0` | `h¹=1` | Matches stated nonconvex example | None |
| 4.2 invariant node correction | Sign fibre versus trivial fibre for `μ₂` | Invariant ranks `0,1` | Normalization subtracts `0,1` | Full fibre would fail first case | None |
| 4.2 coarse cotangent convention | Order-two marking | Stack cotangent class doubled gives coarse class | `ψ_coarse=2ψ_stack` | Coarse ψ chosen consistently | None |
| 4.3 localization signs | `P¹`, tangent weights `a,−a` | `∫1=0`, `∫H=1` | `1/a−1/a=0`; `0/a+(−a)/(−a)=1` | Equal for indicated linearization | None |
| 4.3 obstruction degree | Point with moving obstruction of weight `a` | `N⁰=0,N¹=a`, `e(Nvir)=1/a` | Contribution `1/e(Nvir)=a` | Correct degree-one denominator | None |
| 4.3 intrinsic extension | Hypotheses: moving resolution only | Global POT resolution: not supplied | VFC §7.4 requires one | Supplier domain mismatch | R02 |
| 5.1 invariant Bernoulli term | Weight `f=0`, `m=1` | `1/2+B₁(0)=0` | Genus-zero ordinary operator has no such term | Equal | None |
| 5.1 nontrivial eigenweight | Sign line, `f=1/2`, `m=2` | `B₂(1/2)/2!=−1/24` | Untwisted weight gives `1/12` | Distinguishes eigenweights | None |
| 5.1 normal-order cocycle | One Darboux pair, Hamiltonians `p²,q²` | Commutator `4q∂+2` | Quantized bracket `4q∂`; cocycle `2` | Correct normal-order constant | None |
| 5.1 all-genus identity | All twisting parameters zero | Scalar `1`, both exponentials `1` | Untwisted potential unchanged | Correct initial condition | None |
| 5.1 coarse-pullback Lefschetz | `Bμ₂`, trivial line | Generic stabilizer order `2` | Tseng Assumption 5.1.2 requires order `1` | Source does not cover instance | R01 |
| 5.2 admissible support | `b=1/2`, sector age `1/2` or `0` | Congruence true or false | Coefficient permitted or forced `0` | Inverse-sector convention retained | None |
| `orbifoldEulerFactor` | `u=2,z=3`, `b=0,1/2,3/2` | `1,7/2,91/4` | `1`; `2+3/2`; `(2+9/2)(2+3/2)` | Equal | C01 |
| `orbifoldEulerFactor_nat` | Same roots, `d=0,1,2` | `1,5,8·5` | `1,5,5·8` | Reversed finite products agree | C01 |
| `orbifoldEulerFactor_half` | Same roots, `b=1/2` | One factor `7/2` | `u+z/2=7/2` | Boundary Check | C01 |
| 5.3 descendant truncation | Zero bundle, point, input `t z²`, first order | `I=z+t z²+O(t²)`; `[I−z]_+=t z²+O(t²)` | `J_pt(t z²,z)=z+t z²+O(t²)` | Correct polynomial input, not just constant term | None |
| 5.3 complete intersection | `xy`, `(x−z)(y−z)` in `P²` | Common zeros `[0:1:0],[0:1:1],[1:0:0],[1:0:1]`, all transverse | Each individual divisor has a node | Smooth total does not imply smooth partial loci | Author question |

| Sampled section | Source locator read | Support at the stated hypotheses |
|---|---|---|
| 1.1 | CG §7, pp. 9–10; Tseng Definition 2.5.4 and Lemma 2.5.6, pp. 17–18 | Filtered formal interpretation; finite ratios are direct cancellation. |
| 1.2 | CG §1, pp. 3–4; Tseng §§2.5.1–2.5.7, pp. 16–20 | Cohomological descendants; algebraic cycle input separately supplied. |
| 1.3 | CG §6, pp. 8–9, Proposition and Corollary 4 | Dilaton shift and ruled cone with the stated sign. |
| 2.1 | CG §1, pp. 3–4, and Appendix 1, equation (21), p. 16 | Index and boundary factors; R03 concerns ownership. |
| 2.2 | CG Corollary 4, p. 9; Appendix 1, equation (21), p. 16 | Bernoulli operator and nodal correction. |
| 2.3 | CG Theorem 2 and §8, pp. 9–11 | Equivariant Euler specialization and stationary-phase route. |
| 3.1 | CG Corollary 5 and following remarks, pp. 11–12 | Normalized slice and factorization. |
| 3.2 | Coates Theorem 1.1, p. 2; §2.1 and Proposition 2.1, pp. 3–4 | Convex bundles, including nonsplit ones; pushed curve degrees retained. |
| 3.3 | CG Corollary 6, p. 12; Coates Theorem 1.1, p. 2 | Nef split case through the convex comparison. |
| 4.1 | Tseng §§2.1–2.4, pp. 9–16; Appendix E, pp. 56–57 | Inertia, balanced maps, evaluation and gerbe conventions. |
| 4.2 | Tseng §§2.3, 2.5, pp. 11–20; Appendix E, pp. 56–57 | Age, coarse ψ, inverse-sector gluing and super signs. |
| 4.3 | GP formula (1), p. 2; §1 and Appendix C, pp. 25–26; CKL Theorem 3.4, pp. 14–15 | GP supports embedded/resolved case; R02 covers weaker extension. |
| 5.1 | Tseng Theorem 4.2.1 and Corollary 4.2.3, pp. 28–29; Assumption 5.1.2, Theorem 5.1.6, pp. 31–32 | QRR matches; coarse-pullback Lefschetz needs R01. |
| 5.2 | Wang §1.1, pp. 3–4, and §2 | Fractional factors, parity and inverse-sector admissibility match. |
| 5.3 | Wang Theorem 4.6 and equation (4.9), p. 27, with §§3–4 | Stated theorem matches; complete-intersection induction needs explanation. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicGromovWittenTheory §§1.1–1.4 | Yes, #1998 at 834165d | Yes | Degree monoid, ample filtration, Novikov coefficients; extra z/input completion is local. |
| 1.2 | AlgebraicGromovWittenTheory §§4.3–4.5 | Yes, same head | Yes | Algebraic virtual classes, products and compatibility. |
| 1.2 | AlgebraicGromovWittenTheory §§5.1–5.5 | Yes, same head | Yes | Evaluation, ψ and algebraic descendants; the Betti adapter is stated locally. |
| 1.2 | AlgebraicGromovWittenTheory §§6.1–6.5 | Yes, same head | Yes | Chow splitting and descendant identities in their stable ranges. |
| 1.2 | MotivesAndAlgebraicCycles §2.6 | Yes, main | Yes | Rational Betti cycle realization, products and proper maps for smooth projective targets. |
| 1.2 | ComplexComparisonPartII §C5.4 | Yes, main | Yes | Cycle integration and positive `c₁(O(1))` normalization. |
| 2.1 | VirtualFundamentalClass §§3.1–3.2 | Yes, main | Partly | Derived/perfect complexes, not the curve pushforward theorem; R03 identifies its owner. |
| 2.1 | SchemeKTheoryOperations §7.2 | Yes, main | Yes | Scheme Chern character; the extension to stack complexes is local work. |
| 2.2 | SchemeKTheoryOperations §7.4 | Yes, main | Yes | Scheme Riemann–Roch; relative nodal-stack extension is explicitly a new target. |
| 3.2 | VirtualFundamentalClass §§8.1–8.5 | Yes, main | Yes | Compatible theories and Gysin functoriality; the stable-map zero-locus comparison is local. |
| 3.2 | VirtualFundamentalClass §9.5 | Yes, main | Yes | Relative functoriality in its stated base setting. |
| 4.1 | AlgebraicGromovWittenTheory §§2.1–2.3 | Yes, #1998 at 834165d | Yes | Underlying ordinary curves and stabilization. |
| 4.1 | AlgebraicGromovWittenTheory §§3.1–3.5 | Yes, same head | Yes | Ordinary stable-map construction; twisted extension is explicitly local. |
| 4.1 | SchemeAndStackFoundations §§1.18–1.23 | Yes, main | Yes | Stackification, inertia, root/quotient stacks, quasi-coherent descent and tame coarse spaces. |
| 4.1 | SchemeAndStackFoundations §4.15 | Yes, main | Yes | Stable pointed curve stacks and properness. |
| 4.1 | StableReduction §1.2 | Yes, main | Yes | Étale local node equations over a DVR. |
| 4.1 | StableReduction §9.2 | Yes, main | Yes | Pointed stabilization in the stable range. |
| 4.2 | VirtualFundamentalClassPartII §§9.1–9.3 | Yes, main | Yes | Ordinary curve pushforward, duality and map obstruction theory; tame twisted extension is local. |
| 4.3 | EquivariantIntersectionTheory §§2.1–2.4 | Yes, main | Yes | Mixed quotient foundations for schemes; DM extension is explicitly local. |
| 4.3 | VirtualFundamentalClass Layers 7–9 | Yes, main | Only for the initial stronger version | Global resolutions are required; R02 covers the intrinsic extension. |
| 5.1 | SchemeKTheoryOperations §7.4 | Yes, main | Yes | Underlying scheme RR; the inertia calculation is local. |
| 5.3 | VirtualFundamentalClass §§8.1–8.5 | Yes, main | Yes | Compatible pullbacks; localization and root-gerbe calculations are local targets. |

Downstream use: invertible-twist quantum Riemann–Roch, 5 clauses: filtered state space → §§1.1–1.3; index and characteristic class → §2.1, with R03; genus-zero operator → §2.2; orbifold eigenbundles → §§4.1–4.2 and 5.1; quantization, scalar and ordered all-genus identity → §5.1. The missing native potential/cone carriers explain why this cannot yet be written as a headline Lean signature.

Downstream use: convex and split quantum Lefschetz, 5 clauses: smooth projective target and correlators → AlgebraicGromovWittenTheory §§3.1–3.5 and local §1.2; convex index/evaluation → §3.2; regular zero-locus virtual comparison → §3.2 with VirtualFundamentalClass §§8.1–8.5, 9.5; split modification and normalized slice → §§2.3, 3.1; restriction and pushed curve degrees → §§3.2–3.3. No claim reconstructs primitive insertions or separates curve classes with the same pushforward.

Downstream use: Wang’s semipositive orbifold theorem, 6 clauses: proper smooth DM target/projective coarse space → §4.1; sectors and descendants → §4.2; semipositive lines and admissible weighted input → §5.2; regular smooth zero locus → §5.3; localization recursion → §§4.3, 5.3, with R02; polynomial truncation and equality after degree pushforward → §5.3. The complete-intersection proof step is the author question above, not an extra smoothness hypothesis silently added to the theorem.

Dependency-check output:

```text
depcheck: 165 roadmaps, 1144 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AlgebraicGromovWittenTheory (#1998 at 834165d)
sections: 0 finding(s) against a7c14f91cb0e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Source sample: all 15 requested sections read against CG §§1–3, 6–9, Theorems 1–2 and Corollaries 4–6; Coates Theorem 1.1 and §2; Tseng §§2–5, especially Theorems 4.2.1, 5.1.6 and Corollary 4.2.3; GP formula (1), §1 and Appendix C; Wang §§1–4 and Theorem 4.6. CKL Theorem 3.4 additionally checked for R02.
- Pinned library evidence: 5 principal declarations opened: `Finset.prod_range_add` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean:586), `LaurentSeries` (Mathlib/RingTheory/LaurentSeries.lean:100), `MvPowerSeries.map` (Mathlib/RingTheory/MvPowerSeries/Basic.lean:511), `TauCeti.NovikovSeries` (TauCeti/RingTheory/NovikovSeries/Basic.lean:111), and `TauCeti.AlgebraicGeometry.PrestableMap` (TauCeti/AlgebraicGeometry/Curves/StableMaps/Basic.lean:77); the last bundles a prestable map, not a stable-map virtual class or descendant potential.
- Lean: 7 elaborated signatures compared with the README, no lost binder; direct elaboration succeeded with exactly 4 sorry warnings. One-tactic probes attempted for all 4 theorems; `eulerFactor_add` closed, the other three probes left finite-product goals. Their truth and elementary/boundary character were also checked from the definitions.
- Supplier citations: 22 range/section references resolved in the table; 9 named supplier roadmaps read, with AlgebraicGromovWittenTheory at its declared new-roadmap head and all existing suppliers on main.
- Automatic checks: targeted build passed; independently rerun dependency and section checks passed. No supplier-gap failure was reported. Both reported form failures are real and covered by N02; no failed check was set aside.
- Repository/PR: new folder confirmed, no outside-folder changes, no removed units or fingerprint classifications required; metadata has `topic = "math.AG"` and `core = true`; title and description match the addition.
- Ownership: object searches covered pinned libraries, main, open roadmap heads and available board-package texts; no second copy or conflicting head of this roadmap was found. The same-name generic state `modify` hit is unrelated to the finite-product definition.
- Filed text: none found.

Overlap check: read ToricMirrorTheorem (#10666), ReducedGromovWitten (#10665), AlgebraicGromovWittenTheory (#1998), KatzKlemmVafa (#10669), VirtualFundamentalClassPartII (main and #6810), GromovWittenTheory and MotivicStructuresInModuliOfCurves. Ordinary algebraic stable maps and Chow descendants belong to AlgebraicGromovWittenTheory; prestable derived pushforward belongs to VirtualFundamentalClassPartII (R03); symplectic invariants belong to GromovWittenTheory; curve tautological/motivic results belong to MotivicStructuresInModuliOfCurves. QuantumLefschetz owns the algebraic Betti adapter, twisted cones and localization; ToricMirrorTheorem consumes them for toric/quasimap formulas, ReducedGromovWitten owns reduced surface theories, and KatzKlemmVafa consumes localization for its K3 enumerative comparisons. The results/headings proximity list contained no additional roadmap.

Source independence: 21 passages compared with 6 sources, including five additional passages on conventions, degree pushforward, parity, the empty-bundle case and the Lean finite-factor definition; no copied prose found. Counting each written locator range as one occurrence, the largest share is CG, 4 of 13, tied with Tseng and Wang. CG’s contents were compared: the roadmap puts genus-zero cones before twisting, restriction before the orbifold extension, and all-genus quantization last; it does not follow CG’s §§1–10. Needs §1.3 → §2.1 → §2.2 → §2.3 → §§3.1–3.3 and §4.2 → §5.1 explain the retained mathematical order.

Research link: CG (2007), §§7–9, derive mirror formulas from twisted Gromov–Witten theory; Tseng (2010), §§4–5, extends the transformation to orbifolds. Wang (2023 preprint, v3), Theorem 4.6, extends the semipositive restriction result beyond convexity. These are the README’s goals; ToricMirrorTheorem is an explicit consumer.

Scope: mainstream mathematics — algebraic enumerative geometry: Coates–Givental, Annals 165 (2007); Tseng, Geometry & Topology 14 (2010); Graber–Pandharipande, Inventiones 135 (1999), venues verified on publisher pages. Coates (2014) and Wang (2023) are arXiv extensions using those published notions.

Scope evidence: the headline statements concern virtual cycles, formal symplectic geometry and Gromov–Witten invariants, not physical models. Publication venues were verified at [Annals](https://annals.math.princeton.edu/2007/165-1/p02), [Geometry & Topology](https://msp.org/gt/2010/14-1/gt-v14-n1-p01-p.pdf), and [Springer](https://link.springer.com/article/10.1007/s002220050293); the two preprints’ central notions have the published sources just named. The cited authors are Coates, Givental, Tseng, Wang, Graber and Pandharipande; none matches Paul-Lez, and no personal repository is cited. Mirror symmetry and orbifold enumerative geometry provide the research use, as CG §§7–9 and Tseng §§4–5 state. The lowest layer begins with pinned finite products, Laurent and Novikov series; the substantial geometric prerequisites are assigned to earlier roadmaps rather than presumed formalized.

## Not verifiable

- No cited text was unavailable legally. Sources were checked in the identified arXiv versions; published-version pagination was not substituted for their printed page numbers.
- Wang’s complete-intersection induction beyond smooth partial intersections was not established by the inspected proof; see the author question and source gap below.

## Source issues

- **Misprint** in CG at §2, printed p. 5 (math/0110142v2): the source places the positive cocycle on the commutator side of its quantization identity; it should read commutator equals quantized Poisson bracket plus that cocycle; affects the proof. For `p²,q²`, the commutator is `4q∂+2`, whereas the quantized bracket is `4q∂`.
- **Error** in CG at §9, printed p. 12 (math/0110142v2): the source identifies convexity with global generation; it should say global generation implies convexity, not conversely; affects nothing. A nontrivial degree-zero line on an elliptic curve is convex but has no sections.
- **Error** in Coates at Remark 1.3, printed p. 2 (1405.2893v1): the source asserts the Novikov pushforward is an isomorphism whenever the zero locus has dimension at least three; it should require an appropriate Lefschetz hypothesis beyond convexity; affects nothing. For a quadric surface times `P¹` in `P³×P¹`, the two rulings have the same ambient curve class.
- **Misprint** in Tseng at §5.1, the displayed derivative identity before Corollary 5.1.1’s proof ends, printed pp. 30–31 (math/0506111v4): the source applies a factorial expression involving `(m−2)!` for `m≥1`; it should restrict that expression to `m≥2` and use `log(λ+ρ)` when `m=1`; affects the proof.
- **Gap** in Wang at Theorem 4.6, printed p. 27 (2305.04906v3): the source reduces complete intersections to smooth hypersurfaces by induction without establishing smooth intermediate targets; it should justify that reduction under the stated regular-section hypotheses; affects the proof.

## For the human reviewers

- none
