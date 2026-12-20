# Review of GSp4NonregularModularityLifting (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. Accepted: the five changed lines replace the whole-layer citation of AutomorphicLFunctionsAndLocalFactors Layer AL.4 by §AL.4.2.1 (and §AL.4.1.1 in the Layer 2 dependencies) and rewrite the supplier-contract sentence; both sections exist in the supplier at this head and on `main` and state what §§2.6 and 8.5 use. No finding; two small corrections (one on untouched text) and no format note, none blocking. Nothing new is left for a human beyond the standing preprint status of BCGP25.

## C01 — The Layer 2 dependencies name §AL.4.1.1, which no section of Layer 2 and not the supplier contract names

A reader of the Layer 2 `### Dependencies` paragraph (line 435) sees "AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.1", but the only *Needs:* line of Layer 2 that cites that roadmap, in §2.6 (line 373), lists §AL.4.2.1 alone, and so does the paragraph "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1540). So the layer list and its sections disagree on whether the unramified L-group Euler factor is a direct input, and nothing says which section would use it. Either add §AL.4.1.1 to the *Needs:* line of the section that uses it and to the contract paragraph, or drop it from line 435 (it is already reached through §AL.4.2.1's own needs).

## C02 — Untouched text: README.md, `## Exact supplier contracts`, twelve "must provide" paragraphs

The contract paragraphs at lines 1516, 1526, 1528, 1558, 1560, 1562, 1572, 1580, 1586, 1592, 1614 and 1622 still ask other roadmaps for statements those roadmaps do not make; they are on `main` and this change does not touch them. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## Verified sound

Previous review: the earlier report on file is of another pull request (#4856 at `453ffe3`), accepted with no finding; nothing of it is owed by this change. Its deferred remark on the supplier contracts is C02 above.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.6 pure general-type monodromy upgrade (*Needs:* changed) | r(F)=diag(1,q), N=0 and N=E₁₂; one-dimensional unramified parameter, ℓ=3 | F N F⁻¹: E₁₂ ↦ q⁻¹E₁₂, ranks 0 and 1; factor 1−αT at arithmetic versus 1−α⁻¹T at geometric Frobenius; multiplier ε⁻¹ gives 3 versus 1/3 | consistent with the Checks of §§2.5–2.6; the Frobenius conversion is what §AL.4.2.1 transports | none |
| §8.5 classical modularity (*Needs:* changed; seeded sample) | a=4, p=7; a=2 control; a=p−1 | weights 0,0,3,3, paired sums 3 = weight of ε⁻³; geometric Frobenius multiplier ℓ³, determinant ℓ⁶; a=2 outside 4≤a<p−1; CG20 has p−1>j≥4 | statement matches CG20 Theorem 1.1 (CG20 line 38) and Theorem 9.1 (CG20 line 2999) | none |
| Contract sentence "Use §AL.4.2.1 … holomorphy input is specified separately in §2.6" | read §2.6 and §AL.4.2.1 | §2.6 takes adjoint holomorphy from ModularityAndLanglandsExtensions §3.5(vii), which states "generic member iff L(s,ad φ) holomorphic at 1"; no unit of AL.4 states adjoint holomorphy | true | none |
| §AL.4.1.1 / §AL.4.2.1 conventions as used here | scalars a=2, b=3; integral versus unitary GL₂ roots | tensor 1−6T, direct sum 1−5T+6T²; integral roots = q^(1/2)·unitary roots; classical shift (k−1)/2 | supplier Checks agree with this roadmap's geometric-Frobenius convention | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, "Transport of supplied local parameter comparisons" (head and `main`) | yes: transport of supplied Weil–Deligne factor comparisons through duals, arithmetic/geometric Frobenius and normalization shifts; for a general L-group representation it retains the actual parameter | adjoint holomorphy comes from ModularityAndLanglandsExtensions §3.5(vii), cited on the same line |
| §2.6 | AutomorphicGaloisRepresentationsPartII AG2.P, AG2.5 | yes, both layers ("Layer AG2.P: finite-coefficient period and comparison interfaces", "Layer AG2.5: Local comparison, monodromy and purity"); the folder is unchanged by this pull request | yes: AG2.P.1 gives the arithmetic p-adic monodromy of a de Rham representation over a finite coefficient field; AG2.5 gives the semisimplified away-from-p comparison with monodromy dominance (AG2.5.2) and uniqueness of the pure Weil–Deligne extension of a semisimple Weil representation (AG2.5.16) | this part of the line is unchanged from `main`; whole layers are cited where AG2.P.1, AG2.5.2 and AG2.5.16 are what the route uses |
| §2.6 | SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract) | the section exists ("SR.4.5 GSp_4, derived Satake and comparisons"); the folder is unchanged by this pull request | no: SR.4.5 states the spin polynomial, its Galois comparison, derived Satake and the unitary Iwahori centre, and no uniqueness of monodromy under purity and adjoint holomorphy; the README declares this as a contract SR.4.5 is yet to state | on `main` already and not altered by the change: C02, not a finding of this review |
| §2.6 | ModularityAndLanglandsExtensions §§3.2, 3.9, 3.26 and §3.5(vii) | yes, all four headings at this head; item (vii) is in the statement of §3.5 | yes: §3.9 and §3.26 give general type and the classification, §3.2 the packet comparisons, §3.5(vii) "generic member iff the adjoint L-factor is holomorphic at s=1" | this part of the line is unchanged from `main` |
| §8.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: the Frobenius and normalization conversion for the good-prime Euler polynomial comparison supplied by §§8.3 and 2.4 | the L-group Euler factor itself (§AL.4.1.1) is reached through §AL.4.2.1's needs |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.1 | yes, both | yes for §AL.4.2.1; §AL.4.1.1 is named by no section of the layer | C01 |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes, as §8.5 | agrees with §8.5 |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes | agrees with §§2.6, 8.5 |

