# Review of WienerChaosAndMalliavinCalculus (pull request #8629 at 7f4d15a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `506f2c7`, and a check of the pull request's title and description against this head. Accepted: the two Checks of §7.4 now carry the restriction T > 0 they need, and both are true as written. The same change put the scope sentence of "Not owned here" and the comment over the `#check` lines of `Suggested.lean` back to the wording of `main`, so the scope sentence again omits two sections that §7.4 consumes, and the description now describes two changes the head no longer makes. There are four small corrections (two on the pull request's text and its effect, two on untouched text) and three format notes (all on untouched text), none blocking; nothing is left for a human to decide beyond the unreadable sources.

## C01 — "Not owned here" says the roadmap consumes only §1.3, Layer 3 and §6.1 of StochasticCalculus, but §7.4 also consumes §§5.4 and 6.4

README lines 770–771 read "This roadmap consumes §1.3, Layer 3 and §6.1, and only in Layer 7." The *Needs:* line of §7.4 (line 727), which this pull request adds, cites StochasticCalculus §§3.2, 3.3, 5.4 and 6.4, and the supplier contracts (lines 823–832) list §5.4 and §6.4; neither lies in Layer 3. A reader of the scope section is told a shorter list than the roadmap uses. The sentence is the wording of `main`, where it was true; the added §7.4 is what makes it incomplete. The old words can stay: a sentence at the end of that item would do, for instance "§7.4 also consumes §§5.4 and 6.4."

## C02 — The description reports two changes to this folder that the head does not make

The description's paragraph on supplier additions says of this folder: "the scope sentence on what that roadmap consumes from StochasticCalculus now names §§5.4 and 6.4 as well" and "one comment line of its `Suggested.lean`, the heading of its `#check` lines, becomes an ordinary comment with new wording". At this head the scope sentence is that of `main` (C01) and `Suggested.lean` is identical to `main`'s: the folder's whole change is the new §7.4 and four entries for StochasticCalculus (§§3.2, 3.3, 5.4, 6.4) in the supplier contracts. Text that would be right: "(§7.4, the Clark–Ocone formula for a Brownian motion in ℝ^d, at the end of Layer 7, together with entries for StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 in its supplier contract)"; if C01 is taken up, add the sentence appended to the scope item.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pinned libraries have no Itô integral

`Suggested.lean` lines 13–16 give "no Itô integral" at the pins as the reason why the statements of Layer 7 cannot be stated. The pinned Tau Ceti declares `TauCeti.Probability.IsItoIntegral` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`) and `IsBrownianVector` (`TauCeti/Probability/BrownianMotion/Vector/Basic.lean`), so the reason is out of date. What Layer 7 still lacks at the pins is the Brownian isonormal process on `L²([0, T]; ℝ^d)` and a process-valued form of `E[D_t F | 𝓕_t]`. This is for a separate pull request.

## C04 — Untouched text: §7.2 of the README states the value of δ(u) without the generation hypothesis

README lines 670–671 say "δ(u) is its Itô integral" for every square-integrable adapted process. §7.4 tells the reader to read §7.2 with the generation hypothesis of the Conventions; §7.2 itself does not say it. A separate pull request could use the wording of §7.4: the Itô integral is a divergence of u, and the only one when B generates the σ-algebra of Ω up to null sets.

## N01 — Untouched text: item 1 of "Completion means" in the README still reads "every real Hilbert space"

README line 749; the summary, the Conventions and §1.1 say "real inner product space".

## N02 — Untouched text: "(on main)" in the supplier contracts of the README

README line 819, "[StochasticCalculus](../StochasticCalculus/README.md) (on main):", describes the repository, not the mathematics. The link alone would do.

## N03 — Untouched text: the last section heading of `Suggested.lean` has no declaration under it

`Suggested.lean` line 602, `/-! ## Supplier names used in the README -/`, stands over `#check` lines only, so it reads as a layer of targets that is empty. It is the text of `main`; a separate pull request could make it an ordinary comment.

## Questions for the author

- With `IsItoIntegral` and `IsBrownianVector` at the pin (C03), is the first statement of §7.4 now statable in `Suggested.lean` with a short hypothesis tying `W` to `B`? I did not write the statement out: the adapted class of `Lp H 2 P` needs a representative that I could not express in a few lines, so its absence is not raised as a defect.

## Previous findings

The previous report (of `506f2c7`) had no finding; its small corrections and format notes, one bullet each:

- C01 — repaired in the description, which then went out of date: the head withdrew the scope and comment changes that the new clause describes. Written again as C02; the withdrawn scope sentence is C01.
- C02 — not repaired (untouched text, rightly left alone): written again as C03.
- C03 — not repaired (untouched text, rightly left alone): written again as C04.
- N01, N02 — not repaired (untouched text, rightly left alone): written again under the same numbers.

