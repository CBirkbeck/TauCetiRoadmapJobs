# Review of NicholsObstructionsAndIntegralReduction (pull request #6835 at 613631e)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings (P2). The integral-order target 3.1 asks for a number-field model of the centralizer representation, which does not exist over a general characteristic-zero field (Q₈ over the function field of the conic x²+y²+1=0); Layer 0 plans the tensor algebra T(V) and the Nichols algebra B(V) again although CoalgebraFiltrationsAndChevalley §3.1 owns them for arbitrary Yetter–Drinfeld modules; and 1.2–1.3 rest the Radford splitting and the bosonization B(V)#kG on a supplier section that only treats abelian bicharacter gradings. There are seven small corrections and four format notes, none blocking. One point is left to the human reviewers (the principal source is an arXiv preprint).

## R01 (P2) — 3.1 asks for a number-field model of the centralizer representation, which need not exist for a simple Yetter–Drinfeld module over a characteristic-zero field that is not algebraically closed

An implementer cannot prove the first sentence of 3.1 (line 118) as written: "For a simple finite-group YD module in characteristic zero and a selected prime p, construct a number-field model of its centralizer representation and a stable lattice over a Dedekind subring R". Take k the function field of the conic x²+y²+1=0 over ℚ, G=Q₈ and V=M(1,U) with U the two-dimensional representation. Since −1 is a sum of two squares in k, the Hamilton quaternions split over k, so U is a simple (indeed absolutely simple) kQ₈-module and V is a simple Yetter–Drinfeld module with centralizer Q₈. The conic is geometrically integral, so ℚ is algebraically closed in k and the only number field inside k is ℚ; a model of U over ℚ would be a two-dimensional ℚQ₈-module on which −1 acts by −1, and none exists (the faithful irreducible ℚQ₈-module has dimension 4). The roadmap's own consumer applies 3.1 with k of characteristic zero and "algebraically closed only for the diagonal-basis and root-order conclusions" (OddOrderNicholsSupport §3.1 and its conventions), so the gap is used. The source has the same defect (AHV Remark 6.10(a), p. 30; listed under source issues).

