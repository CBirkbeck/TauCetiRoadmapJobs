# Review of RandomMatrices (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `90c5486`: the complex Ginibre eigenvalue density of §5.4 is now declared in `Suggested.lean`, carries a locator (Khoruzhenko–Sommers (18.2.3)) with its reference entry, and the Tau Ceti contract line gives the full name and file. I recomputed the Lean statement's constant and its degenerate cases, read the locator in the source, and reran the automatic checks, the dependency check and the elaboration; the three remarks of the previous review are repaired and no repair introduced a problem. There is no finding: the folder is accepted, with one small correction (the pull request's description), not blocking, and nothing is left for a human to decide.

## C01 — The description does not say that `Suggested.lean` gains a declaration, and its "second commit" sentence is out of date

The RandomMatrices bullet of the description says that §5.4 states the complex Ginibre eigenvalue density, a §9.4 paragraph and a Downstream bullet; at this head the folder also adds the theorem `ginibreComplex_eigenvalue_density` to `TauCetiRoadmap/RandomMatrices/Suggested.lean` (with the import of `TauCeti.Probability.RandomMatrices.Ginibre.Basic`) and a reference entry for Khoruzhenko–Sommers. A reader of the description alone does not learn that the acceptance file changed. Appending to the bullet "`Suggested.lean` states it as `ginibreComplex_eigenvalue_density`, with the locator Khoruzhenko–Sommers (18.2.3)" would do.

The sentence "please review only the second commit" no longer describes the branch: it has four commits, and the RandomMatrices change lies in the second and the third. "Review the commits after the first RieszPotentialTheory commit" or simply dropping the sentence would be right.

## Previous findings

The previous review (of `90c5486`) raised no finding; its two small corrections and one format note are accounted for here.

- C01 — repaired: `ginibreComplex_eigenvalue_density` is declared in `Suggested.lean` (Layer 5), in the multiset form the README's "symmetric bounded measurable `F`" describes; the module docstring lists it.
- C02 — repaired: §5.4 now ends "(Khoruzhenko–Sommers, (18.2.3), after Ginibre)", and the References carry the entry with arXiv:0911.5645.
- N01 — repaired: "Ginibre: `TauCeti.Probability.ginibreComplex` (`TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`)".

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `ginibreComplex_eigenvalue_density` (new, §5.4): constant | `n = 0, 1, 2`, general `n` | `∏_{k∈range n}(k+1)! = ∏_{k=1}^n k!`; `∫ e^{-∑|z|²}|Δ|² = n!∏_{k<n} πk! = π^n∏_{k=1}^n k!`; `n = 2`: `2π²` both sides | density has mass 1; equals README `ϕ_n` | none |
| same: `n = 0` | empty matrix | charpoly `= 1`, roots `= 0`; left `G 0` (law is a point mass); right `G 0 · (1·1)⁻¹·e⁰·1` over the one-point space | equal | none |
| same: `n = 1` | `G {z} = g(z)` | left `∫ g d N_ℂ(0,1)`; right `∫ g π⁻¹e^{-|z|²}`; `properComplexGaussianScalar` is the proper complex Gaussian of covariance 1 | equal; variance `1/2` would give `e^{-2|z|²}` | none |
| same: hypotheses and generality | `hG`, `hb`; pairs `i < j` | `G ∘ (multiset of z)` ranges over exactly the symmetric measurable `F`; bounded × integrable density is integrable; `∏ i, ∏ j ∈ Ioi i` runs over `i < j` once | README statement and Lean agree; no junk value enters (card of roots is `n` over `ℂ`) | none |
| same: one-tactic probe | `first \| simp \| rfl` on a copy of the file | goal left unsolved | not padding | none |
| §5.4 locator, Khoruzhenko–Sommers (18.2.3) | arXiv v1, `KS line 104–110` | symmetric `f`, weight `e^{-∑|zⱼ|²}∏_{i<j}|zᵢ-zⱼ|²`, constant `π^N` times a product of factorials up to `N`, measure `exp(-Tr JJ†)` (18.2.1), credited to Ginibre | supports the statement as written | none |
| §10.3 (cites §5.4 as a check) | `n = 1` | `ϕ_1 = π⁻¹e^{-|z|²}`, as the Layer 10 example | consistent | none |
| CoulombAndRieszGases §2.2 (cites §5.4) | `β = 2`, `V = |x|²/2` | uses eigenvalues "in uniformly random order" scaled by `N^{-1/2}`: the exchangeable form §5.4 states | the citation still fits | none |

The rows for the untouched statements stand as in the previous review, of `90c5486`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.4 | RepresentationTheory/CompactGroups | yes, on main | yes (Haar measure on `U(n)`) | untouched citation; the change adds no need |
| From Tau Ceti | `TauCeti.Probability.ginibreComplex` | yes, `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin | yes: product of `properComplexGaussianScalar` entries, as a matrix | library declaration |

- Source locators checked against the text: 1 (Khoruzhenko–Sommers (18.2.3), with (18.2.1)–(18.2.2) for the normalisation), the only locator the change adds. Seeded sample: none of the fifteen sampled sections is changed.
- Library declarations opened at the pin: `TauCeti.Probability.ginibreComplex` and `ginibreComplex_def` (`TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`), `properComplexGaussianScalar` (`TauCeti/Probability/Distributions/Gaussian/ProperComplex/Basic.lean`); no eigenvalue density of a Ginibre matrix in the pinned Mathlib or Tau Ceti (the search hits for the new theorem are Gaussian density lemmas only).
- Cross-roadmap: no other roadmap, on main or open, declares or states the Ginibre eigenvalue density; CoulombAndRieszGases (this pull request) cites §5.4 and declares nothing of that name. The four other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped anywhere.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no item removed.
- Automatic checks at this head: the worker's all pass; dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: exit 0, 19 `declaration uses sorry` warnings and nothing else (18 before, one new theorem). The elaborated type of the new theorem was compared with §5.4: it has no section binder to lose and matches.
- Pull request text: the title and the RandomMatrices bullet agree with the head except as in C01; the only changes outside the folder are in the pull request's own seven other folders.

Overlap check: read FreeProbability, DysonBrownianMotion, MathematicalStatisticsHighDimensional; nothing shared with the changed passages. With CoulombAndRieszGases (same pull request): RandomMatrices owns the Ginibre eigenvalue density (§5.4); CoulombAndRieszGases cites it.

Source independence: changed passages only; 2 passages (the §5.4 sentence, the new docstring) compared with 1 source (Khoruzhenko–Sommers), none shared beyond the formula itself; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws as in Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010); the changed §5.4 density is Ginibre's (1965), used by Serfaty's Coulomb-gas theory. Rests on the README's sources and the two texts read.

## Not verifiable

- The printed Oxford Handbook chapter: not opened (paywalled); (18.2.3) was read in arXiv:0911.5645v1, which the reference entry names and whose equations carry the chapter's numbering.
- Ginibre (1965), the original source of the density: not opened; the formula was computed and read in Khoruzhenko–Sommers.

Automatic checks set aside as false positives: a hand run of the checks on this folder alone reports the pull request's own seven other roadmap folders as changes outside the folder; they are named as the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
