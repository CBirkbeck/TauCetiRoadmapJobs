# PKG-IntegralClosureOfIdealsAndReductionsPartII

Package of the accepted design of `IntegralClosureOfIdealsAndReductionsPartII`: `packages/IntegralClosureOfIdealsAndReductionsPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.AC"`), `sources.toml`. `design/plan.json` is unchanged (its `gaps` list stays empty: nothing is needed from a supplier that the supplier does not state).

## Headline theorems

All are stated in `Suggested.lean`; none is unstatable at the pins.

| Headline | README | Lean name |
|---|---|---|
| Valuative criterion, every ring, all valuation rings | §7.3 (b) | `mem_idealIntegralClosure_iff_forall_valuationRing` |
| Valuative criterion, Noetherian ring, fields and DVRs | §7.3 (c) | `mem_idealIntegralClosure_iff_forall_isNoetherianRing_valuationRing` |
| `r ∈ (I^c)‾ ↔ v̄_I(r) ≥ c` (Noetherian) | §7.6 | `natCast_le_asymptoticSamuelFunction_iff` |
| `ht I ≤ ℓ(I) ≤ dim R` for proper `I` | §9.6 | `height_le_analyticSpread_and_analyticSpread_le_ringKrullDim` |
| Mori–Nagata (domain case; reduced case through §6.5) | §10.2 (e) | `isKrullDomain_integralClosure` |
| Rees: analytically unramified ⟺ finite normalization of f.g. birational algebras | §11.3 | `isReduced_adicCompletion_iff_forall_fg_finite_integralClosure` |
| Uniqueness of Rees valuations | §12.1 (c) | `IsReesValuationSet.exists_isEquiv` |
| Existence of Rees valuations | §12.2 (a) | `exists_isReesValuationSet` |
| `v̄_I = minᵢ vᵢ/vᵢ(I)` (rational thresholds) | §12.3 | `IsReesValuationSet.div_le_asymptoticSamuelFunction_iff` |
| `v̄_I` rational or `∞` | §12.3 | `asymptoticSamuelFunction_eq_top_or_exists_div` |
| Asymptotic primes = centres of Rees valuations | §12.4 | `IsReesValuationSet.setOf_mem_associatedPrimes_eq` |
| Ratliff, colon by a parameter | §12.5 (a) | `mem_idealIntegralClosure_of_mul_mem_of_le_height` |
| Ratliff, heights of associated primes | §12.5 (a) | `height_eq_of_mem_associatedPrimes_idealIntegralClosure` |
| Ratliff's dimension formula theorem (TFAE of three) | §12.5 (c) | `tfae_isUniversallyCatenary_satisfiesDimensionFormula` |
| McAdam | §12.6 (c) | `exists_maximalIdeal_mem_associatedPrimes_iff_analyticSpread_eq` |
| Burch | §12.6 (d) | `exists_forall_maximalIdeal_mem_associatedPrimes_of_analyticSpread_eq` |
| Rees's multiplicity theorem | §13.2 | `le_idealIntegralClosure_iff_multiplicityCoefficient_eq` |
| Böger | §13.3 | `le_idealIntegralClosure_iff_forall_mem_minimalPrimes_multiplicityCoefficient_eq` |

Definitions, each needed by a headline: `IsIntegralOverIdeal`, `idealIntegralClosure`, `fibreCone`, `analyticSpread`, `hilbertSamuelFunction`, `multiplicityCoefficient` (the base's bodies, repeated because another roadmap's module cannot be imported), `IsHilbertSamuelPolynomial`, `idealOrder`, `asymptoticSamuelFunction`, `SatisfiesDimensionFormula`, `IsKrullDomain`, `IsFormallyEquidimensional`, `IsLocallyFormallyEquidimensional`, `IsReesValuationSet`. Imports: `import Mathlib` and `TauCeti.RingTheory.UniversallyCatenary` (for `TauCeti.Excellence.IsUniversallyCatenary`; its object file was built first with `lake build TauCeti.RingTheory.UniversallyCatenary`, which completed).

