<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7919982672 -->
Red team round 2 pass b (claude) of 72ed390

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (KLE05 at 3 locators, OAI26TCD at 3, OAI26lib at 6 files), none shared: the longest common run is 4 words ("but not on the", "normal, integral and projective"), each forced; largest share OAI26lib, 12 of 18 locators (files and declarations); contents compared with the file list of its KummerCohomology and SurfaceTate folders and with the 13 sections of OAI26TCD: independent.

**Research link:** Layers 1–2 are the Kummer-theoretic form of the Tate conjecture for divisors (Tate in codimension one, MotivesAndAlgebraicCycles §7.2); Layer 5 reduces it, for surfaces over finite fields, to a bound on orders of Brauer classes, the form in which OpenAI (2026), Lemma 3.1 and Theorem 3.11, argue. Rests on the README's Scope section and on OAI26TCD pp. 18–21 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and Layer 4, carried by the OpenAI collection (unrefereed preprint and Lean library, both read at their repository). Field: arithmetic geometry. Personal mathematics: no source author matches the pull request's author. Fit: 0.1 is statable at the pins; Kleiman, arXiv math/0504020 (read), is background.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, neither blocking. Every finding,
small correction and format note of round 1 is repaired at this head (table below), and no repair
introduced an error. The full pass was run again: every statement, Check and example of the README
and of the two supplier units was recomputed, every cross-roadmap citation was opened on main, and
the cited declarations of the formal library were opened in the files named. No stated result and
no sentence of commentary was found false. No finding (S01, …) is raised.

Source independence: 10 passages compared with 3 sources (KLE05 at 3 locators, OAI26TCD at 3, OAI26lib at 6 files), none shared: the longest common run is 4 words ("but not on the", "normal, integral and projective"), each forced; largest share OAI26lib, 12 of 18 locators (files and declarations); contents compared with the file list of its KummerCohomology and SurfaceTate folders and with the 13 sections of OAI26TCD: independent.

Research link: Layers 1–2 are the Kummer-theoretic form of the Tate conjecture for divisors (Tate in codimension one, MotivesAndAlgebraicCycles §7.2); Layer 5 reduces it, for surfaces over finite fields, to a bound on orders of Brauer classes, the form in which OpenAI (2026), Lemma 3.1 and Theorem 3.11, argue. Rests on the README's Scope section and on OAI26TCD pp. 18–21 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and Layer 4, carried by the OpenAI collection (unrefereed preprint and Lean library, both read at their repository). Field: arithmetic geometry. Personal mathematics: no source author matches the pull request's author. Fit: 0.1 is statable at the pins; Kleiman, arXiv math/0504020 (read), is background.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01, pass b C04: the route of 2.3(a) took a projection formula for an arbitrary h from a section that states it for smooth pairs | repaired | route of 2.3 (lines 441–450): "Let h_* be the pushforward along h of MotivesAndAlgebraicCycles §2.2, the adjoint of h^* for the Poincaré pairings, defined for every morphism of smooth projective schemes"; the `*Needs:*` line (460–462), the Dependencies sentence (516–519) and the contract (1143–1146) list MotivesAndAlgebraicCycles §§2.2 and 2.7. That section on main constructs "pushforward for `f:X→Y` … as Poincaré adjoint of pullback" with "projection formula, agreement with cycle pushforward" and extends "to all smooth projective schemes by products over components". |
| pass a C01: 2.1(d) attributed two facts to the vanishing of H²(C, 𝔾_m) | repaired | line 364–366: "The first follows from H²(C, 𝔾_m) = 0" |
| pass a C02, pass b C03: the Summary named one of two filed end goals | repaired | lines 5–7: "From that divisor statement DivisorClassesOnSurfacesOverFiniteFields is planned to deduce, for abelian varieties over global function fields, finite Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula." |
| pass a N01, pass b N04: a 149-character docstring line | repaired | no line of `Suggested.lean` or of the addition's Lean file exceeds 100 characters |
| pass b C01: the first Check of 2.2 credited WeilConjectures §7.12 in every dimension | repaired | line 418–420: "the base change of a smooth proper geometrically connected surface"; that section is headed "Numerical divisor descent and surface invariant comparisons" |
| pass b C02: "by a route independent of", present tense about roadmaps with no text | repaired | lines 998–1001 ("§5.3 reaches the same predicate from the strong property") and 1011–1013 ("are planned on the cochain model of RankGapsOnThickCrosses") |
| pass b C05: the Scope omitted the library's proof of 5.2 | repaired | lines 1025–1027 name `surface_piece` and the instance of `SurfaceStrong`; both are in the file (OAI26lib lines 124 and 149) |
| pass b N01: `*Needs:*` lines cite the two new supplier sections by layer and title | disputed in the repair, and the reason holds | the needs check resolves a `*Needs:*` citation against main, where §4.10 and §2.26 do not exist before the port; N01 below repeats it for the port |
| pass b N02: "the section this roadmap adds" | repaired | lines 977, 1089, 1126: "at the end of … Layer 2", "at the end of Layer 4" |
| pass b N03: owners of results used in Checks | repaired for the one Check that named no owner | line 707–708: "(DeligneWeightsAndPurity §4.3, for a model of X over a finite field)"; that section gives Weil q-numbers of weight i on Hⁱ |
| pass b N05: `sources.toml` | repaired | `cited_for` lists only the sections that cite each source; no board path |
| pass b N06: proposed names of the §2.26 unit in italics | repaired | code font throughout the unit and the contract (lines 1089–1094) |
| pass b N07: twists other than 1, the title | repaired | Conventions (v), lines 109–113, define Hⁱ(X, ℤ_ℓ(j)) for every integer j; lines 143–145 explain the title |
| pass b question on "noetherian" in an Example of Layer 3 | repaired | line 592: "For a noetherian regular integral X" |

