# Review of PadicHodgeTheory (pull request #4629 at cd24a3c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 16 changed lines since `72435ad`. It checked the new §4.7 (Serre's openness theorem over a field with algebraically closed residue field), its three Checks and the three added list lines against §§4.4 and 4.6, ReductiveGroups Layers 2–5, the consumer AdmissiblePairsAndPadicHodgeStructures §3.3, Serre 1979 and the pinned Tau Ceti. The statement and its Checks are correct, but the proof route rests on inputs that no cited section states. The equality Lie(DG) = [𝔤,𝔤] in characteristic zero is credited to ReductiveGroups Layers 2–5, which do not state it (R01). The Lie theory of closed subgroups of G(ℚ_p) and Sen's Lie-algebra theorem are cited nowhere (R02). There are four small corrections and no format notes; nothing is left for a human to decide.

## R01 (P2) — §4.7's route needs Lie(DG) = [𝔤,𝔤] in characteristic zero, which none of the sections it cites states

The route (line 919) passes from "𝔰 contains [𝔤,𝔤]" to "𝔰 contains Lie(DG)". Without that step, the later argument on the torus and the unipotent quotient proves only 𝔰 + Lie(DG) = 𝔤, not 𝔰 = 𝔤. The *Needs:* line (line 927), the Dependencies line (line 936) and the new contract line (line 1621, "Layers 2–5 for Lie algebras, quotients, the derived group, tori and vector groups in characteristic zero") send the implementer to ReductiveGroups Layers 2–5, and those layers do not state it. They give Lie G and Ad (Layer 2), kernels, quotients and identity components (§§3.1–3.6), groups of multiplicative type and tori (§§4.2–4.3), and unipotent and solvable groups (§§5.1–5.3). The derived group appears there only as the pinned `TauCeti.CommHopfAlgCat.derivedDefiningIdeal`, iterated in §5.3's comparison of derived series. ReductiveGroups' contract for it leaves the derived group's structure theorems to Layer 6, which treats reductive groups.

At the Tau Ceti pin, `TauCeti/Algebra/AlgebraicGroup/Derived/Tangent.lean` proves only `[Lie G, Lie G] ⊆ Lie([G,G])` (`derivedSeries_le_lieIdeal_derivedDefiningIdeal`), and its module docstring says that equality is not asserted. The route needs the reverse inclusion. Serre's own sketch (Serre 1979, §1.3, p. 158) also invokes a theorem of Chevalley at this point. Two repairs would work:

- State the fact for a smooth connected affine group over a field of characteristic zero, with a source, as a supplier addition to ReductiveGroups in this pull request. It could go at the end of its Layer 3, next to the characteristic-zero §3.6, or wherever that roadmap places the derived group's structure theorems. Cite it from lines 927, 936 and 1621.
- Or state it as a sourced step of §4.7.

On line 1621, "vector groups in characteristic zero" is in none of Layers 2–5. The route uses only that U is unipotent, which Layer 5 covers, so "unipotent groups" would be accurate.

## R02 (P2) — §4.7's route uses the Lie theory of closed subgroups of G(ℚ_p) and Sen's Lie-algebra theorem, and its *Needs:* line cites no section that states them

After its first sentence, every step of the route concerns Lie algebras of compact p-adic Lie groups:

- ρ(G_K) is a p-adic Lie group whose Lie algebra 𝔰 lies in Lie G and is stable under the adjoint action;
- a compact subgroup with zero Lie algebra is finite;
- the image in a quotient has the image of 𝔰 as its Lie algebra;
- the conclusion: a closed subgroup with 𝔰 = 𝔤 is open in G(ℚ_p).

None of §4.4, §4.6 and ReductiveGroups Layers 2–5 states these. ReductiveGroups treats algebraic groups only. §4.4 (line 830) mentions only the finiteness criterion, inside its own route. §4.7 cites Sen's theorem, that 𝔰 is the smallest ℚ_p-subspace of End(V) whose C-span contains Θ, as the theorem "which §4.4 uses". But §4.4 uses it only as a sourced input of its route (Sen; Ohkubo, Theorem 3.1) and states no target for it, so an implementer of §4.7 has nothing to import.

Owners of the analytic part exist on main:

- AdelicAlgebraicGroups §4.2, the item on closed subgroups of p-adic Lie groups: Lie(C) is a subalgebra of Lie(L); equal Lie algebras give openness; zero Lie algebra gives discreteness.
- NoncommutativeAndEquivariantIwasawa §0.13a, item 1: closed subgroups of GLₙ(ℤ_p) are compact analytic, with Lie algebra the span of logarithms, and the construction is functorial.
- ReductiveGroupsPartII §RG2.0.2: analytic charts on G(K) in characteristic zero, with tangent space Lie G.

Cite them in §4.7's *Needs:* line, in line 936 and in the supplier contracts. NoncommutativeAndEquivariantIwasawa and ReductiveGroupsPartII are already suppliers. AdelicAlgebraicGroups is on main and cites nothing of this roadmap. Also give Sen's theorem an owner, either as the first stated step of §4.7 or as a section of its own at the end of Layer 4, with the locators §4.4 already gives. PadicHodgeTheoryPartII, ModularityAndLanglandsExtensionsPartII and ShortGRH/GaloisRepresentationsOfUnitaryEigenforms already cite §4.4 for that theorem.

