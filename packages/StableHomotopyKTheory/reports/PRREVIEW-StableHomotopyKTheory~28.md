# Review of StableHomotopyKTheory (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `382c87f`. The change is the merge of `main`: only the two generated files `STATUS.md` and `PROGRESS.md` moved, and both are now identical to the copies on `main`; `README.md` and `Suggested.lean` are unchanged, so every statement stands as reviewed. No finding, no small correction and no format note. For the human reviewers: the decision on published theorems was applied, and Arlettaz's survey still could not be read.

## Previous findings

The previous review (at `382c87f`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §1.18, path components of BC (cited by the new status text as done) | span a ← c → b; two-object discrete category; empty category | span: directed reachability from a gives {a} only, zigzag classes 1, BC an arc, π₀ = 1; discrete: 2 = 2; empty: 0 = 0 | the symmetric closure is needed, as the README says |
| §4.5, π₀ of S⁻¹S (named by the new status text as the next target) | ranks groupoid ∐ GLₙ(ℤ); trivial S | monoid ℕ, group ℤ; (2,1) ↦ +1, (1,2) ↦ −1; arrow (2,1) → (3,2) keeps 1; trivial S: both sides trivial | agrees with the README's Checks |
| §4.3, K(S) = B(S⁻¹S), with the status text's remark that x ⊗ swap x lies in the base component | x = (a,b) | (a,b) ⊗ (b,a) = (a⊗b, b⊗a) ≅ (a⊗b, a⊗b), reached from (1,1) by translating with a⊗b; class [ab] − [ab] = 0 | consistent with §4.5's inverse by swapping |
| §4.24a, the integers Lₖ (the pull request's one section here; text unchanged) | k = 2,…,8 | 2, 2, 6, 6, 2, 2, 30, recomputed from the admissible sequences for p = 2, 3, 5 | agrees with the README |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a (unchanged) | DGFloer Layer 1 items 2 and 4 | yes, DGFloer §1.2 and §1.4 | yes | DGFloer's README changed since `382c87f` only in the form of its own citations of other roadmaps |
| §4.24a (unchanged) | GeneralizedCohomology G2.8 | yes, its §2.8 (G2.8) | yes | that README changed in two unrelated lines |
| §4.24a (unchanged) | AlgebraicTopology 8.3, AlgebraicKTheory 5.1 | yes | yes | AlgebraicKTheory changed in two unrelated `*Needs:*` lines |

- Changed files: `STATUS.md` and `PROGRESS.md` only (27 insertions, 18 deletions); each is identical to the file on `main`, so the pull request's own change to the folder is still the 26 lines of `README.md` (§4.24a, its sentences in the Layer 4 Dependencies, the scope section and the AlgebraicKTheory contract, two references).
- Sections the new status text names (§§1.14–1.16, 1.18, 2.11, 2.33, 4.3, 4.5; AlgebraicTopology 4.7 and 8.5): each heading is present with that subject.
- Cross-roadmap citations resolved: the rows above, and the consumer BernoulliBoundsForClassGroupEigenspaces 9.8, which still cites §4.24a with the same Rₘ.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: against the merge base the head removes, renumbers or retitles no layer or item; it adds the id 4.24a only.
- Changes outside the folder: every other folder the pull request changes is one of its own roadmap folders, each with a review of its own; nothing else.
- Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; the Γ-space group completion is GeneralizedCohomology G2.8's and the Hurewicz map AlgebraicTopology 8.3's, both cited; the Hurewicz-kernel bound is stated nowhere else; nothing else shared. The two other open pull requests that change this folder merge cleanly with it; none drops an id cited here.
- Source independence: changed passages only; the change holds no passage of the roadmap's text (0 passages compared with 0 sources); largest share W IV, as in the previous review; contents not compared, since no layer is added, removed or reordered.
- Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ), which BernoulliBoundsForClassGroupEigenspaces 9.8 uses with group-homology bounds for torsion in Kₘ(𝒪_L) and Banaszak (2012) uses for wild kernels; the roadmap is the homotopy foundation of Quillen–Waldhausen K-theory. Rests on the README and Banaszak's text.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), the items of §7 cited by §4.24a, pp. 52–55: the journal's host is one the sources service does not classify, and no other legal copy was found; as in the previous reviews.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- The pull request's description: the copy available to this review is cut off before any passage on this roadmap, so its sentences on StableHomotopyKTheory were not read again. What they describe (§4.24a and its consumer) is unchanged since the review that read them as correct; the title and the part that was read say nothing this head contradicts.
- Sample targets 1.5, 1.11, 2.17, 2.18, 3.16, 3.23, 3.25, 4.4, 4.10, 5.14, 5.16, 7.3, 7.7, 7.9 and 7.13 lie in text the change does not touch; their locators were not checked in this re-review.

## Source issues

- none

## For the human reviewers

- Decision applied: published theorems of the family live in the general roadmaps. §4.24a states in full the Hurewicz bound that BernoulliBoundsForClassGroupEigenspaces 9.8 (a) cites; nothing leaves this roadmap.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal's host is unclassified). Its wording and the numbering of the cited items were not compared.
