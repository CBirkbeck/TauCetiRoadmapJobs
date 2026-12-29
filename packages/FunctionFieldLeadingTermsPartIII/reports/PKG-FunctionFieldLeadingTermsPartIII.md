# PKG-FunctionFieldLeadingTermsPartIII

The package writes out the accepted design (review REV-DESIGN~4, accepted, 0 findings). Its deliverables are
`packages/FunctionFieldLeadingTermsPartIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`,
`core = true`), `additions.json` and one supplier unit, `additions/dwork-trace-laurent-windows.md`.
`sources.toml` and `design/plan.json` are unchanged.

## Headline theorems

| Headline (README) | Status at the pins | Lean name or what it lacks |
| --- | --- | --- |
| Readouts at every prime (3.9(e)) | stated | `readouts_at_every_prime`, with the readout `Readout` (3.9(b)) as its one definition |
| Dwork's trace formula on windows (2.6(a)) | stated | `dwork_trace_formula_window`, with `windowMatrix` as its one definition |
| The determinant theorem at `p` (2.8(b)) | not statable | The weak completion exists (`TauCeti.Dagger.weakCompletion`). Missing at the pins: frames with their Weil complexes, run complexes and scores (1.2); the window comparison relation on slots (CrystalsAndSyntomicWindowsPartVI §3.6(d)); and the Laurent coefficients and Teichmüller evaluation on the weak completion (CrystalsAndSyntomicWindows §1.1(d), (e)) |
| The input over the torus (3.10, with 3.12) | not statable | Missing at the pins: families of dual abelian schemes over `𝕋_p` with Néron models over the line, `Ш` as étale cohomology, heights, regulators and volumes, and the twelve classes |

The module docstring of `Suggested.lean` names the two headlines that are not statable and what each lacks.
Nothing is stated in their place. The design's acceptance-test bullet had also listed API statements (1.1(b),
(c), 1.3, 2.4, 2.5(c), (e), 2.6(b), 3.9(b), (d)). Under this brief they are not headlines, so they stay in the
README with their Checks. The README's *Acceptance test* bullet now says exactly what the Lean file states.

## Elaboration

I ran `lake env lean <absolute path>/Suggested.lean` from the content checkout. The output is exactly 2 warnings,
both `declaration uses 'sorry'`, at lines 59 (`dwork_trace_formula_window`) and 90
(`readouts_at_every_prime`). There are no errors and no other messages.

- **Imports.** I ran the file once with `import Mathlib` and `#min_imports`. The header now has the six modules
  that run printed: `Mathlib.Algebra.Polynomial.Laurent`, `Mathlib.Data.Int.Interval`,
  `Mathlib.GroupTheory.Torsion`, `Mathlib.LinearAlgebra.Matrix.Trace`,
  `Mathlib.NumberTheory.Padics.PadicVal.Basic` and `Mathlib.Order.Filter.AtTopBot.Defs`. I then removed
  `#min_imports` and elaborated again. There are no `TauCeti.*` imports.
- **Binder check.** A scratch copy with `#check @windowMatrix`, `#check @dwork_trace_formula_window`,
  `#check @Readout` and `#check @readouts_at_every_prime` was elaborated once. Every binder appears in the
  elaborated types: the ring maps, `Fintype`/`DecidableEq` on `I`, `Fintype ι`, `1 < q`, `c < M`, `0 < d`, the
  degree bound, the power-sum hypothesis, `AddGroup.FG X`, `AddGroup.FG Y`, `IsAddTorsion S`, primality of `ℓ₀`,
  finiteness of `S[ℓ₀^∞]` and positivity of `a`, `d`, `ν`. Each type matches its README statement, with the
  same generality. Nothing changed after the comparison. No `variable` block is used.
- **One fix from the first draft.** The first draft applied a Laurent polynomial as a function; at this pin
  `AddMonoidAlgebra` is a structure, so the file uses `.coeff`. The deprecated `AddMonoid.IsTorsion` became
  `IsAddTorsion`.

## Notions moved down

