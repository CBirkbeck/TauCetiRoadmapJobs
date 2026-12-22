# FIX-RT-DivisorClassesOnSurfacesOverFiniteFields~1

Repair of red-team round 1 (passes a and b) on `packages/DivisorClassesOnSurfacesOverFiniteFields`.
Three findings, all applied; all small corrections and format notes applied, none disputed.

## RT-DivisorClassesOnSurfacesOverFiniteFields~1a/F01 (P2) — applied

§3.3 (c). Old: "Frob is semisimple on the generalized eigenspace of `HQ(X)` for `ζ`, which lies in the
`ℚ_ℓ`-span of classes on `X_(k_n)`". New: for every `n ≥ 1`, the generalized `1`-eigenspace `W_n` of
`Frobⁿ` is the `Frobⁿ`-fixed space, the `ℚ_ℓ`-span of those classes, with Frob semisimple on it. Consequently,
over `ℚ_ℓ(ζ)`, the generalized `ζ`-eigenspace is an eigenspace inside their `ℚ_ℓ(ζ)`-span. The route was
rewritten to match, and a Check was added (restriction of scalars of `ℙ¹` from `𝔽_(q³)`, `ℓ = 2`).

The witness holds. `T² + T + 1` is irreducible modulo `2`, hence over `ℚ_2`. The `ω`-eigenline of the
cyclic permutation is `h₁ + ω²h₂ + ωh₃ ∉ ℚ_2³`. I used the geometrically connected restriction of scalars,
not the reviewer's `ℙ¹_(𝔽_(q³))` (also admissible under the Conventions), because it matches the setting
of OAI26TCD, Corollary 14.1 (projective, geometrically connected). The existing Check at `ζ = −1` now
reads "at `n = 2` and `ζ = −1`". The pattern search found no other statement that uses an eigenvalue
outside the coefficient field:
- §2.1 (b) uses the eigenvalue `1`.
- §2.4 uses `q ∈ K₀`.
- The docstring of `Suggested.lean` ("semisimple on the generalized eigenspaces … for roots of unity") is
  a summary in the standard sense over `ℚ̄_ℓ` and stays.

No roadmap cites §3.3 (c).

## RT-DivisorClassesOnSurfacesOverFiniteFields~1b/F01 (P2) — applied

§10.2 (b). Old: "through the universe comparison SchemeAndStackFoundations §2.26 … their `HZ_P`, `cycleQ` and
Frobenius are `HZ`, `cl` and Frob of §1.1". New: two comparisons at each finite level. First, the
cohomology of `μ_(ℓⁿ)` as a `ℤ/ℓⁿ`-module sheaf is that of its underlying abelian sheaf, compatibly with
pullback and Kummer connecting maps (EtaleCohomologyFoundations §F.1). Then the lift one universe up
(SchemeAndStackFoundations §2.26).

`EtaleCohomologyFoundations §F.1` is now on the Needs line of §10.2, in the Layer 10 Dependencies, under
`### From TauCetiRoadmap.EtaleCohomologyFoundations`, and in the list of that roadmap's sections under
Scope and ownership. The finding is right, for three reasons:
- The "Carrier and universes" paragraph of EtaleCohomologyFoundations puts its sheaves in
  `ModuleCat.{u} Λ`.
- The paragraph of §F.1 on finite-coefficient cohomology identifies the underlying abelian `D⁺`
  cohomology and pullback with SchemeAndStackFoundations §2.1.
- The filed (★) of §9 cites ECF §F.1 for exactly this step.

## RT-DivisorClassesOnSurfacesOverFiniteFields~1b/F02 (P2) — applied

`additions/abelian-variety-in-jacobian.md` (JacobianChallenge §E.8). The route was rewritten in the
roadmap's own arrangement, under the labels *The curve*, *Vanishing on twists*, *Cohomology of the
restriction* and *The kernel of the restriction map*:
- Surjectivity of `φ_L` is now derived from JacobianChallenge E.3: translation-invariant means
  algebraically trivial, which is incompatible with ample on a positive-dimensional abelian subvariety.
  The manuscript's `PGL` argument is no longer used.
- The Koszul step gives explicit degrees: `Hᵃ(N)` from `H^(a+j−1)(K_j)`.
- E.5 was added to the unit's Needs.

