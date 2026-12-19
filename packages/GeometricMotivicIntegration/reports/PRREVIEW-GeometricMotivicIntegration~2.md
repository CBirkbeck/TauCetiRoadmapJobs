# Review of GeometricMotivicIntegration (pull request #7175 at 191623a)
**Verdict:** needs changes

**Summary.** Changes are needed. All nine findings of the previous review are repaired. Four new findings remain, all about the mathematics:
- §3.4's proof route needs a change of variables for morphisms defined over k[t], which no section states.
- Layer 1 builds the measure for varieties that need not be reduced, and for a non-reduced one its construction gives 0 while its limit formula gives 1.
- Stable cylinders are not closed under complement, so they do not form a Boolean algebra.
- §0.1's non-example is false in characteristic 2.

There are two small corrections and one format note. One question of ownership between two open pull requests is left for a human.

## R01 (P2) — §3.4's route uses a change of variables for k[t]-morphisms, and neither §1.4 nor any supplier states one

§3.4 says of its proof that "it requires the change of variables of §1.4 for X singular" (line 727). §1.4 is stated for L(h) with h : Y → X a proper birational morphism of k-varieties. That does not cover the step the cited proof takes.

In Denef–Loeser 2002 the weight w(γ) enters through Lemma 3.3. Its map λ sends (x₁, …, x_n) to the image of (t^(e₁/d)x₁, …, t^(e_n/d)x_n) (2.3, 2.6). It is a morphism of k[t]-schemes (𝔸ⁿ/G_γ) ⊗ k[t] → X ⊗ k[t], not the base change of a morphism over k, and it is not birational onto X. The lemma is proved by Theorem 1.16, the change of variables for k[t]-morphisms L(Y) → L(X) that are bijective from B onto A, with ord_t J_h as in 1.14. That theorem rests on Lemma 1.17. The sets L(X)^g_(0,γ) are k[t]-semi-algebraic (Proposition 2.4), which §1.7's semi-algebraic sets, with coefficients in k, do not include. Lemma 3.4 uses further the fibration of Lemma 3.5 for the finite quotient map 𝔸ⁿ → 𝔸ⁿ/G. An implementer who has §§1.3–1.5 and 1.7 cannot carry out §§2–3 of the source.

Repair:
- state in §1.4 the form for k[t]-morphisms (Denef–Loeser 2002, Theorem 1.16 with Lemma 1.17; Theorem A.10 for measurable sets), with the order of the Jacobian of 1.14;
- state in §1.7 the k[t]-semi-algebraic sets and their measure (1.4 and 1.13 there);
- name Lemma 3.5 in §3.4, and replace the quoted sentence by a reference to these.

## R02 (P2) — Layer 1's measure is stated for varieties that need not be reduced, and for a non-reduced X the construction of §1.3 contradicts its limit formula

Convention 1 says a variety "need not be reduced … unless stated", and §§1.2–1.5 ask only for "pure dimension d". §1.7's own Check uses X = Spec k[x]/(x²).

Take that X, with d = 0. Its only arc is x = 0, and Jac_X = Fitt₀(Ω_X) = (x) has order ∞ on it. Every Cont^e(Jac_X) is empty, and X_sing = X. So §1.3's definition on cylinders gives μ(L(X)) = Σ_e μ̃(∅) = 0. The limit formula of the same section gives lim [π_n L(X)]𝕃⁰ = 1, and says μ(L(X)) ≠ 0. The same happens for 𝔸¹ × Spec k[ε]/(ε²), with d = 1: the construction gives 0 and the limit gives 𝕃^(n+1)𝕃^(−(n+1)) = 1.

Denef–Loeser 1999, §1, take varieties to be reduced, and Lemmas 3.4, 4.1 and 4.4 are proved for those.

Repair, in Convention 5 or at the head of §1.2: "X reduced". Alternatively define μ on L(X) as the measure of L(X_red), with X_sing and Jac_X those of X_red; the two arc spaces have the same points, since K⟦t⟧ is reduced.

## R03 (P2) — Stable cylinders are closed under finite unions, intersections and differences, not under complement

§1.2 asks to prove that "stable cylinders form a Boolean algebra" (line 333). For singular X the complement of a stable cylinder need not be stable.

Take the cusp X = V(y² − x³). Its arcs through the origin are (s², s³) with ord s ≥ 1. Over the zero m-jet, the fibre of π_(m+1)(L(X)) → π_m(L(X)) is {(c²t^(m+1), 0)}, a line, when m is odd (ord s = (m+1)/2), and a single point when m is even. So π_0⁻¹(0) is stable at no level. It is the complement of the cylinder of arcs based at smooth points, which is stable at level 0. Nor is L(X) itself stable.

