# PORT-NormalizedLinksAndModelFunctions

- Branch: `roadmap/normalized-links-and-model-functions`, from `main` at `0898baf`.
- Head commit: `8241663f788be0a2e99016cefc3b36f388eb7f22`
  (`NormalizedLinksAndModelFunctions: roadmap (README, Suggested.lean, metadata)`).
- Folder: `TauCetiRoadmap/NormalizedLinksAndModelFunctions/{README.md,Suggested.lean,metadata.toml}`;
  nothing outside it is touched.
- Build (`lake build TauCetiRoadmap.NormalizedLinksAndModelFunctions.Suggested`):
  `Build completed successfully (18239 jobs).` with 9 warnings, all "declaration uses `sorry`"
  (lines 138, 145, 185, 191, 198, 208, 247, 268, 295, one per theorem); no error, no other warning.
- Gate: `gate NormalizedLinksAndModelFunctions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`), full output:

      depcheck: 46 roadmaps, 172 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The roadmap stands at line 461 of the merge order, after its
  last open supplier ConeComplexesAndSubdivisions (line 459).
- `roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

Adds a roadmap for the spaces of real valuations and seminorms that control birational
modifications of a scheme inside a closed subset `Z`. For a locally Noetherian scheme `X` it builds
the space `X^ℶ` of centred seminorms (a point of `X` and a multiplicative seminorm on its local ring,
bounded by one and below one exactly on the maximal ideal), with centre, support, functoriality, the
scaling action and the values of coherent ideals; the punctured tube `T(X, Z)` and the normalized
link `NL(X, Z)`; generic fibres of models over a complete discrete valuation ring as slices of a
punctured tube, so that Thuillier's trivially valued spaces, Fantini's normalized spaces, de
Felipe's links and the Berkovich generic fibres of Mustaţă–Nicaise and Boucksom–Favre–Jonsson are
one construction; divisorial points and the integral-closure criterion on the punctured tube;
density of functions of ideals, of flag ideals and of model functions in every residue
characteristic; and dual complexes of strict normal crossings divisors on Noetherian schemes, the
skeleton of a pair with its retraction, log resolutions of a pair and the limit theorems
(Jonsson–Mustaţă, Boucksom–de Fernex–Favre–Urbinati, Boucksom–Favre–Jonsson). These spaces are the
common input of valuative multiplier ideals, weight functions and the Kontsevich–Soibelman
skeleton, and non-archimedean pluripotential theory, and no roadmap plans them: the roadmap
imports the Berkovich spectrum and analytification from TropicalAndBerkovichArithmetic, integral
closure from IntegralClosureOfIdealsAndReductionsPartII, monomial valuations from
LocalUniformization, principalization from ResolutionOfSingularitiesCharacteristicZero and cone
complexes from ConeComplexesAndSubdivisions. `Suggested.lean` states the nine headline theorems
that are statable at the pins (compactness and Hausdorffness of `X^ℶ` and of normalized links, the
slice homeomorphism, invariance of the punctured tube under proper modifications, the
integral-closure criterion, and the two density theorems), and its docstring names those that are
not (everything needing `X^an`, strict normal crossings divisors, log resolutions or monomial
valuations).

AI assistance: Claude (Opus 5.5) performed the port, the mechanical checks and the adversarial
pass recorded in the port report.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

## Roadmaps this one depends on that are still pull requests

- IntegralClosureOfIdealsAndReductionsPartII (merge order line 430): §§5.1, 5.2, 7.1, 7.3, 7.4, 8.1,
  11.2, 12.1, 12.2, 12.7, checked at its head.
- LocalUniformization (line 431): §§1.1, 1.2, 2.2, 2.5, 6.3, checked at its head.
- ConeComplexesAndSubdivisions (line 459): §§1.1–1.3, 3.3, 5.1, checked at its head.

All three are new roadmap folders and stand earlier in the merge order. Every other supplier is on
main: TropicalAndBerkovichArithmetic, SchemeAndStackFoundations, ResolutionOfSingularitiesCharacteristicZero,
ArakelovGeometryAndAbelianHeightsPartII, AdicCoefficientsAndComparisonsPartII,
LocalFieldsRamificationPartII, EtaleCohomologyFoundations. The open revision of
SchemeAndStackFoundations keeps every section this README cites (§§0.20, 0.21, 0.22, 4.11, 4.12,
4.17, checked at its head). `roadmaps overlaps` lists no open pull request that changes this roadmap
or drops an id it cites.

Cited for comparison only, not as suppliers (no `*Needs:*` line, no contract): LogCalabiYauPairs
§§3.1–3.3 (an open new-roadmap pull request by another author, not in the merge order; checked at
its head with `roadmaps show`), and, on main, MultiplierIdealsOfPairsAndPointSeparation §9.10a,
StableReduction §1.4, AdicSpacesPartIII §§R2.3, R2.8, DiamondsAndVStacks §D5.13,
ClassicalAdicEtaleCohomology §2.4, AlgebraicModuliForArithmeticGeometry §7.10.2, ArithmeticDynamics.
The depcheck draws no edge to LogCalabiYauPairs.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: one module docstring,
`import Mathlib` only, nine headline theorems with `sorry`, and only the definitions they need with
real bodies (`kerIdeal` with its proved `kerIdeal.isPrime`, `CentredSeminorm` with its support,
topology and `map`, `absIdeal`, `puncturedTube`, `SameOrbit`, `NormalizedLink`, `slice`,
`IsIntegralOverIdeal`, `idealIntegralClosure`, `FlagIdeal`, `FlagIdeal.eval`). No padding, no sorry'd
data, no `example`, no `set_option`. The only change is the module docstring:

- the "not statable" bullet on strict normal crossings now says "strict normal crossings divisors on
  a scheme (Tau Ceti has only affine normal crossings charts over a field)": the pinned Tau Ceti
  has `TauCeti.SmoothPair.AlgebraicChart` (`TauCeti/AlgebraicGeometry/SmoothPair/AlgebraicChart.lean`,
  line 45), an affine chart over a field, so the former unqualified sentence overstated the gap;
- the model-function bullet adds that on one model `𝒳` the density on `𝒳̂_η` of the functions of
  vertical ideals is the case `𝔞 = (ϖ)` of `exists_approx_log_absIdeal` (2.4 defines `𝒳̂_η` as that
  slice; a model of finite type over a complete discrete valuation ring is Noetherian), so a reader
  sees what part of 4.3 the file already tests.

Signature check: `#check @name` for all 23 declarations was appended to the module, elaborated once
by the build command above, read, and removed (the restored file is byte-identical to the
committed one, rebuilt green afterwards). Every elaborated type matches its README statement and the
recorded signatures: the section variables are only `{X : Scheme}` and `{R} [CommRing R]`; every
hypothesis is an explicit binder (`[CompactSpace X]` for `CentredSeminorm.compactSpace`,
`[IsLocallyNoetherian X]` for `CentredSeminorm.t2Space`, `NormalizedLink.t2Space`,
`exists_homeomorph_slice`, `exists_homeomorph_puncturedTube_of_isProper` and the criterion,
`[IsNoetherian X]` for `NormalizedLink.compactSpace`, `exists_approx_log_absIdeal`,
`FlagIdeal.exists_approx_eval`; `IsClosed Z`, `interior Z = ∅`, `I.support ⊆ Z` in the criterion;
`[IsProper f]` and `IsIso (f ∣_ Zᶜ)` in the invariance theorem). Nothing changed. The anonymous
topology instance is private in the module and could not be named by `#check`; its type mentions only
`X`.

