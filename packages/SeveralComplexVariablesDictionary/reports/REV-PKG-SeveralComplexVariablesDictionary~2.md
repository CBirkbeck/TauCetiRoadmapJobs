<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8042416863 -->
Review (claude) of e4fe24f

Verdict: accepted

**Source independence:** 16 passages compared with 13 sources this round, none shared beyond definitions whose quantifiers the mathematics forces (the Oka property of §2.6 beside Kus24, the gluing datum of §1.5 beside KS12); largest share GS26, 38 of 165 locators; contents compared with GS26: independent (§§1.1–1.10 draw on its §§3.3, 1.1, 3.1, 3.5–3.6, 3.2, 3.4, 4.1 in that order, with §§1.4–1.5 from PS04 and KS12).

**Research link:** the vocabulary states the main theorems of Gunningham–Safronov 2026, Kusakabe 2024, Bera–Verma 2024, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024; rests on the README's Downstream consumers and on those texts, read.

**Scope:** mainstream mathematics — Duke Math. J. (GS26, Kim25, KLMM26, SX25), Ann. of Math. (Kus24, FdBP24, KV14), Invent. Math. (BV24), IMRN (PS04), Astérisque (KS12), Adv. Math. (DS07); venues read from the filed DOIs and the texts' front matter, not from publishers' pages.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: both findings of the earlier round are repaired (the route of Grauert's direct image theorem no longer claims a derivation from Schwartz's theorem, and the unit on holomorphic vector fields now assumes finite dimension), and the adversarial pass over the repaired passages and the fifteen sampled sections found no false or unsupported statement. `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes in one tactic. There are two small corrections and one format note, none blocking.

## C01 — The definition of topological type in FdBP24 stands after Question 1.2, not before it

§4.5 (line 1242) and the FdBP24 entry of `sources.toml` cite "FdBP24 §1.3, Question 1.2 and the definition before it". In the text the question comes first and the sentence defining "the same topological type" by a germ of a homeomorphism carrying `V(f)` onto `V(g)` follows it (FdBP24 lines 251–254). A reader who looks above Question 1.2 finds the history of Zariski's questions and no definition. Write "Question 1.2 and the definition after it" in both places.

## C02 — In the third Check of §3.3 the step "each one-dimensional factor is biholomorphic to `Δ`" needs more of MilSVI than Theorem 1.25

The Check (lines 908–909) credits that step to MilSVI Theorem 1.25, which classifies irreducible hermitian symmetric domains (MilSVI line 893, printed p. 20). A factor of the decomposition is a bounded symmetric domain in the sense of §3.2, and the classification applies to it only once it is known to be a hermitian symmetric domain; that passage is MilSVI Theorem 1.3 with the paragraph after its proof, printed p. 11 (the Bergman metric is invariant, so a bounded symmetric domain is hermitian symmetric for it; MilSVI lines 423 and 468–470). The earlier round asked this as a question; I read the passage and it is the missing link. Cite "MilSVI Theorem 1.3 and the paragraph after its proof, p. 11, with Theorem 1.25". The conclusion of the Check (the ball is not a bidisc, by the isotropy groups) is unaffected.

## N01 — Four *Needs:* lines name a supplier section by its layer and in words

§§2.1, 2.2, 2.6 and 4.6 (lines 622, 650, 743, 1308–1310) read "ComplexComparisonPartII Layer C-1 (its section on …)", "Layer C0 (its section on …)" and "Layer C1 (its section on …)", while the prose, the Dependencies paragraphs and the supplier contracts cite §C-1.6, §C0.8 and §C1.10. That is the form the text can take while the three units are not yet in the supplier; once they stand there the lines should read `ComplexComparisonPartII §C-1.6`, `§C0.8` and `§C1.10`.

## Repairs of the earlier round

| earlier remark | status | the repaired passage |
|---|---|---|
| F01 (P2), route of §C1.10 | repaired | The route now says the Cartan–Serre argument "does not pass to an open `W ⊆ Y` that is not a point", that "the passage from a point to a base is a relative finiteness theorem for complexes of Fréchet modules over the algebra `O(W)` of a polydisc `W`", and that "it is part of this target and is not `schwartzFiniteness`". Tested on `f = id_ℂ`, `W = D(0, 2)`, `W′ = D(0, 1)`: `O(W) → O(W′)` misses `1/(z − 3/2)`, as the new text allows; on `Y` a point it reduces to `cartanSerreFiniteness`. |
| F02 (P2), finite dimension in §C-1.6 | repaired | "On a finite-dimensional complex manifold `Y`, a Mathlib manifold modelled on `𝓘(ℂ, E)` with `E` a finite-dimensional complex normed space"; the three "Prove" bullets each say "finite-dimensional"; the `c₀` derivation is a negative-control Check. |
| C01, layer citations | answered with a reason that holds | The lines keep the layer and name the single section in words; see N01. |
| C02, SY25 and GR84 uncited | repaired | §4.6: "(ComplexComparisonPartII §C1.10; SY25 Theorem 0.1, with its earlier proofs and Shen–Yu's route in the two paragraphs after it; GR84 Chapter 10)". |
| C03, PP16 locator | repaired | "PP16 Theorem 2.40 and the remark after Definition 2.41 that Hironaka's proof extends to complex analytic germs" (README, unit §C0.8, manifest). |
| C04, Kus24 locator in §C-1.6 | repaired | "Definition 2.1, the paragraph after Definition 2.2 and Definition 3.1". |
| C05, ComplexManifolds contract | repaired | "§1.1 (the underlying real manifold; §2.1), §§7.1, 7.3 and 7.5 (…; §§1.1, 1.2, 2.3)". |
| C06, bullet reference in §3.5 | repaired | "as the fourth bullet says". |
| C07, consumer with no README | repaired | "a roadmap on entire curves in varieties of general type would compare …". |
| N01, §3.1 | repaired | "which also records the pseudodistance laws of the first bullet". |

The repaired patterns were looked for elsewhere: no other statement of the package or of the units is made on a manifold of unrestricted dimension (Conventions 1 fix `finrank ℂ E = n`; the Lean declarations of §3.1 take any `E`, and their statements hold there, see the table); no other route derives a relative statement from an absolute one; the remaining bullet references and contract entries agree with the *Needs:* lines.

## Supplier citations

Every section is new, so every citation was resolved again, on main or, for DonaldsonThomasTheoryDictionary, at its open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 2; §§4.2, 4.6 | ComplexComparisonPartII §C-1.1 | yes | yes | `ComplexAnalyticSpace`, local models, non-Hausdorff spaces allowed |
| §§1.1, 1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | analytification (comparison and a Check) |
| §1.1 | ComplexComparisonPartII §C5.1 | yes | yes | algebraic differential operators |
| §§1.7, 4.6 | ComplexComparisonPartII §C0.1 | yes | yes | coherent analytic modules |
| §4.6 | ComplexComparisonPartII §§C0.5, C1.9 | yes | yes | exchange map and `properSchemeGagaPushforward` (a Check) |
| §4.6 | ComplexComparisonPartII §C0.6 | yes | yes | `analyticSetGeometry`: global irreducible components on Hausdorff second-countable spaces, finite normalization |
| §§2.1, 2.2, 2.6 | ComplexComparisonPartII §C-1.6 | added by this package | yes | Layer C-1 ends at §C-1.5; the id is free and mentioned nowhere in the supplier |
| §4.6 | ComplexComparisonPartII §C0.8 | added by this package | yes | Layer C0 ends at §C0.7 |
| §4.6 | ComplexComparisonPartII §C1.10 | added by this package | yes | Layer C1 ends at §C1.9 |
| Conventions 3, 9; §§1.1, 1.2, 2.1, 2.3 | ComplexManifolds §§1.1, 7.1, 7.3, 7.5, Milestones 2 and 7 | yes | yes | |
| §§1.1, 1.2, 3.6, 4.1, 4.2, 4.5, 4.6 | ComplexKahlerGeometry §§1.2, 1.3, 3.4, 4.1 | yes | yes | |
| Conventions 3; §§1.2, 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | complex contact manifolds of dimension `2n − 1`; `P*X` as an example there |
| §§1.1, 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes | yes | comparison and its Check only |
| Conventions 4; §1.2 | SchemeAndStackFoundations §5.4 | yes | yes | a Check |
| §§2.5, 2.6 | RealAnalyticGeometry §3.1 | yes | yes | Oka–Weil for `O(X)`-convex compacts |
| §§3.2, 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | Cartan's uniqueness theorem for a bounded domain, `f(p) = p`, `Df(p) = id` |
| §4.2 | ContactGeometry §1.2 | yes | yes | under `SymplecticGeometry/` |
| §§4.1, 4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes (open head) | yes | `MF_f(x)`, local constancy on the reduced critical locus |
| §4.3 | AlgebraicTopology §7.1 | yes | yes | `TauCeti.eulerChar` of a space of finite CW type |
| §4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | regular centres disjoint from the preimage of `Reg(X)`, quasi-excellent `ℚ`-schemes |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | rational singularities, `R^i g_* 𝒪_Y = 0` (a Check) |
| Unit §C-1.6 | ComplexComparisonPartII §C-1.1; ComplexKahlerGeometry §1.2 | yes | yes | |
| Unit §C0.8 | ComplexComparisonPartII §§C-1.1, C-1.2, C0.2, C0.6; ComplexKahlerGeometry §1.2; ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | the resolution roadmap is earlier in the order and names ComplexComparisonPartII only as a consumer |
| Unit §C1.10 | ComplexComparisonPartII §§C-1.1, C0.1, C1.5, C1.6; SchemeAndStackFoundations §2.1 | yes | yes | §C1.6 states `cartanSerreFiniteness` with the proof the route recalls; the non-Hausdorff example is in the Examples of Layer C1; `Sheaf.higherDirectImage` is §2.1's |

Dependency check: `depcheck: 119 roadmaps, 539 edges, 0 problem(s)`.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary`; `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Unit §C1.10, route (repaired) | `Y` a point; `f = id_ℂ`, `W = D(0, 2)`, `W′ = D(0, 1)`; `W` an isolated fat point | point: `Z^q(U) ⊕ C^{q−1}(U′) → Z^q(U′)` onto, minus the compact restriction, image of `d` of finite codimension; `1/(z − 3/2)` not in the image of `O(W)`, both spaces of infinite dimension while `R⁰f_*O = O`; `O(W)` of finite dimension, where finite dimension over `ℂ` is finite generation | the route asserts only what holds | none |
| Unit §C1.10, statement and Checks | `P¹ → pt`, `O(−2)`; `z ↦ z²`; `ℂ^× ⊂ ℂ`; glued `P¹`s | `h¹ = 1`, `h⁰ = 0`; `g(z²) + z h(z²)`, rank 2; `M = zM ≠ 0`, not finitely generated; `ℂ² → O(ℂ) → H¹ → 0` | true | none |
| Unit §C-1.6, first bullet (repaired) | `Y = ℂ`; `dim Y = 0`; `E = c₀`, `v = (1, 1, …)` | `D = D(z) ∂_z`; both sides `0`; `v(ℓ) = ℓ(V(x))` for all `ℓ ∈ ℓ¹` forces `v ∈ c₀` | true in finite dimension; the Check is a true negative control | none |
| Unit §C-1.6, brackets and submersions | `∂_z, z∂_z, z²∂_z`; `z ↦ z²`; cusp | `[∂_z, z∂_z] = ∂_z`, `[z∂_z, z²∂_z] = z²∂_z`, `[∂_z, z²∂_z] = 2z∂_z`; fibres of 2 points and 1 point; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)`, `∂_x(y² − x³) = −3x²` | true | none |
| Unit §C0.8 | cusp, node, blow-up of a smooth point | `v² = x`; two disjoint lines; centre not over the singular locus | true | none |
| §1.4 growth condition | `Σ ξ^{−j}/j!`; `Σ (j!)² ξ^{−j}`; the two forms of the bound | `r^{−j}/j! ≤ C^{j+1} j!` with `C = max(1, 1/r)` (`j = 2`, `r = ½`: `2 ≤ 16`); `j!/(C(CR)^j) → ∞`; `C^j j! ≤ C′^{j+1} j!` for `C′ = max(C, 1)` and `C^{j+1} ≤ (C²)^j` for `C ≥ 1`, `j ≥ 1` | true; PS04 (5.3) read | none |
| §1.5 algebroids | `Y` a point; `a_ijk = 1`; `D_X` and `D_X^L` | connected nonempty `K`-linear groupoid-like category, one-object model; a descent datum of algebras; KS12 Example 2.1.2 read | as KS12 §2.1, (2.1.2), Proposition 2.1.3 (paracompact), (2.1.4) | none |
| §1.6 quantized contact transformations, Kashiwara's theorem | conjugation by `x` on `{x ≠ 0}`; `(x∂_x)*`; `Y = P*X` | `x ∂_x x⁻¹ = ∂_x − x⁻¹`, principal symbol `ξ` unchanged, so a transformation over the identity that is not the identity; `(∂_x − x⁻¹)* = −∂_x − x⁻¹ ≠ −∂_x + x⁻¹ = Ad(x)(∂_x*)`, so it does not preserve `*`; `−∂_x x = −x∂_x − 1`; identity chart | the `*`-condition is what the uniqueness uses; GS26 §3.6 states the algebroid as uniquely determined, PS04 Theorem 6.1 and Lemma 5.3(iii) read | none |
| §2.1 completeness | `z²∂_z`; upper half-plane `∂_z`; `cV` | `d/dt (z/(1 − tz)) = (z/(1 − tz))²`, pole at `t = 1/z`; `Im(z − is) = Im z − s < 0` for `s > Im z`; `Φ_c(t, y) = Φ(ct, y)` | true | none |
| §2.2 density property | `ℂ`; bounded domain; compact manifold | `[∂_z, z∂_z] = ∂_z`, a closed plane not containing `z²∂_z`; orbits bounded entire, `V = 0 ≠ ∂_{z₁}`; all fields complete | true; Kus24 Definition 3.1 and FK22 Definition 1.2 read | none |
| §2.3 sprays | `z + v`; zero bundle; `exp(v) g` | fibre differential `id`; onto only if `dim Y = 0`; `d exp_0 = id` | true; FL11 Definition 5.1 read | none |
| §2.6 Oka property of a submersion | `Y → pt`, both directions; `m = n = 0`; identity `B → B` | restriction of entire approximants on `ℂ^{m+n}`; `f ∘ r` with `r` the nearest-point retraction onto `K + B̄_η`, equal to `f` near `K`; `K` a point, `f` its own approximant; `f = F ∘ pr` | true; Kus24, paragraph after Definition 2.2, read | none |
| §3.1 and its three Lean theorems | `ρ(0, ½)`; `z²`; bidisc `(0,0), (½, ⅓)`; `n = 0`; two points; no smooth atlas | `artanh ½ = 0.5493`; `artanh ¼ = 0.2554 ≤ 0.5493`; `max(0.5493, 0.3466)`, not the sum `0.8959`; `⨆ ∅ = 0` and the one-point space has `d = 0`; `⊤`; constant discs, reversal, concatenation and composition need no compatibility of charts | true as stated in Lean; Dem20 (1.1′)–(1.4) read | none |
| §3.2 bounded symmetric domains | `h = (id + A ∘ s)/2`, `A = ds_a`; punctured disc; `D_{p,q}` | `A h = (A + s)/2 = h ∘ s`, `dh = id`, fixed set the `+1` eigenspace; rotations only, `id` and `−z`; `1 − ZZ* > 0 ⇔ ‖Z‖ < 1 ⇔ 1 − Z*Z > 0` | true | none |
| §3.3 irreducibility | `Δ`, `Δ²`, `𝔹²` | `U(2)` connected and non-abelian against `(S¹)² ⋊ ℤ/2` | true | C02 |
| §3.5 Shilov and both Lean theorems | `K = ∅`; constants on two points; `ℂ⁰`; `φ(z) = (z − a)/(1 − āz)` at `a = ½`, `z = 1` | no closed boundary, so the intersection is `∅` and is not one; `{x} ∩ {y} = ∅`; `∂D = ∅` against Shilov boundary `{0}`; `φ(1) = 1`, `abs(1 − ā e^{iθ}) = abs(e^{iθ} − a)` | hypotheses of Lean and README agree | none |
| §3.7 Kohn type | `Re z₂ + abs(z₁)⁴`; `(Re z₁) T`; Levi-flat | `L = ∂_{z₁} + 2i z₁ z̄₁² T`, `Lρ = 2z₁z̄₁² − 2z₁z̄₁² = 0`, `[L, L̄] = −8i abs(z₁)² T`, `L + L̄ = ∂_{x₁} + 4y₁ abs(z₁)² T`, `[x₁T, L + L̄] = −T`, so `3 ≠ 4`; `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` | true; SX25 (2.2) read | none |
| §4.1 | `A₁`, cusp, `x²y`, `z₀²`; `uf`; `n = 0` | gradients `(2z₀, …)`, `(2x, 3y²)`, `(2xy, x²)`; `u df = d(uf) − f du = 0` on the critical locus of `uf`; `z^k` is not reduced, hence "for `n ≥ 1`" | true | none |
| §4.2 and `conicStructure` | cusp; `A₁`, `ε = 1`; `N = 0`; `k = 0`; `V = {0}` | `(t³)² + (−t²)³ = 0`, `r⁶ + r⁴ = ε²`; `abs(a)² − abs(b)² = 0`, `a·b = 0`, `abs(a) = abs(b) = 1/√2`; both sides `{0}` (empty sphere, first disjunct); both sides the closed ball; `{0}` | true; Sea19 Theorems 3.1 and 3.2 read | none |
| §4.3 and `milnorFibre_finiteCWType` | `f` constant; regular point; `z^k`; two charts | the empty fibre, of finite CW type (the instance for a finite discrete space elaborates on the empty type); a ball; `k` points for `abs(δ) < ε^k`; `(1 − t)dρ₀ + t dρ₁ = 0` on a stratum forces opposite signs of `d/ds ρ₀(p(s))` and `d/ds ρ₁(p(s))` along an arc on which both increase | true; route sound; Sea19 Theorem 4.2 and §6 read | none |
| §4.5 | `x`, `x²` on `ℂ`; node, cusp | `x = Φ(x)²` two-to-one against injective; 2 and 1 components of `V ∖ {0}` | true | C01 |
| §4.6 (citations repaired) | `A₁`; cubic cone; blow-up of a point | `H¹(ℙ¹, 𝒪(2k)) = 0`; `H¹(E, 𝒪_E) = ℂ`, `H¹(E, L^k) = 0` for `deg L = 3`; `R¹b_*𝒪 = 0` | `p_g = 0, 1`; SY25 Theorem 0.1 and PP16 after Definition 2.41 read | none |

