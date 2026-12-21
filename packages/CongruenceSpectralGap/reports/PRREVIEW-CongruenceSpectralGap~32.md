# Review of CongruenceSpectralGap (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `c72263e`, all of them citations of AutomorphicLFunctionsAndLocalFactors in the README. The small correction of the previous review is repaired: the Dependencies paragraph of Layer 2 now lists exactly the sections the `*Needs:*` lines of §§2.0–2.2 list, and the repair introduced no new problem. One small correction (seven supplier lists in untouched text written without a section sign) and two format notes remain, none blocking; nothing is left for a human to decide.

## C01 — Seven supplier lists on `*Needs:*` lines and in Dependencies paragraphs open with a bare roadmap name, so the ids after the first can be lost as supplier edges

The lists are "UnboundedOperators UO-A01–UO-A03 and UO-D06" (lines 126 and 253), "UnboundedOperators UO-A01–UO-A03, UO-D06 and §0.4" (line 245), "SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2" (the Dependencies paragraph of Layer 2, line 396), and the three EtaleCohomologyFoundations lists beginning "F.0.1–F.0.4, F.0.A1, …" and "F.0–F.6 and F.10" (lines 595, 633 and 699). The tools that build the prerequisite graph are sure only of the first id of such a list: an id after it with no sign of its own (UO-D06, SR.5.2, F.0.A1, F.10, …) is dropped as soon as this roadmap has a section of that number. No section of this roadmap carries such a number today, so no edge is lost at this head; the text is untouched by this change, which is why it does not block here.

