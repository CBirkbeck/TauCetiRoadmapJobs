# Review of IntegralIwasawaTheory (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `b8ec3cd` (0 lines), so this round read the pull request's title and description against the head. Both agree with it: the pull request revises 20 roadmaps on main, this one by 8 lines in §7.1, the Dependencies of Layer 7 and one supplier-contract paragraph, replacing the retired LocalFieldsRamification citations with six Tau Ceti declarations, and it adds no target and no statement. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `b8ec3cd`, had no finding (no R01, R02, …), no small correction and no format note; there is nothing to carry.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 (the passage the pull request changes): `O_{E_a}=O[ζ_{p^a}]` from the named Eisenstein declarations | E=ℚ_5, a=1; E=ℚ_2, a=2; E=ℚ_2, a=1 | p=5: Φ_5(X+1)=X⁴+5X³+10X²+10X+5, Eisenstein, e=4=φ(5). p=2, a=2: Φ_4(X+1)=X²+2X+2, e=2. p=2, a=1: π_1=−2, e=1, basis {1} | `isTotallyRamified_of_eisenstein_adjoin_eq_top`, then `IsTotallyRamified.integralPowerBasis`, give the powers of π_a; ζ=1+π_a | none |
| §7.1: relative basis `1,ζ_{p^{a+1}},…,ζ_{p^{a+1}}^{p−1}` | p=2, a=1; p=5, a=1 | π_{a+1} is a root of (1+X)^p−1−π_a. p=2: X²+2X+2 (π_1=−2). p=5: constant −π_1 of valuation 1, middle coefficients 5,10,10,5 of valuation 4 over E_1, degree 5 | Eisenstein over O_{E_a} in both; same two declarations over K=E_a | none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | PadicMeasuresIwasawaAlgebras §§2.2, 2.4 | yes, on main (`### 2.2 Translation, dilation, φ and ψ on power series`, `### 2.4 Root-of-unity averaging and residue projections`) | yes | unchanged since `b8ec3cd` |
| §7.1 | PadicMeasuresIwasawaAlgebras §4.3 | yes (`### 4.3 Weierstrass theory of O⟦T⟧`) | yes | unchanged |
| §7.1 | LocalGaloisGroups Layer 0 | yes, completed roadmap (`## Layer 0: the arithmetic carrier and intrinsic invariants`) | yes | the only roadmap cited for the tower |
| Layer 7 Dependencies | LocalGaloisGroups Layer 0 | yes | yes | as above |
| Layer 7 Dependencies | ProfiniteArithmetic §1.3 | yes, completed roadmap (`### 1.3 The ℤ_ℓ-power on a pro-ℓ group`) | yes | unchanged |
| Layer 7 Dependencies | PadicMeasuresIwasawaAlgebras §§1–5 | yes | yes | unchanged |
| Supplier contract "Local tower and p-adic powers" | LocalGaloisGroups Layer 0; ProfiniteArithmetic §1.3 | yes | yes | no citation of LocalFieldsRamification remains in the README |

- Source locators checked against the text: 0. The folder has no changed passage since `b8ec3cd`, so none of the seeded sample falls in one; the passages the pull request changes carry no source locator.
- Library declarations opened at the pin: 6, all present (`TauCeti.normalizedValuation` in `TauCeti/NumberTheory/LocalField/NormalizedValuation.lean`; `TauCeti.IsUnramified` in `.../LocalField/Unramified/Basic.lean`; `TauCeti.frobeniusAlgEquiv` in `.../LocalField/ResidueCorrespondence.lean`; `TauCeti.IsTotallyRamified.isEisensteinAt_minpoly` and `TauCeti.isTotallyRamified_of_eisenstein_adjoin_eq_top` in `.../LocalField/Eisenstein/TotallyRamified.lean`; `TauCeti.IsTotallyRamified.integralPowerBasis` in `.../LocalField/Monogenic.lean`).
- Cross-roadmap citations resolved: 7 (table above), against main and the completed roadmaps.
- Record: against the merge base the folder changes 8 lines of `README.md` (4 insertions, 4 deletions); no layer, heading or Lean declaration is removed, added or retitled (13 layers on both sides). `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 38 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 16 warnings, all `declaration uses sorry`, no error. The worker's automatic checks all passed on this head.
- Pull request text, read against the head: the title ("stale citations in the Kato Euler-system dependencies") and each sentence of the description that the head can confirm hold. The change touches exactly 20 roadmap READMEs and nothing else; no generated goal list is in the change, as the description says; the FiniteFlatGroupsAndIntegralPadicHodgeTheory example (§R07.4.3 on RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1–4a.2) and the removed duplicate paragraph on PadicHodgeTheory §8.4 are in the diff; no added line cites LocalFieldsRamification; for this folder no target, heading or declaration is added. The counts of held goal items (52 to 17, 50 out and one in) describe a generated list outside this folder and were not recomputed.
- Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared in the passages the pull request changes. Of the four other open pull requests that touch this pull request's files, three merge cleanly with it; the fourth conflicts only in two READMEs of other roadmaps, which this pull request's own change does not touch.

Source independence: changed passages only; 0 passages changed since `b8ec3cd`, and the 3 passages the pull request changes name library declarations and suppliers, with no source wording (compared with 0 sources); arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap states integral cyclotomic Iwasawa theory (Ferrero–Washington, Sinnott's index, Coleman interpolation, the Mazur–Wiles and Wiles formulations of the main conjecture) as in Sharifi's lecture notes, Rodrigues Jacinto–Williams, Neukirch–Schmidt–Wingberg and Kurihara; this rests on the README's own source list.

## Not verifiable

- Untouched text, §7.1: the Sharifi locators (Proposition 5.4.6, Theorem 5.4.9, Definition 5.4.12, Corollary 5.4.13, pp. 144–147) are given for the 189-page version the References name; the copy available is a 184-page version in which Coleman theory is §5.5, so the numbering of the cited version could not be read (as in the previous reviews).
- The description's counts of held goal items (52 to 17; 50 items out of the closure, one in): they are read off a generated goal specification that is not part of this folder or of the change.

Automatic checks set aside as false positives: run without the list of the pull request's own folders, the check for changes outside the roadmap folder reports the 19 other roadmap READMEs this pull request revises as changes that are not supplier additions; they are the pull request's own folders, each with its own review, and no change outside them exists.

## Source issues

- none

## For the human reviewers

- none
