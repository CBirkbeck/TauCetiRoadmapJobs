# Report: FIX-RT-CrystalsAndSyntomicWindowsPartII~1

There were two red-team passes, `~1a` and `~1b`. Between them they raised two findings (`~1a/F01` and
`~1b/F01`, both P2), six small corrections (`~1a/C01`, `~1a/C02`, `~1b/C01`–`C04`) and one format note
(`~1b/N01`). `~1b/C01` repeats `~1a/F01`, so the two are settled together in one section.

Files changed: `README.md`, `Suggested.lean` (docstrings only, no signature changed) and
`additions/biextension-tangent-vector-extension.md`. Unchanged: `metadata.toml`, `sources.toml`,
`additions.json`, the other two units and `design/plan.json`.

## RT-CrystalsAndSyntomicWindowsPartII~1a/F01, RT-CrystalsAndSyntomicWindowsPartII~1b/C01 (P2) — applied

The A4.15 unit cited "Layer A2". It now cites A2.12, with the row at a `T`-point and the Baer-sum
identity of A2.12 (2); its needs line reads `A4.2, A2.12; …`. The README's
four mentions now call §A2.12 "the section that AbelianDualityAndLifting adds". The needs line of 3.5
and the Layer 3 Dependencies now list A2.12.

## RT-CrystalsAndSyntomicWindowsPartII~1b/F01 (P2) — applied

In 1.2(a), the `p`-basis and the coefficient map are now cited as the one-element case of
DerivedDeRhamCohomology §0.27, and so are the two laws of `coeff`. 1.6 is opened the same way. Pattern:
reducedness, the localisation clause of 1.2(e), and `δ`, `δ_j` now cite DerivedDeRhamCohomology's
*p-bases of rings*. Updated with it: Needs, Dependencies, Scope, contract, docstrings.

## RT-CrystalsAndSyntomicWindowsPartII~1a/C01 (small correction) — applied

In 2.8, after "and `J = dV`" there is now the reduction: apply the identity to `A ⊗ k/p` over
`Spec k/p`, through which every `s` factors. The points, the tangent modules and `v^[p]` are unchanged
(2.3(c), for the Cartesian arrow), and `V` is the Verschiebung of `A ⊗ k/p`.

## RT-CrystalsAndSyntomicWindowsPartII~1a/C02 (small correction) — applied

The module docstring of `Suggested.lean` has a new sentence after "Stated here …". It says that (5)
also follows from the case `𝔾_aⁿ` of ReductiveGroupsPartII §RG2.3.11 with `π(x^p) = x`, and that
(6)–(10) also follow from clauses (1), (3), (4) and (5) of GaussManinAndKatzPCurvature §2.5. Nothing
was deleted.

## RT-CrystalsAndSyntomicWindowsPartII~1b/C02 (small correction) — applied differently

The Needs lines of 1.2, 2.4 and 3.5 now name the ids of the units inside the layer form, for example
"GaussManinAndKatzPCurvature Layer 2 (its section 2.5 on …, which this roadmap adds …)". The signed
form is refused (probe B below). The family ids stay off the Needs lines: the condition "when
resolvable" is not met (probe C).

## RT-CrystalsAndSyntomicWindowsPartII~1b/C03 (small correction) — applied

In 2.8, `V` and `dV` of CrystalsAndSyntomicWindows §2.3(a), (b) are now "taken for the base change
`Y_R` of `Y` along `s`, a smooth commutative group over `Spec R`, with `k = R`". The points of `Y` over
`s` and over `t` are those of `Y_R` over `id_R` and over `Frob : R → R`.

## RT-CrystalsAndSyntomicWindowsPartII~1b/C04 (small correction) — applied

In 2.8, "and equivalently `w^[p] = dV(Frob_* w)`" now reads "and also …". The route's first bullet is
renamed from "*The two forms agree.*" to "*The first form from the second.*", because the route
derives only that direction.

## RT-CrystalsAndSyntomicWindowsPartII~1b/N01 (format note) — applied

The ids of CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII now
carry `§` in the Scope bullets and in the three contracts. Examples: "(its §2.3(a))", "(§3.4)",
"Its §1.1(a), (b), (f), (g)", "§2.4 ((Dual))", "§1.2(e) ((UV))". The Needs lines are unchanged
(see C02).

## Evidence for the two findings

