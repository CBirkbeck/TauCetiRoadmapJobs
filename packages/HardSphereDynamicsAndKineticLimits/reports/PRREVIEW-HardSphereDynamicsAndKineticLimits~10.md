# Review of HardSphereDynamicsAndKineticLimits (pull request #8428 at 36458f8)
**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `da80ac9`: a new entry in `## Downstream consumers` naming FluidMechanicsAndKineticTheoryDictionary and the sections it uses. Every section the entry names was checked against that roadmap's citations at this head and the entry is exact; it repairs the previous review's small correction. The pull request's title and description agree with this head for this folder. Accepted with no finding; one small correction (in untouched text, for a separate pull request) and two format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README.md, §§1.1–10.4 and the Downstream consumers list, cite sources by line numbers of a text extraction

Sixty-six lines of the text that is on `main` carry locators of the form "GST2013 line 833", "BGSS2023 lines 125–131" or "DengHaniMa2024 Theorem 1, line 291" (for example §1.1, line 43; §2.1, line 120; the third entry of the Downstream consumers list). A reader holding the arXiv or published version cannot find a place from such a number, since it counts lines of one extraction of the PDF. The pull request did not write these and its sections do not depend on them; a separate pull request would replace each by the source's own number (for instance GST2013 §4.1 and (4.1.2) for the scattering law, BGSS2023 (1.1.2)), keeping the equation numbers that already stand beside some of them. The two sections and the list entry this pull request adds cite by equation or section number only.

## N01 — The new sections reuse letters the Conventions fix for other objects

§9.7 (line 826) writes the mass as ρ, which the Conventions and §9.6 (`0 < ε < ρ`) use for the injectivity radius; §10.6 calls the collision measure μ, the fugacity of the Conventions and of §§10.1–10.5; and `span{1, v_1, …, v_d, |v|²}` in §10.6 uses `v_1, …, v_d` for coordinates next to `v_1, v_2` for the two particles' velocities. Another letter for the mass, a subscripted name for the collision measure and coordinates written `v^{(1)}, …, v^{(d)}` would each remove one ambiguity.

## N02 — Two Needs lines could name what the statements rest on

§9.7's moment bullet takes the mean and the covariance of the Gaussian law from §9.1, which identifies the law but states neither; they are Mathlib's `ProbabilityTheory.integral_id_multivariateGaussian` and `ProbabilityTheory.variance_eval_multivariateGaussian` (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`), which could stand on the Needs line (line 851, now `§2.1, §9.1`). §10.6's collision measure is built on the measure `μ_X` of a position space, so its Needs line (line 998) could name §1.1.

## Previous findings

The previous review, of `da80ac9`, had no finding (no R-numbered remark), so there is none to account for. Its other remarks at this head:

- C01 of that review (no downstream-consumer entry for §§9.7 and 10.6) — repaired: "FluidMechanicsAndKineticTheoryDictionary takes its Maxwellians of every mass from §9.7 (its Conventions and §§6.1, 6.2 and 6.8) and the collision increments and the hard-sphere collision measure from §10.6 (its §§6.1 and 6.5–6.7)". The repair introduced no new problem.
- C02 of that review (line-number locators in untouched text) — not repaired, and not this pull request's to repair: C01 above.
- N01 and N02 of that review — not acted on: N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / check) | Result | Change |
|---|---|---|---|---|
| New consumer entry: §9.7 is used in the dictionary's Conventions and §§6.1, 6.2, 6.8 | every citation of §9.7 in the dictionary's README | Conventions (Maxwellian item); Needs of §6.1, §6.2, §6.8; no other section cites §9.7 | exact | none |
| New consumer entry: §10.6 is used in the dictionary's §§6.1 and 6.5–6.7 | every citation of §10.6 there | Needs of §6.1, §6.5, §6.6, §6.7; no other section cites §10.6 | exact | none |
| New consumer entry: "also uses §§1.1–1.3, 2.1, 2.2, 3.4, 8.1, 9.1, 10.2 and 10.3" | the set of all sections of this roadmap cited there | cited set {1.1–1.3, 2.1, 2.2, 3.4, 8.1, 9.1, 9.7, 10.2, 10.3, 10.6}; entry's set identical; each id is a heading here | exact | none |
| §9.7 Check 1, as cited by the dictionary's Conventions | d = 1, mass 2, β = 1, u = 0, v = 0 | `2/√(2π) = 0.797885`; the dictionary's witness 0.79788; total mass 2 | holds | none |
| §10.6 Check 1, as cited by the dictionary's §6.1 | d = 2, v = e₁, w = 0, ω = (1,1)/√2 | `⟨v−w,ω⟩ = 1/√2`; images (½,−½), (½,½); Δ of `|v|²`: ½ + ½ − 1 = 0; Δ of first coordinate squared: ¼ + ¼ − 1 = −½ | holds | none |

The rows for the untouched statements stand as in the previous review, of `da80ac9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new entry) | FluidMechanicsAndKineticTheoryDictionary Conventions, §§6.1, 6.2, 6.5–6.7, 6.8 (a consumer, not a supplier) | yes, in the same pull request | yes: each named section cites §9.7 or §10.6 as the entry says | no Needs line changed; no supplier citation added |

