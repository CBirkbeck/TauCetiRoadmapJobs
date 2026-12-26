# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The folder is unchanged since the accepted review of `763f0c6`; this round read the pull request's title and description against the head, and they describe what the pull request does to this roadmap: it narrows citations of `AutomorphicLFunctionsAndLocalFactors` to the sections used, removing no section, declaration or supplier. The two earlier source questions and the note for the human reviewers stand.

## Questions for the author

- The earlier questions remain unchanged: the additive-character conjugation in §3.8's third comparison (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a. Neither passage changed.

## Previous findings

The review of `763f0c6` had no findings, small corrections or format notes to repair.

## Verified sound

No statement of the folder changed since `763f0c6`. The row below computes a statement that the pull request's narrowed citations rest on (§AL.3.3.11, cited in the supplier contracts for finite-place tempered genericity).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AutomorphicLFunctionsAndLocalFactors §AL.3.3.11, pole bound `Re(s)=h−(a+a′)/2≤−|a−a′|/2` | St×St on GL₂ (a=a′=2, h=1,2); St×1 (a=2, a′=1, h=1) | h−2 gives −1 and 0, bound 0; 1−3/2=−1/2, bound −1/2; the section's Check lists poles on Re 0, −1 and on −1/2 | Formula, bound and Check agree; open half-plane sharp | none |

The rows for untouched statements stand as in the previous review, of `763f0c6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From AutomorphicLFunctionsAndLocalFactors | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes | yes: its statement says irreducible tempered representations of `GL_n(F)` are generic, with the route through unlinked segments | Untouched since `763f0c6`; resolved again at this head. |
| Exact supplier contracts, From AutomorphicLFunctionsAndLocalFactors | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.1, AL.3.1.2, AL.3.1.4, AL.R.1 | yes | yes: headings are Whittaker uniqueness, realization, invariant pairing with Fourier identity, archimedean comparisons | Parenthetical descriptions match the headings. |

- Cross-roadmap citations resolved: all 20 distinct `AL.*` ids the README cites (AL.0.3.1, AL.1.3.1, AL.1.4.3, AL.3.1.1, AL.3.1.2, AL.3.1.4, AL.3.2.1–AL.3.2.3, AL.3.3.6, AL.3.3.11, AL.3.5.3, AL.3.6.1, AL.3.8.1, AL.3.8.3, AL.4.2.5, AL.4.2.6, AL.5.1.3, AL.5.3.3, AL.R.1) are headings of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` at this head, each once; no whole-layer citation of that roadmap remains in the README.
- Pull request text: the title and the first bullet of the description (narrowing of `AL.0`–`AL.5` citations to sections) describe the folder's 40 changed README lines against the base; 0 headings and 0 Lean declarations removed or added, no supplier roadmap added or dropped; no sentence of the description is contradicted by this folder at the head.
- Changes outside the folder: all 36 changed files lie in the roadmap folders the pull request declares as its own or are its fingerprint-change record.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this head; no dropped or revision-only id.
- Automatic checks: all worker checks passed, including the targeted build and the supplier-gap check; reruns returned `depcheck: 158 roadmaps, 831 edges, 0 problem(s)` and `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` exited 0 without diagnostics; the file states no declaration, so there is nothing to probe. `core = true` is present.
- Source sample: no seeded section changed since `763f0c6`; no locator re-read this round.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheoryPartII and TwistedAutomorphicDescents; doubling belongs to the first, general spectral isolation to the second, and twisted descent to the third, which imports unitary Bessel data from GanGrossPrasadUnitaryGroups; nothing shared has two owners.

Source independence: changed passages only; none changed since `763f0c6`, so no passage was compared this round. Largest locator share remains the earlier estimate, ggp about 54 of 236; not recounted. Arrangement not compared again: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report was available for this head, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- Carried forward: xue-real Proposition 3.6's additive-character conjugation is obscured by lost overbars in the extraction; the passage is unchanged.
- Carried forward: the underlying Rodier and Mœglin–Waldspurger papers were not verified in the earlier review; xue-bessel remains waived. No new source request arises.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
