# Review of CongruenceSpectralGap (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 22 lines changed since `5d4d636`, all of them citations of AutomorphicLFunctionsAndLocalFactors in the README. The one finding of the previous review is repaired: the Dependencies paragraph of Layer 1 now names §AL.3.4.2, which §1.1 uses, and no new problem came with the repair. One small correction (the Dependencies paragraph of Layer 2 still differs from the `*Needs:*` lines of its sections) and four format notes remain, none blocking; nothing is left for a human to decide.

## C01 — The Dependencies paragraph of Layer 2 still omits three sections its `*Needs:*` lines list, and names §AL.2.4.1, which none of them lists

The paragraph (README line 396) now includes §AL.3.9.4, but it still lacks §AL.1.3.5 and §AL.3.3.1 (needs of §2.0, line 348) and §AL.1.4.2 (a need of §2.1, line 370), and it still names §AL.2.4.1 (*The global standard L-function*), which no `*Needs:*` line of the layer lists. A reader who schedules the layer from this paragraph gets a different set from one who reads the sections.

Add the three ids. If the standard conductor `fπ` and `L∞(s,π)` of §§2.1–2.2 are taken from §AL.2.4.1, add it to the `*Needs:*` line of §2.1; otherwise drop it from the paragraph.

## N01 — The `*Needs:*` line of §2.1 now lists §AL.3.9.4 twice

Line 370 has it in the opening list ("… AL.3.6.3 and AL.3.9.4") and again at the end as "AutomorphicLFunctionsAndLocalFactors §AL.3.9.4 (vertical-strip bounds)". One mention suffices; the parenthesis could follow the first.

## N02 — The supplier-contract paragraph keeps commas from removed titles

Line 906: "Use §AL.3.4.2, for local genericity", "§AL.3.9.4, supplies", "§AL.3.9.1, supplies". Remove the commas, or restore the section titles after the ids.

## N03 — Untouched text: bare ids after "its" in the Dependencies paragraph of Layer 2, and three undeclared names in the supplier contracts

Line 396 reads "its AL.3.3.9, AL.3.3.10 and AL.3.6.4, applied in §2.0, and AL.3.9.7"; written as `AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10, AL.3.6.4 and AL.3.9.7` it matches the form the change gave the other lines. In line 906, `rsDatum`, `IsNicePinned` and `LDatum` are declared nowhere (the supplier describes these objects in prose): say they are proposed names, or use the supplier's words.

## N04 — Untouched text: locators of the form `rs96 line N` and `gj78 line N` (§1.2, §2.0, the supplier contracts)

A reader of the published texts cannot resolve them; the equation and page locators beside them suffice.

## Previous findings

