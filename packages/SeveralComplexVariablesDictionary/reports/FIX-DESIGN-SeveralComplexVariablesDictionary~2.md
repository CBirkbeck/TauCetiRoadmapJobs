# FIX-DESIGN-SeveralComplexVariablesDictionary~2

Repair of the design of `SeveralComplexVariablesDictionary` after the review
`REV-DESIGN-SeveralComplexVariablesDictionary` (three findings, nine small corrections, two format notes).
Files changed: `packages/SeveralComplexVariablesDictionary/design/README.md`,
`packages/SeveralComplexVariablesDictionary/design/plan.json`,
`packages/SeveralComplexVariablesDictionary/sources.toml`. The review's sections "Questions for the
author" and "For the human reviewers" list no finding; nothing was changed for them.

## F01 (P1) — applied

Old → new: §1.10's bullet "The restriction of `Ŵ_X` to the zero section is `D_X((ℏ))` (GS26 Example 4.2)"
→ the true statement: expanding symbols in `u = ξ/τ` embeds the restriction in `D_X((ℏ))` as the
subalgebra of series `Σ_{k ≥ −m} ℏ^k P_k` with `ord P_k ≤ k + m` and convergent symbols `p̃_j`; it
contains `D_X[ℏ, ℏ⁻¹]` and, for `n ≥ 1`, is strictly smaller. Plus a negative Check.

Evidence. PS04 (8.3)–(8.5) (PS04 lines 779–808): a section of `Ŵ_X` has total symbol
`Σ_{j ≤ m} p̃_j(x; u) τ^j`, each `p̃_j` holomorphic on one open set, and the operator with symbol `u_j`
is `τ⁻¹ ∂_{x_j}`. Since `τ = ∂_t` commutes with `x` and `∂_x`, the term `f(x) u^a τ^j` is
`f(x) ∂_x^a ℏ^{|a| − j}`; collecting the coefficient of `ℏ^k` gives `P_k` of order at most `k + m`, and
`k ≥ −m`. Recomputed: `Σ ℏ^k ∂_x^{2k}` has symbol `Σ u^{2k} τ^k`, unbounded in `τ`; `Σ (k!)² ℏ^k ∂_x^k`
has `p̃_0 = Σ (k!)² u^k`, radius `0`. GS26 Example 4.2 (GS26 line 1627) is the loose source statement.

The reviewer's wording was taken with one change found by the adversarial pass: for `n = 0` both
algebras are `ℂ((ℏ))` (PS04 Definition 8.4: `k̂ = Ŵ_pt`), so "strictly smaller" is stated for `n ≥ 1`.
The plan's `wkbOperators.api3` and a new `wkbOperators.check5` carry the same text; the target's
locator no longer lists Example 4.2 as a source of a stated fact (the README says "compare GS26
Example 4.2"). `sources.toml`: PS04's locator gains (8.3)–(8.5).

Pattern: no other sentence of the roadmap uses GS26 Example 4.2 or identifies a restriction of
`Ŵ_X` with a sheaf of differential operators.

## F02 (P2) — applied

Old → new: §1.9's "Its order is the eigenvalue `λ` with which `θ′` acts on the symbol of `u`" (symbol
undefined) → the reviewer's option (a): for a simple generator `ord_Λ(u)` of §1.8 is one number `λ`,
`(θ′ − λ)u ∈ Ê_{Λ/X}(−1)u`; plus a bullet defining the transport operator and the symbol, which is
homogeneous of degree `λ`; plus a computed Check.

Evidence that the finding is right: "symbol" occurs nowhere else in §§1.8–1.9 in this sense; DS07
Definition 4.3 (DS07 lines 456–480) builds it from the transport operators of (4.3) (DS07 lines 423–452),
and GS26 §3.4 (GS26 lines 1374–1393) states that `θ′` acts on `σ_Λ(u)` by the order. Option (a) also
follows the filed wording ("the eigenvalue of an Euler-type operator on a simple generator").

