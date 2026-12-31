# Review of CoulombAndRieszGases (pull request #10627 at e5220ee)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `0c7c5a9`. The change rewords the opening sentence of the README's Summary and adds `core = true` to `metadata.toml`; the new sentence is true of the layers, no statement, section, declaration or supplier changes, and the 21 fingerprint changes are rightly recorded as editorial. Accepted: no finding; three small corrections and one format note, all in untouched text and none blocking, with one question carried over. Whether the roadmap is core, which reverses an earlier classification, is left to the maintainers.

## C01 — Untouched text: `Suggested.lean`, module docstring: the Ginibre bridge is listed as lacking a carrier, but the Ginibre matrix law is in the pinned Tau Ceti

The last clause of the docstring's list (line 37) puts "the bridge to the Ginibre ensemble (§2.2)" among the targets that "lack a carrier at the pinned revisions". What it names as missing, RandomMatrices §5.4's eigenvalue density, is a theorem, not a carrier: `TauCeti.Probability.ginibreComplex` is defined in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin. For a separate pull request: move the bridge to the targets left out by choice, naming §5.4 as what its proof uses, or state it.

## C02 — Untouched text: README §2.4: the gloss on the Bakry–Émery criterion describes only the case `s ≥ 0`

The Poincaré and logarithmic Sobolev item (line 1077) describes the supplier's theorem as the criterion "for a density vanishing on the boundary of a convex domain". For `−1 ≤ s < 0` the kernel is finite at the origin (`g(0) = 0`), so the density of the ordered gas is positive on the walls `x_i = x_{i+1}`. The item itself is unaffected, since MarkovDiffusionOperators §9.2 takes any log-concave density. For a separate pull request: "for a log-concave density on a convex domain, vanishing on its boundary or not".

## C03 — Untouched text: README, Conventions: two page numbers of [S] are off by one

"([S], pp. 31, 33, 49, 51)" for the hypotheses on `V` (line 92) and "([S, (2.2.3)–(2.2.4)], p. 39)" (line 71) stand as an earlier review found them: (A5) is displayed at the foot of p. 50, and (2.2.4) is on p. 40. I did not reopen [S] this round; the two readings are that review's. For a separate pull request: "pp. 31, 33, 49, 50" and "pp. 39–40".

## N01 — Untouched text: README: twenty-two proposed names are in code font

Names such as `gasEnergy_convexCombination`, `gasPotential_uniformSphere` and `IsThermalEquilibrium.density_boundary_layer` are typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would settle it at the place of use.

## Questions for the author

- Untouched text, §1.7: the bounds are stated for every `θ > 2`, as [S, Theorem 2.2] does, while [AS22] normalises the kernel as `|x|^{2−d}`, so that its Theorem 1 for `β > 2` covers `θ > 2(d − 2)` in the README's normalisation. For `d ≥ 4`, does the range `2 < θ ≤ 2(d − 2)` rest on [S]'s statement alone? What stopped me: it needs the proofs of [AS22, §§3–5] reread with a lower threshold, which this review of a five-line change did not do.

## Previous findings

The previous review, of the pull request that added the roadmap, had no finding. Its three small corrections, its format note and its question lie in text this change neither touches nor affects; each stands at this head as quoted above (C01–C03, N01 and the question) and is a remark for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary, new sentence: "equilibrium problems of potential theory, obstacle problems, large deviations, and functional inequalities in dimension one" | each clause against the section headings | §§1.2–1.3 equilibrium and thermal equilibrium; §1.6 obstacle problem; §2.2 large deviation principle; §2.4 one-dimensional gases only | every clause names a section; none names something absent | none |
| Summary: Coulomb case `s = d − 2` of `g = |x|^{−s}/s` (cited by the changed sentence) | `d = 3`; `d = 2` | `d = 3`: `g = 1/|x|`, `Δg = −4πδ`, `|S²| = 4π`; `d = 2`: `s = 0`, `g = −log|x|`, `Δg = −2πδ`, `|S¹| = 2π` | agrees with the Conventions' `c_d = |S^{d−1}|` | none |
| Summary: speed `βN^{2−s/d}` against `θ = βN^{1−s/d}` | `H_N ≈ N²E` in the Gibbs weight | `βN^{−s/d}·N²E = βN^{2−s/d}E = θN·E` | the two normalisations agree | none |
| §2.4 constant `C = (βn^{1−s}κ)⁻¹` ("functional inequalities in dimension one") | `n = 1`, `V = x²/2` (`κ = 1`) | weight `exp(−βx²/2)`: Gaussian of variance `1/β`, optimal Poincaré constant `1/β`; formula gives `(β·1·1)⁻¹ = 1/β` | equal, and sharp | none |
| `core = true` against the filing rule | sections by area | Layer 1: 7 of 11 sections (kernels, equilibrium measures, extension, obstacle problem, thermal approximation); Layer 2: Γ-convergence, large deviations, exact laws, functional inequalities; no lattice, no infinite-volume measure | key is valid (never `core = false`); the classification is for the maintainers | none |