- R01 — repaired: line 319 now ends "AutomorphicLFunctionsAndLocalFactors §§AL.1.4.2 and AL.3.4.2", the two sections §1.3 and §1.1 use.
- C01 — repaired: the route of §2.1 now reads "Import AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2 and AL.3.9.4 for global poles, functional equation and strip estimates".
- C02 — partly repaired: §AL.3.9.4 added to the paragraph; §AL.1.3.5, §AL.3.3.1 and §AL.1.4.2 still absent, §AL.2.4.1 still present (C01 above).
- N01 — repaired: `§AL.1.4.2` carries its sign in lines 311, 319, 463 and 489.
- N02 — not repaired: line 906 unchanged (N02 above).
- N03 — not repaired: line 906 unchanged (N03 above).
- N04 — not repaired: the `line N` locators stand (N04 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 1 Dependencies against the needs of §§1.1–1.3 | the three sections | AL ids used: AL.3.4.2 (§1.1), none (§1.2), AL.1.4.2 (§1.3); paragraph: AL.1.4.2, AL.3.4.2 | agree | none (R01 repaired) |
| §1.3 adjoint parameters, cited to §AL.1.4.2 | r=1/5, a=0 | ratios of ±1/5: exponents 2/5, 0, −2/5; AL.1.4.2 with t=−μ: Γ_ℝ(s−2/5)Γ_ℝ(s)Γ_ℝ(s+2/5) | agree | none |
| §2.1 route, strip estimates cited to §AL.3.9.4 | twisted pair (π⊗χ)×π̃ at q; self-pair π×π̃ | π_q⊗χ_q ramified, π_q⊗\|det\|^(it) unramified: outside pole case, third instance of AL.3.9.4 gives bounds; self-pair has pole at 1, no niceness, as its Check says | covers the use | none |
| §2.1 epsilon at q, against §AL.3.9.7 | m=1, 2 at s=1/2 | \|τ(χ)\|^d q^(−d/2)=q^(d/2)q^(−d/2)=1 for d=1, 4; AL.3.9.7: conductor fq^(m²), unit root number | agree | none |
| §2.0 block factor, cited to §AL.3.3.9 | St(2,ρ), e=1, zero shift | shifts 2−h, h=1,2 give ((1−T)(1−p⁻¹T))⁻¹; linear coefficient 1+p⁻¹ = h-sum p⁻¹+1 | agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `5d4d636`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 Needs | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | Γ_ℝ, Γ_ℂ factors of unitary-normalised characters |
| §1.3 Needs | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | *The Gelbart–Jacquet adjoint lift*; heading present at this head |
| §1.3 Needs | AutomorphicFormsOnReductiveGroups §§2.5–2.7 | yes | yes | archimedean parameters, GL₂ modules, globalization |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.4.2 and AL.3.4.2 | yes | yes | AL.3.4.2 gives genericity of cuspidal π and its components |
| Layer 1 Dependencies | AutomorphicFormsOnReductiveGroups §§2.5–2.7 and 3.1; ArithmeticLocallySymmetricSpaces ALS.F.6; GlobalNumberFields Layers 9–10; GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | unchanged by this change |
| §2.0 text and Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10 and AL.3.6.4 | yes | yes | block factors and positivity; unramified twists; pole and positive residue |
| §2.0 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1, AL.3.3.2 and AL.3.6.1; §§AL.1.3.2 and AL.1.3.5 | yes | yes | headings present; unchanged |
| §2.0 Needs | AutomorphicSpectralTheory §7.0b | yes | yes | unit *Unitary induction classification* stands in §7.0b |
| §2.0 Needs | SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2 | yes | yes | *Segments and their two representations* present |
| §2.1 route | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2; §§AL.3.6.1, AL.3.6.2 and AL.3.9.4; §§AL.3.3.9, AL.3.3.10 and AL.3.6.4; §AL.3.9.7 | yes | yes | AL.3.9.4: strip bounds for the completed pair, all ranks |
| §2.1 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.7, AL.3.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1, AL.3.6.2, AL.3.6.3 and AL.3.9.4; §AL.1.4.2 | yes | yes | AL.3.9.4 listed twice (N01) |
| §2.1 Needs | AutomorphicFormsOnReductiveGroups §2.6 | yes | yes | generic unitary dual at the real place |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.2.4.1, AL.3.2.3, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4 and AL.3.9.7 | yes | yes; AL.2.4.1 on no Needs line | C01 |
| Layer 2 Dependencies | AutomorphicFormsOnReductiveGroups §2.6; SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2; AutomorphicSpectralTheory §7.0b; ZerosOfLFunctions Layer 1 | yes | yes | unchanged |
| §3.3 Needs | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | gamma parameters |
| §3.3 Needs | ZerosOfLFunctions Layer 1, items 3 and 5 | yes | yes | Layer 1 is gamma-factor asymptotics; unchanged |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 and §AL.3.9.4; LFunctions Layer 0; ZerosOfLFunctions Layers 1 and 3 | yes | yes | Layer 3 is convexity in vertical strips |

- Source locators checked against the text: 0; the changed lines add no locator, and the sampled targets inside them (1.3, 2.0, 2.1, 3.3) cite lrs95 and rs96, which are not readable.
- Supplier sections opened at this head: AL.1.4.2, AL.3.4.2 and AL.3.9.4 read in full; the headings of AL.1.3.2, AL.1.3.5, AL.2.4.1, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.3.9, AL.3.3.10, AL.3.6.1–AL.3.6.4, AL.3.9.1, AL.3.9.2, AL.3.9.7 confirmed; the supplier's own changes since `5d4d636` lie outside every cited section.
- Library declarations opened: none; `Suggested.lean` is unchanged since the previous review and the targeted build passed at this head.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 55 roadmaps, 203 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 14 units of this folder change, all recorded and read as editorial; each change is a citation id or a section sign, no hypothesis or conclusion.
- Changes outside the folder: the pull request's other roadmap folders and its fingerprint-change record only. `metadata.toml` has `core = true`.
- The pull request's title and description agree with the folder's change: citations only; no section, target, supplier or declaration added or removed.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SchrodingerOperatorsAndSpectralTypes; nothing shared. The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 11 changed lines compared, all supplier section ids and signs, none carrying wording of a source; 0 passages compared with sources, lrs95 and rs96 being unreadable here; the arrangement was not compared, the change adding, removing and reordering no layer.

Research link: the headline is the bound λ₁ ≥ 21/100 for congruence quotients of Luo, Rudnick and Sarnak (1995), through the Gelbart–Jacquet adjoint lift (1978) and Rankin–Selberg positivity of Rudnick and Sarnak (1996); rests on the README's summary and its source list.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the headline is carried by lrs95 (Luo–Rudnick–Sarnak, 1995) and gj78 (Gelbart–Jacquet, 1978) as the README cites them; venues not verified again in this review.

## Not verifiable

- lrs95 (§1, Theorem 1.2, §2.1, Lemma 2.1, Lemma 3.1): no legally readable text; the locators on the changed sections were not checked.
- rs96 (Appendix §5.2, (5.4)–(5.14), Lemma 5.1): no legally readable text; the locator beside the changed lines of §2.0 was not checked.

## Source issues

- none

## For the human reviewers

- none