The new bullet writes the transport operator `L(P)` (Lie derivative of half-forms along
`H_{σ_1(P)}`, `H_f g = {f, g}` as in Conventions 3, plus the subprincipal term
`p_0 − ½ Σ ∂²p_1/∂xᵢ∂ξᵢ`, DS07 line 394) and the symbol, citing DS07 (4.3)–(4.5) and GS26 §3.4. The sign
of `H_f` is forced: `L([P, Q]) = [L(P), L(Q)]` with `σ([P, Q]) = {σ(P), σ(Q)}` requires
`H_{{f,g}} = [H_f, H_g]`, true for `H_f = {f, ·}` and false for its negative.

The new Check computes the normalization the reviewer asked for: for `u = [1] ∈ E/E·x` (with `dx`),
`L(∂_x x) = −ξ∂_ξ + ½` kills `(dξ)^{1/2}`, of degree `1/2`; `θ′ = −x∂_x − ½` lifts the Euler field and
`θ′u = u/2`; `θ′ ∂_x u = (3/2) ∂_x u`, matching the bullet "order `λ + m`"; the naive lift `−x∂_x` gives
`1`. §1.9's *Needs* gains §1.6 (the half-twisted operators the section already used). Plan:
`IsSimpleAlong` statement, `api1`, new `api3` and `check3`.

## F03 (P2) — applied differently

Old → new, three places. §1.4: the sentence on holonomic `D_X`-modules deleted (C03). §1.7, second
bullet: now the definition (a coherent `D_X`-module is (regular) holonomic when its formal
microlocalization is), the algebraic comparison for holonomicity only, and two Checks. §1.8: the
second bullet (the comparison of V-filtrations, GS26 (5)) deleted.

Why "differently". (1) The reviewer's repair asks to keep "the agreement with
SpringerResolutionAndCharacteristicCycles §§9.4 and 9.7 for the analytification of an algebraic
module". For regularity that agreement is false: SpringerResolutionAndCharacteristicCycles §9.7
defines regularity with logarithmic lattices at the boundary of a smooth projective completion, so
`D/D(∂_x − 1)` (the module of `eˣ`) on `𝔸¹` is irregular there (in `w = 1/x`, `∂_x = −w²∂_w`, a
pole of order two); its analytification is regular holonomic in the microlocal sense, its formal
microlocalization being zero since `∂_x − 1` has symbol `ξ`. MixedHodgeModulesAndIrregularHodgeTheory
(main, its Riemann–Hilbert Checks) records the same irregularity of `E^t` at infinity. So the README
keeps the comparison for holonomicity (by GS26 Remark 3.4 the microlocal condition is the classical
`dim Ch ≤ dim Y`, and the characteristic variety of SpringerResolutionAndCharacteristicCycles §8.5
analytifies) and states the `eˣ` example as a Check, citing §9.7. (2) For §1.8 I took the
reviewer's alternative, deleting the bullet, rather than defining the analytic V-filtration along a
submanifold: nothing else uses the bullet, and its index `α = codim Z/2 + 1` depends on the
normalization of `θ′` (see "For the maintainer").

The reviewer's dimension remark ("for `n ≥ 1`") is not needed: for `n = 0`, `P*X` is empty, every
microlocalization is zero, and every coherent `D_pt`-module (a finite-dimensional vector space) is
holonomic. Added Check: `𝒪_X = D_X/Σ D_X ∂_{xᵢ}` has zero formal microlocalization, so it is regular
holonomic. §1.7's *Needs* now cites §1.1 and SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4
and 9.7; §1.8's *Needs* and the layer's Dependencies no longer cite
MixedHodgeModulesAndIrregularHodgeTheory §4.2, and its supplier contract is removed (the section stays
named in Scope and ownership). Plan: `IsRegularHolonomic.api2`, `check4`, `check5`,
prerequisites; `deRhamMicrolocalization.api2` and its MixedHodge prerequisite removed; the MixedHodge
supplier entry removed.

## C01 (small correction) — applied

Old → new: the third Check of §4.1 argued through "curve selection, ComplexComparisonPartII §C-1.5" →
`uf` is constant on each irreducible component of its reduced critical locus
(DonaldsonThomasTheoryDictionary §0.3), every component near `0` passes through `0`, so `f = 0` and
`u df = d(uf) − f du = 0` there. *Needs*, Dependencies, contracts and plan follow.

