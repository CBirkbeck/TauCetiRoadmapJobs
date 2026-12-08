# PORT-ToroidalSemistableReduction

- **Branch:** `roadmap/toroidal-semistable-reduction`, created from `ee5214c`.
- **Head commit:** `4040771e5850cfdfd3993f3807b156a95d127fff`, message
  `ToroidalSemistableReduction: roadmap (README, Suggested.lean, metadata)`.
- **Files:** `TauCetiRoadmap/ToroidalSemistableReduction/{README.md,Suggested.lean,metadata.toml}`. Nothing
  outside the folder is touched.

## Build

`lake build TauCetiRoadmap.ToroidalSemistableReduction.Suggested`:

    Build completed successfully (7458 jobs).

There are 2 warnings, both `declaration uses 'sorry'`, at `Suggested.lean:99:8` (`semistableReduction_curve`)
and `Suggested.lean:128:8` (`semistableReduction_relDim_le_three`). There is no other warning.

## Gate

    gate ToroidalSemistableReduction: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 49 roadmaps, 193 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the ToroidalSemistableReduction roadmap: semistable reduction of families through the cone complexes of
toroidal schemes, where a modification is a subdivision and a finite base change is a change of lattice. It
starts with cone criteria for integral and saturated homomorphisms from free monoids, weakly semistable maps
of cone complexes and semistable subdivisions over the half-line. From these it builds combinatorial weak
semistable reduction and Karu's combinatorial theorem in relative dimension at most three. Then come fine
saturated base change as normalized base change with its lattice alteration, and weakly semistable morphisms
with their dictionary with cone complexes and the coordinate form `t_i = x_{l_{i−1}+1} ⋯ x_{l_i}`. Semistable
pairs over a discrete valuation ring are compared with SchemeAndStackFoundations' strict semistability. The
headline results are T. Saito's semistable reduction of log smooth families over any discrete valuation ring
after a ramified base change, and the Kempf–Knudsen–Mumford–Saint-Donat theorem in residue characteristic zero
and over a curve. Over bases of any dimension it reaches Kawamata and Cartier covers, weak semistable reduction
for quasi-excellent ℚ-schemes (Abramovich–Karu, Illusie–Temkin), and Karu's semistable reduction for families
of relative dimension at most three. `Suggested.lean` states the Kempf–Knudsen–Mumford–Saint-Donat theorem
and Karu's theorem against the pinned Mathlib and Tau Ceti. It does so through one definition, semistable
coordinates in the local rings, and the module docstring lists the headlines that need log structures,
toroidal schemes, cone complexes or projective morphisms over a non-affine base.

## Roadmaps this one depends on that are still pull requests

- **ToroidalEmbeddings** (new roadmap): §§0.1, 2.1–2.3, 3.1–3.5, 4.1, 5.2–5.4, 6.1, 7.1–7.3, 8.1, 8.3, 9.1–9.3.
- **ConeComplexesAndSubdivisions** (new roadmap): §§0.1–0.2, 1.1–1.3, 2.1–2.4, 3.1, 3.3, 4.1–4.4, 5.1, 8.1–8.2,
  9.1–9.3, 10.1, 11.1–11.2. The declared gap `canonical-refinement-without-intersection` is addressed to its §10.1.
- **LocalUniformization** (new roadmap): §3.2.

All three are earlier in the merge order. Each cited section was read at the head of its pull request and has
the content cited (headings and the claims used: the ToroidalEmbeddings §2.1 and §2.2 nodal cubic Checks, the
§2.3 A₁ Check, §6.1, and §3.3 boundary Cartier divisors; the ConeComplexesAndSubdivisions §1.1 first Check, §2.4
`N^(c)` and subdivisions across a lattice alteration, §9.1 one zero cell and the intersection property, the
Layer 10 standing hypothesis, and §11.2; the LocalUniformization §3.2 blow-up facts). No other open pull request
changes this roadmap, and none drops an id it cites.

