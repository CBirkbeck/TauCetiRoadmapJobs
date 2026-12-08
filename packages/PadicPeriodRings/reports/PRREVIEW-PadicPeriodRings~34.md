# Review of PadicPeriodRings (pull request #4656 at cfef960)

**Verdict:** needs changes

**Summary.** An incremental re-review of the four lines changed since `97abea8`: the new target of §3.1, the unique `K₀`-algebra lift `K̄→B_dR⁺`, is mathematically sound and supported by Fontaine §1.5.7, but it gives that lift a second owner. VectorBundlesAndIsocrystalsPartII §0.8, a folder of this pull request, still constructs the same lift at the same generality and says its supplier does not cover the general base field; that is the one finding. There are no small corrections and three format notes (two carried); nothing new is left for a human to decide.

## R01 (P2) — The algebraic-closure lift `K̄→B_dR⁺` now has two owners: §3.1 here and VectorBundlesAndIsocrystalsPartII §0.8

An implementer of VectorBundlesAndIsocrystalsPartII §0.8 is told to build a map that §3.1 of this roadmap now builds, and is told that no supplier covers it; two constructions of one object would result, with an extra comparison to prove between them.

In §3.1 (line 429) the head adds "Extend these constants to the unique `K₀`-algebra lift `K̄→B_dR^+` of the fixed inclusion `K̄⊂C_K`", for the general `K` of the Conventions (complete, discretely valued, perfect residue field), with `G_K`-equivariance. `TauCetiRoadmap/VectorBundlesAndIsocrystalsPartII/README.md` §0.8 (line 168), for the same class of `K`, says "Construct the canonical embedding `ι : K̄ → B_dR⁺` as the unique `K`-algebra map with `θ ∘ ι` equal to the inclusion `K̄ ⊂ C`" and proves its equivariance from uniqueness. The two are the same map: a `K`-algebra lift is a `K₀`-algebra lift, and that is unique. Its supplier contracts (lines 1151 and 1210) say that PadicHodgeTheory §0.3 supplies the lift for finite `K/ℚ_p` only and that "this roadmap's §0.8 constructs the same lift over the general base field of the Conventions, which that section does not cover". At this head PadicHodgeTheory §0.3 (line 87) no longer constructs the lift; it uses the one "supplied by PadicPeriodRings §3.1", and §3.1 covers the general base field. The sentence added in §3.1, "This is the algebraic-closure lift consumed by PadicHodgeTheory §0.3 and ShortGRH", leaves this third roadmap out.

The smallest change: in VectorBundlesAndIsocrystalsPartII §0.8 replace the construction and the equivariance argument by a use of the lift of PadicPeriodRings §3.1 (the density of its image stays that section's own theorem); in lines 1151 and 1210 cite PadicPeriodRings §3.1 in place of PadicHodgeTheory §0.3 and drop the clause that §0.8 constructs the lift; add PadicPeriodRings §3.1 to the *Needs:* line of §0.8's consumers that use `ι`. The alternative, keeping the construction in §0.8 and withdrawing the general-`K` lift from §3.1, would leave PadicHodgeTheory §0.3 and ShortGRH without their supplier, so the first is the one that fits this head.

## N01 — One code-maintenance instruction remains in §5.1

(Carried, not repaired.) The paragraph on canonical public names (line 507) still ends "Update affected declarations and consumers together, removing obsolete specialized names rather than retaining compatibility aliases", which describes an edit of the library, not a statement to prove.

## N02 — The sentence on Fontaine–Ouyang editions in §5.5 comments on a source the passage no longer cites

(Carried, not repaired.) The source line of the semistable tensor embedding (line 626) ends "These locators specify the edition; Fontaine–Ouyang editions use different chapter and proposition numbering." No Fontaine–Ouyang locator stands there, so the sentence would read better removed.

## N03 — The new sentence of §3.1 names ShortGRH without a section

"consumed by PadicHodgeTheory §0.3 and ShortGRH" (line 429): the consumer is ShortGRH/CrystallineRepresentationsAndKisinModules, statement (b) on the de Rham presentation and its proof route, which identify the embedding of `ℚ̄_p` with "the lift of PadicPeriodRings §3.1"; naming that roadmap would let a reader find it.

## Previous findings

The previous review had no finding (R); these are its format notes.

- N01 — not repaired: §5.1 still ends "Update affected declarations and consumers together, removing obsolete specialized names rather than retaining compatibility aliases"; written again as N01.
- N02 — not repaired: §5.5 still has "These locators specify the edition; Fontaine–Ouyang editions use different chapter and proposition numbering"; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 existence and uniqueness of the `K₀`-algebra lift `K̄→B_dR⁺` | `a=√p`, `p` odd and `p=2`; `a∈K₀` | `X²−p`: derivative at `√p` is `2√p≠0` in `C_K` (characteristic 0, also `p=2`); two roots in `B_dR⁺` reduce to `±√p`, distinct: one lift; `a∈K₀`: the structure map | true | none |
| §3.1 the lift is not the Teichmüller-type element (plausible wrong model) | `[(p^♭)^{1/2}]` | `θ=√p`, but square is `[p^♭]≠p` (`p−[p^♭]` generates `ker θ`); not a root of `X²−p`: excluded by `K₀`-algebra map | determined | none |
| §3.1 `G_K`-equivariance and theta identity | `g(√p)=−√p` | `g(ι√p)` is a root of `X²−p` with `θ=−√p`, so equals `ι(−√p)=ι(g√p)`; `θ∘ι=id` on `K̄` by construction | true | none |
| §3.1 union over finite `L/K` equals the Hensel lift | `L=K(√p)`, `L₀=K₀`; `L` unramified, `L₀≠K₀` | `L₀/K₀` algebraic, so the embedding of `L` is a `K₀`-algebra lift of `L⊂C_K`, unique: restrictions agree | consistent | none |
| §3.1 "does not choose a coefficient-field section" | `C_K→B_dR⁺` | lift defined on `K̄` only; Fontaine §1.5.8 a): no section is continuous or `G`-equivariant; the README claims neither | consistent | none |
| §3.1 against VectorBundlesAndIsocrystalsPartII §0.8 (R01) | general `K` of both Conventions | §0.8: unique `K`-algebra lift; §3.1: unique `K₀`-algebra lift; a `K`-lift is a `K₀`-lift: same map, two constructions | two owners | R01 |

