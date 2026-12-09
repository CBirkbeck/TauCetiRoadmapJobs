# Review of CircularDataInference (pull request #4682 at 80f9809)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the four lines changed since `13896d7`: the Bessel module of Tau Ceti is now imported and cited under its name at the new pin, and both changes are right there; `Suggested.lean` elaborates against the new pins and no statement changed. There are two small corrections (the README still names the old pins; the `n = 0` case of the route of 1.3, carried over) and three format notes carried over, none blocking. The unread texts of Banerjee–Dhillon–Ghosh–Sra and Hornik–Grün and the outside Lean proof of 1.1 remain for the human reviewers.

## C01 — The supplier contracts still name the old pins

The line that opens `## Exact supplier contracts` reads "Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti `2fd255d997f47c0b5d834ee416c7015d55444ce5`" (lines 520–521), but `lake-manifest.json` at this head pins Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The section now contradicts itself: the file `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean` cited at line 558 exists only at the new Tau Ceti pin (at `2fd255d` the module is `BesselI.lean`), so a reader who checks out the stated commits does not find it.

The smallest change: put the two commits of the manifest in the Pins line. The other fifteen Tau Ceti files and twenty declarations the section cites were found at the new pin under the stated paths, so nothing else in it needs to move.

## C02 — The route of 1.3 contradicts itself for the empty sample

Unchanged from the previous review. For `n = 0` one has `S = 0` and `‖S‖ = n` at once, so both of the route's last two cases apply and each says something that fails there: "If `‖S‖ = n` then `g' > 0` everywhere and … no maximizer exists" (lines 165–166) gives `g' = 0 - 0 = 0` with every `(m, κ)` a maximizer, and "maximal exactly at `κ = 0`" (line 167) gives the constant `0`, maximal at every `κ`. The theorem and its Lean form hold for `n = 0` (both sides of the equivalence are false); only the route is wrong.

The smallest change: restrict the case `‖S‖ = n` to `n ≥ 1`, and replace "This includes `n = 0`" by a sentence for the empty sample: the likelihood is identically `0`, every `(m, κ)` with `κ ≥ 0` is a maximizer, so there is no unique one.

## N01 — Five targets carry no source locator

Unchanged. 1.1, 3.4, 3.5, 4.1 and 4.3 are marked "(Proved here.)" with no locator. For 4.1, [GPV] §2.2 states the limit of the tail probability of `U²` under uniformity; for 4.3, [GPV] §2.1 gives Kuiper's series for the tail of `√n V`. Kuiper (1960) and Watson (1961) may be cited by locator alone although their texts are behind a paywall.

## N02 — The `*Needs:*` line of 3.5 omits what its route uses

Unchanged. The route of 3.5 uses the probability integral transform of Tau Ceti and Parseval's identity on `AddCircle`; the line "nothing beyond the definitions" (line 368) lists neither, though the layer's Dependencies paragraph has both.

## N03 — The comparison with [GPV] §2.1 in 3.3 leaves out the factor `√n`

Unchanged. [GPV] §2.1 defines `V_n` with the factor `√n` included; "with a one-based index" (line 314) would read more exactly as "with a one-based index and the factor `√n` included".

## Previous findings

- none: the previous report, of `13896d7`, had no finding (no R01). Its small correction C01 (now C02) and its format notes N01–N03 are not repaired; the passages are unchanged at this head and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 mean resultant length (`vmfMeanResultantLength`, `strictMonoOn_vmfMeanResultantLength`), the statement the changed import and contract line serve | `κ = 0` with `d = 2`, `d = 3`, against `Real.besselI_zero` at the new pin | `besselI ν 0 = if ν = 0 then 1 else 0`: `d = 2` gives `0/1 = 0`; `d = 3` gives `0/0 = 0` (orders `3/2`, `1/2`); so `0 ∈ image`, `Ico 0 1` closed at `0` | true; definition and lemma unchanged in statement at the new pin | none |

The rows for the other statements stand as in the previous review, of `13896d7`: the diff changes no statement.

- Changed passages: 2 (the import line of `Suggested.lean`, the contract line for `Real.besselI`); both checked against Tau Ceti at `f98bd9c`: `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean` exists, declares `Real.besselI` and `Real.besselI_zero`; no file `BesselI.lean` remains.
- Library declarations opened at the new pins: `Real.besselI`, `Real.besselI_zero` read; the 15 Tau Ceti files and 20 declaration names of the `From Tau Ceti` contracts located under the stated paths.
- Cross-roadmap citations resolved on main again: MathematicalStatisticsFoundations 8.5; MathematicalStatisticsNonparametric 3.5, 3.6; MathematicalStatisticsAsymptotic 1.2, 2.2, 2.3, 3.1, 3.4 (`IsDonsker.isBrownianBridgeLaw` is declared in that roadmap's `Suggested.lean`, not in a library); the five copied definitions still agree character for character with their owners on main.
- Elaboration: `Suggested.lean` elaborates against the new pins (Lean 4.37.0-rc1) with `sorry` as the only warning, 15 of them for 15 theorems; 15 definitions with real bodies. No `set_option`, no sorried data.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed. No change outside the folder against main.
- Pull request text against this head: the description already names `TauCeti.Analysis.SpecialFunctions.Bessel.I`, 15 theorems and 15 definitions, and the four supplier roadmaps; nothing contradicted. It states no pin.
- Source locators: none in the changed passages; none rechecked.
- Overlap check: read MathematicalStatisticsAsymptotic, StandardDistributions, MathematicalStatisticsNonparametric (main; the open revisions of the last do not change the cited ids); nothing shared.

Source independence: changed passages only; 2 passages (an import line and a file path), no source text involved; largest share GPV, 5 of 8 in-text locators, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again. [BDGS] and [HG] could not be read.

Research link: Layers 2–4 are the classical uniformity tests (Rayleigh 1919, Kuiper 1960, Watson 1961) surveyed by García-Portugués and Verdebout (2018), §§2–3; Layer 1 gives the likelihood equations Banerjee, Dhillon, Ghosh and Sra (2005) use for clustering. Rests on [GPV] as read and on the README's references.

## Not verifiable

- [BDGS], §2.1 p. 1349, equations (2.4)–(2.5) and Appendix A.1 pp. 1373–1374 (1.2, 1.3): as in the previous review, the journal's host is in no licence class for the sources service; not tried again.
- [HG], §1, p. 2 (1.4): as in the previous review, the DOI resolves to a host in no licence class.
- The credits to `formal-papers-2025`, `formal-papers-2023` and `DGR-Collab-Public`: not opened in this round; the declarations were not opened in the previous one either.

## Source issues

- **Misprint** in García-Portugués–Verdebout arXiv:1804.00286v1 at the heading of §2.3, p. 3: the source says the test is named after "Hodjes" and Ajne; it should be Hodges and Ajne; affects nothing.

## For the human reviewers

- Scope: classical directional statistics. The sources read or cited are a survey (arXiv v1), a JMLR article and a J. Stat. Softw. article; the primary papers (Kuiper 1960, Watson 1961) and Mardia–Jupp are not cited (README References).
- Licence: [BDGS] and [HG] are open-access journals whose hosts the sources service does not classify; neither text was read in either review.
- Reuse: 1.1 is proved without `sorry` in google-deepmind/formal-papers, `PaperLib/Analysis/SpecialFunctions/ModifiedBessel/Ratio.lean` at `91adefe64` (`besselIRatio ν`); the roadmap's statement uses its own definition and name, in a different form.
