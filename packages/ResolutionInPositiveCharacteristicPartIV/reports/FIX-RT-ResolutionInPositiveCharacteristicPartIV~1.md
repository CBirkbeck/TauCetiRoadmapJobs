# FIX-RT-ResolutionInPositiveCharacteristicPartIV~1

Two red-team passes of round 1: pass a (accepted; four small corrections, three format notes) and
pass b (needs changes; one finding, four small corrections, three format notes). The finding of
pass b is the same defect as pass a's C01; three other items overlap. Each item is settled once
below.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/C01, RT-ResolutionInPositiveCharacteristicPartIV~1b/F01 (P2) — applied

3.5(c): "where `a²r < 1`" → "where `r ≥ 0` and `a²r < 1`"; 3.5(e) likewise. New last Check of
3.5: a perfect `E`, empty p-basis, `r = −1` meets the old hypotheses, yet no map lies at distance
`≤ −1`. The source has `0 ≤ r` (OAI26lib, FR/NormedLift.lean and BoundedSeries/Perturbation.lean;
see Evidence).

## RT-ResolutionInPositiveCharacteristicPartIV~1a/C02, RT-ResolutionInPositiveCharacteristicPartIV~1b/C01 (small correction) — applied

2.1: "the Gauss norm of RestrictedPowerSeries §0.1" → "§1.1". On main §0.1 is the native
restricted-series algebra; §1.1 ("Norms, completeness and approximation") makes it a normed ring
whose norm is the Gauss norm. The route, Scope and contract lists already pair §1.1 with the Gauss
norm.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/C03 (small correction) — applied

Contract for DefectOfValuedFields §1.1: "with a single prolongation for purely inseparable `L/K`" →
"over the prolongations; 7.2 uses its term for the one prolongation given by the norm,
`e·f ≤ [L : K]`". §1.1 on main states the inequality, degree formula and defect, and no uniqueness
of prolongations.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/C04 (small correction) — applied

Docstring of `DefectField.exists_strict_bound_of_frobenius_twist`, the Summary and 7.3 now say: once
9.1 holds no defect field exists and the bound is vacuous; it is a step of 9.1's route, proved
without 9.1. The reviewer's "same of 8.3" is not added: 8.3 asks `Z` complete, not algebraically
closed, where 9.1 says nothing directly.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/N01 (format note) — applied

"the collection's Lean development" → "OAI26lib" in the statuses of 9.1 and 9.2; Scope: "the
collection's own structure" → "the structure of OAI26lib". Same pattern in References: "no
manuscript of the collection" → "no preprint of the release". No other occurrence in the README,
`Suggested.lean` or the unit.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/N02, RT-ResolutionInPositiveCharacteristicPartIV~1b/N01 (format note) — not actionable in this package: the second adder of PadicFunctionalAnalysis §1.5 to merge renumbers; this unit must keep 1.5

No change. PadicFunctionalAnalysis Layer 1 on main ends with `### 1.4 Finite Banach modules`, so the
rule on additions gives 1.5, and the worker refuses another id. The collision (open pull requests of
ArithmeticTensorProductFormulaPartIII and ActivationOfProjectedProductsPartIII, and their packages)
is settled at the port by merge order.

## RT-ResolutionInPositiveCharacteristicPartIV~1a/N03 (format note) — disputed

No change. Re-tested on a scratch copy with only 8.2's `*Needs:*` item replaced by
`PadicFunctionalAnalysis §1.5`: the section check gives
`UNRESOLVED: … README.md:1588: PadicFunctionalAnalysis §1.5: not in the README` and
`sections: 1 finding(s)` (blocking); it applies no package additions. The Conventions explain the
layer form; the id form belongs to the port.

## RT-ResolutionInPositiveCharacteristicPartIV~1b/C02 (small correction) — applied

Added, marked "(comparison)": DefectOfValuedFields §§2.3 and 2.5 to 3.2's `*Needs:*`;
AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1 to 5.5's; AlgebraicModuliForArithmeticGeometry
§1.3 and GroebnerGeometry §5.2 to 8.1's; Dependencies match. Pattern: 5.3 gains §3.6 (Tits' lemma, its
named input); contracts gain DefectOfValuedFields §2.3. 4.2 dropped from 4.3 (source proof does not use it).

## RT-ResolutionInPositiveCharacteristicPartIV~1b/C03 (small correction) — applied

