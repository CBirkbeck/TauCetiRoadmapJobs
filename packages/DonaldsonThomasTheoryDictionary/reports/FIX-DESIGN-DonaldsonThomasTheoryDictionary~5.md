# FIX-DESIGN-DonaldsonThomasTheoryDictionary~5

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~4 (F01–F02, C01–C03, N01–N02).
Every finding was checked against the sources and the suppliers on main. Files changed:
`design/README.md`, `design/plan.json` and `sources.toml`, relative to
`packages/DonaldsonThomasTheoryDictionary/`.

## F01 (P2) — applied

4.4 "M_X^rig is the rigidification of the classical truncation" → "Let U be an open substack of the
classical truncation that is an algebraic stack and contains no zero object", e.g. universally
gluable complexes with no zero fibre (LIE06; TV07). On U the scalars are a closed flat subgroup, so
AlgebraicModuliForArithmeticGeometry §5.1 applies. Both review instances are in the text.

## F02 (P2) — applied

10.1 gains "The stack of objects": the varieties Y_i with GL(N_i)-actions and their stabilisers
(KS08 §3.2). 10.4 gains M^(G,μ)(Y) and M^μ(Ob(C)) (KS08 §4.2), states w as an element of
M^μ(Ob(C)) (Definition 17), and gives ∫_Z f = [X ×_(Y_i) Z]/[GL(N_i)]. A new spherical Check gives
𝕃^(n²/2)/[GL(n)]. Needs: 6.2 → 6.1.

## C01 (small correction) — applied

10.2's bullet on KS08's Milnor fibre now says three things. W^min_E is a formal germ, and its n-jets
see only terms of degree ≤ n (KS08 §4.3, footnote 15). MF(E) does not change under a formal change of
coordinates fixing the origin. MF₀(0) = 0, so MF(E) = 0 when Ext¹(E, E) = 0.

## C02 (small correction) — applied

9.2 "Instances and pairs": "is an instance" → "the construction applies to M_X … These data do not
satisfy Assumption 4.4 (higher stack; class 0 contains O_X ⊕ O_X[1])", with Definition 4.5 and
Theorem 4.6 unchanged (JOY21 Remark 4.10). The first Check now uses only the zero object 0 : pt → 𝔐₀.
The Perf(pt) remark now compares two instances.

## C03 (small correction) — applied

The last 10.4 Check, "(KS08, after Definition 17)", now reads "In the quotient … by the equivalence
relation of KS08 §4.5". It depends only on the rank and the determinant modulo squares (§5.1, J₂),
and KS08 Question 1 is given as the reason. The Coefficients bullet defines D̄^μ and puts the
quantum torus and the invariants over it.

## N01 (format note) — applied

Overview: "Five supplier additions are owed: …" → "This roadmap adds five sections to its suppliers:
…", with the same five subjects.

## N02 (format note) — applied differently

The two are not the same ring, so neither suggested fix fits. KS08's M^μ is 10.2's group
M^μ̂_(Spec k) with Looijenga's convolution product (KS08 p. 68); DL01 multiplies by fibre product
(DL01 p. 6). The Coefficients bullet now says this, and a new Check separates the two products.

## Evidence for the findings

Line numbers refer to the worker's extractions.

- **F01.** AlgebraicModuliForArithmeticGeometry §5.1 on main applies to "an algebraic stack X locally
  of finite presentation over S" with "a closed subgroup `G⊂I_X` that is flat and finitely presented
  over X". At the zero object Aut(0) = 1, so the scalars have kernel 𝔾_m there. The source agrees.
  JOY21 Definition 4.7 (JOY21 lines 3159–3176, pp. 71–72) says the action is trivial on 𝔐₀ and free
  elsewhere, and takes a 2-co-Cartesian quotient.
