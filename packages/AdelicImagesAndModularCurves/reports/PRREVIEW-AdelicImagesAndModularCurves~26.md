# Review of AdelicImagesAndModularCurves (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 1 changed line since `7bbc75a`. The one change in the folder is the line `core = true` in `metadata.toml`, which a merge of `main` brought in and which is right for a number-theory roadmap; `README.md` and `Suggested.lean` are those of `7bbc75a`. The description's paragraph on this roadmap still agrees with the head. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `7bbc75a`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.4, "the genus-two models of `X₁(16)` and `X₁(18)`", which the description cites (no statement changed; one row for a statement the changed file's roadmap cites) | genus of `X₁(N)`, `N = 16, 18`, from index and cusps (no elliptic points) | `N = 16`: index `128·(3/4) = 96`, 14 cusps, `g = 1 + 8 − 7 = 2`. `N = 18`: index `162·(3/4)(8/9) = 108`, 16 cusps, `g = 1 + 9 − 8 = 2` | genus 2 both, as 6.4 and EffectiveDiophantineMethods §§3.30–3.31 say | none |

The rows for the untouched statements stand as in the previous review, of `7bbc75a`.

No section of the README changed since `7bbc75a`, so no supplier citation of a changed section is to be tabulated. The sections the description's paragraph on this roadmap names were resolved again, on main (`5006ff2`) and at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | headings "Rational points of the genus-two model of `X₁(16)`" and "… `X₁(18)`" |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | "Finiteness of Selmer groups over abelian fields" |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | Hermite–Minkowski with prescribed ramification; the integral commutant at almost all primes |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | Raynaud's exponent bound |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | multiplication maps and torsion density |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | spreading out; finite-étale specialization of torsion |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | "Serre's modularity conjecture, strong form"; the heading is this pull request's own |

- The change since `7bbc75a`: `TauCetiRoadmap/AdelicImagesAndModularCurves/metadata.toml` gains `core = true` (1 insertion). `main` has the same two lines, and the folder's change against the merge base `b25317f` is `README.md` and `Suggested.lean` alone (97 insertions, 86 deletions, as at `7bbc75a`): the key is `main`'s text, not the pull request's. It is right: the topic is `math.NT` and the roadmap builds number theory (Galois images, modular curves).
- Pull request text. Title "Divide the remaining large layers into sections". The paragraph on this roadmap ("AdelicImagesAndModularCurves: all four. …") against this head: no `gap:` token, no "must provide" and no `### Supplier gaps` heading in the README; 6.4 cites EffectiveDiophantineMethods §§3.30–3.31 and KatoEulerSystems §7.9; `### 7.4` opens by saying it belongs to ArithmeticGaloisRepresentations Layer 7. The closing count holds: against `main` 91 `README.md` files, 15 `Suggested.lean` files and the classification file, 107 files in all. The description need not mention the `core` key, which is not its change.
- Changes outside the folder: all 107 changed files are a `README.md` or a `Suggested.lean` under `TauCetiRoadmap/`, in 91 folders that are this pull request's own with reviews of their own, and the pull request's fingerprint-change record.
- Record: no layer, heading or section of the README changed since `7bbc75a`; 8 layers at the merge base and 8 at the head, as the previous review found.
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened: none new.
- Dependency check: `depcheck: 108 roadmaps, 497 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: exit 0, 25 `declaration uses sorry` warnings, no other warning, no error.
- Filed text: none found.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4, which says where it belongs). Nothing new is shared. No other open pull request changes this folder now, and no id this README cites is dropped by one. The ids that this and other open pull requests both add (ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) are in other folders of the pull request; this README cites none of them.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

Scope: mainstream mathematics — Serre, Invent. Math. 15 (1972) and Mazur, Publ. Math. IHÉS 47 (1977), venues read in the journal scans; Rouse–Sutherland–Zureick-Brown, Forum Math. Sigma 10 (2022) and Dieulefait, Experiment. Math. 11 (2002), venues as the README gives them, arXiv texts read. No cited author is the pull request author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives: the fingerprint report could not be made for this head, so the record's entries for this roadmap, and the description's counts of 2468 changed fingerprints (2420 editorial, 48 strengthened), were not checked.
- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, as in the previous review.
- The venues of Rouse–Sutherland–Zureick-Brown and of Dieulefait were not read on the publishers' pages; the texts at hand are their arXiv versions.

Automatic checks set aside as false positives: the listing of names found nowhere reports eighteen dotted names such as `ec.complex_multiplication` as Lean names, which are identifiers of LMFDB knowls and columns quoted in code font, and `GL2Subgroup.dickson_projectiveImage`, which is a target of ArithmeticGaloisRepresentations cited as such, not a library declaration. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
