<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26745#issuecomment-7491694770 -->
Red team round 1 pass a (claude) of 5db2460

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources (K10a, K10b, K11b, K16, K19, KR23, CKR, KN, RS), none shared beyond lists of hypotheses that the mathematics fixes (longest common run 11 words, the fourth condition of K16 Theorem 3.2); largest share K10a, 76 of 319 source mentions; contents compared with K10a (its sections 2.1–2.4, 3, 4.1–4.3, 5, 6 against Layers 1, 3, 2.5, 5.1–5.4, 5.5, 3.4, which differ in order, grouping and scope): independent; no table, figure or list of examples taken over.

**Research link:** The headline targets are the published theorems of Kuhlmann (2010, 2016, 2019), Knaf–Kuhlmann (2005, 2009), Kuhlmann–Rzepka (2023), Cutkosky–Kuhlmann–Rzepka (2025), Cutkosky–Novacoski (2021) and Datta (2023), used for local uniformization in positive and mixed characteristic and for deeply ramified fields; this rests on the README summary and on K10b §1, KK05, KR23 §1 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and one format note, neither blocking.

## C01 — Kuhlmann's open problem (HR) is in Section 5 of K11, not Section 7

In the second Check of §9.3 (`packages/DefectOfValuedFields/README.md`, line 1581) the open problem
(HR) is located at "K11 §7". A reader who opens Section 7 of K11 ("Two languages") finds nothing
about henselian rationality. In the arXiv version the README cites (arXiv:1004.2135), the problem
is stated in Section 5 ("Two theorems"), directly after the discussion of the henselian
rationality theorem, which is Theorem 5.10 there (K11 line 1389; Section 5 runs from K11 line 1089
to line 1455, where Section 6 begins). The smallest change: write "K11 §5, after Theorem 5.10".
The statement of the Check itself (that the replacement of "tame" by "henselian and perfect" is
open and is not a target) agrees with the source.

## N01 — The module docstring says every headline is stated and then names one that is not

`packages/DefectOfValuedFields/Suggested.lean`, lines 50–53: "Every headline theorem of the README
is statable at the pins and is stated here", followed by the sentence that the formula
`[L : K] = Σ dᵢeᵢfᵢ` is not restated. The omission is justified (given Ostrowski's lemma at each
prolongation, the formula is the dimension count of the tensor decomposition of
LocalFieldsRamificationPartII §1.4, so a restatement would be a one-step corollary of a supplier's
theorem); the first sentence would read more accurately as "every headline theorem except the
summed form of Ostrowski's formula".

## Verified sound

Counts: every declaration of `Suggested.lean` read (21 definitions, one anonymous instance and 14
theorems; the 14 theorems carry `sorry` in their proofs and no definition does); 47 README targets read in full (Layers 0
to 10, every Check and example); about 200 source locators opened in 18 cached texts (listed
below); 102 Check bullets read, those stating a computation recomputed (values in the tables below) and
those pointing to a source's example matched to that source; 14 supplier roadmaps resolved on main
(every cited section opened); 45 pinned library names checked.

**Dependency check.** Output of the direction check for this roadmap:

    depcheck: 49 roadmaps, 217 edges, 0 problem(s)

No UPWARD or CYCLE line. All fourteen roadmaps named as suppliers or comparisons
(LocalFieldsRamificationPartII, AxKochenErshov, RigidAnalyticGeometry,
ClassicalAdicEtaleCohomology, PadicallyClosedFields, PerfectoidSpaces, DerivedModuleAlgebra,
PadicDifferentialEquationsAndRigidCohomology, AdicCoefficientsAndComparisonsPartII,
EtaleCohomologyFoundations, K2SymbolsBrauer, AbhyankarLemma, FunctionFieldArithmetic,
EtaleDualityAndPerverseSheavesPartII) are on main; none is on the list of roadmaps never to be
cited. No supplier gap is declared (`design/plan.json` has `gaps: []`) and none is needed: every
cited section exists with the content cited.

