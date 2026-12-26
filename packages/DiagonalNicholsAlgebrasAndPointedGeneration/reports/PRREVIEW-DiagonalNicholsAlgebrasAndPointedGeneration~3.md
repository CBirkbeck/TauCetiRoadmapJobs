# Review of DiagonalNicholsAlgebrasAndPointedGeneration (pull request #6822 at 78b423a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier blocking finding is repaired: both Cartan comparisons now carry the supplier's genericity hypotheses, and the new guard of relation (57), which goes beyond what the source defines, was confirmed by direct computation in the Nichols algebra at orders 2, 4 and 6. There are two small corrections and one format note, none blocking. Nothing beyond the final approval is left for a human to decide.

## C01 — The preprint locator for the Lusztig maps points at the local-nilpotence lemma

A reader who opens arXiv:0710.4521v2 at the place the References give ("Lemma 6.5 and Theorem 6.11", `TauCetiRoadmap/DiagonalNicholsAlgebrasAndPointedGeneration/README.md`, lines 512–514) finds, at Lemma 6.5, that two endomorphisms are locally nilpotent, not the operators. In v2 the maps `T_p`, `T_p⁻` are introduced in Lemma 6.6 (Hec10 line 1684) and Theorem 6.11 uses "as in Lemma 6.6" (Hec10 line 1874); Lemma 6.5 (Hec10 line 1671) is the nilpotence statement. So the published pair "Lemma 6.5, Theorem 6.12" that Angiono's Theorem 2.9 quotes corresponds to v2's Lemma 6.6 and Theorem 6.11. Write "arXiv:0710.4521v2, Lemma 6.6 and Theorem 6.11"; the sentence on the two numberings then reads correctly.

## C02 — The description calls all six admitted declarations roadmap targets

The description says of `Suggested.lean`: "the coordinate declarations are sanity checks and its six `sorry` declarations are roadmap targets". At this head one of the six is the headline (`pointed_generation`); the other five are the sanity checks the module docstring and §0.2 (README lines 101–107) say are not headlines, and each closes with one tactic. The sentence that would be right: "one admitted declaration is the pointed-generation headline; the other five are the sanity checks".

## N01 — Section signs in the supplier contracts

Under `## Exact supplier contracts`, "HopfologicalAlgebra 7.3", "NonsymmetricTannakaReconstruction 5.4" and "HopfBraidingAndDoubles 3.1" (README lines 471, 480, 482) are written without `§`, unlike every other citation in the text.

## Verified sound

Earlier findings and corrections (review at 643919a), checked against this head first:

| earlier remark | passage at this head | disposition |
| --- | --- | --- |
| R01, Cartan braid comparison lacked genericity | §1.4, lines 188–200: "with q≠0 and [n]_(q_i)!≠0 for every i and n≥1, exactly as in QuantumEnvelopingAlgebras §§0.2 and 2.1"; Needs line 207–208 cites §§0.1–0.2, 1.0, 2.1; §0.2 lines 91–99 likewise | repaired; see rows 1.4 below |
| C01, authors of arXiv:2411.02304 | lines 517–519: "N. Andruskiewitsch, I. Heckenberger and L. Vendramin" | repaired; title page read (AHV24 line 8) |
| C02, core key | `metadata.toml`: `topic = "math.QA"`, `core = true` | repaired |
| C03, three locators | lines 311–312 "printed pages 16–17"; line 416 "Theorem 3.1, equation (44)"; line 504 "Theorems 16 and 19" | repaired; each opened |
| Question, primed root sets in (57) | lines 232–237 and 282–291: explicit guard `G_2∪G_4∪G_6`, order-3 boundary reduced to (41) | answered; computed below |

Adversarial table. "Zero in B(V)" was decided by the criterion that a homogeneous element of the tensor algebra lies in the Nichols ideal exactly when all its iterated skew derivatives vanish; the routine was validated on the A₂ Serre relation (zero) and on `x_12` (nonzero).