- **The TransferToTheTorus notions.** The design took families, fractions, leads, L-fractions, `KT(f)` and the
  torus class from TransferToTheTorus §§1.1–1.5. That roadmap has only a triage on the board. It has no design,
  no pull request, is not on main and is not in the merge order. This brief lets the roadmap consume only main,
  the pins and roadmaps earlier in the order. As signed citations, the section check refused them ("no roadmap
  has that name"). I therefore moved the notions down, as FunctionFieldLeadingTermsPartII did for its §1.26:
  - Families over the torus window are taken from FunctionFieldLeadingTermsPartII §1.26, which is earlier in
    the order (567 < 568). Its clauses (a) and (b) give the generic arrows and `P_η`.
  - Fractions, ghost components and leads are taken from FunctionFieldLeadingTerms §§1.1(a) and 1.3(a), which
    state them.
  - The torus window of the line is NeronModelsAndHeights §1.1(b), read at its PR head.
  - L-fractions, `KT(f)` and the torus class are now this roadmap's own definitions, clauses 3.10(a)–(c). 3.10
    had already stated them in words. 3.10(a) identifies the L-fraction predicate with that of
    FunctionFieldLeadingTerms §1.5(a).
  - A sentence in 3.10 says that the forms over windows of any base, and the transfer, belong in
    TransferToTheTorus, its first layer.
  - No plan entry was added, as the brief says for statements found missing at the package stage.

  Nothing else moved down.

## Supplier addition

- **Statement.** `dwork-trace-laurent-windows`, the plan's only `gaps` entry, is written as
  PadicDifferentialEquationsAndRigidCohomology **§RD.6.100**, "Dwork's trace formula for Laurent polynomials
  on windows". It is placed at the end of Layer RD.6, after RD.6.99, in RD.6's unit form (heading,
  **Theorem.**, *Hypotheses.*, *Proof sketch.*, *Needs:*, **Checks.**). It has no record line and no source
  line; the route is complete and elementary.
- **Id.** `additions.accepted_ids` on main's README returns `['RD.6.100']`. `roadmaps grep 'RD\.6\.100'`: no
  match on main or in any open pull request. No other board package adds to this supplier.
- **Checks.** `additions.package_problems` returns `[]`. A read-only `apply_package` placed the unit between
  the last Check of RD.6.99 and `### Examples`, with no problems; the content checkout is untouched.
- **Already stated?** Searched by object (step 1): no roadmap on main or open head, no Mathlib file and no Tau
  Ceti file states a finite trace formula for `ψ∘U` on windows. Tau Ceti's `WeightedSubst.lean` cites Dwork
  1962 but proves row compactness, not a trace formula.
- **No Lean addition.** The supplier's `Suggested.lean` carries no signature for any RD.6 section (its
  docstring says so), so none was added.
- **Citations.** This README cites the unit as `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` in the
  2.6(a) route, in Scope and ownership and in the contracts. On the 2.6 Needs line and in the Layer 2
  Dependencies it uses the layer form, "Layer RD.6 (its section on Dwork's trace formula for Laurent
  polynomials)", because the section check reads the supplier on main without the addition.
- **Change from the design.** The unit states (a) for `c < (q − 1)·M`, of which `M > c` (as filed) is the
  stated special case. (b) holds under the same hypothesis, and the unit's Checks show it fails at the boundary.

## Duplication sweep

No target was removed. Each owned object was searched by object on main, at the open heads (`roadmaps grep`)
and in the pinned libraries:

| Search | Hits |
| --- | --- |
| probe pairs, inversion cost, window matrices, Teichmüller moments, power sums of Teichmüller lifts | no match |
| horizontal matrix | connection matrices only (KloostermanSheavesAndBesselIsocrystals, QDifferenceIsomonodromy) |
| twisted Lang | Lang maps of algebraic groups only (AnabelianGeometryAndNonabelianChabauty, HeckeStacksAndLocalShtukasPartII) |
| Kummer complex | Kummer theory only (ModularIwasawaMainConjectures) |
| Gauss bound | Gauss norms of series only (PadicDifferentialEquationsAndRigidCohomology line 222, DrinfeldModulesAndTModulesPartII, OverconvergentAutomorphicForms) |
| readout | Floer-theory sign readouts only (DGFloer) |

The library statements that 2.4, 2.5 and 2.6 rely on stay cited, not restated, in Scope and ownership:
`Matrix.charpolyRev`, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `Polynomial.gaussNorm`,
`WittVector.teichmuller`, `FiniteField.sum_pow_units`, `Submodule.natAbs_det_basis_change`,
`AddSubgroup.index_range_nsmul`, `HomotopyCategory.mappingConeCompTriangleh_distinguished` and
`CochainComplex.bockstein`.

**Ownership against open pull requests.** I checked the 160 listed in the scratch file with `roadmaps grep` and
`roadmaps show`. `overlaps.md` reports no pull request that changes this roadmap, no dropped id and no
revision-only id.

