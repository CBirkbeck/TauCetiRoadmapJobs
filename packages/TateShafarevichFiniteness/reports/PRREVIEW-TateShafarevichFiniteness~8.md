# Review of TateShafarevichFiniteness (pull request #9248 at 1cffb36)
**Verdict:** accepted

**Summary.** An incremental re-review of 85 changed lines since `a0e4521`: accepted with no finding. The former sections 2.5 and 3.6 now stand, with their statements unchanged, in an unnumbered `## Provenance` section after the layers, and the layers are again exactly those of `main` (39 insertions and no deletion against the merge base); the internal references, the new Scope bullet and the two contract lines were checked against the head and the pins. One small correction and three format notes remain, none blocking. The small correction concerns the fingerprint record the pull request still carries, which now classifies nothing and makes the repository's fingerprint check fail; removing it is for the humans who merge.

## C01 — The pull request still adds a fingerprint record, though its description says none is needed, and the record now classifies nothing

The description says "the change adds no text inside a layer, so no section's fingerprint changes and the pull request needs no fingerprint-change record". That is true of the folder, but the pull request still adds `goals/fingerprint-changes/TateShafarevichFiniteness-c2372120.toml`, whose one `[[roadmap]]` entry (11 sections, editorial) has the note "Layers 2 and 3 each gain one section (2.5 and 3.6), with a sentence in the layer introduction and a line in Dependencies". The head has no section 2.5 or 3.6 and no such sentence or line, so no fingerprint moves and the entry matches nothing: `.github/scripts/check_fingerprint_changes.py` reports "an entry this change adds classifies nothing in it" for that digest, and it exits with an error on any such problem (its last line returns 1 when a record problem remains).

The record has not landed on `main`, so the repair is to delete it from the pull request; the description's sentence is then true as it stands. Nothing in the roadmap folder needs to change for this.

## N01 — The quantifier in the twist's smoothness condition can be misread

In (a) of the first Provenance subsection (README line 329), "the point 0 is fixed under ∗ by every element of Aut(ℂ/F) that fixes some number field in ℂ pointwise, the field depending on the twist" can be read with "some" inside the relative clause; every automorphism fixes ℚ, so on that reading every cocycle vanishes. The intended order is: for some number field K ⊂ ℂ, depending on the twist, every element of Aut(ℂ/F) that fixes K pointwise fixes 0 under ∗. Carried from the previous review.

## N02 — The OAI26lib entry names no commit, though Provenance gives about sixty locators into its files

Naming the commit the files were read at in the References entry (line 437) would keep the locators resolvable when files move. Carried from the previous review.

## N03 — Untouched text: README, the *Needs:* lines of 1.2, 2.1 and 3.2

The Checks of those sections use 1.1, 2.4 and 3.1, and 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible`; these could be added to those lines, the first three marked as used by a Check only. Carried from the earlier reviews; for a separate pull request.

## Previous findings

The previous review had no finding (P1 or P2). Its remarks:

- C01 (2.5 and 3.6 scheduled but plan no work) — repaired: both are subsections of `## Provenance`, after Downstream consumers, with no number and no *Needs:* line: "It plans nothing: what it records is the collection's".
- C02 (description: "the period bound, (i) of 2.1"; "the roadmap follows") — repaired: "(i) of 2.1, the finiteness of every Ш, in the lowest universe".
- C03 (Scope list lacks the elliptic route) — repaired: "The collection's elliptic route to its statement over ℚ, and its digit with the collision classes EdgeCollision and EdgeCollisionV and the detection theorems (Provenance, above)."
- N01 — not repaired: "fixes some number field in ℂ pointwise, the field depending on the twist" (line 329). Written again as N01.
- N02 — not repaired: the OAI26lib entry (line 437) names no commit. Written again as N02.
- N03 — not repaired, untouched text. Written again as N03.

The repair introduced one new point, C01: the fingerprint record written for the earlier head was left in the pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Provenance (a): g∗(x + y) = g∗x + gy, cocycle g ↦ g∗0 | c(gh) from the identity; Tau Ceti `IsSemilinearTorsor.smul_op_smul` | (gh)∗0 = g∗(0 + c(h)) = c(g) + g·c(h): a 1-cocycle. Lean: `g • (op a • p) = op (g • a) • g • p`, additive form with p = x, a = y | agrees | none |
| Provenance (c) of the second subsection: 1/P⁴ < detection bound | P³ against 10^50 and Y^20 | needs P³ > 10^50, resp. P³ > Y^20; the text asserts it for every parameter, as the previous review computed from the collection's fields; wording unchanged by the move | agrees | none |
| Provenance Check 2: not unbounded ⇔ some m ≥ 1 divisible by every period | periods {1, 2, 4}; periods {2^n} | m = 4 works; no m is divisible by every 2^n and periods ≥ n exist for every n | agrees | none |
| Internal references rewritten by the move | each "(x) of the subsection above / next subsection" against its target | (b)→arena step, line 330; (c)→zeta zeros, 331; (e)→H¹ and (LF+), 333; "(b) of the next subsection"→EdgeCollisionV's two fields, 347 | all resolve | none |
| Provenance intro: "no section of the layers uses it" | grep of the layers for 2.5, 3.6, Provenance | no occurrence above line 321; the folder's diff against the merge base is 39 insertions, 0 deletions, all at lines 321–355, 372, 388, 401 | true | none |
| Description: "needs no fingerprint-change record" | the pull request's files outside the folder | one record file added, digest c2372120…, sections = 11; units moved at this head: 0 | record classifies nothing | C01 |

