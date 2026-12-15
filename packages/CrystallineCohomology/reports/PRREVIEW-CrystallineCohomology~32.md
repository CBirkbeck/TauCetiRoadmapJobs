# Review of CrystallineCohomology (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 92 changed lines since `d31cf75`. I recomputed each part of the new §CR.3.6 (the crystalline projective-bundle formula), its three Checks and its proof sketch on projective space, rank one, a ruled surface over a curve, a Hirzebruch surface and a base with torsion cohomology. I also read Gros's locators at the printed pages and resolved the supplier and consumer citations the change adds. Nothing blocks. There are two small corrections: parts (1)–(3) assume more than their proof uses, and one sentence of the description is contradicted by the head. There is also one format note on untouched text, and nothing is left for a human to decide.

## C01 — Parts (1)–(3) of §CR.3.6 assume X smooth over a perfect field, although neither their proof nor any consumer uses it

As stated, a later roadmap that needs the formula over another divided-power base (a non-smooth X, or a PD base other than `W_n(k)`) would find it unavailable and be tempted to restate it.

**Why the hypotheses are not used.** The proof sketch computes `R^qπ_crys,*O` at an object (U,T,δ) from four inputs:
- the smooth lift `ℙ^r_T` of `ℙ^r_U`;
- the smooth-lift comparison of Layer CR.2, which is stated for any PD ring with p nilpotent;
- the de Rham cohomology of projective space over any ring;
- (4)–(5) of *The crystalline first Chern class and the hyperplane class*, which hold over any PD scheme on which p is locally nilpotent.

No step uses that U or X is smooth, or that k is perfect. For example, for `X=Spec k[ε]/(ε²)` and E trivial of rank two, the same computation gives `Γ(T,O_T)` in degrees 0 and 2 at every object.

**Why nothing breaks now.** Gros states the isomorphism in his own setting (Chapitre I, §2.1 and (5.1.3), with X smooth over k), quoting Berthelot–Illusie. The three consumers (MotivesAndAlgebraicCycles §2.9, CrystallineCohomologyPartII §4.7, CohomologyComparisons §6.8) all work with X smooth over a perfect field.

**Possible change.** The author could state (1)–(3) for a PD scheme (S,I,γ) with p nilpotent on S and any S₀-scheme X. Compatibility with reduction would become compatibility with base change along PD morphisms. Perfect k and proper smooth X would stay for (4), and smooth X for the n=1 Check. Present setting: README lines 3555–3570 and the *Hypotheses* paragraph at lines 3572–3573.

## C02 — The description says §CR.3.6 needs nothing outside Layer CR.3, but the change adds SchemeAndStackFoundations §5.4 as a new supplier section

The description says: "Units that cite all of Layer CR.3 of CrystallineCohomology now also wait for §CR.3.6, whose own needs lie inside that layer."

What the head shows:
- The *Needs:* line of §CR.3.6 (README lines 3606–3609) ends with SchemeAndStackFoundations §5.4 (projective bundles).
- The change also adds §5.4 to the Layer CR.3 Dependencies (line 3638) and to the supplier contracts (lines 602–605).
- At the merge base the README cites no section of Layer 5 of SchemeAndStackFoundations.

So units citing all of Layer CR.3 now also wait for §5.4, with that section's own needs (§§0.3, 5.2, 5.3, AlgebraicVectorBundles L0B–L0C and L2A, StableReduction Layer 2).

Text that would be right: "Units that cite all of Layer CR.3 of CrystallineCohomology now also wait for §CR.3.6, whose needs are Layers CR.1–CR.3, EnhancedDerivedSheaves Layer E1 and SchemeAndStackFoundations §5.4; §5.4 (projective bundles) is new among CrystallineCohomology's suppliers."

## N01 — Untouched text: in *Proper smooth crystalline Gysin maps* (Layer CR.3:duality), the *Needs:* line cites SchemeAndStackFoundations Layer 2 by italic titles that are not headings there

