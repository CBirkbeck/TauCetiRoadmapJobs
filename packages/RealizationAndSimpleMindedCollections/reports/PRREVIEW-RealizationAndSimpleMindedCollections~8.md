# Review of RealizationAndSimpleMindedCollections (pull request #3787 at 465abc4)

**Verdict:** accepted

**Summary.** Accepted: no finding. The cycle between the *Needs:* lines of §5.4 and §5.5 is broken: §5.4 no longer lists §5.5, and the `Ext` comparison of its second item is now derived for every triangulated functor extending the inclusion of the heart, by an argument that is correct in degrees ≤ 2. The count of §2.1 has its Koenig–Yang locator and the sentence on Remark 3.12(ii) matches the source. There are no small corrections and no format notes. Left for the human reviewers, as before: the status of two unpublished notes, and Layer 4's two unread classical sources.

## Previous findings

- R01 — repaired: §5.4 now needs "§§0.6, 4.5, 5.1, 5.3" and Part StableInfinityCategories §§1.7, 2.3, …; §5.5 still needs §5.4; no path leads from §5.4 back to §5.5.
- N01 — repaired: "Koenig–Yang, Corollary 5.5 with Proposition 5.4, there for finite collections; the route below also rules out infinite ones", in §2.1 and in the docstring of `card_eq_of_isSimpleMinded`.
- N02 — repaired: "Psaroudakis–Vitória (Remark 3.12(ii)) take triangulatedness to be implicit in Beilinson's Appendix … and know of no proof of it that does without (fcat7)."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.4 second item, degree ≤ 0 | `F` triangulated, `F ∘ singleFunctor A 0 ≅` heart inclusion; `n < 0`, `n = 0` | both sides 0 for `n < 0`; `n = 0`: both composites fully faithful, so bijective | true | none |
| 5.4 second item, degree 1 | extension `0 → Y → E → X → 0` with class `w` | `F(w)` is a third map of a distinguished triangle on `Y → E → X`; unique, so it is the class of the same extension | identity on Yoneda `Ext¹_A` | none |
| 5.4 second item, degree 2 | `α = δ ∘ γ`, `γ : X → L[1]`, `F(α) = 0` | `F(δ) = ε ∘ F(ρ[1])`; lift `ε'` by surjectivity for `(M, Y)`; `δ = ε' ∘ ρ[1]` by injectivity for `(L, Y)`; `α = ε' ∘ ρ[1] ∘ γ = 0` | injective; agrees with PsaroudakisVitoria lines 771–779 at `n = 2` | none |
| 5.4 second item against its Checks | `C = Dᵇ(A)`; `Perf(k[y])`, `\|y\| = 2` | identity, bijective in all degrees; `Ext²_{Vect}(k, k) = 0 → Hom(k, k[2]) = k`, injective, not surjective | consistent | none |
| 5.4 / 5.5 *Needs:* lines | 5.4 → 0.6, 4.5, 5.1, 5.3; 5.5 → 4.1, 4.4, 5.4 | 4.5 → 4.4 → 4.1–4.3, 0.6; 5.3 → 5.1–5.2; 0.6 → 0.1; none reaches 5.5 | no cycle | none |
| 2.1 count, `card_eq_of_isSimpleMinded` | `Λ = k`; `Λ = k × k`; `Λ = 0`; infinite `ι` | `{k[m]}`: 1 = 1; `{k·e₁, k·e₂[3]}`: 2 = 2; `Dᵇ = 0`, members nonzero, `ι` empty, 0 = 0; `Nat.card` junk 0 excluded by the `Finite ι` conjunct | true; docstring's "in particular it is finite" is the second conjunct | none |
| 2.1 count against the source | KoenigYang lines 609–621 | Proposition 5.4: collection `X₁, …, X_r` gives a bounded t-structure with length heart and these simples; Corollary 5.5: cardinality = rank of `K₀` | locator supports the finite case, as the README says | none |
| 4.4 sentence on Remark 3.12(ii) | PsaroudakisVitoria lines 792–798, 698–704 | claim implicit in Beilinson's Appendix; only proof known to the authors uses axiom (fcat7) | README sentence matches | none |

The rows for untouched statements stand as in the previous review, of `f021d16`.

