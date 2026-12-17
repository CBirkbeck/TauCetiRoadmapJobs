# Review of WachLatticesOverTheCyclotomicTower (pull request #6704 at 3d2c188)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e6904e6`, and this round read the pull request's title and description against the head. Accepted: every sentence of the description about this roadmap holds at this head, the sections of PhiGammaModulesAndIwasawaCohomology it cites still exist and state what is used, and the one line that roadmap changed since `e6904e6` leaves the case cited in 6.5 as it was. No finding and no small correction; two format notes carried from the previous review, neither blocking. The scope fact of earlier reviews is left for the humans as before.

## N01 — The supplier contracts and the layer's Dependencies name PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4a and 6.6, but not §6.4b and §6.5, which the text also cites

Unchanged from the previous review. The route of 6.4 (6) (line 141) uses §6.4b and the sources of 6.5 (line 260) name §6.5; the contract paragraph (line 851) has entries for §6.0, §6.4a, §6.1, §6.4 and §6.6 only, and the Dependencies (line 833) list "6.0, 6.1, 6.4, 6.4a and 6.6". Neither section is an input of a proof here, so nothing is unsupported. A clause in the contract paragraph would do, for example "§6.4b: for `F = ℚ_p`, the identification with the positive analytic Wach module of §6.2 (a remark in the route of 6.4 (6)); §6.5: the unlabelled case `s = 1` of 6.5 (1) for positive `V`".

## N02 — PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4b and 6.5 are added by this pull request and by #3027

The second to merge renumbers its addition and its citations. The description settles which: #3027 is the parent of this part and no longer carries these files once `main` is merged into it. Nothing to change in this folder.

## Previous findings

- The previous report (of `e6904e6`) had no finding (no R item) and no small correction.
- N01 — not repaired: line 851 still has no entry for §6.4b or §6.5; written again above as N01.
- N02 — stands as a remark: both pull requests still add PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4b and 6.5; written again above as N02.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Sources of 6.5: the unlabelled case `s = 1` of 6.5 (1) is PhiGammaModulesAndIwasawaCohomology §6.5 with `s = 1`, at this head | `V = ℚ_p(−1)`, `N = πe_{−1}`, `r = 1`, `γ` fixing `F_1` (`χ(γ) ≡ 1 mod p`) | `γ(πe_{−1}) = (γ(π)/π)χ(γ)^{−1}πe_{−1}`; at `π = ζ_p − 1`: `(ζ_p^{χ(γ)} − 1)/(ζ_p − 1) = 1`; so `γ` acts by `χ(γ)^{−1} = χ(γ)^{−r}`, as §6.5 states | agree |
| The line PhiGammaModulesAndIwasawaCohomology changed since `e6904e6` (route of its §6.4 (2): `θ∘φ^{−s}` is `σ^{−s}`-semilinear over `F_s`), against the use made here | `s = 1`: `B_F^+/q ≅ F(ζ_p)` by `π ↦ ζ_p − 1`; `φ^{−1}` on coefficients `a ∈ F` | `θ(φ^{−1}(a·x)) = σ^{−1}(a)·θ(φ^{−1}x)`: semilinear, not `F_s`-linear; dimension count and `Γ_F`-equivariance unchanged, so the diagonal form `χ(γ)^{−r_j}` cited in 6.5 is unchanged | no effect here |
| Description: "the eight repointed citations and the `*Needs:*` line of 6.4 have #3027's wording" | README lines 85, 115, 136, 154, 172–173, 190, 194, 265 against #3027 at `5181fd7` | each of these lines occurs verbatim in #3027's README; lines 833, 845, 851 differ, and the description lists exactly these (Dependencies, ownership, contracts) as differing | holds |
| Description: "where #3027 has `*Corollary of:*` lines"; "the sentence on section numbers in its Conventions is not in #3027" | #3027 at `5181fd7` | `*Corollary of:*` lines there under 6.4 (citing §6.4, §6.6) and 6.5 (citing §6.5); none at this head; the Conventions sentence (line 15 here) absent there | holds |
| Description: "every citation of … §6.0 for the filtered comparison now names §6.4a" | all 14 lines of the head naming §6.0 | the remaining §6.0 citations are for the Wach module, trivial `Γ` action, uniqueness, tensor and twist laws and the height bound; line 115 keeps §6.0 for the rank-one module and names §6.4a for the filtration | holds |
| Title and counts: "19 sections in twelve roadmaps", "citations in three more", "thirteen roadmaps" | the bullets and the "In X" sentences | 5 + 3 + 2 + 9×1 = 19 in 12 roadmaps; three citation-only roadmaps named; thirteen roadmaps have an "In …" sentence | holds |