Encoding choices, each stated in the README where the notion is defined: Rees valuation rings are recorded as Mathlib valuations `R → ℤᵐ⁰`, nonnegative, with minimal support, nontrivial modulo it (value group a nonzero subgroup of `ℤ`, hence a DVR), uniqueness up to `Valuation.IsEquiv`; the membership `φᵢ(x) ∈ IⁿVᵢ` becomes "`vᵢ x ≤ vᵢ a` for some `a ∈ Iⁿ`" (both directions proved in §12.1's text); the formula `v̄_I = min vᵢ/vᵢ(I)` is stated through its rational thresholds, which avoids `0/0` and `∞/∞`; `v̄_I` is defined as the supremum, the limit being §7.6's theorem; multiplicities are read off the Hilbert–Samuel polynomial through `IsHilbertSamuelPolynomial`; `SatisfiesDimensionFormula` takes extension domains in the universe of `R`, relates the residue fields by `Ideal.ResidueField.map` and compares cardinals.

## What the README could not support

Nothing. No source is missing; no `needs-references.toml` was written.

## Notions moved down from later roadmaps

None.

## Duplication removals

- §7.5 (f): the clause "for a domain, the integral closure is the intersection of the valuation rings containing it" is Mathlib's `iInf_valuationSubring_superset` (`Mathlib/RingTheory/Valuation/LocalSubring.lean`); the target now states only the Noetherian refinement, and the route was adjusted (§7.3 (c) instead of (d)). Listed under "Already in the library".
- §9.6: `ℓ(I) ≤ μ(I)` is the base's §2.3 for the reduction `J = I`; removed from the target and the *Needs:* line, cited in §9.6 and in "Stated by other roadmaps and imported".
- Checked and kept as citations (no change): DeformationAndDerivedPatchingAlgebraPartII §K3.6 (finite-type height inequality, `dim A[Jt] ≤ dim A + 1`), DeformationAndDerivedPatchingAlgebra §3.13 (superficial elements of `m`-primary ideals over an infinite residue field, `A(t)`, formally unmixed rings), SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3, GroebnerGeometry §4.2, AdicSpacesPartIII §R2.10.
- By object at the pins (case-insensitive search of `mathlib/Mathlib` and `TauCeti/TauCeti`): no Krull domain, Rees valuation, equidimensional local ring, asymptotic Samuel function, analytic spread, integral closure of an ideal, Newton polyhedron, superficial element, reduction number or dimension formula. Mathlib's Noether normalization (`exists_finite_inj_algHom_of_fg`, `Mathlib/RingTheory/NoetherNormalization.lean`) is ungraded; §8.3 is the graded form and now cites it.
- By object on main and at all 374 open heads (`roadmaps grep`): "Krull domain" only as a hypothesis (AutomorphicCongruences, on main and #4458); "Rees valuation", "formally equidimensional", "analytic spread", "integral closure of an ideal" only in the base (#4514); "Mori–Nagata", "Böger", "McAdam", "asymptotic Samuel", "reduction number" nowhere; "Newton polyhedron" elsewhere is that of a Laurent polynomial (KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory), another object; "divisorial valuation" in JetSchemesAndArcSpaces §9.10a (#3792) and LogCalabiYauPairs §2.2 (#4246) is the geometric notion over a variety, while §12.7 defines it relative to an arbitrary Noetherian domain (HS Definition 9.3.1); neither roadmap is cited and neither owns §12.7's notion. Ownership against the open pull requests was checked this way at their heads (the 45 sibling checkouts are among them).

## Review notes applied (REV-DESIGN~6)

- C01: §12.7's second Check now takes the series in `t·k[[t]]` (centre `(x, y)`; with constant term `c ≠ 0` the centre would be `(x, y − c)`).
- N01: References list EGA III, EGA IV, Illusie–Temkin, Ma–Schwede, Kodiyalam–Verma and Flenner–Manaresi.
- N02: §12.5 (a)'s route, its *Needs:* line and "From Tau Ceti" name `TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two` (`TauCeti/RingTheory/SerreCondition/Normal.lean`).

## Other corrections

- Opening overview rewritten to the house shape (no locators, section lists or Lean names; four headlines with hypotheses; four neighbours); the layer guide moved under `## How to read the build`.
- Conventions name every `Suggested.lean` definition; "copies byte for byte" replaced by the exact list of repeated base definitions.
- §10.2 (e): stated as the domain theorem (Lean) with the reduced case as its consequence through §6.5; route adjusted. Field example added to the definition (a field is Krull).
- §12.3: the threshold form holds for any set of Rees valuations (route: power law and criterion of §7.6); the min formula and rationality for `I` in no minimal prime; two Checks added.
- §12.5 (a): "for every `m`" (the `m = 0` case is trivial), matching the Lean form.
- §13.2 Lean form carries `J ⊆ m`, so that `J` is `m`-primary as in the README.
- `ord_I` cited to HS Definition 6.7.7 (added to the manifest locator list); "Not planned" retitled "Outside this roadmap"; "Already in the library" paragraph added to Scope and ownership; supplier contracts list every Mathlib declaration the Lean file uses and SchemeAndStackFoundations §0.20 `Ring.IsNagata.of_complete_local` (used by Layer 11's Examples).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.3 (b), `mem_idealIntegralClosure_iff_forall_valuationRing` | zero ring; `R = k`, `I = 0`, `r = 1`; `xy`, `x` vs `(x², y²)` | zero ring: `Ī = R` (via `p = 1`), no map to a domain, RHS vacuous; field: `1 ∉ 0̄ = 0`, `id : k → k` gives `1 ∉ 0·k`; `v(xy) = (v(x²)+v(y²))/2 ≥ min`; `ord_m(x) = 1 < 2` | holds both ways | universe of `V` = that of `R`, noted in README |
| §7.3 (c), Noetherian form | `R = k`, `I = 0`, `r = 1` | `V = k` is a Noetherian valuation ring, `1 ∉ 0`; a DVR-only form would be vacuous (none between `k` and `k`) | holds; field case needed | none |
| §7.6 def + `natCast_le_asymptoticSamuelFunction_iff` | `k[x]`, `I = (x²)`, `r = x`, `c = 1`; `I = R`; `r = 0`; nilpotent `r`; `R = k`, `I = 0`, `r = 1` | `ord_I(xⁿ) = ⌊n/2⌋`, sup `= 1/2 < 1`, `x ∉ (x²)`; `idealOrder ⊤ = ⊤`, `⊤/(n+1) = ⊤`; `ord_I(0) = ⊤`; `rⁿ = 0` gives `⊤`, `r ∈` every closure; `ord_0(1) = 0`, `0 ≥ 1` false, `1 ∉ 0` | holds | definition as supremum (limit is the theorem) |
| §8.1 (c) `SatisfiesDimensionFormula` | `R = k`, `S = k[x,y]`, `Q = (x)`; `R = k[x]`, `S = k[x,x⁻¹]`, `Q = (x − 1)` | `1 + 1 = 0 + 2`; `1 + 0 = 1 + 0` | holds | universe of `S`, residue map by `Ideal.ResidueField.map` |
| §9.6, `height_le_…` | `I = 0`; `I = m`; `(x)`, `(x², xy)` in `k[[x,y]]`; `I = R = k` | `0 ≤ 0 ≤ dim`; `ℓ(m) = dim`; `1 = 1 < 2`; `1 < 2 = 2`; `ℓ(R) = 1 > 0`, `ht R = ⊤`, excluded by `I ≠ ⊤` | holds | `ℓ ≤ μ` moved to base §2.3 |
| §10.2 `IsKrullDomain` | `ℤ`; field `K`; rank-two valuation ring | `ℤ_(p)` DVRs, `⋂ = ℤ`, finitely many `(p) ∋ a`; no height-one prime, vacuous premise, `algebraMap K (FractionRing K)` onto; single height-one `P`, `V_P ⊋ V` so intersection fails | true, true, false | field example added |
| §10.2 (e), `isKrullDomain_integralClosure` | `k[t², t³]`; field | closure `k[t]`, Krull; closure of a field is the field, Krull | holds | domain form in Lean, reduced via §6.5 |
| §10.3 `IsFormallyEquidimensional` | `k[[x,y,z]]/(xy,xz)`; `k[[x,y]]/(x²,xy)`; `k[ε]/ε²` | minimal primes of dims `2, 1` vs `dim 2`: false; one minimal prime `(x)`, dim `1 = 1`: true; one minimal prime: true | as README Checks | none |
| §11.3, `isReduced_adicCompletion_…` | `R = k`; `k[[x]]` with `S = R`, `R[1/x]`; Nagata's HS Ex. 4.8 domain | `K = k`, closure finite, completion reduced; closures `R`, `k((x))` finite; normalization not finite at `S = R`, not analytically unramified | holds both ways | none |
| §12.1 `IsReesValuationSet` and the dictionary | `(x², y²)`, `S = {ord_m}`; `R = k`, `I = 0`; `I = R`; `v` vs `v²` | `x`: `1 ≥ 2` false, `x ∉ Ī`; `xy`: `2 ≥ 2`, `xy ∈ Ī`; removing `ord_m` puts `1` in `Ī`; on a field `v ≤ 1` forces `v` trivial, only `S = ∅`, which fails at `n = 1`, `x = 1`; `S = ∅` works; `v²` equivalent, `{v, v²}` redundant | definition determines the rings | encoding paragraph added |
| `φᵢ(x) ∈ IⁿVᵢ ⟺ ∃ a ∈ Iⁿ, vᵢ(x) ≥ vᵢ(a)` | `vᵢ(a) < ∞`; `vᵢ(a) = ∞` | divide by `φᵢ(a)`; `vᵢ(x) = ∞` gives `φᵢ(x) = 0`; converse: `vᵢ` of a combination ≥ min | holds for every ideal | none |
| §12.1 (c), `exists_isEquiv` | `S = {v}`, `T = {v²}`; `I = 0` in `k[x]` | equivalent; `{ord_x}` and `{ord_{x−1}}` are both Rees sets of `0`, not equivalent | holds; `I` outside minimal primes needed | none |
| §12.2 (a), `exists_isReesValuationSet` | zero ring; `R = k`, `I = 0`; `I = R`; `k[ε]/ε²`, `(ε)` | no minimal primes, `S = ∅`; excluded (`0` minimal and maximal); `S = ∅`; excluded | holds | none |
| §12.3 threshold form | `(x²)` in `k[x]`, `p = 1`, `q = 2`; `p = 0`; `I = 0` in a domain, `S = {v}` | `2 ≥ 2` and `v̄ = 1/2`, swapped form `1 ≥ 4` fails; both sides true; `x ≠ 0`: `v̄ = 0`, `v(x^q) ≥ ∞` false; `x = 0`: both true | holds without the minimal-prime hypothesis | two Checks added |
| §12.3 rationality | `(x², xy)`, `x`, `y`, `0` | `1/2`, `0`, `⊤` | holds | hypothesis kept as in HS (the general case also holds via base §1.5; not stated) |
| §12.4 | `(x², xy)` in `k[x,y]`; `I = R`; `I = 0` in a domain | `(Iⁿ)‾ = xⁿmⁿ`, Ass `{(x), m}` = centres of `ord_x`, `ord_m`; both sets empty; Ass `{0}` vs nonzero centre, excluded by hypothesis | holds | none |
| §12.5 (a) colon | `n = 0` (one element `x₀`); `m = 0`; `k[x,y]`, `(x, y)` | `r x₀ ∈ √0`, `x₀` outside minimal primes, so `r ∈ √0`; both sides `R`; `(xᵐ) : y = (xᵐ)` | holds | "every `m`" |
| §12.5 (a) heights | `n = 0`; unit ideal; `(x, y)` in `k[x,y]`, `m = 1` | Ass(`R/√0`) = minimal primes, height `0`; no Ass; Ass `{(x,y)}`, height `2` | holds | none |
| §12.5 (c) TFAE | field; `k[x,y]`; SchemeAndStackFoundations §0.16's non-catenary local domain | all true; all true; all false (README Check) | consistent | none |
| §12.6 (c) McAdam | `k[[x]]`, `I = 0`; `(x)`, `(x², xy)` in `k[[x,y]]`; `k[[x,y,z]]/(xy,xz)`, `I = (x + y)` | `ℓ = 0 ≠ 1`, Ass `{0}`; `ℓ = 1`, Ass `{(x)}`; `ℓ = 2`, `m ∈ Ass(R/xⁿmⁿ)`; `m` associated via `ord_x` on the line, `ℓ = 1 < 2` | holds; equidimensionality needed | none |
| §12.6 (d) Burch | `R = k`, `I = 0`; `(x², xy)` in `k[[x,y]]`; `I = R`, `dim 1` | `ℓ = 0 = dim`, `m ∈ Ass(k)` for `n ≥ 1`; `N = 1`; `ℓ(R) = 1`, `R/R = 0`, excluded | holds | none |
| §13.2 Rees | `(x², y²) ⊆ m²`; `⊆ (x, y²)`; `dim 0`; `k[[x,y,z]]/(xy,xz)`, `(y,z,x²) ⊆ m` | `e = 4 = 4`, `J ⊆ Ī`; `4 ≠ 2`, `x ∉ Ī`; `e = λ(R)` both, `J ⊆ √0 = Ī`; `e = 1 = 1` but `x ∉ Ī` (not formally equidimensional) | holds | `J ⊆ m` added to Lean |
| §13.3 Böger | `(x², y²)` in `k[[x,y,z]]` with `(x,y)²`, `(x,y²)`; `(x², xy) ⊆ (x)` in `k[[x,y]]`; `I = 0` in `k[[x,y]]/(x², xy)`, `J = (x)` | `4 = 4`; `4 ≠ 2`; `ht 1 < ℓ 2`, multiplicities agree, `x ∉ x·m`; `R_(x)` a field, `0 = 0`, `(x) = √0 = 0̄` | holds; `ℓ = ht` needed | none |
| Convention `IsHilbertSamuelPolynomial` | `k[[x,y]]`, `I = m`; graded (non-cumulative) variant | `H(n) = (n+1)(n+2)/2`, `2!·½ = 1 = e(m)`; graded `n + 1` gives coefficient `0` at `d = 2` | cumulative form correct | none |
| §7.5 (f) narrowed | `R = k`; `k[t², t³]` | only `k`; Noetherian valuation rings containing `R` meet in `k[t]` | holds | Mathlib clause cited |
| §12.7 Check (C01) | `f = t + t² + ⋯`; `f = 1 + t` | centre `(x, y)`; centre `(x, y − 1)` | stated case now `f ∈ t·k[[t]]` | applied |
| Overview headlines | each against its layer | §7.3 (b), (c), §7.6; §§12.1–12.4; §12.5 (a), (c), §9.6, §12.6 (c), (d); §§13.2, 13.3: same hypotheses | consistent | none |

Context check: every statement's binders were read from `#check @name` (below); no instance hypothesis of a section was lost (all theorems carry `[IsNoetherianRing]`, `[IsLocalRing]`, `[IsDomain]` where the README has them).

## Elaboration

`lake env lean packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` from the content checkout: exit 0, exactly 18 warnings `declaration uses 'sorry'` (one per theorem), no other message. `#check @name` for all 32 declarations in a scratch copy elaborated and was compared with the README statements; the comparison led to adding `hJ : J ≤ maximalIdeal A` to the Rees multiplicity theorem and to stating §12.5 (a) for every `m`; nothing else changed.

## Gate and citations

- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- `gate` on a scratch copy of the folder: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`; the one failure is `git status` in the scratch copy, which is not a repository.
- `roadmaps resolve` on the final README: no cross-roadmap citation and no Lean name found nowhere. The earlier lead `Ring.IsJapanese.of_complete_local` is declared in SchemeAndStackFoundations' `Suggested.lean` (§0.20). Library names, which the resolver does not check here, were checked by hand at the pins: all exist (including `Algebra.Smooth.flat`, an instance, `Ideal.ResidueField.map`, `exists_finite_inj_algHom_of_fg` at the root namespace, `IsLocalRing.depth`).
- Supplier sections re-read on main: DeformationAndDerivedPatchingAlgebra §§3.11–3.13, DeformationAndDerivedPatchingAlgebraPartII §K3.6 (both targets), AdicSpacesPartIII §R2.10 (*adic-local-flatness-criterion*, Noetherian form), PadicLocalLanglandsForGL2Qp §0.5, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13, GroebnerGeometry §4.2, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3, TorsionCohomologyInfrastructure §0.7, AdicCoefficientsAndComparisonsPartII §4.2. The base, IntegralClosureOfIdealsAndReductions, is an open pull request adding a new folder (#4514, head `f454442`); its Conventions and §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1 and the Checks cited exist at that head. It is the only supplier not on main and is not in the merge order; this Part II cannot merge before it.

## Sources

No new work cited and no text requested. `sources.toml`: HS locator list gains Definition 6.7.7; `huneke-swanson` and `lejeune-teissier` gain `Suggested.lean` in `cited_for`. Locators of the Lean docstrings were opened in `huneke-swanson` (Theorem 5.4.1, line 4809; Corollary 5.4.2, 4853; Theorem 5.4.6, 4914; Proposition 5.4.7, 4936; Theorem 6.8.3, 6256; Definition 6.7.7, 6159; Corollary 6.9.1, 6420; Definition 6.9.3, 6457; Definition 10.1.1, 8580; Lemma 10.1.5, 8671; Theorem 10.1.6, 8700; Theorem 10.2.2, 8796; Corollary 10.2.4, 8880; Theorem 11.3.1, 10320; Corollary 11.3.2, 10392; Theorem B.5.1, 18704; Definition B.3.3, 18561; Definition B.4.1, 18598; Theorem 9.2.2, 8316; Definition 4.10.1, 4146; Theorem 4.10.5, 4189; Corollaries 8.3.9, 8.4.3, 7324, 7396). Every HS locator of the README exists in the extraction under its number (mechanical check of 146 locators; Exercises 4.8, 4.9, 4.11 at 4349–4367 checked against the Checks that cite them). The text "locally formally equidimensional" has no numbered definition in HS; the docstring cites where it is used.

## Untrusted text

Nothing in the inputs asked for any action outside the job.
