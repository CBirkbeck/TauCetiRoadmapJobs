# Review of PolynomialDecompositionAndRittTheory (pull request #4775 at 7a36941)

**Verdict:** accepted

**Summary.** Accepted: the 48 changed lines repair the two small corrections and the format note of the previous review, and the repair is mathematically right: the descent lemma of 5.1 holds without `deg B = m`, since a normal form of the images fixes the degree of `B` once `G′ ≠ 0` excludes `P = 0`. There are no findings, no small corrections and no format notes. Four of the five cited books remain unreadable; the questions left to the human reviewers stand as before, with one sharpened by a reading of Prasolov's Russian edition.

## Previous findings

- C01 — repaired: 5.1 now reads "for `m > n > 1`, `G′ ≠ 0` and `H′ ≠ 0`", the Lean statement has no `hB`, the route derives `deg B = m`, and `ritt_second` still assembles without it.
- C02 — repaired: the description now says the results of Layers 2–5 and 7 "are cited from Schinzel", names the other four books by layer, and ends "the layering is by dependency".
- N01 — repaired: the module docstring now says the file "states … the headline theorems of the README and the lemmas their routes pass through".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.1 `isRittSolution_of_map` without `deg B = m` | first form `P ≠ 0`; first form `P = 0`; second form, `m = 3`, also characteristic 3 | `deg B = deg B₀ = r + n deg P = m`; `G₀ = 0`, `G` constant, `G′ = 0` excluded; `D₃(x, a) = x³ − 3ax`, degree 3 (`x³` in characteristic 3) | sound; dropped hypothesis is implied | none |
| 5.1 Check, descent at non-coprime degrees | `((x²+1)², x², x², x⁴+1)` over `ℚ` | `r + n deg P = 0 + 2·2 = 4 = m`; both composites `(x⁴+1)²`; `G′ = 4x(x²+1)`, `H′ = 2x`, nonzero; `gcd(4,2) = 2` | as printed | none |
| 5.2 `ritt_second` (proof term changed) | elaborated at this head | no error; `hB` still used for the algebraically closed case, not for descent | assembles | none |
| 6.2 commentary on the source's statement | `x+1`, `x+2`; `T₂`, `−T₂` | conjugates of `x`, `±x`, `cx` never equal `x+1`; `T₂∘(−T₂) = 2T₂² − 1`, `(−T₂)∘T₂ = 1 − 2T₂²` | README's correction of the source is right | none |

The rows for the untouched statements stand as in the previous review, of `5df75f5`.

- Source locators checked against the text: 1 (Prasolov, Theorem 3.4.4, read as Theorem 14.4, printed p. 119, of the Russian third edition on the author's page; Prasolov's text, line 3612): the theorem is attributed to Ritt, dated 1922, printed without proof, without a degree hypothesis and with `±Tₘ`, `±Tₙ` without a sign condition, as the README says. The English page number 103 was not seen.
- Prior formalization, opened at commit `41d413c`: `POLY/Composition/RittSecond.lean` has `isRittSolution_of_map` with the hypothesis `hB : B.natDegree = m`, as the README (*Prior formalization*) and the description now say.
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and the eight `#check` outputs, nothing else; single `import Mathlib`, no `set_option`, no sorry'd data. `#check @isRittSolution_of_map` compared with the README statement: binders `φ`, `n < m`, `1 < n`, `G′ ≠ 0`, `H′ ≠ 0`, the normal form of the images; nothing lost.
- One-tactic probe on the changed statement (`rfl`, `simp_all`, `simp_all [IsRittSolution]`, `omega`, `trivial`, `exact hL`) on a copy: does not close.
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. No change outside the roadmap folder; the diff changes no supplier citation, layer or heading.
- Pull-request text against this head: the description's sentences on descent ("without the degrees of `G`, `A`, `H`, `B`"; "lean-POLY has it with the hypothesis `deg B = m`"), the counts (49 theorems, 41 `sorry`) and the sources paragraph agree with the head.
- Overlap check: read PolynomialsOverFiniteFields, IrreducibilityCriteriaAndPrimeDivisors, FactorizationOfPolynomials, PolynomialRemainderSequencesAndResultants (as in the previous review; the change touches no shared object); nothing shared.

Source independence: changed passages only: 1 passage (the sentence of 6.2 on the sources' attribution) compared with 1 source (Prasolov, Russian edition), none shared; the changed passages of 5.1 could not be compared with Schinzel, which is unreadable; largest share Schinzel, 37 of about 50 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Ritt's decomposition theorems and Dickson shapes are inputs of Bilu–Tichy (2000) on `f(x) = g(y)` and of Ghioca–Tucker–Zieve (2008) on polynomial orbits, both planned in ArithmeticDynamics §§6.23, 6.25; rests on the README's Scope section and the ArithmeticDynamics README.

## Not verifiable

- Schinzel, *Polynomials with Special Regard to Reducibility*, §1.4, Lemma 2, pp. 25–27 (the changed statement of 5.1): publisher page only, behind a paywall; not held locally.
- Rivlin, *Chebyshev Polynomials*, p. 197 (the new clause that Rivlin attributes the classification also to Julia): no legal copy found.
- Lidl–Niederreiter, *Finite Fields*, 2nd ed.: the year changed from 1996 to 1997; the title page was not seen, and Crossref records 1996 as the print year of the second edition while the literature commonly cites 1997.
- Prasolov, English edition, p. 103: only the Russian edition was readable; the theorem number corresponds (§14 ↔ §3.4), the page does not transfer.

## Source issues

- **Error** in Prasolov, *Polynomials* at Theorem 3.4.4, p. 103 (read as Theorem 14.4, p. 119, of the Russian third edition): the source says every commuting pair is conjugate to one of three forms, the second being `±Tₘ`, `±Tₙ` with free signs; it should be restricted to degrees at least 2 (commuting translations fit no form) and carry a sign condition (`T₂`, `−T₂` do not commute); affects a stated result.

## For the human reviewers

- **Not tested.** Four of the five cited books (Schinzel has 37 of about 50 locators) could not be read legally; wording and arrangement were not compared with Schinzel, and only one locator (Prasolov, in its Russian edition) was checked against a text.
- **Licence.** `isRittSolution_of_map` and other declarations carry the names and binders of the author's own repository lean-POLY (Apache-2.0), `POLY/Composition`, whose file headers read "Copyright The Tau Ceti contributors"; opened at commit `41d413c` for `RittSecond.lean` only.
- **Scope.** Layer 8 defines the Kozen–Landau procedure as a function (`kozenLandau`, `powRootApprox`) and proves its correctness; complexity is excluded. Whether this is the mathematics of an algorithm or an algorithm is yours to decide.
- **Scope.** The references are five textbooks; no primary paper (Ritt, Engstrom, Fried, Zannier, Kozen–Landau) is cited, and 6.2 rests on a textbook statement printed without proof (confirmed in Prasolov's Russian edition, Theorem 14.4), proved here by the route of the prior formalization.
