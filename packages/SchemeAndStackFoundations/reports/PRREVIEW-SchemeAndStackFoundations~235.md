# Review of SchemeAndStackFoundations (pull request #9165 at c5961f4)
**Verdict:** accepted

**Summary.** Accepted: the folder has no changed lines since the accepted review of `9d8259e`, and the description now correctly identifies §0.36 and its three signatures. No findings, small corrections or format notes remain for this round; the automatic checks pass and the Lean file elaborates. Nothing additional requires a human decision beyond final approval.

## Previous findings

- No R findings were raised at `9d8259e`.
- Previous C01 — the shared §0.36 remains a merge-time coordination point. The description explicitly assigns renumbering and citation updates to the second pull request to merge, as the earlier correction requested; no edit is needed now.
- Previous C02 — repaired: the description says “the three signatures of its new §0.36”, matching `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2843, and `Suggested.lean`, line 540.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.36(c), named in the revised description | `K=𝔽₂`, `S=K[ε]/(ε³)`, `T=K×K`; enumerate all 64 tensor elements | `S_s=K`; `(a+bε+cε²)²=a+bε²`. Both idempotent sets are `{(0,0),(1,0),(0,1),(1,1)}`; four elements each. | Equality holds. Over any field extension, idempotence forces `b=c=0`, `a²=a`; the spectrum stays connected and nonempty. | none |

The other adversarial rows stand as in the previous review, of `9d8259e`.

- Change checked: 0 folder lines since `9d8259e`; against the merge base, 60 README insertions and 34 Lean insertions, with no deletion, renumbering or changed existing fingerprint; `core = true` remains present.
- PR text checked: the supplier-addition paragraph names §0.36, all three declarations and three imports correctly; the collision paragraph records second-to-merge renumbering. The title concerns the principal roadmap; this folder is explicitly described as a supplier addition.
- Sources and libraries: 0 new locators or declarations require re-review; the seeded sample meets no changed passage. The prior source, signature and padding checks stand.
- Cross-roadmap references: the consumer's §2.2 and its citation of §0.36 still resolve to the same statement. The sole intervening edit is in the separately reviewed ResolutionInPositiveCharacteristicPartVI ownership paragraph; it changes no citation of this folder. No paths changed outside the six authorized folders.
- Automatic checks: every worker check passed at `c5961f4`, including the targeted build and supplier-gap check; none set aside. Repeated dependency output: `depcheck: 160 roadmaps, 1151 edges, 0 problem(s)`.
- Repeated section output: `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exited successfully, with 69 `sorry` warnings and no other diagnostics. Both reviewed files are regular files; the worktree is unchanged.
- Filed text: none found.

Overlap check: the comparison at `9d8259e` stands: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII; nothing shared by the addition. GroupSchemesOverABase §4.7 owns the finite-type scheme statement; §0.36 owns the arbitrary-algebra tensor-idempotent statement. No changed ownership claim requires a fresh comparison.

Source independence: changed passages only; 0 roadmap passages changed and 0 new source comparisons. The previous comparison stands: 6 passages with 1 source, none shared; largest share stacks-project, 3 of 3 locators of the addition. No layer was added, removed or reordered since that review.

Research link: the README supplies scheme and stack foundations for arithmetic roadmaps, de Jong's alterations (1996) among its headlines. The added §0.36 is the algebra of Stacks, Section 10.48 (geometrically connected algebras), and supplies ResolutionInPositiveCharacteristicPartVI §2.2. Rests on the README, the consumer's README and the Stacks section read.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link, as the previous review recorded); the added §0.36 is commutative algebra stated in Stacks, Algebra, Definition 10.48.3 and Lemmas 10.48.2, 10.48.6, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- none for this incremental change; the unchanged mathematics was not reviewed afresh beyond the displayed instance.

## Source issues

- none

## For the human reviewers

- none
