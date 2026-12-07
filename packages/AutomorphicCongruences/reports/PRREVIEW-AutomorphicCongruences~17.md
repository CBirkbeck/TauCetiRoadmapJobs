# Review of AutomorphicCongruences (pull request #4458 at 9121346)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `2f85327`. Both small corrections of the previous review are repaired: the needs line of §2.15 no longer asks PadicFamilies for an unnamed "replacement control", and the opening paragraph of §2.15, its needs line and the BeilinsonFlach contract now list the same supplier sections, §§4.1–4.2 included. No finding, no small correction and no format note remains; three points are left for a human, as before.

## Previous findings

- C01 — repaired: the needs line of §2.15 reads "BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1–4.2, 5.1; PadicFamilies §§4.0.1 and 4.1; SelmerIwasawaCohomology §§3.1, 3.2 and 3.5; EllipticCurves Layer 2."
- C02 — repaired: opening of §2.15 "supplied by BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1–4.2 and 5.1"; contract "Consume §§4.1–4.2 and 5.1 for the corrected ordinary differential pairing, the independently constructed three-variable analytic function and the proved three-variable reciprocity law".

The previous review had no finding (R) to carry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.15 opening paragraph, supplier list | each section named, against BeilinsonFlach at this head | §§1.1, 1.2, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1 all exist as headings; body of §2.15 consumes "§§3.2, 4.1–4.2, 5.1"; needs line the same eight | three lists agree | none |
| §2.15 needs line, PadicFamilies part | §§4.0.1, 4.1 at this head; p = 3 control | §4.0.1 "Geometric classes, moments and norm relations", §4.1 big Galois representation exist; p = 3 control is taken by BeilinsonFlach §4.1 from PadicFamilies §0.17, not here | no unnamed input left | none |
| BeilinsonFlach contract, "independently constructed three-variable analytic function" | BeilinsonFlach §4.2 at this head; p = 3 | §4.2: built from Eisenstein measures, ordinary projection, eigenfunctional; "No reciprocity theorem is used to define"; "includes p=2 and p=3" | contract describes §4.2 correctly | none |
| §2.16 comparison (cited by the changed contract) | CM function vs specialization of §4.2; needs line of §2.16 | §2.16 needs "BeilinsonFlach §4.2 … §§4.1 and 5.1"; contract now lists 4.1–4.2, 5.1; Layer 2 dependencies list 4.1–4.2 | §2.16's use of §4.2 is now covered by the contract | none |
| §2.15 Check, 11a1 at p = 3, K = ℚ(√−2) (in the changed subsection) | recomputed | −2 ≡ 1 mod 3 (split); −2 ≡ 3 mod 5, squares mod 5 are 1, 4 (inert); 1 − 10 = −9, X² + 9X + 25 ≡ X² + 1 mod 3, no root in 𝔽_3 | Check true, unaffected | none |

The rows of the previous review for untouched statements stand as in that review, of `2f85327`.

- Source locators checked against the text: none; the changed lines carry no source locator (roadmap sections only).
- Seeded sample: none of the fifteen sampled sections lies in a changed passage (the changes are in §2.15 and the BeilinsonFlach contract).
- Cross-roadmap citations resolved at this head: BeilinsonFlach §§1.1, 1.2, 3.1–3.3, 4.1, 4.2, 5.1; PadicFamilies §§0.17, 4.0.1, 4.1; SelmerIwasawaCohomology §§3.1, 3.2, 3.5.
- Library declarations opened: none (`Suggested.lean` is unchanged and declares nothing; 59 lines, a docstring naming each headline as not statable).
- Layers: the change adds, removes and reorders none; §2.15 keeps its number, subject and former anchor.
- Changes outside the folder since `2f85327`: `TauCetiRoadmap/BeilinsonFlach/README.md` (§§0.1, 2.1, 2.2, 3.1, 3.2) and `TauCetiRoadmap/EulerSystemsAndKolyvaginSystems/README.md` (§§4.10, 8.41), both folders of this pull request; none touches §§4.1–4.2 or 5.1, and the edit to §3.2 (a definite p = 2 target) changes nothing §2.15 consumes. Nothing changed outside the four folders.
- Automatic checks: one form check flagged (set aside below); the rest passed. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: no error, no warning. Dependency check output: `depcheck: 50 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's title and description against this head: no sentence contradicted; the closing paragraph ("removed the obsolete replacement-control parenthesis and aligned §2.15's introduction and supplier contract with §§4.1–4.2, including the independently constructed analytic function") states exactly this change. The other open pull request listed as overlapping conflicts in other folders only.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, RankOneConverse, KatoEulerSystems (scope as in the previous review) and BeilinsonFlach at this head; the ordinary Beilinson–Flach construction, the three-variable analytic function and the reciprocity proof have the single owner BeilinsonFlach §§3.2, 4.1–5.1; the CM/Shapiro specialization and the CM-function comparison have the single owner §§2.15–2.16 here; nothing else shared.

Source independence: changed passages only; 3 changed passages read (the opening sentence and the needs line of §2.15, the contract sentence), none carries a source locator or wording from a source, so none was set beside a source text this round; largest share and arrangement as in the previous review (the change adds, removes and reorders no layer).

Research link: §§2.15–2.16 and 2.20 specialize the Beilinson–Flach classes and explicit reciprocity law of Kings–Loeffler–Zerbes (2017) to CM families, as used by Castella–Wan (2020), Fouquet–Wan (2021) and Burungale–Castella–Skinner (2024) for Iwasawa main conjectures for GL₂; rests on the README's sources and KLZ17 as read.

## Not verifiable

- Whether the p = 3 extensions that BeilinsonFlach §§4.1–4.2 and 5.1 set as targets hold as stated: that is the subject of that folder's own review; here only the citation and the ownership were checked.

Automatic checks set aside as false positives: the anchor line before the heading of §2.15 was flagged as leftover markup; it is the kept anchor of a retitled heading, which the rules allow.

## Source issues

- none

## For the human reviewers

- Supplier not on `main`: this revision of a roadmap on `main` names BeilinsonFlach as supplier, a roadmap added by the same pull request and absent from the merge order. The dependency check reports no problem; whether same-pull-request supply is acceptable is yours.
- Gap record: the slug `hida-rankin-selberg-cm`, whose contract this pull request rewrites, is stated in the README (§2.16, as on `main`) but is not among the gaps recorded in the board's plan.
- Not tested: LZ16 and KLZ15, cited through BeilinsonFlach, were not read; no changed passage of this folder cites them directly.
