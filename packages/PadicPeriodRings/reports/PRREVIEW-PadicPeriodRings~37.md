# Review of PadicPeriodRings (pull request #4656 at 4c02328)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `4d010d0`: the previous review had no finding, and its small correction and its format note are both repaired. The two additions to §3.1 are correct: Colmez's Lemma 1.3 (pp. 111–112) is the right source for the existence and uniqueness of the lift `K̄→B_dR⁺`, and the new Check, that a ring map `ℚ_p→B_dR⁺` lifting the inclusion need not be the canonical one, is true. No finding; one small correction (a secondary locator of the density theorem that `main` has is not carried into §3.1), not blocking. Nothing new is left for a human to decide.

## C01 — The second locator that `main` gives for the density theorem is not carried into §3.1

On `main`, VectorBundlesAndIsocrystalsPartII §0.8 cites the density of `ι(K̄)` in `B_dR⁺` with two locators: Colmez, Une construction de `B_dR⁺`, Theorem 3.1(iii), p. 117, and "CN25, Proposition 2.13(ii), p. 11". The *Sources* line of §3.1 (line 433) carries the first (and adds Colmez 1994, Theorem 1(iii), and Proposition 3.6), but not the second, and the References have no entry for that paper; at this head the CN25 locator survives only in the supplier contracts of CstConjectureForDaggerVarieties. The theorem stays fully supported by its primary sources, so no statement is affected; a reader comparing with `main` loses the pointer to where the statement is used for general `K`.

Adding "; see also CN25, Proposition 2.13(ii), p. 11" to the *Sources* line, with its reference entry, would complete the move. Everything else that §0.8 has on `main` is in §3.1: existence, uniqueness and equivariance of the lift, the density theorem, Lemma 1.3, and all five checks (the fifth, on the coefficient-algebra condition, is the one this head adds).

## Previous findings

- C01 — repaired: the description now says "§3.1 takes over the general-base algebraic-closure lift `K̄→B_dR⁺`, Colmez's theorem on density in the inverse-limit topology, and their checks from VectorBundlesAndIsocrystalsPartII §0.8".
- N01 — repaired: the density paragraph now reads "dense for the inverse limit of the `p`-adic Banach quotient topologies (the canonical topology described in §3.2)", which is the topology §3.2 puts on `B_dR⁺`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 new Check: a non-canonical ring lift `s:ℚ_p→B_dR⁺` | `K=K₀=ℚ_p`, basis element `x`, generator `ξ` of `J` | `θ(f(x+ξ,…))=f(x,…)≠0` for `f≠0`, so a unit; extends to `ℚ(T)`; Lemma 1.3 with `F=ℚ(T)` extends to `ℚ_p`; `s(x)−ι(x)=ξ≠0`, `θ∘s=id` | true | none |
| §3.1 uniqueness of the `K₀`-algebra lift, against that Check | `F=K₀` versus `F=ℚ(T)` in Lemma 1.3 | `F=K₀`: one lift of `K̄` (separable closure ≅ integral closure in `C`). `F=ℚ(T)` with the twisted structure: another ring lift. Consistent | true | none |
| §3.1 lift, source Lemma 1.3 | hypotheses: `F` char 0, `B` local, `I`-adically separated and complete, residue field `C` | `B_dR⁺` complete DVR with residue field `C_K`, a `K₀`-algebra: hypotheses hold; conclusion gives existence and uniqueness on `K̄` | supported | none |
| §3.1 density, topology clause | §3.2's definition | §3.2: "`B_dR^+` carries the inverse limit of the `p`-adic quotient topologies"; same topology as in the density statement | agree | none |
| §3.1 Check on `X²−p` against the new Check | `K=ℚ_p` | both lifts of `±√p` are `ℚ_p`-algebra maps of `ℚ_p(√p)`; only one lifts the inclusion; no conflict with the non-`ℚ_p`-linear `s` | consistent | none |

The rows for the statements not listed here stand as in the previous review, of `4d010d0`.

- Source locators checked against the text: 1, the one the diff adds (none of the seeded sample falls in the changed passages). Colmez, Une construction de `B_dR⁺`, Lemma 1.3: statement at the foot of printed p. 111, continued with its proof on p. 112 (`Colmez12 line 103–124`); hypotheses and conclusion as in the table.
- Move of VectorBundlesAndIsocrystalsPartII §0.8 compared item by item with `main`: lift (existence, uniqueness, equivariance), density, Lemma 1.3, Theorem 3.1(iii), five checks present in §3.1; one secondary locator absent (C01). Base field: the `K` of the Conventions, as on `main`.
- Cross-roadmap citations resolved at this head: VectorBundlesAndIsocrystalsPartII §0.8 and §0.9 (*Needs:* PadicPeriodRings §3.1), CstConjectureForDaggerVarieties §5.1 (now through VectorBundlesAndIsocrystalsPartII §0.9, with a supplier contract for PadicPeriodRings §3.1 at the generality of the Conventions), PadicHodgeTheory §0.3, ShortGRH/CrystallineRepresentationsAndKisinModules §1.5(b).
- Files changed outside the folder since `4d010d0`: two READMEs, both in roadmap folders of this pull request; each change read. The pull request changes nothing outside `TauCetiRoadmap/`.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`. The file is unchanged since `4d010d0`, so the one-tactic probe and the signature comparison were not rerun; the diff changes no Lean statement.
- Pull request text against the head: 8 layers and 42 numbered sections counted in the README; the sentences on §3.1 and on CstConjectureForDaggerVarieties §5.1 agree with the head; nothing contradicted or left out.
- Automatic checks: all pass except one process-word hit (set aside below).

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the period rings, invariant functors and predicates are owned here and imported there. The algebraic-closure lift and the density of its image are owned by PadicPeriodRings §3.1 and imported by PadicHodgeTheory §0.3, VectorBundlesAndIsocrystalsPartII §0.8 and, through it, CstConjectureForDaggerVarieties §5.1. Eight other open pull requests change this README and conflict with this head; by the decision of the human reviewers, citations are brought to the new numbers by whichever merges second, and the description says so for the closest of them.

Source independence: changed passages only; 2 passages compared with 1 source (the sentence on the lift and the new Check against Colmez 2012, Lemma 1.3 and its proof), none shared; largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Colmez, Une construction de `B_dR⁺`, the label "(iii)" of the density item of Theorem 3.1: the recognised text of the open copy garbles the item labels; the item is there, third of five, on printed p. 117 (as in the previous review).
- CN25, Proposition 2.13(ii), p. 11 (the locator of C01): not among the texts available for this roadmap and not opened; C01 asks only that the locator `main` has be carried, not that it be changed.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; the change since `4d010d0` removes or renumbers nothing.
- The decision of 2026-12-08 moving VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1 was applied: §0.8 keeps its number and title and cites §3.1; the lift, density theorem and all five checks are in §3.1 (one secondary locator: C01).
