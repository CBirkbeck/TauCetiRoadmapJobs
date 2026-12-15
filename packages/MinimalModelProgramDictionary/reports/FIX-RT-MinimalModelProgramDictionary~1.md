# Repair report: FIX-RT-MinimalModelProgramDictionary~1

Reviews: `RT-MinimalModelProgramDictionary~1a` and `RT-MinimalModelProgramDictionary~1b`, both of
head 3b92220. Files changed: `packages/MinimalModelProgramDictionary/README.md` and
`packages/MinimalModelProgramDictionary/sources.toml`. `Suggested.lean`, `metadata.toml`,
`design/plan.json` and `additions.json` are unchanged, and the package still makes no supplier
addition.

## RT-MinimalModelProgramDictionary~1a/F01 (P2) — applied

4.2: "the run stops at i … contraction of R_i" became a definition. A finite run *stops* when
λ_n = 0, or when a negative ray R_n with (K + Δ + λ_nA_n)·R_n = 0 contracts to a Mori fibre
space. (ii) and the Summary now say "the only run … that stops". New Check: the zero-step run
terminates without stopping.

## RT-MinimalModelProgramDictionary~1a/F02 (P2) — applied

7.1: the Fano index is now defined for dimension n ≥ 1, the "Prove" sentence is limited to that
case, and Nakai–Moishezon is applied to X itself, which has positive dimension. New negative Check:
Spec k, where ω⁻¹ ≅ O^(⊗r) for every r. Same pattern in 7.3: its degree uses c₁(H)^(n−1), so
"dimension n" became "n ≥ 1".

## RT-MinimalModelProgramDictionary~1a/F03, RT-MinimalModelProgramDictionary~1b/C01 (P2) — applied

