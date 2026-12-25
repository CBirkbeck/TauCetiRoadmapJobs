# Review of EtaleCohomologyFoundations (pull request #8113 at 40d2bee)
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines this folder changed since `a6d41fb`, and of the pull request's title and description against this head. The one change, the last sentence of the route of §F.2.8, now gives the hypothesis of the two Stacks lemmas correctly; nothing else in the folder moved. Accepted with no findings. There are two small corrections, none blocking (two sentences of the description about AdicEtaleGeometry that the head contradicts, and an ownership point in untouched text of another roadmap), and two format notes carried from the previous review. One fact is left for the human reviewers.

## C01 — The description says one README sentence of AdicEtaleGeometry changes besides A1.17 and that the record classifies "the other 24" units as editorial; at this head the README changes in six places and the record has 83 editorial entries

A reader who checks the record file or the diff of AdicEtaleGeometry against the description finds more than it announces, and cannot tell from the text why 86 units move fingerprint. The paragraph on AdicEtaleGeometry says "One README sentence, under the supplier contracts, says what the file imports and restates", and that the record file "classifies A1.2, A1.3 and A1.4 as strengthened for that reason and the other 24 as editorial". Against the merge base, `TauCetiRoadmap/AdicEtaleGeometry/README.md` changes, besides the added section A1.17: the opening guide's sentence on which names are Part II's and which Tau Ceti's (now naming `HuberEtale` and `HuberSmooth`), two sentences on `Affinoid` and `Affinoid.IsInducedBy`, one row of the target table, the paragraph on the pseudocoherence comparison (which now says that `Huber.IsPseudoCoherentOver.top_iff_isPseudoCoherentModule` holds by unfolding), and the sentence under the supplier contracts. The record `goals/fingerprint-changes/AdicEtaleGeometry-659a4031.toml` has 86 entries: 3 strengthened (A1.2, A1.3, A1.4) and 83 editorial, 59 of them with the note that only the opening guide changed. The two sentences would be right as: "The README says, in its opening guide, in the sentences on affinoids, in one row of the target table, in the paragraph on the pseudocoherence comparison and under the supplier contracts, what the file imports and restates. The opening guide is part of every unit's fingerprint, so all 86 units of the README move; the record file classifies A1.2, A1.3 and A1.4 as strengthened and the other 83 as editorial." What the description says of this folder ("Nothing else changes in EtaleCohomologyFoundations"), of the Lean file of AdicEtaleGeometry (its imports, the restated declarations, the instance arguments of the three theorems), of SchemeAndStackFoundations and of the new roadmap's `Suggested.lean` agrees with the head.

## C02 — Untouched text: FiniteReductiveGroups §3.2 (c)–(d) restates results that §§F.2.5a and F.10.4a of this roadmap state

