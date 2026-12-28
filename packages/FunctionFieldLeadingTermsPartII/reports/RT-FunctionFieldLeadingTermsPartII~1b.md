<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8154174845 -->
Red team round 1 pass b (claude) of a6e2542

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (OAI26TCD at Definition 13.6, Lemma 13.7 and its proof and §1.2; MilneADT at I 3.8, II 5.5 and III 9.2; OAI26lib at SelmerComplexes/Package.lean), none shared beyond five consecutive words that the mathematics forces; largest share OAI26lib, 24 of 41 locators; contents compared with OAI26lib's folder list (Heights, SelmerComplexes, LaurentSeries, SelmerFiltrations): independent, the files of SelmerComplexes being spread over Layers 1, 2 and 3 and those of Heights over Layers 1 and 2. Of OAI26lib only Package.lean could be read; see the human reviewers' section.

**Research link:** the headline targets are the arithmetic inputs (Selmer complex with local conditions, height as a sum of local orders, volume of deep local conditions) of the leading-term formula of Birch and Swinnerton-Dyer over global function fields as OpenAI (2026) prove it (OAI26TCD, Theorem 1.2 and §13); the description of `Ш` over an open curve is Milne (2006), III, Proposition 9.2. Rests on the README's Provenance section and on OAI26TCD §1.2 and §13, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26lib and OAI26TCD (OpenAI, github.com/openai/math, 2026, not refereed), which carry all four headlines. Field: arithmetic geometry, mathematics. Personal mathematics: no cited author or owner matches the pull request's author. Fit: the Lean file states its headline on Mathlib's `LaurentSeries`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking, and one question for
the author. The whole README (24 sections, 43 Check bullets), the whole `Suggested.lean` (3 declarations)
and the supplier addition (one unit, 3 Check bullets) were read line by line; every statement, Check and
worked example was recomputed on the instances listed in the table below, and every supplier citation of a
`*Needs:*` line was opened at the supplier's current head. No statement was found false, no hypothesis
missing, no cited section absent, and no departure from the filed text.

Source independence: 11 passages compared with 3 sources (OAI26TCD at Definition 13.6, Lemma 13.7 and its
proof and §1.2; MilneADT at I 3.8, II 5.5 and III 9.2; OAI26lib at SelmerComplexes/Package.lean), none
shared beyond five consecutive words that the mathematics forces; largest share OAI26lib, 24 of 41
locators; contents compared with OAI26lib's folder list (Heights, SelmerComplexes, LaurentSeries,
SelmerFiltrations): independent, the files of SelmerComplexes being spread over Layers 1, 2 and 3 and those
of Heights over Layers 1 and 2. Of OAI26lib only Package.lean could be read; see the human reviewers'
section.

Research link: the headline targets are the arithmetic inputs (Selmer complex with local conditions,
height as a sum of local orders, volume of deep local conditions) of the leading-term formula of Birch and
Swinnerton-Dyer over global function fields as OpenAI (2026) prove it (OAI26TCD, Theorem 1.2 and §13); the
description of `Ш` over an open curve is Milne (2006), III, Proposition 9.2. Rests on the README's
Provenance section and on OAI26TCD §1.2 and §13, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26lib and OAI26TCD (OpenAI, github.com/openai/math, 2026, not refereed), which carry all four headlines. Field: arithmetic geometry, mathematics. Personal mathematics: no cited author or owner matches the pull request's author. Fit: the Lean file states its headline on Mathlib's `LaurentSeries`.

## C01 — "End classes" is used in a sense other than the supplier's, to which the Conventions refer the term

