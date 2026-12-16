# Review of VectorBundlesAndIsocrystals (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 45 changed lines since `279a23c`. The README changes in two lines, both repairs of the previous review's small corrections: the *Needs:* line of *VS Hom vanishing from torsion period modules* now cites *Bounded period targets of BC maps*, and Layer 5's Dependencies open "Layers 0–4"; the other 43 lines are the generated status and progress files, as they are on `main`. Both repairs are correct and introduce no cycle, and the description now accounts for the group at the end of Layer 5. No finding; two format notes carried over, neither blocking; nothing is left for a human beyond the final approval.

## N01 — In *Bounded period targets of BC maps* (line 1648), "the content is that one N serves every `Λ`" undersells the statement

Carried from the previous review, text unchanged. Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`, where the unit's third Check (a source that is not BC) fails. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — The third bullet of *Countable inverse systems of BC objects* (line 1632) says "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Carried from the previous review, text unchanged. §0.0 builds a nonseparated and a Hausdorff left heart. All terms here are Fréchet and `ker δ_Λ` is closed, so the statement holds in both; "in either left heart" would remove the choice.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the description's entry now ends "The group *Countable limits and bounded period targets* at the end of Layer 5 also belongs to its unnumbered block … the group stays unnumbered, and other roadmaps cite its units by their titles."
- C02 — repaired: line 1666 opens "*Needs:* Layers 0–4; the family HN and local-system targets of §6.1 for general two-term geometry".
- C03 — repaired: line 1558 reads "[Banach–Colmez morphism calculus](#banachcolmez-morphism-calculus); [Bounded period targets of BC maps](#bounded-period-targets-of-bc-maps); PadicHodgeTheory §§0.2–0.5 and 2.2".
- N01 — not repaired: line 1648 still reads "the content is that one N serves every `Λ`". Written again as N01.
- N02 — not repaired: line 1632 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| *VS Hom vanishing from torsion period modules*, *Needs:* line (1558), new edge to *Bounded period targets of BC maps* | transitive closure of the in-page *Needs:* links from both units | bounded unit reaches 2 units (*Sympathetic Vector Spaces*, *Finite-Dimensional Banach–Colmez presentations*); vanishing unit reaches 66, not itself; 0 units on a cycle in the whole README | edge is acyclic; anchor resolves to the heading at line 1646 | none |
| same, the step the edge supplies | `W=ℚ_p`, `b=t^{−3}`; torsion `W`; constant VS `ℚ_p^{(ℕ)}`, `e_k↦t^{−k}` | N=3 holds, N=2 fails; `f=t^{−N}g` with `g:W→B_dR⁺` zero by the `B_dR⁺` case, so `f=0`; no N for the non-BC source | the cited unit states the bounded-image lemma the prose asks for | N01 |
| Layer 5 Dependencies (1666), "Layers 0–4" | the layer's *Needs:* lines that cite Layers 0 and 4 | §5.1 cites §0.5 (line 1114); *Curvature* cites §0.6 (1395); the vanishing unit's closure contains §§0.5–0.8, the geometric classification, Hom/Ext calculus and HN base change of Layer 4 | true; Layers 2 and 6 already name Layer 5 units "in the construction order" of the build guide, so the interleaving is the documented one | none |
| *Countable inverse systems of BC objects*, third bullet (1632) | the two left hearts of LocallyAnalyticDistributions §0.0 | kernel closed, `coim δ→∏` an isomorphism in both | holds in both hearts | N02 |

The rows for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 5, *VS Hom vanishing from torsion period modules* | PadicHodgeTheory §§0.2–0.5 and 2.2 | yes, on main and at this head | yes, unchanged on the edited line | the edit adds an in-page link only |
| Layer 5 Dependencies | LocallyAnalyticDistributions §§0.0 and 0.2 | yes, on main | yes, as in the previous review | sentence unchanged |

- Source locators checked against the text: 0 new; the two edited lines change no locator. None of the fifteen sampled sections lies in a changed passage; their text is unchanged since the head at which they were checked.
- Library declarations opened at the pin: none new; no changed line names one.
- Cross-roadmap citations resolved: every in-page anchor of the README's *Needs:* lines resolves to a heading (0 missing), the new one included; the tool's list of cross-roadmap citations found nowhere is empty.
- Record: 7 layers at the merge base and at the head, none removed or retitled; against `main` the folder differs in `README.md` only (138 insertions, 108 deletions), so the status and progress files are those of `main`.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged since the merge base, so the one-tactic probe was not rerun; the elaborated signatures of its 4 declarations show no lost binder.
- Changes outside the folder: 104 files, all `README.md` or `Suggested.lean` of the roadmap folders the pull request lists as its own.
- Description: the entry for this roadmap agrees with the head, the repaired *Needs:* line included. Another open pull request changes this roadmap and merges cleanly with this head.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change adds no object, and the units of the group at the end of Layer 5 stay owned here and cited by title.

Source independence: changed passages only. 2 passages compared with 1 source (the two edited *Needs:* lines against Colmez–Nizioł Corollary 3.18); none shared: they hold links and section numbers only. Largest share FS, 43 of 156 linked locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

## Not verifiable

- Colmez's Lemme 7.10 (reference [10] of Colmez–Nizioł), which the proof of Corollary 3.18 uses for the presentation of a BC of dimension 1 by Graphs of additive elements: not opened; the README cites Colmez–Nizioł's proof for it and says the description comes with the source.
- FS, CS and Ked printed pages in untouched text: as in the previous review.

## Source issues

- none

## For the human reviewers

- none
