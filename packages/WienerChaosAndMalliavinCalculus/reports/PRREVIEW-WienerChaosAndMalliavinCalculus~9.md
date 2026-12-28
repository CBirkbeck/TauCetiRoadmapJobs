# Review of WienerChaosAndMalliavinCalculus (pull request #8629 at 7f4d15a)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review covers zero changed folder lines and the revised pull-request description. The description now accurately reports the addition of §7.4 and its supplier-contract entries, with `Suggested.lean` unchanged; the build, elaboration, dependency check and section check pass. Three small corrections and three format notes remain from the previous review, none blocking. The previously unreadable sources remain for human consideration.

## C01 — The scope list omits two StochasticCalculus sections consumed by §7.4

In `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`, lines 770–771 say “This roadmap consumes §1.3, Layer 3 and §6.1, and only in Layer 7.” The added §7.4 also consumes §§5.4 and 6.4 (line 727), both listed in the supplier contracts at lines 827–832. Append “§7.4 also consumes StochasticCalculus §§5.4 and 6.4.” This is the previous C01, unchanged.

## C02 — Untouched text: the module docstring of Suggested.lean incorrectly says there is no pinned Itô integral

`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/Suggested.lean`, lines 14–16, gives “no Itô integral” as the obstruction to stating Layer 7. The pin declares `TauCeti.Probability.IsItoIntegral` in `TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`, line 97, and `TauCeti.Probability.IsBrownianVector` in `TauCeti/Probability/BrownianMotion/Vector/Basic.lean`, line 60. A separate pull request should identify the missing Brownian–isonormal comparison and process representation instead. This is the previous C03; this PR leaves the file unchanged.

## C03 — Untouched text: §7.2 would benefit from an explicit reference to the generation hypothesis

`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`, lines 670–672, identifies δ(u) with the Itô integral without locally repeating the convention needed for uniqueness. The added §7.4, lines 699–703, explicitly supplies that reading. In a separate pull request, §7.2 could refer to the generation hypothesis in the Conventions, or distinguish being a divergence from being its unique value, as §7.4 does. This is the previous C04.

## N01 — Untouched text: the completion list uses narrower terminology than the existence target

In `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`, line 750, “every real Hilbert space” could read “every real inner product space”, matching §1.1. This remains a separate-pull-request note.

## N02 — Untouched text: the supplier entry includes repository-status wording

In `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`, line 819, the StochasticCalculus link needs no “(on main)”. This remains a separate-pull-request note.

## N03 — Untouched text: the final Suggested.lean section heading introduces only checks of library names

`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/Suggested.lean`, line 602, could use an ordinary comment for “Supplier names used in the README”, above the `#check` lines. This remains a separate-pull-request note.

## Previous findings

The previous report had no P1 or P2 findings. Its nonblocking remarks are accounted for individually:

- C01 — not repaired: README lines 770–771 still omit StochasticCalculus §§5.4 and 6.4; carried as C01.
- C02 — repaired: the supplier-additions paragraph now names §7.4 and its four supplier entries, expressly says Suggested.lean is unchanged, and no longer claims a scope-sentence or comment edit.
- C03 — not repaired: Suggested.lean lines 14–16 still say there is no Itô integral at the pin; carried as C02 for a separate pull request.
- C04 — not repaired: §7.2 still relies on the standing generation convention, which §7.4 makes explicit; carried as C03 for a separate pull request.
- N01 — not repaired: the completion list still says “real Hilbert space”; carried as N01.
- N02 — not repaired: the supplier entry still says “(on main)”; carried as N02.
- N03 — not repaired: the final module-section comment still introduces only library checks; carried as N03.

## Verified sound

Scope: mainstream mathematics — the Malliavin calculus of Nualart (Springer, Probability and Its Applications, 2006) and Nourdin–Peccati (Cambridge Tracts in Mathematics 192, CUP, 2012), venues verified on the publishers' listings; the added §7.4, the d-dimensional Clark–Ocone formula, goes back to Ocone (Stochastics 12, 1984, 161–185; bibliographic listing, text not read).

