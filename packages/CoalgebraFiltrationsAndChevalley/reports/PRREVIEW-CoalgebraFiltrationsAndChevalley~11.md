# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and this round read the pull request's title and description, as they stand now, against it. Every sentence of the description about this roadmap holds at this head; there are no findings. One small correction (the description still names neither Layer 4 nor the roadmaps this new folder consumes) and one format note, both carried from the previous review, neither blocking. One point is left for the human reviewers, as before.

## C01 — The description's account of this roadmap stops at Layer 3 and names none of its suppliers

A reader of the description learns that the roadmap "constructs C₀/C₁, Loewy and wedge filtrations, first-layer injectivity, Chevalley tensor bounds and the pointed/Nichols/bosonization comparisons", and meets Layer 4 only through a remark on "enveloping-primitive locators". The head also plans the injectivity of `U(Prim(H)) → H` (4.1) and the Cartier–Gabriel–Kostant decomposition (4.2), and the new folder consumes NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, HopfologicalAlgebra, ArtinAlgebras and FiniteTensorAndExactModuleCategories (README, "Exact supplier contracts", lines 191–207), of which the description names none in connection with this roadmap. The section the description gained since the last review ("Additional arithmetic and braided-cover review repairs") concerns two other folders and leaves this unchanged.

One sentence added to that paragraph would do, for example: "Layer 4 gives the characteristic-zero cocommutative structure theorem (U(Prim(H)) → H injective; Cartier–Gabriel–Kostant). The roadmap consumes NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, HopfologicalAlgebra, ArtinAlgebras and FiniteTensorAndExactModuleCategories."

## N01 — `skewPrimitive_translate` asks for units where 1.0 asks for all group-likes

The README separates the membership statement ("For grouplike a,b prove axb is (agb,ahb)-skew primitive", lines 55–56) from the equivalence for invertible group-likes; the Lean statement of the membership (`Suggested.lean`, line 93) still takes `a b : Hˣ`. It is true as written and only narrower; `a b : H` with the two comultiplication hypotheses would match the sentence it stands for.

## Previous findings

The previous report (of `8f5d515`) had no finding. Its small correction and its format note:

- C01 — not repaired: the description's paragraph on this roadmap is word for word as before (no Layer 4, no supplier named); written again above as C01.
- N01 — not repaired: `skewPrimitive_translate` still takes `(a b : Hˣ)` (`Suggested.lean`, line 94); written again above as N01.

## Verified sound

The folder changed by 0 lines since `8f5d515`, so the diff changes no statement; the rows are for the statements the description cites, recomputed against the head.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description: "Sx = −g⁻¹xh⁻¹" (`skewPrimitive_antipode`, README 1.0) | Mathlib's `Δx = g⊗x + x⊗h`; Taft `Δx = 1⊗x + x⊗g`; `g = h = 1` | `S(g)x + S(x)h = ε(x)1 = 0` gives `Sx = −g⁻¹xh⁻¹`; Taft: `Sx = −xg⁻¹`, matching README line 85; primitive: `Sx = −x` | description, README and Lean agree | none |
| Description: translation "preserves the (agb,ahb) indices without a commutativity assumption" (`skewPrimitive_translate`) | general; `k[S₃]`, `a=(12)`, `b=(123)`, `g=(13)` | `(a⊗a)(g⊗x + x⊗h)(b⊗b) = agb⊗axb + axb⊗ahb`; `ε(axb) = ε(x) = 0`; in `S₃` `agb ≠ bga` | description agrees with README lines 55–56 and Lean lines 93–99 | N01 |
| Description: "counit-zero follows from the existing displayed-equation equivalence" (README 1.0, lines 49–52) | `Δx = g⊗x + x⊗h`, `ε(g)=ε(h)=1`; `x = g−h` | `(ε⊗id)Δx = x + ε(x)h = x`, so `ε(x)h = 0`, `ε(x) = 0` (`ε(h) = 1`); `ε(g−h) = 1−1 = 0` | true; as the README says | none |

The rows for the untouched statements stand as in the previous review, of `8f5d515`.

The diff changes no section of the README, so no changed section cites another roadmap and the citation table has no row.

Dependency check output: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) as in the earlier reviews; the folder is unchanged, and the overlap facts list no dropped id, no second pull request on this folder, no second adder of an id and no second copy; nothing shared beyond what the earlier reviews record.

Source independence: changed passages only: 0 passages changed in the folder, so none compared (0 sources); largest share EGNO, 15 of 19 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (read from the book's title and copyright pages) carries every headline; Andruskiewitsch–Schneider, New Directions in Hopf Algebras, Cambridge University Press 2002 (arXiv journal reference); Montgomery, CBMS 82, 1993 (from EGNO's bibliography only).

- Pull request text, sentence by sentence against the head: "Adds roadmaps for … coalgebra filtrations and Chevalley theory" (the folder is new: 3 files, 325 lines, nothing removed); "New §1.0 …" (README lines 47–86); "Three admitted signatures use the existing Mathlib predicate" (`skewPrimitive_antipode`, `skewPrimitive_translate`, `skewPrimitive_difference`, all on `Coalgebra.IsSkewPrimitiveElem`); "Both enveloping-primitive locators" (README lines 174 and 195). All hold; C01 is what is left unstated. The description's new closing section says that only two README files changed in the follow-up; the change since `8f5d515` is exactly `TauCetiRoadmap/FusionArithmeticAndLifting/README.md` and `TauCetiRoadmap/PivotalSpherical/README.md`, neither of which this roadmap cites.
- Library declarations opened at the pin: `Coalgebra.IsSkewPrimitiveElem` (Mathlib, `Mathlib/RingTheory/Coalgebra/Primitive.lean`; fields `ε(a) = 0` and `Δa = g⊗a + a⊗h`); `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` and `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv` (Tau Ceti, `TauCeti/Algebra/Lie/UniversalEnveloping/Primitive.lean`). The description's names are the declarations' names.
- Source locators checked against the text: none this round (no passage changed; the seeded sample falls in no changed passage).
- Cross-roadmap citations in changed passages: none.
- Automatic checks: all passed, the targeted build included; dependency check clean; the pull request changes nothing outside its own roadmap folders (that diff is empty).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems, lines 41–104); no signature changed, so the elaborated types are those of the earlier reviews.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read (as in the previous reviews); EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to these numbers.
- The published pagination of Andruskiewitsch–Schneider: the README cites it by definition and proposition number only.
- The description's computational controls over `F₁₃` and the Taft module (36 antipode cases, 1296 translations, 720 wrong-order witnesses): no file of the pull request contains them, so the counts were not reproduced.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The EGNO locators of 1.0 were read and are correct at this head; EGNO was read in the authors' final version on an author's page.
