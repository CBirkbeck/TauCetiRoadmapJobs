# Review of DefectOfValuedFields (pull request #4714 at 9f07653)
**Verdict:** accepted

**Summary.** Accepted with no findings. The README's statements and Checks, and the 15 theorems of `Suggested.lean`, held up in the adversarial pass and in the seeded source sample. The source errors the README works around were confirmed at their locators: KN Lemma 2.3, K10a Lemma 2.17(1), KR23 Lemma 2.2(1), RS Theorems 1.2 and 4.14, and KK09 Proposition 2.16. One small correction concerns the description, which names two of the seven supplier roadmaps. One format note suggests a stronger Check for §1.5. There is one question for the author, about the corrected K10a version, and one note for the human reviewers, about the unpublished Kbook draft.

## C01 — The description's dependency paragraph lists no roadmap, and its prose names two of the seven suppliers

A reader of the description learns that the roadmap rests on LocalFieldsRamificationPartII and AxKochenErshov. The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; …)" is followed by no list. The README's `## Exact supplier contracts` consume seven roadmaps, all on main:

- those two;
- RigidAnalyticGeometry §8.2, step (iii);
- ClassicalAdicEtaleCohomology §5.3;
- PadicallyClosedFields §§0.1–0.3;
- PerfectoidSpaces §§P0.1, P0.3, P0.10–P0.12, P0.19–P0.20;
- DerivedModuleAlgebra §0.4.

Listing these seven under that paragraph, or after "They rest on …", would make the description match the folder.

## N01 — Both Checks of §1.5 have residual defect 1, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

The Checks are at README lines 384–386. A Check that separates the two formulas: let `k = 𝔽_p(t, sᵖ)ʰ`, `t`-adic inside `𝔽_p((t))`, and `K = k((π))` with the composite valuation, which is henselian. For `L = K(s)` we get `d(W′/V′) = 1` (`f′ = p`), `d(W̄/V̄) = p` (K11 Example 3.5) and `d(W/V) = p = 1·p`.

## Questions for the author

- The References say that "the author's corrected version of 24 February 2020" of K10a is used for Lemmas 2.27 and 2.31. Where can a reader find that version?
  - It is not recorded with the K10a citation.
  - The arXiv v1 text I could read has the uncorrected Lemma 2.27, and delegates Lemma 2.31's unibranchedness to another paper.
  - So I could not check the §5.1 route for Lemma 2.31 against its source.
  - The corrected statement of Lemma 2.27 given in §5.1 is true; I recomputed it.

## Verified sound

