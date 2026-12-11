# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 463f53a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `e63e000`. The new §7.10.3 (statement, route, three Checks, *Needs:* line), the three sentences appended to this roadmap's lists and the one new reference were checked against Ekedahl–Hyland–Shepherd-Barron, Proposition 4.2, and against every section the unit cites, as those sections stand on `main`. The three findings of the previous review are repaired: the hypothesis is now `dim Pic = h¹(O) − h²(O)`, the relation bound is cited where it is proved, and the route no longer uses a formal Brauer object; the statement, the route and the Checks hold. The folder is accepted, with three small corrections and two format notes (one on untouched text), none blocking; nothing is left for a human to decide.

## C01 — The quotient clause asserts that `Pic_{X/S}/Pic^τ_{X/S}` is an algebraic space, and the *Needs:* line names nothing that makes an fppf quotient sheaf algebraic

The route for the quotient (line 9461) goes from "`Pic_{X/S}` is an fppf torsor under it over the quotient" straight to "so the quotient is flat and locally of finite presentation", which already treats the quotient sheaf as an algebraic space. An implementer needs the theorem that gives this: `Pic_{X/S}→Q` is representable by algebraic spaces (a torsor under the flat, locally finitely presented `Pic^τ_{X/S}`), flat, locally of finite presentation and fppf locally surjective, so Q is an algebraic space by SchemeAndStackFoundations §1.17 `artinBootstrap` (Stacks, Theorem 80.10.1, on `main`). SchemeAndStackFoundations is already a supplier and §7.1 of this roadmap already cites §1.17. Adding "SchemeAndStackFoundations §1.17 (`artinBootstrap`) for algebraicity of the quotient" to the *Needs:* line (9463) and to the sentence on §7.10.3 in the Layer 7 Dependencies (9477) would close it.

## C02 — `dim Pic_{X_s̄}` is defined through the neutral component of §7.9, which is constructed only for quasi-separated group spaces, and the statement does not assume `Pic_{X/S}` quasi-separated

§7.9 builds the neutral component of "a quasi-separated group algebraic space locally of finite type over a field" (line 9393): quasi-separatedness is what makes the group a scheme there. The statement of §7.10.3 (line 9459) assumes only that `Pic_{X/S}` is an algebraic space locally of finite presentation over S, so the object its hypothesis is written with is not yet defined on the stated class; a group space locally of finite type over a field need not be quasi-separated (`G_a/ℤ` in characteristic zero). Writing "a quasi-separated algebraic space locally of finite presentation over S" would fix it. The consumer loses nothing: ComplexComparisonPartII C3.2d.2, which EnriquesSurfacesAndIntegralNonexistence uses for representability, gives the Picard space quasi-separated.

## C03 — The route identifies k-points of Pic, and their deformations, with invertible sheaves "given a section" and does not say where the section comes from

The *Needs:* line cites §7.6.1a "given a section, its points as invertible sheaves", and the route (line 9461) then uses, over the Artinian base A and over every Artinian local A-algebra B with residue field k, that `Pic_{X/A}(B)=Pic(X_B)`. The section exists, by an argument the route leaves out: `X_k` is nonempty (because `O→f_*O_X` is an isomorphism) and of finite type over the algebraically closed k, so it has a k-point, and smoothness of f lifts that point to a section over each B. One clause to that effect after "Over such a base" would let an implementer apply `sectionPicardSplit` as cited.

## N01 — Another open pull request (#4856) adds a different unit under the id §7.10.3 (smooth charts through rational points) at the end of Layer 7; the second to merge renumbers its addition and its citations. The description says so.

## N02 — Untouched text: README.md, §7.6a, line 9333: Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous review

