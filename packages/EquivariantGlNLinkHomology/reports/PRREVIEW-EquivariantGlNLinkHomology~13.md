# Review of EquivariantGlNLinkHomology (pull request #3924 at 36b20c8)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no findings, and this round read the pull request's title and description against the head and found no sentence that the head contradicts and no change left unstated. The description's hypotheses for the split deformation theorem, its five suppliers, its seven named consumers and its list of theories left outside all agree with the README. No findings, no small corrections, no format notes; nothing is left for a human to decide.

## Previous findings

The previous review, of `36b20c8` (this same head), had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "at N = 2 Khovanov's rank-two Frobenius extensions", by specialization along a monic polynomial (§1.1, `map_circlePolynomial_specialization`) | `N = 2`, `P = x² − hx − t`; `N = 1`, `P = x − a` | `P_2 = x² − e₁x + e₂` with `e₁ ↦ h`, `e₂ ↦ −t` gives `x² − hx − t`; `P_1 = x − e₁`, `e₁ ↦ a` gives `x − a` | agrees with Summary (`h = e₁`, `t = −e₂`) | none |
| Description: split deformation theorem needs unit root differences and, for a repeated root, each `∏_{μ≠λ}(x − μ)^{N_μ}` a square in `R[x]/((x − λ)^{N_λ})`, "as over ℂ" | `ℂ`, `P = x²(x − 2)`; `ℚ`, same `P`; simple roots | `ℂ`: `(i√2(1 − x/4))² = −2 + x` mod `x²`; `ℚ`: needs `a² = −2`, fails, nothing claimed; simple roots: quotient is `R`, no condition stated | the two conditions are those of the Summary and §5.3 | none |
| Description: "generalized Lee theorem … as its separable case" (§5.3) | positive Hopf link, `N = 3` and `N = 2`; a knot | `N = 3`: `9` colorings, `3` in degree `0`, `6` in degree `2·lk = 2`; `N = 2`: `2 + 2`; knot: `N` generators in degree `0` | agrees with §5.3 Checks | none |
| Description: "filtration degrees j_r with their mirror symmetry" (§7.1) | unknot, `N = 2` and `N = 3` | `N = 2`: `j = (−1, 1)`, `−j_{3−r} = (−1, 1)`; `N = 3`: `(−2, 0, 2)`, mirror list the same | holds | none |
| Description: "polynomials in N variables are free of rank N! over the symmetric polynomials" (KLRAlgebras §0.2, for §1.1) | `N = 1`, `N = 2` | `N = 1`: rank `1`; `N = 2`: basis `1, X₁`, since `X₂ = e₁ − X₁` and `X₁² = e₁X₁ − e₂`; rank `2 = 2!` | agrees with the supplier contract | none |

The rows of the previous reviews for the statements of the folder stand as recorded in the previous review, of `36b20c8`; the folder did not change.

- Pull request text: the title ("add") matches a folder that main does not have (1249 inserted lines, no deletion, nothing outside the folder). Sixteen claims of the description were set beside the head: the coefficient ring and labels (Summary, Conventions 1–2), the four named specializations (Summary, §1.1), the three groups of headline results (Summary, §§3.3, 5.3, 6.2, 7.1–7.2), "over ℂ" for the knot invariants (Layer 7, opening sentence), the five suppliers (the five supplier-contract subsections), the owned objects (Scope and ownership, first paragraph), the seven consumers (Downstream consumers), and the three excluded families (Outside this roadmap, "Other types"). None is contradicted. The description posted on the pull request was compared with the copy reviewed: the same text.
- Suppliers named in the description: Foams, KhovanovHomology, SpectralSequencesAndConvergence, DiagrammaticCoherence and KLRAlgebras are all on main, so "no open pull request must merge before this one" is right.
- Cross-roadmap citations: none added or changed; the worker's resolver reports none unresolved.
- Library declarations: `Suggested.lean` is unchanged; the eight elaborated signatures stand as compared before, none losing a section binder.
- Automatic checks: all passed (one note about a bare `import Mathlib`, which is not a remark). Dependency check with the merge order: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else.
- Source locators: the change adds or alters none, so the seeded sample falls in no changed passage.

Overlap check: read Foams (main), GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology as in the previous reviews; no open pull request changes this roadmap, drops an id it cites, or defines an id it cites; nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round; largest share Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each of about 90 locator mentions; no layer was added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), inputs to the sl(N) slice-genus bounds and slice-torus invariants; Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the sources, read at their locators.

## Not verifiable

- Wu, *On the quantum filtration*, Theorem 1.2, cited in §6.2: not among the texts held for this roadmap; untouched by this round.
- Whether the tensor product decomposition holds without the square-root hypothesis: neither the README nor the description claims anything there; not decided.
- The unit decorations for every generating foam of Foams §6: computed for cups, caps and saddles in the previous round; the README makes the general case part of the target.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Definition 3.3, display (3-2), p. 19: the source says the term `k` of the positive crossing carries the shift `q^(k−x)` with `x = b(N−b)`; it should be `q^(k+x)` for the invariance under the first Reidemeister move claimed in Remark 3.8; affects a stated result.

## For the human reviewers

- none