| Statement | Instances tried | README / Lean side | Source / computed side | Result | Change |
|---|---|---|---|---|---|
| §0.1 `ramificationIndex`, `residueDegree` | `ℚ_p(√p)/ℚ_p`; unramified quadratic; trivial `V`, `L = K(t^{1/p})` | `e = 2, f = 1`; `e = 1, f = 2`; `e = 1, f = p` | K10a (1.2), CN §1: `e = (Γ_L:Γ_K)`, `f = [κ_L:κ_K]`, same values | holds | none |
| §0.2 `initialIndex` | `ℤ ⊂ ½ℤ`; `ℤ×ₗℤ ⊂ ½ℤ×ₗℤ`; `ℤ[1/2] ⊂ ℤ[1/2]+⅓ℤ`; trivial `V` | `ε = 2, 1, 1, 1` against `e = 2, 2, 3, 1` | CN Prop. 3.3 `ε ≤ e`; pinned `Ideal.ramificationIdx` is a length, equal to 1 in case two | holds | none |
| §1.1 `finrank_eq_finsum_relfinrank_henselization` | `ℚ(√2)/ℚ` at 7; trivial `V`, `L = K(t^{1/p})` | sum `1 + 1 = 2`; one term `[L:K] = p` | degrees 2 and `p`; KN (10) | holds | none |
| §1.4 `exists_relfinrank_henselization_sup_eq` | `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; `ℚ(√2)` at 7; trivial `V`, `K(t^{1/p})`; `L = Kʰ` | `p = p¹·1·1`; `1 = 7⁰·1·1`; `p = p⁰·1·p`; `1 = p⁰·1·1` | an exponent `n ≥ 0` exists each time; h-finite `L` immediate over `L·Kʰ` | holds | none |
| §1.5 coarsening | `ℚ_p((t))`, `L = K(√t)`; `k = 𝔽_p(t,sᵖ)ʰ`, `K = k((π))`, `L = K(s)` | `d = 1 = 1·1`; `d = p = 1·p` | KN Lemma 2.10 product; its last proof line has `v` for `w`, as stated | holds | N01 |
| §1.6 immediate base change | `ℚ(√2)/ℚ` at 7, `F = ℚ_7` | hypothesis fails (`[L:K] = 2`, `e·f = 1`); `F·L = F` | KN Lemma 2.11 chain `[FL:F] ≥ ef = [L:K] ≥ [FL:F]` | holds | none |
| §2.1 defectless predicates | `ℚ` at 7 in `ℚ(√2)`; `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)`; trivial `V` | `Σeᵢfᵢ = 2 = [L:K]`; `1 < p`; `e = 1`, `f = [L:K]` | K10a §1, K10b §1.1 definitions; Kbook §11.2 | holds | none |
| §2.2 `isDefectlessField_iff_henselization` | `ℚ` `p`-adic; `𝔽_p(t,sᵖ)` `t`-adic | both sides true; both false, defect `p` persists over `Kʰ` | K10a Thm 1.1, K10b Thm 2.14, K11 Ex. 3.5 | holds | none |
| §2.3 classes of defectless fields | `𝔽_p(t,sᵖ)` (discrete, char `p`); finitely ramified via `V[1/p]`; trivially valued `𝔽_p(t)` | separably defectless, inseparable `d = p`; core value group `≅ ℤ`; defectless | K11 Thm 3.3, Kbook Thms 11.33–11.34, K10b §1.1, RS Lemma 2.10, K16 Thm 2.22 | holds | none |
| §2.4 `IsDefectlessField.isAlgebraicallyMaximal` | trivially valued; `ℚ_p`; perfect hull of `𝔽_p(t)ʰ` | algebraically maximal; algebraically maximal; neither defectless nor algebraically maximal | KK05 Cor. 3.3, Kbook Cor. 11.31, K16 after Lemma 3.1 | holds | none |
| §2.5 finite `p`-degree | `𝔽_p(t)`; `𝔽_p(t,s)` `t`-adic | `[K:Kᵖ] = p = p·1`; `p² > p·1` | K10a Lemma 3.1, Thm 3.5, Lemma 3.7 | holds | none |
| §3.2 distances | `z = √p`, `y = 0` over `ℚ` (`p`-adic) | `Λ(z) = {n ≤ 0}`, dist 0, `v(z−y) = ½`, so `z ∼ y`; `Λ(y) = ℤ` | refutes the equality clauses of K10a L. 2.17(1) and KR23 L. 2.2(1); README's restricted form holds | holds | none |
| §4.1 completions | `ℚ((t))` composite, `a ≡ 1 mod p` nonsquare; `L = ℚ(√a)((t))` | complete, `X² − a` rootless; two prolongations from `K̂ = K` to `L` | refutes KN Lemma 2.3 uniqueness; README's form relative to `W` holds | holds | none |
| §5.2 `not_isDependentArtinSchreier_iff` | perfect hull of `k(t)`, `ϑᵖ−ϑ = 1/t`; `k((π))`, `k = 𝔽_p(t,sᵖ)`, `ϑᵖ−ϑ = sᵖ/πᵖ` | `H = 0`, no least positive: independent; `v(ϑ−K) = {m ≤ −1}`, `Γ/H ≅ ℤ`: clause fails | `η = s/π`: `w(ϑ−η) = −1/p > −1`, dependent; KR23 L. 2.1, P. 3.7, 3.9; K10a P. 4.2 | holds | none |
| §5.4 `henselianLocalRing_and_isDefectlessField_iff` | trivially valued char `p`; `𝔽_p(t)` `t`-adic; K11 Thm 3.26 field | both sides true; both false; both false | K10a Thm 1.2, KR23 Thm 1.12, K19c Lemma 3.1 | holds | none |
| §5.5 completion defect | `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)`; `K = ℚ((t))` composite, `L = Kʰ` | `d = p`, `d_c = 1`, quotient `p = [L:K]_insep`; `(Kʰ)^ ⊇ ℚʰ((t))`, transcendental over `K̂` | KN Props. 1.1–1.2, Thms 1.3–1.4, K10a Thms 5.1–5.2; finite-`L` restriction justified | holds | none |
| §6.3 `isTameValuedField_iff` | henselian, residue char 0; trivially valued imperfect char `p`; `ℚ_p`; `ℂ_p` | tame iff algebraically maximal; neither side; `ℤ` not `p`-divisible; tame | K16 Thm 3.2, Cor. 3.4 | holds | none |
| §6.5 roughly tame fields | trivially valued imperfect char `p`; RS Ex. 4.1 | all algebraic extensions defectless, core field not tame; value group `ℤ ×ₗ Γ_K` not `p`-divisible | refutes RS Thms 1.2, 4.14 without nontriviality; README adds it | holds | none |
| §7.3 `hasIndependentDefect_of_isDeeplyRamified` | trivial `V`; `ℚ_p`; perfect hull of `k(t)` | `Ω_{Kˢ/K} = 0`, no immediate prime-degree `L`; discrete, not deeply ramified; `Σ` = positive elements | GR03 Def. 6.6.1, Prop. 6.6.2, CKR Thm 1.3, KR23 Thm 1.10(1) | holds | none |
| §8.2 stability theorems | `𝔽_p(t,sᵖ)/𝔽_p`; `F/K` finite; trivially valued | trdeg `2 ≠ 1 + 0`, defect `p`; hypothesis automatic, gives §2.2; both defectless | K10b Thm 1.1, KK05 Thm 3.1, KN Thm 1.6 | holds | none |
| §8.3 subhenselian defect | `F = K(T)`, `T` standard; `K = ℚ_p`, `L = Kᵃ` | quotient `d/d = 1`, product would be `d²`; `[Lʰ:Kʰ] = ∞`, `d(L/K)` undefined | KN Thm 1.5, L. 2.21, L. 2.22(2) | holds | none |
| §8.4 `exists_isEliminatingBasis_and_forall_mem_inertiaField` | `ℚ(t)`, `F = K(t^{1/2})`; trivially valued `𝔽_p(t)`, `F = K(t^{1/p}, y)`; trivial `V`, separable `F` | `e = 2`, not unramified; `F/K(y′)` inseparable for all `y′`; inertia trivial, `F ⊆ K(T)ˢ` | K10b Thm 1.3, KK05 Thm 3.4 (every `T` with a), b)) | holds | none |
| §9.3 `exists_forall_mem_henselization_of_isTameValuedField` | witness `x` algebraic over `K`; prolongations `U`, `σU` | impossible, `F` transcendental over `K(x)`; `σ` fixes `F`, membership independent of `U` | K19 Thms 1.2, 2.2, definition of henselian rational | holds | none |
| §10.1 `module_finite_integralClosure_iff` | `ℚ_p((t))`, `L = K(√t)`; `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)`; trivial `V` | defectless, `ε = 1 < 2`: not finite; `d = p`: not finite; `D = L`, `ε = e = 1` | CN Thm 2.1, K11 Rem. 3.2 | holds | none |
| §10.2 `essFiniteType_iff` | `ℚ(√2)` at 7; `ℚ_p((t))`, `L = K(√t)`; trivial `V` | `d = 1`, `ε = e`: essentially finite type; `ε < e`: not; trivial: both sides true | D23 Thm 1.2, CN Thm 4.1 | holds | none |
| Conventions `henselization`, `inertiaField` | `U = Ω` trivial; trivially valued `𝔽_p(t)` | `henselization = K`, `inertiaField = Kˢ`; fixed field of all automorphisms ∋ `t^{1/p}`, cut back by `Kˢ` | K10b §1.1 decomposition field, KK05 §3 inertia field | holds | none |
| Description, dependency paragraph | prose against README supplier contracts | names 2 suppliers; empty dependency list | 7 supplier roadmaps on main | small correction | C01 |

- Source locators checked against the text: about 170 in 19 cached sources, covering all 15 sampled targets. The README flags no locator as unverified.
- Library declarations opened at the pins:
  - 16 in Mathlib, for example `Ideal.ramificationIdx`, the length of `S_q/pS_q` in `RamificationInertia/Ramification.lean`;
  - 12 in Tau Ceti.
  - All exist under the names cited.
- Cross-roadmap citations resolved on main: about 45 section citations in 14 roadmaps. LocalFieldsRamificationPartII §§1.3, 2.4–2.6, 3.5 and 5.2 are bold items, not headings, and resolve.
- Automatic checks: all passed. Dependency check: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` gives 15 `sorry` warnings and no error. I ran `#check` on all 36 declarations and compared each with its README statement: no lost binder, nothing changed.
- One-tactic probe: `rfl`, `simp`, `infer_instance`, `decide` and `trivial` close none of the 15 theorems. `integralClosure V L` uses the composite algebra `V → K → L` (checked by `rfl`).
- Duplication: no roadmap on main and none of the 385 open roadmap pull requests defines any of the following:
  - the defect;
  - defectless fields;
  - distances;
  - the initial index of Krull valuations;
  - henselian rationality.
