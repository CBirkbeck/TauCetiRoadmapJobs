# Review of FusionArithmeticAndLifting (pull request #6418 at b49b31c)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `c41f2cf`, and the title and description, read against this head, contain no sentence about this roadmap that the head contradicts. The merge of main changed BraidedFusionAndModularData only in its opening, its new §1.5, §4.6, its scope and its references, none of which this roadmap cites; the sections it does cite keep their ids and statements. One small correction on the description is carried from the previous review and does not block; the earlier observation on sources remains for the human reviewers.

## C01 — The description's block for `c41f2cf` still does not say which roadmap its "§4.1" and "§0.3" belong to

The new opening block names BraidedFusionAndModularData throughout and says that "the other nine folders' files are unchanged since their approvals at `c41f2cf`", which is true of this folder (0 changed lines) and settles the present state. The block below it, "Previous head `c41f2cf`", is as it was: its items open "README §4.1 requires a ribbon fusion category…" and "§0.3 now consumes the commutator subcategory…" with no roadmap named, while FusionArithmeticAndLifting has its own §4.1 (semisimple and cosemisimple Hopf algebras) and its own §0.3 (weak integrality), neither of which changed at that head. A reader of this roadmap learns only at the end of that block that the three files changed were BraidedFusionAndModularData's and the fingerprint record.

Writing "BraidedFusionAndModularData §4.1" and "BraidedFusionAndModularData §0.3" in the two item headings would settle it.

## Previous findings

The previous report (of `c41f2cf`) had no finding; its one small correction:

- C01 — partly repaired: the new opening block names BraidedFusionAndModularData for every section it mentions and states that the other nine folders are unchanged; the `c41f2cf` block still says "README §4.1" and "§0.3" with no roadmap. Carried as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.4 (the description cites it): `FPdim(C_ad)/FPdim(X)² ∈ ℤ₊` for nilpotent C; group case `χ(1)² ∣ [G:Z(G)]` | Ising; Rep(D₈); Rep(Q₈); Vec; non-nilpotent Rep(S₃) as control | Ising: C_ad={1,ψ}, dim 2; ratios 2/1, 2/1, 2/2 = 2,2,1. D₈, Q₈: index 4; squares 1,1,1,1,4; ratios 4,4,4,4,1. Vec: 1/1. S₃: Z trivial, C_ad=Rep(S₃), 6/4 ∉ ℤ | holds on nilpotent instances; fails on S₃, so nilpotence is needed and is assumed; the README's Check values agree | none |
| §2.5 obstruction, which cites BraidedFusionAndModularData §§3.3 and 4.1 (supplier README changed since `c41f2cf`, these sections not): `d² = 1 + nd`, `θ + θ⁻¹ = −nd` | n = 1, 2, 3 | n=1: −1.618 = 2cos144°, θ⁵=1. n=2: −4.828, modulus > 2. n=3: −9.908, modulus > 2 | only n ≤ 1 survives a root-of-unity θ; §4.1 at this head still gives finite order over the general field | none |

The rows for untouched statements stand as in the previous review, of `c41f2cf`.

- Changed lines in the folder since `c41f2cf`: 0; the diff adds no section, target or source, so no seeded-sample target falls in a changed passage and no source locator was checked anew.
- Supplier folder changed since `c41f2cf` and cited here, read at this head: BraidedFusionAndModularData. Its README changed in the opening summary, the new §1.5, §4.6 (whose `*Needs:*` line now names §1.5), the scope paragraph and the DGNO reference. This roadmap cites §§0.1, 0.3, 1.1–1.2, 2.1–2.3, 3.3 and 4.1–4.2, all present under those ids and outside the changed hunks; it cites neither §1.5 nor §4.6. No `*Needs:*` clause of this folder changed, so no citation table is owed.
- Library declarations opened at the pin: `CategoryTheory.Center` and `CategoryTheory.Center.forget` in `Mathlib/CategoryTheory/Monoidal/Center.lean`, as the description and the README's Mathlib contract say.
- Pull request text, for this folder: it adds the roadmap (247 inserted lines, 31 headings, the two declarations `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` and `etingofGelaki`); `core = true` is set in `metadata.toml`; §0.4 cites [GN] Theorem 5.2 and Corollary 5.3 and BasedRingsAndFusionGradings §§3.5–3.6; the Mathlib contract names the Drinfeld centre for §2.5; "the other nine folders' files are unchanged since `c41f2cf`" holds here; the fingerprint count of the opening block (18 + 28 entries, two `strengthened`) agrees with the 46 transitions the check reports, none in this folder. The title describes the change. The description has no generated summary block.
- Automatic checks: every check passed at this head, the supplier-gap check and the targeted build included; none set aside. The diff outside the ten named folders and the fingerprint record is empty; no unit of this folder changes fingerprint.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 21 and 29).
- Dependency check output: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the earlier reviews; nothing shared. The diff adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 changed passages in the folder, so none compared; EGNO remains the largest locator share as recorded previously; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description beyond the point where its quotation is cut (inside the paragraph on FiniteQuadraticModuleWittTheory's metric-group dictionary) was not read against the head.
- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): agreement with arXiv version 1 numbering remains unchecked; the README cites version 1.
- Zhu (1994), Etingof–Gelaki (1998), and the published versions of Etingof 2018 and Gelaki–Nikshych 2008 were not reread in this incremental round; their unchanged locators stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence/sources.** The pull-request description says the contribution was "aided by Muse Spark and Codex; Claude also assisted"; the README cites EGNO for most located statements.
