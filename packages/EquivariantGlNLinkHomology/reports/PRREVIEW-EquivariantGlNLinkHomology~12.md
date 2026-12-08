# Review of EquivariantGlNLinkHomology (pull request #3924 at 36b20c8)

**Verdict:** accepted

**Summary.** Accepted: the six changed lines apply the small correction and the format note of the previous review exactly, and introduce no new defect. The Summary and §6.2 now say that the split deformation theorem computes the abutment only under that theorem's hypotheses (for a repeated root, the square-root hypothesis of §5.2), and the route of §5.2 attaches the exponent `1` to the cup and cap and `−1` to the saddle, which I recomputed. No findings, no small corrections, no format notes; nothing is left for a human to decide.

## Previous findings

The previous review, of `7580dea`, had no findings; its two non-blocking remarks are accounted for here.

- C01 — repaired: §6.2 reads "§5.3 computes when `P` splits and, if some root is repeated, satisfies the square-root hypothesis of §5.2"; the Summary reads "computes when `P` satisfies the hypotheses of that theorem".
- N01 — repaired: "On a `1`-labelled cup or cap it is `1`, and on a saddle between `1`-labelled arcs `−1`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2, "§5.3 computes [the abutment] when `P` splits and … satisfies the square-root hypothesis" | `k = ℚ`, `P = x²(x − 2)`; `k = ℂ`, same `P`; `P = x² − 1`, unknot | over `ℚ`: `g_0 = x − 2`, `(a + bx)² = a² + 2abx` needs `a² = −2`: hypothesis fails, nothing claimed; over `ℂ`: `h = i√2(1 − x/4)`, `h² = −2 + x`; separable: dimension `2` | agrees with §5.3 | none |
| Summary, spectral sequences bullet | hypotheses against the split deformation bullet and §5.3 | bullet: unit root differences and, for a repeated root, each `∏_{μ≠λ}(x − μ)^{N_μ}` a square; §5.3: the same two conditions | agree | none |
| §5.2 route, exponent `χ(F_i) − (χ(W_i) + χ(W'_i))/2` on generators | cup, cap, saddle on two arcs, saddle merging an arc and a circle, birth then merge | cup: `1 − (0 + 0)/2 = 1`; cap: `1`; saddle: `1 − (2 + 2)/2 = −1`; merge: `0 − (1 + 1)/2 = −1`; birth then merge: `1 − 1 = 0`, the identity of an arc | holds | none |

The rows of the previous review, of `7580dea`, for statements this change does not touch stand as recorded there.

- Source locators: the change adds or alters none; the seeded sample falls in the changed passages at §5.2 (a sentence of the roadmap's own route, with no locator) and §6.2 (a hypothesis added to a sentence citing §5.3).
- Cross-roadmap citations: the changed passages add none; the citations of §6.2 (SpectralSequencesAndConvergence §§3.4, 5.1, 5.3) are unchanged.
- Library declarations: `Suggested.lean` is unchanged since `7580dea`; the eight elaborated signatures stand as compared before.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 203 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only.
- Pull request text: the description states the square-root hypothesis for a repeated root and names the Lee–Gornik spectral sequences without claiming a computation of the abutment; it agrees with this head.

Overlap check: read Foams (main), GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology as in the previous review; the change touches no object shared with them, and no open pull request changes this roadmap or drops an id it cites; nothing shared.

Source independence: changed passages only; 3 passages compared with 2 sources (Rose–Wedrich, Robert–Wagner), none shared (the changed sentences are the roadmap's own hypotheses and its own route); largest share Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each of about 90 locator mentions; the change adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), inputs to the sl(N) slice-genus bounds and slice-torus invariants; Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the sources, read at their locators.

## Not verifiable

- Wu, *On the quantum filtration*, Theorem 1.2, cited in the sentence of §6.2 that the change extends: not among the texts held for this roadmap; the change alters only the hypothesis on §5.3, not the locator.
- Whether the tensor product decomposition holds without the square-root hypothesis: the README claims nothing there; not decided.
- The unit decorations for every generating foam of Foams §6: computed for cups, caps and saddles this round; the README makes the general case part of the target.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Definition 3.3, display (3-2), p. 19: the source says the term `k` of the positive crossing carries the shift `q^(k−x)` with `x = b(N−b)`; it should be `q^(k+x)` for the invariance under the first Reidemeister move claimed in Remark 3.8; affects a stated result.

## For the human reviewers

- none
