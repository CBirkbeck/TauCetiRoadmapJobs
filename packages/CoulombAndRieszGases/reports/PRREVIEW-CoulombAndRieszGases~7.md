# Review of CoulombAndRieszGases (pull request #10680 at ea34a02)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `ea95538`. The change makes the three small corrections of the previous review (the place of the Ginibre bridge in the docstring of `Suggested.lean`, the gloss on the Bakry–Émery criterion in §2.4, two page numbers of [S] in the Conventions); each was checked against the supplier, the pinned library or the text of [S], and no statement, section, declaration or supplier changes. Accepted: no finding; one small correction, to the pull request's description, and one format note in untouched text, neither blocking, with one question carried over. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says the Ginibre eigenvalue density is "still missing", but the pinned Tau Ceti proves it

The first bullet of the description reads "what is still missing, the eigenvalue density of RandomMatrices §5.4, is an ingredient of the proof". At the pin, `TauCeti.Probability.ginibreComplex_eigenvalue_density` in `TauCeti/Probability/RandomMatrices/Ginibre/Eigenvalues.lean` is that density, for measurable statistics of the multiset of characteristic roots, and the same file has the form for the eigenvalues in uniformly random order. A reader of the description would think the bridge of §2.2 waits on a supplier, when its ingredient is available.

The files themselves say nothing untrue: the docstring's new clause, "whose proof uses RandomMatrices §5.4's eigenvalue density", holds as written. The description would be right as: "The matrix law `ginibreComplex` and its eigenvalue density `ginibreComplex_eigenvalue_density` (RandomMatrices §5.4) exist at the pinned Tau Ceti; the density is an ingredient of the proof."

## N01 — Untouched text: README: twenty-two proposed names are in code font

Names such as `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `gasMeasure_eq_ginibreEigenvalueLaw` and `IsThermalEquilibrium.density_boundary_layer` are typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would settle it; this is for a separate pull request.

## Questions for the author

- Untouched text, §1.7: the bounds are stated for every `θ > 2`, as [S, Theorem 2.2] does, while [AS22] normalises the kernel as `|x|^{2−d}`, so that its Theorem 1 for `β > 2` covers `θ > 2(d − 2)` in the README's normalisation. For `d ≥ 4`, does the range `2 < θ ≤ 2(d − 2)` rest on [S]'s statement alone? What stopped me: it needs the proofs of [AS22, §§3–5] reread with a lower threshold, which a review of this change does not do.

## Previous findings

The previous review had no finding. Its remarks at this head:

- C01 (docstring, Ginibre bridge listed as lacking a carrier): repaired. The bridge now stands among the targets left out by choice: "the law of large numbers, the propagation of chaos and the bridge to the Ginibre ensemble, whose proof uses RandomMatrices §5.4's eigenvalue density (§2.2)", and the list of missing carriers ends with `H¹_loc`.
- C02 (§2.4 gloss covering only `s ≥ 0`): repaired. The item now reads "for a strongly log-concave density on a convex domain, vanishing on its boundary or not".
- C03 (two page numbers of [S]): repaired, and now read in the text: "([S, (2.2.3)–(2.2.4)], pp. 39–40)" and "([S], pp. 31, 33, 49, 50)".
- N01 (proposed names in code font): not repaired; untouched text, carried as N01 above.
- The question on §1.7: stands, carried above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.4 gloss: density of the ordered gas "vanishing on its boundary or not" | wall `x_i = x_{i+1}`, `u = x_i − x_{i+1} → 0`: `s = 0`, `s = ½`, `s = −½`, `s = −1` | `e^{−cg(u)}`: `s = 0`: `u^c → 0`; `s = ½`: `exp(−2c/√u) → 0`; `s = −½`: `g(0) = 0`, weight `1`; `s = −1`: `g = −u`, weight `1` | vanishes for `s ≥ 0`, positive for `−1 ≤ s < 0`; both cases occur | none |
| §2.4 gloss: "strongly log-concave", constant `C = (βn^{1−s}κ)⁻¹` against MarkovDiffusionOperators §9.2 | `U = βn^{−s}(∑g + n∑V)`, `V` `κ`-convex; `n = 1`, `V = x²/2` | `g″ = (s + 1)u^{−s−2} ≥ 0` on `−1 ≤ s < 1`; `U − ρx²/2` convex with `ρ = βn^{1−s}κ`; §9.2 gives `1/ρ`; `n = 1`: Gaussian of variance `1/β`, `C = 1/β` | hypothesis of §9.2 met with no boundary condition; constant sharp | none |
| Docstring: Ginibre bridge statable, proof through §5.4 | `d = 2`, `s = 0`, `β = 2`, `V = x²/2`; `N = 1` | gas weight `∏_{i<j}|x_i − x_j|² e^{−N∑|x_i|²}`; pinned density `e^{−∑|z_i|²}∏|z_i − z_j|²` at `z = √N x`: the same; `N = 1`: `π⁻¹e^{−|z|²}` both | agree; carriers `gasMeasure`, `ginibreComplex`, `Matrix.charpoly.roots` all exist | none |
| Conventions: `(2.2.3)–(2.2.4)`, `γ = s + 1 − d`, `k = 1` | [S] p. 39 and p. 40; `d = 1, s = 0`; `d = 2, s = 1` | (2.2.3) `γ = s − d + 1` on p. 39; (2.2.4) `γ = s + 2 − k − d` on p. 40, equal at `k = 1`; `γ = 0` in both instances, inside `(−1, 1)` | pages and formula agree | none |
| Conventions: constants beside the page change, `c_{1,0} = 2π`, `c_{2,1} = 4π`, `κ_{1,0} = π`, `κ_{2,0} = 2π` | the closed forms | `2π^{1/2}Γ(½)/Γ(1) = 2π`; `2πΓ(½)/Γ(3/2) = 4π`; `sΓ(s/2) → 2`: `2π^{1/2}Γ(½)/2 = π`, `4πΓ(1)/2 = 2π` | as stated; the reflowed text is word for word that of `main` | none |
| Conventions: hypotheses (A1)–(A5) at "pp. 31, 33, 49, 50" | printed running heads of [S] v1 | (A1), (A2): p. 31; (A3): p. 33; (A4): p. 49; (A5): displayed at the foot of p. 50, Lemma 2.18 opens p. 51 | as stated | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | MarkovDiffusionOperators §9.2 | yes, on main: "9.2 Log-concave perturbations of Gaussian measures" | yes: `μ = h·γ_ρ`, `h` log-concave, gives `PoincareInequality (1/ρ)` and `LogSobolevInequality (1/ρ)`, with no finiteness outside a convex set assumed | the `*Needs:*` line is unchanged; only the item's gloss changed |

- The diff compared word by word after removing line breaks: four differences, namely "p. 39" to "pp. 39–40", "51" to "50", the gloss of §2.4, and the docstring's two clauses; the rest of the 35 lines is rewrapping. No heading, layer, item, `*Needs:*` line, source or Lean declaration is added, removed or changed; both layers keep their ids and titles.
- Source locators checked against the text: 6 in [S] (arXiv:2407.21194v1), by printed page: (A1)–(A5) and (2.2.3)–(2.2.4).
- Library declarations opened at the pin: `TauCeti.Probability.ginibreComplex` (`TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`), `TauCeti.Probability.ginibreComplex_eigenvalue_density` (`TauCeti/Probability/RandomMatrices/Ginibre/Eigenvalues.lean`), `TauCeti.Probability.poincareInequality_gaussianReal_zero_one` (`TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.lean`).
- Cross-roadmap citations resolved on main: 2 (MarkovDiffusionOperators §9.2; RandomMatrices §5.4, "Circular unitary ensemble, Ginibre and HCIZ", which states the complex Ginibre eigenvalue density).
- Fingerprint record: 21 units, all `editorial`. Twenty change only through the Conventions' two page numbers; §2.4 also through its gloss, a parenthesis describing the supplier's theorem. No hypothesis or conclusion changes, so the kind is right.
- Dependency check: `depcheck: 160 roadmaps, 1108 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ea95538f6e1f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 60 warnings, each "declaration uses `sorry`", no error; no `set_option`, no `lemma`. Only the module docstring changed, so no declaration's type changed and the one-tactic probe and the signature comparison were not repeated. Headline list of the Summary unchanged; the Ginibre bridge is not among its headlines.
- No file changed outside the folder other than the pull request's own fingerprint record; no machine path in the changed files. The description's other sentences agree with the head ("No statement changes", "21 fingerprints", the pages of [S] v1). Downstream use: not repeated (a review of a change that alters no statement and no interface).

