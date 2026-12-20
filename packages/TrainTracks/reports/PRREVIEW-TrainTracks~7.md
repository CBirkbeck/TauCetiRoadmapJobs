# Review of TrainTracks (pull request #6809 at 2cc258f)
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 112 lines changed since `5f55fd8`, and the one finding of the previous review is repaired on this side, since "Scope and ownership" now says that the marking, the collapse item and the edge bound are owned here. The new Tau Ceti citations in §§2.1, 4.4 and 6.1 were opened at the pin and say what the text says of them; `Suggested.lean` elaborates with `sorry` as its only warning. One small correction remains (the stretch factor theorem of §7.3 still has no locator), no format note; the human reviewers are asked the same three things as before, the ownership question now resting with the other pull request.

## C01 — The stretch factor theorem of §7.3, a headline, still cites no source

The new sentence after the items of §7.3 (line 863) says that the statements "are proved here, from the train track property of `f` (§5.1) and the growth rate of §2.3". That tells a reader where the proof is, not where the literature states the result, and every other headline has a locator. The statement is standard (the eigenvalue of an irreducible train track representative is the growth rate of the class, and is `1` exactly for classes of finite order), so a locator should exist in bestvinaHandel92 §1 or in a survey; I could read neither that paper nor a text that states it, so I name none. Add the locator of a source that states it, beside the sentence already there.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 letter count (reworded) | `a↦ab, b↦a`, `l=[a,b]` | `w=(1,1)`; `subst l = aba` has count `(2,1)`; `M w = [[1,1],[1,0]](1,1) = (2,1)` | true |
| 1.2 criterion, `k`-fold substitution | `k=0`; Lean form | `k=0` gives `[(a,true)]`, reduced; `Suggested.lean` has `(subst φ)^[k] [(a, true)]`, as the README now says | agrees |
| 2.1 Tau Ceti paragraph | `[[1,1],[1,0]]`; empty index | `r=1.618` with `v=ℓ=(r,1)`; spectral radius of the complex image is `ofReal r`, so `perronRoot = r`; the left-eigenvector lemma needs a nonempty index, which §2.1 assumes | true |
| 2.3 submultiplicative limit | Fibonacci map; subadditive variant | `N(k)=fib(k+2)`: `N(2)=3 ≤ N(1)²=4`; Mathlib's lemma gives the limit of `N(k)^(1/k)`; the subadditive one gives `N(k)/k`, which diverges here | the change is right |
| 3.2 second Check (reworded) | `a↦b, b↦a⁻¹`; `a↦a, b↦ba` | first: irreducible, `λ=1`, lengths bounded by 1; second: positive, so train track, `‖φᵏ(b)‖=k+1`, matrix `[[1,1],[0,1]]` reducible | true |
| 4.4 second item, Hopfian input | finite rank; infinite rank | Tau Ceti's theorem asks finitely generated and residually finite; a free factor of a free group of finite rank is both; the shift on countably many generators is onto and not injective | hypotheses cover the use |
| 6.1 subinvariance, case of equality | `A=[[1,1],[1,0]]`, `w=(1,1)`, `r=2`; `w=(1.618,1)`, `r=1.618`; `−w` | `Aw=(2,1)≤2w`, `ρ=1.618<2`, not an eigenvector; second: `Aw=rw`; `Aw≤λw` is `λ(−w)≤A(−w)`, and the Tau Ceti lemma then gives `A(−w)=λ(−w)` | true |
| 6.1 strict comparison on one index type | `[[1,1],[1,0]] ≤ [[1,1],[1,1]]`; identity blocks | `1.618 < 2`; `[[1,0],[0,0]] ≤ I₂`, both radius 1, and `I₂` is reducible, so the Tau Ceti hypothesis is needed | true |
| 7.3 new sentence | sections it names | §5.1 defines the train track property of `f`, §2.3 the growth rate; both are on the *Needs:* line | consistent |

