# Review of ModularDataClassificationCertificates (pull request #4815 at 39f84e8)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the twelve lift relations of 2.1, which the summary lists among the roadmap's headline results, can be stated with the definitions already in `Suggested.lean` and are absent from it, while its docstring says the lifts need carriers the file lacks. The three findings of the previous round are repaired, and the mathematics now stated is correct: the eight-member rank-two classification as written in Lean is true (recomputed by hand and numerically), as are Verlinde associativity, the lift relations with the sign `ζ₄^(−α)`, and the integral reductions. There are two small corrections and one format note; the scope questions of the earlier round remain with the human reviewers.

## R01 (P2) — The lift relations of 2.1 are a headline that can be stated at the pins, and `Suggested.lean` does not state them

The summary names "the twelve linear SL₂(ℤ) lift relations" as a result the roadmap proves, and 2.1 states them precisely: `ρ_α(s)² = (−1)^α C`, `ρ_α(s)⁴ = I` and `(ρ_α(s)ρ_α(t))³ = ρ_α(s)²`. The Lean file has no such statement, and its docstring says that "SL2 lifts … require the number-field, Galois/indicator and explicit table carriers". That is true of the predicate LiftConditions but not of these relations, which use only matrices over ℂ, `CoreConditions`, a positive real `D` and a rational `c`. So the acceptance test omits the one result of Layer 2 that it could test, and the convention this roadmap corrects against the source (the sign of the exponent of `ζ₄`) is pinned nowhere in Lean.

The following elaborates against the pins when appended inside the file's namespace (only the `sorry` warning):

```lean
theorem lift_relations {r : ℕ} [NeZero r] (N : ℕ) (a : NumericalInput r)
    (ha : CoreConditions N a) (D : ℝ) (hD : 0 < D)
    (hD2 : (D : ℂ) ^ 2 = dimensionSquared a) (c : ℚ)
    (hc : gaussPlus a = D * Complex.exp (2 * Real.pi * Complex.I * c / 8)) (α : Fin 12) :
    let ρs : Matrix (Fin r) (Fin r) ℂ :=
      (Complex.exp (-(2 * Real.pi * Complex.I * (α : ℕ) / 4)) / D) • a.S
    let ρt : Matrix (Fin r) (Fin r) ℂ :=
      (Complex.exp (2 * Real.pi * Complex.I * (α : ℕ) / 12) *
        Complex.exp (-(2 * Real.pi * Complex.I * c / 24))) • Matrix.diagonal a.twists
    ρs ^ 2 = ((-1 : ℂ) ^ (α : ℕ)) • chargeMatrix a ∧ ρs ^ 4 = 1 ∧
      (ρs * ρt) ^ 3 = ρs ^ 2 := by
  sorry
```

It is true: `ρs² = e^(−πiα) S²/D² = (−1)^α C`; `ρs⁴ = C² = 1` because the duality is an involution; and `(ρs ρt)³ = e^(2πiα(−3/4+3/12)) e^(−2πic/8) (ST)³/D³ = (−1)^α S²/D²`, using `(ST)³ = p⁺S²` and `p⁺ = D e^(2πic/8)`. With the opposite sign of the first exponent the third identity fails for odd α, so the statement does test the convention. The repair is to add this statement (in this or an equivalent form) and to change the docstring's sentence so that it says which parts of 2.1 are not statable (LiftConditions: the level, the conductor and the Galois clauses) and what they lack. Note that the relations need only `CoreConditions`, not the full predicate of 1.2; 2.1 may say so.

## C01 — The exhaustive target of 3.2 assumes the Table VII exclusions that the source derives, and omits the two lemmas it derives them with

3.2 lists among the assumed categorical inputs "the case exclusions of §VI.B/Table VII". In the source these are not inputs: §VI.B derives each exclusion from the general facts of §VI.A (it says it can deal with all the unrealizable cases of Table VII directly), and the derivations use Lemma VI.3 (a symmetric pointed category of dimension `2^k`, `k ≥ 2`, contains a boson) and Lemma VI.4 beside Lemma VI.1 and Proposition VI.2. As written, the conditional theorem assumes the non-existence of modular categories with those dimension lists, which is part of what exhaustiveness asserts, and the sentence "Cases still lacking a formal categorical proof remain conditional" does not say which cases are meant.

Would you list Lemmas VI.3 and VI.4 among the inputs and state the exclusions of §VI.B as consequences to be proved from the listed inputs (as the README already does for the rank-seven case), naming any case you intend to keep as an assumption?

