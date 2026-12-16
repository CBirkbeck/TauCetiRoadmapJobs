# FIX-DESIGN-DonaldsonThomasTheoryDictionary~10

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~9: F01 (P2) and the small
corrections C01 and C02. The review's body calls F01 "R01" in places; it is the same finding.
Files changed, relative to `packages/DonaldsonThomasTheoryDictionary/`: `design/README.md` and
`design/plan.json`. `sources.toml` needed no change.

## F01 (P2) — applied

8.2 "2-Calabi–Yau categories" now also assumes that cl maps Σ_A into Φ⁺_(K(A)), which holds when cl
is injective. It states the consequences 8.1 needs, proved in a new Check. The totally negative
bullet now derives Σ_A = cl⁻¹(Σ_(K(A))). The review's three-vertex quiver is the negative-control
Check. plan.json 8.2 takes the same sentences.

## C01 (small correction) — applied

The 2.5 Needs line now cites ComplexKahlerGeometry §1.3 (exterior derivative of type forms, and
their pullback along holomorphic maps) and §2.5 (sheaves of holomorphic p-forms). Layer 2
Dependencies, "From other roadmaps" and the plan.json prerequisites and suppliers gain the same
entry.

## C02 (small correction) — applied

10.3: D and the extension isomorphisms are GL(N_i)-equivariant on each Y_i. Orientation data now
holds three things: an equivariant √D, an equivariant (√D)^⊗2 ≅ D, and equivariant extension
isomorphisms for √D. These isomorphisms are part of the data, and their squares are the
isomorphisms for D (KS08 Definition 15). The torsor Check now carries the same data.

## Evidence

**F01.**
- **The source.** DHSMB §6.4.3 (p. 30; DHSMB lines 1451–1466) first sums the generators over
  Φ⁺_A, then sets G := ⊕_(m∈Φ⁺_(K(A))) G_(A,m). §1.2 (p. 4; lines 177–197) works over
  Φ⁺_(K(A)) only. The cl of §4.4 (pp. 21–22; lines 1020–1030) is any surjection with finite
  fibres through which the Euler form descends. Lemma 6.5 (p. 28; lines 1381–1383) writes
  "m ∈ K(A) … (that is, m ∈ Σ_A)": the source conflates the two monoids.
- **DHSM.** §1.2.5 (p. 8; DHSM lines 365–376) defines BPS_Lie as the free Lie algebra on
  ⊕_(a∈Σ_A) IC(M_(A,a)), with a running over components.
- **The review's instance, recomputed.**
  - For Rep(Π_Q), (e_i, e_i) = 2 − 2·(loops at i) and (e_i, e_j) = −(arrows between i and j).
    This gives −2, −2, −6 on the diagonal and −1, −3, −3 off it.
  - e₃ − e₁ − e₂ pairs to −3 + 2 + 1 = 0, −3 + 1 + 2 = 0 and −6 + 3 + 3 = 0 with e₁, e₂, e₃.
  - On ℕ², (f₁ + f₂, f₁ + f₂) = −6 = (e₃, e₃). For the decomposition of f₁ + f₂ into f₁ and f₂ the
    test reads 2 + 6 = 8 > 4 + 4, which fails, so cl(e₃) ∉ Σ_(K(A)). It is not an isotropic
    multiple either, so cl(e₃) ∉ Φ⁺_(K(A)).
  - M_(A,e₃) is the space of 8 scalar loops; the preprojective relation is empty for 1 × 1
    matrices, and GL₁ acts trivially. So M_(A,e₃) = 𝔸⁸, of dimension p(e₃) = 8.
  - The old 8.2 puts no generator there. The free Lie algebra on G_(A,f₁) and G_(A,f₂) reaches
    only the component (1, 1, 0) of cl⁻¹(f₁ + f₂).
- **Why this repair and not a component-level G_A.** 8.1's half Kac–Moody object indexes G and the
  Serre relations by Φ⁺ of 𝕄 = K(A). A generator over a class outside Φ⁺_(K(A)) has no place in it,
  and a real such class would lose its Serre relations. The hypothesis makes the class level and the
  component level agree, and leaves 8.1 untouched.
