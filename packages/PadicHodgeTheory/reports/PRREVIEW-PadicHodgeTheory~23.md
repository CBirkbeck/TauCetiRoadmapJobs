# Review of PadicHodgeTheory (pull request #4811 at 858b07d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `5255483`. I checked the two new sections (§4.6, §8.4), the eight added list lines and the sampled locators in the sections they rely on (§§4.4, 7.3, 8.1). I also checked them against their suppliers, against CohomologyComparisons and against the consumer MordellLawrenceVenkateshPartII. §4.6, the Hodge–Tate cocharacter, is correct and correctly supplied. Two findings block, both on §8.4. First, it states again the relative crystalline comparison: this roadmap's own Scope section assigns that comparison to CohomologyComparisons, and CohomologyComparisons §§2.24 and 6.3 already state it for every p-adic base and every crystalline coefficient. Second, §8.4 takes from CrystallineCohomology §CR.7.3 a Frobenius, convergence and filtration that section does not state. There are also three small corrections and one format note. Nothing is left for a human to decide beyond the final approval.

## R01 (P2) — §8.4 states again the relative crystalline comparison, which this roadmap's Scope assigns to CohomologyComparisons and which CohomologyComparisons §§2.24 and 6.3 already state more generally

With §8.4, two roadmaps own one theorem. §8.4 also contradicts the Scope paragraph beside it, so an implementer cannot tell which roadmap the comparison is formalised in.

The Scope and ownership list (line 1524, untouched) says "Full coefficient/family crystalline comparison, log period sheaves on semistable models and general analytic Hyodo–Kato comparison are downstream **CohomologyComparisons** work."

CohomologyComparisons is on main. Its §2.24 (line 519 of its README) asks for the relative étale–crystalline comparison: for a proper smooth `f:X→Y` between smooth formal `O_K`-schemes, over every perfectoid prism over `Y`, with Frobenius (Guo–Reinecke, Thm. 9.15). Its §6.3 (`relativeFilteredComparison_canonical`, line 1163) gives the filtered `𝒪𝔹_dR` form, with the Gauss–Manin connection, in each degree where `Rⁱf_η,*T` is lisse.

Guo–Reinecke, Theorem B, p. 3 (GR line 104), states what §8.4 asserts in Faltings' sense: `Rⁱf_η,*T` is crystalline and associated with `Rⁱf_s,crys,*E_s`. It does so for any p-adic `K`, any crystalline `T` and every `i`, with no lisseness hypothesis. §8.4 is the case `K=W(κ)[1/p]`, `T=ℤ_p`.

The consumer, MordellLawrenceVenkateshPartII, comes after CohomologyComparisons in the merge order, so it can cite CohomologyComparisons directly.

Following the rule for supplier additions (cite the existing statement, add nothing), the smallest repair:

- MordellLawrenceVenkateshPartII §§0.1, 0.5 and 0.7 cite CohomologyComparisons §§2.24 and 6.3 with `T=ℤ_p`, and derive the residue-disk consequence there.
- Drop §8.4 together with its sentence in the Layer 8 Dependencies, its clause in Downstream consumers, the contract "From CrystallineCohomology", and "Example 5.10, p.43" in the Lawrence–Sawin reference.

Alternatively, if this roadmap is to own the absolutely unramified constant-coefficient case, rewrite the sentence at line 1524 to say so, and say in §8.4 that CohomologyComparisons §2.24 generalises it.

## R02 (P2) — CrystallineCohomology §CR.7.3 does not supply the Frobenius, convergence or Hodge filtration that §8.4 takes from it

§8.4 (line 1382) asks for an association with "the filtered convergent F-isocrystal `Rⁱf_crys,*` of CrystallineCohomology §CR.7.3". An implementer who opens §CR.7.3 finds no such object, so the target rests on an input nobody provides.

§CR.7.3 (CrystallineCohomology README, lines 11347–11470) has three items:

- proper smooth crystalline base change;
- relative crystalline direct images, as a derived crystal over a p-nilpotent PD base;
- Gauss–Manin connections on `Hⁱ`, under finite-local-freeness and base-change hypotheses.

