# Review of EffectiveClassNumbers (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, no finding remains, and the pull request's title and description agree with what it changes in this roadmap (three citation lines, no section, target or Lean declaration added or removed). There are no small corrections and no format notes. The kinds in the fingerprint-change record could not be checked; nothing is left for a human to decide.

## Previous findings

- none: the previous report, of `26b4db1`, carried no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §3.1 continuation and the simple zero (the passage the pull request re-cites to §§AL.3.6.1 and AL.3.6.3) | s → 1; multiplicative p = 2, 37; the pole of Λ(s,π×π∨) | ζ(2s−1) ≈ 1/(2(s−1)), so 1/ζ(2s−1) has derivative 2 at s=1, matching Ψ_f′(1)=2·L(Sym²f,2)/∏R_p(1); R_p(1)=1−p⁻¹ = 1/2, 36/37, nonzero; AL.3.6.1 gives simple poles at 0 and 1 | Agrees; no change. |

Rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | AutomorphicLFunctionsAndLocalFactors AL.3.6.1 | yes, at this head | yes: meromorphic continuation, simple poles of the self-pair at 0 and 1 | unitary cuspidal, number field |
| 3.1 | AutomorphicLFunctionsAndLocalFactors AL.3.6.3 | yes, at this head | yes: no zeros on Re s ≥ 1, simple poles only | finite partial function |
| 3.1 | AnalyticNumberTheoryPartI §0.23a | yes, on main | yes: Gamma remainder, the base of the strip decay | |
| 3.1 | AnalyticNumberTheoryPartI §0.33 | yes, on main | yes: zero-free strip and logarithmic bounds for ζ | |

- Incremental scope: 0 changed lines since `26b4db1`; no section, target, source or Lean declaration changed, so no seeded source locator needs rechecking (source locators newly checked: 0).
- Cross-roadmap citations resolved: the ten AL ids the supplier summary names (AL.3.2.3, AL.3.3.3, AL.3.6.1–AL.3.6.3, AL.3.9.3, AL.3.9.4, AL.4.2.1, AL.5.3.2, AL.5.4.2) each have a heading in `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` at this head; AL.3.3.3 keeps its strip-boundedness and irreducibility hypotheses.
- Automatic checks at this head: all passed (the targeted build, the dependency check, the section check, the supplier-gap check); none set aside.
- Dependency check, run again: `depcheck: 157 roadmaps, 883 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration, run again: `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` succeeds with ten `sorry` warnings and nothing else. The 17 declarations are unchanged; the earlier signature and padding checks stand. Library declarations newly opened: 0.
- Pull request text: the title "Tighten up automorphic-forms citations" and the description's items "Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used" and "Align the supplier summaries for class-number growth" describe this folder's change against main (the §3.1 proof sentence now cites §§AL.3.6.1 and AL.3.6.3 in place of AL.3; the supplier heading lists sections in place of AL.3–AL.5; one sentence adds AL.3.3.3). No layer, heading id, headline or declaration is removed and no supplier is added or dropped; the description states the merge arrangement with the other open revision that touches a shared file. `core = true` is present.
- Changes outside the folder: all lie in the folders named as the pull request's own or in its fingerprint record.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity; nothing shared beyond what the previous audit recorded. AutomorphicLFunctionsAndLocalFactors owns the archimedean realization (AL.3.3.3) and the Rankin–Selberg theory; EffectiveClassNumbers §3.1 owns the finite self-pair growth adapter. No cited id is dropped by an open pull request.

Source independence: 0 passages compared with sources (changed passages only: none). No source or locator changed; the earlier wording and reuse assessment stands, and the arrangement was not compared again because no layer changed.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the kinds in the pull request's fingerprint-change record were not checked.
- O88 remains waived and GZ86 uncertified; neither source is touched by this change.

## Source issues

- none

## For the human reviewers

- none