This is in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md`, §3.2. Two roadmaps then own the same two results: the compact-support cohomology of a quotient by a finite group, and the perfectness of `RΓ_c(X, Λ)` over `Λ[Γ]` for a free action. This README's Downstream consumers says §§F.2.5a and F.10.4a supply them to FiniteReductiveGroups 3.2, but the *Needs:* line of that section ("… F.2.5, F.2.7, F.3, F.4.5, F.10.4 …", line 976) cites neither. A separate pull request would have (c) and (d) cite EtaleCohomologyFoundations §§F.2.5a and F.10.4a and keep the Lefschetz-number consequences. This pull request is not asked to change it.

## N01 — §F.2.8 calls `Rg_* Ri′_* i′^* g^*K = Ri_* Rg_E* g_E^* i^*K` (line 931) a base-change identification

The identification is the composition law for `g ∘ i′ = i ∘ g_E`; proper base change enters only the proof that the square is cartesian. "The identification given by `g ∘ i′ = i ∘ g_E`" would say so.

## N02 — Downstream consumers names no consumer of §F.2.8

A line such as "Section F.2.8 supplies proper excision to TwistedBundlesAndHermitianPencilsPartIII 17.4 and 18.2" would let a reader of this roadmap find where the section is used.

## Previous findings

- The previous review, of `a6d41fb`, had no finding (no R01). Its remarks are accounted for here.
- C01 (Stacks hypothesis in §F.2.8) — repaired: "The case of a blow-up along a closed subscheme cut out by a quasi-coherent ideal of finite type is Stacks, Étale Cohomology, Lemmas 0EW5 and 0EW3."
- C02 (description on AdicEtaleGeometry's Lean file) — repaired as raised: that file now differs from the merge base as the description says; two other sentences of the same paragraph are out of date (C01 above).
- C03 (FiniteReductiveGroups §3.2) — not repaired, untouched text of another roadmap: raised again as C02.
- N01, N02 — not repaired: raised again as N01 and N02; the text is as it was.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.8, sentence on the Stacks case (changed) | Lemmas 59.105.1 (0EW5) and 59.105.2 (0EW3) | Both: `Z ⊂ X` cut out by a quasi-coherent ideal of finite type, blow-up square (stacks-0F1P lines 10951–10952, 10988–10990); README now says the same | agrees | none |
| §F.2.8, statement against the cited case | blow-up of `𝔸²` at the origin, `ℤ/n`, `k = k̄`, `n` invertible | `E = ℙ¹`, `Z` a point: `H²(X′) ≅ H²(E) = ℤ/n(−1)`, `H^q(𝔸²) = 0` for `q > 0`; sequence exact | holds; the lemma's case is a special case of the statement | none |
| §F.2.8, *Needs:* line (moved to its own line) | §§0.7, F.0.4, F.2.1 | same three ids as at `a6d41fb`; the section check reads them: 0 findings | unchanged | none |
| Description, AdicEtaleGeometry paragraph | diff of that folder against the merge base; the record file | README: A1.17 plus six edited places; record: 86 entries, 3 strengthened, 83 editorial (59 "only the opening guide changed") | "one sentence" and "the other 24" contradicted | C01 |
| Description, the rest | files changed against the merge base | 8 files; this folder 35 added lines, 0 removed, one heading added; SchemeAndStackFoundations: §5.14 and one reference entry, no line removed; new roadmap: four theorems, docstring names 22.4, 23.3–23.4, 25.1 | agrees | none |

The rows of the previous review, of `a6d41fb`, for the untouched statements of §F.2.8 (the cartesian square, the stalkwise route, the three Checks) stand as they are there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.8 | EtaleCohomologyFoundations §0.7 (this roadmap) | yes | yes | unchanged since `a6d41fb` |
| §F.2.8 | EtaleCohomologyFoundations §F.0.4 (this roadmap) | yes | yes | unchanged |
| §F.2.8 | EtaleCohomologyFoundations §F.2.1 (this roadmap) | yes | yes | unchanged |

- Source locators checked against the text: 2 (Stacks, Étale Cohomology, Lemmas 59.105.1 and 59.105.2), for the hypothesis the changed sentence states.
- Library declarations opened: none needed; `Suggested.lean` of this folder is unchanged and the changed sentence names no declaration. For the description, the header and lines 96–168, 444–447, 503–513 and 960–962 of `TauCetiRoadmap/AdicEtaleGeometry/Suggested.lean` were read.
- Cross-roadmap citations resolved: TwistedBundlesAndHermitianPencilsPartIII cites §F.2.8 on 14 lines, as before; none depends on the changed sentence.
- Automatic checks at this head. Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else. Supplier gaps: none reported.
- Fingerprints: no unit of this folder that the base has changes fingerprint (§F.2.8 is new), so no kind of the record concerns it.
- Seeded sample (§§0.5–0.11): none of it lies in the changed sentence or in text that depends on it.
- Overlaps: unchanged since the previous review; SchemeAndStackFoundations §5.14 is added by two open pull requests, and the description says that the second to merge renumbers.
- Filed text: none found.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles (on `main`) and AdicCoefficientsAndComparisons (open), as in the previous review; the changed sentence adds no object; proper excision for étale cohomology is owned by this roadmap alone; the quotient and free-action results are shared with FiniteReductiveGroups §3.2 and should be this roadmap's (C02).

Source independence: changed passages only; 1 passage (the sentence on the Stacks case) compared with 1 source (Stacks, Étale Cohomology §59.105): it shares the lemma's phrase for the hypothesis, about ten words that the mathematics forces; largest share of locators the Stacks Project, about 100 of about 250; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds the étale foundations of SGA 4 (Artin–Grothendieck–Verdier, 1972–73), SGA 4½ (Deligne, 1977) and Bhatt–Scholze (2015) on which Deligne's Weil I (1974) and Weil II (1980) rest; §F.2.8 is the proper excision of the Stacks Project, Étale Cohomology §59.105. Rests on the README's references and the Stacks text read.

Scope: mainstream mathematics — §F.2.8 is proper excision for torsion étale cohomology, stated for blow-up squares in the Stacks Project (not refereed; Lemmas 0EW5, 0EW3, read); the headline targets rest on SGA 1 (Springer LNM 224, 1971, verified in its edition's front matter) and SGA 4 (Springer LNM 269, 270, 305; not opened).

## Filed text

Filed text: none found.

## Not verifiable

- SGA 4: no text is held (its citation is settled as uncertified). The changed sentence cites no SGA locator; SGA 4 enters only the venue in the Scope line.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap's folder listed the README and `Suggested.lean` of AdicEtaleGeometry as changed beyond a supplier addition; that folder is one of the pull request's own, with a review of its own, and the description states the change, so it is no change outside the folders of this pull request.

## Source issues

- none

## For the human reviewers

- §F.2.8 is stated for every proper `g` that is a universal homeomorphism off `Z`, with no finite-type condition on the ideal of `Z`. Its one locator, Stacks Lemmas 0EW5 and 0EW3, covers blow-ups along finite-type ideals; the rest is the section's own stalkwise route.
