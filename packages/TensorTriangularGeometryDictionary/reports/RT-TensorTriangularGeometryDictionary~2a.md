<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35490#issuecomment-7753895508 -->
Red team round 2 pass a (claude) of 37d5c53

Verdict: accepted

**Source independence:** 15 passages compared with 10 sources (0.2 with DellAmbrogioStevenson2014 Def 2.3 and Def 2.21; 3.1(ii) with Balmer2010 Prop 2.13 and Thm 2.15; 4.2 with Balmer2010 Remark 6.2 and Lemma 6.9; 5.2(ii) with BalmerFavi2011 Thm 2.6; 7.1(v) with BarthelHeardSanders2023Strat Remark 2.4; 7.2 Remarks with its Remark 9.2; 8.2 Check with BensonIyengarKrause2011 Example 4.6; 8.3 with BarthelCastellanaHeardNaumannPol2025 Remark 2.20, Def 2.21 and Example 2.22; 9.2 Remarks with BarthelCastellanaHeardSanders2023 Thm 6.4; 3.1 Check with BalmerGallauer2025 Remark 12.8; the addition with Neeman1992 Def 0.2), none shared beyond a definition's forced phrase (longest run 6 words, "a symmetric monoidal functor G → R"); largest share Balmer2010, 28 of 168 source citations; contents compared with Balmer2010: independent (its §§2–5 are spread over 1.1, 2.1, 3.1, 3.2 and 4.1, its §6 enters only 4.2, and Layers 5–9 draw nothing from it).

**Research link:** The notions are those in which Barthel–Heard–Sanders (2023, stratification), Barthel–Castellana–Heard–Naumann–Pol (2025, Quillen stratification), Balmer–Gallauer (2025, permutation modules), Barthel–Castellana–Heard–Sanders (2023, cosupport) and Vishik (2024, isotropic points) state their theorems; rests on the README's "Downstream consumers" and on those sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. The whole README
(26 sections, Conventions, worked examples, scope, supplier lists, references), the whole
`Suggested.lean` (7 named declarations and 2 instances) and the supplier addition were read line by
line; every round-1 remark was checked against this head first.

## Round 1 remarks at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a F01 = pass b F01 (P2): the ring of the family in K(U(cone s)) is not R•_φ[1/s] for a monoid | repaired | 4.2(ii), README lines 689–695: "has in degree m ∈ M the colimit over k ≥ 0 of Hom(1, φ(m + k\|s\|)) along multiplication by s … When \|s\| is invertible in M, in particular when M is a group, this ring is R•_φ[1/s] … When M is cancellative, it is the part of R•_φ[1/s], graded by the group completion of M, in the degrees of M". Recomputed on the refuting instance (constant ℕ-family over a field, s = t): each Hom(1, φ(m + k)) = k, t bijective, colimit k·tᵐ, ring k[t]; the text now gives k[t] and its new negative-control Check (lines 709–715) says so. Recomputed on M = {0, 1} with 1 + 1 = 1, φ constant, s = e of degree 1: colimit gives k ⊕ k·e, and the text claims R[1/s] only under invertibility or cancellativity, neither of which holds, so nothing false is asserted. |
| pass a C01 = pass b C01: 6.4 Remark cited GeneralAlgebraicKTheoryPartII §4.6 for the finite E(n)-acyclics | repaired | lines 981–984: "since ⟨E(n)⟩ = ⟨K(0) ∨ ⋯ ∨ K(n)⟩ and the type of a finite spectrum is its least height with nonzero Morava K-theory (BordismFormalGroups §6.3). These generate the kernel of the finite localization L_n^(p,f) (GeneralAlgebraicKTheoryPartII §4.6)". Both sections opened: §6.3 of BordismFormalGroups states the Bousfield class identity (its Theorem 7.3.2(d) citation), §4.6 the kernel. §6.3 is in the *Needs:* line, the Dependencies line, the supplier list and the scope bullet. |
| pass a C02: docstring's reason why Layer 4 is not statable | repaired | `Suggested.lean` lines 49–56: "`Spc` asks one type to carry a pretriangulation and a monoidal structure. At the pins the pretriangulation of a Verdier quotient lives on … `MorphismProperty.Localization` and the localized monoidal structure on the type synonym `LocalizedMonoidal`". At the pin no declaration puts a shift or a pretriangulation on `LocalizedMonoidal`, and no file that mentions `IsMonoidal` mentions `trW`. |
| pass b C02: 1.1 Check attributed the sign to the general comparison | repaired | lines 260–263: "has the structure of the first item, by the stable monoidal comparison of EnhancedDerivedSheaves §E5:abstract.4. For `D∞(O)` that section's Check gives the sign −1". This is what §E5:abstract.4 says (its two items opened). |
| pass b C03: unused injectivity in the G-family Check of 3.2 | repaired | lines 598–600: the hypothesis is gone and the reason is given ("since Hom(φ(g), φ(h)) ≅ Hom(1, φ(h − g))"). |
| pass b N01: 4.1 *Needs:* omitted 0.2 | repaired | line 656: "*Needs:* 0.2, 1.3, 2.1, 3.1, 3.2"; Dependencies line 731 agrees. |
| pass b N02: "closed under suspension" in the Summary | repaired | line 30: "closed under suspension and desuspension". |
| pass a N01 = pass b N03: DGAInfinity's reference list has no Neeman entry | settled, reason holds | a package carries the unit alone; the unit gives the citation in full. Not raised again. |