The Scope line is carried from the previous report: no section, target or source changed in this round. The revised description names §7.4; the following witnesses test its two statements.

| Statement | Instances tried | Left-side values | Right-side values | Result; change |
|---|---|---|---|---|
| §7.4 adapted isometry | d = 2, T = 1; u = e₁, v = e₁ or e₂ | E[(B¹₁)²] = 1; E[B¹₁B²₁] = 0 | E⟪u,u⟫ = 1; E⟪u,v⟫ = 0 | agrees; none |
| §7.4 Clark–Ocone | d = 2, T = 1; F = B¹₁B²₁ | E F = 0; E[F²] = 1 | integrands (B²_t,B¹_t); integral = B¹₁B²₁; second moment ∫₀¹2t dt = 1 | agrees; none |
| §7.4 Clark–Ocone at zero horizon | T = 0; F = 3 | F = 3; DF = 0 | E F + I(0) = 3 + 0 = 3 | agrees; none |

The rows for untouched statements stand as in the previous review, of `7f4d15a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | StochasticCalculus §3.2 | yes, main | yes | elementary isometry and completion |
| 7.4 | StochasticCalculus §3.3 | yes, main | yes | integral processes and their continuity |
| 7.4 | StochasticCalculus §5.4 | yes, main | yes | continuous Doléans exponential and integral equation |
| 7.4 | StochasticCalculus §6.4 | yes, main | yes | independent coordinates and vector increments |

Overlap check: the previous review read MalliavinSteinAndFourthMoment, OrnsteinUhlenbeckSemigroup and KPZUniversalityClassDictionary; its ownership conclusions stand. No object changed this round; the current overlap report lists no dropped cited id and reports that #6810 merges cleanly with #8629.

Source independence: changed passages only; 0 changed mathematical passages, 0 source comparisons. The revised description accurately lists this folder's edits. The previous report identifies Nualart 2006 as carrying about half the locators; its text and contents remain unreadable. No layer was added, removed or reordered since that review.

Research link: §7.4 is the d-dimensional Clark–Ocone formula (Ocone 1984). MathematicalQuantumTheoryDictionary §3.2 uses it at d = 3, following Bley–Thomas, to prove exponential integrability of the polaron's retarded Coulomb interaction. Layers 4–6 feed the Malliavin–Stein method of Nourdin–Peccati (2012). Rests on the README and the consumer's README.

- Source locators newly checked: 0; no changed sampled target or locator. The previous source limitations stand.
- Library declarations reopened at the pin: 2, IsItoIntegral (Basic.lean:97) and IsBrownianVector (Basic.lean:60), at the full repository-relative paths in C02. No Lean signature changed; no new signature or one-tactic probe was due.
- Supplier sections reopened on main: 4, StochasticCalculus §§3.2, 3.3, 5.4 and 6.4, as tabulated.
- Dependency-check output: `depcheck: 158 roadmaps, 1033 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section-check output: `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`.
- Targeted build and direct elaboration: both exit 0; 45 sorry warnings, no other warnings or errors. The automatic checks report one form failure, retained as N03; no substance failure or false positive was set aside.
- PR text matches this folder's base diff: 54 README additions, §7.4 and four supplier entries; no removals, renumbering, Lean change, or unlisted outside-folder change. No folder fingerprint needs classification; metadata retains `core = true`.
- Filed text: none found.

## Not verifiable

- Carried source limitations: Nualart 2006, Nourdin–Peccati 2012, Nualart–Nualart 2018, Bogachev 1998 and Da Prato 2014 were unavailable through the publishers and source cache; their unchanged locators were not reopened.
- Ocone 1984, Stochastics 12, 161–185: the previous review read only the bibliographic record.
- The previous question whether §7.4's adapted-process comparison has a short native Lean statement remains untested; no new statability probe was warranted by the unchanged folder.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Nualart 2006 carries about half of the README's locators; neither its text nor its table of contents could be read legally, so wording and arrangement were not compared with it (the added §7.4 cites no source).
