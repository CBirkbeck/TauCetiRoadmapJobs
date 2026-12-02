# Review of SymmetricFunctions (pull request #3416 at 4516fc1)

**Verdict:** accepted

**Summary.** Accepted: the 34 changed lines repair the small correction and five of the six format notes of the previous review, and introduce nothing false; the new supplier citations resolve on main and at the pin, `Suggested.lean` elaborates with `sorry` as its only warning, and the dependency check reports no problem. There is one small correction (the description still says that a Mathlib pull request is cited in the supplier contracts, which the README no longer does) and no format note. Left to the humans, as before: Macdonald and Stanley could not be read, and the author's open question about the completed ring that MotivicStructuresInModuliOfCurves asks of SchurWeyl.

## C01 — The description says the supplier contracts cite a Mathlib pull request, and the README cites none

A reader who follows the description to the supplier contracts finds no such citation. Under "Mathlib prior art" the description reads: "The Zulip thread "Symmetric Functions" and Mathlib pull request 6593 are cited in the supplier contracts." At this head the contract "From Mathlib" cites the Zulip thread only, and the README has no pull-request number and, after this change, no sentence about open Mathlib pull requests. The sentence would read: "The Zulip thread "Symmetric Functions" is cited in the supplier contracts."

## Previous findings

The previous review, of `edbec12`, had no finding (R); its small correction and format notes are accounted for here.

- C01 — repaired: Layer 1 now reads "SchurWeyl §7.5 for the stable ring, its Hall form and the power-sum norms"; Layer 2 "§7.7 for the Hopf structure; Tau Ceti's skew tableaux and Littlewood–Richardson tableaux".
- N01 — repaired: §3.2 reads "for every diagram λ", in agreement with "No bound on the number of rows is assumed" and with the Lean statement.
- N02 — repaired: the Dependencies of Layers 2–5 now name SchurWeyl §§7.1, 7.5, 7.7 as their `*Needs:*` lines do; each agrees with the `*Needs:*` lines of its layer.
- N03 — repaired: `productAlphabet` is named on the "Suggested form" line of §1.5, `qInt` and `principalSpecialization` on that of §3.2.
- N04 — repaired: the sentence on open Mathlib pull requests is gone from "From Mathlib" (the description was not brought along: C01 above).
- N05 — repaired: `TauCeti.aeval_hsymm_prod_eq_sum_finsuppAntidiag` is in the `*Needs:*` of §1.5 and under "From Tau Ceti", with its file.
- N06 — not taken up (it was offered, not required): the power-sum form in two finite alphabets is still not in `Suggested.lean`. Not raised again.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| §1.5 `*Needs:*`: the `h ⊗ m` form follows from the exponent-vector expansion by grouping by partition | d = 2, n = 2; d = 1, e = 2, n = 2; d = e = 1 | `(x_1²+x_2²)h_2(y) + x_1x_2 h_1(y)²` = `m_2 h_2 + m_11 h_11`; `x²h_2(y)`, `m_11(x) = 0`; `(xy)ⁿ` | true |
| §3.2 hook-content "for every diagram λ" | `(2,1)`, n = 2; `(1,1,1)`, n = 2 | `(q+q²)[3] = q[2][3][1]`; `e_3(1,q) = 0`, cell `(2,0)` gives `[0] = 0` | true |
| Lean `sum_hsymmPart_mul_msymm` (cited by the changed line of §1.5) | n = 0; d = e = 1 | `1 = 1`; `(xy)ⁿ` both sides | true; unchanged |

The rows for the untouched statements stand as in the previous review, of `edbec12`.

- Library declarations opened at the pin: 1, `TauCeti.aeval_hsymm_prod_eq_sum_finsuppAntidiag` (`RingTheory/MvPolynomial/Symmetric/Complete/Basic.lean:129`): `h_n` at the products `f_i g_j` equals the sum over exponent vectors `l` of total degree n of `∏_i f_i^(l_i) h_(l_i)(g)`, as the README describes it.
- Cross-roadmap citations of the changed passages resolved on main: SchurWeyl §7.1 (skew Schur polynomial, standard skew tableaux), §7.2, §7.5 (stable ring, Hall form, `⟨p_μ, p_ν⟩ = δ_(μν) z_μ`, both Jacobi–Trudi identities, Pieri rules), §7.7 (Hopf structure, comparison of Δ with splitting alphabets); each exists and says what is claimed.
- Source locators: the diff adds or changes none; the sampled sections fall in changed text only at the `*Needs:*` and "Suggested form" lines of §1.5, checked above.
- Dependency check: `depcheck: 40 roadmaps, 336 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: nine `sorry` warnings and nothing else. The diff changes no Lean statement, so the binder comparison and the one-tactic probe of the previous review stand.
- No layer added, removed or reordered; no file changed outside the folder.

Overlap check: read SchurWeyl (main); the scopes of NonintersectingPathsAndLGV, HallAlgebraOfFiniteAbelianPGroups, TypeAHeckeAlgebras and ClassicalGroups stand as read in the previous review, the diff changing no ownership; q-hook formula in `ℤ⟦t⟧`: owner FiniteReductiveGroups §5.5, cited here; nothing else shared.

Source independence: changed passages only: 6 passages compared with 1 source (SchurWeyl's README is a roadmap, not a source; the docstring of the pinned Tau Ceti declaration), none shared; largest share Macdonald, 21 of 64 locators; arrangement not compared again, no layer having changed; Macdonald's text and contents page could not be read.

Research link: Layer 5 states the terminal-object theorem of Aguiar, Bergeron and Sottile (2006, read) and the QSym–NSym duality of Gelfand et al. (1995) and Malvenuto–Reutenauer (1995), per the README's references; Layer 4's plethystic calculus is what MotivicStructuresInModuliOfCurves and TypeAHeckeAlgebras §1.7 on main use (their READMEs).

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, and Stanley, *Enumerative Combinatorics* 1 and 2: no legal copy; their locators remain unchecked, as in the previous review.
- Gessel (Theorem 1), Luoto–Mykytiuk–van Willigenburg (Chapter 3), Zelevinsky, Knutson, Loehr–Remmel, Malvenuto–Reutenauer: cited by locator only.
- The supplier contract's account of the Zulip thread "Symmetric Functions", and the description's claim that no open Mathlib pull request covers the material: not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald has the largest share of the locators (21 of 64) and Stanley the second (17); neither text nor contents page could be read, so wording and arrangement were not compared with them.
- **Scope.** MotivicStructuresInModuliOfCurves (main, supplier contracts) asks SchurWeyl for a completed ring `Λ̂((h))` as a filtered special λ-algebra; §§1.4 and 4.5 here build `Λ̂` over a special λ-ring with no Laurent variable. The description leaves open whether they share a carrier.