- **F01, the repair.**
  - LIE06 Proposition 2.1.9 (line 233, p. 6) gives the fibre criterion for universal gluability.
    LIE06 Theorem 4.2.1 (line 1303, p. 25) makes these complexes an Artin stack locally of finite
    presentation. LIE06 Lemma 4.3.2 (line 1335, p. 26) shows that its inertia is represented by
    separated morphisms of finite type.
  - TV07's introduction (lines 316–319) places the stack as an open substack of the truncation of
    RPerf(X).
  - The closedness and openness claims in the bullet are mine. Over a Noetherian local base, for E
    universally gluable with E_t ≠ 0, the minimal model of Rf_*RHom(E, E) is free in degrees ≥ 0,
    and id_E is a unimodular element of its degree-0 term. So λ ↦ λ·id_E is a closed immersion of 𝔸¹
    into the endomorphisms, and id_(E_p) ≠ 0 at every generization p. The nonzero locus is therefore
    closed (the image of the support) and stable under generization, hence also open.
  - Witness that gluability is needed for the scalars too: over k[ε]/(ε²), the complex
    [R --ε--> R] has ε·id null-homotopic, so 1 + ε acts trivially. Its fibre is k ⊕ k[1], which is
    not gluable, so U excludes it.
- **F02.**
  - KS08 §3.2 (lines 1957–1996, pp. 51–52) gives the Y_i, the GL(N_i)-actions, stabilisers
    Ext⁰(E, E)^×, and a bijection for every extension k′.
  - §6.2 Step 2 (lines 3426–3449, pp. 92–93) gives M^μ(Ob(C)) = Π_i M^(GL(N_i),μ)(Y_i)[𝕃⁻¹, 𝕃^(1/2)]
    and the integral formula.
  - §4.2 (lines 2351–2362, pp. 62–63) gives the generators and the relations.
  - §6.2 Step 5 (lines 3521–3542, p. 95) says A^mot_V depends only on w̄.
  - §6.4 (lines 3807–3830, pp. 102–103) gives 𝕃^(n²/2)/[GL(n)] and the quantum dilogarithm.
  - I rendered PDF pages 92–94 to read the overlines. D̄^μ and the bar on M^μ(Ob(C)) are there, and
    R_Γ := R_(Γ, D̄^μ) on p. 94.
- **C01.** KS08 §4.3 (lines 2490–2494, p. 66) covers a formal germ on a smooth formal scheme, and sets
  aside the zero function because "the Milnor fiber would be empty". Footnote 15 (line 2528, p. 67)
  says the formula works in the formal setting.
- **C02.** JOY21 Assumption 4.4 (d) (lines 3086–3097) says 𝔐₀ = {[0]}. JOY21 Remark 4.10 (lines
  3267–3284, p. 74) lists three failures for derived categories: higher stacks, 𝔐₀ ≠ {0}, and (g)
  at α = 0. It says these "do not affect Definition 4.5 and Theorem 4.6".
- **C03.** KS08 §4.5 Definition 12 (lines 2770–2774, p. 74) and its equivariant form (lines
  2775–2795, pp. 74–75) define the relation. KS08 §5.1 (lines 2888–2947, pp. 77–79) gives
  I : J₂(X) → (M̄^μ(X)[𝕃^(±1/2)])^×. Question 1 is on p. 78, and the bar on Ī(h) and w̄ is on p. 93
  (rendered).
- **N02.** DL01 (lines 258–259) defines the product by fibre product over S. KS08 (line 2510, p. 67)
  calls Looijenga's product "different from the one defined above", and sets
  M^μ(X) := (Mot^μ(X), exotic product) on p. 68 (line 2543).

## Checks

- **Dependency check.** I ran the brief's command after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line, and the edge count is unchanged. The new citations
  (SchemeAndStackFoundations §1.19, MotivesAndAlgebraicCycles §§1.7 and 2.3) go to suppliers that
  were already cited. `roadmaps resolve` finds no unresolved citation and no unknown Lean name.