Write each list with the sign, as the change already did for the AutomorphicLFunctionsAndLocalFactors lists: `UnboundedOperators §§UO-A01–UO-A03 and UO-D06`; in line 245 `UnboundedOperators §§UO-A01–UO-A03 and UO-D06; §0.4` (the last id is this roadmap's own); `SmoothRepresentationsOfLocalGroups §§SR.2–SR.3 and SR.5.2`; `EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, …` and `EtaleCohomologyFoundations §§F.0–F.6 and F.10`.

## N01 — Untouched text: bare ids after "its" in the Dependencies paragraph of Layer 2, and three undeclared names in the supplier contracts

Line 396 still reads "its AL.3.3.9, AL.3.3.10 and AL.3.6.4, applied in §2.0, and AL.3.9.7"; written as `AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10 and AL.3.6.4` it matches the list before it (AL.3.9.7 is already in that list). In line 906, `rsDatum`, `IsNicePinned` and `LDatum` are declared nowhere (the supplier describes these objects in prose): say they are proposed names, or use the supplier's words.

## N02 — Untouched text: locators of the form `rs96 line N`, `gj78 line N`, `teschl line N`, `katz-gkm line N`

A reader of the published texts cannot resolve them (for example lines 80, 291, 554, 908 and the reference list); the section, equation and page locators beside them suffice.

## Previous findings

- C01 — repaired: line 396 now lists "§§AL.1.3.2, AL.1.3.5, AL.1.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4 and AL.3.9.7"; §AL.2.4.1 is gone, and no `*Needs:*` line of the layer lists it.
- N01 — repaired: line 370 names §AL.3.9.4 once, "AL.3.6.3 and AL.3.9.4 (vertical-strip bounds)".
- N02 — repaired: line 906 reads "Use §AL.3.4.2 for local genericity", "§AL.3.9.4 supplies", "§AL.3.9.1 supplies"; "AL.1, Canonical archimedean factors" became "Section AL.1.4.2".
- N03 — not repaired: "its AL.3.3.9, AL.3.3.10 and AL.3.6.4" and the three names stand (N01 above).
- N04 — not repaired: the `line N` locators stand (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 2 Dependencies against the needs of §§2.0–2.2 | the three `*Needs:*` lines | union of AL ids on Needs: 1.3.2, 1.3.5, 1.4.2, 3.2.3, 3.3.1, 3.3.2, 3.3.9, 3.3.10, 3.4.2, 3.6.1–3.6.4, 3.9.4, 3.9.7 (15); paragraph: the same 15 | agree | none (C01 repaired) |
| §2.1 gamma shifts, cited to §AL.1.4.2 | m=2, μ=±1/5 | differences 2/5, 0, 0, −2/5; AL.1.4.2 `Γ_R(s+t)` with t=−shift has poles at shift−2k; largest real part 2/5 < 1 | agrees with the Check of §2.1 | none |
| §2.1 epsilon at q, rank-one input cited to §AL.1.3.5 | m=1, 2 at s=1/2 | \|τ(χ)\|^d q^(−d/2) = q^(d/2)q^(−d/2) = 1 for d=1, 4; AL.1.3.5 at ℚ₃: \|−i·3^(1/2−s)\| = 1 at s=1/2 | agree | none |
| §2.0 block product, cited to §AL.3.3.1 | St(2,ρ) self-pair, zero shift | AL.3.3.1: L(s,π×π′)=∏ over block pairs; one block pair gives ((1−T)(1−p⁻¹T))⁻¹, linear coefficient 1+p⁻¹ | agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.7, AL.3.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1, AL.3.6.2, AL.3.6.3 and AL.3.9.4 | yes | yes | AL.3.9.4 gives the strip bounds of the completed pair outside the pole case; listed once now |
| §2.1 Needs | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | *Canonical archimedean factors*: Γ_ℝ, Γ_ℂ of unitary-normalised characters |
| §2.1 Needs | AutomorphicFormsOnReductiveGroups §2.6 | yes | yes | unchanged by this change |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.1.3.5, AL.1.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4 and AL.3.9.7 | yes | yes | AL.1.3.5 explicit ε-factors; AL.3.3.1 products under normalized induction |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10 and AL.3.6.4 ("its …") | yes | yes | no sign (N01) |
| Layer 2 Dependencies | AutomorphicFormsOnReductiveGroups §2.6; SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2; AutomorphicSpectralTheory §7.0b; ZerosOfLFunctions Layer 1 | yes | yes | unchanged; the SmoothRepresentationsOfLocalGroups list has no sign (C01) |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2, AL.1.4.2, §AL.3.9.4, §AL.3.9.1 | yes | yes | AL.3.9.1 *L-function data and derived products* |

- Source locators checked against the text: 0; the changed lines add no locator, and the sampled target inside them (2.1) cites lrs95, which is not readable.
- Supplier sections opened at this head: AL.1.3.5, AL.1.4.2 and AL.3.3.1 read; the headings of AL.1.3.2, AL.2.4.1, AL.3.2.3, AL.3.3.2, AL.3.3.9, AL.3.3.10, AL.3.4.2, AL.3.6.1–AL.3.6.4, AL.3.9.1, AL.3.9.4, AL.3.9.7 confirmed; the supplier's own changes since `c72263e` (the Layer AL.4 dependency summary and the needs of AL.5.2.2) lie outside every cited section.
- Library declarations opened: none; `Suggested.lean` is unchanged since the previous review and the targeted build passed at this head.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 65 roadmaps, 247 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed.
- Changes outside the folder: the pull request's other roadmap folders and its fingerprint-change record only. `metadata.toml` has `core = true`.
- The pull request's title and description agree with the folder's change: citations only; no section, target, supplier or declaration added or removed.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SchrodingerOperatorsAndSpectralTypes; nothing shared. The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 3 changed lines compared, all supplier section ids, signs and two parenthetical glosses, none carrying wording of a source; 0 passages compared with sources, lrs95 and rs96 being unreadable here; the arrangement was not compared, the change adding, removing and reordering no layer.

Research link: the headline is the bound λ₁ ≥ 21/100 for congruence quotients of Luo, Rudnick and Sarnak (1995), through the Gelbart–Jacquet adjoint lift (1978) and Rankin–Selberg positivity of Rudnick and Sarnak (1996); rests on the README's summary and its source list.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the headline is carried by lrs95 (Luo–Rudnick–Sarnak, 1995) and gj78 (Gelbart–Jacquet, 1978) as the README cites them; venues not verified again in this review.

## Filed text

Filed text: none found.

## Not verifiable

- lrs95 (§2.1, Lemma 2.1): no legally readable text; the locator on the changed section was not checked.
- rs96 (Appendix §5.2, (5.4)–(5.14), Lemma 5.1): no legally readable text; the locator beside the changed line of the supplier contracts was not checked.
- Fingerprint changes: the fingerprint report could not be made, because this head conflicts with the branch it merges into (in AutomorphicGaloisRepresentations and ModularSymbolsPadicLFunctions, not in this folder), so there is no merge to check; the kinds the pull request's record gives were not checked.

## Source issues

- none

## For the human reviewers

- none
