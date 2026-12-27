# Review of GSp4NonregularModularityLifting (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since the head the previous review read (`26b4db1`, 0 lines), so the round checks that the pull request's ten changed lines still hold against the suppliers as they are at this head and reads the title and description against it. Accepted: the five narrowed citations of AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 and the ModularityAndLanglandsExtensions sections cited beside them resolve and state what is used, and no sentence of the title or description is contradicted by this folder. No finding; one small correction carried on untouched text and no format note, none blocking. Nothing new is left for a human beyond the standing preprint status of BCGP25.

## C01 — Untouched text: twelve paragraphs of the supplier contracts still ask other roadmaps for statements those roadmaps do not make

The "must provide" paragraphs of `## Exact supplier contracts` in `README.md` (lines 1516, 1526, 1528, 1558, 1560, 1562, 1572, 1580, 1586, 1592, 1614 and 1622) leave twelve inputs with no owner, so an implementer who reaches them has nothing to cite. They are on `main` and this pull request does not touch them. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `26b4db1`) had no finding (no R-numbered remark).
- C01 of that report (twelve inherited contract paragraphs) — not repaired, untouched: "What ArithmeticGaloisRepresentations must provide (the Weil-restriction big-image contract)" and eleven more; written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.6 (cites §AL.4.2.1 and ModularityAndLanglandsExtensions §3.5(vii)): the semisimplification does not fix the monodromy | r(F)=diag(1,q); N=0 and N=E₁₂ | r(F)E₁₂r(F)⁻¹ = q⁻¹E₁₂; ranks 0 and 1; same r | agrees with the Check; §AL.4.2.1 transports supplied comparisons only, as §2.6 says | none |
| §8.5 and Layer 8 Examples (cite §AL.4.2.1): p=7, a=4 | weights 0,0,3,3; ℓ=3 | paired sums 0+3 = 3 twice; ε⁻³ at geometric Frobenius = 3³ = 27; determinant 27² = 729; a=2 gives 0,0,1,1, outside a≥4 | agrees | none |
| AutomorphicLFunctionsAndLocalFactors §AL.4.2.1, unramified comparison as §8.5 uses it | one-dimensional unramified parameter, eigenvalue α | det(1 − T·Fr) = 1 − αT; inverse Frobenius gives 1 − α⁻¹T | agrees with the supplier's Check | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied local parameter comparisons through duals and Frobenius conventions | heading "Transport of supplied local parameter comparisons" read at this head |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §2.6 | agrees with §2.6 |
| §8.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: unramified determinant comparison; §8.5 states the Euler factor only where the local comparison is proved | read at this head |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §8.5 | agrees with §8.5 |
| §2.6 | ModularityAndLanglandsExtensions §3.5(vii) | yes | yes: a generic member exists iff L(s, ad φ) is holomorphic at 1 | read at this head |
| §2.6 | ModularityAndLanglandsExtensions §§3.2, 3.9, 3.26 | yes | yes: the three headings exist with the subjects §2.6 uses (co-tempered packets, general type and transfer, Arthur's classification) | on `main` before this change |

- Source locators checked against the text: 0; the folder did not change and none of the seeded sample falls in a changed passage.
- Library declarations opened: 0; `Suggested.lean` declares nothing and no statement changed.
- Cross-roadmap citations resolved: 6 (the rows above). No whole-layer citation of AL.4 remains in the README; the supplier paragraph for AutomorphicLFunctionsAndLocalFactors names §AL.4.2.1 and refers the adjoint holomorphy input to §2.6, which cites ModularityAndLanglandsExtensions §3.5(vii) for it.
- A citation lead examined: "IntegralHeckeAndGaloisDeterminants Layers 3" (README line 87, untouched) was reported as found nowhere; that roadmap has Layer 3a and Layer 3b, so the citation resolves.
- Record and pull request text: 12 layers at the merge base, 12 at the head; none removed or retitled; no heading or Lean declaration added or removed. Title and description read against the head: the first bullet covers this folder's change (whole-layer AL.4 citations narrowed to §AL.4.2.1; its sentence that some supplier summaries still cite layers is true of other suppliers here); the sections the description names (§§AL.0.3.1, AL.3.7.2, AL.3.9.7, AL.3.10.7, AL.3.10.8, AL.3.10.13, AL.5.1.1, AL.5.2.2, AL.5.4.1; ModularityAndLanglandsExtensions §§3.4, 3.17a; AnalyticNumberTheoryPartI §2.3a) exist at this head. The one other open pull request that touches this folder merges cleanly with this one. Outside the roadmap folders only the fingerprint-change record changes.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 161 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII and PotentialAutomorphyInfrastructure as in the previous review; nothing shared beyond the secondary Hasse section and theta operators, owned by AlgebraicModularFormsAndSerreWeightsPartII and imported here; the change adds no object. One other open pull request touches this folder and merges cleanly with this one; none drops an id cited here.

Source independence: changed passages only; no passage of the folder changed since `26b4db1` (0 passages, 0 sources); largest share CG20; contents not compared, since no layer is added, removed or reordered.

Research link: the headlines are the minimal modularity lifting theorem of Calegari–Geraghty (2020), the ordinary p-adic lifting of Pilloni (2012) and the weight-two results Boxer–Calegari–Gee–Pilloni (2025) use for modularity of abelian surfaces; rests on the README Summary and CG20 §1.

Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012), BCGP (2021) and the BCGP25 preprint beside it, journals not verified. The change adds no section, target or source; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint kind recorded for this roadmap in the pull request's record file (`editorial`): the fingerprint report could not be made at this head, so the recorded kind was not checked against it.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** Untouched by this change: the Layer 10–11 headlines rest on BCGP25, which the README's References cite as an arXiv preprint with no journal reference; whether it is refereed was not settled here.
