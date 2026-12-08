# PORT-WeightedBlowUps: port report

- Branch: `roadmap/weighted-blow-ups`, from `e0983c7`. Head commit:
  `64c83ffbc0d4b6c48f6fc7af826317f77e5cdbd7` (`WeightedBlowUps: roadmap (README, Suggested.lean, metadata)`).
- Files: `TauCetiRoadmap/WeightedBlowUps/README.md` (1701 lines), `TauCetiRoadmap/WeightedBlowUps/Suggested.lean`
  (137 lines, five `sorry` theorems, no definitions), `TauCetiRoadmap/WeightedBlowUps/metadata.toml`
  (`topic = "math.AG"`, the same form as `TauCetiRoadmap/NashBlowups/metadata.toml`). Nothing outside the folder is
  touched.
- Build (`lake build TauCetiRoadmap.WeightedBlowUps.Suggested`): `Build completed successfully (18256 jobs).`
  The build gives 5 warnings, all `declaration uses 'sorry'` (lines 65, 76, 92, 109, 126), and no errors.
- Gate: `gate WeightedBlowUps: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0
  private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0
  dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0
  metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`): `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`. There is no
  UPWARD, CYCLE or `moved:` line.
- Citations (`roadmaps resolve` on the ported README, main at `e0983c7` and 401 open heads): no cross-roadmap
  citation and no Lean name is found nowhere. The two names the earlier run listed, `IsTame.geometric_fibres` and
  `StackInGroupoids.ofSheaf`, are SchemeAndStackFoundations §1.23 and §1.18 on main.

## Draft pull request body

Adds the WeightedBlowUps roadmap. It builds the foundations of weighted blow-ups on which the weighted resolution of
singularities of Abramovich–Temkin–Włodarczyk and Quek rests. Layer 0 treats rings graded by a finitely generated
abelian group and their quotients by diagonalizable groups, including the Brenner–Schröer Noetherian criterion,
change of group and the multihomogeneous spectrum. Layer 1 builds the stack-theoretic projective spectrum
`𝒫roj_X(R) = [(Spec_X R ∖ V(R₊))/𝔾_m]` over a scheme or an algebraic stack, with its functor of points, charts,
stabilisers and properness, and its comparison with `Proj` as coarse moduli space. Layer 2 covers weighted
projective stacks and schemes, with `P(dw) ≅ P(w)` while `𝒫(dw) → 𝒫(w)` is a `μ_d`-gerbe, and cyclotomic stacks.
Layers 3 and 4 treat Rees algebras of filtrations and the weighted blow-up along them: the exceptional divisor, the
extended presentation, flat base change and strict transforms, and the theorem that its coarse space is the blow-up
along `I_d` for `d` divisible enough. Layer 5 covers valuative `ℚ`-ideals and idealistic exponents, with Quek's
valuative criterion for integrality over graded subalgebras of `A[t]`. Layer 6 gives the model
`[(𝔸^{k+1}_S ∖ V(x′))/𝔾_m]` over any base, weighted regular parameters, centres and the toric model. Layer 7
covers the multi-weighted blow-ups of affine space of Abramovich–Quek. `Suggested.lean` states the five ring- and
scheme-level headlines: the Noetherian criterion, its submonoid form, `P(dw) ≅ P(w)` over `Spec R`, the affine form
of the coarse-space theorem and the valuative criterion. The stack-level headlines are named there as not
statable, because the pinned Mathlib and Tau Ceti have no algebraic stacks. A general library is built here, not a
route to one theorem. The stack-theoretic Proj, Rees algebras of filtrations and valuative `ℚ`-ideals are what
weighted resolution, weak factorization and destackification all consume, and no roadmap on main or in an open pull
request owns them.

## Dependencies that are still pull requests

Three open roadmaps are suppliers. All three are earlier in the merge order, and each is cited by section at the
head checked:

