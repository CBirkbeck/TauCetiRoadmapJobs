# FIX-DESIGN-AbelianDualityOnTori~2

Repair of the design of AbelianDualityOnTori after the review `REV-DESIGN-AbelianDualityOnTori` (seven findings, two
small corrections). Files changed: `packages/AbelianDualityOnTori/design/README.md` and
`packages/AbelianDualityOnTori/design/plan.json`; `sources.toml` is unchanged (no source added or dropped). There is
no `Suggested.lean` at the design stage, so no Lean was elaborated and no `#check` signature pass applies.

## F01 (P1) — applied

All four family suppliers now have accepted designs on board main, placed in its merge order before this roadmap. I checked every clause cited from them (Evidence for F01). Corrections: groups over a base → ADL Conventions; dual pairs → ADL §1.1 (a3), (b); `endPair` → CSW-VI end classes; `tip_v` → CSW-VI §1.1 (f); (Rig) wording; contracts restated.

## F02 (P2) — applied

§2.6 (b): "`f : K → X` onto …", "`g : X → L` onto …" → "an additive `f`", "an additive `g`"; the isomorphism is named, and the route justifies `q`'s additivity. The reviewer's two nonadditive maps are negative-control Checks. plan.json 2.6b: statement, hypotheses, two tests. No other nonadditive group map is in the README.

## F03 (P2) — applied

§1.5 (c): "every field `K`" → "every commutative ring `K` with `Spec K` locally noetherian", the filed range. The route now says why the sheaf of points of `𝔾_m` over `K` on `Spec R` is `𝔾_m` of `Spec R` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, now on the Needs line). New Check: `R = K = ℤ`. plan.json 1.5 updated.

## F04 (P2) — applied

Summary, third headline: "the lock at `ℓ` and no nonzero element … killed by `ℓ`" → "the lock at `ℓ`, and if it is onto, no nonzero element … killed by `ℓ`". The reduction sentence now says that assembly gives onto-ness and that `HC^i(A)` is torsion under (RE). §3.12 (c), (d) and plan 3.12c already carried the condition.

## F05 (P2) — applied

Planned ArithmeticGaloisDuality §R02.4.9 route: "§R02.2.3a (… `0` above)" → `H⁰` = invariants, `H¹` = coinvariants (§R02.2.3a), `H^a = 0` for `a ≥ 2` (Tau Ceti `TauCeti.zHat.cohomologicalDimension_eq_one`; degree 2 alone: `…subsingleton_continuousCohomology_two_of_isAddTorsion`), `Gal(k̄/𝔽_q) ≅ Ẑ` (`TauCeti.FiniteField.galoisGroupEquivZHat`), plus the `ℤ/2` witness. The same input is added to §R02.4.10's two-column step, to the gap details and to "From Tau Ceti".

## F06 (P2) — applied

I signed every citation of the four family roadmaps, 54 in all, on the Needs lines, in the Dependencies paragraphs and in the prose (for example `CrystalsAndSyntomicWindowsPartVI §1.1`, `AbelianDualityAndLifting §§1.1, 2.3 and 3.6`). I also signed the supplier-contract entries. `depgraph.sign_problems` returns `[]`. The section check now reads these citations: 14 `UNRESOLVED` lines remain because the family is board-only (Checks).

## F07 (P2) — applied

The planned §R02.4.10 route no longer refers back to "the algebra of 3.11 (a)". It now states its own fibre convention, builds `w` and `tr`, and carries out the cocycle computation itself: `δ_h(z) = −n·t`, `n·w(t) = deg(z)`, so `tr(cup_n(x)) = deg(z)/n`, and `n·cup_n(x) = 0`. §3.11 (a) remains this roadmap's specialisation. The plan's gap detail was updated to match.

## C01 (small correction) — not actionable in this package: the renumbering falls to whichever of the two F.9 additions merges second, which no edit here decides

The worker's `additions.next_ids` on EtaleCohomologyFoundations at main gives `F.9` as the next free id in Layer EC.5 (and `F.0.A3` in EC.2, `R02.4.9`/`R02.4.10` in AGD R02.4). So the expected id stays as written, and no text changed.

## C02 (small correction) — applied

Provenance §1.4: "the curve class of TwistedBundlesAndHermitianPencils (its section 2 (a))" → "(its §2.1 (a), the trace isomorphism on curves)". This follows the filed citation "§2(a)" to the unit's id at the head of that roadmap's pull request (§2.1 Curves, clause (a) `tr_C : H²(C, μ_(ℓⁿ)) ≅ ℤ/ℓⁿ`).

## Evidence for F01

When the review ran, the four suppliers existed only as filed targets on this branch. Board `origin/main` now has an accepted design for each:

- CrystalsAndSyntomicWindowsPartVI, `ae884db7c`;
- CrystalsAndSyntomicWindows, `53bc0c5a4`;
- NeronModelsAndHeights, `2e6444766`;
- AbelianDualityAndLifting, `cf4b5e54d`.

Board main's `merge-order/ORDER.txt` lists them at lines 552–558, with AbelianDualityOnToriPartII at line 560. This branch's ORDER predates them. I read each design at board main (`git show origin/main:packages/<X>/design/README.md`). Every clause cited here is there, as the table shows. The suppliers' downstream lists name this roadmap with the same clauses: CSW-VI lists "1.1, opening and clauses (a)–(c), (e)–(g), (i)", CSW lists 1.1 (a), (b), NMH lists §1.1 (a)–(b), and ADL lists §§1.1 (b), 2.3, 2.4 and 3.6 (a)–(e).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1, 1.13, 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (board main) | yes | opening: fibre `(dx, f x − dy)`, connecting map `y ↦ (0, −y)`; (a) frames and goodness; (b) cup; (c) naturality, no sign; (e) pockets and short exact `C`; (f) pocket of a group, `tip_v`; (g) conditions; (i) compact frame and end classes = `endPair` |
| 1.13 step 1 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) with its Conventions | yes | yes | `RΓ` is the Godement complex of SchemeAndStackFoundations §2.27 (added by RankGapsOnThickCrosses, open PR #7685), whose *etaleGodement_cohomology* identifies its cohomology with `H^q(X, F)` |
| Conventions, 1.1, 1.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (a) `k`, `G_k`, `ℓ = L_k` (series returning under `a`), `φ = a⁻¹`, constant extensions; (b) `K[T, T⁻¹]` principal for every field |
| Conventions, 1.1, 1.13 | NeronModelsAndHeights §1.1 | yes | yes | (a) `G_p`, `L_p`, `sgn`, end maps `ι_e`; (b) torus = complement of `0`, `∞` in `ℙ¹_(𝔽_p)`, ends closed places of degree one |
| Conventions | AbelianDualityAndLifting, Conventions | yes | yes | commutative groups over `S` (separated, finite type group objects), points, homomorphisms; (Rig), through AbelianSchemesAndArithmeticModuli §A0.3 (1) |
| Conventions, 1.3, 3.9, 3.12 | AbelianDualityAndLifting §1.1 | yes | yes | (a3) projective abelian schemes = formal library's abelian varieties; (b) dual pairs, projective ones in the formal library's sense |
| 3.12 | AbelianDualityAndLifting §2.3 | yes | yes | the isogeny statements, among them (étale multiplication): `[n]` étale on a smooth group when `n` is invertible |
| provenance only | AbelianDualityAndLifting §2.4 | yes | yes | the dual (class of the dual) |
| Conventions, 3.9–3.12 | AbelianDualityAndLifting §3.6 | yes | yes | opening paragraph and (a) biextensions, classes, flips; (b) bends; (c) classes, existence of bends; (d) row extensions, maps along bends, Baer sum, existence; (e) (divide), (realize) over every scheme |

Here are the slips that the verification found and the repair corrects. The README cited ADL §1.1 (a) for commutative groups, which are defined in ADL's Conventions. It cited ADL §1.1 (a3) alone for "dual pairs in the formal library's sense", a sentence of ADL §1.1 (b). It gave the end classes the formal library's name `endPair` without saying that CSW-VI calls them end classes. It gave NMH §1.1 (a) for `tip_v`, which CSW-VI §1.1 (f) defines. It said ADL "proves" (Rig), which ADL records as holding through AbelianSchemesAndArithmeticModuli §A0.3 (1). It said CSW-VI §1.1 (e) gives "long exact sequences", where CSW-VI gives short exact sequences of compact complexes, from which the long ones follow.

## Evidence for F02, F03, F05 and F07

- F02. With `K = X = Y = ℤ/3`, `d(x)(y) = xy/3` and `f` the transposition `(0 1)`, the equation at `(0, 1)` requires `frac_3(q(0)(1)) = d(1)(1) = 1/3`, while `q(0) = 0`. With `X = Y = ℤ/4`, `n = 4` and a bijection `g : ℤ/4 → (ℤ/2)²`, the groups `(ℤ/2)²` (exponent 2) and `Hom(ℤ/4, ℚ/ℤ)` (exponent 4) are not isomorphic. OAI26lib `CompactSupportDuality/Splits.lean` has additive `f` and `g` (`OAI26lib` cache, Splits extraction lines 43–45 and 62–64, read by the reviewer; the file is cited in §2.6's provenance).
- F03. The filed §5 (c) reads "for any map Spec R → Spec K with Spec K locally noetherian". OAI26lib `CompactSupportDuality/Trace.lean`, `gm_vanish`, assumes a commutative ring `k` with `IsLocallyNoetherian (Spec k)`. The base is needed only to define the sheaf of points (Conventions), and its sections on étale `V → Spec R` are `O(V)^×` whatever `K` is.
- F05. At main, ArithmeticGaloisDuality §R02.2.3a only imports `procyclic_H1_equiv_coinvariants`. At the pinned Tau Ceti:
  - `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` is at `Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean:177`, for discrete torsion `M` with continuous action;
  - `TauCeti.zHat.cohomologicalDimension_eq_one` is in the same file at `:206`. `CohomologicalDimensionLE` (`RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/Basic.lean`) is vanishing above `n` for every discrete `p`-primary module;
  - `TauCeti.FiniteField.galoisGroupEquivZHat` is at `FieldTheory/Finite/GaloisZHat.lean:98`, giving `Gal(L/k) ≃ₜ* ℤ̂` for finite `k` and separably closed algebraic `L`, with the arithmetic Frobenius going to `zHat.gen`.

  Coefficients killed by `ℓ` (or `n`) are finite direct sums of primary parts. For the complexes `𝔾_m/n`, multiplication by `n` on `fibre(n·id_P)` is null-homotopic through `H(x, y) = (y, 0)`: `dH + Hd = (n x, n y)`.
- F07. I checked the cocycle computation term by term in the fibre convention. The identity `(h a₁, h a₂) − (0, −z) = d(u₁, u₂)` gives `h a₁ = du₁` and `h a₂ + z = n u₁ − du₂`. Then `d(a₁, u₁) = (0, h a₁ − du₁) = 0`, and `d(a₂, −u₂) = (n a₁, h a₂ + du₂) = (n a₁, n u₁ − z) = (0, −z) + n(a₁, u₁)`. With `n = 3` and `deg(z) = 1` this gives `tr = 1/3`; reversing one boundary sign gives `−1/3`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, step at `ℓ` (F04) | `A = D = 0`; `X = 0`, `Y = ℤ/3`, `ℓ = 2` | zero pair: lock holds with `x = 0`, `HC^i = 0`; second: lock holds (2 invertible on `ℤ/3`), image of `d` has 1 element vs 3 characters | one lock does not give onto-ness, so the test must be conditional | conditional wording |
| 1.5 (c) (F03) | `R = K = ℤ`; `R = K` a field; `R = ℤ_(5) → Spec ℤ`; `R = ℤ[√−5]` (not a PID); `K = 0` | `Pic ℤ = 0`; `Pic k = 0`; `Pic ℤ_(5) = 0`; `#Pic ℤ[√−5] = 2` (excluded); `Spec 0 = ∅` receives no map from `Spec` of a domain | true on the filed range; PID hypothesis needed | base generalised, Check added |
| 2.6 (b) torsion clause (F02) | additive `f = id` on `ℤ/3`; transposition `(0 1)`; `n = 1` | `q(c)(y) = cy mod 3`; required `frac_3(q(0)(1)) = 1/3` vs `0`; `n = 1`: `f = 0`, `q = 0`, `frac_1(0) = 0 = d(0)(y)` | false without additivity, true with it | "additive `f`" |
| 2.6 (b) cokernel clause (F02) | `g = id` on `ℤ/4`, `n = 4`; zero-preserving bijection to `(ℤ/2)²`; `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; `n = 1` | `ℤ/4 ≅ Hom(ℤ/4, ℚ/ℤ)`; exponents 2 vs 4; `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `n = 1`: `L = 0 = Hom(0, ℚ/ℤ)` | false without additivity | "additive `g`", the isomorphism named |
| R02.4.9 two columns (F05) | trivial `ℤ/2`; `ℓ = 1`; `ℓ = 6` | `H⁰ = ℤ/2`, `H¹ = ℤ/2`, `H² = 0`; `ℓ = 1`: zero coefficients; `ℓ = 6`: `M = M[2] ⊕ M[3]` | needs the vanishing above degree 1; R02.2.3a gives only `H¹` | input cited |
| R02.4.10 `h/n` (F05) | `P` a complex, `n = 2`; `n = 1` | `dH + Hd = 2·id` on `fibre(2·id_P)`; `n = 1`: fibre of the identity is acyclic | coefficients are killed by `n` | input cited |
| R02.4.10 trace algebra (F07) | `n = 3`, `deg(z) = 1`; `u` with orders `−1`, `1` at points of degree `2`, `3`; reversed sign | `δ_h(z) = −3t`, `w(t) = 1/3`; total degree `−2 + 3 = 1`, value `1/n`; sign reversed gives `−1/3` | correct sign; gcd one suffices | self-contained route |
| Conventions, groups and dual pairs (F01) | `A = D = S` | ADL §3.6 Checks: every group is `0`, and `(S, S, 0)` is a dual pair | agrees with the cited text | locators corrected |
| C02 provenance | TwistedBundlesAndHermitianPencils §2.1 (a) on `ℙ¹` | `c₁(O(1)) ↦ 1` under `tr_C` | clause (a) is the trace isomorphism | pointer corrected |

## Checks

Dependency check, as briefed (branch ORDER):

```text
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1071 edges, 0 problem(s)
```

The same check against a scratch copy of board main's ORDER, which lists the family suppliers. The unedited README gives the same line, 1075 edges, 0 problems:

```text
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindowsPartVI (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line in either run.

Section check:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:281: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:373: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:420: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:420: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:563: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:697: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:697: AbelianDualityAndLifting §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:743: AbelianDualityAndLifting §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:886: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:886: AbelianDualityAndLifting §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:886: AbelianDualityAndLifting §3.6: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 14 finding(s) against e04de636b03f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 14 lines are citations of the four family suppliers. Each names a section that exists in the supplier's accepted board design (Evidence for F01). The check resolves names only against content main and open content pull requests, and these designs are neither yet. The bare form the review saw gave 0 lines only because the check did not read those citations, which is F06. The lines clear once the family's roadmaps reach a content pull request or main, before this roadmap's own port. The accepted CrystalsAndSyntomicWindowsPartVI design carries the same residue for the same suppliers. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and the planned additions are cited by layer and description on the Needs lines.

Other checks:

- `design.validate_plan` gives `[]`. The design summary reads "3 layers, 14 targets, 45 tests, 4 gaps (4 for suppliers)".
- `depgraph.sign_problems` on the changed lines gives `[]`.
- `roadmaps resolve` flags the four family names, which are board-only (see above), and the planned F.0.A3, R02.4.9 and R02.4.10. That is expected at the design stage. It finds no Lean name missing. It did not check Lean names outside TauCetiRoadmap, so I checked the three Tau Ceti names I added at the pin, with file and line (Evidence for F05).

## Maintainer notes

- Two planned consumers, FunctionFieldLeadingTermsPartII and Part III, use §2.6 (b). They now get the clauses with additive `f`, `g`. FunctionFieldLeadingTermsPartII's use of §1.5 (c) gets the wider base. No name changed.
- C01: PR #8224 (TwistedBundlesAndHermitianPencilsPartIV) also adds an EtaleCohomologyFoundations `F.9`. Whichever of the two merges second renumbers its addition and its citations.
- The design report `reports/DESIGN-AbelianDualityOnTori.md` says that filed §5 was carried unchanged. That was not so before this repair (F03). I did not edit that report: it is outside this job's files.
- Ownership against open pull requests: the sections I changed name no new object. Their new inputs are pinned Tau Ceti declarations and the existing suppliers.

## Beyond the filed text

- One computed Check in §1.5, `R = K = ℤ`.
- Two negative-control Checks in §2.6, nonadditive `f` and `g`.
- Three pinned Tau Ceti declarations named in the planned routes of ArithmeticGaloisDuality §§R02.4.9 and R02.4.10: `TauCeti.FiniteField.galoisGroupEquivZHat`, `TauCeti.zHat.cohomologicalDimension_eq_one` and `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`.
- A self-contained cocycle computation in the planned §R02.4.10.

## Doubts about the filed text

- Filed §6 (b) has no additivity on `f` and `g`. That makes the clauses false (F02), and it is corrected here.
- The filed provenance's "curve class of TwistedBundlesAndHermitianPencils §2(a)" names the formal library's class `Mu.Curves`. Its definition is not in the cached OAI26lib files, so I could not open it. I followed the filed citation to that roadmap's current §2.1 (a) and kept the clause.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (setting, compact complex; owned-elsewhere citations) | Conventions, §1.1 | reworded: the cited family sections are signed and follow the accepted supplier designs (ADL Conventions for groups, ADL §1.1 (a3), (b), CSW-VI §1.1 (f), (i)) |
| §4 (Top, coinvariants; the planned AGD addition) | §§1.4, 2.14; planned ArithmeticGaloisDuality §R02.4.9 | reworded: the statement of the planned addition is the same; its route now cites the vanishing of `Ẑ`-cohomology above degree 1 (F05) |
| §5 (units and Pic) | §1.5 | same as filed in (c): the base "Spec K locally noetherian" is restored (F03); the design had narrowed it to fields |
| §6 (characters and splittings) | §2.6 | corrected: F02. Filed "f : K → X onto the n-torsion of X" and "g : X → L … onto with kernel nX" → "an additive f" and "an additive g" |
| §11 (the trace; planned AGD addition) | §3.11; planned ArithmeticGaloisDuality §R02.4.10 | reworded: the statement is the same; the planned addition's route is self-contained (F07) and cites cohomological dimension one (F05) |
| Deep terms: "TwistedBundlesAndHermitianPencils §2(a)" | Provenance §1.4 | moved: the citation follows that text to its current id, §2.1 (a) (C02) |