## C01 — The second Check of §4.7 shows that the residue-field hypothesis cannot be dropped, not that the residue field must be algebraically closed

The Check (line 924) ends "so the residue field must be algebraically closed". Read literally, that claims necessity, which fails. Fix a prime ℓ ≠ p, let k be the union of the 𝔽_{p^m} with m prime to ℓ (so that G_k ≅ ℤ_ℓ), and let K be the completion of the corresponding unramified extension of ℚ_p. For every Hodge–Tate V, the inertia image is open in the ℚ_p-points of its own Zariski closure, by §4.7 over the completed maximal unramified extension. It has finite index in ρ(G_K), because a quotient of ℤ_ℓ that is a compact p-adic Lie group is finite. Hence ρ(G_K) is open in G(ℚ_p). Ending the Check with "so the hypothesis on the residue field cannot be dropped" would be exact.

## C02 — §4.7 gives no source, though the theorem is Serre 1979, §1.3, Théorème 1, p. 158

Serre states it for K complete, discretely valued, of characteristic zero, with algebraically closed residue field (§1.1, p. 156): exactly §4.7's hypotheses. He attributes it to Sen 1973 and to his own 1967–68 course. PadicHodgeTheoryPartII's request to this roadmap for the same statement gives this locator. Adding "(Serre 1979, §1.3, Théorème 1, p. 158)" after the statement, with a reference entry, would let a reader check the statement and its name. Since PadicHodgeTheoryPartII also uses the theorem, the consumers paragraph could name it beside AdmissiblePairsAndPadicHodgeStructures.

## C03 — In §4.7's route, the trivial action of Ad(G) on 𝔤/𝔰 does not follow from 𝔰 being an ideal

Line 919 says "so 𝔰 is an ideal of 𝔤 and Ad(G) acts trivially on 𝔤/𝔰". For 𝔰 = 0 in 𝔰𝔩₂ the first clause holds and the second fails. The missing step:

- ρ(G_K) acts on 𝔤/𝔰 with zero differential, since ad(𝔰) kills 𝔤/𝔰, so it acts through a finite quotient;
- the image of G in GL(𝔤/𝔰) is the Zariski closure of that finite image, so it is finite;
- G is connected, so that image is trivial.

One clause would close the gap.

## C04 — Two open pull requests conflict with this one in this README, and the description gives no merge order

- #3027 rewrites the Layer 4 Dependencies paragraph (line 935), directly below which this change adds line 936.
- #6292 appends a sentence to the "From ReductiveGroups" paragraph (line 1620), directly below which this change adds line 1621. It also adds a §3.8 to Layer 3.