- **What the hypothesis gives** (the new Check, each step checked).
  - cl(a) ≠ 0 for a ≠ 0. A nonzero component holds a nonzero semisimple object, so its class is a
    sum of classes [S_j] ∈ Σ_A (DHSMB Proposition 5.3 (1)). Each cl([S_j]) ∈ Φ⁺_(K(A)) is nonzero.
    In 𝕄 a sum of nonzero classes is nonzero: x + y = 0 with x ≠ 0 puts (kx, −kx), k ≥ 1, in the
    fibre of the addition over 0 (8.1, finiteness Check).
  - cl⁻¹(Σ_(K(A))) ⊆ Σ_A. Here p(a) = p(cl a), and a decomposition of a maps to one of m into
    nonzero classes with the same p-values.
  - cl(Φ⁺_A) ⊆ Φ⁺_(K(A)). An isotropic a′ ∈ Σ_A has cl(a′) ∈ Φ⁺_(K(A)) isotropic, so
    cl(a′) = l′m′ with m′ ∈ Σ_(K(A)) isotropic, and cl(l·a′) = l·l′·m′.
  - Real m: one component. Two components a ≠ b over m hold non-isomorphic simples. DHSMB Lemma 5.2
    (p. 25; line 1213) identifies the Euler form with that of the Ext-quiver, so (a, b) = −ext¹ ≤ 0.
    But (a, b) = (m, m) = 2. The component is a point by Proposition 5.4 (1) (p. 25; line 1241).
    So 8.1's assumption "M_m a point for real m" now follows, which the old text left open.
- **The rest of 8.2, re-read under the hypothesis.**
  - Totally negative: Φ⁺_(K(A)) = Σ_(K(A)), so Σ_A ⊆ cl⁻¹(Σ_(K(A))) ⊆ Σ_A, and the generators are
    DHSM's.
  - The sentence "for other cl that form misses the components a ∈ Σ_A with cl(a) = l·m′, l ≥ 2"
    stays true: such an a is not l·b for a component b, since 2 − (lb, lb) = 2 ≯ 2l.
  - K3 bullet: v ↦ e is injective on the components, so nothing changes there.
- **Pattern.** The README has no other sum of generators over classes. 7.1 and the quiver bullet of
  8.2 index by dimension vectors, where cl = id. 8.1 is unchanged.

**C01.**
- ComplexKahlerGeometry §1.3 on main says the type calculus is Tau Ceti's, compatible "with pullback
  along pseudoholomorphic maps". It names `SmoothForm.IsOfType.mextDerivₗ_eq_add_del_add_delBar_add`,
  which decomposes d by bidegree.
- At the pin, `TauCeti/Geometry/Manifold/DifferentialForm/AlmostComplexType.lean` line 573 has
  `SmoothForm.IsOfType.mpullback`, and `TauCeti/Geometry/Manifold/DifferentialForm/ExtDeriv.lean`
  line 148 has `mextDeriv`.
- ComplexKahlerGeometry §2.5 constructs the sheaves Ω^p.
- ComplexManifolds §7.5 (read on main) has the holomorphic cotangent and canonical bundles but no
  exterior derivative.
- **Pattern.** 0.3 and 2.1 use d only on functions: Mathlib's `KaehlerDifferential`, and the
  differential into the cotangent bundle of ComplexManifolds §7.5. They need no exterior derivative
  of forms and are unchanged.

**C02.** KS08 §5.2 (p. 81; KS08 lines 3007–3010) makes D|_(Y_i) GL(N_i)-equivariant and the triangle
isomorphisms equivariant. Definition 15 (p. 81; lines 3011–3027) asks for an equivariant √D and an
equivariant (√D)^⊗2 ≅ D. It also gives the triangle isomorphisms for √D, equivariant, as data whose
induced isomorphism is the a priori one. The README's extension of E₂ by E₁ is KS08's triangle
E₁ → E → E₂.

