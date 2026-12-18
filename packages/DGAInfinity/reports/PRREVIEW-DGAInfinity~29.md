# Review of DGAInfinity (pull request #7019 at 2793730)

**Verdict:** accepted

**Summary.** An incremental re-review of 9 changed lines since `635f4b1`, with the pull request's title and description read against this head. The change applies both small corrections of the previous review: the *Needs:* line of §5.6 now names the instance `AB4 AddCommGrpCat` for the exactness of the summed sequences, and the Mathlib entry of the supplier contracts for §5.6 names all three added inputs; each was opened at the pin and a probe that synthesises both instances elaborates. The title and the DGAInfinity row of the description agree with the head. Accepted, with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

The previous report (at `635f4b1`, accepted) had no findings. Its two small corrections:

- C01 — repaired: the contract entry (lines 2092–2099) now names `CategoryTheory.preadditiveYoneda`, the five lemma with `Mathlib/Algebra/FiveLemma.lean`, and `AB4 AddCommGrpCat`, "for the compact objects of §5.6".
- C02 — repaired: the *Needs:* line of §5.6 (lines 1232–1238) now has "the instance `AB4 AddCommGrpCat` (a direct sum of exact sequences of abelian groups is exact, `Mathlib/Algebra/Category/Grp/AB.lean`)".

The repairs introduce no new problem: the two passages name the same five Mathlib inputs with the same files, and nothing else in the README cites the changed lines.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6 route, exactness of the summed five-term sequences | `AddCommGrpCat.{0}`; index types in the universe of the groups | `AB4 AddCommGrpCat` synthesised by instance search; declared as `AB4.of_AB5` in `Mathlib/Algebra/Category/Grp/AB.lean` | in Mathlib, now named | none |
| §5.6 extension step against the Mathlib five lemma | rows `⨁ᵢ Hom(−, Yᵢ)` and `Hom(−, ⨁Yᵢ)` on `Y[1], X[1], Z, Y, X` | lemma asks `i₁` onto (`Y[1]`), `i₂, i₄` bijective (`X[1]`, `Y`), `i₅` injective (`X`), six exactness and four commutation hypotheses; concludes `i₃` (`Z`) bijective | hypotheses match | none |
| `preadditiveYoneda.obj B` is homological | `C` pretriangulated, `B : C` | instance found with the scoped opposite triangulated structure open | true as cited | none |
| §5.6 statement, degenerate cases | `X = 0`; empty family; `D(k)`, `X = k`, family `(k)_{n ∈ ℕ}` | `0 → 0`; `0 → Hom(X, 0) = 0`; `⨁ₙ H⁰(k) → H⁰(⨁ₙ k)`, both `⨁_ℕ k` | holds | none |
| contract entry for §5.6 against the *Needs:* line | Mathlib names on each side | *Needs:* 8 Mathlib names; the §5.6 entry names 6 (coproducts, coyoneda, yoneda, five lemma, AB4, retracts), the entry above it the other 2 | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | DGAInfinity §5.5 (own) | yes | yes: compact objects of `D(C)` | own section |
| §5.6 | Mathlib `AB4 AddCommGrpCat` | yes, `Mathlib/Algebra/Category/Grp/AB.lean` | yes: coproducts of exact sequences exact | new in this change |
| §5.6 | Mathlib `CategoryTheory.preadditiveYoneda`, homological instance | yes, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean` | yes | unchanged in *Needs:*, new in the contract entry |
| §5.6 | Mathlib `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` | yes, `Mathlib/Algebra/FiveLemma.lean` (additive form of the group lemma) | yes | unchanged in *Needs:*, new in the contract entry |

No section the change touches cites another roadmap.

- Library declarations opened at the pin: 5 (`AB4 AddCommGrpCat`; the homological instances of `preadditiveYoneda.obj` and `preadditiveCoyoneda.obj`; the additive five lemma; `ObjectProperty.IsStableUnderRetracts` in `Mathlib/CategoryTheory/ObjectProperty/Retract.lean`). A probe synthesising the two instances and checking the two names elaborates without error.
- `Suggested.lean` elaborated with `lake env lean`: three `sorry` warnings, nothing else. The pull request does not change it.
- Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed.
- Record: merge base against head, 15 changed lines in the README, all in the *Needs:* line of §5.6 and the Mathlib contract entry for it; no layer, heading or Lean declaration removed, added or retitled.
- Seeded sample: none of the 15 targets lies in the changed passages or is affected by them. Source locators checked against the text: 0 (the change adds none).
- Pull request text: the title counts fifteen roadmaps and the table has fifteen rows, matching the fifteen READMEs the pull request changes; the DGAInfinity row (three Mathlib facts in the *Needs:* line of §5.6, named in the contract entry as well) is what the diff against the base shows; "Nothing here changes what a target states" holds for this folder; SolvingPolynomialEquationsByRadicals, listed as left out, is unchanged against the base. No change outside the pull request's own folders.
- Other open pull requests changing this roadmap (#5417, #6850) merge cleanly with this head, as the description's shared-folder list says.
- Overlap check: read LocalizationOfDGCategories (open), DGAndStableInfinityCategories (open), HochschildHomologyAndHKR (main), ZigzagPreprojective (main), RationalHomotopyModels (main); the one object the change touches, thickness of the compact objects (§5.6), is owned by DGAInfinity and the change adds no statement; nothing shared.

Source independence: changed passages only; 2 passages (the *Needs:* line of §5.6 and its contract entry) compared with the 3 Mathlib files they name, nothing shared beyond declaration names and file paths; largest share KellerIntro2001; arrangement not compared, as no layer is added, removed or reordered.

Research link: from the README's overview and References: Kadeishvili's minimal models, the `A∞` Whitehead theorem and unit strictification (Keller 2001, 2006), Keller's derived Morita theory (1994), relative Koszul duality; §5.6 is the thickness of compact objects (Neeman 1992) that TensorTriangularGeometryDictionary §5.1 uses.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as in the previous review: Keller, Ann. Sci. Éc. Norm. Supér. 27 (1994); Keller, Homology Homotopy Appl. 3 (2001); Toën, Invent. Math. 167 (2007); venues as the README gives them, not reverified this round.

## Not verifiable

- Neeman 1992, Def 0.2, p. 548, the locator of §5.6, which the change leaves untouched: not reopened in this round.
- The description's sentence that one generated line of `umbrellas/GRH-targets.md` will change at the next synchronisation: that file does list §5.6, but the regeneration was not run.

Automatic checks set aside as false positives: the citation lookup reports the fully qualified name of the grading predicate of §0.1 (README line 235) as declared nowhere; `Suggested.lean` declares it as `InternalGrading.IsHomogeneous` inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none
