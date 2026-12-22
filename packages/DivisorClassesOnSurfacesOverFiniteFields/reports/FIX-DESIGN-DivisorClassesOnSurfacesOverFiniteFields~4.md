# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~4

This round changed three files: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`,
`design/plan.json` and `sources.toml`. The package is at the design stage, so it has no `Suggested.lean`.
There was nothing to elaborate and no `#check` comparison to run. The review is
REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~3. Its findings are F01–F05, which its adversarial
table calls R01–R05. It has no small corrections and no format notes.

## F01 (P2) — applied

§3.5, old: the blow-up's `Pic ⊗ ℚ` is spanned by `π^*Pic(X)` and "the exceptional divisor". New: (c), the
pencil case, writes `L″ = π^*M + Σ_i a_i·O(E_i)`, with one `E_i` per component `Z_i` of the base locus
(§5.7). It restricts each: to `O_X(Y_j)|_Y` if `dim Y ≥ 2`, by a degree ratio on curves. Check: two conics
over `𝔽₅`.

## F02 (P1) — applied

Old: only §10.5, given SurfaceTate(p); Provenance said no statement takes the formal inputs. New, as
filed:
- §6.3 states `(P_L)` (filed §4 (d));
- §10.6 states (R), (R₀) and (R) ⇒ (R₀) (§5);
- §10.7 states joints (a) and (b) (§12);
- §10.8 states the headline given `(P_L)`, (R) and §10.7 (§13).

§§5.4 and 10.5 stay.

## F03 (P2) — applied

