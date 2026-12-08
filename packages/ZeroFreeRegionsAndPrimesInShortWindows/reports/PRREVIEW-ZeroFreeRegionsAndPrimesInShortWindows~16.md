# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #4687 at f084ad5)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `b7dd0db`, with the pull request's title and description read against this head. No finding and no format note. The description states this folder's one change (the Mellin representation in the remark after 3.2 (e) is now cited at LFunctions §§5.5, 6.13) and the head agrees; the changes made outside the folder since `b7dd0db` (ModularCurves §0.10 and the three roadmaps that now cite it) are described as the head has them. One small correction is carried over and concerns text this pull request does not touch; the human reviewers are told only that the main published source could not be read.

## C01 — Untouched text: 4.4 (c) says the odd theta transformation "is stated here", while LFunctions §6.8 states it as the kernel law over ℚ

A reader of 4.4 (c) (`README.md`, line 819) and of the remark after 3.2 (e) (lines 439–441) would conclude that no roadmap states the theta transformation for odd characters. LFunctions §6.8, `heckeMellinTotal_inv`, at this head gives for a presentation at its conductor exactly one constant `W` in the kernel law of the total kernel under `u ↦ 1/u`, and §6.11 gives `|W| = 1`. The Checks of §6.8 give the series of the odd character mod `4∞` as `2 Σ_{m≥1} χ₄(m) m e^(−πym²)` with scale `4`. In the normalisation of 3.1 this is `θ_χ₄(1/(4t)) = θ_χ₄(t)`, which is 4.4 (c) with `ε(χ₄) = 1`: both sides are `0.0858508338` at `t = 0.3` and `0.1256309965` at `t = 0.7`.

The sentence the pull request changed is true as it stands (§§5.5 and 6.13 hold only the Mellin representation on `Re s > 1`). The smallest repair, for a separate pull request, would be a clause in 4.4 (c) naming LFunctions §6.8 `heckeMellinTotal_inv` (with §6.11) as the general form for both parities, and saying what keeps it from serving 3.2 (a) directly: LFunctions states no identification, at `K = ℚ`, of the total kernel of a Dirichlet character's presentation with `θ_χ` of 3.1 beyond the Check for `χ₄`.

## Previous findings

- The previous review (at `b7dd0db`) had no finding. Its small correction is C01 above, restated because the folder's text is unchanged since; it concerns untouched text. Its remark that the description agrees with the head still holds at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Remark after 3.2 (e): LFunctions §§5.5, 6.13 give the Mellin representation on `Re s > 1` | LFunctions README at this head | §5.5 `exists_mellin_completedHeckeLFunction` ("on `Re s > 1`"); §6.13 `unitaryCompletion_eq_mellin` (section opens "For `Re s > 1`") | resolves |
| 3.2 (a) and 4.4 (c), which the remark is compared with | `χ₄` (`j = 1`, `q = 4`), `t = 0.3, 0.7`, `θ` of 3.1 | `θ(t)`, `θ(1/(4t))`: `0.0858508338`, `0.0858508338`; `0.1256309965`, `0.1256309965` (so `ε(χ₄) = 1`) | holds |
| 3.2 (b)/(d) with (e) | `χ₄`, `s = 2` | integral `0.07289023`; `Γ_1(2)·L(2, χ₄) = (1/(4π))·0.9159656 = 0.07289023` | holds |
| Description: "the Mellin representation is cited at LFunctions §§5.5, 6.13" | folder diff against the base | one line: `§§5.4, 6.8` becomes `§§5.5, 6.13`; 0 headings, 0 Lean declarations changed | agrees |
| Description: LFunctions new declarations, "no declaration is removed" | LFunctions `Suggested.lean`, base against head | the seven named declarations: 0 at the base, 1 each at the head; `norm_rootNumber` keeps its full name `Grossencharacter.norm_rootNumber` | agrees |
| Description: ModularCurves §0.10 requires a normal subgroup and states representability for `G` affine over `S` | ModularCurves README at this head, §0.10 | "closed finite locally free normal subgroup"; "for `G` affine over `S`, prove that the quotient is represented by a scheme" | agrees |

The rows of the previous review for untouched statements stand as in that review, of `b7dd0db`.

- Changes since `b7dd0db`: none in the folder; outside it, the READMEs of ModularCurves, CyclotomicClassGroupsAndStickelberger, FiniteFlatGroupsAndIntegralPadicHodgeTheory and LubinTateFormalModulesAndQuasiCanonicalLifts (§0.10 and its citations), all named in the description as the pull request's own. Nothing outside the folders the pull request names is changed; the family index files of `ShortGRH/` are unchanged.
- Description against the head: the layer and section numbers it names for LFunctions (§§3.2–3.5, 3.8, 5.3–5.5, 6.5–6.13) exist under those subjects; ZerosOfLFunctions on this head names `grossencharacterFEPair` and `heckeMellinTotal_inv` among what it consumes. That #4186, #4189 and #4349 contain this head was not checked (their heads were not among the files read); each merges cleanly with this one.
- Cross-roadmap citations resolved: LFunctions §§5.5, 6.8, 6.11, 6.13 at this head; HalfIntegralWeightModularForms §4.1 (Fricke identity) on this head. No id this README cites is dropped by an open pull request, and this pull request drops none; the nine other open pull requests that change this roadmap merge cleanly with this head.
- Library declarations: none newly cited; `Suggested.lean` unchanged; the six elaborated signatures agree with their README statements, no section binder lost.
- Source locators: none in a changed passage.
- Dependency check: `depcheck: 46 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings (lines 40, 50, 60, 72, 86, 97), nothing else; single `import Mathlib`, no `set_option`.
- Record: the 4 layers of the README at the merge base are kept with their ids and titles; no heading or item removed.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences; nothing shared with the changed passage. The odd theta transformation is shared with LFunctions §6.8, owner LFunctions (C01, untouched text).

Source independence: changed passages only; 1 passage (a citation of two supplier sections) compared with 2 supplier sections, none shared; largest share Montgomery–Vaughan, 11 of 17 mentions of a published source, text not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the README presents the roadmap as the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions: zero-free regions with logarithmic-derivative bounds, primes ≡ 1 in logarithmic windows, zero density for quadratic twists after Jutila 1975 and Heath-Brown 1995, compared in Layer 4 with Montgomery–Vaughan 2007. Rests on the README.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), chapter 10 (Origin of 3.2): paywalled at the publisher; no legal copy read.
- Davenport, *Multiplicative Number Theory* (Origin of 3.2, cited without a locator): paywalled at the publisher; no legal copy read.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan has the largest share of the README's source mentions (11 of 17) and could not be read legally; the changed passage cites no published source.
