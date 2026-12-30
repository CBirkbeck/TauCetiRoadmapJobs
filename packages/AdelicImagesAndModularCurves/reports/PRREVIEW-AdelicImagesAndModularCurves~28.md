# Review of AdelicImagesAndModularCurves (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 45 changed lines since `5ec944d`. All 45 lie in the generated `PROGRESS.md` and `STATUS.md`, which a merge of `main` brought in and which are `main`'s files unchanged; `README.md`, `Suggested.lean` and `metadata.toml` are those of `5ec944d`. The one small correction of the previous review, on the description's fingerprint counts, is repaired. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: the description now says "alters the fingerprint of 2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened"; the classification file at this head has 85 roadmap entries summing to 2422 and 48 section entries, 86 roadmaps in all.

The previous report, of `5ec944d`, has no finding (R) and no format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 and 0.2, which the changed `STATUS.md` text cites: `Γ(m) ⊓ Γ(n) = Γ(lcm m n)`, the order of `GL₂(ℤ/N)`, and the level of an intersection (no statement changed) | `m = 2, n = 3`; `m = 4, n = 6` | `N = 6`: formula `6⁴·(1/2)(3/4)(2/3)(8/9) = 288`; product `#GL₂(𝔽₂)·#GL₂(𝔽₃) = 6·48 = 288`, so index of `Γ(2) ⊓ Γ(3)` equals that of `Γ(6)`. `lcm(4, 6) = 12`, not `24`, as the Check of 0.2 says | agree | none |

The rows for the untouched statements stand as in the previous review, of `5ec944d`.

No section of the README changed since `5ec944d`, so no supplier citation of a changed section is to be tabulated. Four cited supplier READMEs changed since `5ec944d` (through the merge of `main` and this pull request's other folders); the sections this roadmap cites were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | README changed since `5ec944d`, not in these sections; rank data still hypotheses |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | README changed since `5ec944d` in two supplier-contract lines only |
| 6.4 | EllipticCurveModularityPartII §§5.0b, 6.0d | yes | yes | README changed since `5ec944d` in §§1.8, 5.6 and the summary, not in these sections |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes | yes | unchanged |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | unchanged |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | unchanged |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | README changed since `5ec944d`, not in §A3.2 |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | unchanged |

- The change since `5ec944d`: `PROGRESS.md` (9 lines added) and `STATUS.md` (18 lines replaced), both identical to `main`'s files and generated; not the pull request's own text. The folder's change against the merge base `47be388` is `README.md` and `Suggested.lean` (97 insertions, 86 deletions), as at `5ec944d`.
- Pull request text. Title "Divide the remaining large layers into sections". The paragraph "AdelicImagesAndModularCurves: all four. …" agrees with the head as in the previous review (6.4 cites EffectiveDiophantineMethods §§3.30–3.31 and KatoEulerSystems §7.9; `### 7.4` says it belongs to ArithmeticGaloisRepresentations Layer 7). The fingerprint counts (2470; 2422 and 48; 86 roadmaps) and the closing count (91 `README.md`, 15 `Suggested.lean`, the classification file) match this head.
- Changes outside the folder: against `main` the pull request changes 107 files, each a `README.md` or `Suggested.lean` of a roadmap folder that is the pull request's own, or its fingerprint-change record.
- Record: no layer or item removed, retitled or added since `5ec944d`; 8 layers as at the merge base.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified.
- Dependency check: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: exit 0, 25 `declaration uses sorry` warnings, no other warning, no error.
- Filed text: none found.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4, which says where it belongs). Nothing new is shared. One other open pull request changes this folder and the two heads merge cleanly; no id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap that another cites. The ids that this and other open pull requests both add (AdicSpacesPartII §R0.23; ReductiveGroups §3A.8) are in other folders; this README cites neither, and the description says that the second to merge renumbers.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

Scope: mainstream mathematics — Serre, Invent. Math. 15 (1972) and Mazur, Publ. Math. IHÉS 47 (1977), venues read in the journal scans; Rouse–Sutherland–Zureick-Brown, Forum Math. Sigma 10 (2022) and Dieulefait, Experiment. Math. 11 (2002), venues as the README gives them, arXiv texts read. No cited author is the pull request author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives: the fingerprint report could not be made for this head, so whether each entry is rightly editorial or strengthened was not checked. The description's counts were compared with the counts the record itself gives, nothing more.
- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, as in the previous review.
- The venues of Rouse–Sutherland–Zureick-Brown and of Dieulefait were not read on the publishers' pages; the texts at hand are their arXiv versions.
- The generated `PROGRESS.md` and `STATUS.md` were not checked against the library: they are `main`'s files, not this pull request's text.
- The part of the description after its merge-order block, and the generated merge-order block itself, are outside the check of the text.

Automatic checks set aside as false positives: the listing of names found nowhere reports dotted names such as `ec.complex_multiplication` as Lean names, which are identifiers of LMFDB knowls and columns quoted in code font, and `GL2Subgroup.dickson_projectiveImage`, which is a target of ArithmeticGaloisRepresentations cited as such, not a library declaration. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
