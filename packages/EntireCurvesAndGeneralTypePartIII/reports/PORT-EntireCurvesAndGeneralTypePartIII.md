# PORT-EntireCurvesAndGeneralTypePartIII

The accepted package `packages/EntireCurvesAndGeneralTypePartIII` is ported to `TauCetiRoadmap/EntireCurvesAndGeneralTypePartIII/` in the roadmap repository. The port contains `README.md` (810 lines), `Suggested.lean` (378 lines, byte-identical to the package's file) and `metadata.toml`.

- **Branch:** `roadmap/entire-curves-and-general-type-part-iii`, created from `8f43b2a` on main.
- **Head commit:** `f522cb66a0b40b20b87cae99767c4790929783e3`, with the message `EntireCurvesAndGeneralTypePartIII: roadmap (README, Suggested.lean, metadata)`.
- **Files changed:** only the three files of the new folder. Nothing outside the folder changed, and the top-level README list is untouched.

## Build

`lake build TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII.Suggested`:

    Build completed successfully (8828 jobs).

There are 5 warnings, all `declaration uses `sorry``, at lines 256, 287, 299, 334 and 362. These are the five theorems: `Cone.envelope_viscosity_bound`, `isPshViscosity_iff_isPshDisc`, `exists_peak_function`, `hasBumpProperty_of_detGeViscosity` and `BranchedCoverData.exists_linearIndependent_growth`. There are no other warnings and no errors.

## Gate

    gate EntireCurvesAndGeneralTypePartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable`), verbatim:

    depcheck: 45 roadmaps, 151 edges, 0 problem(s)

It prints no UPWARD, CYCLE or moved line.

## Draft pull request body

This roadmap is the third of four parts toward one theorem and its variant. The theorem: a projective variety over a field embedded in ℂ whose punctured complex cone carries no entire curve has function field of general type. The variant: the same holds when the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety. Part III supplies the pluripotential and L² analysis of that argument. It defines the lower bound det ≥ c for the complex Monge–Ampère determinant, at a point and in the viscosity sense, for upper semicontinuous functions that are locally bounded below. It proves that the infimum of the supersolutions of EntireCurvesAndGeneralTypePartII, read in a holomorphic chart of the cone, satisfies such a bound. It shows that plurisubharmonicity in viscosity form (smooth functions touching from above have nonnegative Levi form) agrees with the sub-mean-value inequality on affine discs. It proves weighted L² existence theorems for ∂̄ and holomorphic peak functions with Gaussian decay. From these it derives the bump property: every bounded weight with det ≥ c > 0 in the viscosity sense carries many smooth functions with disjoint small supports whose ∂̄ is small against the weight. Finally it turns the bump property into many linearly independent polynomials with growth bounds on the points of a branched cover of ℂ^n, which the fourth part counts as sections. The four headline theorems are (4), (58), (21) and (29). They are stated in `Suggested.lean` together with the peak functions (19) on which (21) rests, against the pinned Mathlib and Tau Ceti.

## Roadmaps this one depends on that are still pull requests

- **EntireCurvesAndGeneralTypePartII** (a new roadmap in an open pull request). Its §§8.2(a), 8.2(b) and 8.3 ((43)(i), (iii) and (iv)) were read at its head, and each states what this roadmap uses.
- **EntireCurvesAndGeneralType**, the base of the family, is not a pull request at all (see "Unresolved" below).

The other suppliers are on main: SingularHermitianMetricsAndL2Methods (under RiemannHypothesisForDirichletLFunctions), PDE and FiniteDifferenceStabilityAndMethodOfLines.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form:
- five headline theorems, each with `sorry`;
- only the definitions these statements need, with real bodies;
- no sorry'd data, no `set_option` and no padding;
- 13 Mathlib and 3 `TauCeti.*` imports, all present at the pins.

The file is kept byte for byte.

`#min_imports` suggested a shorter header. The existing modules are all ones the file uses, so the header is kept.

**Binder check.** I appended `#check @name` for all 36 declarations to the file and elaborated it once (then removed the lines). After whitespace normalisation, each elaborated type is identical to the signature recorded for the job: 36 of 36, with no binder lost or gained.

I compared the five theorem types with their README statements:
- (58): `1 ≤ n`, `IsCurvatureField`, `IsOpen U`, holomorphy of χ and g on U, frames along χ, g ≠ 0, and a local lower bound D for every supersolution along χ. The conclusion has three conjuncts: finiteness, class P, and a polydisc `B(t, r) ⊆ U` with `c > 0`.
- (4): openness and class P.
- (19): `1 ≤ n`, `0 < l`, and the quantifier order ∃C ∀R ≥ 3 ∀v.
- (21): `1 ≤ n`, `0 < r`, `0 < c`, class P, `|w| ≤ b`, and the viscosity bound.
- (29): `1 ≤ n`, `X 0 = C(Δ^e)`, `0 ≤ a`, local determinant bounds, the upper bound on Z.pts, and the quantifier order ∀C ∃τ ∃E ∀ᶠm.

All match.

## Supplier replacements and duplication removals

None was needed, and no target was deleted. `additions.json` is `{"additions": []}`, and no supplier addition was made. The sweep was done by mathematical object:

- **Pinned Tau Ceti and Mathlib.** I grepped for plurisubharmonic functions, viscosity notions, Hörmander and ∂̄ L² estimates, peak functions, Monge–Ampère, subharmonic functions and Liouville with polynomial growth.
  - Tau Ceti has `TauCeti.IsStrictlyPlurisubharmonicAt` (smooth, at a point) in `TauCeti/Analysis/Complex/Pseudoconvex.lean`.
  - It has the one-variable Weyl lemma for ∂̄ (`TauCeti/Analysis/Complex/Wirtinger/Weyl.lean`), the smooth Dolbeault lemma on polydiscs, the real Monge–Ampère viscosity notion and continuous `TauCeti.SubharmonicOn`.
  - `TauCeti/MeasureTheory/Integral/PeakFunction.lean` is about approximate identities, not holomorphic peak functions.
  - None of these is a target of this roadmap. The ones a reader might confuse with them are already delimited in the scope section.
- **Roadmaps on main and the 411 open roadmap pull requests** (which include the 47 listed in the brief), searched with `roadmaps grep` for: viscosity subsolutions; viscosity with plurisubharmonic or Monge–Ampère; circled mollifiers; peak functions or sections; the bump property; Weyl's lemma for ∂̄; Morrey–Kohn and Bochner–Kodaira. "Plurisubharmonic with viscosity", "circled mollifier" and "bump property" have no match anywhere. The other hits were read:
  - SingularHermitianMetricsAndL2Methods §9.1 (peak sections: a lower bound on the Bergman density, not Gaussian decay) and §§0.1, 0.3, 1.2, 3.1, 3.7, 3.8. These are cited, not restated.
  - ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (peak sections of cusp forms on unitary Shimura varieties): a different object.
  - OptimalTransport, HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi and IsotropicConvexBodies (real or first-order viscosity notions): different equations.
  - FiniteDifferenceStabilityAndMethodOfLines §8.1 (general second-order viscosity subsolutions): cited.
  - PseudoholomorphicCurveAnalysis and PlanarQuasiconformalMaps (one-variable ∂̄ regularity).
  - ComplexHessianEquations and CapacityAndFinePotentialTheory: they exclude viscosity solutions.
- **EntireCurvesAndGeneralTypePartII at its head** cites this roadmap only as a consumer. Its `Suggested.lean` declares the shared carriers in namespace `TauCetiRoadmap.EntireCurvesAndGeneralTypePartII`. This file declares them in `TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII`, so no fully qualified name is shared.
- **The overlaps report** lists no other open pull request that changes this roadmap and no dropped id it cites.

**Ownership.** This roadmap is the owner of what it builds. The objects are:
- the bound det ≥ c in the viscosity sense;
- the disc and viscosity forms of plurisubharmonicity and their equivalence;
- circled mollifiers and the bounds after mollification;
- the uniform integrability in polydisc form (10);
- the coordinate a priori inequality (11)–(12);
- Weyl's lemma for ∂̄ in n variables;
- admissible triples and (14)–(16);
- peak functions with Gaussian decay;
- the packing lemma, the bump property, and the branched-cover statements (25)–(29).

No roadmap on main or at an open head states any of these. The nearest neighbours are each cited for what they own.

**Kept variant, noted for reviewers.** (15) is the case w = 0 of (16). Its route is SingularHermitianMetricsAndL2Methods §3.8 followed by (13). It is kept because it is the source's step 15, and its Checks say "(16) with w = 0 is (15)". It is a corollary in the roadmap's form (holomorphic approximation of g), not a restatement of §3.8.

## Changes made in the port

The README of the package was already in the target order: Summary, Conventions, Layers 12–16, Downstream consumers, Scope and ownership, Exact supplier contracts, References. Changes:

1. **Opening overview.**
   - The layer guide moved under a new `## How to read the build`, directly after the overview. The overview is about 700 words, close to the length of the overviews on main.
   - The list of objects was trimmed. Nothing was added except the sentence noting that the scope, the supplier contracts and the references follow the layers.
2. **Corrections to the headline statements in the overview.** Each now matches its layer exactly:
   - (58): "the supersolutions … bounded below, uniformly, near each χ(t)" was a stronger hypothesis than the layer's, which bounds them only at χ(s) for s near t. It now says "each t ∈ U has a D such that every supersolution at level δ is at least −D at χ(s) for all s near t". F_χ(t) is now defined where it first appears.
   - The bump property: the supports lie in "the closed polydisc of radius (τm)^(−1/2) about a point of B", as 15.4(a) requires, and the integrals are over B.
   - (29): "linearly independent over ℂ", and the constant B_S for each S.
3. **Statement (28).** The quantifiers "for every h holomorphic on Z and L² for (a, w), every w …" quantified h before the weight it depends on. They now read "for every w …, every h holomorphic on Z and L² for (a, w), and all i, j, A …". The mathematics is unchanged.
4. **The accepted review's non-blocking remarks** (REV-PKG of dcb241a). The red-team repairs did not apply three of them; they are applied here:
   - C02: the Layer 16 Examples bullet now says that (26) holds with e = 0 on the double cover P = t² − ξ, and that e = 0 fails on the crossing cover P = t(t − ξ). I verified the reviewer's argument: A = (h(t) + h(−t))/2 and B = (h(t) − h(−t))/(2t) are entire with polynomial growth, and |B| ≤ C|ξ|^(−1/2) near 0 makes the singularity removable.
   - N01: needs lines added to 16.1 ("(4), 12.1(a), 12.1(c), 12.2(d), 13.1(b); EntireCurvesAndGeneralType §§6.1 and 6.2(a)") and to 14.4(a) ("SingularHermitianMetricsAndL2Methods §3.8; Tau Ceti `TauCeti.leviForm`, `TauCeti.conjWirtingerDeriv`"). 12.1(a) and 12.1(c) were added to the needs line of (21). The other parts of N01 had already been applied.
   - N02: the last Downstream consumers bullet listed statements of Layers 15 and 16 under "Layers 12–14". It now says "Several statements of Layers 12–16" and names each statement's layer. Its appeal to an unnamed future roadmap was replaced by "belong to the theory of viscosity solutions of complex Monge–Ampère equations".
   - C01 was already applied. C03 concerns `sources.toml`, which is not ported.
5. **Timeless wording.** "the planned fourth part … is planned to use/apply" became a present-tense statement in the overview, in Downstream consumers and in Scope ("The later part"). EntireCurvesAndGeneralTypePartIV's accepted design on the board cites exactly the sections named here: §§12.1, 12.6, 16.1(b)(ii) and 16.6.
6. **metadata.toml** is `topic = "math.CV"` and `core = true`. The roadmap builds analysis (pluripotential theory and L² methods), a core area. Part II's file has `math.CV` without `core`, but that file predates the core key on main.

No section tags exist in the README, and none was added.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 14.4(a), needs line | SingularHermitianMetricsAndL2Methods §3.8 | yes, main | yes | defines \|v\|²_θ = sup \|Σ v_kξ̄_k\|²/Σθ_jk̄ξ_jξ̄_k with 0/0 = 0, which the first bullet of 14.4(a) compares with F |
| 16.1, needs line | EntireCurvesAndGeneralType §§6.1 and 6.2(a) | no: not on main, not in an open pull request | not checkable | the same citations already stand in (25)–(28); see Unresolved |
| Overview, neighbours | EntireCurvesAndGeneralTypePartII (supersolutions, infimum, stability) | yes, open head | yes | §8.2(a), (b) and §8.3 (43) |
| Overview, neighbours | SingularHermitianMetricsAndL2Methods (§§0.1, 0.3, 1.2, 3.8) | yes, main | yes | read at the sections cited |

## Adversarial pass (on the statements touched by the port, and spot checks of the rest)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Overview (58) hypothesis | χ(t) = (1, t) in C = ℂ², K = 0, δ = 0 | every constant γ is a supersolution at level 0 (δ < 2 + e^γ), so no D bounds them along χ: the hypothesis fails, and the old wording "near χ(t)" asks for more than the layer's "at χ(s), s near t" | old overview stronger than the layer | reworded to the layer's hypothesis |
| (58) Check | χ(t) = (1, t), g = 1 | Gram((1, t), (0, 1)) = (1 + \|t\|²) − \|t\|² = 1; c = 1/(2e^D(1 + \|t\|²)²); witness frame Gram = \|m\|² | true | none |
| Overview bump property / 15.4(a) | w = 0, n = 1, C = 1 | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j²/4)τm∫\|g\|² with j ≈ 2.405, j²/4 ≈ 1.446 > 1, so the property fails for C = 1 | the definition is not satisfied by every weight | overview wording aligned with 15.4(a) |
| (28) quantifiers | trivial cover, n = 1, X = (1), a = 0, h = ξ^q, w = j·ℓ | L² for (0, w) iff j > q + 1; \|ξ\|^(2q) ≤ B(1 + \|ξ\|²)^(j+E′) | true; h depends on w, so w must be quantified first | reordered |
| (28) route constants | ξ ∈ B(ξ_0, s), s ≤ 1 | 1 + \|ξ\|² ≤ 1 + 2\|ξ_0\|² + 2n ≤ (2n + 2)(1 + \|ξ_0\|²) | true | none |
| (26), Layer 16 Examples | P = t² − ξ, Δ = 4ξ; P = t(t − ξ), Δ = ξ² | −4(t² − ξ) + 2t·2t = 4ξ; with A, B as above, h = A + Bt (e = 0); (2t − ξ)² = 4P + ξ², h = t/ξ needs s_1 = 1/ξ, Δ·h = ξt (e = 1) | double cover e = 0, crossing cover e ≥ 1 | example corrected |
| (26) route, step 4 | P monic of degree d, distinct roots | Π_i ∂_tP(t_i) = Π_(i≠j)(t_i − t_j) = (−1)^(d(d−1)/2)·disc; Δ^d = Π_i b(t_i)·Π_i ∂_tP(t_i) | true | none |
| 16.1(b) bullet, adding a·ℓ | H ≥ 0 with det H ≥ c, L = Levi(ℓ) ≥ 0 | det(H + aL) ≥ det H ≥ c (monotonicity of det on PSD) | true | none |
| 16.1(c) bullet | W ≤ W′ | e^(−W′) ≤ e^(−W), so the same B serves | true | none |
| 12.2(d)(i) | W = diag(2, ¼), c = 1; W ≥ 0 with λ_1 = 0, n = 1 | \|det M\|² = 0.4·3.2 = 1.28 > 1, tr = 0.8 + 0.8 = 1.6 < 2; tr = 0 < 1 with \|det M\|² = μ_1² → ∞ | true, both directions | none |
| 12.1(c) Check | w = \|z\|, c > 0 | Δ\|z\| = 1/\|z\|, so Lev = 1/(4\|z\|) ≥ c iff \|z\| ≤ 1/(4c); no test function touches at 0 from above | true | none |
| (7) route, step 2 | U ∈ C² on ℝ^(2n) | ball mean of x_i² over B_e(0, t) is t²/(2n + 2), so mean − U(0) = t²ΔU(0)/(4n + 4); ΔQ = 4n | true | none |
| (9) route, step 4 | the two bounds | ∫_(B(0,1)) trLev(y + ξsζ) dλ(ζ) ≤ Λ_0π^n, ∫_𝔻 G = 1, giving n·π^n·‖ρ‖_∞Λ_0s²; trLev (v_k)_s(z) ≤ ‖ρ‖_∞s^(−2n)Λ_0(π(11s)²)^n = ‖ρ‖_∞Λ_0(121π)^n | true | none |
| (10) Check 2 | k_κ = max(log(\|z\|²/16), −κ), κ ≥ log 16 | r_0² = 16e^(−κ); ∫ = πr_0²e^κ + 32π·log(1/r_0) = 16π(1 + κ − 2·log 4) | true | none |
| (10) route | κ = α/(36π)^n | ∫_(B_e(0,2))(−u_y) ≤ (4^n/α)(9π)^nκ = 1; Jacobian 4^(−n) | true | none |
| (17) Checks | v = \|z\|²; v = (Re z)² | P = \|y\|², \|∂̄P(u)\| = \|y\|\|u\|, Λ = 1; P = y·Re y, Lev = \|u\|²/2, \|∂̄P(u)\| = \|y\|\|u\|/2 | true | none |
| (22) route | Taylor remainder on the support | \|rem\| ≤ (K/2)\|z − y_i\|² ≤ (nK/2)‖z − y_i‖_∞² ≤ nK/(2τm); \|e^(mτ∂ψ(y_i)(z−y_i))\|² = e^(mτDψ(y_i)(z−y_i)); ratio factor ≤ e^(nK) | true | none |
| (27) route, step 3 | dim R(H) < k | finite-dimensional, hence closed; a nonzero g ⊥ R(H) gives ‖g − R(h)‖² = ‖g‖² + ‖R(h)‖² ≥ ‖g‖² > ‖g‖²/4 | true | none |
| (29) Check 1 | trivial cover, w = a·ℓ | det Levi(ℓ) = (1 + \|ξ\|²)^(−(n+1)), times a^n > 0; binom(D + n, n) ≥ (ma)^n/n! ≥ Cτm^n for τ ≤ a^n/(C·n!) | true | none |
| (29) route | W_m bound, i = bm, j = ⌈m(a + τ)⌉ | m(A + aℓ − b·log\|X\|²) + τmℓ ≤ mA + jℓ − i·log\|X\|², since ℓ ≥ 0; E = E′_28 + e_26·deg Δ | true | none |

