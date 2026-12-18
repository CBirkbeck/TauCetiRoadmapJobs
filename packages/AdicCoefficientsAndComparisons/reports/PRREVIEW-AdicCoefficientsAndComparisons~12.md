# Review of AdicCoefficientsAndComparisons (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `d6ad8f0`, and this round reads the pull request's title and description, which changed since, against this head. Accepted: no finding and no small correction. The description's opening paragraphs, including the new sentence on one new UNRESOLVED line, and its entry for this roadmap agree with the head; the section-checker counts were recomputed. Three format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line (line 1161) still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it, so the name points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's *Needs:* lines and one sentence of L2.11 keep the older citation forms

Layer L6 keeps slug and slash-list citations (`DiamondsAndVStacks:D6/etale-site-comparison`, `§§F.0.1/0.8/F.2.1/F.3`), and line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers use would be easier to search.

## Previous findings

The previous review (of `d6ad8f0`) had no finding and no small correction. Its remarks, at this head:

- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired: line 1161 still lists `cartierBoundary_strictRefinement`. Written again as N02.
- N03 — not repaired (untouched text). Written again as N03.

## Verified sound

**Adversarial table.** The folder's diff changes no statement; the rows are for the statements the description's sentences on this roadmap cite.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.11 `SchemeSupport.restrictUnbounded`, as the description words it ("finitely presented or not") | `f : Spec(A/J) → Spec A`, `A = 𝔽_p[x₁,x₂,…]`, `J = (xᵢ)`, `Λ = 𝔽_ℓ`; identity map; empty source | closed immersion: separated, finite type, not finitely presented; `Rf_! = f_*` on both sides. Identity: both the identity. Empty: both 0 | True; agrees with the README's L2.11 |
| L2.7 strict Cartier refinement, absent from `Suggested.lean` as proved by `TauCeti.Compactification.exists_strict_cartierBoundary` | `S = Spec k`, `Y = 𝔸¹ ⊂ ℙ¹`; `Y` proper | `ℙ¹`: boundary `{∞}` already Cartier, blow-up an isomorphism. `Y` proper: boundary ideal the unit ideal, empty divisor, refinement the identity | The description's sentence is true |

The rows for the statements of the folder stand as in the previous review, of `d6ad8f0`.

- The folder since `d6ad8f0`: 0 lines changed; `README.md` and `Suggested.lean` identical. No layer added, removed or reordered; no changed section, so no table of supplier citations is due. The three files changed outside the folder since then lie in DiamondsAndVStacksPartII and EllipticCurveModularity, folders the pull request owns; this roadmap cites neither.
- The description's opening paragraphs, recomputed: `check_sections.py --all` at this head gives 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG, as stated; `--base 05dde72` gives, in 91 changed READMEs, one CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one UNRESOLVED (DiamondsAndVStacksPartII line 776, AdicSpacesPartIV §R4.10) and one NO-NEEDS (IntegralLattices 7A), as stated. AdicSpacesPartIV has §R4.10 on main and not in this branch's tree nor at the merge base, as the description says. The ten unsectioned layers are the ten it names; the last merge of main is dated 2026-12-16. The merge-base counts (9, 702, 70, 1423, 49, 1800) were computed in the previous review and that tree is fixed.
- The description's entry for this roadmap, sentence by sentence: section counts L0–L5 = 6, 5, 11, 5, 2, 3 (counted from the headings); `SchemeSupport.adic` stands in L2.11 (line 1319); the *Needs:* lines of L3.5 and L4.2 list §L2.11 (lines 1523, 1631); §3 names Mathlib `9a422c5` and Tau Ceti `f98bd9c`, the revisions of `lake-manifest.json`; L2.10 cites EtaleCohomologyFoundations §§0.8, F.2.1, F.2.4, F.2.7, each a heading of that README at this head; seven *In Tau Ceti:* lines, on L2.1–L2.7; `cartierBoundary_strictRefinement` is the one Lean declaration removed against the merge base. The entries of ClassicalAdicEtaleCohomologyPartII (§§L2.4, L2.5; no `fpCompactificationLimit`) and IgusaVarietiesAndTorsionConcentration (§L5.3) agree with those READMEs. No sentence contradicted; no change to this folder left unstated. The title describes the division into sections.
- Source locators: none in changed passages (there are none); the seeded sample (§§2.1–2.9) lies in untouched text that the earlier reviews read.
- Changes outside the folder: every changed path under `TauCetiRoadmap/` lies in a folder the pull request owns; none outside `TauCetiRoadmap/` against the merge base.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else.
- Automatic checks: the worker's run at this head passed every check (one note on the bare `import Mathlib`, not a remark). Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Downstream use: not run (incremental re-review; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (as in the previous reviews; nothing in the folder changed). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 cites; L2.11 owns the left-completed and regular-adic extensions. The open pull request #5417 also changes this folder and merges cleanly with this head. The ids two open pull requests add to IgusaVarietiesAndTorsionConcentrationPartII (§§9.7, 11.10, 11.11) and ReductiveGroups (§3A.8) are not cited by this roadmap.

Source independence: changed passages only; the folder has none, so 0 passages compared with 0 sources. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

Scope: mainstream mathematics — arithmetic geometry. Headlines: Scholze, Étale cohomology of diamonds (arXiv:1709.07343v4, whose arXiv page says "to appear in Astérisque", read this round), with Bhatt–Scholze, Astérisque 369 (2015), Scholze–Weinstein, Annals of Mathematics Studies (2020) and de Jong, Publ. Math. IHÉS 83 (1996), venues as the README gives them. No source is the pull request author's.

## Not verifiable

- Page numbers of [ECD]: the README cites arXiv v4; the text read in the earlier rounds is v3. Not checked again; nothing changed.
- The end of the description, cut in the copy read (inside the entry for KloostermanMomentsAndPotentialAutomorphy), was not read; the entry for this roadmap and the two entries that cite it lie before the cut.
- The venues of [BS], [SW] and [dJ] were not opened at their publishers this round; the scope line gives them as the README does.

## Source issues

- none

## For the human reviewers

- none
