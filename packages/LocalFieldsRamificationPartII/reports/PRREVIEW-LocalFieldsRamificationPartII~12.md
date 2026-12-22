# Review of LocalFieldsRamificationPartII (pull request #7662 at 304a896)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `d4f4a66`: a new sentence in the scope section tying the first statement of §4.6 to DefectOfValuedFields §4.1, and a rewritten note on the proof of Gitin–Koenigsmann–Stock, Proposition 2.34. Both are true as written: the note's argument that `K(β)/K` is Galois was recomputed and read against the source's proof, and the earlier small correction is repaired. Accepted with no finding; one small correction carried over from untouched text (three supplier gaps the roadmap already had on `main`), no format note, none blocking. One question is left for the human reviewers: the only source cited for §4.6 is an arXiv preprint.

## C01 — Untouched text: `README.md`, §§1.5, 3.5 and the supplier contracts still carry three supplier gaps

The pull request did not write them and a repair of this review leaves them alone. The README asks SchemeAndStackFoundations for the two source-side descent statements (EGA IV 17.7.5(iv) and 17.7.7) and ProfiniteCohomology for `H²(G_F, ℤ/p) = 0` in characteristic `p`, as "must provide" contracts. In a separate pull request each would be stated in its supplier as a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 1; ProfiniteCohomology Layer 9) and cited by its id, or stated in this roadmap if the supplier is not the right home.

## Previous findings

The previous report (of `d4f4a66`) had no finding; its two small corrections:

- C01 — repaired: the scope section now says "Separable-algebraic closedness of a henselian field in its completion, in any height, is DefectOfValuedFields §4.1 … the first statement of §4.6 is its height-one case"; it is prose outside every `*Needs:*` line and adds no supplier edge.
- C02 — not repaired (untouched text, not this pull request's to repair): written again as C01 above.

The previous report's source issue on Proposition 2.34 said that `K(β)/K` need not be Galois. That was wrong, and the author's new note corrects it: `K(β)/K` is Galois, and the source only omits the reason. The entry under `## Source issues` below replaces it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Source note: `K(β)/K` is Galois, equal to the splitting field `E` of `g` over `K` (cites §4.6) | general `n`; `K = H_p`, `F = ℚ_p(√p)`; negative control `K = ℚ` at 7, `g = X³ − 7` | `n = [K(β):K] ≤ [E:K] = [E·K̂:K̂] ≤ [F:K̂] = n`; `H_p`: 2 = 2; `ℚ`: `ζ₃ ∈ ℚ_7`, `F = ℚ_7(∛7)` Galois of degree 3, `[E:ℚ] = 6 > 3` | true; linear disjointness (first statement of §4.6) is exactly what is used; fails without henselianity | none |
| §4.6 route, "the splitting field `E` of `g` … is finite Galois with `E·K̂ = F`" against the new note | `g` separable, irreducible over `K̂` hence over `K` | roots of `g` in `F` (normal), `E·K̂ = K̂(roots) = K̂(β) = F`; `E = K(β)` by the row above | route and note agree; the route never needed `E = K(β)` | none |
| Scope sentence: any-height statement is DefectOfValuedFields §4.1, which builds on §4.1 here | DefectOfValuedFields on `main`, §4.1, fourth and third bullets | fourth bullet: henselian `K` ⇒ `K̂` henselian and `K` separable-algebraically closed in `K̂`, any height; route cites continuity of roots of §4.1 here; Krasner bullet names §4.1 here as height one | true; direction of supply unchanged (that roadmap consumes this one) | none |

The rows of the previous review, of `d4f4a66`, stand for the untouched statements (§4.6's statements, Checks and the two Lean declarations).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, "Left to other roadmaps" (new sentence) | DefectOfValuedFields §4.1 | yes, on `main`, heading "4.1 Completion, henselianity and Krasner's lemma" | yes: its fourth bullet is the any-height statement | a deferral in prose, not a `*Needs:*` item; §4.6 still needs only §4.1 of this roadmap |

- Source locators checked against the text: 2 (gks26 Proposition 2.34 with its proof, printed pp. 18–19, gks26 lines 651–671; Lemma 2.33, p. 18, line 634). Of the seeded sample only §4.6 is cited by the changed passages; its locator holds.
- Cross-roadmap citations resolved: 1 (DefectOfValuedFields §4.1, on `main`).
- Dependency check: `depcheck: 80 roadmaps, 294 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. Nothing changed outside the three roadmap folders and the fingerprint record; the worker's automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged since `d4f4a66`): `sorry` warnings only (11), no error.
- Fingerprints: the change touches the scope section and the notes on sources only; the record's kinds (Layer 4 `strengthened`, §§4.1–4.5 and n1 `editorial`) are read as recorded and stand as in the previous review.
- Pull request text: the description's Sources paragraph was rewritten with the change and agrees with the head (the reason `K(β)/K` is Galois; the scope sentence on DefectOfValuedFields §4.1); title unchanged and right.
- Filed text: none found.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, GaloisCharacterizationOfPadicallyClosedFields; separable closedness in the completion: height one owned here (§4.6), arbitrary height by DefectOfValuedFields §4.1, now said in the scope section; `G_K ≅ G_K̂`: owned here; the other open pull request changing this roadmap (higher local class field theory) merges cleanly with this head.

Source independence: changed passages only; 2 passages compared with 1 source (gks26: the note on Proposition 2.34 and the scope sentence), none shared; largest share of the change's locators gks26, 1 of 1; contents not compared (no layer added, removed or reordered).

Research link: §4.6 is the completion step in the Galois characterisation of `p`-adically closed fields (Efrat and Koenigsmann 1995, as retold by Gitin–Koenigsmann–Stock 2026, read); the roadmap itself develops Temkin's (2017) and Kuhlmann–Pank–Roquette's (1986) ramification theory of general valued fields, per the README's summary.

Scope: mainstream mathematics — the change adds one classical statement of valuation theory, needed by two roadmaps on main; its cited source gks26 is an arXiv preprint (2602.08095v2, read, unrefereed), counted together with the refereed sources the README already cites for Krasner's lemma and continuity of roots; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- That the two halves of §4.6 are Warner, *Topological Fields* (1989), Theorems 32.19 and 32.20, as DefectOfValuedFields §4.1 cites them: that book was not opened.

## Source issues

- **Gap** in gks26 at Proposition 2.34, proof, p. 19: the source says the finite Galois extension `F = K̂(β)` of the completion is the image of `K(β)`, without showing `K(β)/K` Galois; it should be added that the splitting field of `g` over `K` lies in `F` and, by linear disjointness, has degree at most `n`, so equals `K(β)`; affects the proof.

## For the human reviewers

- Licence/scope: the only source cited for §4.6 is the arXiv preprint 2602.08095v2 (Gitin–Koenigsmann–Stock, 2026), not a refereed publication; the statement is classical. `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, References, entry gks26.