New text of the repair, recomputed: the twist j = d − 1 of 2.3(a) for d = 0 is j = −1, now defined
(the dual of μ, EtaleCohomologyFoundations §F.0.3: "the dual powers `Λ(−m) = ℋom(Λ(m), Λ)`"), and
both sides of 2.3(a) are 0 there; for d = 1 and h finite of degree e both sides are e·tr_X(y); for
the normalisation of a nodal cubic in ℙ² both sides are 3 at y = c₁(O(1)). No new error.

## C01 — Neither 4.5 nor the Scope section says that the formal library derives an instance of the exclusion interface from further class hypotheses, which the filed status of §4(e) records

A reader of 4.5 and of the library paragraph of Scope learns that the library "states" the
exclusion interface and that an instance "is planned for Part V", and cannot tell that the library
already contains a term for it. The filed text (§4(e), status line, board issue 40654) says the
collection's Lean development supplies the interface by a term in
BoundedGerbeExponent/UniformBound.lean from seven inputs. I opened that file at the commit the
manifest records: it declares `instance exclusion [Fld.Generic] [Carrier.Compression]
[GeometricDeformation] : SurfaceTate.Exclusion` under four further class variables
(`ExpansionLaw`, `PushLaw`, `Coding.Theorem`, `MasterGap`), seven in all, none of which is an
instance there. So the interface stays a hypothesis here, as 4.5 says, and the filed sentence is a
fact about the source that the README could carry in one clause, for example in the Check of 4.5
after "declarations Exclusion and Bound": "the library derives an instance from seven further class
hypotheses (BoundedGerbeExponent/UniformBound.lean, instance exclusion), none of them asserted
here"; with the file added to the OAI26lib entry of References and of `sources.toml`. Nothing
stated becomes false without it, and the status "interface, route in Part V" is carried as filed.

## N01 — At the port the `*Needs:*` lines of 0.1, 1.1, 1.2 and 1.3 take the ids of the two new supplier sections