Looijenga, §2, says "Boolean ring (i.e., is closed under finite union and difference)".

Repair: "stable cylinders are closed under finite unions, intersections and differences".

## R04 (P2) — §0.1's non-example is false in characteristic 2, and §0.1 is stated over every field

The second Check of §0.1 (line 155) calls {x² = s} → 𝔾_m "an étale double cover with fibre two points". Convention 2 puts §0.1 over every field. In characteristic 2 the map is purely inseparable. Its fibre over s = 1 is Spec k[x]/((x − 1)²), one fat point of class 1, and then [B]·[F] = 𝕃 − 1 = [X]: the classes do not show the failure.

Repair: begin the Check "For char k ≠ 2, …".

## C01 — `bettiNumber` writes out again the body of Tau Ceti's `TauCeti.bettiNumber`

The pinned Tau Ceti has the Betti number of a topological space with coefficients in a ring, `TauCeti.bettiNumber k X j` (`TauCeti/AlgebraicTopology/Singular/BettiNumber.lean`), with its homotopy invariance and its value in degree 0. The definition in `Suggested.lean` spells out the same `finrank` of singular homology. On a copy of the file,

```lean
example (X : Scheme.{0}) [X.Over (Spec (.of ℂ))] (i : ℕ) :
    bettiNumber X i = TauCeti.bettiNumber ℚ
      (TauCeti.SchemePointTopology.complexPointsFunctor.obj (Over.mk (X ↘ Spec (.of ℂ)))) i := rfl
```

elaborates. Would you define `bettiNumber X i` as `TauCeti.bettiNumber ℚ` of the space of complex points, and list that declaration under "From Tau Ceti"? Its lemmas then apply to the headline as it stands.

## C02 — The motivic question in §4.6 names a subring without its ring of coefficients

The third bullet of §4.6 (line 887) asks "whether Z_f lies in the subring generated by the (1 − 𝕃^(−ν)T^N)⁻¹". That subring contains no class [Ẽ_I°], so read literally Z_f never lies in it. Denef–Loeser 1998, end of §2.4, adjoin the inverses to a coefficient ring, and ask it of the motivic Igusa function, valued in a Grothendieck ring of Chow motives. For Z_f the statement would be: "in the subring of M^μ̂_(X₀)[[T]] generated by M^μ̂_(X₀)[T] and the (1 − 𝕃^(−ν)T^N)⁻¹ with …", with a clause saying that the source asks it for its own zeta function.

## N01 — Jac_X and X_sing are used without a definition