Contract for ProfiniteCohomologyPartII §§1.1 and 1.3: "the unitriangular group … and its base
change" → "the factorisation of `U_(n+1)(R)` into elementary matrices and the adjacent quotient. Both
work with Tau Ceti's group, and §1.3 with its map too, as 1.1 does; the group and the map themselves
are the Tau Ceti declarations above."

## RT-ResolutionInPositiveCharacteristicPartIV~1b/C04 (small correction) — applied

New theorem `exists_isMetricUltrapower_diagonalStable` (6.4): for complete, nontrivially normed,
ultrametric `F : Type u`, some complete algebraically closed ultrametric `Z : Type u` has subfields
`E ≤ Ω`, a `DiagonalDatum`, an isometric `F ≃+* E`, `IsMetricUltrapower (Subfield.inclusion _)` and
`Ω` diagonal-stable. README 6.4, the Conventions and the module docstring name it.

## RT-ResolutionInPositiveCharacteristicPartIV~1b/N02 (format note) — applied

7.1, after the clauses of the definition: "The name is OAI26lib's. It is unrelated to the
independent defect fields of DefectOfValuedFields §7.1, which are a class of valued fields; a defect
field here is a configuration of subfields inside `Z`." DefectOfValuedFields §7.1 on main defines
independent defect fields `(K, V)`.

## RT-ResolutionInPositiveCharacteristicPartIV~1b/N03 (format note) — applied

