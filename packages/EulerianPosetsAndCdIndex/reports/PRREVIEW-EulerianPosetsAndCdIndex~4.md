# Review of EulerianPosetsAndCdIndex (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `abb8baf`. Accepted: the small correction and the format note of the previous review are both repaired, the three citations that now point at LabelledPosetsAndRankSelection and IncidenceAlgebrasAndBinomialPosets resolve to sections that state what is said of them, and the locator added to 3.5 was read in the source. There are no findings, no small corrections and no format notes. The single-textbook basis and two licence points are left to the human reviewers, as before.

## Previous findings

- C01 — repaired: the Layer 2 Dependencies read "Layer 1 (1.1, for 2.1–2.3, 2.5 and 2.6)"; the Mathlib list gives the grading names to 1.2 and adds `affineSpan`, `AffineSubspace.direction` for 3.5; the convention reads "Section 1.2 and Layers 2 and 3 add …".
- N01 — repaired: 3.5 now ends "(… `AffineSubspace.direction`) ([EC1, Thm. 3.17.2])".

The previous review had no finding (R).

## Citations of other roadmaps in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 Flag vectors | LabelledPosetsAndRankSelection §3.1 | yes, in this pull request ("3.1 Rank-selected subposets and the subset transform") | yes: its first bullet proves that `α(S)` is the number of maximal chains of `P_S` for `S ⊆ {0, …, n}` | a pointer in prose, on no `*Needs:*` line; that section's own needs line cites this §§1.1–1.2, so the supply runs one way |
| Scope and ownership | IncidenceAlgebrasAndBinomialPosets §2.2 | yes, in this pull request ("2.2 Stanley's zeta polynomial") | yes: defines `Z(P, x)` for an arbitrary finite poset and compares it with the pair polynomial of this §1.1 for bounded `P` | its Scope leaves chain counts, the pair polynomial, Eulerian and simplicial posets and flag vectors to this roadmap |
| Scope and ownership | LabelledPosetsAndRankSelection §3.1; Layers 1–2 | yes | yes: §3.1 defines `P_S`; Layers 1–2 are labelled posets and `(P, γ)`-partitions with their generating functions | its Scope leaves the definitions of the flag vectors to this §§1.1–1.2 |
| Scope and ownership | SymmetricFunctions Layer 5 | yes ("Layer 5: quasisymmetric and noncommutative symmetric functions") | yes | unchanged claim, reworded |

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 3.5 affine dimension `F_n − 1`, now with [EC1, Thm. 3.17.2] | `n = 1, 2, 3`; the source at the locator | `n = 1`: one vector, `0 = 1 − 1`. `n = 2`: only `(1, 1)`, `0`. `n = 3`: `α = (1, m, m, 2m)`, `β = (1, m−1, m−1, 1)`, a line: `1 = 2 − 1`; linear span `2` | holds; the theorem states `dim G_n = F_n − 1` for the affine span `G_n` | none |
| 1.2 pointer to LabelledPosetsAndRankSelection §3.1 | `B_3`, `S = {1,2}`; 3-chain, `S = {1}`; 2-chain, `S = {2}` | `B_3`: 6 chains with grade set `S`, 6 maximal chains of `P_S`. 3-chain: `1`, `1`. 2-chain: `α = 0` but `P_S = ∅` has one maximal chain; §3.1 restricts to `S ⊆ {0,…,n}` | the two descriptions agree on the stated range | none |
| Scope: Stanley's `Z(P, x)` at IncidenceAlgebrasAndBinomialPosets §2.2 | `P` a point; 3-chain | point: `Z(P, x) = 1`, pair polynomial of `P̂` is `x + (x choose 2)`, value `3` at `2`: different objects. Bounded 3-chain: `Z(2) = 3 = Z(0̂,1̂;2)` | ownership split is consistent with 1.1 | none |
| 3.4 (cited by 3.5; headline) | `n = 3` | `(1,1,1,1)`, `(1,2,2,1)` independent: `2 = F_3` | holds | none |

