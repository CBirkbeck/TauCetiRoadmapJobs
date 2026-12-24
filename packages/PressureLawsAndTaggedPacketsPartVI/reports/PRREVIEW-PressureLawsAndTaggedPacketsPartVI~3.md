# Review of PressureLawsAndTaggedPacketsPartVI (pull request #8419 at 513bead)
**Verdict:** accepted

**Summary.** Accepted with no findings. The folder is unchanged since the previous review; this round read the rewritten title and description against the head, and every sentence of them now holds: the three small corrections of the previous review (the supplier PressureLawsAndTaggedPacketsPartV, the empty `Suggested.lean`, the condition on the three end results) are repaired. No small correction remains; two format notes and one question for the author are carried over, none blocking. The human reviewers have a licence fact and a merge dependency on PressureLawsAndTaggedPacketsPartV to note.

## N01 — Needs lines and Dependencies paragraphs cite `PressureLawsAndTaggedPacketsPartV 2.3` (and 2.4, 4.8) without the section sign

Lines 76, 103, 140, 171, 209, 231, 251, 287, 325, 343, 367, 398, 428, 459, 486 and 504. House style is `PressureLawsAndTaggedPacketsPartV §2.3`. Each item names the roadmap and carries one id, so no supplier edge is lost in this form; it is form only, and the signs can go in when PressureLawsAndTaggedPacketsPartV is a roadmap of the repository and the signed citations can be resolved.

## N02 — The Conventions declare u, v to be Booleans, but the letters also name a real, signals and cut words

In 1.1(d) u is a real ("all reals t, u"), the route of 3.9(b) calls the two signals of the split u and v, and in 3.13 u and v are cut words. Each use is clear in place; "u, v are Booleans in Layer 2 and in the scatters" in the letter list would cover it.

## Questions for the author

- The Boundaries (line 542) and the PressureLawsAndTaggedPacketsPartX entry of the downstream consumers say that the K-subalgebra of still functions of a hue "is stated by PressureLawsAndTaggedPacketsPartX". The text of PressureLawsAndTaggedPacketsPartV on the board states that claim itself, as its 3.6(a)(v) (read again this round), and leaves its proof outline to rest on later parts. Which roadmap states it? If Part V keeps the clause, the sentence here would read "stated in PressureLawsAndTaggedPacketsPartV §3.6(a)(v) and proved in PressureLawsAndTaggedPacketsPartX". I could not settle it: Part V is not yet a pull request and Part X has no README.

## Previous findings

- The previous report (of 513bead) had no finding (no R01): nothing to repair.
- C01 of that report — repaired: the description now says PressureLawsAndTaggedPacketsPartV "is neither on main nor yet a pull request ... this pull request merges after it reaches main"; all 13 Needs lines cite it, as stated.
- C02 — repaired: "`Suggested.lean` declares nothing: none of the four headline theorems (README 1.3(c), 2.7(c), 2.8(b) and 3.12(c)) is statable at the pins"; the file has a docstring and an empty namespace.
- C03 — repaired: block and prose now say "three results that ... formal assemblies ... reach from named inputs", as the README's Summary does.
- N01, N02 and the question — not repaired (the folder did not change); written again above.

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
| --- | --- | --- | --- | --- |
| 3.12(c) selector move (headline the description names) | C = 10⁶ + D, D = 1, 5; g = 32, g = 1 | width D + a + D + b + 10⁶g ≤ a + b + Cg ⇔ 2D ≤ Dg: 2 ≤ 32, 10 ≤ 160; g = 1 fails (2D > D), excluded by g ≥ 32 | true | none |
| 3.12(a) fuel supply ("number fields enter only through the fuel supply") | C = 10⁶ + D₀ in Fuel(z, C) | needs D ≥ 1, 10⁶ + D ≤ C: equality at D = D₀; C ≥ 1; 3.11 uses only Arch K, O_K, O_K[1/2], empty Arch K in char p | true | none |
| 2.7(c) three regimes ("cuts exactly outside the band") | knife (½, ¼), r = 4 | lo = 1, hi = 3, lo < hi < r since η > 0, t + η = ¾ < 1; x above 3: s_p(xy); below 1: 0 | true | none |
| Description, dependency paragraph | 13 Needs lines; main; open pull requests | PartV on all 13 lines (2.3 ×9, 2.4 ×5, 4.8 ×2); PressureLawsAndTaggedPackets §1.1 on line 76 only; TateShafarevichFiniteness, DispersiveHarmonicAnalysis on main; PartV in no open pull request | true | none |

