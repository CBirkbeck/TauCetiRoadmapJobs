# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at 7c16df9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 58 changed lines since `8c4420f`. The four clauses of §A4.15, its route and Checks, its suppliers and consumer, and the unchanged Lean build were checked; no mathematical counterexample was found, but the row-extension prerequisite §A2.12 is absent from this head and from main. Changes are needed to bring that prerequisite into the reviewed branch; there are two small corrections and one format note. No additional decision is requested of the human reviewers.

## R01 (P1) — §A4.15 depends on a section absent from the reviewed branch

The construction has no available owner for the general biextension and row-operation interface it explicitly imports. In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, lines 2391–2394 invoke “by A2.12 (2)”, and line 2435 lists A2.12 as a prerequisite, but Layer A2 ends with A2.10 at this head and on main. The missing section is present only in the open revision #9810, in the same file at line 1263; its clause (2) supplies precisely the Baer sum, split zero row and pullback compatibility used here.

The description correctly orders #9810 first, but this does not put its statements in the head being reviewed. Rebase onto that revision after it reaches main, retaining its §A2.12, and check the resulting head. The earlier review's test on a hypothetical merged tree does not resolve the missing citation at this head.

## C01 — The needs line omits inputs used in the added section

The prerequisites in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 2435, do not expose all the constructions an implementer will use. The contracted product in clause (c), line 2409, belongs to SchemeAndStackFoundations §1.16, whereas the cited §1.15 supplies torsors. The general tangent functor, including nonsmooth group schemes in clause (d), is available in JetSchemesAndArcSpaces §5.2 at truncation level zero. The route also explicitly uses the two Tau Ceti Baer-sum declarations at line 2420.

The needs line would be more accurate with SchemeAndStackFoundations §§1.15 and 1.16, JetSchemesAndArcSpaces §5.2, and the already named `CategoryTheory.ShortComplex.baerSum` and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`; record the added supplier in the layer's Dependencies as well. These inputs have owners and this correction changes no mathematical conclusion.

## C02 — The second of #9835 and #9836 to merge must renumber its addition and citations

Both add §A4.15 at line 2388 of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`: #9835 adds “First étale cohomology over a separably closed field”, while this head adds “The vector extension of a biextension”. The description already discloses the collision and orders this pull request first. The second to merge renumbers its addition and its citations; no renumbering is requested at this head.

## N01 — “Adjoint pair” is not defined in the added section

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 2405, “a pair of homomorphisms” would suffice: the displayed morphism of biextensions already states their required compatibility.

## Verified sound

Earlier review: there were no blocking findings to repair. Its C01 remains unrepaired: the needs line still reads “A4.2, A2.12; SchemeAndStackFoundations §1.15.” Its C02 is already addressed by the description's sentence “whichever of the two merges second renumbers its addition and its citations”, retained above as C02. Its N01 remains unrepaired (“adjoint pair”). Its N02 remains unchanged: the optional downstream-consumer entry is absent; this is not repeated as a required format change. The former dismissal of the missing A2.12 citation is not sustained: the current head and main both lack it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | SchemeAndStackFoundations §1.15 | yes, main, line 3495 | yes, torsors and algebraic-space representability | Zariski triviality gives scheme representability by gluing; contracted products are §1.16. |
| A4.15 | AbelianSchemesAndArithmeticModuli §A4.2, own section | yes, line 1720 | yes | Universal vector extensions, arbitrary base change, linear kernel maps. |
| A4.15 | AbelianSchemesAndArithmeticModuli §A2.12, own section | absent at head/main; #9810, line 1263 | only at #9810 | Its clause (2) supplies the claimed row calculus; R01. |

