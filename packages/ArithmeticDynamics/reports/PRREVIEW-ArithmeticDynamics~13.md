# Review of ArithmeticDynamics (pull request #6303 at 1b63863)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 281 changed lines since `c5d46a6`. Accepted with no findings: the folder is unchanged since the previous review, and the six new sections (§§2.23a, 2.28a, 2.28b, 5.36a–5.36c), the 29 rewritten Layer 4 *Needs:* lines, the narrowed Layer 4 Dependencies and the four new needs on §2.23a were recomputed and hold. One small correction remains, carried over unrepaired from the previous review (how §2.28b cites Schleicher's Definition 2.1); there are no format notes, and one placement fact is left for the human reviewers.

## C01 — §2.28b cites Schleicher's Definition 2.1 without saying that it normalises at the critical value, not the critical point

This is the previous review's C01; the source line of §2.28b is unchanged, so it is not repaired.

In §2.28b a renormalization is a quadratic-like restriction (g^[p], U′, V′) with c ∈ U′, so K₀ = K′ contains the critical point. The source line cites schleicher-1999, Definition 2.1, p. 3, for "Renormalization of a unicritical polynomial, its little Julia set". In that definition the domain U is a neighbourhood of the critical value (schleicher-1999 line 118), and "the little Julia set" is the filled Julia set of the return iterate on that U: it contains the critical value and is K₁ in this section's indexing, not K₀. The two normalisations give the same family {K_i} up to a shift of index (K_p = K₀), so primitive, satellite and crossed, the API and the Checks are unaffected; but a reader who opens the citation finds another domain under the same name and another set called the little Julia set.