No repair introduced an error: the three new sentences of 4.2(ii), the new Check, the reworded
1.1 and 3.2 Checks and the 6.4 Remark were each recomputed (rows below).

## C01 — The Check of 5.3 says the thick closure of the empty set is the class of zero objects, while the thick closure the Lean statement uses, Mathlib's `triangEnvelope`, is empty on the empty class

A reader of 5.3 is told two things a few lines apart: that `localizingClosure_iff_triangEnvelope`
states (iv) "with the thick closure Mathlib's `ObjectProperty.triangEnvelope`, for a nonempty
family G" (lines 821–823), and that "for R = ∅, Loc⟨R⟩ and the thick closure of R are both the
class of zero objects, so (iv) holds there too" (lines 839–840). Read together they say that
`triangEnvelope` of the empty class is the zero objects, and they leave the hypothesis
`[Nonempty ι]` unexplained. At the pin (`Mathlib/CategoryTheory/Triangulated/Generators.lean`)
`triangEnvelope P` is the union of the iterates built from the shift closure, binary products,
retracts and extensions of `P`; from the empty class these produce nothing, so `triangEnvelope ⊥ = ⊥`
(the file's own case split on `P.Nonempty` and its instance `[P.Nonempty] … P.triangEnvelope.IsTriangulated`
reflect this), while `localizingClosure ⊥` contains 0. For the empty family the Lean equivalence
would fail at X = 0, which is exactly why the theorem assumes `Nonempty ι`; the mathematics of (iv)
and the theorem as typed are both right. It would read correctly with one clause added to the
sentence of (iv), for instance: "for a nonempty family G as in (ii), because Mathlib's
`triangEnvelope` of the empty class is empty rather than the class of zero objects; adding 0 to R
changes neither side of (iv)". The Check can stay as it is once that is said.

## N01 — "K/J carries a unique tt-structure" (4.1(i), line 640) is uniqueness up to unique isomorphism

Two tensor structures on K/J for which q is a tt-functor are isomorphic by a unique monoidal
isomorphism compatible with q, not equal; the next sentence of (i) already uses "uniquely up to
unique isomorphism" for the factorisations, and the same words would fit here.

## N02 — Three *Needs:* lines omit sections their text cites by number

4.2(ii) uses 3.1(ii) and the D(s) of 0.1 (line 697) with *Needs:* 1.2, 2.1, 3.2, 4.1; the Remarks
of 7.2 use the telescope property of 6.4 with *Needs:* 1.4, 7.1; the Remark of 8.1 uses 3.2, 7.1
and, forward, 8.2 with neither listed nor marked as used by the Remark only. No order changes
(8.2 is used by a Remark and cannot be a need of 8.1).

## The declarations of `Suggested.lean`

No `variable` block: every declaration carries its own binders. The elaborated types on record were
compared binder by binder with the source and the README; none lost a hypothesis. I ran no Lean.

