# Review of GeometricMotivicIntegration (pull request #7175 at 6e38269)
**Verdict:** needs changes

**Summary.** Changes are needed. Five findings are about the mathematics:
- §3.4's motivic McKay formula is false with the Mather discrepancies that its hypothesis "Jac_h invertible" points to. For the A₁ singularity the left side is 𝕃⁻² and the right side is 𝕃⁻² + 𝕃⁻¹.
- Layers 1–4 work over every field of characteristic zero, but they rest on JetSchemesAndArcSpaces Layer 7, which is stated only over algebraically closed fields.
- §4.1 asserts a Zariski-local triviality that the README's own §0.1 non-example refutes.
- §3.2's Poincaré duality needs X irreducible.
- Two Checks on μ_n-varieties are false as written.

Four more findings concern ownership, the Lean file and wording:
- The monodromic Grothendieck ring and the motivic Milnor fibre are also owned by the open DonaldsonThomasTheoryDictionary §10.2.
- §1.6 restates JetSchemesAndArcSpaces' product isomorphisms.
- Batyrev's Betti-number theorem is statable at the pins but absent from `Suggested.lean`.
- One sentence of §5.2 follows Denef–Loeser 1998 clause by clause.

There are four small corrections and four format notes. Nothing is left for a human to decide.

## R01 (P1) — §3.4's motivic McKay formula is false with the ν_i that the README defines

§3.4 never defines ν_i. Its hypothesis "Jac_h invertible" (line 680) points to §1.5, where ν_i − 1 is the Mather discrepancy (line 414). With that reading the formula fails. Take n = 2 and G = μ₂. The minimal resolution of the A₁ singularity has one curve E ≅ ℙ¹, with Mather ν = 2 (§1.5's own Check, line 436). So the left side is 𝕃⁻²·[E]·(𝕃 − 1)/(𝕃² − 1) = 𝕃⁻². On the right, w(1) = 2 and w(−1) = 1 give 𝕃⁻² + 𝕃⁻¹. The E-realization respects M̂_{k,/} (§3.4's second Check) and separates the two values: (uv)⁻² against (uv)⁻² + (uv)⁻¹.

Denef–Loeser 2002 (§5, Theorem 5.1) take ν_i − 1 to be the length of Ω^n_Y / h^*ω_X·𝒪_Y at E_i, the discrepancy against K_X. Then ν = 1 for A₁, and the left side is 𝕃⁻²(1 + 𝕃), as required. §3.4's crepant corollary needs this reading too: it uses that "crepant" means every ν_i = 1.

Repair, in §3.4:
- define ν_i − 1 as the multiplicity of E_i in K_{Y/X};
- drop "and Jac_h invertible";
- say that the left side is the Gorenstein measure of π_0⁻¹(0), ∫ 𝕃^(−ord_t ω_X) dμ (Denef–Loeser 2002, §3.1), not §1.5's μ(π_0⁻¹(0)).

## R02 (P2) — Layers 1–4 work over every field of characteristic zero, but the supplier of their fibration statements is stated only over algebraically closed fields

Conventions item 2 puts Layers 1–4 over any k of characteristic zero, and §2.2 claims [X] = [Y] in M̂_k for every such k. The classes [π_n A] ∈ M_k need the truncations, and the maps L_m(h), to be piecewise trivial over k itself. §1.2 takes this from JetSchemesAndArcSpaces §7.1, §1.4 from §7.3 (the fibre lemma), and §1.5 from §§7.2 and 7.4. That roadmap's Layer 7 opens: "Throughout, `k` is an algebraically closed field of characteristic zero."

Triviality after extension to k̄ does not give an identity of classes over k. Spec ℚ(i) is two points over ℚ̄, yet [Spec ℚ(i)] ≠ 2 in K₀(Var_ℚ): its compactly supported ℓ-adic Euler characteristic is 1 ⊕ ε as a Galois representation, against 1 ⊕ 1. Denef–Loeser 1999 prove Lemma 4.1 (bound n ≥ ce) and Lemma 3.4 (bounds n ≥ 2e and n ≥ e + ce′) over any field of characteristic zero, and §§1.2 and 1.4 already cite them.

Repair: state the k-rational forms as targets of this roadmap, or as an addition at the end of JetSchemesAndArcSpaces Layer 7:
- in §1.2, Lemma 4.1 with its bound;
- in §1.4, Lemma 3.4;
- in §1.5, the local triviality of Cont^m(E) → E_I° over k.

Alternatively, restrict Layers 1–4 to algebraically closed k. §2.4 is unaffected, since it passes through ℂ.

