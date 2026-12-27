# Review of EllipticCurveEnvironments (pull request #9292 at 597216f)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the two lines the folder changed since `ba56543`, of the lines the same repair added to EllipticFunctionsLiouvilleTheory, and of the pull request's title and description. Both small corrections of the previous review are repaired, the new Check in the supplier's §4.5 was recomputed and holds, and the title and description agree with this head. One format note is carried over and does not block; the licence question for the human reviewers stands.

## N01 — Mathlib already has the 2-torus

Carried from the previous review; the text is unchanged. 1.1 builds T² as `UnitAddCircle × UnitAddCircle` (`RealTorus`), while Mathlib has `UnitAddTorus (Fin 2)` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`). The product carries the sup norm that 4.11(c) uses, so the choice is reasonable; a clause in the Conventions saying so would spare a reader the search.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: the Conventions now read "outside 2.4, the clauses marked *argued here* and the formula of 1.3(c), a T1 statement restates a declaration of the files at its locator", which agrees with the Locators line of 1.3 and with the filed paragraph on statuses (board issue 41709).
- C02 — repaired: EllipticFunctionsLiouvilleTheory's Downstream consumers now say "EllipticCurveEnvironments 2.4(c) uses §4.5, with §§2.1, 3.1 and 4.3 … its 2.7(b) uses §2.1", which matches the needs lines of 2.4 and 2.7 and the supplier contracts of this roadmap.
- N01 — not repaired: no sentence of the README mentions `UnitAddTorus`; carried above as a format note.

## Verified sound

**Adversarial pass** (the statements the change touches or cites).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, exception for the formula of 1.3(c) | (i, j, k, l) = (1, 0, 0, 1), n = 3; the Locators line of 1.3 | formula gives e((0 − 1)/3) = e(−1/3), equal to the witness χ₃([(1/3,0)],[(0,1/3)]); Locators line says the formula "is computed here" | the exception is true and now consistent | none |
| Supplier §4.5, route: the removable continuation of F − G is 0 at 0 | Laurent expansions at 0 | F = −1/z − ℘(w)z + O(z²); G = (−1/z − ℘′(w)z²/2)(1 + ℘(w)z² + …) = −1/z − ℘(w)z + O(z²); difference O(z²) | value 0; constant is 0 | none |
| Supplier §4.5, new Check: raw (F − G)(0) = −℘′(w)/(2℘(w)) | junk values at the pin: ζ(0) = 0 (series, 1/0 = 0), `weierstrassP_zero`, `derivWeierstrassP_zero`; τ = 0.3 + 1.1i, w = 0.13 + 0.21i | F(0) = ζ(w) − 0 − ζ(w) = 0; G(0) = (0 − ℘′(w))/(2(0 − ℘(w))) = ℘′(w)/(2℘(w)); −℘′(w)/(2℘(w)) = 2.315103 − 3.378205i | Check true, value 2.31510 − 3.37820i reproduced; differs from 0 | none |
| Supplier, four entries added under "From Tau Ceti" | the declarations at the pin | `weierstrassZeta_add` needs u, v ∉ Λ and ℘(u) ≠ ℘(v); `deriv_derivWeierstrassP`: 6℘² − g₂/2 off Λ; `weierstrassSigma_two_mul`: σ(2z) = −℘′(z)σ(z)⁴ for every z; `logDeriv_weierstrassSigma` off Λ | each entry states its declaration correctly, in the file named | none |

The rows for the untouched statements stand as in the previous review, of `ba56543`.

**Supplier citations of the changed passages.** The changed line of this folder cites no other roadmap; the row below is for the section the supplier's new consumer line names.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | EllipticFunctionsLiouvilleTheory §4.5 | yes, added at this head | yes: the four identities for z, w, z + w ∉ Λ, tangent case included | route and new Check recomputed |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | yes, main | yes, as in the previous review | unchanged |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | unchanged |

- Change since `ba56543`: one sentence of the Conventions in this folder; in EllipticFunctionsLiouvilleTheory, the reworded step of the route of §4.5, one Check, one consumer line and four supplier-contract entries, all inside the section this pull request adds or inside that roadmap's own lists. Against main that README has 62 added lines and no removed or altered line.
- Library declarations opened at the pin: Tau Ceti `PeriodPair.weierstrassZeta` (Weierstrass/Zeta.lean), `weierstrassZeta_add`, `weierstrassSigma_two_mul` (Weierstrass/Addition.lean), `deriv_derivWeierstrassP` (AdditionTheorem.lean), `logDeriv_weierstrassSigma` (Weierstrass/Sigma.lean), `hasDerivAt_weierstrassZeta`, `weierstrassZeta_add_coe`; Mathlib `PeriodPair.weierstrassP`, `weierstrassP_zero`, `derivWeierstrassP`, `derivWeierstrassP_zero`.
- Pull request's text, read against this head: the title; the summary block (the four headline statements and the existence statement agree with the README's Summary and with 4.12(a), 4.14(b)–(e); "Why Tau Ceti wants it" opens with the three end goals and the chain through Parts II and III, as the README's Summary gives them); the three end goals; the folder's contents; the paragraph on the supplier addition (§4.5 at the end of Layer 4, `weierstrassZeta_chord_law` at the end of that `Suggested.lean`, the consumer line, the four pinned inputs, the removable continuation and its Check): no sentence contradicted, no change of the head left unstated.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3`. No change outside the two folders.
- Elaboration: `Suggested.lean` gives 8 warnings, all `sorry`; the file is unchanged since the previous review.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: one paragraph compared (the paragraph on statuses, board issue 41709, which lists the formula of §3(c) among the exceptions); departures: none.

Overlap check: read EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic and RankAndOrderOfVanishing as far as the change bears on them; the ζ-slope chord law is owned by EllipticFunctionsLiouvilleTheory (§4.5, added here and cited); nothing else shared. No open pull request changes this roadmap, drops an id it cites or adds §4.5 to the same supplier.

Source independence: changed passages only; 3 passages compared (the Conventions sentence against OAI26lib EC/Phase.lean's declarations as the previous review read them; the supplier's route and Check, which cite no source), none shared. Largest share and the comparison of contents as in the previous review: OAI26lib, independent.

Research link: the existence statement 4.14(d) is the hypothesis `EC.Existence` of `arithmetic_of_window` in OpenAI's formal library (OAI26lib, 2026, RankCircuits/Analytic/HW.lean, read), behind the rank statement of OpenAI's BSD manuscript (OAI26BSD, 2026); Layers 1–3 are its presentation of E(ℂ) on (ℝ/ℤ)². Rests on the sources read and on the README.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the tests of published mathematics, personal mathematics and fit: theta data, theta models, bases, environments and the existence statement are carried by OAI26lib (openai/math, RankCircuits/EC), part of the BSD work built on its arithmetic tensor geometry (OAI26BSD references [66], [67]). Field: number theory. The sources' author is OpenAI; none of them is the pull request's author.

## Not verifiable

- Whether OAI26lib's `existence` (EC/Existence.lean) and `arithmetic_of_window` compile without `sorry` in their import closures: as in the previous review, nothing of that library was built.

## Source issues

- none

## For the human reviewers

- Licence: `ThetaModel`, `MetrizedThetaModel` and `ThetaBase` in `Suggested.lean` reproduce, with renamed fields, the fields and their order of `Model`, `Geo` and `Base` in OAI26lib EC/Atlas.lean (Apache-2.0 per the filing). Whether a notice is owed is yours to decide.