- R01 there (relation bound cited to SchemeAndStackFoundations §§4.4–4.6): repaired. The route now reads "their obstructions over a socle extension with kernel I lie in `H²(X_k,O)⊗I` (§7.3)" and the *Needs:* line cites DeformationAndDerivedPatchingAlgebra §2.5 for the bound; both state what is used.
- R02 there (the "formal Brauer functor"): repaired. The route proves flatness at every k-point through the hull of the deformations of L, with translation used only on the closed fibre; no formal Brauer object appears.
- R03 there (ℓ-adic b₁ and `dim Pic = b₁/2`): repaired. The hypothesis is "every geometric fibre satisfies `dim Pic_{X_s̄}=h¹(X_s̄,O)−h²(X_s̄,O)`", with b₁ mentioned only in the source locator.
- C01 there (SchemeAndStackFoundations §0.9 for the reduction): repaired; the *Needs:* line cites AdicSpacesPartIII R2.10 (*adic-local-flatness-criterion*) and DeformationAndDerivedPatchingAlgebra §1.10.
- C02 there ("nonzero multiple"): repaired, "a positive multiple". The offered pointer to ComplexComparisonPartII `picardTorsionComponent` was not taken; nothing is owed.
- N01 and N02 there: carried above unchanged (N02 is untouched text).
- The question there about the sources of the formal-Brauer inputs no longer arises.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3 flatness, curves | constant genus-g curve over `k[ε]` | dim Pic=g=g−0; hull `A[[t₁..t_g]]`, r≤0 relations; flat | Holds; none |
| §7.10.3 flatness, relative dimension 0 | X=S, S=`Spec k[ε]` | h¹=h²=0, `Pic_{S/S}=S`, dim 0=0−0; flat | Holds; none |
| §7.10.3 flatness, α₂-Enriques | base `A=k[ε]`, char 2 | hull `A[[t]]/(f)`, r≤1; fibre `k[t]/(t²)` of dim 0=1−1 forces r=1, f̄=unit·t² regular; A-flat | Holds; none |
| Hypothesis sufficient, not necessary | abelian surface | dim Pic=2, h¹−h²=2−1=1: excluded although Pic is smooth | Consistent; none |
| Reduction to Artinian tests | `B=O_{U,u}` over `O_{S,s}`; `A_n→A′` | criterion: B flat iff `B/m_s^n B` flat over `A_n` for all n; `m_{A′}=m_{A_n}A′` nilpotent, A′ Noetherian ⇒ Artinian | Holds; none |
| Relation count | d=h¹, r≤h², fibre dimension h¹−h² | dim `k[[t]]/(f̄)` ≥ d−r ≥ h¹−h², equality ⇒ r=h², f̄ part of a system of parameters in a regular ring ⇒ regular sequence | Holds; none |
| Flatness from fibre regular sequence | `N_i=A[[t]]/(f₁..f_i)` | N₀ flat; f_{i+1} fibre nonzerodivisor on N_i ⇒ N_{i+1} flat (DDPA §3.3), r steps | Holds; none |
| Closed points to all points | étale chart U over Artinian A, k algebraically closed | closed points of U have residue field k; flat locus open, contains all closed points of a Jacobson scheme | Holds; none |
| k-points as sheaves | `Pic_{X/A}(B)` vs `Pic(X_B)` | needs a section; `X_k(k)≠∅`, lifts by smoothness; `Pic(B)=0` for local B | True; route silent, C03 |
| Neutral component | `G_a/ℤ` over ℚ; `Pic_{X_k}` | first: locally of finite type, not quasi-separated; second: quasi-separated by C3.2d.2 | Hypothesis missing; C02 |
| Quotient clause | X=P¹_S; classical Enriques | `Pic^τ=0`, Q=ℤ_S étale; `Pic/(ℤ/2)≅ℤ¹⁰`; `Q(s̄)=Pic(X_s̄)/Pic^τ(X_s̄)` since torsors over s̄ are trivial | Holds; algebraicity uncited, C01 |
| Quotient: flat, unramified ⇒ étale | `Pic→Q` a `Pic^τ`-torsor | Q flat and lfp (fppf-local on the source); fibres G/H with H open, discrete | Holds; none |
| Check 1 | genus g; g=0 | dim Pic=g, h¹=g, h²=0; P¹: Pic=ℤ, Pic⁰=0, quotient ℤ | True; none |
| Check 2 | K3 over `ℂ[ε]`, L not extending | dim Pic=0≠0−1; local ring R with R/εR=ℂ, no `ℂ[ε]`-point ⇒ R=ℂ; `Tor₁(ℂ,ℂ)≠0` | True; none |
| Check 3 | α₂-Enriques, characteristic 2 | dim Pic=0=1−1; `Pic^τ=α₂=Spec k[t]/(t²)` nonreduced | True; none |
| Statement vs source | EHS12 Proposition 4.2 (EHS12 lines 1369–1398) | source: smooth proper, h²=h¹−b₁/2 ⇒ Pic flat; f projective ⇒ quotient locally constant, via open `Pic^τ` | Matches with openness assumed; none |
| Dependencies sentence (9477) | against the *Needs:* line | SSF §4.4, DDPA §§1.10, 2.5, 3.3, AdicSpacesPartIII R2.10: the same five | True; none |
| Consumers sentence (10235) | Enriques at this head | §2.3 (lines 621, 623, 631) and §8.2 (1754, 1756) cite §7.10.3 for flatness and the quotient | True; none |
| Supplier-contract sentence (10423) | DDPA and AdicSpacesPartIII on `main` | three sections and the labelled criterion exist with the stated subjects | True; none |
| Reference line (10455) | EHS12 text | footer "Version: 7, Date: Febr 25, 2018"; Proposition 4.2 on printed pp. 31–32 | True; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §4.4 | yes, on `main` | yes: versality, hulls, Schlessinger | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §2.5 | yes, on `main` (this pull request adds only its §1.17) | yes: hull `Λ[[X₁..X_d]]/(f₁..f_r)`, d=dim T_F, r≤dim V for a complete socle obstruction space; Λ any complete Noetherian local ring | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §3.3 | yes | yes: for finite N flat over A, a fibre nonzerodivisor lifts and the quotient is A-flat | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §1.10 | yes | yes: faithfully flat local `R→R′`, R′ complete Noetherian, `m_R R′=m_R′`, any residue extension | |
| §7.10.3 | AdicSpacesPartIII R2.10 (*adic-local-flatness-criterion*) | yes, under the R2.10 heading | yes: flatness from flatness modulo Iⁿ; Noetherian local case stated | |
| §7.10.3 | §§7.6.1–7.6.1a (this roadmap) | yes | yes: `relativePicardSheaf`, `relativePicardBaseChange`, `sectionPicardSplit` | C03 |
| §7.10.3 | §7.3 (this roadmap) | yes | yes: `picard_infinitesimal_lifting`, obstruction in `H²(X₀,O)⊗I` for kernels killed by the maximal ideal, torsor under `H¹⊗I`, spaces included | |
| §7.10.3 | §7.9 (this roadmap) | yes | yes for quasi-separated group spaces | C02 |
| Layer 7 Dependencies (9477) | the same supplier sections | yes | as above | |
| Supplier contracts (10423) | DDPA §§1.10, 2.5, 3.3; AdicSpacesPartIII R2.10 | yes | as above | |

