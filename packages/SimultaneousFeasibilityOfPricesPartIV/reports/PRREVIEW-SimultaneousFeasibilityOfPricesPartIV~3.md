# Review of SimultaneousFeasibilityOfPricesPartIV (pull request #8871 at 28c2280)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 2.4(c), data processing for an arbitrary homomorphism, is stated by no source; the OpenAI collection has the projection case only. Accepted: this report has no finding. It is an incremental re-review; the folder is unchanged since the last review, and this round read the pull request's title and description against the head: every sentence agrees with the README and `Suggested.lean`, and the summary block now states the bank theorem as 5.20 does. The earlier finding on the two suppliers without roadmap text is deferred and stands. There is no small correction and one format note, carried from the last review and not blocking; the scope of 2.4(c), the order of the family and a licence point are left to the human reviewers.

## N01 — The comparison in 2.4 describes another pull request's change

In the Comparison paragraph of 2.4 (line 140), the Shannon statement is located as the section "which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". Once both are on main this reads as history. "EntropyAndSourceCoding §1.4, second statement" would name the same place.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description's summary block now reads "has a wallet bank for those laws; the bank it builds has the wallets of states as its good wallets", as 5.20 and the README's first headline do.
- N01 — not repaired: line 140 still reads "which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1"; written again as N01 above.

## Verified sound

**Adversarial pass** (the diff changes no statement; rows for the two statements the description's text cites, values computed this round).

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 2.4(c), in its Shannon reading H(φ(X−Y)) + H(X) ≤ H(X−Y) + H(φX) | ℤ/2, X, Y uniform, φ = 0 and φ = id; ℤ/4 → ℤ/2, X uniform on {0, 2}, Y uniform on {0, 1} | φ = 0: 0 + 1 ≤ 1 + 0; φ = id: 1 + 1 ≤ 1 + 1; reduction: X − Y uniform on 4 values, 1 + 1 ≤ 2 + 0 (bits) | holds, with equality; description says "any `AddMonoidHom`", as README line 133 | none |
| 5.20 as the description states it | description's block and prose against README line 8, 5.20 and the module docstring | all four: existence of a wallet bank for the extra laws from readiness alone; "wallets of states as good wallets" said of the bank built, not of every bank | agree | none |

The rows for the untouched statements stand as in the previous review, of `28c2280`, and so does its table of the Needs lines' supplier citations (`| section | cites | found | states what is used? | note |`): no section changed, and the three cited suppliers are still open pull requests whose heads the section check read (PressureLawsAndTaggedPackets, SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPacketsPartIV).

- The pull request's text: title (adds a roadmap: the folder is not on main, 698 added lines, no Lean declaration) and 22 sentences of the description read against the head. Checked: five headlines named in the module docstring; the three Needs-line suppliers and the three Mathlib names (lines 149 and 480); SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts on no Needs line (21 Needs lines read); the eight other roadmaps the description names are exactly the README's other roadmap names, in the roles it gives them; folder holds README, `Suggested.lean`, `metadata.toml`; the board's record shows one independent review of the package and two red-team rounds.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 124 roadmaps, 600 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the three suppliers read at their open heads. No change outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`: exit 0, no message. The file declares nothing; no one-tactic probe applies. `metadata.toml`: `math.NT`, `core = true`.
- Source locators: none rechecked (no passage changed); the seeded sample falls wholly in untouched sections, verified in the previous review.
- Filed text: 0 sections compared (no passage changed since `28c2280`, where 21 were compared with board issue 41543); departures: none.
- Fingerprints: no unit of the folder changes fingerprint; there is no record to read.

Overlap check: read SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV and ActivationOfProjectedProductsPartV (no roadmap on main is close); cuts, deals and the twelve laws at a state: SimultaneousFeasibilityOfPricesPartIII, cited; data processing on traces: this roadmap; the wallet bank as a structure: SimultaneousFeasibilityOfPrices, cited (D01). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 0 passages compared (the folder is unchanged); as in the previous review, largest share OAI26lib, 20 of 34 locators; the arrangement was not compared again (no layer added, removed or reordered): independent.

Research link: Layers 1–5 build the wallet bank through which the formal library recasts the proof of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026, unrefereed), a step toward finiteness of Tate–Shafarevich groups; rests on the README's Summary and OAI26TSF Section 9.3 (pp. 242–256).

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for headline 2.4(c), data processing for an arbitrary homomorphism of abelian groups: no refereed source states it, and the OpenAI collection (decision 1) has only the projection case (IPC/DPI.lean, `dpi`). Field: mathematics. The other four headlines and the central notions are carried by the collection at commit 25d68c0 (IPC/Bank.lean `Ready.bank`; Peel, Produce, Execute), which decision 1 covers. Both sources are unrefereed. No cited author matches the pull request's author.

## Not verifiable

- ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices have no text in the roadmap repository (D01); the description's account of what they supply was compared with the README only.
- The description's sentence that the three end goals are reached by formal assemblies in the collection was compared with the README's Summary, not with the collection.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.4(c) (README line 133), data processing for any homomorphism of abelian groups, is carried by no source; the collection's `dpi` (IPC/DPI.lean) is the projection case. The other four headlines fall under decision 1.
- Order: SimultaneousFeasibilityOfPrices (accepted board design, no pull request) and ActivationOfProjectedProducts (no accepted design on the board) define every headline's objects and are on no Needs line; the description says this pull request merges after both.
- Licence: OAI26TSF and OAI26lib are machine-written and unrefereed, in openai/math under Apache-2.0 according to the roadmap's manifest; `Suggested.lean` declares nothing.