## Unresolved

1. **The base roadmap EntireCurvesAndGeneralType is not available as a supplier.** It is cited in every layer: §§3.1(b), 3.2(c), 3.3(d), 4.1–4.6 and 6.1–6.2. It is not on main, not in an open roadmap pull request and not in the merge order. On the board it is only a target and a design under review with changes requested (REV-DESIGN-EntireCurvesAndGeneralType, verdict needs_changes), whose design text is not on the board. So none of its section citations could be checked against a head.
   - `roadmaps resolve` reports exactly this lead: "EntireCurvesAndGeneralType §3.1: no roadmap EntireCurvesAndGeneralType on main or in an open pull request".
   - The dependency check does not flag it (0 problems), presumably because the roadmap is absent from the order.
   - I kept the citations as the package has them. The alternative was to move about twenty sections of the base down into this roadmap. That would re-plan the base, which the principles forbid. It would also duplicate EntireCurvesAndGeneralTypePartII, which is already an open pull request citing the base in the same way.
   - The worker or a maintainer should decide whether this pull request waits for the base. Every review of the package recorded the same point for the human reviewers.
2. **(15) is kept** as the w = 0 case of (16) and a corollary of SingularHermitianMetricsAndL2Methods §3.8 with (13). See above; this is not a duplication of the supplier.
3. **Ownership against the open pull requests** was checked through `roadmaps grep` over all 411 open heads and main, by the objects listed above. I read the hits, not every open roadmap in full.

No suspicious instructions were found in the material read.


Pull request: #7264 (roadmap/entire-curves-and-general-type-part-iii at f522cb6)