| declaration | context it carries | README statement | instances computed | result |
|---|---|---|---|---|
| `IsThickTensorIdeal` (structure, Layer 1) | pretriangulated C, monoidal; `P : ObjectProperty C` | 1.3 | pinned `ObjectProperty.IsTriangulated` = contains 0 + shift-stable + `IsTriangulatedClosed₂` (middle term in the iso-closure); retract-stable gives iso-closed, so extensions land in P; C = 0: only ⊤ | equals Balmer2005 Def 1.2 |
| `Spc` (structure) with its topology (instance) | same | 2.1 | open sets = unions of U(x); U(x) ∩ U(y) = U(x ⊕ y), whole space U(0), ∅ = U(1): generated topology = Balmer's; C = 0: `ne_top` fails for every ideal, Spc = ∅; perfect complexes over k × k: two points separated by U((1,0)), U((0,1)) | the intended space |
| `spectralSpace_spc` | + `IsTriangulated`, `MonoidalPreadditive`, `SymmetricCategory`, `CommShift₂Int`, both partial tensors triangulated | 2.1(iii) | Mathlib `SpectralSpace` = T0 + compact + quasi-sober + quasi-separated + prespectral: ∅ satisfies all five; compact opens are the U(x), closed under ∩ by x ⊕ y and ∪ by x ⊗ y; Zorn on `ObjectProperty C` needs no smallness | true as typed |
| `CentralRing` (abbrev) and its `CommRing` (instance) | preadditive monoidal C | 3.1 | body `End (𝟙_ C)`; `TauCeti.scalar_comm : a ≫ b = b ≫ a` at the pin; no `CommRing (End …)` instance in Mathlib or Tau Ceti; C = 0: zero ring | real body, no duplication |
| `exists_continuous_comparisonMap` | as `spectralSpace_spc` | 3.2(i)–(ii) | Balmer's structure suffices: α_X = f ⊗ X through the unitor is natural and α_(ΣX) = ψ Σ(α_X) ψ⁻¹ with ψ an automorphism of ΣX, which α commutes with, so (f, f, α_Z) is a map of the triangle on f and α_Z² = k∘h∘α_Z = k∘Σf∘h = 0; hence (f + g)³ kills cone f ⊗ cone g, and W ⊗ cone(hⁿ) = W ⊕ ΣW when hⁿ kills W. Perfect ℤ-complexes: ρ(P_(p)) = (p), torsion prime ↦ (0); the reading "cone ∈ P" contains 1. ρ⁻¹(D(s)) = U(cone s) | true as typed; ρ is pinned by the clause |
| `exists_triangle_localizingClosure` | triangulated T, `HasCoproducts.{v}`, `G : ι → T` with `ι : Type v`, compactness of each G i | 5.3(ii) | ι = ∅: S = 0, L = X; G generating: L = 0; D(ℤ), G = {ℤ/p}: S = X ⊗ Σ⁻¹ℤ/p^∞, L = X ⊗ ℤ[1/p]; the index of each coproduct (i, n, a map) is in `Type v`; `localizingClosure` at the pin is the infimum over iso-closed triangulated properties closed under `Type v` coproducts | true as typed |
| `localizingClosure_iff_triangEnvelope` | + `[Nonempty ι]`, compact X | 5.3(iv) | ι = ∅ would fail at X = 0 (`triangEnvelope ⊥ = ⊥`, Loc ∋ 0): the hypothesis is needed and present; D(ℤ), G = {ℤ/p}: ℤ/p² on both sides, ℤ on neither; `triangEnvelope` is retract- and shift-stable at the pin | true as typed (C01 on the README sentence) |

Headline theorems (README Summary): the spectrum and its comparison map (stated, ungraded part:
`spectralSpace_spc`, `exists_continuous_comparisonMap`; graded and 2-ring maps named as not
statable with the missing carriers); central localization (named as not statable, with the reason);
localization at compact objects (stated: both Layer 5 theorems; its smashing consequence named as
not statable); Balmer–Favi support (named as not statable). Nothing is padding: none of the four
theorems follows from one library lemma (`triangEnvelope_le_localizingClosure` is only the easy
inclusion of the last), and the three definitions are needed to state them.