## R03 (P2) — §4.1 asks for a proof that f̄_n is a locally trivial fibration, which fails Zariski-locally by the README's own §0.1 non-example

The README asks to "Prove that f̄_n is a locally trivial fibration" (line 715). In this README local triviality is Zariski local triviality (§0.1, "Zariski locally trivial bundles").

Take f = x² on 𝔸¹ and n = 2. Then 𝔛₂ = {a₁t + a₂t² : a₁ ≠ 0} ≅ 𝔾_m × 𝔸¹ and f̄₂ = a₁². Over every nonempty open subset of 𝔾_m, this map is the connected double cover a ↦ a² times 𝔸¹, which is §0.1's non-example {x² = s}. Its class is [𝔛₂] = (𝕃 − 1)𝕃. A piecewise trivial fibration with fibre f̄₂⁻¹(1) ≅ 𝔸¹ ⊔ 𝔸¹ would have class 2𝕃(𝕃 − 1). Nothing later uses the claim.

Repair: "f̄_n becomes trivial after the base change b ↦ bⁿ of 𝔾_m (it is étale-locally, not Zariski-locally, trivial), and 𝔛_n ≅ (𝔛_(n,1) × 𝔾_m)/μ_n …".

## R04 (P2) — §3.2's Poincaré duality needs X irreducible

The README's varieties need not be irreducible (Conventions item 1), and §3.1 starts from "a normal variety".
- For X = ℙ¹ ⊔ ℙ¹ (smooth, projective, Δ = 0), E_st = E(X) = 2 + 2uv, so E_st(X; 0, 0) = 2, not 1.
- For X = ℙ¹ ⊔ pt the first identity fails as well: (uv)·E(u⁻¹, v⁻¹) = 2uv + 1, against E = uv + 2.

Batyrev 1998, Definition 3.1, assumes X normal and irreducible, and the proof of his Theorem 3.7 (ii) uses E(Y; 0, 0) = 1 for a connected resolution Y.

Repair, in the Poincaré duality item (line 624): "For X irreducible, projective, of dimension d, with log-terminal singularities and Δ = 0, …".

## R05 (P2) — Two Checks on μ_n-varieties are false as written

**§0.3 (line 199).** §0.3 is stated over every field, and its Check says that μ_n with the translation action has forgetful image n. Over 𝔽₂, μ₃ = Spec 𝔽₂ ⊔ Spec 𝔽₄, and the point count of §0.4 sends its class to #μ₃(𝔽₂) = 1, not 3. In characteristic p, μ_p is a fat point of class 1. The Check holds when k contains n distinct n-th roots of unity.

**§4.1 (line 727).** The second Check says that μ_(2m) acts on 𝔛_(2m,1) "through μ₂ by swapping them". The action sends (a_m, …, a_{2m}) to (a^m a_m, …, a^{2m} a_{2m}). For m = 2 and a = i it multiplies a₃ by −i, so for m ≥ 2 it does not factor through μ₂. What does hold is that the class in K₀^μ̂ equals that of the swap times 𝕃^m, by §0.3's relation [X × V] = [X × 𝔸^m].

Repair:
- in §0.3, add "for k containing n distinct n-th roots of unity";
- in §4.1, write "whose class in K₀^μ̂ is that of two copies of 𝔸^m swapped through μ₂, the linear action on the 𝔸^m factor being removed by the relation of §0.3".

## R06 (P2) — The monodromic Grothendieck rings, the motivic zeta function and the motivic Milnor fibre also have an owner in the open DonaldsonThomasTheoryDictionary

This roadmap's Scope and ownership claims:
- K₀^μ̂(Var_S) and M^μ̂_S (§0.3);
- Z_f (§4.1);
- S_f and S^φ_f (§4.4).

DonaldsonThomasTheoryDictionary is a new roadmap in an open pull request, earlier in the merge order. It defines the same objects in its §10.2 ("Monodromic Grothendieck rings and the motivic Milnor fibre") and lists "monodromic Grothendieck rings, the motivic Milnor fibre" under "Owned here". The two definitions already differ. Its §10.2 imposes [X × V] = [X × 𝔸ⁿ] for any good μ̂-action on V; this §0.3 does so only for linear actions. So they need not define the same ring.

Repair: give the objects one owner, and fix the relation once (for linear actions, as in Looijenga §5).
- Either this roadmap cites DonaldsonThomasTheoryDictionary §10.2 for the definitions and keeps its own theorems: §4.2's formula, §4.1's quotient description and §4.5. That pull request then becomes a dependency to name in this description.
- Or, since this roadmap proves the rationality theorem that §10.2 only cites, that roadmap cites §§0.3, 4.1 and 4.4 here, and the merge order puts this roadmap first. All of this roadmap's suppliers are on main.