| statement | instances tried | value on one side | value on the other | result |
| --- | --- | --- | --- | --- |
| 0.1 lattice bicharacter | q_12=2, q_21=3, q_ii=1; α=−e₁ | χ(e₁+e₂,e₁)=3, χ(e₁,e₁+e₂)=2, χ(−e₁,e₂)=1/2 | products 1·3, 1·2; inverse of 2 | agrees; transposed convention excluded |
| 0.2 Cartan comparison hypotheses | supplier §0.2 at q=±1, q=i, q=2 | [r]_q=0 by field convention at ±1; [2]_i=0; [3]_2=21/4 | README: "[n]_(q_i)!≠0 for every n≥1" | excludes exactly roots of unity, as supplier states |
| 0.3 definition of m_ij | q_ii=1,q̃=1; q_ii=−1,q̃=−1; q_ii=q_i², q̃=q_i^(2A_ij), q_i generic | n=0 gives 0; n=1 gives (2)_(−1)=0; first zero at n=−A_ij | m=0; m=1; m=−A_ij | agrees with Ang11 Section 2 |
| 1.1 reflections | A₂, s₁ twice | α₂↦α₁+α₂↦α₂ | identity | involution |
| 1.2 Hilbert series | one root of order 3; q=1; rank 0 | 1+t+t²; Σtⁿ; 1 | dim 3; ∞; 1 | finite roots ≠ finite dimension, as Conventions say |
| 1.3 classification locators | Hec04 Thm 4/Fig. 1; Hec05 Thm 12/Table 2; Hec06 Thms 16, 19 | rank 2; rank 3; rank 4; rank >4, all char 0 | README lines 500–504 | agree |
| 1.4 m_ij=−A_ij under genericity | q_i not a root of unity | (n+1)_(q_i²)≠0 for all n; 1−q_i^(2n+2A_ij)=0 iff n=−A_ij | −A_ij | true (for every symmetrizable A) |
| 1.4 Check, A₂ at q=−1 | q_11=q_22=1, q_12=q_21=−1 | q̃_12=1, m_12=0; `x_12` is zero in B(V), `x_1²` is not (computed) | −A_12=1; q−q⁻¹=0 | Check true; negative control works |
| 1.4 Check, B₂ at q=i | d=(1,2), A_12=−2, A_21=−1 | d₁A_12=−2=d₂A_21; [2]_i=i+i⁻¹=0 | supplier §0.2 Check: q=i excluded | Check true |
| 1.4 Cartan vertex | A₂, q of order 5, q_ii=q², q̃=q⁻² | q_pp^(m_pj) q̃_pj=q²·q⁻²=1 | Ang11 Definition 2.6 | agrees |
| 2.1 relations (40)–(68) | all 29 rows against Ang11 Theorem 3.1, printed pp.14–16 | guards and formulas as printed, with comma in (50) and braided inner bracket in (67) | README table | agree; added denominator guards in (52), (63), (68) are automatic or explicit |
| 2.1 relation (44) | super example of §4.2, q of order 5; same shape with q=1.3; q̃_23 changed to q² | zero in B(V); zero; nonzero | guard holds; holds; fails | relation holds on its guard and fails off it |
| 2.1 relation (57), guard `G_2∪G_4∪G_6` | q=−1, i, e^(2πi/6), each with q_ll∈{−1, q⁻³, 2} | zero in B(V) in all nine cases; `x_ijkl`≠0 | README asserts vanishing | true, including the order-2 branch the source does not state |
| 2.1 relation (57), order-3 boundary | q=e^(2πi/3); q=1 | q̃_lk=q³=1, m_kl=0, q_kk=−1 so (41) applies; `x_ijkl`=0 (computed) | README lines 282–287 | true |
| 2.1 relation (57), negative control | q=1.7; orders 8, 12 | nonzero in B(V) | guard fails | guard is needed (it also vanishes at order 5 with q_ll=−1, outside the guard: no statement affected) |
| 2.2 intermediate quotient | Ang11 after Thm 3.1: all relations but (40), plus Serre where q_ii^(a_ij)=q̃_ij=q_ii | for a Cartan vertex of order m+1: q̃=q_ii^(−m)=q_ii | README lines 305–308 | consistent; Prop. 3.3 gives biideal and projection |
| 2.3 finite pieces | rank one q=−1 | dim T(V)_d=1 | quotient dimension 2 | no procedure asked |
| 3.1 minimal kernel element | k[x]→k[x]/(x²), q=−1; x³ | Δ(x²) has mixed coefficient 1+q=0; x³ has x²⊗x+x⊗x² | primitive; not primitive | minimality essential, as stated |
| 3.1 exponent in Lemma 4.12(v) | degree 5α_i+4α_j | χ=q_ii²⁵q_ij²⁰q_ji²⁰q_jj¹⁶ | source prints q_ij¹² (Ang11 line 3021) | README right; items (iii), (vi) of the lemma recomputed: 16,12,12,9 and 49,21,21,9 agree |
| 3.2 rigidity | Ang11 Thm 4.13: Γ finite abelian, S(0)=k, generated by S(0)⊕S(1), finite-dimensional | exterior algebra q=−1: dims 2=2 | S≅B(V) | hypotheses equal |
| 3.2 remaining powers | root height N | χ(Nα,Nα)=q_α^(N²)=1 | polynomial subalgebra in char 0 | contradiction as in source |
| 3.3 generation | k[C₂]; k[S₃] | adjoin of grouplikes has dim 2; (12)(23)≠(23)(12) | dim H=2; abelian hypothesis fails | holds; non-abelian case excluded by hypothesis |
| 4.1 quantum linear space | N=(2,3), q̃_12=1 | 6 ordered monomials | 2·3 | agrees |
| 4.2 A₂ at odd N | N=3, 5 | ord(q²)=N; three roots | N³=27, 125 | agrees |
| 4.2 rank-three example | q of order 5 | self-braidings q, −1, q⁻¹, −1, −1, −1 | heights 5,2,5,2,2,2; 400 | agrees |
| 4.2 omitting (44) | degree α₁+2α₂+α₃ | quotient by Serre and powers: 12−7=5 | B(V): 4 PBW monomials | 5≠4: comparison fails, as stated |
| 4.3 char p | 𝔽_p, trivial braiding | mixed binomials of Δ(xᵖ) vanish | dim p, x primitive | char-0 argument does not extend |
| 4.3 two liftings | ℤ/4, χ(g)=−1 | x² is (g²,1)-skew primitive, g²≠1, χ²=1 | 1−g² likewise | μ=1 admissible; both of dimension 8 |
| Lean `pointed_generation` | elaborated; `simp` probe | goal remains | — | genuine headline; binders k, H, alg. closed, char 0, finite-dimensional, pointed, abelian all present |
| Lean five sanity theorems | one tactic each on a copy | all close (`simp` with the definition; `mul_geom_sum`) | marked as sanity checks in docstring and §0.2 | no remark |