## The adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 ε-commutative rings | ε(0, n); x, y with powers in I | ε(0, n)² = ε(0, n), a unit, so 1: R₀ central; words in x, y reorder up to central units, so the homogeneous radical is an ideal | holds | none |
| 0.1(i), (iii) | R = 0; a maximal homogeneous ideal missing powers of x; prime q of R₀ | (p + Ra)(p + Rb) ⊆ p + Rab; (qR)₀ = q | hold for monoid gradings | none |
| 0.1 Checks | k[t], \|t\| = 2; k[t, t⁻¹], \|t\| = 1, char 2 and ≠ 2; `ProjectiveSpectrum` | {(0), (t)}; one point; t² = −t² with t a unit forces 2 = 0; homogeneous-prime = prime for ℕ-gradings, V of a set = V of its homogeneous components | hold | none |
| 0.2 prime of a 2-ring | id_1 ∈ I; r ⊗ s against r ∘ s | r = r ∘ (id_1 ⊗ g) ∈ I for all r; r ⊗ s = (r ⊗ h′) ∘ (g ⊗ s), ideals closed under twists | "not containing id_1" = proper; composition form = DellAmbrogioStevenson2014 Def 2.21 | none |
| 1.1(ii) | zero category; K₁ × K₂; unsigned graded vector spaces, char ≠ 2 | −1 = 1 in the zero ring; (−1, −1); +1 ≠ −1 | holds, control separates | none |
| 1.2 Checks | ℤ/p, ⊕_ℕ ℤ in D(ℤ) | RHom(ℤ/p, ℤ) = ℤ/p in degree 1; Hom(x, −) = Hom(1, Dx ⊗ −) | hold | none |
| 1.3(iii)–(iv), control | pairs (V, W), x = (0, k) | associativity of the truncated tensor checked on three pairs; x ⊗ x = 0, x ≠ 0 | hold | none |
| 1.4(ii), (iv), Checks | D(ℤ) torsion complexes | (1, 1, …) ∈ ∏ ℤ/n of infinite order; Hom(l, hom(x, y)) = Hom(l ⊗ x, y) | hold | none |
| 2.1(vi), Checks | K = 0; k × k; K₁ × K₂ | Spc(0) = ∅ and the empty cover has no member; two points; primes contain (1, 0) or (0, 1) | hold; K ≠ 0 stated | none |
| 2.2(ii)–(iv) | K = 0; K₁ × K₂; D(ℤ) | vacuous but 0 not prime; (1, 0) ⊗ (0, 1) = 0; p·id ⊗ id_(ℤ/p) = 0 | hold | none |
| 3.1(i)–(ii) | f ∈ End(1), cone f; ε_φ on ℕ² | α_Z² = 0 as above; hexagon gives bimultiplicativity | hold | none |
| 3.2(v) | constant ℕ-family over k; unit of degree m | non-units (t); m invertible in M, then f or g an isomorphism of degree m, hence a unit | holds for monoids | none |
| 3.2 Checks | perfect ℤ-complexes; ℙ¹ with O(n) | ℤ/n ∉ P_(p) iff p divides n; ⊕_n Hom(O, O(n)) = k[x, y] | hold | none |
| 4.1(iii), (v), Checks | S = isomorphisms; 0 ∈ S; integers prime to p | J = 0; cone(0) = h ⊕ Σg generates; End(ℤ) = ℤ_(p); P ⊇ J_S iff S ∩ ρ(P) = ∅ | hold | none |
| 4.2(i) | P ∈ U, P ∈ Z = supp(z) | K_Z ⊆ P; z ∈ K_Z ∖ P | holds | none |
| 4.2(ii) as repaired | ℕ, s = t; ℤ; trivial monoid, s = p; M = {0, 1} idempotent; s = 0 | k[t] (not k[t, t⁻¹]); R[1/s]; ℤ[1/p]; k ⊕ k·e against R[1/e] = k; 0 = R[1/0] with U = ∅ | holds in every case | none |
| 4.2 Checks | supp(1, 0) in K₁ × K₂; k[x₁, x₂, …] ∖ {m} | Z = supp(0, 1), K_Z = 0 × K₂; V(f₁..f_r) ∋ (x₁..x_N) | hold | none |
| 5.2(ii), control | perfect complexes in D(ℤ) | S^⊥ = 0, ^⊥(S^⊥) = D(ℤ) ≠ S | holds | none |
| 5.3(iv) route | compact x ∈ Loc⟨R⟩ | l ∈ Loc ∩ R^⊥ = 0, colim Hom(x, X_k) = 0, x a summand of the fibre of x → X_k | sound | C01 (wording on ∅) |
| 6.1, 6.2, 6.3 Checks | ∏_ℕ D(k); p-completion; D(ℤ), A = {ℤ/p}; T₁ × T₂ | unit not compact; L(ℚ) = 0 ≠ ℚ_p; e = Σ⁻¹(ℤ[1/p]/ℤ); e = (0, 1) in both 6.2 and 6.3 | hold, mutually consistent | none |
| 6.2(i), (iii) | triangle e ⊗ e → e → e ⊗ f; rigid x | first map invertible iff e ⊗ f = 0; hom(s, L1 ⊗ x) = hom(s ⊗ Dx, L1) = 0 | hold | none |
| 6.4 Remark as repaired | n = 0, 1; heights ≥ 2 | type ≥ 1 = torsion; a v₁-cofibre of S/p is E(1)-acyclic; T(n)-local ≠ K(n)-local for n ≥ 2 | holds | none |
| 7.1 Checks | D(ℤ); one point; p-local finite spectra | g((0)) = ℚ, g((p)) = Σ⁻¹ℤ/p^∞; g = 1; supp of a type-n object = {C_m : m > n} ∪ {C_∞}, so every nonempty Thomason set contains C_∞ and {C_∞} has non-quasi-compact complement | hold | none |
| 7.2 | one point; Remarks | Supp(t) = ∅ iff t = 0; Thomason-support form is BarthelHeardSanders2023Strat Remark 9.2 | hold | none |
| 8.1(ii) route | q minimal in Supp Hom*(c, l) | M_q nonzero and q-torsion; ker(r) ≠ 0 by taking the last nonzero r-power multiple; the next module is again q-torsion; V(q) ⊆ V | sound | none |
| 8.1, 8.2 Checks | R = 0; Tate cohomology; Dynkin quivers | T = 0; Ĥ⁻¹ = k; one vertex only (BensonIyengarKrause2011 Example 4.6) | hold | none |
| 8.3 Check | 2-periodic End*(1) with odd part | x ∈ p iff x²β⁻¹ ∈ p ∩ R₀, D(x) = D(x²): p ↦ p ∩ R₀ is still a homeomorphism | holds also without "evenly graded" | none |
| 9.1, 9.2 | D(ℤ): ℤ/p, ℚ; a DVR; one point | RHom(ℤ[1/p], ℤ/p) = 0 (lim and lim¹ of the zero tower), so ℤ/p; RHom(ℚ, ℤ/p) = 0; RHom(ℤ/p^∞, ℚ) = 0; hom(1, t) = t | hold | none |
| addition DGAInfinity §5.6 | X = 0; k, k ⊕ k[1], ⊕_n k in D(k); ℤ/p in D(ℤ) | five-term sequence with four compact outer terms; ⊕_n k not compact; Hom(ℤ/p, ⊕ ℤ/p) = ⊕ ℤ/p | sound in pretriangulated generality | none |

