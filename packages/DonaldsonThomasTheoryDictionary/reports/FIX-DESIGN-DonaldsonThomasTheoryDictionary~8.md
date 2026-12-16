# FIX-DESIGN-DonaldsonThomasTheoryDictionary~8

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~7: F01, F02, C01, C02 and
C03. Each item was checked against the cited sources and against main, and each is right. Files
changed, relative to `packages/DonaldsonThomasTheoryDictionary/`: `design/README.md` and
`design/plan.json`. `sources.toml` needed no change.

## F01 (P2) — applied

3.4 "Stack property": "this category is equivalent to perverse sheaves on X in the Laszlo–Olsson
sense" became: the category is abelian, glues smoothly and is Perv(X) on schemes (BBBJ15 §4.3
(a)–(c), p. 40). The Laszlo–Olsson equivalence holds only for ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ or
positive-characteristic coefficients (Theorem 4.8, p. 42). None is asserted for ℚ.

## F02 (P2) — applied differently

7.2: "p is proper and representable, so Rp_* preserves bounded coherent complexes" became an
in-layer definition: D^b of the quotient stacks inside Mathlib `DerivedCategory` of §1.22's abelian
category, compared through QuasicoherentSheavesOnPrestacks §7.4. A new item, "Proper pushforward",
proves coherence through the atlas base change p̃. Scope records that the general stack pushforward
has no owner.

## C01 (small correction) — applied

6.2 "Unit and associativity": "(JOY07A Theorem 5.2, cited), under JOY07A Assumption 3.4" became:
the theorem is stated under Assumptions 2.11 and 3.4. Assumption 2.11 enters only the variants with
coefficients Υ, Λ, which are not used. Definition 5.1 defines the product on S̲F̲ and SF under 3.4
alone.

## C02 (small correction) — applied

3.2 "Duality and monodromy": "the commutation of pφ with 𝔻" became "the natural isomorphisms
pφ_(f−c)∘𝔻_U ≅ 𝔻_(U_c)∘pφ_(f−c), with U_c = f⁻¹(c) (BBDJS15 Theorem 2.11 (iv), cited)". The
locator of 3.2 gains "Theorem 2.11 (iv), p. 11".

## C03 (small correction) — applied

3.4 "DT perverse sheaf" now names the orientation t_red^*(K^(1/2)) ⊗ (Λ^top T^*_(T/X))|_(T_red)
(BBBJ15 Lemma 3.17). It also names the gluing maps Δ_φ (Proposition 4.5), characterised on charts
through Proposition 4.3 (b) and the bundles Q, with the cocycle rule Δ_(ψ∘φ) = Δ_φ∘φ^*[d](Δ_ψ). The
B𝔾_m Check now computes both orientations.

## Evidence for the findings

- **F01.**
  - BBBJ15 Definition 4.6 (pp. 39–40; BBBJ15 lines 1755–1764) builds the naive category from any
    perverse sheaf theory on K-schemes, including K = ℂ with a general base ring A (BBBJ15 line
    1753; §4.1, p. 33, BBBJ15 lines 1456–1458, names A = ℚ).
  - §4.3 (a)–(c) (p. 40) give abelianness, Perv(X) on a scheme and smooth descent.
  - §4.3 (p. 41; BBBJ15 lines 1848–1853) describes Laszlo–Olsson's theory as the one with finite and
    ℓ-adic coefficients.
  - The last paragraph of Theorem 4.8 (p. 42; BBBJ15 lines 1894–1897) states the comparison only for
    char A > 0 coprime to char K, or A = ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ.
  - The Conventions fix ℚ-coefficients. No other section uses the comparison: 4.5, 7.1 and 8.2
    take perverse sheaves on stacks in the sense of the first bullet of 3.4. "Laszlo" occurs
    nowhere else in the README.