Cross-roadmap citations, resolved at main except CoalgebraFiltrationsAndChevalley, read at the head of the open pull request that adds it:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | TauCetiRoadmap.HopfologicalAlgebra §7.3 | main | yes | bicharacter-braided graded ambient |
| 0.1 | TauCetiRoadmap.NonsymmetricTannakaReconstruction §5.4 | main | yes | left-left Yetter–Drinfeld category |
| 0.1 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §3.1 | open pull request | yes | T(V), B(V) |
| 0.2 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §3.1 | open pull request | yes | Nichols quotient |
| 0.2 | TauCetiRoadmap.QuantumEnvelopingAlgebras §§0.1–0.2, 1.0 | main | yes | datum with d_i a_ij symmetric; genericity; `f`, form, skew derivatives, generator norms |
| 0.2 | TauCetiRoadmap.NonsymmetricTannakaReconstruction §5.4 | main | yes | braided ambient |
| 0.3 | TauCetiRoadmap.HopfBraidingAndDoubles §3.1 | main | yes | finite double, cross relation |
| 1.4 | TauCetiRoadmap.QuantumEnvelopingAlgebras §§0.1–0.2, 1.0, 2.1 | main | yes | §2.1 fixes T_i for q≠0 generic, with divided powers |
| 3.2 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §3.1 | open pull request | yes | canonical quotient R→B(V) |
| 3.2 | TauCetiRoadmap.NonsymmetricTannakaReconstruction §5.4 | main | yes | Yetter–Drinfeld realization |
| 3.3 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3 | open pull request | yes | pointedness, diagram, Prim(R)=R₁, filtered generation |
| 4.1 | TauCetiRoadmap.HopfologicalAlgebra §7.3 | main | yes | k[d]/(d^N), Taft |
| 4.1 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §3.2 | open pull request | yes | bosonization |
| 4.3 | TauCetiRoadmap.CoalgebraFiltrationsAndChevalley §3.3 | open pull request | yes | characteristic-p Check |