## C02 — "Prove §III's congruence-irreducible decomposition and basis-change equations" names no statement

§III of the source is a description of the search strategy in steps; it contains no theorem. What 2.1 can ask for is, for instance: each lift of a FullAdmissible datum, being a unitary representation of the finite group `SL₂(ℤ/n)`, is unitarily equivalent to a direct sum of irreducible representations with `ρ(t)` diagonal and `ρ(s)` symmetric, `ρ_α = U ρ_isum U†` (the source's Definition II.5 and equation (41)). State the intended statement with its hypotheses, and cite those two places rather than §III as a whole.

## N01 — Names and references

The five Lean names of 3.1 (`rankOneDatum`, `rank_one_classification`, `rankTwoDatum`, `rankTwoMembers`, `rank_two_classification`) do not appear in the README, whereas 1.2 lists its names; 3.1 could list them the same way. EGNO is cited in 1.3 (Proposition 8.13.8) and is missing from the reference list. The Lean docstring could say that the statements of 2.2 lack an integral fusion-ring carrier (neither pinned library has one), which "number-field, Galois/indicator and explicit table carriers" does not cover.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, 1.3 Check: `(ST)³ = p⁺S²` | ℤ/3 with θ=(1,ω,ω) and inverted | `p⁺ = 1.732i`, error 3e−15; inverted θ: error 5.196; raw `S₁₁ = ω`, categorical `ω²` | true, convention pinned | none |
| 1.1 library names | pinned Mathlib | `CyclotomicField`, `Polynomial.cyclotomic_eq_minpoly_rat`, `minpoly.dvd_iff` exist | true | none |
| 1.2 predicate vs Proposition II.1 | items 1–10, (9)–(12), footnote 4 | nine bullets cover ten items; (11) "showed", (9),(10),(12) conjecture/observed | agrees | none |
| 1.2 `verlinde_associative` | hand proof; unit row | both sides `D⁻²Σ S_li S_lj S_lk conj(S_lm)/d_l²`; `n 0 i j = D⁻²(S S†)_ij = δ`; `D² ≥ 1` | true | none |
| 1.2 `rawEquivalent_equivalence` | id, `σ⁻¹`, `τσ` | dual clause transports: `a.dual(σ⁻¹i) = σ⁻¹(b.dual i)` | true | none |
| 1.3 `S_raw = conj(S_cat)` | EGNO 8.13.8; supplier convention | conj of `θᵢ⁻¹θⱼ⁻¹ΣNθₖdₖ` is `ΣN θᵢθⱼ/θₖ dₖ`; `conj(τ⁻) = p⁺`, `conj T_cat = T_raw` | true under stated hypothesis | none |
| 2.1 lift relations | α odd, both signs | `ζ₄^(−α)`: all three hold; `ζ₄^α`: `(ρsρt)³ = C ≠ −C`; `N ∣ ord ρ(t)` from `T₀₀ = 1`; shift `c→c+8` permutes α | true; statable, absent in Lean | R01 |
| 2.1 LiftConditions vs II.4 | opening quantifier, items 1–13 | source: all α have the properties; `ord T ∣ ord ρ(t) ∣ 12 ord T` | agrees | C02 |
| 2.2 Proposition 4.1 | `r = 1`; unit denominators | `q = Σ1/sᵢ²`; `sᵢ ≥ 2` gives `q−k ≤ (r−k)/4`; `r=1`: `0 ≤ 0` | true | none |
| 2.2 Lemma 5.3, Proposition 5.4 | `dᵢ > 1`; `i ≠ 0` | `dᵢ² = 1 + ΣN dⱼ`; `g′ ∣ gᵢ`, `g′ ∣ dᵢ`, so `g′ = 1` | true | none |
| 3.1 `rank_one_classification` | `N = 0`, any `N` | every clause reduces to `S₀₀ = 1`, `θ₀ = 1` | true, marked sanity check | none |
| 3.1 `rank_two_classification` | 8 members; `(φ,1/5)`, `(1−φ,2/5)`, `(1,1/2)`, `(−φ,2/5)` | members: errors 0, `N₁₁¹ ∈ {0,1}`; controls: 9.03, 1.84, 2.0; `−φ`: `N₁₁¹ = −1`; `n ≥ 2`: conjugate `< −2` | true both directions | none |
| 3.2 exhaustive direction | source abstract, §VI.A–B, Table VII | now conditional on MTC and listed inputs; §VI.B derives exclusions via Lemmas VI.3–VI.4 | supported as conditional | C01 |
| 3.2 ExceptionalFree | abstract; Appendices B–D | hard representations have spins in fifths (level 5) and halves, sevenths (level 14); twelve lifts cover twists by characters | hypothesis conservative | none |

Downstream use: "a core datum of rank two with integer Verlinde witnesses and balancing is one of the eight" (3.1), 5 clauses: carrier → `NumericalInput 2`; core for some `N > 0` → `CoreConditions`; witnesses → `verlinde`; balancing → `SourceBalancing`; list → `rankTwoMembers`. Stated in Lean.
Downstream use: "the twelve lifts satisfy the `SL₂(ℤ)` relations" (2.1), 4 clauses: datum → `NumericalInput`, `CoreConditions`; `D`, `c` → hypotheses on `dimensionSquared`, `gaussPlus`; lifts → explicit matrices; presentation → BraidedFusionAndModularData §3.2. Statable, absent (R01).
Downstream use: "MTC data of rank 3–11 are raw-equivalent to a member" (3.2), 5 clauses: FullAdmissible → 1.2, 2.1; MTC realization → 1.3 with BraidedFusionAndModularData §1.1; inputs → listed hypotheses (C01); list → Appendix G by section; equivalence → `RawEquivalent`. Not statable (tables, carriers), named in the docstring.

Previous findings: R01 repaired ("a rank-r FullAdmissible datum that is the raw data of an MTC, with the categorical inputs below"); R02 repaired (relations proved, remaining clauses "are hypotheses. They are not claimed consequences"); R03 repaired ("assume the categorical balancing identity", §1.1 cited); C01–C05 repaired; N02, N03 repaired; N01 repaired except the credit line, which stays.

- Source locators checked against the text: 17 (Ng–Rowell–Wen v2: abstract, Proposition II.1 items 1–10, (2), (9)–(12), (13), (16)–(17), Proposition II.4 items 1–13, (39)–(40), §III, §VI.A with Lemma VI.1 and Proposition VI.2, §VI.B, Table VII caption, (152)–(153), Appendix G header and §1 pp. 208–209, Appendices B–D openings; ABPP2023 lines 58, 428–435, 492–496, 504–520; EGNO Proposition 8.13.8).
- Library declarations opened at the pin: `Polynomial.cyclotomic_eq_minpoly_rat` (Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean), `minpoly.dvd_iff` (Mathlib/FieldTheory/Minpoly/Field.lean), `CyclotomicField` (Mathlib/NumberTheory/Cyclotomic/Basic.lean); no Verlinde, modular-datum or fusion-ring carrier in either library.
- Cross-roadmap citations resolved: BraidedFusionAndModularData at its open head (Conventions, §§1.1, 2.2, 3.1, 3.2: trace matrix, `T_ii = θ_i⁻¹`, `(ST)³ = τ⁻S²`, the `SL₂(ℤ)` presentation); PivotalSpherical Layer 10 on main.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings only; all 17 elaborated types compared with the README (`chargeMatrix` drops `[NeZero r]`, which it does not use); one-tactic probes (`simp`, `rfl`, `simp_all`, `aesop`, `decide`) close none of the four theorems; the statement of R01 elaborates.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums, projective action and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts and the lists are this roadmap's; nothing else shared.
- Source independence: 11 passages compared with 3 sources, none shared beyond forced formulas (longest run 7 words, the definition of the norm in footnote 4); largest share Ng–Rowell–Wen v2, 15 of 23 locators; contents compared with Ng–Rowell–Wen v2 (§§I–IX, Appendices A–G): independent.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); rests on the README and both texts.

## Not verifiable

- Appendix G for ranks 3–12 (pp. 209–827): only the header, the rank-two section and the first rank-three entries were read.
- §§IV–V of Ng–Rowell–Wen v2 (the non-integral search) were not read in full, so it is not checked that they use only conditions among II.1 and II.4.
- Where the abstract's level-7 exception at rank 12 arises: Appendices B–D show spins of denominators 5, and 2 and 7.
- Ng–Rowell–Wen v2 is not in the roadmap's source manifest and its extraction did not complete; it was read from the arXiv PDF (pp. 1–60 and 206–212, and the openings of Appendices A–D).

## Source issues

- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at equations (16)–(17), Proposition II.4: the source says the characters and the lifts send `s` to a multiple by `ζ₄^α`; it should be `ζ₄^(−α)`, as in its equation (39), since otherwise `(st)³ = s²` fails for odd α; affects a stated result.
- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at equation (2), Proposition II.1 item 5: the source says the square of `S` times `D²` is the charge conjugation; it should be the square of `S` divided by `D²`; affects nothing.

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