The smallest repair keeps the construction and adds the reduction that makes it true: state 3.1 for k algebraically closed (or containing the |G|-th roots of unity, where Brauer's theorem gives the model over a cyclotomic field inside k), and say that the general case is reached by scalar extension, using the field-extension invariance of B(V) that 0.2 already proves and the descent of absolute simplicity from 0.3. Add 0.2 to the *Needs:* line of 3.1. The Q₈ example is worth keeping as a negative-control Check.

## R02 (P2) — Layer 0 plans T(V), B(V), the canonical quotient from a pre-Nichols algebra and transport under braided equivalence, which CoalgebraFiltrationsAndChevalley §3.1 already owns for arbitrary Yetter–Drinfeld modules

Two roadmaps would each build the Nichols algebra of a Yetter–Drinfeld module, and the sibling roadmap of this pull request already cites both for it (OddOrderNicholsSupport §4.4: "CoalgebraFiltrationsAndChevalley §§1.1, 3.1, 3.3; NicholsObstructionsAndIntegralReduction §§0.1–0.2"). CoalgebraFiltrationsAndChevalley at the head of pull request #6418 (`TauCetiRoadmap/CoalgebraFiltrationsAndChevalley/README.md`, §3.1, about line 132) constructs, over any Hopf algebra with bijective antipode and any field, the braided tensor Hopf algebra T(V) with V primitive, B(V)=T(V)/I for the maximal homogeneous braided Hopf ideal, B(V)₀=k, B(V)₁=V, Prim(B(V))=V, the canonical quotient R→B(V) for a degree-one-generated R, and transport under braided equivalence; its scope paragraph (about line 180) says "§3.1 owns B(V) for arbitrary Yetter–Drinfeld modules". Here 0.1 says "Construct T(V), its graded braided Hopf structure, primitive generators, braided adjoint and antipode" (line 20) and 0.2 "Construct B(V) and prove its primitive/universal properties. A pre-Nichols algebra of V surjects onto B(V)" (line 28), and the summary (line 5) presents the arbitrary-characteristic objects as missing from every supplier. The description of this pull request already names #6418 as a supplier that merges first, so the citation costs no new dependency.

Repair: in 0.1 and 0.2 cite CoalgebraFiltrationsAndChevalley §3.1 for T(V), B(V), its primitives, the canonical quotient and braided-equivalence transport, and keep as this roadmap's targets what that section does not state: the group-graded description and M(g,ρ), the quantum symmetrizers Ω_n and the identification of the Nichols ideal with ⊕ker(Ω_n), the embedding B(U)⊆B(V) for a braided subspace, and field extension. Correct the second paragraph of the summary accordingly, and add the roadmap to the *Needs:* lines of 0.1 and 0.2.

## R03 (P2) — 1.2 and 1.3 use Radford's splitting and the bosonization B(V)#kG over a non-abelian group, and cite for them a section that states only the abelian bicharacter case

The proof route of 1.2 ("the coinvariant diagram R, with gr_J A≅R#B", line 54) needs Radford's projection theorem for an arbitrary Hopf algebra B=A(0)/J₀, and 1.3 starts from "A=B(V)#kG" (line 62) with G an arbitrary finite group. The only supplier either *Needs:* line names for this is HopfologicalAlgebra §7.3, which builds the category of G-graded vector spaces for "`G` an abelian group" with a bicharacter braiding and Nichols algebras "in the finite diagonal cases used here" (`TauCetiRoadmap/HopfologicalAlgebra/README.md`, line 629 on main). It does not state the biproduct over kG for non-abelian G, nor the splitting H≅R#K for a general projection. The owner is on main: NonsymmetricTannakaReconstruction §5.4 (line 991) constructs the left-left Yetter–Drinfeld category over any Hopf algebra K, with the braiding c(v⊗w)=v₋₁·w⊗v₀ that the conventions here use, proves that the coinvariants of a split projection form a Hopf algebra in it, that R#K is a Hopf algebra and that R#K≅H, and its abelian corollary is the HopfologicalAlgebra §7.3 case. The same section is the owner of the Yetter–Drinfeld category that 0.1 compares the group-graded description with.

Repair: add NonsymmetricTannakaReconstruction §5.4 to the *Needs:* lines of 0.1, 1.2 and 1.3 and cite it at "R#B" and at "B(V)#kG"; keep HopfologicalAlgebra §7.3 only where the diagonal case is meant.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §7.3 | yes (main, line 629) | partly | braided Hopf objects via `CategoryTheory.HopfObj`; abelian bicharacter ambient only (R03) |
| 0.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main, lines 164, 201) | yes | finite double D(H) and the comparison with the Yetter–Drinfeld model; the model itself is NonsymmetricTannakaReconstruction §5.4 |
| 1.2 | HopfologicalAlgebra §7.3 | yes | no | Radford splitting for general B is not stated there (R03) |
| 1.3 | FiniteGroupInvariants §§0.2–0.3 | yes (main, lines 137, 160) | nothing of them is used | chief series and minimal normal subgroups; 1.3 takes an arbitrary normal p-subgroup (C07) |
| Summary | DiagonalNicholsAlgebrasAndPointedGeneration (no section) | yes (pull request #6822) | not used as a supplier | named only to say it is not imported |
| Summary | HopfologicalAlgebra §7.3 | yes | partly | "supplies braided Hopf objects and bosonization": bosonization only in the bicharacter case (R03) |

## C01 — The source lines cite TeX labels, which a reader of the arXiv or published text cannot find

Every "Source:" line gives labels of the TeX source (`pro:A`, `lem:filtered`, `thm:big`, `theo.cartan`, …). They are printed nowhere in the PDFs, so the locators cannot be followed. By content, in AHV v1: `lem:filtered` is Lemma 3.3; `pro:A`, `eq:prop-A-isom`, `eq:J^2` are Proposition 3.2, (3.2), (3.3); `rem:powers` is Example 3.1; `pro:consequence` Proposition 3.4; `cor:absolutely_irreducible` Corollary 3.5; `pro:diagtypewithcoinvariants` with `A1`–`A3` and `item:exaA`–`item:exaD` is Theorem 4.1 with (A1)–(A3) and (A)–(D); `lem:CurtisReiner69.9` Lemma 4.2; `cor:examples_abeliantype` Corollary 4.3; `pro:nonabtypewithcoinvariants` Theorem 4.4; `pro:rank2`, `cor:rank2`, `eq:rank2-b` Proposition 4.5, Corollary 4.6, (4.3); `pro:sumoftwoveryspecialYD` Proposition 4.9; the statements of 1.3 are Proposition 4.10 and Lemma 4.11; `rem:ringforrep` Remark 6.10; `subsec:orders` §6.2; `lem:orders` Lemma 6.3; the statements of 4.1 are Lemma 2.2, Proposition 2.4, Lemmas 2.7 and 2.10 and Proposition 3.6. In the other sources: HV2 `thm:big` is Theorem 2.1 and the seven examples are Examples 1.2, 1.3, 1.5, 1.7, 1.9, 1.10, 1.11; HVS `thm:main` is Theorem 2.5 and the family theorems are Theorems 2.6–2.10 with Figure 2.1; WH2 `Theo:clasi` is Theorem 5.1 with Tables 5.1–5.5; W3 `coro-cla` is Corollary 3.3; W4 `coro-cla` is Corollary 3.2; HMV `lem:specialfinite` is Lemma 3.5 (already given). Replace the labels by these numbers.

## C02 — In 2.4 the edge values "2/3 or 3/5" read as fractions, which are the wrong elements

Line 98 says "edge respectively −1, 2/3 or 3/5". The source has ζ∈{2,3}⊆𝔽₅ and ζ∈{3,5}⊆𝔽₇ (AHV Theorem 4.1 (B), (C)). Read as fractions, 2/3=4 in 𝔽₅ and 3/5=2 in 𝔽₇, neither of which is allowed (the allowed values are the primitive roots modulo p). Write "ζ∈{2,3} for p=5 and ζ∈{3,5} for p=7".

## C03 — In 1.2 the object V is used without being defined

"identify R(1)≅(J₀/J₀²)^coB⊕V/ad(J₀)(V)" (line 54): V is the space of coinvariants A(1)^{co A(0)} of the degree-one part (AHV Proposition 3.2), and ad(J₀)(V) is the span of the x₍₁₎ v S(x₍₂₎). Say so in the sentence.

## C04 — The list of finite-type families in 2.3 omits β″₃

Line 90 lists "ADE, γ_θ, β′₃, β_θ and φ₄". Figure 2.1 of HVS also has the skeleton β″₃, which has a one-point vertex (labelled p, with (3)_{−p}=0), so the exclusion of a trivial-support summand has to treat it as well. Add it to the list.

## C05 — Two *Needs:* lines attribute to Mathlib what the pinned Mathlib does not have

"Mathlib braid groups" (0.2) and "Mathlib … Coxeter/braid groups" (2.1): the pinned Mathlib has Coxeter systems but no braid group; the braid group at the pins is Tau Ceti's `BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`). "Mathlib filtered modules, associated graded" (1.1): the pinned Mathlib has filtrations (`Mathlib/RingTheory/FilteredAlgebra/Basic.lean`) but no associated graded object; it is a construction of 1.1. Name the Tau Ceti declaration and say that the associated graded is built here.

## C06 — The one statement of `Suggested.lean` is not in the README and names none of the roadmap's objects

`character_ne_neg_one_of_odd_card` is about an arbitrary finite group and field; it follows in a few lines from x^|G|=1 (`pow_card_eq_one'`) and (−1)^odd=−1, and it is used by OddOrderNicholsSupport §2.2, not by any section here. As a target it asks an implementer of this roadmap for nothing. Either mark it in its docstring as a sanity check and state it in the README where it is used, or move it to the sibling roadmap's file.

## C07 — 1.3 cites FiniteGroupInvariants §§0.2–0.3, of which its statement uses nothing

Those sections state Jordan–Hölder for chief series and the structure of minimal normal subgroups. 1.3 takes an arbitrary normal p-subgroup Γ and uses only Γ/Φ(Γ), from Mathlib's `frattini`. Drop the citation here (the minimal normal subgroup is chosen in OddOrderNicholsSupport §2.1), or say which statement of 1.3 uses it.

## N01 — The closing section narrates the state of the work

"This is a specification … not a completed proof library", "Complete independent audits … remain necessary", "No external GAP computation is a trusted proof" and "checked reflection/root certificates" describe process and verification practice, not mathematics. A scope section that says what is owned and what is left to which roadmap would read the same in a year.

## N02 — The module docstring of `Suggested.lean` does not say which headline theorems are not statable

It would help to name them (the two-summand bound of 2.2, the star obstruction of 2.4, the rigidity theorem of 2.5, the filtration theorem of 1.3, the specialization theorem of 3.2) and the missing carrier: neither pinned library has Yetter–Drinfeld modules over a group algebra or a Nichols algebra.

## N03 — No section has a Check; two would separate plausible wrong definitions

For Ω_n and the Nichols ideal: rank one with q=1 gives k[x] in characteristic zero and k[x]/(xᵖ) in characteristic p, and q=−1 gives k[x]/(x²). For 3.2: rank one with q=i over ℤ[i] and 𝔪=(1+i) has B(V) of dimension 4, residue pre-Nichols algebra 𝔽₂[x]/(x⁴) and residue Nichols algebra 𝔽₂[x]/(x²), so the surjection is not injective.

## N04 — The references give arXiv identifiers only

The published versions are: Heckenberger–Vendramin, J. Eur. Math. Soc. 19 (2017), 1977–2017 and 299–356; Wang–Heckenberger, SIGMA 11 (2015), 011; Wang, Israel J. Math. 218 (2017), 1–26; Wang, J. Algebra 559 (2020), 547–579; Heckenberger–Meir–Vendramin, Adv. Math. 444 (2024), 109637.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 M(g,ρ), dimension | G=S₃, g=(12), ρ=sgn; G trivial | \|X\|·dim ρ = 3·1 = 3, basis v, εv, ε²v; trivial G gives dim ρ | agrees with AHV §2.2 | cite owners (R02, R03) |
| 0.2 Ω_n and ker | rank one, q=1, q=−1 | Ω_n=n!·id: kernel 0 in char 0, all of degree p in char p; Ω₂=1+c=0 for q=−1 | k[x], k[x]/(xᵖ), k[x]/(x²) | Check offered (N03) |
| 0.3 absolute simplicity | C₃ over ℚ | the 2-dimensional simple module has length 2 over ℚ(ζ₃) | simple, not absolutely simple | none |
| 1.1 filtered bound | AHV Lemma 3.3; trivial flag | dim B(gr V) ≤ dim B(V), equality for d=1 | matches source direction | none |
| 1.2 J-adic filtration | A=kC_p, J₀ augmentation, char p and char ≠ p | char p: gr=k[x]/(xᵖ), dim p=\|C_p\|, R(1)=J₀/J₀² of dim 1; char ≠ p: J₀²=J₀, ∩Jⁱ=J₀≠0 | separated only in the nilpotent case, as stated | define V (C03); cite §5.4 (R03) |
| 1.3 Frattini isomorphism | Γ=C_p; Γ=C₄, p=2 | dim J/J² = 1 = dim k⊗Γ/Φ in both (x²−1=(x−1)² in char 2) | agrees with AHV Lemma 4.11(d) | R03, C07 |
| 2.1 rank-one height | q=1, char p | Ω_p = p! = 0, height p | as stated | C05 |
| 2.2 trivial support forces char 2 | HV2 Examples 1.10, 1.11 with z=e | 1.10 first branch: σ(g)=1, (3)_{−1}=1≠0, impossible; char-2 branch remains; 1.11: σ(e)=−1 forces −1=1 | char 2 in every characteristic | none |
| 2.2 absolute simplicity | two factors on a class with \|X\|≥3 | min(dim) ≥ 3 > 2 | contradicts the bound | none |
| 2.3 trivial-support vertex | HVS Figure 2.1 (page image) | one-point labels: −1 with char ≠ 2 (γ_θ, φ₄); p with (3)_{−p}=0 (β′₃, β″₃), p=1 gives 1≠0 | label 1 never occurs | add β″₃ (C04) |
| 2.4 star obstruction | (A3) on (B), (D); p=2 rank two; "2/3" | t−2∈𝔽₅[t]; (t−ζ)(t−ζ⁻¹)=t²+t+1∈𝔽₂[t]; 𝔽₂∖{0,1}=∅; 2/3=4 in 𝔽₅, 3/5=2 in 𝔽₇ | four cases as in AHV Theorem 4.1 | C02 |
| 2.5 rigidity | p=3, G=C₂, X₀=sgn and sgn⊕sgn, Y of degree h, h↦−1 | sgn: case (A), finite, X₀ simple; sgn⊕sgn: rank 3, p=3, no case | consistent with AHV Proposition 4.9 | none |
| 3.1 orders | Q₈ over the function field of x²+y²+1=0 | only number field in k is ℚ; no 2-dimensional ℚQ₈-module with −1↦−1 | no number-field model | R01 |
| 3.2 specialization | q=i, R=ℤ[i], 𝔪=(1+i) | dim B(V)=4; residue pre-Nichols dim 4; B(V_F)=𝔽₂[x]/(x²), dim 2 | surjection, not injective, as stated | Check offered (N03) |
| 4.1 pushed module | C₄, N=⟨g²⟩, V=V_g⊕V_{g³} | (π_*V)_{gN}=V_g⊕V_{g³}, dimension 2, fibre of size 2 | fibres retained unless pieces are 1-dimensional | none |
| `character_ne_neg_one_of_odd_card` | C₃ over 𝔽₇; C₂; char 2 | values {1,2,4}, −1=6 not attained; sgn(g)=−1 for C₂; −1=1=χ(1) in char 2 | both hypotheses needed; `simp`, `aesop` do not close it | C06 |

- Source locators checked against the text: 27 (AHV Lemmas 2.2, 2.3, 2.7, 2.10, Propositions 2.4, 3.2, 3.4, 3.6, 4.5, 4.9, 4.10, Corollaries 3.5, 4.3, 4.6, Lemmas 3.3, 4.2, 4.11, 6.3, Theorems 4.1, 4.4, Remarks 6.2, 6.10; HV2 Theorem 2.1 and Examples 1.10–1.11; HVS Theorem 2.5 and Figure 2.1; WH2 Theorem 5.1; W3 Corollary 3.3; W4 Corollary 3.2; HMV Definition 3.1 and Lemma 3.5).
- Library declarations opened at the pin: `pow_card_eq_one'` and `orderOf_dvd_natCard` (`Mathlib/GroupTheory/OrderOfElement.lean`, lines 1212, 1190), `CategoryTheory.HopfObj` (`Mathlib/CategoryTheory/Monoidal/Hopf_.lean`, line 38), `frattini` (`Mathlib/GroupTheory/Frattini.lean`), `BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`, line 115); no Nichols algebra or Yetter–Drinfeld module declaration in either library.
- Cross-roadmap citations resolved: 6 (table above), plus CoalgebraFiltrationsAndChevalley §§3.1–3.2 at #6418, NonsymmetricTannakaReconstruction §5.4 on main, DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–1.4 at #6822.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: `sorry` the only warning. `#check`-level comparison of the one signature with its docstring: no binder lost.
- No change outside the two roadmap folders of the pull request.