The statement and the Checks are unchanged. The citation of OAI26TCD now reads "Proposition 13.2 and its
proof, p. 62": the closed immersion is shown in that proof, and the proposition itself states the
finiteness of `Ш`.

## Small corrections and format notes

All applied:
- **a/C01.** §10.7 now reads "Prove (a) and (c). (b), the second joint of the formal route, is a named
  input: no statement here asserts it". The scope sentence names only the joint §10.7 (b). Pattern: the
  Summary sentence "No statement here asserts … a joint statement" now excepts the first of the library's
  two joints, which the theorem of Kato and Trihan gives, since §10.7 (a) is proved through (c).
- **a/C02.** §6.1 names SpectralPointsOfPlacedTensors §1.2 for the wire `E_xy(2)`. It was added to the §6.1
  Needs, the Layer 6 Dependencies and that supplier's contract.
- **a/C03, b/N01.** Several texts add a §2.26 to SchemeAndStackFoundations. Nothing is edited: the second
  to merge renumbers its addition and its citations.
- **a/N01.** The route of §10.3 now reads "(c) is the headline with the planar input and the joints as
  hypotheses".
- **a/N02.** The route of §4.3 (c) names DeligneWeightsAndPurity §0.10 (ii), the link between traces of
  powers and `det(1 − tF)`, as WeilConjectures §1.4 uses it. The section was added to the §4.3 Needs, the
  Layer 4 Dependencies, the DeligneWeightsAndPurity contract and its list under Scope and ownership.
- **b/C01.** The route of §2.2 now obtains finiteness of `H²(Y, μ_ℓ)` from EtaleCohomologyFoundations §F.3
  over `k̄`, carried to `Y` by Hochschild–Serre (§2.15, already on the Needs line).
- **b/C02.** The route of §4.2 now applies SchemeAndStackFoundations §0.31 to the affine coordinate ring and
  the maximal ideal of `v`. That henselization is the local one by *henselization_recognition* of §0.13,
  which was added to the Needs line, the Layer 4 Dependencies, the SchemeAndStackFoundations contract and
  its list under Scope and ownership.
- **b/N02.** The "… there" citations now carry the roadmap's name:
  - §4.4 (b): HeightsRationalPointsAndObstructions §0.10;
  - §6.2: ArithmeticTensorPrices §§9.2 (b) and 9.3 (c);
  - §8.1: AlgebraicModuliForArithmeticGeometry §§4.2, 4.3;
  - Downstream consumers: PlanarPricesInPositiveCharacteristic §6.3, RankTestsAndBlockApproximation §§7.3
    and 8.7.
- **b/N03.** The §2.26 unit writes `CategoryTheory.Sheaf.H.pullback` (Tau Ceti,
  `CategoryTheory/Sites/SheafCohomology/Pullback.lean`, namespace `CategoryTheory.Sheaf.H`) and lists it on
  its Needs line.

## Checks run

- **Elaboration.** `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`, run
  from the content checkout: exit 0, no output. `Suggested.lean` is unchanged and declares nothing, so the
  `#check @name` comparison has no declaration to compare.
- **Dependency check:** `depcheck: 80 roadmaps, 313 edges, 0 problem(s)`. There is no UPWARD, CYCLE or
  moved line.
- **Section check:**
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)`
  and `sections: 0 finding(s) against ac2fbb0b0ef5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **`roadmaps resolve`** reports only `JacobianChallenge §E.8`, which is this package's own addition. It
  reports no Lean names.