## R07 (P2) — §1.6 plans again the product isomorphisms that JetSchemesAndArcSpaces §§4.2 and 4.4 own

§1.6 says: "Prove L(X × X′) = L(X) × L(X′) and L_n(X × X′) = L_n(X) × L_n(X′) compatibly with truncations" (line 442). JetSchemesAndArcSpaces §4.2 states J_m(X ×_S Y/S) ≅ J_m(X/S) ×_S J_m(Y/S), compatibly with truncations, and §4.4 states the same for the arc space. §1.6's *Needs:* line names neither section.

Repair: write "By JetSchemesAndArcSpaces §§4.2 and 4.4, L_n(X × X′) = … and L(X × X′) = …; prove that …", and add those sections to the *Needs:* line.

## R08 (P2) — Batyrev's equality of Betti numbers belongs to the headline and is statable at the pins, but `Suggested.lean` neither states it nor names it as not statable

The Summary's headline ends "and over ℂ the same Betti numbers" (line 17; §2.4, Batyrev 1999, Theorems 1.1 and 4.2). The pinned Tau Ceti has the classical complex points as a topological space (`TauCeti.SchemePointTopology.complexPointsFunctor`), and Mathlib has singular homology (`AlgebraicTopology.singularHomologyFunctor`). The following elaborates, with `sorry`, against the file's own imports plus `TauCeti.Topology.Algebra.PointTopology.Scheme.Functor` and `Mathlib.AlgebraicTopology.SingularHomology.Basic`. It is stated in `Scheme.{0}` because `complexPointsFunctor` lands in `TopCat.{0}`.

```lean
noncomputable def bettiNumber (X : Scheme.{0}) [X.Over (Spec (.of ℂ))] (i : ℕ) : ℕ :=
  Module.finrank ℚ (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) i).obj
    (ModuleCat.of ℚ ℚ)).obj
    (TauCeti.SchemePointTopology.complexPointsFunctor.obj (Over.mk (X ↘ Spec (.of ℂ)))))
theorem bettiNumber_eq_of_birationalOver {X Y : Scheme.{0}} [X.Over (Spec (.of ℂ))]
    [Y.Over (Spec (.of ℂ))] {n : ℕ} [IsSmoothProjectiveVariety ℂ X n]
    [IsSmoothProjectiveVariety ℂ Y n] [Smooth (X ↘ Spec (.of ℂ))] [Smooth (Y ↘ Spec (.of ℂ))]
    (hXY : Scheme.BirationalOver (X ↘ Spec (.of ℂ)) (Y ↘ Spec (.of ℂ)))
    (hX : Nonempty (canonicalSheaf ℂ X ≅ InvertibleSheaf.trivial X))
    (hY : Nonempty (canonicalSheaf ℂ Y ≅ InvertibleSheaf.trivial Y)) (i : ℕ) :
    bettiNumber X i = bettiNumber Y i := by
  sorry
```

Repair: add this statement (or its K-equivalence form) with its definition, and list it in the module docstring.

## R09 (P2) — One sentence of §5.2 follows Denef–Loeser 1998 clause by clause

Lines 884–886 read: "In the words of Denef–Loeser 1998, end of §2.4, in the good reduction case Igusa's zeta function is given by the trace of Frobenius on the realization of the motivic one." The closing sentence of Denef–Loeser 1998, §2.4 (p. 18 of the arXiv version) runs through the same clauses in the same order. It shares the phrases "in the good reduction case" and "given by the trace of" word for word and differs only by dropped qualifiers, and the README presents the sentence as the authors' words.

Repair: write it in your own terms, for example "Denef–Loeser 1998 draw this consequence of their Theorems 2.2.1 and 2.4.1 at the end of §2.4." The sentence before it already states the specialization precisely.

## C01 — Five locators point to the wrong unit

- §0.1 (line 139) cites "Looijenga, §1" for the Grothendieck rings. Looijenga's §1 is the introduction; the ring of varieties opens §2, and the relative ring K₀(V_S) opens §4.
- §§4.1 and 4.2 (lines 718 and 744) cite "Denef–Loeser 2001, §3.3.2" for J(T𝕃⁻ᵈ) = ([X₀] − Z^naive(T))/(1 − T) and for the rationality of J(T). That is §3.3.3; 3.3.2 is a Corollary.
- §0.5 (line 257) cites "(6.1), final paragraph" of Denef–Loeser 1999 for the transport through an embedding into ℂ. That is the second paragraph of (6.1); the last paragraph is about Chow motives.
- §3.2 (line 623) cites "Batyrev JEMS, … Theorem 1.5" for the independence of E_st of a pair. Theorem 1.5 is about e_st; the E-function statement is Theorem 3.8.
- §1.3 (line 348) and the References call Denef–Loeser 2002, A.5 and A.6, "Definition–Proposition". They are Definition A.5 and Theorem A.6.