- Changed passage: one bullet at the end of `## Downstream consumers` (README line 1016); 1 insertion, no deletion; no statement, proof, instruction, gap wording or hidden text in it; no old line changed; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved: 12 section ids of this roadmap named by the entry, each matched to a heading here and to a citation in the dictionary's README at this head (its Needs lines of §§3.1, 3.2, 6.1, 6.2, 6.3, 6.5–6.8, its Conventions and its supplier list).
- Seeded sample: none of the sampled targets lies in the changed line; they stand as previously reviewed.
- Automatic checks: dependency check `depcheck: 154 roadmaps, 793 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 5006ff29e224`; no new supplier gap; fingerprints: no unit of this folder changed. One check failed, set aside below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HardSphereDynamicsAndKineticLimits/Suggested.lean`: 11 `declaration uses sorry` warnings, nothing else.
- Pull request text, read against the folder's change since the merge base (76 insertions, no deletion, headings §9.7 and §10.6 added, no Lean declaration changed): it says the pull request adds a dictionary roadmap, adds §9.7 and §10.6 here as supplier additions, and that "HardSphereDynamicsAndKineticLimits gains one entry in its list of downstream consumers, naming this roadmap and the sections it uses"; the head agrees, and no change of this folder is left unstated.
- Filed text: none found.

Overlap check: read ClassicalErgodicTheory, RandomPerceptrons, HamiltonianSystems, PointProcesses, MathematicalBilliards, RelativisticQuantumFieldTheory, NBodyProblemAndCentralConfigurations; nothing shared. FluidMechanicsAndKineticTheoryDictionary uses Maxwellians of every mass and the hard-sphere collision measure, owned here (§§9.7, 10.6) and cited there.

Source independence: changed passages only: 1 passage (the new consumer entry) compared with 0 sources, since it cites none and states no mathematics; none shared; no layer added, removed or reordered, so the arrangement was not compared; largest share GST2013, not recounted.

Research link: §10.6's collision measure and increment are those in which Bodineau, Gallagher, Saint-Raymond and Simonella (2023) write the noise covariance of the fluctuating Boltzmann equation ((1.3.5)–(1.3.7)); §9.7 is the Maxwellian of density ρ of Gallagher, Saint-Raymond and Texier (2013), (2.2.5). Rests on the two sources, both read.

Scope: mainstream mathematics — BGSS2023 is Ann. of Math. 198 (2023), no. 3, 1047–1201, and GST2013 is EMS Zurich Lectures in Advanced Mathematics (EMS Press). Both venues were verified on Crossref. The added §§9.7 and 10.6 are GST2013 (2.2.5) and BGSS2023 (1.2.2), (1.3.6)–(1.3.7). No cited author matches the pull request's author.

## Not verifiable

- The numbering of (1.3.6) and (2.2.5) in the published versions: only the arXiv versions the README cites were read (in the previous review; the changed line cites no source).
- Alexander1976, Lanford1975 and the other uncertified sources were not read; the changed line cites none of them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders reported an old line of `TauCetiRoadmap/IncompressibleFluids/README.md` (the spatial-tightness bullet of its §4.2) as changed otherwise than by a supplier addition; that folder is one of this pull request's own, with a review of its own, the description states the change, and it touches nothing in HardSphereDynamicsAndKineticLimits, so it is no remark of this folder's review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
