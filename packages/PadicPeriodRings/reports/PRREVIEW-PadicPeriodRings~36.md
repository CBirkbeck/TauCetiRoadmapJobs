# Review of PadicPeriodRings (pull request #4656 at 4d010d0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `cfef960`: the one finding of the previous review is repaired, since VectorBundlesAndIsocrystalsPartII §0.8 now uses the algebraic-closure lift of §3.1 and no longer constructs it. The new target of §3.1, Colmez's theorem that the image of `K̄` is dense in `B_dR⁺`, is correctly stated at the generality of the Conventions and is supported by both sources cited for it. No finding remains; there is one small correction (the description does not say that §3.1 now owns the density theorem) and one format note, neither blocking. Nothing new is left for a human to decide.

## C01 — The description does not say that §3.1 now owns Colmez's density theorem

A reader of the description learns that "The full algebraic-closure lift `K̄→B_dR⁺`, including uniqueness, finite-extension compatibility and Galois equivariance, is supplied in §3.1", but not that this head also moves the density of the image of `K̄` in `B_dR⁺` into §3.1. On `main` that theorem is a target of VectorBundlesAndIsocrystalsPartII §0.8; at this head §0.8 only uses it ("both supplied by PadicPeriodRings §3.1"), CstConjectureForDaggerVarieties §5.1 cites PadicPeriodRings §3.1 for it, and the README gains two references (Colmez 1994 and 2012).

A sentence after the quoted one would be enough, for example: "§3.1 also owns Colmez's theorem that the image of `K̄` is dense in `B_dR⁺` for the inverse-limit topology, previously a target of VectorBundlesAndIsocrystalsPartII §0.8, which now cites it; CstConjectureForDaggerVarieties cites §3.1 for it as well."

## N01 — The density statement of §3.1 is in the topology that §3.2 defines, and does not say so

The paragraph on density (line 431) spells out "the inverse limit of the `p`-adic Banach quotient topologies" itself, which keeps §3.1 independent of §3.2; a clause such as "this is the canonical topology of §3.2" would tell a consumer that the two agree.

## Previous findings

- R01 — repaired: VectorBundlesAndIsocrystalsPartII §0.8 now reads "Use the canonical `G_K`-equivariant lift `ι:K̄→B_dR^+` … supplied by PadicPeriodRings §3.1"; its supplier contracts cite §3.1 and no longer PadicHodgeTheory §0.3 for the lift.
- N01 — repaired: the sentence "Update affected declarations and consumers together…" is gone from §5.1.
- N02 — repaired: the sentence on Fontaine–Ouyang editions is gone from §5.5.
- N03 — repaired: §3.1 now names "ShortGRH/CrystallineRepresentationsAndKisinModules §1.5(b)", which is the statement that identifies the embedding of `ℚ̄_p` with this lift.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 density of `ι(K̄)` in `B_dR⁺` | `m=1`; `m=2`; `K̄` replaced by `K` | `m=1`: `K̄⊂C_K` dense. `m=2`: `ξ∈J/J²` nonzero with `θ=0`, needs the theorem. `K` closed, `K≠C_K`: fails mod `J` | true (Colmez 1994 Thm 1(iii)) | none |
| §3.1 lattice `A_inf/I^m ⊂ B_dR⁺/J^m` | `m=1,2`; `p=2` | `A_inf/p=O_C^♭` domain, `ξ≠0` mod `p`: `(ξ^m,p)` regular, `A_inf/ξ^m` `p`-torsion-free, so injective; `m=1` gives `O_C⊂C_K` | a lattice | none |
| §3.1 lattice for ramified `K` (source uses `O_K⊗W`) | `K=ℚ_p(√p)` | `O_K⊗W(R)/I^m` generated over `W(R)/I^m` by `1, ι(√p)`; `p^c ι(√p)` in the `W`-lattice: commensurable, same topology and same density | consistent | none |
| §3.1 Witt-expansion step | `x=Σ pⁱ[xᵢ]` mod `pⁿ` | finite sum of `n` Teichmüller terms; each approximated mod `pⁿ` by `ι(aᵢ)`; `Σ pⁱ ι(aᵢ)=ι(Σ pⁱaᵢ)` since `ι` is a ring map | true | none |
| §3.1 passage to the inverse limit | finite set of conditions at levels `m₁,…,m_r` | basic open set is a preimage from level `max mᵢ` (surjective transitions); one dense image there suffices | true | none |
| §3.1 Check on `X²−p` | `p` odd, `p=2` | derivative `2√p≠0` in `C_K` for all `p`; two roots, residues `±√p`; `g(ι√p)` has residue `−√p`, equals `ι(g√p)` | true | none |
| VectorBundlesAndIsocrystalsPartII §0.8 against §3.1 (previous R01) | general `K` | §0.8 states no construction; one owner of lift and density (§3.1); no other README on `main` or at an open head states the density | single owner | none |