They read "GroupSchemesOverABase Layer 4 (its section on …)" and "SchemeAndStackFoundations Layer 2
(its section on …)" because the ids do not resolve on main before the units are applied; the routes,
Dependencies and contracts already write §4.10 and §2.26.

## Supplier citations

Every row was opened on main (c1c913c); all nine supplier roadmaps are on main under
`TauCetiRoadmap/`, and the two new units are in the package's `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | deg π^*L = [κ(C′):κ(C)]·deg L for finite surjective maps of integral proper curves |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | numerical triviality; normalisation form |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num(X/k) = Pic/`numericallyTrivialClasses` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Pic_(X/k) for every proper X, commutative, locally of finite type |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | yes | yes | Pic(X) = Pic_(X/k)(k) over an algebraically closed field (cokernel in Br(X^aff) = 0) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | Pic^τ = ⋃[n]⁻¹(G⁰), open, closed, of finite type, for X proper; points are the numerically trivial classes |
| 0.1 | GroupSchemesOverABase §4.6 | yes | yes | `exists_identityComponent_of_field`: open, quasi-compact, geometrically irreducible |
| 0.1 | GroupSchemesOverABase Layer 4 (the new §4.10) | unit in `additions/`; 4.9 is the last unit of the layer on main and "4.10" occurs nowhere in that README | yes | n-divisibility of G(k) for G connected, locally of finite type, k algebraically closed |
| 0.1 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90`: H¹(X_ét, 𝔾_m) ≅ Pic(X) = `LineBundleClass X` |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer c₁ for n invertible on a qcqs scheme; trace of c₁(O(1)) is +1 |
| 1.1 | SchemeAndStackFoundations §2.1 | yes | yes | `Sheaf.H.pullback`, `pullback_δ` |
| 1.1 | SchemeAndStackFoundations §2.11 | yes | yes | Kummer sequence exact on the étale site for n invertible |
| 1.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′ = torsion of `(GmEtale X).H 2`, its `pullback`, `brauer_kummer_sequence` |
| 1.1 | SchemeAndStackFoundations Layer 2 (the new §2.26) | unit in `additions/`; 2.25 is the last unit of the layer on main and "2.26" occurs nowhere in that README | yes | `kummer_transition`, in both directions |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes | yes | as above |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | pullback identities and coefficient reductions of Λ(m) |
| 1.2 | SchemeAndStackFoundations Layer 2 (the new §2.26) | as above | yes | `ellAdic_kummer_sequence`, `ellAdic_tower_strict` |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for proper X over a separably closed field |
| 1.3 | SchemeAndStackFoundations Layer 2 (the new §2.26) | as above | yes | `ellAdic_kummer_kernel` |
| 2.1 | EtaleCohomologyFoundations §0.11 | yes | yes | smooth trace, c₁(O(1)) ↦ 1, curve duality |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | coefficient reductions |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | for r = 1 the class is c₁ of the line bundle of the divisor; Tr ∘ cl = degree on 0-cycles |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`: H^q(X_ét, 𝔾_m) = 0 for q ≥ 2 |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular integral proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation form; smooth curves over a perfect field |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Num(X/k) free of finite rank, X proper over any field |
| 2.2 (comparison in the statement and Checks, not a need) | WeilConjectures §7.12; SchemeAndStackFoundations §5.10; AlgebraicModuliForArithmeticGeometryPartII §2.12(b) | yes | yes | injectivity of Num ⊗ ℚ_ℓ → H² for surfaces; `Num.free_finiteRank`; torsion over algebraic extensions of finite fields |
| 2.3 | EtaleCohomologyFoundations §0.11 | yes | yes | tr_X |
| 2.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finite levels |
| 2.3 | EtaleCohomologyFoundations §F.4.2 | yes | yes | RΓ(X, K_ℤℓ) ≅ Rlim RΓ(X, K_n) |
| 2.3 | EtaleCohomologyFoundations §F.6 | yes | yes | Poincaré duality; Gysin map of a smooth pair with its projection formula (used only for that case now) |
| 2.3 | MotivesAndAlgebraicCycles §2.2 | yes | yes | pushforward as Poincaré adjoint for every f, projection formula, agreement with cycle pushforward; degree 2(e − d), twist e − d |
| 2.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation with the §0.11 trace, Tr c₁(O(1)) = 1 |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl compatible with proper pushforward |
| 2.3 | SchemeAndStackFoundations §5.1 | yes | yes | divisor class comparison |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation of an integral curve |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness, for 1.3 |
| 3.1 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings and their strict henselisations are factorial |
| 3.1 | PurityForFlatCohomology §7.9 | yes | yes | (b): for X noetherian, integral, regular, H²(X, 𝔾_m) → H²(K, 𝔾_m) is injective and the source is torsion |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′ |
| 4.1 | SchemeAndStackFoundations §0.9 | yes | yes | schemes of finite presentation and their morphisms descend along a cofiltered limit; `spreading_out_models` |
| 4.1 | SchemeAndStackFoundations §0.29 | yes | yes | scheme Frobenius is Tau Ceti's |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance; Frobenius interfaces |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | yes | yes | q-power pullback is the geometric action, inverse to the arithmetic one; q⁻¹ on μ_(ℓⁿ); absolute Frobenius |
| 4.2 (Check only) | DeligneWeightsAndPurity §4.3; MotivesAndAlgebraicCycles §7.2 | yes | yes | Weil q-numbers of weight i; "Strong Tate adds a `G_k`-stable complement" |
| 4.3 | EtaleCohomologyFoundations §0.7 | yes | yes | extension by zero, exact; triangle j_!j^*K → K → i_*i^*K |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for constructible sheaves on proper schemes |
| 4.3 | SchemeAndStackFoundations §2.1 | yes | yes | pullback |
| 4.3 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`; `artinSchreier_sequence` (Check) |
| 5.1 | DeligneWeightsAndPurity §0.12 | yes | yes | weights of F^r relative to q^r |
| 5.1 | DeligneWeightsAndPurity §1.7 | yes | yes | H¹ of a smooth projective geometrically connected curve over 𝔽_q is pure of weight 1 |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | as above |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codimension p for smooth projective varieties over finitely generated fields |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | norm along a finite field extension; Nm ∘ pr^* = [n]; agrees with `lineBundleNorm` |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.5, 5.1 | yes | yes | `hilbert90`; `etale_cohomology_limits`; `lineBundleNorm` with `_baseChange`; divisor classes |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | as above |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl = c₁ in codimension one, Galois-equivariant |

Sections 3.2, 4.4, 4.5 and 5.2 cite no other roadmap. No citation has the form of a list after a
singular opener; each list of another roadmap's sections carries the roadmap's name and `§§`.

## The mechanical checks

Direction of supply:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Needs of sections:

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. I also read each route against its `*Needs:*` line by hand: every
section a statement or a route uses is listed; what only a Check or a comparison uses names its
owner where it stands.

## The adversarial pass

Declarations (1 in `Suggested.lean`, 2 in the Lean file of the GroupSchemesOverABase unit):

| declaration | context | compared with | instances and values | result |
|---|---|---|---|---|
| `exists_pow_eq_pow_of_numericallyTrivial` | no section variable; `k`, `[Field k] [IsAlgClosed k]`, `x : X ⟶ Spec k`, `[IsProper x]` all in the signature; `NumericallyTrivial k x a` at the pin is intersection number 0 with every integral closed subscheme of Krull dimension 1 | README 0.1 | X = ∅ or Spec k: Pic = 1, m = 1. n = 0: `(0 : k) ≠ 0` false, excluded. Enriques, char ≠ 2, a = ω, n = 2: m = 1 fails (ω ∉ 2·Pic = 2ℤ¹⁰), m = 2 gives ω² = 1 = 1². Elliptic curve: m = 1. ℙ¹ × ℙ¹, O(1, −1): degree 1 on a fibre, not numerically trivial, unconstrained. m is quantified before a and n | true as typed, at the README's generality; no pinned declaration states it; not one tactic |
| `surjective_zsmul_id` (addition) | all binders in the signature; `[LocallyOfFiniteType G.X.hom] [ConnectedSpace G.X.left]`, `n : ℤ`, `(n : k) ≠ 0` | unit 4.10 | 𝔾_a in char p, n = p: excluded, and [p] = 0 misses 1. μ_p over 𝔽_p, n = p + 1: identity. Constant ℤ/2, n = 2: not connected, excluded. n = −1: inversion | true |
| `etale_zsmul_id` (addition) | `[Smooth G.X.hom]`, no connectedness | unit 4.10 | 𝔾_m, n invertible: d(tⁿ) = n tⁿ⁻¹ ≠ 0. 𝔾_m in char p, n = p: excluded, differential 0. Constant ℤ/2, n = 2: étale, not surjective. Char 0, n = 0: excluded | true |

README statements (19 targets, 3 conventions with Checks, 2 supplier units):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions (iii) | Spec ℚ, n = 3; Spec ℝ, n = 2; Spec ℂ ⊔ Spec ℂ, n = 3; filed form of a root datum | μ₃(ℚ) = {1} against 3 sections; H²(ℝ, μ₂) = Br(ℝ)[2] = ℤ/2 ↪ Br(ℝ); u = (1, 2) not constant; ζ with ζⁱ − 1 a unit for n ∤ i is exactly a section of μ_n of order n at every geometric point, that is an isomorphism ℤ/n → μ_n | holds | none |
| Conventions (v) | Spec ℝ, ℓ = 2; ℙ¹ limit against colimit; j = 0, 1, −1 | levels ℤ/2, transition ×2 = 0, limit 0 = T₂Br(ℝ); ℤ_ℓ against ℚ_ℓ/ℤ_ℓ; ℤ/ℓⁿ, μ, dual of μ | holds | none |
| 0.1 | as in the Lean row; pullback bullet on a contracted curve; Pic^τ = μ₂ (singular Enriques, char 2) | degree 0 on a contracted curve; G⁰ nonreduced there, and §4.10 does not ask reducedness | holds | none |
| 1.1(c) | both morphisms of Kummer sequences | (ζ^m, u^m, id): (u^m)^n = u^(mn), c₁ ↦ c₁, ×m on H²(𝔾_m); (incl, id, u^m): (u^n)^m = u^(mn), c₁(L) ↦ c₁(L^m) = m·c₁(L). ℙ¹: trace 1 ↦ ℓ under the inclusion, 1 ↦ 1 under the power | holds | none |
| 1.1 Checks | Spec ℚ_p, n = 2; ℙ¹ | H² = ℤ/2 = Br[2], Br/2 = 0; ℤ/n ≅ ℤ/n, H²(𝔾_m) = 0 | hold | none |
| 1.2(a) | transition maps of Pic/ℓⁿ | surjective, so the limit stays exact on the right | holds for every scheme | none |
| 1.2(b) | x with x_m = 0; levels j < m | lifts of x_(n+m) to level n form a coset of δ_n(H^(i−1)(μ_(ℓᵐ))), carried onto the next by the transition; ℓᵐw_(n+m) = incl(w_n) = x_(n+m); for j < m both sides 0 | holds without finiteness; separated and complete follow | none |
| 1.2(c) | Spec ℂ(t), i = 1 | ℂ(t)^×/ℓ infinite; limit contains ⊕_a ℤ_ℓ | hypothesis needed; M/ℓM ↪ Hⁱ(μ_ℓ) finite with M complete gives finite generation | none |
| 1.3 | Enriques, ℓ = 2; ⊔_ℕ ℙ¹_ℂ; E × E′ | S = H², T₂ = 0; ∏ℤ_ℓ against elements with coordinates in a finitely generated subgroup of ℤ_ℓ; ranks 6, 2 + r, 4 − r | holds; finite generation needed | none |
| 2.1 | ℙ¹; ℙ¹ ⊔ ℙ¹; degree-0 L; real conic | c₁(O(1)) ↦ 1; ℤ_ℓ², (1, −1) ≠ 0 of total degree 0; c₁(L) = 0 at level ℓⁿ so L = M^(ℓⁿ); only even degrees | holds | none |
| 2.2 | X = ∅, a point; X nonreduced or reducible; Enriques integrally; abelian surface off N(X) | Num = 0; the degree forms have common kernel 0 on Num ⊗ ℚ by the normalisation form, so ρ of them are a basis of the dual, also over ℚ_ℓ; c₁(ω) ≠ 0 with all pullbacks 0; N^⊥ ≠ 0 when ρ < 6 | holds | none |
| 2.3 | ℙ²; ℙ¹ × ℙ¹; nodal cubic; z ↦ z² onto a line; constant h; d = 0, 1 | 1; (a − b)(a + b) = 0, (a − b)·a = −1; 3 = 3; 2 = 2; 0 = 0; 0 = 0, e·tr = e·tr. N ∩ N^⊥ = 0 by 2.2 and codim N^⊥ ≤ dim N | holds | none |
| 2.4 | ℙ², ℙ¹ × ℙ¹; abelian surface; [m]; d ≥ 3 remark | W = 0; 6 − ρ; m²; κ_ℚ on W is injective always (W ∩ N = 0), onto iff dim A₁ = ρ | holds | none |
| 3.1 | DVR; closed point of ℙ¹_ℝ with residue field ℂ; flat monomorphism from a field | Br(R) → Br(K); class from Br(ℝ) dies in Br(ℂ) = 0; a module killed by 𝔪_x and flat over the domain O_(X,x) forces 𝔪_x = 0, then an epimorphism of fields is an isomorphism | holds for every ℓ | none |
| 3.2 | Spec ℂ → Spec ℝ; dense open immersion; blow-up | ℤ/2 → 0; V = the image; V = complement of the centre | holds | none |
| 4.1 | 𝔸¹; Spec k ⊔ Spec k with two models; ℙ¹ over an algebraic closure of 𝔽₂, ℓ = 3; direction of the Galois action | T ↦ T^(pⁿ), scalars ↦ pⁿ-th powers; identity against the swap, equal for even n; F₁^*c₁(O(1)) = 2c₁ = p·(ν₁^*)⁻¹c₁; (id × Spec g)^*f(τ) = f(g⁻¹τ) on H⁰ of a finite étale scheme, the left action of g | holds; ν^*x = x ⇔ F^*x = pⁿx uses only torsion-freeness | none |
| 4.2 | n = 0; variant F_n^*x = x; −1 at n = e; V_ℓ form | ν₀ = id; eigenvalues of absolute value pⁿ ≠ 1; ν_(2e) fixes all; an eigenvector of V_ℓ scales into T_ℓ | holds | none |
| 4.3 | (ℙ¹, {0, ∞}), m invertible; the same over characteristic 2 with m = 2; (ℙ¹, {0}) → (ℙ¹, {0, ∞}); Z = ∅, X; Spec ℂ(t) | 0, ℤ/m, π an isomorphism; H¹ = H² = 0 of ℙ¹ by Artin–Schreier, so H²(X, Z) = 0, H¹(X, Z) = ℤ/2; f⁻¹(U) ⊆ U′, ℤ/m → 0; isomorphism, 0; H² = 0 with H¹ limit not finitely generated | holds | none |
| 4.4 | ℓ = char k; b = 0 allowed; B depending on t; ℙ², Z = ∅; change of root datum | only t = 0, B = 1; vacuous; b = ℓᵗ always; only v = 0 is curve-zero; β_(ζ∘u)(v) = β_ζ(u·v), same order | holds; quantifier order agrees with `Bound` in SurfaceTate/Exclusion.lean (B before t, the root datum and v; 0 < b ≤ B) | none |
| 4.5 | one algebraic closure against all; D as a closed subscheme that is a curve against the filed closed immersion of a smooth integral D of dimension 1 | isomorphic fields; the same, D being closed in a projective X | holds; agrees with `Exclusion` in the same file | C01 |
| 5.1 | the route, step by step; n = 0; Z = ∅; Z with a surface component; X disconnected | eigenvalues p^(n/2) on H¹(Z, ℚ_ℓ(1)) under the natural pullback against pⁿ, so F_n^* − pⁿ is invertible on the image of the boundary map; equal at n = 0; no correction needed; y need not restrict to 0; 2.4 is stated for such X | holds | none |
| 5.2 | components of dimension 0, 1, 2; X = ∅ | T_ℓ = 0; T_ℓ = 0; 5.1, 3.2 and the injectivity bullet of 4.2 | holds | none |
| 5.3 | Spec F ⊔ Spec F; non-split quadric; converse under semisimplicity; X₀ of any dimension in (a) | H² = 0; invariants ℚ_ℓ(a + b) with a + b = c₁(Nm O(1, 0)); invariants of H² map onto those of the quotient, then Tate over F′ puts them in N = ker κ_ℚ; the route of (a) uses no dimension | holds | none |
| unit §2.26 | its four Checks; the route of each of its four statements | as in Conventions (v), 1.1, 1.2, 1.3 above | holds | none |
| unit §4.10 | 𝔾_a in char p; ℤ/2; 𝔾_m with n = p; 𝔾_m over ℝ; μ_p; each step of the route | [p] = 0; not surjective, étale; homeomorphism with differential 0; −1 not a square; [p + 1] = id and the reduced subgroup trivial; miracle flatness applies as O is regular, hence Cohen–Macaulay, with closed fibre of dimension 0 | holds | none |

## Headline theorems and padding

Headlines of the README: the divisibility of numerically trivial classes and its consequence for
Chern classes (0.1); curve detection (2.2) and the eigen-lift (2.4); the bound gives the strong
property (5.1); exclusion gives it in dimension at most two (5.2); the Tate conjecture for divisors
from the strong property (5.3). `Suggested.lean` states 0.1, the only one statable at the pins, and
its module docstring names the others with what each lacks. I checked the lacks at the pins:
`GmEtale` and `muEtale` occur in one Tau Ceti file, so there is no comparison f⁻¹𝔾_m → 𝔾_m or
f⁻¹μ_n → μ_n; the Kummer sequence is on the big site only; the only `hilbert90` is for fields;
`TauCeti.smallEtaleGaloisAction` exists as the docstring says. Nothing is padding: one theorem, no
definition, no `set_option`, no sorry'd data, `theorem` throughout.

## Verified sound

- Declarations read: 3 (1 in `Suggested.lean`, 2 in the addition), each against its README statement
  and the elaborated type on record; the type of the one theorem of `Suggested.lean` agrees with
  README 0.1 and lost no binder.
- Targets read: 19 sections of the README with its conventions, and both supplier units, every line.
- Checks and examples tested: 56 Checks and 14 examples of the README and 9 Checks of the two units;
  none false, none vacuous, none a restatement of a definition.
- Locators verified: 3 of KLE05 (Remark 5.25, p. 51; Theorem 6.3, pp. 52–53; Proposition 6.12, p. 57,
  with Remark 6.14 for complete X; the printed page was read from the running head), 3 of OAI26TCD
  (Lemma 3.1 and display (3.1), p. 18; Definitions 3.2–3.3, p. 19; Theorem 3.11, p. 21), and 12 files
  of OAI26lib with the cited declarations (`Generic`, `br_birational`, `motion`, `StrongTate`,
  `CurveZero`, `Bound`, `Exclusion`, `absBr`, `strong_of_bound`, `surface_piece`, the instance of
  `SurfaceStrong`), including that the curve-detection and eigen-lift lemmas assume a field algebraic
  over a finite field and that the kernel statement assumes finite generation.
- Library names: 33 names checked at the pins and found with the stated meaning and file: every entry
  of the Tau Ceti contract list, `CategoryTheory.Sheaf.H`, `smallEtaleTopology`, `IsRegularLocalRing`,
  `WeierstrassCurve.Affine.zsmul_surjective` (over a separably closed field, as the Scope says), and
  every Mathlib and Tau Ceti name of the two units.
- Sibling citations checked: 58 rows above, all hold.
- Ownership: the Tate module of H²(X, 𝔾_m), the ℓ-adic Kummer limit, Frobenius germs, the strong
  property, curve-zero classes, the divisibility of numerically trivial classes, and multiplication
  by n on connected commutative group schemes were searched by object on main and at the open heads;
  no other owner (the nearest are statements for elliptic curves and abelian schemes, and the
  equivalences of MotivesAndAlgebraicCycles §7.2 for fibred surfaces, which this roadmap does not
  restate).
- The two additions: each is placed after the last unit of its layer (4.9, 2.25), in the form of that
  unit, under the next free id; no gap wording, no record line, no source line, the route visible;
  SchemeAndStackFoundations declares none of its §2.22 names in its Lean file, so §2.26 needs no
  declaration; the pinned libraries state neither.
- Policy: no pull-request number, no machine path, no extraction line number, no `lemma` declaration,
  no gap; the pull request changes only the package folder.
- The filed §6 (classes carried by cochain gerbes, with its addition on relative gerbes) is not
  carried; a repair of the package review marked it not actionable in this package, and its reason
  still holds: RankGapsOnThickCrosses has a filed target on the board and no text, is not on main,
  not an open pull request and not in the merge order. Not raised again.
- Filed text: 6 sections compared, with the Conventions and the two closing paragraphs; departures: none (§6 settled as above; the rows marked corrected in the earlier repair reports, §§2(b), 2(d), 3(a), 3(b), 4(b), 4(d), 5(a), stand beside their filed forms as "In particular" clauses; C01 concerns a remark of the filed status line of §4(e), whose status is carried).

## Not verifiable

- Elaboration: no Lean was run in this pass. The elaborated type of the theorem of `Suggested.lean`
  is the one on record for this head; the two declarations of the GroupSchemesOverABase unit were
  elaborated by an earlier repair of the package, not here, and not at the place where the port puts
  them.
- The formal library's hypothesis `Good n X`, under which its Kummer, limit and Tate-module lemmas
  are stated: its definition is in a file I did not open, so "for every scheme on which the relevant
  integer is invertible" (Scope) was checked only up to that name.
- The formal library's files on Frobenius germs and scheme pairs, which the filed Source lines name
  for 4.1 and 4.3: the README does not cite them and I did not open them.
- Kleiman's chapter in the AMS volume: the arXiv version was read and is the one cited.
- The texts of DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses: neither exists
  yet, so what the README says is planned there could not be compared.

## Source issues

- none

## For the human reviewers

- **Filed text.** §6 of board issue 40654 (classes carried by cochain gerbes, and the relative-gerbe addition to AlgebraicModuliForArithmeticGeometry) is absent; the README's Scope section defers it to a planned Part IV.
- **Ownership.** The ℓ-adic Kummer limit is added to SchemeAndStackFoundations as §2.26, as filed, and Layer 1 only cites it; whether it stays there is the maintainers' choice.
- **Licence.** OAI26TCD and OAI26lib are files of one public repository under Apache-2.0, recorded as `author-page` in `sources.toml`; neither is refereed, and no passage of either is reproduced.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "72ed3900abf91857fc8ebf9e7eab847286a38cc8", "job": "RT-TwistedBundlesAndHermitianPencils~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
