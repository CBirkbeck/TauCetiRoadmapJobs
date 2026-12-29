# Review of FusionArithmeticAndLifting (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `c6b93de`, and the title and description, read against this head, contain no sentence about this roadmap that the head contradicts. The two supplier sections of BraidedFusionAndModularData that changed since (§0.3 and §4.1) still state what this roadmap takes from them. There is one small correction, on the description's opening block, which does not block; the earlier observation on sources remains for the human reviewers.

## C01 — The description's opening block does not say which roadmap its "§4.1" and "§0.3" belong to

The block "Current head `c41f2cf`" opens its two main items with "README §4.1 requires a ribbon fusion category…" and "§0.3 now consumes the commutator subcategory … The *Needs:* line names the supplier", naming no roadmap. This pull request adds FusionArithmeticAndLifting, which has its own §4.1 (semisimple and cosemisimple Hopf algebras) and its own §0.3 (weak integrality, whose `*Needs:*` line also names BasedRingsAndFusionGradings), so a reader of this roadmap takes the items for changes to it until the checks paragraph, some twenty lines later, says that only the BraidedFusionAndModularData README and `Suggested.lean` and the fingerprint record changed. At this head FusionArithmeticAndLifting §§0.3 and 4.1 are as they were at `c6b93de`.

Writing "BraidedFusionAndModularData §4.1" and "BraidedFusionAndModularData §0.3" in the two item headings would settle it, and a clause such as "FusionArithmeticAndLifting is unchanged at this head" would say the rest.

## Previous findings

The previous report (of `c6b93de`) had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5 obstruction, which cites BraidedFusionAndModularData §4.1 (the supplier section changed since `c6b93de`): `d² = 1 + nd`, `θ + θ⁻¹ = −nd`, θ a root of unity | n = 1, 2, 3, positive and negative conjugate | n=3: d=3.303, −nd=−9.908, modulus > 2; conjugate d=−0.303 gives 0.908 ≤ 2, so the positive conjugate is needed. n=2: −4.828. n=1: −1.618 = 2cos144°, θ⁵=1 | holds; the field comparison of §0.3 is needed and is cited; §4.1 supplies finite order over the general field | none |
| Supplier §4.1 as now written: one N with `θ_X^N = 1` for all simples, stated for the inverse-twist diagonal | semion, Fibonacci, Ising | semion θ=i: N=4, inverse −i also order 4; Fibonacci e^{4πi/5}: N=5; Ising twists 1, −1, e^{2πi/16}: N=16 | the inverse twists have the same common exponent; §2.5's use is covered | none |

The rows for untouched statements stand as in the previous review, of `c6b93de`.

- Changed lines in the folder since `c6b93de`: 0; the diff adds no section, target or source, so no seeded-sample target falls in a changed passage and no source locator was checked anew.
- Supplier sections changed outside the folder and cited here, read at this head: BraidedFusionAndModularData §0.3 (cited by §§1.2, 2.1, 2.2) still defines projective centralization and the projective centralizer, and now takes the commutator subcategory from BasedRingsAndFusionGradings §§3.2 and 3.4, which exist under those ids; §4.1 (cited by §2.5) keeps its statement and gains a general-field Lean target. No `*Needs:*` clause of this folder changed, so no citation table is owed.
- Consumer citation resolved: BraidedFusionWittAndCores §4.3 cites FusionArithmeticAndLifting §§0.1–0.3, which exist under those ids.
- Pull request text, sentence by sentence for this folder: it adds the roadmap (247 inserted lines, 31 headings, the two declarations `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` and `etingofGelaki`); `core = true` is set; §0.4 cites [GN] Theorem 5.2 and Corollary 5.3 and BasedRingsAndFusionGradings §§3.5–3.6; the Mathlib contract names `CategoryTheory.Center` and `CategoryTheory.Center.forget`; §2.2 and §2.5 name the S-matrix orthogonality and Gauss-sum suppliers. All agree with the head. The title describes the change. The description has no generated summary block.
- Automatic checks: every check passed at this head, the supplier-gap check and the targeted build included; none set aside. The diff outside the ten named folders and the fingerprint record is empty; no unit of this folder changes fingerprint.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 21 and 29).
- Dependency check output: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the earlier reviews; nothing shared. The diff adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 changed passages in the folder, so none compared; EGNO remains the largest locator share as recorded previously; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description beyond the point where its quotation is cut (inside the paragraph "Additional arithmetic and braided-cover review repairs") was not read against the head.
- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): agreement with arXiv version 1 numbering remains unchecked; the README cites version 1.
- Zhu (1994), Etingof–Gelaki (1998), and the published versions of Etingof 2018 and Gelaki–Nikshych 2008 were not reread in this incremental round; their unchanged locators stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