| statement | instances tried | values computed on the construction side | values required by the statement | result; change |
|---|---|---|---|---|
| Opening: rows and their Baer sum | Trivial biextension, X = Y = additive group | B_x = multiplicative group × Y; B_x + B_y = multiplicative group × Y | B_(x+y) = multiplicative group × Y | Consistent; general input missing, R01. |
| (a): tangent exactness | Locally trivial row, tangent rank r | Kernel O; middle O ⊕ O^r; projection onto O^r | Exact 0 → O → O^(r+1) → O^r → 0 | Holds locally. |
| (a): splitting torsor | Two splittings s and t | t − s lies in Hom(O^r,O); translation is free and transitive | Fibre is a torsor under O^r | Holds; zero map is not a splitting for r > 0. |
| (a): group law and zero fibre | Splittings s₁(v), s₂(v); shifts δ₁, δ₂ | Baer quotient sends their pair to a splitting; its shift is δ₁(v)+δ₂(v) | Additive fibre Hom(Lie(Y),O); zero-row canonical splitting is zero | Holds using row calculus. |
| (a): representability, smoothness and base change | Local rank r; base change R → R/I | Local chart Spec R[t₁,…,t_r]; base change Spec (R/I)[t₁,…,t_r] | Affine smooth relative dimension r before and after base change | Holds; no flatness of R/I required. |
| (a): rank-zero boundary | Y = 0, arbitrary X | Lie(Y)=0; each row has one splitting; G_B=X | Kernel V(0)=0; G_B→X is identity | Holds. |
| (b): variance and functoriality | g=[n] on additive group; n=0,1,2 | δ∘dg=nδ, respectively 0,δ,2δ; successive pullbacks multiply scalars | Transpose of dg is respectively 0,1,2; compositions multiply | Holds, including characteristic 2. |
| (c): unnormalized factor set | P=X×V; μ((x,a),(y,b))=(x+y,a+b+c) | e=(0,−c); inverse(x,a)=(−x,−a−2c) | μ(e,a)=a; μ(a,inverse(a))=(0,−c)=e | Holds without normalization assumption. |
| (c): characteristic-two non-split law | X=V=additive group over F₂; cocycle f(x,y)=xy | (1,0)+(1,0)=(0,1); inverse(1,0)=(1,1) | (1,0)+(1,1)=(0,0); associative symmetric cocycle | Holds; product-group law would fail. |
| (c): uniqueness of unit | Choose local a over 0; μ(a,a)=a+c | μ(a−c,a−c)=a−c; a+v idempotent iff v=−c | Unique e=a−c; local units glue uniquely | Holds; inverses similarly glue. |
| (d): nonsmooth groups | α_p and μ_p over an F_p-algebra, p=2,3 | (bε)^p=0; (1+bε)^p=1; tangent module R in both cases | Lie(Y)=O, rank 1, unchanged by arbitrary base change | Holds. |
| Check 1 | X=0, Y=α_p, trivial biextension | Lie(row)=O²; splittings v↦(cv,v), c∈O | G_B=additive group | Holds. |
| Check 2 | μ_p over Z, then over F_p | (1+bε)^p=1+pbε; annihilator of p is 0 over Z, F_p over F_p | 0⊗F_p=0 differs from Lie(μ_p/F_p)=F_p | Correctly excludes this base change. |
| Check 3 | Trivial biextension with Y satisfying (a) or (d) | Splittings form Hom(Lie(Y),O); canonical zero splitting adds to itself | G_B=X×V(ω_Y) as an extension | Holds. |
| Route: vector convention | Lie(Y)=O^r; ω_Y=(O^r)^∨ | V(ω_Y)(T)=Hom(ω_Y^∨,O_T)=Γ(T,ω_Y⊗O_T) | Same vector kernel as (a), (d) and A4.2 | Duals agree. |
| Route: universal map | Abelian X; trivial biextension; F=ω_Y | Extension class 0 corresponds to u=0; E(X)→X×V(F) is (projection,0) | A4.2 gives a homomorphism, not an asserted isomorphism | Holds; same universal property applies to Poincaré B. |

Downstream use: CrystalsAndSyntomicWindowsPartII §3.5(a)(i), four clauses: biextension rows → A2.12 (missing here, R01); finite tangent basis → A4.15(d); resulting group extension → A4.15(a),(c),(d); map from the universal extension, linear on vectors → A4.2. Its §3.5(c), step 6, uses A4.15(b) for dual abelian schemes, so both groups are smooth and the transpose has the stated direction.