None of them gives the direct images a Frobenius structure, convergence or a filtration. Tan–Tong prove exactly this structure as a separate step, Prop. 5.4(1), pp. 48–49 (TT line 2285), from Berthelot–Ogus, Berthelot's convergence theorem and Scholze's Thm. 8.8.

Main already states it in PadicDifferentialEquationsAndRigidCohomology, which already supplies this roadmap and comes earlier in the merge order:

- §RD.5.110: higher direct images of a convergent F-isocrystal under a smooth proper morphism are convergent F-isocrystals, with the induced Frobenius.
- §RD.5.109: relative convergent cohomology is rational relative crystalline cohomology.

The repair applies as long as §8.4 stays:

- Cite PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 for the convergent F-isocrystal and its Frobenius, in §8.4's *Needs:* line, the Layer 8 Dependencies sentence and the contract with that roadmap.
- Name the input that identifies its realization on `X` with `Rⁱf_dR,*` and its Gauss–Manin connection; that identification carries §7.3's Hodge filtration.
- Keep §CR.7.3 for base change and the connection, as the new contract line already says.

## C01 — The route of §8.4 needs lisseness in every degree, but the statement assumes it in one

§8.4 fixes "a degree `i` in which `Rⁱf_η,*ℤ_p` is lisse" and follows Tan–Tong. Tan–Tong's relative primitive comparison (Prop. 5.2, p. 43, TT line 2027) and relative crystalline theorem (Thm. 5.5, p. 51, TT line 2365) both assume `Rʲf_*L` lisse in every degree. Their introduction's Theorem 1.3 (p. 4) drops that quantifier (see Source issues).

The statement is not false: Guo–Reinecke, Theorem B, p. 3, makes every `Rⁱf_η,*ℤ_p` crystalline, hence lisse. But an implementer who follows the cited route needs the hypothesis in every degree. If §8.4 stays, assume lisseness in every degree, as the applications in MordellLawrenceVenkateshPartII have it, or cite where it holds automatically.

## C02 — The description's table of new sections omits PadicHodgeTheory

The description says "New sections in 23 supplier roadmaps", and its table "New sections" has no row for this roadmap. A reader of the description does not learn that this pull request adds §§4.6 and 8.4 to PadicHodgeTheory, which is on main, together with lines in its Dependencies, Downstream consumers, supplier contracts and References.

Add the row `| PadicHodgeTheory | §4.6, §8.4 |` and one sentence: "MordellLawrenceVenkateshPartII cites them in place of `gap:hodge-tate-image-cocharacter` and `gap:relative-crystalline-comparison`."

## C03 — Two other open pull requests rewrite lines of this README that this one extends, and the description states no order

At their heads, #4628 and #4629 rewrite the Layer 4 Dependencies paragraph whose end this pull request extends (line 913). They also rewrite lines of the Layer 8 Dependencies and of the supplier contracts.

Say in the description which is rebased on which. A rebase of either must keep the added sentence "Section 4.6 uses §4.4's Sen operator and ReductiveGroups Layer 1's identification …".

