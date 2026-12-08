# Review of MacdonaldPolynomials (pull request #4803 at 68d17fd)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the finite existence and uniqueness theorem is now stated in `Suggested.lean`, and the q=0 comparison of §2.3 names its supplier and owns the `Q` statement), and every formula, example and Lean statement I recomputed is correct. There are two small corrections, two format notes and one question, none blocking. For the humans: Macdonald's book, which carries almost all the locators, and Stanley's paper could not be read legally, so no equation number or page was checked and the wording and arrangement were not compared with them.

## C01 — The description says the README lists the elaboration pins, and it no longer does

"Elaboration dependency pins are listed separately in the README." The section that held them was removed at this head; the README now ends with "Native statements" and "Authorship and sources" and names no commit. Drop the sentence, or say that the pins are those of the repository's manifest.

## C02 — The "q-Pochhammer product" of §2.1 has no coefficientwise meaning over `Q(q,t)`

In §2.1 (line 87), "The q-Pochhammer product is interpreted coefficientwise" refers to a product the README does not display, and over `F = Q(q,t)` it cannot be read that way: the coefficient of `x_1 y_1` in `∏_{r≥0} (1 − t x_1 y_1 q^r)/(1 − x_1 y_1 q^r)` is `Σ_{r≥0} (1−t) q^r`, an infinite sum that exists only after completing in q, where it is `(1−t)/(1−q)`. The exponential displayed above it is the kernel and needs no such completion. Either say that the kernel is defined by the exponential and that the product form is its expansion in `Q(t)((q))`, or drop the sentence.

## N01 — Abbreviated roadmap name

"DAHA §3.2" (§3.2, line 161) and "DAHA consumes §§1–2" (line 172) mean DoubleAffineHeckeAlgebras; write the roadmap's name, as §2.3 does.

## N02 — Two loose ends in Layer 3

In §3.1, "For real α>0 prove regularity and positivity" does not say of what; presumably that the coefficients of `P_λ^(α)` have no pole at α>0 and that the α-form is positive definite. In §3.2 the α=1 comparison with Schur functions uses the stable Schur basis (SchurWeyl §7.5), which the `*Needs:*` line does not list.

## Questions for the author

- The docstring of `exists_unique_macdonald` puts VI.4 (4.7) and (4.15) at "pp323–325", while §1.2 puts (4.7)–(4.13) at pp321–324 and (4.15)–(4.16) at pp324–325. On which page is (4.7)? I had no legal copy of the book to check.

## Verified sound