## C02 — In §1.1, the first deduced inclusion holds for every c, and the second bound does not follow from Theorem 1 as written

π^(cn)_n(L_(cn)(X)) ⊇ π_n(L(X)) is the trivial direction: the n-jet of an arc is the image of its cn-jet. Greenberg's content is the reverse inclusion (Looijenga, §2: the image of π_n equals that of π^(cn)_n).

For the second statement, take Theorem 1 with ν = m + 1 = c(n + s) + 1 and c ≥ 2. It gives y ≡ x mod tⁿ only, which is agreement of (n − 1)-jets. The n-jets agree once m + 1 ≥ c(n + 1 + s) and m + 1 ≥ N. Would "⊆", together with these bounds, say what is meant?

## C03 — §0.3's quotient map has no locator, and its well-definedness is a lemma

That [X, μ̂] ↦ [X/μ_n] respects the relation [X × V] = [X × 𝔸ⁿ] is Looijenga, §5, Lemma 5.1: a linear representation of a finite abelian group has a quotient of class 𝕃ⁿ. The sentence's only citation, Denef–Loeser 2001 §2.4, does not contain it. Cite the lemma.

## C04 — ComplexComparisonPartII §C6.2 is Riemann existence, not the comparison of étale and Betti cohomology

§0.4's *Needs:* line and the supplier contracts (line 1090) cite §C6.2 for "comparison of étale and Betti cohomology, used for χ_c". §C6.2 is the equivalence between finite étale covers and finite topological covers. The compact-support Artin comparison is §C6.4, and χ_c itself needs neither, being E(1, 1) by §0.4. Cite §C6.4, or drop the entry.

## N01 — Prose uses TeX-style subscripts and superscripts outside code spans

Examples are ∫_{L(X)} in the Summary (line 13) and E_I = ⋂_{i∈I} E_i (line 89). House style is Unicode or a code span.

## N02 — `Suggested.lean` imports another roadmap's module

The import of `TauCetiRoadmap.EllipticSurfacesAndUniruledness.Suggested` is refused by the repository's import rule. The three definitions it supplies (`IsSmoothProjectiveVariety`, `differentialForms`, `canonicalSheaf`) are one-line specializations of Tau Ceti carriers. They can be stated in this file, citing EllipticSurfacesAndUniruledness §0.1.

## N03 — Process wording in the module docstring

"is not yet formalized" (line 28) is process wording. "has no carrier at the pins" says the same without dating the text.

## N04 — §1.6 cites no source

Either say that §1.6 is derived from §§1.2–1.3, as its proof sentence does, or give a locator.

## Questions for the author