SchemeAndStackFoundations is on main and has an open revision. That revision keeps §§0.21, 4.12, 4.13, 4.17 and
4.20 and the six `Formal.*` declarations cited here, so nothing depends on it. Two later roadmaps are named
outside the supplier sections: ToricWeakFactorization and NormalizedLinksAndModelFunctions. They appear in
Scope (outside this roadmap) and Downstream consumers, which are not supply edges, and the depcheck counts
neither as one.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form. It states the two headlines that are
statable at the pins (6.4, 8.5) through one simple definition with a real body on native carriers
(`HasSemistableCoordinatesAt`, 4.4). Its imports are individual Mathlib and Tau Ceti modules, and it has no
padding, no sorry'd data and no `set_option`. Each unstated headline is named in the docstring with its
missing carrier: 6.1 and 8.3 lack log structures, 6.2 and 6.3 lack a projective-morphism predicate over a
non-affine base, 8.4 lacks toroidal morphisms, and 2.2–2.3 lack cone complexes. I re-checked the projectivity
claim at the pinned Tau Ceti. The only predicate is `AlgebraicGeometry.Scheme.IsProjectiveOver`, in
`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver.lean` line 57. The relative Proj files
(`TauCeti/AlgebraicGeometry/RelativeProj/`) give constructions and properness but no predicate. The only Lean
change is the review's N01: a docstring line of 101 characters is rewrapped.

**Signature check.** I temporarily appended `#check @name` for the three declarations to the module, built it
with the brief's `lake build` command and then restored the file. The elaborated types match README 4.4, 6.4
and 8.5 binder for binder:

- `semistableReduction_curve` keeps `[IsIntegral B] [IsRegular B]`, separated, locally of finite type and
  quasi-compact structure map, `topologicalKrullDim B = 1`, `IsClosed {o}`, `[IsIntegral X]`, `π`
  surjective, separated, locally of finite type and quasi-compact, and the smoothness of `π ∣_ {o}ᶜ`.
- `semistableReduction_relDim_le_three` keeps both `IsProjectiveOver k` instances, integrality of X and B,
  `f.IsOver`, surjectivity, `GeometricallyIntegral` of the generic fibre and the dimension bound.

No section binder was lost and nothing changed.

## Supplier replacements and duplication removals

None were needed.

- **Library.** No Mathlib or Tau Ceti declaration states either theorem or the coordinate predicate. The
  near-match leads are smoothness and elliptic-curve lemmas, which are not matches.
- **Roadmaps.** I searched main and all open roadmap pull requests by object: Kawamata covers, (weak)
  semistable reduction, weakly semistable morphisms, Abramovich–Karu, Kempf–Knudsen–Mumford–Saint-Donat,
  Yoshioka, Karu's theorem, log smoothness of semistable models and normal-crossings degenerations, and
  definitions of semistable models `T_0 ⋯ T_r − π`. The results:
  - ToroidalEmbeddings' scope leaves Kummer base change, lattice alterations in geometric form,
    toroidalization and semistable reduction to this roadmap.
  - ConeComplexesAndSubdivisions §11.2 is the vertical half-line case. 1.2 here extends it to horizontal rays
    and all multiples, and says so in Scope.
  - UnimodularTriangulationsAndKnudsenMumfordWaterman (open) excludes cone complexes and semistable reduction
    in its scope.
  - CrystallineCohomology's Check that standard semistable charts are log smooth is a Check, not 5.3's
    equivalence.
  - Strict semistability (SchemeAndStackFoundations §4.20), toroidalization (AdicCoefficientsAndComparisonsPartII
    §6.1) and the strictly semistable degenerations of LefschetzPencilsAndVanishingCycles Layer LPV.7a are
    cited, not restated.
  - NormalizedLinksAndModelFunctions, WeightedBlowUps, WeightedResolutionCharacteristicZero and
    ToricWeakFactorization own nothing stated here.

  Nothing has two owners.