- Source issues: 16 confirmed (listed below). The README either works around each one or does not rely on it.

Downstream use: Ostrowski's defect formula `[L : K] = Σ dᵢeᵢfᵢ`, 7 clauses:

- finite `L ⊆ Kᵃ` → Mathlib `IntermediateField`, `FiniteDimensional`;
- prolongations → Mathlib `ValuationSubring.comap` subtype;
- `eᵢ, fᵢ` → §0.1 `ramificationIndex`, `residueDegree`;
- `Kʰ` → Conventions `henselization` (Mathlib `decompositionSubgroup`, `fixedField`, `separableClosure`);
- local degree → Mathlib `IntermediateField.relfinrank`;
- `dᵢ` a power of `p` → §1.4 `exists_relfinrank_henselization_sup_eq` with `ringExpChar`;
- the sum → §1.1, Mathlib `finsum`.

Downstream use: inertial generation (KK05 Thm 3.4, the input of local uniformization), 8 clauses:

- valued function field → Mathlib `ValuationSubring`, `IntermediateField.FG`;
- without transcendence defect → §8.1 `IsWithoutTranscendenceDefect`;
- `K` defectless → §2.1 `IsDefectlessField`;
- `κ_F/κ_K` separable → Mathlib `Algebra.IsTranscendentalSeparable` via `Valuation.HasExtension`;
- `Γ_F/Γ_K` torsion-free → §0.1 `baseValueGroup`;
- basis with a), b) → §8.4 `IsEliminatingBasis`;
- absolute inertia field → Conventions `inertiaField` (Mathlib `inertiaSubgroup`);
- prolongation to `Fᵃ` → Mathlib `AlgebraicClosure`, `ValuationSubring.comap`.