Previous findings at this head: R01 repaired (`exists_unique_macdonald` is stated with `AlgebraicIndependent ℚ ![q, t]` and `μ.parts.card ≤ N`; the module docstring now says the stable constructions "belong to this roadmap"). R02 repaired (§2.3: "with the monic polynomial of SmoothRepresentationsOfLocalGroups §SR.4.3", and "The finite Q-comparison belongs here"). C01 repaired (§1.1: "every coefficient of `D_N^r` `m_λ` lies in ℤ[q,t]"). C02 repaired ("poles at t=1 and degenerates at q=1"). C03 repaired (SchurWeyl §§7.5, 7.9; Mathlib `PowerSeries`, `LaurentSeries`). N01–N04 repaired (no pull-request numbers or hashes, formulas in code spans, docstrings and names present, the `D_2^1(x_1+x_2)` Check added). The two locator questions were answered by changed locators (Stanley 1.1 and 5.6; VI.4 (4.15)–(4.16)).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 operator `D_N^r`, diagonal | N=1 r=1; N=2 r=2 on 1; N=2 r=1 on `x_1+x_2` and on `m_2`; r=0; r>N | `f(qx)`; `t`; `(qt+1)(x_1+x_2)`, variant `(q+t)(…)`; `(tq²+1)m_2+(1−t)(1−q²)m_11`; id; 0 | consistent with `e_r(q^{λ_i}t^{N−i})` | none |
| `difference` (Lean) against 1.1 | exponent `r*(r−1)/2` at r=0,1,2; denominators | 0, 0, 1; `x_i − x_j` with i∈I, j∉I, nonzero in the fraction field | matches | none |
| `difference_preserves` | arbitrary field; N=0,1; r>N | `a_δ·D m_λ` alternating over `ℤ[q,t]`; empty sum 0 = image of 0 | true at Lean generality, as §1.1 now says | none |
| `difference_commutes` | generic q,t; specialisation; f symmetric over any k | identity in `ℤ[q,t][x]` on each `m_λ`, which span symmetric polynomials over k | true | none |
| 1.2 `exists_unique_macdonald` | μ=(2), (1,1), N=2; n=0; N=0; ν with more than N parts; r>N | `c(1−q)(1−qt)=(1−t)(1−q²)` gives `c=(1−t)(1+q)/(1−qt)`; `D^1 x_1x_2=q(1+t)x_1x_2`, `D^2=q²t`; P=1; `msymm`=0; e=0 | exists; unique since `Σ q^{ν_i}t^{N−i}` separates partitions | none |
| Conventions: form, `b_λ` | sign on (0,1); t=1; q=1 | positive; pole; zero | sound | none |
| 2.1 Cauchy kernel, `ω_{q,t}`, inversion | `(1−q^{−r})/(1−t^{−r})`; coefficient of `x_1y_1` in the product form | `(t/q)^r(1−q^r)/(1−t^r)`; `Σ_r (1−t)q^r`, not in `Q(q,t)` termwise | identities correct; product sentence loose | C02 |
| 2.2 skew functions | adjoint for the deformed form against SymmetricFunctions §2.1 | defined here in the dual P, Q bases; coproduct SchurWeyl §7.7 | sound | none |
| 2.3 boundaries | `P_(2)` at q=t, t=1, q=0; SR.4.3 formula for (2), N=2; `b_λ(0,t)` denominators | `m_11` coefficient 1, 0, `1−t`; `m_2+(1−t)m_11`; `1−q^{a+1}t^l → 1` | P and Q comparisons true, regular at q=0 | none |
| 3.1 Jack, `c_λ(α)` | λ=(2), (1,1) | `c=α+1`, 2; `J_(2)=(α+1)m_2+2m_11`, `J_(1,1)=2m_11`; `m_(1^2)` coefficient 2 = 2! | examples correct | N02 |
| 3.2 degeneration | `P_(2)` under q=e^{αh}, t=e^h; power-sum ratio; independence of `e^{αh}`, `e^h` | `2/(α+1)`; α; exponents `iα+j` distinct | agrees with 3.1; substitution is a field map | N02 |

