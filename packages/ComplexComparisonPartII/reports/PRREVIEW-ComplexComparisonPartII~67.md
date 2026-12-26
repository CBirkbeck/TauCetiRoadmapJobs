# Review of ComplexComparisonPartII (pull request #8696 at 1d61539)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 204 changed lines since `15e52f0`. It checked the three added supplier sections, all added supplier and consumer entries, the previous findings, sources, ownership, dependencies and Lean elaboration. The previous properness and blow-up findings are repaired, but the newly added Grauert theorem is statable at the pins and lacks its Lean acceptance target. There is one blocking finding, one small correction and no format notes; the recorded deferred issue remains outside this review's verdict.

## R01 (P2) — The added Grauert theorem is statable at the pins but is absent from Suggested.lean

The acceptance test does not state the new theorem of §C1.10, README lines 1597–1608, although its carriers now exist. `Suggested.lean` adds no declaration for it. This is a missing headline, not a request to formalize the theorem's proof or replace it with a special case.

At the pinned Tau Ceti, `TauCeti.ComplexAnalyticSpace` is the required locally ringed-space category, including nilpotents (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`, lines 367–432). The README itself identifies coherent analytic modules with finitely presented module sheaves in §C0.1, lines 562–579. Mathlib supplies `SheafOfModules.IsFinitePresentation` (`Mathlib/Algebra/Category/ModuleCat/Sheaf/Quasicoherent.lean`, line 265), `SheafOfModules.pushforward` (`Mathlib/Algebra/Category/ModuleCat/Sheaf/PushforwardContinuous.lean`, line 44), the Grothendieck abelian instance for module sheaves, and `Functor.rightDerived` (`Mathlib/CategoryTheory/Abelian/RightDerived.lean`, line 109).

The following statement elaborates at these pins, with only the expected `sorry` warning:

```lean
theorem grauertProbe {X Y : TauCeti.ComplexAnalyticSpace.{u}}
    [T2Space X.obj.left] [T2Space Y.obj.left] (f : X ⟶ Y)
    (hf : ∀ K : Set Y.obj.left, IsCompact K → IsCompact (f.hom.left.base ⁻¹' K))
    (F : SheafOfModules.{u} (analyticRing X)) [F.IsFinitePresentation] (q : ℕ) :
    ((analyticHigherDirectImage f q).obj F).IsFinitePresentation := by
  sorry
```

Here the helpers have real bodies: `analyticRing X` is `TauCeti.SheafOfModules.ringCatSheaf X.obj.left.toSheafedSpace.sheaf`; the sheaf map is `Functor.whiskerRight f.hom.left.c _`; `analyticPushforward f` is `SheafOfModules.pushforward` of that map; and `analyticHigherDirectImage f q` is `(analyticPushforward f).rightDerived q`. Its additivity instance is proved by `⟨by intro M N a b; rfl⟩`. No additional geometric hypothesis, arbitrary comparison map, or unfinished data definition is needed. The elaborated type retains both Hausdorff assumptions, compact inverse images, finite presentation and arbitrary degree.

Append this general theorem and the small definitions it needs to `Suggested.lean`, importing the pinned analytic-space and module-sheaf modules. Keep §C1.10's statement and generality.

## Deferred findings

- D01 — stands

## C01 — Two pull requests assign C-1.6 to different additions

The same citation would name different mathematics after a merge: this pull request's `TauCetiRoadmap/ComplexComparisonPartII/README.md`, line 462, assigns C-1.6 to holomorphic vector fields, while #9035 assigns it to normal complex spaces in the same file and line. The latter's `TauCetiRoadmap/RicciFlatManifoldsAndSpecialHolonomyDictionary/README.md`, line 1416, already cites C-1.6 for normal spaces. The description orders this pull request before #9035. The second to merge renumbers its addition and its citations; under that order the adjustment belongs to #9035.

## Previous findings

- R01 — repaired: §C0.8 now requires a source “whose underlying space is Hausdorff” (line 889), and §§C0.8 and C1.10 explicitly define properness by compact inverse images between Hausdorff spaces (lines 889–890 and 1600–1601). The doubled-origin examples are consequently excluded by the stated hypotheses.
- R02 — repaired: §C0.8 now says “Construct the blow-up of a complex manifold” (line 894), gives the product of the incidence model with coordinates along the centre, and requires coordinate lifts, gluing, Hausdorffness and properness (lines 895–907). ComplexKahlerGeometry §7.4 is explicitly cited in its needs.
- C01 — not repaired: deferred (D01), for the Layer C-1 and C0 dependency paragraphs. The other parts are repaired by the downstream entry at lines 6075–6078 and the supplier entries at lines 6585–6587, 6754–6755, 6839–6842 and 6981–6982.
- C02 — repaired: the description now says the supplier “gains three sections, each at the end of its layer” and names all three, the ambient blow-up construction and the new supplier entries.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| C-1.6 holomorphic fields and derivations | `Y = ℂ`, `V = a(z)∂z`; a point | `D(f)=af′`; `D(z)=a`; on a point both spaces are zero | compatible | none |
| C-1.6 derivation law and bracket | `D=a∂z`, `E=b∂z`, functions `f,g` | `D(fg)=af′g+afg′`; `[D,E](f)=(ab′−ba′)f′` | Leibniz and bracket agree | none |
| C-1.6 topology and homeomorphism | coordinate function `z`; coefficient `a`; fixed holomorphic `f` | evaluation at `z` recovers `a`; on compact `K`, `sup ‖af′‖≤sup ‖a‖ sup ‖f′‖` | both directions continuous | none |
| C-1.6 joint bracket continuity | `a_n=z^n`, `b=1`, closed disc of radius `r<1` | `sup ‖a_n‖=r^n→0`; `sup ‖[b,a_n]‖=nr^(n−1)→0`; Cauchy estimates control both varying factors | compatible | none |
| C-1.6 local-product submersion | `pr₂:ℂ²→ℂ`; identity of a point; `z↦z²` at zero | product fibre `ℂ`; point fibre `ℂ⁰`; square-map fibres have cardinalities one and two | correct positive and negative cases | none |
| C-1.6 comparison with IsSubmersion | projection, identity, square map at zero | complex derivative ranks `1,0,0`; target dimensions `1,0,1`; first two surjective, last not | agrees with local products | none |
| C-1.6 vertical fields | `π=pr₂`, `V=a∂₁+b∂₂`; two vertical derivations | `V(g∘π)=b(g′∘π)`; vanishes for all `g` iff `b=0`; bracket on pullbacks is `0−0=0` | Lie subalgebra | none |
| C-1.6 closed vertical subalgebra | limit of vertical fields; test pullback coordinate `z₂` | all evaluations `V_n(z₂)=0`; limit evaluation `V(z₂)=0`; each defining kernel is closed | closed | none |
| C-1.6 bracket-sign Check | `∂,z∂,z²∂`; `e=∂,h=−2z∂,f=−z²∂` | brackets `∂,z²∂,2z∂`; `[h,e]=2e`, `[h,f]=−2f`, `[e,f]=h` | correct sign and sl₂ copy | none |
| C-1.6 cusp Check | Euler field and `∂x` on `y²−x³` | `6(y²−x³)` lies in the ideal; `−3x²` does not | descent distinguishes fields | none |
| C-1.6 finite-dimensionality Check | `c₀`, dual `ℓ¹`, bidual element `(1,1,…)` | evaluation on each coordinate functional is `1`; representing vector would have every coordinate `1`, hence is not in `c₀` | counterexample valid | none |
| C0.8 resolution definition | smooth space, node, doubled-origin source | identity has singleton fibres; node normalization has two components; doubled-origin source fails Hausdorffness | repaired definition separates cases | none |
| C0.8 ambient blow-up | centre `x=y=0` in `ℂ³`; codimension-one centre | chart `(x,v,t)↦(x,xv,t)`; exceptional fibre `P¹`; in codimension one fibre `P⁰`, blowdown identity | correct dimension and proper fibres | none |
| C0.8 coordinate lifts and gluing | swap normal coordinates; scale them by `2,3` | overlap `u=1/v,y=xv`; scaling gives `v′=3v/2`; both maps agree with blowdown | holomorphic on stated overlaps | none |
| C0.8 strict transform and embedding independence | cusp embedded in `ℂ²` and as `w=0` in `ℂ³` | both strict transforms have local equation `v²=x`; added equation remains `w=0`; total transform also contains `x²` | correct strict-transform operation | none |
| C0.8 resolution theorem and local-algebra route | cusp local ring and its normalization; smooth germ | completions `ℂ[[x,y]]/(y²−x³)` and `ℂ[[t]]`; final regular dimension `1`; smooth germ needs zero blow-ups | compatible with cited resolution | none |
| C0.8 cusp Check | chart `y=vx` | total transform `x²(v²−x)`; strict transform `v²=x`; map `t↦(t²,t³)` | smooth resolution | none |
| C0.8 node Check | two charts of the blow-up of `xy=0` | strict transforms meet exceptional divisor at `[1:0]` and `[0:1]`; two disjoint components | no component discarded | none |
| C0.8 regular-locus Check | blow-up of `0∈ℂ²` | fibre over zero is `P¹`, whereas a resolution over this regular point must have one point | correctly excluded | none |
| C0.8 Hausdorff Check | doubled-origin branch plus second axis; ordinary normalization | `H¹=O(D*)/O(D)` contains independent `t⁻ⁿ`; ordinary normalization gives `H¹=0` | repaired hypothesis necessary for this example | none |
| C1.10 higher direct images and coherence | identity of a dual-number point; empty source | degree zero has dimension `2`, higher degrees `0`; empty source gives zero in every degree | nilpotents and empty cases included | add general Lean target, R01 |
| C1.10 positive-degree Check | `P¹→point`, `F=O(−2)` | `h⁰=0`; `h¹=h⁰(O)=1`; coherent vector space on point | nonzero higher image | none |
| C1.10 finite-map Check | `z↦w=z²` | `F(z)=g(w)+zh(w)`; module rank `2`; higher images `0` | correct | none |
| C1.10 properness Check | `j:ℂ*→ℂ`, punctured-disc germ module `M` | `M≠0`, `zM=M`; a finitely generated module would have `M=0` by Nakayama | noncoherent direct image | none |
| C1.10 Hausdorff Check | two projective lines glued outside zero | `H¹=O(ℂ)/(ℂ+ℂ)=O(ℂ)/ℂ`; independent nonconstant monomials | infinite-dimensional | none |
| C1.10 relative finiteness route | concentric discs of radii `2` and `1`, identity map | restriction `O(D₂)→O(D₁)` misses `1/(z−3/2)`; both structure sheaves have module rank `1` | absolute finite-dimensionality does not suffice | none |
| C1.10 Lean generality | native analytic spaces, arbitrary coherent `F`, `q:ℕ` | elaborated type keeps `T2Space X`, `T2Space Y`, compact inverse images, finite presentation and every `q` | statable, absent from acceptance test | R01 |
| C01 numbering collision | additions in #8696 and #9035 | C-1.6 denotes vector fields here and normal spaces there | distinct objects, identical identifier | second merger renumbers |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes, main | yes | joint holomorphic implicit maps and the regular-zero-set comparison, lines 194–216 |
| C0.8 | ComplexKahlerGeometry §1.2 | yes, main | yes | submanifolds in arbitrary codimension and adapted holomorphic coordinates |
| C0.8 | ComplexKahlerGeometry §7.4 | yes, main | yes | incidence blowup, its charts and transitions; nonzero normal space, lines 2934–2997 |
| C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, main | yes | regular centres off the regular locus for generically reduced noetherian quasi-excellent ℚ-schemes, line 1071 onward |
| C1.10 | SchemeAndStackFoundations §2.1 | yes, main | yes | higher direct images and their cohomology-sheafification description, lines 4659–4690 |

Downstream use: SeveralComplexVariablesDictionary §§2.1, 2.2 and 2.6, six clauses: manifold carrier → Mathlib; holomorphic fields, Lie bracket and compact-open topology → C-1.6; completeness of fields → that roadmap's §2.1; submersions and vertical fields → C-1.6.

Downstream use: SeveralComplexVariablesDictionary §4.6, five supplier clauses: reduced analytic germ → C-1.1 and C0.6; Hausdorff resolution representative → C0.8; blow-up construction → C0.8 with ComplexKahlerGeometry §7.4; coherence of higher images → C1.10; isomorphism away from the singular locus → C0.8. The consumer's remaining definitions and independence theorem are outside this folder's review.

- Sources: 16 target locator groups read in five sources: Kus24 §1 after Theorem 1.2, Definition 2.1, paragraph after Definition 2.2 and Definition 3.1; FK22 §1 including Definition 1.2; PP16 Definitions 2.32, 2.38, 2.41, Theorem 2.40 and the following analytic-germ remark; SY25 Theorem 0.1, its next two paragraphs, §§1.1 and 1.3; Demailly VII.12.1–12.3, printed pp. 354–356.
- Library declarations opened: 11, including Mathlib `VectorField.lieBracket` (Analysis/Calculus/VectorField.lean:58), `VectorField.mlieBracket` (Geometry/Manifold/VectorField/LieBracket.lean:69), `Manifold.IsSubmersion` (Geometry/Manifold/Submersion.lean:554), `ContinuousMap.compactOpen` (Topology/CompactOpen.lean:54), the four module-sheaf/derived declarations cited above, and Tau Ceti `holomorphicStructureSheaf` (Geometry/Manifold/Complex/StructureSheaf/Basic.lean:81), `ComplexAnalyticSpace` (Geometry/ComplexAnalyticSpace/Basic.lean:432), `SheafOfModules.ringCatSheaf` (Algebra/Category/ModuleCat/Sheaf/Defs.lean:59).
- Supplier citations: all five external needs resolved on main, and the internal inputs C-1.1, C-1.2, C0.1, C0.2, C0.6, C1.5 and C1.6 read; all five added list entries, comprising 15 lines, checked against their named suppliers or consumer.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 158 roadmaps, 827 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on Suggested.lean succeeded with exactly ten `declaration uses sorry` warnings. The new Grauert probe succeeded with one such warning; `#check @grauertProbe` retained every hypothesis. The supplied 13 elaborated existing signatures were read; no declaration changes in this diff, so no new padding or binder-loss finding arises from them.
- Record: all old README lines retained in order, all nine layer ids and titles retained, three sections added, no Lean declaration changed, no fingerprint transitions. No change outside the two named roadmap folders. `metadata.toml` has `core = true`.
- Review scope: the seeded sample lies in untouched, unaffected text; it was not resampled. Existing headline families remain GAGA, Remmert/Chow, de Rham–Betti, Riemann existence, Artin comparison and L² theorems. Of the added headline results, resolution still needs its geometric constructions; Grauert has a native signature as R01 demonstrates.
- Filed text: none found.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry, RealAnalyticGeometry and ComplexManifolds, including the accessible open revisions' ownership sections. ComplexKahlerGeometry owns holomorphic submanifolds and the incidence blowup of a point; C0.8 imports these and owns the manifold-centre and singular-space constructions. C-1.6 owns the holomorphic derivation/topology comparisons, above Mathlib's bracket. C1.10 owns the analytic coherence theorem, above SchemeAndStackFoundations' generic derived image. No second owner of these additions was found in the main, open-roadmap and package searches. The descriptions address the shared-folder rebases with #3027 and #9035; #6810 merges cleanly. The remaining addition-id collision is C01.

Source independence: changed passages only; ten passages compared with five sources, with no copied nonstandard prose or reused tables. Largest shares among the checked locator groups: PP16 and SY25, five of sixteen each. No layer was added, removed or reordered, so the arrangement comparison is not applicable to this change.

Research link: The README connects GAGA, de Rham–Betti and Artin comparison to LefschetzPencilsAndVanishingCycles and MotivesAndAlgebraicCycles. The additions provide vector-field Lie algebras used in Kusakabe's Oka theorem, and resolution and Grauert coherence used for geometric genera of surface singularities; Kus24 Theorem 1.2, PP16 §3.4, Definition 3.31, and SY25 Theorem 0.1.

Scope: mainstream mathematics — Grauert's theorem (Publ. Math. IHÉS 5, 1960; Springer Grundlehren 265, 1984) and Hironaka's resolution (Ann. of Math. 79, 1964), venues from Shen–Yu's and Popescu-Pampu's bibliographies; Popescu-Pampu, Winter Braids Lect. Notes 3 (2016), from its cover; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grauert–Remmert, Chapter 10: settled as uncertified; its text was not read. SY25 Theorem 0.1 and its following paragraphs were read directly.
- Hironaka's original 1964 papers were not read; the analytic-germ assertion was checked in PP16 after Definition 2.41, and its algebraic supplier was resolved on main.

## Source issues

- none

## For the human reviewers

- none
