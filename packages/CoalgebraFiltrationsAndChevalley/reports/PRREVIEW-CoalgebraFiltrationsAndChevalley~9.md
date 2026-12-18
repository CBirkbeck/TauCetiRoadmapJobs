# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 11ffe7c)

**Verdict:** accepted

**Summary.** Accepted: the four changed lines exchange the two part labels of EGNO Exercise 5.5.7 in the docstrings of `Suggested.lean`, which repairs the one small correction of the previous review, and both locators now agree with the book. No statement changed and there are no findings; one format note from the previous review stays open and does not block. One point is left for the human reviewers, as before.

## N01 — `skewPrimitive_translate` asks for units where 1.0 asks for all group-likes

The README separates the membership statement ("For grouplike a,b prove axb is (agb,ahb)-skew primitive", line 55) from the equivalence for invertible group-likes; the Lean statement of the membership (`Suggested.lean`, line 93) still takes `a b : Hˣ`. It is true as written and only narrower; `a b : H` with the two comultiplication hypotheses would match the sentence it stands for.

## Previous findings

The previous report (of `94765a5`) had no finding. Its small correction and format note:

- C01 — repaired: `skewPrimitive_antipode` now cites "EGNO Exercise 5.5.7(i)" and `skewPrimitive_translate` "EGNO Exercise 5.5.7(ii)"; part (i) is `S(x) = −g⁻¹xh⁻¹`, part (ii) the translate `axb`.
- N01 — not repaired: `skewPrimitive_translate` still takes `(a b : Hˣ)`; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `skewPrimitive_antipode`, docstring now cites Exercise 5.5.7(i) | general `Δx = g⊗x + x⊗h`; Taft `Δx = 1⊗x + x⊗g`; `g = h = 1` | antipode axiom: `S(g)x + S(x)h = ε(x) = 0`, so `Sx = −g⁻¹xh⁻¹`; Taft: `x + (−xg⁻¹)g = 0`; `Sx = −x`. Book part (i): `ε(x)=0`, `S(x)=−g⁻¹xh⁻¹` | true; locator right | none |
| `skewPrimitive_translate`, docstring now cites Exercise 5.5.7(ii) | general; `k[S₃]`, `a=(12)`, `b=(123)`, `g=(13)` | `(a⊗a)(g⊗x + x⊗h)(b⊗b) = agb⊗axb + axb⊗ahb`; `agb = e`, `bga = (132)`, so the order is pinned. Book part (ii): `axb` is `(agb, ahb)`-skew primitive | true; locator right | N01 |

The rows for the untouched statements stand as in the previous review, of `94765a5`.

The diff changes no section of the README, so no changed section cites another roadmap and the citation table has no row.

Dependency check output: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) as in the earlier reviews; the change adds no object, and the overlap facts list no dropped id, no second pull request on this folder and no second copy; nothing shared beyond what the earlier reviews record.

Source independence: changed passages only: 2 passages (the two changed docstring lines) compared with 1 source (EGNO Exercise 5.5.7), none shared beyond the locator; largest share EGNO, 15 of 19 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (read from the book's title and copyright pages) carries every headline; Andruskiewitsch–Schneider, New Directions in Hopf Algebras, Cambridge University Press 2002 (arXiv journal reference); Montgomery, CBMS 82, 1993 (from EGNO's bibliography only).

- Source locators checked against the text: EGNO Exercise 5.5.7, parts (i) and (ii) (EGNO lines 5225–5229); both docstring labels and the README's unparted citation (line 74) are right. Of the seeded sections only 1.0 is touched by the change, through these two docstrings.
- Library declarations opened at the pin: none new; the diff changes no library name.
- Cross-roadmap citations in the changed passages: none.
- Automatic checks: all passed, the targeted build included; dependency check clean; the pull request changes nothing outside its own roadmap folders (the diff outside them is empty).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems, lines 41–104). The diff changes two docstring lines and no signature, so the elaborated types are those of the earlier reviews.
- Pull request text: the paragraph on this roadmap (§1.0, three admitted signatures on the Mathlib predicate, `Sx = −g⁻¹xh⁻¹`, the `(agb,ahb)` indices) holds at this head; the change removes or renumbers nothing and adds no supplier, so nothing is left unstated.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read (as in the previous review); EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to these numbers.
- The published pagination of Andruskiewitsch–Schneider: the README cites it by definition and proposition number only.
- The description's computational controls over `F₁₃` and the Taft module: no file of the pull request contains them, so the counts were not reproduced.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The EGNO locators of 1.0 were read and are correct at this head; EGNO was read in the authors' final version on an author's page.
