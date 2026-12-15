# FIX-DESIGN-MinimalModelProgramDictionary~2

The review REV-DESIGN-MinimalModelProgramDictionary raised two findings (F01 and F02, both P2), thirteen small corrections and five format notes. Every item holds and every item is applied. For F01 the Check uses a bisection instead of the reviewer's section, because no section of `V(xy − t) → 𝔸¹` passes through the node.
This is a design, so there is no `Suggested.lean` and no Lean file was elaborated.
The files changed are `packages/MinimalModelProgramDictionary/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

Old → new: the basic set-up of 9.3 (c) asked for "relative Mumford divisors (KOL23, Definition 4.78) … with divisorial subschemes as fibres" and defined neither term. 9.3 (c) now opens with four definitions in the roadmap's words:
- divisorial subscheme (KOL23 4.20);
- relative effective Cartier divisor, which is Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier` and equals KOL23 4.24 under flatness;
- relative generically Cartier effective divisor (4.29);
- relative Mumford divisor (4.78).

It also gains two Checks.

Evidence and sweep:
- KOL23 was read in the cached 2021 draft, whose printed page equals the marker: 4.20 on p. 151, Definition–Lemma 4.24 on p. 154, Definition 4.29 on p. 156 and Definition 4.78 on p. 178. In 4.78 the fibre `X_s` must be smooth at the generic points of `D_s`. The README says exactly this.
- Tau Ceti, at the pin (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Relative/Basic.lean`): `IsRelativeEffectiveCartier I f` means `I` is effective Cartier and `I.subschemeι ≫ f` is flat. `IsRelativeEffectiveCartier.comap` gives arbitrary base change. When `f|_U` is flat, this agrees with KOL23 4.24 by the local criterion of flatness.
- The reviewer's suggested Check ("a section through the node") does not exist. The equation `x(t)·y(t) = t` with `x(0) = y(0) = 0` would need `ord_t x + ord_t y = 1` with both orders at least 1. The Check therefore uses the bisection `D = V(x − y)`, computed in the table below.
- A second Check shows that `V(x², xy) ⊂ 𝔸²` is not divisorial and that `V(x)` is.
- Pattern sweep:
  - The open set `U` of the basic set-up now asks for "a relative effective Cartier divisor of U over S".
  - The base-change proof (ii) now runs through the definitions (associated points in `U_T`, closure, `.comap`, field-extension smoothness).
  - The *Needs* line, the Layer 9 Dependencies, the Tau Ceti contract, the KOL23 reference and `sources.toml` all gain the new inputs.
  - 9.1's "Mumford ℝ-divisor" is the absolute notion, which 9.1 defines itself. It is unchanged.
- In plan.json, target 9.3 gains the statement clause, the KOL23 locators 4.20/4.24/4.29, the Tau Ceti prerequisites and the tests `relative_cartier_not_mumford` and `embedded_points`.

## F02 (P2) — applied

Old → new: 0.2 (i) read "It is (S₂) because the lowest cohomology sheaf of a dualizing complex is (S₂) (BMP23, p. 20)". Now:
- a new (iv) states that for a Noetherian local `A` of dimension `d` with normalised `ω•`, `H^i(ω•) = 0` for `i < −d` and `K_A = H^(−d)(ω•)` is (S₂);
- (iv) has a three-step route through local duality;
- (i) explains `δ(η) − δ(x) = dim O_(X,x)`.

Evidence and sweep:
- No supplier states the (S₂) property. I grepped main and the Tau Ceti pin for Stacks tags 0AWE, 0AWF, 0AWK and 0AWN and for "canonical module … (S2)".
  - DeformationAndDerivedPatchingAlgebra §3.9 defines `K_A = H^(−d)(ω)` but has no depth statement.
  - SchemeAndStackFoundations §2.21 has the normalising shift and localisation, but no depth statement either.
- The edit scope of this round leaves out `additions.json`, so the lemma is stated here as 0.2 (iv), with hypotheses, locator and route (see the maintainer notes).
- Locators: Stacks Project, *Duality for Schemes*, Lemma 48.22.3 (Tag 0AWK). It is stated for a connected Noetherian scheme, and its proof reduces to the local statement. BMP23 p. 20 cites Tag 0AWN for `ω_X` being S₂.
- Route inputs, all on main:
  - normalised local duality, DeformationAndDerivedPatchingAlgebraPartII §K0.7;
  - local cohomology and depth, SchemeAndStackFoundations §2.7 (`depth_localCohomology_vanishing`, `depth_localCohomology_nonvanishing`);
  - Grothendieck vanishing, §2.5;
  - `RHom(ω•, ω•) = A` and localisation of normalised complexes, §2.21.
- Pattern sweep:
  - The dimension function is now defined (this is also C02).
  - The 0.2 *Needs* line and Dependencies, the overview, "Owned here", the supplier contracts and the plan (api `canonicalModule_S2`, new prerequisites, new suppliers) all match.
  - The Stacks chapter is added to `sources.toml` as `Stacks`: open-repository, certified, version ed88ff78.

## C01 (small correction) — applied

1.5 and 5.1 now cite `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul` and `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom` for the products. 1.5 adds the inclusion for `⌊mD⌋ + ⌊nD⌋ ≤ ⌊(m + n)D⌋`. `sheafMul` stays only where 5.1 multiplies by `χ(E)`. The contract splits into a `Sheaf.lean` bullet and a `TensorProduct.lean` bullet, which also lists `sectionsMulLift`. The plan is updated to match. All the names were checked at the pin.

## C02 (small correction) — applied

0.2 now defines `δ(x)` as the unique integer with `ω•_(X,x)[−δ(x)]` normalised. The sources are SchemeAndStackFoundations §2.21, DeformationAndDerivedPatchingAlgebraPartII §K0.7 and Stacks Lemma 48.2.7 (Tag 0AWF). 0.2 then derives `δ(η) − δ(x) = dim O_(X,x)` by localisation. The DVR Check with `R[3]` gives `δ(η) = 3` and `δ(m) = 2`.

## C03 (small correction) — applied

The Conventions gain a "Relative ampleness" bullet: an ℝ-Cartier `D` is f-ample when it is a positive real combination of Cartier divisors with f-ample sheaves (AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv)). The new 1.3 (iii) shows that this equals `[D] ∈ Amp(X/S)` when X carries a π-ample sheaf. 9.2 and 9.3 (a) now cite the Conventions.

## C04 (small correction) — applied

1.3 (ii) now begins "When S carries an ample invertible sheaf A (for instance S affine, with A = O_S, or S quasi-projective over a Noetherian affine scheme)". Its route names global generation of `π_*O_X(mD) ⊗ A^n`, citing AlgebraicModuliForArithmeticGeometry §1.2 (`serreGeneration`) for S proper over a Noetherian affine scheme. Plan api `movable_le_pseff` carries the hypothesis.

## C05 (small correction) — applied

The Check of 0.5 now runs on `ℙ²/Γ` (Γ acting on the first two coordinates) with its singular points resolved minimally. This is a regular surface proper over ℂ, and §4.5 is applied at the image of the origin. The 0.5 *Needs* line lists McKaySkewGroup §7.3 and §4.5, for the Checks only.

## C06 (small correction) — applied

5.1 (iii) now says that ADHL works in characteristic 0 and that the argument uses no hypothesis on the characteristic. A second bullet treats two groups K and K′:
- extend χ to `(K + K′)⁰` by fixing any ψ on that free group and correcting it by divisibility of `k^×`;
- compare both choice data through `S_K → S_(K+K′)`, which is an isomorphism in each degree by (ii).

## C07 (small correction) — applied

5.3 attributes the fan with support the closed effective cone to AAB25 §3.6 (pp. 35–36). HK00 Proposition 1.11 (2) is cited for the chambers with disjoint interiors in bijection with contractions to ℚ-factorial targets, and 1.11 (3) for the fan on `Mov(X)`. I checked this against HK00 p. 5 and AAB25 pp. 35–36. The plan locator now has source AAB25.

## C08 (small correction) — applied

The 6.1 Checks now read "For char k ≠ 2 it is cA, with rank 4" and "For char k ≠ 2, x² + y² + z² + t^m …". They add that in characteristic 2 the section is `(x + y + z)²` and the threefold is singular along `x + y + z = t = 0`. 7.2 now reads "Let k be algebraically closed of characteristic ≠ 2, as 0.6 requires (KS25 works in characteristic 0, Conventions, p. 9)". The settings list and the plan are updated to match.

## C09 (small correction) — applied

*Needs* lines gain "for the Checks only" entries:
- 2.4 in 0.1, 1.1, 1.3, 2.1–2.3, 3.3, 5.2, 5.3 (with 0.1) and 6.4;
- `canonicalDivisorOfSeparating` in 0.2, and the agreement roadmaps in 0.3–0.4;
- McKaySkewGroup §7.3 in 0.5 (with AMAG II §4.5) and 6.3;
- CanonicalModelsAndGonality §3.3 in 3.4;
- AMAG §1.3 and `pluckerHom` in 7.4;
- SchemeAndStackFoundations §4.15 in 9.2–9.4.

## C10 (small correction) — applied

Both consumer entries now read "… is a planned roadmap outside this one. It would use …". The entry for TriangulatedGenerationAndDecompositionsDictionary ends "This roadmap states no exceptional objects or semiorthogonal decompositions." Neither roadmap is on the board, in the merge order or on main. Each exists only as a target issue. The plan's consumer texts say "A planned roadmap that would use …".

## C11 (small correction) — applied

0.4 gains (iv), the local estimate on the snc locus: `a ≥ −1`, with equality only if exactly `dim O_(X,ξ)` coefficient-1 components pass through ξ. It is proved here for the regular excellent local ring by three steps:
- raising the coefficients;
- the LogCalabiYauPairs §2.3 blow-up computation;
- termination (KM98, Lemma 2.45, for varieties).

0.4 (i) and the disjoint-lines Check now cite (iv).

## C12 (small correction) — applied

6.1 now says: "This form, in which smooth points are cDV, is the roadmap's choice. The classical notion is that of KM98, Chapter 5, and REI83, §0, and BW25 uses it (§1.5, p. 6)." BW25 §1.5 was checked: it uses cDV without defining it. In the plan, target 6.1 now has locator source KM98 with that wording.

## C13 (small correction) — applied

The Conventions now say that excellence is that of SchemeAndStackFoundations §0.21, and that a projective morphism is Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` (a closed immersion over the base into the projective bundle of a finite-type quasi-coherent module; tagged Stacks 01W8). Both are added to the contracts, and §0.21 is added to the plan's supplier sections.

## N01 (format note) — applied

All 32 `file:line` suffixes are removed, keeping the file paths. The Mathlib and Tau Ceti contracts and the curve Check of 0.2 are affected. No `.lean:` line number remains.

## N02 (format note) — applied

The References no longer carry "Not read; cited by section only" (HL10, REI83), "Not read; cited by chapter only" (KM98) or the CS25 sentence about printed pages.

## N03 (format note) — applied

1.4 (i) and (ii) are now one statement about the cone `NE(φ)` spanned by φ-contracted curves:
- it lies in F;
- it vanishes exactly for isomorphisms;
- it equals F for a ray contracted by a non-isomorphism.

The old (iii) became (ii). No other item cited 1.4's numbering. The plan api is merged into `contracted_cone`.

## N04 (format note) — applied

9.3 (c2) now says: "This standard set is KOL23's (6.20.2). BMP23 (Definition 2.27, p. 20) and HW23 (p. 21) call the larger set {1 − 1/m : m ≥ 1} ∪ {1} standard, which also contains 0 and 1/2." I checked BMP23 Definition 2.27 and HW23 p. 21, and HW23's locator gains p. 21.

## N05 (format note) — applied

4.2 (ii) now takes A to be the effective divisor `L̃ + L₁ + L₂ + L₃`: the strict transform of a line through p plus the pull-backs of three general lines. Its class is `4H − E`.

## Questions for the author

- **KM98 and 3.1 (d).** This cannot be checked from here. KM98 is uncertified (paywalled) and is cited by locator only. 3.1 (d) is unchanged. A reader with the book should compare it with KM98's terminal minimal models, where the target need not be ℚ-factorial.
- **OHT22 Definition 3.1.** It is on p. 9 of arXiv v2. Its condition (2) asks `Pic(X/U)_ℚ ≅ N¹(X/U)_ℚ`, which is what 5.2 (b) has. It does not ask finite generation as AAB25 does. No change.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.3 (c) relative Cartier vs Mumford (F01) | `X = V(xy − t) ≅ Spec k[x, y]` over `k[t]`, `D = V(x − y)` | `D ≅ Spec k[x]`, `t ↦ x²`: free over `k[t]` on `1, x`, degree 2. `D_1 = {(1, 1), (−1, −1)}`, reduced points where `X_1` is smooth. `D_0 = k[x]/(x²)` at the node. `x − y` is a nonzerodivisor on `k[x, y]/(xy)` | relative effective Cartier; relative Mumford over `𝔸¹ ∖ 0` but not over `𝔸¹` | new Check |
| no section through the node | `x(t)y(t) = t`, `x(0) = y(0) = 0` | `ord x + ord y = 1` with both ≥ 1 is impossible | the reviewer's section does not exist | bisection used |
| divisorial subscheme | `V(x², xy) ⊂ 𝔸²` | `(x², xy) = (x) ∩ (x², y)`; the class of x is killed by `(x, y)` | embedded point at 0; `V(x)` is divisorial | new Check |
| 0.2 δ (C02, F02) | DVR R, `ω• = R[3]` | normalised at m is `R[1]`, so `δ(m) = 2`; at η `K[0]`, so `δ(η) = 3`; difference `1 = dim R`; `ω_X = H^(−3) = R`, `H^(−1) = 0` | holds | definition added |
| 0.2 (iv) triangle step | general d | `Ext^n(C, ω•) = 0` for `n ≥ d` (cohomology of C in degrees ≥ −d+1). `Ext^(n−d)(K_A, ω•) = 0` needs `n ≠ 0` and `n + 1 ≥ d`, so `k ≥ −1` for d ≥ 2 and `k ≥ 0` for d = 1; by duality `H⁰_m = H¹_m = 0`, resp. `H⁰_m = 0` | depth `K_A ≥ min(2, d)` | route stated |
| 0.2 (iv) non-CM instance | `A = k[[x,y,z,w]]/((x,y) ∩ (z,w))`, d = 2, depth 1 | `H¹_m(A) = k`, so `H^(−1)(ω•) ≠ 0`; `K_A ≅ K_(A₁) ⊕ K_(A₂)`, depth 2 | the vanishing range is `depth ≤ i ≤ dim`; `K_A` is (S₂) although A is not | none |
| 0.2 (iv) localisation | `dim A/𝔭 + dim A_𝔭 < d` | `(K_A)_𝔭 = H^(−(d − dim A/𝔭))` of a normalised complex over `A_𝔭`, below `−dim A_𝔭`, so 0 | depth ∞ ≥ `min(2, dim A_𝔭)` | stated |
| 0.4 (iv) blow-up formula (C11) | blow-up of 𝔸² at 0 with Δ = L₁ (`c = 2`, `r = 1`), Δ = L₁ + L₂, Δ = 0 then a second blow-up at a point of `E₁` | `K_(X₁) + Δ̃ + E₁ = f^*(K + Δ) + (c − r)E₁`; `a(E₁) = −1 + 1 = 0`; two lines `−1 + 0 = −1`; `a(E₂; 𝔸², 0) = (1 − 1) + 2·1 = 2` | matches `K = f^*K + E₁ + 2E₂` | new item |
| 1.3 (iii) real coefficients (C03) | `X = E × ℙ¹`, N a degree-0 non-torsion class from E, A ample, `r = √2` | `A + √2N = (2 − √2)(A + N) + (√2 − 1)(A + 2N)`; `A + cN` is numerically A, hence ample | positive combination of ample Cartier | new item |
| 1.3 (ii) hypothesis (C04) | S affine | `π_*O_X(mD)` is generated by global sections with `n = 0` | route needs no twist | hypothesis added |
| 0.5 compactification (C05) | `Γ = C₃ = ⟨diag(ω, ω²)⟩` on `ℙ²` | fixed points `[0:0:1]`, `[1:0:0]`, `[0:1:0]`, each of type `1/3(1, 2)` | singularities away from the origin are resolved minimally; the comparison stays local | Check rewritten |
| 5.1 (iii) two groups (C06) | `Q = V(xy − z²)` over ℂ, `K = ℤL`, `K′ = ℤL′`, `L + L′ = div z` | `(K + K′)⁰` free on `2L`, `L + L′`; `ψ(2L) = x`, `ψ(L + L′) = z` gives `ψ(2L′) = z²/x = y`; for `χ′(2L′) = −y` the correction is `i` on `L + L′` (`i² = −1`) | works over ℂ; over ℝ no square root, matching Headline 4 | step added |
| 6.1 char 2 (C08) | `(x + y + z)² + t^m` | partials vanish except `m·t^(m−1)`: singular along `x + y + z = t = 0` (m odd); for m even the form is a square, non-reduced | not cDV in char 2 | hypothesis added |
| 4.2 effective A (N05) | `L̃ + L₁ + L₂ + L₃` on `Bl_p ℙ²` | class `(H − E) + 3H = 4H − E`; `A·E = 1`, `A·(H − E) = 3`; `φ_*A` is four lines, `4H` | ample, effective, `A₁ = 4H` | divisor named |
| 1.4 recast (N03) | blow-down of `Bl_p ℙ²`; the identity | `NE(φ) = ℝ_(≥0)[E] = F`; `NE(id) = 0` | holds | recast |
| 5.3 attribution (C07) | `Bl_p ℙ²` | HK00 (2): chambers `⟨H, H − E⟩`, `⟨H⟩ + ⟨E⟩` with disjoint interiors; (3): `Mov = Nef` from the identity alone | consistent with both sources | attribution |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes, main; ORDER.txt line 86 | yes: `K_A = H^(−d)(ω)` for local A with normalised ω | no (S₂) statement there, so it is stated as 0.2 (iv) |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main; ORDER.txt line 85 | yes: "Normalized local duality for finite modules"; "Catenarity from dualizing complexes" (dimension function, drop by one) | new supplier |
| 0.2 | SchemeAndStackFoundations §2.5, §2.7 | yes, main | yes: Grothendieck vanishing; `depth_localCohomology_vanishing` / `_nonvanishing` | new sections |
| 0.2 | SchemeAndStackFoundations §2.21 | yes, main | yes: `NormalizedDualizing`, `shift_unique`, `NormalizedDualizing.localization_shift` | already cited |
| Conventions | SchemeAndStackFoundations §0.21 | yes, main | yes: excellent rings and schemes (`IsExcellentScheme`) | C13 |
| 1.3 | AlgebraicModuliForArithmeticGeometry §1.2 | yes, main; ORDER.txt line 37 | yes for S proper over a Noetherian affine scheme (`serreGeneration`) | the general ample-S case is the same theorem, named in the route |
| Conventions, 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv)–(v) | yes, main | yes: f-ample invertible sheaves, `Amp(X/S)`, relative Kleiman; ℝ-Cartier only over a field in (v) | why C03 was needed |
| 0.4 | LogCalabiYauPairs §2.3 | yes, main | the computation, for varieties | the regular excellent case is part of 0.4 (iv) |
| 9.3 | Tau Ceti `IsRelativeEffectiveCartier`, `.comap` | yes, at the pin | yes | namespace `AlgebraicGeometry.Scheme.IdealSheafData` |
| 1.3 | Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toLineBundleClass_surjective` | yes, at the pin | yes, on integral schemes | |
| Conventions | Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective` | yes, at the pin | yes | |
| 1.5, 5.1 | Tau Ceti `sectionsMul`, `sectionsMulLift`, `tensorPresheafHom` | yes, at the pin (`TensorProduct.lean`) | yes | C01 |