Downstream use: (AHV Theorem 5.1 input) "char k=p, Γ⊴G a normal p-subgroup, B(V) finite ⇒ B(k⊗Γ/Φ(Γ) ⊕ V/ad J_Γ(V)) finite over k(G/Γ)", 7 clauses: YD module over kG → 0.1 (model: NonsymmetricTannakaReconstruction §5.4, uncited, R03); B(V) → 0.2 (owner CoalgebraFiltrationsAndChevalley §3.1, R02); B(V)#kG → no cited provider (R03); J and gr_J → 1.2; R(1) → 1.2; Frattini isomorphism → 1.3; pre-Nichols surjection → 0.2.

Downstream use: (AHV Lemma 6.3 with Remark 6.10) "char 0, V simple with B(V) finite, p prime ⇒ a residue field F of characteristic p and V_F over FG with the same support and B(V_F) finite", 5 clauses: order V_R → 3.1 (fails without a hypothesis on k, R01); maximal ideal over p → 3.1; support and ranks → 3.1; pre-Nichols residue algebra → 3.2; finiteness → 3.2. Neither is statable in Lean at the pins (no Nichols algebra carrier).

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, CoalgebraFiltrationsAndChevalley, ReducedYetterDrinfeldPrimeRibbonCategories, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, QuantumEnvelopingAlgebras; T(V) and B(V): CoalgebraFiltrationsAndChevalley §3.1 (R02); Yetter–Drinfeld category and bosonization: NonsymmetricTannakaReconstruction §5.4 (R03); Weyl groupoid of a bicharacter in characteristic zero: DiagonalNicholsAlgebrasAndPointedGeneration §1.1, while the Cartan graphs of tuples in arbitrary characteristic stay here; integral orders and specialization: here (ArithmeticNicholsRigidity cites §3.1 of this roadmap).

