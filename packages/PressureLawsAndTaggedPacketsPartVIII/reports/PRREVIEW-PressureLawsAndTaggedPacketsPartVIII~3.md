# Review of PressureLawsAndTaggedPacketsPartVIII (pull request #8441 at a22628c)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of an unchanged folder, whose purpose was to read the pull request's title and description as they stand now against this head. Every sentence of the description agrees with the README, `Suggested.lean` and the open suppliers, and the small correction of the previous review (the verb about PressureLawsAndTaggedPacketsPartX) is repaired. There are no small corrections and no format notes; one licence fact is left for the human reviewers, as before.

## Previous findings

- C01 — repaired: the description's **Why Tau Ceti wants it.** now says that PressureLawsAndTaggedPacketsPartX is "planned to prove" the step of the argument that PressureLawsAndTaggedPacketsPartV states, which is what the README's Summary says ("is planned to prove").

The previous report had no finding (no R item).

## Verified sound

| statement | instances tried | values computed (README or description / recomputed) | result | change |
| --- | --- | --- | --- | --- |
| 3.6(b) closeness, `Compatible.close` (description: "compatible shares nearly coincide", Cramer's rule) | d = u − v, ρ = 32 | abs(d·s), abs(d·t) ≤ 8ε, Σd = 0; abs(d_0) ≤ 8ε·12Θ/γ² = 96εΘ/γ², abs(d_2) ≤ 192εΘ/γ²; ln 192 ≈ 5.26 ≤ (10⁹ − 10⁷ − 513)·32 | holds | none |
| 1.1(d) signs (description: "equal to −2 times the slice") | x = 1; positive x with x² = 1 | x³ = x, three selections each s_p x: s_p x − 3s_p x = −2s_p x; x = 1: 0 = −2·0 | holds | none |
| 3.8(d) (description: "drops the library's characteristic-zero hypothesis") | char 2, char 3 | char 2: (−2)⁻¹ = 0 and s_p(v) = s_p(1) = 0, so 0 = 0; char 3: (−2)⁻¹ = 1 | holds | none |
| 1.1(g) (description: "the triform laws hold at every knife") | κ = (0.5, 0.1), c = 0.7 | 0.6 < 0.7 and 0.3 < 0.4; (b), (c), (d), (f) use only the form property and sel(x, 1) = s_p x | holds | none |
| description, dependency paragraph | README *Needs* lines and supplier contracts | Part V §§2.3–2.4; Part VI §§1.2–1.6, 2.7, 3.9, 3.13 / same eight sections of Part VI and two of Part V | agrees | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `a22628c`.

No section changed, so no changed section cites another roadmap and the table of supplier citations of the previous review stands as it is.

The description, sentence by sentence, against this head: the summary block's three end goals, the roadmaps that state them and the chain through PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartX are those of the README's Summary; the triform, tiles, closeness, patches, folios and reference folio are 1.1(a), (d), 2.5(d), 3.6(b), 3.7, 3.8(c)–(d); "not the manuscript's six-axis separation" is the comparison in the locators of 2.5; `Matrix.adjugate_mul` is in the supplier contracts; the folder holds README, `Suggested.lean` and `metadata.toml`; the Lean imports two Mathlib modules and no roadmap; the roadmaps sorted as consumers, end goals, a boundary and names for comparison are so used in the README; the validation figures hold (below). The text says that the pull request adds a roadmap, which it does; no section, declaration or supplier was removed.

- Source locators checked against the text: none anew (no passage changed); the eight sampled sections stand as checked at `a22628c`.
- Library declarations opened at the pin: none anew; `Suggested.lean` re-elaborated against the pins.
- Cross-roadmap citations resolved: PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI at their open heads (aa68aba, 513bead) by the section check; PressureLawsAndTaggedPacketsPartIX read at its open head for the description's chain (its Summary and its consumer paragraph name PressureLawsAndTaggedPacketsPartX as the proof of the gate step and take the triform, patches and folios from here); ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open pull requests, TateShafarevichFiniteness is on main, PressureLawsAndTaggedPacketsPartX is planned on the board.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 108 roadmaps, 492 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 5417c4d6ebdd`. No supplier gap, no fingerprint change, no change outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean` gives one warning, the `sorry` of `Compatible.close`; no `set_option`, no sorry'd data.
- Filed text: 8 sections compared at `a22628c` by the previous review (board issue 40984); no passage changed since; departures: none.
- Overlap check: read PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIV; nothing shared (as at the previous review; no open pull request changes this roadmap or drops an id it cites).
- `metadata.toml`: `topic = "math.NT"` with `core = true`.

Source independence: changed passages only: 0 passages changed, so none compared anew; at `a22628c` 18 passages were compared with 3 sources, none shared; largest share OAI26lib, 8 of 18 locators; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the layers are the ternary step (Lemma 3.122, Definitions 3.123–3.124, the paragraph "Three slots") of OpenAI's unrefereed 2026 manuscript on the Riemann hypothesis for elliptic curves over ℚ, in the form of its Lean library; PressureLawsAndTaggedPacketsPartIX uses it toward the gate step. No refereed source found. Rests on the README's Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and fit: the central notions and headlines are OAI26lib declarations (tri.sign, decompose, Compatible.close, Game.folio); 3.8(d) and the other general forms drop a library hypothesis, with the derivation written. Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- The Conventions' remarks that tiles and Funded here differ from those planned in PressureLawsAndTaggedPacketsPartX, stencils and fences from those of ActivationOfProjectedProductsPartIV, and folios from those of ObstructionToMixing: these have no README to read. The remarks state no result.
- The description's sentence on AI assistance (which model ported the package, after how many rounds) is a statement about the process, not about the change; it was not checked.

## Source issues

- none

## For the human reviewers

- Sections 1.1–3.8 restate, file by file, OAI26lib's Gate/Triform, Binning, Preparation, Separation, Triangle, Simplex and Patch.lean (openai/math at 25d68c0, Apache-2.0), with routes adapted from its proofs; `Interior` and `Compatible.close` in Suggested.lean share their names with that library's declarations.
