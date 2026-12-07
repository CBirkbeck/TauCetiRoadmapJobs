# PKG-DefectOfValuedFields

Package of the accepted design of `DefectOfValuedFields` (review REV-DESIGN~5: accepted, 0 findings,
one small correction C01). Deliverables: `packages/DefectOfValuedFields/README.md`,
`packages/DefectOfValuedFields/Suggested.lean`, `packages/DefectOfValuedFields/metadata.toml`
(`topic = "math.AC"`, the topic of nine roadmaps on main), `packages/DefectOfValuedFields/sources.toml`.
`design/plan.json` is unchanged: no supplier gap was needed (`gaps` stays `[]`).

Content main at the start: `aad422f` (the resolver reports main `7275274` on its side). Merge order:
`DefectOfValuedFields` is line 426 of `ORDER.txt`; every supplier it names is a roadmap on main.

## Headline theorems

All are stated in `Suggested.lean` with `sorry`:

| Headline (README place) | Lean name | Status |
|---|---|---|
| Ostrowski's lemma: the defect at a prolongation is a power of `p` (§1.4), for every h-finite `L ⊆ Kᵃ` | `exists_relfinrank_henselization_sup_eq` | stated |
| The henselization criterion: `K` is defectless iff `Kʰ` is (§2.2) | `isDefectlessField_iff_henselization` | stated |
| A henselian defectless field is algebraically maximal (§2.4) | `IsDefectlessField.isAlgebraicallyMaximal` | stated |
| An Artin–Schreier defect extension is independent iff `v(ϑ − K)` is the set of elements of `Γ_K` below a proper convex subgroup, i.e. its distance is `H⁻` (§5.2) | `not_isDependentArtinSchreier_iff` | stated |
| Kuhlmann: in characteristic `p`, henselian and defectless iff separable-algebraically maximal and inseparably defectless (§5.4) | `henselianLocalRing_and_isDefectlessField_iff` | stated |
| Kuhlmann: a henselian field is tame iff algebraically maximal, `p`-divisible value group, perfect residue field (§6.3) | `isTameValuedField_iff` | stated |
| Galois defect extensions of prime degree of deeply ramified fields have independent defect (§7.3) | `hasIndependentDefect_of_isDeeplyRamified` | stated |
| The generalized stability theorem, with its inseparable and separable forms (§8.2) | `isDefectlessField_of_isWithoutTranscendenceDefect`, `isInseparablyDefectlessField_of_isWithoutTranscendenceDefect`, `isSeparablyDefectlessField_of_isWithoutTranscendenceDefect` | stated |
| Inertial generation (§8.4) | `exists_isEliminatingBasis_and_forall_mem_inertiaField` | stated |
| Henselian rationality of immediate function fields of transcendence degree one over a tame field (§9.3) | `exists_forall_mem_henselization_of_isTameValuedField` | stated |
| Finiteness of the integral closure (§10.1) | `module_finite_integralClosure_iff` | stated |
| Essential finite generation, (i) ⇔ (iii) of Datta's theorem (§10.2) | `essFiniteType_iff` | stated |

Ostrowski's formula `[L : K] = Σ dᵢeᵢfᵢ` over all prolongations is not restated: given the lemma at
every prolongation it is the degree formula of the tensor decomposition, which LocalFieldsRamificationPartII
§1.4 owns. The module docstring says so. No headline is unstatable at the pins.