Verified: DonaldsonThomasTheoryDictionary §0.3 at the head of its open pull request (5bc8f57), the
bullet "Local constancy" (the proof is by constancy on each irreducible component). ComplexComparisonPartII
§C-1.5 is no longer cited anywhere.

## C02 (small correction) — applied

Old → new: last Check of §4.6, "(ComplexComparisonPartII §C0.5)" → "(the exchange map of
ComplexComparisonPartII §C0.5, an isomorphism for proper maps by ComplexComparisonPartII §C1.9)"; §4.6
*Needs*, Layer 4 Dependencies, the supplier contract and the plan add §C1.9. Verified on main: §C0.5
defers invertibility to `properSchemeGagaPushforward`, which §C1.9 proves.

## C03 (small correction) — applied

Old → new: §1.4's last clause "a `D_X`-module is holonomic, or regular holonomic, exactly when its
formal microlocalization is, in the sense of §1.7 (GS26 Remark 3.4)" deleted; the definition of the
microlocalization stays. The statement lives in §1.7 (see F03). Plan `microdifferentialOperators`
statement updated.

## C04 (small correction) — applied

Old → new: Scope and ownership "SpringerResolutionAndCharacteristicCycles §§8.1–8.6 and 9.4" → "§§8.1–8.6,
9.4 and 9.7"; the supplier contract now lists §§8.1, 8.5, 9.4 and 9.7, each with its use. Verified on
main: §9.7 is "Regular holonomic D-modules". How §9.7 compares with the analytic notion is in F03.

## C05 (small correction) — applied

Old → new: the planned unit *resolution of complex analytic germs* moves from
ResolutionOfSingularitiesCharacteristicZero Layer 7 to ComplexComparisonPartII Layer C0 (a new
section at its end), states its notion of resolution in its own words, and rests on
ResolutionOfSingularitiesCharacteristicZero §7.5. ResolutionOfSingularitiesCharacteristicZero is now
cited by §7.5 directly.

Which choice and why (the reviewer asked the plan entry to say it): the route needs analytic blow-ups
of a representative along coherent ideals and the excellence of `ℂ{z}/I`. The pinned Tau Ceti has no
analytic blow-up (its `Blowup` files are algebraic), and ResolutionOfSingularitiesCharacteristicZero
cannot cite ComplexComparisonPartII, which consumes it (its §C-1.4 cites §§1.3, 6.2 and 6.4) and
stands after it. Layer C0 is the first layer of ComplexComparisonPartII with coherent ideals (§C0.2),
so the unit goes at its end. Search: no roadmap on main or in an open pull request states it
(`roadmaps grep` for resolution of analytic germs or spaces: no match; ComplexComparisonPartII §C5.4h
and SingularHermitianMetricsAndL2Methods use Hironaka's principalization inside proofs only). The
`gaps` entry (`supplier`, `section`, `detail`), the README contracts, §4.6 *Needs*, Layer 4
Dependencies and Scope and ownership follow. Points (i) and (ii) of the remark are settled by the move
and by the unit's own definition.

## C06 (small correction) — applied

Old → new: §4.4 tube form "`f` restricted to `B_ε ∩ f⁻¹(∂D_δ)`" → "`B̄_ε ∩ f⁻¹(∂D_δ)` … with compact
fibres". Verified: Sea19 Theorem 4.2 and the paragraph after it (Sea19 lines 457–466) restrict the
compact-fibred tube to the open ball to compare with Theorem 4.1. Plan `milnorFibration.api2`.

## C07 (small correction) — applied

Old → new: §3.7 third Check "`T^{1,0}X` is spanned by `∂/∂z₁` and all brackets vanish" → the frame
`∂/∂z₁, ∂/∂z̄₁` has vanishing brackets, so every bracket of sections stays in `T^{1,0}X ⊕ T^{0,1}X` and
`H^j = HX`; not every bracket vanishes, `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` (recomputed). Plan
`kohnType.check3`.

## C08 (small correction) — applied

Old → new: §1.4 growth condition "(GS26 §3.1, Remark 3.1; PS04 §5, (5.3), …)" → "(PS04 §5, (5.3), …)";
GS26 Remark 3.1 stays only on the completion statement. Verified: GS26 Remark 3.1 (GS26 lines
1189–1190) says only that `Ê_X` is the completion of `E_X`; the estimate is PS04 (5.3) (PS04 lines
490–495).

## C09 (small correction) — applied

Old → new: §4.6 *Needs* "ComplexKahlerGeometry §3.4 (normal analytic germs, singular loci)" → "(analytic
germs, singular loci); Mathlib `IsIntegrallyClosed` (normality of the local ring)"; the definition
names `IsIntegrallyClosed` with `IsDomain`; both are added to the Mathlib contracts. Verified at the pin:
`IsIntegrallyClosed` (Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean), `IsDomain`
(Mathlib/Algebra/Ring/Defs.lean); ComplexKahlerGeometry §3.4 has no normality.