- The diff: README lines 3–5 (one sentence replaced by two) and one line of `metadata.toml`; no heading, layer, item, `*Needs:*` line, source or Lean declaration added, removed or changed; both layers of the README at the merge base keep their ids and titles. The changed passage cites no other roadmap, so no table of supplier citations is owed.
- Fingerprint record: 21 units, all `editorial`; the text of every unit is identical at the merge base and at the head (the diff touches only the opening), so the kind is right.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 0c7c5a9b51dd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 60 warnings, each "declaration uses `sorry`", no error; no `set_option`, no `lemma`. The file is untouched, so no one-tactic probe was repeated.
- Library declarations opened: 1 (`TauCeti.Probability.ginibreComplex`, `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`). Source locators: none falls in the changed passage; none reopened.
- Pull request text against the head: the earlier classification it quotes is in the table of the pull request it names, word for word; the five neighbours it calls core carry `core = true` on main; CurieWeissModel and NBodyProblemAndCentralConfigurations carry no key; RandomMatrices §§9.2–9.3 are "Beta gases and the logarithmic energy" and "Empirical-measure large deviations"; "seven sections of eleven" and "21 fingerprints" are right. No sentence is contradicted.
- No file changed outside the folder other than the pull request's own fingerprint record; no machine path in the changed files.
- Downstream use: not repeated (a review of a change that alters no statement and no interface).

Overlap check: read RieszPotentialTheory, LargeDeviations, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, CapacityAndFinePotentialTheory; Riesz kernels with `s > 0` without field: RieszPotentialTheory; the equilibrium problem with an external field and the gas: this roadmap, as RieszPotentialTheory and CapacityAndFinePotentialTheory both say; logarithmic energy without field: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials; the change adds no object, nothing newly shared.

Filed text: none found.

Source independence: changed passages only: 1 passage (the Summary's opening two sentences) compared with 0 sources: it carries no locator and is a list of four standard subject names followed by a seven-word sentence, so the mathematics leaves nothing to copy, and no source text was reopened for it; largest share [S], 85 of 155 locators as counted by the earlier review; contents not compared (the change adds, removes or reorders no layer). [BHS] could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures, after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023), within the theory of Borodachov–Hardin–Saff (2019). Rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Borodachov–Hardin–Saff (Springer Monographs in Mathematics, 2019), Armstrong–Serfaty (Ann. Fac. Sci. Toulouse 31, 2022), Dragnev–Orive–Saff–Wielonsky (Constr. Approx. 57, 2023), García-Zelada (Ann. Inst. Henri Poincaré Probab. Stat. 55, 2019), venues verified in Crossref; [S] is an arXiv preprint beside them. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [BHS], [L]: Springer books behind a paywall; no legal copy read, in this round or earlier.
- [S], pp. 39–40 and 49–51 (C03): not reopened this round; the page readings are the earlier review's.

## Source issues

- none

## For the human reviewers

- Core key: `metadata.toml` gains `core = true`. An earlier maintainers' classification left this roadmap unmarked as "Mathematical physics: statistical mechanics of Coulomb and Riesz gases"; the description asks a maintainer to revisit it. Seven of eleven sections are potential theory and elliptic PDE; the four others concern Gibbs measures of a continuum model.
- Not tested: [BHS] carries 25 of 155 locators and its text could not be read; the change touches none of them.