Downstream use: finite-root presentation (Summary, §2.2), 5 clauses: diagonal V → §0.1; finite root system → §1.1; Nichols quotient → CoalgebraFiltrationsAndChevalley §3.1; relation ideal → §2.1; graded Hopf comparison → §2.2. Not statable at the pins (no Yetter–Drinfeld or Nichols carrier in the pinned libraries; searched both); the module docstring says so.

Downstream use: pre-Nichols rigidity (Summary, §3.2), 6 clauses: finite abelian Γ → §3.2; field → Conventions; category → NonsymmetricTannakaReconstruction §5.4; S₀=k, generated by S₁ → §3.2; finite dimension → §3.2; isomorphism to B(V) → CoalgebraFiltrationsAndChevalley §3.1 with §§2.1–2.2, 3.1. Named in the docstring as not statable.

Downstream use: pointed generation (Summary, §3.3), 7 clauses: field → Lean binders; finite-dimensional Hopf algebra → Mathlib `HopfAlgebra`, `FiniteDimensional`; pointed → `IsPointedCoalgebra` on `TauCeti.Subcoalgebra` atoms; abelian grouplikes → `hab`; skew primitives → `Coalgebra.IsSkewPrimitiveElem`; route → CoalgebraFiltrationsAndChevalley §§3.1–3.3 and §§3.2–3.3; conclusion → `Algebra.adjoin … = ⊤`. Stated in `Suggested.lean`.

- Source locators checked against the text: Ang11 Theorem 3.1 with all 29 equations, the definition after it, Lemma 3.2, Proposition 3.3, Theorems 1.13, 1.25, 2.9, Definition 2.6, Lemmas 3.18(ii), 3.25, 4.8, 4.12, Theorems 4.13, 4.15, Conjecture 1; Hec04 Theorem 4/Figure 1; Hec05 Theorem 12/Table 2; Hec06 Theorems 16 and 19; Hec10 (v2) Lemmas 6.5, 6.6, Theorem 6.11, Setting 6.12; AHV24 Theorem 1.1. All 15 sampled targets and §3.2 read.
- Library declarations opened at the pins: `TauCeti.quantumInteger` (`TauCeti/QuantumGroups/QuantumInteger/Basic.lean`), `TauCeti.Subcoalgebra` (`TauCeti/Algebra/Coalgebra/Subcoalgebra/Basic.lean`), `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`), `mul_geom_sum` (`Mathlib/Algebra/Ring/GeomSum.lean`). No pointedness predicate, Nichols or Yetter–Drinfeld carrier at either pin.
- Cross-roadmap citations resolved: 14 (table above); five suppliers opened.
- Automatic checks: dependency check `depcheck: 158 roadmaps, 821 edges, 0 problem(s)`; section check `0 finding(s)`, with CoalgebraFiltrationsAndChevalley read at its open head; no change outside the folder; no supplier gap.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; `#check @pointed_generation` on a copy shows every binder.
- Pull-request text: title and description agree with the head (new roadmap, 16 sections, one open supplier named) apart from C02.
- Duplication: the three consumers that are open pull requests (PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, ReducedYetterDrinfeldPrimeRibbonCategories) and OddOrderNicholsSupport cite this roadmap's sections and restate none; no declaration name of `Suggested.lean` occurs in another roadmap's Lean file.
- Filed text: none found.

