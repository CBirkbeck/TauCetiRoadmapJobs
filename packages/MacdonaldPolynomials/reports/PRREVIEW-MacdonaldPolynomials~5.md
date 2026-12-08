# Review of MacdonaldPolynomials (pull request #4803 at 494f328)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 17 lines changed since `68d17fd`; the previous review had no finding, and its two small corrections, two format notes and its question are all answered at this head, with no new problem introduced. There are no small corrections and no format notes. For the humans: Macdonald's book, which carries almost all the locators, and Stanley's paper still could not be read legally, so the page now given for VI.4 (4.7) rests on the author's own copy.

## Previous findings

- none: the previous report (of `68d17fd`) was an acceptance with no finding (no R01).
- C01 (description said the README lists the pins) — repaired: the description now lists the pins itself, and they agree with the repository's manifest (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean 4.36.0-rc2).
- C02 (q-Pochhammer product "coefficientwise") — repaired: §2.1 now reads "Define the kernel by this exponential in the degreewise completion. Its q-Pochhammer product representation requires a further q-adic completion".
- N01 (abbreviated roadmap name) — repaired: §3.2 and the ownership section write DoubleAffineHeckeAlgebras; the remaining "DAHA" name the algebra, not the roadmap.
- N02 (loose ends in Layer 3) — repaired: §3.1 "coefficients of `P_λ^(α)` have no poles and that the α-Hall form is positive definite"; §3.2 `*Needs:*` lists "SchurWeyl §7.5 for the stable Schur basis".
- Question (page of VI.4 (4.7)) — answered: the docstring of `exists_unique_macdonald` now reads "(4.7), p322, and (4.15), pp324–325", inside the range pp321–324 that §1.2 gives; not checked against the book (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 kernel defined by the exponential; product form needs q-adic completion | coefficient of `x_1y_1` and of `x_1²y_1²`, one variable each | exp: `(1−t)/(1−q)`; `(1−t)(1−qt)/((1−q)(1−q²))`. Product: `Σ_r (1−t)q^r`, converges only q-adically, to the same; `(t;q)_2/(q;q)_2` | new sentence true; ℚ(q,t) embeds in ℚ(t)((q)) | none |
| 3.1 no poles of `P_λ^(α)` and positive definite α-form for α>0 | degree 2; α=−1 as control | `P_(2)^(α)` coefficient `2/(α+1)`, pole only at α=−1; Gram `diag(2α, 2α²)`, at α=−1 `(−2, 2)` indefinite | true for α>0, fails outside | none |
| 3.2 `*Needs:*` SchurWeyl §7.5 for the α=1 Schur comparison | α=1, α=2 on λ=(2) | `m_2+m_11 = s_(2)`; `J_(2)^(2) = p_1²+2p_2 = 3m_2+2m_11` | §7.5 on main states the stable ring and orthonormal Schur functions | none |
| `exists_unique_macdonald` (docstring locator only; statement unchanged) | μ=(2), N=2 | `c_(1,1) = (1−t)(1+q)/(1−qt)`, as the README example | statement as in previous review; elaborates | none |

Rows for the untouched statements stand as in the previous review, of `68d17fd`.

- Source locators checked against the text: 0 (the changed locator, VI.4 (4.7) p322, is unverifiable; see below).
- Library declarations opened at the pin: none new; the Lean statements are token-for-token those of `68d17fd` (only one docstring line differs).
- Cross-roadmap citations resolved: SchurWeyl §7.5 on main (stable ring `Λ_R`, Hall form, Schur functions orthonormal); DoubleAffineHeckeAlgebras §3.2 at its open head (principal evaluation, Pieri, stable Hall norms; it cites this roadmap's §§1.2, 2.1–2.2, no reverse supply); FiniteGelfandPairsAndZonalPolynomials cites §3.1 here; SmoothRepresentationsOfLocalGroups §SR.4.3 on main.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: three `sorry` warnings only (lines 46, 55, 65). No binder lost in the nine elaborated signatures.
- Automatic checks: all passed. The pull request changes nothing outside the folder.
- Pull request text against this head: the follow-up paragraph describes the five repairs correctly; "No hard dependencies beyond main" holds (all three suppliers are on main); the pins quoted match the manifest. Nothing to correct.

Overlap check: read DoubleAffineHeckeAlgebras, FiniteGelfandPairsAndZonalPolynomials, AffineHeckePolynomialRepresentations, PSHAlgebras, SymmetricPolynomialsAndBinaryForms, SymmetricFunctions, SchurWeyl, PartitionFunctionAsymptotics; unchanged from the previous review: `P_λ(q,t)`, `Q_λ`, the difference operators and Jack functions are owned here; closed evaluation, Pieri and norm formulas by DoubleAffineHeckeAlgebras §3.2; Hall–Littlewood `P_λ(X;t)` by SmoothRepresentationsOfLocalGroups §SR.4.3. The change moves no ownership.

Source independence: changed passages only; 0 passages compared with 0 sources (neither cited text could be read legally); largest share Macdonald 1995, 12 of 14 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–2 are the symmetric-function theory of Macdonald (1995, Ch. VI) and Layer 3 the Jack functions of Stanley (1989); they feed the double affine Hecke comparison (Macdonald 2003; Ram–Yip) and the zonal polynomials of (S_2n, H_n). Rests on the README and the two consuming roadmaps.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: no legal copy. The new locator "VI.4 (4.7), p322" in the docstring of `exists_unique_macdonald`, and every other equation number and page of the sampled sections 1.1–3.2, were not checked; the statements were checked by computation.
- Stanley, *Some combinatorial properties of Jack symmetric functions*, Theorems 1.1 and 5.6: paywalled, cited by locator without the text.
- The sentence of §3.2 that the textbook's route is by tableaux and Pieri formulas: same obstacle.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald 1995 carries 12 of the 14 locators and could not be read legally: wording and arrangement were not compared with it, and no equation number or page was checked, including the page of VI.4 (4.7) changed at this head.
- **Licence.** Stanley 1989 is cited by locator only (publisher paywall). The README's last section credits drafting assistance to "sol 6.1" and the description says the owner's own copy of the book was consulted.