References: "commit 25d68c0 (the update of December 19, 2026)" → "commit 25d68c0". `sources.toml`
gains a `version_note` with the full commit hash, the update it merges (19 December 2026, committed
2026-12-20, read from the commit's metadata on GitHub) and the licence.

## Evidence

- **F01.** `IsPBasis.exists_contractive_perturbation` and `…_over` carry `hr₀ : 0 ≤ r` beside
  `hr : a ^ 2 * r < 1` (OAI26lib extraction of RingTheory/Frobenius/NormedLift.lean, lines 61–66 and
  81–88); `exists_tate_perturbation`, the source of (e), carries `hd₀ : 0 ≤ d` (extraction of
  Analysis/Nonarchimedean/BoundedSeries/Perturbation.lean, line 35). Pattern: 3.5(a) already had
  `r ≥ 0`; 3.6 has `r ≥ 0`; 7.3 has `0 < c < 1`; routes 3.6 and 7.3 cite (c) and (e) as restated.
  3.5 is not in `Suggested.lean`.
- **C02 of pass b, 4.3 and 4.2.** In the extraction of RingTheory/AnisotropicPresentation.lean,
  `eq_zero_of_anisotropic_presentation` (4.2(b), line 181) and `eq_zero_of_based_paths` (line 158)
  are used only at lines 191–193, inside 4.2 itself; `exists_presentation` (line 427) and
  `exists_anisotropicPresentation` (line 617) do not call them. The README route of 4.3 (grouping,
  simultaneous values, shear) uses 4.1 only. 4.4 keeps 4.2.
- **C02 of pass b, scan.** A script compared, section by section, the roadmap ids cited in the prose
  with those on the `*Needs:*` line. Beyond the three sections named, it found 5.3 (Tits' lemma,
  AdditivePolynomialsAndWoundUnipotentGroups §3.6, "the known input of (a)"); every other hit was a
  Dependencies or Scope paragraph read into the preceding section, or a Check already recorded in its
  layer's Dependencies (6.2, 6.4).
- **C04 of pass b.** Pass b's point is right: if one of `DiagonalDatum`, `DiagonalStable` or
  `IsMetricUltrapower` were unsatisfiable, `DefectField` would be empty for that reason, 9.1 would
  be trivial and 7.3 vacuous, and no declaration would show it. 6.4 is filed (§4(ii)), carries a
  real route (T2), and states existence, so its proof in the finished library tests exactly that.

## Adversarial pass on the changed and new statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.5(c) with `r ≥ 0` | `E = 𝔽_p` trivially normed (perfect), empty p-basis, `a = 1`, `r = −1` | hypotheses empty; `a²r = −1 < 1`; conclusion `dist(g, f) ≤ −1` but `dist ≥ 0` | old form false; new form excludes `r < 0` | F01 |
| same | `r = 0`, any p-basis | `Y_i = f(x_i)`; `g = f` has `dist = 0 ≤ 0` | true | none |
| same | `E = A = 𝔽_p((t))`, `‖t‖ = 1/2`, `x = (t)`, `f = id`, `r = 1/2`, `Y = t + t²` | `‖Y − t‖ = 1/4 = r·‖t‖`; `a²r = 1/2 < 1`; `g : t ↦ t + t²` isometric, `‖g(t) − t‖ = 1/4`, `dist = 1/2 = a·r` | true | none |
| same | nonempty p-basis, `r < 0` | `‖Y_i − f(x_i)‖ ≥ 0 > r·‖x_i‖` as `x_i ≠ 0` (a zero member kills every monomial containing it) | hypothesis already impossible | none |
| 3.5(e) with `r ≥ 0` | as (c), `A = M` complete, `f = C` constant motion, empty p-basis, `r = −1` | `dist ≤ −1` impossible | old form false; new form excludes it | F01 |
| new Check of 3.5 | empty family over perfect `E` | p-sums `c^p`; `‖c^p‖ ≤ a‖c^p‖` forces `a ≥ 1`, distortion `1` | true | Check added |
| DefectOfValuedFields contract §1.1 | `F/F^p` of 7.2, `Γ = ℝ_(>0)` | `Γ_(F^p) = Γ^p = Γ`, so `e = 1`; `f = [κ_F : κ_F^p] = p^m`; one term: `p^m ≤ pⁿ` | agrees with 7.2's route | C03 |
| 7.3 vacuity sentence | `EmptinessOfDefectFields p` at the binders of 7.3 | both: `NormedField`, `IsUltrametricDist`, `CharP Z p`, `CompleteSpace Z`, `IsAlgClosed Z`; DE_p gives `IsEmpty (DefectField p n Z)` | vacuous once DE_p holds; route steps 1–5 cite 2.1, 2.2, 3.3, 3.5, 3.6, 6.1, 6.2, 7.1, not 9.1 | C04 |
| 8.3 and 9.1 | `Z` complete, not algebraically closed | DE_p quantifies over algebraically closed `Z` only | 9.1 does not make 8.3 vacuous directly | not added |
| `exists_isMetricUltrapower_diagonalStable` | `F = ℚ_p` | `Z = ℚ̄_p^U` with the spectral norm: algebraically closed (MetricUltraproductsOfNormedRings §6.1), complete (§5.5); `E` the diagonal, isometric to `ℚ_p`; `Ω` the image of `ℚ_p^U` | consistent with 6.4's route | new |
| same | `F = 𝔽_p((t))` | diagonal onto (6.4, Checks), so `E = Ω ≅ F`; `Ω` diagonal-stable gives `F` spherically complete by 6.3(b), true (complete, discretely valued) | consistent | none |
| same | `F = ℝ`; `F` trivially normed | excluded by `IsUltrametricDist` and by `NontriviallyNormedField` | outside the statement, as in 6.4 | none |
| same, universes | `F : Type u` | `Z : Type u` in the elaborated type, as 6.4 says ("in its universe") | agrees | none |
| 7.1 name clause | DefectOfValuedFields §7.1 on main | defines independent defect fields `(K, V)` by Galois defect extensions of degree `p` | the two notions differ | N02 |
| 4.3 without 4.2 | route steps 1–3 | grouping by primitive exponent, simultaneous values over infinite `k`, shear lowering `Σ(deg + 1)`: none invokes a natural family vanishing on the kernel of a column map | 4.2 unused; source agrees | C02 |
| ProfiniteCohomologyPartII contract | §1.1, §1.3 on main | §1.1: bijection `R^(n(n+1)/2) → U_(n+1)(R)` by ordered elementary products, `*Needs:*` Tau Ceti group, no map; §1.3: `U/U¹ ≅ Rⁿ`, base change by `UpperUnitriangularGroup.map` | new wording true | C03 |

## Checks

- **Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`
  from the content checkout: exit 0, eight `declaration uses 'sorry'` warnings (lines 103, 138, 201,
  256, 277, 303, 364, 417), nothing else; about 14 s. No `TauCeti.*` object file was missing.
- **Signatures.** A scratch copy of the file with `#check @name` for every declaration was elaborated,
  and so was the same for the file before this round; with locations stripped, the two outputs
  differ only by the new theorem, whose type is
  `∀ {F : Type u_1} [NontriviallyNormedField F] [IsUltrametricDist F] [CompleteSpace F], ∃ Z x, ∃ (_ : IsUltrametricDist Z) (_ : IsAlgClosed Z) (_ : CompleteSpace Z), ∃ E Ω, ∃ (hEΩ : E ≤ Ω), ∃ Φ φ, Isometry ⇑φ ∧ IsMetricUltrapower (Subfield.inclusion hEΩ) ∧ Φ.DiagonalStable Ω`,
  the README's 6.4 (`x` is the bound `NormedField Z`). The docstring change of 7.3 leaves its type
  unchanged. No binder lost.
- **Dependency check.**

```text
depcheck: 141 roadmaps, 694 edges, 0 problem(s)
```

  No UPWARD, CYCLE or `moved:` line. The count rose from 140/689 with the new comparison citations
  (GroebnerGeometry and AlgebraicModuliForArithmeticGeometry, both on main).
- **Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against 1516258b60a7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | DefectOfValuedFields §§2.3 and 2.5 | yes, on main (`### 2.3 Classes of defectless fields`, `### 2.5 Inseparable defect and finite p-degree`) | yes | comparison: maximal fields are defectless; the criterion for finite `[K : K^p]` |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes, on main (`### 3.6 Principal parts and Tits' lemma`) | yes | unchanged; the shear of (2) ⇒ (3) |
| 5.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes, on main | yes | Tits' lemma, the named input of (a) through 4.1–4.4 |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1 | yes, on main (`### 6.5 Criteria by points and by rational curves`, `### 9.1 Compactness over local fields`) | yes | comparison: the hypersurface case, a coordinate of negative valuation gives a zero of the principal part |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes, open head #7675 | yes | unchanged |
| 8.1 | AlgebraicModuliForArithmeticGeometry §1.3 | yes, on main (`### 1.3 Coherent quotients, Plücker and partial flags`) | yes | comparison: chart coordinates are signed maximal minors |
| 8.1 | GroebnerGeometry §5.2 | yes, on main (`### 5.2 Maximal minors: Plücker relations and straightening`) | yes | comparison |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes, on main | yes | the Gauss norm now pointed to §1.1 |

## For the maintainer

- New Lean name: `exists_isMetricUltrapower_diagonalStable` (6.4). No existing name, section id or
  addition changed; `additions.json`, the unit, `plan.json` and `metadata.toml` are unchanged.
- PadicFunctionalAnalysis §1.5 has other adders (two open pull requests, two packages): the second to
  merge renumbers its addition and its citations.
- The two licence questions of both passes ("For the human reviewers") list no finding; nothing was
  changed for them.

## Beyond the filed text

- The Check of 3.5 on `r ≥ 0` (3.5 is not filed; it is the planned statement stated here).
- The Lean statement of 6.4 (filed §4(ii), so the statement itself is filed; its Lean form is new).
- The sentence in 7.1 separating defect fields from DefectOfValuedFields §7.1, and the vacuity
  sentences of the Summary, 7.3 and its docstring.
- The `version_note` of `sources.toml`.

## Filed text

| filed | where | carried |
|---|---|---|
| §1 (frames), Needs PCII §§1.1, 1.3 | 1.1; contract for ProfiniteCohomologyPartII | same citation; the contract's description corrected to what those sections state |
| §2 (bounded series), Needs RPS §§0.1, 1.1, 3.3, 7.1 | 2.1 | reworded: the Gauss norm pointed to §1.1, as the filed route pairs them |
| §3, Needs DVF §§2.3, 2.5 (comparison) | 3.2 | same: now on the `*Needs:*` line as filed, marked "(comparison)" |
| §4(ii) | 6.4 | same statement; now also stated in `Suggested.lean` |
| §5 (defect fields), (ii) | 7.1, 7.2; contract for DefectOfValuedFields | same; a sentence on the name added; the §1.1 contract no longer claims uniqueness of prolongations |
| §6 (strict bound) | 7.3 | same statement and status; a sentence says it is vacuous once 9.1 holds and is proved without it |
| §7(iii) | 4.3 | same; its `*Needs:*` no longer lists 4.2 (filed §7 Needs are for the whole section) |
| §9(v) (unipotent descent) | 5.3 | same; `*Needs:*` gains AdditivePolynomialsAndWoundUnipotentGroups §3.6, which the route names |
| §10, Needs APW §§6.5, 9.1 (comparison) | 5.5 | same: now on the `*Needs:*` line as filed |
| §11 (Plücker data) | 8.1 | same; the comparison sections its route cites (filed "Owned elsewhere": GroebnerGeometry §5.2, AlgebraicModuliForArithmeticGeometry §1.3) now on its `*Needs:*` line |
| §14(a), (b) statuses | 9.1, 9.2 | reworded: "proved in the collection's Lean development" → "proved in OAI26lib", the same development; status unchanged |
| Sources | References; `sources.toml` | reworded: the date moved from the README to the manifest's version note |