- **Changed passages:** §7.10.3 (lines 9457–9469), the sentences appended at lines 9477, 10235 and 10423, and the reference at 10455. `Suggested.lean` is unchanged since `e63e000`. No added line carries hidden text, an HTML comment or a link title.
- **Seeded sample and locators:** none of the fifteen sampled targets lies in a changed or affected passage; two of them (§7.3 and §7.6.1) are cited by the new unit and were read for what it uses. The README flags no locator as unverified. One source locator checked against the text: EHS12, Proposition 4.2 and proof, printed pp. 31–32.
- **Library at the pins:** `AlgebraicGeometry.Scheme.Pullback` is a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N02). No library declaration is named by the change.
- **Cross-roadmap citations resolved (on `main`, equal to this head for these sections):** SchemeAndStackFoundations §§1.17, 4.4; DeformationAndDerivedPatchingAlgebra §§1.10, 2.3–2.5, 3.3 and its Conventions; AdicSpacesPartIII *adic-local-flatness-criterion*; ComplexComparisonPartII `picardTorsionComponent`; EnriquesSurfacesAndIntegralNonexistence §§2.3, 8.2 and its supplier list at this head.
- **Automatic checks and elaboration:** every automatic check passed; the one note is on `import Mathlib`, a matter of form. The dependency check prints `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`, with no UPWARD or CYCLE line; DeformationAndDerivedPatchingAlgebra, the new supplier, does not name this roadmap. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base no heading is removed and one is added (§7.10.3, after §7.10.2, the layer's last unit); all 9 layers keep their ids and titles; old lines change only by a sentence at their end inside the roadmap's lists. The new unit carries no record line and states no gap. It is not a headline and needs algebraic spaces beyond the pins, so nothing is owed in `Suggested.lean`.
- **Pull request text:** the description's table row, its paragraph "§7.10.3 against its source", its list of roadmaps cited for the first time and its note on the other pull request's §7.10.3 agree with this head.
- **Downstream use:** EnriquesSurfacesAndIntegralNonexistence §2.3 (Picard flatness of an Enriques family, then the étale quotient Num), 6 clauses: smooth proper family → its §§2.1–2.2; universal functions and Pic algebraic, quasi-separated, lfp → ComplexComparisonPartII C3.2d.2; `dim Pic = h¹ − h²` → its §0.2 (finite `Pic^τ`, so dim Pic=0) with its §0.3 (h¹=h²); the consumer's sentence still phrases this through b₁, which is its own folder's text; flatness → §7.10.3; openness of `Pic^τ` → its §2.3 (EHS12 Corollary 4.3); algebraicity of the quotient → SchemeAndStackFoundations §1.17 (C01).

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero, ComplexComparisonPartII and DeformationAndDerivedPatchingAlgebra on `main`; none states Picard flatness under a dimension condition. Shared objects: the bound on the relations of a hull, owned by DeformationAndDerivedPatchingAlgebra §2.5 and cited; the relative `Pic^τ`, owned by ComplexComparisonPartII (`picardTorsionComponent`) for locally projective families and only recalled here as a subfunctor. Another open pull request adds a different §7.10.3 to this layer (N01); none drops an id this roadmap cites.

Source independence: changed passages only. 8 passages (the statement, four sentences of the route and the three Checks) compared with 1 source, EHS12 Proposition 4.2 and its proof (EHS12 lines 1369–1398); nothing shared beyond what the mathematics forces (longest common run under eight words), and the route differs from the source's after its first step. Largest share of the change's locators: EHS12, 1 of 1. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