The smallest repair is one clause after the Schleicher locator: "; there U is a neighbourhood of the critical value, so the little Julia set of that definition is K₁ here, and the two choices give the same little Julia sets up to a shift of index".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.23a classes, Checks 1–2 | z² at 0, 1, ∞; z² − z − 1 on {1, −1} | multipliers 0, 2, 0; \|2\|₂ = 1/2; λ = 1·(−3) = −3, \|−3\|₃ = 1/3 | True | none |
| §2.23a Checks 3–4 | z² − 1 on {0, −1}; z + 1 at ∞ | λ = 0·(−2) = 0; chart w = 1/z gives w/(1 + w), derivative 1 at 0 | True | none |
| §2.23a: λ = 0 iff some e_f(Q) ≥ 2 | z^p, z^p + z in characteristic p; degree 1 | z^p: e = p, λ = 0; z^p + z: e = 1, λ = 1; degree 1: e = 1, no critical point | Holds in every characteristic; critical-point form kept to characteristic 0 | none |
| §2.23a iterate item | exact period n, iterate f^m | period n/gcd; return time mn/gcd, multiplier λ^(m/gcd), exponent ≥ 1 | Class unchanged | none |
| §2.28a dichotomy | sequence (U_n) | U_i = U_j for some i < j iff eventually periodic iff not pairwise distinct | Exclusive and exhaustive | none |
| §2.28a forward invariance route | f nonconstant entire, u in an equicontinuity domain | y near f(u) is f(u′), u′ near u; σ(fⁿy, fⁿf(u)) = σ(fⁿ⁺¹u′, fⁿ⁺¹u) < ε | Route sound | none |
| §2.28a Checks 1–3 | z², z + 1, 2z | K = D̄(0,1), I = {\|z\| > 1}, BU = ∅; σ(z+n, w+n) ≤ 2\|z−w\|; K = {0}, I = ℂ∖{0} | True | none |
| §2.28a Check 4; BU in ℝ≥0∞ | z², 0 < \|a\| < 1; unbounded real sequence | \|z² − w²\| ≤ \|z − w\| on the open unit disc; \|a\|^(2ⁿ) distinct; real limsup is the junk value 0 | True | none |
| §2.28b β-fixed point | degree-2 external map on 1 < \|w\| < R; z² | an arc with γ ⊆ g(γ) lands at angle θ = 2θ, so θ = 0; for z², (1, 2) ⊆ (1, 4) | Picks β, rejects 0 and α | none |
| §2.28b Checks 2–3 | z² at period p ≥ 2; g = z² + 10, z − 10 | order 2^p ≥ 4 > 2; discs disjoint (10 > 9), g(D(0,2)) ⊆ D(10,4), g² = z², K₁ = D̄(10,1) | True; primitive | none |
| §2.28b Check 4; tower item | period 2; relative periods q_k ≥ 2 | K₀ ∩ K₁ ≠ ∅ forces β′ = g(β′); g^[jp+r](U″) ⊆ g^[r](U′) ⊆ W; p_k ≥ 2^k | True | none |
| §2.28b citation of schleicher-1999, Def. 2.1 | Definition 2.1, p. 3 | source: U around the critical value; README: U′ ∋ c | Same sets, index shifted by one | C01 |
| §5.36a Checks | cocycle biset X × H; nonabelian G, b·h = h⁻¹b | (g₁g₂)·(x,h) second entry c(g₁,g₂x)c(g₂,x)h; h⁻¹g versus gh⁻¹ | True | none |
| §5.36b basis and Checks | free B, C; G ⊗_G G versus G × G | [x·h, c] = [x, y·k] = [x, y]·k; freeness from freeness on B then C; 1 orbit versus \|G\| | True | none |
| §5.36c recursion and cocycle | g·[x, w] | [g(x)·g\|_x, w] = [g(x), g\|_x(w)·(g\|_x)\|_w]; gh·v = g(h(v))·g\|_(h(v))·h\|_v | True | none |
| §5.36c wreath product and map to `TauCeti.WreathProduct` | three-fold product; pin law (f,q)(g,r) = (x ↦ f x·g(q⁻¹x), qr) | both bracketings give a_(τρx)·b_(ρx)·c_x; image of product and product of images both y ↦ a_(σ⁻¹y)·b_(τ⁻¹σ⁻¹y) | Group; isomorphism as stated | none |
| §5.36c adding machine, level 2 | a\|₀ = 1, a\|₁ = a | (a²)\|₀ = (a²)\|₁ = a; (π,(1,a))² = (1,(a,a)); 10 ↦ 01 with (τ₀, τ₁) = (swap, 1); source indexing gives 00 | True; agrees with §5.36 | none |
| §5.36c T(X) ≅ T^d | x₁ at index n − 1, x_n at index 0 | deleting x_n is `Fin.tail` of §5.9; root letter at index n − 1 | Matches §5.9 | none |
| Layer 4 *Needs:* rewrites and Dependencies | every Layer 2 citation in Layer 4 | 29 lines now cite §2.3 or §2.5 (titles of §2.3, §2.5 match); 19 Layer 2 sections cited, 19 named | Nothing used is left out | none |
| §§2.35, 2.48, 2.50, 2.82 need §2.23a | classes each uses | §2.82's 2-cycle λ = −3 as in §2.23a Check 2; §2.23a precedes all four | Needs correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.39 (*Needs:* rewritten) | HeightsRationalPointsAndObstructions §5.17b | yes, on main | yes | supplier clause unchanged |
| Layer 4 Dependencies | ComplexComparisonPartII §C−1.1; TropicalAndBerkovichArithmetic §§0.21–0.22, 6.1–6.5; AlgebraicModuliForArithmeticGeometry §§7.10.2, 7.4; SchemeAndStackFoundations Layer 5; HeightsRationalPointsAndObstructions §0.16, §§5.17a–f | yes, on main | yes | clauses unchanged by the narrowing |
| §2.23a | PoincareBendixson §2.9; HyperbolicDynamicsAndThermodynamicFormalism §8.13 | yes, at this head (2.9 Sinks; 8.13 Hyperbolic sinks and their basins) | yes | prose pointers, not needs |
| §2.28a | MathematicalBilliards §4.5 | yes, at this head (4.5 Wandering open sets) | yes | prose pointer |
| §2.28b; Scope | PoincareBendixson §§2.10, 2.8 | yes, at this head (periodic discs; Lyapunov stable points) | yes | prose pointers |
| §5.36c | `TauCeti.WreathProduct` | yes, at the pin, `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean` | yes | product convention matches the stated map |