## What the README could not support

- **No legal copy of Dwork 1960.** The classical source of Dwork's finite trace formula is B. Dwork, *On the
  rationality of the zeta function of an algebraic variety*, Amer. J. Math. 82 (1960). I fetched it through the
  service into a scratch manifest; it failed with "no legal source found" (JSTOR landing page only). Dwo62 does
  not state the formula: its §4 refers back to the 1960 paper. Under the rule on classical citations, the fact
  keeps the citations it has. 2.6(a) cites OAI26lib for the one-variable form and gives its route; RD.6.100
  derives its statement in its own proof sketch. Nothing new was recorded in `sources.toml`.
- **TransferToTheTorus.** Its notions are stated here, as described above.

## Review notes applied (REV-DESIGN~4)

| Note | Where | Change |
| --- | --- | --- |
| C01 | Conventions, *Statuses* | adds "so Layers 1 and 2 and 3.9 are proved in the collection's Lean development in this sense, and 3.10 is proved there from its twelve classes" |
| C02 | Conventions, *Lengths and primary parts* | "finite if and only if it has finite length as a `ℤ`-module (not: `len_ℓ` finite, which every group has)" |
| C03 | Summary, third headline | "for all large `H`, and then for all large `m` (how large depending on `H`)" |
| N01 | Conventions, *Valuations and precision*, and the opening of Layer 2 | "every Gauss bound and every precision … is a lower bound"; the Conventions also name the upper bounds and say each is applied only to elements shown to be nonzero |
| N02 | Summary, first two headlines | introduce "`r ≥ 0` and `R` integers" and "an integer `d > 0`" |

## Other corrections and changes

- **Citation forms.** Needs lines and Dependencies paragraphs use the bare form `Name x.y` for the board-only
  suppliers that are earlier in the order: FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII,
  CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVI,
  CrystalsAndSyntomicWindowsPartVII, AbelianDualityAndLiftingPartII, AbelianDualityOnTori and
  NeronModelsAndHeightsPartII. Each name stands before each id, on one line. The roadmaps with open pull
  requests (CrystalsAndSyntomicWindowsPartIII and PartIV, NeronModelsAndHeights,
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII) and the supplier on main keep `§`. With signs, the design
  had 61 UNRESOLVED lines; the bare form gives 0 findings and no CYCLE (no false internal edge from a bare
  `FunctionFieldLeadingTerms 3.10` in 3.9).
- **3.10 Needs.** FunctionFieldLeadingTerms 1.1 is added (fractions and ghosts, formerly through
  TransferToTheTorus §1.2), together with NeronModelsAndHeights §1.1 and FunctionFieldLeadingTermsPartII 1.26.
- **2.6(a) route.** It now writes out why the case `n = 1` applies: the power sums of `t_s⁻¹` satisfy the same
  hypothesis, `c < M ≤ (q − 1)M`, and the entry of `θ` is `U_ij(q·a − b)`.
- **Supplier contracts.** The TransferToTheTorus subsection is removed. FunctionFieldLeadingTerms gains §1.1(a)
  and the L-fraction reading of §1.5(a); FunctionFieldLeadingTermsPartII gains §1.26; NeronModelsAndHeights
  gains §1.1(b); PadicDifferentialEquationsAndRigidCohomology lists §RD.6.100 with its statement in brief;
  Mathlib adds `LaurentPolynomial.eval₂`, `Finset.Ioo`, `Matrix.map`, `IsAddTorsion`, `AddGroup.FG` and
  `Filter.atTop`.
- **Summary.** The last paragraph names FunctionFieldLeadingTermsPartII for families and
  PadicDifferentialEquationsAndRigidCohomology for the trace formula, in place of TransferToTheTorus.