- §0.3 (with §0.1) is declared over every field, while Denef–Loeser 2001 §2.4 work in characteristic zero. In characteristic p dividing n, μ_n is infinitesimal. "Good μ̂-action" then includes actions of infinitesimal group schemes, and the quotient map involves quotients by them. Is that generality intended, or should §0.3 be in characteristic zero? I did not check whether Looijenga's Lemma 5.1 holds in that setting.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.3 monodromic ring (sampled) | 𝔸¹ with μ₂ acting by −1; μ₃ over 𝔽₂ | [𝔸¹/μ₂] = [Spec k[x²]] = 𝕃 ✓; #μ₃(𝔽₂) = 1, so forgetful image ≠ 3 | definition matches DL01 §2.4 (relation for linear actions only) | R05, R06, C03 |
| §1.1 Greenberg (sampled), Lean `greenberg` | F = x², ν = 2m; n = 0; ι empty; ν/c < s | x = tᵐ: c = 1 needs ord ≥ 2m − s > m, fails; c = 2 holds; X⁰ = 1 matches the vacuous congruence | matches Greenberg Thm 1, p. 59; Cor 2, Remark | C02 |
| §1.2 stable cylinders | 𝔸^d; the origin | μ̃(L(𝔸^d)) = 𝕃^d·𝕃⁻ᵈ = 1; μ̃(π₀⁻¹0) = 𝕃⁻ᵈ | holds; k-rational fibration not supplied | R02 |
| §1.3 measure | Cont^m(x₁) on 𝔸^d; cusp π₀⁻¹(0) | (1 − 𝕃⁻¹)𝕃⁻ᵐ, summing to 1; 𝕃⁻¹/(𝕃 + 1) = 𝕃⁻²(1 − 𝕃⁻¹ + …) ∈ F² ∖ F³ | holds; DL99 Thm 7.1, Lemma 4.4 | — |
| §1.4 change of variables (sampled) | Bl₀𝔸² | 𝕃⁻²(𝕃² − 1 + (𝕃 + 1)(𝕃 − 1)/(𝕃² − 1)) = 1; without the Jacobian, 1 + 𝕃⁻¹ | holds; DL99 L3.3, DL02 A.10, Looijenga Thm 3.2 (Fitt₀) | R02 |
| §1.5 log resolution | 𝔸¹ with ν = 2; cusp; A₁ | 𝕃⁻¹((𝕃 − 1) + (𝕃 − 1)/(𝕃² − 1)), χ_c = 1/2; A₁: 𝕃⁻²(𝕃² − 1 + 1) = 1 | holds; DL99 Prop 6.3.2, Cor 6.3.3–6.3.4 | — |
| §1.6 products (sampled) | Cont^{≥1}(x) × Cont^{≥1}(y) | 𝕃⁻¹·𝕃⁻¹ = 𝕃⁻² = μ of arcs through 0 in 𝔸² | holds; product isomorphisms restate JetSchemes §§4.2, 4.4; no locator | R07, N04 |
| §1.7 Poincaré series | 𝔸^d; Spec k[x]/(x²) | 𝕃^d/(1 − 𝕃^dT); P = 1/(1 − T), [L_n] = 𝕃^⌊(n+1)/2⌋ | holds; DL99 Thm 1.1, 5.1 | — |
| §2.1 K-equivalence (sampled), `IsKEquivalent` | n = 0; Bl_x S through (p, id); Atiyah flop | Spec k: Z = Spec k ✓; K_Bl = p^*K + E; flop: K_Z = p^*K_X + E = q^*K_Y + E | iff holds via h⁰(𝒪(K_{Z/X})) = 1; Veys §4.1 notion | — |
| `isKEquivalent_of_birationalOver` | ω_X, ω_Y trivial | p^*𝒪_X ≅ 𝒪_Z (Tau Ceti `pullbackTrivialObjIso`); Z geometrically integral since k(Z) = k(X) is regular | true in characteristic 0; Batyrev 98 Cor 6.29 proof | — |
| §2.2 Kontsevich (sampled), motivic form | Atiyah flop; Bl_x S | [X] = [X ∖ C] + [ℙ¹] = [Y]; [Bl] = [S] + 𝕃, E differs by uv | holds; Veys §4.1 Theorem over ℂ | R02 for non-closed k |
| §2.3 realizations (sampled) | cusp; A₁ | χ_c(μ(L(cusp))) = 1/2; μ(L(A₁)) = 1 = μ(L(𝔸²)) | holds; DL99 Cor 6.3.4 | — |
| §2.4 Hodge numbers (sampled), `hodgeNumber_eq_of_isKEquivalent` | ℙ² against Bl_xℙ²; n = 0; ℙ¹ | h^{1,1} = 1 against 2 (not K-equivalent); h^{0,0} = 1; ℙ¹: h^{1,1} = 1, h^{1,0} = 0 | true; Batyrev 98 Thm 6.27, Cor 6.29 | — |
| `hodgeNumber_eq_of_birationalOver` | composition of the two above | one-line term from the two sorried theorems | headline Batyrev 98 Cor 6.29; not padding | — |
| Betti-number headline | Batyrev 99 Thm 1.1 | finrank ℚ of `singularHomologyFunctor` on `complexPointsFunctor`: elaborates | statable, absent | R08 |
| §3.1 stringy class | A₁; cone over a cubic | ℰ_st = 𝕃² + 𝕃 against 𝕃²μ(L(X)) = 𝕃²; a = −1 gives 𝕃⁰ − 1 = 0 | holds; Veys Def 7.7 (iii), 7.8 (1) | — |
| §3.2 stringy E (sampled) | A₁; ℂ²/μ₃; ℙ¹ ⊔ ℙ¹ | (uv)² + uv, e_st = 2; a = −1/3, e_st = 0 + 2·3/2 = 3; E_st(0,0) = 2 ≠ 1 | (ii) fails for disconnected X; Bat98 Thm 3.7 | R04, C01 |
| §3.3 orbifold E | μ₂ on ℂ²; μ₂ on ℂ | (uv)² + uv = E(T^*ℙ¹); uv + (uv)^½ = E_st(ℂ, ½·0) | holds; JEMS Thm 1.9, 1.10, 7.5, 8.4 | — |
| §3.4 motivic McKay | n = 2, G = μ₂, minimal resolution | RHS 𝕃⁻² + 𝕃⁻¹; Mather ν = 2 gives LHS 𝕃⁻²; K-discrepancy ν = 1 gives 𝕃⁻²(1 + 𝕃) | false with Mather ν_i; DL02 §5 uses K_X | R01 |
| §4.1 motivic zeta | f = x; f = x², n = 2, 4 | [𝔛_n] = 𝕃 − 1, [𝔛_{n,1}] = 1; [𝔛₂] = (𝕃 − 1)𝕃 ≠ 2𝕃(𝕃 − 1); a = i ∈ μ₄ sends a₃ to −ia₃ | f̄_n not Zariski-locally trivial; Check misdescribes the action | R03, R05 |
| §4.2 resolution formula (sampled) | f = x; f = x^N | 𝕃⁻¹T/(1 − 𝕃⁻¹T); [μ_N]𝕃⁻¹T^N/(1 − 𝕃⁻¹T^N), equal to a direct count | holds; DL01 Thm 3.3.1, Cor 3.3.2 | C01 |
| §4.3 topological zeta | x^N; xy | 1/(sN + 1); χ(ℂ^×) = 0, so Z_top = 1/(s + 1)² | holds; DL01 (∗), (∗∗) | — |
| §4.4 Milnor fibre (sampled) | x^N; xy | each factor tends to −1, so S = [μ_N]; S_{f,0} = 1 − 𝕃, E = 1 − uv | holds; DL01 Def 3.5.3, Notation 3.5.4 | — |
| §4.5 Hodge characteristic (sampled) | x^N; xy; x² + y² | hsp = Σ_{j=1}^{N−1} t^{j/N}; E = 1 − uv; hsp = −(1 − t − 1) = t; Λ(Mⁿ) = N iff N divides n | holds; DL01 Thm 3.5.5, DL98 Thm 4.2.1, Cor 4.3.1 | — |
| §4.6 conjectures (sampled) | x^N; xy | pole −1/N with eigenvalue e^{−2πi/N} on H⁰; pole −1 with eigenvalue 1 | consistent; DL01 Conj 3.4.1–3.4.2 | — |
| §5.1 Denef's formula | f = x on ℤ_p | Σ_k (1 − p⁻¹)p^{−k(1+s)} = (1 − p⁻¹)/(1 − p^{−1−s}), equal to the formula | holds; DL98 Thm 2.4.1, trivial character | — |
| §5.2 specialization (sampled) | f = x | q⁻¹((q − 1) + (q − 1)q^{−s−1}/(1 − q^{−s−1})) = (1 − q⁻¹)/(1 − q^{−1−s}) | holds | R09 |
| §5.4 Cluckers–Loeser (sampled) | W = {ord x ≥ 1} in h_{𝔸¹} | DL: [pt]𝕃⁻¹; CL: Σ_{α≥1}(𝕃 − 1)𝕃^{−α−1} = 𝕃⁻¹ | holds; CL §8.6, Thm 16.3.1 | — |
| §0.2 and §0.4 realizations | 1 − 𝕃⁻¹ in M_ℂ; ℙⁿ; an elliptic curve; a quartic K3 | χ_c(1 − 𝕃⁻¹) = 0, not a unit; 1 + … + (uv)ⁿ; 1 − u − v + uv; 1 + u² + 20uv + v² + (uv)² | holds | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes | `K₀Var k`, universal property, [X] = [X_red] |
| §0.1, §0.2 | SchemeAndStackFoundations §0.7 | yes | yes | dimension theory |
| §0.3 | SchemeAndStackFoundations §§1.20–1.23 | yes | yes | §1.23 `finite_quotient_coarse`, glued over stable affines |
| §0.4 | WeilConjectures §7.3 | yes | yes | point counts on `K₀Var 𝔽_q` |
| §0.4, §3.3 | TopologicalMirrorSymmetryForHitchinSystems §§0.1, 0.6 | yes | yes | Eχ, abelian Künneth, E_st([Y/Γ]); rest on that roadmap's own declared gaps |
| §0.4 | ComplexComparisonPartII §C6.2 | yes | no | Riemann existence (C04) |
| §0.5 | ComplexKahlerGeometry §6.3 | yes | yes | Hodge decomposition |
| §0.5 | ComplexComparisonPartII §C1.9 | yes | yes | GAGA |
| §0.5, §4.5 | MixedHodgeModulesAndIrregularHodgeTheory §§5.1, 5.2, 5.3 | yes | yes | operations, weights, ψ_f |
| §0.5, §2.1, §2.4 | SchemeAndStackFoundations §§0.9, 2.6 | yes | yes | spreading out, coherent cohomology |
| §0.5, §2.1 | EllipticSurfacesAndUniruledness §0.1 | yes | yes | ω_X, Ω^p |
| §1.1, §4.1 | JetSchemesAndArcSpaces §§4.1, 4.3, 4.4 | yes | yes | over any base |
| §§1.1–1.3 | JetSchemesAndArcSpaces §7.1 | yes | only over algebraically closed k | R02 |
| §1.2 | JetSchemesAndArcSpaces §§4.3, 7.1 | yes | §4.3 yes (Zariski-local 𝔸^d-bundles for smooth X over any base); §7.1 only over algebraically closed k | R02 |
| §1.4 | JetSchemesAndArcSpaces §7.3 | yes | only over algebraically closed k | R02 |
| §1.5 | JetSchemesAndArcSpaces §§7.2, 7.4 | yes | only over algebraically closed k | R02 |
| §1.5, §1.7, §2.1, §3.1, §3.3, §3.4, §4.2, §5.4 | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.2, 7.5 | yes | yes | §7.5 projective birational |
| §1.6 | none (JetSchemesAndArcSpaces §§4.2, 4.4 used uncited) | — | — | R07 |
| §1.7 | LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 3.4 | yes | yes | Pas elimination |
| §3.1 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes (nested roadmap on main) | yes | normal integral X |
| §4.5, §4.6 | LefschetzPencilsAndVanishingCycles §§0.5, 0.8a, 1.1 | yes | yes | Milnor fibres, monodromy theorem |
| §5.1, §5.3 | LogicAndDefinabilityInNumberTheory §§2.5, 2.7, 2.8, 2.9 | yes | yes | gauge measures, Weil volume |
| §5.1, §5.3 | SchemeAndStackFoundations §0.9a | yes | yes | good reduction |
| §5.4 | LogicAndDefinabilityInNumberTheory §§3.5, 3.7, 3.8, 3.11 | yes | yes | γ is in §3.11 |
| Conventions | SchemeAndStackFoundations §4.17 | yes | yes | SNC divisors |
| Scope | ReductiveGroupsPartII RG2.3.7 | yes | yes | finite-level Greenberg realizations |