The existing headline list comprises relative rigidity, seesaw, cube and Weil extension; multiplication isogenies and quotients; Tate rank and finite-rank Hom; complete reducibility and characteristic-polynomial comparison; deformation and complex-uniformization theorems; Rosati positivity; and the 1-motive comparisons. None is changed. The added headline is the construction and functoriality of G_B. No biextension carrier occurs in either pinned library, so its geometric signature cannot be added without building the missing carrier; the unchanged Lean module already explains the missing vector-extension interfaces. No new sorried declaration or definition is introduced, so no new one-tactic or binder-retention probe is applicable. The flagged loss of `StarModule ℝ E` from the existing positivity predicate is harmless: that predicate uses self-adjointness and an inequality, while the square-root and decomposition theorems retain the instance.

- Sources: 0 direct locators added; the seeded sample falls in untouched, unaffected text. EGA4-4 Definitions 17.1.1, 17.3.1 and Proposition 17.2.3 were opened for the infinitesimal-lifting and locally split differential arguments.
- Library: opened `CategoryTheory.ShortComplex.baerSum` and `ShortExact.extClass_baerSum`, `TauCeti/Algebra/Homology/Ext/BaerSum.lean`, lines 69 and 138; also `IsShortExact.regularVectorSection`, `TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean`, line 265, which assumes an affine vector extension rather than constructing G_B.
- Citations: 1 external needs citation and 2 own-section citations resolved above; the two supplemental suppliers proposed in C01 were read at main.
- Automatic checks: the targeted build and supplier-gap check passed in the supplied results; the dependency check rerun passed; the section check rerun reproduces the sole unresolved A2.12 citation. No failure is set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` exited 0 with 21 warnings, all for `sorry`; the file is byte-for-byte unchanged by this pull request.
- Record: 58 insertions, 0 deletions; all existing layers, sections and declarations retained; addition after A4.14, before Examples; no added list lines, record lines or fingerprint changes; `core = true` retained; no changes outside the four authorized folders.
- Pull-request text: the prose identifies this folder as a supplier addition, names A4.15 and the collision, and declares #9810 first; no contradiction about this folder's diff was found.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 168 roadmaps, 1152 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md:2435: AbelianSchemesAndArithmeticModuli §A2.12: mentioned in the README, never defined
sections: 1 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read NeronModelsAndSemistableAbelianVarieties on main and at #8589, #9835, #6810, #8864 and #9780, JacobianChallengePartII, and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The first two consume duality and Poincaré biextensions owned here; the third owns finite-flat and Dieudonné theory, not G_B. Also read AbelianSchemesAndArithmeticModuliPartII §P1.1 (connection comparison, explicitly no new extension construction), LubinTateFormalModulesAndQuasiCanonicalLifts §4.3a (formal groups), and #9810's A2.12 (rows, not G_B). Searches of main, open heads, pinned libraries and package material found no second owner of this construction; the matching package addition is the addition ported by this pull request. Shared-folder order is disclosed; the only colliding added id is C02.

Source independence: changed passages only; five excerpts concerning tangent exactness and local freeness in (a), (d) and their routes compared with one source, EGA4-4 §§17.1–17.3, with no copied expression found. The addition has 0 direct source locators, hence no largest source share within the change. Its remaining arguments are explicit derivations from the cited sections, subject to R01. No layer is added, removed or reordered, so arrangement comparison is inapplicable. SGA7VII remains uncertified; no comparison with its wording is claimed.

Research link: README A4.2 relates vector extensions to Mazur–Messing (1974), through Maculan and Illusie, and to degree-one de Rham cohomology. CrystalsAndSyntomicWindowsPartII §3.5 uses A4.15 to construct notes and pulses on its stated route toward function-field Birch–Swinnerton-Dyer comparisons. This connection is recorded from the two READMEs.

Scope: mainstream mathematics — §A4.15 is the rigidified-extension (Extrig) description of vector extensions in Mazur–Messing (Springer LNM 370, 1974; venue checked on Crossref, text not opened), set on SGA 7 I biextensions (Springer LNM 288, 1972). The roadmap rests on Faltings–Chai (Springer Ergebnisse 22, 1990), and a maintainer ruled the pull request in scope.

## Not verifiable

- SGA7VII, Exposé VII: settled as uncertified; its text was not read and no new request is made.
- Mazur–Messing, Springer LNM 370 (1974): the previous scope line is retained as required for the unchanged addition; this review does not claim to have read its paywalled text or freshly verified its venue.

## Source issues

- none

## For the human reviewers

- none
