# Review of GaloisActionOnEtaleCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4fb8d69`, so this round read the pull request's title and description and re-resolved the folder's supplier citations against this head. Accepted, with no findings. There are two small corrections and one format note, none blocking: the pull request has since rewritten PadicPeriodRings §1.1 and §2.1, so two sentences of this README now describe those sections as they were, and the description does not mention this folder's AInfCohomology citation change. Nothing is left for a human to decide; one decision of the human reviewers was applied.

## C01 — The README's description of PadicPeriodRings §1.1 and §2.1 is that of the previous head, not this one

A reader who follows the scope bullet to the supplier finds the two sections the other way round from what is said. The scope bullet (README line 494) says "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite. PadicPeriodRings §2.1 is the complete discretely valued mixed-characteristic case with perfect residue field", and the supplier contract (line 580) cites "§2.1 (*PadicFieldCompletion*)" as "the general-base case". At `4fb8d69` that was right. At this head, PadicPeriodRings Layer 1 opens "Throughout, `K` has the generality of the Conventions", and §1.1 itself constructs `PadicFieldCompletion` with its jointly continuous `G_K`-action for every complete discretely valued mixed-characteristic `K` with perfect residue field ("No finite-residue-field or local-compactness assumption is used"); `completedGaloisAction_continuous` on Mathlib's `ℂ_p` is named there as a specialisation. §2.1 now only uses that carrier: it proves functoriality and, given a valued embedding `K → ℂ_p`, the comparison `C_K ≃ ℂ_p`. For `K = Frac W(𝔽_p(s)^perf)`, §1.1 applies and the comparison of §2.1 does not. The description's own migration table says the same ("General base now throughout Layer 1").

No stated result is affected: both cases remain narrower than §0.2 (characteristic 0, discrete valuation), the third Check of §0.2 still holds as written (§1.1 still names `completedGaloisAction` and its joint-continuity statement), and the closing sentence of the bullet stays true. The smallest change is to the two sentences, for example: "PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*), with finite `K/ℚ_p` inside `PadicAlgCl p` (`completedGaloisAction`) as a specialisation; its §2.1 compares that completion with Mathlib's `ℂ_p`", "Two narrower forms" in place of "Three", and in the contract "§1.1 (*PadicFieldCompletion*; `completedGaloisAction` on `ℂ_p`) and §2.1 (comparison with `ℂ_p`)".

## C02 — The description does not state this folder's change to its AInfCohomology citation

Besides the PadicPeriodRings repointing, this pull request changes three citations of AInfCohomology §AI.3.1 in this README (§4.4 (b), the import list, the supplier contract) from the code-font name `AInf.primitive_mod_p_comparison` to the item's title, *Primitive mod-p comparison and finiteness*. The description speaks only of period-ring citations ("Consumer repairs cover the reviewed Needs lists, dependency summaries, supplier tables, bare prose and backtick-qualified citations"); an earlier version of the description recorded this change and the present one does not. One sentence would do: "GaloisActionOnEtaleCohomology: the PadicPeriodRings scope comparison and Check are repointed, and AInfCohomology §AI.3.1 is cited by its item title instead of an undeclared name."

## N01 — Source and library locators carry line numbers that a reader cannot resolve

About forty citations in the README give a line number after the locator, for example "scholze2013, Theorem 5.1, page 28, line 1279" in §4.4 (b). The source line numbers refer to a text extraction readers do not have, and library line numbers drift with the next commit; the theorem number and printed page, or the declaration's name and file, already locate each item. They could be dropped when the README is next revised. Carried from the previous review; the folder has not changed since.

## Previous findings

