# Review of CiFieldsAndArtinsConjecture (pull request #7234 at 82a9a7b)
**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review (Layer 0 planned again what QuadraticFormInvariantsPartII Layer 5 owns) is repaired, with its three small corrections, and no stated result was found false: the variable counts of §§0.3–0.4, the Terjanian congruences and the route of §2.5 were recomputed. There is one small correction (the `core` key of `metadata.toml`) and one format note, neither blocking. The humans are asked about the unsourced "for systems" forms, the sources that could not be read, and the dependency on a roadmap that is still an open pull request.

## C01 — `metadata.toml` has no `core = true` line

`TauCetiRoadmap/CiFieldsAndArtinsConjecture/metadata.toml` is the single line `topic = "math.LO"`. A roadmap in logic is core, and the sibling roadmaps of the series on main (AxKochenErshov, PadicallyClosedFields) carry `core = true` after the topic; without the key, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — §1.3 narrates how the text was written

In the first step of §1.3 (line 218), "the page was not read for this roadmap" describes the writing of the roadmap rather than the mathematics. "This step is Lang 1952, p.384, cited by its locator alone; Greenberg's Note 1 gives no more than the reference" says the same and stays true.

## Verified sound

Previous findings at this head. R01 (second owner of `C_i` fields, Lang–Nagata, algebraic extensions, Tsen–Lang): repaired. Layer 0 opens "QuadraticFormInvariantsPartII Layer 5 owns `C_i` fields for single forms", §§0.1–0.4 keep only `C_i(d)`, the systems forms and norms, the scope section and a `### From QuadraticFormInvariantsPartII` contract name §§5.1–5.3, 5.5, 5.6, and `Suggested.lean` keeps `IsCi` in that roadmap's argument order with a docstring saying whose it is; `IsCi.mono`, `isCi_zero_iff`, `IsCi.of_isAlgebraic`, `IsCi.of_isTranscendenceBasis`, `isCi_one_of_isTranscendenceBasis` are gone. C01 repaired (the description lists QuadraticFormInvariantsPartII §§5.1–5.6 under the owners searched and under Dependencies). C02 repaired (§1.3: "This step is Lang 1952, p.384, cited by its locator alone"; see N01). C03 repaired (module docstring: "GeometricMotivicIntegration §1.1 (its `greenberg` is the case `k⟦t⟧`)").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `HasCommonZeros`, `IsCiOfDegree`, `IsCiForSystems`, restated `IsCi` | `r = 0`; `n = 0`; `d = 0`; `i = 0` | `r = 0`: sum `0`, `n ≥ 1`, any `x ≠ 0`; `n = 0`: no `x ≠ 0`, excluded by `n > ∑`; `d = 0` excluded by `0 < d`; `0⁰ = 1` | sound; `IsCi` unfolds to QuadraticFormInvariantsPartII's | none |
| 0.1 monotone in `i`; adding variables | `i ≤ j`, `d_j ≥ 1`; `n ≤ m`, `n = 0` | `dⁱ ≤ dʲ`; restriction to first `n` variables stays a form of degree `d_j`, zero extended by `0`; `n = 0` hypothesis false | sound | none |
| 0.1 algebraically closed is `C_0` for systems | `n = r + 1`, `n = r` | `∑ d_j⁰ = r`; §5.2 there: `r` forms, `N > r`; `x, y` in 2 variables only `0` | sound; cited | none |
| 0.1 Checks | `p` odd, `p = 2`; `q` odd, even | `(x² − uy²) − p(z² − uw²)`: valuations even vs odd, anisotropic; `4 > 2¹`; `2 > 2⁰ = 1`; `y = 0 ⇒ x = 0` | sound | none |
| 0.2 Chevalley–Warning for systems | zero forms; `n = ∑ d_j` | `totalDegree ≤ d_j`, `∑ < n`; zeros `≡ 0 mod p`, `0` is one; norm form of `𝔽_{q²}`: `2 > 2` false | sound; pin has `char_dvd_card_solutions_of_sum_lt` | none |
| 0.3 algebraic extensions, systems | `[L:K] = e`; `L/K` infinite | `e` forms of degree `d_j` per `j`, `e∑d_jⁱ < ne`; finitely many coefficients, finite subextension | sound | none |
| 0.3 norms (`IsCi.exists_norm_eq`) | `a = 0`; `x₀ = 0`; `d = 1` | `d + 1 > d¹`; `x₀ = 0 ⇒ N(x) = 0 ⇒ x = 0`; `a = 0`: `x = 0` works, so `ha` is not needed for truth | sound | none |
| 0.4 Tsen–Lang for systems | `j = 0`; `i = 0, j = 1`; `ρ = 0` | `n(s+1) ≥ s∑d^{i+1} + s + ∑d^{i+1} + 1 > s∑d^{i+1} + (ρ+1)∑dⁱ` when `s ≥ (ρ+1)∑dⁱ`; `j = 0` is §0.3 | sound | none |
| 0.4 Checks | `ℂ(t)`, `ℂ(s,t)` | `3 > 2¹`; `v_t(x² − sy²)` even, `v_t(tz²)` odd | sound | none |
| 1.1 approximate zeros | `n = 0`; `r = 0`; `ν = 0` | `n = 0`: no unit coordinate, hypothesis false; pigeonhole on `m`; `⌊ν/c⌋ − s ≥ 1` gives `y_m ≡ x_m mod t` | sound; Greenberg Thm. 1, Cor. 2 read | none |
| 1.2 `k((t))` is `C_{i+1}`, single and systems | `k = 𝔽_q`; `i = 0` | truncation keeps degree, coefficients in `k[t]`; primitive zero over `k[t]` has a coordinate prime to `t` | agrees with Greenberg Thm. 2 and its proof | none |
| 1.2, 1.3 Checks | `p` odd; `ℂ((t))` | `(x² − uy²) − t(z² − uw²)`; `X² − t`: valuations `2v(x)` vs `1` | sound | none |
| 1.3 Lang for `W(k)` | — | Greenberg Note 1: reduce to complete, unramified, then Lang p.384 | statement as in Note 1; first step by locator only, said so | N01 |
| 2.1 `σ(d, n)` | `r = 0`; `n = ∑d_j² + 1` | finitely many monomials per degree; one sentence by adding variables | sound | none |
| 2.2 Thm. 5; number fields | `r = 0`; `K₂ = (O/𝔭)((t))` | ring sentence true in every `𝔽_p((t))`; both residue fields `O/𝔭` as `O`-algebras; `O/𝔭` finite so `C_1` for systems | sound; source not read | none |
| 2.3 lifting; Lang's conjecture | `n = 0`; empty `ℚ`-variety; `r = 0` | `n = 0`: exclude `p ∣ c_j ≠ 0`; `1 ∈` ideal over `ℚ` gives `N ∈` ideal over `ℤ`; count `≡ 0 mod p` with `0` a zero; reduction nonzero | sound; source not read | none |
| 2.4 p-rank one | `d = 1` | PadicallyClosedFields §3.3 fifth bullet: `F = ℚ_p` | sound | none |
| 2.5 Thm. 9 | `p > m`, `p ≤ m` | `T = T₀ ∪ {α_m}`; `𝔽_p` is `C_1(e)` all `e`, `q ≠ 0` for `q ≤ m < p`; `T₀ ∪ {β_p}` complete by AxKochenErshov §6.1; empty product `q = 1` | sound; source not read | none |
| 2.5 Terjanian Check | all of `(ℤ/4)³` not all even; even triples mod 16 | `G mod 4 ∈ {1}`; `G mod 16 ∈ {0}`; `a ∈ {1,2,3}`; `4b ∈ {4,8,12}` | sound (enumerated) | none |
| 2.5 Checks, `ℚ₂ ≢ 𝔽₂((t))`, sharpness | `x² + 1` | `−1 ≡ 7 mod 8`; `1² = −1` in characteristic 2; `4 = 2²` variables | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1 | QuadraticFormInvariantsPartII §§5.1–5.2 | yes, main | yes | `IsCi i F`, monotone, `C₀`; projective dimension theorem |
| 0.2 | QuadraticFormInvariantsPartII §5.3 | yes | yes | comparison only |
| 0.3, 1.3 | QuadraticFormInvariantsPartII §5.5 | yes | yes | algebraic extensions, finite or not |
| 0.4, 1.2 | QuadraticFormInvariantsPartII §5.6 | yes | yes | `IsCi.of_trdeg`, declared in its `Suggested.lean` |
| 0.4, Scope | SchemeAndStackFoundations §2.16 | yes, main | yes | `tsen_theorem` includes "`K` is `C_1`" |
| 1.1 | GeometricMotivicIntegration §1.1 | yes, head of its open pull request (new roadmap, another author) | yes | Thm. 1 in Greenberg's generality and Cor. 2 are targets there |
| 1.3 Check | AxKochenErshov §5.5 | yes | yes | universal property of `𝕎 k` |
| Conventions, 2.2, 2.3 | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | `ax_kochen_ring`; (a) for allowed local fields, coefficients from `O[[t]]` |
| 2.5 Check | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | its first Check |
| 2.4 | PadicallyClosedFields §3.3 | yes | yes | fifth bullet |
| 2.5 | AxKochenErshov §§0.2, 5.3, 6.1 | yes | yes | residue translation computable on codes; equicharacteristic `0`; axioms of `Th(ℚ_p)` |
| 2.5 | SaturationAndQuantifierElimination §§3.3, 4.2 | yes | yes | `ℤ`-groups equivalent to `ℤ`; consequences of an enumerable theory |

