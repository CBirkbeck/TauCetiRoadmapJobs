# PORT-MeanCurvatureFlowDictionary

- **Branch:** `roadmap/mean-curvature-flow-dictionary`, created from `63b1f1c`.
- **Head commit:** `1db36b6a2` "MeanCurvatureFlowDictionary: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/MeanCurvatureFlowDictionary/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing outside it changed.

## Build

`lake build TauCetiRoadmap.MeanCurvatureFlowDictionary.Suggested`:

    Build completed successfully (11528 jobs).

8 warnings, all `declaration uses 'sorry'` (the eight theorems, lines 121, 139, 151, 159, 169, 178, 233 and 250). There are no errors and no other warnings. After the build only `README.md` changed (one line rewrapped in the Conventions).

## Gate

    gate MeanCurvatureFlowDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 26 roadmaps, 112 edges, 0 problem(s)

The output has no UPWARD, CYCLE or `moved:` line. Every supplier is on main: RiemannianGeometry, Varifolds, GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary and CalibratedGeometry. None of them is on the never-cite list. `roadmaps resolve` on the ported README reports no unknown cross-roadmap citation and no unknown Lean name.

## Draft pull request body

This roadmap builds the vocabulary in which research on mean curvature flow states its theorems, each notion in the generality those theorems need and with the elementary facts and computed examples that pin every convention: smooth mean curvature flows of immersions in a Riemannian manifold (with the unaveraged mean curvature vector, and Lagrangian flows in ℂⁿ), parabolic similarities, rescaled flows and ancient, eternal and immortal flows, the Gaussian area of a measure and the Colding–Minicozzi entropy, shrinkers, the shrinking sphere, generalized cylinders, expanders and translators, integral Brakke flows with their support, regular, singular and cylindrical points, convergence, tangent flows, blowdowns, Gaussian density and the unit-regular and cyclic classes, weak set flows, the level set flow, outer and inner flows and fattening, and mean-convex, uniformly two-convex and α-Andrews domains, standard caps, strong necks and the flows with surgery of Haslhofer–Kleiner and Daniels-Holgate. Its headline statements are that finite entropy is equivalent to bounded area ratios (with explicit constants both ways), that S^j(r) × ℝⁿ⁻ʲ is a shrinker exactly when r² = 2j and has the entropy of S^j, that the shrinking sphere continued by 0 is a unit-regular cyclic integral Brakke flow whose only singular point is spherical, and that the closed ball and the solid cylinder have the noncollapsing constants α ≤ n, β ≤ 2/n and α ≤ n − 1, β ≤ 1/(n − 1). No roadmap or library defines these objects, and roadmaps on generic flows, flows from cones, Lagrangian translators, ancient solutions and flows with surgery need one set of definitions, with sign, normalisation and dimension witnesses, to state their theorems; the deep theorems of the field (monotonicity, compactness, regularity, existence) are left to them. It consumes Varifolds, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary, GeometricMeasureTheory and CalibratedGeometry, and Tau Ceti's Euclidean varifolds, immersion geometry and boundary geometry.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the acceptance-test form:

- it states the eight headline theorems of the summary's statements 1, 2 and 4, with the seven simple definitions they need, each with a real body;
- it has no sorry'd data, no `set_option` and no padding;
- its imports are individual Mathlib and Tau Ceti modules, and every one exists and is built at this worktree's pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`);
- the module docstring names the not-statable headline, statement 3 (the shrinking sphere as an integral Brakke flow), and what it lacks: the pinned Tau Ceti has Euclidean varifolds, weights, first variation, generalized boundary measure and generalized mean curvature, but no integral-varifold predicate. I re-checked this at the pin: under `Geometry/MeasureTheory/Varifold` the only integer-multiplicity object is `IsIntegerRectifiable.toVarifold`, which is for currents.

The only change to the file is the docstring locator of `IsSelfShrinker` (C03 below).

## Supplier replacements and duplication removals

There are none. The duplication sweep went by object over main, over the 321 open roadmap pull-request heads (`roadmaps grep`) and over the board's package index. It covered self-shrinkers and self-expanders, Brakke flows, level set and weak set flows, mean-convex, α-Andrews and noncollapsed domains, the entropy, generalized cylinders, translators, standard caps, necks and surgery, the Gaussian density and the Gaussian area. Results:

- **Main.** No roadmap defines any of these objects:
  - Varifolds lists Brakke flows among its consumers and outside its scope;
  - SingularRicciFlows puts mean curvature flow outside its scope;
  - HamiltonJacobiAndConservationLaws puts level-set mean curvature flow outside its scope;
  - RiemannianGeometry has curve-shortening flow only, which 1.1 and 2.5 cite as the case n = 1.
