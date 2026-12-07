# Port report: DefectOfValuedFields

- Branch: `roadmap/defect-of-valued-fields`.
- Head: `9f07653a4c255d68d0d8940a32101282270f9775`.
- Base: `488efce`; the initial worktree was clean.
- Commit message: `DefectOfValuedFields: roadmap (README, Suggested.lean, metadata)`.
- Committed files: `TauCetiRoadmap/DefectOfValuedFields/README.md`, `TauCetiRoadmap/DefectOfValuedFields/Suggested.lean` and `TauCetiRoadmap/DefectOfValuedFields/metadata.toml`. Nothing outside the folder changed.
- Final worktree: clean. No push, pull-request write, issue write or comment was made. No Lean process is left running.

## Validation

The targeted module build (`lake build TauCetiRoadmap.DefectOfValuedFields.Suggested`) exited 0 on the committed file. Its exact outcome line:

```text
Build completed successfully (18244 jobs).
```

There are **15 warnings**, all “declaration uses `sorry`” (the 15 theorems). There are no other warnings and no errors.

Gate, run on the committed tree:

```text
gate DefectOfValuedFields: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

Before the commit, the same gate reported only `dirty=3`, for the three staged files.

The dependency check (`gate --depcheck … --order …/ORDER.txt --movable --content …`) prints:

```text
depcheck: 52 roadmaps, 233 edges, 0 problem(s)
```

It prints no `UPWARD`, `CYCLE` or `moved:` line.

`roadmaps resolve` on the ported README finds no cross-roadmap citation and no Lean name that is found nowhere. The worker's one lead, `IsDefectlessField.isAlgebraicallyMaximal`, is this roadmap's own theorem, declared in `TauCetiRoadmap/DefectOfValuedFields/Suggested.lean`.

**Signature check.** I made a scratch copy of the final `Suggested.lean` with `#check @name` for all 36 declarations and elaborated it with `lake env lean`. A first run had a malformed name list in the scratch file only; the corrected run reported 15 sorry warnings, 0 errors and exit 0. The file has no `variable` block, so no binder can be lost. I compared each elaborated type with its README statement and found no mismatch. Examples: `isTameValuedField_iff` keeps `[HenselianLocalRing ↥V]`; `not_isDependentArtinSchreier_iff` keeps `[Fact (Nat.Prime p)] [CharP K p]` and all four hypotheses on `ϑ`; `hasIndependentDefect_of_isDeeplyRamified` keeps `[IsGalois K ↥L]`, primality of the degree, unibranchedness, immediacy and `σ ≠ 1`; `module_finite_integralClosure_iff` and `essFiniteType_iff` keep `[FiniteDimensional …]`. My edits only reordered declarations, so no type changed. Every type agrees with the worker's list of elaborated signatures.

**Pins.** `lake-manifest.json` pins Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e` and Tau Ceti `2fd255d997f47c0b5d834ee416c7015d55444ce5`. The checked-out packages are at these revisions. `TauCeti.Algebra.Order.Group.ConvexSubgroup`, the only Tau Ceti import, exists there (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`, `structure ConvexSubgroup` at line 83) and is used by `not_isDependentArtinSchreier_iff` and `HasIndependentDefect`.

## Draft pull request body