## Checks run

- Dependency check, run after the last edit:
  ```
  candidate: MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations (the intake inserts it when its design is accepted)
  depcheck: 30 roadmaps, 126 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line. The unedited head gives 30 roadmaps and 122 edges, as in the review. The extra edges come with the new supplier citations.
- `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name that is found nowhere. Mathlib and Tau Ceti names were checked by hand at the pin.
- The full gate was run on a scratch copy (README, placeholder `Suggested.lean`, metadata). Every check is 0 except `depcheck=1` ("NOT IN ORDER", expected for a design not yet in the order) and `git=1` (the scratch copy is not a repository).
- `plan.json` passes `validate_plan` (`[]`): 10 layers, 39 targets, 138 tests (two more, both for F01), 0 gaps.
- `sources check` reports 0 problems. `sources fetch` added `Stacks` (the open-repository chapter PDF *Duality for Schemes*, version ed88ff78). Authors, title, year and version note were filled in by hand. Locators were added: KOL23 4.20, 4.24, 4.29; KM98 Lemma 2.45; HK00 1.11 (2)–(3); HW23 p. 21. No references request was written.
- I grepped the files for LaTeX delimiters, `_{`/`^{`, machine paths, `.lean:` line numbers and code spans split across lines. None remain.

## For the maintainer

