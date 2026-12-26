# Review of GSp4NonregularModularityLifting (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `b41d2ab` (0 lines), so the round checks that the pull request's ten changed lines still hold at this head and reads the title and description against it. Accepted: the five narrowed citations of AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 and the ModularityAndLanglandsExtensions sections cited beside them still resolve and state what is used, and no sentence of the title or description is contradicted by this folder. No finding; one small correction carried on untouched text and no format note, none blocking. Nothing new is left for a human beyond the standing preprint status of BCGP25.

## C01 — Untouched text: twelve paragraphs of the supplier contracts still ask other roadmaps for statements those roadmaps do not make

The "must provide" paragraphs of `## Exact supplier contracts` in `README.md` (lines 1516, 1526, 1528, 1558, 1560, 1562, 1572, 1580, 1586, 1592, 1614 and 1622) leave twelve inputs with no owner, so an implementer who reaches them has nothing to cite. They are on `main` and this pull request does not touch them. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `b41d2ab`) had no finding (no R-numbered remark).
- C01 of that report (twelve inherited contract paragraphs) — not repaired, untouched: "What ArithmeticGaloisRepresentations must provide (the Weil-restriction big-image contract)" and eleven more; written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.6 (cites §AL.4.2.1 and ModularityAndLanglandsExtensions §3.5(vii)): monodromy is not fixed by the semisimplification | r(F)=diag(1,q), N=0 and N=E₁₂ | r(F)E₁₂r(F)⁻¹ = q⁻¹E₁₂; ranks 0 and 1; same r | agrees with the Check; the cited supplier transports supplied comparisons only, as §2.6 says | none |
| §8.5 (cites §AL.4.2.1): Hodge–Tate list at p=7, a=4 | weights 0,0,3,3 | paired sums 0+3 = 3 twice, against multiplier ε⁻³; a=2 gives 0,0,1,1, outside a≥4 | agrees | none |
| AutomorphicLFunctionsAndLocalFactors §AL.4.2.1, unramified comparison as §8.5 uses it | one-dimensional unramified parameter, eigenvalue α | P(T) = det(1 − T·Fr) = 1 − αT; inverse Frobenius gives 1 − α⁻¹T | agrees with the supplier's Check | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied local parameter comparisons through duals and Frobenius conventions | supplier folder unchanged since `b41d2ab` |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §2.6 | agrees with §2.6 |
| §8.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: unramified determinant comparison; §8.5 claims no bad Euler factor | supplier folder unchanged since `b41d2ab` |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §8.5 | agrees with §8.5 |
| §2.6 | ModularityAndLanglandsExtensions §3.5(vii) | yes | yes: a generic member exists iff L(s, ad φ) is holomorphic at 1 | supplier changed since `b41d2ab` in §§3.4 and 3.8 only |
| §2.6 | ModularityAndLanglandsExtensions §§3.2, 3.9, 3.26 | yes | yes: headings and text of the three sections unchanged since `b41d2ab` | as in the previous review |

- Source locators checked against the text: 0; the folder did not change and none of the seeded sample falls in a changed passage.
- Library declarations opened: 0; no statement or Lean declaration changed.
- Cross-roadmap citations resolved: 6 (the rows above). Of the four folders changed outside this one since `b41d2ab`, only ModularityAndLanglandsExtensions is cited by the pull request's lines here; its change adds five lines to the proof route of §3.4 and spells out a roadmap name on the *Needs:* line of §3.8.
- A citation lead examined: "IntegralHeckeAndGaloisDeterminants Layers 3" (README line 87, untouched) was reported as found nowhere; that roadmap has Layer 3a and Layer 3b, so the citation resolves.
- Record and pull request text: 12 layers at the merge base, 12 at the head; none removed or retitled; no heading or Lean declaration added or removed. Title and description read against the head: the first bullet covers this folder's change (whole-layer AL.4 citations narrowed to §AL.4.2.1, and its closing sentence that some supplier summaries still cite layers is true); the sections the description names elsewhere (§§AL.3.9.7, AL.5.1.1, AL.5.2.2, AL.5.4.1; ModularityAndLanglandsExtensions §§3.4, 3.17a) exist at this head. Outside the roadmap folders only the fingerprint-change record changes.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 157 roadmaps, 835 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII and PotentialAutomorphyInfrastructure as in the previous review; nothing shared beyond the secondary Hasse section and theta operators, owned by AlgebraicModularFormsAndSerreWeightsPartII and imported here; the change adds no object. One other open pull request touches this folder and merges cleanly with this one; none drops an id cited here.

Source independence: changed passages only; no passage of the folder changed since `b41d2ab` (0 passages, 0 sources); largest share CG20; contents not compared, since no layer is added, removed or reordered.

Research link: the headlines are the minimal modularity lifting theorem of Calegari–Geraghty (2020), the ordinary p-adic lifting of Pilloni (2012) and the weight-two results Boxer–Calegari–Gee–Pilloni (2025) use for modularity of abelian surfaces; rests on the README Summary and CG20 §1.

Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012), BCGP (2021) and the BCGP25 preprint beside it, journals not verified. The change adds no section, target or source; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint kind recorded for this roadmap in the pull request's record file: the fingerprint report could not be made at this head, so the recorded kind was not checked against it.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** Untouched by this change: the Layer 10–11 headlines rest on BCGP25, which the README's References cite as an arXiv preprint with no journal reference; whether it is refereed was not settled here.