## Checks

- **Dependency check**, run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The review saw 38 roadmaps and 156 edges. The README before this
  round's edits, gated now, also gives 37 and 155, so the difference comes from the merge order or
  main having moved, not from these edits. ComplexKahlerGeometry is on main and not in ORDER.txt, so
  its edge is not counted.
- **Citations.** `roadmaps resolve` on the README (main 064b10a, 340 open heads) reports no
  cross-roadmap citation and no Lean name it cannot find. The edits add no backticked name.
- **plan.json.** The scratch sync script regenerated, from the README:
  - the statements of 2.5, 8.2 and 10.3;
  - the API statements `twoCalabiYauCategories` and `BPSLieAlgebraSheaf` (8.2), and
    `extensionIsomorphisms` and `orientationData` (10.3);
  - the tests `generators_read_on_components` (8.2) and `two_orientation_data_differ_ind` (10.3).

  It added two tests: `class_map_assumption_consequences` (8.2, characterisation) and
  `class_map_assumption_needed` (8.2, non-example). By hand:
  - the 8.2 hypothesis now reads "… cl : π₀(M_A) → K(A) as in 8.1 mapping Σ_A into Φ⁺_(K(A))";
  - 2.5 gains the prerequisites `roadmap:ComplexKahlerGeometry §1.3` and `§2.5`;
  - a supplier record ComplexKahlerGeometry (§1.3, §2.5) is added.

  A diff against the old plan shows only these changes. `validate_plan` returns `[]`. The summary
  gives 12 layers, 39 targets, 180 tests and 5 gaps, all 5 for suppliers.
- **sources.toml.** No source was added. The new locators belong to recorded keys whose `cited_for`
  already covers the sections: DHSMB Lemma 5.2 and Proposition 5.4 (1) for 8.2, DHSM §1.2.5 for 8.2,
  and KS08 §5.2 with Definition 15 for 10.3. Nothing was fetched, and no `needs-references.toml` was
  written.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated.
- **Form.**
  - No added line is longer than 100 characters.
  - The added lines have no LaTeX, machine path, extraction line number, gap token or process
    wording.
  - No section id, layer id, heading or supplier addition changed.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 8.2 hypothesis, cl injective | cl bijective | cl is an isomorphism of monoids with forms; Σ_A ↦ Σ_(K(A)) ⊆ Φ⁺ | holds | F01 |
