# Review of CongruenceSpectralGap (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `26b4db1`, which also read the pull request's title and description against this head. The folder is the one the previous review read, all sixteen sections of AutomorphicLFunctionsAndLocalFactors it cites stand at this head, and no sentence of the title or description is contradicted by the folder's change. Two small corrections and two format notes are carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — In the Dependencies paragraph of Layer 2, the list "SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2" opens with a bare roadmap name, so SR.5.2 can be lost as a supplier edge

The tools that build the prerequisite graph are sure only of the first id of such a list: an id after it with no sign of its own is dropped as soon as this roadmap has a section of that number. No section here is numbered SR.5.2, so no edge is lost at this head. The line (396) is one this pull request rewrites, and it already writes the neighbouring list with the sign; `SmoothRepresentationsOfLocalGroups §§SR.2–SR.3 and SR.5.2` would match it.

## C02 — Untouched text: `README.md`, six supplier lists on `*Needs:*` lines and in Dependencies paragraphs (lines 126, 245, 253, 595, 633, 699) open with a bare roadmap name

They are "UnboundedOperators UO-A01–UO-A03 and UO-D06" (lines 126 and 253), "UnboundedOperators UO-A01–UO-A03, UO-D06 and §0.4" (line 245), and the three EtaleCohomologyFoundations lists beginning "F.0.1–F.0.4, F.0.A1, …" and "F.0–F.6 and F.10" (lines 595, 633, 699). The same loss as in C01 threatens the ids after the first (UO-D06, F.0.A1, F.10, …); none is lost today. This pull request does not touch these lines, so the repair belongs to a separate pull request: `UnboundedOperators §§UO-A01–UO-A03 and UO-D06` (in line 245 followed by `; §0.4`, which is this roadmap's own), `EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, …` and `EtaleCohomologyFoundations §§F.0–F.6 and F.10`.

## N01 — Bare ids after "its" in the Dependencies paragraph of Layer 2, and three undeclared names in the supplier contracts

Line 396 reads "its AL.3.3.9, AL.3.3.10 and AL.3.6.4, applied in §2.0"; written as `AutomorphicLFunctionsAndLocalFactors §§AL.3.3.9, AL.3.3.10 and AL.3.6.4` it matches the list before it. In line 906, `rsDatum`, `IsNicePinned` and `LDatum` are declared nowhere (the supplier describes these objects in prose): say they are proposed names, or use the supplier's words.

## N02 — Untouched text: `README.md`, locators of the form `rs96 line N`, `gj78 line N`, `teschl line N`, `katz-gkm line N`

A reader of the published texts cannot resolve them (29 lines carry one); the section, equation and page locators beside them suffice.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — not repaired: "SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2" stands in line 396 (C01 above).
- C02 — not repaired: the six lists stand on lines the pull request does not touch, for example "UnboundedOperators UO-A01–UO-A03 and UO-D06" in line 126 (C02 above).
- N01 — not repaired: "its AL.3.3.9, AL.3.3.10 and AL.3.6.4" and the three names stand (N01 above).
- N02 — not repaired: the `line N` locators stand (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 root number of the twisted pair, cited to AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 (the id the description's merge-order paragraph speaks of) | q=7, d=2; q=5, d=3 | \|τ(χ)\|^d·(q^d)^(−1/2): 7·7^(−1) = 1; 5^(3/2)·5^(−3/2) = 1; README calls it a unit root number; AL.3.9.7 is "The Rankin–Selberg analytic card" at this head | agree | none |
| `hyperKloosterman_bound` (§4.2b, Deligne's bound) | F=𝔽₃, k=2, r=1; k=1, any F | k=2: ψ(1+1)+ψ(2+2) = ω²+ω = −1, norm 1; bound 2·3^(1/2) ≈ 3.46. k=1: \|ψ(r)\| = 1; bound 1·q⁰ = 1 | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2 | yes | yes | "Global Whittaker factorization": the local genericity §1.1 uses, as read in the previous review; supplier unchanged since |
| §§0.6, 1.3, 2.0, 2.1, 3.3, 3.4, the Dependencies of Layers 1–3 and the supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.1.3.5, AL.1.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.3.9, AL.3.3.10, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.6.4, AL.3.9.1, AL.3.9.4 and AL.3.9.7 | yes | yes, as in the previous review | each id opens exactly one heading of the supplier's README at this head |

- Changed since `26b4db1` in the folder: nothing; outside it: nothing. The head is the one the previous review read.
- Source locators checked against the text: 0; no passage changed and no sampled target falls in a changed passage.
- Supplier sections resolved at this head: 16 ids of AutomorphicLFunctionsAndLocalFactors, one heading each. Library declarations opened at the pin: none new (no Lean statement changed); the four elaborated signatures show no lost binder.
- Elaboration of `Suggested.lean`: three warnings, each `declaration uses sorry`; nothing else; no `set_option`. The automatic checks all passed.
- Dependency check: `depcheck: 161 roadmaps, 896 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base `c1c913c`: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed or added. `metadata.toml` has `core = true`.
- The pull request's title and description against this head: the folder's change is 17 lines of the README replaced, all citations of AutomorphicLFunctionsAndLocalFactors narrowed to sections, as the first bullet says; the one whole-layer citation left ("AL.1–AL.3 owns …", in Scope and ownership, line 831) is a supplier summary, which that bullet says still cite whole layers; AL.3.9.7 is the Rankin–Selberg analytic card at this head, as the merge-order paragraph says. The whole pull request changes 35 READMEs, one per folder it names, and its fingerprint-change record, nothing else. No sentence contradicted, no change of this folder left unstated.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SchrodingerOperatorsAndSpectralTypes; nothing shared. Of the two other open pull requests that change this roadmap, one merges cleanly with this head and the other conflicts only in the Polylogarithms README, which this pull request does not change; nothing in this folder conflicts.

Source independence: changed passages only; no passage changed since `26b4db1`, so 0 passages compared with sources; the arrangement was not compared, the change adding, removing and reordering no layer.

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