## Supplier replacements and duplication removals

- No supplier replacement and no removal. Every library declaration the README names was checked at
  the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`,
  `Valuation.isPrime_centerIdeal` (`TauCeti/RingTheory/Valuation/Center.lean`, lines 48, 60, 70),
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`,
  line 120), `isProper_blowupToBase` (same file, line 191), `isEffectiveCartier_comap_blowupToBase`
  (`TauCeti/AlgebraicGeometry/Blowup/ExceptionalDivisor.lean`, line 184),
  `TauCeti.AlgebraicGeometry.IsNormalScheme` (`TauCeti/AlgebraicGeometry/Scheme/Normal.lean`, line 84),
  `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`
  (`TauCeti/AlgebraicGeometry/Normalization/Finite.lean`, line 120), Tau Ceti `CartierDivisor`
  (`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`, line 127).
- Neither pin has a kernel ideal of a `MulRingSeminorm`, an integral closure of ideals, a Berkovich
  analytification of a scheme, a strict normal crossings divisor on a scheme, a log resolution or a
  monomial valuation (searched by object; the Tau Ceti hits for "Berkovich" are comments on the adic
  disc and references, and "analytification" in `SmoothPair/AlgebraicChart.lean` is complex-analytic
  context for an affine chart).
- `IsIntegralOverIdeal` and `idealIntegralClosure` repeat, under this roadmap's namespace, the bodies
  of the definitions in IntegralClosureOfIdealsAndReductionsPartII's `Suggested.lean` (checked at its
  head, lines 53 and 60). They stay: the criterion of 3.3 is a headline, a roadmap module is never
  imported, and the fully qualified names differ. Scope and ownership already records the repetition.
