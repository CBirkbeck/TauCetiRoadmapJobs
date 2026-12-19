# Review of RealizationAndSimpleMindedCollections (pull request #3787 at f021d16)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the *Needs:* lines of §5.4 and §5.5 still name each other, so the two sections cannot be scheduled in either order; the parentheses added to them do not break the cycle. The local theorem now stated in `Suggested.lean` is correct, elaborates, and agrees with Schnürer's Theorem 4.4, which could be read this round. There are no small corrections and two format notes carried over, none blocking. Left for the human reviewers: the status of two unpublished notes, and Layer 4's two unread classical sources.

## R01 (P2) — §5.4 and §5.5 still list each other as needs, so neither section can be built first

The project schedules work section by section from the *Needs:* lines, and every entry of such a line is read as a need, whatever a parenthesis after it says. At this head §5.4 lists "§5.5 (for the second item only)" (line 897) and §5.5 lists "§5.4 (the definition of `real_C`)" (line 920): the cycle 5.4 → 5.5 → 5.4 is still there, and the qualifications, which the previous review itself proposed, turn out not to remove it.

The mathematics has no cycle, so one of the two edges can go. Either of these would do it:

- Drop §5.5 from the needs of §5.4. The only use is the `Ext` comparison of the second item, and that holds for every t-exact triangulated `F : Dᵇ(A) → D` restricting to the inclusion of the heart, with no enhancement: in degree 1 a class is zero iff its triangle splits iff the sequence splits in `A`, and every `X → Y[1]` in `D` is the third map of a triangle with vertices in the heart, unique by §0.6 (Dyer, Lemma 1.4(f)); injectivity in degree 2 follows because `Ext²_A` is effaceable. §4.5 already treats such an `F`; the second item would cite this route, and §0.6 would be added to the line.
- Or move what stands on the later section into a new §5.6 at the end of the layer: the clause of §5.5 that the realization functor of §4.4 for the enhancement `h(Filᵇ(C))` is isomorphic to `h(real_C)`, together with the `Ext` comparison of §5.4 if it is to be deduced from §4.4 this way. Then §5.6 needs §§4.4, 5.4, 5.5, and neither §5.4 nor §5.5 names the other. The Check of §5.4 that says "as the second item allows" would then point to §5.6.

## N01 — The count of §2.1 still carries no literature locator. Koenig–Yang, Corollary 5.5 (with Proposition 5.4) is the statement for finite collections; the README's statement, which also excludes infinite collections, goes beyond it by §1.4.

## N02 — §4.4 (line 699) still says of triangulatedness without (fcat7) that "no proof of that is known". Remark 3.12(ii) of Psaroudakis–Vitória says only that its authors are aware of no other proof; "the cited authors know of no proof" would match the source.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: `exists_tStructure_on_extensionClosure` is stated in `Suggested.lean` (line 97), named in its docstring under "Stated here", and cited in §1.4 as a declaration of the file.
- C02 — not repaired: "§5.5 (for the second item only)" and "§5.4 (the definition of `real_C`)"; both entries are still read as needs. Raised as R01.
- N01 — not repaired: §2.1 has no locator for the count. Written again as N01.
- N02 — not repaired: "no proof of that is known". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 local theorem, `exists_tStructure_on_extensionClosure`: thick closure | `ι` empty; `S = {k·e₁}` in `Dᵇ(mod k×k)` | closure of `⊥` = zero objects, envelope of `ofObj S` empty, both sides `IsZero X`; `E` = first factor, second-factor objects fail both sides | true; `triangEnvelope` includes retracts (Mathlib `Triangulated/Generators.lean`) | none |
| same: t-structure, aisle, coaisle | `S = {k}` in `Dᵇ(Vect^fd)`; `ι` empty | `k[n]`, `n ≥ 0`, lies in Mathlib's `le 0` (cohomological degree `−n`); zero category: `le 0 = ge 0 = ⊤` | signs agree with the generating case and with Schnürer's `D^{≤0}` (`−d_m ≤ 0`) | none |
| same: simple objects | `S i ≅ S j`, `i ≠ j`; some `S i = 0` | iso is zero by `hne`, so `S i = 0`, excluded by `h0`; a zero member would lie in the heart and not be simple | `h0` needed; indexing injective on classes | none |
| same: closure in `E` against closure in `C` | `extensionClosure (shifts S (Set.Ici 0))` taken in `C` | contained in `E`, which is extension-closed, so `X.obj` reading is the closure inside `E` | consistent | none |
| same, against the source | SchSM lines 200–205, 346–352, 366 | (S1)–(S3), no generation; `tria = thick`, bounded t-structure `(susp, susp⁻)`, finite-length heart with simples `S`; thickness by Le–Chen | Theorem 4.4(a)–(b) supports the statement | none |
| 1.4 first and last factor maps | SchSM lines 314–340 | Lemma 4.3: both maps nonzero for a decreasing filtration | locator correct | none |
| 5.4 second item without §5.5 | t-exact `F` extending the heart inclusion, `i = 1`, `i = 2` | degree 1: zero iff split; surjective by uniqueness of the third map; degree 2 injective by effaceability | holds for every such `F` | R01, first option |
| 5.4/5.5 *Needs:* lines | lines 897, 920 | 5.4 → 5.5 and 5.5 → 5.4 | section-level cycle remains | R01 |

