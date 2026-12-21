# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at ae18db9)
**Verdict:** accepted

**Summary.** Accepted: the previous envelope-ownership finding is repaired, and no blocking finding remains. There are two small corrections concerning source and supplier locators, and no format notes. The CatLib permission question remains for human review.

## C01 — The new descent citation should point to Example 3.11 in §3.7

The descent pointer in `TauCetiRoadmap/FusionCategoriesOverArbitraryFields/README.md`, line 235, sends the reader to “[EG] §3.8”, which discusses split forms and fields of definition. The Brauer-two-torsion description of forms of the two C₂-graded categories is Example 3.11 in §3.7, printed p. 11 of arXiv v2; the proof of Theorem 4.3, printed p. 15, fixes the signs. Replace §3.8 with §3.7, Example 3.11, retaining the theorem-proof citation. The construction and sign convention are supported.

## C02 — The pointed-classification supplier is stated only in characteristic zero

The converse-classification citation in `TauCetiRoadmap/FusionCategoriesOverArbitraryFields/README.md`, lines 247–248, needs a qualification in positive characteristic. `TauCetiRoadmap/ConcreteFusionCategories/README.md`, line 31, fixes an algebraically closed field of characteristic zero; §0.1, lines 52–65, does not relax that convention. Thus it does not supply the stated comparison over an algebraic closure of 𝔽₃. Qualify it as the characteristic-zero comparison, and identify the general C₂ converse as the target already stated in §§3.2–3.3 and supported by [EG] Example 3.11 and Theorem 4.3. The supplier citation and the field generality are unchanged since c45de25, so this is a nonblocking correction in this incremental review.

## Previous findings

- R01 — repaired: §2.1, lines 156–185, consumes the Mat_/Karoubi structures and TemperleyLieb §§7.1, 8.1; lines 330–333 record the ownership boundary. Scalar-Hom categories and their comparisons remain here.
- C01 — repaired: the Layer 0 Check, lines 86–95, defines the correspondence ring, its basis, convolution, unit and transposition.
- C02 — repaired: §3.2, lines 234–243, specifies the two signs, graded vector-space/Q-module sectors and the Morita model of the odd product. The new locator needs C01 above.
- C03 — repaired: the unused coefficient and unit-weight predicates are absent from Suggested.lean; all six theorem signatures remain unchanged.
- C04 — repaired: metadata.toml, line 2, reads `core = true`.
- N01 — repaired: remarks have moved outside the Needs paragraphs; §2.2 repeats the supplier name before its section list.
- N02 — repaired: §§1.1–1.2 name `CategoryTheory.RigidCategory`, `CategoryTheory.rightAdjointMate` and both Tau Ceti linear Hom equivalences.
- N03 — repaired: Suggested.lean, lines 14–19, names the missing construction carriers and the ordinary based-ring supplier without describing an open-PR state.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 0 correspondence indicators | Δ: u=v; C: u=v² | Intersection {(1,1)}; indicator pairs at (2,2), (4,2) are (1,0), (0,1). | Distinct supports distinguish these basis vectors. | Definition supplied. |
| Layer 0 convolution and weights | C: u=v²; D: u²=v | C∗D=2Δ; D∗C=Δ+Γ₋₁; unit coefficients 2 and 1. | Claimed asymmetry and transposition hold. | Previous C01 repaired. |
| Layer 0 general weight convention | E: u²=v³; Eᵗ: u³=v² | E∗Eᵗ=3(Δ+Γ₋₁); Eᵗ∗E=2Σ_{ζ³=1}Γζ; weights 3 and 2. | Weight is b, not a. | No further change. |
| §1.1 dual endomorphism comparison | X=k², f=E₁₂, g=E₂₁ | (fg)ᵗ=E₁₁=gᵗfᵗ; both endomorphism dimensions 4. | Named mate has the required opposite direction. | Previous N02 repaired. |
| §1.2 linear Hom comparison | Quaternionic simple with split real unit | dim End(X)=4; dim Hom(1,X⊗Xᵛ)=4; unit multiplicity 4. | Full dimension agrees with multiplicity. | Previous N02 repaired. |
| §2.1 scalar-Hom category and envelope | Vec_ℂ over ℝ, extended to ℂ | ℂ⊗ℝℂ≅ℂ×ℂ; (1,0),(0,1) are orthogonal idempotents summing to 1. | Completion supplies two simple summands. | R01 repaired by imports. |
| §2.1 finite semisimple product | Two real simples with End=ℂ | End(S⊠T)=ℂ⊗ℝℂ≅ℂ×ℂ; two blocks, each of size 1. | External product is not simple. | Same envelope ownership consumed. |
| §3.2 right-Q-module sector and odd product | Q=k; Q=ℍ over ℝ | N=1,4; dim(Q⊗Q)=1,16=N²; Morita images of regular modules have dimensions 1,4. | End(Q_Q)=Q; X²=N·1 has the stated multiplicity. | Previous C02 repaired. |
| §3.2 associator signs | Q=k, C₂ generator g; characteristic 3 included | ω₊(g,g,g)=1, ω₋(g,g,g)=−1; normalized coboundaries give 1; four-g pentagon gives 1=1. | Signs distinguish the two classes; EG supports both characteristics. | C01; supplier qualification C02. |

