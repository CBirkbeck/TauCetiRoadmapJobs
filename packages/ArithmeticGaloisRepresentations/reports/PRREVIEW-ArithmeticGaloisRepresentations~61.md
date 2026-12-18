# Review of ArithmeticGaloisRepresentations (pull request #7026 at 69515a3)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `4bedce6`, together with the pull request's title and description read against this head. Both small corrections of the previous review are repaired as asked (the §1.19 sentence now calls ModularCharactersAndBlocks downstream; the *Needs:* line of §5.13a's function-field target now lists §§1.2 and 1.7), and neither repair introduces a new problem. The title and description say nothing this head contradicts and leave no change of this folder unstated. No findings, no small corrections, no format notes, and nothing left for a human to decide.

## Previous findings

The previous review had no findings (R); its two small corrections are accounted for here.

- C01 — repaired: "For a finite group `Γ`, discrete, `d` is the decomposition map of the downstream RepresentationTheory/ModularCharactersAndBlocks §2.4 for the `ℓ`-modular system `(E, O_E, k_E)`" (§1.19, line 1173).
- C02 — repaired: "*Needs:* §§1.2, 1.7, 2.8 and 5.13; the number-field target above; ReductiveGroups Layer 1." (§5.13a, line 3850). §1.2 supplies restriction, direct sums, tensor products and duals; §1.7 supplies stable subspaces and quotients.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.19: for finite discrete `Γ`, `d` is the downstream ModularCharactersAndBlocks §2.4's map | `C₂`, `ℓ = 2`, `E = ℚ₂` | here: `sgn ≡ 1 mod 2`, `d[sgn] = [1]`; there: reduction of the stable lattice `ℤ₂` gives the trivial class | agree | none |
| same, the word "downstream" | chain of *Needs:* lines on `main` | ModularCharactersAndBlocks §2.4 needs ArithmeticGaloisDuality §R02.4.4; ArithmeticGaloisDuality cites §2.1 of this roadmap | downstream, as the sentence says | none |
| §5.13a function-field target, `⊗` clause | Kummer characters on `ℙ¹` ramified at `{0, ∞}` and at `{1, ∞}` | tensor product unramified outside `{0, 1, ∞}`; `U ∩ U' = ℙ¹ ∖ {0, 1, ∞}`, nonempty | preserved; operation from §1.2 | none |
| §5.13a function-field target, subquotient clause | `W ⊆ V` stable, `I_x` trivial on `V` | `I_x` trivial on `W` and on `V/W`; same `U` serves | preserved; carriers from §1.7 | none |
| §5.13a function-field *Needs:* line, clause by clause | each clause against its provider | `⊕`, `⊗`, dual, restriction → §1.2 (*Operations*); subquotients → §1.7; group-valued → §2.8; `G_{K_C,U}` → §5.13; `r`, closed immersion → ReductiveGroups Layer 1; `E`, topology → number-field target | every clause has a provider; all earlier sections, no cycle | none |

The rows of the previous review for untouched statements stand as in the previous review, of `4bedce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.19, finite-group sentence (line 1173) | RepresentationTheory/ModularCharactersAndBlocks §2.4 (main) | yes | yes: `d : modRepK0 K G → modRepK0 k G` by reduction of stable lattices, for every `p`-modular system | a comparison with a downstream roadmap, now marked so; not a supplier edge |
| §5.13a, function-field target (line 3850) | ReductiveGroups Layer 1 (main) | yes | yes: representations as comodules, the embedding theorem, faithful representations as closed immersions | unchanged by this round's edit |

- Changed passages read in full: 2 (§1.19 line 1173; §5.13a line 3850). In-folder sections opened: §§1.2 (*Operations*), 1.7, 5.13a.
- Cross-roadmap sections opened on `main`: ModularCharactersAndBlocks §2.4 with its *Needs:* line; ArithmeticGaloisDuality's citations of this roadmap; ReductiveGroups Layer 1 heading and overview.
- Seeded sample: none of its fifteen targets lies in a changed passage or cites one; no source locator is added or changed.
- Record: 7 layers at the merge base, all kept with their titles; no heading and no Lean declaration removed, added or restated; `Suggested.lean` unchanged. Against `main` the folder differs by 5 insertions and 1 deletion.
- Pull request text, read against this head: the table row for this roadmap, and the paragraph "In ArithmeticGaloisRepresentations two of the cherry-picked lines carry a further correction made here", describe the two passages exactly; twelve cherry-picked commits and five further changes match the branch's seventeen commits; the stated conflict with #6712 in this README was reproduced by a trial merge of the two heads. No file outside the ten folders the pull request names is changed.
- Other open pull requests changing this roadmap: #6712 (conflicts, stated in the description, which also says it adds nothing once this merges), #5417 and #7167 (merge cleanly).
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (the bare `import Mathlib` is not raised). Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings and no other message.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties and RepresentationTheory/ModularCharactersAndBlocks; the finite-group decomposition map is owned by ModularCharactersAndBlocks §2.4, which §1.19 compares with and does not restate; nothing else shared.

Source independence: changed passages only; 2 passages compared (the §1.19 sentence, the §5.13a *Needs:* line), neither adds wording drawn from a source, none shared; largest share Clozel–Harris–Taylor 2008 as in the previous full count; contents not compared (the change adds, removes or reorders no layer).

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021); §5.13a's predicate is Khare–Wintenberger (I) §5.1's geometric representations. Rests on the README's summary and on KW (I) §5.1, read.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
