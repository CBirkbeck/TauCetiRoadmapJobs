# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and this round read the pull request's title and description, as they stand now, against it. The description now names Layer 4 and the five roadmaps this folder consumes, and every sentence of it about this roadmap holds at this head; there are no findings. One small correction (the folder's `metadata.toml` lacks the line `core = true`) and one format note carried from the previous review, neither blocking. One point is left for the human reviewers, as before.

## C01 — `metadata.toml` gives the topic but not the core key

`TauCetiRoadmap/CoalgebraFiltrationsAndChevalley/metadata.toml` is the single line `topic = "math.QA"`. The roadmap builds algebra (coradical and Loewy filtrations of coalgebras, pointed Hopf algebras, the Cartier–Gabriel–Kostant theorem), which is a core area, and the roadmaps it consumes that carry a `metadata.toml` on main (NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, FiniteTensorAndExactModuleCategories, HopfologicalAlgebra) all have the key. Without it a worker that chooses a roadmap for itself passes this one over. Add the line `core = true` after the topic.

## N01 — `skewPrimitive_translate` asks for units where 1.0 asks for all group-likes

The README separates the membership statement ("For grouplike a,b prove axb is (agb,ahb)-skew primitive", 1.0, lines 55–56) from the equivalence for invertible group-likes; the Lean statement of the membership (`Suggested.lean`, line 93) still takes `a b : Hˣ`. It is true as written and only narrower; `a b : H` with the two comultiplication hypotheses would match the sentence it stands for.

## Previous findings

The previous report (of `831061e`) had no finding. Its small correction and its format note:

- C01 — repaired: the description now reads "Layer 4 gives the characteristic-zero cocommutative structure theorem (U(Prim(H)) → H injective; Cartier–Gabriel–Kostant). The roadmap consumes NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, HopfologicalAlgebra, ArtinAlgebras and FiniteTensorAndExactModuleCategories."
- N01 — not repaired: `skewPrimitive_translate` still takes `(a b : Hˣ)` (`Suggested.lean`, line 94); written again above as N01.

## Verified sound

The folder changed by 0 lines since `831061e`, so the diff changes no statement; the rows are for the statements the description cites, recomputed against the head.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description (new sentence): "U(Prim(H)) → H injective" in characteristic zero (README 4.1, `primitive_eq_zero`) | `H = k[x]`, `x` primitive, char 0; `H = k[x]/(xᵖ)`, char p | char 0: `Prim = kx`, `U = k[x] → H` identity, injective; char p: `xᵖ ↦ 0`, not injective, so the hypothesis is needed and stated | description agrees with README Layer 4 and Lean `[CharZero k]` | none |
| Description: "Sx = −g⁻¹xh⁻¹" (`skewPrimitive_antipode`, README 1.0) | `Δx = g⊗x + x⊗h`; `g = h = 1` | `S(g)x + S(x)h = ε(x)1 = 0` gives `Sx = −g⁻¹xh⁻¹`; primitive case `Sx = −x` | description, README and Lean agree | none |
| Description: translation "preserves the (agb,ahb) indices without a commutativity assumption" (`skewPrimitive_translate`) | general `a`, `b` with `Δa = a⊗a`, `Δb = b⊗b`, not assumed invertible | `(a⊗a)(g⊗x + x⊗h)(b⊗b) = agb⊗axb + axb⊗ahb`; `ε(axb) = ε(a)ε(x)ε(b) = 0` | true without units; Lean narrower | N01 |

The rows for the untouched statements stand as in the previous review, of `831061e`.

The diff changes no section of the README, so no changed section cites another roadmap and the citation table has no row.

Dependency check output: `depcheck: 167 roadmaps, 1133 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)` against the merge base `ece7efb`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) as in the earlier reviews; the folder is unchanged, and the overlap facts list no dropped id, no second pull request on this folder, no second adder of an id and no second copy; nothing shared beyond what the earlier reviews record.

Source independence: changed passages only: 0 passages changed in the folder, so none compared (0 sources); largest share EGNO, 15 of 19 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (read from the book's title and copyright pages) carries every headline; Andruskiewitsch–Schneider, New Directions in Hopf Algebras, Cambridge University Press 2002 (arXiv journal reference); Montgomery, CBMS 82, 1993 (from EGNO's bibliography only).

- Filed text: none found.
- Pull request text, sentence by sentence against the head: the title and "Adds roadmaps for … coalgebra filtrations and Chevalley theory" (the folder is new: 3 files, 325 lines, nothing removed; six new folders in all); "New §1.0 …" (README lines 47–86); "Three admitted signatures use the existing Mathlib predicate" (`skewPrimitive_antipode`, `skewPrimitive_translate`, `skewPrimitive_difference`, all on `Coalgebra.IsSkewPrimitiveElem`); the Layer 4 sentence (README lines 166–184); the five consumed roadmaps (the headings of "Exact supplier contracts", lines 197–207). All hold.
- The description's new opening section: the merge of main `ece7efb` is the third commit from the head, the fingerprint record and the blank-line removal follow it, and the folder's diff since `831061e` is empty ("No roadmap text of this branch changed in the merge" holds here); the record has 40 `editorial` and 2 `strengthened` entries, none of this folder; seven `Suggested.lean` files are added or changed; the pins are Lean v4.37.0-rc1, Tau Ceti `f98bd9c`, Mathlib `9a422c5`.
- Library declarations opened at the pin: `Coalgebra.IsSkewPrimitiveElem` (Mathlib, `Mathlib/RingTheory/Coalgebra/Primitive.lean`).
- Source locators checked against the text: none this round (no passage changed; the seeded sample falls in no changed passage).
- Cross-roadmap citations in changed passages: none.
- Automatic checks: all passed, the targeted build included; dependency and section checks clean when run again; the pull request changes nothing outside its own roadmap folders and its fingerprint-change record (that diff is empty).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems, lines 41–104); no signature changed.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read (as in the previous reviews); EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to these numbers.
- The published pagination of Andruskiewitsch–Schneider: the README cites it by definition and proposition number only.
- The description's computational controls over `F₁₃` and the Taft module (36 antipode cases, 1296 translations, 720 wrong-order witnesses): no file of the pull request contains them, so the counts were not reproduced.
- The description's `lake build` job count (19,984) for the seven modules: only this folder's module was elaborated here.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The EGNO locators of 1.0 were read and are correct at this head; EGNO was read in the authors' final version on an author's page.
