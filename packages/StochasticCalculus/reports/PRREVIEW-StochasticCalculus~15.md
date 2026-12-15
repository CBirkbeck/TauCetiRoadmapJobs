# Review of StochasticCalculus (pull request #6444 at f287879)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `2f4ea7a`, together with the pull request's title and description. The previous review had no findings; its four small corrections (the wording "carries this bound", the provider of the bridge map, Layer 8's dependency on Layer 6, and the description's account of the supplier folder) are all repaired, and the repairs introduce no new problem: the two Tau Ceti declarations now named exist at the pin and say what the text says of them, and the description agrees with the head. Accepted with no small corrections and one format note, not blocking; one fact is noted for the human reviewers.

## N01 — The two Tau Ceti declarations §8.4 now names are not in the supplier contracts

§8.4 (lines 2783–2785 and its *Needs:* line) now rests on `TauCeti.standardBrownianBridgePath` and `TauCeti.standardBrownianBridgeMeasure`, while `## Exact supplier contracts` lists neither. A line there naming both (file `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean`, used by §8.4 for the bridge map and for the bridge law as an image of Wiener measure) would complete the list.

## Previous findings

The previous report had no findings (R); its small corrections are accounted for here.

- C01 — repaired: "The strictly positive Cameron–Martin density of §8.2 and §8.3 carries this positivity to every tube" (line 2779).
- C02 — repaired: the map is "Tau Ceti's `TauCeti.standardBrownianBridgePath`", the law one "which Tau Ceti's `TauCeti.standardBrownianBridgeMeasure` defines as the image of Wiener measure"; *Needs:* keeps "§1.4 (the bridge law)" (lines 2783–2786, 2799–2800).
- C03 — repaired: "§8.4 also needs Layer 6: §6.1 for the restart at deterministic times and §6.2 for reflection." (line 2811).
- C04 — repaired: the description now says "§8.4 … with its theorem `brownian_fullSupport` appended to that folder's `Suggested.lean`, and one sentence added to the Layer 8 Dependencies paragraph … nothing else in that folder changes".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| "carries this positivity to every tube" | h(t)=10t, T=ε=1; law(B−h)=D·law(B), D>0 | W(A)>0 ⇒ ∫_A D dW > 0; the tube's measure ≤ P(B₁>9)=1.13·10⁻¹⁹ yet > 0 | true as now worded | none |
| bridge map "from based paths onto the paths on [0, 1] vanishing at both ends" | ω(0)=0; ω ≡ 1; η with η(0)=η(1)=0 extended by 0 after 1 | based: values ω(0)=0 at 0, ω(1)−ω(1)=0 at 1; ω≡1 ↦ 1−t, value 1 at 0; η ↦ η − t·0 = η | true; "based" is needed and stated | none |
| bridge law as image of Wiener measure | Tau Ceti definition at the pin | `standardBrownianBridgeMeasure := wienerMeasure.map standardBrownianBridgePath`; domain `C(ℝ≥0, ℝ)`, target `C(unitInterval, ℝ)` | as the README says | none |
| full support of the bridge law in the closed set | V open, η ∈ V, η(0)=η(1)=0 | preimage of V open, contains the based extension of η; positive by the headline; image measure of V equal to it | true | none |
| §1.4 "(the bridge law)" against Tau Ceti | T=1, s, t ∈ [0,1] | §1.4: min(s,t) − st/T = min(s,t) − st; Tau Ceti covariance `min s t - s t` | agree | none |
| Dependencies sentence: §8.4 needs §6.1, §6.2 | Layer 6 text and its Dependencies | §6.1, §6.2 exist under those titles; Layer 6 needs Layers 0–5 and names neither Layer 8 nor Cameron–Martin | true, no cycle | none |
| `brownian_fullSupport` (statement the changed text cites; unchanged) | U={ω(0)>1}; U={sup over [0,1] of \|ω\|<1} | first: no based path in U, W(U)=0, hypothesis fails as it must; second: W(U) ≥ 0.18269^16 = 1.54·10⁻¹² | true | none |

The rows for untouched statements stand as in the previous review, of `2f4ea7a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | StochasticCalculus §1.4 | yes | yes: the bridge law and covariance min(s,t) − st/T | own section; the map now comes from Tau Ceti |
| §8.4 | StochasticCalculus §6.1, §6.2 | yes | yes: restart at deterministic times; reflection identity | own sections, now also in Layer 8's Dependencies |

§8.4 cites no other roadmap.

- Library declarations opened at the pin: 3, all in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean` (`TauCeti.standardBrownianBridgePath`, `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.hasLaw_standardBrownianBridgePath`).
- Source locators: the change adds or alters none; §8.4 cites no source. Of the seeded sample, only 8.3 touches the change, as a cited and unaltered section; the others lie in untouched text.
- Cross-roadmap citations: none in the changed lines; the consumer's citations of §8.4 (KPZUniversalityClassDictionary lines 273, 282, 362, 1266, 1349) still match what §8.4 states.
- Pull request text against the head: title, summary block and prose read; the folder's change against the base is 56 insertions and no deletion (44 in the README, 12 in `Suggested.lean`), one heading and one declaration added, which is what the description says; the two other open pull requests it names as changing this folder both merge cleanly with this head.
- Automatic checks: the worker's all passed. Rerun by hand, every text check is at 0 and the only lines reported are the sibling folder KPZUniversalityClassDictionary, which is this pull request's own. Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)` (no UPWARD or CYCLE line). Nothing changes outside the two folders.
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and no other message; the Lean file is unchanged since `2f4ea7a`.
- Record: 0 layers removed, retitled or added against the merge base; no line of the base README is deleted.
- Overlap check: read GeneralTheoryOfProcesses, SemimartingaleIntegration, BanachValuedMartingales, LevyProcesses, PointProcesses, FinancialMathematics, PositiveSelfSimilarMarkovProcesses; nothing shared with the changed passages.

Source independence: changed passages only; 3 passages (the two reworded route sentences, the Dependencies sentence) compared with 1 text, the docstrings of the Tau Ceti bridge file, none shared beyond the formula of the map; the change cites no source; largest share of the README's locators: the MATH5695 outline notes (waived, not readable); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §8.4 is the support fact with which KPZUniversalityClassDictionary §2.1 makes the Brownian Gibbs property of Corwin–Hammond (2014) well defined; it rests on this roadmap's Cameron–Martin layer (Mörters–Peres, Theorem 1.38; Hairer 2009, Theorem 4.44). The line rests on the two READMEs.

## Not verifiable

- Karatzas–Shreve §2.8, cited in §6.2 on which §8.4 relies: recorded as uncertified and not read; untouched by this change.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the README's locators, the MATH5695 outline notes (waived), could not be read; §8.4 was not compared with it, and §8.4 does not cite it.