- Duplication sweep by object (centred seminorms, punctured tubes, normalized links, flag ideals,
  model functions, divisorial points, dual and cone complexes, skeleta and retractions, log
  resolutions, quasi-monomial valuations, limit theorems) over every README on main and at the 39
  open heads given in the brief: no second owner. Hits read and set aside: TropicalAndBerkovichArithmetic
  (Layer 2 skeleta of curves over algebraically closed nontrivially valued fields; §0.23 limit over
  `ℂ((t))`; §§6.1, 6.4 formal model functions), ArakelovGeometryAndAbelianHeightsPartII (skeleta of
  curves in Arakelov examples), JetSchemesAndArcSpaces and CrystallineCohomology ("log resolution"
  consumed from ResolutionOfSingularitiesCharacteristicZero, or prelog resolutions),
  PadicDifferentialEquationsAndRigidCohomology and AnabelianGeometryAndNonabelianChabauty (rigid
  "punctured tube", a different object), FourDimensionalTorusSurgery ("normalized link" in topology),
  SchubertGeometry ("flag ideal" there is a Schubert ideal), ResolutionOfSingularitiesCharacteristicZero
  §7.7 (principalization, no notion of a log resolution of a pair), WeightedBlowUps and
  ToricWeakFactorization (later in the merge order, nothing of this roadmap's). One comparison added
  to "Compared, not imported": the curve skeleta of TropicalAndBerkovichArithmetic §§2.1, 2.7, 2.11,
  another setting than 5.4; the §0.23 sentence was made precise (it is the inverse-limit description
  over `ℂ((t))` that is the case of 5.6, not the hybrid spaces themselves).

## Review remarks applied and other fixes an upstream reviewer would flag

From the accepted review (REV-PKG~2), whose remarks were not yet in the package:

- C02 (route of 4.3, separation): "`log|𝔪_ξ|` if the centres differ" now names the right centre:
  "let `ζ` be one of them whose closure does not contain the other and `𝔍` the ideal of that closure,
  a vertical ideal as `ζ ∈ 𝒳_k`; then `log|𝔍| < 0` at the point centred at `ζ` and `log|𝔍| = 0` at the
  other, as in 1.6". Recomputed on the review's instance below.
- N01: "Th Propositions 1.5" → "Th Proposition 1.5" in the locator list of 2.1.
- C01 (docstring locators of three theorems) was already applied in the package (the docstrings
  cite Fa (2.17), (2.26), Th proof of Proposition et Définition 1.3, dF Lemmas 2.5, 2.6,
  Proposition 2.9, and README sections).

Other fixes:

- Summary: the package's opening ran to 644 words; it is now 509 (the brief's ceiling for a long
  roadmap is about 500). Same objects, the same four headline statements with the same hypotheses,
  the same five neighbours and layer guide; nothing added. "Support" is now defined there (the point
  of `X` given by the prime `{p = 0}` of `𝒪_{X,ζ}`), since the punctured tube is defined through it.
  A stray line break in the layer guide is gone.
- 1.6, third Check: "JM's `Val_X` for `X` integral" → "for `X` integral and separated". JM's
  `Val_X` is defined for separated `X`; on a non-separated integral `X` a valuation with two centres
  gives two points of `s⁻¹(generic point)` (line with doubled origin, `ord₀` at the two origins).
- Rewrapped three over-long lines of 4.2 and 4.3 (text unchanged).