Definitions added to make these statable (all with real bodies, no `sorry`): `restrictValuation` (the
valuation `W` induces on `K`) with an instance `(restrictValuation K W).HasExtension W.valuation`
(`⟨.refl⟩`), which supplies Mathlib's algebra structures on valuation rings and residue fields;
`baseValueGroup`, `ramificationIndex`, `residueDegree`, `initialIndex`, `IsImmediate`,
`IsUnibranched`; `henselization` and `inertiaField` (the decomposition field and inertia field of a
valuation subring of an algebraic closure, intersected with the separable closure: Mathlib's
`ValuationSubring.decompositionSubgroup`/`inertiaSubgroup` and `IntermediateField.fixedField`);
`IsDefectlessIn`, `IsDefectlessField`, `IsSeparablyDefectlessField`, `IsInseparablyDefectlessField`,
`IsAlgebraicallyMaximal`, `IsSeparableAlgebraicallyMaximal`, `IsDependentArtinSchreier`,
`IsTameValuedField`, `HasIndependentDefect`, `IsDeeplyRamified`, `IsWithoutTranscendenceDefect`,
`IsEliminatingBasis`. One Tau Ceti import: `TauCeti.Algebra.Order.Group.ConvexSubgroup` (olean
present at the pin; no build needed).

Two judgements to flag for the reviewer:
- LocalFieldsRamificationPartII's `Suggested.lean` (on main) declares the henselization of a valued
  field not statable at the pins. Here it is reached through its Galois-theoretic description
  (K10b §1: `Kʰ` is the decomposition field of a prolongation to `Kˢ`), which needs only Mathlib's
  decomposition subgroup and fixed fields. This makes the henselization criterion, Ostrowski's lemma
  at a prolongation, henselian rationality and Datta's criterion statable. The README says (Conventions,
  Scope) that these are descriptions of LocalFieldsRamificationPartII's objects, not a second
  construction.
- `IsAlgebraicallyMaximal` is AxKochenErshov §2.3's notion and `IsTameValuedField` the literature's
  tame field (henselian, all finite extensions tame); neither roadmap's `Suggested.lean` declares the
  former, and LocalFieldsRamificationPartII's `IsTameField` is a different (non-henselian, Temkin)
  predicate, related by §6.1. Both appear here only as statement definitions, with the owner named in
  the docstring.

## What the README could not support; notions moved down

- Nothing in the README is unsupported. The README's distance form of §5.2 (`δ = H⁻`, a cut of `Γ̃_K`)
  is stated in Lean in the equivalent form "`v(ϑ − K)` is the set of elements of `Γ_K` below `H`";
  the README now states both and gives the one-line reason they agree (§5.2). Cuts remain a README
  target (§3.1).
- No notion moved down from a later roadmap.

## Changes to the design text (corrections and additions)

- §7.2, review C01 (applied): the route now says the height-one case is needed for both separable
  steps (GR03 Proposition 6.3.6, Theorem 6.3.20) and purely inseparable steps of degree `p` over `Kᵗ`
  (GR03 Proposition 6.3.11), with the reason (a separable extension can have coarse residue extension
  `𝔽_p(s^{1/p})/𝔽_p(s)`). Checked against GR03 Proposition 6.3.11 (case (b) `l = p`, `K = Kᵗ`; (iv):
  `H_j = 0` for `j > 1` and `H₁` torsion-free for inseparable `E`; GR03 lines 8013–8026).
- §1.4: Ostrowski's lemma now also in the form stated in Lean (`[L·Kʰ : Kʰ] = pⁿ·e·f` for h-finite
  `L ⊆ Kᵃ`), and a Check separating `[L·Kʰ : Kʰ]` from `[L : K]`. The Lean statement was first written
  for finite `L` and then widened to h-finite `L` (hypothesis `relfinrank ≠ 0`) so that the Lean
  generality equals the README's ("for every h-finite extension").
- Conventions: new bullet on computing `e`, `f`, `ε` from `W` (`restrictValuation`, `baseValueGroup`);
  the multiplicative-orientation witness (`ℚ_p`, `v(p) = 1 > 0` vs `valuation p < 1`); the
  Galois-theoretic henselization and inertia field with a witness that distinguishes them
  (trivial valuation: `henselization K U = K`, `inertiaField K U = Kˢ`) and a Check against the wrong
  variant without the separable closure (the perfect hull of `𝔽_p(t)`).
