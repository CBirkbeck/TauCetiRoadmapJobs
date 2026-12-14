# Review of ArithmeticDynamics (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 281 changed lines since `c5d46a6`. Accepted with no findings. The six new sections (§§2.23a, 2.28a, 2.28b, 5.36a–5.36c) state their definitions correctly and their Checks recompute; the 29 rewritten Layer 4 *Needs:* lines, the narrowed Layer 4 Dependencies and the four new needs on §2.23a name exactly the sections used. There is one small correction, on how §2.28b cites Schleicher's Definition 2.1, and no format notes; one placement fact is left for the human reviewers.

## C01 — §2.28b cites Schleicher's Definition 2.1 without saying that it normalises at the critical value, not the critical point

In §2.28b a renormalization is a quadratic-like restriction (g^[p], U′, V′) with c ∈ U′. Its little Julia sets are K_i = g^[i](K′), so K₀ = K′ contains the critical point. The source line cites schleicher-1999, Definition 2.1, p. 3, for "Renormalization of a unicritical polynomial, its little Julia set". In that definition the domain U is a neighbourhood of the critical value (arXiv v1, p. 3), and "the little Julia set" is the filled Julia set of the return iterate on that U. So it contains the critical value and is K₁ in this section's indexing, not K₀.

The two normalisations give the same family {K_i} up to a shift of index (K_p = K₀). Primitive, satellite and crossed, the API and the Checks are therefore unaffected. But a reader who checks the citation finds a different domain under the same name, and a different set called *the* little Julia set.