- **Pinned libraries.** Tau Ceti has no mean curvature flow object; its `TauCeti.heatKernel` uses the ambient normalisation, as the Conventions say. Mathlib has none of these objects either.
- **Open pull requests.** The only overlap is the Gaussian area of a measure. The open revision of Varifolds (the head that also carries GeometricCurrents, MinimalSurfaces and others) adds `### 6.3b Gaussian area`, with the same factor, scaling law, radial form and bound, for k ≥ 1. That is a revision of a roadmap on main, so it is not a supplier: 1.5 keeps the statement, including k = 0, and "Scope and ownership" says that the subject belongs to Varifolds Layer 6. I moved the sentence saying so out of 1.5 into Scope, its only place.

Nothing else is shared. MinimalSurfaces, in the open pull request and as a board package, defines none of these objects. The other hits (AffineMorseLefschetz, AmenableGroups, SchemeAndStackFoundations, the Gaussian densities of probability roadmaps) are unrelated meanings of the same words.

**Ownership against open work** was checked against every open roadmap pull-request head through `roadmaps grep`. That covers all 28 checkouts the brief lists, none of which is on this subject. This roadmap owns the thirty sections it states, because no other roadmap states them.

## Review remarks applied

The accepted review (REV-PKG~2) left three small corrections.

- **C01** (translate of a shrinker, 2.1) was already applied in the package by the second red-team repair. It is present: "A translate Σ + v of a self-shrinker Σ is a self-shrinker exactly when …".
- **C02** (the interval of a tangent flow, 3.5) was already applied the same way. It is present: "taken on ℝ when t₀ is interior to I and on (−∞, 0] when t₀ = max I".
- **C03** (Colding–Minicozzi (0.3) cited for the shrinker equation) is applied here. I checked it in arXiv 0908.3788v1:
  - (0.3) on printed page 3 is `M_t = √(−t) M_{−1}`;
  - (2.1) on printed page 11 is `H = ⟨x, n⟩/2`;
  - Lemma 2.2 on the same page is the equivalence of the two for a flow by mean curvature.

  2.1 now cites "Colding–Minicozzi (2.1), with Lemma 2.2 for the form (0.3)", and the first API bullet of 2.1 cites Lemma 2.2 for the flow form, noting that it is for hypersurfaces. The docstring of `IsSelfShrinker` was changed the same way. The manifest's entry for Target 2.1 (`sources.toml`) is not part of the roadmap folder, so the port could not extend it.

The review's question for the human reviewers stands: which of 1.5 here and Varifolds 6.3b keeps the Gaussian area once the Varifolds revision reaches main.

## Upstream-reviewer fixes to the README

1. **Opening overview rewritten** in the required shape, adding no claim. It says what the roadmap builds, with its standing conventions: unaveraged mean curvature vector, measures read in the dimension of the flow, and the deep theorems outside the roadmap. It keeps the four headline statements unchanged, places the roadmap by its four nearest neighbours (Tau Ceti with RiemannianGeometry, Varifolds, RiemannianManifoldsWithConvexBoundary, GeometricMeasureTheory) with one clause each, and gives one line per layer. Removed from the overview:
   - ownership bookkeeping ("the Gaussian area … whose subject belongs to Varifolds Layer 6, is stated in Layer 1 below");
   - the time-relative "already carries";
   - the duplicated object list.
2. **1.5:** the ownership sentence is reduced to the mathematical fact "The dimension k = 0, with factor 1, is included: 1.4 uses it for λ(S⁰)". The ownership remark stays in "Scope and ownership", which now reads "including the dimension k = 0, whose subject belongs to Varifolds Layer 6 …, a layer that reads measures in dimensions 1 ≤ k ≤ N".
3. **Downstream consumers:** "No roadmap consumes these definitions yet" (time-relative) became "Varifolds names Brakke flows among the consumers of its layers. The results of the papers named below are stated in this vocabulary, and a roadmap on them uses the sections listed".
4. **Layer 5 Dependencies:** dropped the bullet "No supplier beyond Layer 1; the comparison principle and the existence theory are outside this roadmap". The bullet was inaccurate, since the layer also uses 2.2 for Checks. It was also a negation inside a Dependencies block, and the scope statement is already in "Scope and ownership".
5. **Scope:** "No other roadmap on main defines any of these, and the pinned Mathlib and Tau Ceti have none of them" became "Mathlib and Tau Ceti at the pins have none of them". The claim about other roadmaps would turn false when the Varifolds revision merges, and "on main" is bookkeeping.
6. **Conventions:** rejoined a broken line in "Spaces and dimensions". This is form only.

## Signatures (`#check @name`)

I put `#check @name` for all 15 declarations into one scratch copy of the file and elaborated it once (exit 0), then compared each elaborated type with its README statement. Every needed binder is in the declaration's own signature:

- `isSelfShrinker_iff_of_range_subset_generalizedCylinder`: `1 ≤ j`, `j ≤ n`, `0 < r`, `[Nonempty M]`, `finrank E = n`, smoothness and the induced-metric hypothesis, `range f ⊆ generalizedCylinder n j r`;
- `entropy_generalizedCylinder`: `1 ≤ j ≤ n`, `0 < r`;
- the four entropy theorems: Borel measures on `ℝ^N` read in dimension n, `0 < R`;
- the two noncollapsing theorems: `2 ≤ n`, `IsLocalRiemannianIsometry`, `Topology.IsEmbedding`, the range hypothesis, every real α and β, and the casts `↑n - 1` taken in ℝ;
- the definitions `IsSelfShrinker`, `IsMeanConvex`, `IsUniformlyTwoConvex` and `IsAndrewsIn` keep the manifold instances their bodies use.

Nothing changed: the types are those of `scratch/signatures.md`.

A second scratch file checked the cited library names, `#check @…` for each. All the Mathlib names and the Tau Ceti names in built modules elaborate. The Tau Ceti names whose modules have no built object file at the pin were confirmed in the pinned source by file and namespace:
- `Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature`, `Euclidean.grassmannian`;
- `TauCeti.VarifoldTendsto`, `TauCeti.boundaryPrincipalCurvatures_closedBall`, `TauCeti.boundaryMeanCurvature_closedBall`, `TauCeti.scalarRegularSublevelMetric`, `TauCeti.Manifold.parabolicRescale`, `TauCeti.Manifold.curveCurvatureVector`, `TauCeti.imInnerSymplecticForm`.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, unaveraged H⃗ | unit sphere Sⁿ; sphere of radius R | `tr B = −n x`; `r r′ = −n` gives `r² = R² − 2nt`; averaged gives `r r′ = −1`, `R² − 2t` | holds | none |
| Conventions, D_(X₀,λ) on measures | H¹⌞S¹ under D₂ | push-forward has mass 2π; `λⁿ` factor gives 4π = H¹(circle of radius 2) | holds | none |
| Conventions, domain flow | `ρ = R² − 2nt − |x|²` in ℝⁿ⁺¹ | `∂_tρ = −2n`; `∇ρ/|∇ρ| = −x/|x|`, `div = −n/|x|`, `|∇ρ|·div = −2n`; `H = n/|x|` | holds | none |
| 1.1 grim reaper | `y = t − log cos x` | normal `(−sin x, cos x)`; speed `cos x`; curvature `sec²x/sec³x = cos x` | holds | none |
| 1.2 rescaled flows | `y = e^(τ/2)x`, `t = −e^(−τ)`; `y = e^(−τ/2)x`, `t = e^τ` | velocity `y/2 + e^(−τ/2)∂_t x`, normal part `H⃗ + y^⊥/2`; forward `H⃗ − y^⊥/2`; domains `τ > −log T`, `τ < log T` | holds | none |
| 1.4 entropy of S⁰, S¹, S² | two points ±1; `Sⁿ(√(2n))` at (0, 1) | `e^(−(x₀−1)²/4t₀) + e^(−(x₀+1)²/4t₀) < 2`, → 2 as `t₀ → ∞`; n = 1: `√(2π/e) ≈ 1.520`; n = 2: `4/e ≈ 1.472` | holds | none |
| 1.5 radial form and area-ratio bound | substitution `s = e^(−ρ²/4t₀)`, `u = ρ²/4t₀` | `∫₀^∞ ρᵏ(ρ/2t₀)e^(−ρ²/4t₀)dρ = (4t₀)^(k/2)Γ(k/2+1)`, so the bound is `Λ/ω_k`; circle `√π u e^(−u²/4)`, maximum `√(2π/e)` at u = √2 | holds | none |
| 2.1 shrinker equation against CM (2.1) | sphere of radius r about c; torus `S¹(√2)²` | `H = ⟨x,n⟩/2` with `H⃗ = −Hn` gives `H⃗ = −x^⊥/2`; `−n/r + (r + ⟨c,ν⟩)/2 = 0` for all ν iff c = 0, r² = 2n; torus `H⃗ = −x/2`, `x^⊥ = x` | holds | locator (C03) |
| 2.3 cylinders (headline 2) | j = n; j = 1, n = 2; Lean index set | `(−j/r² + 1/2)y = 0` with `|y| = r > 0` iff r² = 2j; `{i ≤ j}` has j + 1 ≤ n + 1 elements; the Euclidean factor contributes exactly 1 | holds | none |
| 2.4 no sphere is an expander | sphere about c | `−n/r = (r + ⟨c,ν⟩)/2` for all ν forces c = 0, then `−n/r = r/2 < 0 < r/2`, impossible | holds | none |
| 3.1 Checks | static unit circle; plane vanishing at 0; sphere continued by 0, n = 1 | `0 ≤ −2π(t₂ − t₁)` fails; `−∫_P f(t₁) ≤ ∫_P f(0) − ∫_P f(t₁)`; `|H⃗|²μ_t = n²|Sⁿ|r^(n−2)`, for n = 1 `∝ (T − t)^(−1/2)`, integrable | holds | none |
| 3.2 parallel planes | `μ₀ = Hⁿ⌞(P ∪ Q)`, then P | inequality from t₁ = 0 reduces to `−∫_Q f(0) ≤ 0` | holds | none |
| 3.5 similarity identity | `D_(P(X₀),μ) ∘ P` | `(μλR(x − x₀), μ²λ²(t − t₀)) = R ∘ D_(X₀,λμ)` | holds | none |
| 4.1 (headline 1) | n = 0; N = 0; plane through y; ball `B_R(y)` | kernel `≥ e^(−1/4)` on `B_R(y)` gives `μ(B_R) ≤ (4π)^(n/2)Rⁿe^(1/4)λ`; ω₀ = 1; on ℝ⁰ both sides force μ ∈ {0} or fail together; plane: ratio ω_n, λ = 1 | holds | none |
| 4.2 off-support bound | `u = ρ²/4r²` | `(4πr²)^(−n/2)Λ(4r²)^(n/2)∫_(ε²/4r²)^∞ u^(n/2)e^(−u)du = Λπ^(−n/2)∫… → 0` | holds | none |
| 4.3 density at extinction | `v_n` with Wendel and Stirling at x = n/2 | `v_n = 2√π(n/2e)^(n/2)/Γ((n+1)/2)`; v₁ = `√(2π/e)`; `v_n ≥ √2 e^(−1/(6n)) ≥ √2·0.846 ≈ 1.197 > 1` | holds | none |
| 5.2 static sphere | sphere `√(1.21 − 2nt)` | radius 1.1 at t = 0 misses Sⁿ; equals 1 at `t = 0.21/(2n)` | holds | none |
| 5.3 sphere and hyperplane | q ≠ 0; centre q = 0 for t ≠ T; distance d from P | initial radius `√(|q|² + 2nt) ≠ R` unless `|q|² = R² − 2nt`; `|√(|c|² + 2nt) − R| > |c|` for small c; `s² + 2nt < (s + d)²` iff `2nt < 2sd + d²` | holds | none |
| 5.4 ball | 𝓕 from B̄, 𝓕′ from {|x| ≥ 1} | centred spheres of radius `√(|q|² + 2nt)` exclude `|q| > r(t)` from 𝓕 and `|q| < r(t)` from 𝓕′; at q = 0 for 2nt > 1, `√(|c|² + 2nt) > 1 + |c|` | holds | none |
| 6.1, 6.2 (headline 4) | ball; cylinder `B̄ⁿ × ℝ`; α ≤ 0; Lean filter `n ≤ i + 2` | ball: λ_i = 1, H = n, `2 ≥ βn`; inner radius `α/n ≤ 1` iff α ≤ n; cylinder: curvatures (0, 1, …, 1), H = n − 1, `1 ≥ β(n − 1)`, inner radius `α/(n − 1) ≤ 1`; α = 0 gives `{p}`, α < 0 gives ∅; the filter picks indices n − 2 and n − 1, the two smallest of the decreasing list | holds | none |
| 6.3 neck model | `S^(N−2)(r) × ℝ` | `r r′ = −(N − 2)`, `r² = 1 − 2(N − 2)τ`, H = (N − 2)/s | holds | none |
| 6.4 ranges of **α** | ball of radius R, N = 3, 4 | `N − 2 < N − 1`; `1/(N − 2) ≤ 2/(N − 1)` iff N ≥ 3 (N = 3: 1 ≤ 1) | holds | none |

## Unresolved

- **Gaussian area ownership (human decision).** 1.5 here and Varifolds 6.3b in the open Varifolds revision state the same Gaussian area for k ≥ 1. Whichever reaches main second should cite the other; 1.5 adds k = 0. This roadmap cannot cite the revision now.
- **Manifest.** `sources.toml` is not ported (the roadmap folder holds only the three files). The C03 extension of its Target 2.1 entry is left to the package's manifest.
- **Form.** Fourteen README lines run past 102 characters, inherited from the package. They are not rewrapped, which is form only.
- **Suspicious text.** None found in the reviews, reports, other roadmaps or the fetched paper.


Pull request: #6329 (roadmap/mean-curvature-flow-dictionary at 1db36b6)