The rows for the statements not listed here stand as in the previous review, of `cfef960`.

- Source locators checked against the text: 3, all in the changed passage (none of the seeded sample falls in it). Colmez, Les nombres algébriques sont denses dans `B_dR⁺`, Theorem 1 with its corollary (iii), printed p. 103 (`Colmez94 line 42–52`), hypotheses those of Fontaine §§1.3–1.5, that is the `K` of the Conventions; its Lemma 4, pp. 105–106 (`Colmez94 line 106–127`), is the approximation of Teichmüller representatives by `p^m`-th powers of roots of `X^{p^m}+ϖX=x^{(n)}`, which is the route the README describes. Colmez, Une construction de `B_dR⁺`, Proposition 3.6, printed p. 119 (`Colmez12 line 379–410`) and Theorem 3.1, printed pp. 116–117 (`Colmez12 line 284–303`).
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §0.3 (line 87), VectorBundlesAndIsocrystalsPartII §0.8 (line 166) and its supplier contracts, ShortGRH/CrystallineRepresentationsAndKisinModules §1.5(b) (lines 409, 434), CstConjectureForDaggerVarieties §5.1 *Needs:* (line 827). No README of the tree cites VectorBundlesAndIsocrystalsPartII §0.8 for the density any more except §3.1's own consumer list.
- Files changed outside the folder since `cfef960`: four READMEs, all in roadmap folders of this pull request; each change read. Nothing outside `TauCetiRoadmap/` is changed by the pull request.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line. The *Needs:* line of §3.1 covers the density route (Colmez's Lemmas 2–4 use only `A_inf`, `θ` and the lift).
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`; the file is unchanged since `cfef960`, so the one-tactic probe and signature comparison were not rerun. The density theorem is not statable at the pins (no lift `K̄→B_dR⁺` there) and is not a headline.
- Pull request text against the head: one omission (C01); no sentence contradicted.
- Automatic checks: all pass except one process-word hit (set aside below).

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the period rings, invariant functors and predicates are owned here and imported there. The algebraic-closure lift and the density of its image are owned by PadicPeriodRings §3.1 and imported by PadicHodgeTheory §0.3, VectorBundlesAndIsocrystalsPartII §0.8 and CstConjectureForDaggerVarieties §5.1. Eight other open pull requests change this README and conflict with this head; by the decision of the human reviewers, citations are brought to the new numbers by whichever merges second.

Source independence: changed passages only; 2 passages compared with 2 sources (the density paragraph against Colmez 1994, Theorem 1 and Lemma 4, and against Colmez 2012, Proposition 3.6), none shared; largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Colmez, Une construction de `B_dR⁺`, the label "(iii)" of the density item of Theorem 3.1: the open copy has no usable text layer and the recognised text garbles the item labels; the item is there, third of five, on printed p. 117, and the 1994 version numbers it (iii).
- Serre, Local Fields; Tate 1967; Ax 1970; Fontaine, Représentations p-adiques semi-stables: not reopened; they bear on no changed passage.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; the change since `cfef960` adds a target to §3.1 and removes or renumbers nothing.
