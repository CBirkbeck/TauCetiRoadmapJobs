# Review of CiFieldsAndArtinsConjecture (pull request #7234 at 041b2c1)
**Verdict:** needs changes

**Summary.** Needs changes: one finding. The three findings of the previous review are repaired, and no stated theorem was found false; but most of Layer 0 (the definition of `C_i`, `C_0` and algebraic closedness, finite fields, Lang–Nagata for systems of one degree, algebraic extensions, Tsen–Lang) is already owned by QuadraticFormInvariantsPartII Layer 5 on main, which this roadmap neither cites nor mentions. There are three small corrections and no format note. The humans are asked about the second owner of Tsen's `C_1` statement, the unsourced "for systems" forms, and the sources that could not be read.

## R01 (P2) — Layer 0 plans again what QuadraticFormInvariantsPartII Layer 5 on main already owns: `C_i` fields, Lang–Nagata, algebraic extensions and the Tsen–Lang theorem

Two roadmaps would each ask an implementer for the same definition and the same six theorems, with two Lean predicates called `IsCi` whose arguments are in opposite orders, and consumers (PositivstellensatzAndHilbertSeventeenth, RealSurfacePeriodIndex and LogicAndDefinabilityInNumberTheoryPartII already cite QuadraticFormInvariantsPartII §5.6 for Tsen–Lang) could not tell which is the library's.

`TauCetiRoadmap/QuadraticFormInvariantsPartII/README.md` on main has, in "Layer 5: `C_i` fields and Kronecker dimension": §5.1 `IsCi i F` with monotonicity in `i` and `C₀ ⟺` algebraically closed; §5.2 the projective dimension theorem (`r` forms of positive degree in `N > r` variables over an algebraically closed field); §5.3 finite fields are `C₁`; §5.4 Lang–Nagata for `r` forms of one degree in `N > r dⁱ` variables, through normic forms (`IsCi.exists_common_zero`); §5.5 algebraic extensions; §5.6 Tsen–Lang (`IsCi.of_trdeg`). Its scope section lists all of these as owned there. Its `IsCi` unfolds to the same property as `IsCi K i` here. Against this, §0.1 here (definition, monotonicity, `C_0`, algebraically closed fields as `C_0` for systems, normic forms), §0.2, the single-form case of §0.3, the single-form half of §0.4 and of §0.5 are the same statements with the same proof routes, and the scope section here says "This roadmap owns: the definitions of `C_i` fields … normic forms; Lang–Nagata for systems of one degree … the Tsen–Lang theorem". The roadmap on main is the earlier owner.

The smallest change: cite QuadraticFormInvariantsPartII §§5.1–5.6 for those statements (in the `*Needs:*` lines of §§0.1–0.5, in a `### From QuadraticFormInvariantsPartII` contract and as a boundary in the scope section), and keep as this roadmap's own targets only what that layer does not state: `C_i(d)`, the property for systems of different degrees with the bound `∑ d_jⁱ`, Chevalley–Warning for systems, the systems forms of the algebraic-extension and Tsen–Lang theorems, and surjectivity of norms over `C_1` fields. In `Suggested.lean` the definitions needed to state the headlines stay (another roadmap's module cannot be imported), with a docstring saying that `IsCi` is QuadraticFormInvariantsPartII's predicate with the arguments in the other order; `IsCi.mono`, `isCi_zero_iff`, `isCiForSystems_zero_of_isAlgClosed`, `IsCi.of_isAlgebraic`, `IsCi.of_isTranscendenceBasis` and `isCi_one_of_isTranscendenceBasis` restate that roadmap's targets and would go, or be marked as its statements.

## C01 — The description's search for existing owners does not mention QuadraticFormInvariantsPartII

