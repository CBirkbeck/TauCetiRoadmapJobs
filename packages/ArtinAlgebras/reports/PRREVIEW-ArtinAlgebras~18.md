# Review of ArtinAlgebras (pull request #3312 at bd74d60)
Folder: `TauCetiRoadmap/RepresentationTheory/ArtinAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 19 lines changed since `3b6c905`. Both remarks of the previous review are repaired: the abelian specialization of §3.3 now cites the Stacks lemma only for the bijection of extension classes and Mathlib's naturality lemma for the compatibility with pushout and pullback, and the references list carries the two missing locators. The new sentences were checked against the sources and the pinned libraries and are true; there are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- C01 — repaired: README.md:649–653 now reads "Yoneda extension classes are in bijection with derived `Ext¹` … ([Stacks, Lemma 13.27.5]). By `extClass_naturality`, pushout and pullback correspond to postcomposition and precomposition, respectively, with `Ext.mk₀` of the endpoint map."
- N01 — repaired: the [INP] entry (README.md:1413–1414) lists "Prop. 2.14(2), p. 14 (factorization of the almost-split class through a nonzero extension with a common endpoint)", and README.md:1442–1444 is a [Stacks] entry for Lemma 13.27.5, Tag 06XU.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.3 abelian specialization: Yoneda classes ↔ derived `Ext¹` (Stacks 13.27.5) | Stacks06XU lines 4425–4428, `i = 1` | lemma: every element of `Ext^i(B, A)` is a class `δ(E)`; `E ~ E′` iff `δ(E) = δ(E′)`: surjective and injective on classes | true; the lemma states exactly the bijection claimed | none |
| 3.3: pushout ↔ postcomposition with `Ext.mk₀` | `extClass_naturality` with `τ₁ = a`, `τ₃ = 𝟙` (pushout square); `ℤ/2 → ℤ/4 → ℤ/2`, `a ∈ {0, 1}` | `h₁.extClass.comp (mk₀ a) = (mk₀ 𝟙).comp h₂.extClass = h₂.extClass`; `a = 1`: δ; `a = 0`: split, class 0 | true | none |
| 3.3: pullback ↔ precomposition with `Ext.mk₀` | same lemma on the map pullback → original, `τ₁ = 𝟙`, `τ₃ = c`; same sequence, `c ∈ {0, 1}` | `h₂.extClass = h₂.extClass.comp (mk₀ 𝟙) = (mk₀ c).comp h₁.extClass`; `c = 1`: δ; `c = 0`: 0 | true; directions not reversed | none |
| References: INP Prop. 2.14(2), p. 14, as "factorization of the almost-split class through a nonzero extension with a common endpoint" | INP lines 925–931 (page 14 begins at line 890) | (2)(b): non-split `θ ∈ E(X, A)` gives `c` with `θc = δ`; dually non-split `μ ∈ E(C, Y)` gives `a` with `aμ = δ` | description matches; page 14 correct | none |
| 3.3 endpoint radicals (cited by the changed text) | `0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` in `mod (ℤ/4)` | `Ext¹(ℤ/2, ℤ/2)` has 2 elements; `rad End = 0` kills both; `End·δ = δ·End = {0, δ}` has 2 | true | none |

The rows for untouched statements stand as in the previous review, of `3b6c905`.

- Source locators checked against the text: 2 (INP lines 925–931 on page 14; Stacks06XU lines 4425–4428). No target of the seeded sample lies in a changed passage (the change is in 3.3 and in the references).
- Library declarations opened at the pins: 2. Mathlib `CategoryTheory.ShortComplex.ShortExact.extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`); Tau Ceti `CategoryTheory.ShortComplex.ShortExact.exists_extClass_eq` (`Algebra/Homology/Ext/Realization.lean:41`, needs `[Projective S.X₂]`). Both are named in full on the `*Needs:*` line of 3.3.
- The pull request's text against this head: title and description checked sentence by sentence. "README-only" holds (32 changed lines in `README.md` against the base, no heading, layer or Lean declaration added or removed, nothing outside the folder); "two milestones" are the two paragraphs of 3.3; the reference paragraph now agrees with the README sentence. No sentence contradicted, no change left unstated.
- Cross-roadmap citations in the change: 0. Overlap facts: no other open pull request changes this roadmap; no dropped or revision-only id.
- Record: 8 layers at the merge base, 8 at the head; none removed, retitled or added.
- Automatic checks: all pass on this head. Elaboration of `Suggested.lean`: 26 `sorry` warnings and nothing else; the file is unchanged since the previous review, so no signature was rechecked and no padding probe applies.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Headlines: the changed text states no headline and adds nothing to `Suggested.lean`.

Overlap check: read QuiverRepresentations (main), NoncommutativeFlatness (main), StablePeriodicCurved (main); nothing shared.

Source independence: 2 passages compared with 2 sources (changed passages only: INP lines 925–931, Stacks06XU lines 4425–4428), none shared; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap states Auslander-Reiten theory of Artin algebras and of exact categories (Auslander-Reiten-Smalø 1995; Iyama-Nakaoka-Palu; Enomoto; Lenzing-Zuazua) and the Auslander correspondence; the changed statement is the simple-socle property of `Ext¹(M, τM)` behind Auslander-Reiten duality. Rests on the README's summary and source list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
