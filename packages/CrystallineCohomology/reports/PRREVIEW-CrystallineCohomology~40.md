# Review of CrystallineCohomology (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `6f70bdc`. Accepted: the previous review had no finding, and its two small corrections and its format note are repaired correctly. The route of the projective-bundle formula now rests on Stacks Lemma 50.11.4, which is stated over an arbitrary ring; the *Needs:* line of the Ekedahl trace cites SchemeAndStackFoundations §§2.18–2.19, which state everything it names; the three statements of the stalk-form dependency agree. One small correction (the repaired sentence now conflicts with another open pull request) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The rewritten sentence of the projective-bundle route conflicts with the rewrite of the same sentence in the open pull request #4856, and no order is stated

Both pull requests replace "(the de Rham cohomology of projective space over any ring in (a) of *Proper smooth tests and a crystalline torsion surface*)" in the proof sketch of the *Crystalline projective-bundle formula* (`TauCetiRoadmap/CrystallineCohomology/README.md`, lines 3606–3610), each with its own wording: this head cites Stacks Lemma 50.11.4 over `Γ(T,O_T)`; #4856 at `e1073a3` writes "by the argument of (a) …, which holds over every base ring" with the Hodge groups spelled out. A trial merge of the two heads reports a content conflict in this README at that hunk (and in two READMEs of other folders). Both wordings are true; whichever merges second must be rebased and keep one of them. The citation of the Stacks lemma is the more exact of the two, so the natural order is this pull request first, with #4856 dropping its version of the sentence; a line in the description saying so would settle it.

## N01 — Untouched text: nine other *Needs:* items still cite "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality* …)" or "(*Proper coherent trace*)" by titles that are not headings of that roadmap

The *Needs:* line of the Ekedahl trace now names §§2.18–2.19; the same form remains, for example, in the *Needs:* lines at lines 3285–3286, 7497–7499, 7544 and 7637–7638. The same replacement (§2.19, with §2.20 where Serre duality is meant) would make them resolvable. For a separate pull request; this one did not write them.

## Previous findings

The previous review (of `6f70bdc`) had no finding (no R01). Its other remarks, for the record:

- C01 (two sentences still citing PurityOfBranchLocus §0.1) — repaired: the supplier entry (lines 474–476) and the Dependencies sentence (lines 631–632) now read "Tau Ceti `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap`" and "PurityOfBranchLocus §§2.1–2.2" / "§2.2".
- C02 (projective-bundle route citing (a) "over any ring") — repaired: "by the projective-space de Rham calculation over the affine base ring `Γ(T,O_T)` (Stacks, Lemma 50.11.4 …, also used in (a) …)". The repair conflicts with #4856: C01 above.
- N01 (Layer 2 named where sections could be, lines 7436–7440) — repaired there: "SchemeAndStackFoundations §§2.18–2.19 (derived quasi-coherent categories, the proper coherent trace, and the smooth, finite and composition formulas for the upper shriek functor …)". Other lines of the same form: N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.3:duality, Ekedahl trace (*Needs:*) | SchemeAndStackFoundations §§2.18–2.19 | yes: `### 2.18 Derived categories of quasi-coherent complexes`, `### 2.19 The right adjoint of pushforward and the upper shriek functor` (this pull request's change to that folder touches two *Needs:* lines of Layers 0–1 only) | yes: §2.18 `DQCoh`, derived operations; §2.19 `trace` (counit `Rf_* a_f K → K`), `upperShriek_proper`, `upperShriek_smooth` (`f^!K ≅ f^*K ⊗ Ω^d[d]`), `pushforwardRightAdjoint_affine_finite`, the pseudofunctor `(g∘f)^! ≅ f^! g^!` | regime of §2.19: Noetherian schemes, separated finite type, `D⁺_QCoh`; the use is on `W_n(X)` over `W_n(k)`, X smooth proper over perfect k, which is in that regime |
| CR.3:duality, Ekedahl trace (*Needs:*, item unchanged) | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*) | yes: `## Layer E1: Unbounded derived sheaves and presentability` (on main; not changed here) | yes, as in the previous reviews | unchanged item of the changed line |
| CR.3.6 | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: `## Layer E1: Unbounded derived sheaves and presentability`, `### E1.4 Tensor, internal Hom, pullback, pushforward and change of coefficients` (on main; not changed here) | yes: *enhancedPushforward* `Rf_∗` for a morphism of ringed topoi, with its adjunction to *enhancedPullback*; the use is `Rπ_crys,*O_(P/S)` | *Needs:* line untouched; the changed sentence of the proof sketch is in this section |
| CR.3.6 | SchemeAndStackFoundations §5.4 (`projectiveBundle`) | yes: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E` for E locally free of rank e+1, with `p`, `O(1)`, `structure_flat_proper`, `pullback`, `projectiveBundle_dual_convention` | *Needs:* line untouched; this pull request's change to that folder does not touch §5.4 |
| CR.3:duality.1 | DerivedDeRhamCohomology §1.22 (*Valid exchanges of completion and derived operations*) | yes: `### 1.22 Valid exchanges of completion and derived operations` (on main; not changed here) | yes: `P ⊗^L Λ_I M ≃ Λ_I(P ⊗^L M)` for P perfect, and the limit exchanges; used for the p-complete passage from `W_n` to W in the duality target | untouched *Needs:* line of *Derived crystalline Poincaré duality* |
| CR.3:duality.1 | DerivedModuleAlgebra §1.3 (*The derived completion reflector*) | yes: `### 1.3 The derived completion reflector` (on main; not changed here) | yes: `Λ_I` for finitely generated I, its unit, left adjoint to the inclusion of derived I-complete objects; used with I=(p) | untouched *Needs:* line of the same target |
| CR.3:duality.1 | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*; *Derived sheaf tensor*) | yes: `### E1.3 The enhanced derived category` (*enhancedDerived*) and *derivedTensor* in `### E1.4` (on main; not changed here) | yes: the enhanced derived category of a ringed site and its total tensor, as the trace, Gysin and cycle-class targets use them | the first item stands in the changed *Needs:* line, unchanged; the others are untouched |
| CR.3:duality.1 | SchemeAndStackFoundations §§2.18–2.19 (changed *Needs:* line of the trace); §2.7; Layer 2 by italic title (*Proper coherent Serre duality*, *Coherent Grothendieck duality*, *Proper coherent trace*, *D_QCoh … generated by one perfect complex*, *Tor-independent base change*) | yes: `### 2.7 Cohomology with supports and local cohomology`, `### 2.18`, `### 2.19`, `### 2.20 Relative dualising complexes and modules, Serre duality, curve comparison`, `### 2.21 Dualising complexes`, all in `## Layer 2` | yes: §2.7 `supportedSubsheaf`, `localCohomologySheaf`, `rHZ_adjunction`, `supports_localization_triangle`; §2.18 `perfect_generator`, `torIndependent_baseChange`, `perfect_dual`; §2.19 `trace`, `upperShriek_proper`, `upperShriek_smooth`; §2.20 `cm_serre_duality`; §2.21 `biduality` | the changed line is the first row of this table in full; in the untouched lines the italic titles are descriptions of the content of §§2.18–2.21, not headings of that README |
| Exact supplier contracts, entry for PurityOfBranchLocus | PurityOfBranchLocus §§2.1–2.2 | yes: `### 2.1 Purity of the branch locus`, `### 2.2 The global corollary` (on main; not changed here) | yes: pointwise purity and the global corollary, as the entry restates them | the entry no longer cites the retired §0.1 |
| Layer guide, Dependencies sentence | PurityOfBranchLocus §2.2 | yes: `### 2.2 The global corollary` | yes | agrees with the *Needs:* line of *Componentwise branch purity* |
| Exact supplier contracts and layer guide | Tau Ceti `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap` | yes: `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean` | yes: for `f` with `[LocallyOfFiniteType f]`, an open neighbourhood of x on which f is formally unramified exists iff `(f.stalkMap x).hom.FormallyUnramified` | the entry's wording ("locally of finite type, unramified at a point iff the stalk map is formally unramified") is the declaration's |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| Stacks Lemma 50.11.4 as cited in the projective-bundle route (the diff changes no statement) | n=0, A any; n=1, A=𝔽₂; A=ℤ/4 (a thickening of 𝔽₂, p=2); A=0 | n=0: `H⁰=A·1`, else 0. n=1: `H⁰=A`, `H¹=H¹(O)⊕H⁰(Ω¹)=0`, `H²=H¹(Ω¹)=A·h`. ℤ/4: free of rank 1 in degrees 0,2,…,2r, odd degrees 0. A=0: all zero / README: free on 1,h,…,h^r, zero in odd degrees | holds; the lemma has no hypothesis on A (`Stacks0FMJ` line 766) |
| same, "also used in (a) of *Proper smooth tests …*" | the citation in that target | that target cites Lemmas 50.11.3 and 50.11.4 (tags 0FMI, 0FMJ) for `H^q(ℙⁿ_A,Ω^p)` and `H^{2i}_dR(ℙⁿ_A/A)` / changed sentence: same lemma | holds |
| §2.19 smooth and proper formulas as used by the trace normalisation | `ℙ¹_k → Spec k`; `ℙ^d` | `f^!k = O(−2)[1] = Ω¹[1]`, top cohomology `H¹(Ω¹)=k`; `a_f(k)=O(−d−1)[d]` / README: `Tr^Ek([ω])=1` on `ℙ^d`, trace through `H^d(Ω^d)` | holds |
| `unramifiedAt_iff_stalkMap` as described in the supplier entry | `k[x]→k[t]`, `x↦t²`, char 0, at t=0 and t=1 | t=0: `Ω=k[t]_(t)/(2t)≠0`, not formally unramified, ramified. t=1: 2t a unit, `Ω=0`, unramified / entry: equivalence of the two | holds |