## N01 — In the second Check of §8.4 (line 1387), "`Hⁱ_cris(Y₀,κ)⊗O`" reads as cohomology with coefficients κ; `Hⁱ_cris(Y_(0,κ)/W(κ))[1/p]⊗𝒪_X` says what is meant.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.6 weights and sign | `V=ℚ_p(1)`; inverse convention | `Θ=1`, `μ(t)=t`, `G=𝔾_m` (cyclotomic image infinite); `t^(−Θ)` gives weight −1, not HT weight 1 | holds | none |
| §4.6 μ lies in `G_C` | `V=ℚ_p⊕ℚ_p(1)` | `ρ(g)=diag(1,χ(g))`, `G={diag(1,s)}`; `μ=diag(1,t)∈G`; `diag(t,1)∉G` | holds | none |
| §4.6 μ need not generate G | unramified character, Frobenius ↦ `1+p` | `Θ=0`, `μ=1`; image infinite so `G=𝔾_m` | holds | none |
| §4.6 degenerate cases | `V=0`; finite-image (Artin) `V` | `GL₀`, μ trivial; `G` finite, `Θ=0`, μ trivial, inside `G°={1}` | holds | none |
| §4.6 HT hypothesis needed | `logχ` self-extension of `ℚ_p` | `Θ=[[0,1],[0,0]]` nilpotent, no eigen-decomposition, `t^Θ` not algebraic | holds | none |
| §4.6 weight-`i` space | `x=e_i⊗d`, `d∈(C(−i)⊗V)^(G_K)` | `g·x=χ(g)^i x`, so `Θx=ix`; isotypic parts span `C⊗V` for HT `V` | holds | none |
| §4.6 Tannakian step | `G` = Zariski closure, `V` faithful | `G_K`-stable ⇔ `G`-stable in tensor constructions; `pointsFunctorIsoTensorAutFunctor` needs only `[Field k] [HopfAlgebra k H]` | holds | none |
| §4.6 generality | head Conventions (finite `K`) vs main | head §4.4 finite; clean three-way merge gives main's general base; PLLGL2 §0.2 on main: Sen operator over general p-adic field | consistent after merge | none |
| §8.4 unit Check | `f=id`, `i=0` | `R⁰=ℚ_p`, unit isocrystal, `φ=σ`, trivial filtration | holds | none |
| §8.4 elliptic Check | elliptic scheme, `i=1` | §8.1: weight `−a` has multiplicity `dim H^(1−a)Ω^a`: weights 0, −1; Hodge jumps 0, 1; jump = −weight | holds | none |
| §8.4 residue disk | `x,x'` with same reduction `x̄₀` | both `D_cris ≅ H¹_cris(𝔜_(x̄₀)/W(κ′))[1/p]`; Berthelot–Ogus filtrations differ by Gauss–Manin transport | holds | none |
| §8.4 lisseness | TT Prop. 5.2, Thm. 5.5, Thm. 1.3; GR Thm. B | TT body: every degree; TT intro and §8.4: one degree; GR: no hypothesis, all `Rⁱ` crystalline | true; TT route needs every degree | C01 |
| §8.4 ownership | Scope line 1524; CohomologyComparisons §§2.24, 6.3 | Scope hands family comparison to CohomologyComparisons; it states GR's relative comparison for all `O_K`, all crystalline `T` | two owners | R01 |
| §8.4 supplier | CrystallineCohomology §CR.7.3 | base change, derived direct images, Gauss–Manin only; Frobenius, convergence in PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 | written as if supplied | R02 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration; diff | Suggested.lean unchanged; elaborates with one `sorry` warning; binders `IsNonarchimedeanLocalField`, `CharZero` as README | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.6 | ReductiveGroups Layer 1 (*Tannakian reconstruction dictionaries*) | yes, on main | yes: points ≅ tensor automorphisms via the pinned Tau Ceti declaration; generation from a faithful representation (Milne Thm. 4.14 cited there) | — |
| §4.6 (through §4.4) | PadicLocalLanglandsForGL2Qp §0.2 | yes, on main | yes: Sen operator over a general p-adic field | head of this branch predates that generality; merge is clean |
| §8.4 | CrystallineCohomology §CR.7.3 | yes | partly: base change, direct images, Gauss–Manin; no Frobenius, convergence or filtration | R02 |
| Layer 4 Dependencies (added sentence) | ReductiveGroups Layer 1 | yes | yes | — |
| Layer 8 Dependencies (added sentence) | CrystallineCohomology §CR.7.3 | yes | partly | R02 |
| From ReductiveGroups (grown line) | `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor` | yes, at the pin | yes | — |
| From CrystallineCohomology (new subsection) | §CR.7.3 | yes | first clause true; "filtered convergent F-isocrystal" not stated there | R02 |
| Downstream consumers (new line) | MordellLawrenceVenkateshPartII §§0.1, 0.5, 0.7, 7.2 | yes | yes: their *Needs:* lines cite §8.4 (§§0.1, 0.5, 0.7) and §4.6 (§7.2) | — |

- Source locators checked against the text, 14 in all:
  - Lawrence–Sawin: proof of Lemma 3.14, p. 26; Example 5.10, p. 43.
  - Tan–Tong: Thm. 1.3, p. 4; Prop. 5.1(1), Prop. 5.2, p. 43; Prop. 5.4, pp. 48–49; Thm. 5.5, p. 51.
  - Scholze 2013: Thm. 8.8 and Remark 8.9, pp. 51–52.
  - Brinon–Conrad: Thms. 15.1.2, 15.1.7, pp. 257, 261; (7.3.1), p. 97.
  - Guo–Reinecke: Thm. B, p. 3; Def. 2.31.
