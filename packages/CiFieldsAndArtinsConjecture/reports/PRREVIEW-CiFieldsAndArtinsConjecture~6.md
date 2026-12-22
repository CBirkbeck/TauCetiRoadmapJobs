# Review of CiFieldsAndArtinsConjecture (pull request #7234 at a2d48cc)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the four lines changed in the folder since `d21e07f`: the first step of §1.3 no longer narrates how the text was written, which repairs the previous format note, and the description now describes the head, which repairs the previous small correction. No statement changed; there are no small corrections and no format notes. The humans are asked about the unsourced "for systems" forms, the sources that could not be read, and the dependency on a roadmap that is still an open pull request.

## Previous findings

- none: the previous report, of `d21e07f`, had no finding.
- Its small correction C01 (description out of date on GaloisCharacterizationOfPadicallyClosedFields, the fingerprint record and the `core` key) — repaired: the description says that roadmap "is on main and merged into this branch", names `goals/fingerprint-changes/AxKochenErshov-16a982cb.toml` and `core = true`.
- Its format note N01 (§1.3) — repaired: line 217 reads "This step is Lang 1952, p.384, cited by its locator alone; Greenberg's Note 1 gives no more than the reference."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 Lang's theorem for `Frac W(k)`, first step (the changed sentence; the statement itself is unchanged) | `d = 1, n = 2`: `px + py`; `d = 2, n = 3`: `x² + py² + p²z²` over `W(𝔽̄_p)`; control `ℚ_p`, `x² − uy² − pz² + upw²` | linear: zero `(1, −1)`, unit coordinate; quadric: `(p·i, 0, 1)` with `i² = −1` in `W(k)`, value `−p² + p² = 0`, unit coordinate `z`; control: anisotropic, residue field not closed | sound; the unit coordinate is what §1.1 lifts; hypothesis `k` algebraically closed needed | none |

The rows for the untouched statements stand as in the previous review, of `d21e07f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | QuadraticFormInvariantsPartII §5.5 | yes | yes | every algebraic extension of a `C_i` field is `C_i`, finite or not |
| 1.3 (Check) | AxKochenErshov §5.5 | yes | yes | `𝕎 k` complete DVR with uniformizer `p`, residue field `k`; unchanged by this pull request's edit of AxKochenErshov §3.1 |

- Change read: `git diff d21e07f a2d48cc` on the folder is two lines of `README.md` replaced by two (§1.3, first step); `Suggested.lean` and `metadata.toml` are identical to the head read before.
- Source locator: Greenberg 1966, Note 1, printed p.62, was read at its locator in the earlier reviews (it reduces to the complete unramified case and refers to Lang 1952, p.384); the reworded sentence says exactly that. Lang 1952 itself was not read.
- Outside the folder: since `d21e07f` the pull request also changes `TauCetiRoadmap/AxKochenErshov/README.md` (§3.1 route), `TauCetiRoadmap/PadicallyClosedFields/README.md` (§§1.3, 1.5, Layer 2) and its own fingerprint record; none of these sections is cited by this roadmap (it cites AxKochenErshov §§0.2, 5.3, 5.5, 6.1 and PadicallyClosedFields §3.3). Against main, nothing outside the pull request's own three folders and its record.
- Description read against the head: every sentence about this folder and the two consumer READMEs holds (the §3.1 reversed polynomial, the `ℚ_3`, `ℚ_27` Check, "cited by its locator alone").
- Dependency check: `depcheck: 80 roadmaps, 293 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; GeometricMotivicIntegration §1.1 is read at the head of the open pull request that adds that roadmap. The check of signs on citations: `0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read PadicallyClosedFields, GaloisCharacterizationOfPadicallyClosedFields, AxKochenErshov, LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII; `C_i` fields for single forms, Lang–Nagata, algebraic extensions, Tsen–Lang: owner QuadraticFormInvariantsPartII Layer 5, cited; Greenberg's theorem: owner GeometricMotivicIntegration §1.1, cited; nothing else shared, and no open pull request drops an id this roadmap cites.

Source independence: changed passages only: 1 passage (the reworded sentence of §1.3) compared with 1 source (Greenberg 1966, Note 1), none shared; the previous comparison stands (largest share Greenberg, about 8 of about 30 locators; contents independent). Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read.

Research link: the headline targets are Ax–Kochen 1965 (Artin's conjecture for almost all `p`, lifting), Ax–Kochen 1966 (computable exceptional set), Greenberg 1966 (`k((t))`, read) and Lang 1952 with Nagata 1957 (Tsen–Lang); rests on the README's references and on Greenberg's text.

Scope: mainstream mathematics — Greenberg, Publ. Math. IHÉS 31 (1966), read on Numdam; Ax–Kochen, Amer. J. Math. 87 (1965) and Ann. of Math. 83 (1966), DOIs resolve to JSTOR; Fried–Jarden and Serre, Springer, paywalled. No cited work is the pull request author's; Mathlib has Chevalley–Warning, `Padic`, `WittVector`.

## Filed text

Filed text: none found.

## Not verifiable

- As in the previous reviews, nothing new: Ax–Kochen I and III (JSTOR only), Fried–Jarden §21.2 and Serre (Springer, paywalled), Lang 1952, Nagata 1957, Terjanian 1966 (no legal copy found). No locator changed at this head.

Automatic checks set aside as false positives: the scan of backticked names reports `IsCi.of_trdeg` in the supplier contracts as a name `Suggested.lean` does not declare; it is QuadraticFormInvariantsPartII's declaration, cited there as that roadmap's.

## Source issues

- none

## For the human reviewers

- The description says the "for systems" forms of §§0.3, 0.4 and 1.2 (several degrees) are the author's adaptations of Fried–Jarden Prop. 21.2.12 and Greenberg Thm. 2; no locator states them. The variable counts were recomputed in an earlier review and hold.
- Not tested: Fried–Jarden §21.2, Serre and both Ax–Kochen papers could not be read; wording and arrangement were compared with Greenberg 1966 only, the source with the largest share.
- This roadmap depends on GeometricMotivicIntegration §1.1, which exists only in another author's open pull request (#7175); the citation resolves at that head, and this pull request should merge after it.
- Tsen's `C_1` statement stands in SchemeAndStackFoundations §2.16 and, as a case, in QuadraticFormInvariantsPartII §5.6; §0.4 here adds the systems form and names both (`TauCetiRoadmap/CiFieldsAndArtinsConjecture/README.md` lines 147–149).
