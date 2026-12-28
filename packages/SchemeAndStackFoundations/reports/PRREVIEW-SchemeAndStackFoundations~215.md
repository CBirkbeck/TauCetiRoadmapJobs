# Review of SchemeAndStackFoundations (pull request #9800 at 5da47b8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `a882d7d`: one sentence at the end of Layer 3's Dependencies and one at the end of the JacobianChallenge entry of the supplier contracts, each recording that §3.9 uses JacobianChallenge §B.2. Both sentences are true of §3.9 and of JacobianChallenge §B.2 as it is on `main`, the pull request's description agrees with this head, and the nine fingerprint changes are rightly recorded as editorial. Accepted: no finding, no small correction, three format notes (two carried over), none blocking. Nothing is left for a human to decide.

## N01 — `## Downstream consumers` does not name AbelianDualityOnToriPartII, which uses §3.9

AbelianDualityOnToriPartII applies §3.9 to `ℙ¹` over `𝔽_p` with `S = {0, ∞}`, `E = O` and `ω₀ = dT/T`. A sentence such as "AbelianDualityOnToriPartII uses §3.9 for residue duality on the torus over `𝔽_p`" would record it.

## N02 — The second Check of §3.9 separates the two signs only when `char k ≠ 2`

The wrong-sign model pairs to `2`, which is `0` in characteristic 2 (line 7476). Would add "(for `char k ≠ 2`)" to that clause.

## N03 — The new Dependencies sentence names §3.9's outside supplier but not its own §2.10

Layer 3's Dependencies list §2.6 of Layer 2 but not §2.10, which the *Needs:* line of §3.9 cites (Zariski and étale cohomology of quasi-coherent sheaves agree). The added sentence (line 7497) could read "§3.9 needs §2.10 and JacobianChallenge §B.2."

## Previous findings

The previous review (of `a882d7d`) had no finding. Its remarks:

- C01 — repaired: line 7497 "§3.9 needs JacobianChallenge §B.2."; line 11102 "§3.9 uses JacobianChallenge §B.2 (the trace as a sum of residues, the residue theorem and Serre duality through the trace)."
- C02 — repaired: the description now names NeronModelsAndHeightsPartII as the fourth pull request that adds a §3.9, and its shared-folder order places it after this one.
- N01 — not repaired: `## Downstream consumers` does not name AbelianDualityOnToriPartII; N01 above.
- N02 — not repaired: the second Check still reads "without the sign of `dt/t = −du/u` it would pair to `2`"; N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Added contract sentence: §B.2 gives the trace as a sum of residues | JacobianChallenge §B.2 on `main`; `ℙ¹`, class of `(dt/t at 0, 0 at ∞)` | §B.2 defines `tr_{X/k}` as `Σ_x res_x(η_x)` on repartition classes; value `1` on that class | true | none |
| Added contract sentence: §B.2 gives the residue theorem | `ℙ¹`, `η = dt/t`; `η = t^m dt`, `m ≥ 0` | `res_0 = 1`, `res_∞ = −1` (`dt/t = −du/u`), sum `0`; `t^m dt = −u^{−m−2} du`, residue `0` | true; §B.2 states `Σ_x res_x(η) = 0` | none |
| Added contract sentence: §B.2 gives Serre duality through the trace | `ℙ¹`, `F = Ω¹`; `F = O` | `H¹(Ω¹) = k`, `Hom(Ω¹, Ω¹) = k`: `ℓ = c·tr ↔ φ = c`; `H¹(O) = 0 = Hom(O, Ω¹) = H⁰(O(−2))` | true; §B.2 states `serreDuality_exists_trace` for quasi-coherent `F` | none |
| Added Dependencies sentence: §3.9 needs JacobianChallenge §B.2 | the *Needs:* line of §3.9 (line 7461) | cites §2.6, §2.10, §3.1, JacobianChallenge §B.2 and two Tau Ceti declarations; §B.2 is the only other roadmap | true | N03 |
| Fingerprint record: Layer 3 and §§3.1–3.8 editorial | the folder's diff from the merge base | 69 insertions, 0 deletions; no line of §§3.1–3.8, of the layer introduction or of the Examples changed; one Dependencies sentence about §3.9 | editorial is right | none |

The rows for the statements of §3.9 itself, untouched since, stand as in the previous review, of `a882d7d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 (Layer 3 Dependencies, supplier contracts) | JacobianChallenge §B.2 | yes (main) | yes: the trace as `Σ_x res_x` on repartition classes, `Σ_x res_x(η) = 0`, `serreDuality_exists_trace` for every quasi-coherent `F` | proper smooth curves over any field, which covers §3.9's `X` |

- Changed passages: 2 of 2 read in context (README lines 7497 and 11101–11102), each compared with the *Needs:* line of §3.9 and with JacobianChallenge §B.2 on `main`.
- Placement: both sentences stand at the very end of a list of the supplier (Layer 3's `### Dependencies`; the paragraph of `## Exact supplier contracts` that holds the JacobianChallenge entry); no old line changed; no hidden text, HTML comment, gap wording or record line added.
- Cross-roadmap citations resolved: 1 (JacobianChallenge §B.2, heading "B.2 Serre duality through the trace" on `main`).
- Seeded sample: none of the 15 sampled targets lies in the changed lines or is cited by them.
- Pull request text: title and description read against this head. The description states the new section, the References entry and "a sentence each in its Layer 3 Dependencies and its supplier contracts"; the folder's change is 69 insertions, 0 deletions, one heading added, no Lean declaration changed; no change outside the two roadmap folders and the record file. No sentence contradicts the head.
- Fingerprints: 9 transitions, 9 recorded editorial and read as such; each compared with the text on `main`.
- Automatic checks, rerun: `depcheck: 166 roadmaps, 1146 edges, 0 problem(s)`; `sections: 0 finding(s) against 9ba955ae56d7`. `lake env lean` on `Suggested.lean`: exit 0, 66 warnings, all `declaration uses sorry`. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII (the list by results is empty); nothing shared with the changed lines. The id §3.9 is also added by #8224, #8268, #8864 and #9835, on other subjects: the second to merge renumbers its addition and its citations, as the description says.

Source independence: 2 passages compared with 0 sources (changed passages only: two sentences of bookkeeping that cite no source and whose wording is the roadmap's own), none shared; largest share Tate 1968, 2 of 2 locators of the pull request's change, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: §3.9 is Tate's residue form of Serre duality (Tate 1968) on an affine curve with completed supports; AbelianDualityOnToriPartII uses it at `p` for its duality over the torus over `𝔽_p`, which serves Ш and Birch–Swinnerton-Dyer over function fields. Rests on the consumer's README and on Tate 1968.

Scope: mainstream mathematics — residue duality on curves is J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159; venue verified from the masthead of the Numdam copy. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