A reader who follows the Conventions ("the end classes, `endPair` … are those of
CrystalsAndSyntomicWindowsPartVI §1.1", line 100) to that section finds, in its clause (i), that the end
classes are the map `∏_v A(tip_v) → H¹(C)`: the isomorphism `A(tip_v) ≅ H⁰(L_v)` followed by the connecting
map `δ` of the compact fibre. In this README the same words mean the classes in `H⁰(Spec L_p, A)` before
any connecting map: 1.2(a) (line 217), the description of `Δ` in 1.2(b) ("the image of the end classes of
the `y_v` under the connecting map of the fibre", line 222), and the route of 1.3(b) ("`z` the end classes
of `u`", line 279, where `z` must lie in `H⁰(T₀)` for the boundary clause of §1.1(j) to apply). Read in the
supplier's sense, the map of line 222 would apply a connecting map to a class already in `H¹(C)`. The
mathematics is right as the README means it (the sentence "Equivalently `Δ([y]) = wide_D(endPair(y))`"
settles it, and `endPair` is the supplier's end-class map). The smallest change: in lines 217, 222, 232–233
and 279 say "the classes of the `y_v` in `H⁰(Spec L_p, A)`" (or "the end points"), and keep "end classes"
for the map into `H¹(C)`, which is `endPair`.

## C02 — The route of 3.10(a) derives one identification twice, and its `*Needs:*` line lists the section it does not use

The route of 3.10(a) (lines 728–737) obtains `ker H¹(diffMap) ≅ Ш(A_η)` from the window clause of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, clause (b), and then says that "the same
identification is the abelian-scheme case, clause (d), of NeronModelsAndSemistableAbelianVarieties §6.16".
I opened both: §2.3(b) of DivisorClassesOnSurfacesOverFiniteFieldsPartIII states, for a window `U` and an
abelian scheme over `U`, exactly what clause (d) of the unit this package adds states (injectivity of
`H¹(U, G) → H¹(K, A)` and the bijection of the classes trivial outside `U` with `Ш`). An implementer
cannot tell from the `*Needs:*` line (lines 743–747), which lists both, which of the two the proof rests
on; and 3.10(b) and 3.12(b) discharge the class on `Ш` by §2.3 alone. The smallest change: on the
`*Needs:*` line and in the Layer 3 Dependencies (line 845), mark the section of
NeronModelsAndSemistableAbelianVarieties as a comparison ("the same statement, as the abelian-scheme case
of the connected form") and not as a need, or say in the route that the step is taken from §2.3(b) and
that §6.16(d) rederives it from the connected form. The unit itself stays: its clauses (a)–(c), for the
identity component of a Néron model that is not an abelian scheme, are stated nowhere else (I searched the
roadmaps on main and the open heads for the connected form over a curve; only §6.4b, over number rings,
has it).

## C03 — The id 6.16 of NeronModelsAndSemistableAbelianVarieties is taken twice

The open pull request that adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds a section 6.16 to
Layer 6 of NeronModelsAndSemistableAbelianVarieties (*The localization description over a Dedekind scheme
of finite type over `ℤ`*, read at its head), and this package's unit carries the same id (main ends at
6.15). The second to merge renumbers its addition and its citations. This package cites the other section
by its title only, so nothing else follows.

## N01 — Six Checks use a section that the `*Needs:*` line of their section does not list

The Checks of 1.2 and 1.3 use AbelianDualityOnTori §1.5 (clauses (a), (c)) and §2.8 (clause (c)); the
Check of 3.12 uses AbelianDualityOnTori §2.8 (clause (c)); the Check of 4.13 uses 4.16 and 4.17(b) (forward
references); the Check of 4.18 uses CrystalsAndSyntomicWindowsPartVII §2.2 (clause (f)); the Check of 4.25
uses 4.14(d). List each, marked as used by the Check only.

## N02 — Three letters carry two meanings within a layer

In 4.14 `K` is a subgroup of `Tan` and `v` a rational number, while `K = 𝔽_p(T)` and `v` is an end in the
rest of Layer 4 (4.17(b) applies 4.14(b) "with `κ′ = κ(v)`"); `D` is a condition in the Conventions and
Layer 1 and the second abelian scheme from Layer 2 on (the README says so at line 95 and in 3.9(b)).
Renaming the two letters of 4.14 would do.

## Questions for the author

- Section 1.23 says that the formal library "takes (a) and (b) as its class `HS` and states no proof of
  them in the files this roadmap reads" (lines 424–426), while 3.12(a) and the Provenance section say that
  the assembly file applies the instance to closed terms of the five classes, `HS.functionBSD` among them
  (lines 787–788, 817–819, 1264–1265), and the assembly file is among the files the References list as
  read. Which is meant: that `HS.functionBSD` is a closed term whose proof lies in files not read, or that
  the class has no instance? I could not open the assembly file (below), so I raise no remark; if the
  first, one clause in 1.23 saying so would remove the apparent contradiction.

## The pass: declarations of Suggested.lean

| declaration | context | elaborated type against the README | values computed | result |
|---|---|---|---|---|
| `geomFrob` | no section variables; binders `(p : ℕ) [Fact p.Prime]` in the signature | coefficientwise `(frobeniusEquiv k_p p).symm` on `LaurentSeries (AlgebraicClosure (ZMod p))`; README Conventions, `φ = a⁻¹` | `p = 2`, `α ∈ 𝔽_8`, `α³ = α + 1`: `a(α) = α²`, `φ(α) = α⁴ = α·α³ = α² + α`; the arithmetic convention would give `α²` | real body, right direction |
| `geoUnits` | same binders, none lost | `{x | x ∈ periodicPts (geomFrob p) ∧ x ≠ 0 ∧ x.order = 0}`; README 1.5(c), geometric group of the unit condition | `x = α` constant, `α ∈ 𝔽_4 ∖ 𝔽_2`: period 2, order 0, member; `x = u`: order 1, not a member; `Σ c_i u^i`, `c_i` generating `𝔽_(p^(2^i))`: no period, not a member; closed under products (common period, orders add) | determines the object |
| `unitCondition_sound` | same binders; no `variable`, no `set_option`; `sorry` in a theorem only | three clauses of soundness of CrystalsAndSyntomicWindowsPartVI §1.1(g): injectivity of base change; `φ x = x ↔ x` is the base change of a unit of order 0 of `𝔽_p((u))`; `n` onto and injective on `geoUnits/(z/φ z)` | constants: `k_p^×/(1 − φ)` is trivial (`x ↦ x/φ(x)` onto `k_p^×`); principal units: coinvariants of `1 + u𝔽_(p^m)[[u]]` are `1 + u𝔽_p[[u]]` by the norm, with transition maps `x ↦ x^k`, so the colimit is `(1 + u𝔽_p[[u]]) ⊗ ℚ`, uniquely divisible (`x^p = 1 ⇒ x = 1` in characteristic `p`); so both halves of the third clause hold for every `n > 0`, `n = p` included; negative control `geo = (L_p^g)^×`: coinvariants map onto `ℤ`, 2 not onto | true as typed, at the README's generality |

I compared the three elaborated types given by the worker with the README statements; none lost a binder,
and none of the three is padding (two definitions needed to state the theorem; the theorem is the fourth
headline of the Summary). The other three headlines are not statable at the pins, as the module docstring
says: I searched the pinned Mathlib and Tau Ceti for biextensions (none), frames of complexes with a
Frobenius and Selmer conditions (none), and deep conditions (none).

## The pass: statements of the README

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, end maps | `ι_∞(T + T⁻²)` | `u⁻¹ + u²` | agrees | none |
| Conventions, fibre sign | `f = 0 : 0 → ℤ` in degree 0 | fibre is `ℤ` in degree 1; `δ(1) = [(0, −1)] = −1` | agrees with CrystalsAndSyntomicWindowsPartVI §0.8(a) | none |
| 1.1 near zero | zero condition; constant `E₀ × 𝕋_p`, `P ≠ 0` | `z = 0` reduces to 0; constant section `P` reduces to `P ≠ 0` | definition separates the two | none |
| 1.2(b) low-degree sequence | unit condition on `𝔾_m` | `Q ≅ ℤ²`, `loc(cT^i) = (i, −i)`, `H⁰ = 𝔽_p^×`, `coker loc ≅ ℤ` by `a + b`, `Pic G_p = 0`, `H¹(D) ≅ ℤ`; one end only: cokernel 0 | exact; the Check excludes the one-end model | C01 (wording) |
| 1.3(b) boundary | `u_v` restrictions of a global `w`; the cospan check of the supplier's §1.1 | `endPair(u) = 0`, `x − f(w) ∈ ker loc`, `b` lifts, `∂ b = 0`; supplier: `∂ b = [(0, 1)]`, `δ z = [(0, −1)]` | sign `−∂ b = δ z` consistent in both | none |
| 1.3(c) cup against boundary | chain `wide(−∂_c z) = −∂(cup_n b) = cup_n(−∂ b) = wide(cup_n endPair u)` | needs: `wide` injective on `H³` (bijective for `i ≥ 2`: `H^(i−1)`, `Hⁱ` of the degree-0 term vanish for `i ≥ 2`), middle frame good, sign-free commutation | every input is a stated clause of the suppliers | none |
| 1.3 negative control | `A₁ = 0`, `D₂` units, `D₃` full | `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×`, `H¹(D₁) = 0` | not a short exact sequence, as claimed | none |
| 1.4(a) tensor description | `L_p ⊗ 𝔽_(p^m) = 𝔽_(p^m)((u))`; aperiodic series | union over `m` is `L_p^g`; series with `c_i` generating `𝔽_(p^(2^i))` in no `L_p ⊗ 𝔽_(p^m)` | bijective onto `L_p^g`, not onto `k_p((u))` | none |
| 1.4(b), 1.23 (HS) | `F = ℤ`, `F = ℤ/m` on `Spec κ`; either direction of `σ` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H¹(fib hs) = 0`, `H²(fib hs)` an extension of `ℚ/ℤ` by `ℤ`, equal to `ℚ`; `ℤ/m`: `ℤ/m, ℤ/m` both sides; `1 − a = −a(1 − φ) = −(1 − φ)a` | good, `hs` not a quasi-isomorphism for `ℤ`, one for torsion | none |
| 1.5(a) coinvariants | proof recomputed; `X = M = ℤ`, `f = id` | `c = z − φ^d z` fixed, `z − φ^(nd) z = n c = 0`; `Σ_(j<n) φ^(jd) y = z − φ^(nd) z`; control: `X/(1 − f)X = ℤ`, 2 not onto | true; Lang hypothesis needed | none |
| 1.5(b) | `b ≠ 0`; `b = 0`; `a = b = 0`; `p = 2`, `x = α ∈ 𝔽_4` | root nonzero; root of `x^(q−1) = a`; only 0; `z = α²`, `φ(z)·x = α·α = z`; library form `A σ(B) = B` with `A = x⁻¹` gives `σ(y) = y x`, `z = σ(y)` | true; `a ≠ 0` needed | none |
| 1.5(c) | as for `unitCondition_sound` | as above | sound | none |
| 2.6 rational points | constant `E₀ × 𝕋_p`; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `T + 1 ∈ K^× ∖ G_p^×` | bijective; Néron property needed | none |
| 2.7 calibration | zero family | `ord ι_0(cT^i) + ord ι_∞(cT^i) = i − i = 0 = h`; with `ι_∞ = ι_0`: `2i` | laws consistent; excludes the equal-orientation model | none |
| 2.7(b) surjective | any extension by `𝔾_m` over `𝕋_p` | `H¹(𝕋_p, 𝔾_m) = Pic G_p = 0` | onto | none |
| 2.8(a) bands | `t(a, b′) = a + 2b′`, `v = id`; `v = 2·id`, `t = 2a + b′` | strip `ℤ(−2, 1) ≅ Z₀`, `ker v = 0`; strip maps onto `2ℤ` only | exact; `v` onto needed | none |
| 2.8(b), (c) | band at each end with `v = ord`, `t = val_v` | `ker v` = units of order 0; `val_v(y_v − i_E u_v) = val_v(y_v) − ord(u_v) = 0` | exact triple; lifts read the height | none |
| 2.24 | constant family | `s_x^*𝒫_y` trivial; `e` = constant frame times `cT^i`; `val_0 + val_∞ = i − i = 0 = h` | consistent with 2.7 | none |
| 3.9(a) package | zero frame; `n = 1`; `h = 1/2` | all groups 0, `Splits(0 → 0)`; `frac_1 = 0`; no integer `z` | definition as OAI26lib's `Package` (fields compared one by one) | none |
| 3.10 | constant `E₀ × 𝕋_3`; the torsor `z² = T` of the supplier unit | `Ш = 0`; the class of `z² = T` is nonzero at the end 0 (odd valuation against unramified classes), so it is not in the kernel | consistent in both directions | C02 |
| 3.11 assembler | `z = 1`, `n = 3`, sign `+d` | `frac_3(1) = 1/3 ≠ 2/3 = frac_3(−1)` | the sign is pinned by the pairing clause | none |
| 3.12 | `u = (T, 1)`; `u` global `cT^i`; trace with `ord_0 − ord_∞` | `frac_n(1)`; `endPair = 0` and `i − i = 0`; `frac_4(2) ≠ 0` | `−d(x)(y) = tr(−δ_E x) = tr(cup_n endPair u) = frac_n(z)` | none |
| 4.13 | `E₀ : y² = x³ − x` over `𝔽_3`; `A = 0`; `j = 0` | 4 points; `vol_v = 4/3`; `volume = 3·(4/3)² = 16/3`; `#Q = 16·3^(2j−2)` = product of indices `4·3^(j−1)`; zero family `#Q = 1 = 1·p⁰`; exponent 0 at `j = 0` | agree | none |
| 4.14 | `𝔾_m`; `𝔾_a` with `e = u⁻¹`, `j ≥ 4` and `j = 2`; constant group `ℤ` | `(p − 1)/p · p = p − 1`; cell and lattice both `u^(j+1)`, index `p^(j+1)`, cost 1; `j = 2`: `p²` against `p³`; groups are of finite type by the suppliers' convention, so `ℤ` is excluded | true in range; `3c < j` needed | N02 |
| 4.15(a), (b) | `ℤ →2 ℤ`, `P = 0`, `Q = ℤ/2`; `ℙ¹`, `O`, `P = κ`, `Q = 0`; `P = 0` | `1·2 = 2·1`; `#κ^χ = #κ`, `χ = 1`; `d` not injective on `ker r` | true; injectivity needed | none |
| 4.16 | constant family, `d = 1` | `p¹·p^(2j−1) = p^j·p^j` | agree | none |
| 4.17 | `E₀ × 𝕋_3` | `(4/3)·3^j = 4·3^(j−1)` | agree with 4.13 | none |
| 4.18 | `p` on `1 + u^l k_p[[u]]`; `2(j − γ) > j + γ ⇔ j > 3γ` | image in `1 + u^(pl)`; `p·cell ⊂ level(2(j − γ)) ⊊ level(j + γ) ⊂ cell` | `n` prime to `p` needed | none |
| 4.19 | constant family | `P ≠ 0` not trivial modulo `u`; `ker loc = 0` | agree | none |
| 4.20 | room: `K₀(s₀ + 1)⁴/2^(N₁+1) ≤ 2^(s₀+1)/2^(N₁+1) = 2^r`; `ℓ = 2, p = 3, N₁ = 12, r = 5`; `ℓ = p = 2, N₁ = 3, r = 3` | `r + N₁ = s₀ = ⌊√m⌋`; killed by `2² = 4`; killed by `2³` and no smaller | bound holds and is attained | none |
| 4.21, 4.25 | `𝔾_a`, gap 2 against gap 1 | `cell_2(j) = u^(j+1) + u^(2j−4) = u^(j+1)` for `j > 6`, the same as `cell_1(j)` | order independent of the slack | none |
| supplier unit, (a)–(d) | `U = B = ℙ¹`, constant `A`; `A = 0`; `𝔽_3(T)`, `U = ℙ¹ ∖ {0, ∞}` | Milne III 9.2 at `U = B`; all groups 0; `L_U(A) ∋` class of `z² = T`, `Ш = 0` | (a)–(c) consistent with the source; (d) needs "trivial outside `U`" | C02, C03 |

## Supplier citations

Heads read: main of the roadmap repository for NeronModelsAndSemistableAbelianVarieties,
SchemeAndStackFoundations, ReductiveGroupsPartII, AbelianSchemesAndArithmeticModuli; the open roadmap
pull requests for CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, AbelianDualityOnToriPartII,
AbelianDualityAndLifting, NeronModelsAndHeights, NeronModelsAndHeightsPartII (with its section of
HeightsRationalPointsAndObstructions), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (with its sections
of GaloisActionOnEtaleCohomology, NeronModelsAndSemistableAbelianVarieties and SchemeAndStackFoundations)
and RankGapsOnThickCrosses (with its section of SchemeAndStackFoundations); the heads of the board
packages of FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartVII.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27 (a) | yes | yes: families over a window, with the two example families of its Checks | |
| 1.1 | NeronModelsAndHeights §1.1 | yes | yes: the line over `𝔽_p`, its torus window and ends | |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes: conditions, sound conditions | |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 (d), (g), §1.10 | yes | yes: uniqueness over a separated target, geometric path at an end, families over a window | |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 (a), §1.1 (h)–(j) | yes | yes: fibre and its sign, frame of a condition, compact frame, low degrees with the form for cospans | C01 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes: sections of the sheaf of points are the morphisms | |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement cochains | yes | yes: resolution, acyclicity, cohomology | added by RankGapsOnThickCrosses |
| 1.2 | FunctionFieldLeadingTerms §5.18 (b) | yes | yes: the wide map | |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1 (c), (e), (j) | yes | yes: two-out-of-three case, sign-free cup, short exact pockets, boundary clause | |
| 1.3 | FunctionFieldLeadingTerms §5.17 (b), §5.18 (b), (d) | yes | yes: `wide` bijective on `Hⁱ`, `i ≥ 2` | |
| 1.4 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes: returning elements, `ℓ`, `φ = a⁻¹` | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 (e), (i) | yes | yes | |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes: clauses (a), (c) | |
| 1.4 | FunctionFieldLeadingTerms §5.17 (b) | yes | yes: fibres and products of good frames | |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes | |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 (a), (b) | yes | yes: fixed elements are those over `𝔽_p`; returning series are the periodic ones | |
| 1.5 | AbelianDualityOnTori §1.5 (a) | yes | yes: the unit condition | |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: Lang for directed inverse limits | comparison in the route |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 (c), §1.1 (a), (e), (i) | yes | yes: goodness as unique divisibility | |
| 1.23 | SchemeAndStackFoundations Layer 2, Godement cochains | yes | yes | |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2, Frobenius fibre sequence | yes | yes: clause (a), every abelian sheaf after reduction modulo `m`, either direction | added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII |
| 1.23 | FunctionFieldLeadingTerms §5.17 (b) | yes | yes | |
| 2.6 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 2.6 | NeronModelsAndHeights §2.2 | yes | yes: mapping property, sections | |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes | yes | on main |
| 2.7 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 2.7 | AbelianDualityAndLifting §3.6 (a)–(d) | yes | yes: biextensions, classes, row extensions | |
| 2.7 | AbelianDualityOnTori §1.5 (c), §3.9 (a) | yes | yes: trivial Picard group; extensions at a point | |
| 2.7 | NeronModelsAndHeights §2.3 | yes | yes: identity models | |
| 2.7 | NeronModelsAndHeightsPartII §3.3 (b) | yes | yes: `IsHeight` | |
| 2.8 | AbelianDualityOnTori §1.5 (a), §2.8 (a) | yes | yes: orders; extensions onto on points over local rings | |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes | |
| 2.24 | NeronModelsAndHeights §§2.2 and 2.3 | yes | yes | |
| 2.24 | NeronModelsAndHeightsPartII §3.3 (b) | yes | yes: good `G`, `H`, class trivial along the zero section | |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1, §1.20 | yes | yes: clauses (a), (e) | added by NeronModelsAndHeightsPartII |
| 2.24 | SchemeAndStackFoundations §3.4 | yes | yes: `Pic(X) → Pic(U)` onto for `X` locally factorial | on main |
| 2.24 | AbelianDualityAndLifting §3.6 (d) | yes | yes | |
| 2.24 | AbelianDualityOnTori §1.5 (b), (c), §3.9 (a) | yes | yes | |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 (g) | yes | yes | |
| 3.9 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 3.9 | AbelianDualityOnTori §2.6 (b) | yes | yes: `Splits` | |
| 3.9 | NeronModelsAndHeightsPartII §3.3 (b) | yes | yes | |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes: `Ш(A/K)` | |
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes: §2.3 (b) is the window clause used | |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 (c) | yes | yes: `G_p → K → K_v` is `ι_v` | |
| 3.10 | NeronModelsAndHeights §1.1 | yes | yes | |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6, the unit this package adds | yes | yes, clause (d) | C02: not used by the route |
| 3.10 | SchemeAndStackFoundations Layer 2, Godement cochains | yes | yes | |
| 3.11 | FunctionFieldLeadingTerms §5.18 (d) | yes | yes | |
| 3.11 | AbelianDualityOnTori §2.6 (b) | yes | yes | |
| 3.12 | FunctionFieldLeadingTerms §5.18 (c) | yes | yes: sound and compact frame good give a good frame | |
| 3.12 | AbelianDualityAndLifting §3.6 (c) | yes | yes | |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes: clause (1), over every base | on main |
| 3.12 | AbelianDualityOnTori §2.14, §3.9 | yes | yes: clauses (b)–(e) are the trace, calibration and duality used in step (3) | |
| 3.12 | AbelianDualityOnToriPartII §3.12 (b) | yes | yes: the duality class given (RE), and with no hypothesis | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion above the non-torsion locus | yes | heading read; its use is AbelianDualityOnToriPartII's | added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes | |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 (h) | yes | yes: `deep_b(j)` | |
| 4.13 | CrystalsAndSyntomicWindows §2.3 (g) | yes | yes: tangent bases | |
| 4.13 | NeronModelsAndHeights §3.4 | yes | yes: `volume(G, E) = q^χ(G)·∏ vol_v(G)` | |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes: clause (c), finitely many points over a finite local ring | |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1 (e), (f), §2.2 (b), (c), (e), (f) | yes | yes: matching, cells, levels, lattices, the sandwich | |
| 4.14 | AbelianDualityAndLifting §1.1 (g) | yes | yes | |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1, the Lie bundle (§1.13) | yes | yes: finite locally free, base change | added by NeronModelsAndHeights |
| 4.15 | NeronModelsAndHeights §3.4 | yes | yes | |
| 4.15 | SchemeAndStackFoundations §2.6 | yes | yes | on main |
| 4.16 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §1.1 (a), (f), (g), §2.2 (e), (f) | yes | yes: charts, gaps, base change of tangent modules | |
| 4.16 | AbelianDualityAndLifting §1.1 (g) | yes | yes | |
| 4.16 | NeronModelsAndHeights §3.4 | yes | yes | |
| 4.16 | CrystalsAndSyntomicWindows §2.3 (g) | yes | yes | |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.17 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes: clause (b)(4), which takes no hypothesis | |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 (c), (g) | yes | yes | |
| 4.18 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §1.1, §2.3 (b)–(e) | yes | yes: returning points, bijectivity of `n`, descent, Lang on disks | |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §1.1, §2.2 (f), §2.3 (c) | yes | yes: `cell ≤ level(j − γ)`, complete filtration of disks | |
| 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 (f) | yes | yes: `n·level(l) ≤ level(2l)` for `n = 0` in `k`, the sandwich | |
| 4.21 | NeronModelsAndHeights §2.2 | yes | yes | |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1, §2.3, §3.9 | yes | yes: the condition with `γ_v` for `slack_v`; its Check shows the admissible `γ_v` are those of this README | |
| 6.16 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: clause (b), `H¹(F_q, H) = 1` for `H` smooth and connected over a finite field, applied to the fibre `G_v` | on main; the unit this package adds to NeronModelsAndSemistableAbelianVarieties |
| 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | yes | yes: `H¹(F_q, B) = 0` for an abelian variety `B`, the case of good reduction at `v` | on main; it rests on ReductiveGroupsPartII §RG2.3.7 itself |
| 6.16 | SchemeAndStackFoundations §§0.14 and 1.15 | yes | yes: §1.15 makes every torsor sheaf under a flat, locally finitely presented group an algebraic space; §0.14 lifts a point of the closed fibre of a smooth algebra over a henselian pair | on main; §0.14 is stated for a smooth algebra, so the unit's lifting is on an affine étale neighbourhood of the rational point |
| 6.16 | SchemeAndStackFoundations Layer 2, cohomology of henselian local rings with arbitrary coefficients | yes, at the open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (as §2.27); not on main | yes: restriction `H^q(Spec R, K) → H^q(Spec κ, i⁻¹K)` is an isomorphism for `R` henselian local, with no torsion hypothesis | added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII |

Citations with no `*Needs:*` line that I also opened: NeronModelsAndSemistableAbelianVarieties §6.4b (on
main, over number rings), ResolutionInPositiveCharacteristic §8.1 (the statement (R₀)),
DivisorClassesOnSurfacesOverFiniteFields §10.6, HeightsRationalPointsAndObstructions §§0.10, 1.11 and 5.13b,
SelmerIwasawaCohomology §2.21, GrossZagierAndArithmeticHeights §1.1, AbelianSchemesAndArithmeticModuliPartII
§F5.1, CrystalsAndSyntomicWindowsPartIV §3.4, CrystalsAndSyntomicWindowsPartVII §3.5 and
FunctionFieldLeadingTerms §2.7: each exists under the cited id with the cited subject.

## The supplier addition

`additions/nm-connected-neron-localization-open-curve.md`, for the end of Layer 6 of
NeronModelsAndSemistableAbelianVarieties: reviewed as part of the package. It belongs to that roadmap and
layer (the function-field form of §6.4b); it is stated for any dense open of a curve over a finite field
and any abelian variety, not for the torus; clauses (a)–(c) are stated nowhere else (C02 for clause (d));
its derivation from the sections on its needs line is visible and I followed it (the component sequence,
`H¹(O^h_v, G) = 0` by Lang and henselian lifting, injectivity of `H¹(O^h_v, M) → H¹(κ(v), Φ_v)`); its three
source locators are those this README's References give and I verified each in MilneADT (I, Proposition 3.8
at line 1767, printed page 46; II, Lemma 5.5 and (5.5.1) at lines 7365–7379, printed page 201, continued on
202; III, Proposition 9.2 at line 10583, printed page 295, proof on 296); it has a needs line in the form of
§6.4b's, no record line, no gap and no hidden text; main's Layer 6 ends at 6.15, so 6.16 is the next free id
(C03). Its three Checks were recomputed (table above).

## Dependency check

```
depcheck: 162 roadmaps, 1091 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 3 of 3. Targets read: 24 sections of the README and 1 supplier unit. Checks tested: 43
  of the README and 3 of the unit, each recomputed or compared with the supplier's definition; none false,
  none vacuous. Sibling citations checked: 84 on `*Needs:*` lines (table above) and 12 others. Locators
  verified: 3 of MilneADT; 14 of OAI26TCD (§1.2 and (1.1) on page 2, Definition 13.3 on 63, §13.2.1 and
  Definition 13.5 on 64, Definition 13.6 and Lemma 13.7 on 65, its proof on 65–66, §13.3 from 67, §13.4 on
  69, §13.4.1 on 70); 1 of OAI26lib (Package.lean, the structure `Package`, compared field by field with
  3.9(a)).
- Pinned declarations: the 8 Tau Ceti and 13 Mathlib names of the `*Needs:*` lines and contracts exist
  under the cited names and files at the pins, with the statements the README gives them
  (`PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` is `A·σ(B) = B` for `σ = x ↦ x^(p^f)`, `f ≠ 0`,
  which is what the route of 1.5(b) uses).
- The three citations a search of main and of the open roadmap pull requests finds nowhere
  (FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVII) are board
  packages earlier in the merge order; I read each at the head of its board package and found §§1.27, 5.17,
  5.18, §§1.1, 2.3, and §§1.1, 1.10, 2.2, 2.3, 3.9 there.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no pull-request number or process narrative in the
  README, the Lean file or the unit; every target has a locator; the pull request changes only the package
  folder, its plan and its reports. The plan lost one `gaps` entry (families over the torus window), which
  FunctionFieldLeadingTerms §1.27 states: checked.
- Ownership: no open roadmap or roadmap on main states the objects this roadmap owns (searched for near
  zero, height calibration, bands and strips, the arithmetic package, depth package, counting with a cut);
  the closest roadmaps by vocabulary are its own suppliers.
Filed text: 22 sections compared; departures: none

- The filed paragraph of conventions was compared as well. Citations that follow the filed text to the
  place the board gave it, each checked at that place: the addition filed
  beside §6.4b (filed text §10, board issue 45411) is the unit §6.16 at the end of Layer 6; the filed
  HeightsRationalPointsAndObstructions §1.11a (filed text §7) is its §1.20; the filed (R₀) of
  ResolutionInPositiveCharacteristic §3 (filed text §§10, 21) is its §8.1; families over the window, filed
  under TransferToTheTorus §1(a), are FunctionFieldLeadingTerms §1.27; the Hochschild–Serre class filed
  under GaloisActionOnEtaleCohomology §2.5 is the section on the Frobenius fibre sequence of its Layer 2.
  The coefficientwise recursion of filed text §5(b) is carried as the statement it computes, with the
  pinned Lang theorem for its route. Statuses are as filed (T1, T1 given the named classes, the collection's
  instances of §§7, 12, 21).

## Doubts about the filed text

- The filed statuses "proved in the collection's Lean development by a closed term" (filed text §§7, 12,
  21, board issue 45411) name the assembly file of OAI26lib, which I could not open (see below). The
  statuses stay as filed.

## Not verifiable

- The declaration names and files of OAI26lib other than SelmerComplexes/Package.lean (the locators of 23
  sections) and the closed terms of its assembly file: the worker's cache holds that one file, and the
  sources service refused the repository's other files (their host is in no licence class it knows). I
  asked for nothing: the manifest records the source as certified.
- The Check of NeronModelsAndHeights §3.4 that 4.13 cites for `volume = 16/3`: recomputed from the
  definition there, the Check itself not opened.
- "Points near zero of CrystalsAndSyntomicWindowsPartIII" (Conventions, Names): the title of that roadmap
  confirms the homonym; the section was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 24 of 41 locators; only SelmerComplexes/Package.lean was readable.
  Wording and arrangement were compared with that file and with the folder list in the README's References,
  not with the other files.
- **Licence.** OAI26lib and OAI26TCD are in a public repository under Apache-2.0 with an unfilled copyright
  line (`sources.toml`, version notes); 3.9(a) follows the fields of the library's structure `Package` one
  by one, in prose.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a6e25425551a4989b56df202179824af99fbfce7", "job": "RT-FunctionFieldLeadingTermsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