No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10.2 | EtaleCohomologyFoundations §F.1 | yes, main | yes | finite-coefficient cohomology: underlying abelian `D⁺` cohomology and pullback identified with SchemeAndStackFoundations §2.1 |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, main | yes | unchanged: Kummer first Chern class |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, main | yes | unchanged |
| 10.2 | SchemeAndStackFoundations §2.26 | package addition | yes | universe lift, connecting maps and pullback |
| 6.1 | SpectralPointsOfPlacedTensors §1.2 | yes, head of its open pull request | yes | `E_ab(q) = Δ_{a,b}(q)`, the unit tensor `⟨q⟩` on `{a, b}` |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness for proper schemes over a separably closed field, used over `k̄` only |
| 2.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | Hochschild–Serre |
| 4.2 | SchemeAndStackFoundations §0.13 | yes, main | yes | *henselization_recognition*: `S = O_(B,v)^h` is ind-étale over `R`, `R/m ≅ S/mS`, `(S, mS)` henselian |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, main | yes | *IsGRing.henselization_adicCompletion* for `R` of finite type over `ℤ` and any ideal |
| 4.3 | DeligneWeightsAndPurity §0.10 | yes, main | yes | (ii): `−tD′/D = Σ Tr(Fⁿ)tⁿ` |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | unchanged |
| 4.4 | HeightsRationalPointsAndObstructions §§0.10, 0.21 | yes, main | yes | renamed from "there" only |
| 6.2 | ArithmeticTensorPrices §§9.2 (b), 9.3 (c) | yes, main | yes | renamed from "there" only |
| 8.1 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes, main | yes | renamed from "there" only |
| E.8 (addition) | JacobianChallenge E.3 | yes, main | yes | translation-invariant ⇔ algebraically equivalent to zero; `dim A^∨ = dim A` |
| E.8 (addition) | JacobianChallenge E.5 | yes, main | yes | `φ_L` as a homomorphism `A → A^∨` |
| E.8 (addition) | SchemeAndStackFoundations §§2.6, 2.20, 4.13 | yes, main | yes | unchanged: Serre vanishing, Serre duality, Bertini |
| 2.26 (addition) | Tau Ceti `CategoryTheory.Sheaf.H.pullback` | yes, pin | yes | `SheafCohomology/Pullback.lean`, line 111 |

## Adversarial pass on the changed text

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.3 (c), new form | `ℙ¹_k`, any `n` | `HQ = ℚ_ℓ`, `F = 1`, `W_n = ℚ_ℓ = ℚ_ℓ·cl O(1)`; for `ζ ≠ 1` the generalized eigenspace is `0` | holds | none |
| same | empty `X`; `Spec k′` | `HQ = 0`; every space is `0` | holds | none |
| same | quadric with swapped rulings, `n = 1, 2` | `W_1 = ℚ_ℓ(1,1)`; `W_2 = ℚ_ℓ²`, `F² = 1`, `F` = swap semisimple; `ζ = −1 ∈ ℚ_ℓ`: eigenvector `(1, −1)` in the span of the ruling classes on `X_(k_2)` | holds | Check reworded |
| same | restriction of scalars of `ℙ¹` from `𝔽_(q³)`, `ℓ = 2` | char. poly `T³ − 1`; `T² + T + 1` irreducible modulo `2`; `ω ∉ ℚ_2`; `W_3 = ℚ_2³`; eigenvector `h₁ + ω²h₂ + ωh₃` (`F` of it is `ωh₁ + h₂ + ω²h₃`, equal to `ω` times it) | new form holds; old form undefined or false | Check added |
| same | `ℓ = 2`, `ζ = i` of order `4` | `ℚ_2(i)/ℚ_2` of degree `2`; `T⁴ − 1` splits over `ℚ_2(i)` with distinct roots | holds | none |
| same, wrong model | a Jordan block of `F` at `ζ` | excluded: `Fⁿ − 1` kills `W_n`, and `Tⁿ − 1` is separable in characteristic `0` | excluded | none |
| §10.2 (b), new chain | `ℙ¹_k̄`, `μ_(ℓⁿ)` | module sheaf `H² = ℤ/ℓⁿ` → same group for the abelian sheaf (§F.1) → same for the lift (§2.26); `c₁(O(1))` goes to a generator at each step (Check of §1.1) | holds | none |
| same, without §F.1 | `Λ = ℤ/ℓⁿ` | the forgetful functor to abelian sheaves has the non-exact left adjoint `Λ ⊗ −`, so it does not preserve injectives, and the identification is a theorem, not a tautology | the step is needed | citation added |
| E.8, finite kernel of `φ_L` | `L = O(H)` ample on `E₁ × E₂`; `L = p₁^*O([0])` | first: no positive-dimensional `B` (degree on a curve in `B` is `> 0`); second, not ample: `K(L) ⊇ 0 × E₂` and `L|_(0×E₂)` is trivial | ampleness is used and stated | none |
| E.8, vanishing | `g = 2`, `M = O`, `j = 1` | `H⁰(O(−H)) = H²(O(H))^∨ = 0`, `H¹(O(−H)) = H¹(O(H))^∨ = 0`; `H²(O(−H)) = H⁰(O(H))^∨ ≠ 0` (not claimed) | `i < g` is sharp | none |
| E.8, Koszul degrees | `g = 1`; `g = 2`; general `a ≤ 1` | `N = 0`; `Hᵃ(N) = Hᵃ(M(−H))`, `0` for `a ≤ 1`; `a + j − 1 ≤ j ≤ g − 1` | holds | none |
| E.8, translate | `M⁻¹ = t_x^*O(jH) ⊗ O(−jH)` | `M(−jH) = t_x^*O(−jH) ⊗ O(jH) ⊗ O(−jH) = t_x^*O(−jH)` | holds | none |
| §2.2 route | `Y = ℙ¹/𝔽_q`, `μ_ℓ` | `H¹(ℙ¹_k̄, μ_ℓ) = 0`, `H²(ℙ¹_k̄, μ_ℓ) = ℤ/ℓ`; Hochschild–Serre: `H²(Y, μ_ℓ) = (ℤ/ℓ)^Γ`, finite | holds | none |
| §4.2 route | `R = 𝔽_q[t]`, `m = (t)` | `R^h` along `m` is `𝔽_q[t]_(t)^h`, local; completion `𝔽_q[[t]]` | holds; for non-maximal `I` (§0.31 Check, `ℤ[t]`, `(t)`) `R^h` is not local, which is why `I` is the maximal ideal | none |
| §4.3 route | `A = 0` | `V = 0`, all `Hⁱ_c = 0`, `L = 1` on both sides | holds | none |
| §10.7, (b) as named input | `A = Spec K` | `Ш = 0`; (b) holds with any `ℓ ≠ char K` (its Check) | unchanged | none |

