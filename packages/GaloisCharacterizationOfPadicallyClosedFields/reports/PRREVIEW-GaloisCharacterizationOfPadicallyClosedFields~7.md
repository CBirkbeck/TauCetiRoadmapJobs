# Review of GaloisCharacterizationOfPadicallyClosedFields (pull request #7662 at d4f4a66)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `8c9484b`. Accepted: the change removes the statement `G_K ≅ G_K̂` from Layer 5 and cites it from LocalFieldsRamificationPartII §4.6, which this pull request adds; the cited section exists at this head and states what the Transfer Lemma's route uses, with the right valuation (`v_p`, of height one) named, and the source supports the chain at Corollary 4.10 and Proposition 2.34. There is one small correction (a false clause in the description) and no format note; one question, whether a Layer 5 item may leave this roadmap for a supplier, is left to the human reviewers.

## C01 — The description says `K(β)/K` need not be Galois, but under the hypotheses of the proof it always is

The description's Sources paragraph says of Gitin–Koenigsmann–Stock's proof of Proposition 2.34: "Its proof maps `K(β)` to `F`, but `K(β)/K` need not be Galois." A reader takes from this that the source's proof is wrong at that step; it is only unexplained. With the first half of the proposition in hand, `Kˢ` and `K̂` are linearly disjoint over `K`. Let `L` be the splitting field of `g` over `K`; all roots of `g` lie in `F`, because `g` is the minimal polynomial of `β` over `K̂` and `F/K̂` is normal, so `L ⊆ F` and `[L : K] = [L·K̂ : K̂] ≤ [F : K̂] = n = [K(β) : K]`. Hence `L = K(β)`, and `K(β)/K` is Galois. The splitting field the new §4.6 uses is therefore the same field as the source's `K(β)`.