## N01 (format note) — applied

Old → new: §3.6 "Tau Ceti's `TauCeti.leviForm ρ x` in a chart" → `TauCeti.manifoldLeviForm` of `ρ` at
`x`, which is `TauCeti.leviForm` read in a holomorphic chart and chart-independent. Verified at the pin:
TauCeti/Geometry/Manifold/Complex/LeviForm.lean (`manifoldLeviForm`, `manifoldLeviForm_eq_leviForm`,
`leviForm_comp_symm_apply_of_mem_maximalAtlas`). Added to §3.6 *Needs* and the Tau Ceti contracts.

## N02 (format note) — applied

Old → new: the overview's line 39 (the Layer 2 sentence) ran past the wrap; the paragraph is rewrapped
without changing a word. Other paragraphs I edited were rewrapped the same way; no code span is split.

## Checks

Dependency check (`gate --candidate … --only SeveralComplexVariablesDictionary`), after the last edit:

```
candidate: SeveralComplexVariablesDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 93 roadmaps, 393 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`), after the last edit:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at 5bc8f57)
sections: 0 finding(s) against b776b237acdf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's plan validator (`lanes.design.validate_plan`) returns no problems; `design_summary`: "4 layers,
31 targets, 119 tests, 3 gaps (3 for suppliers)" (115 tests before; four Checks added). A design has no
`Suggested.lean`, so no Lean was elaborated. Ownership against the open pull requests was checked with
`roadmaps grep` for the two constructions this round touches (analytic holonomic `D`-modules, resolution
of analytic germs): neither has another owner.

## Adversarial pass