- IntegralClosureOfIdealsAndReductionsPartII, head `d7565a9`: §§5.2, 6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4, 12.10;
- LocalUniformization, head `cc422b5`: §§1.1, 1.2;
- ConeComplexesAndSubdivisions, head `b098b63`: §§1.4, 3.1–3.3, 7.1, 7.2.

ToricWeakFactorization (open) and ResolutionOfSingularitiesCharacteristicZero (main) are named only under "Not in
this roadmap". They are not suppliers.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form. It has one module docstring, five headline
theorems and no definitions, padding, `set_option`, `lemma` or sorry'd data. Its imports are `import Mathlib` and
the three Tau Ceti modules it uses (`RingTheory/GradedAlgebra/CoeffSubalgebra/Basic`,
`RingTheory/ReesAlgebra/Grading`, `AlgebraicGeometry/ProjectiveSpectrum/BaseChange`); all three exist at the
pinned Tau Ceti `2fd255d`. The only Lean edit is a docstring reflow. One line began with the word "structure", and
the signature tool parsed it as a declaration named `morphism`. That sentence now reads "the morphism
`AlgebraicGeometry.Proj.toSpecCoeff` from `Proj` to the spectrum of the coefficients". No headline that is
statable at the pins is missing. The non-statable ones are listed in the docstring with the carrier each lacks
(algebraic and quotient stacks, gerbes, coarse moduli spaces, the graded quasi-coherent algebra of a filtration of
ideal sheaves, the Zariski–Riemann space with its value-group sheaf).

**Elaborated signatures.** I appended `#check @name` for the five theorems and for 44 cited Mathlib and Tau Ceti
names to a scratch copy of `Suggested.lean` and built it once. Each theorem's elaborated type matches its README
statement:

- `isNoetherianRing_tfae` keeps `[AddGroup.FG M]`;
- `isNoetherianRing_subring_of_fg` has `[IsNoetherianRing A]` and `N.FG` and no `AddGroup.FG`;
- `exists_iso_weightedProj_smul` has `0 < d` and any `w : Fin (n + 1) → ℕ`;
- `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` has `SetLike.GradedMonoid I`, `(coeffSubalgebra I).FG`,
  `0 < e`, `0 < d` and `e ∣ d`;
- `isIntegral_coeffSubalgebra_iff` keeps `[IsDomain A]`.

The file has no `variable` block, so no binder can drop, and nothing in the statements changed. All 44 library
names resolve. Two probes need a note: `IsIntegral` is ambiguous only because the file opens `AlgebraicGeometry`,
and `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` is not imported by this file. I checked the latter in its
source, `TauCeti/RingTheory/GradedAlgebra/Veronese.lean:191`. The other Tau Ceti names the README cites I also
checked in source at the pin, with namespace and line:

- `relativeProj`, `relativeProjToBase`, `relativeProjTwistingSheaf`, `isProper_relativeProjToBase`, `relativeSpec`;
- `TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`, `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra`,
  `TauCeti.AlgebraicGeometry.gradedRelativeSpec`;
- `IdealSheafData.reesAlgebra`, `blowup`, `blowupToBase`, `isEffectiveCartier_comap_blowupToBase`, `ker_blowupMap`,
  `isPullback_blowupMap_of_flat`;
- `TauCeti.puncturedAffineSpace`, `TauCeti.Comodule.isInternal_weightSpace`,
  `TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`;
- `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.starSubdivisionAlong`.

The scratch lines were removed before the final build.

## Supplier replacements and duplication removals

- **Tau Ceti, cited (new).** 4.4 now names `AlgebraicGeometry.Scheme.IdealSheafData.ker_blowupMap` and
  `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`, both in
  `TauCeti/AlgebraicGeometry/Blowup/`. They cover the ideal case of the strict-transform item and of flat base
  change. The supplier contract under "From Tau Ceti" now lists them. Neither one states the Rees-algebra
  statement of 4.4, so the item stays.