- Source locators checked against the text: about 85, in 11 sources. Greenberg 1966 was read on Numdam; Denef–Loeser 1998, 1999, 2001 and 2002, Batyrev 1998, 1999 and JEMS, Cluckers–Loeser, Looijenga and Veys were read from arXiv. All 15 sampled targets were covered.
- Library declarations opened at the pins:
  - Mathlib: `Scheme.PartialIso` and `Scheme.BirationalOver` (AlgebraicGeometry/Birational/Birational.lean), `HenselianLocalRing`, `IsConstructible`, `AdicCompletion`, `AlgebraicTopology.singularHomologyFunctor`.
  - Tau Ceti: `Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean) with its `cohomologyBaseModule` instance, `InvertibleSheaf.trivial`, `InvertibleSheaf.pullback`, `pullbackTrivialObjIso`, `cohomologyBaseChangeLinearEquiv`, `isIso_pullbackExteriorPowerComparison_app`, `complexPointsFunctor`.
  - Neither library has a predicate for birational morphisms or a K₀(Var).
- Cross-roadmap citations resolved: 45 section citations into 15 roadmaps on main, all found, plus DonaldsonThomasTheoryDictionary §10.2 at its open head.
- Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings. `#check @` of all seven declarations matches their README statements; `IsBirationalHom` carries no `k`, as intended. The one-tactic probes (`simp`, `rfl`, `infer_instance`, `aesop`) fail on all three sorried theorems. The Betti-number probe elaborates after a targeted build of the Tau Ceti point-functor module.
- Automatic checks: two form checks failed, the TeX-style sub- and superscripts (real, N01) and the import of another roadmap's module (real, N02). The targeted build passed. There is no change outside the folder.
- Downstream use, Kontsevich's theorem in Hodge-number form (§2.4, `hodgeNumber_eq_of_isKEquivalent`), 7 clauses:
  - field of characteristic 0 → Mathlib `Field`, `CharZero`;
  - smooth projective variety of dimension n → EllipticSurfacesAndUniruledness §0.1 `IsSmoothProjectiveVariety`, Mathlib `Smooth`;
  - ω → §0.1 `canonicalSheaf`;
  - birational morphism → `IsBirationalHom` on `Scheme.PartialIso`;
  - pullback of line bundles → Tau Ceti `InvertibleSheaf.pullback`;
  - K-equivalence → §2.1 `IsKEquivalent`;
  - h^{p,q} → `hodgeNumber` on Tau Ceti `Scheme.Modules.Cohomology`.