Rows for the untouched statements, and for the statements of the two Provenance subsections that the move left word for word, stand as in the previous review, of `a0e4521`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Provenance (comparison, no *Needs:* line) | SelmerIwasawaCohomology §2.12a | yes, on main | yes | the local H¹ comparison identifying the two kinds of kernel |
| Provenance (comparison) | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simple abelian varieties |
| Provenance (comparison) | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré complete reducibility |
| Provenance (comparison) | RiemannHypothesisStatementsAndConsequences §9.9 | yes, nested under RiemannHypothesisForDirichletLFunctions | yes | "Prime counts under a zero-free half-plane" |

- Library declarations opened at the pins: Mathlib `IntermediateField.fixingSubgroup` (FieldTheory/Galois/Basic.lean), `NumberField.finite_of_discr_bdd` (NumberTheory/NumberField/Discriminant/Basic.lean), `WeierstrassCurve.Affine.Point` (AlgebraicGeometry/EllipticCurve/Affine/Point.lean); Tau Ceti `TauCeti.complexProjectiveZeroLocus`, `TauCeti.IsSemilinearTorsor`, `TauCeti.ContCohomology.H1`, `NumberField.ExtendedRiemannHypothesis`: 7 of 7 present in the files the contracts name.
- Cross-roadmap citations of the changed text resolved on main: the 4 of the table.
- Automatic checks: all passed at this head. Dependency check, rerun: `depcheck: 159 roadmaps, 829 edges, 0 problem(s)`. Section check, rerun: `sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (untouched by the pull request): exit 0; the only warnings are four `declaration uses sorry`, at lines 161, 234, 244 and 289.
- Record of the roadmap: the head keeps all three layers and every item of the merge base (no deletion); `metadata.toml` has `core = true`. Seeded sample: none of the sampled sections 1.1–3.5 lies in or is affected by the change.
- Title and description against the head: every sentence about the folder holds; one sentence on the fingerprint record is contradicted by the pull request's own files (C01). Outside the folder the pull request changes only that record.
- OAI26lib was not opened again: the two subsections differ from the text the previous review read against openai/math 25d68c0 only in their cross-references and in "records" for "states".
- Filed text: none found.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and DivisorClassesOnSurfacesOverFiniteFields (open), and EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields and SelmerIwasawaCohomology (main); nothing shared, as in the previous review: the change adds no object, and no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the passages the change since `a0e4521` rewrites (the Provenance introduction, the Scope bullet, the two contract lines and the rewritten cross-references) were compared with 1 source, OAI26lib, as the previous review read it: none shared; largest share OAI26lib, all of the about sixty locators of Provenance; no layer is added, removed or reordered, so contents were not compared.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OAI26TSF (2026) rests its claimed proof of the Tate–Shafarevich conjecture (Tate 1966, p. 420). The Provenance section records how OAI26lib's Lean reaches that theorem and its elliptic case over ℚ. Rests on the README and the OAI26lib files read in the previous review.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the Provenance section records OAI26lib's period predicates, deductions and digit bounds (openai/math, read at 25d68c0) and adds no target; the headlines stay OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1. Field: number theory. No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The collection's notions that Provenance names without stating (worlds, arenas, matrix kits, tapes, readings, tensor models, `TensorModel.Approx`, `Ready`): the README says they are not defined here, and they were not traced beyond what the previous review quotes.
- Carried from earlier reviews, in untouched passages: LangTate58 (JSTOR only) and Mumford66 (paywalled) were not read.

## Source issues

- none

## For the human reviewers

- Fingerprint record: the pull request adds `goals/fingerprint-changes/TateShafarevichFiniteness-c2372120.toml`, written for the earlier head; at this head it classifies nothing and the repository's fingerprint check fails on it. It has not landed, so it can be deleted (C01).
- Licence (carried, `Suggested.lean` unchanged): `specClosure`, `specGalois`, `GeometricPoints` and its Galois action are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0; a docstring credits it.
