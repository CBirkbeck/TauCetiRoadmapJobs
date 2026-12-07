Verdict: design
Name: LocalUniformization
Base: none
Owner: none

## Scope

The roadmap develops local uniformization of valuations: for a valuation subring `V` of the function
field `K` of an integral Noetherian scheme `X`, with centre `x` on `X`, a model dominating `X` on which
the centre of `V` is a regular point. It owns the notions (the four existence forms, the cofinal and
logarithmic forms, the function-field forms over a base, monomialization), the commutative-algebra tools
they need, the theorems of the literature with their exact hypotheses, and the bridge from local
uniformization back to resolution in dimension at most three. No roadmap on main, in an open pull
request or on the board owns any of this (see the report). The filed statement (board issue #26494) is
the design's input; this file fixes its generality, its suppliers and its ownership where they differ
from the filed text.

**Carriers.** As filed: a valuation is a Mathlib `ValuationSubring K`, valuations are compared through
their subrings, domination is the order of Mathlib's `LocalSubring K`, the centre on a ring is Tau Ceti's
`Valuation.centerIdeal`, the centre on a scheme is the image of the closed point of a valuative point
(AdicCoefficientsAndComparisonsPartII §PA.1.3; part of the data unless `X` is separated), regularity is
Mathlib's `IsRegularLocalRing` of the stalk (Tau Ceti `IsRegular` for schemes), blow-ups are Tau Ceti's
`Scheme.IdealSheafData.blowup` with charts `Ideal.affineBlowup`, modifications are Tau Ceti's
`IsModification`. Value groups, residue fields, height and rational rank follow LocalFieldsRamificationPartII
(Conventions, §§5.1–5.3). For the additive notation follow DefectOfValuedFields (Conventions): additive in
the prose, Mathlib's multiplicative value groups in Lean. Its design introduces no additive carrier, so the
"amendment to the owner of `Valuation.addValValueGroup`" that the filed text attributes to that roadmap
does not exist. If a Lean statement needs Tau Ceti's `Valuation.addValValueGroup`, the comparison of its
value group with `Γ_V` is a lemma of this roadmap.

**Owned here** (filed Layers 0–6, with the corrections below):

- **Valuations and local rings.** Algebraic local rings and models of a function field over a Noetherian
  base. Local blow-ups and monoidal and quadratic transforms along a valuation. Their behaviour for
  composite valuations.
- **Abhyankar's inequality for local rings.** For `V` dominating a Noetherian local domain `R`:
  `rr(Γ_V) + trdeg(κ_V/κ_R) ≤ dim R`, with the equality case, and the height bound. The filed text
  assigns this to an amendment of LocalFieldsRamificationPartII §5.3. That section, on main, proves only
  the inequality for field extensions. No roadmap or package plans the local-ring form: the accepted
  package IntegralClosureOfIdealsAndReductionsPartII does not contain Huneke–Swanson Theorem 6.6.7. So it
  is owned here, in Layer 0, and no amendment to a roadmap on main is requested.
- **The local uniformization properties.** The four existence forms, the cofinal and logarithmic forms
  (Temkin), the function-field forms over a base (Knaf–Kuhlmann), monomialization with and without
  divisibility, and their first properties.
- **Tools.** Positive bases of finitely generated ordered groups. Monomial and quasi-monomial
  valuations of regular local rings. Perron and primitive transforms. Monomial charts of valued
  rational function fields. Étale ascent, towers and constant extensions for smooth uniformizability.
- **Theorems.** The characteristic-zero and dimension-at-most-three cases as consequences of the global
  resolution theorems on main. Valuations without transcendence defect (Knaf–Kuhlmann 2005,
  Cutkosky 2022). Uniformization after finite and purely inseparable extensions (Knaf–Kuhlmann 2009,
  Temkin 2013). Reduction to height one (Novacoski–Spivakovsky, Temkin 2024).
- **Back to resolution.** Finite resolving families, Abhyankar's local factorization of birational
  extensions of two-dimensional regular local rings (Huneke–Swanson Theorem 14.5.2; no other owner), and
  the patching statement of Cossart–Piltant 2019, Proposition 4.6.

**Monomial and quasi-monomial valuations (filed (2.2)) are owned here and consumed by three open
targets.** NormalizedLinksAndModelFunctions (#26497), WeightedBlowUps (#26496) and
WeightedResolutionCharacteristicZero (#26506) all name "LocalUniformization (2.2)" as their owner.
NormalizedLinksAndModelFunctions needs them in every residue characteristic, at regular models over a
discrete valuation ring. The filed (2.2) states them only for excellent regular `ℚ`-schemes (Jonsson–Mustaţă)
and marks the rest. The general statement is the target here (Final targets, T3). It holds for every
Noetherian regular local ring and every residue characteristic. Mustaţă–Nicaise 2015, Lemma 2.4.3 gives
the expansions in any Noetherian local ring. The argument of their Proposition 2.4.4 uses only the
regular local ring at the point and its regular system of parameters. The Jonsson–Mustaţă setting and the
regular-model setting of Mustaţă–Nicaise become Checks. Weights in an ordered group of height above one
have no source: they are not a target, and the design may add them only with a written proof.

**Corrections of the filed text found at triage** (the design must use these, not the filed wording):

1. **DefectOfValuedFields numbering.** The filed text cites the numbering of that roadmap's *target*. Its
   design (board package, merge order after AdicCoefficientsAndComparisonsPartII) is numbered differently:
   - the dictionary "absolute inertia field = `Kᵘ`" is its Conventions;
   - filed (1.1) defectless fields → §2.1; (1.2) trivially valued fields → §2.3; (1.3) the henselization
     criterion → §2.2;
   - (2.1) tame dictionary → §6.1; (2.7) separably tame hulls → §6.6;
   - "opening of Layer 6" (valued function fields) → Conventions, *Function fields*, with §8.1;
   - (6.1) generalized stability → §8.2; (6.5)(a)–(c) inertial generation → §8.4;
   - (7.3)(a) henselian rationality in transcendence degree one → §9.3, first bullet.

   The design states the dictionary as a convention and gives §2.2 a complete route. So the "marked there"
   caveats that filed (2.5), (3.3), (3.4), (3.7) and (4.1) inherit no longer apply. Those items depend
   instead on DefectOfValuedFields being merged first.
2. **Filed (0.5)(i)** (standard valuation transcendence bases, the valuation of `k(T)`, finite generation
   of `Γ_K/Γ_k` and `κ_K/κ_k`, composites) is now owned by DefectOfValuedFields §8.1 itself. It is not an
   amendment to LocalFieldsRamificationPartII §5.3. Import it from §8.1.
3. **The altitude formula** over a universally catenary Noetherian domain, used by filed (2.4), is owned by
   IntegralClosureOfIdealsAndReductionsPartII §8.1 (a) (accepted board package). It is not an amendment to
   SchemeAndStackFoundations §0.16. The dimension formula for schemes of finite type over a field is Tau
   Ceti's `TauCeti.AlgebraicGeometry.topologicalKrullDimAt_eq_ringKrullDim_stalk_add_toNat_trdeg_residueField`.
4. **Filed (1.1), "(b) implies (c) for a general integral Noetherian X, to be established".** It is
   established by the following route, so all four forms are equivalent for every integral Noetherian `X`
   (T1).
   - Take `R′` = the localization at the centre of `R[a_1, …, a_r]`, with `a_i ∈ V`.
   - Choose an affine open `U = Spec A ∋ x` and write `a_i = b_i/d` with `b_i, d ∈ A`.
   - `d` has least value among `d, b_1, …, b_r`. So the centre of `V` on the blow-up of `U` along
     `(d, b_1, …, b_r)` lies in the `d`-chart `A[a_1, …, a_r]`, and the local ring there is `R′`
     (Novacoski–Spivakovsky 2014, Lemma 2.10).
   - A blow-up of an open extends to a blow-up of `X` along a finite-type ideal (Stacks, Tag 080M).

   For `X` a model of a function field this is also Temkin 2013, Remark 1.3.4.
5. **Filed (3.1), cofinal form in characteristic zero.** Route: given a blow-up `X₁ → X`, apply
   ResolutionOfSingularitiesCharacteristicZero §7.5 to `X₁`. The composite of the resulting blow-ups with
   `X₁ → X` is again a blow-up of `X` (Stacks, Tag 080B). The pair form uses §7.7 the same way. The
   design must write this out; the filed text left it open.
6. **ArcTopologyAndDescent §0.7** (on main) owns the presentation of every valuation algebra over a
   characteristic-zero field as a filtered colimit of smooth algebras. Its proof sketch passes through the
   function-field statement of filed (3.1). The design states (3.1) as the model form (T5) and cites §0.7
   for the colimit presentation, which it must not restate. "Valuation rings are directed unions of
   smooth algebras" in characteristic zero is §0.7's.
7. **Filed (3.8), density input.** Use Kuhlmann 2000, Theorem 20.3 (read). Kuhlmann 2004 is paywalled and
   recorded as cited by locator only.
8. **Filed (2.1).** Knaf–Kuhlmann 2005, Lemma 4.2 states the result and says it follows by induction on
   the rank. Elliott 1979 is an attribution only.
9. **Filed (0.5), height bound.** It follows from Huneke–Swanson Theorem 6.6.7 (1), since the height is at
   most the rational rank. Temkin 2024, Lemma 2.1.3 is a second proof.

**Not owned here** (as filed, with owners checked):

- Global resolution and its three-dimensional inputs: ResolutionOfSingularitiesCharacteristicZero;
  AdicCoefficientsAndComparisonsPartII §§0.10–0.12; LogicAndDefinabilityInNumberTheoryPartII §1.3b.
- Global factorization of proper birational morphisms of regular surfaces (Stacks, Tag 0C5R):
  EllipticKTheory §6.4.
- Alterations and the alteration topologies, including Gabber's weak and prime-to-`ℓ` local
  uniformization: SchemeAndStackFoundations §§4.16–4.20; AdicCoefficientsAndComparisonsPartII Layer PA.6;
  EtaleDualityAndPerverseSheavesPartII Layers 0–2.
- General valued-field theory: LocalFieldsRamificationPartII; DefectOfValuedFields; AxKochenErshov.
- Zariski–Riemann spaces beyond what is consumed: AdicCoefficientsAndComparisonsPartII Layer PA.1;
  ClassicalAdicEtaleCohomology §2.4.
- Spaces of real valuations and model functions: the planned NormalizedLinksAndModelFunctions.
- Key polynomials. They are used only in the proof of the marked filed (3.6).
- Logarithmic and toroidal uniformization, fans and log regularity: AdicCoefficientsAndComparisonsPartII
  Layer PA.4; CrystallineCohomology; ConeComplexesAndSubdivisions; the planned ToroidalEmbeddings.
- Weighted blow-ups and the valuations of weighted centres: the planned WeightedBlowUps, which consumes
  T3.
- Local monomialization of morphisms; simultaneous uniformization in towers.
- Uniformization on rigid, Berkovich and adic spaces.
- Reduction to height one for rings with zero divisors (Novacoski–Spivakovsky, arXiv:1509.03122).

## Final targets

Notation as in Scope. `K` is a field, `V` a valuation subring of `K`, and `v` its additive valuation.
"Valuation of `K/k`" means `k ⊆ V`. The equality `trdeg(K/k) = rr(Γ_V) + trdeg(κ_V/k)` is written out
and not named.

- **T1 — the four forms agree** (filed (0.2), (1.1)). Let `X` be an integral Noetherian scheme with
  function field `K`, `V` centred at `x`, and `R = O_{X,x}`. The following are equivalent:
  - (a) a finite sequence of local blow-ups of `R` along `V` ends in a regular local ring;
  - (b) `V` dominates a regular local ring, essentially of finite type over `R`, with fraction field `K`;
  - (c) some blow-up of `X` along a nonzero ideal of finite type is regular at the centre of `V`;
  - (d) some modification of `X` is regular at the centre of `V`.

  Supporting statements:
  - a local blow-up along a finitely generated ideal is independent of the element of least value, and
    is the local ring at the centre on the blow-up of `Spec R`;
  - the local domains essentially of finite type over `R`, with fraction field `K` and dominated by `V`,
    are exactly the local blow-ups, and each is a composite of simple ones.

  (Novacoski–Spivakovsky 2014, Definitions 2.8, 2.11, 2.20, Lemmas 2.9, 2.10; Novacoski–Spivakovsky
  2016, §2; Temkin 2024, Definition 2.1.6; Stacks, Tag 080M; route in Scope, correction 4.)
- **T2 — Abhyankar's inequality for local rings** (filed (0.5)(ii)). Let `(R, m)` be a Noetherian local
  domain and `V` a valuation ring of `Frac R` dominating `R`. Then
  `rr(Γ_V) + trdeg(κ_V/κ_R) ≤ dim R`. In case of equality, `Γ_V ≅ ℤ^{rr(Γ_V)}` and `κ_V` is finitely
  generated over `κ_R`. In particular the height of `V` is at most `dim R`. (Huneke–Swanson 2006,
  Theorem 6.6.7, printed pp. 132–133; Temkin 2024, Lemma 2.1.3.) For an algebraic local ring over a field
  `k ⊆ V`, this equality and the function-field equality agree, by Tau Ceti's dimension formula.
- **T3 — monomial valuations** (filed (2.2), generalized). Let `(R, m)` be a Noetherian regular local ring
  with regular system of parameters `y_1, …, y_r` and `α ∈ ℝ_{≥0}^r`.
  - Every nonzero `f ∈ R` has, in `R̂`, an expansion `Σ c_β y^β` with each `c_β` zero or a unit.
  - There is a unique map `val_{y,α} : Frac(R) → ℝ ∪ {∞}` that is a valuation in the sense of filed
    (2.2) and, for every such expansion of every nonzero `f ∈ R`, takes the value
    `min{⟨α, β⟩ : c_β ≠ 0}`.
  - Its centre on `R` is the prime generated by the `y_i` with `α_i > 0`. It is trivial exactly when
    `α = 0`.

  (Mustaţă–Nicaise 2015, Lemma 2.4.3 and Proposition 2.4.4, whose argument is to be written for an
  arbitrary regular local ring; Jonsson–Mustaţă 2012, Proposition 3.1, as a Check in its setting.)
  Quasi-monomial valuations: those of filed (2.2), after Jonsson–Mustaţă 2012, §3.1, and the local form
  of Teissier 2014, Definition 7.23.
- **T4 — quasi-monomial = equality in T2** (filed (2.2)). Let `X` be a nonempty, separated, connected,
  regular, Noetherian, excellent `ℚ`-scheme. A real valuation `w` of `k(X)` centred at `x ∈ X` is
  quasi-monomial exactly when `rr(w(k(X)ˣ)) + trdeg(κ_w/κ(x)) = dim O_{X,x}`. (Jonsson–Mustaţă 2012, §3.2,
  Proposition 3.7; Ein–Lazarsfeld–Smith 2003, Proposition 2.8, for height one in characteristic zero.)
  A form in positive characteristic for function fields is a design question: from T9 if the design can
  derive it, else not a target.
- **T5 — characteristic zero** (filed (3.1)).
  - Let `K/k` be a function field of characteristic zero, `V` a valuation of `K/k` and `Z ⊂ V` finite.
    Then some integral separated `k`-scheme of finite type with function field `K` is smooth over `k` at
    the centre of `V`, and its local ring there contains `Z`. (Kuhlmann 2000, Theorem 15.1.)
  - Every valuation on an integral Noetherian quasi-excellent `ℚ`-scheme is uniformizable and log
    uniformizable in the cofinal senses of Temkin 2024, Definition 2.1.9. (Temkin 2024, Remark 2.1.11
    (iii)–(iv).)
  - Route: ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7 with Stacks Tag 080B. The design must
    write it out.
- **T6 — dimension at most three** (filed (3.2)). Let `X` be an integral Noetherian quasi-excellent
  scheme of dimension at most three, separated if of dimension three. Every valuation centred on `X`
  satisfies the forms of T1, by AdicCoefficientsAndComparisonsPartII §§0.10–0.12.
  The cofinal and logarithmic forms (Temkin 2024, Remark 2.1.11 (iv), after Cossart–Piltant) are a target
  only if the design derives them from those sections. Otherwise they are named.
- **T7 — no transcendence defect, trivial on the base** (filed (3.3)). Let `K/k` be a function field and
  `V` a valuation of `K/k` with `trdeg(K/k) = rr(Γ_V) + trdeg(κ_V/k)` and `κ_V/k` separable. Let `Z ⊂ V`
  be finite.
  - `V` is centred at a point `x` of a model of `K` over `k`.
  - The point `x` is smooth over `k`, with `dim O_{X,x} = rr(Γ_V)` and `Z ⊂ O_{X,x}`.
  - Every nonzero element of `Z` is a unit times a monomial in a regular system of parameters at `x`.
    (Knaf–Kuhlmann 2005, Theorem 1.1; published numbering.)
  - Without separability: the same after a finite purely inseparable extension of `k` (Corollary 5.2).
  - Structure form: Theorem 5.3.
- **T8 — the same over a base** (filed (3.4)). Hypotheses of Knaf–Kuhlmann 2005, Theorem 1.2:
  - `V ∩ k` nontrivial and defectless (DefectOfValuedFields §2.1);
  - `κ_V/κ_k` separable and `Γ_V/Γ_k` torsion-free;
  - `R ⊂ k ∩ V` a Noetherian regular local ring with fraction field `k`, dominated by `V`, of dimension
    at most two, and Nagata if of dimension two.

  Conclusion: uniformizability over `R` with monomialized nonzero `Z`. The dimension of the local ring at
  the centre is `rr(Γ_V/Γ_k) + 1` or `+ 2`, as there. The dimension-two case rests on Abhyankar 1965,
  §4, Theorem 2, cited by locator only.
- **T9 — no transcendence defect, any field** (filed (2.3), (3.5)). Let `K/k` be a function field over
  an arbitrary field and `V` a valuation of `K/k` of height `t` with the equality above.
  - `V` dominates a regular algebraic local ring with very good parameters, and the centres and residue
    fields of the coarsenings are as there. (Cutkosky 2022, Theorem 1.1.)
  - Primitive transforms monomialize any nonzero element of `V` and principalize any nonzero ideal by a
    monomial (Theorem 1.2).
  - Such rings dominate every algebraic local ring dominated by `V` (Theorem 1.3).
  - Inputs: Proposition 4.3, and de Moraes–Novacoski 2020, Theorem 2.1, in the rationally independent
    case only. The filed mark on the dependent case stays.
- **T10 — density** (filed (3.8)). For a function field `K/k` over a perfect field, the valuations of
  `K/k` strongly uniformizable over `k` are dense in the patch topology. (Knaf–Kuhlmann 2005, Corollary
  1.3; input Kuhlmann 2000, Theorem 20.3.)
- **T11 — a necessary condition and an extension** (filed (3.7)): Knaf–Kuhlmann 2009, Theorem 1.6,
  without the residue-separability assertion, as filed; Theorem 1.5. Filed (2.5)'s étale ascent, towers
  and constants (Knaf–Kuhlmann 2005, Lemma 5.1; Knaf–Kuhlmann 2009, Lemma 3.7, Corollary 3.6,
  Proposition 3.4) are their inputs and are targets with them.
- **T12 — after a finite extension** (filed (4.1)).
  - Knaf–Kuhlmann 2009, Theorem 1.1 (the relative core over a valuation ring of the base).
  - Theorems 1.2 and 1.4 and Corollary 1.3 stay marked as filed until the printed proof, or the author's
    version the operator holds, is compared.
  - (4.2): Temkin 2013, Theorem 1.3.2 and Corollary 1.3.3 (inseparable local uniformization).
- **T13 — reduction to height one** (filed (5.1), (5.2)).
  - Let `N′` be a class of Noetherian local domains closed under quotients by primes and under
    localizations of finitely generated birational extensions. If every valuation of height one centred
    on a member satisfies T1 (a), so does every valuation; likewise for monomialization without and with
    divisibility. (Novacoski–Spivakovsky 2014, Theorems 1.1–1.3; Novacoski–Spivakovsky 2016,
    Theorem 3.1.)
  - For a class `S` of quasi-excellent schemes closed under modifications and closed immersions, the
    cofinal and logarithmic forms reduce to height one. (Temkin 2024, Theorem 2.3.1.)
- **T14 — back to resolution** (filed (6.2), (6.3)).
  - Let `R ⊆ T` be two-dimensional regular local rings with the same fraction field. They are joined by
    a unique chain of quadratic transforms. (Huneke–Swanson 2006, Theorem 14.5.2.)
  - Let `X` be a reduced, separated, Noetherian, quasi-excellent scheme of dimension at most three that
    satisfies condition (LU) of Cossart–Piltant 2019, §4.1, at every three-dimensional local ring of its
    irreducible components. Then `X` has the resolution of Cossart–Piltant 2019, Theorem 1.1.
    (Proposition 4.6, with Lemma 4.5 and Propositions 4.2–4.4.)
  - Filed (6.1), finite resolving families, stays "to be established": a target only if the design
    writes the argument. Inputs: AdicCoefficientsAndComparisonsPartII §PA.1.4, openness of regular loci
    of quasi-excellent schemes (SchemeAndStackFoundations §0.21), T1, and Cossart–Piltant 2019, proof of
    Proposition 4.6, Step 3.

Named only, not targets: filed (1.5) (Teissier's embedded form), (3.6) (Teissier 2014, Corollary 7.25,
arXiv v4 only), (3.9) (simultaneous uniformization, arXiv version of Knaf–Kuhlmann 2005 only), (4.3)
(alteration comparisons), (6.4) (the open problem: Temkin 2024, Conjecture 2.1.10).

## Suppliers

On main:

- **AdicCoefficientsAndComparisonsPartII**
  - §§PA.1.1–PA.1.8: pointed Riemann–Zariski spaces, valuative points and centres (PA.1.3),
    compactness (PA.1.4), constructible topology;
  - §PA.0.8: snc supports;
  - §§PA.0.10–0.12: universal resolvability in dimension at most three;
  - §§PA.5.2a–5.2b and §PA.5.3: inputs of Temkin 2013;
  - §§PA.6.3–6.4: comparison only.
- **ResolutionOfSingularitiesCharacteristicZero** §7.5 (strong resolution of quasi-excellent
  `ℚ`-schemes) and §7.7 (principalization with snc support).
- **LocalFieldsRamificationPartII**: Conventions; §§1.2–1.3 (henselization); §§2.1–2.3; §2.7; §§5.1–5.3
  (composites, coarsening chains, the Abhyankar inequality for field extensions and the height bound).
- **SchemeAndStackFoundations**
  - §0.16 (universally catenary); §§0.20–0.21 (Nagata, quasi-excellent, J-2);
  - §4.11 (modifications); §4.13 (regular schemes, curves; regular = smooth over a perfect field);
  - §§4.16–4.17 (alterations, snc divisors); §4.19 (comparison only).
- **ArcTopologyAndDescent** §0.7 (characteristic-zero smooth approximation: cite, do not restate).
- **EtaleDualityAndPerverseSheavesPartII** §§0.4, 0.6–0.7, 2.2–2.3 (comparison only).
- **LogicAndDefinabilityInNumberTheoryPartII** §1.3b (comparison only).
- **ClassicalAdicEtaleCohomology** §2.4 and §5.3 (Gauss valuation).
- **EllipticKTheory** §6.4 (comparison only).

On the board, earlier in the merge order:

- **DefectOfValuedFields** (design accepted; package review asked for changes): Conventions, §§2.1–2.3,
  §6.1, §6.6, §§8.1–8.2, §8.4, §9.3 (first bullet). Its "Downstream consumers" already lists exactly
  these sections for a planned local-uniformization roadmap.
- **IntegralClosureOfIdealsAndReductionsPartII** (package accepted): §8.1 (Cohen's dimension inequality,
  equality over universally catenary rings, the dimension formula), for filed (2.4). Optionally §12.7
  (divisorial valuations) for Checks of T2/T4.

Libraries:

- Mathlib: `ValuationSubring`, `LocalSubring` (with `LocalSubring.exists_le_valuationSubring`),
  `IsRegularLocalRing`, `Algebra.EssFiniteType`, `Algebra.Smooth`, `IsStandardEtale`, valuative criteria,
  `Scheme.functionField`.
- Tau Ceti:
  - `Valuation.centerIdeal`, `Valuation.addValValueGroup`;
  - `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `Ideal.affineBlowup`,
    `TauCeti.AlgebraicGeometry.IsModification`, `TauCeti.AlgebraicGeometry.IsRegular`;
  - `TauCeti.Ring.IsNagata`, `TauCeti.Excellence.IsUniversallyCatenary`;
  - the local dimension formula
    `TauCeti.AlgebraicGeometry.topologicalKrullDimAt_eq_ringKrullDim_stalk_add_toNat_trdeg_residueField`.

Merge order: after IntegralClosureOfIdealsAndReductionsPartII (the latest of its suppliers), and before
the three consumers below.

## Consumers

- **NormalizedLinksAndModelFunctions** (open target #26497): T3 (monomial valuations at regular models,
  every residue characteristic) and T4.
- **WeightedBlowUps** (open target #26496): T3, for the monomial valuation of a weighted centre (its
  Layer 5 (e)).
- **WeightedResolutionCharacteristicZero** (open target #26506): T3, through WeightedBlowUps.
- Later roadmaps that argue valuation by valuation on a Zariski–Riemann space (T1, T13, T14). The model
  theory of valued function fields (T7, T8). Local semistable-reduction arguments that separate monomial
  from non-monomial valuations (T3, T9).

## Sources

All texts below were fetched through the sources service and recorded in
`packages/LocalUniformization/sources.toml` (`sources check`: 0 problems). The operator holds every
open text locally; they were read from there (licence class operator-local).

- Knaf–Kuhlmann 2005 (KK05), Ann. Sci. ÉNS 38. Published Numdam text, journal numbering. The arXiv v1
  has extra Theorem 1.4 and Corollary 1.5.
- Knaf–Kuhlmann 2009 (KK09), Adv. Math. 221. arXiv math/0702856v1 numbering. An author-page version is
  held but was not compared.
- Kuhlmann 2000 (K00), arXiv 1003.5689v1: Theorems 6.2, 15.1, 20.3.
- Kuhlmann 2010 (K10), arXiv 1003.5678: Lemmas 2.5, 2.8, Corollary 2.6.
- Temkin 2013 (T13), arXiv 0804.1554v3: Theorem 1.3.2, Corollary 1.3.3, Remark 1.3.4.
- Temkin 2024 (T24), arXiv 2301.09160v2: §2.1, Theorem 2.3.1.
- Novacoski–Spivakovsky 2014 (NS14), arXiv 1204.4751v1. Novacoski–Spivakovsky 2016 (NS16), arXiv
  1509.06350v1. Novacoski–Spivakovsky (NS16z), arXiv 1509.03122v1, exclusion only.
- Cutkosky 2022 (C22), arXiv 2003.06374v3.
- Cossart–Piltant 2019 (CP19), arXiv 1412.0868v2: §4.1, Propositions 4.1–4.6, Lemma 4.5.
- Jonsson–Mustaţă 2012 (JM12), published AIF text, open access.
- Mustaţă–Nicaise 2015 (MN15), published *Algebraic Geometry* text, open access: §2.4.
- Ein–Lazarsfeld–Smith 2003 (ELS03), arXiv math/0202303v1.
- Teissier 2014 (Te14), arXiv 1401.5204v4. Teissier 2003 (Te03), arXiv math/0303200v1.
- de Moraes–Novacoski 2020 (dMN20), arXiv 1907.02094v1.
- Huneke–Swanson 2006 (HS06), operator-local: Theorems 6.6.7, 14.5.2, B.3.2.
- The Stacks project (open repository): Tags 0C5R, 080B, 080M.

Cited by locator without the text (uncertified; attribution, or an input stated elsewhere):

- Abhyankar 1965 (A65), Math. Ann. 159, paywalled: §4, Theorem 2.
- Kuhlmann 2004 (K04), Adv. Math. 188, paywalled.
- Zariski 1940 (Z40), Zariski 1944 Bull. AMS (Z44c), Zariski 1944 Ann. Math. (Z44r).
- Abhyankar 1956 (A56v and A56s) and the Abhyankar 1966 book (A66).
- Elliott 1979 (E79).

Every statement attributed to one of these is taken from a text that was read (see the version notes in
the manifest). So no text request was filed.

## Risks

- **Supplier status.** DefectOfValuedFields is a board package whose package review asked for changes.
  Its section numbers (the mapping in Scope, correction 1) may still move, and T7, T8, T11 and T12 cannot
  be designed against a moving target. IntegralClosureOfIdealsAndReductionsPartII is accepted but not
  merged. Both must precede this roadmap.
- **Size.** Filed Layers 0–6 are a large body: two long valuation-theoretic papers (KK05, KK09), C22,
  two reduction theorems and the dimension-three patching. If the plan does not fit one roadmap, the
  natural cut is by mathematics: the notions, tools, T1–T10 and T13 first; the finite-extension theorems
  (T12) and the bridge to resolution (T14) in a Part II.
- **Marked statements.** These remain marks, not targets:
  - KK09 Theorems 1.2 and 1.4 and Corollary 1.3: journal text not opened. The operator's author-page
    copy may settle this at design.
  - Te14 Corollary 7.25: arXiv only; possible dependence on the conditional statements of Te03.
  - The dependent-values case of dMN20; filed (6.1); the cofinal/log forms of T6.
- **Design obligations.** T1's equivalence (b ⇒ c), T3 for an arbitrary regular local ring, and T5's
  cofinal/log forms have a route but no single source statement. The design must write the arguments
  (routes in Scope).
- **Uncertified input.** T8 in dimension two rests on A65, which is paywalled. A human may name a legal
  copy; otherwise that case stays cited by locator.
- **Carriers.** The function-field forms over a non-Noetherian base (KK09) need finitely presented
  schemes over valuation rings and smoothness at a point. The centre is a valuative point and must be
  carried as data for non-separated `X` (AdicCoefficientsAndComparisonsPartII §PA.1.3). Real valuations
  (T3, T4) are maps to `ℝ ∪ {∞}`, not valuation subrings; the design must fix the carrier (Mathlib
  `AddValuation K (WithTop ℝ)`) and its comparison with the subring.
- **Terminology drift between the sources.** KK05 calls "`R`-uniformizable" what KK09 and the filed text
  call "strongly `R`-uniformizable". NS14's "(weak) embedded local uniformization" is the filed
  monomialization. The design must fix one vocabulary and give the dictionary.
