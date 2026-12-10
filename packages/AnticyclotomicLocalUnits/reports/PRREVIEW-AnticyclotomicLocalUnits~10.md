# Review of AnticyclotomicLocalUnits (pull request #4811 at 34f1e05)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `953bb29`, and this round read the pull request's title and description, in full, against it. Every sentence that bears on this roadmap agrees with the head: §5.4 takes the supersingular mass and the criteria for `j = 0, 1728` from ModularCurvesPartII §12.1, AbelianVarietiesOverFiniteFields §4.6 is the one supplier added, and every cited roadmap is on `main`. Accepted, with one small correction (the description does not name the conflict of this README with a third open pull request) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that this README also conflicts with the open pull request #5059

A reader who merges the two cannot tell from the description that they meet in this roadmap. The description's paragraph on conflicts gives the rule “whichever merges second is rebased on the other” for “broad open pull requests” and then names #4396, #4628, #4629, #1411, #3027 and #4856 roadmap by roadmap; it names neither AnticyclotomicLocalUnits nor #5059. At its head, #5059 rewrites the Layer 5 Dependencies sentence of this README (it replaces `gap:integral-congruence-comparison` and `gap:mixed-level-disk-comparison` there by GrossZagierAndArithmeticHeights §3.7 and ModularCurvesPartII §5.22), the same sentence in which this pull request replaces `EllipticCurves Layer 3 (gap:supersingular-trace-classes)`; it also changes the ModularCurves bullet of Scope and ownership, directly above the EllipticCurves bullet changed here.

A sentence such as this would do: “In AnticyclotomicLocalUnits the change conflicts with #5059 in the Layer 5 Dependencies paragraph, where each replaces different gap tokens; whichever merges second keeps both sets of replacements.”

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and the contract (line 1174) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” item, so nothing is broken; its present numbers (§1.3, §§2.1–2.3) in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Locators of the form “BKO21 line 339” (58 lines of the README carry one, for example §4.1, line 536, and §5.4, line 675) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice, and the `line N` parts could go in a separate pull request.

## N03 — Seven supplier contracts that `main` already had remain declared as gaps

`gap:compact-coefficient-duality`, `gap:general-unit-norm-control`, `gap:quadratic-coefficient-coordinates`, `gap:integral-congruence-comparison`, `gap:mixed-level-disk-comparison`, `gap:formal-point-completion-realization` and `gap:good-model-hecke-comparison` are inherited, not introduced here. Each is closed the same way as the two this pull request closes: state it in the supplier as a new section at the end of its layer and cite it, or state it in this roadmap if it is special to it.

## Previous findings

- The previous review, of `953bb29`, had no finding and no small correction. Its two format notes stand as N01 and N02; the text they concern is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: “AnticyclotomicLocalUnits §5.4 takes them from there” (mass identity, exceptional-j criteria, ModularCurvesPartII §12.1) | p=5, 7, 47 | (m,d,e)=(0,1,0), (0,0,1), (3,1,1); 12m+4d+6e=4, 6, 46=p−1; §5.4 line 673 and its *Needs:* cite §12.1 | description agrees with head | none |
| §5.4 Check against EllipticCurves Layer 5 unit at this head | p=5, 7, 47 | (−3/p)=−1, 1, −1; (−1/p)=1, −1, −1; s_p=1, 1, 5; N(±p)=2, 0, 2; N(0)=0, 2, 2: both sides equal | agrees | none |
| Description: new dependency “AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6” | q=p (a₀ odd), a=0; p=5, 7 | §4.6 admits a=0 for a₀ odd, every p; #E(𝔽₅)=6 for y²+y=x³, #E(𝔽₇)=8 for y²=x³−x, so a_p=0 | the only supplier added; named | none |
| §4.1 contract: 2+log bound from ImaginaryQuadraticClassNumber §2.3 | \|d\|=424 | √424≈20.591, log 424≈6.0497; (1+log) form ≈46.21 ≤ (2+log) form ≈52.76 < 53; §2.3 states the 1+log form for D≠−3, −4 | true | none |

The rows of the previous review for the untouched statements stand as in that review, of `953bb29`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ImaginaryQuadraticClassNumber §2.3 (H2.3) | yes, on main | yes: `h(D) ≤ √|D|(1+log|D|)/π` for `D ≠ −3, −4` | implies the 2+log form used |
| §5.1 | AbelianVarietiesOverFiniteFields §4.6 | yes, on main (unchanged by this pull request) | yes: trace `a=0` occurs over `𝔽_q` for `a₀` odd | covers every `𝔽_p` |
| §5.1 | EllipticCurves Layer 3 | yes, this head | yes: finite-field Frobenius and trace | — |
| §5.4 | EllipticCurves Layer 3 (Supersingular invariants and the Frobenius over `𝔽_(p²)`) | yes, this head | yes: `j^(p²)=j`, trace in `{0, ±p, ±2p}`, scalar exactly at `±2p` | unit unchanged since `953bb29` |
| §5.4 | EllipticCurves Layer 5 (Supersingular twist classes over `𝔽_(p²)`) | yes, this head | yes: `N(±2p)`, `N(±p)`, `N(0)`, scalar representatives, `p ≥ 5` | unit unchanged since `953bb29` |
| §5.4 | ModularCurvesPartII §12.1 | yes, on main | yes (as in the previous review) | — |

- Pull request text: the title and the whole description were read against the folder's change (24 lines, one contract heading gaining a second supplier's name, no layer or Lean declaration added or removed). Sentences bearing on this roadmap: the consumer-citation bullet, the note on the supersingular mass identity, the list of new dependencies, the paragraph on conflicts with open pull requests, “Every cited roadmap is on `main`”. None contradicted; one omission (C01).
- Cross-roadmap citations resolved again at this head or on main: 6 (the table above). Since `953bb29` the EllipticCurves README changed in one line (a Tau Ceti declaration name in its Scope) and AbelianVarietiesOverFiniteFields in seven (`Submodule.IsFullLattice`, from the merge of main); neither touches a cited unit. EllipticCurves' Downstream consumers still names this roadmap for Layers 1 and 3–5.
- Source locators: none lies in a changed passage (the folder is unchanged); the seeded sample falls outside the change.
- Record: no layer or item of the README at the merge base is removed or retitled.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared. The two tree-wide revisions (#4628, #4629) fall under the description's general rule; #5059 is C01. No cited id is dropped by an open pull request.
- Dependency check, run as prescribed: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all of this folder's checks pass (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning; its one declaration, `exists_auxiliaryQuadraticField`, has the elaborated type the earlier reviews compared with §4.1.

Source independence: changed passages only; the folder has no changed passage since `953bb29`, so 0 passages compared; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; no changed passage cites them.
- The seven gaps that remain declared are contracts; this review certifies nothing about them.

Automatic checks set aside as false positives: a local rerun of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
