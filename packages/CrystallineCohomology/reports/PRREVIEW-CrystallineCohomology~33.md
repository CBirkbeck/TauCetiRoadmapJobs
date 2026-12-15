# Review of CrystallineCohomology (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 92 changed lines since `d31cf75`. The change is the new §CR.3.6 (the crystalline projective-bundle formula) with its bookkeeping lines; I recomputed its four parts, its proof sketch and its three Checks on projective space, rank one, a ruled surface and a base with torsion, read both of Gros's locators at the printed pages, and resolved the supplier and consumer citations it adds. Nothing blocks: the folder is accepted. There are two small corrections (parts (1)–(3) assume more than their proof uses; one sentence of the description is contradicted by the head) and one format note on untouched text. Nothing is left for a human to decide.

## C01 — Parts (1)–(3) of §CR.3.6 assume X smooth over a perfect field, but the proof given uses neither

A later roadmap that needs the formula for a singular X, or over a divided-power base other than `W_n(k)`, would not find it here and would be led to state it again.

The proof sketch works object by object on the crystalline site. At (U,T,δ) with U affine and E trivial it uses only: the lift `ℙ^r_T` of `ℙ^r_U`, which is smooth over T whatever U is; part (1) of *Smooth-lift comparison and PD filtration*, stated for any PD ring in which p is nilpotent; the de Rham cohomology of projective space over an arbitrary ring (Stacks 0FMJ, cited in CR.3.5); and (4)–(5) of *The crystalline first Chern class and the hyperplane class*, stated over any PD scheme over `Z_(p)` with p locally nilpotent on X. For X=Spec k[ε]/(ε²) and E=O², the same computation gives `Γ(T,O_T)` in degrees 0 and 2 and zero elsewhere at every object, so (1) and (2) hold there. No stated result is affected: Gros states the isomorphism for X smooth over k (Chapitre I, §2.1 and (5.1.3)), and the three consumers the change names all take X smooth over a perfect field.

The author could state (1)–(3) for a PD scheme (S,I,γ) on which p is nilpotent and any scheme X over V(I), with compatibility under PD base change in place of reduction from `W_(n+1)` to `W_n`; the perfect field and proper smooth X stay in (4), and smooth X in the Check for n=1 (lines 3555–3573).

## C02 — The description says the needs of §CR.3.6 lie inside Layer CR.3; its *Needs:* line names two other layers and two other roadmaps

The description's sentence is: "Units that cite all of Layer CR.3 of CrystallineCohomology now also wait for §CR.3.6, whose own needs lie inside that layer." At the head, the *Needs:* line of §CR.3.6 (lines 3604–3609) lists, besides sections of CR.3.2, CR.3.3 and CR.3.5, one target each of Layers CR.1 and CR.2, EnhancedDerivedSheaves Layer E1 and SchemeAndStackFoundations §5.4. The first three were already needs of Layer CR.3; §5.4 is not: the README at the merge base cites no section of Layer 5 of SchemeAndStackFoundations, and the change adds it to the supplier contracts (lines 602–605) and to the Dependencies of Layer CR.3 (line 3638). A reader of the description is not told that Layer CR.3 gains a supplier section.

Text that would be right: "Units that cite all of Layer CR.3 of CrystallineCohomology now also wait for §CR.3.6, which needs Layers CR.1–CR.3, EnhancedDerivedSheaves Layer E1 and SchemeAndStackFoundations §5.4 (projective bundles); §5.4 is new among the suppliers of CrystallineCohomology."

## N01 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, *Needs:* line of the Gysin target in Layer CR.3:duality (lines 7620–7622)

