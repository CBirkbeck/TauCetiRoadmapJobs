# Review of MetricUltraproductsOfNormedRings (pull request #7675 at 7fcc237)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published coverage of the general filter-level headline is unestablished. README §5.5(a) requires centre-nested completeness for reduced products of arbitrary seminormed groups along every countably incomplete filter, including the cofinite filter. Its source paragraph acknowledges that the printed references do not state this. Decision 1, “Roadmaps whose headline targets and central notions are carried”, covers OpenAI's formal development; the cited theorem there instead quantifies over ultrafilters and seminormed commutative rings. I cannot establish that the decision covers this extension.

The field is functional analysis and logic. Verified venues: HEI80, Heinrich, *J. reine angew. Math.* 313 (1980), from its scan; [DAW07, Daws, *Glasgow Math. J.* 50 (2008)](https://doi.org/10.1017/S0017089508004400); [GLG22, García-Lirola–Grelier, *JMAA* 526 (2023)](https://doi.org/10.1016/j.jmaa.2023.127253); [FHS10, Farah–Hart–Sherman, *Israel J. Math.* 201 (2014)](https://doi.org/10.1007/s11856-014-1046-7); [BBHU08, Ben Yaacov–Berenstein–Henson–Usvyatsov, Cambridge (2008)](https://doi.org/10.1017/CBO9780511735219.011). Publisher records verify the latter four. MIH26 (Mihara) and HL22 (Hils–Ludwig) were available as preprints; HL22's claimed 2026 journal publication could not be verified. OAI26lib is OpenAI's unrefereed `openai/math` repository. None of these named authors or owners matches CBirkbeck/Birkbeck.

GLG22 Fact 2.1(b), p. 3, gives ordinary completeness along ultrafilters; FHS10 Proposition 4.11, p. 12, gives ultraproduct saturation. OAI26lib `Analysis/Nonarchimedean/Ultraproduct/Completeness.lean`, `sphericallyComplete_of_tendsto` (lines 76–84, 126–129), also assumes an ultrafilter. No checked source supplies §5.5(a)'s filter-level statement. Decision 1 covers the formal source's results, but coverage of this generalization remains doubtful.

Importance and library fit are supported: HEI80 connects ultraproducts to Banach-space local theory; FHS10 to operator-algebra model theory. The lowest rung directly uses pinned Mathlib `lp` and Tau Ceti `lp.isClosed_setOf_tendsto_norm`.

## For the human reviewers

- Does this roadmap belong in scope with §5.5(a)'s general filter-level headline, beyond the ultrafilter statements verified in the literature and OpenAI development covered by Decision 1?