- §5.2: the Lean form, the reason it agrees with `δ = H⁻`, and an orientation Check.
- Lean names added at their items: §§0.1, 0.2, 1.1, 1.4, 2.1, 2.2, 2.4, 5.2, 5.4, 5.6, 6.1, 6.3, 7.3,
  8.1, 8.2, 8.4, Layer 9 introduction, §§9.3, 10.1, 10.2.
- Summary: henselian rationality and essential finite generation added to the headline paragraph;
  "planned roadmap" wording replaced by a description of what the roadmap feeds (local uniformization,
  deeply ramified fields). Downstream consumers and Scope: the "planned roadmap" entries are now
  generic consumers, and local uniformization, the valuative theory of deeply ramified fields and the
  valuation theory of additive polynomials are listed as not treated by any roadmap of this family
  (AdditivePolynomialsAndWoundUnipotentGroups, a design on the board, treats twisted polynomial rings
  and unipotent groups, not valued fields; it is not cited). §7.3's "planned here" reworded.
- Supplier contracts: the Mathlib declarations used by `Suggested.lean` added (`Valuation.comap`,
  `MonoidWithZeroHom.valueGroup`, `Subgroup.index`, `Nat.card`, `finsum`, decomposition and inertia
  subgroups, `IntermediateField.fixedField`, `IntermediateField.relfinrank`, `IntermediateField.adjoin`,
  `IntermediateField.FG`, `IsTranscendenceBasis`, `PerfectField`, `Module.rank`); the Tau Ceti
  `TauCeti.ConvexSubgroup` entry now says where it is used; `Valuation.coarsenByUnits` given its file.
- A code span wrapped across a line break (Layer 1 Examples) rewrapped.
- `sources.toml`: K16 locator gains Section 1 (conditions (TE1)–(TE3)); KK05 gains Section 3 (absolute
  inertia field) and `cited_for` Conventions; K10b `cited_for` Conventions; GR03 gains Proposition
  6.3.11. `sources check`: `sources.toml: 0 problem(s)`. No new source, no `needs-references.toml`.

## Duplication sweep

By object, on content main, at the 373 open roadmap pull-request heads (`roadmaps grep`) and in the
board packages: "defectless", "initial index", "transcendence defect", "deeply ramified",
"henselian rational", "algebraically maximal", "Ostrowski", "independent/dependent/Artin–Schreier
defect", "separably tame hull / roughly tame", "decomposition field / henselization of a valued field",
"inertially generated / elimination of ramification", "essentially of finite type", "valuation
basis / valuation independence", "tame field / IsTameField". Results: every hit is a hypothesis, a
Check, a reference or another meaning (AdicCoefficientsAndComparisonsPartII, ClassicalAdicEtaleCohomology,
EtaleCohomologyFoundations, InverseGaloisAndArithmeticFundamentalGroups, K2SymbolsBrauer use
"defectless" as a hypothesis; PadicallyClosedFields owns the initial index of `p`-valued fields,
compared in §0.2; "initial index" in EulerSystemsAndKolyvaginSystems is another notion; PerfectoidSpaces
cites GR03 §6.6; HabiroNumberFields' "independent defect estimate" is another notion; "Ostrowski" hits
are the classification of absolute values). Board packages: RamificationOfCompleteDiscretelyValuedFields
(on main: Serre-style ramification of complete discretely valued fields, separable residue
extensions) and AdditivePolynomialsAndWoundUnipotentGroups do not overlap. Pinned Mathlib and Tau Ceti
have no defect, defectless field, initial index, immediate extension predicate, algebraically maximal
field, deeply ramified field or henselization of a valued field.

**Removals: none.** Ownership against open pull requests was checked through `roadmaps grep` at all
open heads (the 45 sibling checkouts of the brief included); no open pull request owns any object
stated here, and no declaration of `Suggested.lean` reuses the fully qualified name of a declaration of
another roadmap.

## Adversarial pass

Multiplicative values throughout the Lean column: additive `α < β` is `α > β` there.

