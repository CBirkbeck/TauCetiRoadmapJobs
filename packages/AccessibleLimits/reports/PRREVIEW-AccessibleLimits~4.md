# Review of AccessibleLimits (pull request #7683 at 39f634f)
Folder: `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `784cd2c`. Accepted: the change is one sentence added to "Downstream consumers", naming AlgebraicWeakFactorizationSystems and the sections it uses, and that list was compared item by item with the citations in that roadmap's README at this head and agrees exactly; the neighbouring sentence on Part WeakFactorizationSystems, which the pull request's removal of that Part's Layer 5 could have made stale, is still exact. No finding, no small correction and no format note; nothing new is left for a human to decide.

## Previous findings

The earlier AI review of this folder read it on the pull request that added the roadmap and accepted it with no finding open, so there is nothing to repair here.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumers sentence: AlgebraicWeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.2–§7.1.4 | every `AccessibleLimits §…` citation in that README at this head (17 lines) and its supplier-contract list | cited set = {3.2.2, 5.1.2, 5.1.3, 6.1.1, 7.1.2, 7.1.3, 7.1.4}; sentence set = the same seven; contract list = the same seven | true, complete | none |
| Consumers sentence: Part WeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1, §7.1.2, §7.1.3 (untouched, affected by the Layer 5 removal) | citation counts at merge base and at head | base: 3.2.2×3, 5.1.2×2, 5.1.3×2, 6.1.1×5, 7.1.1×2, 7.1.2×6, 7.1.3×4; head: ×3, ×2, ×1, ×5, ×2, ×5, ×4; no section drops to 0 | still exact | none |
| §7.1.4 as the consumer uses it (functor categories into a locally presentable category) | `S` discrete small, `S` empty, `S` a point | small `S`, `K` locally presentable: `S ⥤ K` a small product of copies of `K`; empty: terminal category, locally presentable; point: `K` | covers the use in the consumer's §7.2.3 | none |
| §7.1.2, §7.1.3 as the consumer uses them | algebra category with limits created over `Arrow C` | accessible (§6.1.1) and complete, so cocomplete, so locally presentable (§7.1.3); accessible limit-preserving functor between locally presentable categories is a right adjoint (§7.1.2) | hypotheses cover the use | none |
| §3.2.2 as the consumer uses it | `P = 𝟭` (an isofibration) | strict pullback of `F` along `𝟭` is `A`; pseudopullback is equivalent to `A`; comparison an equivalence | covers the use in the consumer's §7.2.2 | none |

- Filed text: none found.
- Source locators: none added or changed by the diff; the seeded sample (§§1.1, 1.2, 2.1, 3.1, 3.2, 4.1, 5.1, 5.2, 6.1, 6.2, 7.1) falls in no changed or affected passage, so no source was reopened.
- Library declarations opened at the pin: none; the diff changes no statement and no Lean declaration (0 removed, 0 added, 0 restated).
- Cross-roadmap citations resolved: 7 section ids of this roadmap cited by AlgebraicWeakFactorizationSystems and 7 cited by Part WeakFactorizationSystems, each a bold-labelled unit of this README at this head (§3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1–§7.1.4). The changed text holds no `*Needs:*` line and no supplier citation, so the supplier-citation table has no row.
- Record against the merge base: 7 layers at the base, 7 at the head, no heading removed, retitled or added; no item removed.
- Dependency check: `depcheck: 77 roadmaps, 269 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: 19 `declaration uses sorry` warnings, nothing else. Changes outside the folder: none beyond the two other roadmap folders, the family index and the fingerprint record, which are the pull request's own. The family's `metadata.toml` has `core = true`.
- The pull request's text against this head: "the consumer list of AccessibleLimits follow[s]" is what the diff does; nothing in the title or description is contradicted for this folder, and the folder loses no section, headline or declaration.
- Downstream use: not repeated (a review of a change that alters no statement); the consumer's seven uses are the rows above.

Overlap check: read AlgebraicWeakFactorizationSystems, WeakFactorizationSystems and the ModelCategoryTheory family index (all at this head), and ModelCategories on main; nothing shared: the change adds no object, and AlgebraicWeakFactorizationSystems cites this roadmap's sections without restating them.

Source independence: changed passages only: 1 passage (the added consumers sentence) compared with 0 sources, since it is bookkeeping with no source counterpart; none shared; largest share Pos, 20 of 31 locators, as the earlier review counted; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The ranked limit theorems are Positselski (2023), refining the Makkai–Paré limit theorem (1989); §3.2, Layer 5 and §7.1 feed Garner–Kędziorek–Riehl (2020) on accessible model structures and, through the consumer this change records, Bourke–Garner's algebraic weak factorisation systems (2016). Rests on the README's references and the consumer's README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README gives them: Adámek–Rosický (Cambridge University Press, 1994), Makkai–Paré (American Mathematical Society, 1989), Positselski (arXiv 2310.16773); venues not reopened this round.

## Not verifiable

- Adámek–Rosický and Makkai–Paré: no legal copy was read, as in the earlier review; the change cites neither.
- Ownership against the board's packages was not checked beyond the open pull requests listed for this review.

## Source issues

- none

## For the human reviewers

- none
