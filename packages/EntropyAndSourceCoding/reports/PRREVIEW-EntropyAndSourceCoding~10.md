# Review of EntropyAndSourceCoding (pull request #8425 at aa68aba)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `89e6608`, so this round read the pull request's title and description against the head. The description now names what the pull request adds to this roadmap (section 1.4 at the end of Layer 1 and its two Lean declarations) and says correctly that PressureLawsAndTaggedPacketsPartV compares with 1.4 and rests on none of it; no sentence of it is contradicted by the head. Accepted with one small correction and two format notes, all carried from the previous review and none blocking; nothing is left for a human to decide.

## C01 — Pull request #7099 adds a different §1.4 to the same layer, so the second to merge renumbers its addition and its citations

Pull request #7099 still adds "1.4 The equality case of relabelling" at the end of Layer 1 of this roadmap, and this pull request adds "1.4 Entropy of products of independent labels in groups" in the same place. The description's shared-folder paragraph puts #7099 first. This section then becomes §1.5, and the citations of "EntropyAndSourceCoding §1.4" in PressureLawsAndTaggedPacketsPartV (its 1.2, its `Compared only` line, and its entry under `### From TauCetiRoadmap.EntropyAndSourceCoding`) and in this pull request's description follow it.

## N01 — The roadmap's own lists do not yet name what 1.4 cites

`## References` has no entry for Tao's paper, which 1.4 cites inline by arXiv number (README line 211), a form the README uses nowhere else; the entry would read: Terence Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639, arXiv:0906.4387v5. Layer 1's `### Dependencies` does not name Mathlib `ProbabilityTheory.IndepFun` and `ProbabilityTheory.cond`, which the needs line of 1.4 adds. A supplier addition may add a line to each.

## N02 — Untouched text: README `How to read the build` and `Scope and ownership`, and the module docstring of `Suggested.lean`, predate 1.4

The guide to Layer 1 (README line 43) and the list of what the roadmap owns do not mention the entropy of products of labels in groups. The module docstring of `Suggested.lean` (lines 8–10) says the README's targets other than the headline theorems are not restated, while the file now states the two targets of 1.4. A supplier addition leaves old lines as they are, so this is for a separate revision.

## Previous findings

The previous review, of `89e6608`, had no finding. Its remarks at this head:

- C01 — not repaired (it cannot be before one of the two merges): #7099 at its head still has `### 1.4 The equality case of relabelling`; written again as C01.
- C02 — repaired: the description now reads "Supplier addition: EntropyAndSourceCoding §1.4, the entropy of products of independent labels in groups, at the end of its Layer 1, with the declarations …; nothing else in that folder changes."
- N01 — not repaired: the folder is unchanged; written again as N01.
- N02 — not repaired: untouched text, for a separate revision; written again as N02.

<details><summary>What was checked</summary>

- The folder's diff since `89e6608` is empty; outside it the pull request changed 8 lines of `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md`, its own other roadmap, and none of them changes what that README says of this roadmap's §1.4. Nothing outside the pull request's two roadmap folders changes.
- Title and description against the head: the supplier-addition sentence matches the change (91 insertions, no deletion; one heading added, `### 1.4`, before Layer 1's Examples; the two declarations named exist in `Suggested.lean`). "Compares … and rests on none of it" matches PressureLawsAndTaggedPacketsPartV, 1.2 ("no clause of 1.2 rests on it") and its scope paragraph. The title names the pull request's new roadmap; the description states the addition to this one.
- Automatic checks: all passed on this head; the one note, the bare `import Mathlib`, is form and gets no remark.
- Elaboration of `Suggested.lean`: 17 `sorry` warnings and nothing else. Dependency check (no roadmap may cite a supplier later in the merge order or in a cycle, which would make the order unbuildable): 128 roadmaps, 605 edges, 0 problems. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: no unit of this folder changes fingerprint, so there is no record to read.
- Not verifiable: a refereed source for the second statement of 1.4 (as in the previous review; its derivation was checked there).

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4, first Check (cited by the description's sentence on §1.4): independence is needed | ℤ/2, φ = id, X = Z a fair bit, W = 0 | left `H(X) + H(W + Z) = 2 log 2 = 1.3863`; right `H(X + Z) + H(W − X) = H(0) + log 2 = 0.6931`; left > right | Check true | none |
| 1.4, third Check: equality | X, Z, W independent uniform on G, φ = id | X·Z, W·Z, W·X⁻¹ uniform (product with an independent uniform factor); both sides `2 log |G|` | Check true | none |

No statement changed since `89e6608`: the rows of the previous review, of `89e6608`, stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: the chain rule | unchanged since the previous review |
| 1.4 | ProbabilisticAndMetricNumberTheory §5.2 | yes, on main | yes: nonnegativity of mutual information | unchanged since the previous review |

- Source locators read this round: 0 (no passage changed; the Tao locator was read in the previous review).
- Cross-roadmap citations resolved: PressureLawsAndTaggedPacketsPartV's three citations of EntropyAndSourceCoding §1.4 at this head (README lines 118, 460, 466 and its supplier entry) against `### 1.4` of this README (line 198).
- Elaboration: 17 `sorry` warnings only. Dependency check and section check: 0 problems each (lines above).
- Overlap check: read ChannelCoding, InformationTheoreticCryptography, ComparisonSortingAndSelection and EntropyProfilesAndGaussianModels (open); nothing shared by object. EntropyProfilesAndGaussianModels' pull request adds another §1.4 to this layer (C01); the other open revision of this roadmap, #6731, merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; no passage changed since `89e6608`, so none was compared this round (the previous review compared 6 passages with 1 source, Tao, none shared). Largest share Gallager, 10 of 22 locators; no layer added, removed or reordered, so contents were not compared.

Research link: the added 1.4 states the entropy form of Ruzsa's triangle inequality (Tao 2010, Theorem 1.10 (16)) and submodularity of the entropy of independent products, tools of entropic sumset theory; the earlier layers carry Shannon's source coding theorem (1948), Shearer's lemma (1986) and Fano's inequality (1961). Rests on the README and Tao's text.

Scope: mainstream mathematics — the added 1.4's triangle case is Tao, Combin. Probab. Comput. 19 (2010) 603–639 (venue from its arXiv record); its second statement is derived in its route, with no source given. The existing layers rest on MacKay (Cambridge University Press 2003) and Shearer's lemma (J. Combin. Theory Ser. A 1986).

## Not verifiable

- A refereed source for the second statement of 1.4: the README cites none and I opened none; its derivation was checked in the previous review.

## Source issues

- **Misprint** in Tao09 at (12), p. 4: the source spells the distance's name "Rusza"; it should be "Ruzsa"; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