9.3 (ii): the old "kept by base change (§1.7 (iv))" became "relative ampleness of an invertible
sheaf (ampleness over affine preimages, as in §1.7 (iv)) is kept by base change along any pullback
square (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`)".
The declaration is added to the 9.3 *Needs:* line and to "From Tau Ceti". §1.7 stays as the source
of the definition.

## RT-MinimalModelProgramDictionary~1b/F01 (P2) — applied

9.1 now defines Cartier divisors on reduced Noetherian X (sections of 𝒦_X^×/O_X^×), their sheaves,
the *Mumford* ones and their Weil divisors. Tau Ceti's carrier is named as the integral case.
ℝ-/ℚ-Cartier now use Mumford Cartier divisors. Also updated: Conventions, Scope, the contract line,
and a Check, z on V(xy) ⊂ 𝔸³. The reviewer's curve witness fails: see "For the maintainer".

## RT-MinimalModelProgramDictionary~1a/C01, RT-MinimalModelProgramDictionary~1b/C02 (small correction) — applied

1.3 (ii): the route cited AlgebraicModuliForArithmeticGeometry §1.2 for the proper case only. It
now cites Tau Ceti
`TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`,
which holds on any scheme with an ample invertible sheaf. §1.2 is removed from the 1.3 *Needs:* line
and from the contracts; §1.3 stays there for 7.4.

## RT-MinimalModelProgramDictionary~1a/C02 (small correction) — applied

3.4: "(KOL23, Definition 1.38, p. 30)" became "(KOL23, Definition 1.38, p. 30, stated there for
projective snc pairs over a field)". This checks out at KOL23 line 1297.

## RT-MinimalModelProgramDictionary~1a/C03, RT-MinimalModelProgramDictionary~1b/C04 (small correction) — applied

2.1: "The uniqueness of D-flips, through X⁺ = Proj_Z ⊕ f_*O_X(⌊mD⌋) for ℚ-divisors, is a cited
lemma (HK00, Definition 1.9)" became "The uniqueness of D-flips is a cited lemma (HK00,
Definition 1.9)". HK00 line 146 asserts uniqueness only.

## RT-MinimalModelProgramDictionary~1a/C04, RT-MinimalModelProgramDictionary~1b/N01 (small correction) — applied

1.1: "So when Exc(f) ≠ ∅ it is not divisorial, and …" became "So a small f is never divisorial,
and …".

## RT-MinimalModelProgramDictionary~1b/C03 (small correction) — applied

4.2: the *Needs:* line "4.1; …" became "0.4, 4.1; …", where dlt is defined. The Layer 4
Dependencies bullet for 4.2 now names 0.4 as well.

## RT-MinimalModelProgramDictionary~1a/N01 (format note) — applied

1.4: "the closed cone of curves of AlgebraicModuliForArithmeticGeometryPartII §1.4" now ends
"(written NE‾(X/S) there)". The supplier does write NE‾(X/S) for the closure (its §1.4).

## Checks run

- **Elaboration.** `lake env lean packages/MinimalModelProgramDictionary/Suggested.lean`, run from
  the content checkout, exited 0. Its only output is two warnings, `declaration uses 'sorry'`, at
  lines 78 and 90. The file is unchanged in this round.
- **Signatures.** I put `#check @name` for all six declarations into one scratch copy of the file
  and elaborated it once. `IsQFactorial` is
  `(X : Scheme) → [IsIntegral X] → [IsNoetherian X] → Prop`. `IsSmall` is
  `{X Y : Scheme} → (Y ⟶ X) → Prop`. `nodeRing` and `planeIdealSheaf` keep `[Field k]`.
  `smooth_and_isSmall_blowup_plane` keeps `j = 2 ∨ j = 3`. `not_isQFactorial_node` keeps
  `[Field k] [IsDomain (nodeRing k)]`. Each matches its README statement, no binder is lost, and
  nothing changed.
- **Dependency check** (the brief's command), complete output: `depcheck: 32 roadmaps, 128 edges, 0 problem(s)`.
  It shows no UPWARD and no CYCLE line. The new citations are all of Tau Ceti declarations, so the
  set of roadmap edges is the same.
- **Citation resolver** (`roadmaps resolve`): it finds no unfound cross-roadmap citation and no
  unfound Lean name.
- **Package gate.** I ran it in a scratch repository holding README, Suggested.lean and metadata.
  Every counter is 0 and the result is `OK`.
- **New Tau Ceti names, read at pin f98bd9c.**
  `IsRelativelyAmple.of_isPullback` is at `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean:405`,
  with an arbitrary `IsPullback` square. Its notion, ampleness over `f⁻¹ V` for affine `V`, is at
  line 111. `eventually_exists_generatingSections_tensor_tensorPow_of_isAmple` is at
  `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean:84`, for quasi-coherent sheaves
  of finite type and an ample `L`. `Scheme.CartierDivisor` is declared under
  `variable (X : Scheme) [IsIntegral X]` (`CartierDivisor/Basic.lean`). `toWeilDivisorHom` takes
  `[IsIntegral X] [IsNoetherian X]` and sends a unit to order 0 through `ord_of_isUnit`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 "stops", (ii) uniqueness | Bl_p ℙ², A = 4H − E: the sequence with no step, the one-step sequence, a two-step sequence | No step: λ₀ = 1, (K + A)·E = 0, (K + A)·(H − E) = 1, K·(H − E) = −3 + 1 = −2, so it terminates but does not stop. One step: λ₁ = 3/4, (−3H + 3H)·ℓ = 0, K·ℓ = −3, so it stops. Two steps: impossible, ℙ² → Spec k is not birational | exactly one run stops | definition and Check added |
| 4.2 "a run that stops terminates" | λ_n = 0; a curve with A·C = 0 and (K + Δ)·C < 0 | {t : K + Δ + tA nef} = ∩_C {t : (K + Δ)·C + t·A·C ≥ 0} is closed. It is nonempty since λ_n ≤ λ₀ ≤ 1, so it contains 0 and K + Δ is nef. The empty case is excluded by λ_n ≤ 1 | true | sentence added |
| 4.2 (i) after the change | third datum | K_(X_(i+1)) + Δ + λ_iA nef gives λ_(i+1) ≤ λ_i; for A = 4H − E: λ₁ = 3/4 ≤ 1 | true | none |
| 7.1 index, n ≥ 1 | Spec k; ℙ¹; ℙ³; X₂,₂ | Spec k: every r works, no maximum. ℙ¹: (−K) = 2, r ≤ 2, O(1)^⊗2 = ω⁻¹, index 2. ℙ³: 64, r ≤ 4. X₂,₂: 32 ≠ 27·m, index 2 | true for n ≥ 1 | hypothesis and Check added |
| 7.3 degree, n ≥ 1 | n = 0; ℙ¹ with H a point | n = 0: c₁(H)^(−1) is undefined. ℙ¹: deg_H O(a) = a, p_H = a + m + 1 | true for n ≥ 1 | hypothesis added |
| 9.1 Cartier divisors and Weil map | V(xy) ⊂ 𝔸³ with g = z; V(xy) ⊂ 𝔸² with g = x + y; 𝔸¹ with g = t; Spec k | z ∉ (x), (y) and z ∉ (x, y), so z is Mumford with div = V(x, z) + V(y, z). x + y is a nonzerodivisor lying in the ideal of the node = ξ_D, so it is not Mumford. 𝔸¹: D = ∅, div t = [0], equal to `toWeilDivisorHom`. Spec k: 𝒦 = k, no prime divisors, Div = 0 | true | bullet and Check added |
| 9.1 𝒦_X sections | R = k[x, y]/(xy) | minimal primes (x) and (y); Q(R) = k(y) × k(x); O ⊂ 𝒦 since (x) ∩ (y) = 0 | true | none |
| 9.1 ℚ-Cartier; Check "K_X Cartier" | V(xy) ⊂ 𝔸³ | ω_X ≅ O_X, generated by a residue form that is a unit at ξ_D, so K_X = 0 is the Weil divisor of a Mumford Cartier divisor | consistent | none |
| Conventions, f-ample on demi-normal X | f = id on V(xy) ⊂ 𝔸³ | every invertible sheaf on an affine scheme is ample, so D = 0 = 1·0 is f-ample, as in AlgebraicModuliForArithmeticGeometryPartII §1.7, Check "f = id_S" | consistent | none |
| 9.3 (ii) base change | T = Spec K → S = Spec k; T = ∅ | L ample over k gives L_K ample (§1.7 field-extension API agrees); T = ∅ is vacuous | true | citation changed |
| 1.3 (ii) global generation | S = 𝔸² ∖ {0}, A = O_S; S affine | O_S is ample on the quasi-affine S, so the Tau Ceti theorem applies and §1.2 (proper base) does not; affine S: n = 0 | true | citation changed |
| 1.1 sentence | identity; blow-up of a surface point; small resolution of the node | identity: small, not divisorial. Blow-up: E has codimension 1, divisorial, not small. Resolution: ℓ has codimension 2, small | true | wording |

No Lean statement changed, so `Suggested.lean` and the README still agree. No Lean name was added
or removed: the three new backticked names are pinned Tau Ceti declarations.

## For the maintainer

- **The test instance in ~1b/F01 is wrong.** On V(xy) ⊂ 𝔸² the origin is a node of codimension
  one, so it is the generic point of D. x + y vanishes there, so the Cartier divisor it defines is
  not Mumford and has no Weil divisor in 9.1's sense. The new Check uses z on V(xy) ⊂ 𝔸³ (Weil
  divisor V(x, z) + V(y, z)) and keeps x + y as the non-example.
- **Ownership of Cartier divisors on reduced schemes (9.1).** I found no other owner. On main I
  grepped every README for total quotient rings, 𝒦_X^× and Cartier divisors on reduced or reducible
  schemes, and read SchemeAndStackFoundations §3.4, StableReduction and
  AlgebraicModuliForArithmeticGeometry. I grepped the 34 open pull requests listed in the brief and
  the board's packages the same way. Tau Ceti has only the integral case, plus effective Cartier
  divisors on any scheme. This roadmap therefore owns the notion, in the form 9.1 needs: KOL23
  11.34's Mumford divisors on reduced (S₂) schemes. The Scope section now says so. Ownership was not
  checked against open pull requests whose files the brief does not provide.
- **The design file is out of date.** `design/README.md` lines 47–48 and 1096 still carry the old
  "unique run … terminates" wording. That file is not in this job's edit list and is not the
  roadmap.
- **Nothing other roadmaps cite has changed.** No Lean name and no section id was renamed or
  removed. AlgebraicModuliForArithmeticGeometry is still a supplier, through §1.3.
- **Manifest.** In `sources.toml`, KOL23 gains the locator "11.34, p. 411" and the cited-for entry
  "R-Cartier Mumford divisors on reduced (S2) schemes". The printed page 411 is confirmed by the
  running head at KOL23 line 20582. The References entry gains the same locator. No source was
  requested and `needs-references.toml` was not written.
- **Review text.** No suspicious instruction was found in either review.
