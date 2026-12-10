# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** Accepted: no finding. All fifteen sampled statements match Česnavičius–Scholze §§5.6–5.7, Bouthier–Česnavičius §2.1 and Stacks Tag 09XI at their locators, with the same hypotheses, and every Check recomputed holds. The two Lean headlines elaborate with all their binders, and the `HasExt` instance they quantify over exists. There are five small corrections, none blocking: two about the pull request's description, one about the sibling READMEs' description of this roadmap, and two proof-route slips in 1.4 and 1.6. There are also two format notes. Nothing is left for a human to decide.

## C01 — The description calls the roadmap a Part II of SchemeAndStackFoundations, which the head no longer is

The description's prose opens "This roadmap builds the complete and henselian theory of fppf cohomology … as a Part II of SchemeAndStackFoundations". The head renames the roadmap from SchemeAndStackFoundationsPartII to FlatCohomologyOfHenselianAndCompleteRings, and its README nowhere calls itself a Part II. A reader would look for a base roadmap that this one extends. Something like this would be right: "This new roadmap builds …, on top of SchemeAndStackFoundations, PrismaticCohomologyPartIII §6.0 and PurityForFlatCohomology Layer 3".

## C02 — The description says nothing outside the folder changes, but two other READMEs change

A pull request is expected to leave every file outside its roadmap folder alone, unless the other folders are its own, and a reader who merges it relies on the description to say which files beyond this folder it touches. The validation paragraph closes by saying that no path outside this folder changes, and the folder list names only this folder's three files. The head also edits `TauCetiRoadmap/PurityForFlatCohomology/README.md` (lines 234, 241, 244 and 3312) and `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md` (line 1652), renaming their references from SchemeAndStackFoundationsPartII to this roadmap. Replace the sentence with: "Outside the folder, the consumer references in PurityForFlatCohomology and PerfectoidQuotientsPartII are renamed to this roadmap; nothing else changes."

## C03 — The renamed consumer lines in the two sibling READMEs misdescribe what this roadmap takes

The pull request edits these lines to name this roadmap, but two of them disagree with this README:

- PerfectoidQuotientsPartII, line 1652, credits this roadmap with "the pro-fppf site of Česnavičius–Scholze §4.1.1" and with using ind-syntomic maps. This README instead places the pro-fppf topology with PrismaticCohomologyPartIII (Scope and ownership, line 361), and uses Q7.1–Q7.3 only for ind-fppf maps (§3.2).
- PurityForFlatCohomology, line 244, says this roadmap imports §7.10 for "its Layer 1 Brauer comparison". But Layer 1 (§1.2) uses HeightsRationalPointsAndObstructions §2.6c `Brauer.affine_comparison`, and no *Needs:* line here cites PurityForFlatCohomology §7.10.

Change the parentheticals to "(uses the ind-fppf maps of Q7.1–Q7.3 in §3.2)" and "(its Conventions, for non-affine schemes)", or drop the §7.10 clause.

## C04 — The 1.4 proof route asks for the dimension bound in characteristic p, but it is applied to rings killed by pⁿ

The 1.4 proof route (line 97) applies the restricted continuity lemma of 1.3 "whose required dimension bound holds in characteristic p". In that route, the lemma is applied to the functors RΓ(−/ᴸpⁿ, G). Their π₀ is killed by pⁿ, so it is not of characteristic p once n ≥ 2. CS24 (proof of Lemma 5.6.5, p.74) uses the bound for p-henselian π₀ (Corollary 5.3.7). That is PurityForFlatCohomology §3.4, which the *Needs:* line already lists. An implementer reading "characteristic p" would prove the wrong case. Write "whose dimension bound holds when π₀ is p-henselian, for instance killed by a power of p (PurityForFlatCohomology §3.4)".

## C05 — The last clause of 1.6 has no route, and its *Needs:* line misses the inputs that clause uses

