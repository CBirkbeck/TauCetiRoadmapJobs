# Review of ArtinAlgebras (pull request #3312 at 3b6c905)
Folder: `TauCetiRoadmap/RepresentationTheory/ArtinAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 25 lines changed since `e9a1b28`. The endpoint-radical statement of §3.3 is now stated for every almost-split conflation of an exact category, with the derived `Ext¹` version as a separate abelian specialization; it was recomputed on four instances and its two new locators were read at the source, so the previous finding is repaired and no finding remains. Two small corrections (the Stacks lemma is cited for more than it states; the pull request's description describes the earlier head) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Stacks Lemma 13.27.5 gives the bijection of extension classes, not the compatibility of the two actions for which it is cited

In the abelian specialization of 3.3 (README.md:649–651) the sentence "the Yoneda comparison identifies these two actions with the actions on derived `Ext¹` whenever it is defined" carries the locator Stacks, Lemma 13.27.5. That lemma (Stacks06XU lines 4425–4428) says that every element of the derived group is the class of a Yoneda extension and that two extensions are equivalent exactly when their classes agree; it says nothing about pushout along a map out of `A` or pullback along a map into `B`. A reader who opens the tag for the identification of the actions does not find it. The sentence itself is true: the compatibility is Mathlib's `CategoryTheory.ShortComplex.ShortExact.extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`), applied to a map of short exact sequences that is the identity at one end, and the `*Needs:*` line already names it.

Smallest change: attach the Stacks locator to the bijection and name the naturality for the actions, for instance "the Yoneda comparison is a bijection onto derived `Ext¹` ([Stacks, Lemma 13.27.5]) and carries pushout and pullback to composition with `Ext.mk₀`, by `extClass_naturality`".

## C02 — The pull request's description describes the previous head

"Adds one paragraph … It specifies the two one-sided Jacobson-radical annihilator statements for the derived Ext¹ class of an almost-split short exact sequence in an abelian category with enough projectives." At this head the change adds two paragraphs: the statement for an almost-split conflation of an exact category, in the Yoneda `Ext¹` of 3.1, and an abelian specialization for Mathlib's derived `Ext¹` with enough projectives; it also extends the `*Needs:*` line of 3.3 with two library declarations. The text that would be right: "Adds two paragraphs to §3.3: the two one-sided Jacobson-radical statements for the class of an almost-split conflation of an exact category, and their specialization to derived `Ext¹` in an abelian category with enough projectives; extends the `*Needs:*` line of 3.3 accordingly." The last sentence ("No Lean declaration, roadmap dependency, or other file changes") still holds.

## N01 — The two new locators are not in `## References`

The [INP] entry (README.md:1407–1412) lists the locators used but not Prop. 2.14(2), p. 14, and the Stacks project, cited at README.md:651, has no entry. Add both.

## Previous findings

- R01 — repaired: "Let `δ` be the class of an almost-split conflation `L ↪ E ↠ M` in an exact category. In the Yoneda `Ext¹(M, L)` of 3.1 …", with a separate "Abelian specialization" for derived `Ext¹` with enough projectives.
- C01 — repaired: the `*Needs:*` line of 3.3 now ends "For the abelian specialization, use Tau Ceti `CategoryTheory.ShortComplex.ShortExact.exists_extClass_eq` and Mathlib `CategoryTheory.ShortComplex.ShortExact.extClass_naturality`."
- C02 — repaired: "Deduce both equalities from almost-split factorization and the local endomorphism rings of the end terms (see [INP, Prop. 2.14(2), p. 14])"; the locator was read and supports the factorization step.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.3 endpoint radicals, `End(L)` side, exact category (changed) | finite abelian groups (no nonzero projectives), `0 → ℤ/p → ℤ/p² → ℤ/p → 0` | `Ext¹` has `p` elements; `rad End(L) = 0` kills `p`; `𝔽_p·δ` has `p` | true in the new generality | none |
| same, radical nonzero | `k[x]/(x³)`, `L = M = A/(x²)` | `End(M) = k[x]/(x²)`, maps through `A`: `(x)`; `Ext¹` dim 1; `rad = (x)` acts by 0: killed dim 1; `End·δ` dim 1 | true | none |
| same, non-self-extension | `T₂(k)`, `0 → S₁ → P₂ → S₂ → 0` | `Ext¹(S₂, S₁) = k`; both radicals 0; killed: `k`; `End(L)·δ = k = δ·End(M)` | true, both sides | none |
| same, both inclusions in general | `ξ ≠ 0` killed; `f` a unit; `f` a non-unit | `h_* ξ = δ ≠ 0` so `h` unit, `ξ = (h⁻¹)_* δ`; `r_*(u_* δ) = (ru)_* δ = 0`; `f_* δ = t_* i_* δ = 0` | true | none |
| 3.3 `End(M)` side (changed) | same three instances, dual argument through the left almost-split inflation | same counts (`p`; dim 1; `k`) | true | none |
| 3.3 abelian specialization (added) | `exists_extClass_eq` and `extClass_naturality` at the pins | realization needs `[Projective S.X₂]` with `S.X₃ = M`: supplied by a projective presentation; naturality with `τ₃ = 𝟙` gives pushforward `= comp (mk₀ τ₁)` | true as stated; hypothesis matches the declaration | C01 (locator scope only) |
| 3.1 comparison cited by the changed text | `ShortExact.extClass_baerSum` at the pin | present in Tau Ceti `Algebra/Homology/Ext/BaerSum.lean:106` | citation resolves | none |

The rows for untouched statements stand as in the previous review, of `e9a1b28`.

- Source locators checked against the text: 2. INP Prop. 2.14(2), p. 14 (INP lines 925–931: for nonzero `μ ∈ E(C, Y)` there is `a : Y → A` with `aμ = δ`, and dually; page 14 confirmed); Stacks Lemma 13.27.5, tag 06XU (Stacks06XU lines 4425–4428: bijection of classes only, C01). No target of the seeded sample lies in the changed passages (3.1 is cited by them; its comparison declaration was resolved).
- Library declarations opened at the pins: 4. Tau Ceti `exists_extClass_eq` (`Algebra/Homology/Ext/Realization.lean:41`), `extClass_baerSum` (`Algebra/Homology/Ext/BaerSum.lean:106`), `isLeftAlmostSplit_f_iff_extClass` (`CategoryTheory/AlmostSplit/Ext.lean:41`); Mathlib `extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`).
- Cross-roadmap citations in the change: 0. Overlap facts: no other open pull request changes this roadmap; no dropped or revision-only id.
- Record: 8 layers at the merge base, 8 at the head; none removed, retitled or added; 0 Lean declarations changed; no file changes outside the folder.
- Automatic checks: all pass on this head. Elaboration of `Suggested.lean`: 26 `sorry` warnings and nothing else; the file is unchanged since the previous review, so no signature was rechecked and no padding probe applies.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Headlines: the changed statement is not a headline and adds nothing to `Suggested.lean`.

Overlap check: read QuiverRepresentations (main), NoncommutativeFlatness (main), StablePeriodicCurved (main); nothing shared.

Source independence: 2 passages compared with 2 sources (changed passages only: INP lines 925–931, Stacks06XU lines 4416–4428), none shared, longest common run under 6 words; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap states Auslander-Reiten theory of Artin algebras and of exact categories (Auslander-Reiten-Smalø 1995; Iyama-Nakaoka-Palu; Enomoto; Lenzing-Zuazua) and the Auslander correspondence; the changed statement is the simple-socle property of `Ext¹(M, τM)` behind Auslander-Reiten duality. Rests on the README's summary and source list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