§§1.2–1.4 use Jac_X and X_sing; Convention 4 defines only Jac_h. They are Fitt_d(Ω_X) and its zero locus, as in JetSchemesAndArcSpaces §7.3. One clause in Convention 4 would say so.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 relative rings (sampled) | 𝔾_m, ℙ¹, k[ε]/ε²; {x² = s}; char 2 | 𝕃 − 1, 1 + 𝕃, 1; [X] = 𝕃 − 1 against 2(𝕃 − 1); char 2: fibre a fat point, [B][F] = 𝕃 − 1 | DL01 §2.3 matches; Check false in char 2 | R04 |
| §0.2 completion (sampled) | 𝕃⁻¹; 1 − 𝕃⁻¹ in M_k, k ⊆ ℂ | 𝕃⁻¹ ∈ F¹ (S = pt, i = 1); χ_c(1 − 𝕃⁻¹) = 0 | holds; DL99 §1 and (3.2) | — |
| §0.3 monodromic rings (sampled) | μ_n translation against n points; V with a good action | E^μ̂: Σ_α [α] against n·[0]; H_c^(2n)(V) trivial character | matches DL01 §2.4 ("any good" action) and the supplier's §10.2 | — |
| §0.4 realizations (sampled) | ℙⁿ; elliptic curve; μ₂ × μ₂ diagonal | 1 + … + (uv)ⁿ; 1 − u − v + uv; E⁰ = 2 ≠ 1·1 | holds; DL99 (6.1): deg ≤ −2m on F^m | — |
| §0.5 smooth projective E (sampled) | quartic K3; elliptic curve | 1 + u² + 20uv + v² + (uv)²; 1 − u − v + uv | holds; DL99 (6.1), second paragraph | — |
| §1.1 Greenberg, `greenberg` | m + 1 ≥ c(n + 1 + s); c′ = max(N, c(2 + s)); F = x²; ι empty; ν/c < s | ⌊(m+1)/c⌋ − s ≥ n + 1; c′n + 1 ≥ c(n + 1 + s) for n ≥ 1; c = 1 fails at x = t^m; X⁰ ∣ anything | holds; Greenberg Thm 1, Cor 1–2, Remark | — |
| §1.2 stable cylinders (sampled) | 𝔸^d; cusp, zero m-jet | 𝕃^d𝕃^(−d) = 1; fibre a line (m odd), a point (m even) | Lemma 4.1 as cited; not closed under complement | R03 |
| §1.3 measure | Cont^m(x₁); cusp; Spec k[x]/(x²) | (1 − 𝕃⁻¹)𝕃^(−m), sum 1; 𝕃⁻¹/(𝕃 + 1) ∈ F² ∖ F³; construction 0 against limit 1 | holds for reduced X only | R02 |
| §1.4 change of variables | Bl₀𝔸²; injectivity off V(Jac_h) ∪ h⁻¹X_sing | 𝕃⁻²(𝕃² − 1 + 1) = 1; without Jacobian 1 + 𝕃⁻¹; h an open immersion there | holds; DL99 Lemma 3.4: n ≥ 2e, n ≥ e + ce′ | R01 (k[t] form absent) |
| §1.5 log resolution (sampled) | fibre count; 𝔸¹, ν = 2; cusp; A₁ | 𝔾_m^(|I|) × 𝔸^(nd − Σm_i); 𝕃⁻¹(𝕃 − 1)(1 + 1/(𝕃² − 1)), χ_c = 1/2; A₁: 1 | holds; DL99 Thm 5.1′ (4), Prop 6.3.2 | — |
| §1.6 products (sampled) | Cont^(≥1)(x) × Cont^(≥1)(y) | 𝕃⁻¹·𝕃⁻¹ = 𝕃⁻² = μ(π_0⁻¹(0)) in L(𝔸²) | holds; supplier §§4.2, 4.4 now cited | — |
| §1.7 rationality (sampled) | 𝔸^d; smooth X; k[x]/(x²) | 𝕃^d/(1 − 𝕃^dT); [X]/(1 − 𝕃^dT); P = 1/(1 − T) | holds; DL99 Thm 1.1, 5.1, 5.4; DL01 2.2.1, 2.3.1 | — |
| §2.1, `isKEquivalent_of_birationalOver` | n = 0; Bl_x S via (p, id) | Z = Spec k; p^*ω ≇ ω_Bl (differs by 𝒪(E)) | true in characteristic 0 | — |
| §2.2 Kontsevich (sampled) | Atiyah flop; Bl_x S | [X ∖ C] + [ℙ¹] on both sides; [Bl] = [S] + 𝕃 | holds; Veys §4.1 Theorem | — |
| §2.4, `hodgeNumber_eq_…`, `bettiNumber_eq_…` (sampled) | ℙ² against Bl_xℙ²; n = 0 | h^(1,1) = 1 against 2, not K-equivalent; h^(0,0) = 1 | Bat98 Thm 6.27, Cor 6.29; Bat99 Thm 1.1, 4.2 | C01 |
| §3.4 motivic McKay (sampled) | n = 2, G = μ₂; G trivial | ord_t ω_X = −ord_t 𝔪₀; μ^Gor = 𝕃⁻²(𝕃 + 1) = 𝕃⁻² + 𝕃⁻¹; G = 1: 𝕃^(−n) both sides | statement matches DL02 Thm 3.6, 5.1, (∗); route incomplete | R01 |
| §4.1 zeta function (sampled) | f = x; f = x², n = 2m; J relation | (𝕃 − 1)𝕃⁻¹T/(1 − 𝕃⁻¹T); [𝔛₂] = (𝕃 − 1)𝕃; (1 − T)J(T𝕃^(−d)) = [X₀] − Z^naive | holds; DL01 Def 3.2.1, §3.3.3 | — |
| §4.2–4.4 | f = x^N; xy | direct count Σ_m [μ_N]𝕃^(−m)T^(Nm) equals the formula; S_(f,0) = 1 − 𝕃 | holds; DL01 Thm 3.3.1, Def 3.5.3 | — |
| §4.5–4.6 | x^N; x² + y² | hsp = Σ_(j=1)^(N−1) t^(j/N); hsp = t; poles −ν_i/N_i with e ∣ N_i | holds; question's subring underspecified | C02 |
| §5.1 Denef's formula (sampled) | f = x on ℤ_p | p⁻¹(p − 1)(1 + p^(−s−1)/(1 − p^(−s−1))) = (1 − p⁻¹)/(1 − p^(−1−s)) | holds; DL98 Thm 2.4.1 | — |
| §5.4 Cluckers–Loeser (sampled) | W = {ord x ≥ 1} | 𝕃⁻¹ on both sides | holds; CL §8.6, §16.3, Thm 16.3.1 | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes | `K₀Var k`, universal property |
| §§0.1, 0.2, Conventions | SchemeAndStackFoundations §§0.7, 4.17 | yes | yes | dimension; SNC divisors |
| §0.3, §4.1, §4.4 | DonaldsonThomasTheoryDictionary §10.2 | yes, at its open head | yes | char 0; relation for any good action; Z_f, S_f, S^φ_f |
| §0.4 | WeilConjectures §7.3 | yes | yes | point counts on `K₀Var k` |
| §0.4, §3.3 | TopologicalMirrorSymmetryForHitchinSystems §§0.1, 0.6 | yes | yes | Eχ_G; E_st([Y/Γ]) with the age |
| §0.5 | ComplexKahlerGeometry §6.3 | yes | yes | Hodge decomposition |
| §0.5 | ComplexComparisonPartII §C1.9 | yes | yes | projective GAGA |
| §0.5, §4.5 | MixedHodgeModulesAndIrregularHodgeTheory §§5.1, 5.2, 5.3 | yes | yes | operations, weights, ψ_g |
| §0.5, §2.1, §2.4 | SchemeAndStackFoundations §§0.9, 2.6 | yes | yes | spreading out; coherent cohomology |
| §0.5, §2.1 | EllipticSurfacesAndUniruledness §0.1 | yes | yes | `IsSmoothProjectiveVariety` |
| §1.1, §4.1 | JetSchemesAndArcSpaces §§4.1, 4.3, 4.4, 7.1 | yes | yes | §7.1 used for the word "cylinder" only |
| §1.2 | JetSchemesAndArcSpaces §§4.3, 7.1 | yes | yes | k-form stated here (Lemma 4.1) |
| §1.3 | JetSchemesAndArcSpaces §7.1 | yes | yes | codimension, for smooth X |
| §1.4 | JetSchemesAndArcSpaces §7.3 | yes | yes | k-form stated here (Lemma 3.4) |
| §1.5 | JetSchemesAndArcSpaces §§4.2, 7.2, 7.4 | yes | yes | étale base change; Mather discrepancy |
| §1.6 | JetSchemesAndArcSpaces §§4.2, 4.4 | yes | yes | products |
| §§1.5, 1.7, 2.1, 3.1, 3.3, 3.4, 4.2, 5.4 | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.2, 7.5 | yes | yes | — |
| §1.7 | LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 3.4 | yes | yes | Pas elimination |
| §2.4 | MorseTheory §4.1 | yes | yes | b_j = dim_k H_j(M; k) |
| §3.1 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | discrepancies, klt |
| §4.1 | SchemeAndStackFoundations §§1.20–1.23 | yes | yes | finite quotients |
| §§4.5, 4.6 | LefschetzPencilsAndVanishingCycles §§0.5, 0.8a, 1.1 | yes | yes | Milnor fibres, monodromy theorem |
| §§5.1, 5.3 | LogicAndDefinabilityInNumberTheory §§2.5, 2.7, 2.8, 2.9 | yes | yes | §2.5 (a); gauge measures; Weil volume |
| §§5.1, 5.3 | SchemeAndStackFoundations §0.9a | yes | yes | good reduction |
| §5.4 | LogicAndDefinabilityInNumberTheory §§3.5, 3.7, 3.8, 3.11 | yes | yes | γ is the first two factors of §3.11's composite |

