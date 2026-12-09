# Review of MacdonaldPolynomials (pull request #4803 at 494f328)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder has not changed since the previous review of this same head, so this round read the pull request's title and description against the head: every sentence that can be checked here agrees with it (the three Lean targets, the suppliers, the pins, the five repairs it lists). There are no small corrections and no format notes. For the humans: Macdonald's book, which carries almost all the locators, and Stanley's paper still could not be read legally.

## Previous findings

- none: the previous report (of this same head, `494f328`) was an acceptance with no finding, no small correction and no format note; the folder is unchanged since (0 lines).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "this roadmap supplies Q" (§2.3, `Q_λ(x;0,t) = b_λ(0,t) P_λ^HL`) | λ=(1) | `⟨p_1,p_1⟩ = (1−q)/(1−t)`, so `b_(1) = (1−t)/(1−q)`; at q=0: `1−t`; `Q_(1) = (1−t)p_1`, regular at q=0 | agrees with §2.3 and the Conventions | none |
| Description: "The Cauchy exponential defines the kernel degreewise" (§2.1) | degree (1,1) term | exponential: `(1−t)/(1−q) p_1(X)p_1(Y)`; sum side: `P_(1)(X)Q_(1)(Y) = p_1(X)·b_(1)p_1(Y)`, the same | agrees | none |
| Description: "three native targets", finite existence and uniqueness (`exists_unique_macdonald`) | N=1, μ=(n) | `P = x^n` (monomials of ν with two or more parts vanish in one variable); `D_1^0` gives 1, `D_1^1` gives `q^n`, r≥2 gives the empty sum 0 | three `sorry` theorems in the file; statement consistent | none |

Rows for the untouched statements stand as in the previous review, of `494f328`.

- Pull request text against this head: title names the three subjects of the layers; "Hall–Littlewood finite P consumes SmoothRepresentationsOfLocalGroups SR.4.3" is §2.3; "Closed DAHA norm/evaluation formulas belong to DoubleAffineHeckeAlgebras" is the Summary and the ownership section; the follow-up paragraph matches §2.1, §3.1 and the docstring of `exists_unique_macdonald`; "No hard dependencies beyond main" holds (SchurWeyl, SymmetricFunctions and SmoothRepresentationsOfLocalGroups are on main). Nothing to correct.
- Pins quoted in the description checked against the repository's manifest and toolchain: Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean 4.36.0-rc2 agree; the roadmap commit `0898baf` and the main commit `ee5214c` (the merge base) are ancestors of the head.
- Source locators checked against the text: 0 (none changed; neither cited text is readable legally).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved again: SchurWeyl §§7.3–7.5, 7.7, 7.9 and SymmetricFunctions §§1.1–1.5, 2.1 and SmoothRepresentationsOfLocalGroups §SR.4.3 on main; DoubleAffineHeckeAlgebras §3.2 at its open head.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: three `sorry` warnings only (lines 46, 55, 65).
- Automatic checks: all passed. The pull request changes nothing outside the folder.

Overlap check: read DoubleAffineHeckeAlgebras, FiniteGelfandPairsAndZonalPolynomials, AffineHeckePolynomialRepresentations, DAHAQuantumInvariants, PSHAlgebras, SymmetricFunctions, SchurWeyl, PartitionFunctionAsymptotics; `P_λ(q,t)`, `Q_λ`, the difference operators and Jack functions are owned here and only consumed by the first, second and fourth; closed evaluation, Pieri and norm formulas by DoubleAffineHeckeAlgebras §3.2; Hall–Littlewood `P_λ(X;t)` by SmoothRepresentationsOfLocalGroups §SR.4.3; the stable ring by SchurWeyl §7.5. Nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change, and neither cited text could be read legally); largest share Macdonald 1995, 12 of 14 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–2 are the symmetric-function theory of Macdonald (1995, Ch. VI) and Layer 3 the Jack functions of Stanley (1989); they feed the double affine Hecke comparison (Macdonald 2003; Ram–Yip) and the zonal polynomials of (S_2n, H_n). Rests on the README and the two consuming roadmaps.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: no legal copy. The description's sentence that VI.4 (4.7) is on printed p322 with the proof continuing on p323, and every equation number and page of the sampled sections 1.1–3.2, were not checked against the book.
- Stanley, *Some combinatorial properties of Jack symmetric functions*, Theorems 1.1 and 5.6: paywalled, cited by locator without the text.
- The description's statements about an external validation run (its identifiers and hashes) and about the continuous-integration run: not checked; the elaboration was run here instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald 1995 carries 12 of the 14 locators and could not be read legally: wording and arrangement were not compared with it, and no equation number or page was checked, including the page of VI.4 (4.7).
- **Licence.** Stanley 1989 is cited by locator only (publisher paywall). The README's last section credits drafting assistance to "sol 6.1" and the description says the owner's own copy of the book was consulted.
