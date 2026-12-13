# Review of AnticyclotomicLocalUnits (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 lines changed since `a873d03`: all of them are citation re-pointings that arrive with the merge of `main` (former labels `LT.k`, `NCM.k`, `H1.3`, `H2.k` of three suppliers replaced by the ids their headings carry), and against `main` the folder still changes only by §4.6 and one sentence under Downstream consumers. Each re-pointed citation resolves to a section that exists and agrees with the supplier's own table of former numbering; no statement changed. The earlier small correction to the description is repaired. Accepted with no finding, no small correction and two format notes carried over, neither blocking. Nothing is left for a human to decide.

## N01 — README, throughout: locators into a text extraction

49 lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 has none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request adds “SR.5.4 Inertial types and their K-types” and #4856 adds a section under the same id to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## Previous findings

The previous review, of `a873d03`, had no finding (R); its other remarks are accounted for here.

- C01 (the description's sentence on EllipticCurveModularityTotallyReal §2.4) — repaired: the description now reads “over a soluble totally real extension `K′` … over which the lift is unramified above 3 … a classical member of parallel weight two is taken”.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.
- N02 (two adders of §SR.5.4) — still so at this head; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 class-number estimate, whose citation is re-pointed to ImaginaryQuadraticClassNumber §2.3 | p=53, \|d\|=424; d=−7 | Supplier bound √424(1+log 424)/π≈46.21; README's √424(2+log 424)/π≈52.76<53; h(−7)=1≤√7(1+log 7)/π≈2.48 | the supplier's estimate is the stronger one, so it covers the use | none |
| `exists_auxiliaryQuadraticField` (§4.1; the one Lean declaration, untouched) | p=5; p=3; p=2 | d=−7: −7≡3 mod 5 and ≡2 mod 3, nonsquares, so p inert; −7≡1 mod 8, so 2 splits; h=1; p=2 excluded by hypothesis | elaborates; type as in the README | none |
| §1.5 scalar and tensor kernels, citation re-pointed to NonordinaryCMSpecialValues §§5.6, 5.7 | W=O[ζ_p] ramified; U unramified | ramified: ζ_p⊗1−1⊗ζ_p≠0 with image 0 (README Check and supplier §5.7 Check agree); unramified: Φ_0⊗Φ(ζ_23) a field of degree 24·11=264 | the supplier states injectivity for unramified coefficients only, as §1.5 uses it | none |
| §6.3 neighbour count, citation re-pointed to LubinTateFormalModulesAndQuasiCanonicalLifts §7.6 | p=5, s=1; s=0 | s=1: 5 outward lines (1,a), 1 inward (0,1), total 6=p+1; s=0: all 6 of level one | supplier §7.6 states 1 inward and p outward for s≥1, p+1 at s=0 | none |

No statement changed; the rows of the previous reports for untouched statements stand as in the previous review, of `a873d03`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 2, Layer 8 | yes (“Torsion, Tate modules and the Artin comparison”; “The BKO tame and anticyclotomic towers”) | yes | was LT.2, LT.8; the supplier maps LT.k to Layer k |
| §0.4, §2.1 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 2 | yes | yes: Tate module, character κ, reciprocity comparison | was LT.2 |
| §1.1 | LubinTateFormalModulesAndQuasiCanonicalLifts Layers 0–2 | yes | yes: formal modules, Lubin–Tate construction, torsion | was LT.0–LT.2 |
| §1.1 | ColemanPowerSeries Layer 1; IntegralIwasawaTheory §7.1 | yes (“Integral norm, trace and Coleman interpolation”; “7.1 Integral norm and interpolation”) | yes | unchanged items |
| §1.2, §2.5, §3.3 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 0 | yes (“Formal modules, points and analytic logarithms”) | yes: O-action and logarithm | was LT.0 |
| §1.2, §1.5, §2.2 | PadicMeasuresIwasawaAlgebras §§1.7, 4.2–4.3, 5.2–5.3 | yes | yes | unchanged items |
| §1.5 | NonordinaryCMSpecialValues §§6.1–6.4, 5.6, 5.7 | yes | yes: §5.6 unramified coefficients, §5.7 scalar and tensor kernels | was NCM.5, as the supplier's table gives it |
| §2.1, §2.2 | ClassFieldTheory Layer 5; ArithmeticGaloisDuality §§R02.1.2–R02.1.3 | yes | yes | unchanged items |
| §2.2 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 9 | yes (“Formal traces and compatible tower maps”) | yes | was LT.9 |
| §3.1 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 0, Layer 8 | yes | yes | was LT.0, LT.8 |
| §4.1 | ImaginaryQuadraticClassNumber §1.3, §§2.1–2.3 | yes (“1.3 Primitive forms and ideal classes”, “2.1 The quadratic character”, “2.2 Analytic specialization…”, “2.3 Real-character estimates…”) | yes: §2.3 gives h(D)≤√\|D\|(1+log\|D\|)/π for D≠−3,−4 | was H1.3, H2.1–H2.3; the supplier's Conventions map them so |
| §4.1 | NonordinaryCMSpecialValues §§0.4–0.6, 1.1, 2.4, 3.1–3.6 | yes | yes: CM period, auxiliary prime and characters, root number; torsion towers | was NCM.0, NCM.2 |
| §4.2 | NonordinaryCMSpecialValues §§2.7, 2.8, 2.9, 2.10, 3.1–3.6 | yes | yes: normalised class, reciprocity at an inert prime, norm twist, period change; semilocal factors | was NCM.1–NCM.2 |
| §4.3 | NonordinaryCMSpecialValues §§0.4–0.6, 1.1, 2.4, 2.7–2.10, 3.1–3.6; PadicHodgeRegulators §1.4; ClassFieldTheory Layer 7 | yes | yes | was NCM.0–NCM.2; the other two unchanged |
| §4.4 | NonordinaryCMSpecialValues §§1.2–1.5, 6.1–6.4, 5.6, 5.7 | yes | yes: conductor sign and wrong-sign vanishing; coefficient comparison | was NCM.3, NCM.5 |
| §4.5 | NonordinaryCMSpecialValues §§5.1–5.7, 6.1–6.4; PadicMeasuresIwasawaAlgebras §5.2 | yes | yes: §5.5 a nontrivial unit-value witness | was NCM.4–NCM.5 (§§5.1–5.5 with §§6.1–6.4, 5.6, 5.7) |
| §5.1, §5.3, §5.9 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 4, §0.4 | yes (“Honda theory and the elliptic comparisons”; “0.4 Number-field models of local fields and the elliptic point map”) | yes | was LT.4 |
| §5.1, §5.3 | EllipticCurveModularity R29.5, R29.6; EllipticCurves Layer 3; AbelianVarietiesOverFiniteFields §4.6; ModularCurves Layers 8–9 | yes | yes | unchanged items |
| §6.1, §6.2 | LubinTateFormalModulesAndQuasiCanonicalLifts Layers 5–8, Layers 8–9; ModularCurves Layer 8 | yes | yes | was LT.5–LT.8, LT.8–LT.9 |
| §6.3 | LubinTateFormalModulesAndQuasiCanonicalLifts §7.6 | yes (“7.6 Neighbouring lattices”) | yes: one inward and p outward neighbours, transitivity | was LT.7/lattice-neighbors |
| §6.3 | ModularCurvesPartII §§9.9–9.11, 13.2, 16.5, 17.11; ModularCurves Layer 8 | yes | yes | unchanged items |

- Folder against `a873d03`: 56 lines (28 replaced), all `*Needs:*` lines and layer Dependencies paragraphs; identical to the text `main` has for those lines. Against the merge base: 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched; no gap token or “must provide” contract in this README.
- Former labels that remain in prose (for example `LT.4` in §5.3, `NCM.4` in §4.5, `H1.3` in the supplier contracts) are also `main`'s text and resolve through the three suppliers' tables of former numbering; no remark.
- Pull request text: the row “AnticyclotomicLocalUnits | §4.6 | InertAnticyclotomicCMMainConjecture” holds. At this head the pull request changes 24 README files and four Lean files, nothing outside the 24 folders; the description says five Lean files, which is right for the pull request's later head `2868e6a` (it adds `EllipticCurveModularityTotallyReal/Suggested.lean` and changes two other READMEs; this folder is identical at both heads).
- Source locators checked: none new; no changed passage carries a source locator, and the seeded sample falls in the changed passages only through the `*Needs:*` lines of §§1.2, 2.1, 2.2, 5.1, 5.3 and 6.1, whose citations are in the table above.
- Library declarations opened: none new this round.
- Cross-roadmap citations resolved: 21 rows above, at this head (the three re-pointed suppliers are as on `main`).
- Dependency check, run as prescribed: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning. Trial merge of this head with `main`: no conflict.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII (as in the review of `a873d03`); the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; the neighbouring-lattice theorem is owned by LubinTateFormalModulesAndQuasiCanonicalLifts §7.6, which leaves the Hecke and local-point recurrences to this roadmap; nothing else shared. No cited id is dropped by an open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one.

Source independence: changed passages only; the 28 changed lines are lists of section citations with no prose, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
