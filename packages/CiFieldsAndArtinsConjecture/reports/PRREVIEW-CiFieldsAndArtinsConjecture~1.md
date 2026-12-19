# Review of CiFieldsAndArtinsConjecture (pull request #7234 at 2644f16)
**Verdict:** needs changes

**Summary.** Needs changes: three findings, none of which makes a stated theorem false. Greenberg's approximation theorem (§1.1) is also owned by the open roadmap GeometricMotivicIntegration; the route of §2.5 needs decidability and enumeration that are uniform in `p` and `m`, which the cited supplier sections do not state; and Lang's theorem for `W(k)` is statable at the pins but absent from `Suggested.lean`. There are four small corrections and one format note. The humans are asked three things: the two-owner question for Tsen's `C_1` statement, the unsourced "for systems" theorems, and the sources that could not be read.

## R01 (P2) — Greenberg's approximation theorem has a second owner: the open roadmap GeometricMotivicIntegration states and owns it in its §1.1

Two open pull requests each plan the proof of the same theorem, so an implementer cannot tell which roadmap the library's Greenberg theorem belongs to, and whichever merges second restates the first. In pull request #7175 (head 191623a), `TauCetiRoadmap/GeometricMotivicIntegration/README.md` §1.1 (line 283) asks for Greenberg's Theorem 1 "in his generality", for a henselian discrete valuation ring whose completion has separable fraction field, with Corollary 2; its scope section (line 1020) lists "Greenberg's theorem over Henselian discrete valuation rings" as owned there; and its `Suggested.lean` states the case `k⟦t⟧` as `greenberg`, with the same `N`, `c`, `s` and the same `ν / c - s`. A complete discrete valuation ring is a case of that statement, so §1.1 here, and `exists_approx_eval_eq_zero`, are covered by it. The description's search of open roadmaps looked for Tsen, `C_i`, Terjanian and Artin's conjecture, not for Greenberg.

The smallest change: one owner. Either §1.1 here cites GeometricMotivicIntegration §1.1 for Theorem 1 and Corollaries 1–2 (a new roadmap in an open pull request may be a supplier; the description then names it as a dependency), keeping here what that roadmap does not state (the Jacobian criterion at the generic point and the Weil restriction, if they stay targets) and dropping `exists_approx_eval_eq_zero`; or the two authors agree that this roadmap owns the theorem and that one cites this §1.1, and the description says so. The first is the change this pull request can make alone.

## R02 (P2) — The route of §2.5 uses enumeration uniform in `m` and decidability uniform in `p`, and the sections cited for them state neither

The function `q` is computable only if one procedure, given `p`, decides `ℚ_p ⊨ σ(![d], d² + 1)`, and one procedure finds `m`. The second and third steps cite SaturationAndQuantifierElimination §§4.2 and 4.3 for this ("enumerating the consequences of all the `T_m` together", "§4.3 applies to the family"). Those sections are about one theory: §4.2 says that the consequences of a recursively enumerable `T` are recursively enumerable, §4.3 that a complete recursively enumerable `T` is decidable. Applied to each `Th(ℚ_p)` separately, §4.3 gives a decision procedure for every `p` and no computable map from `p` to it; and §4.2 for `T` gives the consequences of `T`, not the `m` whose `T_m` suffices. AxKochenErshov §6.1 states the axioms for a fixed `p`, and the word "uniformly" occurs in none of the three sections.

The step is true and one fixed theory gives it. Let `T₀` be the recursively enumerable theory of henselian valued fields whose value group is a `ℤ`-group. Then `T_m` is `T₀` with one sentence `α_m` computable from `m` (the conjunction of the residue translations of `σ(![e], e + 1)` for `e ≤ m` and of `q ≠ 0` for primes `q ≤ m`), and the axioms of AxKochenErshov §6.1 are `T₀` with one sentence `β_p` computable from `p` (`p ≠ 0`, the residue field has `p` elements, `p` generates the maximal ideal). So `T_m ⊨ σ` exactly when `T₀ ⊨ α_m → σ`, and `ℚ_p ⊨ σ` exactly when `T₀ ⊨ β_p → σ`, the alternative being `T₀ ⊨ β_p → ¬σ` by the completeness of §6.1. Both searches run in the single enumeration that §4.2 gives for `T₀`. Writing the two steps this way, with §4.2 cited for `T₀` and §6.1 for completeness, repairs the route; §4.3 is then not needed.

## R03 (P2) — Lang's theorem for `W(k)` is a headline of the summary, is statable at the pins, and is absent from `Suggested.lean`

The summary states it ("the fraction field of the Witt vectors `W(k)` [is] `C_1` when `k` is algebraically closed") and §1.3 is its section, but the Lean file omits it, and the module docstring gives as the reason that it "is one line on Mathlib's `WittVector` once 1.1 is in place". That is not so by the README's own account: §1.3 needs, besides §1.1, Lang's construction of a zero modulo `pᵛ` with a unit coordinate for every `ν`, which is the content of the theorem. The statement elaborates against the file's definitions:

```lean
theorem isCi_one_fractionRing_wittVector (p : ℕ) [Fact p.Prime] (k : Type*) [Field k]
    [CharP k p] [IsAlgClosed k] : IsCi (FractionRing (WittVector p k)) 1 :=
  sorry
```

Add it (under a name of the author's choice) and remove the line about 1.3 from the docstring.

## C01 — Six declarations of `Suggested.lean` follow from the others in one term

`IsCiForSystems.isCi` unfolds to its hypothesis at `r = 1`; `IsCi.mono` is `Nat.pow_le_pow_right`; `isCi_one_of_isTranscendenceBasis` is `(isCi_zero_iff.mpr _).of_isTranscendenceBasis hx`; `isCiForSystems_two_laurentSeries_zmod` is `isCiForSystems_one_of_finite.laurentSeries`; `exists_finset_isCiOfDegree_padic` is `exists_finset_hasCommonZeros_padic ![d]`; and `not_isCiOfDegree_padic_two_four` follows from `terjanianForm_isHomogeneous` and `terjanianForm_eval_eq_zero` in three lines. Each of these proofs elaborated on a copy of the file. As targets they ask an implementer for nothing beyond the statements they follow from. Mark them as corollaries kept for readability, or leave them to the README, where each is already stated.

## C02 — The Tsen bullet of §0.5 does not name SchemeAndStackFoundations §2.16, which owns Tsen's theorem

The scope section says of the `C_1` statement of SchemeAndStackFoundations §2.16 and the case `i = 0`, `j = 1` of §0.5 that "the two are stated independently", so a reader of §0.5 meets Tsen's theorem with no pointer to its owner on main. In the Tsen bullet, say that this is the `C_1` statement of SchemeAndStackFoundations §2.16, obtained here as a corollary of Tsen–Lang, and in the scope section replace "stated independently" by that sentence. With C01, `isCi_one_of_isTranscendenceBasis` would then go or be marked as that corollary.

## C03 — The README writes the arguments of `IsCi` and `IsCiOfDegree` in another order than the Lean file

The conventions and §0.1 write `IsCiOfDegree i d K`, `IsCi i K` and `IsCiForSystems i K`; the declarations are `IsCiOfDegree K i d`, `IsCi K i`, `IsCiForSystems K i` (`HasCommonZeros K d n` agrees). Use the Lean order in the README.

## C04 — The number-field form of §2.2 is statable and the module docstring does not account for it

The docstring lists the sections stated in the README only and omits the second statement of §2.2 (completions of a number field), which the scope section lists as owned. It elaborates as `∃ S : Finset (HeightOneSpectrum (𝓞 k)), ∀ v ∉ S, ∀ n, ∑ j, d j ^ 2 < n → HasCommonZeros (v.adicCompletion k) d n`. State it, or name it in the docstring as README-only.

## N01 — The `*Needs:*` line of §0.5 omits §0.1

The Tsen bullet uses "algebraically closed fields are `C_0` for systems" of §0.1; the line lists §§0.2–0.4.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `HasCommonZeros`, `IsCiOfDegree`, `IsCi` | `r = 0`; `n = 0`; `d = 0`; `i = 0` | `n = 0`: no `x ≠ 0`, false, excluded by `n > dⁱ ≥ 0`; `d = 0`: constant `1`, false, excluded by `d ≥ 1`; `0⁰ = 1` | sound | C03 |
| 0.1 `C_0 ↔` algebraically closed | `i = 0`: `n > 1` | `Y^d g(X/Y)`, zero has `Y ≠ 0`; `x² − c y²` over `𝔽_q` | sound | none |
| 0.1 algebraically closed is `C_0` for systems | `r = 0`; `n = r + 1` | `∑ d_j⁰ = r`; height `≤ r < n` | sound | none |
| 0.1 Checks (`ℝ`, `ℚ_p`, `𝔽_q`) | `p` odd, `p = 2` | `x² − u y² − p(z² − u w²)`: norm form of `(u, p)`; sum of four squares over `ℚ₂` anisotropic | sound | none |
| 0.2 Lang–Nagata, one degree | `K` algebraically closed; `r = 1` | `n > r dⁱ ≥ r`; `r = 1` gives the definition | sound; Fried–Jarden not read | none |
| 0.3 Chevalley–Warning | `∑ d_j < n`, zero forms | zeros divisible by `p`, `0` is one, so `≥ p ≥ 2`; sharp: norm form of `𝔽_{q²}`, `2 = 2` | sound | none |
| 0.4 algebraic extensions, systems | `[L:K] = e` | `e` forms per `f_j`, `e ∑ d_jⁱ < n e` | sound | none |
| 0.4 norms | `a = 0`; `a ≠ 0` | `d + 1 > d` variables, `x₀ ≠ 0`; `a = 0` holds with `x = 0` | sound | none |
| 0.5 Tsen–Lang | single form; systems; `i = 0, j = 1` | `n(s+1) ≥ d^{i+1}s + s + d^{i+1} + 1 > (ds+ρ+1)dⁱ` for `s ≥ (ρ+1)dⁱ`; systems: same with `∑` | sound | C01, C02, N01 |
| 0.5 Checks | `ℂ(t)`, `ℂ(s,t)` | `v_t(x² − s y²)` even, `v_t(t z²)` odd | sound | none |
| 1.1 Greenberg Thm. 1 | `F = 1`; `r = 0`; `n = 0`; `ν/c < s` | no approximate zero for `ν ≥ 1`; junk exponent `0` gives bare existence, which the source also asserts | agrees with Greenberg p.59 | R01 |
| 1.1 Check `c ≥ 3` | `Y² − X³`, `x = (t^ν, 0)`, `ν` odd | `F(x) = −t^{3ν}`; zeros have `v(a)` even; `⌊3ν/c⌋ − s ≤ ν` | sound | none |
| 1.2 Greenberg Thm. 2, systems | `k = 𝔽_q`, `k` algebraically closed | truncation over `k[t]`, primitive zero, Cor. 2 | agrees with Greenberg p.62 | C01 |
| 1.3 Lang for `W(k)` | — | route is Greenberg Note 1; Lang p.384 not read | statement sound by Greenberg Note 1 | R03 |
| 2.1 `σ(d, n)` | `r = 0` | finitely many monomials; `HasCommonZeros` monotone in `n` | sound; statable (probe) | none |
| 2.2 Ax–Kochen Thm. 5 | `r = 0`; `d = 1, 2` | transfer of one ring sentence by `ax_kochen_ring`; `𝔽_p((t))` by §1.2 | sound; source not read | C01, C04 |
| 2.3 lifting; Lang's conjecture | `n = 0`; singular zero `(0,0)` of `y² − x³` | constants: exclude `p ∣ c`; constant series lift in `𝔽_p((t))`; count `≡ 0 mod p` with `0` a zero | sound; source not read | none |
| 2.4 p-rank one | `d = 1` in PadicallyClosedFields §3.3 | `F = ℚ_p` | sound | none |
| 2.5 Thm. 9 | `d = 1, 2`; `d = 4` | `q(1) = q(2) = 1`; `2 ∣ q(4)` by Terjanian | statement sound; route R02 | R02 |
| 2.5 Terjanian Check | all of `(ℤ/4)³`; even triples mod 16 | `G ≡ 1 mod 4` on every primitive triple; `G ≡ 0 mod 16` on even ones; `a ∈ {1,2,3}`, `4b ∈ {4,8,12}` | sound | C01 |
| 2.5 Check `ℚ₂ ≢ 𝔽₂((t))` | `x² + 1` | `−1 ≡ 7 mod 8`; `1² = −1` in characteristic 2 | sound; matches LogicAndDefinabilityInNumberTheory §1.5 Checks | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.2 | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | `ax_kochen_ring`; (a) with `O`-algebra residue fields covers `k_𝔭`, `(O/𝔭)((t))` |
| 2.3 | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | (a), `O = ℤ`, valued-field coefficients from `ℤ` |
| 2.5 Check | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | its first Check |
| 1.1 | SchemeAndStackFoundations §0.20 | yes | yes | `Ring.IsJapanese.of_complete_local` |
| Scope | SchemeAndStackFoundations §2.16 | yes | yes | C02 |
| 1.3 Check | AxKochenErshov §5.5 | yes | yes | universal property of `𝕎 k` |
| 2.5 | AxKochenErshov §0.2 | yes | yes | residue translation, computable on codes |
| 2.5 | AxKochenErshov §5.3 | yes | yes | equicharacteristic `0` |
| 2.5 | AxKochenErshov §6.1 | yes | no, not uniformly in `p` | R02 |
| 2.5 | SaturationAndQuantifierElimination §3.3 | yes | yes | `ℤ`-groups `≡ ℤ` |
| 2.5 | SaturationAndQuantifierElimination §4.2 | yes | no, one theory | R02 |
| 2.5 | SaturationAndQuantifierElimination §4.3 | yes | no, one theory | R02 |
| 2.4 | PadicallyClosedFields §3.3 | yes | yes | last bullet, `d = 1` |

- Source locators checked against the text: 11, all in Greenberg 1966 (Thm. 1, Cors. 1–2, p.59 example, Case 1, Facts 1–2, pp.61–62, Thm. 2, Note 1, Lem. 2); all agree.
- Library declarations opened at the pin: `Ideal.height_le_spanRank` (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`), `MvPolynomial.ringKrullDim_of_isNoetherianRing`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `char_dvd_card_solutions_of_sum_lt`, `Algebra.IsSeparablyGenerated`, `FirstOrder.Language.Theory.models_iff_finset_models`, `WittVector.isDiscreteValuationRing`, Tau Ceti `exists_eval_eq_zero_of_isAdicComplete`, `QuadraticForm.not_anisotropic_of_finite`: all present.
- Cross-roadmap citations resolved: 13 (table above), on main.
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the targeted build has `sorry` warnings only.
- Elaboration: a copy of the file with eight one-term proofs and three absent statements (Lang for `W(k)`, the number-field form, `σ(d, n)`) elaborated with `sorry` warnings only; the 29 elaborated signatures were compared with the README, none lost a binder.
- Downstream use: Ax–Kochen Thm. 5, 5 clauses: degrees `d_j ≥ 1` → binder; finite set of primes → `Finset ℕ`; `ℚ_p` → Mathlib `Padic`; forms and common zeros → §0.1; transfer → LogicAndDefinabilityInNumberTheory §1.5 with §§1.2, 2.1.
- Downstream use: computability of the exceptional set, 4 clauses: computable `q` → Mathlib `Computable`; `C_2(d)` → §0.1; large `p` → AxKochenErshov §§0.2, 5.3 with §1.2; uniform search and decision → no provider as cited (R02).

Overlap check: read PadicallyClosedFields, AxKochenErshov, SaturationAndQuantifierElimination (the cited sections and their scope), GeometricMotivicIntegration §1.1 and scope, SchemeAndStackFoundations §2.16; searched GaloisCharacterizationOfPadicallyClosedFields, QuadraticFormInvariantsPartII and LogicAndDefinabilityInNumberTheoryPartII for `C_i` fields, Tsen, Greenberg, Chevalley–Warning and Terjanian, with no hit on a shared object; Greenberg's theorem: GeometricMotivicIntegration §1.1 and this §1.1 (R01); Tsen's `C_1` statement: SchemeAndStackFoundations §2.16 (C02); nothing else shared.

Source independence: 8 passages compared with 1 source (Greenberg 1966), none shared beyond the quantifier list of Theorem 1, which the mathematics forces; largest share Greenberg, 11 of about 36 locators; contents compared with Greenberg: independent (§§1.1–1.3 follow the order the dependencies force, 1.2 and 1.3 needing 1.1). Fried–Jarden §21.2, the source of Layer 0, could not be read.

Research link: the headline targets are Ax–Kochen 1965 (Artin's conjecture for almost all `p`, lifting), Ax–Kochen 1966 (computable exceptional set), Greenberg 1966 (approximation, `k((t))`) and Lang 1952 with Nagata 1957 (Tsen–Lang); rests on the README's references and on Greenberg's text.

Scope: mainstream mathematics — Greenberg, Publ. Math. IHÉS 31 (1966), read on Numdam; Ax–Kochen, Amer. J. Math. 87 (1965) and Ann. of Math. 83 (1966), Fried–Jarden (Springer 2008), Serre (Springer LNM 5), venues as the README gives them, texts behind paywalls. No cited manuscript is the pull request author's.

## Not verifiable

- Ax–Kochen I (Introduction p.605, Thm. 1 and Cor. pp.610–611, Thm. 5 p.627): JSTOR only; the sources service found no legal copy.
- Ax–Kochen III (Lemma p.444, Thm. 9 pp.445–446): JSTOR only.
- Fried–Jarden §21.2 (Def. 21.2.1, Ex. 21.2.2, Lem. 21.2.3, Prop. 21.2.4, Lems. 21.2.10–21.2.11, Prop. 21.2.12): Springer, paywalled.
- Serre, *Cohomologie galoisienne* II.3.2 Prop. 8, II.3.3(a)–(c), II.4.5: Springer, paywalled.
- Lang 1952 p.384 (the step of §1.3), Nagata 1957, Terjanian 1966: not read; the README cites them through the texts above, and the Terjanian Check was recomputed.

## Source issues

- none

## For the human reviewers

- Tsen's `C_1` statement stands in SchemeAndStackFoundations §2.16 (no Lean carrier for `C_1`) and, as a corollary, in §0.5 here; the description offers that §2.16 cite §0.5 instead. Which roadmap owns it is yours to decide.
- The description says the "for systems" forms of §§0.4, 0.5 and 1.2 (different degrees) are the author's adaptations of Fried–Jarden Prop. 21.2.12 and Greenberg Thm. 2; no locator states them. The variable counts were recomputed and hold.
- Not tested: Fried–Jarden §21.2, which carries Layer 0, and both Ax–Kochen papers could not be read; wording and arrangement were compared with Greenberg 1966 only.
