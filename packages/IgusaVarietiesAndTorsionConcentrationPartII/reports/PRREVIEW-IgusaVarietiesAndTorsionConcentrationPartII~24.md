# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** The five citation repairs restore every supplier edge identified in the previous finding, without changing the mathematical statements. No blocking finding remains; one small correction about text inherited from main remains for a separate pull request, with no format notes. The folder is ready for human final approval.

## C01 — Untouched text: README §8.4 and the layer Dependencies retain ambiguous supplier lists

In `TauCetiRoadmap/IgusaVarietiesAndTorsionConcentrationPartII/README.md`, line 143 still writes “SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3”, and line 678 writes “AutomorphicGaloisRepresentationsPartII AG2.3, AG2.5, AG2.7”. These lists predate this pull request and remain unchanged. As in the previous C01, a separate pull request should give section lists `§§` and layer lists `Layers`, so later ids cannot be mistaken for local prerequisites. This repair leaves that inherited text alone.

## Previous findings

- R01 — repaired: the *Needs:* lines of §§8.5, 9.7, 10.4, 11.5 and 11.11 repeat AutomorphicGaloisRepresentationsPartII before each titled section; the repository reader now returns all eleven intended references, including the five previously lost.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §8.5 supplier list | repository citation reader, line 182 | intended = parsed: `{AG2.0, AG2.7.4, AG2.7.8}` | equal | R01 repaired |
| §9.7 supplier list | repository citation reader, line 370 | intended = parsed: `{AG2.3.14, AG2.5.3}` | equal | R01 repaired |
| §10.4 supplier list | repository citation reader, line 448 | intended = parsed: `{AG2.3.1, AG2.5.3}` | equal | R01 repaired |
| §11.5 supplier list | repository citation reader, line 562 | intended = parsed: `{AG2.3.14, AG2.7.2}` | equal | R01 repaired |
| §11.11 supplier list | repository citation reader, line 656 | intended = parsed: `{AG2.3.1, AG2.5.3}` | equal | R01 repaired |
| C01: inherited lists | reader on lines 143, 678 | all three ids returned per list; later ids have `implicit/bare` forms, versus explicit section/layer forms intended | inherited ambiguity | separate repair |
| §AG2.7.4 as used by §8.5 | rank 2, q = 7, roots 1, 2 in F₁₁ | reciprocal roots: `{7,9}`; dual polynomial: `X²−5X+8=(X−7)(X−9)` | agree | citation only |

The other adversarial rows stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (layer) | yes: the geometric-Frobenius normalization | layer citation kept, read |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.4 | yes | yes: `r_{m^∨} ≅ r_m^∨ ⊗ ε̄^{1−n}`, eigenvalues `q_v^{n−1}/α_i` | |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 | yes | yes: the strong predicate over any finite `L/ℚ_p` | now parsed |
| §9.7 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes; it leaves Remark 5.5.6 as a separate contract, which §9.7 proves | |
| §9.7 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: full Weil–Deligne compatibility at `v ∤ ℓ` for regular algebraic conjugate self-dual cuspidal `π` over a CM field | now parsed |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes: existence in every rank over any CM field, with the twist for essentially polarized forms | |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | now parsed |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes | |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.2 | yes | yes: the semisimple reduction, unramified with the reduced polynomial at good `v ∤ ℓ` | now parsed |
| §11.11 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes | |
| §11.11 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | now parsed |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1 | yes | yes: the involution `ι`, `𝔪^∨ = ι(𝔪)` and its Galois system, at rank `2n`; §8.5 is the rank-`n` form | unchanged |
| §8.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt over an algebraically closed field; Chebotarev densities | unchanged |
| §9.7 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes: the trace-defined Weil–Deligne parameter and its identification with the classical correspondence | unchanged |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§4.9, 5.1, 6.6, 6.8, 6.9, 6.10, 6.18, 8.3, 8.10, 8.14, 10.6 | yes, all eleven | yes: stable base change, the block `ρ⊠b`, BC and `ζ̃`, unramified and all-place transfer, Euler–Poincaré and Lefschetz functions for arbitrary signature, Kottwitz's stabilization, Honda–Tate and `B`-linear isogeny classes, `JL_add` | unchanged |
| §10.4 | AutomorphicSpectralTheory §6.17 | yes | yes: the trace formula for compact quotients, `Σ_π m(π) tr π(f)` | unchanged |
| §10.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes: strong multiplicity one for isobaric sums over a number field | unchanged |
| §10.4 | DeligneWeightsAndPurity §7.15 | yes | yes: purity of `H^i` of a proper smooth variety over `𝔽_q`, used for the parity statement | unchanged |
| §10.4 | EtaleCohomologyFoundations §§F.2.1, F.2.3 | yes | yes: proper base change for torsion coefficients; local acyclicity | unchanged |
| §10.4 | EtaleDualityAndPerverseSheaves §6.5 | yes | yes: contracting correspondences and Frobenius twists, for the Frobenius–Hecke traces of (b) | unchanged |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes | unchanged |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes: field structure and semisimple reconstruction of a determinant | unchanged |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: `ϖ` extending the CM quadratic character, and its form with ramification inside `Spl_{F/F⁺} ∩ S` | unchanged |
| §11.11 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 6.6, 6.30, 10.26, 10.30 | yes, all five | yes: the elliptic endoscopic groups `G_{n⃗}`, BC and `ζ̃`, `ϖ`, the Weil–Deligne parameter and its identification | unchanged; §§1.8 and 6.6 are the forms with similitude factor over `F = F⁺F₀`; the form without it over a general CM field is restated in §11.10, which §11.11 also needs |