## Verified sound

Scope: mainstream mathematics — the Malliavin calculus of Nualart (Springer, Probability and Its Applications, 2006) and Nourdin–Peccati (Cambridge Tracts in Mathematics 192, CUP, 2012), venues verified on the publishers' listings; the added §7.4, the d-dimensional Clark–Ocone formula, goes back to Ocone (Stochastics 12, 1984, 161–185; bibliographic listing, text not read).

(The line is the previous report's, written again: the change since `506f2c7` adds no section, no target and no source.)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.4 Check 1, "for T > 0 … 2B^j_T would not be adapted" | T = 0; T > 0, t < T | T = 0: 2B^j_0 = 0, adapted, so the restriction is needed. T > 0: Var(B^j_T given 𝓕_t) = T − t > 0, not 𝓕_t-measurable. E‖B_T‖² = dT | true |
| §7.4 Check 2, negative control at T > 0 | u = B¹_T·e₁·1_[0,T]; T = 0 | δ(u) = (B¹_T)² − ⟪D B¹_T, e₁1_[0,T]⟫ = (B¹_T)² − T; E[((B¹_T)² − T)²] = 3T² − 2T² + T² = 2T²; E‖u‖² = T·T = T²; trace term ∫∫1·1 = T². T = 0: H = 0, both 0 | true; 2T² ≠ T² exactly when T > 0 |
| "Not owned here", lines 770–771: "consumes §1.3, Layer 3 and §6.1" | every *Needs:* line citing StochasticCalculus (§§7.1–7.4) | cited: Layer 3; Layer 3; §6.1; §§3.2, 3.3, 5.4, 6.4. Union with §1.3: {1.3, Layer 3, 5.4, 6.1, 6.4} | sentence lacks 5.4 and 6.4 (C01) |
| same sentence: "and only in Layer 7" | all mentions of StochasticCalculus in the README | *Needs:* citations at lines 666, 674, 685, 727, all in Layer 7; line 173 names an owner, no need | true |

The rows for the untouched statements stand as in the previous review, of `506f2c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | StochasticCalculus §3.2 | yes, "simple-process completion" (main) | yes | Itô isometry on elementary integrands and its completion |
| 7.4 | StochasticCalculus §3.3 | yes, "integral process" (main) | yes | the integral process of each coordinate |
| 7.4 | StochasticCalculus §5.4 | yes, "stochastic exponentials" (main) | yes | continuous Doléans exponential and its integral equation |
| 7.4 | StochasticCalculus §6.4 | yes, "spatial behavior" (main) | yes | Brownian motion in ℝ^d, independent coordinates |
| Not owned here | StochasticCalculus §1.3, Layer 3, §6.1 | yes (main) | yes | unchanged entries; the list is short of §§5.4, 6.4 (C01) |

Overlap check: read MalliavinSteinAndFourthMoment, OrnsteinUhlenbeckSemigroup and KPZUniversalityClassDictionary (main), as in the previous review; nothing shared. The change adds no object. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages (the two Checks of §7.4 and the scope sentence), none of which carries a source locator, so 0 compared with sources; none shared. Largest share Nualart 2006, about half of the locators; contents not compared. No layer added, removed or reordered.

Research link: §7.4 is the d-dimensional Clark–Ocone formula (Ocone 1984). MathematicalQuantumTheoryDictionary §3.2 uses it at d = 3, following Bley–Thomas, to prove exponential integrability of the polaron's retarded Coulomb interaction. Layers 4–6 feed the Malliavin–Stein method of Nourdin–Peccati (2012). Rests on the README and the consumer's README.

- Source locators checked against the text: 0; the changed passages carry none. The sampled §7.3 is untouched; the changed Checks of §7.4 were recomputed (table).
- Cross-roadmap citations resolved: 7 ids of StochasticCalculus (§1.3, Layer 3, §§3.2, 3.3, 5.4, 6.1, 6.4), headings present on main; its README is unchanged since the merge base `2c7145c`.
- Dependency check: `depcheck: 161 roadmaps, 1038 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`.
- Elaboration of `Suggested.lean`: exit 0, 45 `sorry` warnings and nothing else beyond the `#check` output; no `set_option`. The file is identical to `main`'s, so no one-tactic probe was due.
- The worker's automatic checks: one failure, about form, a section heading of `Suggested.lean` with no declaration under it (N03); it is the text of `main`. No change outside the folders the pull request owns. No layer or item of the README at the merge base is removed or retitled (the folder's change against it is 54 added lines, none removed); no fingerprint of the folder changes.
- Title and description read against the head: the title names the roadmap the pull request adds; the description is wrong on two changes to this folder (C02). `metadata.toml`: `topic = "math.PR"`, `core = true`, unchanged.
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
