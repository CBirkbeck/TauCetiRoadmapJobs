# Review of ArtinAlgebras (pull request #3312 at e9a1b28)
Folder: `TauCetiRoadmap/RepresentationTheory/ArtinAlgebras/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `5131b48`. The one added paragraph of §3.3 (the classes of `Ext¹(M, L)` killed by the radical of `End(L)`, or of `End(M)`, are the multiples of the almost-split class) was proved by hand and computed on five instances, and it is true as written. One finding (P2): it is stated only for abelian categories with enough projectives, a hypothesis that serves one proof route, while the same argument proves it for every conflation of an exact category, the generality of the layer and of the criterion directly above it. Two small corrections and no format note; nothing is left for a human to decide.

## R01 (P2) — The endpoint-radical statement is restricted to abelian categories with enough projectives, which only one proof route needs; it holds for every almost-split conflation of an exact category

Layer 3 is the theory "in exact categories", and the criterion directly above the new paragraph (README.md:628–636) is stated for conflations, with the abelian case derived. The new paragraph (README.md:640–646) narrows to "an abelian category with enough projectives". An implementer who follows it proves a statement that does not apply to the roadmap's own examples without projectives: the finite abelian groups of the Check of 3.2 (README.md:603–604), or the exact categories "without enough projectives or injectives" that 3.5 covers (README.md:700).

The hypothesis is not used by the mathematics. Let `ξ ≠ 0` in `Ext¹(M, L)` be killed by `rad End(L)`, with deflation `p' : E' ↠ M`. Since `p'` is not a split epimorphism it factors through the right almost-split deflation `E ↠ M`; the induced map `h : L → L` on kernels gives `h_* ξ = δ ≠ 0`, so `h ∉ rad End(L)`, so `h` is invertible (`End(L)` is local, `TauCeti.IsLeftAlmostSplit.isLocalRing_end`) and `ξ = (h⁻¹)_* δ`. Conversely a non-invertible `f ∈ End(L)` is not a split monomorphism, so it factors through the left almost-split inflation and `f_* δ = 0`. This uses only that classes are conflations (the definition in 3.1) and that a map of conflations fixing one end is a pushout or pullback; the dual is the same. In finite abelian groups, with `0 → ℤ/p → ℤ/p² → ℤ/p → 0`: `Ext¹(ℤ/p, ℤ/p)` has `p` elements, `rad End(ℤ/p) = 0` kills all `p`, and `End(ℤ/p)·δ = 𝔽_p·δ` has `p` elements, so the statement holds in a category with no nonzero projectives. "Enough projectives" enters only because the pinned realization `CategoryTheory.ShortComplex.ShortExact.exists_extClass_eq` (Tau Ceti, `Algebra/Homology/Ext/Realization.lean:41`) asks for a projective presentation of `M`.

Smallest change: state the paragraph for an almost-split conflation `L ↪ E ↠ M` of an exact category with 3.1's `Ext¹`, and add one sentence that for the abelian structure it is the statement about Mathlib's derived `Ext¹` through the comparison of 3.1, which with enough projectives is available from the pinned realization. The route sentence then reads "use the factorization properties of the two almost-split maps and the functoriality of `Ext¹` in each variable".

## C01 — The route's two library inputs are named only in words and are missing from the `*Needs:*` line of 3.3

"Use the realization of derived `Ext¹` classes by short exact sequences and the naturality of their extension classes" (README.md:645–646) does not let a reader find the declarations, and the `*Needs:*` line (README.md:654–660) was not extended. At the pins they are Tau Ceti `CategoryTheory.ShortComplex.ShortExact.exists_extClass_eq` (`Algebra/Homology/Ext/Realization.lean:41`, which needs `[Projective S.X₂]` for a short exact sequence ending at `M`) and Mathlib `CategoryTheory.ShortComplex.ShortExact.extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`). The route also uses both factorization properties (`TauCeti.IsLeftAlmostSplit`, `TauCeti.IsRightAlmostSplit`) and the two `isLocalRing_end` theorems, which the line already lists for the uniqueness. Name the two declarations in the paragraph or in the `*Needs:*` line, to the extent they survive the repair of R01.

## C02 — The new statement carries no locator and does not say that it is derived here

