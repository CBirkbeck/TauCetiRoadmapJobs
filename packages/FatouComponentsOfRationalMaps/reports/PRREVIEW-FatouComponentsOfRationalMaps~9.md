# Review of FatouComponentsOfRationalMaps (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines the folder gained since `cc81feb`: two generated files, `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so no section, target, source or Lean statement changed. The previous review had no finding to repair, the pull request's text still describes this folder's change correctly (two small corrections, in §0.1 and in a Check of §5.1), and the dependency check, the section check and the elaboration pass. Accepted, with no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `cc81feb` had no finding, small correction or format note to repair.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.1 Koenigs linearization (the statement the two new generated files cite): for `0 < |λ| < 1` or `|λ| > 1` a coordinate with `φ∘g = λφ`, unique up to a constant; limit `g^[n](z)/λⁿ` for `0 < |λ| < 1` | `g = λz`; `g = z/(2 − z)`, `λ = 1/2`; `g = z²` (`λ = 0`) | `g^[n](z)/λⁿ = z`, `φ = id`; `φ = z/(1 − z)`: `φ(g(z)) = z/(2 − 2z) = φ(z)/2`; `z²` is 2-to-1 near `0`, no injective `φ` with `φ∘g` linear | holds; the excluded case `λ = 0` fails as the Check says | none |
| §4.1 against the generated status text ("local statement proved; global extension and parameters remain") | README §4.1, three items | item 1 is the local statement; items 2 (basin) and 3 (parameters) are the two the status names as remaining; the pinned Tau Ceti has no Koenigs declaration, so §4.1 owes no `*In Tau Ceti:*` line at this pin | consistent | none |
| §0.1, `∑_z (e_f(z) − 1) = 2d − 2` (the pull request's own change, untouched since `cc81feb`) | `z^d`; `d = 1` | `2(d − 1) = 2d − 2`; `0 = 0`; `ramificationDegree_eq_two_mul_degree_sub_two` in `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`, `FiniteHolomorphicMap.ofMDifferentiable` in `TauCeti/Analysis/Complex/RiemannSurface/Degree.lean` | holds; both present at the pin | none |
| Description: row of this roadmap (`#7223`, 0 blocking, 2 small); "(in 22 files)"; "Six Lean files change" | diff of the pull request against its merge base `4d6c8b4` | this folder: 1 file, 11 insertions, 4 deletions, two passages; 22 files under `TauCetiRoadmap/`; 6 `Suggested.lean` files, this folder's not among them; 0 headings, layers or declarations removed or added here | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `cc81feb`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §§0.18, 0.19, 0.21, 0.31, 0.33, 2.18, 2.23a, 2.28a | yes | yes | no changed section adds a citation; headings §0.31 and §2.23a opened again on this head |

- Change since `cc81feb`: `STATUS.md` (34 lines) and `PROGRESS.md` (12 lines), both byte-identical to `main`'s copies; `README.md`, `Suggested.lean` and `metadata.toml` (`core = true`) unchanged. The two files are `main`'s generated text, not the pull request's.
- Source locators checked against the text: none; no passage with a locator changed, and no target of the seeded sample falls in a changed passage.
- Library declarations opened at the Tau Ceti pin: 2 (`ramificationDegree_eq_two_mul_degree_sub_two`, `FiniteHolomorphicMap.ofMDifferentiable`); searched for Koenigs declarations: none at the pin.
- Fingerprint record: §0.1 `strengthened` and §5.1 `editorial`, as in the previous review; both kinds are right and are read as recorded.
- Dependency check: `depcheck: 159 roadmaps, 1042 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings, no other message and no error.
- Pull request text: the title, this roadmap's row, the counts of files and the closing sentences on ids were read against this head; none is contradicted for this folder, and the folder has no change they leave unstated. Another open pull request that touches this folder merges cleanly with this head.
- Filed text: none found.

Overlap check: read QuasiconformalDeformationsOfRationalMaps, PlanarQuasiconformalMaps, ConformalMapping and the listing for BlochLandauAndSchottky; nothing shared beyond what the earlier reviews recorded (the multiset of critical points is ArithmeticDynamics §0.31's, the count `2d − 2` is Tau Ceti's theorem, both cited; the rotation number of a Siegel disc is owned here).

Source independence: changed passages only — the change is two generated files that cite no source, so no passage was compared; largest share Milnor, *Dynamics in One Complex Variable*; contents not compared again, because no layer is added, removed or reordered.

Research link: Layers 3 and 5 supply the classification of periodic Fatou components and Baker's lemma that McMullen–Sullivan (1998) and Zakeri (2002) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes; this rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's "repaired after review, not re-reviewed" for this roadmap's state when #7223 merged: the review history of #7223 was not read.
- The seeded sample of source locators: none falls in a changed passage, and no source text was opened this round.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders listed `goals/GRH-items.md` and `goals/LMFDB-items.md`; both differ from the merge base only in generated fingerprint lines of roadmaps this pull request does not touch, and both are identical to the files on `main` now (`main` regenerated them after the merge base), so merging changes neither.

## Source issues

- none

## For the human reviewers

- none