The rows for the untouched statements stand as in the previous review, of `abb8baf`.

- Source locators checked against the text: 2. EC1 Thm. 3.17.2 (EC1 line 16992, with `G_n` defined at 16978–16980) gives both dimensions; EC1 §3.13 with (3.52)–(3.53) (EC1 lines 15837–15854) defines `α` by maximal chains of `P_S`, the description 1.2 hands to LabelledPosetsAndRankSelection §3.1. The seeded sample falls in the changed text only at 1.2 and 3.5.
- Library declarations opened at the pin: `affineSpan` and `AffineSubspace.direction`, both in `Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean`, as the new contract line says.
- Cross-roadmap citations resolved: 4 (table above). No mention of the former name PPartitionsAndBinomialPosets remains anywhere under `TauCetiRoadmap/`.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else; the file is unchanged since `abb8baf`, so the one-tactic probe and the binder comparison of the earlier reviews stand.
- `metadata.toml` gains `core = true`; the roadmap is combinatorics, so the key is right.
- The record file `goals/fingerprint-changes/EnumerativeCombinatorics.toml` classifies Layers 1–3 of this roadmap as strengthened (each gains sections) and the remaining sections as editorial; the repository's fingerprint check reports no problem with the record files, and the classification agrees with the change.
- The pull request's text on this folder ("§1.2 (flag vectors), §§2.5, 2.6, 3.5"; "No section is removed or renumbered") agrees with the head.

Overlap check: read LabelledPosetsAndRankSelection, IncidenceAlgebrasAndBinomialPosets and SymmetricFunctions of this pull request for the changed citations; nothing shared (flag-vector definitions, chain counts, the pair zeta polynomial, Eulerian and simplicial posets owned here; rank-selected subposets by LabelledPosetsAndRankSelection; Stanley's `Z(P, x)` by IncidenceAlgebrasAndBinomialPosets). MobiusFunctionsOfLattices, PeckOrdersAndGaussianUnimodality, SymmetricChainDecompositions, CombinatorialConvexPolytopes and DifferentialPosets stand as read in the previous review; no other open pull request changes this folder.

Source independence: changed passages only: 2 passages (the pointer sentence of 1.2, the statement of 3.5) compared with 1 source (EC1), none shared; largest share EC1, every locator of the README (one more than at `abb8baf`, the one added to 3.5); contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headlines are the generalized Dehn–Sommerville relations and the dimension theorem of Bayer and Billera (1985), the cd-index of Bayer and Klapper (1991) with Stanley's proof (1994), and Stanley's toric h-vector; nonnegativity of the cd-index (Stanley, Karu) is named as the continuation. Rests on the README's References and Scope.

Scope: mainstream mathematics — combinatorics; headlines in Stanley, *Enumerative Combinatorics* 1, 2nd ed. (Cambridge University Press, 2012; author's version read, publisher as the README gives it), whose bibliography confirms Bayer–Billera, Invent. Math. 79 (1985) and Bayer–Klapper, Discrete Comput. Geom. 6 (1991); no source is the pull request author's; lowest rung is Mathlib's incidence algebra.

## Not verifiable

- Agreement of the numbering of the author's version of 2011 with the printed 2012 edition: only the author's version was read.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the record file under `goals/fingerprint-changes/`; the repository's own rules require that file in the same pull request whenever a section of a roadmap on main changes, so it is part of the change and not a stray edit.

## Source issues

- none

## For the human reviewers

- **Scope.** The roadmap rests on one textbook (Stanley, EC1, Chapter 3); the three research articles in the References are cited from it, not read.
- **Licence.** The EC1 text read is the author's version from the author's page at MIT, in the copy held from the earlier reviews.
- **Licence.** The pull request's description says its roadmaps were written from the book and from AxiomMath/EnumerativeCombinatorics (Apache-2.0). This folder's change adds no Lean declaration and names no file of that repository.
