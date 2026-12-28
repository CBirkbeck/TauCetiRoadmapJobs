# FIX-PKG-CrystalsAndSyntomicWindowsPartV~2

Repair of the package after REV-PKG-CrystalsAndSyntomicWindowsPartV (one review: F01, C01–C03, N01, N02).
The review's text calls F01 "R01" in two of its tables; it is the same finding.

## F01 (P2) — applied

The finding holds. At the pinned Tau Ceti, `TauCeti.GroupScheme.degree` (AlgebraicGeometry/GroupScheme/Degree.lean,
the rank of the kernel, with `degree_pos`, `degree_comp`, `finrank_hom_hom_left`) and `TauCeti.GroupScheme.IsogenyOfDegree`
exist. Mathlib has `AlgebraicGeometry.Scheme.Hom.finrank` (Morphisms/FlatRank.lean). Tau Ceti has
`TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny` (Isogeny/Basic.lean, finite and surjective),
`AbelianVariety.tangentSpaceMap` (TangentSpace.lean, `K`-linear) and `AlgebraicGeometry.Scheme.frobenius` (Frobenius/Basic.lean). Our supplier
AbelianDualityAndLifting §2.3 defines the degree as `Scheme.Hom.finrank` at the origin (design README, §2.3).

Changes:
- `Suggested.lean`: new `isogeny_degree_eq_pow_of_frobenius_kills_kernel` (Layer 1): §1.1 (b) for abelian varieties.
  It says `Scheme.Hom.finrank f 0_B = p ^ finrank_K ker(tangentSpaceMap f)`, and the kernel hypothesis is quantified over schemes with `p = 0`. Four
  imports added. In the docstring: the degree headline's bullet no longer says the degree is missing; the traces bullet no longer lists the degree; the
  height-one bullet now names what the general form lacks (a `k`-linear tangent map at the identity for group schemes other than abelian varieties).
- README: the Acceptance-test bullet is rewritten to match. §1.1 (b) names the Lean statement and its reading. §1.1's *Needs:* and the
  supplier contracts (Mathlib, Tau Ceti) list the new carriers.

The review's probe quantified over schemes `T`, the README over rings. These agree, because the condition is local on `T`. If a ring
hypothesis holds and `U = Spec R ⊂ T` is affine, then `p = 0` in `R`. The absolute Frobenius commutes with open immersions, so
`ι ≫ F_T ≫ x = F_U ≫ ι ≫ x = F_U ≫ ι ≫ t ≫ 0_A = ι ≫ F_T ≫ t ≫ 0_A`, and morphisms that agree on an open cover are equal.
The README and the docstring say this. The general form (any commutative groups) stays in the README, said to be not stated in Lean.
At the pins, a `k`-linear tangent map exists for homomorphisms of abelian varieties and, through the functor of points
(`TauCeti.FunctorOfPoints.tangentMapLinear`), for infinitesimally linear functors. The only instance of the latter is representable functors
(`isInfinitesimallyLinear_yoneda`), which are not tied to `Grp (Over (Spec k))` or its degree.

Pattern: I searched the README, `Suggested.lean` and the additions for every other "degree absent" claim; there was none
besides the three docstring sentences and the Acceptance-test bullet. design/README.md is the accepted design, read-only.

## N01 (format note) — disputed

The proposed change would make the section check fail. I put signed ids on two *Needs:* lines in a scratch copy:
`AbelianSchemesAndArithmeticModuli §A6.44` on §0.4's line and `CrystalsAndSyntomicWindows §§2.3 (e) and 2.3 (h)` on §1.1's line.
`gate --sections` then gave:

```
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md:251: AbelianSchemesAndArithmeticModuli §A6.44: not in the README
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md:407: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
sections: 2 finding(s) against 0acbcf2b2e67 (CYCLE, UNRESOLVED and HELD, ...)
```