Source independence: 27 passages compared with 7 sources, none shared; largest share AHV, about 36 of about 68 locators; contents compared with AHV: independent (Layer 1 draws on AHV §§3.2, 3.4 and 4.2, Layer 4 on §2.3, out of the source's order).

Research link: The targets are the inputs of Andruskiewitsch–Heckenberger–Vendramin (2024), Theorems 5.1, 6.12 and 6.18 (Nichols algebras over solvable and odd-order groups), resting on Heckenberger–Vendramin (2017) and Heckenberger–Meir–Vendramin (2024); from the sources read and the README's summary.

Scope: mainstream mathematics — Heckenberger–Vendramin, J. Eur. Math. Soc. 19 (2017), two papers; Wang–Heckenberger, SIGMA 11 (2015); Wang, Israel J. Math. 218 (2017) and J. Algebra 559 (2020); Heckenberger–Meir–Vendramin, Adv. Math. 444 (2024); venues from AHV's bibliography, SIGMA from the article's header; AHV itself is an arXiv preprint.

## Not verifiable

- The TeX labels themselves: the texts read are the arXiv PDFs, which do not print them; each was matched by content (C01). `pro:psistar`, `cor:phcenter`, `lem:intersection`, `lem:easylowerstar`, `cor:gamma_2`, `lem:quotient_JGamma`, `rem:realization` and the WH2 labels `theo:cqid`, `theo.cartan` could be matched to a subject but not to a label.
- The individual rows of the tables of WH2, W3 and W4 that AHV Theorem 4.1 relies on, and the proof of HV2 Theorem 2.1, were not re-derived; the theorems were read at their statements.
- The counts in the description ("26 targets, 90 direct edges, 71 original labels") were not recomputed.

## Source issues

- **Error** in AHV at Remark 6.10(a), p. 30: the source says every finite-dimensional simple kG-module in characteristic zero has an orbit basis spanning a form over a number field inside k; it should assume k algebraically closed (or containing a splitting cyclotomic field), or extend scalars first; affects the proof.
- **Gap** in AHV at Proposition 4.9, Step 1 of the proof, p. 21: the source says the squared braiding moves every v⊗w because there are no invariants; it should say some support element moves each simple summand of X, which suffices since every summand of Y has full support; affects the proof.
- **Misprint** in AHV at Theorem 4.1, proof, rank three with p>2, p. 18: the source says Corollary 3.3 and Tables 2 and 3 of reference [35]; it should be reference [33], the rank-three paper, which has that corollary and those tables; affects nothing.
- **Misprint** in AHV at Remark 2.23(ii), p. 13: the source says X is the class of transpositions again; it should be the class of 4-cycles, as the centralizer ℤ×C₄ and Lemma 6.8 show; affects nothing.
- **Misprint** in AHV at Theorem 6.18, proof, p. 33: the source says W is the sum of V_G over g in Y; it should be the sum of the homogeneous components V_g; affects nothing.

## For the human reviewers

- The source carrying the statements of 1.3, 2.5, 3.1 and 4.1 is AHV, read as arXiv:2411.02304v1 (4 November 2024), a preprint; the results it builds on are in refereed journals (see the Scope line).
- The README states (line 146) that independent audits of the cited rank-two, skeleton and positive-characteristic classification proofs "remain necessary"; those classifications were read here at their statements only.