At lines 7621–7622, the *Needs:* line reads "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)". Neither title is a heading of that roadmap. The duality statements are its §§2.18–2.19, and citing those would let a reader find them. This was carried from the previous review and still stands; a separate pull request would fix it.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.3.6, *Crystalline projective-bundle formula* | SchemeAndStackFoundations §5.4 | yes, on main: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E = relativeProj(Sym E^∨)` for E locally free of rank e+1, `O(1)`, `pullback` (`ℙ(f^*E)=X′×_X ℙ(E)`), `projectiveBundle_dual_convention` | lines convention (Layer 5 conventions); the README's "rank-one quotients of E is ℙ(E^∨)" matches it |
| CR.3.6 | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: §E1.4 *Tensor, internal Hom, pullback, pushforward and change of coefficients* | yes: on an arbitrary small ringed site, which covers the crystalline topoi | unchanged layer citation |
| Supplier contract bullet (lines 602–605) | SchemeAndStackFoundations §5.4 | yes | yes: the four names are §5.4's API names (README names there, not `Suggested.lean` declarations) | new supplier section (C02) |
| Layer CR.3 Dependencies (line 3638) | SchemeAndStackFoundations §5.4 | yes | yes | — |
| Downstream consumers bullet (lines 11983–11986) | MotivesAndAlgebraicCycles §2.9; CrystallineCohomologyPartII §4.7; CohomologyComparisons §6.8 (all at this head) | yes: headings `### 2.9 Crystalline realization`, `### 4.7 Logarithmic Chern classes and the crystalline cycle class`, `### 6.8 Higher Chern classes and projective-bundle constructions` | each cites §CR.3.6 for what it states: (4) after ⊗K₀ for smooth projective X; pullback injectivity on flag bundles at level W_n, from (2); the decomposition on a smooth proper special fibre over a perfect field, in the quotient convention, which the convention sentence covers | the construction in §6.8 on main is replaced by this citation |

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| CR.3.6 (2), first Check | X=Spec k, E=k², any n | ⊕_{i≤1}H^{j−2i}(k/W_n): W_n at j=0, 2, else 0 / H^*_crys(ℙ¹_k/W_n)=W_n⊕W_n[−2] (CR.3.2 Check) | agree |
| CR.3.6 (1)–(2), r=0 | E=L invertible, P≅X | one summand, the map π^* / π an isomorphism, so π^* is bijective | holds |
| CR.3.6 local step of the proof | (U,T,δ)=(Spec k, Spec W_n, γ), r=1 | R^qπ_*O there: H^q_dR(ℙ¹_{W_n}/W_n)=W_n,0,W_n / ⊕O[−2i]: W_n in q=0,2 | agree |
| CR.3.6 (4), third Check | C of genus g, E of rank 2 | formula: ranks 1, 2g, 1+1, 2g, 1 / χ=4−4g=χ(ℙ¹)·χ(C) | holds; all free by CR.3.5(b) |
| CR.3.6, second Check (n=1) | X=ℙ¹_k, E=O⊕O(1), P=F₁ | de Rham ranks from formula 1,0,2,0,1 / Hodge numbers of F₁: h⁰⁰=1, h¹¹=2, h²²=1 | agree |
| CR.3.6 (4) with torsion | X=H_k of CR.3.5(d), r=1 | H²(P/W)_tors=H²(X)_tors=k⊕k; H⁴(P)_tors⊇ξ·(k⊕k) / the isomorphism of perfect complexes carries torsion | holds |
| CR.3.6 (4), Nakayama step | cone C of the W-map, C⊗^L k=0 | top H^m(C)⊗k=H^m(C⊗^L k)=0 / H^m(C) finite, so 0 by induction downwards: C=0 | holds |
| API: ξ^{r+1}=0 for E trivial | E=O^{r+1}; against E=O⊕O(1) on ℙ¹ | trivial: ξ^{r+1}=pr^*h^{r+1}, H^{2r+2}(ℙ^r)=0 / F₁: ξ²=±c₁(E)ξ of degree ±1≠0 | restriction to trivial E needed, and present |
| Signs at p=2 | x of odd degree | ξ^i∪π^*x versus π^*x∪ξ^i: (−1)^{2i·deg x}=+1 / no use of x∪x | no sign issue |
| Convention sentence | §5.4: ℙ(E)=Proj Sym E^∨ | quotients of E: Proj Sym E=ℙ(E^∨) / O(1): universal quotient of p^*E in both | correct |
| CR.3.6 hypotheses (C01) | X=Spec k[ε]/(ε²), E trivial of rank 2 | at every (U,T,δ): H^q_crys(ℙ¹_U/T)=Γ(T,O_T), q=0,2, through the lift ℙ¹_T / no use of smoothness of U | (1)–(2) hold; hypothesis unused |
| (1): classes as morphisms | i≥0 | Hom_{D(O_X)}(O_X[−2i],Rπ_*O_P)=H^{2i}(X,Rπ_*O_P) / =H^{2i}_crys(P/W_n) | holds |