Under "Existing owners searched" the description says of roadmap main only that "SchemeAndStackFoundations §2.16 already owns Tsen's theorem", and that Mathlib "has no `C_i` fields, no Tsen". Main also has QuadraticFormInvariantsPartII Layer 5 (R01). Once R01 is repaired the text would say: "QuadraticFormInvariantsPartII §§5.1–5.6 own `C_i` fields, Lang–Nagata for one degree, algebraic extensions and Tsen–Lang; this roadmap cites them and adds the forms for systems of several degrees", and the Dependencies paragraph would list those sections.

## C02 — The route of §1.3 names its main step, "Lang's argument", with no statement of what it is or what it needs

In §1.3 (line 222) the zero modulo `pᵛ` with a unit coordinate, for every `ν`, is the whole content of the theorem beyond §1.1, and the text gives for it only "Lang's argument"; Greenberg's Note 1 (p.62), read at its locator, likewise only points to Lang 1952, p.384, and the description says that page was not read. An implementer is sent to a step nobody here has checked, and a count of `ν` equations in `nν` Witt coordinates does not by itself give a unit coordinate. Either say what the step is and what it uses (and add those inputs to the `*Needs:*` line), or say in the section that the step is Lang 1952, p.384, cited by its locator alone.

## C03 — The module docstring of `Suggested.lean` identifies Greenberg's theorem with a declaration that covers only `k⟦t⟧`

Line 16 says the theorem "is GeometricMotivicIntegration's `greenberg`". That declaration, at the head of that roadmap's pull request, is stated for `PowerSeries k` only; the statement for an arbitrary henselian discrete valuation ring, which §1.1 here uses for `W(k)` in §1.3, is a README target of GeometricMotivicIntegration §1.1 with no Lean declaration. Write "GeometricMotivicIntegration §1.1 (its `greenberg` is the case `k⟦t⟧`)".

## Verified sound