The smallest repair is one clause after the Schleicher locator: "; there U is a neighbourhood of the critical value, so the little Julia set of that definition is K₁ here, and the two choices give the same little Julia sets up to a shift of index".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.23a classes, Checks 1–2 | z² at 0, 1, ∞; z² − z − 1, 2-cycle {1, −1} | multipliers 0, 2, 0; \|2\|₂ = 1/2; λ = 1·(−3) = −3, \|−3\|₃ = 1/3, \|−3\|_p = 1 for p ≠ 3 | True as stated | none |
| §2.23a Checks 3–4 | z² − 1, cycle {0, −1}; z + 1 at ∞ | λ = 0·(−2) = 0; in the chart w = 1/z the map is w/(1 + w), derivative 1 at 0 | True | none |
| §2.23a: λ = 0 iff e_f(Q) ≥ 2 somewhere on the cycle | 1/z² (cycle 0 ↔ ∞); z^p and z^p + z in characteristic p | e = 2, f∘f = z⁴, λ = 0; z^p: e = p, λ = 0; z^p + z: e = 1, λ = 1 | Holds in every characteristic; the critical-point form is correctly confined to characteristic 0 | none |
| §2.23a iterate item | P of exact period n, iterate f^m | period n/gcd(m, n); return time lcm(m, n) = mn/gcd, so multiplier λ^(m/gcd) | True; v(λ)^k compares with 1 as v(λ) does, k ≥ 1 | none |
| §2.28a dichotomy; Check 1 | sequence U_n; z² on ℂ with the chordal uniformity | eventually periodic iff some U_n repeats; Euclidean (fⁿ)′ = 2ⁿz^(2ⁿ−1) unbounded on \|z\| > 1 | True; the chordal choice is needed for {\|z\| > 1} to be Fatou | none |
| §2.28a Checks 2–3 | z + 1; 2z | σ(z + n, w + n) ≤ 2\|z − w\|, Fatou set ℂ, I = ℂ; for 2z, K = {0}, BU = ∅ | True | none |
| §2.28a Check 4 (nonarchimedean) | z², 0 < \|a\| < 1, D = {\|z\| < 1} | \|z² − w²\| ≤ \|z − w\| on D; \|a\|^(2ⁿ) pairwise distinct | True: point components would wander, so excluding the case is justified | none |
| §2.28a: BU in ℝ≥0∞; invariance item | unbounded real sequence; forward and backward routes | ℝ limsup of an unbounded sequence is the junk value 0; open mapping gives preimages near u | Both claims and both routes sound | none |
| §2.28b Check 1 | (z², D(0, 2), D(0, 4)); γ(t) = 2 − t | fibre over 0 has multiplicity 2; K = D̄(0, 1); γ's image (1, 4) ⊇ (1, 2) | True; 0 correctly fails the β condition | none |
| §2.28b Check 2 | z² at period p ≥ 2 around 0 | z^(2^p) vanishes to order 2^p ≥ 4 at 0 | True: never renormalizable | none |
| §2.28b Check 3 | g = z² + 10 on D(0, 9/2), z − 10 on D(10, 9/2) | discs disjoint (10 > 9); g(D(0, 2)) ⊆ D(10, 4); g² = z²; K₁ = D̄(10, 1) | True; primitive at period 2 | none |
| §2.28b Checks 4–5; composition item | period-2 meeting point; towers q₁, q₂, … | g swaps K₀, K₁ so the meeting point is fixed; g^[jp+r](U″) ⊆ g^[r](U′) ⊆ W; p_k ≥ 2^k | True | none |
| §2.28b satellite and β definitions | basilica, rabbit, period-kq satellites; degree-2 external map | little Julia sets meet only at images of β′; the arc condition picks the fixed prime end | Agrees on these examples with McMullen's disjoint and β-types | none |
| §2.28b citation of schleicher-1999, Def. 2.1 (remark target) | Definition 2.1, p. 3 | there U surrounds the critical value; here U′ ∋ c | Same little Julia sets, index shifted by one; the citation does not say so | C01 |
| §5.36a Checks | cocycle biset X × H; S₃ with g = (13), h = (12); trivial action on {∗} | cocycle law = left-action law; (12)(13) ≠ (13)(12); ∗·h = ∗ | True; `IsCancelSMul` (right cancellation) is freeness | none |
| §5.36b basis item; Checks | free B, C with bases X, Y; G ⊗_G G versus G × G | [x·h, c] = [x, y·k] = [x, y]·k; 1 orbit versus \|G\|; d·e orbits | True | none |
| §5.36c adding machine | a with a\|₀ = 1, a\|₁ = a | (a²)\|₀ = (a²)\|₁ = a; (π, (1, a))² = (1, (a, a)) | True | none |
| §5.36c level 2; T(X) ≅ T^d | a at level 2; parent `Fin.tail` of §5.9 | (τ₀, τ₁) = (transposition, 1); 10 ↦ 01; source indexing gives 00 | True; agrees with §5.36 destination indexing | none |
| §5.36c map to `TauCeti.WreathProduct` | g ↦ ((g\|_(σ_g⁻¹y))_y, σ_g); pin product (f, q)(g, r) = (x ↦ f x·g(q⁻¹x), qr) | multiplicativity from the cocycle rule at letters | A homomorphism, as stated | none |
| Layer 4 *Needs:* rewrites (29) and Dependencies | every Layer 2 citation in Layer 4 | 17 sections by title plus §§2.2, 2.4: 19 named; §2.5 needs §§2.2–2.4 | Each rewrite names the cited section; nothing used is left out | none |
| §§2.35, 2.48, 2.50, 2.82 now need §2.23a | the repelling and attracting classes each uses | §2.82's 2-cycle λ = −3 agrees with §2.23a Check 2 | Needs correct; §2.23a precedes all four | none |
| §4.16 (seeded target; only its *Needs:* changed) | F = {±√2} | Δ = −8; Σ_v r_v log\|−8\|_v = log 8 − log 8 = 0 | Matches favre-rivera-letelier-2006, proof of Lemme 5.3, p. 33 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.39 (*Needs:* rewritten) | HeightsRationalPointsAndObstructions §5.17b | yes, on main | yes: adelic model limits | supplier clause unchanged |
| Layer 4 Dependencies | ComplexComparisonPartII §C−1.1 | yes, on main | yes: complex scheme analytification | clause unchanged by the narrowing |
| Layer 4 Dependencies | TropicalAndBerkovichArithmetic §§0.21–0.22, 6.1–6.5 | yes, on main | yes | clause unchanged |
| Layer 4 Dependencies | AlgebraicModuliForArithmeticGeometry §§7.10.2, 7.4 | yes, on main | yes | clause unchanged |
| Layer 4 Dependencies | SchemeAndStackFoundations Layer 5; HeightsRationalPointsAndObstructions §0.16, §§5.17a–f | yes, on main | yes | clauses unchanged |
| §2.23a | PoincareBendixson §2.9; HyperbolicDynamicsAndThermodynamicFormalism §8.13 | yes, at this head (added by this pull request) | yes: topological sinks; hyperbolic sinks | prose pointer, not a need |
| §2.28a | MathematicalBilliards §4.5 | yes, at this head (added by this pull request) | yes: wandering open sets | prose pointer, not a need |
| §2.28b; Scope | PoincareBendixson §§2.10, 2.8 | yes, at this head (added by this pull request) | yes: periodic discs; Lyapunov stability | prose pointers, not needs |
| §5.36c | `TauCeti.WreathProduct` | yes, at the pin | yes: `PermutationWreathProduct D (Perm ι) ι` | product convention matches the stated map |

