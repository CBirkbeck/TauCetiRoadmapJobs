# Review of AnticyclotomicLocalUnits (pull request #4811 at 953bb29)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `27d4498`, and this round read the pull request's title and description against it. Every sentence of the description that bears on this roadmap agrees with the head: the two gap declarations are now citations, §5.4 takes the supersingular mass and the criteria for `j = 0, 1728` from ModularCurvesPartII §12.1, AbelianVarietiesOverFiniteFields §4.6 is named as the one new supplier, and the order against the two open tree-wide revisions is stated. EllipticCurves changed elsewhere in the pull request since the last review; its two units cited here still state what is taken from them. Accepted, with no small correction and two format notes carried over; nothing is left for a human to decide.

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and the contract (line 1174) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” convention, so nothing is broken; its present numbers (§1.3, §§2.1–2.3) in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Locators of the form “BKO21 line 339” (49 for BKO21, for example §4.1, line 536, and §5.4, line 675; a further 30 or so for Rubin87, Win80, AU96 and Haz77) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice, and the `line N` parts could go in a separate pull request.

## Previous findings

- The previous review, of `27d4498`, had no finding and no small correction. Its two format notes stand as N01 and N02; the text they concern is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: “AnticyclotomicLocalUnits §5.4 takes them from there” (mass identity and exceptional-j criteria from ModularCurvesPartII §12.1) | p=5, 7, 47, 53 | (m,d,e)=(0,1,0), (0,0,1), (3,1,1), (4,1,0); 12m+4d+6e=4, 6, 46, 52=p−1; §5.4 line 673 and its *Needs:* cite §12.1 `gammaZeroPrime_mass` | description agrees with head | none |
| §5.4 twist counts against EllipticCurves Layer 5 unit as it stands at this head | p=5, 7, 47 | s_p=1, 1, 5; N(±p)=2, 0, 2; N(0)=0, 2, 2; equal to the §5.4 Check and to the unit's formulas | agrees | none |
| EllipticCurves Layer 3 unit after its rewording since `27d4498` (“elliptic and supersingular”) | clause (i), (ii) against the scope bullet and contract | (i) j^(p²)=j; (ii) π_F=[p]∘u, trace ∈{0, ±p, ±2p}, scalar exactly at ±2p; p=5: 2·5=10 | still supplies rationality and scalar Frobenius | none |
| Description: new dependency “AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6” | §5.1 route; p=5, 7 | §4.6 “Elliptic curves: Waterhouse's list” on main; #E(𝔽₅)=6 for y²+y=x³, #E(𝔽₇)=8 for y²=x³−x, so a_p=0 | the only supplier added; named | none |
| §4.1 contract: 2+log bound from ImaginaryQuadraticClassNumber §2.3 | \|d\|=424 | √424(1+log 424)/π≈46.207 ≤ √424(2+log 424)/π≈52.761 < 53; §2.3 on main states the 1+log form for D≠−3, −4 | true | none |

The rows of the previous review for the untouched statements stand as in that review, of `27d4498`.

- Pull request text: the title and the description's prose were read against the folder's change (24 lines, one contract heading gaining a second supplier's name, no layer or Lean declaration added or removed). Sentences bearing on this roadmap: 4 (the consumer-citation bullet, the note on the supersingular mass identity, the list of new dependencies, the sentence on merge order with the broad open pull requests); none contradicted, no change of this folder left unstated. The quoted description is cut near its end; what follows the cut was not read.
- Cross-roadmap citations resolved again at this head or on main: EllipticCurves Layer 3 unit “Supersingular invariants and the Frobenius over `𝔽_(p²)`” and Layer 5 unit “Supersingular twist classes over `𝔽_(p²)`” (this head; that README changed by 65 lines since `27d4498`, the two units keep their titles and statements); AbelianVarietiesOverFiniteFields §4.6, ModularCurvesPartII §12.1, ImaginaryQuadraticClassNumber §2.3 and its Former-numbering item (main). EllipticCurves' Downstream consumers line now names Layers 1 and 3–5 for this roadmap, matching the contract here.
- Source locators: none lies in a changed passage (the folder is unchanged); the seeded sample falls outside the change.
- Record: no layer or item of the README at the merge base is removed or retitled.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared. The two open tree-wide revisions that conflict with this README are covered by the description's “whichever merges second is rebased on the other”.
- Dependency check, run as prescribed: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning; its one declaration, `exists_auxiliaryQuadraticField`, has the elaborated type the previous review compared with §4.1.
- Board bookkeeping, no change asked: the design plan still lists `supersingular-trace-classes` and `quadratic-class-number-upper-bound`, which the README no longer declares.

Source independence: changed passages only; the folder has no changed passage since `27d4498`, so 0 passages compared; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; no changed passage cites them.
- The seven gaps that remain declared are contracts; this review certifies nothing about them.
- The end of the pull request's description, beyond the cut of the quoted text, was not read.

Automatic checks set aside as false positives: a local rerun of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own, and nothing outside the roadmap folders is changed.

## Source issues

- none

## For the human reviewers

- none
