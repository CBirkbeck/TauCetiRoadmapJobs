# Review of SymmetricFunctions (pull request #3416 at edbec12)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked example was found false, both findings of the previous review are repaired, `Suggested.lean` elaborates at the pins with `sorry` as its only warning, and the dependency check reports no problem. There is one small correction (two layer summaries still credit Tau Ceti with objects the pinned library lacks) and six format notes, none blocking. Left to the humans: Macdonald and Stanley, the two most cited sources, could not be read, and the author's open question about the completed ring that MotivicStructuresInModuliOfCurves asks of SchurWeyl.

## C01 — Two "Dependencies" paragraphs still attribute the stable ring and the Hopf structure to Tau Ceti

A reader who looks in the pinned Tau Ceti for what these paragraphs name finds nothing. The Dependencies of Layer 1 (line 297) read "Tau Ceti's stable ring and finite Schur theory", and those of Layer 2 (line 455) "Tau Ceti's Hopf structure, skew tableaux and Littlewood–Richardson tableaux". At the pin `TauCeti/RingTheory/MvPolynomial/Symmetric/` has no stable ring and no Hopf structure; the `*Needs:*` lines of §§1.1 and 2.1 and the supplier contracts already say correctly that these are SchurWeyl §7.5 and §7.7. Skew semistandard tableaux and Littlewood–Richardson tableaux are in the pinned library (`Combinatorics/Young/SkewTableau.lean:78`, `LittlewoodRichardson/Basic.lean:71`), so only the two objects need moving: "SchurWeyl §7.5 for the stable ring and the power-sum norms; Tau Ceti's finite Schur theory" and "SchurWeyl §7.7 for the Hopf structure; Tau Ceti's skew tableaux and Littlewood–Richardson tableaux".

## N01 — §3.2 states the hook-content formula "for a diagram λ with at most n rows" (line 493) and seven lines later says "No bound on the number of rows is assumed" (line 500)

The second sentence is the one the Lean statement follows, and the formula is true without the bound (both sides vanish through the cell `(n, 0)`); the clause at line 493 would go, or read "for every diagram λ".

## N02 — The Dependencies paragraphs of Layers 2–5 omit suppliers that their own `*Needs:*` lines cite

Layer 2 omits SchurWeyl §§7.1, 7.5 and 7.7 (§§2.1–2.3); Layer 3 omits SchurWeyl §§7.5 and 7.7 (§3.1); Layer 4 omits SchurWeyl §7.7 (§4.4); Layer 5 omits SchurWeyl §§7.1, 7.5 and 7.7 (§§5.1, 5.3).

## N03 — Three definitions of `Suggested.lean` are named nowhere in the README

`productAlphabet`, `qInt` and `principalSpecialization` could be named on the "Suggested form" lines of §§1.5 and 3.2, as `descents` and `majorIndex` are in §5.3.

## N04 — "no open Mathlib pull request proposes one" (supplier contract "From Mathlib", line 1160) will date

The sentence before it, on what Mathlib states, is a fact at the pin and suffices.

## N05 — The pinned Tau Ceti has the ungrouped form of the `h ⊗ m` identity, which §1.5 does not name

`TauCeti.aeval_hsymm_prod_eq_sum_finsuppAntidiag` (`RingTheory/MvPolynomial/Symmetric/Complete/Basic.lean:129`) expands `h_n` of the products `f_i g_j` as a sum over exponent vectors of `∏_i f_i^(l_i) h_(l_i)(g)`; grouping the exponent vectors by their partition gives `sum_hsymmPart_mul_msymm`. It is not the target, but it is the natural input and would be listed in the `*Needs:*` of §1.5 and under "From Tau Ceti".

## N06 — The power-sum form of the Cauchy identity in two finite alphabets is statable at the pins and would complete the first headline

The Summary's first theorem has three forms; `Suggested.lean` states the `h ⊗ m` form and the pin has the Schur form. Over a ℚ-algebra, `Σ_(μ ⊢ n) z_μ⁻¹ p_μ(x) p_μ(y) = h_n(x_i y_j)` uses only `MvPolynomial.psumPart`, `TauCeti.zPart` and `productAlphabet`. Offered, not required.

## Verified sound

Earlier findings, at this head:

- R01 (declarations cited as Tau Ceti's that the pin lacks): repaired. The Summary now reads "RepresentationTheory/SchurWeyl builds Λ with its Schur basis"; every backticked library name in the README resolves at the pins; the stable ring, skew Schur polynomial, λ-rings and Gaussian binomials are cited by roadmap section. Residue: C01.
- R02 (q-hook formula owned by FiniteReductiveGroups §5.5): repaired. §3.3 says "The value on `s_λ` over ℤ is the q-hook formula that FiniteReductiveGroups §5.5 states in `ℤ⟦t⟧`", and the scope section names it.
- C01 (count at `q = 1`): repaired, now a Check of §3.2. C02: repaired, both docstrings say "A sanity check … not a headline". C03: repaired in the description ("against the pinned libraries"). N01–N04: repaired (no pull-request number in the README; "Suggested form" lines; "for `m ≥ 1`"; "over a field, with finite-dimensional components").

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 1.1 monomial basis, product rule | `m_1²`; `m_1 m_11`; one variable; `∏(1+x_i)` | `m_2 + 2m_11`; `m_21 + 3m_111`; `m_11 ↦ 0`, `m_2 ↦ x²`; unbounded degree | true |
| 1.2 bases, forgotten basis | degree 2 over ℤ and 𝔽₂ | index 2; `p_2 = p_11` mod 2; `f_2 = −m_2`, `f_11 = m_2 + m_11` | true; GR 2.4.1, 2.4.3 read |
| 1.3 `N`, `M`, `L`, Gale–Ryser | n = 2; n = 0 | `M_((2),(2)) = 0`, `(1,1)` does not dominate `(2)`; `L_(11,11) = 2`, `L_(11,2) = 1`, `L_(2,11) = 0` | true |
| 1.5 dual-basis criterion, kernels | n = 2; d = e = 1 | `h_2⊗m_2 + h_11⊗m_11`; `⟨m_2,m_2⟩ = 2`; `(xy)ⁿ`; `xy`, 0 | true; GR 2.5.1, 2.5.15, 2.5.17 read |
| 2.1 adjoints, Bernstein, straightening | `α = (1,2)`, `(0,2)`, `(3,−1)`; `B_1(h_1)` | 0; `h_2 − h_1² = −s_11`, `β = (1,2)`; zero row since `β_1 = −1`; `h_1² − h_2` | true; GR 2.5.14, 2.8.1, 2.9.1 read |
| 2.2 skew Schur, coproduct (headline) | `(2,1)/(1)`; `(2,2)/(1)`; `(1,1)/(2)` | `s_2 + s_11 = h_1²`; `s_21`; 0 | true |
| 2.3 skew Jacobi–Trudi (headline), Giambelli, ribbons | `(2,1)/(1)`, l = 2; `(2,2)`; `r_21`, `r_12` | det `[[h_1,h_3],[0,h_1]] = h_1²`; `s_21s_1 − s_2s_11 = s_22`; both `h_2h_1 − h_3` | true |
| 2.4 skew Cauchy | `λ = μ = (1)`, a = b = 1; bidegrees | left `2 s_1⊗s_1`; right `s_1⊗s_1 + C_1`; `(a−k)+k`, `(b−k)+k` | true; matches GR Ex. 2.5.11(b) |
| 3.1 convolution | inverse of evaluation at x | `h_1 ↦ −x`, `h_n ↦ 0`, `e_n ↦ (−x)ⁿ` | true |
| 3.2 hook-content (headline) | `(2,1)`, n = 2; `(1,1)`, n = 2, 1; q = 1, n = 3; n = 0 | `(q+q²)[3] = q[2][3]`; `q[2]`; `0 = 0`; `8·3 = 3·4·2`; `0 = [0]` | true |
| 3.3 stable principal specialization | `s_11`; `s_21`; truncation | `q/((1−q)(1−q²))`; `q + 2q² + 3q³ + 5q⁴`; variables `q^i`, i ≥ n, give degree ≥ n > k | true |
| 3.4 exponential specialization | `h_1·h_1`; `s_21` | `C(2,1) = 2`; `2t³/6` | true |
| 3.5 MacMahon, bijection | (1,1,1); (1,2,1); (2,2,2) at q = 1; entry range | `1+q = [2]`; `[2][3] = (1+q+q²)[1][2]`; `240/12 = 20`; `i ≤ T(i,j) ≤ c+i` | true; shift `b·a(a−1)/2 = n(λ)` |
| 4.1 Adams operations | `ψ_2(e_2)`; `ω ψ_n` on `p_λ`; `V_2` | `m_22`; ratio `(−1)^((n−1)k)`; `⟨p_2,h_2⟩ = 1 = ⟨h_1,h_1⟩` | true |
| 4.2 λ-structure, universal property (headline) | a = d, −1; `λ²(1+q)`, `λ²(2)` | `C(d,n)`, `p_n ↦ d`; `(−1)ⁿ`, `h_n ↦ 0` (n ≥ 2), `p_n ↦ −1`; `q`, `1` | true |
| 4.3 plethysm, uniqueness (headline) | `h_2[h_2]`, `e_2[h_2]`; `h_2[2p_1]`; ω rule | `s_4+s_22`, `s_31`, difference `m_4+m_22`; `2h_2 + h_1²`; `ω(h_2[h_2]) = h_2[e_2]` | true; uniqueness by torsion-freeness of `Λ_ℤ` |
| 4.4 substitutions | `1+q`; `1−q`; `X(1−t)` at t = 1; `X/(1−q)` | `1+q+q²`, `q`, `1+q²`; `1−q`; `h_2 − h_1² + e_2 = 0`; `h_1/(1−q)` | true |
| 4.5 Ω, Littlewood | degree 2; unique μ for Pieri; `(2,1)` | `h_2+e_2`, `h_2`, `e_2`; `μᵗ_j = 2⌊λᵗ_j/2⌋`; contains `(1,1)` | true |
| 4.6 internal coproduct and product | `s_21∗s_21`; `p_2∗p_2`; distributivity | character `(4,0,1) = (1,1,1)+(1,−1,1)+(2,0,−1)`; `2p_2`; `f[(X+Y)Z]` both sides | true; GR Ex. 2.9.4, Rem. 2.9.5 read |
| 4.7 cycle index, Pólya | 4-cycle group, 2 colours; `h_2[h_2]`; dihedral group | `(16+4+4)/4 = 6`; `m_4+m_31+2m_22+2m_211+3m_1111`; `(p_1⁴+2p_1²p_2+3p_2²+2p_4)/8` | true |
| 5.1 QSym | `M_1M_1`; `M_1M_11`; `S(M_11)` | `M_2+2M_11` (one merge, two shuffles); `M_21+M_12+3M_111`; `M_11+M_2` | true |
| 5.2 P-partitions | chain, both labellings; antichain | `F_2`, `F_11`; `F_2+F_11` | true; GR 5.2.10, 5.2.11 read, same convention |
| 5.3 Gessel (headline), maj, comaj | `(2,1)`; `(2,2)`; `(1,1)` | maj 2, 1, comaj 1, 2, `(q+q²)[3] = q[3]!`; `(q²+q⁴)[3][2][2] = q²[4]!`; `F_11` | true; `comaj(αʳ) = maj(α)` |
| 5.4 NSym duality | n = 3, `α = β = (2,1)` | `021` self-inverse; `120⁻¹ = 201`, descent `{1}`; count 1 = `⟨s_21,s_21⟩` | true; GR 5.4.2, 5.4.3, 5.4.10 read |
| 5.5 universal property | `B = Λ`, `h_2`, `e_2` | `M_2+M_11`; `M_11` | true; GR 7.1.3 and ABS introduction read |
| Lean `sum_hsymmPart_mul_msymm`, `sum_schur_mul_schur_transpose` | n = 0; d = e = 1 | `1 = 1`; `(xy)ⁿ`; `xy` for n = 1, 0 for n ≥ 2 | true; not at the pin (N05) |
| Lean `exists_zeroOne_matrix_iff_dominates` | n = 0; `μ = ν = (2)` | r = c = 0, both true; no matrix, `(1,1)` does not dominate `(2)` | true |
| Lean hook-content | n = 0, `μ = ∅`, `(1)`; more than n rows | `1 = 1`; `0 = qInt 0`; cell `(n,0)` gives `qInt 0`, Schur polynomial 0 | true (N01) |
| Lean `sum_planePartition_mul_prod` | a = 0; c = 0; (1,2,1) | `1 = 1`; one term; `1+q+q²` | true |
| Lean Gessel, `descents`, `majorIndex`, major-index formula | `μ = ∅`; `(1,1)`, d = 2; `(2,2)` | `1 = 1`; `x_0x_1`, D = {0}; `q²+q⁴` | true |

- Source locators checked against the text: 16 in Grinberg–Reiner (2.4.1, 2.4.3, 2.5.1, 2.5.11, 2.5.14, 2.5.15, 2.5.17, 2.8.1, 2.9.1, 2.9.4, 2.9.5, 5.2.10, 5.2.11, 5.4.2, 5.4.3, 5.4.10) plus 7.1.3, and 1 in Aguiar–Bergeron–Sottile; all at the cited numbers and supporting the statements.
- Library declarations opened at the pin: 16 (`Kostka.lean:298`, `Dominance.lean:70`, `Interlacing.lean:88`, `VerticalStrip.lean:69`, `RimHook.lean:111`, `LittlewoodRichardson/Basic.lean:71`, `Schur/LittlewoodRichardson.lean:313`, `StandardTableau/Basic.lean:37`, `ClassSize.lean:77`, `WeylModule/Dimension.lean:85`, `HookContent.lean:139`, `Schur/Cauchy.lean:71`, `Complete/Basic.lean:129`, `SkewTableau.lean:78`, Mathlib `Cycle/Type.lean:564`, `Composition.lean:269`); argument orders agree with the Conventions.
- Cross-roadmap citations resolved on main: SchurWeyl §§4.4, 7.1, 7.2, 7.5, 7.6, 7.7; SchemeKTheoryOperations §§6.2.1, 6.2.2; ArithmeticStatisticsPartIV §3.2; FiniteReductiveGroups §5.5; HabiroNahmSeries §5.1; HabiroCyclotomicCompletions §1.1; SmoothRepresentationsOfLocalGroups §SR.4.3; each exists and says what is claimed.
- Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: nine `sorry` warnings and nothing else; no `set_option`, no sorry'd data, `import Mathlib` and four Tau Ceti modules; the sixteen elaborated types were compared with the README statements and none lost a binder.
- One-tactic probe on a copy: none of the nine theorems closes with `rfl`, `simp`, `simp` with the seven definitions unfolded, or `infer_instance`; library search closed none.
- Headlines: Cauchy (finite forms stated), hook-content, Gessel and the major-index formula are stated; the dual-basis criterion, coproduct formula, skew Jacobi–Trudi, plethysm and the universal property are named in the module docstring with the missing carrier, which was confirmed absent at the pin. No change outside the folder.
- Ownership by object, searched across main and the open heads: NonintersectingPathsAndLGV counts flagged skew tableaux and has MacMahon at `q = 1` only as an Example; the Giambelli formula of TensorProductCombinatorics §6.4 is the one for Schubert classes; TypeAHeckeAlgebras §4.8 uses particular specializations of SchurWeyl's ring and defines no general notion.

Overlap check: read SchurWeyl (main and its open revision), NonintersectingPathsAndLGV, HallAlgebraOfFiniteAbelianPGroups, TypeAHeckeAlgebras, ClassicalGroups, and also TensorProductCombinatorics and FiniteReductiveGroups; q-hook formula in `ℤ⟦t⟧`: owner FiniteReductiveGroups §5.5, cited here; nothing else shared.

Source independence: 18 passages compared with 2 sources (Grinberg–Reiner, Aguiar–Bergeron–Sottile), none shared beyond formulas; largest share Macdonald, 21 of 64 locators; Macdonald's text and contents page could not be read, so its comparison rests on the README's own locators (Layer 1: I.2, I.6, I.7, I.4; Layer 2: I.5, I.3; Layer 3: I.2, I.3, I.5; Layer 4: I.8, I.2, I.5, I.7; Layer 5: none), not a run in order; contents compared with Grinberg–Reiner (§§2.1–2.9, 5.1–5.4, 7.1): independent.

Research link: Layer 5 states the terminal-object theorem of Aguiar, Bergeron and Sottile (2006, read) and the QSym–NSym duality of Gelfand et al. (1995) and Malvenuto–Reutenauer (1995), per the README's references; Layer 4's plethystic calculus is what MotivicStructuresInModuliOfCurves and TypeAHeckeAlgebras §1.7 on main use (their READMEs).

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*: no legal copy; all its locators unchecked, including the only locators of the sampled §§1.3, 3.2, 3.3, 3.4, 4.7 (with Stanley) and 4.2, 4.3; those statements were verified by computation only.
- Stanley, *Enumerative Combinatorics* 1 and 2: no legal copy; all its locators unchecked.
- Gessel, Theorem 1: no legal copy; Grinberg–Reiner attributes the proof of its Theorem 5.2.11 to it.
- Zelevinsky §4.20, Knutson Chapter I, Loehr–Remmel, Malvenuto–Reutenauer: cited by locator only.
- Luoto–Mykytiuk–van Willigenburg, Chapter 3: no legal copy.
- Gelfand et al., *Noncommutative symmetric functions*: the README gives no locator in it, so nothing was compared.
- The supplier contract's account of the Zulip thread "Symmetric Functions" and its claim that no open Mathlib pull request proposes a ring of symmetric functions: not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald has the largest share of the locators (21 of 64) and Stanley the second (17); neither text nor contents page could be read, so wording and arrangement were not compared with them.
- **Scope.** MotivicStructuresInModuliOfCurves (main, supplier contracts) asks SchurWeyl for a completed ring `Λ̂((h))` as a filtered special λ-algebra; §§1.4 and 4.5 here build `Λ̂` over a special λ-ring with no Laurent variable. The description leaves open whether they share a carrier.
