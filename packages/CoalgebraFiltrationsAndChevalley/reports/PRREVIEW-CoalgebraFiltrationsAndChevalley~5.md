# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 949015e)

**Verdict:** accepted

**Summary.** Accepted: the six lines changed since the previous review replace "prototype" by "target signature" in the Conventions, in 2.3 and in the module docstring of `Suggested.lean`, which repairs the one format note of the previous report; no statement, hypothesis, locator or supplier citation changed, and nothing in the changed passages is false. There are no findings, no small corrections and no format notes. One point is left for the human reviewers, as before.

## Previous findings

- N01 — repaired: "the target signature `coradical`" (Conventions), "The target signatures `chevalley` and `chevalley_lie` state the group and Lie-algebra instances" (2.3), "not constructed in these target signatures" (docstring); the word "prototype" no longer occurs in the folder.

The previous report had no finding (R) and no small correction (C) open.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `coradical` (Conventions, sentence changed) | matrix coalgebra `Mₙ(k)*`; `k[x]` with `x` primitive; zero coalgebra | one atom, the whole coalgebra, so `C₀ = C`; only atom `k·1`, `C₀ = k·1 ≠ C`; no atoms, `sSup ∅ = ⊥` | the Lean body is the sum of simple subcoalgebras, as the sentence says | none |
| `coradicalOne` (same sentence) | `Mₙ(k)*`; `k[x]` in characteristic 0 | `Δ⁻¹(C⊗C) = C`; `Δ(x²) = x²⊗1 + 2x⊗x + 1⊗x²`, middle term outside `C₀⊗C + C⊗C₀`, so `C₁ = ⟨1, x⟩` | equals `C₀∧C₀` of the Conventions | none |
| `chevalley` (2.3, sentence changed) | `G = ℤ`, `V = W = k` with characters `a`, `b`; `G = S₃`, characteristic 2, `V = W` the 2-dimensional simple | `V⊗W` one-dimensional with character `ab`, semisimple; `V⊗V` of dimension 4 is projective, `P(k) ⊕ V` with `P(k)` uniserial of length 2, not semisimple | true as stated with `CharZero`; agrees with the Check of 2.2 | none |
| `chevalley_lie` (2.3, same sentence) | `L = 0`, `V = W = k`; `sl₂`, characteristic 2, `V = W = L(1)` | `k⊗k` one-dimensional, lattice `{⊥, ⊤}` complemented; `Λ²V ⊂ V⊗V` trivial with no complement, excluded by `CharZero` | true as stated | none |

The rows for the untouched statements stand as in the previous review, of `b7ef552`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.3 (the changed passages) | no other roadmap (2.3 needs its own §2.1, Mathlib and Tau Ceti only) | n/a | n/a | the change touches no supplier citation |

Dependency check output: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories; nothing shared beyond what the earlier reviews record (Yetter–Drinfeld modules and Radford's projection: NonsymmetricTannakaReconstruction §5.4, cited; the finite double: HopfBraidingAndDoubles, cited); no other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only: 3 changed passages read (two README sentences, one docstring sentence); each exchanges one word for the roadmap's own term, adds no source-derived prose and no locator, so no source was reopened; largest share EGNO, 13 of 17 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

- Source locators checked against the text: 0 new (the diff adds or changes none; of the seeded sections only 2.3 has a changed line, and its locator, EGNO Theorem 4.12.1, is untouched and stands as verified before).
- Library declarations opened at the pins: none new; the changed sentences name only this roadmap's own `coradical`, `chevalley`, `chevalley_lie`, all declared in `Suggested.lean`.
- Cross-roadmap citations resolved: none in the changed passages.
- Automatic checks: all passed, the targeted build included; dependency check clean; the files changed outside the folder since the previous review all lie in the pull request's own roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (4 theorems, 2 definitions with real bodies); the only change in it is one docstring sentence, so the six elaborated types are those compared with the README in the previous review.
- Pull request text: read against this head; the sentence "target-signature terminology/formatting is consistent" holds for this folder, "The current Lean changes are comments/formatting only" holds for it, and the pins named (Lean v4.37.0-rc1, Tau Ceti f98bd9c, Mathlib 9a422c5) are those of the manifest. Nothing contradicted, nothing unstated.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read; EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to exactly these numbers.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version was read in an earlier review; the README cites it by definition and proposition number only.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its checks are "source/interface checks, not human mathematical approval or full subject coverage". The EGNO and Andruskiewitsch–Schneider locators were found correct in the earlier reviews; EGNO was read in the authors' final version on an author's page.