- Earlier findings: R01–R09 are all repaired (§3.4 uses the discrepancy against K_X; §§1.2, 1.4, 1.5 state the fibrations over k; §4.1 says étale-locally; §3.2 has "irreducible"; both Checks are corrected; §§0.3, 4.1, 4.4 cite the supplier's §10.2; §1.6 cites the product isomorphisms; the Betti-number form is in the Lean file; §5.2 is reworded). C01–C04 and N01–N04 are applied; the question on §0.3 is answered by restricting it to characteristic zero.
- Source locators checked against the text: about 70, in 11 sources (Greenberg on Numdam; the other ten from arXiv). All 15 sampled targets are covered.
- Library declarations opened at the pins: Mathlib `Scheme.PartialIso`, `Scheme.BirationalOver` (AlgebraicGeometry/Birational/Birational.lean); Tau Ceti `complexPointsFunctor` (Topology/Algebra/PointTopology/Scheme/Functor.lean), `differentialForms`, `Scheme.canonicalBundle` (AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean), `cohomologyBaseModule`, `TauCeti.bettiNumber`. Neither library has a Grothendieck ring of varieties, jet schemes or Greenberg's theorem.
- Cross-roadmap citations resolved: 60 section citations into 17 roadmaps, 16 on main and one at its open head; all found.
- Dependency check: `depcheck: 47 roadmaps, 162 edges, 0 problem(s)`. Nothing changes outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives the four `sorry` warnings only. The elaborated types of all 11 declarations were compared with their README statements; none lost a binder. `simp`, `rfl`, `infer_instance`, `trivial` and a one-term `exact` close none of the four sorried theorems.
- Downstream use: Kontsevich's theorem, Hodge-number form (§2.4), 7 clauses: characteristic 0 → Mathlib `CharZero`; smooth projective variety → `IsSmoothProjectiveVariety`; ω → Tau Ceti `Scheme.canonicalBundle`; birational morphism → `IsBirationalHom`; pullback → Tau Ceti `InvertibleSheaf.pullback`; K-equivalence → §2.1; h^(p,q) → `hodgeNumber`.
- Downstream use: Kontsevich's theorem, motivic form (§2.2), 4 clauses: M̂_k → §0.2; measure → §1.3 (reduced X, R02); change of variables → §1.4; K-equivalence → §2.1. Not statable at the pins, as the module docstring says.
- Downstream use: Batyrev's Betti numbers (§2.4), 3 clauses: X(ℂ) → Tau Ceti `complexPointsFunctor`; Betti number → `bettiNumber` (C01); hypotheses → as above. Greenberg (§1.1), 5 clauses, all Mathlib.

Overlap check: read JetSchemesAndArcSpaces, TopologicalMirrorSymmetryForHitchinSystems, LogicAndDefinabilityInNumberTheory, DonaldsonThomasTheoryDictionary, MinimalModelProgramDictionary, EllipticSurfacesAndUniruledness and AlgebraicFoliations. The monodromic rings, Z_f and S_f are owned by DonaldsonThomasTheoryDictionary §10.2 and cited here; jets, cylinders and the fibre lemma by JetSchemesAndArcSpaces, whose scope leaves the motivic measure and Greenberg's theorem outside it; the Cluckers–Loeser integral by LogicAndDefinabilityInNumberTheory. Greenberg's theorem is also stated by the open CiFieldsAndArtinsConjecture §1.1, for complete R; this roadmap is the owner, as the earlier pull request and the one that states Greenberg's Henselian generality with Corollaries 1–2, and the other should cite §1.1 here.

Source independence: 16 passages compared with 9 sources, none shared; largest share Denef–Loeser 2001, 23 of 92 locators; contents compared with Denef–Loeser 2001 §§2–5: independent (only Layer 4 runs beside its §§3.2–3.5, in the order its *Needs:* lines force).

Research link: Layers 1–4 are Kontsevich's motivic integration as developed by Denef–Loeser (1998, 1999, 2001, 2002) and used by Batyrev (1998, 1999) for stringy invariants and the McKay correspondence; Layer 4 states the monodromy conjecture (Denef–Loeser 2001, 3.4.1); Layer 5 is Cluckers–Loeser (2008), Theorem 16.3.1. From the sources read.

Scope: mainstream mathematics — Denef–Loeser, Invent. Math. 135 (1999), J. Algebraic Geom. 7 (1998), Compositio Math. 131 (2002); Cluckers–Loeser, Invent. Math. 173 (2008); Greenberg, Publ. Math. IHÉS 31 (1966). Venues read from the arXiv records' journal references and the Numdam title page; the author's name matches no cited work.

## Not verifiable

- Kontsevich's 1995 Orsay lecture: unpublished; the README cites the theorem through Veys and Batyrev.
- Bittner, §3: cited through MotivesAndAlgebraicCycles §4.20 only; not fetched.
- The venues of Batyrev's three papers and of Denef–Loeser 2001: the arXiv records carry no journal reference; they are as the README gives them.

## Source issues

- **Gap** in Denef–Loeser 2001 at §3.2, p. 9: the source says f̄_n is a locally trivial fibration because f̄_n(a·φ) = aⁿf̄_n(φ); it should say trivial after the base change b ↦ bⁿ, since for f = x², n = 2 it is not Zariski-locally trivial; affects nothing.

## For the human reviewers

- Greenberg's approximation theorem is stated here (§1.1, Henselian R) and in the open pull request #7234, CiFieldsAndArtinsConjecture §1.1 (complete R). Neither cites the other; which one owns it depends on the order in which they merge.