- **Citations.** I checked every cross-roadmap citation against main or the open head:
  - CrystallineCohomology CR.5:log-algebra.1–4, with the named items and the log-diagonal Check of *Exact
    morphisms*.
  - AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, 0.5, 0.8, 0.9, 4.1, 4.5, 4.8, 6.1 (with its last
    paragraph), 6.2 and Layer PA.5.
  - SchemeAndStackFoundations §§0.21, 4.12, 4.13, 4.17 and 4.20: the ramification index without completeness,
    the `V(x−y)` Check, *excellent_examples*, *regularLocus_eq_smoothLocus*, *bertini_smoothness*,
    *.isRegular* and *.smooth_over_model*. Its `Suggested.lean` declares
    `TauCetiRoadmap.SchemeAndStackFoundations.Formal.{SNCData, IsStrictNormalCrossings, DeJong.IsSVariety,
    DeJong.SemistableConditions, DeJong.IsStrictlySemistable, DeJong.IsStrictSemistablePair}`.
  - ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 5.6 and 7.7.
  - AbhyankarLemma §0.2, StableReduction §§2.5 and 4.1 and Layers 2, 7–8, TropicalAndBerkovichArithmetic §2.10,
    and NeronModelsAndSemistableAbelianVarieties §§3.1 and 3.10.

  `roadmaps resolve` on the final README reports nothing missing.
- **Library names.** 36 names were elaborated with `#check` at the pins, in the same temporary append. Two more,
  `TauCeti.specialFiberι` and `TauCeti.genericFiber`, were read in `TauCeti/AlgebraicGeometry/Fibers.lean`
  (lines 61 and 43, namespace `TauCeti`), whose object file is absent at the pin. All exist.

## Fixes made as an upstream reviewer, and review remarks applied

- **C01** (1.2 locator). It was already in the text in substance. I aligned it with the review and with
  ConeComplexesAndSubdivisions §11.2: "as cited by T. Saito before Lemma 2.5 and by Abramovich–Rojas in the
  proof of Theorem 0.6; Karu, the paragraph after Conjecture 1.5, printed p. 113, attributes the case of a
  one-dimensional base to it". Sources: abramovich-rojas1998 lines 201 and 209 (§1 is "Reduction of Theorem
  0.6 to 0.10"), karu2000 lines 115–117. The same Karu locator replaces "Karu §1.1" in 2.2.
- **C02** (8.1). "X integral, as its proof assumes, §2.3" → "X integral, as the word modification presupposes
  there, §0.10". Source: abramovich-karu2000 line 148 ("A modification is a proper birational morphism of
  irreducible varieties").
- **C03** (5.1 in the 6.4 *Needs*, Layer 1 in the Layer 6 Dependencies). Both were already present; nothing to
  change.
- **N01**. The `Suggested.lean` docstring line was rewrapped.
- **Overview** (headline "Residue characteristic zero"). "A projective modification of `X ⊗_R R′`, isomorphic
  over the generic fibre" claimed more than 6.2 states. 6.2 asks only for a projective morphism isomorphic over
  the generic fibre, and `X ⊗_R R′` need not be integral (6.2, Checks). The text now reads "some X′ projective
  over `X ⊗_R R′` and isomorphic to it over the generic fibre". The overview was also tightened (the neighbours
  sentence condensed, lines rewrapped) with no claim added.
- **Downstream consumers.** The text said that LefschetzPencilsAndVanishingCycles and
  MixedHodgeModulesAndIrregularHodgeTheory "start from 6.2–6.4" and that WeightsInEtaleCohomology "uses the
  chart condition of 5.1". These roadmaps are on main and none of them cites this roadmap, so a mathematician
  would flag both sentences as false. They now say what this roadmap provides to them: the strictly semistable
  degenerations of LPV.7a and the one-parameter degenerations over a punctured disc are reached from an
  arbitrary family through 6.2–6.4, and the proper models of 6.1 and 6.2 are strictly semistable by 5.2.
- **Scope.** "Factorization of birational maps (WeakFactorizationOfBirationalMaps)" named a roadmap that exists
  neither on main nor as a pull request (only as a later board package). It now reads "weak factorization of
  birational maps, whose combinatorial form for regular fans and cone complexes is ToricWeakFactorization", a
  roadmap a reader can open.
