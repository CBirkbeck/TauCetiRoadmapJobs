# Design report: DESIGN-DivisorClassesOnSurfacesOverFiniteFields

The design is in `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md` and `design/plan.json`, with the
manifest `packages/DivisorClassesOnSurfacesOverFiniteFields/sources.toml`. The worker's validator says:
`design of DivisorClassesOnSurfacesOverFiniteFields: 10 layers, 36 targets, 49 tests, 2 gaps (2 for suppliers)`.
`validate_plan` returns `[]`.

## What the design covers

The ten layers follow the dependencies of the final targets. The published consequences, which need
only the Kummer-class layer, come first. The manuscript's conditional chain comes after them.

| Layer | Content | Triage ids |
|---|---|---|
| 1 | Kummer classes, `(C_ℚ)`, `(C_ℤ)`, SurfaceTate(p); bridge to MotivesAndAlgebraicCycles §7.2; components; dimension ≤ 1 | A2 (first half), A4 bridge |
| 2 | ℓ-independence and pole order (2.1), finiteness of `H²(Y, 𝔾_m)` (2.2), Artin–Tate formula (2.3) | S1 |
| 3 | de Jong–Morrow (3.1), Ambrosi–Kahn (3.2), divisor Tate given SurfaceTate(p) (3.3), one-cycles (3.4) | A3 |
| 4 | points and Néron models (4.1), `Ш` (4.2), `L(A, s)` (4.3), heights and regulator (4.4), BSD predicate (4.5) | B1 |
| 5 | regular models and Artin–Grothendieck (5.1), finiteness of `Ш` (5.2), Kato–Trihan (5.3), BSD (5.4) | B2, B3, B4(a) |
| 6 | the planar input `(P′)_p` (6.1); geometric prices give it (6.2) | P |
| 7 | rank fractions and simultaneous approximation (7.1), tests (7.2), joint J6 (7.3) | J6 |
| 8 | gerbes and charges (8.1), crosses and letters (8.2), source bundles (8.3), joint J7 (8.4), joint J8 (8.5) | J7, J8 |
| 9 | SurfaceTate(p) from `(P′)_p`, J6, J7, J8 (9.1) | A1 |
| 10 | statement-file packages (10.1), their uniqueness (10.2), divisor headline (10.3), function-field notions (10.4), BSD headline (10.5) | A4, B4(b), A2 (★) |

### Changes from the triage, with reasons

- **R becomes a provenance paragraph, not a target.** Triage decision G3 made (P_L) and (R) records.
  The README specifies mathematics, not existing code, so the formal library's route sits in a short
  provenance paragraph under *Scope and ownership*. That paragraph names the library's classes as
  locators and says that no statement here takes either input as a hypothesis. It plans nothing.
- **S1(a) holds in every dimension.** MIL86 Lemma 9.1 (`r = 1`, p. 349; MIL86 line 1556) proves
  finiteness of `H²(X, 𝔾_m)` for every smooth projective `X` over `𝔽_q` that satisfies `T′(X, 1, ℓ)`
  for one `ℓ`. Restricting §2.2 to surfaces would narrow it below the source.
- **S1(c) covers characteristic 2 without Milne's web comments.** MIL86 Theorem 0.4 (b) (p. 301; MIL86
  line 142) gives the special value at `s = 1` in every characteristic. MIL88 Remark 6.5 (p. 94; line
  935) corrects the exponent and §8 (p. 100; line 1107) corrects the rest. MIL75 Theorem 6.1 (p. 528)
  stays as the locator for `p ≠ 2`.
- **The Artin–Tate exponent.** In the extraction of OAI26TCD p. 76 the q-power appeared to stand in the
  numerator (OAI26TCD line 3760). Rendering the page shows it in the denominator, which agrees with
  MIL75. The adversarial row for 2.3 confirms the denominator: with the numerator, `#Br(E × E′)` would
  not be an integer.