- Downstream use, Kontsevich's theorem in motivic form (§2.2), 4 clauses:
  - M̂_k → §0.2 over §0.1 and MotivesAndAlgebraicCycles §4.20 (README targets, no carrier);
  - measure → §1.3;
  - change of variables → §1.4 with JetSchemesAndArcSpaces §7.3, which has no provider for non-closed k (R02);
  - K-equivalence → §2.1.
- Downstream use, Greenberg (§1.1, `greenberg`), 5 clauses:
  - field → Mathlib;
  - k⟦t⟧ → `PowerSeries`;
  - finite system → `Finite ι`, `MvPolynomial (Fin n)`;
  - evaluation → `MvPolynomial.eval`;
  - congruence → divisibility by `PowerSeries.X ^ ν`.
- Downstream use, Batyrev's Betti numbers (§2.4), 3 clauses:
  - X(ℂ) → Tau Ceti `complexPointsFunctor`;
  - H_i(·; ℚ) → Mathlib `singularHomologyFunctor`;
  - hypotheses → as in the Hodge-number form.
  The statement is statable and absent (R08).

Overlap check: read JetSchemesAndArcSpaces, TopologicalMirrorSymmetryForHitchinSystems and EllipticSurfacesAndUniruledness (main and open lists), and DonaldsonThomasTheoryDictionary and MinimalModelProgramDictionary (open list).
- The monodromic Grothendieck rings, Z_f and S_f are shared with DonaldsonThomasTheoryDictionary §10.2, so there is no single owner (R06).
- The product isomorphisms of jets and arcs are owned by JetSchemesAndArcSpaces §§4.2 and 4.4 (R07).
- Jets, cylinders and the fibre lemma (JetSchemesAndArcSpaces), E-polynomials (TopologicalMirrorSymmetryForHitchinSystems) and the canonical sheaf (EllipticSurfacesAndUniruledness) are owned there and cited here.
- Nothing is shared with MinimalModelProgramDictionary.