Sections not in this table (§§1.1–1.3, 1.7–1.10, 2.4, 2.5, 2.7, 2.8, 3.4, 3.6, 4.4) were not touched by the repair; the earlier round's rows for them carry computed values and stand.

## Verified sound

- **Lean.** `Suggested.lean` elaborates from the content checkout with seven warnings, all `declaration uses 'sorry'`, and nothing else; it is unchanged since the earlier round. No `set_option`, no sorry'd data, five definitions with real bodies. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, one copy each) closes none of the seven theorems. The elaborated signatures carry every binder the README states (`CompactSpace`, `T2Space`, `Nonempty` for Shilov; `1 ≤ n`, open, connected, bounded for the frontier inclusion).
- **Headline theorems.** Stated: the three Kobayashi theorems, Shilov's theorem and the frontier inclusion, the conic structure, finite CW type. Named in the module docstring as not statable, with the missing carriers: Kashiwara's theorem and the symbol calculus, local quantized contact transformations, the WKB algebroid, the fibration theorem and the independence statements, the geometric genus. The pins have real contact forms (`TauCeti.IsContactForm` on smooth real one-forms) and no holomorphic contact structure, as the docstring says.
- **Library names** opened at the pins: `CategoryTheory.Pseudofunctor.IsStack` (`Mathlib/CategoryTheory/Sites/Descent/IsStack.lean`), `Manifold.IsSubmersion` (`Mathlib/Geometry/Manifold/Submersion.lean`), `VectorField.mlieBracket`, `IsMIntegralCurve`, `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `SheafOfModules.IsFiniteType`, `SheafOfModules.IsFinitePresentation`; `TauCeti.hyperbolicDist` and `TauCeti.hyperbolicDist_map_le` (`Analysis/Complex/Conformal/Hyperbolic/Distance.lean`), `TauCeti.IsCompleteVectorField`, `TauCeti.IsPolynomiallyConvex`, `TauCeti.leviForm`, `TauCeti.manifoldLeviForm`, `TauCeti.holomorphicStructureSheaf`, `TauCeti.ComplexAnalyticSpace` with `ofManifold`, `TauCeti.FiniteCWType`, `TauCeti.eulerChar`, `Module.IsCoherent`, `TauCeti.IsCoherentRing`, `lieExp`.
- **Sources.** The fifteen sampled sections were read at their locators: PS04 (5.1), (5.3), (5.4), Definition 5.2, Lemma 5.3, Theorem 6.1; KS12 Remark 1.6.9, Example 2.1.2, (2.1.2), Proposition 2.1.3, (2.1.4); KV14 §2 and after Lemma 4.3; GS26 Remarks 3.1, 3.4, 3.7, Definitions 3.12–3.13, §3.6; Kus24 §1, Definitions 1.1, 2.1, 2.2 with the paragraph after it, 3.1; FK22 Definition 1.2; FL11 CAP, Definitions 3.4, 5.1, 6.3; Dem20 §1.A; MilSVI pp. 10, 11, 20; Kim25 §2.1; SX25 (2.1)–(2.2); KLMM26 §§1.1, 2.2.1; PP16 Definitions 2.1, 2.2, 2.38, 2.41, 3.23, 6.1, Theorem 2.40, Propositions 2.10, 5.11, §4.1; Sea19 Theorems 3.1, 3.2, 4.1, 4.2, Example 6.1 and after; CNPP06 Definition 1.1; FT24 (67); FdBP24 §1.3; SY25 Theorem 0.1 and the two paragraphs after it. One slip (C01). The author flagged no locator as unverified. The manifest records all 26 cited works and holds no path.
- **Duplication**, by object, on main and at the open heads: no roadmap defines the Kobayashi pseudodistance, the Shilov boundary of a function algebra, Oka manifolds or sprays, microdifferential operators, Milnor fibrations or the conic structure, the analytic direct image theorem, or holomorphic vector fields with their Lie algebra on a complex manifold (the mentions are uses or references). No `Suggested.lean` declares any of the twelve names.
- Overlap check: read WrappedFukayaCategoriesDictionary, SteinFunctionAlgebras, SymplecticContactAndFloerTopologyDictionary, RealAnalyticGeometry, BallQuotientsAndComplexHyperbolicLattices, ContactGeometry; complex contact manifolds: WrappedFukayaCategoriesDictionary §10.3 (cited); Oka–Weil: RealAnalyticGeometry §3.1 (cited); Cartan's theorem and the ball: BallQuotientsAndComplexHyperbolicLattices §2.1 (cited); real contact structures: ContactGeometry §1.2 (cited); nothing else shared.
- Downstream use: BV24 Theorem 1.1 (a uniform non-autonomous basin is biholomorphic to `ℂᵏ`), 4 clauses: automorphisms of `ℂᵏ` fixing `0` → Mathlib; the bounds `A‖z‖ ≤ ‖fₙ(z)‖ ≤ B‖z‖` on `‖z‖ < r` → §2.8; the basin → §2.7; biholomorphic to `ℂᵏ` → Mathlib. Written this round in 16 lines against `EuclideanSpace ℂ (Fin k)`, `Differentiable ℂ` and `Filter.Tendsto`; it elaborates and needed no hypothesis the README lacks.
- Downstream use: Kus24 Theorem 1.2 (`Y ∖ K` is Oka for `Y` Stein with the density property and `K` compact `O(Y)`-convex), 4 clauses: Stein → SteinFunctionAlgebras §0.2; density property → §2.2 with §2.1 and ComplexComparisonPartII §C-1.6; `O(Y)`-convex compact → RealAnalyticGeometry §3.1; Oka → §2.5.
- Downstream use: Kim25 (proper holomorphic maps `D_{p,q} → D_{p′,q′}` carrying Shilov boundary to Shilov boundary), 3 clauses: `D_{p,q}` → §3.2; Shilov boundary of `A(D)` → §3.5; proper holomorphic map → Mathlib.
- **Supplier additions.** §C-1.6, §C0.8 and §C1.10 are the next free ids of their layers, each unit has the form of its layer's last unit, a *Needs:* line, no record line and no gap wording; every source locator in a unit is one the README gives. The statements are in the supplier's generality (complex spaces with nilpotents for §C1.10, reduced spaces for §§C-1.6 and C0.8).
- **Principles.** No shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no process residue or machine path. `metadata.toml`: `math.CV`, `core = true`.
- Filed text: 29 sections compared (the 29 filed definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The sections the repair touched (complete vector fields, density property, Oka property of a submersion, Kobayashi pseudodistance, Shilov boundary, geometric genus) carry the filed statements unchanged; the rows `corrected: F03` and `corrected: C07` of the design's repair (the needs of the de Rham microlocalization; the third Check of Kohn's type) are carried as corrected.
- Source independence: 16 passages compared with 13 sources this round, none shared beyond definitions whose quantifiers the mathematics forces (the Oka property of §2.6 beside Kus24, the gluing datum of §1.5 beside KS12); largest share GS26, 38 of 165 locators; contents compared with GS26: independent (§§1.1–1.10 draw on its §§3.3, 1.1, 3.1, 3.5–3.6, 3.2, 3.4, 4.1 in that order, with §§1.4–1.5 from PS04 and KS12).
- Research link: the vocabulary states the main theorems of Gunningham–Safronov 2026, Kusakabe 2024, Bera–Verma 2024, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024; rests on the README's Downstream consumers and on those texts, read.
- Scope: mainstream mathematics — Duke Math. J. (GS26, Kim25, KLMM26, SX25), Ann. of Math. (Kus24, FdBP24, KV14), Invent. Math. (BV24), IMRN (PS04), Astérisque (KS12), Adv. Math. (DS07); venues read from the filed DOIs and the texts' front matter, not from publishers' pages.

## Not verifiable

- BG77, GR84 and SKK73 are recorded as uncertified and were not opened; what rests on them is cited by locator, with SX25, SY25 and KV14, which I read, naming the same places.
- DonaldsonThomasTheoryDictionary was read at its open head, not on main.
- GS26 Example 4.2 and Proposition 4.5, the subject of two source issues of the earlier round, were not reread this round.
- Automatic checks set aside as false positives: the two citations reported as found nowhere (ComplexComparisonPartII §C0.8 and §C1.10) are the units this package adds.

## Source issues

- **Misprint** in SX25 at (2.1), p. 3: the source says the Levi form equals minus `∂ρ` of the bracket; it should be plus, as `d∂ρ = −∂∂̄ρ`; affects nothing.
- **Misprint** in Dem20 at (1.1′), §1.A: the source sums the Poincaré distances from index 1 for a chain indexed from 0; it should sum from 0; affects nothing.

## For the human reviewers

- Shilov's theorem, a headline, is cited from CJ21 §2, an arXiv text that recalls it with a reference to Shilov's original; the README cites no refereed text for it.
- Journal data of the sources were not checked on publishers' pages.
- MilSVI (author's notes) and PP16 (lecture notes) carry definitions of §§3.2–3.3 and 4.6; SY25, an arXiv preprint, with the unread GR84, carries the direct image theorem of the unit §C1.10.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4fe24f67336f3b55638f45b760acf673295000e", "job": "REV-PKG-SeveralComplexVariablesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