Overlap check: read PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, NicholsObstructionsAndIntegralReduction, CoalgebraFiltrationsAndChevalley, ReducedYetterDrinfeldPrimeRibbonCategories, HopfBraidingAndDoubles, QuantumEnvelopingAlgebras, GenericQuantumGroupTensorCategories (and OddOrderNicholsSupport, HopfologicalAlgebra, NonsymmetricTannakaReconstruction). Shared objects and owners: T(V), B(V), coradical diagram → CoalgebraFiltrationsAndChevalley §§3.1–3.3; Yetter–Drinfeld category and bosonization → NonsymmetricTannakaReconstruction §5.4; rank-one diagonal Nichols and Taft → HopfologicalAlgebra §7.3; algebra `f` and Cartan braid operators → QuantumEnvelopingAlgebras §§1.0, 2.1; finite double → HopfBraidingAndDoubles §3.1; diagonal roots, PBW, presentation, distinguished pre-Nichols algebra and abelian generation → this roadmap, cited as such by the four later roadmaps.

Source independence: 9 prose passages compared with 3 sources (Ang11, Hec10, AHV24), plus the 29 formulas, which the mathematics forces; none shared. Largest share Ang11, 29 equation locators and 8 of 16 sections; contents compared with Ang11: independent (its Sections 1–2 are merged into Layer 1 with the classification of other papers, Layers 0 and 4 have no counterpart, and presentation → rigidity → generation is forced by the Needs lines of §§2.2, 3.2, 3.3).

Research link: Angiono (2013) proves the presentation and the abelian case of the Andruskiewitsch–Schneider generation conjecture, stated in his introduction as input to the classification of pointed Hopf algebras by lifting; Heckenberger (2009) classifies the root systems used. Rests on Ang11's introduction and the README's references.

Scope: mainstream mathematics — Hopf algebras. Angiono, J. reine angew. Math. 683 (2013), and Heckenberger, Adv. Math. 220 (2009) carry the headlines; venues verified at the publishers' pages in the previous round, Heckenberger's also in Angiono's bibliography here. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The published numbering of Heckenberger's J. Algebra 323 (2010) paper (Lemma 6.5, Theorem 6.12, as Angiono quotes it): only arXiv v2 could be read legally.
- What Angiono's primed symbols in (57) denote: no definition in arXiv:1104.0268v4. The README no longer depends on it.

Automatic checks set aside as false positives: the word "catalogue" at README lines 231 and 291 names the list of relations of §2.1, not a leftover of the drafting process.

## Source issues

- **Misprint** in Ang11 at Theorem 3.1, equation (50), printed page 14: the source says the outer bracket's two arguments with no comma between them; it should be the braided commutator of the inner bracket with x_j; affects nothing.
- **Misprint** in Ang11 at Theorem 3.1, equation (67), printed page 16 (and Lemma 3.25(iv), Lemma 4.12(vi)): the source says the inner bracket without the braided subscript; it should be the braided commutator, as elsewhere; affects nothing.
- **Misprint** in Ang11 at Lemma 4.12, proof of (v), printed page 50: the source says Q₃₃ has q_ij to the power 12; it should be 20, the degree being 5α_i+4α_j; affects nothing.
- **Gap** in Ang11 at Theorem 3.1, guard of (57), printed page 15 (also Lemmas 3.18(ii), 4.8(ii)): the source says the parameter lies in a union of two primed root sets it never defines; it should define them (the proof of Lemma 4.8(ii) needs q³≠1); affects a stated result.

## For the human reviewers

- none