- **New suppliers.** DeformationAndDerivedPatchingAlgebra §3.9 and DeformationAndDerivedPatchingAlgebraPartII §K0.7 are both on main and early in the order. SchemeAndStackFoundations §0.21, §2.5 and §2.7 and AlgebraicModuliForArithmeticGeometry §1.2 are new sections of existing suppliers.
- **The (S₂) lemma.** 0.2 (iv) states it here because no supplier does and this round may not file supplier additions. It would sit naturally in DeformationAndDerivedPatchingAlgebra §3.9, beside `K_A`, or in SchemeAndStackFoundations §2.21. A later addition there could replace 0.2 (iv) by a citation.
- **Open-PR supplier.** AlgebraicFoliations §7.5 is cited (for the foliated instance of 2.1) and is found at the head of the open pull request that adds it, as the review notes. This round leaves it unchanged. Ownership against other open pull requests was not re-checked beyond the resolver's index.
- **Plan and forward Check-only uses.** The Check-only uses of 2.4 by 0.1, 1.1, 1.3 and 2.1–2.3 are listed in the README *Needs* lines. They are not added as plan prerequisites, so the plan stays acyclic. 2.4 (ii) proves `F·ℓ = −1` without 0.1, as the review notes.
- **KM98 Lemma 2.45** (termination of the blow-ups of the centres of a divisor over a variety) is cited by locator without the text, like the rest of KM98.
- No name that other roadmaps cite changed. There are no gaps.
