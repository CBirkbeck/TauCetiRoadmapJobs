# PORT-IntegralClosureOfIdealsAndReductionsPartII

- **Branch:** `roadmap/integral-closure-of-ideals-and-reductions-part-ii`
- **Head commit:** `740a0cbdb853025856409e317309fa279c302921` (one commit on `da3881e`:
  "IntegralClosureOfIdealsAndReductionsPartII: roadmap (README, Suggested.lean, metadata)"), adding
  `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/{README.md,Suggested.lean,metadata.toml}`
  and nothing else.
- **Build:** `lake build TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII.Suggested` ends with
  `Build completed successfully (18246 jobs).` — 18 warnings, all `declaration uses `sorry``
  (one per theorem); no error, no other warning.
- **Gate:** `gate IntegralClosureOfIdealsAndReductionsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
  no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0
  stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency direction** (`gate --depcheck … --movable`), full output:

  ```
  depcheck: 49 roadmaps, 217 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- **Citation resolver** (`roadmaps resolve` on the final README, main and 385 open heads): no
  cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

Adds the roadmap **IntegralClosureOfIdealsAndReductionsPartII**, the continuation of
IntegralClosureOfIdealsAndReductions: where that roadmap builds the integral closure `Ī` of an ideal,
reductions, the fibre cone and analytic spread, Rees's characterization of analytically unramified
local rings and the invariance of multiplicity, this one builds the rest of the classical theory of
integral closure of ideals (Huneke–Swanson's monograph with its errata as the main source). It proves
the valuative criterion for `Ī` over every ring (with fields and discrete valuation rings sufficing over
a Noetherian ring), the asymptotic Samuel function `v̄_I` with `r ∈ (I^c)‾ ⇔ v̄_I(r) ≥ c`, the existence
and uniqueness of Rees valuations for ideals in no minimal prime with `v̄_I = minᵢ vᵢ/vᵢ(I)` rational and
the asymptotic primes as their centres, Ratliff's theorems on parameter ideals in locally formally
equidimensional rings and his characterization of universally catenary Noetherian domains (dimension
formula ⇔ locally formally equidimensional), the bounds `ht I ≤ ℓ(I) ≤ dim R` with the theorems of
Burch and McAdam, and the multiplicity theorems of Rees (`m`-primary `I ⊆ J` in a formally
equidimensional local ring: `J ⊆ Ī` iff `e(I) = e(J)`) and Böger. On the way it builds general
commutative algebra no other roadmap owns — Krull domains and the Mori–Nagata theorem, formally
equidimensional local rings, Cohen's dimension inequality and the dimension formula, graded Noether
normalization, superficial elements over any residue field, and Rees's finiteness theorem for
finitely generated birational algebras — so that the valuation-theoretic and multiplicity-theoretic
tools used by work on blow-ups, valuation spaces and equisingularity rest on a complete library.
`Suggested.lean` states all 18 headline theorems at the pins, on 14 short definitions with real
bodies (six repeat the base's with the same bodies).

## Roadmaps this one depends on that are still pull requests

- **IntegralClosureOfIdealsAndReductions** (another author's open pull request that adds a new roadmap
  folder; read at its head with `roadmaps show`). Cited throughout as "base": Conventions and §§1.1–1.6,
  2.1–2.3, 3.1–3.3, 4.1. Every cited section exists at the head with the cited content (checked: §1.1
  route steps HS 1.1.7, 1.1.8, 1.2.4; §1.2 laws; §1.3 reductions for finitely generated `I`; §1.4 Rees
  algebra closure; §1.5 minimal primes; §1.6 faithfully flat contraction; §2.1 fibre-cone criterion with
  `fibreConeSubalgebra`; §2.2 Northcott–Rees with the `𝔽₂` and `𝔽₄` Checks; §2.3 `ℓ(I) ≤ μ(J)`; §3.1
  complete local domains; §3.2 Rees's characterization; §3.3 finiteness with the `εtⁿ` Check; §4.1
  multiplicity invariance). Its "Not treated" list (Rees's converse multiplicity theorem,
  `ht I ≤ ℓ(I) ≤ dim R`, Rees valuations, the valuative criterion) is exactly what this roadmap owns.
  `Suggested.lean` imports nothing from it; it repeats `IsIntegralOverIdeal`, `idealIntegralClosure`,
  `fibreCone`, `analyticSpread`, `hilbertSamuelFunction`, `multiplicityCoefficient` with identical
  bodies (compared line by line with the head's file) in its own namespace, so no fully qualified name
  coincides.

All other suppliers are on main: DeformationAndDerivedPatchingAlgebra §§3.11–3.13,
DeformationAndDerivedPatchingAlgebraPartII §K3.6, SchemeAndStackFoundations §§0.7a, 0.16, 0.17,
0.20, 0.21, 4.13, AdicSpacesPartIII §R2.10 (*adic-local-flatness-criterion*, at README line 7687 of
that roadmap, inside §R2.10), PadicLocalLanglandsForGL2Qp §0.5, GroebnerGeometry §4.2,
LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3 (Gauss extension
`V(T)`), TorsionCohomologyInfrastructure §0.7, LocalFieldsRamificationPartII Conventions,
AdicCoefficientsAndComparisonsPartII §4.2 (named in Scope only). Each was opened on main and the cited
content confirmed; the two open revisions of SchemeAndStackFoundations keep §§0.7a, 0.16, 0.17, 0.20,
0.21, 4.13 and the names `Ring.IsJapanese.of_complete_local`, `Ring.IsNagata.of_complete_local`. No
supplier is on the never-cite list, and no notion was moved down from a later roadmap.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form (module docstring "…: target
signatures" saying the README is the roadmap and every headline is statable; `import Mathlib` plus the
single used module `TauCeti.RingTheory.UniversallyCatenary`; 18 headline theorems with `sorry`; 14
definitions with real bodies, each needed by a headline; no padding, no `set_option`, no sorried data,
no `example`). It is committed byte-identical to the package's file. No headline statable at the pins
was missing: the summary's four headline groups, Mori–Nagata and Rees's finiteness theorem are all
stated.

**Signature check (mechanical).** I appended `#check @…` for all 32 declarations to a copy of the file,
built it with the brief's `lake build` command, read the 32 elaborated types, and restored the file.
Every theorem carries its hypotheses in its own signature (e.g. `[IsNoetherianRing R]`,
`[IsLocalRing R]`, `hR : IsLocallyFormallyEquidimensional R`, `hI : I ≠ ⊤`, `hA`, `hℓ`); no section
binder was lost; the valuation-ring quantifiers in the two valuative criteria are in the universe of
`R`. Each type agrees with its README statement in generality. Nothing changed.

## Supplier replacements and duplication removals

- **Removed (restatement of the base):** §13.1 (a), "a reduction `J` of an `m`-primary `I` has
  `e(J; M) = e(I; M)`" (HS Proposition 11.2.1). The base's §4.1 cites the same HS 11.2.1 and states it
  for `J̄ = Ī`; with the base's §1.3 it is this item. Deleted; §13.1 relabelled ((b) → (a), (c) → (b)),
  its route and §13.2's two references updated, and the deferral recorded in "Scope and ownership"
  ("Stated by other roadmaps and imported").
- **Library notion cited:** Tau Ceti's `TauCeti.IsPureDimensional` (`TauCeti/Topology/PureDimension.lean`)
  is the topological pure-dimensionality of which formal equidimensionality is the case `Spec R̂`. The
  Conventions now say so and "From Tau Ceti" lists it. `IsFormallyEquidimensional` keeps its
  minimal-prime body (Mathlib vocabulary; `IsPureDimensional` needs a natural-number dimension fixed in
  advance and an irreducible-component translation), so no Lean change.
- **Duplication sweep by object** (after the edits; `roadmaps grep -i --readme-only` at main and all open
  heads, then each main hit opened): "Krull domain" occurs only as a hypothesis (AutomorphicCongruences);
  "Mori–Nagata", "asymptotic Samuel", "quasi-unmixed", "Böger", "reduction number" nowhere; "Rees
  valuation", "formally equidimensional", "analytic spread", "graded Noether normalization" only in the
  base; "superficial element" in DeformationAndDerivedPatchingAlgebra §3.13 (cited, `m`-primary and
  infinite residue field only) and the base; "Ratliff" in EtaleDualityAndPerverseSheavesPartII §5.2 only
  inside a proof route citing ILO XIV, and "dimension formula" elsewhere only as route steps (EDPS-II),
  Mathlib's flat formula (PurityOfBranchLocus) or modular-form dimension formulas; "Newton polyhedron"
  is that of a Laurent polynomial (KloostermanSheavesAndBesselIsocrystals); "valuative criterion"
  elsewhere is the scheme-theoretic criterion of properness; "minimal reduction" elsewhere is of
  elliptic curves; "dimension inequality" elsewhere concerns period maps and chain spaces; "divisorial
  valuation" elsewhere is the geometric notion on varieties (ArakelovGeometryAndAbelianHeightsPartII,
  HeightsRationalPointsAndObstructions, and the open JetSchemesAndArcSpaces, LogCalabiYauPairs), not
  §12.7's notion relative to a Noetherian domain; "rational power" elsewhere is power sums or `p`-adic
  powers; "analytically unramified" elsewhere only in a SpringerResolutionAndCharacteristicCycles route.
  At the pins (grep of `Mathlib/` and `TauCeti/` by object): no Krull domain, Rees valuation, asymptotic
  Samuel function, integral closure of an ideal, formal equidimensionality, ring dimension formula,
  superficial element, analytic spread, reduction, Newton polyhedron or analytic unramifiedness; the
  package's existing "Already in the library" list (`iInf_valuationSubring_superset`,
  `TensorProduct.toIntegralClosure_bijective_of_smooth`, `Ideal.Filtration.submodule_fg_iff_stable`,
  `Ideal.height_le_spanFinrank`, `IsDiscreteValuationRing.TFAE`, `exists_finite_inj_algHom_of_fg`, Tau
  Ceti's Krull–Akizuki, universally catenary, Japanese/N-1/Nagata, completion and Serre-criterion
  declarations) was re-verified at the pins with file and line.
- **Ownership against open work:** this roadmap owns Krull domains, formal equidimensionality, the
  dimension formula, Rees valuations, the asymptotic Samuel function and Böger/Rees/McAdam/Burch
  because no roadmap on main, no board package and no open head states them (sweep above), and the base
  hands exactly these to a continuation. The 43 sibling checkouts were covered by the same grep at their
  heads.
- **Every declaration the README calls a supplier exists at the pin** (Mathlib `1b1ccf4`, Tau Ceti
  `2fd255d`), opened with file and line: e.g. `LocalSubring.exists_le_valuationSubring`
  (`Valuation/LocalSubring.lean:117`), `iInf_valuationSubring_superset` (:215),
  `IsDiscreteValuationRing.TFAE` (`DiscreteValuationRing/TFAE.lean:209`),
  `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` (:167),
  `TensorProduct.toIntegralClosure_bijective_of_smooth` (`Smooth/IntegralClosure.lean:377`),
  `Algebra.Smooth.flat` (`Smooth/Flat.lean:57`), `Ideal.Filtration.submodule_fg_iff_stable`
  (`Filtration.lean:337`), `Ideal.exists_pow_inf_eq_pow_smul` (:389), `Ideal.iInf_pow_eq_bot_of_isLocalRing`
  (:432), `Polynomial.isIntegral_iff_isIntegral_coeff` (`Polynomial/IsIntegral.lean:160`),
  `MvPolynomial.isIntegral_iff_isIntegral_coeff` (:190), `convexHull_eq_union` (`Convex/Caratheodory.lean:106`),
  `Ideal.height_le_spanFinrank` (`Ideal/KrullsHeightTheorem.lean:282`),
  `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` (:484), `Algebra.trdeg`
  (`AlgebraicIndependent/Basic.lean:45`), `Ideal.ResidueField.map` (`LocalRing/ResidueField/Ideal.lean:38`),
  `Valuation.IsEquiv` (`Valuation/Basic.lean:271`), `Valuation.leIdeal` (`Valuation/Integers.lean:378`),
  `reesAlgebra.fg` (`ReesAlgebra.lean:116`), `IsLocalRing.depth` (`Depth/Basic.lean:78`),
  `Ideal.IsPrime.comap` (`Ideal/Maps.lean:137`), `Ideal.exists_ideal_over_prime_of_isIntegral`
  (`Ideal/GoingUp.lean:351`), `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`
  (`KrullDimension/Polynomial.lean:120`), `Matrix.det_vandermonde`, `Matrix.adjugate_mul`,
  `Submodule.eq_bot_of_le_smul_of_le_jacobson` (`Nakayama.lean:117`), `exists_finite_inj_algHom_of_fg`
  (`NoetherNormalization.lean:292`); Tau Ceti `TauCeti.coeffSubalgebra`
  (`GradedAlgebra/CoeffSubalgebra/Basic.lean:76`), `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing`
  (`GradedAlgebra/SubmoduleBlowup.lean:89`), `TauCeti.IsIntegralClosure.isNoetherianRing`
  (`IntegralClosure/NormalizationFinite.lean:326`), `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`
  (`KrullDimension/Integral.lean:151`), `TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`
  (`KrullDimension/FiniteType.lean:218`), `AdicCompletion.faithfullyFlat_of_isLocalRing`
  (`AdicCompletion/Flat.lean:63`), `Ideal.isNoetherianRing_adicCompletion` (`AdicCompletion/Noetherian.lean:213`),
  `TauCeti.Excellence.IsUniversallyCatenary` (`UniversallyCatenary.lean:56`, a class containing
  Noetherianity, algebras in the universe of `R`) and `.isCatenary_of_finiteType` (:72),
  `TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`
  (`SerreCondition/Normal.lean:214`), `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsJapanese`
  (`Japanese.lean:118, 125`), `TauCeti.Ring.IsNagata` and `.quotient` (`Nagata.lean:65, 86`),
  `TauCeti.IsPureDimensional` (`Topology/PureDimension.lean:52`).

## Review remarks applied (accepted review of the package)

- **C01** (route of Mori–Nagata, §10.2 (e)): "(d) above" now says to which ring it is applied: (d) on
  the Krull factors of `T` with `W` the image of `R̄ ∖ p`, and `T ∩ K = R̄` (§10.1 (a)) gives
  `R̄_p = ⋂ (T_Q ∩ K)` over the height-one `Q` with `Q ∩ R̄ ⊆ p`. I checked the step: `α = t/w ∈ W⁻¹T`
  with `α ∈ K` gives `wα ∈ T ∩ K = R̄`.
- **C02** (*Needs:* lines): §7.5 now lists base §1.3 (used in (d)). §10.1 already listed §5.2 in the
  package; no change needed there.
- **N01** ("From Mathlib" completeness): added `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`,
  `Ideal.exists_ideal_over_prime_of_isIntegral`, `IsLocalRing.depth`, `Ideal.IsPrime.comap`,
  `IsDiscreteValuationRing`, `GradedRing`, `IsLocalization`, and the other Mathlib names the layers cite
  but the list lacked (`IsLocalization.AtPrime`, `IsFractionRing`, `Algebra.IsIntegral`, `Ideal`,
  `Ideal.map`, `Submodule` products, `GradedAlgebra`, `HomogeneousIdeal`, `MvPolynomial`, `Matrix.det`,
  `ENNReal`, `Filter.Tendsto`), found by extracting every backticked name from the layers and diffing
  against the list.
- **N02** (§6.4 (a) route): now "the piece of that degree is spanned by `rⁿ`, so every nonzero
  `bᵢrⁿ⁻ⁱ` is a nonzero scalar multiple of `rⁿ`, and since `rⁿ ≠ 0` at least one is nonzero".

## Fixes made reading the README as an upstream reviewer

1. **Opening overview.** It now says where the base stops (Rees's characterization and multiplicity
   invariance), as a Part II introduction must. McAdam's converse was "for formally equidimensional `R`
   the converse holds", which read as the converse of the *all large `n`* statement; it now states the
   theorem proved (§12.6 (c)): if `R` is formally equidimensional and `m` is associated to the closure of
   *some* `Iⁿ`, then `ℓ(I) = dim R`. "Localizations" is now "localizations at primes", matching the
   definition. The Ratliff TFAE now names all three conditions, as the Lean does. The two further deep
   results that `Suggested.lean` states (Mori–Nagata; Rees's finiteness theorem) were absent from the
   overview and are now named. Overview about 540 words outside code spans.
2. **Duplication** of the base's HS 11.2.1 in §13.1 (a), removed (above).
3. **Agreement with the library's notion** for formal equidimensionality (above).
4. "Downstream consumers" points at Scope "below", which now follows it.

No statement was found false, vacuous or unsourced; the adversarial pass below found no counterexample.

## Adversarial mathematics pass

Values computed by me in this job (not copied from the review). `k` a field.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| `IsIntegralOverIdeal`, `idealIntegralClosure` (Conv.) | zero ring; field `I = 0`; `xy` over `(x², y²)` | zero ring: `p = 1` monic, `eval = 1 = 0`, all integral; field: `X^d` only, `x^d = 0 ⇒ x = 0`, `0̄ = 0`; `T² − x²y²`, coefficient `x²y² ∈ I²` | as intended | none |
| `idealOrder` (Conv.) | `I = R`; `I = (x²) ⊆ k[x]`, `x³`, `x⁴` | `x ∈ Rᵏ ∀k`, sup = `⊤`; `ord(x³) = 1`, `ord(x⁴) = 2` | holds | none |
| `asymptoticSamuelFunction` (Conv., §7.6) | `(x²) ⊆ k[x]`, `x`; nilpotent `x`; `I = R`; `ℤ[X^{ℝ≥0}]`, `X^λ` | `sup ⌊n/2⌋/n = 1/2`; `⊤`; `⊤/(n+1) = ⊤`; `sup ⌊nλ⌋/n = λ` | holds; irrational only non-Noetherian | none |
| §5.1 colon law | `I = (x², y²)`, `J = (x, y)` | `I : J = (x,y)²` (`x·y ∉ I`), `Ī : J = (x,y)` | `(I:J)‾ ⊊ Ī : J` | none |
| §5.1 radical ⇒ closed; nilradical | `k[ε]/(ε²)`, `I = 0`, `(ε)` | `0̄ = (ε)`; `(ε)‾ ⊆ √(ε) = (ε)` | holds | none |
| §5.2 reduced ring | `k[x,ε]/(ε², εx)`, `I = (x²)` | `R_red = k[x]`, `(x²)` closed, preimage `(x², ε)` | holds | none |
| §5.3 module criterion | `M = 0`; `r = xy`, `M = (x,y)²` | `a = 1` forces `r ∈ √0`; `IM = (x,y)⁴ = (I+(xy))M` (5 quartic monomials) | holds | none |
| §5.4 (a) | `f = x`, `I = (x², y²)`; cusp `k[t², t³]` | `(x²y)² = x³·xy² ∈ (xI)²` via `x⁴y² = x²·x²y²`; `t³` root of `X² − t⁶`, `t⁶ = t⁴·t² ∈ (t²)²`, `t ∉ R` | holds; normality needed | none |
| §5.4 (b) | `I = R`; local `I = tR`, `J̄ = tR` | `1 ∈ J̄ ⊆ √J ⇒ J = R`; `(J′)‾ = R ⇒ J′ = R` | holds | none |
| §5.5 | `ℤ ⊆ ℤ[i]`, `I = (2)`; `k[x] → k`, `I = 0` | `(1+i)² = 2i`, `1+i ∉ 2ℤ[i]`, `2ℤ[i] ∩ ℤ = 2ℤ`; preimage `(x) ≠ 0 = 0̄` | holds; injectivity needed | none |
| §6.1 graded closure | char 2, `S = k[X,Y,Z]/(X³+Y²+Z²)`, `ℤ/2` by `Y`-parity; `k[X²] ⊆ k[X]` | `(Y+Z)² = X³`; `Z` transcendental over `k(X)`, so is `Y` (`Y² = X³ + Z²`); closure `k[X]` graded | hypothesis on `G` needed | none |
| §6.2 | `J = 0`; `ℤ·½ ⊆ ℚ`; `R = k`, `S = k[x]`, `I = R` | nilradical; `2ⁿ×` gives monic eq. of `2s`, `J̄ = J`; `J̄ = k ≠ k[x] = (IS)‾` | holds | none |
| §6.3 (a), (b), (e) | `k[ε]/(ε²)`, `I = 0`; `I₁ = I₂ = (x²,y²)`; `k[xt,t⁻¹]` | `εtⁿ` in closure; `(x³y)² = x⁴·x²y² ∈ I⁴` (`x⁶y² = (x²)³y²`), `x³y ∉ I₁I₂`; degree-0 part of `t⁻ⁿS` is `Iⁿ = (xⁿ)` | holds | none |
| §6.4 (a)–(c) | `(X⁴, XY², Y³)`; `d = 1`; `0` | edge `(4,0)–(1,2)`: at `a = 3`, `b = 2/3 ≤ 1` (in), at `a = 2`, `b = 4/3 > 1` (out); `(Xⁿ)` normal; empty exponent set, `0̄ = 0` | holds | route wording (N02) |
| §6.5 | `k[ε]/(ε²)`, `I = 0`; `k[s², s³]`, `I = s²R` | total fractions `R`, closure `R`; `R̄ = k[s]`, `s³ ∈ s²k[s]`, `s³ ∉ I` | domain hypothesis needed; non-normal | none |
| §6.6 | `k[ε]/(ε²)`, `I = 0`; `k[[x,y]]`, `(x²,y²)` | `0·(ε) = 0 ≠ (ε)`; `I·m²ⁿ = m²ⁿ⁺²` for `n ≥ 1` (`b ≥ 2n+1 ≥ 3`), `I·R ≠ Ī` at `n = 0` | holds | none |
| §6.7 | `k[X²,Y²] ⊆ k[X,Y]` (free, basis `1,X,Y,XY`) | `(X²,Y²)` maximal there; extension misses `XY` | flatness insufficient | none |
| §7.1 (a)–(c) | field `R`, `P = 0`; field, DVRs; `k[x,y]`, `(x,y)` | `V = K`; none between `k` and `k`; order and `(1,2)`-weight valuations, both value group `ℤ`, centre `(x,y)` | holds | none |
| §7.2 | `ℤ`, `v_p ≥ 2`; `(x,y)`-adic order | `(p²)`; `{ord ≥ 2} = (x,y)²` | holds | none |
| §7.3 (b), Lean | zero ring; `R = k`, `I = 0`, `r = 1` | `1 ∈ 0̄` true / no map to a domain, vacuous true; `0̄ = 0 ∌ 1` / `id`, `1 ∉ 0` | iff holds both cases | none |
| §7.3 (c), Lean | field `k`, `I = 0`, `r = 1` | LHS false; `V = k` (Noetherian valuation ring) gives `1 ∉ 0`: RHS false; DVR-only version vacuously true | correction needed and made | none |
| §7.4 | `I = 0`, `n = 0`; order on `(x²,y²)` | `v(I⁰) = 0` vs `0·∞`; `v(I) = 2 = v(xy)` | stated for `n ≥ 1` | none |
| §7.5 (a), (b) | `k[[x]]`, `I = 0`; `I = 0` in (b) | `⋂(xⁿ) = 0 = 0̄`; `(J·0)‾ : 0 = R ≠ J̄` | `I ≠ 0` needed | none |
| §7.5 (c) | `n = 0`; `I = (x², xy)` | `Ass(0) = ∅`; `Ass = {(x),(x,y)}` for all `n ≥ 1` | holds | none |
| §7.5 (d) | `I = (x², y²)`, `r = xy` | `m` even: `a = m/2`, `b = m/2 − 1`; odd: `a = b = (m−1)/2`; `(xy)ᵐ ∈ Iᵐ⁻¹` | `n = 1` | *Needs:* base §1.3 (C02) |
| §7.5 (e) | `c = 0`; `k[ε]/(ε²)`, `I = 0`, `r = ε`, `c = 1` | `0·rᵐ ∈ Iᵐ` always; `εᵐ = 0` for `m ≥ 2` | `c` outside minimal primes needed | none |
| §7.6 criterion, Lean | `c = 0`; `r = 0`; domain `I = 0`, `c ≥ 1`, `r ≠ 0`; `(x²)`, `r = x`, `c = 1` | true/true; `⊤`/true; `v̄ = 0`/`r ∉ 0`; `1/2 < 1`/`x ∉ (x²)` | iff holds | none |
| §8.1 (a), (b) | `k ⊆ k[x,y]`, `Q = (x)`; `k[x] ⊆ k[x,x⁻¹]`, `Q = (x−1)`; `k[x] ⊆ k[x]_{(x)}` | `1+1 = 0+2`; `1+0 = 1+0`; `1+0 ≤ 1+0` | holds | none |
| `SatisfiesDimensionFormula` (Lean) | `R = k`, `S = k[x,y]`, `Q = (x)` | `ht Q = 1`, `trdeg_k k(y) = 1`, `0 + trdeg_k S = 2` | equality | none |
| §8.2 (a)–(c) | `k[x,y]_{(x,y)}/(xy)`, `I = (x)`, `I = 0`; `I = R`; `k[[x,y]]/(xy)`, `m` | `dim R[It] = 2`, `dim R[0t] = 1`; `gr_R(R) = 0`, `ℓ(R) = 1`; `ℓ(m) = dim k[X,Y]/(XY) = 1 = max(1,1)` | holds | none |
| §8.3 | `𝔽₂[X,Y]/(XY(X+Y))`; `A = k`; `deg X = 1`, `deg Y = 2` | each linear form divides `XY(X+Y)`; `X²+XY+Y²` nonzero at `(1,0),(0,1),(1,1)`; `m = 0`; `X ∉ (X²)‾` in `k[X] = A/(Y)` | holds; only radicals agree | none |
| §9.1 (d), (e) | `k[X₁,X₂,…]/(X₁,X₂²,…)`, `J = 0`; `(x⁴,y⁴)` in `(x,y)⁴` | `X_{n+2}^{n+1} ≠ 0`, `0·Iⁿ = 0`; degree-8 monomials have `a ≥ 4` or `b ≥ 4` | Noetherian needed; holds | none |
| §9.2 | `J = (x²,y²) ⊆ (x,y)²` | `JI = (x,y)⁴ = I²`, `J ≠ I` | `r_J(I) = 1` | none |
| §9.3 | `x` for `(x) ⊆ k[x]` | `(xⁿ⁺¹):x = (xⁿ)` | superficial | none |
| §9.4 (b) Check | `k[X²,X³]/(X⁵,X⁶)`, `J = (X³,X⁴)` | basis `1,X²,X³,X⁴`; `I² = (X⁴)`, `I³ = 0 = JI²`; `J ∩ mI = (X⁴)`, `mJ = (X⁵,X⁶,X⁷) = 0` | minimality needed | none |
| §9.4 (d) Check | `𝔽₂[[x,y]]/(xy(x+y))`, `m²`, `q = x²+xy+y²` | `q` nonzerodivisor mod the cubic, `A₂ → A₄` injective between 3-dim spaces, onto; Nakayama | `(q)` minimal reduction of `m²` | none |
| §9.5 | `𝔽₂` cubic, `x + Xy` | slope `X ∉ {0,1,∞}` over `𝔽₂(X)` | principal reduction after `R(X)` | none |
| §9.6, Lean | `I = 0`; `I = m`; `(x)`, `(x², xy)` in `k[[x,y]]`; `R = k`, `I = R` | `0 ≤ 0 ≤ dim`; `ℓ = dim`; `1 = 1 < 2`, `1 < 2 = 2`; `ℓ(R) = 1 > 0` | properness needed | none |
| §9.7 Check | `(x,y)²`, `l = 2` | kernel of `(a,b) ↦ aq₁ + bq₂` on pairs of quadrics is `{(cq₂, −cq₁)}`, dim 1, image `6 − 1 = 5` = all quartics | reduction number 1 | none |
| §10.1 (a), (b) | `K ⊆ L`; cusp; node; `ℤ_(5) ⊆ ℤ_(5)[i]` | `rⁿs = 0 ⇒ sⁿ = 0` keeps nonzerodivisors in `R̂_red`; 1 prime, 1 branch; 2 and 2; `5 = (2+i)(2−i)`, `R̄ = R` has 1 | bound attained; bound is for `R̄` | none |
| `IsKrullDomain` (Lean, §10.2) | field; rank-2 valuation ring; `k[x₁,x₂,…]` | no height-one prime, all three clauses hold; single height-one `P`, `R_P ⊋ R` fails clause 2; UFD, height-one primes `(f)` | true, false, true | none |
| Mori–Nagata, Lean | field `R`; cusp | `R̄ = R` field, Krull; `k[t]` Krull | holds | C01 route clause |
| `IsFormallyEquidimensional` (Lean) | `k[[x,y,z]]/(xy,xz)`; `k[[x,y]]/(x²,xy)` | minimal primes `(x)`, `(y,z)` of dims 2, 1: fails; one minimal prime `(x)`, dim 1 = dim: holds, while embedded `m` makes it not unmixed | separates from formally unmixed | Conventions: agreement with `TauCeti.IsPureDimensional` |
| §10.3 (d) | route without catenarity | `dim S/pS = dim S/q = dim S`; `dim R/p = dim S − dim S/mS = dim R` | holds | none |
| §10.3 (e) converse | `k[x,y,z]_{(x,y,z)}/(yz, z² − x²z)` | ideal `= z·(y, z − x²) = (z) ∩ (y, z−x²)`; initial ideal `z·(y,z)`; `gr` has one minimal prime `(z)`; `m²/m³` basis `x², xy, y², xz` = `6 − 2` | converse fails, as stated | none |
| §11.1 (a) Check | `k[x,y]_{(x,y)}`, `(x²,y²)` | both sides `m²R̂` | holds | none |
| §11.3, Lean | `R` a field; `k[[x]]`, `S = k((x))` | completion `R` reduced / only `S = R`, closure finite; closure of `S` is `S` | both true | none |
| §11.4 | `k[ε]/(ε²)`, `I = 0`; `ℤ[x]`, `(2x)` | `εtⁿ` in closure, not finite; powers `(2x)ⁿ` closed, `k = 0` | reducedness needed | none |
| `IsReesValuationSet` (Lean, §12.1) | `I = ⊤`; field, `I = 0`; `{v, v²}`; `k × k[x]`, `I = k × 0` | only `∅` (any `v` omissible); `v ≤ 1` on a field ⇒ trivial, so `S = ∅`, fails at `n = 1`, `x = 1`; redundant; `{ord_x ∘ pr₂}`: `v(a) = ∞` on `I`, condition `⇔ pr₂ x = 0 ⇔ x ∈ I`, irredundant | as intended | none |
| uniqueness, Lean | `I = ⊤`; zero ring; domain `I = 0` | `∅`,`∅`; no valuations on the zero ring, `∅`; excluded by `hI` (two DVRs both work) | holds; `hI` needed | none |
| existence, Lean | field `I = 0`; `k[ε]/(ε²)`, `(ε)`; `k × k`, `k × 0`; `k × k[x]`, `k × 0` | excluded (no set exists); excluded (none); excluded (none: `Ī = I ≠ R`); allowed, set above | hypothesis needed and sufficient here | none |
| §12.2 (b) Checks | `(x,y)`; `(x²,xy)` | charts `k[x,y/x]`, `k[x/y,y]` give `ord_{(x,y)}`; `xy = (x/y)y²` gives `ord_x`, `ord_{(x,y)}` | holds | none |
| §12.3 threshold, Lean | `p = 0`; `(x²)`, `p = 1`, `q = 2`; swapped; domain `I = 0`, `{v}` | `0 ≤ …` / `a = 1`; `1/2 ≤ 1/2` / `2 ≥ 2`; `1 ≥ 4` false; `x ≠ 0`: `0`/`v(x^q) ≥ ∞` false, `x = 0`: both true | holds without `hI` | none |
| rationality, Lean | `k[x,y]/(xy)`, `I = (x)` | `xⁿ ∉ (x^{n+1}) = x^{n+1}k[x]`: `v̄(x) = 1 = min(∞,1)`; `v̄(y) = 0`; `v̄(x+y) = 0` | holds | none |
| §12.4, Lean | `I = ⊤`; `(x)` in `k[x]`; `(x²,xy)`; domain `I = 0` | `∅ = ∅`; `{(x)}`; `Ass(R/xⁿ(x,y)ⁿ) = {(x),(x,y)}` = centres; `{0}` vs nonzero centre (excluded) | holds; `hI` needed | none |
| §12.5 (a) colon, Lean | `n = 0`, `m ≥ 1`; unit ideal; `k × k`, `x = ((1,0),(0,1))` | `rx₀` nilpotent ⇒ `r` in every minimal prime; `1 = j′ + sxₙ` ⇒ `r ∈ (Jᵐ)‾`; `r(0,1) ∈ k×0 ⇒ r₂ = 0` | holds | none |
| §12.5 (a) heights, Lean | `m = 0`; `n = 0`; `(x,y) ⊆ k[x,y]`, `n = 2` | `R/R = 0`; `Ass(R/√0)` = minimal primes, height 0; `Ass = {(x,y)}`, height 2 | holds | none |
| TFAE, Lean | `k`; `k[x,y]`; SchemeAndStackFoundations §0.16 non-catenary local domain | all true; all true; all false | consistent | none |
| §12.5 (f) | `k[[x,y]]/(xy)`, `I = (x)` | `gr = k[[y]][X]/(yX)`, minimal `(X)`, `(y)`, quotients of dim 1 = dim `R` | holds | none |
| §12.5 (j) | `k × k`, `I = k × 0`; `I = R`; zero ring | `⋂ = k × 0`, only `P = k × 0` has `I + P ≠ R`; `R`/empty intersection `R`; `R`/`R` | holds | none |
| McAdam, Lean | `k`, `I = 0`; `k[ε]/(ε²)`, `I = 0`; `k[[x]]`, `0` and `(x)`; `k[[x,y]]`, `(x)` and `(x²,xy)` | `0 = 0`/`m ∈ Ass(k)`; `0 = 0`/`Ass(R/(ε)) = {m}`; `0 ≠ 1`/`{0}`, `1 = 1`/`{m}`; `1 < 2`/`{(x)}`, `2 = 2`/`m ∈ Ass(R/xⁿmⁿ)` | iff holds | none |
| McAdam Check (equidim. needed) | `k[[x,y,z]]/(xy,xz)`, `I = (x+y)` | `x+y ∉ (x), (y,z)`; `x + yⁿ` meets the plane condition but `x ∉ (xⁿ)` for `n ≥ 2`, so `ord_x` with centre `m` stays; `ℓ = max(1,1) = 1 < 2` | hypothesis needed | none |
| Burch, Lean | `k`, `I = 0`; Artinian `R`, proper `I` | `ℓ = 0 = dim`, `m ∈ Ass(k/0)`; `ℓ ≤ dim = 0`, `R/(Iⁿ)‾ ≠ 0` Artinian, `Ass = {m}` | holds | none |
| §12.7 Checks | `ord_{(x,y)}`; `x ↦ t`, `y ↦ φ(t)` transcendental | residue `k(y/x)`, trdeg `1 = 2 − 1`; residue `k`, trdeg `0 ≠ 1`, centre `(x,y)` | divisorial / not | none |
| §12.8 (c) Check | `I = (X,Y)`, `J = (X,Z)` in `k[X,Y,Z]` | `IJ = (X²,XY,XZ,YZ)`; `v₁(IJ) = v₂(IJ) = 1 = v₁(X) = v₂(X)`; facets `a+b=1`, `a+c=1`, `a+b+c=2` (all four exponents, affine rank 2) | extra `ord_{(X,Y,Z)}` | none |
| §12.9 Checks | `(X³,XY,Y²)`; `X³Y²` | edges `a+b = 2`, `a+2b = 3`; `9 ≥ 9`, `8 ≥ 6` but `5 < 6`; `(X³,Y) ∩ (X,Y²) = (X³,XY,Y²)` | holds | none |
| §12.10 Checks | `(x²,y²)`; `I = R`; `α = 0`; `(x²,xy)`, `α = ½` | `e = 2`, `I_{1/2} = (x,y)`, `I_{3/2} = (x,y)³`; `I_α = R`; `I_0 = R`; `f² ∈ x(x,y)` ⇔ `f ∈ (x)` | holds | none |
| §13.1 (a) | `k[[x,y]]`, `(x,y)²`, `J = (x²,y²)`; `k[[x,y]]/(x²,xy)`, `J = (y)` | `e = 2²·1 = 4 = λ(R/J)` (`1,x,y,xy`); `R/mⁿ` basis `1,x,y,…,y^{n−1}`, `e = 1`, `λ(R/yR) = 2` | CM needed | relabelled; base's §4.1 cited for `e(J) = e(I)` |
| §13.1 (b) | HS Lemma 11.1.7 read at its locator | source has `dim M = d = dim R`, hypothesis `dim R′ = d − 1` | matches | relabelled |
| Rees, Lean | field; `k[ε]/(ε²)`, `0 ⊆ (ε)`; `k[[x,y,z]]/(xy,xz)`, `(y,z,x²) ⊆ m`; `(x²,y²) ⊆ (x,y²)` | `P = Q = 1`, `e = 1 = 1`, `J ⊆ 0̄`; `λ = 2` eventually both, `(ε) ⊆ 0̄`; `e = 1 = 1` but `x ∉ Ī` (line image `(x²)`); `4 ≠ 2`, `x ∉ Ī` | iff holds; equidimensionality needed | none |
| Böger, Lean | `I = ⊤`; `k[ε]/(ε²)`, `I = 0`; `(x²,xy) ⊆ (x)`; `(x²,y²)` in `k[[x,y,z]]` | `ℓ = 1 ≠ ∞` excluded; `ℓ = 0 = ht`, both sides true; `ℓ = 2 ≠ 1` excluded, and without it the test fails; `e(J_P) = 4 = e(I_P)` for `m_P²`, `2 ≠ 4` for `(x,y²)` | iff holds; `ℓ = ht` needed | none |
| Witnesses (Conv.) | `(x²) ⊆ k[x]`; `(x²,y²)` | `ord(x³) = 1`, `ord(x⁴) = 2`, `v̄(x) = 1/2 = ord_x(x)/ord_x(I)`; `v̄(x) = 1/2 < 1`, `v̄(xy) = 1`, `I_{1/2} = (x,y)` | holds | none |

## Unresolved

Nothing blocking. Notes for the worker:

- The base IntegralClosureOfIdealsAndReductions is an open pull request; the dependency label should
  hold this one until it merges. Its numbering (Conventions, §§1.1–4.1) is the one cited.
- `flenner-manaresi` stays uncertified (paywalled); it is cited only under "Outside this roadmap".
- `Suggested.lean` keeps the package's `module` header (as about half the files on main do); the build
  and the gate accept it.
- No text read in this job asked for anything outside the job; nothing suspicious to quote.


Pull request: #4686 (roadmap/integral-closure-of-ideals-and-reductions-part-ii at 740a0cb)
