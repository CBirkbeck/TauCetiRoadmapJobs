# Review of StochasticCalculus (pull request #6444 at 1237e33)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `f287879`: in the *Needs:* line of §8.4 one comma became a semicolon, which changes no statement, citation or dependency. The previous review had no findings and none arises here; the title and description still agree with the head. Accepted with no small corrections and one format note (carried over, not blocking); one fact is noted for the human reviewers.

## N01 — The two Tau Ceti declarations §8.4 names are not in the supplier contracts

§8.4 (its route, lines 2783–2785, and its *Needs:* line, lines 2799–2800) rests on `TauCeti.standardBrownianBridgePath` and `TauCeti.standardBrownianBridgeMeasure`, while `## Exact supplier contracts` lists neither. A line there naming both (file `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean`, used by §8.4 for the bridge map and for the bridge law as an image of Wiener measure) would complete the list.

## Previous findings

The previous report, of `f287879`, had no findings (R) and no small corrections; its one format note is written again above as N01 (not repaired: the supplier contracts still name neither declaration).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| *Needs:* of §8.4 after the change (comma → semicolon) | each item against the section's route | §1.2, §1.4, two Tau Ceti declarations, §6.1, §6.2, §8.2, §8.3: 8 items before, 8 after; the semicolon ends the Tau Ceti item, so §6.1 reads as this roadmap's | same dependencies | none |
| bridge map and its image, as the *Needs:* line describes them | Tau Ceti at the pin; ω(0)=0; ω ≡ 1 | `standardBrownianBridgePath ω : C(I, ℝ)`, t ↦ ω t − t·ω 1; measure `wienerMeasure.map standardBrownianBridgePath`; ω≡1 ↦ 1−t, value 1 at 0, so "based" is needed | as the README says | none |
| `brownian_fullSupport` (cited by the changed section; unchanged) | U={ω(0)>1}; U={sup over [0,1] of \|ω\|<1}, δ=1/16 | first: W(U)=0 and no based path in U; second: P(N≥1)=0.15866, 4P=0.63462, W(U) ≥ 0.18269^16 = 1.54·10⁻¹² > 0 | true; agrees with the Checks | none |

The rows for untouched statements stand as in the previous review, of `f287879`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | StochasticCalculus §1.2, §1.4 | yes | yes: Wiener space; the bridge law | own sections |
| §8.4 | StochasticCalculus §6.1, §6.2, §8.2, §8.3 | yes | yes: restart at deterministic times; reflection; Cameron–Martin density; polygonal interpolation | own sections |

§8.4 cites no other roadmap.

- Library declarations opened at the pin: 2, in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean` (`TauCeti.standardBrownianBridgePath`, `TauCeti.standardBrownianBridgeMeasure`); both exist under those names.
- Source locators: the change adds or alters none; §8.4 cites no source. Of the seeded sample only 8.4 falls in the change (its *Needs:* line, checked above) and 8.3 is cited by it unaltered; the others lie in untouched text.
- Cross-roadmap citations: none in the changed line; the consumer's citations of §8.4 (KPZUniversalityClassDictionary lines 280, 289, 372, 1339, 1422) still match what §8.4 states.
- Pull request text against the head: title, summary block and prose read. The folder's change against the base is 56 insertions and no deletion (44 in the README, 12 in `Suggested.lean`), one heading and one declaration added, as the description says; the three other open pull requests it names as changing this folder each merge cleanly with this head.
- Automatic checks: the worker's all passed (one note on `import Mathlib`, about form). Dependency check rerun: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. Nothing changes outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and no other message; the Lean file is unchanged since `f287879`.
- Record: 0 layers removed, retitled or added against the merge base; no line of the base README is deleted.
- Overlap check: read GeneralTheoryOfProcesses, SemimartingaleIntegration, MarkovProcesses, BanachValuedMartingales, PointProcesses, FinancialMathematics, PositiveSelfSimilarMarkovProcesses; nothing shared with the changed passage (no other roadmap, open or on main, states the support of Wiener measure; MarkovProcesses cites §§1.2, 2.2–2.4 and 10.2 only).

Source independence: changed passages only; 1 passage (the *Needs:* line of §8.4) compared with 1 text, the docstrings of the Tau Ceti bridge file, none shared; the change cites no source; largest share of the README's locators: the MATH5695 outline notes (waived, not readable); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §8.4 is the support fact with which KPZUniversalityClassDictionary §2.1 makes the Brownian Gibbs property of Corwin–Hammond (2014) well defined; it rests on this roadmap's Cameron–Martin layer (Mörters–Peres, Theorem 1.38; Hairer 2009, Theorem 4.44). The line rests on the two READMEs.

## Not verifiable

- Karatzas–Shreve §2.8, cited in §6.2 on which §8.4 relies: recorded as uncertified and not read; untouched by this change.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the README's locators, the MATH5695 outline notes (waived), could not be read; §8.4 was not compared with it, and §8.4 does not cite it.