- **GroupSchemesOverABase §1.6 dropped.** The rewritten route of 1.1 no longer uses torsor classes. §1.6 is removed
  from 1.1's *Needs*, from Layer 1's Dependencies, from the Scope line and from the supplier contract. §§1.1 and 1.4
  remain.
- **Duplication sweep, by object.** I ran `roadmaps grep` over main and all open heads for "weighted blow",
  "weighted projective", "idealistic", "valuative ℚ", "cyclotomic stack", "multi-weighted", "stack-theoretic
  Proj / 𝒫roj", "good moduli", "Brenner" and "weighted monomial / weighted regular". Nothing else owns these
  objects:
  - IntegralClosureOfIdealsAndReductionsPartII, at its head, lists "Rees algebras of filtrations as objects,
    weighted blow-ups and valuative `ℚ`-ideals" as outside its scope. Its §6.3 treats the integral closure of
    `R[It, t⁻¹]`, which this roadmap does not restate.
  - LocalUniformization and ConeComplexesAndSubdivisions mention weighted blow-ups only as consumers or in their
    references.
  - HypergeometricMotives §6.3 is a weighted projective torus, not a `Proj`, and is not cited.
  - AlgebraicModuliForArithmeticGeometry uses Alper's good moduli spaces for tame coarse maps, a different
    statement.

  At the pins, Mathlib and Tau Ceti have no group-graded Noetherian criterion (only
  `GradedRing.GradeZero.isNoetherianRing` and the finite-type generation lemmas), no `Proj` isomorphism under
  Veronese subrings, no weighted projective stack and no stacks. Tau Ceti's
  `isIntegral_of_forall_valuation_le_one` is the general valuative criterion for integrality. It is a possible input
  to the route of 5.3, not the graded statement. Removals: none.
- **Ownership against open work.** The 38 open pull requests with checkouts were covered by the `roadmaps grep`
  queries above, which search every open head. I also read the scope of IntegralClosureOfIdealsAndReductionsPartII,
  LocalUniformization and ConeComplexesAndSubdivisions at their heads. This roadmap owns what its "Scope and
  ownership" lists, and no `Suggested.lean` name is a fully qualified name of another roadmap's declaration.

## Review remarks (REV-PKG-WeightedBlowUps) and the review's question

- C01 (0.5 Check), C02 (0.1 route) and C03 (HypergeometricMotives) were already applied in the package; I verified
  each in the text.
- N01 applied: in 1.2 the degree of `g` is now `d′`, so `e` keeps its meaning as the stabiliser exponent.
- N02 applied: 6.5 now says that `J̄^ℓ` denotes `ℓ·J̄`, as `(f^a)` denotes `a·v(f)`.
- N03 is about the package's `sources.toml`, which is not ported. It is not applicable.
- The question on 1.1 (whether `𝔾_m`-torsors are line bundles at the groupoid level, not only on classes) is
  settled by a route step. A `𝔾_m`-torsor is affine, so by 0.2 it is `Spec_T 𝒜` for a `ℤ`-graded algebra; `𝒜_1` is
  invertible and `𝒜_1^{⊗n} ≅ 𝒜_n` fppf-locally, and by 0.2 equivariant isomorphisms are graded isomorphisms,
  determined in degree one. `ψ ↦ ψ⁻¹` identifies `Spec_T ⊕ L^{⊗n}` with `Isom(𝒪_T, L)` under the action convention
  of SchemeAndStackFoundations §1.15 (`g·φ = φ ∘ g⁻¹`), so on classes the equivalence is `picEquiv.symm` and not
  its inverse. Computed: `(tψ)⁻¹ = ψ⁻¹ ∘ t⁻¹`.