Develop the defect of extensions of valued fields for Krull valuations of arbitrary height, trivial valuations included. A finite extension of nonarchimedean local fields has degree `e·f`; for a general valued field, two things can break this: the valuation may have several prolongations, and a single prolongation may lose a factor that neither the value group nor the residue field sees. The roadmap defines that factor, the defect, through the henselization, and proves Ostrowski's defect formula `[L : K] = Σ dᵢeᵢfᵢ`, with each `dᵢ` a power of the residue characteristic exponent. It then develops the theory around it. Defectless, separably defectless and inseparably defectless fields come with the henselization criterion. Henselian defectless fields are algebraically maximal, and in characteristic `p` they are characterized as the separable-algebraically maximal, inseparably defectless fields (Kuhlmann). Distances and cuts classify Artin–Schreier and Galois defect extensions of prime degree into dependent and independent defect. Tame fields are characterized as the algebraically maximal fields with `p`-divisible value group and perfect residue field. Over a deeply ramified field, a Galois defect extension of prime degree always has independent defect. For valued function fields without transcendence defect, the roadmap proves the generalized stability theorem and inertial generation. Immediate function fields of transcendence degree one over tame fields are henselian rational. Finally, the defect and the initial index decide when the integral closure of a valuation ring in a finite extension is finite, and when an extension of valuation rings is essentially of finite type. These are the valuation-theoretic inputs of local uniformization in positive and mixed characteristic and of the theory of deeply ramified fields. They rest on LocalFieldsRamificationPartII (prolongations, henselization, the ramification tower, tame fields) and AxKochenErshov (pseudo-Cauchy sequences, algebraically maximal fields). The roadmap also shows that Mathlib's `Ideal.ramificationIdx` at a valuation ring is the initial index, not the ramification index.

AI assistance: Claude (Opus 5.5) performed the port, the supplier and ownership checks, the adversarial mathematics pass and the Lean signature validation.

## Dependencies still in pull requests