One row per statement added or changed this round. Absolute values are written abs(·).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.10 zero-section embedding | `x`, `ℏ∂_x`, `∂_x`, `ℏ⁻²∂_x³`; `n = 0` | symbols `x`, `u`, `uτ`, `u³τ⁵` (m = 0, 0, 1, 5); for `n = 0` both sides `ℂ((ℏ))` | true for `n ≥ 1`; equality at `n = 0` | "strictly smaller" restricted to `n ≥ 1` |
| §1.10 negative Check | `Σ ℏ^k ∂^{2k}`; `Σ (k!)² ℏ^k ∂^k` | symbol `u^{2k}τ^k`, order `2k > k + m`; `p̃_0 = Σ (k!)² u^k`, radius 0 | both excluded | Check added |
| §1.10 product compatibility | `[ℏ∂_x, x]` | `ℏ` in both algebras | true | none |
| §1.9 order of a simple generator | `E/E·x`, `∂_x u`, `∂_x⁻¹u`; `E/E(x∂_x − μ)`; δ in `ℂⁿ` | `1/2`, `3/2`, `−1/2`; `−μ − 1/2` (symbol `ξ^{−μ−1}(dξ)^{1/2}`); `n/2` | agrees with the `λ + m` bullet and with §1.8's weight `n/2` | definition via `ord_Λ`; Check added |
| §1.9 uniqueness of `λ` | two values `λ`, `μ` | `(λ − μ)u ∈ Ê(−1)u` forces `λ = μ`, the image of `u` generating a rank-one quotient | true | none |
| §1.9 symbol bullet, sign of `H_f` | `[∂_x, x]`; `H_{xξ}` | `{ξ, x} = 1`; `H_{xξ} = x∂_x − ξ∂_ξ`; the opposite sign breaks `L([P,Q]) = [L(P), L(Q)]` | sign pinned | `H_f g = {f, g}` stated |
| §1.9 wrong variant | lift `−x∂_x` without subprincipal term | eigenvalue `1` on `u` | separated from `1/2` | named in the Check |
| §1.7 definition for `D_X`-modules | `n = 0`; `𝒪_ℂ`; `δ_0`; `D_ℂ` | empty `P*X`, all holonomic; microlocalization 0; support one point of `P*ℂ` (dim 0); support `P*ℂ` (dim 1) | holonomic, holonomic, holonomic, not | none |
| §1.7 algebraic comparison | `eˣ` on `𝔸¹` | connection form `−dw/w²` at infinity (pole order 2); analytic microlocalization 0 | regularity does not compare | Check added, iff kept for holonomicity only |
| §1.7 Check on `𝒪_X` | `n = 1, 2` | `∂_{x₁}` invertible where `ξ₁ ≠ 0`; the `ξᵢ` cover `P*X` | zero module | Check added |
| §3.6 Levi form on a manifold | model space; S³ at (1, 0) | `manifoldLeviForm_eq_leviForm`; Levi form `abs(v₂)²` unchanged | true | N01 |
| §3.7 Levi-flat Check | `[∂_{z₁}, ∂_{z̄₁}]`; `[z̄₁∂_{z₁}, ∂_{z̄₁}]` | `0`; `−∂_{z₁}` | type ∞ true, "all brackets vanish" false | C07 |
| §4.1 unit Check | `u = 1 + z₀`, `f = z₀² + z₁²` | `d(uf) = 0` at `z₁ = 0`, `z₀(3z₀ + 2) = 0`: `0` and `−2/3`, the latter with `uf = 4/27 ≠ 0` | "near 0" needed and stated | C01 |
| §4.4 tube form | `f = z`, `n = 0`; `x² + y²` | circle meets `B̄_ε` in compact fibres (points); closed annulus | compact fibres need `B̄_ε` | C06 |
| §4.6 normality | cone `x³ + y³ + z³`; `A₁`; `xy = 0` in `ℂ³` | integrally closed domains; `ℂ{x,y,z}/(xy)` not a domain, singular line | non-normal case excluded | C09 |
| §4.6 last Check | `A₁` algebraic | `R¹g_*𝒪 = 0` on both sides, `θ¹` an isomorphism by §C1.9 | true | C02 |
| planned germ resolution (ComplexComparisonPartII C0) | smooth germ; `A₁`; node `xy` in `ℂ²`; `x² = 0` | identity; one point blow-up; two disjoint lines, 2 ↔ 2 components; excluded (not reduced) | true | C05 |

## Beyond the filed text

- §1.7: the definition of (regular) holonomic `D_X`-modules on a complex manifold through the formal
  microlocalization, its comparison with SpringerResolutionAndCharacteristicCycles §9.4 through §8.5,
  and the Checks on `𝒪_X` and on `eˣ` (citing §9.7).
- §1.9: the transport operator and the symbol of a simple generator (DS07 (4.3)–(4.5)), and the Check
  computing the order `1/2` of the delta module.