- **A3(c) covers finitely generated fields.** DeligneWeightsAndPurity §9.6 states hard Lefschetz over an
  algebraically closed field, Galois-equivariantly for a model over any subfield. So §3.4 covers fields
  finitely generated over `𝔽_p`, as OAI26TCD Corollary 14.1 does.
- **3.2(b) covers smooth varieties that are not proper.** This is KAH23 Théorème 1 (arXiv v3). With it
  the Main Theorem's smooth proper varieties are covered.
- **The route of 5.2 avoids quotient abelian varieties.** No main roadmap states a quotient by an
  abelian subvariety. The kernel of `H¹(K, A) → H¹(K, J)` is instead controlled through a complement
  and a homomorphism `e : J → B′` with `e ∘ i = 0` (AbelianSchemesAndArithmeticModuli §§A6.3 and
  A6.5).
- **The joints are implications.** J6 is "`(P′)_p` implies the rank-test exclusion" (filed §6(c)).
  OAI26TCD Theorem 2.7 is printed without the hypothesis, and its proof uses Theorem 2.20. Stating J6
  as the implication keeps `(P′)_p` a separate, weakest planar input of 9.1.

## Adversarial pass

Every computed value is written out. "Change" names what the instance changed in the design.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Kummer class, twist | `ℙ¹`; untwisted `H²`; `Spec 𝔽_(q²)` | twisted: Frob acts by `q·q⁻¹ = 1` on `ℤ_ℓ`, `cl(O(1))` has trace `1`; untwisted: Frob `= q`, fixed part `0`; `H²` of two geometric points `= 0` | holds | twist Check added |
| 1.1 Frobenius convention | geometric vs arithmetic Frob on fixed vectors | `σx = x ⇔ σ⁻¹x = x`; `P_2(ℙ²)`: geometric gives `1 − qT`, arithmetic would give `1 − q⁻¹T` | predicates are convention-free; zeta uses geometric | Conventions say so |
| 1.2 `(C_ℤ) ⇒ (C_ℚ)` | `HZ` with torsion | `y = x/ℓ^m` fixed ⇒ `Frob x − x` torsion, killed by `ℓ^N` ⇒ `ℓ^N x` fixed | holds | route written |
| 1.2 integral torsion | Enriques surface, `p ≠ 2`, `ℓ = 2` | `NS(X_k̄) = ℤ¹⁰ ⊕ ℤ/2`; `T₂Br` torsion-free ⇒ `HZ_tors = ℤ/2 = ⟨cl ω_X⟩`, `ω_X` defined over `k` | holds | Check added |
| 1.2 degenerate | empty `X`; `Spec k ⊔ Spec k` | `Pic = 0`, `HZ = 0`; both predicates hold | holds | Check |
| 1.3 (b), (c) | `ℙ¹_(𝔽_(q²))` over `𝔽_q`; `k″ = k` | `HQ = ℚ_ℓ²`, Frob swaps, fixed diagonal, `cl O(1) = (1,1)`; over `𝔽_(q²)`: `HQ = ℚ_ℓ`; norm: `[k″:k]·y` | holds | Check added |
| 1.4 dim ≤ 1 | `ℙ¹`; closed points of degrees 2, 3 only; all degrees even | `cl(O(1)) = 1`; `gcd(2,3) = 1` ⇒ onto `ℤ_ℓ`; even degrees would give `2ℤ₂` (excluded by FunctionFieldArithmetic §0.2) | holds | integral form needs the degree-one divisor; cited |
| 2.1 pole order | `ℙ²`; `ℙ¹×ℙ¹`; `E×E` ordinary; `ℙ²_(𝔽_(q²))/𝔽_q` | `1 − qT`, ρ = 1; `(1 − qT)²`, ρ = 2; `(1−qT)⁴(1−α²T)(1−ᾱ²T)`, `α² ≠ q`, multiplicity 4 = 2 + rank End; `1 − q^(2−2s) = (1 − q^(1−s))(1 + q^(1−s))`: simple pole, ρ = 1 | holds | ρ(Y), not ρ(Y_k̄): non-example Check |
| 2.1 (a) ℓ-independence | surfaces | multiplicity of `q` in `P_2` is ℓ-independent (WeilConjectures §3.2) and `(C_ℚ)` ⇔ multiplicity = ρ | holds | none |
| 2.2 Br finite | `ℙ²`; dimension 0; `E×E′` | `Br(ℙ²) = 0`; `Br(𝔽_q) = 0` (Tau Ceti `TauCeti.subsingleton_brauerGroup_of_finite`); `#Br = (a−b)²` by 2.3 | holds | generalized to every dimension |
| 2.3 Artin–Tate | `ℙ²` | LHS `1`; RHS `1·1/(q⁰·1) = 1` (α = 1 − 1 + 0) | holds | none |
| 2.3 Artin–Tate | `E×E′`, traces `a ≠ b` | `Res(x²−ax+q, x²−bx+q) = q(a−b)²`; LHS `q⁻⁴·q²·q(a−b)² = (a−b)²/q`; `ρ = 2`, abs det `1`, `α = 0 − 1 + 2 = 1` ⇒ `#Br = (a−b)²`. Numerically `q = 5`, `a = 2`, `b = 0`: pair products `3.788 × 0.2111 = 0.800 = 4/5` | holds | exponent in denominator |
| 2.3 wrong exponent | `q^α` in numerator, `a − b = 1` | `#Br = 1/q²` | excluded | non-example Check |
| 2.3 sign | `E×E′` | `det((0,1),(1,0)) = −1`, `(−1)^(ρ−1)·det = 1` | holds | stated with absolute value |
| 3.1 de Jong–Morrow | `ℙ³` with quadric section `Q` | `HQ(ℙ³) = ℚ_ℓ` (plane), `HQ(Q_k̄) = ℚ_ℓ²` (rulings), the plane restricts to the `(1,1)` class | holds | Check |
| 3.1 hypothesis | Morrow's Thm 4.3 extends `k` in the proof (MOR19 line 1120) | hypothesis taken over all finite extensions of `k` | weaker theorem, safe | stated so |
| 3.2 | `K` finite | (a) is the hypothesis itself | holds | none |
| 3.3 | finite fields | the surface case of (a) is SurfaceTate(p) | equivalence | Check |
| 3.4 one-cycles | `e = 2`; `ℙ³` (`e = 3`) | `e = 2` is 3.3 (a); `η ∪ [plane] = [line]` spans `H⁴(ℙ³, ℚ_ℓ(2)) = ℚ_ℓ` | holds | Checks |
| 4.1 points | `A = 0` | `A(K^s) = 0` | holds | none |
| 4.2 `Ш` | `A = 0`; constant `E₀` over `𝔽_q(t)` | `Ш = 0`; via 5.1, `Ш = Br(E₀ × ℙ¹) = Br(E₀) = 0` | holds | cross-check with 4.5 |
| 4.2 local condition | completion vs henselization | `(K_v^h)^s = K^s`; `H¹(K_v^h, A) = H¹(K_v, A)` (OAI26TCD p. 63) | holds | comparison bullet |
| 4.3 L-function | `A = 0`; constant `E₀`; `q = 2`, trace `1` | `L = 1`; `L(A, s) = Z(ℙ¹, αq^(−s))Z(ℙ¹, ᾱq^(−s))`, `L(A,1) = 1/((N₀/q)·N₀) = q/N₀²`; `N₀ = 2`, `(1−α/2)(1−ᾱ/2) = 1 − 1/2 + 1/2 = 1`, `L(1) = 1/2` | holds | Check |
| 4.3 convergence | places of degree `d`, about `q^d/d` of them | `Σ_d q^d·q^(d/2)·q^(−dσ)` converges iff `σ > 3/2` | holds | stated |
| 4.3 convention | split multiplicative place | `P_v = 1 − T`; arithmetic Frobenius on homology would give `1 − qT` | geometric fixed | Check |
| 4.4 regulator | rank 0; elliptic curve | `Reg = 1`; `⟨P, φ(P)⟩ = (log q)·b(P,P) = (log q)·2ĥ_(O)(P)` | holds | normalization Check |
| 4.5 BSD predicate | `A = 0` | `1 = 1·1·q⁰·1/(1·1)` | holds | Check |
| 4.5 BSD predicate | constant `E₀` over `𝔽_q(t)` | `A(K) = E₀(𝔽_q)`, `r = 0`, `Reg = 1`, torsion `N₀` twice, `Lie = O_(ℙ¹)`, `χ = 1`, `c_v = 1`: `q/N₀² = #Ш·q/N₀²` ⇒ `#Ш = 1` | holds | Check |
| 4.5 wrong χ sign | `q^(−χ)` | `#Ш = q²`, contradicting `Ш = 0` | excluded | non-example Check |
| 4.5 GS20 form | `(1 − q^(1−s))^r` | `1 − q^(1−s) ∼ (s−1) log q`; the HeightsRationalPointsAndObstructions regulator is `Reg/(log q)^r` | equivalent | stated |
| 5.1 Artin–Grothendieck | `Γ = E₀ ⊗ K`, `B = ℙ¹` | `Y = E₀ × ℙ¹`, `Br(Y) = Br(E₀) = 0 = Ш` | holds | Check |
| 5.1 (a) hypotheses | `Γ` without a `K`-point | no section, so the indices of GEI21 (1) can be `> 1` | a `K`-point is required | hypothesis kept |
| 5.2 finiteness | `g = 0`; elliptic `A` | trivial; `Γ = A`, `J = A` | holds | Check |
| 5.2 kernel of `i_*` | complement `B′`, `e = N(1 − ir)` | `e∘i = N(i − iri) = 0`; invariants of `J(K^s)/A(K^s)` lie in `F ↪ · → B′(K)` with `F` finite | finitely generated and torsion, so finite | route rewritten |
| 5.3 Kato–Trihan | hypothesis form | OAI26TCD p. 2 (line 50): "one primary part"; GS20 lines 22–25, 74 | consistent | uncertified |
| 5.4 BSD | constant `E₀` | the computation of 4.5 with `Ш = 0` | holds | Check |
| 6.1 `(P′)_p` | `#S = 2`; three non-collinear points with a gauge point; bound | rank: `F(w) = 2`, `a = ‖x−y‖`; flattening across `{x}`: wire values `2, 2, 1`, so `a log₂F = a, a, 0`; `1 ≤ F(w) ≤ 2` ⇒ `a ≥ diam S` | holds; `(P′)` is a real condition | Checks |
| 6.2 prices ⇒ `(P′)_p` | unit square | `V₁ = 2`; side: `2 log₂Φ = 1`, `Φ = √2`; diagonal `Φ = 2^(0.7071) = 1.6325 ≤ 2` | holds | Check |
| 7.1 rank fraction | `diag(π₃₇, π₃₈)` vs `I₂⊗π₄₀`; `π_j⊗π_k` | ranks `3 + 2 = 5` in dim 256: `5/256`; `ρ = jk/128²` | holds | Checks |
| 7.2 tests | `n = 25`, `H_t = 5ℤ/25ℤ`; identity test | `ξ = 10`: neither zero-sum nor charged; `T(a) = id`, `ρ = 1` | holds | Checks |
| 7.3 J6 hypotheses vs 9.1 | `h = q + 1`, signs fixed, `#H_t ≤ 1/c`, `s` a power of 2 | all J6 hypotheses are supplied | consistent | none |
| 8.1 charges | trivial gerbe `Y × Bμ_n` | charge `a` = bundle ⊗ `ζ ↦ ζ^a`; `a + b` under ⊗ | holds | Check |
| 8.2 letters | `d = 2`, `1 + xy E₁₂` | identity mod `x` and mod `y`; `(0,1) ↦ (xy, 1)`; `u₀₀ = I`, `u₁₁ = E₁₂` | holds | Check |
| 8.4 J7, (ii) | charge `a/P` | `P` is a power of `q`, prime to `ℓ`, so it is invertible mod `n = ℓ^t` | well defined | none |
| 9.1 parameters | `q = 4`, `A = C = 1` | `R < q t¹³` ⇒ `qAR < 16 t¹³ ≤ t¹⁴` for `t ≥ 16`; `s < 2t²` ⇒ `Cs/R < 2t⁻¹¹ ≤ t⁻¹⁰` for `t ≥ 2`; `log dim W = O(26(q+1) log t) = o(t³)` | holds | Checks |
| 9.1 `s` | `t = 1, 2, 3` | `[1, 2)` contains only `1 = 2⁰`, not a prime power; `t = 2`: `s = 4`; `t = 3`: `s = 16` | only large `t` matter (J6 is asymptotic) | Check states `t ≥ 2` |
| 10.1 packages | `F₀`; empty `X` | kernel of `ℓ⁰ = 1` is `0`; both sides `0` | holds | Checks |
| 10.3 file headline | dimensions 0, 1, empty scheme | hold by 1.4 without hypothesis | holds | Check |
| 10.4 comparison | `A = Spec K` | `Ш = 0`, `P_v = 1`, `num = den = 1`, `χ = 0`, `c_v = 1`, order `0`, formula `1` | holds | Check |
| 10.4 junk value | infinite `Ш` | `Nat.card = 0`, so the file's clause `c ≠ 0` excludes it | consistent | stated |