The rows for the statements not listed here stand as in the previous review, of `97abea8`.

- Source locators checked against the text: 1 of the seeded sample falls in the changed passage (§3.1). Fontaine, Le corps des périodes p-adiques, §§1.5.1–1.5.7, printed pp. 71–74 (`Fontaine94 line 399–494`, read from Numdam): §1.5.2 complete DVR with residue field `C`; §1.5.6 functoriality and independence of `K`; §1.5.7 Galois action and that `B_dR⁺`, `B_dR` are `K̄`-algebras. The source obtains the `K̄`-structure from the invariants `(B_dR⁺)^H=K̄^H` through Tate's theorem; the README's Hensel route is its own and uses only the DVR statement of the same section, so the ring construction stays independent of Layer 1 as §3.1 says. The fetch through the sources service recorded the entry `Fontaine94` in the package manifest.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §0.3 (line 87, uses the lift of §3.1; its supplier paragraph, line 1515, names it); ShortGRH/CrystallineRepresentationsAndKisinModules (statement (b) and its proof route cite PadicPeriodRings §3.1 where the previous head cited PadicHodgeTheory §0.3); VectorBundlesAndIsocrystalsPartII lines 168, 1151, 1210 (R01). A search of the READMEs on main and at the open heads for the lift found no further owner.
- Pull request text against the head: the description states "The full algebraic-closure lift `K̄→B_dR⁺`, including uniqueness, finite-extension compatibility and Galois equivariance, is supplied in §3.1"; it agrees with the head. No other sentence is touched by the change.
- Files changed outside the folder since `97abea8`: six READMEs, all in roadmap folders of this pull request; the ones bearing on §3.1 were read (above).
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line. The *Needs:* line of §3.1 (§2.1, PerfectoidSpaces, Mathlib) covers the new target: it uses only the DVR statement of the same section and `C_K` of §2.1.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`; the file is unchanged since the previous review, so the one-tactic probe and the signature comparison were not rerun.
- Automatic checks: all pass except one process-word hit (set aside below).

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the period rings, invariant functors and predicates are owned here and imported there, and PadicHodgeTheory §0.3 now imports the algebraic-closure lift from §3.1. The lift is also constructed by VectorBundlesAndIsocrystalsPartII §0.8 (R01); its owner should be PadicPeriodRings §3.1. Eight other open pull requests change this README and conflict with this head; by the decision of the human reviewers, citations are brought to the new numbers by whichever merges second.

Source independence: changed passages only; 1 passage compared with 1 source (Fontaine, §§1.5.1–1.5.7), none shared (the README's route differs from the source's); largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Colmez, Une construction de `B_dR⁺` (the "Colmez12" of VectorBundlesAndIsocrystalsPartII), Lemme 1.3: not read; the Hensel argument was checked directly instead.
- Serre, Local Fields; Tate 1967; Ax 1970; Fontaine, Représentations p-adiques semi-stables: not reopened; they bear on no changed passage.
- The description's counts of its own audit (1,001 roadmaps, 2,368 citations resolved): not recomputed.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; the change since `97abea8` adds a target to §3.1 and removes or renumbers nothing.