The text that would be right: "Its proof maps `K(β)` to `F` without saying why `K(β)/K` is Galois; it is, since the splitting field of `g` lies in `F` and has degree at most `n` over `K` by linear disjointness. The README takes the splitting field of `g`, which is that field." The same clause stands in the notes on the sources of `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`; that folder has a review of its own, and nothing in this folder repeats it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 5, Transfer Lemma route: `G_K ≅ G_K̂` for `(K, v_p)` by LocalFieldsRamificationPartII §4.6 | `vK = ℤ[1/p] × ℤ[1/p]` lexicographic, `v(p) = (1, 0)` | convex hull of `ℤ·v(p)` is all of `vK`, `p`-divisible, height 2; `v_p` has value group `ℤ[1/p]`, height 1 | §4.6 applies to `v_p`, not to `v`; the head names `v_p` | none |
| same, hypothesis "henselian" of §4.6 for `v_p` | `v_p` a coarsening of henselian `v` | 4.4 states each part of a henselian `v` is henselian; with `ℤ·v(p)` cofinal, `v₀` is trivial and `v_p` lives on `K` | hypothesis met | none |
| same, against the Check on `ℚ_p(p^{1/p^∞})` | `K = ℚ_p(p^{1/p^∞})` | henselian (algebraic over `ℚ_p`), value group `ℤ[1/p]`, height 1; `G_K ≅ G_K̂ ≅ G_{𝔽_p((t^{1/p^∞}))} ≅ G_{𝔽_p((t))}` | Check and route agree | none |
| §4.6 as cited: restriction `G_K̂ → G_K` an isomorphism | `K` complete; `ℚ` at 7 (not henselian) | complete: identity; `3² = 9 ≡ 2 (mod 7)`, so `√2 ∈ ℚ_7 ∖ ℚ`; `ℚ_7ˣ/ℚ_7ˣ²` has order 4, so 3 quadratic extensions against infinitely many of `ℚ` | henselian hypothesis needed and stated | none |
| Source: Cor. 4.10 (GKS line 2420) | hypotheses (i) small, (ii) `vK = Conv(vp)`, `p`-divisible | proof passes to `v_p`, rank 1, `Kv_p` perfect, then Prop. 2.34 and Fontaine–Wintenberger, `F = K̂♭` | README matches | none |
| Source: Prop. 2.34 (GKS line 651) | henselian of rank 1 | conclusion `G_K̂ ≅ G_K` | matches §4.6's hypothesis and conclusion | none |
| Layer 5 Dependencies: §4.6 in place of §4.1 | uses of §4.1 left in this README | Layer 3 (3.2 route) and Layer 3 Dependencies still cite §4.1; Layer 5 no longer uses it | contract keeps §4.1 and gains §4.6, both used | none |
| C01: `K(β)/K` | splitting field `L` of `g` | `[L : K] = [L·K̂ : K̂] ≤ n = [K(β) : K]`, so `L = K(β)` | Galois | description sentence (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 (Transfer Lemma, Dependencies) | LocalFieldsRamificationPartII §4.6 | yes, at this head (added by this pull request) | yes: henselian of height one, restriction `G_K̂ → G_K` an isomorphism of profinite groups | needs only §4.1 of its own roadmap |
| Layer 5 (Transfer Lemma, Dependencies) | PerfectoidSpaces §P1.11, §P3.8 | yes, on main | yes (unchanged by this pull request) | `Perfectoid.fontaineWintenberger_nonempty` is declared in that roadmap's `Suggested.lean` |

- Source locators checked against the text: 3 (GKS Lemma 4.9 at line 2385, Corollary 4.10 at line 2420, Proposition 2.34 with its proof at lines 651–671). The seeded sample's targets lie in untouched sections the change does not affect; none falls in the changed passages.
- Library declarations opened: none needed by the change; the pinned Mathlib and Tau Ceti were searched for a comparison of `Field.absoluteGaloisGroup` of a field and of its completion: none.
- Cross-roadmap citations resolved: 3 (table above). The supplier check reports no upward or cyclic supply (`depcheck: 68 roadmaps, 249 edges, 0 problem(s)`); the check of the sections' needs reports `sections: 0 finding(s) against 8c9484b1fba1`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/Suggested.lean`: 15 `sorry` warnings, nothing else; the file is unchanged since the merge base and never declared the comparison.
- Record: 7 layers at the merge base, 7 at the head, none retitled; one unnumbered bullet of Layer 5 (the comparison) leaves for LocalFieldsRamificationPartII §4.6, where it is stated in full (see the human reviewers' section). No section tag was on it.
- Fingerprints: 34 units of this folder, all recorded and read as `editorial`; 33 change through the opening paragraph only, and Layer 5's own text states the same Lemma 4.9 and Transfer Lemma with the same hypotheses and conclusions, less the moved statement, so nothing unproved would be carried.
- Pull request text: title and description read against the head; every sentence about this folder holds (bullet removed, §4.6 cited in the route, the Dependencies, the boundary and the contract; `Suggested.lean` unchanged); C01 is the one exception. No change outside the three roadmap folders and the fingerprint record.
- Filed text: none found.

Overlap check: read PadicallyClosedFields, AxKochenErshov, DefectOfValuedFields, CiFieldsAndArtinsConjecture, DecompositionGroupsOfNumberFields; the comparison `G_K ≅ G_K̂` is shared with PadicallyClosedFields (Layer 7 uses it) and its owner is LocalFieldsRamificationPartII §4.6, which both cite; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the Transfer Lemma route and the overview clause against GKS Corollary 4.10 and Proposition 2.34), none shared beyond the chain of isomorphisms the mathematics forces; largest share GKS; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: The headline is the Efrat–Koenigsmann theorem (1995) that `G_K ≅ G_{ℚ_p}` exactly when `K ≡ ℚ_p`, proving Pop's conjecture after Neukirch and Pop (1988), in the form of Gitin–Koenigsmann–Stock (2026), whose Transfer Lemma goes through perfectoid tilting; README statement of purpose and GKS abstract and §4.2.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Koenigsmann, J. reine angew. Math. 465 (1995) 165–182; Efrat, Israel J. Math. 91 (1995) 273–284 (venues read in the bibliography of GKS, arXiv:2602.08095v2, a preprint that counts with them).

## Filed text

Filed text: none found.

## Not verifiable

- Whether the move was agreed in the pull request the description names as #7245: that discussion was not read; nothing in the review rests on it.
- Koenigsmann 1995 (*p-Henselian fields*) is cited by locator only and was not read; no changed passage cites it.

Automatic checks set aside as false positives: the scan for TeX-only syntax outside code spans reported eight places in Step 1 of the Main Theorem's proof (untouched text); each lies inside a code span that runs over a line break (for example the span holding `ℚ_p(ζ_{q^∞}, p^{1/q^∞})`), which Markdown renders as one code span.

## Source issues

- **Gap** in GKS at the proof of Proposition 2.34, printed page 19: the source says the Galois extension of `K̂` generated by `β` is the image of `K(β)`, without showing that `K(β)/K` is Galois; it should add that the splitting field of `g` lies in `F` and, by linear disjointness, has degree at most `n` over `K`, so equals `K(β)`; affects nothing.

## For the human reviewers

- Layer 5 on `main` has three bullets; the head removes the first (the comparison `G_K ≅ G_K̂`, not realised in Tau Ceti) and cites LocalFieldsRamificationPartII §4.6, added in this pull request with the full statement. Whether an item may leave a roadmap's record this way is yours to decide; I raised no finding, since the statement is kept by its new owner and PadicallyClosedFields, a supplier of this roadmap, needs it too.