Overlap check: read EffectiveDiophantineMethods, ArakelovGeometryAndAbelianHeightsPartII, HeightsRationalPointsAndObstructions; nothing shared with the changed sections. A search of main and the open heads for bisets, self-similar groups, wandering domains, quadratic-like maps, the bungee set and superattracting cycles finds no other owner (ReductiveGroups cites §§5.36a–5.36b; the pinned libraries have none of them). The one other open pull request touching this README (#5417) merges cleanly; no id is dropped.

`depcheck: 27 roadmaps, 127 edges, 0 problem(s)` (no UPWARD or CYCLE line).

- Previous review: no findings; its C01 is not repaired (the folder is unchanged since that head) and is raised again above.
- Source locators checked against the text: 15, all the locators the change adds (milnor-dynamics-1990 §3 p. 3-4, line 704; bijl-2014 §1 p. 2, line 65; osborne-sixsmith-2015 pp. 1–2 and p. 16, lines 30–65 and 725; douady-hubbard-1985 pp. 294–295; schleicher-1999 pp. 3–4, lines 116–142; bartholdi-dudko-2015 §2, pp. 3–7; grigorchuk-nekrashevych-2007 pp. 5–6).
- Library declarations opened at the pin: `IsCancelSMul` (`Mathlib/Algebra/Group/Action/Defs.lean`), `uniformSpaceOfCompactR1`, `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`, `Function.minimalPeriod_iterate_eq_div_gcd`, `analyticOrderAt`, `connectedComponentIn`, `UniformEquicontinuousOn`, `IsProperMap`, `Function.iterate_mul`, `TauCeti.WreathProduct`.
- Automatic checks: all pass at this head; the bare `import Mathlib` is form only.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with 11 warnings, all `declaration uses sorry`. The file is unchanged since the merge base, so no signature or padding probe was needed.
- Record check: 244 insertions and 37 deletions, all in the README; no layer, heading or id removed or retitled; nothing changed outside the pull request's own folders.
- Pull request text: this roadmap's row, the Layer 4 note (29 lines, 19 sections), the cycle note, the ReductiveGroups note and the two open points agree with the head.

Source independence: changed passages only; 11 new passages compared with 7 sources (milnor-dynamics-1990, bijl-2014, osborne-sixsmith-2015, douady-hubbard-1985, schleicher-1999, bartholdi-dudko-2015, grigorchuk-nekrashevych-2007), none shared beyond forced formulas and standard terms; largest share of the new locators bartholdi-dudko-2015, 5 of 15; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4 is the adelic equidistribution of Favre–Rivera-Letelier (2006) used by DeMarco–Krieger–Ye (2020) for uniform torsion bounds; the new sections define the renormalization notions of Douady–Hubbard (1985) and Schleicher (1999) and the bisets of Bartholdi–Dudko (2015). Rests on the README summary and References.

## Not verifiable

- Seeded sample: none of the fifteen targets lies in a passage the change adds, alters or affects (the changed Layer 4 sections are §§4.6–4.36, 4.39, 4.43, 4.56, 4.57 and 4.62, and only their *Needs:* lines), so none was reopened.
- That the satellite and β-fixed-point definitions of §2.28b agree in general with McMullen's β-type was checked on the external-map argument and on examples, not against McMullen's book, which was not read; the README presents them as modelled on that type.

Automatic checks set aside as false positives: the citation resolver's leads (a "Surfaces §§1.9" reading of a book locator, and four `BerkovichAnalyticSpace.…` names) lie in untouched text that the change does not affect.

## Source issues

- none

## For the human reviewers

- §§2.28a–2.28b (Fatou components of entire functions, renormalization of holomorphic maps) and §§5.36a–5.36c (bisets of arbitrary groups, self-similar groups) are placed in ArithmeticDynamics by its Scope; no other roadmap states them, and ReductiveGroups Layer 7d cites §§5.36a–5.36b.
