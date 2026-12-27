# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no findings, one small correction and no format notes, nothing blocking. The folder is unchanged since the accepted review of this same head; this round read the pull request's title and description against it. They describe the change to this roadmap (citations of `AutomorphicLFunctionsAndLocalFactors` narrowed to sections, no section, declaration or supplier removed), except that the description's rule for Fourier suppliers is not the one this roadmap follows at characteristic zero. The earlier questions and the note for the human reviewers stand.

## C01 — The supplier contract credits §AL.0.3.1 with the self-dual Fourier transforms, which at characteristic zero that section hands to AnalyticNumberTheoryPartII §5.3g, and the description says the pull request cites §5.3g there

The description says: "Use `AnalyticNumberTheoryPartII` §5.3g for local Fourier analysis at number-field completions and retain §AL.0.3.1 where the argument uses local Fourier analysis in positive characteristic." This roadmap's local fields all have characteristic zero (Conventions, line 29), yet the paragraph under "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1592) reads "Use §AL.0.3.1 for local Schwartz–Bruhat spaces, their self-dual Fourier transforms and tempered distributions in §§2.1a and 3.2a", and the README never names AnalyticNumberTheoryPartII. A reader who opens §AL.0.3.1 for the finite-place transform and its inversion finds them proved there only "in positive characteristic, which §5.3g does not cover"; at completions of number fields the section gives the spaces, the `F^×`-action, the distributions and the scaling rule, and refers to §5.3g ("Local characters, self-dual measures and Fourier inversion", which is on main) for the rest. Nothing stated becomes false, since the citation reaches §5.3g through §AL.0.3.1.

Either change makes the two texts agree: add `AnalyticNumberTheoryPartII §5.3g` to the `*Needs:*` lines of §§2.1a and 3.2a and to the contract, keeping §AL.0.3.1 for the spaces and tempered distributions (the parentheses on those `*Needs:*` lines already say only that); or leave the README and let the description say that this roadmap keeps §AL.0.3.1 for Schwartz–Bruhat spaces and tempered distributions.

## Questions for the author

- The earlier questions remain unchanged: the additive-character conjugation in §3.8's third comparison (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a. Neither passage changed.

## Previous findings

The review of `26b4db1` had no findings, small corrections or format notes to repair.

## Verified sound

No statement of the folder changed since `26b4db1`. The row computes a statement the cited section §AL.0.3.1 makes, which C01 touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AutomorphicLFunctionsAndLocalFactors §AL.0.3.1, scaling rule `(r(a)f)^ = |a|⁻¹ r(a⁻¹)f̂` for the self-dual measure | F=ℚ_p, ψ of conductor 0, f=1_O, a=p; wrong variant with `|a|` | Left: r(p)1_O=1_(p⁻¹O), transform p·1_(pO). Right: p·1_O(x/p)=p·1_(pO). Variant gives p⁻¹·1_(pO) | Agrees; the exponent −1 is pinned | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1a | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes for spaces, action and tempered distributions; transform and inversion at characteristic zero by its reference to AnalyticNumberTheoryPartII §5.3g | C01 |
| 3.2a | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | as for 2.1a | C01 |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1–AL.3.2.3, AL.3.3.6, AL.3.5.3, AL.3.6.1 | yes | yes: headings resolved, one each | Untouched since `26b4db1`. |

- Cross-roadmap citations resolved: all 20 distinct `AL.*` ids the README cites are headings of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` at this head, each exactly once; no whole-layer citation of that roadmap remains. `AnalyticNumberTheoryPartII` §5.3g opened on main and at this head.
- Pull request text: title and first bullet match the folder's change (40 README lines replaced; 0 headings and 0 Lean declarations removed or added; no supplier roadmap added or dropped); one sentence is not followed by this folder (C01).
- Changes outside the folder: all 36 changed files lie in the roadmap folders the pull request declares as its own or are its fingerprint-change record.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this head; no dropped or revision-only id.
- Automatic checks: all worker checks passed, including the targeted build and the supplier-gap check; reruns returned `depcheck: 164 roadmaps, 926 edges, 0 problem(s)` and `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` exited 0 without diagnostics; the file states no declaration, so there is nothing to probe. `core = true` is present.
- Source sample: no seeded section changed since `26b4db1`; no locator re-read this round.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheoryPartII and TwistedAutomorphicDescents; doubling belongs to the first, general spectral isolation to the second, and twisted descent to the third, which imports unitary Bessel data from GanGrossPrasadUnitaryGroups; nothing shared has two owners.

Source independence: changed passages only; none changed since `26b4db1`, so no passage was compared this round. Largest locator share remains the earlier estimate, ggp about 54 of 236; not recounted. Arrangement not compared again: no layer added, removed or reordered.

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