Downstream use: a Galois defect extension of prime degree over a deeply ramified field has independent defect (CKR Thm 1.3), 6 clauses:

- deeply ramified → §7.3 `IsDeeplyRamified` (Mathlib `KaehlerDifferential`);
- Galois of prime degree → Mathlib `IsGalois`, `Nat.Prime` of `finrank`;
- unibranched → §0.1 `IsUnibranched`;
- immediate → §0.1 `IsImmediate`;
- `σ ≠ 1` → Mathlib `Gal`;
- independent defect → §5.6 `HasIndependentDefect` (Tau Ceti `TauCeti.ConvexSubgroup`).

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields, LogicAndDefinabilityInNumberTheoryPartII, AlgebraicCurves and AdicCoefficientsAndComparisonsPartII. Shared objects and their owners:

- tame fields: owner LocalFieldsRamificationPartII §2.7; `IsTameValuedField` is the henselian variant, with the §6.1 dictionary;
- algebraically maximal fields: owner AxKochenErshov §2.3, cited;
- Krasner's lemma in height one: owner LocalFieldsRamificationPartII §4.1, generalized here;
- stability of analytic fields: owner AdicCoefficientsAndComparisonsPartII §5.2a, compared in §2.6;
- the initial index of `p`-valued fields: owner PadicallyClosedFields §0.3, compared in §0.2.

Nothing else is shared.

Source independence: about 176 passages compared with 19 sources. None is shared beyond forced terminology; the longest common run is the term "valued function field without transcendence defect". Largest share: K10a, 66 of about 250 locators. Contents compared with K10a: independent. K10a §6 surfaces as §3.4 before K10a §3's material in §2.5, and Layers 6–10 draw on K16, KR23, CKR, K10b, KN, K19, CN and D23.

Research link: Layer 8's stability theorem and inertial generation are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009). Layers 5 and 7 are the classification used for deeply ramified fields (Kuhlmann–Rzepka 2023; Cutkosky–Kuhlmann–Rzepka 2025). Layer 10 is Datta's 2023 answer to Cutkosky–Novacoski 2021. This rests on the README and on KK05 §3, KR23 §1 and CN §1.

## Not verifiable

- Endler72 (§18, (17.5), Theorems 18.2, 18.6): settled as uncertified; no text held.
- Ostrowski35 (the lemma of Ostrowski): settled as uncertified; no text held.
- ZariskiSamuelII (Chapter VI, Corollary to Theorem 25): settled as uncertified; no text held.
- BourbakiAC6 (Chapter VI §8 no. 5, Theorem 2): settled as uncertified; no text held.
- Warner89 (Theorems 31.21, 32.19, 32.20): settled as uncertified. Checked only as quoted in K10a and KN.
- Delon81: settled as uncertified; no text held.
- KV14 (Lemma 10.1, Theorems 9.1, 11.1, 14.5, Corollary 7.7): settled as uncertified. Checked only through K19's citations.
- K10a's "corrected version of 24 February 2020" (Lemmas 2.27, 2.31): not in the sources cache, which holds arXiv v1 only.

