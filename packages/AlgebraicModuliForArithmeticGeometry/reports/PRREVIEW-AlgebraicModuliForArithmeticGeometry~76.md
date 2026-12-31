# Review of AlgebraicModuliForArithmeticGeometry (pull request #7915 at d15c48c)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f0368bc`, and this round read the pull request's title and description against the head. Accepted: there is no finding. The one earlier small correction is settled, since the consumer's two lines that cited §1.10 now cite §1.11, so the description's sentence on the numbering holds; the title and description agree with the head for this folder. Two format notes on §1.11 are carried over, neither blocking, and nothing is left for a human to decide.

## N01 — The first Check of §1.11 calls `a` "the identity", but `a` maps to projective space over ℤ

In §1.11's first Check (line 1116), `a : X → P^I` has target `P¹` over ℤ, so for `X = P¹_k` it is the projection `P¹_k → P¹_ℤ`, the identity only after base change to k. The Check holds read that way; "a the projection `P¹_k → P¹_ℤ`" would make it literal.

## N02 — The roadmap's lists do not record §1.11's consumer or its Tau Ceti inputs

`## Downstream consumers` has no sentence for TwistedBundlesAndHermitianPencilsPartII, which cites §1.11, and the From Tau Ceti part of `## Exact supplier contracts` does not name `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` or `AlgebraicGeometry.Proj.veroneseIso`, which §1.11's *Needs:* line uses. One sentence at the end of each list would record them.

## Deferred findings

- D01 — resolved: in `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md`, the *Needs:* line of 2.1 (line 466) and Layer 2's Dependencies (line 623) now cite `§§1.4 and 1.11`.

## Previous findings

- The previous report, at `f0368bc`, had no finding. Its C01 is deferred finding D01, resolved at this head (above). Its N01 and N02 concern text this head keeps word for word; they are N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.11 as the consumer's 2.1 now cites it (`A′ = L^n ⊗ p*A`, L very ample relative to the blow-up p, A very ample over k) | blow-up of `P²_k` at a point, `L=H−E`, `A=O(1)`, `n=1` and `n=2`; J one element; `n=0` | Powers then composites: `L^n` relative to p through `P^{I_n}`, then `L^n⊗p*A` over k. `n=1`: `(2H−E)²=4−1=3`. `n=2`: `(3H−2E)²=9−4=5`, and the consumer's formula gives `K·K−n²=9−4=5` with `K=O(3)`. One-element J: `σ=id`, `L⊗f*N=L`. `n=0`: excluded by `n≥1` (`P^{I_0}=Spec ℤ`) | Holds; the consumer's hypotheses (`n>0`, A very ample) are §1.11's; none |

The rows for the untouched statements stand as in the previous review, of `f0368bc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.11 | SchemeAndStackFoundations §0.3 | yes, at this head ("0.3 Proj, base change and the relative Proj"; the pull request's additions there are §§4.27–4.28) | yes, as in the previous review | no section of this folder changed since `f0368bc` |

- **The change since `f0368bc`.** No line of this folder; outside it, 8 README lines and 6 `Suggested.lean` lines of `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/`, which renumber its supplier citations (this roadmap's §1.10 → §1.11 on two lines; SchemeAndStackFoundations §4.26 → §4.27 and §4.27 → §4.28). All fifteen citations of this roadmap in that README were read: §1.4 (six) and §1.11 (five, plus the supplier-contract heading) resolve to the units of those numbers at this head; none cites §1.10.
- **The pull request's text, read against the head.** Title: names the roadmap the pull request adds; this folder appears as a supplier addition, which the description states. "Main carries AlgebraicModuliForArithmeticGeometry §1.10 … the sections added here are … §1.11": `main` has §1.10 and no §1.11; the head has §1.11 after it, before Layer 1's Examples. "this roadmap's citations of them use those numbers": true at this head. "outside the roadmap folder the diff changes only the three supplier READMEs": the diff against the merge base `c2642d6` touches six files, the new folder's three and one README in each of the three supplier folders (15, 63 and 100 added lines, none removed). No section, headline or declaration of this folder is removed or renumbered, and no supplier is dropped, so nothing is left unstated. The merge-order block names #3027 as also changing this folder.
- **Cross-roadmap citations resolved (2):** SchemeAndStackFoundations §0.3 from §1.11; the consumer's §§1.4 and 1.11 into this folder.
- **Elaboration.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings, nothing else; the file is unchanged since the merge base. `metadata.toml`: `math.AG`, `core = true`, unchanged.
- **Automatic checks.** All of the worker's checks passed at this head. Run again: `depcheck: 160 roadmaps, 1112 edges, 0 problem(s)`; `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes. The seeded sample does not fall in a changed passage (there is none), and the README flags no locator as unverified.
- **Overlap.** No id this README cites is dropped by an open pull request, and this pull request drops none; the ids two pull requests both add (SchemeAndStackFoundations §§4.27 and 4.28) lie in another folder, and the description says that the second to merge renumbers.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§0.3 and the headings of §§4.25–4.28 at this head), FunctionFieldArithmeticPartII, FunctorOfPoints and ResolutionOfSingularitiesCharacteristicZero as in the previous review; nothing shared.

Source independence: changed passages only; no passage of the folder changed since `f0368bc`, so 0 passages were compared with 0 sources at this round (the previous review compared the 2 passages of §1.11 with Stacks tag 01WE, none shared). Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.11 belongs to the theory of relatively very ample sheaves, on which Layer 1 builds the projective embeddings behind the roadmap's Hilbert and Hom families; TwistedBundlesAndHermitianPencilsPartII 2.1 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the two READMEs and on Stacks, Morphisms, sections 39 and 44.

Scope: mainstream mathematics — the change adds no headline: one Layer 1 unit on relative very ampleness. EGA II (Publ. Math. IHÉS 8, 1961; read on Numdam), Prop. 4.4.8 and Cor. 4.4.9(ii), states the Segre and power steps; Stacks Lemma 29.44.7 (01WE), read, the composite. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #3027, which also changes this README, was not read, so whether its conflict touches the lines around §1.11 was not tested.

## Source issues

- none

## For the human reviewers

- none