Rows for the untouched statements stand as in the previous review, of `6f70bdc`.

- Change read: 13 insertions, 15 deletions in `README.md`, in four passages (a supplier entry, a Dependencies sentence, one sentence of a proof sketch, one *Needs:* line). No heading, layer, statement, Check or Lean declaration changed; 7 layers at the merge base and at the head.
- Source locators checked against the text: 1 (Stacks Lemma 50.11.4, tag 0FMJ, read in the chapter's text, `Stacks0FMJ` lines 766–785).
- Library declarations opened at the pin: 1 (`unramifiedAt_iff_stalkMap`, `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean`).
- Cross-roadmap citations resolved: 11 (table above), in the folders as they are at this head.
- Supplier order: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no upward or cyclic edge; no supplier added or dropped (SchemeAndStackFoundations and PurityOfBranchLocus stay).
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged and its three signatures are as in the previous review.
- Seeded sample: none of the 15 targets lies in a changed passage. Pull request text: "20 roadmaps" = this folder and 19 others; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id is dropped or defined only by an open revision; #4856 conflicts in this README (C01); the three other open pull requests that change it merge cleanly.
- Source independence: 1 passage compared (changed passages only) with 1 source (Stacks, de Rham Cohomology, Lemma 50.11.4), none shared beyond the statement's forced terms; largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the roadmap builds Berthelot's crystalline cohomology, the saturated de Rham–Witt complex of Bhatt–Lurie–Mathew (*Revisiting the de Rham–Witt complex*) and the Hyodo–Kato log-crystalline comparison used in semistable p-adic Hodge theory; rests on the README's Summary and references.

## Not verifiable

- none in the changed passages (the SGA 1 X, Théorème 3.1 locator of the supplier entry is unchanged text and was not re-opened).

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists the repository's goals script generates from the READMEs (fingerprints and needs of each item), so a pull request that repairs citations must regenerate them.

## Source issues

- none

## For the human reviewers

- none
