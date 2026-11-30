# Review of ArtinAlgebras (pull request #3312 at 3b6c905)
Folder: `TauCetiRoadmap/RepresentationTheory/ArtinAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `3b6c905`, whose subject is the pull request's title and description as they now stand. Every sentence of both was checked against the head and against the change from the base, and all hold; the previous remark on the description is repaired. The roadmap text is unchanged, so one small correction (the Stacks lemma is cited in §3.3 for more than it states) and one format note (two locators missing from the references) are carried over, neither blocking; nothing is left for a human to decide.

## C01 — Stacks Lemma 13.27.5 gives the bijection of extension classes, not the compatibility of the two actions for which §3.3 cites it

In the abelian specialization of 3.3 (README.md:649–651) the sentence "the Yoneda comparison identifies these two actions with the actions on derived `Ext¹` whenever it is defined" carries the locator Stacks, Lemma 13.27.5. That lemma (Stacks06XU lines 4425–4428) says that every element of the derived group is the class of a Yoneda extension and that two extensions are equivalent exactly when their classes agree; pushout and pullback do not occur in it. The sentence is true: the compatibility is Mathlib's `CategoryTheory.ShortComplex.ShortExact.extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`), which the `*Needs:*` line already names. The pull request's description now states this division correctly ("gives the bijection on extension classes"; "gives compatibility with pushout and pullback"), but the README sentence is as before, and the description does not merge with it.

Smallest change: move that division into the README sentence, for instance "the Yoneda comparison is a bijection onto derived `Ext¹` ([Stacks, Lemma 13.27.5]) and carries pushout and pullback to composition with `Ext.mk₀`, by `extClass_naturality`".

## N01 — The two locators added in §3.3 are not in `## References`

The [INP] entry (README.md:1407–1412) lists the locators used but not Prop. 2.14(2), p. 14, and the Stacks project, cited at README.md:651, has no entry. Add both.

## Previous findings

- C01 — not repaired: README.md:649–651 still reads "the Yoneda comparison identifies these two actions with the actions on derived `Ext¹` whenever it is defined ([Stacks, Lemma 13.27.5]…)"; only the description was clarified. Carried as C01.
- C02 — repaired: the description now reads "This README-only amendment adds two milestones to ArtinAlgebras §3.3", names the exact-category statement and the abelian one, and says the `Needs` line names the realization and naturality lemmas.
- N01 — not repaired: the [INP] reference entry still lacks Prop. 2.14(2), p. 14, and there is no Stacks entry. Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.3 endpoint radicals, `End(L)` side (described by the title and description) | `0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` in `mod (ℤ/4)` | `Ext¹(ℤ/2, ℤ/2)` has 2 elements; `rad End(L) = 0` kills 2; `End(L)·δ = {0, δ}` has 2 | true; description's "left endpoint … pushforwards" matches | none |
| 3.3 `End(M)` side | same sequence | `rad End(M) = 0` kills 2; `δ·End(M) = {0, δ}` has 2 | true; "right endpoint … pullbacks" matches | none |
| 3.3 abelian specialization (description: presentation "of the right endpoint") | `exists_extClass_eq`, `extClass_naturality` at the pins | realization needs `[Projective S.X₂]`, `S.X₃ = M`; naturality with `τ₃ = 𝟙`: `h₁.extClass.comp (mk₀ τ₁) = h₂.extClass` | true; README says "projective presentation of `M`" | C01 (locator scope) |
| Description's reference paragraph | Stacks 13.27.5; Mathlib link; INP Prop. 2.14(2) | lemma: bijection of classes only; link commit `1b1ccf4b` equals the Mathlib pin, line 121 is `extClass_naturality`; INP statement on page 14 | all three sentences true | none |

The rows for untouched statements stand as in the previous review, of `3b6c905`.

- The pull request's text against the head: title and 7 sentences of the description checked. "README-only": the change from the base is 18 insertions and 1 deletion in `README.md`, no heading, layer or Lean declaration added or removed, no supplier added, no file outside the folder. "two milestones": the paragraphs "Endpoint radicals and the almost-split class" and "Abelian specialization". No sentence contradicted, no change left unstated.
- Source locators checked against the text: 2 (INP lines 925–931, page 14; Stacks06XU lines 4425–4428). No target of the seeded sample lies in a changed passage (the folder did not change).
- Library declarations opened at the pins: 2. Mathlib `extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`); Tau Ceti `exists_extClass_eq` (`Algebra/Homology/Ext/Realization.lean:41`).
- Cross-roadmap citations in the change: 0. Overlap facts: no other open pull request changes this roadmap; no dropped or revision-only id.
- Record: 8 layers at the merge base, 8 at the head; none removed, retitled or added.
- Automatic checks: all pass on this head. Elaboration of `Suggested.lean`: 26 `sorry` warnings and nothing else; the file is unchanged, so no signature was rechecked and no padding probe applies.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Headlines: the changed statement is not a headline and adds nothing to `Suggested.lean`.

Overlap check: read QuiverRepresentations (main), NoncommutativeFlatness (main), StablePeriodicCurved (main); nothing shared.

Source independence: 2 passages compared with 2 sources (changed passages only: INP lines 925–931, Stacks06XU lines 4425–4428), none shared; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap states Auslander-Reiten theory of Artin algebras and of exact categories (Auslander-Reiten-Smalø 1995; Iyama-Nakaoka-Palu; Enomoto; Lenzing-Zuazua) and the Auslander correspondence; the changed statement is the simple-socle property of `Ext¹(M, τM)` behind Auslander-Reiten duality. Rests on the README's summary and source list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
