# Review of LocalExplicitReciprocity (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** Accepted: the two format notes of the previous review are repaired (§LER.2.2 now says that `ε` replaces the printed `(−1)^(h−1)`, and the docstring of `Suggested.lean` says that the roadmap is README.md and why the file has no declaration), and the change introduces no finding. There is one small correction, not blocking: the References entry for Gille–Szamuely now links to a copy of the book on a third person's page. Kato 1999 and the Gille–Szamuely locators still could not be read from a legal place; the humans are told so, and about the link.

## C01 — The References entry for Gille–Szamuely links to a copy of the book that is on neither the authors' nor the publisher's pages

In References (lines 292–293) the title of *Central Simple Algebras and Galois Cohomology* is now a link to a PDF in a personal directory on `www.math.ens.psl.eu` that belongs to neither author. The book is a Cambridge University Press monograph that is not openly available, so the roadmap would point its readers at a copy whose status nobody here can vouch for. I did not open it. The locator is enough for a reader who holds the book: remove the link and keep "first edition, Cambridge University Press, 2006, Corollary 7.5.4 and Proposition 7.5.5, pp. 211–212" (a link to the publisher's page of the book, or its DOI `10.1017/CBO9780511607219`, would also do).

## Questions for the author

- Does Kato 1999 define `λ_m^s` with the same cup order, the same orientation `x₁ ∧ ⋯ ∧ x_(h−1) ∧ ỹ` of the determinant and the same direction of dualisation as §LER.2.1, and does step 1's factor `(−1)^q` appear in §§5.1.11–5.1.13 with that sign? The article could not be read.
- In the first edition of Gille–Szamuely, is Corollary 7.5.4 the compatibility of the Galois symbol with the residue (Bass–Tate and Faddeev) sequences of a rational function field, and Proposition 7.5.5 its compatibility with Milnor norms and corestriction, on pp. 211–212? The sources service finds no legal copy of the book, so the two numbers and the pages added by this change were not checked.

## Previous findings

- N01 — repaired: "# LocalExplicitReciprocity: target signatures … The roadmap is README.md. … This file has no declarations because the pinned libraries lack those carriers."
- N02 — repaired: "prove the displayed formula with `ε ∈ {1, −1}` in place of the printed `(−1)^(h−1)`. Derive `ε` from the comparison maps and written order of §LER.2.1, with `ε = +1` in relative height one."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| LER.2.2 with `ε` in place of `(−1)^(h−1)` (changed) | `h = 1`, `r = 0`; `h = 2` | h=1: printed `(−1)^0 = +1`, required `ε = +1`; formula `p^(−m)·(D_ω log θ)(e)·ω`, as Check 2. h=2: 1999 prints −1, 2004 prints + | consistent with Checks and "Sign in the sources" | none |
| LER.2.2 Check 1 (sampled) | `ω ↦ cω`, `c` a unit | each `D_ω^(s_i+1)` scales by `c^(−(s_i+1))`, product by `c^(−(h+r))`; `ω^(⊗(h+r))` by `c^(h+r)`; `ε` untouched | invariant | none |
| LER.2.1 symbol against transfer and corestriction (changed locator) | degree 0 and degree 1, `L/K` finite of degree `d` | degree 0: Milnor transfer is `d`, corestriction on `H⁰(L, ℤ/p^n)` is `d`. Degree 1: `κ(N a) = cor κ(a)` by Kummer theory | the claimed compatibility holds in the two lowest degrees | none |
| LER.1.2 Check (sampled) | perfect `κ`, `V = ℚ_p`, `y = log χ` | `e = 0`; `log χ = 1 ∪ log χ`, inverse of the cup gives 1; PadicHodgeRegulators §1.4 Check 1 states the same value | true; excludes `−log χ` and a trace to `ℚ_p` | none |
| Sign in the sources (sampled) | Kato 2004 Proposition 10.12 (Kato2004 lines 3170–3185) | 2004 calls it a special case of Theorem 4.3.1 and prints `p^(−km)/(k−2)!` with no minus sign; at `h = 2`, `(−1)^(h−1) = −1` | 2004 half verified; 1999 half not readable | none |

The rows for the untouched statements stand as in the previous review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| LER.2.1 | SelmerIwasawaCohomology §§0.8–0.11 | yes (at this head, as on main) | yes | Kummer identification, inverse limits, cup products under Kummer |
| LER.2.1 | K2SymbolsBrauer §§5.4–5.8, 10.5–10.6, 10.24–10.25 | yes | yes | Milnor ring and symbols, Bass–Tate sequence, simple transfer, norms of finite extensions |
| LER.2.2 | EtaleDualityAndPerverseSheavesPartII §1.3 | yes | yes | Epp's theorem |
| LER.2.2 (Sign in the sources) | KatoEulerSystems §3a.1 | yes (this pull request) | yes | specialises §LER.2.2 to `Λ = ℤ_p`, `h = 2` and compares the orientation of Kato 1999 §4.2.6 with (10.9.3) |

- Source locators checked against the text: Kato 2004 Proposition 10.12 (1); Gille–Szamuely Corollary 7.5.4 and Proposition 7.5.5: 0 of 2; Kato 1999: 0.
- Library declarations opened: none (the file states nothing).
- Cross-roadmap citations resolved: the 4 above in the changed sections, and the headings of all 10 supplier citations of the README again after the merge of main (CrystallineCohomology §§CR.1.1–CR.1.3, DerivedDeRhamCohomology §0.23, PadicPeriodRings §§3.1–3.3, AbelianSchemesAndArithmeticModuli §A4.CR.7.2, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.7–R07.1.9, R07.1.12–R07.1.14, R07.2.20, PadicHodgeRegulators §1.4, KTheoryFiniteLocalFields §3.0a); NonordinaryCMSpecialValues §2.5 and KatoEulerSystems §3a.1 still cite §LER.2.2.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no message; it has no declaration, so there is no `#check` comparison and no one-tactic probe.
- Automatic checks: one form check failed (no import line), set aside below; the check on changes outside the folder lists only the pull request's own roadmap folders, and the diff against the base outside those folders is empty.
- Pull request text: the paragraphs on this roadmap agree with the head (the docstring of `Suggested.lean` records the carriers; the sign is determined from the defining maps); no correction.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, KatoEulerSystems; nothing shared (KatoEulerSystems §3a.1 owns the modular specialisation and the comparison with Proposition 10.12, NonordinaryCMSpecialValues §2.5 the CM specialisation, both citing §LER.2.2; ModularIwasawaMainConjecturesPartII states neither the period rings nor the local law).

Source independence: changed passages only; 2 passages compared with 1 source (Kato 2004, Proposition 10.12), none shared beyond the formula; the changed Gille–Szamuely passage could not be compared, its text not being readable; largest share Kato 1999, 24 of 31 locators; contents compared with Kato 1999: not possible, its text and table of contents could not be read. The change adds, removes and reorders no layer.

Research link: §LER.2.2 is Theorem 4.3.1 of Kato (1999); Kato (2004), §10, uses its `h = 2` case as Proposition 10.12 to prove the explicit reciprocity law (Theorem 9.5) for the zeta elements of modular forms. Rests on Kato 2004 pp. 189 and 198 as read and on the README's Downstream consumers.

## Not verifiable

- Kato 1999, every locator: the sources service finds no legal copy and the journal is not openly archived. This covers the printed sign `(−1)^(h−1)` and the constant of the headline formula, the hypotheses of §LER.2.1, and the factor `(−1)^q` of step 1.
- Gille–Szamuely, first edition, Corollary 7.5.4 and Proposition 7.5.5, pp. 211–212: the sources service finds no legal source (the publisher's page is not open; the copy the README links to is on a third party's page and was not used).

Automatic checks set aside as false positives: the check that `Suggested.lean` has an import line; the file holds only its module docstring and states nothing, so it has nothing to import.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/LocalExplicitReciprocity/README.md` lines 292–293 link the Gille–Szamuely book (Cambridge University Press, 2006) to a PDF in a third person's directory on `www.math.ens.psl.eu`; its status could not be settled (C01).
- **Not tested.** Kato 1999 carries 24 of the 31 source locators of `TauCetiRoadmap/LocalExplicitReciprocity/README.md` and could not be read: wording and arrangement were not compared with it, and the headline's sign and constant were not checked against it.
- **Scope.** The main source's journal (Adv. Stud. Contemp. Math. (Pusan)) is not openly archived, and the README's numbering follows an unidentified "manuscript numbering" (References); the theorem is restated and used in Kato 2004 (Astérisque 295, §10), which was read.
- **Merge order.** The candidate merge order lists LocalExplicitReciprocity after KatoEulerSystems and NonordinaryCMSpecialValues, which both cite it as a supplier in this pull request; its own suppliers are all earlier.