## Supplier citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.10 | FunctionFieldLeadingTermsPartII 1.26 | board design | yes | families over the torus window, generic arrows, `P_η` duality |
| 3.10, Conventions | FunctionFieldLeadingTerms 1.1, 1.3, 1.5 | board design | yes | fractions and ghosts (1.1(a)), leads (1.3(a)), the `IsL` predicate (1.5(a)) |
| 3.10 | NeronModelsAndHeights §1.1 | head of PR #9780 | yes | "the line over `𝔽_p`, its torus and ends" |
| 3.10 | NeronModelsAndHeights §3.4 | head of PR #9780 | yes | clause (c), `volume(G, E) = q^χ(G)·∏ vol_v(G)`, Check `16/3` |
| 3.10, 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | head of PR #8864 | yes | `Ш(A/K)`; 2.3(a): `Ш` is torsion |
| 3.10, 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | head of PR #9807 | yes | (g) the class of crystal theories; (h) the construction from weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | head of PR #9802 | yes | weak universality on test rings |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 | main, with the unit | yes | RD.6.100 (this package) |
| other family sections | CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindowsPartV 2.2; CrystalsAndSyntomicWindowsPartVI 0.8, 1.1, 2.3, 3.6, 3.7; CrystalsAndSyntomicWindowsPartVII 1.1, 3.7; AbelianDualityAndLiftingPartII 1.2, 3.5, 3.9; AbelianDualityOnTori 2.6; NeronModelsAndHeightsPartII 1.1, 3.3; FunctionFieldLeadingTermsPartII 3.9, 3.12, 4.13, 4.21; FunctionFieldLeadingTerms 2.7, 2.25, 3.10, 4.23, 5.16, 5.20 | board designs (AbelianDualityOnTori and NeronModelsAndHeightsPartII also as board packages) | yes | every heading exists under these ids; their clauses as read in the REV-DESIGN~4 table |

DivisorClassesOnSurfacesOverFiniteFields §5.3 (the theorem of Kato and Trihan, provenance prose) exists at the
head of PR #8015.

## Adversarial pass