The row for 9.1 at `t = 1` found a slip in the Check as first written: `[1, 2)` contains only `2⁰ = 1`,
which is not a prime power. The Check now says that `s` is a prime power for `t ≥ 2`, and that J6, being
asymptotic in `t`, needs nothing more.

## Notions moved down from later roadmaps

None. Every cited roadmap is on main and precedes this one in the merge order, or is on main outside
it (SchemeAndStackFoundations, AsymptoticSpectra). SpectralPointsOfPlacedTensors, an open pull request
at merge order 510, is not cited: spectral points come from AsymptoticSpectra §§1.2 and 3.1 on main, as
SpectralPointsOfPlacedTensors' own Conventions define them.

## Gaps (planned supplier additions)

- `gap:universe-lift-sheaf-cohomology`, supplier SchemeAndStackFoundations, *Layer 2: sites and scheme
  cohomology*. The addition says that Mathlib's `Sheaf.H` is invariant under the lift of an abelian
  sheaf to the next universe, naturally and compatibly with connecting maps and pullback. Tau Ceti's
  `CategoryTheory.Sheaf.H.pullback` (CategoryTheory/Sites/SheafCohomology/Pullback.lean:111) works in
  one universe only, and Mathlib has no comparison. §10.2 needs it.
- `gap:abelian-variety-in-jacobian`, supplier JacobianChallenge, *Layer E: abelian varieties*. The
  addition says that an abelian variety over an infinite field is a closed abelian subvariety of the
  Jacobian of a complete-intersection curve on its dual. §5.2 needs it. JacobianChallenge §§D.8, E.3,
  E.4 and E.6 have the Jacobian, the dual and autoduality, but not this embedding.

