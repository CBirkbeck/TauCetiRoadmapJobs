# Review of CongruenceSpectralGap (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 33 lines changed since `7ae4c71`. All of them lie in the generated `PROGRESS.md` and `STATUS.md`, which came in with a merge of main and are identical to main's; `README.md`, `Suggested.lean` and `metadata.toml` are unchanged since the previous review, and the supplier sections this roadmap cites still state what it uses after the supplier's own changes in this pull request. One small correction and two format notes are carried from the previous review, all on untouched text and none blocking; nothing is left for a human to decide.

## C01 — Seven supplier lists on `*Needs:*` lines and in Dependencies paragraphs open with a bare roadmap name, so the ids after the first can be lost as supplier edges

The lists are "UnboundedOperators UO-A01–UO-A03 and UO-D06" (lines 126 and 253), "UnboundedOperators UO-A01–UO-A03, UO-D06 and §0.4" (line 245), "SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2" (the Dependencies paragraph of Layer 2, line 396), and the three EtaleCohomologyFoundations lists beginning "F.0.1–F.0.4, F.0.A1, …" and "F.0–F.6 and F.10" (lines 595, 633 and 699). The tools that build the prerequisite graph are sure only of the first id of such a list: an id after it with no sign of its own (UO-D06, SR.5.2, F.0.A1, F.10, …) is dropped as soon as this roadmap has a section of that number. No section of this roadmap carries such a number today, so no edge is lost at this head; the text is untouched by this pull request, which is why it does not block.

Write each list with the sign, as the pull request already does for the AutomorphicLFunctionsAndLocalFactors lists: `UnboundedOperators §§UO-A01–UO-A03 and UO-D06`; in line 245 `UnboundedOperators §§UO-A01–UO-A03 and UO-D06; §0.4` (the last id is this roadmap's own); `SmoothRepresentationsOfLocalGroups §§SR.2–SR.3 and SR.5.2`; `EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, …` and `EtaleCohomologyFoundations §§F.0–F.6 and F.10`.

## N01 — Untouched text: bare ids after "its" in the Dependencies paragraph of Layer 2, and three undeclared names in the supplier contracts

Line 396 reads "its AL.3.3.9, AL.3.3.10 and AL.3.6.4, applied in §2.0, and AL.3.9.7"; written as `AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10 and AL.3.6.4` it matches the list before it (AL.3.9.7 is already in that list). In line 906, `rsDatum`, `IsNicePinned` and `LDatum` are declared nowhere (the supplier describes these objects in prose): say they are proposed names, or use the supplier's words.

## N02 — Untouched text: locators of the form `rs96 line N`, `gj78 line N`, `teschl line N`, `katz-gkm line N`

A reader of the published texts cannot resolve them (29 lines of the README carry one, for example lines 80, 291, 554 and 908); the section, equation and page locators beside them suffice.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 — not repaired: the seven lists stand as before, for example "UnboundedOperators UO-A01–UO-A03 and UO-D06" in line 126 (C01 above).
- N01 — not repaired: "its AL.3.3.9, AL.3.3.10 and AL.3.6.4" and the three names stand (N01 above).
- N02 — not repaired: the `line N` locators stand (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 epsilon at q, rank-one input cited to AutomorphicLFunctionsAndLocalFactors §AL.1.3.5, whose neighbouring text the supplier changed (unit volume 1 for `O×`) | d=1, 4 at s=1/2; q=3 quadratic | README: \|τ(χ)\|^d q^(−d/2)=1. AL.1.3.5(ii), c=1, ν=0: \|ω(ϖ)q^(1/2−s)𝔤\|=\|𝔤\|=1; ℚ₃: \|−i·3^(1/2−s)\|=1. Formula (ii) unchanged by the new measure | agree | none |
| Conventions, area of Γ\ℍ (the statement the changed status text cites) | Γ(1), Γ(2) | index of ±Γ: 1 and 6; (π/3)·1=π/3, (π/3)·6=2π; README line 21 says π/3 and 2π | agree | none |
| Summary and §4.4, main term of the even prime-twist average | count of pairs (q,χ), q in (Q,2Q] | (q−3)/2 even nonprincipal χ per q; Σ q/2 over primes in (Q,2Q] ~ (1/2)(3Q²/2)/log Q = (3/4)Q²/log Q; README line 11 the same | agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2 and AL.1.3.5 | yes | yes | the supplier now fixes `O×` volume 1 at finite places; the ε formulas (i)–(iv) of AL.1.3.5 are unchanged, and this roadmap uses only ε and L |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.1.3.5, AL.1.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4 and AL.3.9.7 | yes | yes | all twelve headings present at this head; only AL.1.3.2's surroundings changed since `7ae4c71` |
| §§1.1, 1.2 Needs | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | the supplier's README changed through the merge of main; the heading "ALS.F.6 Automorphic forms, constant terms and cusp forms" stands |

- Changed since `7ae4c71` in the folder: `PROGRESS.md` (+9) and `STATUS.md` (12 lines replaced), both generated and identical to main's; `README.md`, `Suggested.lean` and `metadata.toml` byte-identical to `7ae4c71`. `metadata.toml` has `core = true`.
- Source locators checked against the text: 0; the change adds no locator and no sampled target falls in a changed passage.
- Supplier sections opened at this head: AL.1.3.5 read in full; the hunks of the supplier's change since `7ae4c71` located (the number-field measure paragraph, AL.1.2.1, AL.1.2.3, the Checks of AL.1.3.2, the supplier table); headings of the 16 cited AL sections and of ALS.F.6 confirmed.
- Library declarations opened at the pin: `Subgroup.quotientVolume_univ_eq_withCenter_index_mul` (`TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.lean`), `TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div` (`TauCeti/NumberTheory/DirichletCharacter/PrimeTwistSum/MainTerm.lean`).
- Elaboration of `Suggested.lean`: three warnings, each `declaration uses sorry`; nothing else. The automatic checks all passed.
- Dependency check: `depcheck: 70 roadmaps, 270 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base `c1c913c`: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed or added. Changes outside the folder: the pull request's other roadmap folders and its fingerprint-change record only.
- The pull request's title and description agree with the folder's change (17 lines of the README, all citations of AutomorphicLFunctionsAndLocalFactors narrowed to sections); no section, target, supplier or declaration added or removed. Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SchrodingerOperatorsAndSpectralTypes; nothing shared. The other open pull request that changes this roadmap conflicts with this head only in the Polylogarithms README, which this pull request does not change (it is main's there); nothing in this folder conflicts.

Source independence: changed passages only; the changed lines are generated status and progress text, not the roadmap's prose, and carry no wording of a source; 0 passages compared with sources; the arrangement was not compared, the change adding, removing and reordering no layer.

Research link: the headline is the bound λ₁ ≥ 21/100 for congruence quotients of Luo, Rudnick and Sarnak (1995), through the Gelbart–Jacquet adjoint lift (1978) and Rankin–Selberg positivity of Rudnick and Sarnak (1996); rests on the README's summary and its source list.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the headline is carried by lrs95 (Luo–Rudnick–Sarnak, 1995) and gj78 (Gelbart–Jacquet, 1978) as the README cites them; venues not verified again in this review.

## Filed text

Filed text: none found.

## Not verifiable

- lrs95 and rs96: no legally readable text; no locator of theirs lies in a changed passage, and none was checked.
- Fingerprint changes: the fingerprint report could not be made for this head, so the kinds the pull request's record gives were not checked.

## Source issues

- none

## For the human reviewers

- none