The rows of the previous review for the untouched statements (6.4 (6), 6.4 (8) and its route, the filtration of §6.4a, the headlines) stand as in the previous review, of `e6904e6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed since `e6904e6`) | PhiGammaModulesAndIwasawaCohomology §§6.0, 6.4, 6.4a, 6.4b, 6.5, 6.6 | yes | yes | headings present at this head; §6.5 read again (positive `V`, `Γ_s`, `Diag(χ(γ)^{−r_j})`) |

- Source locators checked against the text: none new (no passage changed); the five of the previous review stand.
- Cross-roadmap sections resolved at this head: PhiGammaModulesAndIwasawaCohomology §§6.0, 6.1, 6.2, 6.3, 6.4, 6.4a, 6.4b, 6.5, 6.6 (headings); §6.5 and the changed sentence of the route of §6.4 read.
- Record: against the merge base `2eed295` the folder changes 35 lines of the README (18 insertions, 17 deletions); no heading, layer, item or Check removed or renamed; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 39 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: no output, exit 0. The file declares nothing, so there were no signatures to compare and no one-tactic probe to run.
- The pull request's text: the title and description as they stand on GitHub at head `3d2c188` (identical to the quoted copy) were read sentence by sentence for this roadmap: the bullet, the "What it leaves" clause on the labels under the section headings, and the "In WachLatticesOverTheCyclotomicTower" sentences. Each holds. The change against `main` is described as a revision that adds no section, which is what the head shows.
- Other open pull request on this roadmap (#3027): its head differs from this one in this folder; the description puts this part first and has #3027 take `main` afterwards. This head merges with the present `main` without conflict, and `main` has not changed the folder since the merge base. No id this README cites is dropped by an open pull request. Files changed outside the folders the pull request owns: none.

Overlap check: read SelmerLengthBoundsAndLocalLifting, LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts (scope as in the previous review, unchanged) and PhiGammaModulesAndIwasawaCohomology at this head. Berger's comparison, the action of `Γ_F` modulo `φ^{s−1}(q)` and Wach's criterion with one height bound: PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, cited here. The filtered reduction: its §6.4a, cited. The criterion with heights labelled by the embeddings, 6.4 (8), and the Sen operator 6.5: this roadmap.

Source independence: changed passages only; no passage changed since `e6904e6`, so 0 passages compared. Largest share: [FormalProof], 48 of the README's lines naming a source, text not read. Contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to reduced Wach lattices with weights far above `p`. They supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). This rests on the README and the sources read.

Scope: mainstream mathematics — the pull request revises a roadmap on `main` and adds to it no section, target or source, only citations of Berger's comparison (Compositio Math. 140, 2004) and Wach's criterion (Bull. Soc. Math. France 124, 1996; venue read on the cached text); such a change passes. 6.8 and 6.9, on `main` already, rest on an unrefereed Lean repository: see the bullet below.

## Not verifiable

- The [FormalProof] locators (Lean files and declarations of the riemann-hypothesis repository) are not in the sources cache; none is in a changed line.

## Source issues

- none

## For the human reviewers

- Scope (carried, about text already on `main`): the counting theorem 6.8 and the residual bound 6.9 have [FormalProof] as their only source. It is a Lean repository announced on 20 November 2026 ([Announcement]) and not refereed.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read, so wording was not compared against it.
