# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and the pull request's title and description, read against this head, say nothing about this roadmap that the head contradicts and leave no change of it unstated. There are no findings and no small corrections; one format note, carried from the last review, not blocking. One point is left for the human reviewers, as before.

## N01 — `skewPrimitive_translate` and `skewPrimitive_difference` state "grouplike" in two ways

`skewPrimitive_difference` (`Suggested.lean`, line 107) takes `IsGroupLikeElem k g`, while `skewPrimitive_translate` (lines 97–98) takes only `Δa = a ⊗ a` and `Δb = b ⊗ b`, which also admits `a = 0` or `b = 0`; its docstring calls `a` and `b` grouplikes. The statement is true in that wider form, so nothing is wrong; `IsGroupLikeElem k a` and `IsGroupLikeElem k b` would make the two declarations and README 1.0 read alike, or the docstring could say that the counit condition on `a`, `b` is not needed.

## Previous findings

The previous report (of `c6b93de`) had no finding and no small correction. Its format note:

- N01 — not repaired: `skewPrimitive_translate` still takes `(ha : Coalgebra.comul (R := k) a = a ⊗ₜ[k] a)` and the same for `b`, while `skewPrimitive_difference` takes `IsGroupLikeElem`; the folder did not change. Written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `skewPrimitive_difference` (README 1.0; untouched, described by the pull request's text) | `k[C₂]`, `g = σ`, `h = 1`; `g = h` | `Δ(σ−1) = σ⊗σ − 1⊗1`; `σ⊗(σ−1) + (σ−1)⊗1 = σ⊗σ − σ⊗1 + σ⊗1 − 1⊗1`, equal; `ε(σ−1) = 1−1 = 0`; `g = h`: `0` | true; agrees with the description's "needs the counit condition" (`g = 0` gives counit `−1`) | none |
| `skewPrimitive_translate` (README 1.0; untouched, described by the pull request's text) | general `a`, `b` with `Δa = a⊗a`, `Δb = b⊗b`; `a = 0` | `Δ(axb) = (a⊗a)(g⊗x + x⊗h)(b⊗b) = agb⊗axb + axb⊗ahb`; `ε(axb) = ε(a)·0·ε(b) = 0`; `a = 0`: `0` is `(0,0)`-skew primitive | true in the wider form | N01 (form) |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `c6b93de`.

The diff changes no section of the README, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

Dependency check output: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)` against the merge base `6fe03b7`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) as in the earlier reviews; the README is unchanged, and the overlap facts list no dropped id, no second pull request on this folder, no second adder of an id and no second copy; nothing shared beyond what the earlier reviews record.

Source independence: changed passages only: 0 passages compared (the folder has no changed passage), none shared; largest share EGNO, 15 of 19 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (read from the book's title and copyright pages) carries every headline; Andruskiewitsch–Schneider, New Directions in Hopf Algebras, Cambridge University Press 2002 (arXiv journal reference); Montgomery, CBMS 82, 1993 (from EGNO's bibliography only).

- Filed text: none found.
- Pull request text against the head, sentence by sentence for this folder: it says the pull request adds the roadmap (true: 3 files, 326 insertions, not on main); `core = true` set (`metadata.toml`: `topic = "math.QA"`, `core = true`); `skewPrimitive_translate` on grouplikes `a b : H` of a bialgebra with two comultiplication hypotheses, `skewPrimitive_difference` on two `IsGroupLikeElem` elements, `skewPrimitive_antipode` on units (lines 84–109 of `Suggested.lean`); "1.0 notes that in a Hopf algebra the grouplikes are invertible" (README 1.0: "in particular, all grouplikes in a Hopf algebra"); "Three admitted signatures use the existing Mathlib predicate" (the three `Coalgebra.IsSkewPrimitiveElem` theorems); "Both enveloping-primitive locators" (README 4.1 and the Mathlib and Tau Ceti contract, 2 occurrences); the five consumed roadmaps equal the five named under the supplier contracts; "Only three files changed against `c6b93de`" (the diff: two files of BraidedFusionAndModularData and the fingerprint record); the pins (Lean v4.37.0-rc1, Tau Ceti `9843f4f`, Mathlib `9a422c5`) equal the manifest's; "seven Suggested modules" (7 `Suggested.lean` files in the diff against main). The description has no generated summary block. The quoted description is cut near its end; what follows the cut was not read.
- Library declarations opened at the pin: `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` and `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv` (both in `TauCeti/Algebra/Lie/UniversalEnveloping/Primitive.lean`; the first is declared there in the root namespace `UniversalEnvelopingAlgebra`); `Mathlib/RingTheory/Coalgebra/Primitive.lean` still lists "g − h is (g, h)-skew-primitive" as not yet present.
- Source locators checked against the text: none this round (no README passage changed; the seeded sample falls in no changed passage).
- Cross-roadmap citations in changed passages: none.
- Automatic checks: all passed, the targeted build included; dependency and section checks clean when run again; nothing changed outside the pull request's own roadmap folders and its fingerprint-change record (that diff is empty); the fingerprint report finds no unit of this folder changed.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` the only warning (7 theorems).

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read (as in the previous reviews); EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to these numbers.
- The published pagination of Andruskiewitsch–Schneider: the README cites it by definition and proposition number only.
- The description's computational controls over `F₁₃` and the Taft module, and its own proofs of the two restated theorems on Lean 4.38.0-rc2 with Mathlib `3b556f8`: no file of the pull request contains them.
- The end of the pull request's description, beyond the part quoted to this review.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The EGNO locators of 1.0 were read in the earlier reviews and are correct; EGNO was read in the authors' final version on an author's page.