1.6 ends: if R is classically I-complete, the lim¹ term is lim¹ₙ G(R/Iⁿ) (line 117). The proof route (line 125) stops at "keeping the derived point group in the degree-one kernel", and the *Needs:* line (line 127) lists only §1.5, PurityForFlatCohomology §3.3 and EnhancedDerivedSheaves E2:towers.1. CS24 (Example 5.6.7, p.76) proves the clause by rerunning the argument of Lemma 5.6.4 on the r-truncated quotients R/ᴸ(a₁ⁿ,…,a_rⁿ). That argument needs the deformation triangle and the perfect amplitude [−1,0] of e*L_(G/R). Add one sentence to the route, and add gap:cohomology-deformation and gap:flat-group-cotangent-amplitude to the *Needs:* line.

## N01 — The supplier tables cite library declarations by file and line number

The tables under From Mathlib and From Tau Ceti cite declarations by file and line number, for example `Mathlib/RingTheory/Henselian.lean:80`; there are 33 such references, plus "line 551", "line 322" and "line 111" in the prose. The line numbers drift with the next bump. The declaration name and its file are enough.

## N02 — Two Tau Ceti supplier rows name declarations nothing in the roadmap uses

The rows `TauCeti.AffineGroupScheme.algebraPointsFunctorIsoCoordinatePointsFunctor` and `TauCeti.smoothAffineGroupSchemeProperty_inverseImage` (lines 403–404) appear in no layer, *Needs:* line or gap. Drop them, or say which target consumes them.

## Questions for the author

- The supplier contracts state twenty gaps:
  - nine on SchemeAndStackFoundations;
  - eight on PrismaticCohomologyPartIII §6.0;
  - three on DerivedModuleAlgebra.

  No design plan carries these slugs, so nothing announces them to those roadmaps. How will their owners learn of them? I could not find a plan or announcement for this roadmap.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 (CS24 L5.6.2, p.71; CS24 line 2974) | ℤ_p,(p); ℤ,(p); 𝔽_p⊕𝔽_p[1], I=0 | ℤ_p henselian; Jac(ℤ)=0∌p and ℤ_p≠ℤ, so hypothesis fails; I=0 trivially henselian | holds; locator, hypotheses match |