The rows of the previous review for untouched statements stand as in that review, of `5f55fd8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | FreeGroupsAndLimitGroups §2.1 | yes, on main | yes: Serre graphs, paths with reverse and append, removal of backtracks and the unique reduced path in a homotopy class | citation unchanged |
| 7.3 | FreeGroupsAndLimitGroups §1.1 | yes, on main | yes: conjugate elements of a free group have cyclic reductions that are rotations of each other, so cyclic length is a function of the conjugacy class | citation unchanged; needs `DecidableEq` on the basis, as the supplier states |
| 4.4 | FreeGroupsAndLimitGroups §2.2 | yes, on main | yes: maximal trees, freeness and rank of `π₁` | line rewritten, citation unchanged |
| Layer 4 Dependencies | FreeGroupsAndLimitGroups §§2.1, 2.2 | yes, on main | yes | AutomorphismsOfFreeGroups §1.1 dropped |

Overlap check: read SphereSystemsInThreeManifolds, GrowthOfGroups, RightAngledArtinGroups (open), GraphsOfSpaces, FreeGroupsAndLimitGroups, AutomorphismsOfFreeGroups (main); marked graphs, the forest-collapse isomorphism and the `3n − 3` bound are shared with SphereSystemsInThreeManifolds §7.1: this README now names itself the owner, and that roadmap's text at its head still claims them (for the human reviewers); nothing else shared.

- Library declarations opened at the pin: 10. Mathlib `Submultiplicative.tendsto_lim` (`Mathlib/Analysis/Subadditive.lean`), `Nat.iterate`; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `exists_vecMul_eq_smul`, `exists_pos_eq_smul_of_mulVec_eq_smul`, `mulVec_eq_smul_of_smul_le_mulVec`, `Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.norm_le_of_mulVec_le_smul`, `Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`, `Group.ResiduallyFinite.injective_of_surjective`, and the instance `FreeGroup.instResiduallyFinite`. Each is in the file the README names and has the statement the README gives it.
- Cross-roadmap citations resolved: 2 in changed lines, both on main; SphereSystemsInThreeManifolds read at its open head.
- Source locators checked against the text: none; the diff adds no locator.
- Dependency check: 52 roadmaps, 175 edges, 0 problems, no UPWARD or CYCLE line. Section check: 0 findings.
- Elaboration of `Suggested.lean`: no error, 36 `sorry` warnings, nothing else. The diff changes two docstrings and no statement.
- `metadata.toml` has `core = true`; no change outside the folder; no `set_option`, no sorried data, no machine path.
- The pull request's title and description read against this head: the "Depends on" paragraph and the paragraph on the overlap agree with the text; nothing to correct.

Source independence: changed passages only; 6 passages compared with 2 sources (lyman22, bestvina11, as read for the previous review), none shared; the diff adds no layer and no locator, so the arrangement was not compared again; largest share as before, a tie of clayMargalit17, bestvinaHandel92 and lyman22 with 7 of 23 locators each, of which the first two could not be read.

Research link: §7.2 is the train track theorem of Bestvina and Handel (1992), reproved by Bestvina (2011) through the Lipschitz metric and extended to graphs of groups by Lyman (2022); relative train tracks and the dynamics of `Out(F_n)` build on it. Rests on lyman22 §2 and bestvina11 as read, and on the README.

Scope: mainstream mathematics — Bestvina–Handel, Ann. of Math. 135 (1992) (its DOI resolves to the journal's record; text not read); Lyman, read as arXiv:2102.02848v3, Groups Geom. Dyn. 16 (2022) as the README gives it; Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Previous findings

- R01 — repaired: "The marking of §4.3, the collapse item of §4.2 and the edge bound of §4.4 are owned here, and SphereSystemsInThreeManifolds (its section 7.1) uses the same three". The other roadmap's text is outside this folder.
- C01 — repaired: §4.4 and "From Tau Ceti" cite `Group.ResiduallyFinite.injective_of_surjective` and the residual finiteness of free groups; AutomorphismsOfFreeGroups is no longer a supplier.
- C02 — repaired: the four declarations and `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec` are named in §§2.1 and 6.1 and in the contracts, with what is left to prove.
- C03 — partly repaired: §7.3 now says "These statements are proved here, from the train track property of `f` (§5.1) and the growth rate of §2.3"; there is still no locator (C01 above).
- C04 — repaired: `metadata.toml` has `core = true`.
- C05 — repaired: both docstrings now say "a sanity check of `subst`" and "a sanity check of `transitionMatrix`".
- N01 — repaired: "Layers 5–7 state its results in the form of lyman22, §2".
- N02 — repaired: the tightening, the letter count and the `k`-fold substitution are named in prose and defined where they first appear.
- N03 — repaired: "Unbounded polynomial growth of a train track map is possible only for reducible matrices".

## Not verifiable

- clayMargalit17, Office Hour 6: no legal copy found, as in the previous review; no changed passage rests on it.
- bestvinaHandel92: behind a paywall, as in the previous review; a locator for §7.3 could not be looked for in it.
- seneta06, Theorem 1.6: no legal copy found; the case of equality of subinvariance was proved by hand.

Automatic checks set aside as false positives: five names of the pinned Tau Ceti library (`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `exists_vecMul_eq_smul`, `eq_of_mulVec_eq_smul_of_nonneg`, `exists_pos_eq_smul_of_mulVec_eq_smul`, `mulVec_eq_smul_of_smul_le_mulVec`) were read as names this roadmap claims to declare, because Tau Ceti declares them in the root namespace `Matrix`; all five exist in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 and bestvinaHandel92, two of the three sources with the largest share of locators, could not be read; the wording and arrangement of Layers 1–3 were not compared with Office Hour 6.
- Scope: the proof route of §7.2 (subdivide, then fold whole edges) and its auxiliary statements, the exchange of §6.2, the small folds of §6.5 and the bound of §7.1, cite no source; the description says the route is the roadmap's own.
- Ownership: this README now claims the marking, the collapse item and the `3n − 3` bound; the open pull request #7149 (SphereSystemsInThreeManifolds, scope section, README lines 1252–1253) still says marked graphs are owned by its §7.1.