- Five changed *Needs:* lines, eleven references to AutomorphicGaloisRepresentationsPartII: all ids and titles reopened on main; the other supplier references on these lines also resolved there.
- Sources: CS17 Corollary 5.5.5 and Remark 5.5.6, pp. 745–746, reopened for the discrete normalization and split-place comparison; the change adds no source locator or statement. No seeded target has changed mathematical content.
- Library: `HeckeAntiInvolution.ofAmbient` and `onHeckeCoset`, `TauCeti/NumberTheory/HeckeRing/Commutativity.lean`, lines 134 and 164, retain the ambient involution and double-coset inputs.
- Automatic checks supplied for this head: all passed, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside.
- Independent dependency check: `depcheck: 153 roadmaps, 808 edges, 0 problem(s)`; no UPWARD or CYCLE line. Independent section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration of `Suggested.lean`: exit 0, no warnings. It has no declarations, so signature and one-tactic probes have no targets.
- Description: “In the other changed READMEs only citations change” remains accurate for this folder; no heading, theorem, supplier or Lean declaration is added or removed. All other changed folders are within the authorized pull-request scope; `core = true` remains present.
- Filed text: none found.

Overlap check: read IgusaVarietiesAndTorsionConcentration, AutomorphicGaloisRepresentationsPartII and EndoscopicTransferAndUnitaryTraceComparison; Igusa geometry and dual ideals belong to the base roadmap, automorphic Galois representations to AutomorphicGaloisRepresentationsPartII, transfer and local parameters to EndoscopicTransferAndUnitaryTraceComparison. The change only disambiguates citations of these owners. No dropped cited id or new ownership claim occurs. The reported #6810 overlap could not be independently inspected: its checkout is absent from the supplied index.

Source independence: changed passages only; five citation paragraphs compared with the supplier's section titles, with CS17's discrete-normalization passage also reopened. No source prose is added or reused. CS17 remains the largest source of locators; no layer is added, removed or reordered, so the arrangement comparison stands from the previous review.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §§11.9–11.11 are Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's Summary and on CS17 and LTXZZ as read.

Scope: mainstream mathematics — Caraiani–Scholze, Annals of Mathematics 186 (2017), 649–766, and Liu–Tian–Xiao–Zhang–Zhu, Invent. math. 228 (2022), 107–375, state the headline targets; both venues read on the first page of each text. The change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- The open revision #6810 was not available in the supplied checkout index; its reported clean overlap was not independently verified.
- The fingerprint-change report could not be made for this head; its classifications were not checked.
- Kot92a remains uncertified, cited by locator alone in unchanged §10.4; no new request was made.

## Source issues

- none

## For the human reviewers

- none