- §1.10: the description of `Ŵ_X` along the zero section (it replaces the design's false bullet) and its
  negative Check.
- §3.6: `TauCeti.manifoldLeviForm`. §4.6: Mathlib `IsIntegrallyClosed`, `IsDomain`;
  ComplexComparisonPartII §C1.9; ResolutionOfSingularitiesCharacteristicZero §7.5 cited directly.
- §4.1: DonaldsonThomasTheoryDictionary §0.3 for the third Check.
- The planned addition *resolution of complex analytic germs* now goes to ComplexComparisonPartII
  Layer C0.

## Doubts about the filed text

None new. The design report's doubts stand.

## For the maintainer

- **Planned additions.** ComplexComparisonPartII Layer C0 now receives two planned sections (Grauert's
  coherence theorem and the resolution of complex analytic germs) and Layer C-1 one;
  ResolutionOfSingularitiesCharacteristicZero receives none. The gap slug `analytic-germ-resolution`
  is unchanged; its `supplier` and `section` changed.
- **Suppliers.** MixedHodgeModulesAndIrregularHodgeTheory is no longer a supplier (it stays named in
  Scope and ownership as owner of the Kashiwara–Malgrange filtration). ComplexComparisonPartII §C-1.5 is
  no longer cited; §C1.9 is. DonaldsonThomasTheoryDictionary (still an open pull request) is now cited
  for two things in §0.3.
- **The deleted §1.8 bullet (GS26 (5)).** With `θ′` normalized as in §1.9, the generator of `E/E·x` has
  order `1/2`, the generators `∂_x^j u` have orders `j + 1/2`, and the delta module `D/D·x` has
  `ord_Z(∂_x^j δ) = −(j + 1)` for `θ = x∂_x`. With `α = codim Z/2 + 1 = 3/2` and the indexings of GS26
  §3.2, the natural map then sends `∂_x^j δ ∈ gr_Z^{−j}` into `V_Λ^{1−j}`, so the map it induces on
  `gr^{−j}` is zero, not an isomorphism; the shift is `codim Z` (it is `2` for a point of `ℂ²`). Either
  GS26's `θ′` (characterized by KK81 (1.5.5)–(1.5.6), which I could not open) differs from the
  transport-operator lift, or GS26 (5) is off by `codim Z`. A roadmap that states (5) should settle
  this normalization first.
- **Source issues already reported by the review**: GS26 Example 4.2 (now not followed), SX25 (2.1)
  sign, Dem20 (1.1′), Sea19 Theorem 4.2 (now followed with the closed ball).
- Names other roadmaps might cite: no Lean name of this roadmap changed (the design has no
  `Suggested.lean`); plan test and API names added: `IsRegularHolonomic.check4`, `check5`,
  `IsSimpleAlong.api3`, `check3`, `wkbOperators.check5`; removed: `deRhamMicrolocalization.api2`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Microdifferential operator | §1.4 | reworded, as before; this round moved one locator (C08) and removed a sentence beyond the filed text (C03) |
| Regular holonomic microdifferential module | §1.7 | reworded, as before; the `D`-module bullet beyond the filed text rewritten (F03) |
| de Rham microlocalization along a Legendrian | §1.8 | corrected: F03 — filed *Needs*: "MixedHodgeModulesAndIrregularHodgeTheory §4.2 (Kashiwara–Malgrange filtration)"; now §1.8 does not need it (its comparison bullet was removed) and the citation is carried in Scope and ownership |
| Simple microdifferential module | §1.9 | reworded: the order is the eigenvalue of the Euler-type operator `θ′` on a simple generator, as filed (F02) |
| WKB-differential operator | §1.10 | reworded, as before; the zero-section bullet beyond the filed text corrected (F01) |
| Complex tangent space | §3.6 | same as before; N01 names `TauCeti.manifoldLeviForm` in the Levi-form sentence beyond the filed text |
| Kohn finite type, Check 3 | §3.7 | corrected: C07 — filed: "T^{1,0}X is spanned by ∂/∂z₁ and all brackets vanish"; now: the frame's brackets vanish, so `H^j = HX` for every `j` |
| Isolated hypersurface singularity, Check 3 | §4.1 | same statement; its argument cites DonaldsonThomasTheoryDictionary §0.3 (C01) |
| Milnor fibration | §4.4 | reworded, as before; the tube form beyond the filed text uses the closed ball (C06) |
| Geometric genus of a normal surface singularity | §4.6 | reworded; the filed citations ResolutionOfSingularitiesCharacteristicZero (now §7.5) and ComplexComparisonPartII C0–C1 (now §§C0.1, C0.5, C1.9 and two Layer C0 additions) kept (C02, C05, C09) |
| Builds on: MixedHodgeModulesAndIrregularHodgeTheory §4.2 | Scope and ownership | corrected: F03 — named there, no longer a prerequisite |
| Builds on: SpringerResolutionAndCharacteristicCycles Layers 8–9 | §§1.1, 1.7 (§§8.1, 8.5, 9.4, 9.7) | same; §§8.5 and 9.7 now cited (F03, C04) |
| Builds on: ResolutionOfSingularitiesCharacteristicZero (resolutions) | §4.6 (§7.5) | reworded: cited by §7.5, the planned unit moved to ComplexComparisonPartII (C05) |