Each row was computed. Rows marked (machine) used exact integer or rational arithmetic in pure Python.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| RD.6.100(b) (addition) | (machine) random `U` over `𝔽_p`, `u_s` all `n`-tuples of `(q^d − 1)`-th roots of unity, (p, n, q, d, c, M, #I) = (7,2,2,2,1,2,1), (7,2,2,2,1,2,2), (17,1,3,2,1,1,2), (29,1,2,3,1,2,2), (13,1,4,1,2,1,2) | both sides: 3 = 3, 2 = 2, 7 = 7, 23 = 23, 3 = 3; the third is `M = c = 1` with `q = 3`, covered by `c < (q − 1)M` and not by `M > c` | holds | none |
| RD.6.100(b) at the boundary `c = (q − 1)M` | (machine) (7,1,2,1,1,1,1), (7,2,2,1,1,1,1), (29,1,2,3,2,2,1) | 3 ≠ 4, 6 ≠ 2, 8 ≠ 13 | fails, as the unit's Check says | sharpness Check added |
| RD.6.100 Checks | by hand: `n = 1`, `q = 2`, `d = 2`, `U = T`, `M = 2`; `n = 1`, `d = 1`, `U = T`, `M = 1`; `n = 2`, `d = 1`, `U = 1` | `θ`: `T ↦ T`, `T⁻¹ ↦ 1`, `1 ↦ 0`, `tr θ² = 1`, right side `3 = 3·1`; left side `0` against `tr U(1) = 1`; `tr ψ = 1` (only `a = 0` is fixed) against `1` | as stated | none |
| RD.6.100 telescoping | symbolic | `Σ_r (q a_r − a_(r+1)) q^(d−1−r) = q^d a_0 − a_d = (q^d − 1) a_0`; `|a_r| ≤ c(q^d − 1)/((q − 1)(q^d − 1)) = c/(q − 1)` | holds | none |
| 2.6(a) and `dwork_trace_formula_window` | (machine) random `V` over `𝔽_p`, `t_s` the `(q^d − 1)`-th roots of unity, (p, q, d, c, M, #I) = (29,2,3,1,2,2), (29,2,3,1,3,3), (31,2,4,1,2,2), (61,2,4,1,2,3), (311,2,5,1,2,2), (41,3,2,2,3,2) | `Σ_s tr ∏_(r<d) V(t_s^(q^r))` against `(q^d − 1) tr A^d`: 2 = 2, 27 = 27, 12 = 12, 40 = 40, 272 = 272, 37 = 37 | holds | none |
| 2.6(a): an invalid family | (17,2,4,…): `15 ∤ 16`, so the "roots" fail the power-sum hypothesis | 8 ≠ 14 | the hypothesis is needed | none |
| 2.6(a): empty family `ι` | `k = 0` in `ht` | forces `q^d − 1 = 0` in `R`; both sides `0` | consistent | none |
| 2.6(a) route, transposition | symbolic | entry of `θ` at `((i,a),(j,b))` is `U_ij(qa − b) = f(V_ji(b − qa)) = A((j,b),(i,a))`; `U(u)` is `V(u⁻¹)` transposed | holds | route written out |
| `windowMatrix` | `M = 0`; `I` a point, `V = T`, `q = 2`, `M = 2` | `Finset.Ioo 0 0 = ∅`, empty matrix; entries `1` at `(1,0)` and `(−1,−1)` | matches 2.5's Check | none |
| 3.9(e) and `readouts_at_every_prime` | `X = Y = S = 0`, `a = 6`, `d = 2`, `ν = 3`, `R = r = 1` | `v_2`: `1 − 0 + 0 = 1 = v_2(2)`; `v_3`: `1 − 1 = 0 = v_3(2)`; formula `6 = 2·1·3/1` | holds | none |
| 3.9(e), non-trivial | `S = ℤ/2 ⊕ ℤ/3`, `X = ℤ ⊕ ℤ/2`, `Y = ℤ/5`, `r = R = 1`, `d = 7`, `ν = 1`, `a = 21/5` | `v_ℓ(a·#tor X·#tor Y/(dν)) = v_ℓ(6)`: `1, 1, 0, 0` at `ℓ = 2, 3, 5, 7`, equal to `len_ℓ S` | holds | none |
| 3.9(e) needs `S` torsion | `S = ℚ` (every primary part `0`) with `a = dν/(#tor X #tor Y)` | readouts hold at every `ℓ` (length `0`), but `S` is infinite | the hypothesis is needed | none (README already has `S` torsion) |
| `Readout` at small `m` | `m = 1, 2` | `1 < m` fails at `m = 1`; at `m = 2` no `t` has both `12t < 2` and `⌊√2⌋ = 1 ≤ t` | vacuous, as 3.9's Check says | none |
| 3.10(a) L-fractions | (machine) `y² = x³ − x` over `𝔽_3` (`a = 0`), `L = (1 + X²/3, 1 + 3X²)` | `gh_n(L)` for `n = 1..6`: `0, −16/3, 0, 160/9, 0, −1456/27`; trace sums `(3^n − 1)(α^n + β^n)/3^n`: `0, −5.3333, 0, 17.7778, 0, −53.9259` | equal | none |
| 3.10(b) `KT(f)` | the same constant curve | `L(1) = (4/3)/4 = 1/3`; predicted `1·1·(16/3)/(4·4) = 1/3` | equal | none |
| 3.10(c), zero family | `A = D = 𝕋_p`, all groups `0` | `gh_n = 0`, so `L` is cross-equal to `1`, lead `(0, 1)`; formula `1 = 1·1·1/(1·1)` with `vol = 1` | holds | none |
| 3.10, family from FunctionFieldLeadingTermsPartII §1.26 | its constant family and zero family Checks | `A_η = E₀ ⊗ K`, `N = E₀ × ℙ¹`; zero family `N = ℙ¹` | consistent with 3.10's Checks | none |
| Summary, determinant theorem (C03) | `g = 1` (`#I = 2`), `c = 0`; `H = 1` and `H = 4` | `⌊m²/64⌋ ≥ 4·2·(8(1 + 64H) − 1)`: `m ≥ 516` at `H = 1`, `m ≥ 1026` at `H = 4` | the threshold depends on `H` | wording fixed |
| Conventions C02 | `ℚ_ℓ/ℤ_ℓ`; `ℤ/ℓ³` | infinite, `ℓ`-primary, `len_ℓ = 0`, not of finite `ℤ`-length; finite, length 3 | the new wording separates them | wording fixed |
| Conventions N01 (upper bounds) | 2.4(e), 2.5(e), 2.8 | `det A ≠ 0` (hypothesis); `fred(V,M,u)(z) ≠ 0` (hypothesis); `num(z_m)`, `fred(V,N,1)(x)` shown nonzero in 2.8's step | each upper bound is on a nonzero element | wording fixed |
| Conventions, *Fractions* | `gh_d(1, 1 − aX)` | `a^d` (FunctionFieldLeadingTerms §1.1's Check) | holds | citation moved to FunctionFieldLeadingTerms |
| `metadata.toml` | the content README's core list | number theory and arithmetic geometry | `core = true` | none |

## Dependency check

```text
depcheck: 159 roadmaps, 1054 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. This is the final README; an earlier run on the same citations reported 158
roadmaps and 1045 edges, the difference being the repository's roadmap set between the runs.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Gate scans, run read-only with the worker's own functions:

- `scan_process_residue`: `[]` for the README and for the unit.
- `scan_private_paths`: `[]`.
- `readme_identifiers_missing`: `[]`.
- `lean_text_hits`: every category is empty.
- Never-cite names: none in the README, the Lean file or the unit.
- No `gap:`, "must provide" or HTML comment anywhere.

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| Scope, statuses, Notation | Summary, How to read the build, Conventions | reworded; C01 applied to the statuses |
| Conventions | Conventions | reworded; C02 applied to "finite iff of finite length"; fractions and leads are now cited at FunctionFieldLeadingTerms §§1.1, 1.3 (the filed text names Part I §§1, 2 for them) |
| Classes | 3.10 (the twelve), Conventions | reworded; the class on `Ш` follows its text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | corrected: REV-DESIGN-FunctionFieldLeadingTermsPartIII~3/F01 (filed: "a lower bound n for the valuations of P on the disc"; carried: every value on the disc has precision `n`) |
| Layer 2 opening ("all bounds are lower bounds") | opening of Layer 2; Conventions | corrected: REV-DESIGN-FunctionFieldLeadingTermsPartIII~3/F01, with N01's narrowing to Gauss bounds and precisions |
| §5 | 2.5 | reworded |
| §6(a)–(d) | 2.6 | reworded; 2.6(a) as filed (`c < M`) |
| §6 Addition (home §RD.6.6) | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 (`additions/dwork-trace-laurent-windows.md`) | reworded; placed at the end of Layer RD.6 (the filed home §RD.6.6 is the section that defines Dwork operators, which the unit cites); clause (a) under `c < (q − 1)M`, of which the filed `M > c` is the stated special case |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded, same quantifier order (`∀ᶠ H, ∀ᶠ m`) |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded; the statement, the twelve classes and the status T2 are as filed |
| §10, its TransferToTheTorus citations (§1(a), (c)–(e)) | 3.10(a)–(c) and the sentence after them | not on main, not in the merge order, refused by the section check, so recorded as a supplier gap: families come from FunctionFieldLeadingTermsPartII §1.26 and fractions and leads from FunctionFieldLeadingTerms §§1.1 and 1.3; L-fractions, `KT(f)` and the torus class are stated in 3.10(a)–(c), with a sentence that their general forms belong in TransferToTheTorus |
| §10, "TransferToTheTorus §1(f)" (the transfer) | 3.10's sentence, Scope and ownership | carried in prose as the transfer from the torus to every base, which belongs in TransferToTheTorus; no section of this roadmap uses it |
| §11 | Provenance | moved, same |
| Why it matters (end goal) | Summary, first two sentences | reworded; the end goal (finite `Ш` and the formula over global function fields, DivisorClassesOnSurfacesOverFiniteFields) and the chain through FunctionFieldLeadingTermsPartIV and TransferToTheTorus are kept |
| Known sources | References, `sources.toml` | same keys |

## Beyond the filed text

- **3.12** (from the design): the input over the torus without the sign class, and from the suppliers'
  theorems.
- **The addition's (a)** under `c < (q − 1)M`, with two Checks beyond the filed one: the sharpness at
  `c = (q − 1)M` and a two-variable case.
- **3.10(a)–(c)** as numbered clauses. The filed text defined these objects inside §10 and attributed them to
  TransferToTheTorus.
- **Families** now cited at FunctionFieldLeadingTermsPartII §1.26 and the torus window at NeronModelsAndHeights
  §1.1(b).
- **The Lean file**: `windowMatrix`, `dwork_trace_formula_window`, `Readout` and `readouts_at_every_prime`.
- **Prose in Conventions**: the N01 sentence on upper bounds.

## Doubts about the filed text

- **The named development.** It is OAI26lib (github.com/openai/math, `lean/OAI`) at commit 25d68c0, read as text
  from the sources cache and not built. For the declarations behind 2.6(a), `DworkTrace/Affine.lean`
  `trace_formula` has exactly the filed hypotheses (`c < M`, `1 < q`, `0 < d`, any commutative rings, the
  power-sum hypothesis) and the stated product order. The "Proved in the collection's Lean development" status
  stays as filed.
- **The addition's home.** The filed text names §RD.6.6 as the home, the section that defines Dwork operators.
  The unit cannot be inserted there without renumbering, so it is appended at the end of the layer under the
  next free id. This follows the brief's placement rule and is no change to the statement.