- Change: README only, 86 insertions and 6 deletions: the new §CR.3.6 (statement, hypotheses, API, proof sketch, three Checks), the overview table row, the scope paragraph, the Layer CR.3 opening paragraph and Dependencies, one supplier-contract bullet and one downstream-consumer bullet. No heading, layer id or item removed or retitled; no Lean declaration changed; `main` has not touched the folder since the merge base.
- Sources, 2 locators checked:
  - Gros, Chapitre I, (5.1.3)–(5.1.4), printed pp. 23–24 (Gros lines 687–702: (5.1.3) quotes Berthelot–Illusie [4] Thm 2.5; (5.1.4) applies `Ru_*`).
  - Chapitre III, (2.1.2), printed p. 65, with the dual-bundle clause and the sign remark on p. 66 (Gros lines 1950–1983; chapter confirmed from the table of contents, lines 94–99). Gros's setting is X smooth over k with E of rank r+1 (Chapitre I, §2.1, line 344).
  - Both correct. No seeded sample target lies in the changed or affected text. The README flags no locator as unverified.
- Internal citations resolved: CR.3.3 c₁ (4)–(6) and cup products; CR.3.2 derived base change and perfectness (3); CR.3.5 (a) (over any ring, Stacks 0FMJ) and (b); CR.2 smooth-lift comparison (1) (any PD ring with p nilpotent); CR.1 *Morphisms and comparisons of crystalline sites*, which indeed states localisation only for opens, as the sketch says.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology (and PrismaticCohomology); nothing shared.
  - None states a crystalline projective-bundle formula, and DerivedDeRhamCohomology's scope excludes the de Rham one.
  - The only other construction was CohomologyComparisons §6.8 on main, which this pull request replaces by a citation of §CR.3.6. CrystallineCohomology (position 26) precedes CohomologyComparisons (192), so it is the owner.
  - Three other open pull requests change this roadmap. Two merge cleanly with this one; the third conflicts with it only in PeriodsAndSpecialValues, outside this folder. No id cited here is dropped.
- Supplier order: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`. SchemeAndStackFoundations is on main and cites no part of CrystallineCohomology.
- Automatic checks: all passed (the bare `import Mathlib` is a note only). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings at lines 49 and 82 only. The file is unchanged, and the projective-bundle formula is not statable at the pins (no crystalline cohomology).
- Previous review (of the head of another pull request that also changes this roadmap): no finding. Its C01 concerned that pull request's description; its N01 is unrepaired untouched text, carried as N01.
- Pull request text read in full: the table entry, the §CR.3.6 bullet, the order of supply and the sources sentence agree with the head; one sentence does not (C02).

Source independence: 5 passages compared with 1 source (changed passages only: statement (1)–(2), statement (4), the proof sketch, the convention sentence and the Checks, against Gros I §5.1 and III §2.1, in French), none shared. Largest share: the Stacks Project, about 255 of the README's source mentions (rough count; Bhatt–Lurie–Mathew about 207). No layer is added, removed or reordered, so the contents were not compared.

Research link: §CR.3.6 is the Berthelot–Illusie projective-bundle theorem (1970, Gros's [4]), through which Gros (1985) builds crystalline Chern and cycle classes, the input of a crystalline Weil realization. The roadmap's comparison theorems follow Hyodo–Kato (1994) and Bhatt–Lurie–Mathew (arXiv 2018). This rests on the README's references and on Gros I §5.1 and III §2.1.

## Not verifiable

- Berthelot–Illusie, *Classes de Chern en cohomologie cristalline*, C. R. Acad. Sci. Paris 270 (1970), Thm 2.5, the original of (1): not opened. The README cites Gros's statement of it, which was read.

## Source issues

- none

## For the human reviewers

- none