| 1.2 (L5.6.3, p.71; line 2982) | ℤ_p, μ_p; ℂ⟦t⟧, μ_n | H²=Br(ℤ_p)[p]=0=Br(𝔽_p)[p]; Pic=Br=0 both sides; H¹(ℤ_p,μ_p)=ℤ/p≠0=H¹(𝔽_p,μ_p) | holds; route matches proof (Bégueri, Gabber) |
| 1.3 (L5.6.4, pp.72–73; line 3000) | a=1; ℤ_p, μ_p | A≃Rlim 0=0; Hⁱ(ℤ_p,𝔾_m)=Hⁱ(𝔽_p,𝔾_m)=0, i≥1, so Hⁱ(μ_p)=0 for i≥2 | holds |
| 1.4 (L5.6.5, pp.74–75; line 3081) | a=1; quotients A′/ᴸpⁿ | all rings 0; π₀(A′/ᴸpⁿ) killed by pⁿ, not char p for n≥2 | statement holds; route wording C04 |
| 1.5 headline (Thm 5.6.6, p.75; line 3138) | r=0; A=ℤ/p², a=p | constant system; ker/coker of p on ℤ/p² are 𝔽_p, so π₁(A/ᴸp)=𝔽_p vs 0 ordinary | holds; not statable at pins (no animated rings) |
| 1.6 (Ex 5.6.7, pp.75–76; line 3162) | ℤ_p, μ_p, p odd; I=0 | μ_p(ℤ/pⁿ)=1+pⁿ⁻¹ℤ/pⁿ≅ℤ/p (n≥2), transitions trivial ⇒ lim=lim¹=0; lim H¹(ℤ/pⁿ,μ_p)=ℤ/p | holds; Needs gap C05 |
| 1.7 (Rem 5.6.8, p.76; line 3181) | u_h=1+t·h(tᵖ) over 𝔽_p⟦t⟧ | u_h=c·u_k, c∈𝔽_p⟦tᵖ⟧: degree-0 part c=1, degree-1 part h=k; 𝔽_p{t} countable; Br[p]=0 both | holds |
| 2.0 defs (CS24 §5.2.5 p.55; BC22 §2.1.1 p.5; SP 09XI = L15.11.6) | ⊥⊂B; ⊤⊂ℤ; 3ℤ_(3); ℤ/2; α_p over 𝔽_p[t]/tᵖ | Lean: ⊥ henselian, ⊤⊂ℤ not (both proved); T²−T−3 disc 13 non-square; XOR e+f−2ef, (ℤ/2)² over ℚ×ℚ; α_p sections (t), dim p−1 | definitions determine object |
| 2.0 μ_{p²}→μ_p | A=𝔽_p[t]/tᵖ | v↦uᵖ free rank p; (1+m)ᵖ=1+mᵖ=1 on 1+(t)=μ_p(A)≠1 | sheaf-exact, section-inexact: Check true |
| 2.1 (BC22 L2.1.3, pp.6–7; BC22 line 253) | A=ℤ_(p)^h, F=Hom_A(ℤ_p,−) | endomorphism of ℤ_p fixes ℤ, preserves pᵏℤ_p ⇒ id; F(A)=∅, id∈F(Â) | holds; negative control valid |
| 2.2 headline (Cor 5.6.9, p.76; line 3190) | (ℤ_(p)^h,(p)), μ_p; (𝔽_p⟦t⟧,(t)), α_p | H¹=ℤ/p→0; H¹=𝔽_p⟦t⟧/𝔽_p⟦tᵖ⟧≠0→0; Lean `simp` probe fails; binders intact | holds; Lean = README generality |
| 2.3 headline (Cor 5.6.10, p.76; line 3209) | (A,I) coarse; (ℤ_(3),3ℤ_(3)); indiscrete ℚ | Â=A/I; H²(ℤ_(3),μ₃)=Br(ℤ_(3))[3]∋(⅓ at 2, −⅓ at 5)≠0=H²(𝔽₃,μ₃); Br(ℚ)[2]≠0, Â=0 | hypothesis needed; Lean matches |
| 2.4 (Ex 5.6.11, p.77; line 3217) | R=𝔽_p, μ_p | Br(𝔽_p((t)))[p]=ℤ/p, Pic=0 ⇒ H²=ℤ/p; H¹ countable vs uncountable | holds |
| 2.5 (Cor 5.6.12, p.77; line 3223) | I=0; ℤ_(p)^h→ℤ_p, I=(p) | cofibre C with π₀A⊗C=0 ⇒ πₖC=0 inductively ⇒ A≃A′, U=∅; 𝔽_p⊗ᴸℤ_p=𝔽_p, Br[p]=ℤ/p both | holds |
| 2.6 (Cor 5.6.13, p.77; line 3239) | I=0; ℤ_(p)^h→ℤ_p, U=D(p) | R≃R′; ℤ/p→ℤ/p; no flatness assumed, as in source | holds |
| 3.1 (L5.7.1, p.78; line 3261) | A=𝔽_p, I=0, M=A[1]; M=0 | π₁A⊗π₀M=0≠𝔽_p=π₁M ⇒ not flat, excluded; 0 discrete | holds |
| 3.2 headline (Thm 5.7.2, pp.78–81; line 3288; SP 0954=L47.8.2, 0A6R=L47.9.1) | I=(1); I=0; A=𝔽_p[t^{1/p^∞}], A′=A×𝔽_p | I=(1): fib(id)=0 both sides; I=0: U=∅ so RΓ_I=RΓ; A′/ᴸt=A/ᴸt×0 faithfully flat, A→A′ not flat ((t−1)-torsion) | holds; not statable at pins |
| Conventions F, V (CS24 Ex 4.1.2, p.36) | 𝔽_p: ℤ/p, μ_p | V=σ⁻¹=id ⇒ V−1=0, H⁰=H¹=𝔽_p; V=pσ⁻¹=0 ⇒ V−1=−1, groups 0; matches H¹(𝔽_p,μ_p)=𝔽_p^×/p=0 | convention pinned |
| Summary α_p example | 𝔽_p[t] | H¹=coker F=𝔽_p[t]/𝔽_p[tᵖ]; t∉𝔽_p[tᵖ]; reduced étale algebras give α_p=0 | holds |
| `flatCohomology` universes | `HasExt`, `HasSheafify` probes | `HasExt.{u+2}` via `HasDerivedCategory.standard` elaborates; `HasSheafify` at u+1 found, at u fails | headlines not vacuous; README claim true |

