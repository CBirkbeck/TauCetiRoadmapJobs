# Review of KTheoryFiniteLocalFields (pull request #7211 at 09a534c)
**Verdict:** accepted

**Summary.** An incremental re-review of two changed lines since `ef89d56`, and of the pull request's title and description. Accepted: no finding. The one change in the folder repairs the Needs line of §3.2, whose §3.0 now reads as this roadmap's own section. Two small corrections remain, neither blocking: the fingerprint-change record no longer classifies the 102 editorial units of this roadmap, and the description of `K2SymbolsBrauerPartII` describes an earlier `Suggested.lean`. Two questions stay with the human reviewers.

## C01 — The fingerprint-change record no longer classifies this roadmap's 102 editorial units

The entry for `KTheoryFiniteLocalFields` in `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` was computed for one exact set of 102 changes, and the repair of the Needs line of §3.2 changed one of them. As it stands the entry matches nothing, so all 102 units are unclassified and the completion recorded for them would not carry over. The content repository's check, run at this head against the merge base, reports that this entry "classifies nothing" and asks for a new one for the same 102 units; the description already says that new digests are needed.

The kind `editorial` is still right: in §3.2 only the punctuation between three suppliers changed since the entry was written. The separate entry for §3.0a, `strengthened`, still matches. Regenerate the entry with `tauceti-roadmap fingerprints --pr 7211 --kinds FILE`, keeping the kind.

## C02 — The description of K2SymbolsBrauerPartII leaves out that its Suggested.lean now declares nothing

The description says that this file "no longer restates the three Layer 2 headlines (central simplicity, splitting and matrix corner of the symbol algebra) or the presentation they used". At this head it also drops the definition `conicSymbol` and the two Layer 3 theorems `conicSymbol_real_eq_neg_one_iff` and `conicSymbol_eq_hilbertSymbol`, and the file declares nothing. A reader of the description would expect those three to remain.

The next sentence, that "§§1.4 and 2.1–2.3 name the Tau Ceti declarations that realize them", also leaves out §§3.1–3.4, which now carry such lines. Would read: "Its `Suggested.lean` now declares nothing: the pinned Tau Ceti proves the three Layer 2 headlines on `TauCeti.SymbolAlgebra` and the two Layer 3 conic headlines on `TauCeti.conicSymbol`. §§1.4, 2.1–2.3 and 3.1–3.4 name the declarations that realize them."

## Previous findings

The previous report, of `ef89d56`, had no finding (no R item); its one small correction is accounted for here.

- C01 (Needs line of §3.2) — repaired: line 570 reads "ClassicalArithmeticCompletion §1.14; §3.0; AlgebraicKTheory A5".

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §3.2, needs of the changed line, as the repository's citation reader resolves them | the line at `ef89d56` and at this head | before: "ClassicalArithmeticCompletion §3.0", no such section, edge lost | now: this roadmap's §3.0, with §1.14 and A5 still at their own roadmaps | Repaired; none |
| §3.2 coordinate τ(r,s;u,v)=(−1)^(rs)u^s v^(−r) | 𝔽₅: (0,1;2,1), swapped (1,0;1,2) | 2 and 3 | product 6=1, so swapping inverts; the Check says 2 and 3 | Holds; none |
| §3.2, swap at r=s=1 | 𝔽₅: (1,1;2,3) and (1,1;3,2) | −2·3⁻¹=1 | −3·2⁻¹=1; product 1 | Holds; none |
| §3.2, change of uniformizer π′=2π | 𝔽₅: (1,1;2,3) gives u′=2⁻¹·2=1, v′=2⁻¹·3=4 | 1 | −1·4⁻¹=1 | Invariant; none |
| §3.2, Steinberg relation at a=π⁻¹u, 1−a=π⁻¹(π−u) | 𝔽₅, r=s=−1, u=2, v=−2 | −2⁻¹·(−2)=1 | 1 | Holds; none |
| §3.2, negative valuation Check | 𝔽₅: (−1,1;2,3) | −2·3=−6=4 | −1=4 | Holds; none |

The rows for untouched statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | K2SymbolsBrauer §11.1 | yes, on main | yes: the localisation boundary of a discrete valuation ring and its normalisation | |
| 3.2 | K2SymbolsBrauer §11.3 | yes, on main | yes: products against higher residues with the parameter last, sign (−1)^(n−1) | |
| 3.2 | K2SymbolsBrauer §11.8 | yes, on main | yes: the degree-two square through Matsumoto's map; {2,5} at 5 has tame value 2 and boundary 3 | |
| 3.2 | ClassicalArithmeticCompletion §1.14 | yes, on main | yes: the degree-n symbol, first argument through the Artin map | |
| 3.2 | AlgebraicKTheory A5 | yes, on main | yes: Layer 5, Steinberg groups and K₂ | |

- Changed lines read: 2 (one line of README §3.2, replaced); every difference is in the separators of its Needs clause.
- Cross-roadmap citations resolved: the 5 rows above; NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin and SchemeKTheoryOperations are unchanged since `ef89d56`.
- Automatic checks: all passed in the worker's run. Run again: `depcheck: 71 roadmaps, 267 edges, 0 problem(s)`; `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/KTheoryFiniteLocalFields/Suggested.lean, unchanged, gives 5 `sorry` warnings and nothing else.
- Description: the paragraph on this roadmap agrees with the head (§§3.0a, 3.0b, 3.4, 6.5a, 6.6, 6.10, 6.12a); the paragraphs on the ten other existing roadmaps were compared with their diffs, those on the six new ones by headings and selected citations.
- Seeded sample: none of the fifteen sampled targets lies in the changed passage.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, K2SymbolsBrauer where cited or changed; nothing shared. One other open pull request (#2772) changes this roadmap, and the two merge cleanly.
- Filed text: none found.

Source independence: changed passages only. The change alters separators and adds no prose, so no passage was compared at this head. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.0b is the Beilinson–Lichtenbaum comparison on Bloch's complexes that Geisser–Levine (2001) derive from the Bloch–Kato conjecture, now the Rost–Voevodsky theorem; the K-book (Proposition VI.7.1) uses it for the K-groups of local fields, as §6.10 does. This rests on the README and on GeisserSurvey §1.2.9 as read.

Scope: mainstream mathematics — the change adds §3.0b, Geisser–Levine's theorem (J. reine angew. Math. 530, 2001, pp. 55–103; venue read on both authors' publication pages and in GeisserSurvey's bibliography, Handbook of K-theory, Springer, 2005) combined with the Rost–Voevodsky theorem; otherwise it repairs ownership.

## Not verifiable

- GL01 (Theorem 1.1; §3 with the map (3.3) in §3.9 and the end of §3.7; §§4–5): no legal copy was readable in the earlier reviews; untouched since.
- The Sharifi and K-book pages cited in §3.2: not read again in this round; the citations are unchanged.

## Source issues

- none

## For the human reviewers

- Supply direction: §3.0b's Needs line cites MotivesAndAlgebraicCycles §§0.5a–0.5b and 4.17, while MotivesAndAlgebraicCycles §§4.7–4.8 take this roadmap's §3.0a. The two roadmaps cite each other; the sections stay acyclic and both automatic checks pass.
- Licence: the GL01 entry (README line 1859) links a web.archive.org copy of the K-theory Preprint Archive, a host in no licence class; the roadmap's numbering of GL01 is that preprint's.