**Policy.** The pull request changes only the package folder. No `set_option`, no `lemma`, no
pull-request number, process narrative, machine path or extraction line number in the README or
the Lean file; single `import Mathlib` plus one existing Tau Ceti module
(`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`); no sorry'd data; no `variable` block (every
declaration carries its own binders, so no section binder can be lost; I compared the
signatures as written with the README statements and found the instance
arguments `[HenselianLocalRing V]`, `[Fact p.Prime]`, `[CharP K p]`, `[IsGalois K L]`,
`[FiniteDimensional K L]` present where the README needs them; I ran no Lean).

**Supplier citations opened (all agree with the use made of them).**
LocalFieldsRamificationPartII Conventions, §1.1 (prolongations as maximal ideals of the
normalization), §1.3 (henselization immediate, separable algebraic), §1.4 (tensor decomposition,
inseparable `L` included), §1.5, §2.1 (étale criterion), §2.2 (tower, `Gal(Kˢ/Kᵗ)` pro-`p`, fixed
fields taken in `Kˢ`), §2.4 (finite tame = `p ∤ e`, separable residue, `[L:K] = e·f` over a
henselian base), §2.5 (henselian extension = one prolongation = disjoint from `Kʰ`), §2.6 (purely
wild over a henselian base), §2.7 (`IsTameField`, `IsSeparablyTameField`, no henselian
hypothesis), §2.8 (`Lʰ = L·Kʰ`, `Lᵗ = L·Kᵗ`), §3.2, §3.5 (`Kᵃ = P·Kᵗ`), §4.1
(`isKrasner_of_henselianLocalRing` in height one; continuity of roots for every valued field),
§§5.1–5.3 (`algebraicIndependent_of_valuation_independent`, Abhyankar inequality, finite height).
AxKochenErshov Conventions (finitely ramified), Layer 1 (`f·e ≤ [L:K]`, value group of `Kᵃ`),
§§2.1–2.3, §3.5 Checks (the perfect hull of `k(t)`; it cites the same example by its journal
number 4.16, consistent with the README's note that the journal numbering is one lower), §5.6.
RigidAnalyticGeometry §8.2 step (iii). ClassicalAdicEtaleCohomology §5.3 (tame quotient through
`Γ ⊗ ℤ_(p′)/Γ`; Gauss valuation). PadicallyClosedFields §§0.1–0.3 (the initial index there is the
index of the parts of the value groups inside the convex subgroup generated by `|p|`; with a least
positive element `π` of `Γ_K` this is `#{γ ∈ Γ_L : 0 ≤ γ < π}`, the `ε` of §0.2).
PerfectoidSpaces §§P0.3, P0.10–P0.12, P0.19–P0.20; DerivedModuleAlgebra §0.4;
PadicDifferentialEquationsAndRigidCohomology §RD.0.47; AdicCoefficientsAndComparisonsPartII §5.2a
(stability = every finite extension defectless; `k° = p·k° + (k°)ᵖ`; the Check on `𝔽₂((t))`);
EtaleCohomologyFoundations §F.0.A1; K2SymbolsBrauer §10.27; AbhyankarLemma §0.1;
FunctionFieldArithmetic §3.1; EtaleDualityAndPerverseSheavesPartII §1.3.

**Ownership.** Searched by object (defect, defectless, deeply ramified, algebraically maximal,
initial index, transcendence defect, valuation basis, henselian rationality, roughly tame,
inertial generation) in every roadmap on main, in the open roadmap folders whose heads were
available, and in the pinned Mathlib and Tau Ceti. No second owner: the other roadmaps use
"defectless" and "deeply ramified" as hypotheses in special settings, which §§2.6, 7.3 and 10.3
compare and do not restate. The pinned libraries contain none of these declarations (Tau Ceti's
`inertiaField` of a place of a function field in a finite Galois extension is a different object
from the absolute inertia field here).

**Pinned declarations.** Opened at the pins: `Ideal.ramificationIdx` is the length of
`S_q/(q ∩ R)S_q` (`Mathlib/RingTheory/RamificationInertia/Ramification.lean`), as §0.2 says, and
`Ideal.sum_ramification_inertia_eq_finrank` holds for a finite flat algebra over a domain;
`Algebra.IsTranscendentalSeparable` (every finitely generated subextension separably generated),
`Algebra.IsSeparablyGenerated`, `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`;
`Valuation.HasExtension` (asks only equivalence with the comap); `MonoidWithZeroHom.valueGroup`;
`ValuationSubring.decompositionSubgroup`, `ValuationSubring.inertiaSubgroup`;
`IntermediateField.relfinrank`; `Algebra.EssFiniteType` (localization of a finitely generated
subalgebra); `Algebra.H1Cotangent`, `Algebra.H1Cotangent.exact_δ_mapBaseChange`;
`Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`, `Module.free_of_flat_of_isLocalRing`,
`Algebra.IsIntegral.finite`, `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`,
`isCyclic_tfae`, `Valued.extensionValuation`, `Valued.completable`, `ringExpChar`; Tau Ceti
`TauCeti.ConvexSubgroup`, `Valuation.coarsenByUnits`, `TauCeti.ArtinSchreier.isGalois`,
`TauCeti.ArtinSchreier.finrank_eq`, `TauCeti.ArtinSchreier.aut_apply_eq_add_translationHom`,
`TauCeti.Henselization.algebra`, `TauCeti.Henselization.directLimitEquiv`,
`TauCeti.ramificationIndex`, `TauCeti.Place.ramificationIdx`, `TauCeti.Ring.IsJapanese` (all
finite extensions, inseparable included),
`TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn`,
`TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`.

**Headline theorems and padding.** The README's headlines are: Ostrowski's lemma and formula; the
henselization criterion; henselian defectless ⇒ algebraically maximal; the characteristic-`p`
characterization of henselian defectless fields; the characterization of tame fields; the
classification of Artin–Schreier defect extensions by the distance; independent defect over deeply
ramified fields; the generalized stability theorem (three forms); inertial generation; henselian
rationality over tame fields; finiteness of the integral closure; essential finite generation.
Each is stated on the roadmap's carriers; the summed formula is covered by N01. No declaration is
padding: none follows from a pinned lemma (the pins have no statement that a henselian valuation
ring has a unique prolongation, which even the easiest of them,
`IsDefectlessField.isAlgebraicallyMaximal`, needs), and every definition is used by a stated
theorem.

### The adversarial pass: `Suggested.lean`

Additive notation in the "values" column; `p` is the residue characteristic exponent.

| Declaration | Instances tried and values computed | Result |
|---|---|---|
| `restrictValuation`, instance, `baseValueGroup` | trivial `W`: value group `1`, base group `1`; `ℚ_p(√p)/ℚ_p`: base group `ℤ` in `½ℤ` | intended objects |
| `ramificationIndex`, `residueDegree` | trivial valuation, `[L:K] = n`: `e = 1`, `f = n`; `ℚ_p(√p)`: `(2,1)`; unramified quadratic: `(1,2)`; infinite index or degree gives junk `0`, never `1` | correct; junk value cannot make `IsImmediate` true |
| `initialIndex` | `ℤ ⊂ ½ℤ`: `#{0,½} = 2`; `ℤ×ₗℤ ⊂ ½ℤ×ₗℤ`: only `(0,0)` lies under `(0,1)`, `ε = 1 < e = 2`; `ℤ[1/2] ⊂ ℤ[1/2]+⅓ℤ`: `ε = 1 < 3`; trivial: `1` | correct; multiplicative inequalities are the reversed additive ones |
| `IsImmediate` | `e = 1 ∧ f = 1`; `f = 1` forces `κ_L = κ_K` (a field extension of `finrank` 1 is trivial) | correct |
| `IsUnibranched` | `ℚ(√2)/ℚ` at `7`: two prolongations, false; purely inseparable: true | correct |
| `henselization`, `inertiaField` | trivial `U = Ω`: stabilizer is everything, result `K`; inertia subgroup trivial, result `Kˢ`; `𝔽_p(t)` trivial: without `⊓ separableClosure` the result would contain `t^{1/p}` | correct, and the intersection is needed |
| `exists_relfinrank_henselization_sup_eq` | `ℚ(√2)` at `7`: `[L·Kʰ:Kʰ] = 1 = 7⁰·1·1` while `[L:K] = 2`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`: `p = p¹·1·1`; `L = Kʰ` (infinite over `K`, h-finite): `1 = p⁰·1·1`; `p = 1`: `1ⁿ = 1` | true as typed |
| `IsDefectlessIn`, three field predicates | `ℚ(√2)` at `7`: `1·1 + 1·1 = 2`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`: `1 ≠ p`; characteristic `0` and `IsPurelyInseparable`: only `L = ⊥`, `1 = 1` | correct |
| `IsAlgebraicallyMaximal`, `IsSeparableAlgebraicallyMaximal` | trivial valuation: immediate forces `f = [L:K] = 1`; a subextension of an immediate algebraic extension is immediate, so finite `L` suffice | correct |
| `isDefectlessField_iff_henselization` | `ℚ` at `p` and `ℚʰ`: both defectless (discrete, characteristic `0`); `𝔽_p(t,sᵖ)` and its henselization: both fail at `K(s)` | true (K10a Theorem 1.1, K10b Theorem 2.14) |
| `IsDefectlessField.isAlgebraicallyMaximal` | perfect hull of `𝔽_p(t)ʰ`: henselian, not algebraically maximal, and not defectless, so no contradiction | true |
| `IsDependentArtinSchreier`, `not_isDependentArtinSchreier_iff` | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t`: `v(ϑ − cₙ) = −1/p^{n+1}`, `v(ϑ − K) = ` negatives of `ℤ[1/p]`, `H = 0`, quotient without least positive element, both sides true; `k((π))` over `k = 𝔽_p(t,sᵖ)`, `ϑᵖ − ϑ = sᵖ/πᵖ`: `v(ϑ − K) = {m ≤ −1}`, forced `H = {0}×ℤ`, quotient `ℤ` has a least positive element, right side false, and `η = s/π` with `w(ϑ − η) = −1/p > −1` makes the left side false | true; the clause on `Γ_K/H` is needed and correctly oriented |
| `henselianLocalRing_and_isDefectlessField_iff` | trivial valuation: both sides true; `𝔽_p(t)` at `t`: not henselian, and `Kʰ ≠ K` is immediate separable, both sides false | true (K10a Theorem 1.2) |
| `IsTameValuedField`, `isTameValuedField_iff` | `p = 1`: `Coprime n 1`, `δ¹ = γ`, residue field of characteristic `0` perfect, henselian ⇒ algebraically maximal; trivially valued imperfect `K`: `K(t^{1/p})` has inseparable residue extension, and `κ = K` is not perfect, both sides false; `ℚ_p`: `ℤ` not `p`-divisible, both false | true (K16 Theorem 3.2, 1 ⇔ 5) |
| `HasIndependentDefect` | Artin–Schreier case: `Σ = −v(ϑ − K)`, so the set of elements above `H` in the prose is `α < h` in Lean; agrees with the Artin–Schreier theorem on the two examples above | correct |
| `IsDeeplyRamified` | trivial valuation: `Ω_{Kˢ/K} = 0`, true; `ℚ_p`: false | matches GR03 Definition 6.6.1 |
| `hasIndependentDefect_of_isDeeplyRamified` | prime degree `q`, unibranched, immediate: `q = d·e·f = d`, so `q = p > 1`; trivial valuation: no such `L` (immediate forces `[L:K] = f = 1`, not prime) | true; the route through `K(ζ_p)` and §5.7 needs no valuative characterization |
| `IsWithoutTranscendenceDefect` | `𝔽_p(t)/𝔽_p` at `t`: `1 = 1 + 0`; trivial `W`: `trdeg = 0 + trdeg`; `𝔽_p(t,s)/𝔽_p`: `2 ≠ 1 + 0`; `Module.rank ℤ` of a torsion quotient is `0` | correct |
| three stability theorems | finite `F/K` (`0 = 0 + 0`): a finite extension of a defectless field is defectless; `𝔽_p(t,sᵖ)/𝔽_p`: hypothesis fails, as it must; cofinality in the separable form is `∃ α ∈ Γ_K, α ≤ γ` multiplicatively | true (K10b Theorem 1.1) |
| `IsEliminatingBasis`, `exists_isEliminatingBasis_and_forall_mem_inertiaField` | trivial `W`, `F/K` separable: `ρ = 0`, `y` a separating transcendence basis, `K(T)ᵘ = K(T)ˢ ⊇ F`; `ℚ(t)(√t)`: torsion-freeness fails; trivially valued `𝔽_p(t)(t^{1/p}, y)`: residue separability fails | true (K10b Theorem 1.3, KK05 Theorem 3.4) |
| `exists_forall_mem_henselization_of_isTameValuedField` | trivially valued `K`: an immediate `F` has `Γ_F = 0` and `κ_F = F = K`, so transcendence degree `1` is impossible, vacuous; independence of `U`: conjugation by `Aut(Fᵃ/F)` fixes `x ∈ F` | true (K19 Theorem 1.2) |
| `module_finite_integralClosure_iff` | `ℚ_p((t))`, composite valuation, `L = K(√t)`: `𝔪_V = pV`, `D/pD = 𝔽_p` of dimension `1 < 2`, not finite, and `ε = 1 ≠ 2`; trivial `V`: `D = L` finite, `1·n = n`, `ε = e = 1`; `𝔽_p(t,sᵖ)`: not finite, not defectless | true (CN Theorem 2.1) |
| `essFiniteType_iff` | `ℚ(√2)` at `7`: `[L·Kʰ:Kʰ] = 1 = 1·1`, `ε = e = 1`, and `W` is a localization of `ℤ[√2]`; `ℚ_p((t))`, `K(√t)`: `ε < e`, false | true (D23 Theorem 1.2, (ii) ⇔ (iii)) |

### The adversarial pass: README targets

| Target | Instances tried and values computed | Result |
|---|---|---|
| 0.1 | trivial valuation `e = 1`, `f = [L:K]`; `ℚ_p(√p)`: `(2,1)` | sound |
| 0.2 | no least positive element ⇒ `ε = 1` (halving: from `0 < α₁ < β` one of `2α₁ ≤ β`, `2(β − α₁) ≤ β`); length of `W/𝔪_V W` = number of `γ ≥ 0` under all positive `α ∈ Γ_K`; `p`-valued comparison as above | sound |
| 0.3 | `1, 1+√p`: `v(1 − (1+√p)) = ½ > 0`; a valuation basis stays one over an immediate `F` (replace `cᵢ ∈ F` by `cᵢ′ ∈ K` with `v(cᵢ − cᵢ′) > v(cᵢ)`) | sound |
| 1.1–1.2 | `L ⊗ Kʰ` reduced for inseparable `L`; `𝔽_p(t,sᵖ)` and `𝔽_p(t+s,sᵖ)` over `𝔽_p(tᵖ,sᵖ)`: `e = p` each, compositum over `𝔽_p(t+s,sᵖ)` of degree `p` with `e = f = 1` | sound |
| 1.3–1.4 | `ζ_p`: degree divides `p − 1` and is a `p`-power over `Kᵗ`; `L/L₀` disjoint from the Galois `Kᵗ/L₀`; degree `3`, `p = 2`: `d ∣ 3` and `d` a power of `2` | sound |
| 1.5–1.6 | `d·e·f = d′e′·d̄ēf̄` with `e = e′ē`, `f = f̄`; `ℚ(√2)`, `F = ℚ_7`: `[F·L:F] = 1 < 2` | sound |
| 2.1–2.3 | normal closure and multiplicativity; converse of the finite-extension statement through `M·L`; composition count `Σᵢ eᵢ Σⱼ ēᵢⱼ f̄ᵢⱼ = Σ eᵢfᵢ` without henselianity | sound |
| 2.4–2.5 | the "finite defectless extensions" form of K10a Corollary 2.10 rechecked through the degree-`p` tower over a finite tame `N`; `𝔽_p(t)`: `p = p·1`; `𝔽_p(t,s)`: `p² > p` | sound |
| 3.1 | `ℚ`: `0⁻ + 0⁺ = 0⁻` (left), `0⁺` (right); `ℤ×ₗℚ`: `H⁻ + H⁻ = {m ≤ −2}`; `nΛ = Λ ⇒` idempotent in any group (monotone chain of the `iΛ`) | sound |
| 3.2 | `z = √p`, `y = 0` over `ℚ`: `Λ(z) = {n ≤ 0}`, `Λ(y) = ℤ`, `z ∼ y` but not `y ∼ z` | sound; the two source lemmas are wrong as printed (Source issues) |
| 3.3 | `ϑ + t^{1/ℓ}`: `pℓ` distinct conjugates (values `0` against `1/ℓ`); algebraically maximal ⇒ `v(z − K)` has a maximum (a transcendental-type sequence has no algebraic limit) | sound |
| 3.4–3.5 | `X² − 2` at `7`; trivial valuation values in `{0, ∞}`; invariance of the distance rechecked from K11b Theorem 1.2 | sound |
| 4.1 | `ℚ((t))` with the composite valuation is complete (topology of the `t`-adic coarsening) and not henselian; `p` splits in `ℚ(√a)` for `a ≡ 1 mod p`, two prolongations to `ℚ(√a)((t))`; Krasner's lemma over a henselian field of any height (`v(α − σα) ≥ v(β − α)`) | sound |
| 5.1 | `v(a) > 0`: roots of value `v(a)` and `0`; `X³ − X − 3`: no root among `±1, ±3`, discriminant `4 − 243 = −239` | sound |
| 5.2 | both directions of "`δ = H⁻` ⇔ set form plus no least positive element of `Γ_K/H`" recomputed, with `−γ/2` as the separating element; the `k((π))` counterexample recomputed in full | sound |
| 5.3–5.5 | `η ∈ K̂ ∖ K`: distance above `Γ̃_K`; `𝔽_p(t,sᵖ)`: `d = p`, `d_c = 1`, quotient `p = p/1` | sound |
| 5.6–5.7 | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = t^{−1/pⁿ}` (telescoping), `v = −1/p^{n+1}`; `Σ_E` has no least element, so `𝔪_W I_E = I_E` and "killed by `𝔪_W`" gives `I_E = I_Eᵖ` | sound |
| 6.1–6.6 | F. K. Schmidt example (`Kʰ = Kˢ` for `v`, `K` not `v`-henselian, residue field `𝔽_p` for `w`); trivially valued `𝔽_p(t) ⊂ 𝔽_p(t^{1/p})`; Hahn-field example (residue map injective on trivially valued subfields); `ℚ_p` is its own core field and has algebraic extensions with defect | sound |
| 7.1–7.3 | `H₁` of `𝔽_p(t^{1/p})/𝔽_p(t)` is `I/I² ≠ 0`; `Vˢ ⊗_W Ω_{W/V} ↪ Ω_{Vˢ/V}` with `Vˢ` faithfully flat over `W`; `ℤ_p = pℤ_p + ℤ_pᵖ` | sound |
| 8.1–8.4 | composite: `rr = rr′ + r̄r` forces both equalities; `K(T)`: `d(L·F/F) = d(L/K)`, quotient `1`, product `d²`; `ℚ(t)(√t)`: `e = 2` | sound |
| 9.1–9.3 | `K(s₁)` over `K(s₁ᵖ)ʰ`; `y² = x³ + 1`, `p ≥ 5`: residue roots `±1` simple; `Γ_{F·Kᵃ}` between `Γ̃_K` and `Γ̃_F` | sound |
| 10.1–10.3 | as in the Lean table; `Γ_K` divisible ⇒ `e = ε = 1`; `ℚ_p(√p)`: `e = 2`, not essentially étale | sound |

**Source locators opened and found to support the statement** (README numbering = arXiv
numbering in each case): K10a Theorems 1.1, 1.2, 1.4, 1.6, 1.8, 1.11, 5.1, 5.2, Lemmas 2.1, 2.3,
2.4, 2.5, 2.9, 2.11, 2.14, 2.16, 2.17, 2.18, 2.21, 2.25, 2.26, 2.27, 2.28, 2.31, 3.1, 3.7, 4.1,
4.8, 4.10, 4.12, 4.13, 4.16, Corollaries 2.2, 2.6, 2.10, 2.12, 2.20, 2.30, 4.3, 4.7, Propositions
2.8, 4.2, 4.4, 4.5, 4.14, 6.3, 6.4, Theorems 2.19, 3.5, 4.6, Examples 2.15, 4.17–4.20; K19c Lemmas
2.1, 3.1 and the renumbering (its "Lemma 4.12" is Lemma 4.13 of the arXiv version); K10b Theorems
1.1, 1.3, 2.14, Corollaries 1.2, 1.4, 2.6, 2.12, 2.15, Lemmas 2.5, 2.8, 2.17, Proposition 3.1;
K11 Examples 3.1, 3.4, 3.14, 3.17, Theorems 3.3, 3.26, 6.1, Lemma 4.17, the passage after Remark
3.2; K11b Theorems 1.1, 1.2 and the definition of "weakly distinguished"; K16 conditions
(TE1)–(TE3), Lemmas 2.17, 2.19, 3.1, 3.7, Theorems 2.18, 2.22, 3.2, 3.10, Corollary 3.4; K19
Theorems 1.2, 1.3, 1.4, 1.6, 2.2, 2.3, Proposition 1.5, Lemmas 2.1, 4.1, 4.6, 4.7, Propositions
4.8, 4.9, 5.2, 5.3, 5.8; KR23 definition (3), Theorems 1.2, 1.10, 1.12, 2.7, 3.4, 3.5,
Propositions 1.14, 2.6, 2.13, 3.7, 3.8, 3.9, Lemmas 2.1–2.5, 2.8, 2.9, 2.14, Corollaries 2.15, 3.6;
CKR Theorems 1.1–1.4; KK05 Theorems 3.1, 3.4, Lemma 3.2, Corollary 3.3; KK09 Lemma 2.8,
Propositions 2.14, 2.16, Corollary 2.15, Theorem 3.8; KN Propositions 1.1, 1.2, Theorems 1.3–1.5,
Lemmas 2.2–2.5, 2.7, 2.9–2.11, Examples 2.13, 2.14; BCK Definition 1.1, Proposition 3.1; RS
Theorems 1.1, 1.2, 4.14, Propositions 2.5, 4.2, 4.5, Lemmas 2.10, 4.3, Corollary 4.6, Example 4.1;
CN Theorems 2.1, 4.1, Proposition 3.3; D23 Theorem 1.2, Definition 4.8; GR03 Propositions 6.3.6,
6.3.11, 6.6.2, Theorems 6.3.20, 6.3.28, 6.6.11(iv), Definition 6.6.1; Kbook Corollaries 11.8,
11.18, 11.29, 11.31, Lemmas 11.9, 11.17, 11.26, 11.30, Theorems 11.12, 11.23, 11.27, 11.33, 11.34.
Where the README states less or more than the source (uniqueness relative to `W` in §4.1,
`σg ≠ g` in §5.6, nontriviality in §§6.4 and 6.5, the henselian hypothesis in §6.3, the restriction
of §3.2, the quotient in §8.3), the README's form is the correct one and its Check proves it.

Source independence: 16 passages compared with 9 sources (K10a, K10b, K11b, K16, K19, KR23, CKR, KN, RS), none shared beyond lists of hypotheses that the mathematics fixes (longest common run 11 words, the fourth condition of K16 Theorem 3.2); largest share K10a, 76 of 319 source mentions; contents compared with K10a (its sections 2.1–2.4, 3, 4.1–4.3, 5, 6 against Layers 1, 3, 2.5, 5.1–5.4, 5.5, 3.4, which differ in order, grouping and scope): independent; no table, figure or list of examples taken over.

Research link: The headline targets are the published theorems of Kuhlmann (2010, 2016, 2019), Knaf–Kuhlmann (2005, 2009), Kuhlmann–Rzepka (2023), Cutkosky–Kuhlmann–Rzepka (2025), Cutkosky–Novacoski (2021) and Datta (2023), used for local uniformization in positive and mixed characteristic and for deeply ramified fields; this rests on the README summary and on K10b §1, KK05, KR23 §1 as read.

## Not verifiable

- The author's corrected version of K10a (24 February 2020), used for Lemmas 2.27 and 2.31: the
  cached text is arXiv v1. The corrected statement of Lemma 2.27 is true by direct computation
  (done above); the route for unibranchedness in §5.1 could not be compared with the corrected
  proof of Lemma 2.31.
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14: settled as
  uncertified; their locators were not opened. No target rests on one of them alone.
- G68 §II.2 and T13 Remark 2.1.1 beyond its existence: cited for terminology only; not compared.
- K10a (1.2), (2.1), (2.2), KN (9), (10), §2.3, §2.5, Lemmas 2.15, 2.16, 2.21, 2.22, K19 §§5–6 and
  KV14-dependent steps of §9.2: the statements were checked for consistency, the equation numbers
  and proof sections were not each opened.
- That a finite extension of a complete valued field of arbitrary height is complete (used in the
  route of the second bullet of §4.1, as in the proof of KN Lemma 2.3): standard, not rechecked
  from a text I could open.
- Ownership against the open pull requests whose files were not supplied was not checked beyond
  the name search across their README and Lean files.
- No Lean was run in this pass: the `#check` comparison was done by reading the signatures, which
  have no section variables; that the file elaborates was not re-tested here.

## Source issues

- **Error** in K10a at Lemma 2.17(1), printed page 18 of arXiv v1: the source says that `z ∼_K y` gives equal lower cut sets and equal distances of `z` and `y`; it should assume `v(z − K) ⊆ vK` (over the `p`-adic `ℚ`, `z = √p`, `y = 0` is a counterexample); affects a stated result.
- **Error** in KR23 at Lemma 2.2(1), printed page 11: the source says that `z ∼_K y` implies `v(z − K) = v(y − K)`, equal distances and `y ∼_K z`; it should assume `v(z − K) ⊆ vK`, by the same counterexample; affects a stated result.
- **Misprint** in K10a at Lemma 2.25, second displayed line: the source says the distance of `cz` equals `vc` plus the distance of `cz`; it should have the distance of `z` on the right; affects nothing.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source says that `va ≥ 0` gives `vϑ = va` for a root `ϑ`; it should say this for the one root of positive value, the other `p − 1` roots having value `0` when `va > 0`; affects a stated result; corrected in print at the author's corrected version of 24 February 2020.
- **Error** in KN at Lemma 2.3: the source says the valuation of the completion extends uniquely to `L.K^c` for every finite `L|K`; it should say uniquely among extensions restricting to the given valuation of `L` (two extensions exist for `ℚ((t))`, composite valuation, `L = K(√a)`); affects a stated result.
- **Misprint** in KN at Lemma 2.10, last line of the proof: the source says the product is `d(L|K, v)` times the residue defect; it should be `d(L|K, w)` times the residue defect; affects nothing.
- **Gap** in K16 at Theorem 3.10: the source says the five conditions are equivalent for every nontrivially valued field of characteristic `p`; the equivalence of 1) and 2) needs `K` henselian (the `w`-henselization of `𝔽_p(t)` valued by an independent `v` satisfies 2) and not 1)); affects a stated result.
- **Gap** in KK09 at Proposition 2.16: the source says the residue fields of `K` and `L` coincide; it should assume the place nontrivial on `K` (trivially valued `𝔽_p(t) ⊂ 𝔽_p(t^{1/p})` has distinct residue fields); affects a stated result.
- **Gap** in RS at Theorems 1.2 and 4.14: the source says every henselian field is roughly tame exactly when all its algebraic extensions are defectless; it should assume a nontrivial valuation (a trivially valued imperfect field of characteristic `p` is a counterexample); affects a stated result.
- **Gap** in KR23 at definition (2) of `Σ_σ`, printed page 3: the source says the set is formed over all `f ∈ L^×`; it should exclude `σf = f`, which contributes the value `∞`; affects nothing.

## For the human reviewers

- **Licence.** `Kbook` (Kuhlmann, *Valuation theory*, Chapter 11, draft of 14 July 2011) is an unpublished book draft, recorded in `packages/DefectOfValuedFields/sources.toml` as `operator-local`; twelve locators use it, each beside a published source.
- **Licence.** K10a Lemmas 2.27 and 2.31 are cited in "the author's corrected version of 24 February 2020" (README References), an unpublished revision that is not in the sources cache; its status and host were not classified.
- **Scope.** All main sources are refereed articles (Illinois J. Math., Trans. AMS, Crelle, Israel J. Math., J. Algebra, Math. Nachr., Adv. Math., Ann. Sci. ENS) of several authors from 2005 to 2025; nothing to flag beyond the two items above.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5db2460c9b78f7127a9e4db9be431bf8bcb5bf85", "job": "RT-DefectOfValuedFields~1a", "model": "fable", "worker": "chris-x29"} -->