## Supplier citations

Every section is new, so every cross-roadmap citation is listed. Each was opened on main, or at the
head of the open pull request that adds the folder (LocalizationOfDGCategories).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 6.2 (Remark) | AnalyticStacks §2.5 | yes, on main | yes | idempotent algebras are the closed subsets of Sm(C); its D(ℤ) Check matches Zariski opens with closed subsets |
| Conventions, 3.1, 8.1 | LocalizationOfDGCategories §0.3 | yes, at its open head (new folder) | yes | Z*(T), with s_(X⟦1⟧) = (−1)ⁿ(s_X)⟦1⟧ in its Convention 5 |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, on main | yes | stable monoidal comparison; sign −1 is the Check of its `D∞(O)` item, as now worded |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, on main | yes | derived categories of quasi-coherent complexes with the derived tensor product |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, on main | yes | `H-StMod` with descended tensor product |
| 4.1, 5.3(vi) | GeneralAlgebraicKTheory §11.4a | yes, on main | yes | pretriangulated Karoubi envelope, octahedral axiom, universal property, cofinality of Verdier quotients |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, open head | yes | J_S = objects killed by some s, Hom of T/J_S = S⁻¹Hom |
| 5.1 | DGAInfinity §5.5 | yes, on main | yes | compact objects of a triangulated category with coproducts |
| 5.1(i) | DGAInfinity §5.6 | the package's addition | yes | 5.6 is free in Layer 5 on main (last unit 5.5; "§5.6" occurs there only after the name GrothendieckEulerForms) |
| 5.1 | DGAInfinity §6.4 | yes, on main | yes | generation as vanishing of right orthogonals to all shifts |
| 5.3 (Check) | EnhancedDerivedSheaves §E5:presentability.3 | yes, on main | yes | Ind(C) → Ind(C/D), compacts Idem(C/D) |
| 6.1 (Remarks) | EnhancedDerivedSheaves §E5:presentability.1, .4 | yes, on main | yes | compact generation; rigid presentable categories |
| 6.2 (Remark) | BordismFormalGroups §6.1 | yes, on main | yes | spectral Bousfield localization |
| 6.2 (Remark), 6.3 (Check), 6.4 (Remark) | GeneralAlgebraicKTheoryPartII §§4.5–4.6 | yes, on main | yes | L_n^(p,f), its kernel generated by finite p-primary spectra of type ≥ n + 1, smashing |
| 6.4 (Remark) | BordismFormalGroups §6.3 | yes, on main | yes | type and ⟨E(n)⟩ = ⟨K(0) ∨ ⋯ ∨ K(n)⟩ |
| 6.4 (Remark) | BordismFormalGroups §6.4 | yes, on main | yes | Johnson–Wilson classes and the smashing theorem |
| Scope | LocalizationOfDGCategories §3.3 | yes, open head | yes | Neeman's comparison for modules over a DG algebra |