The line cites SchemeAndStackFoundations Layer 2 by two italic titles, *Coherent Grothendieck duality* and *Tor-independent base change for quasi-coherent complexes*, that are not headings or labels of that roadmap, so a reader cannot find them; its §§2.18–2.19 hold the duality statements. For a separate pull request; this one did not write the line.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.3.6 *Crystalline projective-bundle formula*, *Needs:* | SchemeAndStackFoundations §5.4 | yes, on main: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E = relativeProj(Sym E^∨)` for E locally free of rank e+1, with `O(1)`, `pullback` (`ℙ(f^*E)=X′×_X ℙ(E)`), `projectiveBundle_dual_convention` | lines convention; quotients of E are Proj Sym E = ℙ(E^∨), as the README says |
| CR.3.6, *Needs:* | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: §E1.4 (tensor, internal Hom, pullback, pushforward) | yes, on ringed sites | layer already a supplier of CR.3 |
| Supplier contracts, new bullet (lines 602–605) | SchemeAndStackFoundations §5.4 | yes | yes: the names are §5.4's own API names | new supplier section (C02) |
| Layer CR.3 Dependencies (line 3638) | SchemeAndStackFoundations §5.4 | yes | yes | — |
| Downstream consumers, new bullet (lines 11983–11986) | MotivesAndAlgebraicCycles §2.9; CrystallineCohomologyPartII §4.7; CohomologyComparisons §6.8, at this head | yes, all three headings exist | yes: each cites §CR.3.6 (after ⊗K₀ for smooth projective X; flag-bundle injectivity at level W_n; the decomposition on a smooth proper special fibre) | all three uses lie inside (2) or (4) |

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| CR.3.6 (2); first Check | X=Spec k, E=k^(r+1), r=1, 2 | left: W_n in degrees 0,2,…,2r / right: H^*_dR(ℙ^r_(W_n))=W_n·h^i, i≤r, odd groups 0 | agree |
| CR.3.6 (1)–(2), r=0 | E invertible, P≅X, ξ⁰=1 | single summand, map π^* / π an isomorphism, π^* bijective | holds |
| CR.3.6 (1), classes as morphisms | degree 2i | Hom_D(O_X[−2i],Rπ_*O_P)=H^(2i)(X_crys,Rπ_*O_P) / Leray: =H^(2i)_crys(P/W_n) | holds |
| Proof sketch, localisation | object (U′,T′,δ′) of Cris(P/W_n) over (U,T,δ) | U′ open in π⁻¹(U)=P_U, T′→T a PD map / δ′ compatible with δ, hence with γ on (p) | the two categories agree; flagged as part of the target |
| Proof sketch, local value | (U,T)=(Spec k, Spec W_n), r=1 | H^q_dR(ℙ¹_T/T)=O_T, 0, O_T / ⊕O[−2i]: O_T at q=0, 2 | agree; ξ↦h by c₁ (4)–(5) |
| CR.3.6 (4); third Check | curve C of genus g, rank 2 | formula: 1, 2g, 1+1, 2g, 1 / Euler characteristic 4−4g=χ(ℙ¹)·χ(C) | holds; degree 2 has the ξ·H⁰ term |
| Second Check (n=1) | X=ℙ¹_k, E=O⊕O(1), P the Hirzebruch surface F₁ | formula: 1, 0, 2, 0, 1 / Hodge numbers h⁰⁰=1, h¹¹=2, h²²=1, Picard rank 2 | agree |
| CR.3.6 (4), reduction step | cone C perfect over W(k), C⊗^L k=0 | top H^m(C)/p=H^m(C⊗^L k)=0 / H^m(C) finitely generated, so 0; descend | C=0, map an isomorphism |
| CR.3.6 (4) with torsion | X the surface of CR.3.5 (d), r=1 | H²(P)_tors=H²(X)_tors=k⊕k / H⁴(P)⊇ξ·H²(X)_tors=k⊕k | consistent: an isomorphism of complexes, not only of free parts |
| API: ξ^(r+1)=0 | E trivial; against E=O⊕O(1) on ℙ¹ | trivial: ξ=pr^*h, h^(r+1)∈H^(2r+2)(ℙ^r)=0 / F₁: ξ²=−c₁(E)ξ up to convention, degree ±1≠0 | true only for trivial E, as stated |
| Sign of ξ^i∪π^*x at p=2 | x of odd degree | ξ^i∪π^*x=(−1)^(2i·deg x)π^*x∪ξ^i=π^*x∪ξ^i | no sign ambiguity |
| Convention sentence | §5.4: ℙ(E)=Proj Sym E^∨ | rank-one quotients of E: Proj Sym E / ℙ(E^∨)=Proj Sym E^∨∨ | equal |
| Hypotheses of (1)–(3) (C01) | X=Spec k[ε]/(ε²), E=O² | local value Γ(T,O_T) in degrees 0, 2 at every object / smoothness of U used nowhere | (1)–(2) hold; hypothesis unused |

- The change: `TauCetiRoadmap/CrystallineCohomology/README.md` only, 86 insertions and 6 deletions: §CR.3.6, one overview-table cell, the scope paragraph, the opening and Dependencies of Layer CR.3, one supplier bullet, one consumer bullet. No heading, layer id or item is removed or retitled; `Suggested.lean` is unchanged. The other files the pull request changes lie in the five folders named as its own.
- Source locators checked, 2 of 2 correct: Gros, Chapitre I, (5.1.3)–(5.1.4), printed pp. 23–24 (Gros lines 693–702; (5.1.3) is quoted from Berthelot–Illusie, Thm 2.5); Chapitre III, (2.1.2), printed p. 65, with the dual-bundle clause on printed p. 66 (Gros lines 1960–1965, contents at lines 94–99). Gros's bundle is of rank r+1 on X smooth over k (line 344). No target of the seeded sample lies in the changed or affected text; the README flags no locator as unverified.
- Internal citations opened, 7: CR.3.3 first Chern class (4)–(6) and cup products; CR.3.2 base change and perfectness (3); CR.3.5 (a), (b); CR.2 smooth-lift comparison (1); CR.1 morphisms of crystalline sites (localisation stated for opens only, as the sketch says).
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. DerivedDeRhamCohomology's scope excludes the de Rham projective-bundle formula and none states a crystalline one; the only roadmaps naming a crystalline projective-bundle formula are this one and its three consumers in this pull request, which cite §CR.3.6. Three other open pull requests change this roadmap; none conflicts in this folder and no cited id is dropped.
- Library: the pinned Tau Ceti has `TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.lean` and `BaseChange.lean` but no crystalline cohomology, so §CR.3.6 is not statable and nothing is missing from `Suggested.lean`.
- Supplier order: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`; SchemeAndStackFoundations is on main and does not cite CrystallineCohomology.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two `sorry` warnings (lines 49 and 82), nothing else.
- Previous review (same head): no finding to repair; its two small corrections and its format note stand unrepaired and are restated above after rechecking. Description read in full: the table row, the §CR.3.6 bullet, the order of supply and the sources sentence agree with the head; one sentence does not (C02).

Source independence: 5 passages compared with 1 source (changed passages only: statement (1)–(2), statement (4), the proof sketch, the convention sentence, the Checks, against Gros I §5.1 and III §2.1, which are in French), none shared; largest share: the Stacks Project, about 255 of the README's source mentions (rough count by name; Kato about 238, Bhatt–Lurie–Mathew about 207); no layer is added, removed or reordered, so contents were not compared.

Research link: §CR.3.6 is the projective-bundle theorem of Berthelot–Illusie (1970) as Gros (1985) uses it to build crystalline Chern and cycle classes, the input of a crystalline Weil realization; the roadmap's later layers reach Hyodo–Kato (1994) and Bhatt–Lurie–Mathew (2018). Rests on the README's references and Gros I §5.1, III §2.1.

## Not verifiable

- Berthelot–Illusie, *Classes de Chern en cohomologie cristalline* (C. R. Acad. Sci. Paris, 1970), Thm 2.5, the original of part (1): not opened; the README cites Gros's statement of it, which was read.

## Source issues

- none

## For the human reviewers

- none