- Downstream use: finite-variable `P_λ` (DoubleAffineHeckeAlgebras §2.2), 7 clauses: generic q,t → Mathlib `AlgebraicIndependent`; partition → `Nat.Partition`; `ℓ(λ) ≤ N` → Mathlib; `m_λ` → `MvPolynomial.msymm`; dominance → Tau Ceti `Nat.Partition.Dominates`; `D_N^r` → §1.1 `difference`; existence and uniqueness → §1.2 `exists_unique_macdonald`.
- Downstream use: Jack basis at α=2 (FiniteGelfandPairsAndZonalPolynomials §3.2), 6 clauses: `Λ` over `Q(α)` and power sums → SchurWeyl §7.5 (`[Algebra ℚ R]`); `z_λ` → Tau Ceti `zPart`; α-form, `P^(α)`, `c_λ`, `J = c_λ P` → §3.1; regularity at α=2 → §3.1. Not statable at the pins (no stable ring).
- Downstream use: stable norm, Pieri and evaluation (DoubleAffineHeckeAlgebras §3.2), 4 clauses: stable `P`, `Q`, form → §1.2 and Conventions; inversion and `ω_{q,t}` → §2.1; skew functions → §2.2; closed `b_λ` → owned there, not assumed here (§2.3).
- Source locators checked against the text: 0 of 14 (see Not verifiable).
- Library declarations opened at the pin: `MvPolynomial.msymm` (Mathlib, `RingTheory/MvPolynomial/Symmetric/Defs.lean`), `Nat.Partition.Dominates` and `dominates_refl` (Tau Ceti, `Combinatorics/Enumerative/Partition/Dominance.lean`); no Macdonald, Jack or stable symmetric-function declaration in either library.
- Cross-roadmap citations resolved: SchurWeyl §§7.3, 7.4, 7.5, 7.7, 7.9 and SymmetricFunctions §§1.1–1.5, 2.1 on main with the cited subjects; SmoothRepresentationsOfLocalGroups §SR.4.3 (monic `P_λ(X;t)` with `v_λ(t)`, product `(X_i − tX_j)/(X_i − X_j)`, no `Q`); DoubleAffineHeckeAlgebras §3.2 and FiniteGelfandPairsAndZonalPolynomials §3.2 at their open heads.
- Dependency check: `depcheck: 50 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: three `sorry` warnings only. Elaborated types of all nine declarations compared with the README: no binder lost. One-tactic probe (`rfl`, `simp` with the definitions, rewriting with the hypotheses, `infer_instance`): none of the three theorems closes; no padding.
- Automatic checks: all passed. The pull request changes nothing outside the folder.

Overlap check: read DoubleAffineHeckeAlgebras, FiniteGelfandPairsAndZonalPolynomials, AffineHeckePolynomialRepresentations, PSHAlgebras, SymmetricPolynomialsAndBinaryForms, SymmetricFunctions, SchurWeyl, PartitionFunctionAsymptotics, and CountingBundlesAndHallAlgebrasOfCurves; `P_λ(q,t)`, `Q_λ`, the difference operators and Jack functions: this roadmap (SymmetricFunctions excludes them; the two consumers cite §§1–3); closed evaluation, Pieri and norm formulas: DoubleAffineHeckeAlgebras §3.2; Hall–Littlewood `P_λ(X;t)`: SmoothRepresentationsOfLocalGroups §SR.4.3; Hall–Littlewood `Q` at q=0: this roadmap §2.3; modified Macdonald functions: excluded here, requested of QSeriesPartitionsAndMockModularForms by CountingBundlesAndHallAlgebrasOfCurves.

Source independence: 0 passages compared with 0 sources (neither cited text could be read legally); largest share Macdonald 1995, 12 of 14 locators; contents not compared with it (unread). By the README's own locators the sections map to VI.3, VI.3–4, VI.2/4–5, VI.7, VI.4 with III.2/III.4, VI.3–4 examples with VI.10, VI.10: not one to one, and the order is forced by §1.1 → §1.2 → §2.1 → §2.2 and §§1.2, 3.1 → §3.2.

Research link: Layers 1–2 are the symmetric-function theory of Macdonald (1995, Ch. VI) and Layer 3 the Jack functions of Stanley (1989); they feed the double affine Hecke comparison (Macdonald 2003; Ram–Yip) and the zonal polynomials of (S_2n, H_n). Rests on the README and the two consuming roadmaps.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (every locator of §§1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2 and of the three theorem docstrings): no legal copy, and no legally held text restates its Chapter VI numbering. The statements were checked by computation; the equation numbers and pages were not.
- Stanley, *Some combinatorial properties of Jack symmetric functions*, Theorem 1.1 (pp. 77–78) and Theorem 5.6 (p. 97): paywalled, cited by locator without the text. The normalisation it is cited for agrees with the README's examples (`m_(1,1)` coefficient 2 = 2!, leading coefficients α+1 and 2).
- The sentence of §3.2 that the textbook's route is by tableaux and Pieri formulas, and the sentence in the References that Stanley cites the existence theorem without proving it: same obstacle.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald 1995 carries 12 of the 14 locators and could not be read legally: wording and arrangement were not compared with it, and no equation number or page was checked.
- **Licence.** Stanley 1989 is cited by locator only (publisher paywall). The README's last section credits drafting assistance to "sol 6.1" and the description says the owner's own copies of the books were inspected.
