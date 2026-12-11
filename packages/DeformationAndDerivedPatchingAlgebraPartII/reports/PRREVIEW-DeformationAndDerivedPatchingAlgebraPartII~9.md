# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at 7550235)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `adeab3b`: the Downstream consumers line now also names the consumer's §0.4 for the finite-map case of K0.8, which repairs the one small correction of the previous review. The title and description, read against this head for this folder, agree with it. No findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- The previous review (at `adeab3b`) had no findings. Its one small correction:
- C01 (consumer line omits the consumer's §0.4) — repaired: "completion, quotients and flat maps in its §4.7, and along finite maps in its §0.4" (README line 2081); the consumer's §0.4 carries K0.8 on its Needs line.

## Verified sound

"SOP" means `TauCeti.IsSystemOfParameters`. `k` is a field, `p` an odd prime.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Consumer line, README 2080–2081 | DirectSummandsAndBigCohenMacaulay §4.7 and §0.4 at this head | Claimed: completion, quotients, flat in §4.7; finite in §0.4 | §4.7 route: `B/P`, `B̂`, flat `B → B′`. §0.4 law: finite injective local `A → B`, equal dimension; Needs line cites K0.8 | Agrees | — |
| K0.8 finite case, as §0.4 uses it | `ℤ_p → ℤ_p[√p]`; `k⟦u,v⟧ → k⟦x,y⟧`, `u ↦ x²`, `v ↦ y²`; `k⟦x⟧ → k` | `(p) = (√p)²`, radical `(√p)`, length 1; `(x²,y²)`, radical `(x,y)`, length 2; `(x) ↦ (0)`, length 1 | `dim = 1`: SOP; `dim = 2`: SOP; `dim k = 0 ≠ 1`: not injective, excluded by the dimension hypothesis | Covers the use | — |

The rows for the untouched statements stand as in the previous review, of `adeab3b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (lines 2080–2081) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | yes | route of (1), (2), (4): quotient, completion, flat local |
| Downstream consumers (lines 2080–2081) | DirectSummandsAndBigCohenMacaulay §0.4 | yes | yes | third law: finite injective local map of equal dimension; hypotheses of K0.8's finite case (`R` Noetherian local, `S` local, `φ` finite, `dim S = dim R`) cover it |

- Cross-roadmap citations resolved: 2 (the consumer's §4.7 and §0.4, at this head; both roadmaps are on main).
- The change: one sentence extended at its end inside the roadmap's own list of consumers; no statement, proof, instruction or gap wording; no source locator; no Lean declaration touched. Against the merge base the folder has 76 insertions, 0 deletions, one heading added (`### K0.8`), no layer removed, retitled or added.
- Supply direction: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. This roadmap precedes DirectSummandsAndBigCohenMacaulay in the merge order.
- Automatic checks: all passed on this head (one note of form on the bare `import Mathlib`). My own rerun for this folder alone lists the pull request's nine other roadmap folders as changes outside it; they are the pull request's own, each with its review, and no file changes outside the ten folders. Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`.
- Pull request text against this head, for this folder: the table row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay"; "6 new units in 6 supplier roadmaps" (the diff adds six unit headings to suppliers: AbelianVarietiesOverFiniteFields 8.8, DGAInfinity 8.5, this roadmap's K0.8, DerivedModuleAlgebra 1.10, QWittVectors 1.10, SporadicOrders 1.3); "No existing statement of a supplier is moved or renumbered; the other changes to suppliers are entries added to their own lists" (true here: the consumer line and the "From Tau Ceti" entry); "Ten README files, and the `Suggested.lean` of SporadicOrders" plus one docstring line of the BelyiMaps `Suggested.lean` (the diff: 10 READMEs, 2 Lean files, the BelyiMaps one by one line); the counts 9 closed (6 citations and 3 stated by their consumer), 3 with token kept, 1 open, of 13, are consistent with one another and with the title. No sentence about this folder is contradicted by the head, and no change to this folder is left unstated. Sentences about the other folders are left to their reviews.
- Seeded sample: none of the sampled targets lies in the changed or affected text.

Overlap check: read DeformationAndDerivedPatchingAlgebra, DirectSummandsAndBigCohenMacaulay, SchemeAndStackFoundations (the results list is empty); the transport of systems of parameters is owned only here (§K0.8); nothing else shared. No cited id is dropped or defined only by an open revision; the open pull requests listed as conflicting with this pull request conflict in other folders, not in this one.

Source independence: changed passages only; 1 passage (the extended consumer sentence) compared with 0 sources, since it cites none and states only which section of the consumer uses K0.8; largest share cesnavicius, about 38 locators against about 37 for stacks; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passage. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
