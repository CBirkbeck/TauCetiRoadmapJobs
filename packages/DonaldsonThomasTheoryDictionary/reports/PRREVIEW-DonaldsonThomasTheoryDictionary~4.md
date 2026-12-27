# Review of DonaldsonThomasTheoryDictionary (pull request #6898 at 3b35981)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding in this incremental review of the unchanged folder. The previous description omission and deferred merge-order point are repaired; three small corrections and one carried format note remain. The two ownership questions from the previous review remain for human reviewers.

## Deferred findings

- D01 — resolved: the generated merge-order block now lists #6482 and #2450 before #6898.

## C01 — The conflict paragraphs no longer agree with the recorded shared-folder order

The paragraph about #7182 says “no order is fixed between them”, and both conflict paragraphs leave the second merger undecided. The description's `merge-order` block now orders this pull request before #7182 and #8113 for SchemeAndStackFoundations. Replace those sentences with: “In the recorded shared-folder order this pull request merges first; #7182 and #8113 respectively renumber their conflicting additions and citations when rebasing.” The collisions themselves are correctly described: §1.33 is good moduli spaces here versus tensor products in #7182; §5.14 is Segre classes here versus dilatations in #8113.

## C02 — The validation paragraph omits the fingerprint-change record from its file scope

The description says “no path changes outside this roadmap's folder and the three supplier folders above”. The diff also adds `goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml`, recording eleven editorial transitions. Replace the quoted clause with “no other paths change except the fingerprint-change record in goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml”. This is an authorised record, not an unrelated repository change.

## C03 — The metadata does not mark this geometry roadmap as core

`TauCetiRoadmap/DonaldsonThomasTheoryDictionary/metadata.toml`, line 1, contains only `topic = "math.AG"`. Add `core = true` so that workers selecting core mathematics include this roadmap, as required by the repository's “Filing a roadmap” rule.

## N01 — One unwrapped line remains in 5.4

In `TauCetiRoadmap/DonaldsonThomasTheoryDictionary/README.md`, line 1191, the sentences on tilt and Gieseker stability share a long line. Rewrap it with the surrounding bullet.

## Previous findings

- C01 — repaired: the generated merge-order block lists #6482 and #2450 before this pull request; D01 is resolved.
- C02 — repaired: the supplier-additions paragraph now names SchemeAndStackFoundations §5.14, its Segre-class statement, its placement in Layer 5 and its use by 0.2.
- N01 — not repaired: the Semistable loci bullet in 5.4 still joins the tilt and Gieseker sentences on line 1191; carried as N01.

## Verified sound

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| Affine splitting in 2.1, named in the description and stated by `sSections_map_eq_span_idempotents` | K algebraically closed, characteristic zero; A = K[x], I = (x²); also A = K×K, I = 0 | Polynomial case: d(a+bx+cx²+ex³) = (b+2cx)dx modulo x²; kernel K⊕Kx³ reduces to K. Product case: Ω = 0, image K². | Polynomial case: idempotents of K are 0,1, spanning K. Product case: (0,0),(1,0),(0,1),(1,1) span K². | equal in both cases | none |

Rows for untouched statements stand as in the previous review, of `5bc8f57`.

- Changes: 0 folder lines and 0 pin changes since `5bc8f57`; no new source or target. The title, summary block and description were compared with the head and the merge-base diff.
- Sources: 0 locators reopened; the seeded sample falls entirely in settled text. Library: `Mathlib/RingTheory/Kaehler/Basic.lean`, lines 149 and 227, defines the differential module and universal derivation used in the computed row.
- Signatures: both declarations were checked with `#check @name` on a scratch copy; all field, algebraic-closure and characteristic-zero binders match 2.1. Direct elaboration and the targeted Lake build pass, with `sorry` the only warning.
- Dependencies: `depcheck: 179 roadmaps, 1073 edges, 0 problem(s)`. Six supplier sections named by the description were located at the open heads: QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1, 7.4 and MinimalModelProgramDictionary §7.3.
- Automatic checks: the worker reports no targeted-build, dependency, section or supplier-gap failure. The sole outside-folder classification is addressed below. Fresh section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Its supplier-head note names QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4) and MinimalModelProgramDictionary (#6482 at 392e33b).
- Diff scope: only the four named roadmap folders and their fingerprint-change record differ from the merge base; changes inherited through the main-branch merge are not additional PR edits. No fingerprint transition belongs to this folder.
- Filed text: none found.

Overlap check: the previous scope comparison of WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII and GeometricMotivicIntegration stands unchanged. Tilts and slicings belong to BridgelandStability; the intrinsic normal cone to VirtualFundamentalClass; pure-sheaf Gieseker and threefold tilt stability are planned here. Rechecked the two supplier-id collisions at the open heads: SchemeAndStackFoundations §1.33 with #7182 and §5.14 with #8113; the second to merge renumbers its addition and citations (C01).

Source independence: changed passages only; 0 changed mathematical passages and 0 new comparisons. No layer was added, removed or reordered since `5bc8f57`; the previous result stands: 12 passages compared with 9 sources, none shared; largest share KS08, 41 of 369 locators; contents compared with KS08: independent.

Research link: The definitions are those in which Joyce–Song (2008) and Kontsevich–Soibelman (2008) state generalised and motivic DT invariants, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, and Joyce (2021) vertex-algebra wall-crossing; from the README's sources, read at the sampled locators.

Scope: mainstream mathematics — headlines stated in Behrend, Ann. of Math. 170 (2009); Joyce, J. Differential Geom. 101 (2015); Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015); Bayer–Macrì–Toda, J. Algebraic Geom. 23 (2014); Feyzbakhsh–Thomas, Duke Math. J. 173 (2024); each venue verified on Crossref by DOI.

## Not verifiable

- No new source verification was required; the unchanged sources and mathematical targets retain the previous review's coverage.

Automatic checks set aside as false positives: the rule excluding unrelated changes flags SchemeAndStackFoundations because its added §1.33 precedes §1.34, but that roadmap is expressly included in this pull request’s authorised scope; the placement of its addition belongs to its separate review.

## Source issues

- none

## For the human reviewers

- Scope boundary: WeakStabilityConditions, on main, lines 448–450 of its README, leaves Gieseker stability to a planned SemistableSheaves and tilt stability to a planned GeometricStabilityConditions; this roadmap owns both (5.1, 5.2). The two ownership sentences are not aligned.
- Gieseker stability is stated twice at different generality: MinimalModelProgramDictionary §7.3 (#6482, torsion-free sheaves on normal projective varieties) and 5.1 here (pure sheaves on projective schemes), linked by an agreement Check. Whether that is one owner or two is yours to decide.