- **plan.json.** The statements, API lists, tests and locators of 4.4, 9.2, 10.1, 10.2 and 10.4 were
  regenerated from the README with the round-4 sync script. I edited these entries by hand:
  - 4.4 prerequisites: added SchemeAndStackFoundations §1.19.
  - 10.4 prerequisites: `target:6.2` → `target:6.1`, and added MotivesAndAlgebraicCycles §1.7 and
    §2.3.
  - Supplier entries: MotivesAndAlgebraicCycles (§1.7, §2.3) and AlgebraicModuliForArithmeticGeometry
    (the §5.1 hypotheses).

  `validate_plan` returns `[]` and reports "12 layers, 39 targets, 170 tests, 5 gaps (5 for
  suppliers)". That is 2 more tests than before: `convolution_not_fibre_product` and
  `one_spherical_object_quantum_dilogarithm`. The README and the plan agree; the only difference is
  the 0.2 locator, which is hand-made by design. The file keeps the `indent=1` form.
- **sources.toml.** `cited_for` of LIE06 adds 4.4, and of DL01 adds 10.4. A script confirms that every
  `cited_for` matches the sections citing the key. No source was fetched, because all the cited
  texts are in the cache.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated or `#check`ed.
- **Form.**
  - No added line exceeds 100 characters, and no continuation line begins with a list or quote
    marker.
  - The README has no LaTeX, machine path or source line number.
  - Section tags and ids are unchanged.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 4.4 U and the scalars | E = 0; E = O_X ⊕ O_X[1]; E = O_X on a curve; O_p ⊕ O_q | Aut(0) = 1, so the kernel is 𝔾_m; Ext^(−1) ⊇ H⁰(O_X) = k ≠ 0; Aut(O_X) = 𝔾_m, so the quotient is a point of Pic; Aut = 𝔾_m² with diagonal scalars, quotient 𝔾_m | first two excluded, last two in U | F01 |
| 4.4 scalars over a nonreduced base | R = k[ε]/(ε²), E = [R --ε--> R] | ε·id = dh + hd with h = 1, so 1 + ε ↦ id; fibre k ⊕ k[1], Ext^(−1) ≠ 0 | not gluable, outside U | none |
| 4.4 Check at a point | E = k on X = Spec k; E = 0 | 𝔾_m → Aut(k) = 𝔾_m is the identity; 𝔾_m → Aut(0) = 1 | Check corrected | zero-object clause |
| 9.2 vacuum Check | E• at (0, F), (F, 0) | P ≅ P ⊕ P gives fibre dimensions d = 2d, so 0; RHom(0, F) = 0 directly | ok | reworded |
| 9.2 class-0 component of M_pt | ℂ ⊕ ℂ[1]; ℂ^(n+1) ⊕ ℂ[1] | χ = 1 − 1 = 0; χ = n + 1 − 1 = n | 𝔐₀ ≠ pt, 𝔐_n ≠ BGL_n | C02 |
| 10.1 stack of objects | spherical E^(⊕n); 1-dim modules of k⟨x⟩ | stabiliser GL(n) = Ext⁰(E^⊕n, E^⊕n)^×; Y = 𝔸¹, GL₁ acting trivially, stabiliser 𝔾_m = End(M)^× | ok | new bullet |
| 10.2 formal germ | f = 0; f = x² + x¹⁰⁰; f = x²·(1 + x) | Z = 0, so S = 0; for n < 100 the jets see only x²; x ↦ x(1 + x)^(1/2) gives x², with S = [μ₂] both ways | ok | C01 |
| 10.4 product (new Check) | (1 − [μ₂])²; xy at 0 | μ₂ × μ₂ is 2 free orbits, so fibre product gives 1 − 2[μ₂] + 2[μ₂] = 1; [X_(n,1)] = (n − 1)(𝕃 − 1)𝕃ⁿ, Σ(n − 1)uⁿ = u²/(1 − u)² → 1, S = 1 − 𝕃, 1 − S = 𝕃 ≠ 1 | fibre product fails Thom–Sebastiani | N02 |
| 10.4 D^μ | 𝕃 invertible in M^μ̂ | 𝕃^(1/2) has inverse 𝕃^(1/2)·𝕃⁻¹ | quantum torus defined | 𝕃^(−1/2) → 𝕃^(1/2) |
| 10.4 integral | orbit GL(N)/GL(n); N = n; X = pt, trivial GL(N) | [GL(N)/GL(n)]/[GL(N)] = 1/[GL(n)] since GL(n) is special; [pt]/[GL(n)]; [BGL_N] = [GL_N]⁻¹ (6.1 Check) | ok | new bullet |
| 10.4 spherical Check | n = 0, 1, 2 | 1; 𝕃^(1/2)/(𝕃 − 1); 𝕃²/((𝕃² − 1)(𝕃² − 𝕃)); pointwise 𝕃^(1/2) is off by 𝕃 − 1 | matches KS08 E(𝕃^(1/2), ê) | F02 |
| 10.4 independence of Q_E | x² vs 2x² over ℚ; x₁² + x₂² vs 2x₁² + ½x₂² | determinants 1 and 2 differ mod squares (different J₂ class); determinants 1 and 1, same J₂ class, equal only in the quotient | ok | C03 |
| 10.4 quantum torus over C | ScatteringDiagrams §4.3 | R commutative, q ∈ Rˣ; 𝕃^(1/2) ∈ Cˣ; skew integral forms are alternating, 2⟨γ, γ⟩ = 0 | ok | D^μ → C |

