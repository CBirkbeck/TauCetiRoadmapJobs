# Review of AutomorphicCongruences (pull request #4458 at 4cdc0a8)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `9121346` (0 lines), so this round read the pull request's title and description against this head and re-resolved the supplier sections the folder cites in the three sibling folders, which did change. The description states the change to this roadmap correctly (a revision of a roadmap on `main`, the new supplier BeilinsonFlach, §§2.15–2.16 and 2.20 as consumers, the self-contained CM contract) and no sentence of it is contradicted by the head. No finding, no small correction and no format note; three points are left for a human, as before.

## Previous findings

- The previous report (of `9121346`) had no finding, no small correction and no format note to carry; its two repaired corrections (the needs line and the supplier list of §2.15) read at this head as they did there, since the folder did not change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.16 "the big logarithm in families is that of PadicFamilies §4.6" (supplier text changed since `9121346`) | p = 3, p ≥ 5, p = 2 against §4.6 at this head and KLZ17 | §4.6: "For odd p"; KLZ17 Thm 8.2.3 cited for p ≥ 5, p = 3 a target by the same argument; KLZ17 §7.2 assumes p ≥ 5 (KLZ17 line 2142, page 35) | agrees with §2.15's "p ≥ 5, the standing assumption of KLZ17 from §7.2, p. 35"; §2.16's odd-p use is covered | none |
| §2.15 supplier list, BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1–4.2, 5.1, and §2.20's §§7.1–7.2 | each heading at this head | all ten headings exist (BeilinsonFlach README lines 160, 179, 286, 303, 349, 369, 408, 426, 582, 609); the one BeilinsonFlach line changed since is in §2.2 (a locator "proof of Theorem 4.5.7") | citations resolve; nothing consumed here changed | none |
| §2.15 Check, 11a1 at p = 3, K = ℚ(√−2) | recomputed | −2 ≡ 1 mod 3, a square (split); −2 ≡ 3 mod 5, squares are 1, 4 (inert); a₅ = 1, 1 − 10 = −9, X² + 9X + 25 ≡ X² + 1 mod 3, values 1, 2, 2 at 0, 1, 2 | Check true | none |
| Description: "no generated roadmap lists or infrastructure files are edited"; "four-directory scope" | diff of the head against the merge base `e13c39f`, the four folders excluded | empty; 7 files changed in all, in AutomorphicCongruences, BeilinsonFlach, EulerSystemsAndKolyvaginSystems, PadicFamilies | sentence true | none |
| Description: "§§2.15–2.16 consumes the new construction and proved reciprocity law … Section 2.20 consumes the Coleman results … CM analytic-function supplier contract is self-contained at every odd prime" | folder diff against the merge base (66 insertions, 17 deletions, README only) | §2.15 retitled with its former anchor kept; needs lines of §§2.15, 2.16, 2.20 gain BeilinsonFlach; the CM gap contract now reads "construction, denominator and interpolation formula … odd prime p"; 0 layers and 0 Lean declarations removed | description matches | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9121346`.

- Source locators checked against the text: 2 (KLZ17 §7.2 standing hypothesis p ≥ 5 on page 35; KLZ17 Theorem 8.2.3 exists as an unramified profinite-module regulator).
- Seeded sample: none of the fifteen sampled sections lies in a changed passage (the folder has none).
- Cross-roadmap citations resolved at this head: BeilinsonFlach §§1.1, 1.2, 2.2, 3.1–3.3, 4.1, 4.2, 5.1, 7.1, 7.2; PadicFamilies §§0.17, 0.18, 4.0.1, 4.0.2, 4.1, 4.6, 4.9.
- Library declarations opened: none (`TauCetiRoadmap/AutomorphicCongruences/Suggested.lean` is unchanged and declares nothing).
- Layers: the head lacks, retitles and adds none against the merge base; one section heading (§2.15) is reworded with its former anchor kept on the line before it.
- Changes in the sibling folders since `9121346`: `TauCetiRoadmap/BeilinsonFlach/README.md` (one locator in §2.2), `TauCetiRoadmap/BeilinsonFlach/Suggested.lean` (docstring), `TauCetiRoadmap/PadicFamilies/README.md` (§§0.18, 4.1, 4.6, two references). None alters a section title or a statement this folder consumes. Nothing is changed outside the four folders against the merge base.
- Automatic checks: one form check flagged and files of the three sibling folders listed as outside the folder (both set aside below); the rest passed. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: no error, no warning. Dependency check output: `depcheck: 36 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's title and description against this head: read in full; no sentence contradicted, and the changes a reader must know of for this folder (a revision, the supplier BeilinsonFlach added, no section or headline removed) are stated. The two other open pull requests that change this roadmap merge cleanly with this head.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, KatoEulerSystems (scope as in the previous review) and BeilinsonFlach at this head; the ordinary Beilinson–Flach construction, the three-variable analytic function and the reciprocity proof have the single owner BeilinsonFlach §§3.2, 4.1–5.1; the CM/Shapiro specialization and the CM-function comparison have the single owner §§2.15–2.16 here; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so no passage was set beside a source text this round (2 locators of KLZ17 were read for a supplier citation, no wording shared); largest share and arrangement as in the previous review (no layer added, removed or reordered).

Research link: §§2.15–2.16 and 2.20 specialize the Beilinson–Flach classes and explicit reciprocity law of Kings–Loeffler–Zerbes (2017) to CM families, as used by Castella–Wan (2020), Fouquet–Wan (2021) and Burungale–Castella–Skinner (2024) for Iwasawa main conjectures for GL₂; rests on the README's sources and KLZ17 as read.

## Not verifiable

- Whether the p = 3 and p = 2 extensions that BeilinsonFlach §§4.1–4.2 and 5.1 and PadicFamilies §§0.18 and 4.6 set as targets hold as stated: the subject of those folders' own reviews; here only the citations and the ownership were checked.
- The description's statements about its own validation runs (topic validation over 978 roadmaps, the symbolic check of the Q_ℓ/P_ℓ identity) and about independence from another pull request: not reproducible from the head.

Automatic checks set aside as false positives: the anchor line before the heading of §2.15 was flagged as leftover markup, but it is the kept anchor of a reworded heading, which the rules allow; six files of BeilinsonFlach, EulerSystemsAndKolyvaginSystems and PadicFamilies were flagged as changes outside the folder, but those three folders are this pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- Supplier not on `main`: this revision of a roadmap on `main` names BeilinsonFlach as supplier, a roadmap added by the same pull request and absent from the merge order. The dependency check reports no problem; whether same-pull-request supply is acceptable is yours.
- Gap record: the slug `hida-rankin-selberg-cm`, whose contract this pull request rewrites, is stated in the README (§2.16 and the PadicFamilies contract) but is not among the gaps recorded in the board's plan.
- Not tested: LZ16 and KLZ15, cited through BeilinsonFlach, were not read; no passage of this folder cites them directly.
