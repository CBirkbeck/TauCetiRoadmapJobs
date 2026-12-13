# Review of AbelianSurfacesModularity (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. Both changed lines are in §7.1 (its weight-constraint sentence and its *Needs:* line); they replace layer citations of AutomorphicGaloisRepresentationsPartII with §AG2.0.4 and §AG2.P.2, which exist on `main`, are unchanged by this pull request, and state what §7.1 uses under hypotheses that cover it. The folder and every supplier §7.1 cites are identical to the head the previous review read; §7.1 was read again against BCGP25 Lemma 10.2.5, and the supplier sections, the dependency check and the elaboration were run again at this head. There is no finding. There is one small correction and two format notes, none blocking; two of them (C01, N02) concern untouched text and belong to a separate pull request. One scope fact is left for the human reviewers.

## C01 — Untouched text: README, supplier contracts — ten supplier gaps inherited from `main`

Ten paragraphs of the supplier contracts (lines 1081, 1083, 1085, 1118, 1124, 1152, 1154, 1160, 1174 and 1180) say what a supplier "must provide" under a gap slug, for example `gap:dyadic-selfdual-polarized-lift` for AbelianSchemesAndArithmeticModuli. The routes that rest on them cite statements that no roadmap makes. They are on `main`; this pull request neither touches nor relies on them. The repair belongs to a separate pull request: state each one as a new section at the end of the supplier layer whose subject it is (or in this roadmap, where it is special to it) and cite that section. The open pull request #4856 does this for this folder: at its head `7ca2867` the README has none of the ten paragraphs, and a trial merge of the two heads merges this README without conflict, so both changes survive in either order.

## N01 — In §7.1, one changed paragraph cites §AG2.0.4 and then the layer AG2.0 for a fact §AG2.0.4 also states

The changed sentence at line 843 cites "AutomorphicGaloisRepresentationsPartII §AG2.0.4" for 2a_τ=wt(ψ). Later in the same paragraph, "AG2.0 matches r_(p,ι)(ψ) with ψ_w at places w not above p" cites the layer, although §AG2.0.4 states this matching too. The same mix stands in four more places: line 841 cites "AG2.P" for the de Rham property, which §AG2.P.2 gives; the last Check (line 854) cites "AG2.0"; the supplier contract (line 1196) cites "AG2.0" and "AG2.P", each followed by its section's title; lines 1056 and 1072 cite "AG2.0". Every one resolves. Writing §AG2.0.4 and §AG2.P.2 there would make the contracts name what the *Needs:* line names.

## N02 — Untouched text: README, line-number locators in Layers 7–9, the library contracts and the References

Thirty lines give a line of a text extraction or a line number after a library file, for example the statement of §7.1 ("§10.2, pp. 213–214, line 9896") and the Mathlib contract ("`Mathlib/LinearAlgebra/SymplecticGroup.lean` (lines 58 and 101)"). A reader holding the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Dropping the line numbers fixes both: keep the theorem, the printed page, the declaration and the file.

## Previous review

