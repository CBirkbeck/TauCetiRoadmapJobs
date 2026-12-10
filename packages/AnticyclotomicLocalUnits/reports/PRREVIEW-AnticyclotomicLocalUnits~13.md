# Review of AnticyclotomicLocalUnits (pull request #4811 at fac0236)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `34f1e05`, and this round read the pull request's title and description as they stand now against it. The one small correction of the previous review is repaired: the description now names the conflict of this README with #5059, and with #4628 and #4629, passage by passage, and each passage it names is where the heads actually conflict. Accepted, with no small correction and three format notes carried over unchanged, none blocking; nothing is left for a human to decide.

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and the contract (line 1174) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” item, so nothing is broken; its present numbers (§1.3, §§2.1–2.3) in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Locators of the form “BKO21 line 339” (58 lines of the README carry one, for example §4.1, line 536, and §5.4, line 675) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice, and the `line N` parts could go in a separate pull request.

## N03 — Seven supplier contracts that `main` already had remain declared as gaps

`gap:compact-coefficient-duality`, `gap:general-unit-norm-control`, `gap:quadratic-coefficient-coordinates`, `gap:integral-congruence-comparison`, `gap:mixed-level-disk-comparison`, `gap:formal-point-completion-realization` and `gap:good-model-hecke-comparison` are inherited, not introduced here. Each is closed the same way as the two this pull request closes: state it in the supplier as a new section at the end of its layer and cite it, or state it in this roadmap if it is special to it.

## Previous findings

- The previous review, of `34f1e05`, had no finding (no R01).
- C01 — repaired: the description now says “In AnticyclotomicLocalUnits the change conflicts with #5059 in two passages: the Layer 5 Dependencies paragraph, … and Scope and ownership”, and gives the rule for the second to merge.
- N01, N02, N03 — not repaired (the folder is unchanged): written again above as format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 contract (cited by the description's gap count): `h(d) < p` for `\|d\| < 8p`, `p ≥ 53`, from ImaginaryQuadraticClassNumber §2.3 | p=53, \|d\|=424 | √424≈20.5913, log 424≈6.0497; (2+log)·√/π≈52.76 < 53; §2.3's (1+log) form ≈46.21 ≤ 52.76 | true | none |
| §5.4 twist counts against EllipticCurves Layer 5 unit at this head | p=5, 47 | p=5: (11+4−3)/12=1, N(±5)=2, N(0)=0; p=47: (53+4+3)/12=5, N(±47)=2, N(0)=2; 12m+4d+6e=4, 46=p−1 | agrees with the Check | none |
| Description: conflict with #5059 “in two passages” | trial merge of the two heads (#5059 at `6e2ba98`) | 2 conflict hunks in this README: Layer 5 Dependencies; Scope bullets ModularCurves/EllipticCurves. #5059's side has GrossZagierAndArithmeticHeights §3.7 and ModularCurvesPartII §5.22 | description agrees | none |
| Description: conflicts with #4628, #4629 in “the *Needs:* lines of §§4.1 and 5.1 and the Dependencies paragraphs of Layers 4 and 5” | trial merge with each head | 4 hunks each: *Needs:* of §4.1, Layer 4 Dependencies, *Needs:* of §5.1, Layer 5 Dependencies; their side keeps both gap tokens with section-sign ids | description agrees | none |
| Description: “AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6” as the new dependency; “Every cited roadmap is on `main`” | diff of the folder against the base | one supplier added (heading “From … EllipticCurves and … AbelianVarietiesOverFiniteFields”); §4.6 “Elliptic curves: Waterhouse's list” is on main | description agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `34f1e05`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ImaginaryQuadraticClassNumber §2.3 (H2.3) | yes, on main | yes: `h(D) ≤ √|D|(1+log|D|)/π` | implies the 2+log form used |
| §5.1 | AbelianVarietiesOverFiniteFields §4.6 | yes, on main | yes: trace `a=0` over `𝔽_p` | unchanged since `34f1e05` |
| §5.1 | EllipticCurves Layer 3 | yes, this head | yes | unchanged since `34f1e05` |
| §5.4 | EllipticCurves Layer 3 (Supersingular invariants and the Frobenius over `𝔽_(p²)`) | yes, this head | yes | unchanged since `34f1e05` |
| §5.4 | EllipticCurves Layer 5 (Supersingular twist classes over `𝔽_(p²)`) | yes, this head | yes: `N(±2p)`, `N(±p)`, `N(0)`, `p ≥ 5` | unchanged since `34f1e05` |
| §5.4 | ModularCurvesPartII §12.1 | yes, on main | yes (as in the previous review) | — |

- Pull request text: the title and the whole description (as it stands on the pull request) were read against the folder's change (24 lines, one contract heading gaining a second supplier's name, no layer or Lean declaration removed or added). Sentences bearing on this roadmap: the note on the supersingular mass identity (§5.4 takes it from ModularCurvesPartII §12.1: line 673 and its *Needs:*), the list of new dependencies, the paragraph on conflicts, “Every cited roadmap is on `main`”. None contradicted, none omitted.
- Files changed in the pull request since `34f1e05`, all in its other folders: of the roadmaps this README cites only PadicMeasuresIwasawaAlgebras changed, by the addition of §2.13 at the end of Layer 2 and one consumer-table row; the sections cited here (§§1, 4, 5, among them §5.2) keep their ids.
- Cross-roadmap citations resolved again: 6 (the table above).
- Source locators: none lies in a changed passage; the seeded sample falls outside the change.
- Record: no layer or item of the README at the merge base is removed or retitled.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared (as in the previous review; the folder is unchanged). No cited id is dropped by an open pull request; the three open pull requests that conflict in this README are all named in the description with an order.
- Dependency check, run as prescribed: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check of this folder passes (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning (line 62, its one declaration `exists_auxiliaryQuadraticField`, unchanged).

Source independence: changed passages only; the folder has no changed passage since `34f1e05`, so 0 passages compared; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; no changed passage cites them.
- The seven gaps that remain declared are contracts; this review certifies nothing about them.

Automatic checks set aside as false positives: a local rerun of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