- Source locators checked against the text: 22, comprising 16 in CS24 (Lemma 5.6.2 to Theorem 5.7.2, §5.2.5, Example 4.1.2, Lemma 5.3.1 with Remark 5.3.2), 6 in BC22 (§2.1.1, Lemma 2.1.3, Proposition 2.1.4, Theorem 2.1.6, Theorem 2.1.15, Corollary 2.3.5(c)) and Stacks 09XI, 0954, 0A6R, §47.10, 0DYD.
- Library declarations opened at the pins: 23. From Mathlib: `HenselianRing`, `hasExt_of_hasDerivedCategory`. From Tau Ceti: `CommAlgCat.fppfTopology` (induced from Mathlib's scheme fppf topology), `pointsPresheaf_isSheaf`, `pointsFppfSheaf`, `AlgHom.mapValue`, `convCommGroupOfSemiring`, `coordinateHopfAlgebra`, `cartierDual`, `cartierDualBaseChangeNatIso`, the three henselization declarations, the Weil-restriction and Laurent smoothness instances, `multiplicativeGroupPoints`, `cohomologyZeroSectionsEquiv`, `cohomologyPresheafObjIsoOverH`, and the two unused rows of N02. All exist.
- Cross-roadmap citations resolved on main: about 45, all present, in SchemeAndStackFoundations, PurityForFlatCohomology, PrismaticCohomologyPartIII §6.0 (`perfectDieudonneComparison`, `pContinuity`, `excision`), HeightsRationalPointsAndObstructions §2.6c, DerivedDeRhamCohomology §1.22, EnhancedDerivedSheaves, DerivedModuleAlgebra, ArcTopologyAndDescent, PerfectoidQuotients and PerfectoidQuotientsPartII. The SchemeAndStackFoundations citations are §§0.12, 0.14 (three names), 0.15, 0.21, 1.13–1.15, 1.18–1.22, 2.1–2.6, 2.9a with `fppfCohomology_algSpec`, 2.10, 2.11, 2.15, 2.22 and Layer 4.
- Twenty declared gaps checked against the cited supplier sections. Each section exists. None asks for a stated target of the supplier: PrismaticCohomologyPartIII §6.0 has animated cohomology, Bégueri and the deformation triangle only in its proof route.
- Automatic checks: all passed. Dependency check output: `depcheck: 32 roadmaps, 149 edges, 0 problem(s)`. All suppliers are on main and earlier in the merge order (this roadmap is at position 280, PurityForFlatCohomology at 237).
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only. `#check @` of all six declarations matches the README, with no lost binder. One-tactic probe: `simp` does not close §2.2. No padding, no sorry'd data, no `set_option`.

Downstream use: henselian invariance (README summary, first theorem; §2.2), 5 clauses: henselian pair → Mathlib `HenselianRing`; G → Tau Ceti `FiniteLocallyFreeCommAffineGroupSchemeCat`; Hⁿ_fppf → §2.0 `flatCohomology` on `CommAlgCat.fppfTopology` via `Abelian.extFunctor`; reduction map → functoriality on `Ideal.Quotient.mkₐ`; Ext universe → `HasExt` (exists by `hasExt_of_hasDerivedCategory`).

Downstream use: algebraization (second theorem; §2.3), 6 clauses: topological ring with additive uniformity → Mathlib `IsTopologicalRing`, `IsUniformAddGroup`; open nonunital subring → `NonUnitalSubring`, `IsOpen`; henselian → §2.0 `IsHenselianNonunitalSubring`; ideal neighbourhood basis → explicit hypothesis `hB'_basis`; completion → `UniformSpace.Completion` with its algebra instance; Hⁿ_fppf of G → §2.0.

Downstream use: complete continuity (third theorem; §1.5), 6 clauses: animated R-algebra → EnhancedDerivedSheaves E5:animation.1 `animatedAlgebras`; finite ideal of π₀A → `animatedPiZero` with Mathlib `Ideal.FG`; derived I-completeness → DerivedModuleAlgebra §§1.2, 1.6 through the ℤ[X]-structure of the Conventions; derived Koszul quotient → `animatedPushout` (E5:animation.1); RΓ(A,G) → gap:animated-flat-cohomology (PrismaticCohomologyPartIII §6.0); Rlim → EnhancedDerivedSheaves E2:towers.1.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent (on main and in the open bulk pull requests), PrismaticCohomologyPartIII and SchemeAndStackFoundations §2.9a. The shared objects are all owned elsewhere and imported here:

- animated flat cohomology, Bégueri and the deformation triangle: PrismaticCohomologyPartIII §6.0;
- supports, nil-invariance, excision and fpqc hyperdescent: PurityForFlatCohomology Layer 3;
- arc hyperdescent: ArcTopologyAndDescent §§11.2, 11.5, 12.7;
- fppf cohomology on the big site: SchemeAndStackFoundations §2.9a, of which §2.0 is the affine model it compares against.

CS24 §§5.6–5.7 and henselian nonunital subrings are planned nowhere else (main and open heads searched).

Source independence: 18 passages compared with 3 sources (CS24, BC22, SP); nothing is shared beyond formulas and statements forced by the mathematics (longest run: the 14-word lifting clause of BC22 Lemma 2.1.3 in §2.1). Largest share: CS24, 47 of about 78 locator mentions. Contents compared with CS24 §§5.6–5.7: items 1.1–1.7, 2.2–2.6 and 3.1–3.2 are Lemma 5.6.2 to Theorem 5.7.2 in source order. The *Needs:* lines force that order (1.1, 1.2 → 1.3 → 1.4 → 1.5 → 1.6 → 2.2 → 2.3 → 2.4; 2.2 → 2.5 → 2.6; 1.5, 3.1 → 3.2), except the placement of 1.7 and 3.1. The layer split is the roadmap's own: §5.6 is divided at Corollary 5.6.9, with 2.0 and 2.1 inserted. Result: independent.

Research link: the headline targets are Česnavičius–Scholze's continuity formula, henselian invariance and adic descent with supports (CS24 §§5.6–5.7). The μ_n case of henselian invariance is unpublished work of Gabber (CS24 p.76). The algebraization step uses Bouthier–Česnavičius's Cauchy-net criterion (BC22 Theorem 2.1.15), built there for torsors on loop groups. This line rests on the README summary and CS24 p.76.

## Not verifiable

- None among the sample: every sampled locator was read. Locators outside the sample (BG80, DJ, C19, R70, Y18) were not opened, and none is flagged unverified in the README.

## Source issues

- **Misprint** in CS24 at Example 5.6.7, p.75: the source says that "for i ≥ 2" the map Hⁱ(R,G)→Hⁱ(R/I,G) is surjective for i ≥ 1 and bijective for i ≥ 2; it should drop the leading "for i ≥ 2", which contradicts the case split; affects nothing.
- **Misprint** in CS24 at proof of Lemma 5.6.2, p.71: the source says the ring A "an extension" of its a-adic completion, with the verb missing; it should read "is an extension"; affects nothing.

## For the human reviewers

- none