Source independence: 20 passages compared with 9 sources.
- One near-quotation was found (R09; Denef–Loeser 1998, end of §2.4).
- The largest share of locators is Denef–Loeser 2001's, 21 of about 103 source mentions.
- Contents compared with Denef–Loeser 2001 §§2–4: independent. Only Layer 4 runs parallel to Denef–Loeser 2001 §§3.2–3.5. Its order is forced by the *Needs:* lines (4.2 on 4.1; 4.3 and 4.4 on 4.2; 4.5 on 4.4; 4.6 on 4.3), and the conjectures come after 4.5 here.

Research link: Layers 1–4 are Kontsevich's motivic integration as developed by Denef–Loeser (1998, 1999, 2001, 2002) and used by Batyrev (1998, 1999) for stringy Hodge numbers and the McKay correspondence. Layer 4 states Denef–Loeser's monodromy conjecture (2001, Conjecture 3.4.1), and Layer 5 is Cluckers–Loeser (2008), Theorem 16.3.1. This rests on the sources read.

Scope: mainstream mathematics — Denef–Loeser, Invent. Math. 135 (1999); J. Algebraic Geom. 7 (1998); Compositio Math. 131 (2002); Batyrev, J. Eur. Math. Soc. 1 (1999); Cluckers–Loeser, Invent. Math. 173 (2008); Greenberg, Publ. Math. IHÉS 31 (1966). The venues were verified from Crossref records and from the Numdam title page.

## Not verifiable

- Bittner, §3 (cited in §0.1 through MotivesAndAlgebraicCycles §4.20): not fetched. It is that roadmap's locator, not a target of this one.
- Kontsevich's 1995 Orsay lecture: unpublished. The README cites the theorem through Veys and Batyrev.

## Source issues

- **Gap** in Denef–Loeser 2001 at §3.2, p. 9: the source says f̄_n is a locally trivial fibration because f̄_n(a·φ) = aⁿf̄_n(φ); it should say étale-locally (trivial after b ↦ bⁿ), since for f = x², n = 2 it is not Zariski-locally trivial; affects nothing.

## For the human reviewers

- none