- **F02, the gap.**
  - SchemeAndStackFoundations §2.18 on main ("Derived categories of quasi-coherent complexes",
    README line 5555) is about schemes only.
  - §1.22 (README line 3970) gives the abelian `Stacks.QCoh`, its pullback, its pushforward for qcqs
    morphisms and the presentation equivalence.
  - §1.22a (README line 4006) gives *QCoh.flatBaseChange* in degree 0. It says that higher direct
    images of quasi-coherent modules on algebraic stacks are not constructed there.
  - No roadmap on main, in an open head or among the board packages states such higher direct
    images. Searches of the three for higher direct images or derived pushforward on stacks found
    none.
  - PAD23 §1.13 (p. 12; PAD23 lines 472–488) and §2.8 (p. 17; PAD23 lines 680–698) use D^b and
    the proper pushforward on quotient stacks without proof. So does Definition 3.1 (pp. 28–29;
    PAD23 lines 1122–1158). §2.13 (pp. 24–25; PAD23 lines 941–988) gives their descent to D_sg.
- **F02, why "differently".**
  - The review proposes EnhancedDerivedSheaves E1.3, the derived category of a ringed site, and
    either a cited section or a PAD23 locator for coherence of Rp_*.
  - E1.3 gives the derived category of all modules on the big site. In it, Rp_* and coherence are
    as unsupplied as before, and PAD23 has no proof to locate.
  - 7.2 therefore works in the derived category of the abelian category `Stacks.QCoh`, which is
    Mathlib's `DerivedCategory`. QuasicoherentSheavesOnPrestacks §7.4 (b) and (d) identifies its
    bounded-below part with the quasi-coherent derived category for an affine scheme modulo an
    affine group.
  - 7.2 states coherence of Rp_* for its own morphisms p, with a route:
    - p̃ is the base change of p along the atlas. It is projective, with fibre dimension at most
      Σ d_i e_i.
    - Coinduction is the exact right adjoint of forgetting. Injectives are summands of flasque
      sheaves (Tau Ceti `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`).
    - Coinduced modules are p̃_*-acyclic by flat base change (SchemeAndStackFoundations §2.6).
      Degree 0 base change is §1.22a.
    - Finiteness is Tau Ceti
      `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (Stacks
      02O5).
  - SchemeAndStackFoundations and QuasicoherentSheavesOnPrestacks were already suppliers, so no
    gap and no new roadmap edge was needed.
- **C01.**
  - JOY07A Theorem 5.2 (p. 32; JOY07A line 1725) opens "If Assumptions 2.11, 3.4 hold".
  - Definition 5.1 (p. 31; JOY07A lines 1708–1720) defines the product on S̲F̲ and SF under
    Assumption 3.4 and uses 2.11 only for the variants with Υ, Λ. The proof (p. 32; JOY07A lines
    1730–1738) treats S̲F̲ and SF first; the other variants are "the same".
  - Assumption 2.11 is a motivic invariant Υ with values in a ℚ-algebra Λ (JOY07A line 335).
- **C02.** BBDJS15 Theorem 2.11 (iv) (p. 11; BBDJS15 lines 476–477) gives natural isomorphisms
  pψ_f∘𝔻_X ≅ 𝔻_(X_0)∘pψ_f and pφ_f∘𝔻_X ≅ 𝔻_(X_0)∘pφ_f. The construction of σ uses it (p. 12;
  BBDJS15 line 507). MixedHodgeModulesAndIrregularHodgeTheory §1.4 on main ("Betti nearby and
  vanishing cycles") has no duality statement.
- **C03.**
  - BBBJ15 Proposition 4.5 (p. 36; BBBJ15 lines 1581–1602) gives Δ_φ, characterised by (4.6), with
    the composition rule (4.7).
  - Proposition 4.3 (b) (p. 35; BBBJ15 lines 1534–1538) is the smooth-pullback isomorphism of PV.
  - Lemma 3.17 (p. 28; BBBJ15 line 1236) and the formula above it (p. 27) give the orientation
    K^(1/2)|_(T_red) ⊗ Λ^top L_(T/X), with Γ_(T,t) of (3.13).
  - Theorem 4.8 (b) (p. 42; BBBJ15 line 1893) uses Δ_φ.

## Checks

- **Dependency check.** Run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 38 roadmaps, 156 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The same command on the unedited README gives the same counts,
  38 roadmaps and 156 edges, so the edits add no edge. The previous report's 37/155 reflects main
  moving since then.
- **Citations.** `roadmaps resolve` on the README (main 2eed295, 322 open heads) reports no
  cross-roadmap citation and no Lean name that it cannot find. It did not check names outside
  TauCetiRoadmap ("no pinned Lake packages on this host"), so the three new names were checked by
  hand at the pins in `lake-manifest.json`:
  - Tau Ceti f98bd9c:
    `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` is a theorem
    in `TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`.
    `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` is a named instance in
    `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`, in `namespace TauCeti` and
    `namespace AlgebraicGeometry`.
  - Mathlib 9a422c5: `DerivedCategory` is a `def` in
    `Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`.
  - QuasicoherentSheavesOnPrestacks §7.4 ("Classical quotient stacks") is in the open roadmap head
    that `roadmaps grep '^### 7\.4 '` finds. That roadmap comes before this one in ORDER.txt.
  - SchemeAndStackFoundations §1.22a ("Cohomologically affine morphisms and linearly reductive
    group schemes") is on main.
- **plan.json.** The scratch sync script regenerated, from the README, the statements, API
  statements, tests and locators of 3.2, 3.4, 6.2 and 7.2. The same script reproduces the plan byte
  for byte from the unedited README. By hand:
  - 7.2 API gains `quotientStackDerivedCategories` (definition) and `properPushforward` (theorem).
  - 7.2 tests gain `derived_pushforward_needed` (computation). `q_one_vertex_no_arrows` and the
    3.4 test `b_m_s_0_p` keep their names, with new statements.
  - 7.2 prerequisites gain `roadmap:SchemeAndStackFoundations §1.21`, `§1.22a`, `§2.6`,
    `roadmap:QuasicoherentSheavesOnPrestacks §7.4`, `mathlib:DerivedCategory` and the two `tauceti:`
    names.
  - The supplier list gains SchemeAndStackFoundations §1.22a and QuasicoherentSheavesOnPrestacks
    §7.4, with its "what" extended.

  `validate_plan` returns `[]`. The summary counts 12 layers, 39 targets, 176 tests and 5 gaps,
  all 5 for suppliers.
- **sources.toml.** No source was added. A script confirmed that every key's `cited_for` equals
  the set of layer sections that cite it. BBBJ15 still cites 2.3, 2.4 and 3.4; BBDJS15 still
  includes 3.2; JOY07A 6.2; PAD23 7.2. Nothing was fetched. Every printed page was read from the
  running heads of the cached texts: BBBJ15 pp. 27–28, 33–36, 39–42; BBDJS15 pp. 11–12; JOY07A
  pp. 31–32; PAD23 pp. 12, 17, 24–25, 28–29.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated.
- **Form.**
  - No added line is longer than 100 characters, and none starts with a list or quote marker.
  - The added text has no LaTeX, machine path, extraction line number or process wording.
  - No section id, layer id or heading changed.
  - Layer 7's "depends on" sentence now also names QuasicoherentSheavesOnPrestacks, Mathlib and
    Tau Ceti.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 3.4 Laszlo–Olsson comparison | coefficients of the layer | ℚ has characteristic 0 and is none of ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ | old claim outside Theorem 4.8 | F01 |
| 3.4 scheme case | X a scheme, atlas id_X | §4.3 (b): Perv_naï(X) ≃ Perv(X) by evaluation on id_X | matches the first Check | none |
| 3.4 orientation on B𝔾_m | t : pt → B𝔾_m, K^(1/2) = 𝔤 | T^*_(pt/B𝔾_m) = 𝔤^∨; 𝔤 ⊗ 𝔤^∨ = O; O² = O = K_(pt,0) | P(pt) = ℚ | Check |
| 3.4 orientation on 𝔾_m | t∘φ : 𝔾_m → B𝔾_m | 0 → 𝔤^∨ → T^*_(𝔾_m/B𝔾_m) → K_(𝔾_m) → 0, Λ² = 𝔤^∨ ⊗ K; orientation 𝔤 ⊗ 𝔤^∨ ⊗ K = K_(𝔾_m), square K² = K_(𝔾_m,0) | canonical; Q trivial | Check |
| 3.4 cocycle rule | ψ of relative dimension d′ | φ^*[d](Δ_ψ) : (ψφ)^*[d+d′]P(U″) ≅ φ^*[d]P(U), then Δ_φ to P(T) | types match | none |
| 3.2 duality | f = z² on ℂ, c = 0 | pφ_f(ℚ[1]) = ℚ_0, a self-dual skyscraper; for c ≠ 0, U_c ∩ Crit = ∅ | consistent | none |
| 6.2 assumptions | A = Vect_K | δ₁ * δ₁ = [BB → BGL₂] needs no Υ | 2.11 unused | C01 |
| 7.2 one vertex | d, e | p̃ : Gr(d, d+e) → pt; RΓ(Gr, O) = ℂ[0] | O_(BGL_(d+e)) | Check |
| 7.2 derived needed | d = e = 1, L_1 * L_(−1) | weight t₁t₂⁻¹ = (𝔤𝔩₂/𝔟)^∨, so O(−2) = Ω¹_(ℙ¹); H⁰ = 0, H¹ = ℂ | O_(BGL₂)[−1]; p_* alone gives 0 | new Check |
| 7.2 order matters | d = e = 1, L_(−1) * L_1 | O(2) = T_(ℙ¹), H⁰ = 𝔰𝔩₂ (dimension 3), H¹ = 0 | non-commutative; central weight 0 | none |
| 7.2 fibre bound | d = e = 1 | Σ d_i e_i = 1 = dim ℙ¹; R¹ ≠ 0 above | bound sharp | none |
| 7.2 coinduction | a, pr : G × Y → Y | G affine, so a affine; pr flat; a_*pr^* exact | exact right adjoint | none |
| 7.2 §7.4 hypotheses | Rep_(d,e), zero fibres | affine schemes; G_(d,e), G_d flat affine | (d) applies | none |
| pattern | 4.4 Ext complex | (π₁₂)_* along a flat proper projection of derived stacks, with fibrewise RHom stated | not a coherent stack pushforward | none |

## Supplier citations of the changed sections

The changed sections are 3.2, 3.4, 6.2, 7.2 and the Scope paragraph. Headings were checked on main
(2eed295) and, for QuasicoherentSheavesOnPrestacks, at its open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes ("… six operations", "Middle perverse sheaves", "Betti nearby and vanishing cycles") | yes | the duality step is now cited to BBDJS15 |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | — |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes ("Stacks in groupoids …" to "Quotient stacks, …") | yes | — |
| 6.2 | ComplexComparisonPartII §C3.2c | yes ("Algebraicity of the coherent-sheaf stack") | yes | unchanged |
| 6.2 | SchemeAndStackFoundations §4.14 | yes ("Hilbert and Quot schemes") | yes | unchanged |
| 7.2 | SchemeAndStackFoundations §1.21 | yes ("Quotient stacks, line bundles with a section, root stacks") | yes | points of [X/G] as torsors |
| 7.2 | SchemeAndStackFoundations §1.22 | yes ("Quasi-coherent modules on stacks") | yes | abelian category, pullback, pushforward, presentation equivalence |
| 7.2 | SchemeAndStackFoundations §1.22a | yes ("Cohomologically affine morphisms …") | yes | *QCoh.flatBaseChange* |
| 7.2 | SchemeAndStackFoundations §2.6 | yes ("Quasi-coherent cohomology") | yes | flat base change; fibre-dimension vanishing |
| 7.2 | SchemeAndStackFoundations §2.18 | yes ("Derived categories of quasi-coherent complexes") | yes | now used for schemes only |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, open head ("Classical quotient stacks") | yes | (b), (d) |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes ("Verdier quotients, compactness and group actions") | yes | unchanged |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes ("… the singularity category"; "matrix factorizations") | yes | unchanged |
| Scope | SchemeAndStackFoundations §1.22a | yes | yes | says it constructs no higher direct images |

## Notes for the maintainer

- **No names change for other roadmaps.** No section id, layer id or supplier addition changed.
  Two API names and one test name were added in 7.2.
- **New owned result.** 7.2 now owns coherence of Rp_* along its quiver flag morphisms p,
  including their zero fibres, with a route through the atlas. The general derived pushforward on
  algebraic stacks is owned by no roadmap: SchemeAndStackFoundations §1.22a says so, and the Scope
  paragraph records it. A later roadmap that constructs it should replace this route by a citation.
- **Human-review questions.** The review's section for the human reviewers raises scope and
  licence questions. Nothing was changed for them. Its first bullet, "the roadmap proves no
  theorem", is no longer literally true: 7.2's "Proper pushforward" is a proved statement.