UNRESOLVED blocks. The six family roadmaps are board packages, not on main, and the two additions are not yet applied to their
suppliers. The review makes its own suggestion conditional ("When the family's roadmaps and the two additions can be
resolved"), and that condition does not hold. The exact ids stay in each layer's `### Dependencies`, clause by clause,
where the check accepts them. Nothing changed.

## Small corrections and format notes applied

- C01: the Summary now says §0.3 is "the general form of the determinant bound whose case of a local ring with maximal ideal
  `pR`, proved in Tau Ceti, the first headline uses", and that the second headline rests on §0.4. The module docstring says the
  same. This is true: Layer 1's Dependencies cite only `Matrix.pow_finrank_residueKer_dvd_det`, and §2.2 (f) applies §0.4.
- C02: §1.1 (a) now reads "The field `k` has characteristic `p`, since `π(p) = 0`; and if `0 < n ≤ p^d` …". The Summary's first
  headline and the docstring's degree bullet say "onto a field (which then has characteristic `p`)". §1.1 (e) keeps its filed
  "finite field of characteristic `p`": there `π` is only called local in the sentence (the model brings the reduction).
- C03: Scope and ownership now says TransferToTheTorus is a planned roadmap. Its filed target (board: filed text and triage, no
  design; §1(c) "Trace sums and L-fractions") includes the trace sums of abelian schemes over the points of a window such as the
  torus. This roadmap takes nothing from it.
- N02: the README's OAI26lib entry now lists API, KernelAlgebra, TanOver and MixedTate/AV/LieMap, as the manifest's locator does.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel` | `f = id`; relative Frobenius `E → E^(p)`; `F_A` for `dim A = g`; `Fr × id` on `E₁ × E₂`; `[p]` on `E` ordinary and supersingular; `dim A = 0`; `char K = 0`; `T = ∅` | `1 = p^0`; `p = p^1` (`Tan = 0` on a line); `p^g = p^g`; `p = p^1`; `deg [p] = p² ≠ p = p^1`, but the hypothesis fails (`e^p = e ≠ 0`, resp. `u^p ≠ 0` in `k[u]/(u^(p²))`); `A = Spec K`, `f` an isomorphism, rank `1 = p^0`; excluded by `CharP K p`; `Γ(∅) = 0`, so `p = 0` holds and the hypothesis is vacuous | true; the hypothesis is equivalent to "the kernel has height one" (take `T = ker f`); isogenies of abelian varieties are flat (Tau Ceti `flat_of_surjective`), so `finrank` is the true rank, not a junk value | new |
| scheme form vs ring form of the hypothesis | `T` affine; `T` covered by `Spec R_i` | `F_U ≫ ι = ι ≫ F_T` (both: identity on spaces, `p`-th power on sections) | equivalent | stated in README, docstring |
| §1.1 (a), characteristic clause | `π : ℤ_(2) → 𝔽_2`; `π : ℤ_p → 𝔽_p` | `π(2) = 0`, char `𝔽_2 = 2`; `π(p) = 0` since `p ∣ p` | automatic: `k` is a field with `p = 0`, `p` prime | C02 |
| Summary: §0.3 and the first headline | local case vs §0.3 | Tau Ceti lemma: local `R`, maximal ideal `ϖR`, `ϖ^(dim ker)` divides `det`; with `ϖ = p` this is §1.1 (a); §0.3 is not in Layer 1's Dependencies | wording now matches the Dependencies | C01 |
| `TauCeti.GroupScheme.degree` vs rank at the origin (contract) | `f` finite, flat, surjective | `finrank_hom_hom_left`: `finrank f x = degree f (H.X.hom x)` | agrees for finite, flat and surjective `f` (contract wording) | new contract |
| unchanged §0.3, §0.4 Lean | re-elaborated, signatures rechecked | binders as before | match | none |

## Checks run

- Elaboration (`lake env lean packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean` from the content checkout): three warnings,
  all `declaration uses 'sorry'` (lines 90, 106, 134); no error. The needed Tau Ceti oleans were already built.
- Signatures: a scratch copy with `#check @det_mem_maximalIdeal_pow_of_rank`, `@eq_map_of_resultant_tests_of_fixed` and
  `@isogeny_degree_eq_pow_of_frobenius_kills_kernel` appended was elaborated. Every hypothesis is a binder of its own declaration, and
  there is no `variable` block. The new theorem elaborates to `∀ {K} [Field K] (p) [Fact p.Prime] [CharP K p] {A B : AbelianVariety K} (f),
  IsIsogeny f → (∀ T hT t x, x ≫ A.toOver.hom = t → x ≫ toSchemeHom f = t ≫ B.zeroSection → T.frobenius p hT ≫ x =
  T.frobenius p hT ≫ t ≫ A.zeroSection) → (toSchemeHom f).finrank B.zeroPoint = p ^ finrank K (tangentSpaceMap f).ker`, as §1.1 (b) states
  it for abelian varieties. The other two are unchanged.
- Dependency check: `depcheck: 161 roadmaps, 1043 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Section check: `sections: 0 finding(s) against 0acbcf2b2e67 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Full gate, simulated on a scratch clone at the content HEAD (package copied in, `--base` that HEAD): `set_option=0 … imports=0
  no-imports=0 … readme-ids-missing=0 … depcheck=0 gaps=0 metadata=0 … section-check=0 OK`. The clone was deleted afterwards.
- Citation resolver: the same eight leads as before: the six family roadmaps, which are board packages, and the two added ids,
  `AbelianSchemesAndArithmeticModuli §A6.44` and `FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45`. The added ids are still
  free on main: the last units are A6.43 and R07.1.44, and neither id appears in either README at main de949094e. No Lean name was found missing. I
  checked the new library names at the pins myself.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (b) | AbelianDualityAndLifting §2.3 | yes, accepted design | yes | degree over a field = `Scheme.Hom.finrank` at the origin of the target; abelian-variety isogenies = Tau Ceti `IsIsogeny` |
| 1.1 (b) | AbelianDualityAndLifting §1.1 (g) | yes, accepted design | yes | tangent map at the identity; for abelian varieties the Lean form uses Tau Ceti's `tangentSpaceMap` |
| 1.1 (a) | AbelianDualityAndLiftingPartII §1.1 (b) | yes, accepted design | yes | reduction at `p`: `π(x) = 0` iff `p ∣ x`, which gives `π(p) = 0` |

## Ownership against open work

The height-one theorem is this roadmap's §1.1 (b). `roadmaps grep --lean-only 'frobenius_kills|tangentSpaceMap'` found no match on main or
in any open roadmap pull request. A README search for "killed by Frobenius" found only unrelated lines (EnhancedDerivedSheaves,
and a Check of FiniteFlatGroupsAndIntegralPadicHodgeTheory). The structure theorem stays with the addition §R07.1.45. The new
declaration's name is not the qualified name of any roadmap declaration.

## For the maintainer

- New Lean name `TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV.isogeny_degree_eq_pow_of_frobenius_kills_kernel`. No name, id or section
  that other roadmaps cite changed. The supplier additions (`additions.json`, `additions/`) and `design/plan.json` are untouched.
- To compare supplier ids with the newest main, I ran `git fetch origin main` in the content checkout. This updated only its
  remote-tracking ref, not any file or branch.
- `Suggested.lean` now imports four more modules: `Mathlib.AlgebraicGeometry.Morphisms.FlatRank`,
  `TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Basic`, `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace` and
  `TauCeti.AlgebraicGeometry.Frobenius.Basic`.

## Beyond the filed text

- The Lean form of §1(b) for abelian varieties (`isogeny_degree_eq_pow_of_frobenius_kills_kernel`). The README statement keeps the
  filed generality.
- Supplier-contract entries for the carriers of that Lean form: Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`; Tau Ceti
  `TauCeti.AlgebraicGeometry.AbelianVariety`, `AbelianVariety.IsIsogeny`, `AbelianVariety.tangentSpaceMap`, `AlgebraicGeometry.Scheme.frobenius`,
  with `TauCeti.GroupScheme.degree` and `finrank_hom_hom_left` for comparison.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(a) | §1.1 (a) | reworded (C02): the filed "if k has characteristic p and 0 < n ≤ p^d, then n divides p^d" becomes "k has characteristic p, since π(p) = 0; and if 0 < n ≤ p^d, then n divides p^d". The hypothesis is implied by "reduction at p", so the mathematics is unchanged |
| §1(b) | §1.1 (b) | same statement; its Lean form for abelian varieties added (F01) |
| Owned elsewhere: TransferToTheTorus §1(c) | Scope and ownership; §2.2 (e) writes the sum out | reworded (C03): TransferToTheTorus is called a planned roadmap; still not a supplier, as before |
| Why it matters (end goal) | Summary | same; one sentence on Layer 0 reworded (C01) |