- Library declarations opened: `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`, file `TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/GroupFunctor.lean`, with binders `[Field k] [CommRing H] [HopfAlgebra k H]`.
- Cross-roadmap citations resolved:
  - ReductiveGroups Layer 1;
  - CrystallineCohomology §§CR.3.4, CR.7.3;
  - PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.111;
  - CohomologyComparisons §§2.24, 6.3;
  - PadicLocalLanglandsForGL2Qp §0.2 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2, at this head and on main;
  - MordellLawrenceVenkateshPartII §§0.1, 0.5, 0.7, 7.2 and its contract with this roadmap;
  - PotentialModularityAndCompatibleSystems, its Sen Lie-algebra paragraph.
- Record: 10 layers at the merge base and at the head, none removed or retitled. Three headings are added. Ids 4.6 and 8.4 are the next free ones, and no earlier text here or in roadmaps on main cites either.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not a remark. Dependency check: `depcheck: 31 roadmaps, 163 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`. The diff changes no Lean file, and no new section carries a signature. The three-way merge of the README with main is clean.
- Downstream use:
  - MordellLawrenceVenkateshPartII §7.2's cocharacter, 4 clauses: Hodge–Tate `V` over finite unramified `K` → §§3.3, 4.4; Zariski closure → ReductiveGroups Layer 1; cocharacter `t^Θ` in `G_C` → §4.6; weights equal HT weights → §4.6.
  - Its §0.7's Frobenius data on a residue disk, 3 clauses: association with `Rⁱf_crys,*` → §8.4, or CohomologyComparisons §§2.24/6.3 (R01); Frobenius and convergence → PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 (R02); fibrewise `D_cris` → §8.1.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology and CohomologyComparisons, and for the new objects PotentialModularityAndCompatibleSystems and PadicDifferentialEquationsAndRigidCohomology.
  - The relative crystalline comparison is owned by CohomologyComparisons §§2.24, 6.3 (R01).
  - Convergent F-isocrystal direct images are owned by PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 (R02).
  - The Hodge–Tate cocharacter has no earlier owner. PotentialModularityAndCompatibleSystems, later in the merge order, derives its Lie-algebra form inside its own section and can cite §4.6.
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory and PhiGammaModulesAndIwasawaCohomology share nothing with the new sections.

Source independence: changed passages only; 6 passages compared with 3 sources (LS, TT, GR), none shared beyond forced terminology (longest run 5 words, "filtered convergent F-isocrystal `Rⁱf_crys,*`", TT line 2367); largest share of the README's abbreviated locators BC, about 48; arrangement not compared (no layer added, removed or reordered).

Research link: §4.6 is the Hodge–Tate cocharacter step of Lawrence–Sawin's proof of Lemma 3.14 (2020). §8.4 is the relative crystalline comparison of Tan–Tong and Guo–Reinecke that Lawrence–Sawin's Example 5.10 uses for the period-map method. Layers 7–8 are Scholze 2013 and Bhatt–Morrow–Scholze 2018. This rests on the README's sources and on the texts read here.

## Not verifiable

- Berthelot–Ogus Thm. 7.23 and Berthelot 1986 Thm. 5, Tan–Tong's inputs to Prop. 5.4: not opened. R02 rests on what §CR.7.3 states, not on them.
- Milne, *Algebraic Groups*, Thm. 4.14, p. 88, cited through ReductiveGroups Layer 1: not opened.
- The copy of the description I could read ends mid-paragraph. C02 rests on its table of new sections, which appears in full.

## Source issues

- **Gap** in TT at Theorem 1.3, p. 4: the source says the relative crystalline comparison holds when `Rⁱf_k,*L` is lisse in the one degree `i`; it should assume lisseness in every degree, as Theorem 5.5, p. 51, which it restates, and Proposition 5.2, p. 43, used for it, do; affects the proof.

## For the human reviewers

- none