**`~1a/F01`.** AbelianSchemesAndArithmeticModuli on main (content 3114d08) has A2.1–A2.10 in Layer A2.
The section "Biextensions by the multiplicative group" is the unit `biextensions-by-gm` of the
AbelianDualityAndLifting package, record id `A2.12` in its `additions.json` (board PR #48261, head
b8eddc1, ORDER 552). That unit defines the row extension at an `S`-point. It says that biextensions
commute with base change. Its clause (2) states the three facts the A4.15 unit uses:
- a morphism `(1 × g)^*B ≅ (f × 1)^*C` identifies the row of `C` at `f x` with the pull-back along `g`
  of the row of `B` at `x`;
- the Baer sum of the rows at `x` and `x′` is the row at `x + x′`, through the first law;
- the row at `0` is split.

The filed §5 Needs cites "ADL … and its Addition 7". ADL's filed text has "Addition 7 (ASAM, a new
paragraph after §A2.3)", which the board placed as ASAM §A2.12. That citation is now carried on the
needs line of 3.5. ADL's own README at that head cites the section on its Needs line in the same form
("AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.12, …)").

**`~1b/F01`.** At the head of the open pull request that adds ResolutionInPositiveCharacteristicPartV
(#7897, head 7146d9a, ORDER 504 < 557), DerivedDeRhamCohomology §0.27, *p-bases of local rings and
regularity over a perfect field*, starts with the following definition. For `p = 0` in `R`, a family is
a `p`-basis when `(c_e) ↦ Σ c_e^p x^e` is bijective on finitely supported families. Its Cartier
coefficients are additive, with `c_e(a^p r) = a c_e(r)`. For `{t}` this is exactly the bijection of
`HasUnitPBasis` and the two laws of `coeff`.

The search for the pattern found a second section. The head of the pull request that adds
ResolutionInPositiveCharacteristicPartII (#9181, ORDER 506) has *p-bases of rings*, which takes its
definition from the first. Its clause (a) states that a ring with a `p`-independent family is reduced
and that `p`-bases localise. Its clause (b) states that derivations are prescribed freely on a
`p`-basis. Those are the clauses of 1.2(a), (b), (e) and 1.6 that are now cited.

Four open pull requests each add a DerivedDeRhamCohomology "0.27" (#7897, #9181, #9170, #9143), so the
README names each section by its title as well. What 1.2 and 1.6 keep as their own is not in either
section: (PB), `π`, the Euler formula, `δ^p = δ`, the constants, étale and tower stability, descent,
and the three named paragraphs. `HasUnitPBasis` stays: `DerivedDeRham.IsPBasisFamily` is a name
planned by another roadmap, not a declaration at the pins, and the two fully qualified names differ.

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, run from the content
  checkout: exit 0. Exactly three warnings, `declaration uses 'sorry'`, at lines 90, 98 and 108. No other
  message.
- `#check @name` for all seven declarations, in one scratch file. The elaborated types are unchanged:
  - `[Fact (Nat.Prime p)]` appears on `HasUnitPBasis.pi` and on the three theorems;
  - `[TauCeti.IsStrictlyHenselianLocalRing R]` appears on `cartier_surjective` and `cartier_units_exact`;
  - `[Fintype I]` appears on `cartier_surjective`.

  Only docstrings changed.
- Dependency check (final README):

  ```text
  depcheck: 157 roadmaps, 1031 edges, 0 problem(s)
  ```

  Totals drift between runs as the index of open pull requests is reread. Back-to-back runs on the
  original and the edited README gave 1037, 1039 and 1036 edges (and 1031 on the final run), with 0 problems every time; no UPWARD, CYCLE or moved: line.
- Section check (final README):

  ```text
  sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- Probes, each run on a scratch copy of the edited README with a single change:
  - A. `DerivedDeRhamCohomology §§0.23 and 0.27` signed on the 1.2 Needs line:
    `UNRESOLVED: …README.md:367: DerivedDeRhamCohomology §0.27: not in the README`, 1 finding.
  - B. `GaussManinAndKatzPCurvature §2.5; ReductiveGroupsPartII §RG2.3.11` signed on the 2.4 Needs
    line: 2 UNRESOLVED (`mentioned in the README, never defined`; `not in the README`).
  - C. `CrystalsAndSyntomicWindows §2.3` signed on the 2.4 Needs line:
    `UNRESOLVED: … CrystalsAndSyntomicWindows §2.3: no roadmap has that name`, 1 finding.

  So the layer form with bare ids is the only form of these citations that passes today.

Gate failures listed in the brief: none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes: `p`-bases of fields | unchanged |
| 1.2 | DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*) | head of #7897 (ResolutionInPositiveCharacteristicPartV), DerivedDeRhamCohomology README line 409 | yes: definition, Cartier coefficients additive with `c_e(a^p r) = a c_e(r)` | Needs line in layer form |
| 1.2 | DerivedDeRhamCohomology, section *p-bases of rings* | head of #9181 (ResolutionInPositiveCharacteristicPartII), line 409 (id 0.27 there) | yes: (a) reduced, localisation; (b) derivations prescribed freely | cited by title |
| 1.2 | GaussManinAndKatzPCurvature §2.5 | unit of this package | yes: clause (1) | id now on the Needs line |
| 1.6 | DerivedDeRhamCohomology §0.27 and *p-bases of rings* (a), (b) | as above | yes: finite family; reduced, localisation, `δ_j` | |
| 1.6 | SchemeAndStackFoundations §0.29 | main | yes | unchanged |
| 2.4 | GaussManinAndKatzPCurvature §2.5; ReductiveGroupsPartII §RG2.3.11 | units of this package | yes: (3)–(5); the case `𝔾_aⁿ` | ids now on the Needs line |
| 2.4 | PCurvature §2.3 | main | yes | unchanged |
| 2.8 | CrystalsAndSyntomicWindows §2.3(a), (b) | its package (board PR #48300, head 5b99b0e) | yes, over `Spec k` with `p = 0` in `R`; applied with `k = R` to `Y_R` | C03 |
| 2.8 | AbelianDualityAndLifting §3.5(a) | its package (head b8eddc1) | yes: `V_c` for `G` smooth over `S` with `p = 0` | unchanged |
| 2.8 | ShimuraCompactifications §6.18; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.12 | AbelianDualityAndLifting package unit `biextensions-by-gm` (head b8eddc1) | yes: biextensions, rows, clause (2) | filed "Addition 7" |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.15 | unit of this package | yes | id now on the Needs line |
| A4.15 unit | A4.2 | main | yes: `E(A)` and its universality | unchanged |
| A4.15 unit | A2.12 | AbelianDualityAndLifting package unit (head b8eddc1) | yes: row at an `S`-point, base change, (2) Baer sum and rows under morphisms | was "Layer A2" |
| A4.15 unit | SchemeAndStackFoundations §1.15 | main | yes: torsors | unchanged |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2(a): (PB) is the case of `{t}` of the §0.27 `p`-basis | `𝔽_p[T^±]`, `t = T`; zero ring; `𝔽_p`, `t = 1` | `(c_e)_(e<p) ↦ Σ c_e^p T^e` on both sides, and `c_0(T^p) = T = π(T^p)`; both maps are bijections of one-point sets; `(1, 0, …)` and `(0, 1, 0, …)` both map to `1` | the two notions agree on each instance | cited |
| `coeff` laws = laws of the Cartier coefficients | `x = y = T` | `T^(p+1) = T^p·T¹`, so `coeff(T^p·T) = (0, T, 0, …) = T·coeff(T)`; additivity from that of `c ↦ c^p` | holds | cited |
| reducedness from a `p`-independent family | `𝔽_2[ε]/(ε²)`; zero ring | in the first, `c_0 = ε` gives `ε² = 0`, so it has no `p`-independent family; the zero ring is reduced | consistent with GaussManinAndKatzPCurvature §2.5, Checks | cited |
| `δ` and `δ_j` from derivations prescribed on a `p`-basis | `𝔽_p[T^±]`, prescribe `δT = T`, then `0`; `k[T_1^±, T_2^±]` | `δ = T·d/dT`, then `δ = 0`; `δ_j = T_j ∂/∂T_j` | existence and uniqueness for each value | cited |
| localisation of (PB) | `𝔽_p[T^±][(T − 1)⁻¹]` | `x/(T−1) = x(T−1)^(p−1)/(T−1)^p`, the route of 1.2(e) | holds; `t` stays a unit | cited |
| 1.6: `(t_j)` is a §0.27 `p`-basis | `k[T_1^±, T_2^±]`; `(T, T²)` in `𝔽_p[T^±]` | exponents `{0, …, p−1}²` give a basis; `T² = 1^p·t_2 = 1^p·t_1²` (`p > 2`), and `T² = T²·1 = 1²·t_2` (`p = 2`) | the first is a basis, the second is not, as the existing Check says | none |
| 2.8 on `Y_R` with `k = R` | `𝔾_a`, `𝔾_m` over `S = ℙ¹_(𝔽_p)` at an `R`-point | `𝔾_(a,R)`: `V = 0`, `v^[p] = 0`; `𝔾_(m,R)`: `V = id`, `v^[p] = v^p = Frob_*(v)` | identity holds | C03 |
| 2.8 consequence through `A ⊗ k/p` | `𝔾_m` over `ℤ`; `𝔾_a` over `ℤ`; `R = 𝔽_p[T^±]` | `J = dV = id`: (Cross) reads `v^p = v^p`, as in 2.4 (6)–(10); `J = 0`: `v^[p] = 0`, as in 2.4 Checks | holds | C01 |
| "and also" in place of "equivalently" | `S = Spec 𝔽_p[T]`, `s = id` | `id = Frob ∘ s₀` would need `s₀(T)^p = T`, which has no solution | the second form at `id` does not follow from the first at any `s₀`; both are proved | C04 |
| A4.15 with A2.12 | trivial biextension, `X = 0`, `Y = α_p` | the row at `0` is `𝔾_m × α_p` (A2.12, Checks); its Baer sum with itself is the row at `0 + 0` | fibre over `0` is `V(ω_Y)`; Checks of the unit unchanged | none |
| Suggested docstring (C02) | clauses (6)–(10) against GaussManinAndKatzPCurvature §2.5 | (6) ← (1), (3); (7) ← (3); (8) ← (3); (9) ← (4) for a local ring; (10) ← (5) | every clause covered | C02 |

## Ids only an open pull request defines

- DerivedDeRhamCohomology §0.27, *p-bases of local rings and regularity over a perfect field*. It is
  defined only at the head of the pull request that adds ResolutionInPositiveCharacteristicPartV
  (#7897); main ends Layer 0 at §0.26.
- DerivedDeRhamCohomology, section *p-bases of rings*, numbered 0.27 at the head of the pull request that
  adds ResolutionInPositiveCharacteristicPartII (#9181).
- AbelianSchemesAndArithmeticModuli §A2.12, defined only by the AbelianDualityAndLifting board package
  (head b8eddc1). This roadmap already depends on that package throughout.

All three suppliers come earlier in the merge order than this roadmap (504, 506 and 552, against 557).

## For the maintainer

- Four open pull requests (#7897, #9181, #9170, #9143) each add a DerivedDeRhamCohomology "0.27"; the
  second to merge renumbers its section. Every citation here carries the section's title, so it can
  follow the text. Once both sections are on main, the Needs lines of 1.2 and 1.6 can carry `§` ids.
- The A4.15 unit and six places in the README cite A2.12, the id the AbelianDualityAndLifting unit
  carries. If that unit takes another id at its port, the A4.15 unit and these citations follow it. The
  A4.15 unit should be applied after it.
- No Lean name and no section id of this roadmap changed. The ids of the three units are unchanged.

## Beyond the filed text

- The citations of DerivedDeRhamCohomology §0.27 and of *p-bases of rings* in 1.2(a), (b), (e) and 1.6.
- The A2.12 citation on the needs line of 3.5, carrying the filed "Addition 7".
- In 2.8 (itself beyond the filed text): the base change `Y_R`, the reduction to `A ⊗ k/p`, and "and
  also".

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| §2(a) Definition | README 1.2(a) | cited: DerivedDeRhamCohomology §0.27 for the definition of a `p`-basis and the two laws of `coeff`. For `{t}` it is identical; §0.27 states it for every family. Reducedness is also cited from *p-bases of rings* (a). The statement is as filed. |
| §2(b) The Euler derivation | README 1.2(b) | same; the existence and uniqueness of `δ` are also cited as the case of `{t}` of *p-bases of rings* (b) |
| §2(e) Stability | README 1.2(e) | same; the localisation route is also cited as the case of `{t}` of *p-bases of rings* (a) |
| §2 Needs | README 1.2 Needs | reworded: DerivedDeRhamCohomology Layer 0 added (beyond the filed text); Addition 1 cited as GaussManinAndKatzPCurvature section 2.5 in the layer form |
| §4 Needs | README 2.4 Needs | reworded: Additions 1 and 3 cited by the ids of their units, 2.5 and RG2.3.11, in the layer form |
| §5 Needs | README 3.5 Needs and Layer 3 Dependencies | moved: "ADL … and its Addition 7" now carried as AbelianSchemesAndArithmeticModuli §A2.12, the name the board gave that addition |
| Addition 2 (a), route (b) | `additions/biextension-tangent-vector-extension.md` | reworded: "the Baer sums of Addition 7 (c)" and "(b) Addition 7 (c)" now carried as A2.12 (2), the id of the AbelianDualityAndLifting unit |