- Source locators checked against the text this round (4): Koenig–Yang Proposition 5.4 and Corollary 5.5; Psaroudakis–Vitória Remark 3.12(ii) and the injectivity step of the proof of Theorem 3.11(iii). Dyer, Lemma 1.4(f) is the citation §0.6 already makes; the uniqueness it is cited for was checked directly in an earlier round. Of the seeded sample, none of the listed sections other than those containing these passages changed.
- Cross-roadmap citations resolved (2 new): Part StableInfinityCategories §1.7 (the triangulation theorem) and §2.3 (2.3.3: an exact functor induces a triangulated functor on homotopy categories), at the head of the open pull request that adds that Part; §§3.3.1, 3.3.3, 3.5.1, 8.1.1 exist there as before.
- Elaboration: `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else. The diff changes one docstring and no statement; the elaborated type of `card_eq_of_isSimpleMinded` carries every binder explicitly and concludes `Nat.card ι = n ∧ Finite ι`.
- Automatic checks: all text scanners pass (one note on `import Mathlib`, about form). Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Section check: not available in this checkout; the worker's run at this head reports no cycle, only citations of the open InfinityCategoryTheory Parts (below), and the *Needs:* lines were read as in the table.
- `metadata.toml`: `core = true` after `topic = "math.CT"`, unchanged.
- Pull request text: title and description agree with this head; the change since the previous review adds no supplier, section or declaration that they would have to state.

Overlap check: read DerivedInfinityCategories, PrestableInfinityCategories, StableInfinityCategories (open) and BridgelandStability, StablePeriodicCurved, EnhancedDerivedSheaves (main), as in the previous review; the change adds no object; nothing shared.

Source independence: changed passages only; 4 passages (the new paragraph of §5.4, the reworded sentence of §4.4, the count bullet of §2.1, the docstring of `card_eq_of_isSimpleMinded`) compared with 2 sources, Psaroudakis–Vitória and Koenig–Yang, none shared; largest share Klemenc (arXiv:2010.04957v2), about 27 of 110 locators, arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the Koenig–Yang correspondence (2014) in Schnürer's generality, with Keller–Nicolás (2013) on positive dg algebras; Layer 4 is the realization functor of BBD (1982) and Beilinson (1987) as repaired by Psaroudakis–Vitória (2018); Layers 5–6 are the stable hull of Bunke–Cisinski–Kasprowski–Winges and Klemenc (2022). Rests on the README and on those texts' introductions.

Scope: mainstream mathematics — Koenig–Yang, Doc. Math. 19 (2014); Al-Nofayee, J. Pure Appl. Algebra 213 (2009); Keller–Nicolás, IMRN 2013; BBD, Astérisque 100 (1982) (venues read in Schnürer's bibliography); Dyer's theorem underlies Jørgensen, accepted in Math. Z. (arXiv record 2010.11799); Klemenc and Psaroudakis–Vitória venues from the README only.

## Not verifiable

- BBD, *Faisceaux pervers*, and Beilinson's Appendix (LNM 1289): no legal copy; what Remark 3.12(ii) says of the Appendix was read in Psaroudakis–Vitória only.
- The section check could not be run from this checkout.

Automatic checks set aside as false positives: the reports that citations of the Parts of the InfinityCategoryTheory family (StableInfinityCategories, DerivedInfinityCategories, PresentableInfinityCategories, PresheavesAndCompletions, PrestableInfinityCategories) name no roadmap; these Parts exist at the head of an open pull request that adds them, which the check, reading main only, does not see.

## Source issues

- none

## For the human reviewers

- Licence: Schnürer's note on simple-minded subcategories (Theorems 4.4, 4.6; §§1.2, 1.4, 1.5) is unpublished and hosted on a university working-group page; it was read from the operator's copy. Its introduction credits Al-Nofayee and Koenig–Yang for the results.
- Licence: Dyer's note (§0.6, and now the degree-1 step of §5.4) is unpublished, on its author's page; the README cites no refereed statement of the theorem, though Jørgensen's Math. Z. paper (arXiv:2010.11799) is built on it.
- Not tested: Beilinson's Appendix (LNM 1289) and BBD (Astérisque 100) had no legal copy; Layer 4's wording was compared with Schnürer 2011 and Psaroudakis–Vitória only.