Automatic checks set aside as false positives: the citation resolver's lead that `IsDefectlessField.isAlgebraicallyMaximal` occurs nowhere. The name is declared in this roadmap's own `Suggested.lean`; the resolver searched only the pinned libraries.

## Source issues

- **Error** in KN at Lemma 2.3: the source says the extension of `v` from `K^c` to `L.K^c` is unique for every finite `L|K`; it should be unique only relative to the given valuation on `L`, or for henselian `K^c` (`ℚ((t))`, `L = ℚ(√a)((t))`); affects a stated result.
- **Gap** in KN at Proposition 1.1: the source says `d(L^c|K^c) = d_c(L|K)` for every h-finite `L`; it should be stated for finite `L`, since for `L = Kʰ` the extension `L^c|K^c` can be transcendental; affects a stated result.
- **Gap** in KN at Theorem 1.5(2): the source says the formula holds for every algebraic `L ⊇ K′`; it should be required that `L|K` is h-finite, since otherwise `d(L|K)` is undefined (`K = ℚ_p`, `L = Kᵃ`); affects a stated result.
- **Misprint** in KN at Lemma 2.10, proof: the source says `d(L|K, v)` in the last line; it should be `d(L|K, w)`; affects nothing.
- **Error** in K10a at Lemma 2.17(1): the source says `z ∼_K y` gives `Λ_L(z,K) = Λ_L(y,K)` and equal distances; it should be inclusion only, unless `v(z−K) ⊆ vK` (`z = √p`, `y = 0` over `ℚ`); affects a stated result.
- **Error** in KR23 at Lemma 2.2(1): the source says `z ∼_K y` gives `v(z−K) = v(y−K)`, equal distances and `y ∼_K z`; it should be stated under the hypothesis `v(z−K) ⊆ vK` (same counterexample); affects a stated result.
- **Misprint** in K10a at Lemma 2.25: the source says `dist(cz,K) = vc + dist(cz,K)`; it should be `dist(cz,K) = vc + dist(z,K)`; affects nothing.
- **Misprint** in KR23 at Lemma 2.3(2): the source says `dist(cz, K) = vc + dist(z, K)` for every `c ∈ K`; it should be stated for `c ≠ 0`; affects nothing.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source says `va ≥ 0` implies `vϑ = va` for a root `ϑ`; it should be so only for the root of positive value, the others having value `0`; affects a stated result.
- **Gap** in K10a at Lemma 2.28, proof: the source says the `p` prolongations are the conjugates under automorphisms of `K(ϑ)|K`, which need not exist when `char K = 0` (`ℚ`, `a = 3`, `p = 3`); it should be counted through `K(ϑ) ⊗ Kʰ ≅ (Kʰ)ᵖ`; affects the proof.
- **Misprint** in K10a at Example 2.15, p. 18: the source says `2(−1/2, 0) = (1, 0)`; it should be `(−1, 0)`; affects nothing.
- **Misprint** in KR23 at §1, (2): the source says `f` ranges over all of `L^×`, so `f ∈ K` contributes `∞`; it should be restricted to `σf ≠ f`, as CKR (5) does; affects nothing.
- **Error** in RS at Theorems 1.2 and 4.14: the source says the equivalences hold with no nontriviality hypothesis; it should be assumed that the valuation is nontrivial, since a trivially valued imperfect field of characteristic `p` is not roughly tame; affects a stated result.
- **Error** in KK09 at Proposition 2.16: the source says `KP = LP` with no hypothesis on `P` over `K`; it should be assumed that `P` is nontrivial on `K` (`𝔽_p(t)` trivially valued inside `𝔽_p(t)^perf((x^ℚ))`); affects a stated result.
- **Error** in KK09 at §2.3, after the definition of separably tame hulls: the source says a hull has the `p`-divisible hull and the perfect hull as invariants; it should be assumed that `P` is nontrivial (trivially valued `𝔽_p(t)` is its own hull); affects a stated result.
- **Misprint** in CN at §1, p. 3: the source says `f(ω|ν) = [Fω : Kω]`; it should be `[Fω : Kν]`; affects nothing.

## For the human reviewers

- Kbook (Kuhlmann, *Valuation theory*, unpublished book draft, Chapter 11, version of 14 July 2011) is held operator-local. Three README statements cite only it: §2.1 (§11.2 and Corollary 11.8) and §2.3 (Theorem 11.34). Every other source is a published paper or monograph.