Dependency check on the package README against the merge order:

    depcheck: 34 roadmaps, 132 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. ChromaticHomotopyTheory, on main and later in the merge order,
is not cited; it states the thick subcategory theorem for finite p-local spectra and none of this
roadmap's objects.

## Verified sound

- Declarations read: 7 named declarations and 2 instances (all of `Suggested.lean`, 188 lines).
  No sorry'd data, no `set_option`, `theorem` throughout, one module docstring naming each headline
  that is not stated and what it lacks.
- Targets read: 26 sections (0.1–9.2) with every Check and Remark, the Conventions, worked examples,
  consumers, scope and supplier lists.
- Locators verified against the texts this round: 47 in 12 sources (Balmer2010 7,
  BalmerFavi2011 9, BarthelHeardSanders2023Strat 8, DellAmbrogioStevenson2014 5,
  BarthelCastellanaHeardNaumannPol2025 5, BarthelCastellanaHeardSanders2023 4, Vishik2024 2,
  ClausenMathew2021 2, Neeman1992 2, BensonIyengarKrause2011 1, Krause2010 1,
  BalmerGallauer2025 1); all support the claims made from them. Chosen to cover what the earlier
  passes named least: the Remarks of 7.2, 8.3 and 9.2, the Checks of 8.2 and 9.1, and the
  definitions of 0.2, 5.2 and 6.3.
- Checks tested: all Check bullets read; those with a computable value recomputed (table above);
  none false, none vacuous without a separating companion.
- Sibling citations checked: 17 rows, all found, all state what is used.
- Library names: 33 names of the two supplier lists found in the files the README gives, at the
  pins.
- The addition (`additions/compact-objects-thick.md`, `additions.json`): belongs to DGAInfinity
  Layer 5, placed after its last unit 5.5 in that unit's form (heading, body, *Needs:*,
  **Checks.**), id 5.6 free, stated for every pretriangulated category with small coproducts,
  proof complete (shifts, five lemma on summed exact sequences, retracts), no record line, no gap;
  its one source locator (Neeman, Def 0.2, p. 548) is one this README gives, and Def 0.2 does
  assert thickness. DGAInfinity's `Suggested.lean` has no signature for §5.5, so none is owed.