| 8.2 hypothesis, two-loop Check | cl(i, j) = i + 2j, zero form | Σ_A = {(1,0), (0,1)} ↦ {1, 2} ⊆ ℕ_(≥1) = Φ⁺ | admitted | appended sentence |
| 8.2 hypothesis, three-vertex Check | loops 2, 2, 4; arrows 1, 3, 3; cl(i,j,k) = (i+k, j+k) | e₃ ∈ Σ_A (8 ≥ 0, no decomposition); cl(e₃) = f₁+f₂: 8 > 4+4 false | excluded | new Check |
| 8.2 hypothesis, cl(a) = 0 | b ≠ 0, cl(b) = 0 | b = Σ[S_j], cl[S_j] ∈ Φ⁺ nonzero; x + y = 0 gives (kx, −kx) in a finite fibre | impossible | none |
| cl⁻¹(Σ_K) ⊆ Σ_A | m ∈ Σ_K, a over m | p(a) = p(m); decomposition maps to one with nonzero parts | a ∈ Σ_A | new Check |
| cl(Φ⁺_A) ⊆ Φ⁺_K | a = l·a′, a′ isotropic | cl(a′) = l′m′, cl(a) = l·l′·m′ | in Φ⁺_K | new Check |
| real m: one component | a ≠ b over m | (a, b) = −ext¹ ≤ 0 against (m, m) = 2 | contradiction | new Check |
| real m, A₂ quiver | Π_Q, Q = 1 → 2, cl = id | (e₁+e₂, e₁+e₂) = 2 but e₁+e₂ ∉ Σ (0 > 0 false); M_(e₁) = M_(e₂) = pt | Φ⁺ = {e₁, e₂}, points | none |
| totally negative, Σ_A = cl⁻¹(Σ_K) | three-vertex Π_Q with cl = id | (d, e) < 0 for d, e ≠ 0; Σ_A = Σ_K; generators IC(M_(A,a)) | DHSM §1.2.5 form | none |
| "§1.2 form misses" sentence | a ∈ Σ_A, cl(a) = l·m′, l ≥ 2 | a = l·b would give 2 − (lb, lb) = 2 ≯ 2l | sentence stays true | none |
| ℂ[x, y] Check | cl = id | Σ = {1}; G_(A,l) = (u_l)_*ℚ_(𝔸²)[2] | unchanged | none |
| 10.3 orientation data | (√D, α, β), (√D′, α′, β′) | L = √D′ ⊗ √D⁻¹; L^⊗2 ≅ 1 via α′α⁻¹; L_E ≅ L_(E₁) ⊗ L_(E₂) via β′β⁻¹, sdet cancels | torsor Check true | Check updated |
| 10.3 squares | square of β | (√D_E)^⊗2 ≅ (√D_(E₁))^⊗2 ⊗ (√D_(E₂))^⊗2 ⊗ sdet^⊗2 ≅ D_E₁ ⊗ D_E₂ ⊗ sdet^⊗2 | KS08's a priori iso | C02 |
| 10.3 extension direction | 0 → E₁ → E → E₂ → 0 | KS08 (E1, E2, E3) = (E₁, E, E₂): D_E ⊗ D_(E₁)⁻¹ ⊗ D_(E₂)⁻¹ ≅ sdet Ext(E₁, E₂)^⊗2 | agrees | none |
| 10.3 spherical Check | Ext = k ⊕ k[−3] | D_E = det k ⊗ det k⁻¹ trivial | unchanged | none |
| 2.5 d and pullback | ω holomorphic 2-form, λ_L | dω = ∂ω for ∂̄ω = 0; dλ_L of a (1,0)-form | §1.3 provides d and pullback | C01 |

## Supplier citations of the changed sections

The changed sections are 2.5, 8.2 and 10.3. Headings were checked on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ComplexManifolds §§7.1–7.5 | yes (§7.5 "The holomorphic cotangent and canonical bundles") | yes | unchanged |
| 2.5 | ComplexKahlerGeometry §1.3 | yes ("Type calculus, the Nijenhuis tensor and the eigenbundles") | yes: d of type forms, pullback along pseudoholomorphic maps | new (C01) |
| 2.5 | ComplexKahlerGeometry §2.5 | yes ("Holomorphic-form sheaves and the Dolbeault theorem") | yes: the sheaves Ω^p | new (C01) |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes | unchanged |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes ("Middle perverse sheaves") | yes | unchanged |
| 8.2 | SchemeAndStackFoundations §1.33 | planned addition (good moduli spaces) | as contracted | unchanged |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes (determinant lines) | unchanged |

## Notes for the maintainer

- **8.2 is narrower, and correct.** 2-Calabi–Yau categories with a class map that sends a component
  carrying a simple object outside Φ⁺_(K(A)) are excluded. For them the class-level definition is
  not the BPS Lie algebra sheaf. cl = id is admissible whenever π₀(M_A) has the properties of 𝕄.
- **No names change for other roadmaps.** No section id, layer id, supplier addition, plan API name
  or Lean name changed. plan.json gains two test names and the supplier ComplexKahlerGeometry.
- **Ownership.** ComplexKahlerGeometry is on main, so citing it needs no merge-order change. The
  edits state no new construction, so no ownership question arises.
- **Source issues.** The review's DHSMB issue (§6.4.3 against §1.2) is confirmed, as is the
  conflation of K(A) and π₀(M_A) in Lemma 6.5 and Proposition 5.3 (2) (λ_F lands in K(A)). Both are
  harmless when cl is injective.
- **Human-review questions.** Nothing was changed for the scope and licence questions in the
  review's section for human reviewers.
