# Review of WienerChaosAndMalliavinCalculus (pull request #8629 at 506f2c7)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `67bd1fc`, and a check of the pull request's title and description against this head. Accepted: the one changed sentence, in "Not owned here", now names every section of StochasticCalculus that the roadmap consumes, and it agrees with the *Needs:* lines and the supplier contracts. There are three small corrections (one on the description, two on untouched text) and two format notes (both on untouched text), none blocking; nothing is left for a human to decide beyond the unreadable sources.

## C01 — The description says nothing else changes in this folder, but the head also changes the scope sentence, the supplier contracts and one line of `Suggested.lean`

The description's paragraph on supplier additions gives this folder as "`TauCetiRoadmap/WienerChaosAndMalliavinCalculus` (§7.4)" and ends "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes." For this folder the head also rewrites one sentence of "Not owned here" (README lines 769–770, the sections of StochasticCalculus consumed), adds four entries for StochasticCalculus under "From other roadmaps" (§§3.2, 3.3, 5.4 and 6.4, README lines 823–827 and 830–831), and replaces the heading comment over the `#check` lines of `Suggested.lean` by a line comment. The description already says the like of QuantumFoundations and Subfactors; the same clause for this folder would make it true: "(§7.4, at the end of Layer 7, together with four entries for StochasticCalculus in its supplier contracts, the sentence of its scope section that lists the sections consumed, and one comment line of `Suggested.lean`)".

## C02 — Untouched text: the module docstring of `Suggested.lean` says the pinned libraries have no Itô integral

`Suggested.lean` lines 14–16 give "no Itô integral" at the pins as the reason why the statements of Layer 7 cannot be stated. The pinned Tau Ceti declares `TauCeti.Probability.IsItoIntegral` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`) and `IsBrownianVector` (`TauCeti/Probability/BrownianMotion/Vector/Basic.lean`), so the reason is out of date. What Layer 7 still lacks at the pins is the Brownian isonormal process on `L²([0, T]; ℝ^d)` and a process-valued form of `E[D_t F | 𝓕_t]`. This is for a separate pull request.

## C03 — Untouched text: §7.2 of the README states the value of δ(u) without the generation hypothesis

README lines 670–671 say "δ(u) is its Itô integral" for every square-integrable adapted process. §7.4 tells the reader to read §7.2 with the generation hypothesis of the Conventions; §7.2 itself does not say it. A separate pull request could use the wording of §7.4: the Itô integral is a divergence of u, and the only one when B generates the σ-algebra of Ω up to null sets.

## N01 — Untouched text: item 1 of "Completion means" in the README still reads "every real Hilbert space"

README line 749; the summary, the Conventions and §1.1 say "real inner product space".

## N02 — Untouched text: "(on main)" in the supplier contracts of the README

README line 818, "[StochasticCalculus](../StochasticCalculus/README.md) (on main):", describes the repository, not the mathematics. The link alone would do.

## Questions for the author

- With `IsItoIntegral` and `IsBrownianVector` at the pin (C02), is the first statement of §7.4 now statable in `Suggested.lean` with a short hypothesis tying `W` to `B`? I did not write the statement out: the adapted class of `Lp H 2 P` needs a representative that I could not express in a few lines, so its absence is not raised as a defect.

## Previous findings

The previous report (of `67bd1fc`) had no finding; its small corrections and format notes, one bullet each:

- C01 — repaired: "This roadmap consumes §1.3, Layer 3, §§5.4, 6.1 and 6.4, and only in Layer 7." (README lines 769–770).
- C02 — not repaired: the description still ends "(§7.4): new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes." Written again as C01.
- C03 — not repaired (untouched text, rightly left alone): written again as C02.
- C04 — not repaired (untouched text, rightly left alone): written again as C03.
- N01, N02 — not repaired (untouched text, rightly left alone): written again under the same numbers.

## Verified sound

Scope: mainstream mathematics — the Malliavin calculus of Nualart (Springer, Probability and Its Applications, 2006) and Nourdin–Peccati (Cambridge Tracts in Mathematics 192, CUP, 2012), venues verified on the publishers' listings; the added §7.4, the d-dimensional Clark–Ocone formula, goes back to Ocone (Stochastics 12, 1984, 161–185; bibliographic listing, text not read).

(The line is the previous report's, written again: the change since `67bd1fc` adds no section, no target and no source.)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| "Not owned here", lines 769–770: "consumes §1.3, Layer 3, §§5.4, 6.1 and 6.4" | every *Needs:* line citing StochasticCalculus (§§7.1, 7.2, 7.3, 7.4) | cited: Layer 3; Layer 3; §6.1; §§3.2, 3.3, 5.4, 6.4. Union with the Convention's §1.3: {1.3, Layer 3, 5.4, 6.1, 6.4} | equal to the sentence's list |
| same sentence: "and only in Layer 7" | all 18 mentions of StochasticCalculus in the README | *Needs:* citations at lines 666, 674, 685, 727 only, all in Layer 7; line 173 (§1.1) names the owner of an example, no need | true |
| same sentence against the contract list, lines 818–832 | the seven entries | §1.3, Layer 3, §3.2, §3.3, §5.4, §6.1, §6.4; §§3.2, 3.3 lie in Layer 3 | same set |
| 7.4 second statement (cited by the changed sentence through §§5.4, 6.4) | d = 2, F = B¹_T B²_T | D¹_tF = B²_T, D²_tF = B¹_T; conditionals B²_t, B¹_t; E F = 0; Itô: B¹_TB²_T = ∫B²dB¹ + ∫B¹dB² | agrees |

The rows for the untouched statements stand as in the previous review, of `67bd1fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Not owned here (for 7.4) | StochasticCalculus §5.4 | yes, "stochastic exponentials" (main) | yes | continuous Doléans exponential, its integral equation and L² criterion |
| Not owned here (for 7.4) | StochasticCalculus §6.4 | yes, "spatial behavior" (main) | yes | `IsBrownianVector`; independent coordinate paths |
| Not owned here | StochasticCalculus §1.3, Layer 3, §6.1 | yes (main) | yes | unchanged entries; headings present at main |