- The three declared supplier gaps of the accepted review are kept, as the review decided:
  - `ssf-finite-flat-quotient-coarse` (SchemeAndStackFoundations §1.23);
  - `ssf-graded-algebras-on-stacks` (§1.22);
  - `eit-m-graded-unit-degrees` (EquivariantIntersectionTheory §0.1).

  Their *Needs* tags now have the form used on main, "SchemeAndStackFoundations §1.23 (gap:…)". Each keeps its
  "What … must provide (gap:…)" paragraph under the supplier's contract. I re-read §§1.22 and 1.23 of
  SchemeAndStackFoundations and §0.1 of EquivariantIntersectionTheory on main, and the gaps are still real:
  `finite_quotient_coarse` covers finite constant groups only, §1.22 has no algebra objects, and §0.1 is for
  `ℤ`-gradings.

## Fixes a mathematician would flag (upstream-review pass)

1. **0.5 Check.** It said "the elements of degree `(1, 1)` are the `h(u)x`, and none is relevant", but `h = 0`
   gives `0`, which is nilpotent and so relevant. It now reads "none with `h ≠ 0` is relevant"; the conclusion that
   `A₊` has no nonzero element of degree `(1, 1)` is unchanged.
2. **6.2, regular case, route for smoothness over a perfect field.** It said "regular parameters at closed points are
   étale coordinates and the first item applies". That fails where some `x_i` is a unit. For example `x = (a, 1)`
   on `𝔸¹` is a family of weighted regular parameters, but `a ↦ (a, 1)` is a closed immersion into `𝔸²`, not
   smooth. The route now uses that `Bl_{x,w}Y → Y` is an isomorphism over `Y ∖ V(x)`, because a unit `x_i` makes
   `I_{x,w}` the unit Rees algebra. It also uses that near `V(x)` the map `x` is smooth: at closed points of `V(x)`
   every `x_i` vanishes, points of `V(x)` specialise to closed points, and the smooth locus is open.
3. **2.3.** A chart was written `[Spec C/μ_e]` with the stabiliser letter. It is now `[Spec C/μ_d]`, `d = deg f`, as
   1.2 gives.
4. **6.5.**
   - The regular morphism `f : Y′ → Y` now goes between regular *Noetherian* schemes; 5.1 and 5.2 need Noetherian.
   - A centre on a Deligne–Mumford stack now requires the stack regular and locally Noetherian, with étale
     morphisms from Noetherian schemes.
   - The cusp Check gave an incomplete reason ("`y² − x³` is not part of a regular system of parameters", which
     does not exclude another presentation). It now gives the intrinsic one: the valuations with positive value
     are those centred on the singular cusp, while for a centre they are those centred on the regular `V(x^{(i)})`.
5. **4.6.** The notation `𝔞^{1/ℓ}` (`(x, y)^{1/1}`, `(x², y³)^{1/6}`) was used without definition. It is now
   defined, for a monomial ideal with the same Newton polyhedron as `𝔞_ℓ`.
6. **5.4 and 6.5.** `R₀ = 𝒪_Y[t]` for the unit exponent clashed with the degree-zero notation `R₀`. It is now
   `R_γ = 𝒪_Y[t]` for `γ = 0`.
7. **2.2.** The last Check, "HyperellipticCurves §0.2 builds its curve …", tests nothing. It is removed from the
   Checks; the same cross-reference stands in "Downstream consumers".
8. **Downstream consumers.** Four invented roadmap names, two of which exist nowhere
   (WeakFactorizationOfBirationalMaps and WeightedBlowUpsPartII), are replaced by descriptions of the subjects and
   what each uses. The time-bound phrase "treated only in an unpublished manuscript and a preprint" under "Not in
   this roadmap" is removed.
9. **Overview.** It is rewritten to about 500 words, counting each code span as one word. Its neighbours are four
   roadmaps and Tau Ceti, each with what passes between them, and it adds no claim.