The rows for untouched statements stand as in the previous review, of `6cb2176`.

- Source locators checked against the text this round (6): Schnürer's note, Definition 4.1, Lemma 4.2, Lemma 4.3, Theorem 4.4, Corollary 4.5, Theorem 4.6 (SchSM lines 200–205, 210–211, 314–318, 346–352, 389–391, 395–400). Of the seeded sample, §1.4 falls in the changed passages and was checked; the others are untouched.
- Library declarations opened at the pin: Mathlib `ObjectProperty.triangEnvelope`, `triangEnvelopeIter` (`CategoryTheory/Triangulated/Generators.lean`): closure under shifts, binary products, retracts and extensions.
- Elaboration: `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else. `#check` of the new theorem: all seven section instances and the four hypotheses are explicit binders. One-tactic probe (`rfl | trivial | simp | infer_instance | aesop`) on the new theorem: does not close.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line between roadmaps. No change outside the folder.
- Section check: not available in this checkout; the worker's run at this head reports the cycle of R01, which the two lines confirm when read.
- `metadata.toml`: `core = true` after `topic = "math.CT"`; right for a roadmap in homological algebra and category theory.
- Pull request text: title and description agree with this head (a new roadmap; the local theorem is named among the headline results; `Suggested.lean` states headline theorems of Layers 0–2 and 4).

Overlap check: read DerivedInfinityCategories, PrestableInfinityCategories, StableInfinityCategories (open) and BridgelandStability, StablePeriodicCurved, EnhancedDerivedSheaves (main), as in the previous review; the change adds no object; nothing shared.

Source independence: changed passages only; 3 passages (the docstring of the new theorem, the module docstring's new bullet, the reworded sentence of §1.4) compared with 1 source, Schnürer's note at Theorem 4.4, none shared; largest share Klemenc (arXiv:2010.04957v2), about 27 of 110 locators, arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the Koenig–Yang correspondence (2014) in Schnürer's generality, with Keller–Nicolás (2013) on positive dg algebras; Layer 4 is the realization functor of BBD (1982) and Beilinson (1987) as repaired by Psaroudakis–Vitória (2018); Layers 5–6 are the stable hull of Bunke–Cisinski–Kasprowski–Winges and Klemenc (2022). Rests on the README and on those texts' introductions.

Scope: mainstream mathematics — Koenig–Yang, Doc. Math. 19 (2014); Al-Nofayee, J. Pure Appl. Algebra 213 (2009); Keller–Nicolás, IMRN 2013; BBD, Astérisque 100 (1982) (venues read in Schnürer's bibliography); Dyer's theorem underlies Jørgensen, accepted in Math. Z. (arXiv record 2010.11799); Klemenc and Psaroudakis–Vitória venues from the README only.

## Not verifiable

- BBD, *Faisceaux pervers*, and Beilinson's Appendix (LNM 1289): no legal copy; untouched this round, checked earlier only as quoted in Psaroudakis–Vitória and Schnürer 2011.
- Le–Chen (J. Algebra 310) and Al-Nofayee (JPAA 213): paywalled; their use in §§1.3–1.4 was checked only as Schnürer's note cites them (SchSM lines 18–20, 366).
- The section check could not be run from this checkout.

Automatic checks set aside as false positives: the reports that citations of the Parts of the InfinityCategoryTheory family (StableInfinityCategories, DerivedInfinityCategories, PresentableInfinityCategories, PresheavesAndCompletions) name no roadmap; these Parts exist at the head of an open pull request that adds them, which the check, reading main only, does not see.

## Source issues

- none

## For the human reviewers

- Licence: Schnürer's note on simple-minded subcategories (Theorems 4.4, 4.6; §§1.2, 1.4, 1.5) is unpublished and hosted on a university working-group page; it was read this round from the operator's copy. Its introduction credits Al-Nofayee and Koenig–Yang for the results.
- Licence: Dyer's note (§0.6) is unpublished, on its author's page; the README cites no refereed statement of the theorem, though Jørgensen's Math. Z. paper (arXiv:2010.11799) is built on it.
- Not tested: Beilinson's Appendix (LNM 1289) and BBD (Astérisque 100) had no legal copy; Layer 4's wording was compared with Schnürer 2011 and Psaroudakis–Vitória only.