The rows of the previous review, of 513bead, stand for every other statement: no statement changed.

- Changed since the previous review: 0 lines in the folder, nothing outside it; the title and description, read in full against the head (summary block: 3 paragraphs, 9 sentences; prose: 4 paragraphs), 0 sentences contradicted, 0 changes left unstated (new roadmap, 3 files, 29 headings, no Lean declaration, two suppliers named).
- The block's "Why Tau Ceti wants it" opens with the end goal and the chain the README's Summary gives (three results, their three roadmaps, the packet estimates, the gate step of Part V, Parts VII–X).
- Cross-roadmap facts resolved for the description: PressureLawsAndTaggedPackets open as #7656; ZerosOfEllipticLFunctions (#7622) and RankAndOrderOfVanishing (#7620) open, named as end results only; TateShafarevichFiniteness and DispersiveHarmonicAnalysis on main; PressureLawsAndTaggedPacketsPartV directly before this roadmap in the merge order, on the board only. No changed section cites another roadmap, so no table of supplier citations is owed; that of the previous review stands.
- Automatic checks rerun at this head: all pass (0 in every class). Dependency check: `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`, PressureLawsAndTaggedPackets read at #7656 (4300cfd). Supplier-gap check: 0 gaps.
- Elaboration: `lake env lean` on `Suggested.lean` prints nothing; the file declares nothing, so there is no signature to compare and no one-tactic probe to run. `metadata.toml`: `topic = "math.NT"`, `core = true`. No fingerprint changes (new roadmap).
- Filed text: 13 sections compared in the previous review; departures: none. No passage changed, so none was compared again.

Overlap check: read PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIV (#8422) and ArithmeticTensorProductFormulaPartX (#8408) in the previous review, lists unchanged; the lists on main and by results are empty; nothing shared.

Source independence: changed passages only: none changed in the folder, so 0 new passages compared; the previous review's result stands (20 passages compared with 2 sources, none shared; largest share OAI26lib, in 13 of 13 Locators paragraphs; contents compared with OAI26RHE 3.6.3–3.6.5: independent; with OAI26lib Sharp/Gate: the 13 sections match its modules in import order, as the filed text fixes).

Research link: the roadmap states the stage calculus and the binary selector of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (OAI26RHE 3.6.3–3.6.5, Definition 3.123) as its Lean library has them; through the gate step of PressureLawsAndTaggedPacketsPartV they feed that preprint's packet estimates. Rests on the README and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: openai/math RankCircuits Sharp/Gate carries all four headlines (`locate`, Knife regimes, `Prep.cuts`, `Game.selector`), read there; the general axis set keeps the library's seven-axis clauses. Field: mathematics (number theory). No cited author matches the pull request's author.

## Not verifiable

- PressureLawsAndTaggedPacketsPartVII, PartVIII and PartX have no README, so the description's sentence on what the later parts take was checked against this README's downstream consumers only.
- PressureLawsAndTaggedPacketsPartV's text is not final; the citations hold for the text as it stands on the board.

## Source issues

- none

## For the human reviewers

- Licence: the 13 sections match the modules of OAI26lib's Sharp/Gate folder one to one in import order and keep the library's names; the filed text (board issue 40971) fixes this sectioning. The repository is Apache-2.0; its Lean files carry no copyright line.
- Merge order: the main supplier PressureLawsAndTaggedPacketsPartV is not on main and has no pull request in the roadmap repository yet. This pull request cannot merge before it reaches main.
