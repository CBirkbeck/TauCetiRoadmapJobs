# Review of PressureLawsAndTaggedPacketsPartVII (pull request #8434 at 5d7b690)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which found no finding, and this round read the pull request's title and description against the head and found no sentence the head contradicts and no change left unstated. Both small corrections of the previous review, each to the description, are repaired. There are no findings, no small corrections and no format notes. One fact stays with the human reviewers: the four layers correspond one to one to four files of the formal library.

## Previous findings

- none: the previous report had no finding (R). Its two small corrections are repaired in the description: C01 — it now reads "`Suggested.lean` states no declaration: none of the four headline theorems … is statable at the pins" and "succeeds with no warning"; C02 — it now reads "the one centre where their localisation argument works".

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 localisation at t = 1/2 (description: "the one centre where their localisation argument works") | d = (1/2, 0.1), (0.6, 0.1), (0.4, 0.1) at r = 1 | lo + hi = 1.0, 1.2, 0.8; a = 0.4 gives b = 0.6 ∈ [0.5, 0.7]; a = 0.6 gives b = 0.4 ∈ [0.3, 0.5]; (1 − t + η) ≥ t + η iff t ≤ 1/2 | description agrees with the Check of 1.1 | none |
| 3.9(c) recovery (description: "recovers input levels", "decoding needs no valuation") | ℤ₂, ϖ = 2, L = 2 | 1 + 2·(−1) = −1, level 0; 4 + 2·4 = 12, level 2 = 2·1, inputs level 1; 4 + 2·1 = 6, level 1 < 2, (c) does not apply; Decode(B, h, ϖ) is stated on layers, with no valuation | description agrees with 3.9 | none |
| 2.7 power lemma at 2 (description: "Rows double, giving every order m ≤ L") | L = 1, 2, 4 | cost 4L·e^(−g): 4, 8, 16 e^(−g); width Lw + (L − 1)·2Cg: w, 2w + 2Cg, 4w + 6Cg; outputs y_0, …, y_L | description agrees with 2.7 | none |

The rows of the previous review for the untouched statements stand as in that review, of `5d7b690`. No section changed, so no table of supplier citations is owed.

Description against the head, sentence by sentence: the three end goals and their roadmaps (README Summary; ZerosOfEllipticLFunctions is an open roadmap, RankAndOrderOfVanishing open, TateShafarevichFiniteness on main); the gate step stated by PressureLawsAndTaggedPacketsPartV and proved by PressureLawsAndTaggedPacketsPartX, reached through Part IX's perturbation gate and Part X's seed gate (Summary and Downstream consumers); the prime 2 only (Scope, Boundaries); Layers 1–3 over any field, Layer 4 over a number field (Conventions, "Modes, widths and Bound"); folder contents (README, `Suggested.lean`, `metadata.toml`); no declaration and four headlines named in the docstring (`Suggested.lean`); Needs lines cite only PressureLawsAndTaggedPackets (2 lines), PressureLawsAndTaggedPacketsPartV (12) and PressureLawsAndTaggedPacketsPartVI (11), none on main; consumers Parts IX, X, XII (Downstream consumers). Each holds.

- Automatic checks: all passed at this head, rerun: every counter 0. Dependency check: `depcheck: 112 roadmaps, 506 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 962782003c3a`. Nothing changes outside the folder. No fingerprint of the folder changes.
- Elaboration: `lake env lean` on `Suggested.lean` printed nothing and exited 0 (no declaration, no `sorry`, no warning), as the description's Validation line says.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Source locators and library declarations: none rechecked; no passage of the folder changed. README passages reread for this round: Summary, Conventions, the Check "Why t = 1/2" of 1.1, 3.9 with its locators, the comparison, Downstream consumers, Scope and ownership.
- Cross-roadmap citations: the citation report lists none found nowhere; overlap report: no other open pull request changes this roadmap, no cited id is dropped.
- Filed text: no passage changed since the previous review, which compared 13 sections; departures: none.
- Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartXI (the lists are those of the previous review; no roadmap on main is close by vocabulary); nothing shared.

Source independence: changed passages only: none changed, 0 passages compared; the previous review's result stands (20 passages compared with 2 sources, none shared; largest share OAI26lib, 12 of 12 Locators lines; contents compared with OAI26RHE 3.6.4–3.6.9: independent; Layers 1–4 match OAI26lib's files Tie, Crown, Prefix, Lane in an order the needs force; see the human reviewers).

Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026, unrefereed), Layers 3–4 that of its encoding of initial digits (3.6.8); they feed the seed and perturbation gates behind that collection's results on elliptic L-functions. Rests on the README Summary and OAI26RHE pp. 246–262, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance and fit: all four headlines are proved declarations of github.com/openai/math at 25d68c0 (Knife.diagonal, Crown.make, Decode.recover, Fuel.seed), read there. Field: number theory. No cited author or owner matches the pull request's author.

## Not verifiable

- Whether the formal assembly behind TateShafarevichFiniteness, which the Summary and the description name as an end goal, uses this family's packet estimates: the filed text says so, the roadmap on main does not mention the family, and that assembly of OAI26lib was not traced.
- The description's line on AI assistance (which model ported the package): the board's reports show one independent review round and two red-team rounds of the package, as it says; the model is not recorded where this review can read it.

## Source issues

- none

## For the human reviewers

- Layers 1–4 match OAI26lib's files Gate/Tie.lean, Crown.lean, Prefix.lean and Lane.lean one to one, in order and in scope. The needs force the order, and the filed text (board issue 40973) fixes this division and the numbering §§1–13 that other parts cite.