§10.4, old: names only ("`0`-families", heights "of extending sections", continuations "in the
variable"). New: one bullet per filed notion, with its quantifiers: `0`-families before `Dual`; both
model clauses and the limit in `NT`; every `Continuation` clause; volume and restriction data; Néron
models; local data. Check: `(0, 1)` is no continuation; `(1, 1)` is.

## F04 (P2) — applied differently

Old: "a section the package adds at the end of that layer", and gap prerequisites in the plan. New:
SchemeAndStackFoundations §2.26 and JacobianChallenge §E.8, the next free ids, with full units
(statement, route, prerequisites, Checks) in the contracts and plan gaps; §§5.2 and 10.2 cite them.
Differently: `additions.json` and unit files are package-stage, outside this lane.

## F05 (P2) — applied

§3.5 (b), old: "`O_X(Y)` very ample". New: ample again (MOR19, Corollary 1.5); (c), the pencil case,
is the intermediate result. (b)'s route: a cyclic cover `w^n = s_B`, `n` prime to `p`, where (c)
applies, then a norm and Gysin injectivity. The README records the source's gap (p. 8) and error
(p. 9). Check: theta divisor.

## Evidence for F01 and F05 (MOR19)

- MOR19 lines 330–353, proof of Corollary 1.5:
  - Morrow chooses a second member of `|O_X(Y)|` so that the pencil's base locus is smooth;
  - he blows the base locus up;
  - he writes the extended line bundle as a pullback times one power of the exceptional divisor.
- MOR19 lines 354–362 (Remark 1.6) say that the case `dim X = 3` is the interesting one.
- **The pencil step is a gap.** Take a non-hyperelliptic genus-3 curve. Its smooth theta divisor `Θ`
  has `h⁰(O(Θ)) = 1`: a principal polarisation has one section. So `|O(Θ)|` is a single point and
  contains no pencil.
- **The single exceptional divisor is an error.** By SchemeAndStackFoundations §5.7
  (`chow_blowup_formula`), the divisor classes of the blow-up are `CH¹(X) ⊕ CH⁰(Z)`, and
  `CH⁰(Z) = ℤ^(π₀(Z))` for a smooth centre `Z`.
- **Two conics over `𝔽₅`.** Take `Y = V(x² + y² − 2z²)` and `Y′ = V(x² + 2y² − 3z²)`.
  - Both are smooth: their determinants are `−2` and `−6 ≡ −1`, both nonzero mod 5.
  - `(±1, ±1, 1)` lies on both, since `1 + 1 − 2 = 0` and `1 + 2 − 3 = 0`.
  - At `(1, 1, 1)` the gradients are `(2, 2, −4)` and `(2, 4, −6)`. Their cross product is
    `(4, 4, 4) ≠ 0` mod 5, so the curves meet transversally there.
  - By Bézout, these four points are the whole intersection.
  - So the base locus `Z` is four reduced rational points, and `Pic(X′)` has rank `1 + 4 = 5`.
- **Route of (c) in the curve case.** `Y ≅ ℙ¹`, so `H²_crys(Y)` is one-dimensional and the degree fixes
  `c₁`. `E_i·Y = 1` and `O(Y)|_Y` has degree `4`, so `c₁(O(E_i)|_Y) = c₁(O(Y)|_Y)/4`.
- **Route of (b).**
  - Pick `n ≥ 2` prime to `p` with `O(nY)` very ample. Bertini over `k̄` gives a smooth `B ∈ |O(nY)|`
    with `B ∩ Y` smooth.
  - The cyclic cover is `X̃ = {w^n = s_B}` in the total space of `O_X(Y)`. It is smooth when `n` is
    prime to `p` and `B` is smooth. `φ` is finite flat of degree `n`, and `w` is a section of
    `φ^*O_X(Y) = O(Ỹ)`.
  - `w` and the equation of `Ỹ` span a pencil on `X̃` with base locus a copy of `B ∩ Y`. That locus is
    connected on each component of `Ỹ` of dimension at least two, by weak Lefschetz in degree zero
    (EtaleCohomologyFoundations §F.7).
  - The norm step uses `sectionNorm` (SchemeAndStackFoundations §3.5) and `φ^*φ_*D = Σ_(g∈μ_n) g^*D`.
  - Injectivity of `φ_Y^*` uses `φ_(Y*)φ_Y^* = n`, from MotivesAndAlgebraicCycles §2.9 (b′) and the
    projection formula.

## Evidence for F02 and F03 (filed text and OAI26lib)

- **Filed statuses.**
  - §4 (d): `(P_L)` is a named input.
  - §5: (R) is a named input; (R) ⇒ (R₀) is T2.
  - §12: (a) is T3 given (R); (b) is T3 given `(P_L)` and (R); both are transcriptions.
  - §13: T1 given `(P_L)`, (R) and §12.
  - §§6.3, 10.6, 10.7 and 10.8 keep these hypotheses and statuses. §10.7 (c) and its route are extra; see
    Beyond the filed text.
- **OAI26lib, read as data. The line numbers are those of the extraction.**
  - Resolution/Statement.lean lines 98–109: `SupportedLogResolution`. Its clauses (i)–(iii) match §10.6.
  - FunctionFieldBSD/Resolution/Spec.lean lines 26–31: `Resolution.Available`, which is (R₀).
  - FunctionFieldBSD/SpectralPrices/Spec.lean lines 17–19: `Prices.Existence`.
  - Schanuel/TensorPrice/Basic.lean:
    - lines 77–82: `IsPrice`, with the laws zero, nonnegativity, multiplicativity, restriction and
      covering;
    - lines 60–63: the span test (`AsymptoticSpan`). Its size condition is empty unless `K` is a number
      field.
  - FunctionFieldBSD/LFunctions/KatoTrihan.lean lines 17–20: `KatoTrihan`.
  - FunctionFieldBSD/TateShafarevich/Spec.lean lines 28–30: `MinSha`.
- **OAI26lib FunctionFieldBSD.lean, for F03. These are the definitions §10.4 now restates.**
  - `AlgTrivial` 244–250: connected, separated, quasi-compact, locally of finite type `T`; values `L` and
    `0` at two points.
  - `Family0` 257–261: zero on the zero section, and algebraically trivial on every geometric fibre.
  - `Dual` 265–270: a `0`-family; a unique `f` for every `0`-family on every `A × T`; the
    theorem-of-the-square clause.
  - `Model` 282–288: proper, flatness not asked; the extending section.
  - `NT` 303–310: a model exists; for every model, unique extending sections; for every model and every
    extending sequence, `height(s_n)/n² → h`.
  - `Continuation` 551–557:
    - `den ≠ 0`;
    - a half-plane `Re s > c` on which every factor, `den` and `L` are nonzero;
    - unconditional convergence there.
  - `VolumeData` 659–666 and `Restrictions` 696–709.

## Evidence for F04 (additions)

- **Next free ids.**
  - In TauCetiRoadmap/SchemeAndStackFoundations/README.md on main, Layer 2 ends with §2.25 (line 6669).
  - In TauCetiRoadmap/JacobianChallenge/README.md, Layer E ends with §E.7 (line 1040).
  - The board's next-id scan gives 2.26 and E.8.
- **SchemeAndStackFoundations §2.9a (lines 5202–5224) is not the needed comparison.**
  - It lifts sheaves from the big fpqc site in universe `u` to the big fppf site in universe `u + 1`.
  - It is not the all-degree comparison on the small étale site.
  - §10.2 does not cite it.
- **The JacobianChallenge addition is the closed-immersion statement.** That is, injectivity on geometric
  points and on tangent spaces, not an isogeny factor.
- **Simulation.** In scratch, I built a package from the plan gaps and ran
  `additions.package_problems`, `apply_package` and `supplier_addition` against main.
  - All three returned no problems for either unit.
  - The units land as `### 2.26 Universe invariance of sheaf cohomology`, after §2.25 and before
    `### Examples` of Layer 2.
  - They land as `### E.8 Abelian varieties in Jacobians of curves`, after §E.7 and before
    `### Examples` of Layer E.
  - The scratch package was deleted.

## Checks run

**Dependency gate** (`gate --candidate … --only DivisorClassesOnSurfacesOverFiniteFields --order
merge-order/ORDER.txt`): no UPWARD and no CYCLE line.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 270 edges, 0 problem(s)
```

**Section gate** (`gate --sections … --name DivisorClassesOnSurfacesOverFiniteFields`): no CYCLE,
UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**
- `validate_plan` gives `[]`. The design summary is "10 layers, 42 targets, 64 tests, 2 gaps (2 for
  suppliers)".
- The README sections and the plan ids agree, and the plan has no cycles.
- The plan keeps three earlier forward references: 2.2 → 2.4, 2.3 → 2.4 and 3.1 → 3.5.
- `plan.json` round-trips in the board's format.
- `manifest_text_problems` and `validate_manifest` on `sources.toml` both give `[]`.
- `roadmaps resolve` reports one item: "JacobianChallenge §E.8: JacobianChallenge has no E.8 (checked
  main)". This is the planned addition. It finds no missing Lean names.
- A grep of the README for forbidden phrases, HTML comments, line locators and `$` finds nothing.

## Supplier citations added in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | EtaleCohomologyFoundations §F.7 | yes | yes | weak Lefschetz for a smooth ample hyperplane section, an isomorphism below the middle degree; used in degree zero, for connectedness |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes (already cited) | yes | now also (b′), `cl(f_*α) = f_*cl(α)`, the projection formula of the Gysin maps, and the curve statements (`c₁` by degree) |
| 3.5 | SchemeAndStackFoundations §5.7 | yes (already cited) | yes | `chow_blowup_formula`: one summand `CH⁰(Z)`, one generator per component of a smooth centre in codimension one |
| 3.5 | SchemeAndStackFoundations §3.5 | yes (already cited) | yes | `sectionNorm`: `div(Norm s) = π_*div(s)`, used for `Norm_φ(M̃) = O(φ_*D̃)` |
| 3.5 | SchemeAndStackFoundations §4.13 | yes (already cited) | yes | `bertini_smoothness` over an infinite field, here `k̄` in (b) and `k` in (c) |
| 6.3 | SpectralPointsOfPlacedTensors §§1.1, 1.2 and 1.3 | yes, at the head of its open pull request | yes | grouping of legs at points, labels and wires, placed tensors with products and restriction |
| 5.2 | JacobianChallenge §E.8 | addition: unit in the contracts and the plan gap | yes | `exists_curve_closedImmersion_jacobian` |
| 5.2 (unit) | JacobianChallenge §§D.8, E.1–E.4; SchemeAndStackFoundations §§2.6, 2.20 and 4.13 | yes | yes | Jacobian, square, projectivity, dual, biduality; `ample_serre_vanishing`, `cm_serre_duality`, Bertini |
| 10.2 | SchemeAndStackFoundations §2.26 | addition: unit in the contracts and the plan gap | yes | `H_ulift_iso` |
| 10.2 (unit) | SchemeAndStackFoundations §§2.1, 2.2 and 2.5; Mathlib `CategoryTheory.Sheaf.H`, `CategoryTheory.sheafCompose`, `AddCommGrpCat.uliftFunctor`, `CategoryTheory.IsGrothendieckAbelian` | yes | yes | pullback on sites, Čech-to-cohomology spectral sequence, slice sites and Godement resolutions |
| 10.4 | Mathlib `AlgebraicGeometry.Scheme.ord` | yes | yes | order of vanishing at a point (OrderOfVanishing/Basic.lean:55) |
| 10.4 | Mathlib `HasProd` | yes | yes | unconditional convergence of a product (Topology/Algebra/InfiniteSum/Defs.lean:107) |
| 10.6 | SchemeAndStackFoundations §4.13 | yes | yes | regular = smooth over a perfect field; normalisation of curves |
| 10.6 | StableReduction §4.1 | yes | yes | the blow-up of a finite-type quasi-coherent ideal sheaf is projective |
| 10.6 | Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup` | yes | yes | TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:125; `blowupToBase` at :129 |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | spreading out and the existence of Néron models, as in §10.5 |

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| 3.5, old route | two conics over `𝔽₅`, `Z` = 4 points | `Pic(X′)` rank `5`; `H` and `ΣE_i` span rank `2` | false | F01 |
| 3.5 (c) | same | `deg(O(E_i)|_Y) = 1`, `deg(O(Y)|_Y) = 4`; ratio `1/4 = deg Z_i / deg Z` | holds | Check |
| 3.5 (c), `dim Y ≥ 2` | `X = ℙ³`, `Y` a smooth quadric, `s′` a general second quadric | `Z` a smooth `(2,2)` curve of genus `1`, connected; one `E`; `O_Y(Z) = O(2)|_Y` | holds | none |
| 3.5 (c), disconnected `Y` | `X = ℙ¹ × ℙ¹`, `Y = F₀ ⊔ F_∞` (class `(2,0)`), `s′` nonzero on both fibres | `Z = ∅`; image of `H²_crys(X)` in `H²_crys(Y) = K₀²` is the diagonal; `O(m,n)|_Y = (n,n)` | the three conditions agree | none |
| 3.5 (b), ample only | theta divisor, non-hyperelliptic genus `3` | `h⁰(O(Θ)) = 1`; `3Θ` very ample; `n = 3`, or `4` if `p = 3` | (c) fails for `Θ`; (b) applies through the cover | Check |
| 3.5 (b), cyclic cover | `ℙ²`, `Y` a line, `n = 2`, `p ≠ 2`, `B` a conic transverse to `Y` | `X̃ ≅ ℙ¹ × ℙ¹`, `Ỹ` a `(1,1)` curve `≅ ℙ¹`, base locus 2 points; `φ_(Y*)φ_Y^* = 2` | (c) applies | none |
| 3.5 (b), norm | `M̃ = φ^*M₀` | `Norm_φ(φ^*M₀) = M₀^⊗n`, so `M = M₀` | consistent | none |
| 10.4 `Continuation` | `A = Spec K`, `(1, 1)` and `(0, 1)` | Euler product `1`; `L = 1`, resp. `L = 0` | `(1,1)` is, `(0,1)` is not | Check |
| 6.3 wire law | `a = b`; `π = 0` | `π(1) = 2π(1)` gives `π(1) = 0 = ‖a − a‖`; `π = 0` fails at `a ≠ b` | forced at `a = b` only | Check |
| 6.3 additivity | `w_ab^⊗n` | `π = n‖a − b‖` | consistent | none |
| 10.6 (R) | `X` smooth, `a = O_X`, `M = ∅` | `I = O_X`, `Y = X`, `f = id`, `E = ∅`, empty product `1` | (i)–(iii) hold | Check |
| 10.6 (R₀), dimension one | nodal cubic, `U` its smooth locus | normalisation `ℙ¹ → X` finite, isomorphism over `U` | holds without (R) | Check |
| 10.6 (R) ⇒ (R₀) | dominance | `f⁻¹U` dense and `f(f⁻¹U) = U` dense | `f` dominant | none |
| 10.7 (b), (c) | `A = Spec K` | `Ш = 0`; order `0`; `c = 1` | holds | Check |
| 10.7 (c), `ℓ = p` | Kato–Trihan (§5.3 (a), `ℓ = p` allowed) | one primary part finite ⇒ BSD(A) | matches "(`ℓ = char K` allowed)" in (a) | none |
| 10.8 | `A = Spec K` | order `0`, `c = 1` | holds | Check |
| JC §E.8 | `g = 1` | `Γ = A^∨`; biduality `A ≅ Pic⁰(A^∨)` | isomorphism | Check |
| JC §E.8 | `A = E₁ × E₂` | `Γ² ≥ 10`, genus `1 + Γ²/2 ≥ 6 > 2` | proper abelian subvariety of `Jac(Γ)` | Check |
| SSF §2.26 | small étale site of a separably closed field | both sides `0` in positive degree; global sections in degree `0` | isomorphism | Check |

## Notes for the maintainer

- **SchemeAndStackFoundations §2.26 collides with two open pull requests.**
  - #7673 (TwistedBundlesAndHermitianPencils) also adds a `### 2.26` to SchemeAndStackFoundations, and so
    does #7685 (RankGapsOnThickCrosses).
  - JacobianChallenge §E.8 has no collision.
  - Whichever lands later renumbers. Here §2.26 appears in §10.2, the Layer 10 Dependencies, Scope, the
    contracts and the plan (the prerequisite of 10.2 and the gap).
  - The Needs lines cite "SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf
    cohomology)" and the matching Layer E form, because the section gate reads supplier heads. There an
    E.8 does not exist yet, and a §2.26 would resolve to another pull request's section. They can be
    sharpened to the § ids once the additions are on main.