- Ownership: no roadmap on main and no open head provided states the Balmer spectrum, thick
  ⊗-ideals of tt-categories, smashing ideals, Balmer–Favi support or cosupport; no declaration name
  of `Suggested.lean` is declared by another roadmap; the pinned libraries contain none of the four
  theorems.
- Policy: no pull-request number, process word, machine path, extraction line number, `lemma`,
  gap wording or HTML comment in the README, the Lean file, the addition or `sources.toml`; the
  pull request changes only the package folder.

Source independence: 15 passages compared with 10 sources (0.2 with DellAmbrogioStevenson2014 Def 2.3 and Def 2.21; 3.1(ii) with Balmer2010 Prop 2.13 and Thm 2.15; 4.2 with Balmer2010 Remark 6.2 and Lemma 6.9; 5.2(ii) with BalmerFavi2011 Thm 2.6; 7.1(v) with BarthelHeardSanders2023Strat Remark 2.4; 7.2 Remarks with its Remark 9.2; 8.2 Check with BensonIyengarKrause2011 Example 4.6; 8.3 with BarthelCastellanaHeardNaumannPol2025 Remark 2.20, Def 2.21 and Example 2.22; 9.2 Remarks with BarthelCastellanaHeardSanders2023 Thm 6.4; 3.1 Check with BalmerGallauer2025 Remark 12.8; the addition with Neeman1992 Def 0.2), none shared beyond a definition's forced phrase (longest run 6 words, "a symmetric monoidal functor G → R"); largest share Balmer2010, 28 of 168 source citations; contents compared with Balmer2010: independent (its §§2–5 are spread over 1.1, 2.1, 3.1, 3.2 and 4.1, its §6 enters only 4.2, and Layers 5–9 draw nothing from it).

Research link: The notions are those in which Barthel–Heard–Sanders (2023, stratification), Barthel–Castellana–Heard–Naumann–Pol (2025, Quillen stratification), Balmer–Gallauer (2025, permutation modules), Barthel–Castellana–Heard–Sanders (2023, cosupport) and Vishik (2024, isotropic points) state their theorems; rests on the README's "Downstream consumers" and on those sources as read.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Thm 3.3.3, Appendix A): cited by locator only, text
  not read; each use is doubled by a source that was read.
- That `Suggested.lean` elaborates, and the docstring's claims that the listed headlines cannot be
  stated: read against the pinned sources, not compiled in this pass.
- Printed page numbers of Balmer2010, BalmerFavi2011 and BalmerGallauer2025 against the journal
  versions: the texts read are the authors' versions; numbered items were checked, journal pages
  were not.
- Ownership against open pull requests was checked only for the heads provided.

## Source issues

- **Gap** in Balmer2010 at Proposition 4.2, p. 14: the source says five conditions on a tensor triangulated category are equivalent with no restriction; it should assume K nonzero, since the zero category satisfies the last while its spectrum is empty; affects a stated result.
- **Gap** in Neeman1992 at Construction 1.6, p. 553: the source says the set R of compact objects is closed under suspensions and then uses vanishing of maps from the whole localizing subcategory; it should ask closure under suspension and desuspension; affects the proof.

## For the human reviewers

- **Scope.** The roadmap proves no classification or stratification theorem by design (README line 9); its headline theorems are foundational results of Balmer (2005, 2010), Neeman (1992) and Balmer–Favi (2011), and its named consumers are published papers.
- **Licence.** Balmer2010, BalmerFavi2011 and BalmerGallauer2025 were read in the authors' versions from an author's page (`sources.toml`, class author-page); HoveyPalmieriStrickland1997 is cited without its text.
- **Dependency.** LocalizationOfDGCategories (§0.3 for 3.1(iii) and Layer 8; §5.1 and §3.3 for a Check and the scope) is not on main: it is a new roadmap in another author's open pull request.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "37d5c532dabfdf593a0ec04c340772cda53a2017", "job": "RT-TensorTriangularGeometryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