- **Wording.** "The covering package of the proof of Abramovich–Karu, Proposition 5.9" → "covering
  construction", to avoid process vocabulary.

The README was already in the target order: overview, `## How to read the build`, Conventions, Layers 0–8,
Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved.

## Adversarial mathematics pass

Values computed by me. "✓" means the stated side and the computed side agree.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 (i)⇔(ii)⇔(iii) | r = 0; P = 0 with r = 2; A₁ monoid `⟨a,b,c∣a+b=2c⟩`, `e₁↦a`, `e₂↦b`; blow-up chart `e₁↦(1,0)`, `e₂↦(1,1)` | r = 0: all three hold (pushouts `P ⊕ Q′`). P = 0: rays none, Kato's criterion with `a₃=a₂`, `a₄=a₁`, integral. A₁: rays `x*`, `y*` (primitive, value 1 on c) with values (2,0), (0,2), so (ii) holds; `k[a,b,c]/(ab−c²)` is free over `k[a,b]` on 1, c, hence flat. Chart: `(1,0)^*` positive on both, and `xv` is a zero divisor mod x | ✓ | none |
| 0.1 route (i)⇒(ii) | ray u, `α=u(t₁)`, `β=u(t₂)` | `u(b₂) = βα−αβ = 0`; the criterion forces `βe₁+a₃ = αe₂+a₄`, so `(a₃)₂ ≥ α` and `u(f) ≥ αβ > 0`, against `u(f)=0` | ✓ | none |
| 0.2 (i)⇔(ii) | A₁ monoid as above; `t=x²y`; `P = ℕ⊕ℤ/p` (not sharp) | A₁: `v₁(t₁)=2`, and the fibre over 0 is `k[c]/(c²)`, non-reduced. `x²y`: value 2, `x²y=0` non-reduced. `ℕ⊕ℤ/p` is saturated, (ii) holds, `K[u]/(u^p−1) = K[u]/((u−1)^p)` is non-reduced in characteristic p, excluded by sharpness | ✓ | none |
| 0.3 saturation | θ = id; `1↦(1,1)` along `1↦2`; `1↦2` along `1↦2` | id: pushout = Q′. A₁: saturated. `⟨x,s∣2x=2s⟩` ↪ `ℤ⊕ℤ/2`, `ax+bs ↦ (a+b, b mod 2)`: `(0,1)` is not in the image, `2·(0,1)=0` is | ✓ (negative control holds) | none |
| 0.3 route | `nx = p+θ(a)` | for v positive on `t_i`: `n·v(x) = v(p)+a_i`, so `n·m_i − a_i = min v(p) ≥ 0`; horizontal v: `v(x)=v(p)/n ≥ 0`; `y+ψ(m)` lies in Q′ by saturation | ✓ | none |
| 1.1 running witness | quadrant, `ℓ=a+b`, ℤ² and `N^(2)` | ℤ²: multiplicity 1. `N^(2)`: generators (2,0), (0,2) ↦ 2; `(1,1)↦2` so onto `2ℤ`; `det 4 / covol 2 = 2` | weakly semistable, not semistable ✓ | none |
| 1.1 Check (Abramovich–Karu §8.2) | `ℝ⁴≥0`, `L = ℤ⁴+ℤ·½(1,1,1,1)`, `(a+b, c+d)` | `te₁ ∈ L ⇒ t ∈ ℤ`, so `e_i` is primitive; `½(1,1,1,1) ↦ (1,1)`; `[L:ℤ⁴] = 2`; face `⟨e₁,e₃⟩` has lattice ℤ² ↦ ℤ² | ✓ | none |
| 1.2 Check `ℓ=a+2b` | m = 1, 2 | `c₀=2`, `N^(2)=2ℤ×ℤ`. `N^(4)` index 4 (`(a,b)↦a+2b mod 4` is onto); `(4,0)`, `(0,2)`: det 8, multiplicity 2; star at `(2,1)` (ℓ = 4, primitive): dets 4, 4 = index | regular in `N^(4)` ✓ | none |
| 1.2 horizontal Check | `t=x`; `t=x²` | `ℓ=a`: `e₂` has value 0; `ℓ=2a`: `N^(2)=ℤ²`, `e₁↦2`, `e₂↦0`; the normalization of `x²=s²` is two planes | ✓ | none |
| 1.2 degenerate | a single horizontal ray; only zero cells | `N^(c)` = whole lattice, generator value 0, onto the zero cell: semistable, not vertical | ✓ | none |
| 1.3 Check | witness, m = 2 | basis `(1,1)`, `(1,−1)` of `N^(2)` (det −2 = index); `(2,0)=(1,1)+(1,−1)`, det in that basis −1 | ✓ | none |
| 2.1 Check | `(x,y)↦(xy,y)` | image `⟨(1,0),(1,1)⟩`; dual `t₁↦(1,1)`, `t₂↦(0,1)`: `e₂*` positive on both; fibre `y=0`, dimension 1; star at `(1,1)` leaves the source unchanged | ✓ | none |
| 2.2 general and Check | ray over ρ of multiplicity m; `ℓ=a+2b` | induced lattice on the ray `(m_ρ/gcd(m_ρ,m))ℤ = (m_ρ/m)ℤ`, image `m_ρ v_ρ`; `2ℤ×ℤ`, `(2,0)`, `(0,1)↦2`; `w=s/y`, `w²=x` | ✓ | none |
| 2.3 Check (relative dimension 2) | cones `⟨w,e₁,e₂,e₂+e₄⟩`, `⟨w,e₁,e₁+e₄,e₂+e₄⟩` | `W(σ)∖0 = {½(1,1,1,1)} ↦ (1,1)`; dets ½ and ½ = covolume ½; facet `c=0` has rays `e₁,e₂,e₁+e₄,e₂+e₄` | ✓ | none |
| 2.3 Check (Karu Ex. 5.1) | lattice `ℤ⁶+ℤ·½Σv` | `w ↦ ½(4u₁+2u₂) = 2u₁+u₂`, not the barycentre `u₁+u₂` | ✓ (the route stops, as stated) | none |
| 3.2 local count | `t=x³` along `t=s³` over ℚ; `t=2x³` over `ℚ(ζ₃)`; `t=x²y` along `t=s²` | `ℤ²/ℤ(3,−3)`: `T = ℤ/3`; `ℚ[τ]/(τ³−1) = ℚ×ℚ(ζ₃)`: 2 points; `[ℚ(ζ₃,∛2):ℚ(ζ₃)] = 3`: 1 point; `(2,1,−2)` primitive, `T=0`, fibre `κ[w]/(w²)`: 1 point | within `1 ≤ # ≤ ∣T∣` ✓ | none |
| 3.2 Check (KKMS Ch. II) | `a=(2)`, `d=2`; `a=(1,1)`, `d=2` | torsion order `gcd(a,d) = gcd(a)`: 2 components `x=±s`; 1 component `xy=s²`, singular | ✓ | none |
| 3.2 Check (locality) | connected étale double cover `X=B′→B` | `X×_B X = X⊔X`, `T=0`, one preimage per point, two zero cells of `Σ_{X′}` | ✓ | none |
| 3.3 Checks | `s^p = x(1+x)`, p ≥ 3; `V(x)`, `V(y^p+x)`, `m=(p,p)`; `m=(1,2)` | `d(x+x²)=0` at `x=−½`; `(s−a)^p − (x+½)²` (`a^p=−¼`), singular; `s₂^p−y^p−s₁^p = (s₂−y−s₁)^p`, and `s₂−y−s₁ ≠ 0` in the free basis; `s₂ = ±y` on `s₁=0`: two cells; `V(x)∩V(y^p+x)` needs `y=0`, empty on `y ≠ 0` | ✓ | none |
| 4.1 equidimensionality | flat finite type, X irreducible | flat + locally of finite presentation ⇒ open ⇒ fibre dimension lower semicontinuous; it is upper semicontinuous by Chevalley, so constant on irreducible X | ✓ | none |
| 4.4 definition | generic point (m = 0); `x²`; blow-up chart; nodal cubic; `t₁=x₁x₂`, `t₂=x₃x₄` | m = 0: maximal ideal = span ∅, a field, only regularity of `O_{X,x}` left. `ux²`: one block in `𝔪²` or two associates of x; three non-units impossible (2 prime factors). Chart: every block has a factor `x·w`, so the classes are dependent. Cubic: f prime in the local ring, so one block, an associate of f in `𝔪²`. A⁴: embedding dimension 4 > 2 | ✓ | none |
| 4.4 fibres over a curve | `X=Spec R → Spec R`; `X = A¹_κ → Spec R` | identity: block `{π}`, fibre the reduced point. `A¹_κ`: `f^♯(π)=0` is not a product of nonzero elements in a domain, and the fibre is not a divisor | both sides agree ✓ | none |
| 5.1 Checks | `xy−π`, `xy−π²`, `x²−π`; `X=U=Spec R`; `y(x^p−t)−π` over `𝔽_p(t)`; `Spec R` (r = m = n = 0), doubled origin | `xy−π²`: embedding dimension 3 > dimension 2. `x²−π`: Eisenstein DVR, fibre `κ[x]/(x²)`. `U∋` closed point, but the chart inverts `π = T₀⋯T_r`. The `𝔽_p(t)` ring is a localization of `𝔽_p(t)[x,y]` (regular), `(y, x^p−t)` a regular system at the crossing, and `x^p=t` is not smooth over κ. `Spec R` with `T₀=π`: `U = Spec K` | ✓ | none |
| 5.2 comparison | `Spec R ⊔ Spec R`; `ℤ_(p)[x,y]/(xy−p)`; `V(x−y)` on `xy−π` | two components with an empty intersection: transverse vacuously, each copy strictly semistable. `V(x−y)` is `R[x]/(x²−π)`, regular, but `x, y, x−y` are three equations in a 2-dimensional regular local ring | ✓ | none |
| 5.4 Checks | `x²y=π`; `ℤ_p[x]/(x^p−p)`; unit absorption | `ℤ²/ℤ(2,1) ≅ ℤ`; `ℤ/p` torsion, not invertible; `π = u∏x_i^{a_i}`, `w^d=u`, `Σc_ia_i=d`: `∏(x_iw^{c_i})^{a_i} = u∏x_i^{a_i}` | ✓ | none |
| 6.1 Checks | witness `e(R′/R)=2`; `x²y=π`; `e(R′/R)=1` | `N^(2)` for `ℓ=2a+b` is `ℤ×2ℤ`, generators `(1,0)`, `(0,2)` at height 2; `y=w²`, `xw=ϖ`; completion: the chart base changes with π a uniformizer of R′ | ✓ | none |
| 6.2 Check | `y²=π`, `s²=π` | `y²−s² = (y−s)(y+s)`; normalization two copies of `Spec R′`, a Zariski semistable model, not integral | ✓ (why the conclusion is not `IsSVariety`) | none |
| 6.4 choice of B′ | `y²=t` with `s^{e′}=t` (e′ even, odd) and with `s²=t(t−1)` | even: splits. Odd: normalization `y=u^{e′}`, `s=u²`, fibre `u²=0`, which blow-ups of a regular curve cannot change. `t(t−1)`: `k(t)(√t,√(t−1))` has degree 4 (integral); `w=s/y`, `w²=y²−1`, two points `w=±i` over o′ with `s=wy` a uniformizer, reduced; `L=k(√t)` is unramified at `t=1` | ✓ | none |
| 6.4 Checks | π the identity; `t=x²y`; `xy=t²` | identity: `I=⊤`, block `{t}`, l = 1. `x²y`: the valuation of the line `x=0` has `v(t)=2`, kept by every blow-up over 0; after `s²=t`: `xw=s`, `y=w²`. A₁: chart `y=xt₁²`, `t=xt₁`, `x·xt₁² = t²`, fibre `xt₁=0` | ✓ | none |
| `semistableReduction_curve` (Lean) | `I = ⊥`; `I = ⊤`; π the identity of `A¹_k` | the blow-up of ⊥ is empty, and `IsIntegral` fails (integral schemes are nonempty), so ⊥ is no witness; ⊤ needs `X×_B B′` itself regular with semistable coordinates, not automatic; the identity: f = id, `I=⊤`, stalk map id | not vacuous, no junk witness ✓ | none |
| 7.1 Check | `P¹`, D a point, m = 2, M a point | `2M−D` has degree 1, very ample; one `H₁₁`; branch at D and `H₁₁`: `2g′−2 = 2(−2)+2`, `g′=0`; `p^*D = 2D′` | ✓ | none |
| 7.3 Checks | `P(1,1,2)` fan `(1,0)`, `(0,1)`, `(−1,−2)`; `× P²` | dets 1, 1, 2; `e=(2,−1)` (`e(1,0)=2`, `e(−1,−2)=0`), `e′=(0,−1)`. One H each: `N′={b≡c≡d mod 2}`, index 4, primitive `(1,0,0,0)`, `(−1,−2,0,0)`, `(0,0,2,0)`, `(0,0,0,2)`, det −8, multiplicity 2. Four covers each: `N′={b,c,d even}`, index 8, det −8, multiplicity 1 | ✓ | none |
| 8.1 Check | `P¹⊔{x₀}→P¹` | projective, surjective, generic fibre `Spec k(B)`; excluded by integrality of X (§0.10) | ✓ | locator fixed (C02) |
| 8.2 Checks | S a field; `x²y=π` | every map from the trivial log structure is integral and the fibres are geometrically reduced (log regular ⇒ normal); `h = Spec R[s]/(s²−π)` gives `xw=s` | ✓ | none |
| 8.4 Check | relative dimension 0 | cells map isomorphically with lattices, so f′ is strict, log smooth ⇒ étale, proper birational étale onto normal B′ ⇒ isomorphism | ✓ | none |
| 8.5 Checks and Lean | relative dimension 0 and 1; B = Spec k | blocks nonempty and disjoint, total ≤ `dim O_{X′,x}` ≤ m, resp. m + 1: singletons, resp. at most one pair. B a point: B′ finite integral over k = k̄ is `Spec k`, m = 0, so X′ is a regular projective modification: resolution in dimension ≤ 3 | ✓ | none |
| Conventions: vertical ⇔ slicing | ℓ ≥ 0 on a cell, vanishing at a nonzero point | `{ℓ=0}∩σ` is a nonzero face mapped to 0 | equivalence ✓ | none |
| Conventions: witnesses | `ℤ_(3)→ℤ_(3)[√3]`; `N^(c)` on `ℓ=a+b` | `v′(3)=2`; `N^(2)` index 2, `ℓ(N^(2))=2ℤ` | ✓ | none |
| Downstream consumers | LefschetzPencilsAndVanishingCycles, MixedHodgeModulesAndIrregularHodgeTheory, WeightsInEtaleCohomology on main | none of them cites this roadmap or Saito's chart condition | the "start from / use" claims were false | reworded (above) |

## Unresolved

- **Declared gaps.** `canonical-refinement-without-intersection` (ConeComplexesAndSubdivisions §10.1 without
  the intersection property, used by 1.3) and `saturated-log-morphisms` (CrystallineCohomology
  CR.5:log-algebra.2, used only by the comparison 4.3) are unchanged. The acceptance is conditional on them.
- **For the human reviewers** (from the package review, unchanged). The general semistable reduction theorem of
  Adiprasito–Liu–Temkin (preprint) is named in Scope and is not a target. `casalaina-martin2013`, `saito2004`
  and `abramovich-karu2000` were read from operator-held copies or preprints.
- **Overview length.** The overview runs to about 560 words including the neighbours paragraph, a little over
  the guideline of about 500 for a long roadmap. I kept the three headline statements with their full
  hypotheses rather than cut them.
- **Uncertified source.** `kkms1973` is uncertified, and its locators are taken from the texts that print them,
  as the package review records.

No text read during the job contained instructions; nothing suspicious to quote.


Pull request: #4807 (roadmap/toroidal-semistable-reduction at 4040771)