None. Every roadmap the README cites is on main at `488efce`. These are the suppliers LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields, RigidAnalyticGeometry, ClassicalAdicEtaleCohomology, PerfectoidSpaces and DerivedModuleAlgebra. They also include the roadmaps cited for comparison or scope only: PadicDifferentialEquationsAndRigidCohomology, AdicCoefficientsAndComparisonsPartII, EtaleCohomologyFoundations, K2SymbolsBrauer, AbhyankarLemma, FunctionFieldArithmetic and EtaleDualityAndPerverseSheavesPartII. No cited id is dropped by an open pull request (the worker's overlaps list: none). No id is cited only by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form:

- one module docstring, “…: target signatures”, saying that the README is the roadmap and listing the headlines;
- `import Mathlib` plus one used Tau Ceti module;
- 21 real-bodied definitions, all needed to state a headline, and one instance with a real body (`⟨.refl⟩`);
- 15 `sorry`'d theorems, no sorry'd data, no `example`, no `set_option` and no `lemma`.

Every headline of the Summary is stated: Ostrowski's formula (as `finrank_eq_finsum_relfinrank_henselization` together with `exists_relfinrank_henselization_sup_eq`), the henselization criterion, henselian defectless ⇒ algebraically maximal, Kuhlmann's characterization in characteristic `p`, independent Artin–Schreier defect, the characterization of tame fields, deeply ramified ⇒ independent defect, the stability theorem with its inseparable and separable forms, inertial generation, henselian rationality over tame fields, finiteness of the integral closure, and essential finite type. No headline is missing, and none is padding.

Changes to the Lean file, form only:

- the section comments now carry the README's layer titles exactly: Layer 1 “the fundamental inequality and the defect”, Layer 6 “tame fields and the defect”, Layer 7 “independent defect fields and deeply ramified fields”, Layer 9 “henselian rationality of immediate function fields”;
- `IsDefectlessIn` moved from the Layer 2 section to Layer 1, and `HasIndependentDefect` from Layer 7 to Layer 5, where README §§1.1 and 5.6 define them.

## Supplier replacements and duplication removals

None needed. No restatement of a supplier was found, so nothing was deleted and nothing was added to "Scope and ownership" as a removal.

- **At the pins.** I opened every Mathlib and Tau Ceti declaration the README names at the pinned commits. All exist in the files named, with the hypotheses the README uses. For example, `IsIntegralClosure.finite` needs `[IsNoetherianRing A]` and a finite separable `L`, which is used only for discrete `V` and separable `L`; `Ideal.sum_ramification_inertia_eq_finrank` needs `[IsDomain R] [Module.Finite R S] [Module.Flat R S]`; `Ideal.ramificationIdx` is the `Module.length` of `S_q/pS_q`, `RingTheory/RamificationInertia/Ramification.lean` line 54; `Valued.completable` is the instance at `Topology/Algebra/Valued/ValuedField.lean` line 134 in `namespace Valued`; `Algebra.H1Cotangent.exact_δ_mapBaseChange` is at `RingTheory/Kaehler/JacobiZariski.lean` line 552. Also checked: `TauCeti.ArtinSchreier.{isGalois, finrank_eq, aut_apply_eq_add_translationHom}`, `TauCeti.Henselization.{algebra, directLimitEquiv}`, `Valuation.coarsenByUnits`, `TauCeti.ramificationIndex`, `TauCeti.Place.ramificationIdx`, `TauCeti.Ring.IsJapanese`, `TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn` and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`. No pinned declaration states any of the 15 theorems. Loogle found no hits for the roadmap's carriers; LeanSearch timed out for every declaration, so nothing more was tested there.
- **Roadmap-level names.** These are declared in `TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean` on main: `IsTameField`, `IsSeparablyTameField`, `isKrasner_of_henselianLocalRing` and `algebraicIndependent_of_valuation_independent`. Every cited section of LocalFieldsRamificationPartII exists, including the bold-numbered §§1.3, 2.4–2.6, 3.5, 5.2. So does every cited section of AxKochenErshov (Conventions, Layer 1, §§2.1–2.3, 3.5 Checks, 5.6), PadicallyClosedFields (§§0.1–0.3) and EtaleDualityAndPerverseSheavesPartII (§§1.3, 2.2–2.3).
- **Duplication by object.** I searched main and all 392 open roadmap heads with `roadmaps grep` for: defectless, deeply ramified, initial index, henselian rational, transcendence defect, independent defect, algebraically maximal, Ostrowski, unibranched, inertial generation, the stability theorem, tame valued field, roughly tame, separably tame hull, weakly distinguished and Artin–Schreier defect. I also searched for key polynomials, local uniformization, semitame and additive polynomials. Separately, I searched the 39 sibling checkouts present on disk for these terms and for henselization, valuation subrings, Krasner, pseudo-Cauchy and tame extensions. The other 7 listed checkouts are absent on disk: CompactGroupsPartII, GlobalNumberFields, OneParameterSemigroups, OrthogonalSpinGroups, ProfiniteArithmetic, SchurWeyl and SemisimpleAlgebras. Their heads are covered by the `roadmaps grep` index.
  - "Defectless" occurs elsewhere only as a hypothesis (AdicCoefficientsAndComparisonsPartII §5.2a, EtaleCohomologyFoundations §F.0.A1, ClassicalAdicEtaleCohomology), and §§2.6 and 10.3 compare these.
  - "Deeply ramified" elsewhere is a citation (PerfectoidSpaces) or a different condition (AdicCoefficientsAndComparisonsPartII §5.2a).
  - Every other hit is an unrelated use of the word (stability theorems in K-theory and dynamics, Ostrowski's theorem on absolute values, "initial index" in Euler systems, Pólya–Ostrowski).
  - The open heads that mention valuation subrings or henselizations (IntegralClosureOfIdealsAndReductionsPartII, SchemeAndStackFoundations, GenusOneCurvesAndJacobians) use different objects: Rees valuations, henselian pairs, strict henselizations.
  - No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
- **Closest roadmaps** (from the worker's overlaps list). I compared the ownership of LocalFieldsRamificationPartII, AxKochenErshov and PadicallyClosedFields with this roadmap's.
  - LocalFieldsRamificationPartII owns the henselization, the tensor decomposition, as an algebra isomorphism only, the tower and Temkin's `IsTameField`; this roadmap owns the degree formula derived from it.
  - AxKochenErshov owns pseudo-Cauchy sequences and maximal and algebraically maximal fields, including "henselian ⇔ algebraically maximal" in equicharacteristic `0` (its §3.2). This roadmap's §2.4 is the general statement for henselian defectless fields and cites AxKochenErshov §2.3 for the notion.
  - PadicallyClosedFields owns the initial index and core field of `p`-valued fields; §§0.2 and 6.5 compare these.
  - No object has two owners.

## Review remarks applied

The accepted review (`REV-PKG-DefectOfValuedFields~2`, 0 findings) left one small correction and one format note unapplied in the package. The red-team rounds after it were all repaired in the package (`FIX-RT-DefectOfValuedFields~1`, `~2`). The one disputed item, RT~1b/C08 (delete `IsDefectlessField.isAlgebraicallyMaximal`), stays kept. The theorem is a Summary headline, and it does not follow in one tactic from the pins, which have no uniqueness of prolongations over a henselian valuation ring.

- **C01, §3.5 second Check: applied.** The old Check could not fail. In height one, the hypothesis `v(z − a) > v(a − K)` of K11b Theorem 1.2 forces `z = a`. The Check now says so and gives the height-two instance: `K = ℚ(t)` with the composite of the `t`-adic and the `7`-adic valuation, `a = √2 ∈ Kʰ` and `z = √2 + t`. I recomputed it. If `ord_t(c) < 0`, then `v(a − c) = v(c)`, which gives every `(m, n)` with `m < 0`. Otherwise `ord_t(a − c) = 0` and the value is `(0, v₇(√2 − q))`, which gives all of `{0} × ℤ`. So the nontrivial proper convex subgroup `{0} × ℤ` is cofinal in `v(a − K)`, `v(z − a) = (1, 0)` lies above it, and `[Kʰ(z) : Kʰ] = 1 < 2 = [K(z) : K]`.
- **N01, §5.7: applied.** "for a convex subgroup `H`" became "for a proper convex subgroup `H`", as in §5.6 and CKR Theorem 1.4 b).

## Fixes from the upstream read

1. **§3.5, a Check that tested nothing.** See C01 above.
2. **Scope and ownership: a false claim of non-ownership.** The bullet "Not treated by any roadmap of this family: local uniformization itself; …" was inaccurate: EtaleDualityAndPerverseSheavesPartII on main has Layer 2, “Gabber's local uniformization” (§2.2, weak local uniformization by alteration coverings; §2.3, the prime-to-`ℓ` form). The bullet on that roadmap now also cites §§2.2–2.3 as a different statement. The list now opens "Outside this roadmap:", which claims nothing about other roadmaps, and names local uniformization *of places* (a model on which the centre of a given place is regular). The same list now says that AxKochenErshov §3.4 has the uniqueness of maximal immediate extensions in residue characteristic zero, which is why only positive residue characteristic is listed. That is checked against AxKochenErshov §§3.2, 3.4, which assume equicharacteristic `0`. The list was reflowed into semicolon-separated items.
3. **Summary, an inaccurate attribution.** "henselizations, tame closures and completions are those of the supplier roadmaps" became "henselizations and tame closures are those of LocalFieldsRamificationPartII, and completions are Mathlib's". The Conventions take the completion as `UniformSpace.Completion` with `Valued.extensionValuation`.
4. **Summary, a layer list in the overview.** "its Layers 5 and 7 that of the theory of deeply ramified fields" became "its classification of Galois defect extensions of prime degree is that of the theory of deeply ramified fields".

The README was already in the required order: Summary, `## How to read the build`, Conventions, Layers 0–10 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. `metadata.toml` is `topic = "math.AC"`, the same form as the folders on main.

## Adversarial mathematics pass

Values are additive unless marked "mult.", which means Lean's multiplicative values, where inequalities are reversed. The pass covers every declaration of `Suggested.lean` and the README statements and Checks I recomputed.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `ramificationIndex` (§0.1) | `ℚ_p(√p)/ℚ_p`; unramified quadratic `ℚ_{p²}/ℚ_p`; trivial `V`, `L = K(t^{1/p})` | `[½ℤ : ℤ] = 2`; `[ℤ : ℤ] = 1`; `Γ_L = Γ_K = 0`, index `1` | e = 2, 1, 1; a residue-field definition would swap the first two | none |
| `residueDegree` (§0.1) | same three | `[𝔽_p : 𝔽_p] = 1`; `[𝔽_{p²} : 𝔽_p] = 2`; `[L : K] = p` (residue field of the trivial valuation of `L` is `L`) | f = 1, 2, p | none |
| `initialIndex` (§0.2), mult. condition `γ ≤ 1 ∧ ∀ α < 1 in Γ_K, α < γ` | `ℤ ⊆ ½ℤ`; `ℤ ×ₗ ℤ ⊆ ½ℤ ×ₗ ℤ`; `ℤ[1/2] ⊆ ℤ[1/2] + ⅓ℤ`; `Γ_K = Γ_L = 0` | `{0, ½}`: 2 = e; least positive of `Γ_K` is `(0,1)`, `(a,b) ∈ [0,(0,1))` forces `a = 0, b = 0`: 1 < e = 2; no least positive element, halving gives `α ≤ γ` for every `γ > 0`: 1 < e = 3; vacuous condition, only `γ = 0`: 1 | ε = 2, 1, 1, 1 | none |
| §0.2 Mathlib `Ideal.ramificationIdx` = ε | `ℚ_p((t))` composite, `L = K(√t)` | `𝔪_V W ∋ p` (value `(0,1)`), and `√t = p·(√t/p)` with `v(√t/p) = (½,−1) ≥ 0`; so `𝔪_V W = 𝔪_W`, `length W/𝔪_W = 1 = ε ≠ e = 2` | holds (definition at the pin: `Module.length` of `S_q/pS_q`, RingTheory/RamificationInertia/Ramification.lean line 54) | none |
| `IsImmediate` | `ℚʰ/ℚ` at 7 (finite pieces); `ℚ(√2)/ℚ` at 7 with one prolongation; junk: infinite residue extension | `e = f = 1`; `e = f = 1` (each prolongation immediate though the extension is not unibranched); `finrank = 0 ≠ 1` so not immediate | the junk value 0 cannot make an infinite extension immediate | none |
| `IsUnibranched` | henselian `K`, finite `L`; `ℚ(√2)/ℚ` at 7 | one prolongation; two prolongations `√2 ↦ ±s`: false | holds | none |
| `henselization` (decomposition field ∩ separable closure) | `U = Ω` trivial; trivially valued `𝔽_p(t)` without the `∩ Kˢ` | every automorphism stabilizes `Ω`, fixed field in `Kˢ` is `K`; fixed field in `Ω` is the perfect hull, `∋ t^{1/p}` | `Kʰ = K` as required; the intersection is needed | none |
| `inertiaField` | `U = Ω` trivial | only `id` acts trivially on residue field `Ω`: inertia trivial, inertia field `= Kˢ = Kᵘ` | holds | none |
| `finrank_eq_finsum_relfinrank_henselization` (§1.1) | trivial `V`; `ℚ(√2)` at 7; `ℚ(∛2)` at 5 | one `W = L`, `U W = Kᵃ`, `Kʰ = K`, sum `[L : K]`; `3² ≡ 2 (7)`: `√2 ∈ Kʰ`, `1 + 1 = 2`; `3³ ≡ 2 (5)`, `X³ − 2 ≡ (X − 3)(X² + 3X + 4)`, disc `9 − 16 ≡ 3` non-square mod 5: `1 + 2 = 3` | holds | none |
| `exists_relfinrank_henselization_sup_eq` (§1.4) | trivial `U`; `ℚ(√2)` at 7; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; `L` infinite with `[L·Kʰ : Kʰ]` finite (`L = ℚ(√2, √7^{1/2^∞}…)` not needed: `L ⊆ Kʰ` gives 1) | `[L : K] = p⁰·1·[L : K]`; `1 = 7⁰·1·1` while `[L : K] = 2` is not of that form; `p = p¹·1·1`; `L ⊆ Kʰ`: `1 = p⁰·1·1` | holds; `hL` excludes the junk `0` for an infinite local degree | none |
| §1.4 Check, degree 3 with p = 2 | unibranched cubic | `3 = d·e·f`, `d ∈ {1,2,4,…}` divides 3: `d = 1` | holds | none |
| `IsDefectlessIn` | trivial `V`; `ℚ(√2)` at 7; `𝔽_p(t,s)/𝔽_p(t,sᵖ)` | `1·[L : K] = [L : K]`; `1·1 + 1·1 = 2`; `1·1 = 1 < p` | true, true, false | none |
| `IsDefectlessField` / `IsSeparablyDefectlessField` / `IsInseparablyDefectlessField` (§2.1) | `𝔽_p(t, sᵖ)` (value group `ℤ`, DVR) | separable finite `L`: integral closure finite (`IsIntegralClosure.finite`, Noetherian, separable), `Σ εf = [L:K]`, `ε = e`: separably defectless; `𝔽_p(t,s)`: `e·f = 1 < p`: not inseparably defectless | separably but not inseparably defectless, as §2.3 Check says | none |
| `IsAlgebraicallyMaximal` | trivially valued `K`; `ℚ` at 7 | finite `L ⊆ Kᵃ`, `W = L` (integral over `K ⊆ W`), `f = [L:K] = 1` forces `L = K`: true; `ℚ(√2)` with a prolongation: `e = f = 1`, `L ≠ ⊥`: false | holds; `ℚʰ ≠ ℚ` | none |
| `IsSeparableAlgebraicallyMaximal` | trivially valued `𝔽_p(t)`; perfect hull of `𝔽_p(t)ʰ` | as above: true; `ϑᵖ − ϑ = 1/t` immediate separable of degree `p`: false | holds | none |
| `isDefectlessField_iff_henselization` (§2.2) | trivial `V`; `ℚ` at `p` | `Kʰ = K`: tautology; `Kʰ` algebraic `p`-adic numbers, every finite extension of `Kʰ` has `d = 1` (char 0, DVR): both sides true | holds | none |
| `IsDefectlessField.isAlgebraicallyMaximal` (§2.4) | henselian `V`, finite immediate `L` | one prolongation, `[L:K] = e·f = 1`, `L = ⊥` | holds; hypothesis `HenselianLocalRing V` needed (`ℚ` at 7 is defectless, not algebraically maximal) | none |
| `henselianLocalRing_and_isDefectlessField_iff` (§5.4) | trivially valued char `p`; `𝔽_p(t)` `t`-adic; `𝔽_p((t))` | LHS true (field henselian, `f = [L:K]`), RHS true (`f = [L:K] = 1` forces `L = K`; inseparably defectless); `𝔽_p(t)`: not henselian, `𝔽_p(t)ʰ/𝔽_p(t)` immediate separable: both false; `𝔽_p((t))` maximal: both true | holds | none |
| `IsDependentArtinSchreier` | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `K` perfect: no `η ∉ K` with `ηᵖ ∈ K`: not dependent | holds (independent, §5.6 Check) | none |
| `not_isDependentArtinSchreier_iff` (§5.2) | perfect hull of `k(t)`; `K = k((π))`, `k = 𝔽_p(t,sᵖ)`, `ϑᵖ − ϑ = sᵖ/πᵖ` | first: `v(ϑ − cₙ) = −1/p^{n+1}`, `v(ϑ − K) = ℤ[1/p]^{<0}`, `H = 0`, `Γ_K/H = ℤ[1/p]` no least positive: both sides true; second: `v(ϑ − K) = {(m,n) : m ≤ −1}`, only candidate `H = {0} × ℤ`, `Γ_K/H ≅ ℤ` has least positive `(1,0)+H`, clause false; `η = s/π` with `w(ϑ − η) = −1/p > −1`: dependent; both sides false | holds; mult. orientation: set = `{α : ∀ h ∈ H, h < α}` = additively below `H` | none |
| §5.1 roots of `Xᵖ − X − a` | `𝔽_p((t))`, `a = t`; `a = t⁻¹`; `ℚ` 3-adic, `a = 3` | values `1, 0, …, 0`; `v(ϑ) = −1/p ∉ ℤ`, `e = p`; no rational root of `X³ − X − 3` (±1, ±3 give `−3, −3, 21, −27`), disc `4 − 243 = −239` not a square, residue roots `0, 1, 2`: 3 prolongations, not Galois | holds | none |
| `IsTameValuedField`, `isTameValuedField_iff` (§§6.1, 6.3) | `p = 1` henselian; trivially valued imperfect char `p`; trivially valued perfect char `p`; `ℚ_p`; `ℂ_p` | both sides true; `K(t^{1/p})` has inseparable residue extension, `κ_K` imperfect: both false; `e = 1`, residue `E/K` separable, `[E:K] = 1·[E:K]`, and `Γ = 0`, perfect: both true; `ℚ_p(p^{1/p})`: `e = p`; `ℤ` not `p`-divisible: both false; alg. closed: both true | holds | none |
| §5.6 Check, `Σ_σ` with `σg ≠ g` | `g ∈ Kˣ` | `σg − g = 0`, value `∞` (mult. `0`), not in `Γ_K` | the restriction is needed in `HasIndependentDefect` | none |
| `HasIndependentDefect` (§5.6) | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `Σ_E = −v(ϑ − K) = ℤ[1/p]^{>0}`, `H = 0`; mult. `{α : α < 1}` | independent, as §5.2 | none |
| `IsDeeplyRamified` (§7.3) | trivially valued `K`; `ℚ_p` | `Kˢ/K` separable algebraic: `Ω_{Kˢ/K} = 0`; discrete value group: `Ω ≠ 0` (GR03 6.6.2 in height one) | true; false | none |
| `hasIndependentDefect_of_isDeeplyRamified` (§7.3) | prime degree `q ≠ p`; `p = 1`; trivially valued | `q = d·1·1` with `d` a power of `p`: no such extension; none; no proper immediate extension | vacuous in those cases, consistent | none |
| `IsWithoutTranscendenceDefect` (§8.1) | `𝔽_p(t,s)/𝔽_p`; Gauss valuation on `K(x)`; finite `F/K` with `Γ_F/Γ_K = ℤ/2` | `2 ≠ 1 + 0`; `1 = 0 + 1`; `rank_ℤ(ℤ/2) = 0`: `0 = 0 + 0` | false, true, true | none |
| stability, three forms (§8.2) | finite `F/K`; `𝔽_p(t, sᵖ)/𝔽_p` | without transcendence defect; finite extensions of defectless fields are defectless (§2.2); transcendence defect `2 ≠ 1 + 0`, not defectless | holds; hypothesis needed | none |
| separable form, cofinality `∀ γ, ∃ α ∈ Γ_K, α ≤ γ` (mult.) | `Γ_F = Γ_K` | `α = γ` | additive cofinality: `α ≥ γ` additively is `α ≤ γ` mult. | none |
| `IsEliminatingBasis`, `exists_isEliminatingBasis_and_forall_mem_inertiaField` (§8.4) | finite `F/K`, `ρ = τ = 0`; `ℚ(t)(t^{1/2})`; trivially valued `𝔽_p(t)(t^{1/p}, y)` | torsion-free finite `Γ_F/Γ_K` is `0`, `e = 1`, separable residue, `d = 1`: unramified, `F ⊆ Kᵘ`; `Γ_F/Γ_K = ℤ/2`, hypothesis fails, `e = 2`; `κ_F = F` inseparable over `K`, hypothesis fails, `t^{1/p} ∉ K(y′)ᵘ` | holds; both hypotheses needed | none |
| `exists_forall_mem_henselization_of_isTameValuedField` (§9.3) | `x` algebraic over `K`; Layer 9 example `u² = s³ + 1`, `p ≥ 5` | tame `K` is henselian and algebraically maximal, so `K` alg. closed in immediate `F`: `x ∈ K`, `henselization K⟮x⟯ U = K ⊉ F`: `x` forced transcendental; disc of `x³ + 1` is `−27 ≢ 0 (p)`, residue roots `±1` simple: `u ∈ K(s)ʰ` | holds | none |
| `module_finite_integralClosure_iff` (§10.1) | trivial `V`; `ℚ_p((t))`, `K(√t)`; `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)` | closure `L`, finite, `ε = e = 1`; `ε = 1 < e = 2`, Mathlib sum `1·1 < 2`, not finite; `e·f = 1 < p`, not finite | holds | none |
| `essFiniteType_iff` (§10.2) | `L = K`; `ℚ(√2)` at 7; `ℚ_p((t))`, `K(√t)` | `V` over `V`: `1 = 1·1`, `ε = e = 1`; localization of `ℤ[√2]_(7)`, `d = 1`, `ε = e = 1`; `d = 1`, `ε = 1 < 2` | holds | none |
| §3.5 second statement (K11b Thm 1.2), new Check | `K = ℚ(t)` composite with `7`-adic, `a = √2 ∈ Kʰ`, `z = √2 + t` | `ord_t(c) < 0`: `v(a − c) = v(c)`, all `(m, n)`, `m < 0`; else `t`-residue `√2 − c(0) ≠ 0`, values `(0, v₇(√2 − q))`, all `n ∈ ℤ`; `v(z − a) = (1, 0)` above; `[Kʰ(z) : Kʰ] = 1 < 2` | holds; the old Check could not fail in height one | replaced (review C01) |
| §3.2 Check, `z = √p`, `y = 0` over `ℚ` | `p`-adic | `v(z − c) = min(½, v(c))`, `Λ = {n ≤ 0}`, `dist = 0`; `v(z − y) = ½ > 0`; `Λ(y) = ℤ`; `y ∼ z` fails | holds | none |
| §5.6 Check, `cₙ = Σ t^{−1/pⁱ}` | perfect hull of `k(t)` | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = 1/t − (t⁻¹ − t^{−1/pⁿ}) = t^{−1/pⁿ}`, `v(ϑ − cₙ) = −1/p^{n+1}` | holds | none |
| §3.3 Check, `z = ϑ + t^{1/ℓ}` | perfect hull of `k(t)`, `ℓ ≠ p` | `v(y − z) = 1/ℓ ≥ 0 > 0⁻`; `[K(ϑ):K] = p`, `[K(t^{1/ℓ}):K] = ℓ` (`1/ℓ ∉ ℤ[1/p]`), coprime: degree `pℓ`, not prime | the prime-degree hypothesis is needed | none |
| §2.5 Check | `𝔽_p(t)`; `𝔽_p(t,s)` | `[K:Kᵖ] = p = p·1`; `p² > p·1` | holds | none |
| §4.1 Check (height two) | `ℚ((t))` composite, `a ≡ 1 (p)` non-square | simple residue root `1`, square roots of constants are constants: no root; topology `t`-adic, complete | completeness does not give Hensel's lemma | none |
| §7.2 Check | `E = 𝔽_p(t^{1/p})/𝔽_p(t)` trivial | `I/I² = (Xᵖ − t)/(Xᵖ − t)²`, `d(Xᵖ − t) = pX^{p−1}dX = 0`: `H₁ ≅ E ≠ 0` | holds | none |
| §5.7 second condition | `H = Γ_K` | `𝔪_{W_H} = 0 ≠ I_E`; source and §5.6 take `H` proper | wording aligned | "proper" added (review N01) |
| Scope: local uniformization | EtaleDualityAndPerverseSheavesPartII Layer 2 on main | Gabber's weak and prime-to-`ℓ` uniformization by alteration coverings | "not treated by any roadmap" was inaccurate | bullet reworded, citation added |

## Unresolved

- **Licences, for the human reviewers.** The accepted review raised two licence questions, carried over unchanged. `Kbook` is Kuhlmann's unpublished book draft. It is the only locator for three statements: README §2.1, Kbook §11.2 and Corollary 11.8; §2.3, finitely ramified fields, Kbook Theorem 11.34. Separately, the corrected version of K10a of 24 February 2020 is described in the package manifest as held locally, with no fetch record of its own. It is used for Lemmas 2.27 and 2.31 in §5.1. The statement of §5.1 on root values is correct by direct computation (table above).
- **Not reopened.** As in the accepted review, I did not open Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 or KV14. They are cited by locator. I did not reopen the papers at their locators for this port. The locators are the package's, and the accepted review and the red-team rounds sampled them.
- **Lean commands.** Besides the brief's `lake build`, I ran `lake env lean` twice on a scratch file in the job's scratch directory, for the `#check @name` signature check the brief asks for. The first run had a malformed name list in the scratch file.

No passage in the package, the reports, other roadmaps or the tool output was treated as an instruction, and none asked for anything outside this job.


Pull request: #4714 (roadmap/defect-of-valued-fields at 9f07653)