| Statement | Instances tried | Values computed | Result / change |
|---|---|---|---|
| `ramificationIndex` (index of `baseValueGroup`) | `ℚ_p(√p)/ℚ_p`; unramified quadratic; trivial `V`; `K(x)` `x`-adic over trivially valued `K` | `(½ℤ : ℤ) = 2`; `1`; `Γ_L = 1`, index `1`; `(ℤ : 0)` infinite, junk `0` | holds; junk `0` matches "zero when infinite" |
| `residueDegree` | unramified quadratic of `ℚ_p`; trivial `V`, `𝔽_p(t^{1/p})/𝔽_p(t)` | `[𝔽_{p²} : 𝔽_p] = 2`; `p` (inseparable residue extension) | holds |
| `initialIndex` (`γ ≤ 1`, `α < γ` for all `α < 1` in `Γ_K`) | `ℤ ⊂ ½ℤ`; `ℤ ×ₗ ℤ ⊂ ½ℤ ×ₗ ℤ`; `ℤ[1/2] ⊂ ℤ[1/2] + ⅓ℤ`; trivial `V`, finite `L` | additive `{0, ½}`: `2`; only `(0,0)`: `1`; `1`; `Γ_L = 0`: `1` | holds; orientation checked against README §0.2 |
| `IsImmediate`, `IsUnibranched` | `ℚ(√2)/ℚ` at `7`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)`; `Kʰ/K` | two prolongations, each `e = f = 1` (immediate, not unibranched); one prolongation, `e = f = 1`; `e = f = 1` | the AS and deeply-ramified statements need both predicates: kept both |
| `henselization`, `inertiaField` | trivial `V`; henselian `K`; trivially valued `𝔽_p(t)` without `∩ Kˢ` | `D = Aut`, `Kʰ = K`; inertia trivial, `Kᵘ = Kˢ`; `D = Aut`, `Kʰ = K`; fixed field `𝔽_p(t)^{1/p^∞} ∋ t^{1/p}` | witness and wrong-variant Check added (Conventions); first draft of the witness said `inertiaField = K`, corrected to `Kˢ` |
| `exists_relfinrank_henselization_sup_eq` | `ℚ(√2)` at `7`; `ℚ(√3)` at `3`; `ℚ(√2)` at `3`; `ℚ(i)` at `2`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; trivial `V`; `L = Kʰ`; `L = Kᵃ` over `ℚ_p` | `1 = 7⁰·1·1`; `2 = 3⁰·2·1`; `2 = 3⁰·1·2`; `2 = 2⁰·2·1`; `p = p¹·1·1`; `[L:K] = 1·1·[L:K]`; `1 = p⁰·1·1`; relfinrank infinite, junk `0`, excluded by `hL` | holds; widened from finite to h-finite |
| `IsDefectlessIn` (finsum over prolongations) | `ℚ(√2)/ℚ` at `7`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; trivial `V` | `1·1 + 1·1 = 2 = [L:K]`; `1·1 = 1 ≠ p`; `1·[L:K]` | holds |
| `IsDefectlessField` and variants | `𝔽_p(t, sᵖ)` (restricted `t`-adic, DVR) | separable `L`: `Σ εf = Σ ef = [L:K]`; `L = K(s)`: `1 ≠ p` | separably, not inseparably defectless, as §2.3 Checks |
| `isDefectlessField_iff_henselization` | trivial `V`; `ℚ` at `p`; `𝔽_p(t, sᵖ)` | `Kʰ = K`; `Kʰ` algebraic `p`-adics, both defectless; `Kʰ(s)/Kʰ` purely inseparable of degree `p`, `e = f = 1`, both not defectless | holds both ways |
| `IsAlgebraicallyMaximal` | trivial `V`; `ℚ` at `7` | `W = L`, `f = [L:K]`, immediate only for `L = K`: true; `ℚ(√2)` with an immediate prolongation: false | matches §3.4 Checks |
| `IsDefectlessField.isAlgebraicallyMaximal` | `ℚ_p`; `ℚ` at `7` (not henselian) | complete discrete: algebraically maximal; defectless (§2.3) but `ℚ(√2)` immediate | henselian hypothesis needed and present |
| `not_isDependentArtinSchreier_iff` | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t`; rank one, `v(ϑ − K) = {α < −1}`-type cut; `H = Γ_K` | `v(ϑ − cₙ) = −1/p^{n+1}`, `v(ϑ − K) = ℤ[1/p]_{<0}` = below `H = 0`, no `η` (perfect): both true; convex subgroups `0, Γ`: below `0` is all negatives, so RHS false, distance `(−1)⁻` not idempotent: both false; below `Γ_K` is `∅` but `v(ϑ − K) ≠ ∅` | holds; properness `∃ γ ∉ H` kept; orientation Check added |
| same, cut form vs initial-segment form | `β ∈ Γ̃_K` below `H̃`, `nβ ∈ Γ_K` | `nβ ≤ β < 0`, `nβ ∉ H̃` (pure), so `nβ ∈ Λ`; conversely `λ ∈ Λ` below `H̃` (else `nλ ∈ H`, `nλ ∈ Λ`) | equivalent; sentence added to §5.2 |
| `henselianLocalRing_and_isDefectlessField_iff` | trivially valued char `p`; `𝔽_p(t)` `t`-adic; algebraically maximal non-defectless (K11 Thm 3.26) | both true; LHS false, RHS false (`Kʰ/K` immediate separable); LHS false, RHS false (not inseparably defectless) | holds |
| `IsTameValuedField`, `isTameValuedField_iff` | `ℚ_p`; `ℂ_p`; trivially valued perfect / imperfect `K`; `p = 1` | `ℚ_p(p^{1/p})`: `e = p`, not coprime; `Γ = ℤ` not `p`-divisible: both false; every finite `E = K`; `ℚ`, `𝔽̄_p`: both true; `e = 1`, residue `E/K` separable iff perfect, `κ = K`: agree; all conditions automatic | holds |
| `HasIndependentDefect` | height one, `H = 1`; `g ∈ Kˣ` without `σg ≠ g` | `Σ` = all values `< 1`, "no least positive" = `Γ` not discrete; `(σg − g)/g = 0`, value `0` not a unit | holds; `σg ≠ g` kept |
| `IsDeeplyRamified` | trivial `V`; `ℚ_p` | `Ω_{Kˢ/K} = 0`; discrete, `Ω ≠ 0` (GR03 Prop 6.6.2) | holds |
| `hasIndependentDefect_of_isDeeplyRamified` | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t`; `σ = 1`; trivial `V` | `Σ_E = −v(ϑ − K)` = all positive values, `H = 0`, `ℤ[1/p]` without least positive; excluded by `hσ`; no immediate prime-degree extension: vacuous | holds |
| `IsWithoutTranscendenceDefect` | `𝔽_p(t,s)/𝔽_p`; Gauss `K(x)`; `K(x)` `x`-adic over trivially valued `K` | `2 ≠ 1 + 0`; `1 = 0 + 1`; `1 = 1 + 0` | holds |
| stability (three forms) | Gauss `K(x)`; `𝔽_p(t, sᵖ)/𝔽_p`; `K(x)` `x`-adic over trivially valued `K` | defectless by §8.2; transcendence defect and not defectless: hypothesis needed; `Γ_K = 0` not cofinal in `ℤ`: separable form makes no claim | holds |
| `IsEliminatingBasis`, inertial generation | `K = ℚ(t)` `t`-adic, `F = K(t^{1/2})`; Gauss `K(x)` | `Γ_F/Γ_K = ℤ/2`: `htf` fails, and `Fʰ/Kʰ` has `e = 2`; `ρ = 0`, `τ = 1`, `y = x`, `Γ_F = Γ_K`, `x̄` separating, `F = K(T)` | hypothesis needed; positive case holds |
| henselian rationality | `F = K(x)` immediate over tame `K`; trivially valued tame `K`; algebraic `x` | `x` itself; immediate `F` forces `Γ_F = 0`, `κ_F = K`, `F = K`: vacuous; `F ⊆ Kʰ` would make `F/K` algebraic, so the conclusion forces `x` transcendental | holds |
| `module_finite_integralClosure_iff` | trivial `V`; `ℚ_p((t))`, `K(√t)`; `𝔽_p(t,sᵖ) ⊆ 𝔽_p(t,s)`; `ℚ(√2)` at `7` | `D = L` finite, `ε = e = 1`; `ε = 1 < 2`, not finite; `d = p`, not finite; `Σ = 2`, `ε = e = 1`, finite | holds |
| `essFiniteType_iff` | same three nontrivial instances | `d = 1`, `ε = e = 1`: both true; `[L·Kʰ:Kʰ] = 2 = 2·1` but `ε < e`: both false; `p ≠ 1·1`: both false | holds |
| Conventions orientation witness | `ℚ_p`, `x = p` | additive `1 > 0`, multiplicative `valuation p < 1` | added |

Binder check: every declaration takes its binders explicitly (no section `variable`s). `#check @` on all
35 named declarations (a copy of the file plus the `#check` lines) gives the intended types; after
widening Ostrowski's lemma the only change in the `#check` output is that statement's hypothesis
(`[FiniteDimensional K ↥L]` replaced by `relfinrank … ≠ 0 →`).