Overlap check: read RieszPotentialTheory, LargeDeviations, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, CapacityAndFinePotentialTheory, MarkovDiffusionOperators; Riesz kernels without field: RieszPotentialTheory; the equilibrium problem with an external field and the gas: this roadmap, as RieszPotentialTheory and CapacityAndFinePotentialTheory say; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2, cited here; the change adds no object, nothing newly shared.

Filed text: none found.

Source independence: changed passages only: 3 passages (the two locators of the Conventions, the gloss of §2.4, the docstring's clause on the Ginibre bridge) compared with 1 source ([S], at pp. 31–33, 39–40, 49–51), none shared: the changes are page numbers and two clauses in the roadmap's own words; largest share [S], 85 of 155 locators as counted by an earlier review; contents not compared (the change adds, removes or reorders no layer). [BHS] could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures, after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023), within the theory of Borodachov–Hardin–Saff (2019). Rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Borodachov–Hardin–Saff (Springer Monographs in Mathematics, 2019), Armstrong–Serfaty (Ann. Fac. Sci. Toulouse 31, 2022), Dragnev–Orive–Saff–Wielonsky (Constr. Approx. 57, 2023), García-Zelada (Ann. Inst. Henri Poincaré Probab. Stat. 55, 2019), venues verified in Crossref; [S] is an arXiv preprint beside them. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [BHS], [L]: Springer books behind a paywall; no legal copy read. The change touches none of their locators.
- [BGL], Chapters 4–5 (named in the changed gloss of §2.4): not opened; the gloss was checked against MarkovDiffusionOperators §9.2, which is what the item uses.

Automatic checks set aside as false positives: the scan for TeX-only syntax outside code spans reports sixteen hits on README lines 73–78, where the rewrapped Conventions paragraph breaks five code spans over a line end; a code span may contain a line ending, each formula is still inside its span and renders as on `main`, and the scan reads line by line.

## Source issues

- none

## For the human reviewers

- none