The README order was already the required one (Summary, Conventions, Layers 1–5 with Examples and
Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no
section moved. The README has no section tags.

## Adversarial mathematics pass

Values computed by hand on each instance. `x_r = (0, r^{ord₀})` on `𝔸¹_k = Spec k[u]`.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions: scaling | `x_r`, `t > 0` | `(r^{ord₀})^t = (r^t)^{ord₀}`, so `x_r^t = x_{r^t}`; `v_{x_r}(u) = −log r`; `x_{1/e}`: `v(u) = 1` | holds |
| Conventions: DVR normalization | `xy = ϖ`, monomial point `(1/2, 1/2)` | `|x| = |y| = e^{−1/2}`, `|ϖ| = e^{−1/2}·e^{−1/2} = e⁻¹`, `log|ϖ|⁻¹ = 1` | holds |
| Conventions: `φ_D` sign | `D = div(z)`; `D = 𝒳_k = div(ϖ)` | `𝒪(D) = z⁻¹𝒪`, `log|z⁻¹| = v(z)`; `φ_{𝒳_k} = v(ϖ) = 1 = log|ϖ⁻¹|` | effective ⇒ `φ ≥ 0`, as stated |
| Conventions: components of `D_J` | `D_J` regular, disconnected | Noetherian regular ⇒ local rings domains ⇒ components disjoint; connected ⇒ irreducible | holds |
| 1.1 `M₁(A)` nonempty iff `A ≠ 0` | `A = 0`; `A = 𝔽₂` | `p(1) = p(0) = 0 ≠ 1`, empty; `𝔽₂`: the one point `p(0) = 0, p(1) = 1` | holds |
| 1.1 non-archimedean | binomial bound; `|·|₂` on `ℤ` | `p(a+b)ⁿ ≤ (n+1)·max(p(a),p(b))ⁿ`, `(n+1)^{1/n} → 1`; `|1+1|₂ = 1/2 ≤ 1` | holds for every `p ≤ 1` |
| 1.1 trivial on `k^×` | `λ ∈ k^×` | `p(λ)p(λ⁻¹) = 1`, both `≤ 1`, so both `= 1` | holds |
| 1.1 localization | `A = ℤ`, `𝔭 = (2)` | image: `p(s) = 1` for odd `s`; contains `|·|₂^t`, `σ((2))`, `σ((0))`; excludes `|·|₃` (`p(3) = 1/3`, `3 ∉ (2)`) | holds; closed as `⋂_{s ∉ 𝔭} {p(s) = 1}` |
| 1.1 Check `ℤ` | archimedean `|·|_∞` | `|2|_∞ = 2 > 1`, not in `M₁(ℤ)` | holds |
| 1.2 compactness, no Noetherian hypothesis (`CentredSeminorm.compactSpace`) | `X` quasi-compact; `X = ∅` | piece `U^ℶ ≅ M₁(𝒪(U))` (restriction injective as `p(a/s) = p(a)`, onto by 1.1), closed in `[0,1]^{𝒪(U)}`; finitely many pieces; `∅` compact | holds |
| 1.2 Check doubled origin | `x_r` at origin 1 and its twin | ideal of origin 2: `v = 0` at `x_r`, `v = −log r > 0` at the twin | separated by `|𝔟|` |
| 1.2 Check infinitely many origins | `σ(η)`, points `x_r` of `Uₙ`, `r → 1` | `r^{ord₀ f} → 1` for `f ≠ 0`, so `x_r → σ(η)`; those points are centred at origin `n`, outside `U_m^ℶ` for `m ≠ n` | no finite union of pieces is a neighbourhood |
| 1.3 centre/support | `𝔸²`, `ξ` generic point of `u = 0`, `ζ = 0` | local ring of `{u = 0}` at `0` is `k[w]_{(w)}`; point `v(u) = ∞`, `v(w) = 1`, `s = ξ`, `c = ζ` | existence holds |
| 1.3 values `{0,1}` | `σ(ξ)`; `p` with values `{0,1}` | `{p < 1} = {p = 0}`, so `c = s`; uniqueness: `p = 0` on `𝔪`, `1` on units | holds |
| 1.4 functoriality | `u ↦ u²`; `Spec k → 𝔸¹` at `0` | `|u|(x_r ∘ f^♯) = |u²|(x_r) = r²`; image of the point is `σ(0)` | holds |
| 1.5 scaling and freeness | `p^t = p`, `t ≠ 1`; `|·|_∞²` on `ℤ` | `p(f)^{t−1} = 1` or `p(f) = 0`, so values in `{0,1}`; `|1+1|² = 4 > 2 = |1|² + |1|²` | fixed points are the `σ(ξ)`; non-archimedean needed |
| 1.6 values of ideals | `(u²,uw)` at `v(u)=1, v(w)=2`; `(u)` on `𝔸¹` | `min(2,3) = 2`; `v((u³,u²w)) = min(3,4) = 3 = 2 + 1`; `v_{x_r} = −log r`, `v_{σ(0)} = ∞`, `v_{σ(η)} = 0` | holds |
| 1.6 separation (`CentredSeminorm.t2Space`) | same centre `ζ`, `|f|(x) < |f|(y)` | `𝔟 = (f) + 𝔪^N`: `v_y(𝔟) = v_y(f) < ∞` once `N·v_y(𝔪) > v_y(f)`, `v_x(𝔟) = min(v_x(f), N·v_x(𝔪)) > v_y(f)`; coherent extension from an affine (open immersions from Noetherian schemes are quasi-compact) | holds for every locally Noetherian `X` |
| 1.7 `i_X` | `𝔸¹`; `ℙ¹`, `|f| = e^{deg f}`; `⊔_ℕ Spec k` | image `{|u| ≤ 1}`; in `1/u`: `|1/u| = e⁻¹ < 1`, centred at `∞`; one point per copy on both sides, bijective, not proper | holds as corrected for finite type |
| 2.1 punctured tube | `Z = ∅`; `Z = X`; `𝔸¹`, `Z = {0}` | `T = ∅`; `T = ∅`; `T = {x_r : 0 < r < 1}`, tube adds `σ(0)` | holds |
| 2.1 completion | `k[u] → k[[u]]`; `σ(η)` | `|Σ aᵢuⁱ| = r^{min{i : aᵢ≠0}}`, uniform continuity from `p ≤ qⁿ` on `Iⁿ`; `σ(η)` has `|u| = 1`, outside the tube | holds |
| 2.2 / `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`, `(1, √2)`; open immersion `𝔸² ∖ {(1,0)} → 𝔸²`; `Z = ∅`; `Z = X` | chart values `(1, √2 − 1)`, centre the chart origin; points centred at `(1,0)` missed; both tubes empty twice; `T(X′, f⁻¹Z)` is the full preimage of `T(X, Z)`, `(f^ℶ)⁻¹(U^ℶ) = (f⁻¹U)^ℶ` compact | holds; properness needed |
| 2.3 slices / `exists_homeomorph_slice` | `𝔸¹`, `(u)`, `(u²)`; `𝔸²`, `𝔪`, `(u, w²)`; `𝔞 = ⊤`, `⊥` | `x_{1/e}`, `x_{e^{−1/2}}`; `(2,1) ↦ (1, 1/2)`: `min(1, 1) = 1`, value `1/2` on `𝔪`; `|⊤| = 1 ≠ e⁻¹`, slice empty, support `∅`, `T = ∅`; `|⊥| = 0`, slice empty, `T(X, X) = ∅` | holds |
| 2.3 injectivity of slice → link | `y = x^t`, both in `S_𝔞` | `v_y(𝔞) = t·v_x(𝔞) = t = 1` | injective |
| 2.3 partial slices | `𝔸²`, `Z = {0}`, `t = u`; `𝔸¹`, `t = u` | point with support `u = 0` has `|u| = 0`, excluded since `V(u) ≠ Z`; `V(u) = Z`, all of `NL` | holds |
| 2.3 specialization | `uw = 0`, `Z = V(u)` | `Z ∩ (X ∖ Z)‾` = origin | holds |
| 2.3 compactness / `NormalizedLink.compactSpace`; `NormalizedLink.t2Space` | `X` Noetherian, `Z` closed | slice of `vanishingIdeal Z` closed in compact Hausdorff `X^ℶ`; Hausdorff via the slice | holds |
| 2.4 generic fibres | `Spec R[x]`; `xy = ϖ`; `𝔸¹_K` as its own model | Gauss point; annulus `e⁻¹ ≤ |x| ≤ 1`, node for `e⁻¹ < |x| < 1` (`|y| = e⁻¹/|x| < 1`); `𝔸¹_K` is flat, normal, of finite type over `R` (`K = R[1/ϖ]`), special fibre empty, `𝒳̂_η = ∅` | holds |
| 2.5 link at infinity | `ℙ¹`, `Z = {∞}` | `|u| = e^t > 1`, `|f| = |u|^{deg f}` (dominant term); `|1/u| = e^{−t} < 1` at `∞`; with `e^{−t·deg}`: `|1/u| = e^t > 1`, not bounded | holds; sign pinned |
| 2.6 map `π` | lexicographic `ν(u) = (1,0)`, `ν(w) = (0,1)`; monomial `(1, √2)` | `ν₁ = ord_u` centred at generic point of `u = 0`, `j = 2`, `π(ν) = ord_w` on `𝒪/(u)`, `ν(𝔪) = min(∞, 1) = 1`; `j = 1` | holds |
| 3.1 divisorial points | blown-up node; trivial point; normality only at `ξ_E` | `ord_E(x) = ord_E(y) = 1`, `ord_E(ϖ) = 2`, `v(x) = 1/2`; `σ` excluded by `|ϖ| = e⁻¹`; `A[t]/(πt − 1) = F`, local ring `F[t]_{(t − 1/π)}` a DVR | holds |
| 3.2 vertical fractional ideals | `(x, ϖ)` on `Spec R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; blow-up: `ord_E(x) = ord_E(ϖ) = 1`, `N_E = 1`, value `−1` at `x_E`; `log|ϖ⁻¹| = 1 = φ_{𝒳_k}` | holds |
| 3.3 criterion (Lean) | `(u²,w²)`, `(uw)`, `(u)`; `uw = 0`, `Z = V(u)`; `Z = ∅`; `⊔_ℕ 𝔸²` | `a + b ≥ 2 min(a,b)`, `(uw)² ∈ I²`; `1 < 2` at `(1,1)`; `Z = V(u)` has interior (`w`-axis minus origin), excluded, and there the converse fails; `I = 𝒪`, both sides true; a finite test misses a plane | holds in both directions; hypotheses needed where stated |
| 3.3 minimal primes off `Z` | `P` minimal prime of `𝒪(U)` in `Z` | component `V(P)` contains a nonempty open of `U` (finitely many components), so `interior Z ≠ ∅` | nowhere density used exactly here |
| 4.1 / `exists_approx_log_absIdeal` | `𝔸¹`, `(u)`; `𝔸²`, `𝔪`; `(w)` without `V ⊆ Z`; empty slice | span `ℚ` (`log|uⁿ| = −n`); `max(−a, −b) = −1`; `v(w) = ∞` at support `w = 0`, `log = −∞`; `n = 0` | holds; `V(𝔟) ⊆ Z` needed for finiteness |
| 4.1 lattice identity | `φ = log|𝔟| − log|𝔠|`, `ψ = log|𝔟′| − log|𝔠′|` | `log|𝔟𝔠′ + 𝔟′𝔠| − log|𝔠𝔠′| = max(φ, ψ)` | holds |
| 4.2 / `FlagIdeal.eval`, `FlagIdeal.exists_approx_eval` | `𝔟 + (ϖ)`; constant; `t = 2`, `t = 1/2`; junk values | `𝔞₀ = 𝔟`, `𝔞_λ = 𝒪` (`λ ≤ −1`), `0` (`λ > 0`): `max(log|𝔟|, −1)`; `𝔞_λ = 𝒪` (`λ ≤ 1`): `log e = 1`; `max(log|𝔟|, −2)`; `½·φ_{𝔟² + (ϖ)}`; the `iSup` over `ℤ` is bounded by `e^m` (`eventually_bot`) and positive (`eventually_top`, `|⊤| = 1`) | holds; no junk `iSup` or `log 0` |
| 4.3 route, separation (C02) | `Spec R[x]`: Gauss point `x₀` (centre `ξ`), `y` with `|x| = e^{−1/2}` (centre `ζ = (x, ϖ)`) | old: `log|(ϖ)| = −1` at both; new: `{ζ}‾ = {ζ} ∌ ξ`, `𝔍 = (x, ϖ)`: `log|𝔍|(y) = max(−1/2, −1) = −1/2 < 0`, `log|𝔍|(x₀) = 0` | repaired |
| 4.3 model functions | blown-up node; `ℙ¹_R` blown up at `(x, ϖ)` | `φ_{𝒳_k}(x_E) = 0 + 0 + 2·½ = 1`; `div(x) = E₁ + E`, value `½ = v(x)`; `φ_{−E}`: `−1` at `x_E`, `0` at the Gauss point | holds |
| 4.3 docstring remark | `𝒳` proper model, `𝔞 = (ϖ)` | `𝒳` of finite type over Noetherian `R` is Noetherian; `S_{(ϖ)} = 𝒳̂_η` (2.4); `V(𝔟) ⊆ 𝒳_k` is verticality | the case of `exists_approx_log_absIdeal` as stated |
| 4.4 divisorial density | `Spec K`; `ℙ¹_k` trivially valued | one point `x_E` of `Spec R`; `e^{−t·ord_p} → σ(p)` as `t → ∞` | holds |
| 5.1 incidence complex | chain `1–2–3` in orders `1<2<3`, `2<1<3` | first: vertex `2 = d₀(1→2) = d₁(2→3)`; second: `2 = d₁` of both edges, `1`, `3` only `d₀`; realizations both a segment | order dependence holds |
| 5.1 two curves meeting twice | `Δ(D)` | two vertices, two edges: circle, not simplicial | holds |
| 5.2 monomial points | `V(uw)`: `(1,√2)`, `(1,0)`, `(1,2)`; annulus | `v(u+w) = 1`; `v(u+w) = min(1, 0) = 0` (unit at generic point of `u = 0`); weights `(1,1)` then `1`, `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; `α₁ + α₂ = v(ϖ) = 1` | holds |
| 5.3 retraction | coordinates `(u, w − u)`, weights `(1,2)`; two axes, `D = V(u − 1)` | `v(w) = min(2, 1) = 1`, `ρ(x) = Mon(1,1)`, `1 < 2` on `w − u`, monomials agree; `ρ(x_t) = σ(η₁)`, `ρ(y_t) = σ(η₂)`, common limit `σ(O)` | `≤` direction; disjoint components needed |
| 5.4 skeleta of models | `ℙ¹_R` blown up at a rational point | `b = (1,1)`, `p_𝒳`: `v(x) = a`, `v(y) = 1 − a` since `v(xy) = v(ϖ) = 1` | holds |
| 5.5 log resolutions | star subdivision at `0 ∈ V(uw)`, `a = (1,1)`; `I_N = xy(x,y)`; `𝔞 = 0` | `a_E = ord_E(uw) = 2 = 1 + 1`; `w₁ + w₂ + min(w₁,w₂) = 3/2 ≠ 1` at `(½,½)`; `0·𝒪_Y` invertible nowhere | holds |
| 5.6 limit theorem | dimension one; `𝔸²`, `𝔪`, `(1, √2)`; `Z = ∅` | slice one point; `ρ_π(ν) = ord_E`, `ord_E(w) = 1 ≤ √2`; both sides empty | holds |
| 5.7 valuation space | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | trivial valuation only, no divisorial; star of rays `t·ord_p`; value group `ℤ`, residue field `ℚ`: `1 + 0 < 2`, not quasi-monomial | holds as corrected |
| Summary (rewritten) | each headline against its layer | NL statements = 2.2–2.3; criterion = 3.3; densities = 4.1–4.3; limit = 5.6, same hypotheses | no claim added |
| Scope: §0.23 comparison | BFJ16 instance of 5.6 with `R = ℂ[[t]]` | `𝒳` of finite type over `ℂ[[t]]`: Noetherian quasi-excellent `ℚ`-scheme, `𝒳_K` regular and dense, `𝔞 = (ϖ)` | the inverse-limit statement is a case of 5.6 |

## Unresolved

- The three questions the accepted review left to the human reviewers stand: LogCalabiYauPairs
  (open, not in the merge order) and 5.1–5.2, 5.5 here both state dual complexes, cone complexes,
  monomial valuations and blow-ups of strata, at different generalities, with the comparison in Scope
  and ownership and in Checks of 5.1 and 5.2; the proposed names NormalizedLinksAndModelFunctionsPartII
  (exists nowhere) and ToroidalEmbeddings (a board package at the design stage, now in the merge order
  at line 460, without a README); eleven sources are recorded as `operator-local` and ZS2 as
  `uncertified`, cited for scope only.
- Ownership against open pull requests: checked by grep over the 39 open heads the brief gives and
  every README on main, by `roadmaps overlaps` and `roadmaps resolve` (all 400 open heads), and by
  `roadmaps show` for LogCalabiYauPairs. Open heads outside the 39 were not read in full.
- No untrusted text asked for any action; nothing suspicious to quote.


Pull request: #4796 (roadmap/normalized-links-and-model-functions at 8241663)
