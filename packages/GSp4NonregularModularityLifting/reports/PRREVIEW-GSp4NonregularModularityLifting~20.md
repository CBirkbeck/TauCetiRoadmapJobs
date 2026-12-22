# Review of GSp4NonregularModularityLifting (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `c72263e`. Accepted: all of them are in the generated progress and status files, which arrived with the merge of `main` and agree with it; `README.md` and `Suggested.lean` are unchanged. The five supplier citations this pull request narrows still resolve to a section that states what they use. No finding; one small correction carried on untouched text and no format note, none blocking. Nothing new is left for a human beyond the standing preprint status of BCGP25.

## C01 — Untouched text: twelve paragraphs of the supplier contracts still ask other roadmaps for statements those roadmaps do not make

The "must provide" paragraphs of `## Exact supplier contracts` in `README.md` (lines 1516, 1526, 1528, 1558, 1560, 1562, 1572, 1580, 1586, 1592, 1614 and 1622) leave twelve inputs with no owner, so an implementer who reaches them has nothing to cite. They are on `main` and this pull request does not touch them. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `c72263e`) had no finding (no R-numbered remark).
- C01 of that report (twelve inherited contract paragraphs) — not repaired, untouched: "What ArithmeticGaloisRepresentations must provide (the Weil-restriction big-image contract)" and eleven more; written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Progress file: K(t) ∩ GSp(l ⊕ l, R) is the Klingen level | one-element l, R=ℤ_p, t=p, lattice R⊕pR | K(p): a,d∈ℤ_p, c∈pℤ_p, b∈p⁻¹ℤ_p; intersected with GL₂(ℤ_p): c≡0 mod p, the Klingen condition | agrees | none |
| Progress file: K(t) is integral exactly when t is a unit | same group; t=p and t=1 | t=p: [[1,p⁻¹],[0,1]] lies in K(p), not integral; t=1: the lattice is R², stabiliser GL₂(ℤ_p) | agrees in both directions | none |
| Status file: a failing labelling is repaired by exchanging β and γ | 𝔽₁₁, (α,β,γ,δ)=(1,2,10,9), ν=9 | αδ=βγ=9, αβ=γδ=2 fails; after exchange (1,10,2,9): products 9 and 9, αβ=10, γδ=7 | agrees | none |
| Status file: index of Π⁺ in Π is p − 1 | p=11, one auxiliary prime 11 | 10, against the degree 10 of X₁(Q)→X₀(Q) for Q={11} in the Check of §0.4 | agrees with README | none |

The rows for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied local parameter comparisons through duals and Frobenius conventions | not changed since the previous review |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §2.6 | agrees with §2.6 |
| §8.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: unramified comparison for a supplied parameter; §8.5 claims no bad Euler factor | not changed since the previous review |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §8.5 | agrees with §8.5 |
| §2.6 | ModularityAndLanglandsExtensions §3.5(vii) | yes | yes: a generic member exists iff L(s, ad φ) is holomorphic at 1 | supplier changed elsewhere; §3.5 untouched |
| §2.6 | ModularityAndLanglandsExtensions §3.9 | yes | yes: general type has a cuspidal GL₄ transfer | supplier changed elsewhere; §3.9 untouched |
| Layer 2 Dependencies | HodgeTateAndCanonicalSubgroups §§0.2–0.5 | yes | yes: §0.5 changed on `main`, keeping the odd-p bound and adding p = 2 for finite flat groups | the change only strengthens it |
| Layer 2 Dependencies | AutomorphicGaloisRepresentations §0.4 | yes | yes: continuation of crystalline periods in families, with the invertibility and injectivity hypotheses | only a citation on its *Needs:* line changed |

- Source locators checked against the text: 0; no changed line cites a source and none of the seeded sample falls in the change.
- Library declarations opened: 8 named by the changed progress and status text, read at the Tau Ceti commit those files name (`9c8134d`): the paramodular level with its entrywise, integrality and intersection theorems, the Klingen index, two labelling theorems, the joint-selector image. Each says what the text says.
- Cross-roadmap citations resolved: 8 (the rows above). Five cited suppliers whose README changed since `c72263e` were compared by section; among the sections cited here, HodgeTateAndCanonicalSubgroups §0.5 gained a case and AutomorphicGaloisRepresentations §0.4 a narrower citation.
- Record and pull request text: 12 layers at the merge base, 12 at the head; none removed or retitled. No sentence of the description is contradicted by this folder; its first bullet covers this folder's change. Outside the roadmap folders only the fingerprint-change record changes.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 73 roadmaps, 285 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read the opening overviews of PadicFamiliesPartII, AutomorphicBundlesPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII and PotentialAutomorphyInfrastructure on `main`; the secondary Hasse section and theta operators are owned by AlgebraicModularFormsAndSerreWeightsPartII, which this roadmap imports; the change adds no object. No open pull request changes this folder or drops an id it cites.

Source independence: changed passages only; the changed lines are generated progress text describing library declarations, with no source wording to compare (0 passages, 0 sources); largest share CG20; contents not compared, since no layer is added, removed or reordered.

Research link: the headlines are the minimal modularity lifting theorem of Calegari–Geraghty (2020), the ordinary p-adic lifting of Pilloni (2012) and the weight-two results Boxer–Calegari–Gee–Pilloni (2025) use for modularity of abelian surfaces; rests on the README Summary and CG20 §1.

Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012), BCGP (2021) and the BCGP25 preprint beside it, journals not verified. The change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- The fingerprint kinds recorded for this pull request: the fingerprint report could not be made at this head, so the recorded kinds were not checked against it.
- The status file's statements that searches found no Iwahori or strict Klingen subgroup, no product Δ_Q and no neat-prime choice: the search of the library at the commit the file names was not completed.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layers 3" as found nowhere; that roadmap has Layers 3a and 3b, and the search reads the lettered ids as a bare 3.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** Untouched by this change: the Layer 10–11 headlines rest on BCGP25, which the README's References cite as an arXiv preprint with no journal reference; whether it is refereed was not settled here.