Rows for untouched statements stand as in the previous review, of c45de25. No theorem signature was added or changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | BasedRingsAndFusionGradings §§0.1, 0.3 | yes, #6418 at 831061e | yes | Finite ordinary and dual-positive comparison carriers. |
| 1.1 | PivotalSpherical §§3.1–3.4 | yes, main | yes | Used only for split comparisons. |
| 2.1 | TemperleyLieb §7.1 | yes, main | yes | Envelope structures and monoidal linearity. |
| 2.1 | TemperleyLieb §8.1 | yes, main | yes | Additive strong monoidal linear extension; target has finite biproducts and split idempotents. |
| 2.1 | SemisimpleAlgebras Layer 2 | yes, main | yes | Finite Wedderburn presentations and blocks. |
| 2.1 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | yes, as a proof pattern | The nonsplit generalization is explicitly owned here. |
| 2.2 | SemisimpleAlgebras Layer 2 | yes, main | yes | Block decomposition. |
| 2.2 | SemisimpleAlgebras §§4.1–4.3, 6.2 | yes, main | yes | Central algebra base change, degree, opposite and separable splitting; apply over each center. |
| 3.2 | SemisimpleAlgebras §§6.1–6.2 | yes, main | yes | Division representatives and splitting. |
| 3.2 | PivotalSpherical §8.1 | yes, main | yes | Twisted graded construction and cohomologous-cocycle equivalence over commutative rings. |
| 3.2 | ConcreteFusionCategories §0.1 | yes, main | only in characteristic zero | C02; the unchanged citation is narrower than EG's general C₂ result. |
| 4.1 | RealSurfacePeriodIndex §0.12 | yes, main | yes | Equality of period/index prime supports. |
| 4.1 | SemisimpleAlgebras §4.2 | yes, main | yes | Degree squared equals dimension. |
| 4.3 | SemisimpleAlgebras §6.4 | yes, main | yes | Real Brauer group and Hamilton representative. |
| 4.3 | BorelRegulators §§3.1–3.2 | yes, main | yes | Number-field period=index and division examples of degree 2. |

- Source text reopened: EG Definition 4.1, Proposition 4.2, §§3.1, 3.7 (Example 3.11), 3.8, Theorems 4.3–4.4 and proof, arXiv v2 pp. 4–5, 11–15; EGNO §§1.8, 3.8, 4.16, printed pp. 9, 63, 87–88. Changed seeded targets are covered; remaining sample results stand.
- Pinned library declarations opened: 12, including `TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Basic.lean:195,245,312`, `Mat/Rigid.lean:241`, `Karoubi/Basic.lean:121,149,176`, `Karoubi/Rigid.lean:184`, `Monoidal/Rigid/Preadditive.lean:76,98`, and `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean:295,732`.
- Cross-roadmap citations: 15 groups resolved above; the existing §§3.1, 3.3 citations use the same SemisimpleAlgebras and ConcreteFusionCategories providers.
- Automatic checks at ae18db9: all passed, including the targeted build, dependency check, section check and supplier-gap check; no failed check was set aside.
- Dependency rerun: `depcheck: 62 roadmaps, 223 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section rerun: `sections: 0 finding(s) against 81c55ecbdd6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; BasedRingsAndFusionGradings resolved at #6418, 831061e.
- Direct elaboration and a copy with all 13 `#check @name` commands succeeded; six `sorry` warnings only. All required binders survive; the six signature-scanner leads are disproved by their displayed types. Six unchanged theorem statements require no new padding probe.
- PR title/description agree with the head: addition of this folder, envelope supplier, two removed unused definitions, unchanged six theorems and CatLib permission uncertainty disclosed. No file outside this folder differs from the PR base; the worktree remains unchanged.

Overlap check: read BasedRingsAndFusionGradings, FusionArithmeticAndLifting, PivotalSpherical, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, ConcreteFusionCategories, BraidedFusionAndModularData and TemperleyLieb; finite ordinary bases belong to BasedRingsAndFusionGradings §0.1, pointed construction to PivotalSpherical §8.1, characteristic-zero pointed classification to ConcreteFusionCategories §0.1, and envelope extension to TemperleyLieb §§7.1, 8.1. The revised text consumes these; nonsplit scalar-Hom categories remain here. No new competing ownership found.

Source independence: changed passages only: 7 mathematical/provenance-related passages compared with EG and EGNO, with no copied expression identified; CatLib could not be opened for comparison. Largest share EG, 14 of 23 individual result/section locators in the layers. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- CatLib at the new GitHub locator, commit 828e6f1: the source service could not classify the host and the browser could not open the file; source comparison and redistribution permission remain unverified.
- Primary proofs of Brauer's theorem, Merkurjev's theorem and the class-field-theory input were not reopened; the relevant EG statements and named suppliers were read.
- EG journal pagination was not checked; the text read was arXiv v2, explicitly identified in the README.

## Source issues

- none

## For the human reviewers

- Licence: README lines 349–353 now identifies Ce Shen's CatLib file at 828e6f1 and acknowledges overlapping carriers and the unit-support functional. The earlier permission question remains: its source and redistribution licence could not be independently inspected.