- The previous review (of `4fb8d69`) had no findings; nothing to carry.
- Its N01 — not repaired: "(scholze2013, Theorem 5.1, page 28, line 1279)" stands in §4.4 (b), as do the other line numbers; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope bullet: "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite" | `K = ℚ_p`; `Frac W(𝔽̄_p)`; `Frac W(𝔽_p(s)^perf)` | README: first only. Supplier §1.1 at this head: all three (Conventions generality, no finite-residue assumption) | out of date | C01 |
| Supplier contract: "§2.1 (*PadicFieldCompletion*) … the general-base case" | same three fields | `PadicFieldCompletion` is constructed in §1.1; §2.1 uses it and compares with `ℂ_p` given a valued embedding: first two fields only, third has none | out of date | C01 |
| Scope bullet: none of the narrower forms covers every residue characteristic | `K = ℂ((t))`; `K = 𝔽_p((t))`; `K = ℂ_p` | PadicPeriodRings: characteristic 0, discrete: none of the three. DiamondsAndVStacks §D6.7 needs a topologically nilpotent prime: not `ℂ((t))`. §0.2: all three | true | none |
| §0.2, third Check: for finite `K/ℚ_p` the extension is PadicPeriodRings §1.1's `completedGaloisAction`, and joint continuity recovers that section's statement | supplier README §1.1 and `Suggested.lean` at this head | §1.1 extends by `UniformSpace.Completion.map`, "as in `completedGaloisAction`", and names `completedGaloisAction_continuous` on `PadicComplex`; both declared | true | none |
| §4.4 (b): AInfCohomology §AI.3.1, *Primitive mod-p comparison and finiteness* | `X` proper smooth over `C ⊇ ℚ_p`, `L = 𝔽_p`; a point (`d = 0`) | Item of that title at this head: finite-dimensional, zero for `i > 2 dim X`; point: `H⁰ = 𝔽_p`, higher zero. Untouched by the supplier's changes since `4fb8d69` | resolves | none |
| `exists_galois_continuousAut_equiv` (headline, cited by the scope bullet) | elaboration at this head | one `sorry` warning, nothing else; file identical to `4fb8d69` | equals §0.2 end theorem | none |

The rows for untouched statements stand as in the previous review, of `4fb8d69`.

- Source locators checked against the text: 0 this round; the folder has no changed passage and no target of the seeded sample lies in text the supplier changes affect.
- Library and supplier declarations opened: `completedGaloisAction`, `completedGaloisAction_continuous` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§1.1, 2.1 (both rewritten since `4fb8d69`; see C01); AInfCohomology §AI.3.1; PadicDifferentialEquationsAndRigidCohomology §RD.0.33; SchemeAndStackFoundations §§0.23a, 1.10, 2.1, 2.2, 2.6, 2.10, 2.11, 2.15, 2.16 (headings present after the merge of main). ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, ProfiniteCohomology, EnhancedDerivedSheaves, ArithmeticGaloisRepresentations, DiamondsAndVStacks: READMEs unchanged since `4fb8d69`.
- Automatic checks: all passed; none set aside. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 120), nothing else; single `import Mathlib`, no `set_option`.
- Dependency check: `depcheck: 45 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 5 layers at the merge base, 5 at the head; 0 headings and 0 Lean declarations removed, added or restated; the folder's change against the base is 5 README lines replaced. No file outside `TauCetiRoadmap/` is changed against the base; the other changed folders are the pull request's own.
- Pull request text: title and description read against this head. No sentence is contradicted by this folder; the migration table's rows for old §1.1 and §2 agree with the supplier at this head (and with C01). One change left unstated: C02.
- Downstream use: not rerun (incremental re-review; no statement altered).

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology (main; the closest open ones are revisions of ClassicalAdicEtaleCohomology) and PadicPeriodRings at this head; nothing shared. The completed field for an arbitrary complete non-archimedean `K` is owned here (Layer 0); PadicPeriodRings §1.1 owns the narrower discretely valued mixed-characteristic case, as it did on main under another section number.

Source independence: changed passages only; the folder has no changed passage since `4fb8d69`, so 0 passages compared; largest share stacks03N1, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap constructs the Galois action on étale cohomology of geometric fibres of schemes and rigid spaces, with Hochschild–Serre and ℓ-adic continuity, as in Huber 1996, de Jong–van der Put 1996, Scholze 2013 and Hansen–Zavyalov 2023; rests on the README's summary and sources.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; nothing in this round adds a locator into them.

## Source issues

- none

## For the human reviewers

- The decision on the new PadicPeriodRings numbering was applied: the renumbering is not raised; the folder's two citations (§§1.1, 2.1) were checked by subject against the new sections, which gave C01.
