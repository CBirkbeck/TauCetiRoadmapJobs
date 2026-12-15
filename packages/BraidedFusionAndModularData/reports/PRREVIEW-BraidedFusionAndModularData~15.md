# Review of BraidedFusionAndModularData (pull request #5627 at 33d2707)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `25678e3`: accepted. The previous review had no finding; its one format note is repaired: the paragraph of §3.3 after "assume this actual `S` is invertible" no longer repeats the four pre-modular facts, opens with `D=Σ_i d_i²≠0`, and refers to the unital characters `χ_a` proved in the pre-modular paragraph. Every fact the removed sentence asked for is still asked for in that earlier paragraph, and the statements that remain under the invertibility assumption (pairwise distinct, exhaustive) are the ones that need it. No finding, no small correction, no format note; nothing is left for a human beyond the two facts listed at the end.

## Previous findings

- N01 — repaired: "Prove `D=Σ_i d_i²=dim(C)≠0`. For the split fusion algebra `K_k(C)` with basis `v_i`, use the pre-modular unital characters `χ_a(v_i)=S_ia/d_a` established above."

(The previous report, of `25678e3`, had no finding and no small correction.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3, invertible-`S` paragraph: the `χ_a(v_i)=S_ia/d_a` are pairwise distinct and exhaust the `k`-algebra maps `K_k(C)→k` | semion; pointed `C₃`; negative control `Rep(C₂)` (`S` singular) | semion: `χ_0(v_1)=1`, `χ_1(v_1)=−1`, 2 maps = rank 2; `C₃`: `χ_a(v_1)=ω^a`, 3 distinct = rank 3; `Rep(C₂)`: `χ_0=χ_s=(1,1)`, 1 map < rank 2 | distinctness holds exactly where `S` is invertible; count meets the `card_algHom_le_finrank` bound | none |
| §3.3, "pre-modular unital characters … established above" | `Rep(C₂)`, `a=s`; semion `a=1` | `Rep(C₂)`: `χ_s(v_s)²=1=χ_s(v_0)`, `det S=0`; semion: `χ_1(v_1)²=1=χ_1(v_0)`, `χ_1(v_0)=S_01/d_1=1` | unital and multiplicative without invertibility, as the earlier paragraph states | none |
| §3.3, `D=Σ_i d_i²≠0` | semion; `C₃`; `Rep(C₂)` | `D = 2`, `3`, `2` | nonzero; holds without invertibility too (characteristic zero), so placing it in either paragraph is true | none |
| Facts removed from the second paragraph are still targets | independence of representatives, `S_ij=S_ji`, `S_0j=d_j`, `d_j≠0`, unital character | all five stand in "Before assuming modularity, prove …" and the sentence citing (8.49), Proposition 8.13.11(i) | nothing dropped | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `25678e3`; `Suggested.lean` is unchanged since that head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | this roadmap §0.1 | yes | yes | unchanged citation; the changed paragraph adds none |
| §3.3 | PivotalSpherical §2.1 | yes, on main | yes | unchanged citation |
| §3.3 | PivotalSpherical §6.9 | yes, on main | yes | unchanged citation |
| §3.3 | PivotalSpherical §10.1 | yes, on main | yes | unchanged citation |

- Source locators checked against the text, 2, both in EGNO: Proposition 8.13.11(i) (EGNO line 11220, the map `Y ↦ s_XY/dim X` is a ring homomorphism, proved from (8.49), with no modularity assumed), which is what "established above" rests on; Corollary 8.14.5 and the proof using it (EGNO line 11362) for the exhaustive comparison under modularity. Of the seeded sample only 3.3 lies in the changed passage.
- Library declarations: none newly cited; `card_algHom_le_finrank` on the unchanged *Needs:* line covers the exhaustion step (confirmed at the pin in the previous review).
- Cross-roadmap: ModularCategoryCongruenceAndGalois (this pull request) cites §3.3 at six places for the `S`-matrix, characters, Verlinde and Gauss sums; all are still stated in §3.3.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, 0 errors; no `set_option`; the file is byte-identical to the one at `25678e3`, so signatures and the one-tactic probe stand.
- Dependency check: `depcheck: 33 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note on the bare `import Mathlib`, not raised). The only files changed outside the folder are those of the pull request's own second roadmap, ModularCategoryCongruenceAndGalois.
- Pull request text against this head: the last paragraph of the description states this change correctly (the five facts once in the pre-modular block; the invertible block begins with the global dimension and the distinct/exhaustive comparison; README only).
- No layer added, removed or reordered; the README at the merge base keeps its 4 layers and §3.3 is the one heading added.

Overlap check: read QuantumGroupModularData, PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (main) as in the previous review and ModularCategoryCongruenceAndGalois (this pull request); the general-field identities and characters of §3.3 are owned here only; nothing shared. BraidedFusionWittAndCores (open) was not read: its head is not among the checkouts given; the description states the order of the two pull requests.

Source independence: changed passages only: 1 passage (the rewritten sentence of §3.3) compared with 1 source (EGNO, Proposition 8.13.11 and the proof after Corollary 8.14.5), none shared beyond the formula; largest share EGNO, all but one of the citing passages (the other is DGNO); contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]). Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about the hosted build of this and the earlier head and about the tools used concern services outside the worktree and were not checked.
- Ownership against open pull requests other than those named in the overlap line was not checked.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** All but one of the README's source locators are to one textbook (EGNO 2015), read from an author's copy; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description names further tools.
