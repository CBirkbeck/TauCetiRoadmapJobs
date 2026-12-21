# Review of GSp4NonregularModularityLifting (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `0aacbae`. Accepted: the one changed line, the Layer 2 `### Dependencies` paragraph, now cites AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 alone, which agrees with the *Needs:* line of §2.6 and with the supplier-contract paragraph, so the previous small correction is repaired. No finding; one small correction carried on untouched text and no format note, none blocking. Nothing new is left for a human beyond the standing preprint status of BCGP25.

## C01 — Untouched text: README.md, `## Exact supplier contracts`, twelve "must provide" paragraphs

The contract paragraphs at lines 1516, 1526, 1528, 1558, 1560, 1562, 1572, 1580, 1586, 1592, 1614 and 1622 still ask other roadmaps for statements those roadmaps do not make; they are on `main` and this change does not touch them. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `0aacbae`) had no finding (no R-numbered remark).
- C01 of that report (Layer 2 dependencies named §AL.4.1.1, which no section of the layer names) — repaired: line 435 now reads "AutomorphicLFunctionsAndLocalFactors §AL.4.2.1", as do §2.6 (line 373) and the contract paragraph (line 1540). The repair introduced no new problem.
- C02 of that report (twelve inherited contract paragraphs) — not repaired, untouched: C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.6 pure general-type monodromy upgrade (cited by the changed Dependencies paragraph) | r(F)=diag(1,q), N=0 and N=E₁₂; one-dimensional unramified parameter with α=3 | diag(1,q)·E₁₂·diag(1,q⁻¹) = q⁻¹E₁₂, ranks 0 and 1; factor 1−3T at arithmetic versus 1−T/3 at geometric Frobenius | the Frobenius conversion is what §AL.4.2.1 transports; the Euler factor of §AL.4.1.1 is reached through §AL.4.2.1's own needs line | none |

The rows for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, "AL.4.2.1 Transport of supplied local parameter comparisons" at this head | yes: transport of supplied local parameter comparisons through duals, Frobenius conventions and normalization shifts, as §2.6 uses | agrees with §2.6 line 373 and the contract paragraph line 1540; the supplier's §AL.4.2.1 itself lists §AL.4.1.1 among its needs |

- Source locators checked against the text: 0; the changed line cites no source and none of the seeded sample falls in it.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved: 1 (the row above), in AutomorphicLFunctionsAndLocalFactors at this head; the remaining items of the paragraph are unchanged.
- Record: no heading, layer or Lean declaration added, removed or retitled; 12 layers at the merge base, 12 at the head. Fingerprints: the units of Layers 2 and 8 are recorded as editorial; the changes are to *Needs:* and Dependencies citations only, no hypothesis or conclusion changes, so the kind is right.
- Pull request text: the description's first bullet (whole-layer citations of `AL.0`–`AL.5` replaced by the specific results used) describes this folder's change; no sentence is contradicted by this folder at this head. Outside `TauCetiRoadmap/` only the pull request's fingerprint-change record changes.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 55 roadmaps, 210 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`. `metadata.toml` has `core = true`.
- Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII (scopes as on `main`; the change adds no object); nothing shared. No open pull request changes this folder or drops an id it cites.
- Source independence: changed passages only; 1 passage (the Dependencies paragraph, a list of citations with no source wording) compared with 0 sources, none shared; largest share CG20; contents not compared, since no layer is added, removed or reordered.
- Research link: the headlines are the minimal modularity lifting theorem of Calegari–Geraghty (2020), the ordinary p-adic lifting of Pilloni (2012) and the weight-two results Boxer–Calegari–Gee–Pilloni (2025) use for modularity of abelian surfaces; rests on the README Summary and CG20 §1.
- Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012), BCGP (2021) and the BCGP25 preprint beside it, journals not verified. The change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layers 3" as found nowhere; that roadmap has Layers 3a and 3b, and the search reads the lettered ids as a bare 3.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** Untouched by this change: the Layer 10–11 headlines rest on BCGP25, which the README's References cite as an arXiv preprint with no journal reference; whether it is refereed was not settled here.