Neither touches §4.7 or adds an id that this change adds, so the contents do not clash. One of the branches has to be rebased on the other. Saying in the description which merges first would settle it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.7 openness | V = 0; K = ℚ̆_p, V = ℚ_p(1); quadratic K(√p)/K, p = 2 included | G = 1, image {1}; G = 𝔾_m, image ℤ_p^× open; G = μ₂, image {±1} = G(ℚ_p) | true; matches Serre 1979 §1.1 p. 156 and Thm 1 p. 158 | C02 (locator) |
| Route: reduction to G° | ρ⁻¹(G°(ℚ_p)) of finite index | finite extension has the same algebraically closed residue field; Zariski closure of a finite-index subgroup contains G° | true | none |
| Route: Ad(G) trivial on 𝔤/𝔰 | 𝔰 = 0 ⊂ 𝔰𝔩₂ as an abstract ideal | ideal yes, Ad trivial no; in context: zero differential ⇒ finite image ⇒ trivial, G connected | true with connectedness | C03 |
| Route: [𝔤,𝔤] = Lie(DG) | Tau Ceti pin, ReductiveGroups Layers 2–5 | pin proves only ⊆ (Derived/Tangent.lean); Layers 2–5 state neither direction | true mathematics, unowned | R01 |
| Route: μ trivial in U | Hom(𝔾_m, 𝔾_a) | additive characters of 𝔾_m vanish; image of ρ(G_K) in U(ℚ_p) finite and Zariski dense ⇒ U = 1 | true | none |
| Route: Lie T′ via Galois descent | T = Res_{F/ℚ_p} 𝔾_m, F quadratic; μ = (1,0) and (1,1) | Galois orbits span ℚ² and ℚ(1,1): T′ = T and T′ = diagonal 𝔾_m | true | none |
| Route: analytic inputs | Lie(S) ⊆ Lie G, zero Lie algebra ⇒ finite, 𝔰 = 𝔤 ⇒ open | stated in AdelicAlgebraicGroups §4.2, NEI §0.13a, RG2.0.2; cited by none of §4.7's needs | true, uncited | R02 |
| Check 1 | Φ_{p^n}(x+1) over W(𝔽̄_p) | Eisenstein at p, so degree φ(pⁿ) for all n; image ℤ_p^×, open in ℚ_p^× | true | none |
| Check 2 | u = 1+p² (p = 2: u = 5), a ∉ ℚ | v_p(log u) = 2, so u^{ℤ_p} = 1+p²ℤ_p; x^m y^n trivial ⇔ m + an = 0 ⇔ m = n = 0; dimension 1 < 2 | true | C01 (conclusion wording) |
| Check 3 | p odd and p = 2 | v(p) = 1, so √p ∉ ℚ̆_p; closure of {±1} in 𝔾_m is μ₂ | true | none |
| Line 936 | §4.7's *Needs:* | same three items as line 927 | true but incomplete | R01, R02 |
| Line 1539 | AdmissiblePairs §3.3 *Needs:* and Conventions | §3.3 cites PadicHodgeTheory §4.7; "strict" means algebraically closed residue field (its Conventions) | true | none |
| Line 1621 | ReductiveGroups Layers 2–5 | Lie algebras, quotients, tori: yes; derived group's Lie algebra, vector groups: absent | partly false | R01 |
| Headline `potentiallyMultiplicativeTwistReduction` | elaboration at the pins | exit 0, one `sorry` warning (line 70); untouched by the change | elaborates | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.7 | PadicHodgeTheory §4.4 | yes (line 826) | partly | Sen operator and tensor formulas yes; Sen's Lie-algebra theorem only a sourced route input (R02) |
| §4.7 | PadicHodgeTheory §4.6 | yes (line 904) | yes | μ = t^Θ is a cocharacter of G_C into G°_C; its differential is Θ |
| §4.7 | ReductiveGroups Layer 2 | yes | yes | Lie G, Ad, differential of Ad is ad |
| §4.7 | ReductiveGroups Layer 3 | yes | yes | §3.2 Lie algebra of a kernel, §3.3 quotients, §3.5 identity component |
| §4.7 | ReductiveGroups Layer 4 | yes | yes | §§4.2–4.3 multiplicative type ↔ Galois lattices; subtori; cocharacters |
| §4.7 | ReductiveGroups Layer 5 | yes | no | unipotent and solvable groups; no Lie(DG) = [𝔤,𝔤] (R01) |

- Downstream use: AdmissiblePairsAndPadicHodgeStructures §3.3, 4 clauses: strict p-adic K → §4.7's hypothesis; Hodge–Tate ρ → crystalline realization (its §3.2) and this roadmap's §3.3; Zariski closure = MG → its own §3.3; openness → §4.7.
- Source locators checked: Serre 1979 §1.1 (p. 156) and §1.3, Théorèmes 1 and 1′ (p. 158) (Serre79 lines 42–45, 125–135); §4.7 itself cites none.
- Library declarations opened at the pin: Tau Ceti `Derived/Tangent.lean`, `Unipotent/Commutative.lean`, `Unipotent/Diagonalizable.lean`, `Representation/JordanDecomposition/ClosedFactors.lean`.
- Cross-roadmap citations resolved: ReductiveGroups Layers 2, 3, 4, 5, 5P and the supplier contract for the derived group; AdmissiblePairs §3.3 and Conventions; PadicHodgeTheoryPartII's openness request; AdelicAlgebraicGroups §4.2; NoncommutativeAndEquivariantIwasawa §0.13a; ReductiveGroupsPartII §RG2.0.2.
- Record: the merge base has 10 layers; the head removes or retitles none and removes no item; 16 lines are added.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 135 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with one `sorry` warning; the change adds no declaration.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. The open-image theorem appears elsewhere only in PadicHodgeTheoryPartII's request and AdmissiblePairs §3.3, both naming this roadmap as owner.

Source independence: changed passages only; 7 passages compared (statement, route, three Checks, two list lines) with 1 source (Serre 1979 §§1.1–1.4), none shared beyond the forced formula. The route follows Sen's Lie-algebra theorem and Ad-invariance, not Serre's Tate-plus-Chevalley sketch. The README's largest share is BC (Brinon–Conrad), 34 mentions; arrangement not compared, since no layer is added, removed or reordered.

Research link: §4.7 is Serre's openness theorem (Serre 1979, Théorème 1, proved by Sen 1973). Howe–Klevdal use it for open Galois images of admissible pairs (AdmissiblePairsAndPadicHodgeStructures §3.3, HKI Corollary 5.5.3), and PadicHodgeTheoryPartII requests it. The roadmap's headlines are the p-adic comparison theorems of Scholze 2013 (README summary, S13). This rests on the README and on Serre 1979.

## Not verifiable

- The seeded-sample targets outside the change (0.6, 1.2, 1.3, 2.7, 4.2, 4.3, 4.6, 5.5, 6.2, 6.3, 7.5, 7.6, 8.2, 9.3) lie in untouched, unaffected text, so this review of the change did not check them.
- Sen 1973, Sen 1980 and Ohkubo were not opened: no remark depends on their wording, only on what §4.4 states.

## Source issues

- none

## For the human reviewers

- none