The previous review of this folder, at `233ef48`, had no finding. Since that head the folder is unchanged, and so is every supplier §7.1 cites (the only folder changed since is AdicCoefficientsAndComparisons, which this README does not cite). Its remarks stand as they were: C01 (ten inherited gaps, untouched text) is C01 above, N01 (mixed layer and section citations in §7.1) is not repaired and is N01 above, N02 (line-number locators, untouched text) is not repaired and is N02 above. None blocks.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main`; this pull request does not change that folder | yes | Matching at every v∤l under geometric reciprocity; a_τ+a_τ′=wt when τ, τ′ restrict to c-conjugate embeddings of F₀ (c=id if totally real); wt even then. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, on `main` | yes | D_dR(V\|G_L) ≅ L⊗_K D_dR(V) for de Rham V; comparisons pass to images of commuting idempotents; finite E/ℚ_ℓ coefficients. |
| §7.1 | ArithmeticGaloisRepresentations §5.12 | yes | yes | Potentially abelian representations: ρ\|G_L ≅ ⊕χ_i^(⊕a), ab=n, one orbit, induced from the stabilizer field. |
| §7.1 | ArithmeticGaloisRepresentations §7.1, Tensor induction | yes (a block of §7.1) | yes | Tensor induction, used for the Asai construction. |
| §7.1 | ArithmeticGaloisRepresentations §7.6 | yes | yes | Projective lifting. |
| §7.1 | AutomorphicGaloisRepresentations §3.13 | yes | yes | A de Rham character unramified outside a finite set is the avatar of an algebraic Hecke character. |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §13.3 | yes, on `main` | yes | Cuspidal AI_(K/F)(ψ) for quadratic K/F when ψ≠ψ∘σ. |
| §7.1 | ModularityAndLanglandsExtensions §1.9 | yes | yes | Odd Artin conjecture over totally real fields, A₅ images. |
| §7.1 | ModularityAndLanglandsExtensions §1.11 and "Automorphic induction and its cuspidality criterion" | yes; both headings present at this head | yes | GL₂×GL₂→GL₄; cyclic induction with the local comparison at every place. |
| §7.1 | GL2AutomorphicRepresentationsAndTransfer R17.5.1, R17.5.4–R17.5.7 | yes, on `main` | yes | Dihedral, tetrahedral and octahedral Artin automorphy; projective lifting; matching at every finite place. |
| §7.1 | Tau Ceti `TauCeti.GlobalNumberFields.HeckeCharacter.IsAlgebraic` | yes, at the pin (`TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Algebraic.lean`) | yes | Integer exponents on the identity component. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1: totally real K₀ gives 2a_τ=wt(ψ), via §AG2.0.4 | K=ℚ(√2,√3); K=ℚ(2^(1/4)), K₀=ℚ(√2); K₀=ℚ; ψ=‖·‖_K | c=id, τ′=τ: 2a_τ=wt. ‖·‖_K: a_τ=−1, wt=−2. ℚ(2^(1/4)): the complex pair restricts to one embedding of K₀, a_τ=a_τ̄=wt/2 | true | none |
| §7.1: parallel ψ is finite order times a norm power | a_τ=wt/2 at every τ | ψ‖·‖^(wt/2) trivial on (K_∞^×)⁰, so of finite order ω; r(ψ)=r(ω)ε^(−wt/2): ρ finite up to twist | true | none |
| §7.1: matching at w∤p, cited "AG2.0" (it lies in §AG2.0.4) | ψ=‖·‖_ℚ, ℓ≠p | r=ε_p; ε_p(Frob_ℓ^geom)=ℓ⁻¹=‖ℓ‖_ℓ, uniformizers to geometric Frobenius | true | N01 (form) |
| §7.1: ψ_p is de Rham above p, via §AG2.P.2 | ρ=Ind_(G_K)^(G_ℚ)ψ_p, w\|p | Mackey: the identity double coset gives ψ_p, rank 1 of 4, cut out by a G_K-equivariant idempotent; restriction keeps de Rham | true | none |
| §7.1: the K₀ dichotomy and its Check | K=ℚ(ζ₈); K=ℚ((−2)^(1/4)); quartic CM with exponents (0,1) | ℚ(ζ₈): K₀=K, E=ℚ(√2). ℚ((−2)^(1/4)): sole quadratic subfield ℚ(√−2)=E. Both K/E quadratic. CM: wt=1, odd, non-parallel | true | none |
| §7.1 statement against BCGP25 Lemma 10.2.5 | irreducible, de Rham at p, abelian over Galois L, ν(c)=−1, not finite up to twist | The same five conditions in the source; printed pp. 213–214; cases b=2 and b=4 as in the README's route | agrees | none |

- Source locators checked against the text: BCGP25 Lemma 10.2.5 and its proof, pp. 213–214 (BCGP25 lines 9896–9958), read at this head; Lemmas 10.2.3–10.2.4 and Remark 10.2.6 at the lines the previous review gives. The 15 seeded targets (0.2, 1.1, 2.1, 2.2, 2.3, 2.5, 2.6, 3.2, 4.4, 4.7, 5.1, 5.2, 6.5, 6.6, 9.2) lie in untouched text the change does not affect and were not checked.
- Supplier sections opened at this head: the 11 rows above (headings located; §AG2.0.4 and §AG2.P.2 read in full for what §7.1 uses).
- Library declarations opened: 1, `TauCeti.GlobalNumberFields.HeckeCharacter.IsAlgebraic` (defined as algebraicity of the infinity type on the identity component).
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; no Lean declaration removed or added.
- Supplier order: `depcheck: 35 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` gives no output; the file has no declaration, `sorry` or `set_option`, so no signature comparison or one-tactic probe applies.
- Overlaps: #4856 (head `7ca2867`) and this head merge this README cleanly (trial merge; the two conflicts are in ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII, outside this folder); #5417 merges cleanly. The description's shared-folders paragraph names both for this folder with the rule "whichever merges second is rebased onto the first". No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.
- Pull request text: "changes 87 READMEs" checks out (87 files, all `README.md`, none outside `TauCetiRoadmap/`); the AutomorphicGaloisRepresentationsPartII bullet ("cites its sections by main's ids") describes this folder's two changed lines. The description has no summary block. No correction.

Downstream use: not repeated; this is a review of the change, and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. The change adds no object; it replaces two citation ids.

Source independence: changed passages only; 2 passages (lines 843 and 856) compared with 1 source (BCGP25, proof of Lemma 10.2.5, case b=4, p. 214), none shared: the source's b=4 case is five lines and the README's K₀ argument is its own derivation. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by the changed lines.

## Source issues

- **Misprint** in BCGP25 at the proof of Lemma 10.2.5, case b=2, p. 213: the source says det(V_i) is a restriction to a group written G_G of a character of G_ℚ; it should be G_F, F the quadratic field K_i; affects nothing.
- **Gap** in BCGP25 at the proof of Lemma 10.2.5, case b=4, p. 214: the source asserts that the induction of χ from G_K to G_E is cuspidal without a reason; it should note that χ differs from its σ-conjugate because ρ is irreducible; affects the proof.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References (line 1244 onward) give no journal publication for it.