- **Additions at the design stage.** This lane edits the README, the plan and the manifest only. The two
  units are written in full in the README contracts and in the plan's `gaps[].detail`, after the marker
  "Unit, as the package writes it into the supplier:". The package stage writes `additions.json` and the
  unit files from there.
- **The review's question for the author (planar-price implication).**
  - PlanarPricesInPositiveCharacteristic is not in `merge-order/ORDER.txt`, so it cannot be a supplier of
    this roadmap now.
  - §6.2 carries filed §4 (c) and keeps it. §6.3 does not depend on it.
  - Which roadmap owns the comparison is for the maintainers.
- **(P_L) and the geometric price.** As in the filing, §6.3 leaves open whether a geometric price gives
  `(P_L)`, or `(P_L)` gives `(P′)_p`.
- **Licence.** §§6.3 and 10.4–10.8 adapt interfaces from OAI26lib and OAI26CC, both under Apache-2.0.
  Attribution is due when the Lean signatures are written.
- **MOR19 source issues.**
  - The gap at p. 8 and the error at p. 9 are recorded in the §3.5 text and in the MOR19 `version_note`.
  - MOR19 Corollary 1.5 is not claimed false. §3.5 (b) states it, with a route of its own.
- **Earlier issues, not touched.**
  - Two lines were already longer than 110 characters: Layer 4's displayed formula and the Layer 10 intro.
  - So were the three plan forward references listed under Checks run.