## Maintainer notes

- No name or section id that other roadmaps cite was changed. §3.3 (c) is restated; no roadmap cites it.
- The JacobianChallenge §E.8 unit keeps its id, its title and its statement. Only its route and its Needs
  (E.5 added) changed. The SchemeAndStackFoundations §2.26 unit changed only in the namespace of one name
  and its Needs line.
- Ownership against open pull requests: no new object was introduced. The overlap file's only leads are the
  §2.26 collisions (a/C03, b/N01).

## Beyond the filed text

- §3.3 (c): the statement on `W_n` for every `n`, and its consequence over `ℚ_ℓ(ζ)`.
- A new Check (restriction of scalars from `𝔽_(q³)`, `ℓ = 2`).
- New supplier citations on Needs lines: SpectralPointsOfPlacedTensors §1.2 (§6.1),
  SchemeAndStackFoundations §0.13 (§4.2) and DeligneWeightsAndPurity §0.10 (§4.3).
- EtaleCohomologyFoundations §F.1 (§10.2) is a filed citation restored, not an addition.

## Doubts about the filed text

None new.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 (planar input) | §6.1 | same; the citation of SpectralPointsOfPlacedTensors §1.2 for the wire was added (a/C02) |
| §8 (twisted bundles on a cross) | §8.1 | same; citations of AlgebraicModuliForArithmeticGeometry §§4.2, 4.3 written with the roadmap's name (b/N02) |
| §9 (★), the comparison of the finite levels | §10.2 (b) and the SchemeAndStackFoundations §2.26 addition | same; the filed citation of EtaleCohomologyFoundations §F.1 for module sheaves against abelian sheaves, dropped earlier, is restored (b/F01) |
| §11 (headline (A)) | §10.3 | same; one route sentence reworded (a/N01) |
| §12 (joints of the formal route) | §10.7 | reworded: (b) is marked as a named input, as the filed "Nothing here asserts … a joint" and status T3 (no route) have it; the statements are unchanged (a/C01) |
| §14 (c), semisimplicity "at roots of unity" | §3.3 (c) | corrected: RT-DivisorClassesOnSurfacesOverFiniteFields~1a/F01. Filed: "semisimplicity of Frobenius on H²(1) at roots of unity". Now: on the generalized `1`-eigenspace `W_n` of `Frobⁿ` for every `n`, and over `ℚ_ℓ(ζ)` on the generalized `ζ`-eigenspace, inside the `ℚ_ℓ(ζ)`-span of classes on `X_(k_n)` |
| §14 (c), finite Brauer group | §2.2 | same; route sentence only (b/C01) |
| §14 (d), the closed immersion into a Jacobian | §5.2 through JacobianChallenge §E.8 | same statement; the route of the unit was rewritten (b/F02) |
