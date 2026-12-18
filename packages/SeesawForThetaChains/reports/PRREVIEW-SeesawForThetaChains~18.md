# Review of SeesawForThetaChains (pull request #6707 at 3f4cb23)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SeesawForThetaChains/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d76762b`, so this round read the pull request's title and description against this head and against the folder's change from `main` (4 lines: the citation of ThetaKernelsForUnitaryDualPairs §3.3b (a) in the route and the *Needs:* line of 6.2c, and the widened supplier-contract entry). The text describes that change correctly and the head contradicts none of its sentences about this folder. Accepted, with no finding and no small correction; one format note on untouched text is carried over. The questions left to the humans are the standing ones of scope and licence about the formal proof.

## N01 — Untouched text: ten *Needs:* lines write this roadmap's own sections as bare numbers right after a supplier's section

For example "RowTowerAndRallisIdentities §5.4, 6.6, 6.7, 6.8, 6.10, 6.11" at 6.12 (line 301) and "ThetaChainsOnDefiniteUnitaryGroups §2.2, 6.2" at 6.4 (line 187) read as sections of the supplier. A semicolon before the roadmap's own sections would avoid it. This text is on `main` and the pull request does not touch it; it is for a separate pull request.

## Previous findings

- The review of `d76762b` raised no finding (no R01) and no small correction; its one format note is N01 above, on text the pull request does not change.

<details><summary>What was checked</summary>

The worker's automatic checks all passed on this head; their only note is that `Suggested.lean` imports all of Mathlib, which is never a finding. The folder has no changed line since the head the previous review read, and the files changed outside it since then lie in other roadmap folders of this pull request, none of which this roadmap's changed passage cites.

The title and description, against this head: "No section is added, renumbered or relabelled" holds (no heading line changes anywhere in the pull request, and none in this folder against the merge base); the entry "SeesawForThetaChains 6.2c (§3.3b)" among the *Needs:* lines that omitted a section is what the folder's diff shows, with the matching citation in the route and in the contract entry; "the corrected text cites only sections that are on `main`" holds here, since ThetaKernelsForUnitaryDualPairs §3.3b is on `main` with its statements (a), (b) and the sentence that both hold with the roles of `V` and `W` exchanged, and this pull request does not change that section; "the three `Suggested.lean` files that change" is the count the head shows, and this folder's is not among them; the dependency check gives no upward citation and no cycle for this roadmap. The description says that this pull request and the other open one that changes this folder have no fixed order and that the second to merge is rebased on the first. The sentence that the wording is carried unchanged from that other pull request was not checked (below).

`Suggested.lean` elaborates with no message.

</details>

## Verified sound

| Statement | Instances tried | Values computed (README / supplier) | Result | Change |
|---|---|---|---|---|
| 6.2c route: `ω₀ = ω_{V_A,W₀} ⊗ ω_{L,W₀}` by §3.3b (a), roles exchanged (the statement the description's 6.2c entry names) | `dim V_A = a`; `V_A = 0`; `W₀ = 0` | Character of `V′₀ = V_A ⊥ L` restricts to `F^×` as `η^{a+1} = η^a·η`, the product of the two factors'. `V_A = 0`: factor `S(0) = ℂ`, `η⁰ = 1`. `W₀ = 0`: both sides trivial | agrees | none |
| Contract entry for §3.3b: "likewise with the roles of `V` and `W` exchanged. Used in 6.2c, 6.3" | (a), (b); exchanged roles | Supplier on `main`: (a) the other member decomposed; (b) the group's own space decomposed; "Both hold likewise with the roles of `V` and `W` exchanged". 6.2c uses (a) exchanged; 6.3 cites §3.3b at its route | agrees | none |

The rows of the previous review for the untouched statements (6.3 (a); the identification `w ↦ (τ∘w)^*` and the factor `δ₂/δ₁` of 6.2c; the formal proof's condition on `τ`) stand as in the previous review, of `d76762b`.

Supplier citations of the section the pull request changes:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2c | ThetaKernelsForUnitaryDualPairs §3.3b (a), roles exchanged | yes, on `main` and at this head (identical text) | yes | (a) with the closing sentence on exchanged roles: `V′₀ = V_A ⊥ L` decomposed, `U(W₀)` acting |
| 6.2c | ThetaKernelsForUnitaryDualPairs §4.4a | yes, on `main` | yes | heading "The global Weil representation of a unitary pair" |
| 6.2c | MetaplecticAutomorphicForms §3.3 | yes, on `main` | yes | heading "Unitary dual-pair splittings" |
| 6.2c | MetaplecticAutomorphicForms §6.17 | yes, on `main` | yes | heading "Jacobi group" |

- Record: against the merge base `2eed295` the folder changes by 2 insertions and 2 deletions in `README.md`; no heading, layer or item removed, retitled or renumbered; `Suggested.lean` unchanged.
- Since `d76762b`: 0 changed lines in the folder.
- Source locators checked this round: 0 (no locator changed; the seeded sample falls in no changed passage).
- Library declarations opened: 0 (`Suggested.lean` declares nothing; its docstring names the three headlines as not statable).
- Cross-roadmap citations resolved: 4 (the table above), each against `main` at `992c940`.
- Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message; nothing for the `#check` comparison or the one-tactic probe to act on.
- Outside the folder: every other changed file lies in a roadmap folder this pull request revises (eleven sub-roadmaps of the family and DiamondsAndVStacks); the family index is unchanged. Automatic checks: all passed.

Overlap check: read RowTowerAndRallisIdentities, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality, BesselPoincareSeriesAndGramBounds; nothing shared. The change adds no object; it cites an existing section of a supplier that the scope paragraph already lists as not owned here.

Source independence: changed passages only; 2 passages compared with 1 source (the parenthetical of the 6.2c route and the contract entry for §3.3b, beside ThetaKernelsForUnitaryDualPairs §3.3b, a roadmap of this repository), none shared; largest share [FormalProof], nearly all of the README's bracketed source citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 of the chain of theta lifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (Announcement, 2026; FormalProof); 6.2a–6.2d exchange Bessel and Fourier–Jacobi periods of theta lifts, the periods of GanGrossPrasadUnitaryGroups §4.1. Rests on the README's summary, 6.2a–6.2d and References.

Scope: mainstream mathematics — the check is of what this pull request adds to a roadmap on `main`: a citation of an existing supplier section, no section, target or source, which passes as a correction. Field: automorphic forms (theta correspondence, Bessel and Fourier–Jacobi periods). The roadmap's own sources are unrefereed (README, References); no venue was verified this round.

## Not verifiable

- The description's sentence that the wording of each correction is carried unchanged from the other open pull request that changes this folder: that pull request's files were not available to this review.
- The [FormalProof] locators of the seeded targets: not opened this round; no locator changed since `d76762b` and none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- Scope: the README's only sources are [FormalProof], an unrefereed Lean development announced on 20 November 2026 (README, References: `github.com/leanprover-community/riemann-hypothesis`), and that announcement. No published work is cited. The maintainers' decision 1 on scope names another repository; whether it covers this development was not assumed.
- Licence: the family index (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`) records that the formal proof was published without a licence; this README cites its file paths and declaration names only.