- Source locators checked against the text: 7, all in Greenberg 1966 (Thm. 1, Cors. 1–2, printed p.59, Greenberg1966 lines 31–43; Thm. 2, its proof, the sentence on Lang's cases, Note 1, printed p.62, lines 168–179); all agree.
- Library declarations opened at the pin: `char_dvd_card_solutions_of_sum_lt` (`Mathlib/FieldTheory/ChevalleyWarning.lean`), `FirstOrder.Language.Theory.models_iff_finset_models` (`Mathlib/ModelTheory/Satisfiability.lean`), `WittVector.isDiscreteValuationRing` (`Mathlib/RingTheory/WittVector/DiscreteValuationRing.lean`), Tau Ceti `QuadraticForm.not_anisotropic_of_finite` (`TauCeti/LinearAlgebra/QuadraticForm/FiniteField.lean`, dimension at least three, every characteristic). Neither library has `C_i` fields, Tsen or Greenberg approximation.
- Cross-roadmap citations resolved: 12 rows above, each opened on main or at the open head.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: one line, `UNRESOLVED: TauCetiRoadmap/CiFieldsAndArtinsConjecture/README.md:178: GeometricMotivicIntegration §1.1: no roadmap has that name`; set aside below.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else; every binder is in each declaration's own signature and the elaborated types agree with the README statements. Padding: the declarations that follow by unfolding or in a few lines are each marked *Corollary* or *Check* in their docstrings.
- Downstream use: Ax–Kochen Thm. 5 for systems, 5 clauses: degrees `d_j ≥ 1` → binder; finite set of primes → `Finset ℕ`; `ℚ_p` → Mathlib `Padic`; forms and common zeros → §0.1; transfer → LogicAndDefinabilityInNumberTheory §1.5 with §§1.2, 2.1. Stated as `exists_finset_hasCommonZeros_padic`; it elaborates with no further hypothesis.
- Downstream use: computability of the exceptional set, 4 clauses: computable `q` → Mathlib `Computable`; `C_2(d)` → §0.1; large `p` → AxKochenErshov §§0.2, 5.3, SaturationAndQuantifierElimination §3.3, §1.2; search and decision → SaturationAndQuantifierElimination §4.2 for `T₀`, AxKochenErshov §6.1. Stated as `exists_computable_exceptional`.

Overlap check: read PadicallyClosedFields (main and its open revision), GaloisCharacterizationOfPadicallyClosedFields, LogicAndDefinabilityInNumberTheoryPartII and QuadraticFormInvariantsPartII (main and its open revision, which keeps §§5.1–5.6), AxKochenErshov, SaturationAndQuantifierElimination, GeometricMotivicIntegration §1.1, SchemeAndStackFoundations §2.16; `C_i` fields for single forms, Lang–Nagata, algebraic extensions, Tsen–Lang: owner QuadraticFormInvariantsPartII Layer 5, cited; Greenberg's theorem: owner GeometricMotivicIntegration §1.1, cited; Tsen's `C_1` statement: SchemeAndStackFoundations §2.16, named in §0.4; nothing else shared.

Source independence: 6 passages compared with 1 source (Greenberg 1966: Thm. 1, Cor. 2, the proof of Thm. 2, Note 1, the definition of `C_i` before Thm. 2, the sentence on Lang's cases), none shared beyond the quantifier list of Theorem 1, which the mathematics forces; largest share Greenberg, about 8 of about 30 locators in the layers (Serre 6, Fried–Jarden and Ax–Kochen between 5 and 7 each); contents compared with Greenberg: independent (his §1, §2 against §§1.1–1.3, whose order the needs of 1.2 and 1.3 on 1.1 force). Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read.

Research link: the headline targets are Ax–Kochen 1965 (Artin's conjecture for almost all `p`, lifting), Ax–Kochen 1966 (computable exceptional set), Greenberg 1966 (`k((t))`, read) and Lang 1952 with Nagata 1957 (Tsen–Lang); rests on the README's references and on Greenberg's text.

Scope: mainstream mathematics — Greenberg, Publ. Math. IHÉS 31 (1966), read on Numdam; Ax–Kochen, Amer. J. Math. 87 (1965) and Ann. of Math. 83 (1966), DOIs resolve to JSTOR; Fried–Jarden and Serre, Springer, paywalled. No cited work is the pull request author's; Mathlib has Chevalley–Warning, `Padic`, `WittVector`.

## Not verifiable

- Ax–Kochen I (Introduction p.605, Thm. 1 and Cor. pp.610–611, Thm. 5 p.627, including that Thm. 5 is stated for systems): the DOI resolves to JSTOR only; no legal copy found.
- Ax–Kochen III (Lemma p.444, Thm. 9 pp.445–446, including the "exactly when" form of Thm. 9): the DOI resolves to JSTOR only.
- Fried–Jarden §21.2 (Def. 21.2.1, Lem. 21.2.3, Prop. 21.2.4, Prop. 21.2.12): Springer, paywalled.
- Serre, *Cohomologie galoisienne* II.3.2 Prop. 8, II.3.3(a)–(c), II.4.5: Springer, paywalled.
- Lang 1952 (p.384, the first step of §1.3), Nagata 1957, Terjanian 1966: no legal copy found; the Terjanian Check was recomputed by enumeration.

Automatic checks set aside as false positives: the section check reports the citation of GeometricMotivicIntegration §1.1 in §1.1 as naming no roadmap; that roadmap is a new folder in another author's open pull request, where §1.1 exists and states what is used, and the description declares the dependency, so the citation is allowed and resolves once that pull request merges. The scan of backticked names reports `IsCi.of_trdeg` in the supplier contracts as a name `Suggested.lean` does not declare; it is QuadraticFormInvariantsPartII's declaration, cited there as that roadmap's.

## Source issues

- none

## For the human reviewers

- The description says the "for systems" forms of §§0.3, 0.4 and 1.2 (several degrees) are the author's adaptations of Fried–Jarden Prop. 21.2.12 and Greenberg Thm. 2; no locator states them. The variable counts were recomputed and hold.
- Not tested: Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read; wording and arrangement were compared with Greenberg 1966 only, the source with the largest share.
- This roadmap depends on GeometricMotivicIntegration §1.1, which exists only in another author's open pull request; the automatic section check fails on that citation until that pull request merges.
- Tsen's `C_1` statement stands in SchemeAndStackFoundations §2.16 and, as a case, in QuadraticFormInvariantsPartII §5.6; §0.4 here adds the systems form and names both (`TauCetiRoadmap/CiFieldsAndArtinsConjecture/README.md` lines 147–149).
