# Review of AdelicImagesAndModularCurves (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `d6ad8f0`, whose object is the pull request's title and description as they stand now. The folder's files are those of `d6ad8f0`; the description's paragraph on this roadmap agrees clause by clause with the folder's change against the merge base `05dde72`, the counts of its opening paragraph were recomputed at this head and at the merge base and are as stated, and every supplier section the paragraph names exists and states what is used. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `d6ad8f0`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.4, "the genus-two models of `X₁(16)` and `X₁(18)`", as the description cites them | genus of `X₁(N)` from index, cusps and elliptic points, `N = 16, 18` | `N = 16`: index 96, cusps `½(8+4+4+4+8) = 14`, `g = 1 + 96/12 − 14/2 = 2`. `N = 18`: index 108, cusps `½(6+6+4+4+6+6) = 16`, `g = 1 + 9 − 8 = 2` | genus 2 both, as 6.4 and EffectiveDiophantineMethods §§3.30–3.31 say | none |
| 7.4, the new section the description names: image `⊇ Sp₄(𝔽_ℓ)` with surjective multiplier gives the full `GSp₄(𝔽_ℓ)` | `ℓ = 2, 3`; orders | `|Sp₄(𝔽_ℓ)| = ℓ⁴(ℓ²−1)(ℓ⁴−1)`: `ℓ = 2`: `16·3·15 = 720 = |S₆|`; `ℓ = 3`: `81·8·80 = 51840`. `|GSp₄| = (ℓ−1)|Sp₄|`: 720 and 103680; a subgroup containing `Sp₄` with multiplier onto `𝔽_ℓ^×` has that order | the step from 7.4 to the finiteness of the non-maximal primes holds; at `ℓ = 2` the multiplier is trivial and `GSp₄ = Sp₄` | none |

The rows for the untouched statements stand as in the previous review, of `d6ad8f0`.

No section of the README changed since `d6ad8f0`, so no supplier citation of a changed section is to be tabulated. The sections the description's paragraph names were resolved again, on main and at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | headings "Rational points of the genus-two model of `X₁(16)`" and "… `X₁(18)`" |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | "Finiteness of Selmer groups over abelian fields" |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | Hermite–Minkowski with prescribed ramification; the integral commutant at almost all primes |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | Raynaud's exponent bound |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | multiplication maps and torsion density |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | spreading out; finite-étale specialization of torsion |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | "Serre's modularity conjecture, strong form" |

- The change since `d6ad8f0`: none in the folder (`git diff --stat d6ad8f0 HEAD` on it is empty); the three files changed outside it are in DiamondsAndVStacksPartII and EllipticCurveModularity, folders of this pull request with reviews of their own.
- Pull request text, read in the live description (about 65,900 characters; the copy given to the reviewer is cut before the paragraph on this roadmap). Title "Divide the remaining large layers into sections". Opening paragraph, recomputed with `check_sections.py`: at this head 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG; on the tree of the merge base `05dde72` 9, 702, 70, 1423, 49, 1800; against `05dde72` in 91 changed READMEs one new CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one new UNRESOLVED (DiamondsAndVStacksPartII's citation of AdicSpacesPartIV §R4.10) and one new NO-NEEDS (IntegralLattices 7A): all as the description says. 91 READMEs among 108 changed files.
- The paragraph "In AdelicImagesAndModularCurves no layer is divided, and text is also rewritten. …", against the diff from `05dde72` (97 insertions, 86 deletions): `gap:` on 25 lines of the README at the base and on none at the head; §§3.30–3.31 and §7.9 cited in 6.4; the new heading 7.4, whose first sentence says it belongs to ArithmeticGaloisRepresentations Layer 7; the heading `### Supplier gaps` removed; KatoEulerSystems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianSchemesAndArithmeticModuli and NeronModelsAndSemistableAbelianVarieties named 0 times at the base and 8, 6, 6 and 7 times at the head; in `Suggested.lean` the module docstring and the docstring of `mazur_torsion` lose their sentences on the gaps, 0 declarations removed or added. The shared-folder list names the one other open pull request that changes this folder (the marking of core roadmaps), which merges cleanly with this head.
- Record: 8 layers at the merge base, 8 at the head, none removed or retitled; one heading removed (`### Supplier gaps`), one added (`### 7.4 …`).
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified. For the scope line the venues were read in the texts: `serre1972` line 38 (Inventiones math. 15, 259–331, 1972), `mazur1977` line 8 (Publ. math. IHÉS 47, 1977, pp. 33–186); `rszb2022`, `zywina2022` and `dieulefait2002` are arXiv texts.
- Library declarations opened: none new; the pins did not move since `d6ad8f0`.
- Cross-roadmap citations resolved: 11 section ids (table above), all present on main and at this head.
- Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses sorry` warnings, no other warning, no error.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4, which says where it belongs). Nothing new is shared. No id this README cites is dropped by an open pull request. The ids that two open pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are in other folders of the pull request; this README cites none of them.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

Scope: mainstream mathematics — Serre, Invent. Math. 15 (1972) and Mazur, Publ. Math. IHÉS 47 (1977), venues read in the journal scans; Rouse–Sutherland–Zureick-Brown, Forum Math. Sigma 10 (2022) and Dieulefait, Experiment. Math. 11 (2002), venues as the README gives them, arXiv texts read. No cited author is the pull request author.

The scope check was made in full, since no earlier report carries the line. Field: Galois representations of elliptic curves and abelian surfaces, and modular curves. Published mathematics: the headline targets (the open image theorem, Mazur's torsion theorem, the classification of `ℓ`-adic images) are carried by the four refereed sources of the line; Zywina's *Explicit open images* is an arXiv preprint and stands beside them. Personal mathematics: the pull request's author is named among the authors of no cited paper; the LMFDB knowls the README quotes are a collaboration's documentation and carry labels and conventions, no headline target. Importance and fit: the targets are used by the modularity and isogeny literature the README cites (Khare–Wintenberger, Invent. Math. 178), and all 45 declarations of `Suggested.lean` elaborate against the pinned Mathlib and Tau Ceti, so the lowest rung stands on what is formalised.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list, a target of 7.4, was read in Dieulefait 2002, §2.1 only, which states it without proof.
- The venues of Rouse–Sutherland–Zureick-Brown and of Dieulefait were not read on the publishers' pages; the texts at hand are their arXiv versions.

Automatic checks set aside as false positives: the listing of names found nowhere reports eighteen dotted names such as `ec.complex_multiplication` as Lean names, which are identifiers of LMFDB knowls and columns quoted in code font, and `GL2Subgroup.dickson_projectiveImage`, which is a target of ArithmeticGaloisRepresentations cited as such, not a library declaration. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