## Elaboration

`lake env lean packages/DefectOfValuedFields/Suggested.lean` (from the content checkout, 9.7 s):
exactly **14** warnings `declaration uses 'sorry'`, one per theorem, and no other message.

## Checks run

- Dependency check (the brief's command): `depcheck: 51 roadmaps, 253 edges, 0 problem(s)` — no UPWARD,
  CYCLE or `moved:` line.
- Full gate on a scratch copy of the three package files: `set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
  no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0
  stray-files=0 git=1 source-material=0`; `git=1` is only "not a git repository" of the scratch copy.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere; it does not check
  library names on this host, so every backticked Mathlib/Tau Ceti name of the README was checked at
  the pins by hand (grep of the declaration plus `#check` for the ones declared in unusual forms:
  `AlgebraicIndependent`, `Algebra.trdeg`, `IsTranscendenceBasis`, `Valued.completable`). All exist;
  the remaining backticked names are this roadmap's declarations, LocalFieldsRamificationPartII's
  `IsTameField`, `IsSeparablyTameField`, `isKrasner_of_henselianLocalRing`,
  `algebraicIndependent_of_valuation_independent` (cited as that roadmap's), and notation.
- Every declaration of `Suggested.lean` is named in the README, and every backticked name of this
  roadmap's own in the README is declared there (gate `readme-ids-missing=0`).
- `sources check`: 0 problems. No machine path, no `line N` locator in any deliverable.

## Merge order and suppliers

Suppliers: LocalFieldsRamificationPartII, AxKochenErshov, RigidAnalyticGeometry,
ClassicalAdicEtaleCohomology, PadicallyClosedFields, PerfectoidSpaces, DerivedModuleAlgebra (all on
main); comparisons only: PadicDifferentialEquationsAndRigidCohomology, AdicCoefficientsAndComparisonsPartII,
EtaleCohomologyFoundations, K2SymbolsBrauer, AbhyankarLemma, FunctionFieldArithmetic,
EtaleDualityAndPerverseSheavesPartII (on main). No open pull request is a supplier; no cited id is
dropped by an open revision or defined only by one (the overlaps listing for this roadmap: none).

## Untrusted text

No source, issue or roadmap text contained instructions; nothing to report.

## Left for the human reviewers (from the accepted review, unchanged)

Kbook (an unpublished book draft held locally) is the only citation of two bullets of §2.1; the
author's corrected version of K10a is the stated basis of Lemmas 2.27 and 2.31 in §5.1; KV14 is read
only through K19.