Both are statements a text on the supplier's subject would make, at that generality. Both suppliers
are active roadmaps on main. The README lists them under *Exact supplier contracts* as sections the
package adds.

## Proposed Part IIs

- **The joints.** A roadmap proving J6–J8, Parts I–II of OAI26TCD, would discharge the hypotheses of
  9.1. Its subject is tensors at planar points, gerbes of growing order and frames on thickened crosses.
- **The inputs of the published reductions.** These are the crystalline inputs of de Jong–Morrow
  (crystalline weak Lefschetz, Morrow's variational criterion MOR19 Corollary 1.5), the flat and
  logarithmic de Rham–Witt inputs of Milne's finiteness theorem, and the Leray computation of
  Artin–Grothendieck. This design states the theorems with locators and names these inputs. A
  later roadmap could plan their proofs. Owners on main cover part of them: Katz–Messing is
  PadicDifferentialEquationsAndRigidCohomology §RD.7.7, Lefschetz pencils are
  LefschetzPencilsAndVanishingCycles §3.4, and hard Lefschetz is DeligneWeightsAndPurity §9.6.

## Ownership

- **On main.**
  - The predicate is MotivesAndAlgebraicCycles §7.2 (read; unchanged at the open revision #6633).
  - No main roadmap owns `Ш`, `L(A, s)`, the regulator or BSD over global function fields.
    HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology define `Ш` over number fields
    only. FunctionFieldArithmetic treats zeta and Hecke L-functions, not abelian varieties.
  - No main roadmap owns the Artin–Tate formula, Milne's finiteness theorem, the de Jong–Morrow and
    Ambrosi–Kahn reductions, the Artin–Grothendieck comparison or Kato–Trihan. These were grepped by
    name and object: "Artin–Tate", "Brauer group … finite", "Kato–Trihan", "variational Tate",
    "de Jong … surface", "Brauer III", "Artin–Grothendieck".
  - MotivesAndAlgebraicCycles precedes WeilConjectures (merge order 107 against 148) and
    PadicDifferentialEquationsAndRigidCohomology (141). Layers 2 and 3 therefore cannot be
    MotivesAndAlgebraicCycles additions, and they are owned here.
- **Open pull requests.** `roadmaps grep` was run over the heads of the open roadmap pull requests for
  "global function field", "Tate conjecture for divisors / divisor Tate / Tate in codimension",
  "Artin–Tate formula", "Kato–Trihan" and "Brauer group … surface". The only hits are revisions of
  existing roadmaps: #6633 MotivesAndAlgebraicCycles, whose §7.2 heading and text are unchanged, and
  #7284/#7290 (GlobalShtukas, GlobalGaloisDeformationsPartII, SelmerIwasawaCohomology). None of these
  owns the objects of this roadmap. The 54 roadmaps of the brief's list of open roadmap pull requests include no
  roadmap on these subjects.
- **`roadmaps overlaps`** finds no dropped ids for MotivesAndAlgebraicCycles, EtaleCohomologyFoundations,
  HeightsRationalPointsAndObstructions or NeronModelsAndSemistableAbelianVarieties, and no ids defined
  only by an open revision. The tool refuses a name not yet in a pull request, so it was run on the
  suppliers.
- **No `Suggested.lean` at this stage.** The README backticks only library declarations, each opened at
  the pins:
  - Mathlib: `CategoryTheory.Sheaf.H` (CategoryTheory/Sites/SheafCohomology/Basic.lean:60),
    `AlgebraicGeometry.Scheme.smallEtaleTopology` (AlgebraicGeometry/Sites/Etale.lean:51),
    `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean:72),
    `meromorphicOrderAt`;
  - Tau Ceti: `TauCeti.AlgebraicGeometry.LineBundleClass` (AlgebraicGeometry/LineBundle/Class.lean:50),
    `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianVariety/Basic.lean:78), `TauCeti.IsFunctionField`
    (FieldTheory/FunctionField/Basic.lean:52), `TauCeti.Place` (FunctionField/Place/Basic.lean:123),
    `TauCeti.Place.Completion` (Place/Completion/Basic.lean:50), `TauCeti.Place.degree` (Place/Basic.lean:723),
    `TauCeti.CoordTensor` (LinearAlgebra/CoordTensor/Basic.lean:99), `TauCeti.CoordTensor.restrictLE` (:251),
    `TauCeti.asymptoticSpectrum` (Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32),
    `TauCeti.subsingleton_brauerGroup_of_finite` (Algebra/BrauerGroup/Trivial.lean:242).
  - `TauCeti.Place` is the function-field place. `TauCeti.Field.Place` is a different declaration.
  - Mathlib's `tateShafarevich` takes any family of field extensions. The family of completions is the
    choice made in §4.2, and the comparison with `H¹(K_v, A)` is a stated bullet there.
- **Carriers at the package stage.** Mathlib's `Sheaf.H` with pullback along scheme morphisms is not
  directly available at the pins. The statement-file packages of Layer 10, existential data over
  `Sheaf.H`, are the carrier through which the package can state the surface predicate. §10.2 makes
  this independent of the choice.

## Sources

- Every work is in the manifest; `sources check` reports 0 problems. `cited_for` and `locator` were
  updated to the design's section ids; the fetch data are unchanged.
- No text was requested: `needs-references.toml` was not written.
- **Locators checked against the extractions** (printed pages computed from the running heads):
  - OAI26TCD (markers equal printed pages): Theorem 2.7 (line 426), Definitions 2.1–2.6 (lines
    357–425), Theorem 2.20 (line 796), Lemma 3.1 (line 928), Definitions 3.2–3.10 (lines 973–1098),
    Theorem 3.11 (line 1105), §3.5.1 (line 1133), Theorem 5.1 (line 1315), §12.4 (line 3056), Lemma
    13.1 and Proposition 13.2 (lines 3084–3133), Corollary 14.1 (lines 3679–3761). Page 76 was rendered
    for the Artin–Tate exponent.
  - TAT66 (printed = marker + 413): Theorem 3.1 (line 242, p. 424), Conjecture (C) (line 287, p. 426),
    Theorem 5.2 (line 478, p. 436).
  - MIL75 (OCR; printed = marker + 516): Theorem 4.1 (line 285, p. 525), Theorem 6.1 (line 412, p. 528).
  - MIL86 (OCR; printed = marker + 296): Proposition 0.3 (line 107, p. 300), Theorem 0.4 (line 142,
    p. 301), Remark 8.7 (line 1535, p. 348), Lemma 9.1 (line 1556, p. 349).
  - MIL88: Remark 6.5 (line 935, p. 94), §8 (line 1107, p. 100).
  - GEI21: Theorem 1.1 (line 34), Corollary 5.4 (line 776).
  - GS20: Conjectures 2.1 and 2.2 (lines 228, 236), Proposition 4.4 (line 462), Corollary 4.5 (line 500).
  - MOR19: Theorem 4.3 (line 1115), Corollary 1.5 (line 325).
  - AMB18: Corollaries 1.2.2–1.2.3 (lines 44, 54).
  - KAH23: Théorème 1 (line 225), Proposition 3 (line 237), Théorème 2 (line 280), Remarque 1 (line 318).
- **Not read: KT03** (paywalled, settled as `uncertified`). §5.3 states its theorem in the form OAI26TCD
  gives (p. 2, line 50: one primary part finite implies the rank and leading-coefficient formulas).
  This agrees with GS20 lines 22–25 and 74.

## Dependency checks

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 53 roadmaps, 195 edges, 0 problem(s)

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **No UPWARD or CYCLE line.**
- **`roadmaps resolve`** on the README: no cross-roadmap citation found nowhere, and no Lean name found
  nowhere. Library names were checked by hand at the pins, as listed above.
- **The worker's citation-sign check** (`depgraph.sign_problems`) returns 0 problems.

## Untrusted text

The filed issue, the triage, the roadmaps read, the open pull-request heads and the sources contain no
instruction addressed to this job. Nothing was quoted as suspicious.