- Source locators checked against the text: 2 (CG20 Theorem 1.1, on the second page of the article, printed p.802 with the journal's first page 801; Theorem 9.1 at the start of Section 9). Of the seeded sample only §8.5 falls in a changed passage, and there only its *Needs:* line changed.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved: the eight rows above: AutomorphicLFunctionsAndLocalFactors at this head and on `main` (both headings present in each); AutomorphicGaloisRepresentationsPartII, SmoothRepresentationsOfLocalGroups and ModularityAndLanglandsExtensions read at this head.
- Record: no heading, layer or Lean declaration added, removed or retitled; 12 layers at the merge base, 12 at the head.
- Pull request text: the description's first bullet ("Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses") describes this folder's change; no sentence is contradicted by this folder. No file outside `TauCetiRoadmap/` changes; the other 33 changed READMEs are the pull request's own folders.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 52 roadmaps, 199 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`. `metadata.toml` has `core = true`.
- Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII (scopes as on `main`; the change adds no object); nothing shared. No open pull request changes this folder or drops an id it cites.
- Source independence: changed passages only; 1 passage (the contract sentence) compared with 1 source (CG20; the sentence cites no source), none shared; largest share CG20; contents not compared, since no layer is added, removed or reordered.
- Research link: the headlines are the minimal modularity lifting theorem of Calegari–Geraghty (2020), the ordinary p-adic lifting of Pilloni (2012) and the weight-two results Boxer–Calegari–Gee–Pilloni (2025) use for modularity of abelian surfaces; rests on the README Summary and CG20 §1.
- Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012), BCGP (2021) and the BCGP25 preprint beside it, journals not verified. The change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope/licence.** Untouched by this change: the Layer 10–11 headlines rest on BCGP25, which the README's References cite as an arXiv preprint with no journal reference; whether it is refereed was not settled here.