Overlap check: read MalliavinSteinAndFourthMoment, OrnsteinUhlenbeckSemigroup and KPZUniversalityClassDictionary (main), as in the previous review; nothing shared. The change adds no object. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the scope sentence), which carries no source locator, so 0 compared with sources; none shared. Largest share Nualart 2006, about half of the locators; contents not compared. No layer added, removed or reordered.

Research link: §7.4 is the d-dimensional Clark–Ocone formula (Ocone 1984). MathematicalQuantumTheoryDictionary §3.2 uses it at d = 3, following Bley–Thomas, to prove exponential integrability of the polaron's retarded Coulomb interaction. Layers 4–6 feed the Malliavin–Stein method of Nourdin–Peccati (2012). Rests on the README and the consumer's README.

- Source locators checked against the text: 0; the changed sentence carries none, and no sampled section lies in the change.
- Cross-roadmap citations resolved: 5 ids of StochasticCalculus (§1.3, Layer 3, §§5.4, 6.1, 6.4) on main; its README is unchanged since the merge base `2c7145c`.
- Dependency check: `depcheck: 158 roadmaps, 825 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`.
- Elaboration of `Suggested.lean`: exit 0, 45 `sorry` warnings and nothing else beyond the `#check` output; no `set_option`. The file is unchanged since `67bd1fc`, so no one-tactic probe was due.
- The worker's automatic checks all pass at this head. No change outside the folders the pull request owns. No layer or item of the README at the merge base is removed or retitled; no fingerprint of the folder changes.
- Title and description read against the head: the title names the roadmap the pull request adds; the description names §7.4 as the addition to this folder and is incomplete on the rest (C01). `metadata.toml`: `topic = "math.PR"`, `core = true`, unchanged.
- Filed text: none found.

## Not verifiable

- Nualart 2006, Nourdin–Peccati 2012, Nualart–Nualart 2018, Bogachev 1998, Da Prato 2014: no legal copy (publishers' paywalls, nothing in the sources cache). The sampled locators of the untouched sections were not checked against the texts.
- Ocone 1984 (Stochastics 12, 161–185): only the bibliographic record was read.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Nualart 2006 carries about half of the README's locators; neither its text nor its table of contents could be read legally, so wording and arrangement were not compared with it (the added §7.4 cites no source).
