# Review of AutomorphicCongruences (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain in this unchanged-folder re-review. The current title and description accurately describe the five citation edits. One small correction and one format note concern inherited text for a separate pull request; neither blocks this revision. No question remains for human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/AutomorphicCongruences/README.md`, supplier contracts, retains nineteen unsupplied contracts

The nineteen “must provide” entries are identical to those on the merge base. For example, §§2.4 and 2.12, lines 679 and 850, still cite the two PadicFamilies gaps for mod-p nonvanishing instead of supplier sections. In a separate pull request, state each missing contract in its supplier at the end of the named layer and cite it, or state it here when special to this roadmap. This revision does not introduce these gaps.

## N01 — Untouched text: `TauCetiRoadmap/AutomorphicCongruences/README.md`, §3.5, omits §5.9 from its prerequisite list

The hypothesis paragraph, line 1212, uses PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line, line 1224, lists §§5.5 and 5.8. A separate correction would add §5.9 or clarify that its removal from Hom is used only in §3.7.

## Previous findings

The previous review of `26b4db1` had no R-numbered findings.

- C01 — not repaired: the nineteen supplier contracts and the gap citations at lines 679 and 850 are unchanged; retained as a nonblocking correction concerning inherited text.
- N01 — not repaired: §3.5 still cites §§5.8–5.9 in its paragraph but §§5.5 and 5.8 in its *Needs:* line; retained as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AutomorphicLFunctionsAndLocalFactors §AL.3.2.3, cited by the revised prerequisite lists | Unramified GL₂×GL₂, q=3, s=1, roots (i,−i) for each input | Products −1,1,1,−1; denominator (1−1/3)²(1+1/3)²=64/81; L=81/64; ζ₃(2)²=(9/8)²=81/64 | Equal; every denominator is nonzero | none |

The other rows for untouched statements stand as in the previous review of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§2.4 and 2.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes | yes | Whittaker realization and opposite characters; identical at head and main |
| §§2.4 and 2.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1 | yes | yes | unequal- and equal-rank local integrals; identical at head and main |
| §§2.4 and 2.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.2 | yes | yes | convergence and continuity; identical at head and main |
| §§2.4 and 2.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local factors, including the unramified product; identical at head and main |

- Change checked: 0 lines since `26b4db1`; against the merge base, five citation replacements, all headings preserved, no Lean change or supplier addition/removal, and no unauthorized outside path among 36 changed files.
- PR text checked: “Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used by each proof” describes all five replacements of Layer AL.3 by §§AL.3.1.2, AL.3.2.1–AL.3.2.3. The title describes a revision; no removed target or renumbering is concealed. The merge-order paragraph names #4629, the conflicting overlap; #6810 merges cleanly according to the unchanged overlap evidence.
- Source sample: 0 newly checked locators; none of the fifteen seeded targets lies in a passage changed since the previous review. Library declarations opened: 0; none is added or changed.
- Supplier citations: the four narrowed sections were opened and compared with main; their statements agree with the named uses. Other citation checks stand from the review of this same head.
- Automatic checks: the worker reports every check passed, including the targeted build, dependency check, section check and supplier-gap check; nineteen gaps are inherited, none new. No failed check was set aside.
- Dependency rerun: `depcheck: 160 roadmaps, 867 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section rerun: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean` exited 0 without diagnostics. It contains no declarations; signature and one-tactic probes have no targets. Metadata retains `topic = "math.NT"` and `core = true`.
- Filed text: none found.

Overlap check: unchanged since the previous review of the same head, which read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII and BeilinsonFlach; the Eisenstein-congruence divisibilities and universal zeta morphism belong here, general Beilinson–Flach classes to BeilinsonFlach. No ownership change is introduced.

Source independence: changed passages only; 0 passages compared with 0 sources because the incremental diff is empty. Largest share remains FW, 44 of 178 linked locators, as recorded in the previous review; arrangement comparison not repeated because no layer changed.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Number theory (Iwasawa main conjectures for GL₂): Skinner–Urban, Invent. Math. 195 (2014); Kato, Astérisque 295 (2004); Wan, Forum Math. Sigma 3 (2015), as the README gives them; venues not re-verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; the classifications in the pull request's fingerprint-change record were not verified.
## Source issues

- none

## For the human reviewers

- none