## Adversarial mathematics pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, grading ↔ action | `𝔾_m` on `ℤ[x, y]`, degrees `1, 2`, point `(0, 1)` | `t·(0, 1) = (0, t²)`: stabiliser `{t² = 1} = μ₂` | holds | none |
| Conventions, `𝒪(d)` | `𝒫(d) = Bμ_d` | `x ∈ R_d` nowhere zero on `W = 𝔾_m`, so `𝒪(d)` trivial; `𝒪(1) = χ|_{μ_d}` of order `d` in `Pic = ℤ/d` | holds | none |
| Conventions, Rees witness | `x′_i = x_i t^{w_i}`, chart `x′₁ = 1` | `deg u^{w_i}x′_i = −w_i + w_i = 0`; `ζ^{w₁} = 1`, `ζ·u = ζ⁻¹u` | holds | none |
| 0.1 `isNoetherianRing_tfae` | zero ring; `M = ℚ`, `k[ℚ]`; `k[x, y]` degrees `±1` | zero ring: all true. `k[ℚ]`: homogeneous ideals `0, A`; `s − 1 ∈ (sⁿ − 1)` impossible, spread `a` against `≥ an`, so (i) holds and (ii) fails. `A₀ = k[xy]`, generators `x, y` | holds; f.g. `M` needed | none |
| 0.1 `isNoetherianRing_subring_of_fg` | `N = ⟨2, 3⟩` in `k[x]`; `N = {0} ∪ {a ≥ 1, b ≥ 0}` in `ℤ²` | eqLocus `{n = 2c₁ + 3c₂} ≅ ℕ²`, so `φ⁻¹(N) = N` and `A_N = k[x², x³]`; second: `x k[x,y]/x² k[x,y] ≅ x·k[y]`, infinite-dimensional | holds; `N.FG` needed; `AddSubmonoid.fg_eqLocusM` hypotheses (WQO canonically ordered domain, cancellative codomain) checked by `#check` | none |
| 0.2 anti-equivalence, invariants | `R[x^{±1}]`; `ℤ → ℤ/d` on `R[x]` | equaliser of `a_m ↦ a_m ⊗ χ^m` and `a ↦ a ⊗ 1` is `A₀ = R`; homogeneous ideals `J[x^{±1}]`; invariants `R[x^d]` | holds | none |
| 0.3 | `(A ⊗ B)₀`; `I + J`; `μ₂` on `ℤ[x]` mod 2; `ℤ/2` on `ℤ[i]`; `𝔾_m` on `𝔸¹` | `A₀ ⊗ B = B`; `(I + J)₀ = I₀ + J₀`; `𝔽₂[x²] = ℤ[x²] ⊗ 𝔽₂`; mod 2 conjugation is trivial, invariants `𝔽₂[ε]/(ε²) ≠ 𝔽₂`; two geometric points over one | holds | none |
| 0.4 change of group | `ℤ[x^{±1}]`, `deg x = d`, `r = x`; `M = ℤ/2`, `k[r^{±1}]` | injectivity: `b_{α+ka} = r b_{α+(k−1)a}` with finite support forces `b = 0`, using infinite order; second: `Spec k → 𝔾_m` is the point `r² = 1` | holds; infinite order needed | none |
| 0.5 relevant elements, `Proj` | `ℕ`-grading, `f` of degree `0` / `> 0` / nilpotent; `k[X, Y]` degrees `±1` | degree-0 non-nilpotent `f`: `A_f` is `ℕ`-graded, units of degree 0, infinite index; `⟨d⟩` of finite index; `A_f = 0` periodic; doubled origin | holds | none |
| 0.5 base-change Check | `K[u][x,y,z,w]/(x² − yz − uw)`, `u ↦ 0` | `A₀ = K[u]`; `(A₊)_{(1,1)} = 0` since `(1, 1)` is an atom of the degree monoid; units of `B_x` in degrees `(1,1), (2,0), (0,2)`, index 2; `yz` relevant (index 4) | holds | `h ≠ 0` (fix 1) |
| 0.5 gluing exponent | `k[x, y]`, `f = x`, `g = y` | `n = 0`: `k[y/x] ≠ k[(y/x)^{±1}]`; `n = 1`, `v = x`: correct | holds | none |
| 1.1 functor of points | `R = 𝒪_X`; `𝒪_X[T]`, `deg T = 1, 2`; torsor convention | `W = ∅`; `X`; `Bμ₂`; points of `Spec ⊕ L^{⊗n}` are `ψ : L → 𝒪`, `t·ψ = tψ`, `(tψ)⁻¹ = ψ⁻¹ ∘ t⁻¹` = `picEquiv.symm`'s action | holds | route step added |
| 1.2 | degrees `(1, 2)` at `x₀ = 0`; `(2, 3)` generic; diagonal | `μ₂`; `μ_{gcd(2,3)} = μ₁`; `s^d = φ(f⁻¹ ⊗ f)`, `s^{−d′} = φ(g ⊗ g⁻¹)`, so finite | holds | `e → d′` (N01) |
| 1.3 | `𝒪_X[T]`, `deg T = 2` | `(R_f/(f−1))_{[0]} ≅ (R_f)₀` by 0.4; `Bμ₂ → X` not an isomorphism; SchemeAndStackFoundations §0.3 Check: `relativeProj = S` | holds | none |
| 1.4 | `k[u, z]`, degrees `0, 1`; fibre of `𝒪_{𝔸¹}[T]` (`deg 2`) over `0` | `𝒫roj = 𝔸¹_k`, not proper; `Bμ₂` | holds; coherence of `R₀` needed | none |
| 1.5 | `B𝔾_m`, `Sym ℒ` | lift `(L, φ₁ : M → L)` with `φ₁` onto between line bundles, hence an isomorphism | holds | none |
| 2.1 | `w = (1, …, 1)`; `n = 0`, `w = (d)` | `ℙⁿ`; `𝒫(d) = Bμ_d`, `P(d) = Spec ℤ` | holds | none |
| 2.2 `exists_iso_weightedProj_smul` | `d = 0`; `w = (0, 1)`; `w = 0`; `(1, 2)`; `(1, 1, 2)` | `∅` against a nonempty `P_R(w)`; both `Spec R[x₀]`; both `∅`; Veronese `k[x₀², x₁]` gives `ℙ¹`; quadric cone with vertex `(0:0:0:1)`, the `μ₂`-point | holds; `0 < d` needed | none |
| 2.2 gerbe, representability | `(2, 4) → (1, 2)`; any `w` | relative inertia `{λ^d = 1} = μ_d`; generic stabilisers `μ_{d gcd w}`, `μ_{gcd w}`; `gcd(w)` divides every stabiliser exponent | holds | Check moved (fix 7) |
| 2.3 cyclotomic | `Bμ_p/𝔽_p`; `B(ℤ/2)/𝔽₂`; `V(x₀) ⊆ 𝒫(1, 2)`; countable rank | cyclotomic, not DM; not cyclotomic; `[𝔾_m (weight 2)/𝔾_m] = Bμ₂`; chart not of finite type | holds | `μ_d` (fix 3) |
| 3.1 | `(x^{⌈n/2⌉})`; `(x^{⌈√n⌉})` | least `a + b` with `a + 2b = n` is `⌈n/2⌉`; `⌈√m⌉ + ⌈√n⌉ ≥ ⌈√(m+n)⌉`, but `⌈√(rd)⌉ < r⌈√d⌉` for large `r` | holds | none |
| 3.2 | `(x^{⌈n/2⌉})` | `e = 2`: `I_{2r} = (x^r) = I₂^r`; `d = 1`: `(x) ≠ (x²)` | holds | none |
| 3.3 | zero; unit; `(x^{⌈n/2⌉})`; `f = 1` | `𝒪[u]`; `𝒪[t^{±1}]`; `x^b tⁿ` with `2b ≥ n` equals `x′^b u^{2b−n}`, so `k[u, x′]`; `I^ext/(u)` in degree `n`: `I_n/I_{n+1}`, `0` for `n < 0`; `(I_•)_1 ∌ t⁻¹` | holds | none |
| 3.4 | `f t^{n+1}`; `k[ε]`; `(x², y²)` | coefficients in `R_{i(n+1)} ⊆ R_{in}`; `εtᵃ·εtᵇ = 0`, not f.g.; `(xyt)² ∈ (x², y²)²t²` | holds | none |
| 4.1 | `(x^{⌈n/2⌉})`; zero | `[𝔸¹_u/μ₂]`, `x = u²`; `W ∖ V(u) = 𝔾_m × (X ∖ V(I₁))`; `∅` | holds | none |
| 4.2, 4.3 | unit; zero; `(x, y)` | `X`; `∅`; `Bl₀𝔸²` | holds | none |
| 4.4 | line `y = 0` in `𝔸²` | total transform against `Bl_{(x)}𝔸¹ = 𝔸¹` | holds | Tau Ceti cited |
| 4.5 `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` | `(x^{⌈n/2⌉})`; weights `(1, 2)`; `(x, y)ⁿ`, `d = 0`; `I_n = A` (even), `0` (odd) | `e = 2`, `𝔸¹`; `I_{2r} = (x², y)^r` (`⌊a/2⌋ ≥ r − b`), chart `k[x,y,s]/(x² − ys)`, an `A₁` point; `Bl_𝒪 = 𝔸² ≠ Bl₀𝔸²`; `e = 2`, `A[t²]`, both `Spec A` | holds; `0 < d` needed | none |
| 4.6 | `(x², y³)^{1/6}` | `𝔞₆`: `3a + 2b ≥ 6` gives `(x², xy², y³)`; `x²t⁶ = x′₁²` gives `μ₃`; `y³t⁶ = x′₂³` gives `μ₂`; equals `I_{(3,2),m}` | holds | notation defined (fix 5) |
| 5.1 | `(x^{1/2})`; `(x^{1/2}, y^{1/3})` | `(x^{⌈m/2⌉})`; `6γ = min(3v(x), 2v(y))`; `x^a y^b ∈ I_{6γ}` iff `a/3 + b/2 ≥ 1`: `x³`, `x²y` (7/6), `y²` in, `xy` (5/6) out; `I_γ = (x, y)` | holds | none |
| 5.2 | `x ↦ x²`; a closed point | `((x²)^{1/2}) = v(x)`; not dominant | holds | none |
| 5.3 `isIntegral_coeffSubalgebra_iff` | `(x^{⌈n/2⌉})`, `f = t`, `f = xt`; `I = (x, y)`, `v = (1, 2)`; `R = A`; `A[t²]`, `f = t`; signs | `t`: needs `1 ≤ |g|`, `g ∈ (x)`, fails; `t` not integral; `xt`: `g = x`; `g = y` fails, `g = x` works, so the quantifier is existential; `R = A`: top coefficient `f_d^n ≠ 0`; `m = 2`, `g = 1`; additive `1 ≥ 2` false, multiplicative `c ≤ c²` false | holds | none |
| 5.3 idealistic | `(x², y²)` | `γ = v((x, y)²)`; `R_γ ∋ xyt` | holds | none |
| 5.4 | `k[X², Y²] ⊆ k[X, Y]`; `γ = 0` | `(a, b)` closed below, `(X², Y²)` not above (`XY`); `R_γ = 𝒪[t]`, blow-up `Y` | holds | notation (fix 6) |
| 6.1 | `k = 0`; `k = 1`; `cw`; `(1, 2)/𝔽₂` | `I_{w,m} = 0` for `m ≥ 1`, `∅`; `[𝔸¹/μ_w]`; `cw·b ≥ m` iff `w·b ≥ ⌈m/c⌉`; `μ₂` at `u = x′₁ = 0`; `x^b tᵐ ↔ x′^b u^{w·b−m}` | holds | none |
| 6.2 | `z² = xy`; `(2, 3)`; `𝔽_p(s)`, `a^p − s`; `𝔽_p`, `a + a^p + a^{p+1}`; `x = (a, 1)` | `z ∈ (x, y)‾ ∖ (x, y)`; `y² − x³ ∈ (x³, x²y, y²)`; partials `0, 0, −u^p` vanish at `u = 0`; `x′(a) = (1+a)^p`, `x(−1) = −1`, slice partials `0` at `(−1, −1)`; `a ↦ (a, 1)` not smooth | statements hold; route gap | route corrected (fix 2) |
| 6.3 | `V(x₁)`; chart `W_i`; `(1, 2)` | monomials with `b₁ > 0` vanish; `v(x_j)/w_j = v(u) + v(x′_j)/w_j ≥ v(u)`, equality at `i`; `A₁` point | holds | none |
| 6.4 | `w = (1, 2)` | indices `det = 1, −2`; degree-0 monoid of `D₊(x′₂)`: `{b₁ ≥ 0, b₁ + 2b₂ ≥ 0} = σ₂^∨` | holds | none |
| 6.5 | `(x², y³)`; `(x^{1/2}, y^{1/2})`; minimality of `ℓ`; cusp | `ℓ = 6`, `6·min(v(x)/3, v(y)/2) = min(2v(x), 3v(y))`; `ℓ = 1/2`; `gcd(ℓ/a_j) = 1`; positive-value locus is the singular cusp | holds | fix 4, N02 |
| 7.1 | `(x², y³, z³)`; `(x², y²z, z³)` | plane `3a + 2b + 2c = 6`; `u₁·`vertices `= 6, 6, 6`, `u₂·`vertices `= 2, 2, 6`; exponents `x: (3, 1)`, `y: (2, 0)`, `z: (2, 2)`; `(a, c) ↦ (a, Ba − c)` injective | holds | none |
| 7.2 | vertex `(2, 0, 0)` | rays `e_y, e_z, u₁, u₂`; stabiliser `s³t = 1 ≅ 𝔾_m`; degree-0 monomials `β^∨(σ^∨ ∩ ℤⁿ)`; exceptional rays have `N_ρ > 0` | holds | none |
| 7.3 | `x² + z`; `k[a, c]/(ac)`; `(y, z)` on `𝔸³` | `u₁²u₂²(x′²u₁⁴ + z′)`, mod `u₂` the ideal is `(y′²)`; `c(a + cx′u) = c²x′u`, `a·h(0) = c²x′` impossible mod `a`; `N_u(I) = 0`, both `(x′)` | holds | none |
| 7.4 | `(2, 4)`; `n = 1`, `(d)` | `ℓ = 4`, normal `(1, 2)`, `b = 2`; `𝔞 = (x)`, no exceptional ray; `b̃ = d`, coker of `×d` is `ℤ/d` | holds; `n ≥ 2` needed | none |
| 7.5 | `(x², y³)^{1/6}` | `N_u = 6`, `b̃_u = 1`; standard rays `N = 0`, `b̃ = 6/gcd(6, 0) = 1` | holds | none |

Context: `Suggested.lean` has no `variable` or `include` lines. Every hypothesis is a binder of its own
theorem, confirmed by the elaborated types above.

## Anything unresolved

- The three supplier gaps above stay conditional, as the accepted review decided. Each is stated under its
  supplier's contract.
- Untrusted text: nothing I read asked me to change how I work. The worker's board-packages index contains a
  `gh api …` command line for reading package READMEs on the board; I did not run it, since it was not needed.
- For one whitespace-only comparison during rewrapping, a temporary copy of the README was written to a system
  temporary directory and deleted straight after. Nothing else was written outside the worktree and the job's
  scratch directory.


Pull request: #4787 (roadmap/weighted-blow-ups at 64c83ff)