## Supplier citations of the changed sections

I checked these on main. "Read" means I read the statement; "heading" means I confirmed the section
and its title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | SchemeAndStackFoundations §1.19 | yes | yes, heading: representable morphisms, algebraic stacks and Deligne–Mumford stacks | U is an algebraic stack |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | yes | yes, read: algebraic stack locally of finite presentation, closed flat finitely presented subgroup of I_X | now met by U (F01) |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3; SchemeKTheoryOperations §1.3; ComplexComparisonPartII §C3.2c; SchemeAndStackFoundations §2.18 | yes | yes, headings (unchanged citations) | — |
| 9.2 | CharacteristicClasses C3.2 | yes | yes, heading (unchanged) | — |
| 10.1 | DGAInfinity §2.3, §3.4, §9.2 | yes | yes, read in round 4 (unchanged) | — |
| 10.2 | JetSchemesAndArcSpaces §4.1; MotivesAndAlgebraicCycles §4.20 | yes | yes, headings (unchanged) | — |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | yes | yes, read: `MotiveMod I` for an adequate relation I, by the Karoubi construction | — |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | yes | yes, read: `HomTrivial_H`, adequacy of homological equivalence | KS08 uses de Rham; the choice is immaterial |
| 10.4 | ScatteringDiagrams §0.3, §4.3 | yes | yes, read §4.3: R commutative, q ∈ Rˣ, twist q^(β(p,p′)) = `TauCeti.twistedMonoidAlgebra` | covers a general C |
| 10.4 | BridgelandStability §3.1 | yes | yes, heading: the support property (unchanged) | — |

The pinned Tau Ceti declaration `TauCeti.twistedMonoidAlgebra`
(`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`) is stated over a `CommSemiring k`.

## Notes for the maintainer

- **Ownership.** I searched main and the open heads for these objects by name: "Looijenga" (only
  Looijenga pairs in LogCalabiYauPairs and a cohomology paper in MotivicStructuresInModuliOfCurves),
  "monodromic Grothendieck", "universally gluable", "equivariant motivic function" and "quantum
  dilogarithm" (only Hutchinson's cyclic dilogarithm). None has another owner. This roadmap keeps
  them as dictionary definitions in 4.4, 10.1 and 10.4.
- **No new roadmap edge.** No supplier roadmap, target or layer was added or removed. 10.4 rests on
  6.1 instead of 6.2: it uses the class of a quotient stack, not the Hall product.
- **Plan names.** There is one new API entry in 10.1 (`stackOfObjects`) and two in 10.4
  (`motivicFunctionsOnObjects`, `integral`). There are two new tests in 10.4. Every changed Check
  kept its test name.
- **The human-review section** of the review lists no findings, and nothing was changed because of
  it.
- **Untrusted text.** I read the review as data. It contains no instruction-like text.
