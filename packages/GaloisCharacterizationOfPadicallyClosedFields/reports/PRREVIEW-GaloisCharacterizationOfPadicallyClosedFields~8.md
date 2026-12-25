# Review of GaloisCharacterizationOfPadicallyClosedFields (pull request #7662 at 304a896)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d4f4a66` (0 changed lines), and this round read the pull request's title and description against the head. Accepted: the one small correction of the previous review (the description's claim that `K(β)/K` need not be Galois) is repaired, and every sentence of the description about this folder holds at this head. There are no findings, no small corrections and no format notes; the question of whether a Layer 5 item may leave this roadmap for a supplier remains with the human reviewers.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: the description now says the source's proof "maps `K(β)` to `F` without saying why `K(β)/K` is Galois. It is, since the splitting field of `g` lies in `F` and, by linear disjointness, has degree at most `n` over `K`."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description, Sources: `K(β)/K` is Galois (cited by Layer 5's route through LocalFieldsRamificationPartII §4.6) | splitting field `L` of `g` over `K`; `n = 1`; `K` complete | `[L : K] = [L·K̂ : K̂] ≤ [F : K̂] = n = deg g = [K(β) : K]`, `K(β) ⊆ L`, so `L = K(β)`; `n = 1`: `β ∈ K`, `L = K`; complete: `K̂ = K`, `g = f` up to approximation, `L = F` | true | none |
| Layer 5, Transfer Lemma route: `G_K ≅ G_K̂` for `(K, v_p)` by LocalFieldsRamificationPartII §4.6 | §4.6 at this head | hypothesis there: henselian of height one; conclusion: restriction `G_K̂ → G_K` an isomorphism of profinite groups; README applies it to `v_p` (height one), not `v` | citation holds | none |

The rows for the untouched statements stand as in the previous review, of `d4f4a66`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 (Transfer Lemma, Dependencies) | LocalFieldsRamificationPartII §4.6 | yes, at this head (added by this pull request) | yes: henselian of height one, restriction `G_K̂ → G_K` an isomorphism of profinite groups | its needs line cites only §4.1 of its own roadmap |
| Layer 5 (Transfer Lemma, Dependencies) | PerfectoidSpaces §P1.11, §P3.8 | yes, on main | yes (unchanged by this pull request) | as in the previous review |

- Change since `d4f4a66`: none in this folder; outside it, 12 lines of the notes on the sources and the scope list of `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md` (the pull request's own folder, with a review of its own), which now agree with the description's Sources paragraph.
- Pull request text, read sentence by sentence against the head: §4.6 exists at the end of Layer 4 of LocalFieldsRamificationPartII with the three statements, the four Checks and the needs line the description gives; its `Suggested.lean` declares `mem_range_algebraMap_completion_of_isSeparable` and `nonempty_absoluteGaloisGroup_completion_equiv` after `isKrasner_of_henselianLocalRing`; this folder's Layer 5 lacks the bullet and cites §4.6 in the route, the Dependencies, the boundary and the contract; PadicallyClosedFields Layer 7 cites §4.6, and its §3.3 still cites §4.1; `core = true` in all three; the scope section of LocalFieldsRamificationPartII names DefectOfValuedFields §4.1 as the statement in any height. No sentence contradicted; no change left unstated (this folder: 0 headings and 0 Lean declarations removed or added).
- Supplier check: `depcheck: 126 roadmaps, 617 edges, 0 problem(s)`. Check of the sections' needs: `sections: 0 finding(s) against 8c9484b1fba1`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/Suggested.lean`: 15 `sorry` warnings, nothing else.
- Fingerprints: 34 units of this folder, all recorded and read as `editorial`, as in the previous review; the record's entries for the other two roadmaps (one `strengthened`, Layer 4 of LocalFieldsRamificationPartII; the rest `editorial`) are as the description says. No change outside the three roadmap folders and the record.
- Record: 7 layers at the merge base, 7 at the head, none retitled; the one bullet that leaves Layer 5 is stated in full in LocalFieldsRamificationPartII §4.6 (see the human reviewers' section).
- Seeded sample: its targets lie in sections the pull request neither changes nor affects, settled by the earlier reviews; none falls in a changed passage.
- Filed text: none found.

Overlap check: read PadicallyClosedFields, AxKochenErshov, DefectOfValuedFields, CiFieldsAndArtinsConjecture; the comparison `G_K ≅ G_K̂` is shared with PadicallyClosedFields (Layer 7 uses it) and its owner is LocalFieldsRamificationPartII §4.6, which both cite; nothing else shared. One other open pull request touches this roadmap's folder and merges cleanly with this one.

Source independence: changed passages only; no passage of this folder changed since `d4f4a66`, so none was compared anew (the previous review compared 2 passages with 1 source, none shared); largest share GKS; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: The headline is the Efrat–Koenigsmann theorem (1995) that `G_K ≅ G_{ℚ_p}` exactly when `K ≡ ℚ_p`, proving Pop's conjecture after Neukirch and Pop (1988), in the form of Gitin–Koenigsmann–Stock (2026), whose Transfer Lemma goes through perfectoid tilting; README statement of purpose and GKS abstract and §4.2.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Koenigsmann, J. reine angew. Math. 465 (1995) 165–182; Efrat, Israel J. Math. 91 (1995) 273–284 (venues read in the bibliography of GKS, arXiv:2602.08095v2, a preprint that counts with them).

## Filed text

Filed text: none found.

## Not verifiable

- Whether the move was agreed in the pull request the description names as #7245: that discussion was not read; nothing in the review rests on it.
- Koenigsmann 1995 (*p-Henselian fields*) is cited by locator only and was not read; no changed passage cites it.

Automatic checks set aside as false positives: the scan for TeX-only syntax outside code spans reported eight places in Step 1 of the Main Theorem's proof (text the pull request does not touch); each lies inside a code span that runs over a line break (for example the span holding `ℚ_p(ζ_{q^∞}, p^{1/q^∞})`), which Markdown renders as one code span.

## Source issues

- **Gap** in GKS at the proof of Proposition 2.34, printed page 19: the source says the Galois extension of `K̂` generated by `β` is the image of `K(β)`, without showing that `K(β)/K` is Galois; it should add that the splitting field of `g` lies in `F` and, by linear disjointness, has degree at most `n` over `K`, so equals `K(β)`; affects nothing.

## For the human reviewers

- Layer 5 on `main` has three bullets; the head removes the first (the comparison `G_K ≅ G_K̂`, not realised in Tau Ceti) and cites LocalFieldsRamificationPartII §4.6, added in this pull request with the full statement. Whether an item may leave a roadmap's record this way is yours to decide; no finding was raised, since the statement is kept by its new owner and PadicallyClosedFields, a supplier of this roadmap, needs it too.