Every other statement of 3.3 gives a source at the claim; this one gives none, so a reader cannot tell whether it is taken from the literature or proved in the roadmap. Either add a locator you have read at the stated generality, or say in one clause that it follows from the two factorization properties and the local endomorphism rings of the end terms (the argument in R01 is complete).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.3 endpoint radicals, `End(L)` side (added) | `ℤ/4ℤ`, `L = M = ℤ/2ℤ` | `Ext¹ = ℤ/2ℤ`, `rad End(L) = 0`; killed classes: 2; `End(L)·δ`: 2 | true | none |
| same | `k[ε]/(ε²)`, `L = M = k` | `Ext¹ = k`, `rad = 0`; both sides all of `k` | true | none |
| same, radical nonzero | `A = k[x]/(x⁴)`, `L = M = A/(x²)` (`τM ≅ M`) | `Ext¹(M, M) ≅ D(k[x]/(x²))`, dim 2; `rad = (x)`; killed subspace dim 1; `End·δ` dim 1 | true; proper subset of `Ext¹` | none |
| same, zero class and non-units | `ξ = 0`; `g ∈ rad End(L)` | `0 = 0_* δ`; `g_* δ = 0`; so `End(L)·δ = {0} ∪ {u_* δ : u unit}` on both sides | true, both inclusions | none |
| same, without projectives | finite abelian groups, `0 → ℤ/p → ℤ/p² → ℤ/p → 0` | killed classes: `p`; `𝔽_p·δ`: `p`; nonzero projectives in the category: 0 | true outside the stated hypothesis | R01 |
| 3.3 endpoint radicals, `End(M)` side (added) | same four module instances; dual argument through the left almost-split inflation, `h^* ξ = δ` | same counts (2, `k`, dim 1 of 2, `{0} ∪` units) | true | none |
| "No algebraic closure assumption is needed" | `ℤ/4ℤ` (no field); `k` arbitrary | argument uses only locality of `End`; socle is `End(L)/rad` over any base | true | none |
| 3.3 extension-class criterion (cited by the added text) | `isLeftAlmostSplit_f_iff_extClass` at the pin | hypotheses `[Abelian C] [HasExt C]` only; no projectives, no linearity | agrees with README | none |

- Source locators checked against the text: 0. The added paragraph has none (C02); no target of the seeded sample falls in the changed or affected text (3.2 and 3.4 are untouched and unaffected).
- Library declarations opened at the pins: 5. Tau Ceti `exists_extClass_eq` (`Algebra/Homology/Ext/Realization.lean:41`), `isLeftAlmostSplit_f_iff_extClass` (`CategoryTheory/AlmostSplit/Ext.lean:41`), `IsLeftAlmostSplit.isLocalRing_end` (`CategoryTheory/AlmostSplit/Basic.lean:593`), `ShortComplex.IsAlmostSplit` (`CategoryTheory/AlmostSplit/Sequence.lean:129`); Mathlib `extClass_naturality` (`Algebra/Homology/DerivedCategory/Ext/ExtClass.lean:121`). No pinned declaration states the added result (search for radical or annihilator statements under `CategoryTheory/AlmostSplit` and `ModuleCat/AuslanderReiten`: none).
- Cross-roadmap citations in the change: 0. Search of main and the open heads for the same statement: only this pull request.
- Record: 8 layers at the merge base, 8 at the head; 0 removed, retitled or added; 0 Lean declarations changed; no file changes outside the folder.
- Automatic checks: all pass on this head. Elaboration of `Suggested.lean`: 26 `sorry` warnings and nothing else; the file is unchanged, so no signature was rechecked.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Previous review (of another pull request, accepted): no finding to repair. Pull request text against the head: "Adds one paragraph", "No Lean declaration, roadmap dependency, or other file changes" both hold.
- Headlines: the added statement is not a headline and adds nothing to `Suggested.lean`; no padding probe applies to an unchanged file.

Overlap check: read QuiverRepresentations (main), NoncommutativeFlatness (main), StablePeriodicCurved (main); nothing shared (the socle of NoncommutativeFlatness is the module socle `TauCeti.socle`, not this `Ext¹` statement).

Source independence: 1 passage compared with 0 sources (changed passages only; the added paragraph cites no source and the package records no source text); also compared with the docstrings of the two pinned Tau Ceti files it relies on, none shared; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap states Auslander-Reiten theory of Artin algebras and of exact categories (Auslander-Reiten-Smalø 1995; Iyama-Nakaoka-Palu; Enomoto; Lenzing-Zuazua) and the Auslander correspondence; the added statement is the simple-socle property of `Ext¹(M, τM)` behind Auslander-Reiten duality. Rests on the README's summary and source list.

## Not verifiable

- none in the changed text (it cites no source).

## Source issues

- none

## For the human reviewers

- none