## Beyond the filed text

- §3.5 is beyond the filing: it supports filed §14 (a). This round added to it:
  - the pencil case (c), with one exceptional divisor per component and the degree ratio on curves;
  - the cyclic-cover route to the ample case (b);
  - the MOR19 source-issue sentence;
  - the two Checks (conics over `𝔽₅`, theta divisor);
  - EtaleCohomologyFoundations §F.7.
- §10.7 (c): the conclusion of joint (a) holds without (R), by Kato–Trihan (§5.3) through §§10.2 and 10.4,
  so (a) has a route. The filing gives (a) as T3 given (R), with no route.
- §6.3:
  - the word "covers" for the filed "supplies", so that the term does not clash with "supply" in
    SpectralPointsOfPlacedTensors;
  - the two Checks on the wire law.
- §10.6:
  - the citation of StableReduction §4.1 in place of the library's blow-up lemma;
  - the two Checks.
- §10.4: the `(0, 1)` non-example.
- The two supplier units, SchemeAndStackFoundations §2.26 and JacobianChallenge §E.8.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3 (objects of the function-field statement), (a)–(f) and its Check | §10.4 | reworded: each notion carries its filed conditions and quantifiers (F03); the filed Check is §10.4's first Check |
| §4 (d) (`(P_L)`, placed tensors, packets, the covering law) and its paragraph on `(P)` and `(P′)_p` | §6.3 | reworded: stated with the filed laws and as a named input (F02); "supplies" reads "covers" |
| §5 ((R), (R₀), (R) ⇒ (R₀)) | §10.6 | reworded: (R) a named input, (R) ⇒ (R₀) with an outline route as filed (F02). The remark on the hypothesis RS(F₂) of another roadmap is not repeated |
| §12 (joints (a), (b) and clauses (1)–(9)) | §10.7 | reworded: (a) given (R) and (b) given `(P_L)` and (R), as transcriptions with the filed locators (F02); clause (c) is beyond the filing |
| §13 (headline (B), what (B) does not say, the formal route) | §10.8, with §§6.3, 10.6 and 10.7 | reworded: same hypotheses `(P_L)`, (R) and §12, and same conclusion (F02) |
| §9 (★) (universe of the coefficient sheaves) | §10.2 (b) | cited: SchemeAndStackFoundations §2.26, the addition (F04) |
| §14 (a) (Tate over finitely generated fields; integral over finite fields) | §3.1, with §3.5 as a route input | same: §3.1 is unchanged; §3.5, beyond the filing, changed after F01 and F05 |