Overlap check: read EffectiveDiophantineMethods, ArakelovGeometryAndAbelianHeightsPartII, TropicalAndBerkovichArithmetic and HeightsRationalPointsAndObstructions. Nothing is shared with the changed sections. A tree-wide search for bisets, self-similar groups, Fatou components, wandering domains, quadratic-like maps, renormalization and the bungee set finds no other owner. The one other open pull request that touches this README (#5417) merges cleanly with this one. No id is dropped.

`depcheck: 26 roadmaps, 123 edges, 0 problem(s)` (no UPWARD or CYCLE line).

- Source locators checked against the text: 16. These are the 15 new locators (milnor-dynamics-1990 1, bijl-2014 1, osborne-sixsmith-2015 2, douady-hubbard-1985 1, schleicher-1999 2, bartholdi-dudko-2015 5, grigorchuk-nekrashevych-2007 3) and the seeded §4.16 target.
- Library names checked at the pin: every Mathlib name in the new *Needs:* lines resolves, as do `IsCancelSMul` and `TauCeti.WreathProduct`.
- Automatic checks: all pass at this head. The bare `import Mathlib` is form only.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with 11 warnings, all `declaration uses sorry`. The file is unchanged since the merge base.
- Record check: 244 insertions and 37 deletions, all in the README. No layer, heading or id is removed or retitled.
- Range citations: no `§§a–b` range in another roadmap spans a new id.
- Pull request text: this roadmap's row, the Layer 4 note (29 lines, 19 sections), the cycle and ReductiveGroups notes and the two open points match the head. No change to this folder is left unstated.

Source independence: changed passages only. 11 new passages were compared with 8 sources (milnor-dynamics-1990, bijl-2014, osborne-sixsmith-2015, douady-hubbard-1985, schleicher-1999, bartholdi-dudko-2015, grigorchuk-nekrashevych-2007, favre-rivera-letelier-2006). Nothing is shared beyond the forced formulas and standard terms. Contents were not compared, since no layer was added, removed or reordered. The largest locator share of the new text is bartholdi-dudko-2015 (5 of 15); README-wide it is demarco-krieger-ye-2020 (64 of 854).

Research link: Layer 4 is the adelic equidistribution of Favre–Rivera-Letelier (2006) and Yuan (2008), which DeMarco–Krieger–Ye (2020) use for uniform Legendre torsion bounds. The new sections define the renormalization notions of Douady–Hubbard (1985) and Schleicher (1999) and the bisets of Bartholdi–Dudko (2015). This rests on the README summary and its References.

## Not verifiable

- Seeded sample: of the fifteen targets only §4.16 lies in the changed lines, and only its *Needs:* line changed. The other fourteen were not reopened. The demarco-krieger-ye-2020 (2.16) and fili2017 (16) texts were fetched but not opened, because their targets are untouched.
- The satellite and β-fixed-point definitions of §2.28b were checked against the basilica, the rabbit and period-kq satellites by hand, not against a formal proof that they agree with McMullen's β-type in general. The README presents them as modelled on that type, not as equivalent to it.

Automatic checks set aside as false positives: a re-run of the checks without this pull request's folder list reported 13 files in its ten other roadmap folders as changes outside the folder. They belong to this pull request and are reviewed separately. The citation resolver's two leads ("Surfaces §§1.9", a book locator, and the `BerkovichAnalyticSpace.…` names) are in untouched text and were passed by earlier reviews.

## Source issues

- none

## For the human reviewers

- §§2.28a–2.28b (Fatou components of entire functions, renormalization of holomorphic maps) and §§5.36a–5.36c (bisets of arbitrary groups, self-similar groups) are placed in ArithmeticDynamics by its Scope. No other roadmap states them. ReductiveGroups Layer 7d now cites §§5.36a–5.36b.