Previous findings at this head: R01 (second owner of Greenberg's theorem) repaired: §1.1 reads "Greenberg's approximation theorem is GeometricMotivicIntegration §1.1", keeps only the consequence for forms, and the description names the dependency. R02 (uniform enumeration in §2.5) repaired: the route now runs through one theory `T₀` with the sentences `α_m`, `β_p` and one enumeration (§4.2 only). R03 repaired: `isCi_one_fractionRing_wittVector` is stated. C01–C04 and N01 applied (corollaries marked; the Tsen bullet names SchemeAndStackFoundations §2.16; argument order `IsCi K i`; the number-field form stated; §0.5 needs §§0.1–0.4).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `HasCommonZeros`, `IsCiOfDegree`, `IsCi`, `IsCiForSystems` | `r = 0`; `n = 0`; `d = 0`; `i = 0` | `r = 0`: empty sum `0`, `n ≥ 1`, any `x ≠ 0`; `d = 0`: constant `1` has no zero, excluded by `0 < d`; `0⁰ = 1` | sound; same property as QuadraticFormInvariantsPartII `IsCi i F` | R01 |
| 0.1 `C_0 ⟺` algebraically closed | monic `g`, `Y^d g(X/Y)` | `y = 0` forces `x^d = 0`; `x² + xy + cy²` over `𝔽_q` | sound | R01 |
| 0.1 algebraically closed is `C_0` for systems | `n = r + 1`; `n = r` | height `≤ r < n` = height of irrelevant ideal; `x, y` in 2 variables: only `0` | sound; equals QuadraticFormInvariantsPartII §5.2 | R01 |
| 0.1 Checks | `p` odd; `p = 2` | `(x² − u y²) − p(z² − u w²)`: norm form of `(u, p)`, anisotropic; four squares over `ℚ₂` anisotropic | sound | none |
| 0.2 Lang–Nagata, one degree | `i = 0`; `r = 1`; `i = 1` | `n > r`: §0.1; `r = 1`: definition; `i = 1` needs `e(n − rd) > rn`, so `e` large: normic forms of large degree needed | sound; Fried–Jarden not read | R01 |
| 0.3 Chevalley–Warning for systems | zero forms; `n = ∑ d_j` | `totalDegree ≤ d_j`; zeros `≡ 0 mod p`, `0` is one, so `≥ 2`; norm form of `𝔽_{q²}`: `2 = 2`, no zero | sound; pin has `char_dvd_card_solutions_of_sum_lt` | none |
| 0.4 algebraic extensions, systems | `[L:K] = e`, infinite `L` | `e` forms per `f_j`, `e ∑ d_jⁱ < n e`; coefficients in a finite subextension | sound | R01 (single form) |
| 0.4 norms | `a = 0`; `x₀ = 0` | `a = 0`: `x = 0`; `x₀ = 0` gives `N(x) = 0`, `x = 0`; `d + 1 > d` | sound; `ha` not needed for truth | none |
| 0.5 Tsen–Lang, single and systems | `j = 0`; `i = 0, j = 1` | `n(s+1) ≥ s∑d^{i+1} + s + ∑d^{i+1} + 1 > s∑d^{i+1} + (ρ+1)∑dⁱ` for `s ≥ (ρ+1)∑dⁱ`; `j = 0` is §0.4 | sound | R01 (single form) |
| 0.5 Checks | `ℂ(t)`, `ℂ(s,t)` | `v_t(x² − s y²)` even, `v_t(t z²)` odd | sound | none |
| 1.1 approximate zeros | `n = 0`; `r = 0`; non-homogeneous `F` | `n = 0`: hypothesis empty; pigeonhole on `m`, `⌊ν/c⌋ − s ≥ 1` gives `y_m ≡ x_m mod t`; holds for all polynomials | sound; Greenberg Thm. 1, Cor. 2 read (p.59) | C03 |
| 1.1 Check | `X² − tY²` | `v(x²)` even, `v(ty²)` odd; `0` is a zero mod every `tᵛ` | sound | none |
| 1.2 `k((t))` is `C_{i+1}`, systems | `k = 𝔽_q`; `i = 0` | truncation over `k[t]` keeps degree; primitive zero over `k[t]` has a unit coordinate in `k[[t]]` | agrees with Greenberg Thm. 2 and proof (p.62) | none |
| 1.2 Checks | `p` odd | `(x² − u y²) − t(z² − u w²)` anisotropic over `𝔽_p((t))` | sound | none |
| 1.3 Lang for `W(k)` | — | Greenberg Note 1: reduce to complete unramified, cite Lang p.384 | statement as in Note 1; route step unchecked | C02 |
| 2.1 `σ(d, n)` | `r = 0` | finitely many monomials per degree; padding variables | sound | none |
| 2.2 Thm. 5; number fields | `r = 0`; `K₂ = (O/𝔭)((t))` | one ring sentence, true in `𝔽_p((t))` by §1.2; residue characteristic `> N` excludes finitely many `𝔭` | sound; Ax–Kochen I not read | none |
| 2.3 lifting; Lang's conjecture | `n = 0`; `r = 0`; `f = 0` | `n = 0`: exclude `p ∣ c_j ≠ 0`; constant series lift in `𝔽_p((t))`; count `≡ 0 mod p`, `0` a zero | sound; source not read | none |
| 2.4 p-rank one | PadicallyClosedFields §3.3, `d = 1` | `F = ℚ_p`; ring reduct of `valLang` equivalence | sound | none |
| 2.5 Thm. 9 | `d = 1, 2, 4`; `p ≤ m`, `p > m` | `q(1) = q(2) = 1`; `2 ∣ q(4)`; `T₀ ∪ {β_p}` = axioms of AxKochenErshov §6.1, complete; `𝔽_p` is `C_1` and `q ≠ 0` for `q ≤ m < p` | sound; source not read | none |
| 2.5 Terjanian Check | all of `(ℤ/4)³`, `(ℤ/8)³`; even triples mod 16 | `G ≡ 1 mod 4` on every triple not all even; `G ≡ 0 mod 16` on even ones; `a ∈ {1,2,3}`; `4b ∈ {4,8,12}` | sound (enumerated) | none |
| 2.5 Checks, `ℚ₂ ≢ 𝔽₂((t))`, sharpness | `x² + 1` | `−1 ≡ 7 mod 8`; `1² = −1` in characteristic 2; quaternary forms in `4 = 2²` variables | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5, Scope | SchemeAndStackFoundations §2.16 | yes, main | yes | `tsen_theorem` includes "`K` is `C_1`" |
| 1.1 | GeometricMotivicIntegration §1.1 | yes, head of its open pull request (new roadmap, another author) | yes | Thm. 1 in Greenberg's generality and Cor. 2 are targets there; its Lean `greenberg` is `k⟦t⟧` only (C03) |
| 1.3 Check | AxKochenErshov §5.5 | yes | yes | universal property of `𝕎 k` |
| Conventions, 2.2 | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | `ax_kochen_ring`; (a) with residue fields isomorphic as `O`-algebras |
| 2.3 | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | (a), `O = ℤ` |
| 2.5 Check | LogicAndDefinabilityInNumberTheory §1.5 | yes | yes | its first Check |
| 2.4 | PadicallyClosedFields §3.3 | yes | yes | fifth bullet, `d = 1` |
| 2.5 | AxKochenErshov §0.2 | yes | yes | residue translation, computable on codes |
| 2.5 | AxKochenErshov §5.3 | yes | yes | equicharacteristic `0`, first bullet |
| 2.5 | AxKochenErshov §6.1 | yes | yes | first bullet, used for one fixed `p` at a time |
| 2.5 | SaturationAndQuantifierElimination §3.3 | yes | yes | `ℤ`-groups elementarily equivalent to `ℤ` |
| 2.5 | SaturationAndQuantifierElimination §4.2 | yes | yes | applied to the single theory `T₀` |
| Layer 0 | (none) | QuadraticFormInvariantsPartII §§5.1–5.6 exist on main | not cited | R01 |

- Source locators checked against the text: 7, all in Greenberg 1966 (Thm. 1, Cor. 1, Cor. 2 on p.59; Thm. 2, its proof, the sentence on Lang's cases, Note 1 on p.62); all agree (Greenberg1966 lines 31–43, 168–179).
- Library declarations opened at the pin: `Ideal.height_le_spanRank` (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`), `MvPolynomial.ringKrullDim_of_isNoetherianRing` (`Mathlib/RingTheory/KrullDimension/Polynomial.lean`), `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (`Mathlib/RingTheory/Nullstellensatz.lean`), `char_dvd_card_solutions_of_sum_lt` (`Mathlib/FieldTheory/ChevalleyWarning.lean`), `FirstOrder.Language.Theory.models_iff_finset_models`, `WittVector.isDiscreteValuationRing`, Tau Ceti `QuadraticForm.not_anisotropic_of_finite` (dimension at least three, every characteristic): all present. Neither library has `C_i` fields, Tsen or Greenberg approximation.
- Cross-roadmap citations resolved: 12 (table above).
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: one line, `UNRESOLVED: … README.md:187: GeometricMotivicIntegration §1.1: no roadmap has that name`; set aside below.
- Elaboration: `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else; the elaborated signatures were compared with the README statements, none lost a binder; the one-term corollaries are now marked as such.
- Downstream use: Ax–Kochen Thm. 5 for systems, 5 clauses: degrees `d_j ≥ 1` → binder; finite set of primes → `Finset ℕ`; `ℚ_p` → Mathlib `Padic`; forms and common zeros → §0.1 (and QuadraticFormInvariantsPartII §5.1 for `C_i`, R01); transfer → LogicAndDefinabilityInNumberTheory §1.5 with §§1.2, 2.1.
- Downstream use: computability of the exceptional set, 4 clauses: computable `q` → Mathlib `Computable`; `C_2(d)` → §0.1; large `p` → AxKochenErshov §§0.2, 5.3, SaturationAndQuantifierElimination §3.3, §1.2; search and decision → SaturationAndQuantifierElimination §4.2 for `T₀`, AxKochenErshov §6.1.

Overlap check: read PadicallyClosedFields (main and the open revision's consumer lines), AxKochenErshov, SaturationAndQuantifierElimination, GaloisCharacterizationOfPadicallyClosedFields, QuadraticFormInvariantsPartII (main and its open revision, which keeps §§5.1–5.6), LogicAndDefinabilityInNumberTheoryPartII, GeometricMotivicIntegration §1.1 and scope, SchemeAndStackFoundations §2.16; `C_i` fields, Lang–Nagata, algebraic extensions and Tsen–Lang: owner QuadraticFormInvariantsPartII Layer 5 (R01); Greenberg's theorem: owner GeometricMotivicIntegration §1.1, cited; Tsen's `C_1` statement: SchemeAndStackFoundations §2.16, named in §0.5; nothing else shared.

Source independence: 6 passages compared with 1 source (Greenberg 1966: Thm. 1, Cor. 2, the proof of Thm. 2, Note 1, the example before the proof, the summary's sentence on approximation), none shared beyond the quantifier list of Theorem 1, which the mathematics forces; largest share Greenberg, 13 of about 35 citations; contents compared with Greenberg: independent (his §1, §2, §3 against §§1.1–1.3, whose order the needs of 1.2 and 1.3 on 1.1 force). Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read.

Research link: the headline targets are Ax–Kochen 1965 (Artin's conjecture for almost all `p`, lifting), Ax–Kochen 1966 (computable exceptional set), Greenberg 1966 (`k((t))`, read) and Lang 1952 with Nagata 1957 (Tsen–Lang); rests on the README's references and on Greenberg's text.

Scope: mainstream mathematics — Greenberg, Publ. Math. IHÉS 31 (1966), read on Numdam; Ax–Kochen, Amer. J. Math. 87 (1965) and Ann. of Math. 83 (1966), DOIs resolve to JSTOR; Fried–Jarden and Serre, Springer, paywalled. No cited work is the pull request author's; Mathlib has Chevalley–Warning, `Padic`, `WittVector`.

## Not verifiable

- Ax–Kochen I (Introduction p.605, Thm. 1 and Cor. pp.610–611, Thm. 5 p.627, including that Thm. 5 is stated for systems): JSTOR only; no legal copy found.
- Ax–Kochen III (Lemma p.444, Thm. 9 pp.445–446, including the "exactly when" form of Thm. 9): JSTOR only.
- Fried–Jarden §21.2 (Def. 21.2.1, Ex. 21.2.2, Lem. 21.2.3, Prop. 21.2.4, Lems. 21.2.10–21.2.11 with inequalities (4)–(6), Prop. 21.2.12): Springer, paywalled.
- Serre, *Cohomologie galoisienne* II.3.2 Prop. 8, II.3.3(a)–(c), II.4.5: Springer, paywalled.
- Lang 1952 (p.384, the step of §1.3), Nagata 1957, Terjanian 1966: no legal copy found; the Terjanian Check was recomputed by enumeration.

Automatic checks set aside as false positives: the section check reports the citation of GeometricMotivicIntegration §1.1 in §1.1 as naming no roadmap; that roadmap is a new folder in another author's open pull request, where §1.1 exists and states what is used, and the description declares the dependency, so the citation is allowed and resolves once that pull request merges.

## Source issues

- none

## For the human reviewers

- Tsen's `C_1` statement stands in SchemeAndStackFoundations §2.16, in QuadraticFormInvariantsPartII §5.6 (as a case, with a pointer to §2.16) and in §0.5 here; `TauCetiRoadmap/CiFieldsAndArtinsConjecture/README.md` lines 155–157.
- The description says the "for systems" forms of §§0.4, 0.5 and 1.2 (several degrees) are the author's adaptations of Fried–Jarden Prop. 21.2.12 and Greenberg Thm. 2; no locator states them. The variable counts were recomputed and hold.
- Not tested: Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read; wording and arrangement were compared with Greenberg 1966 only, the source with the largest share.
- This roadmap depends on GeometricMotivicIntegration §1.1, which exists only in another author's open pull request; the automatic section check fails on that citation until that pull request merges.
