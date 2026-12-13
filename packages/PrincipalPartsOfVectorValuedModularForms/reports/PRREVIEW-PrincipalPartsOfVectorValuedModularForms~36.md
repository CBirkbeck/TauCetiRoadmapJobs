# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 7c9dba5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 12 README lines changed since `3bbff58`. The previous review had no finding; this head applies its small correction (the description now says the pull request adds the whole roadmap folder) and its format note (the heading of §1.2 counts six targets, the two dependency paragraphs say "alternative", the two sentences about which copy of Röhrl was read are gone), and the changes introduce nothing false. No finding, no small correction and no format note; the questions for the human reviewers stand as before.

## Previous findings

- none — the previous report (of `3bbff58`) had no finding.
- C01 of that report — repaired: the description reads "This pull request adds the complete PrincipalPartsOfVectorValuedModularForms roadmap folder: README.md, Suggested.lean and metadata.toml. Since the previous head only README.md changes".
- N01 of that report — repaired: "### 1.2 Actual full-rank columns: six explicit existence targets" (followed by 1.2a–1.2f); "The alternative §1.2e branch", "The alternative §1.2f branch"; no sentence names the translation.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2f, sentence beside the edited one: separately chosen row gauges do not control the matrix and its inverse | `H` with rows `(1,1)` and `(1,1+u^N)`, N=1, 5 | each row holomorphic and nonzero at 0 (gauge 0); `det H=u^N`; `H⁻¹=u^{-N}[[1+u^N,−1],[−1,1]]`, pole of order N | true: the pole order of `H⁻¹` is not bounded by row data; a common matrix gauge is needed | none |
| §1.2 heading: six existence targets | count of subsections under §1.2 | 1.2a, 1.2b, 1.2c, 1.2d, 1.2e, 1.2f = 6 | true | none |
| Dependency paragraph on §1.2e: edge from ModularCovariantDifferentialEquations §3.6 | weight differences 4, 6, 8, 10, 2 in `K−(k+2j)=4a+6b` | (1,0), (0,1), (2,0), (1,1); 2 has no solution, excluded by "≥4" | true; §3.6 nowhere uses this roadmap's surjectivity, index or basis, so the edge is one-way | none |
| Dependency paragraph on §1.2f: edges from ComplexComparisonPartII C5.6, C1.9(ii) | headings on main | "C5.6 Regular singular connections and Deligne's Riemann–Hilbert theory", "C1.9 Projective and proper coherent GAGA" present | true; neither cites this roadmap | none |
| References bullet: Röhrl's meromorphic realization does not alone give a frame with no apparent pole | scalar d=1, trivial monodromy, `B=z−a`, a outside {0,1,∞} | `B` is a meromorphic frame with the right monodromy; `B'B⁻¹=1/(z−a)`, an apparent pole at a | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `3bbff58`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Dependency paragraph (§1.2e branch) | ModularCovariantDifferentialEquations §3.6 | yes, on main | yes: full group, d>0, semisimple unit-circle T, `ρ(−I)=(−1)^w I`, d columns of one weight with nonzero determinant | — |
| Dependency paragraph (§1.2f branch) | ComplexComparisonPartII §C5.6 | yes, on main | yes: canonical logarithmic extension and Riemann–Hilbert for regular singular connections | — |
| Dependency paragraph (§1.2f branch) | ComplexComparisonPartII §C1.9(ii) | yes, on main | yes: projective coherent comparison | — |
| 1.2f | FuchsianOrbifolds §§1.2, 6.1 | yes, on main | yes: cyclic disc quotient chart with `u ↦ uᵐ`; level-one group cofinite, one cusp, stabilizer orders 3 and 2 | cited by the unchanged *Needs:* lines of §1.2f, which the changed branch paragraph refers to |
| 1.2f | FuchsianOrbifolds §§3.4–3.5 | yes, on main | yes: q-coordinate at a cusp; bounded and growth criteria for holomorphic and meromorphic extension | — |
| 1.2f | FuchsianOrbifolds §§6.2–6.4 | yes, on main | yes: descended `j`, degree one, biholomorphism `X(1) ≃ P¹` | supplier normalizes `ρ ↦ 0`, `i ↦ 1728`; the rescaling to `J` is this roadmap's adapter |

- Source locators checked against the text: 0 in this round; the diff changes no locator, and no target of the seeded sample lies in a changed passage.
- Library declarations opened at the pins: 0; `Suggested.lean` is unchanged since `3bbff58`.
- Cross-roadmap citations resolved on main: 6 (table above); the citation resolver reports none missing.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder changes.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error.
- Automatic checks: one wording hit set aside (below); `import Mathlib` is a note about form.
- Pull-request text read against this head: title and description agree with it (new roadmap, three files, six-target heading, alternative-route wording, copy-specific remark moved to the description).
- Remaining occurrences searched: no "four … targets", "optional", "UCSB" or "subject to correction" is left in the README.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and ModularRepresentationCertificates on main; the invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and cited; the compatible-weight weak frame by ModularCovariantDifferentialEquations §3.6 and cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 changed passages compared with 1 source (Gannon2013 pp. 9–10, for the references bullet), none shared; the diff adds, removes and reorders no layer, so the arrangement was not compared again (previous result: largest share Gannon2013, 27 of 48 lines that name a source; independent). Röhrl 1957 could not be read.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §1.2e uses Knopp–Mason (2009), §2.2a Candelori–Franc (2015), §§1.2a–1.2b Bolibrukh (1990), §4.6a Whalen (2014). Gannon p. 23 compares the duality with Borcherds's obstruction theorem. Rests on the sources as read.

## Not verifiable

- Röhrl 1957 (Theorem I, §§1–4) and its erratum on p. 472, including the page and line numbers §1.2f gives for it: paywalled; not read.
- Bolibrukh 1990, printed pages of the English translation: only the Russian original was read in the earlier round.
- Arnol'd–Il'yashenko 1985, Levelt 1961, Coddington–Levinson, Kimura and Gannon's reference "in preparation": not read; the README lists them as proof obligations.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file elaborates locally without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- none

## For the human reviewers

- Licence: the description says §1.2f's source route was read in an English translation of Röhrl 1957 hosted at UCSB, marked subject to correction; the README no longer says so. Host and status not classified; the original is paywalled.
- Not tested: Röhrl 1957, Levelt, Arnol'd–Il'yashenko and Coddington–Levinson were not read by this review; the README lists the existence and local-form results resting on them as proof obligations.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§1.2e, 1.2f, 2.1d, 4.2a, 4.6a state no source theorem; they are derived in the README from supplier sections, library declarations and linear algebra.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
