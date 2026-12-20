<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7895048780 -->
Review (claude) of 72e079d

Verdict: needs_changes

**Source independence:** 16 passages compared with 6 sources (OAI26TCD, OAI26CC, TAT66, MIL86, MOR19, KAH23), 9 of them shared with OAI26TCD (R02); largest share OAI26TCD, 25 of 66 locators; contents compared with OAI26TCD (Parts I–III, Sections 1–14): independent (the layers put the published consequences first and do not map onto its sections in order).

**Research link:** Layers 1–5 state Tate (1966), Milne (1975, 1986), de Jong–Morrow (2019), Ambrosi (2018), Kahn (2023) and Kato–Trihan (2003) on divisor classes, Brauer groups and BSD over function fields; Layers 6–9 state the reduction of the OpenAI manuscript (2026). README summary and references; sources read as listed below.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the fourth headline and Layers 6–10, carried by the unrefereed OAI26TCD and its statement files in github.com/openai/math. Field: arithmetic geometry. The other headlines are in Sém. Bourbaki 1966, Ann. of Math. 102 (1975), Amer. J. Math. 108 (1986), Invent. Math. 153 (2003), read from the texts and their Numdam records.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Five proof routes use inputs that are named only in prose and that no section, supplier section or library declaration provides.

   An implementer scheduled on §3.1, §2.2, §2.3, §3.2 or §5.3 finds on the `*Needs:*` line only the layers of this roadmap and a few suppliers, and then meets, inside the route, theorems that nobody owns. The targets say "Prove", so these are real prerequisites, not background.

   How I know. (i) §3.1: the route needs, for a threefold `X` and for the chosen surface section, the criterion "`(C_ℚ)` holds iff the multiplicity of `q` on untwisted `H²` equals the rank of divisors modulo numerical equivalence". MOR19 Proposition 4.1 (i) ⇔ (iv) states it for geometrically connected varieties of every dimension, and the manuscript's proof invokes exactly this ("the pole assertion and Proposition 4.1", OAI26TCD line 3704). Here it is §2.1 (b), which is stated for surfaces only, in one direction only, and is not on the `*Needs:*` line of §3.1 (line 348). The same route names Deligne's least common multiple theorem, crystalline weak Lefschetz and Morrow's lifting criterion (MOR19 Corollary 1.5); I searched the roadmaps on main for each by name and found no section stating any of them. (ii) §2.2: "the flat cohomology of `μ_(pⁿ)` and the logarithmic de Rham–Witt complex" (line 274) appear on no `*Needs:*` line. (iii) §2.3 has no route at all, and its one all-characteristic locator, MIL86 Theorem 0.4 (b), is stated with the Euler characteristic `χ(X, 𝔾_m)` and the factor `(1 − q^(1−s))^(−ρ₁)` (MIL86 lines 142–146), not with `#Br`, `det(D_i·D_j)` and `#N_tors`; the passage from one form to the other for a surface is a computation that is at none of the cited places. (iv) §3.2: semi-purity, the weights of `H¹` of a smooth variety and de Jong's alteration theorem (KAH23 Théorème 1 uses it, line 229) are in the route and not in the needs; alterations do have an owner on main (AdicCoefficientsAndComparisons Layer L5, AdicCoefficientsAndComparisonsPartII Layer PA.0). (v) §5.3: "Route: the source's proof", with needs §§4.2–4.5 only, for a theorem whose text is not available to the roadmap.

   The smallest change: for each input, either cite the supplier section that states it, or give it a numbered section of this roadmap with its statement and locator (as §§7.3, 8.4 and 8.5 do for the joint statements), and list it on the `*Needs:*` line. For §3.1 that also means stating the criterion of §2.1 (b) in both directions for geometrically connected varieties of every dimension (MOR19 Proposition 4.1, MIL86 Proposition 0.3 and Section 8) and adding §2.1 to the needs. For §2.3, add the route: which of §2.2, the values `P_1(q^(−1))`, `P_3(q^(−1))` and the torsion of `Pic` turn Milne's Euler characteristic into the displayed right side. Tested on the instance that showed the problem: with the criterion stated for threefolds, the step "comparing the divisor rank with the common multiplicity" of §3.1 has a provider.

2. **F02** (P2) Layers 7 and 8 and three proof routes follow the manuscript's wording clause by clause, and three Checks reuse its examples without a locator.

   The roadmap is published under the project's licence, so its text may state the manuscript's definitions but not in the manuscript's expression. Placed side by side, the following passages keep the source's clauses in the source's order with words exchanged:

   - §7.1, simultaneous approximation, against Definition 2.3 (OAI26TCD lines 387–395): same seven clauses in the same order; shared runs "if D grows at most polynomially in t, dim M_t ≤ exp(O(t)), and" (14 tokens), "with these bounds fixed", "for the whole tuple".
   - §7.2 against Definitions 2.5–2.6 (lines 408–425): same sentence order (rows and signs, columns, cells, the display, what is independent of `a`).
   - §8.2 against Definitions 3.5–3.6 (lines 1000–1022): "Choose parameters x, y at z with H₁ = (y) and H₂ = (x)" is shared entire (12 tokens).
   - §8.3 against Definitions 3.7–3.10 (lines 1061–1098): "an étale local system of vector spaces over a finite subfield of" (11 words).
   - §2.1, route for (b), against §12.4, last paragraph, and the proof of Lemma 3.1 (lines 3064–3071, 943–958): finite group, "fixed part has dimension … orbit sums" (8 words), stable complement, fixed vector, generalized eigenvector, in that order.
   - §5.1 (a), route, against the proof of Proposition 13.2 (lines 3119–3124): "by normality of B and geometric integrality of Γ" (9 words), and the six steps in the source's order.
   - The addition to JacobianChallenge against the same proof (lines 3104–3116): "the kernel has one geometric point and zero tangent space" (10 words).

   Reuse: the Check of §7.1 is Example 2.4 as it stands (`κ^128`, `π₃₇`, `π₃₈`, `I₂ ⊗ π₄₀`, `5/256`; lines 397–403), the Check of §8.2 is the example after Definition 3.6 (`1 + xy·E₁₂` on `Z₂`, lines 1024–1042), and the Check of §7.2 uses the source's `n = 25` with a subgroup of order five (line 435). None carries a locator.

   The statements of J6, J7 and J8 are lists of hypotheses that can be written in one way; I do not count them. The repair is to write the definitions and routes in the roadmap's own form and to give the Checks their own instances (or cite the example). For instance:

   - §7.1: "The letters are *simultaneously approximable* when `D = O(t^C)` for some `C`, `log dim M_t = O(t)`, and each level has a finite stock `𝒯_t` of tuples `τ ∈ End(V_τ)^D`, `V_τ ≠ 0`, with `log #𝒯_t = o(t)` and `log max dim V_τ = o(t)`, such that for every symbol `a` the tuple `u(a)` is in the Zariski closure of the tuples `(g·(⊕_k τ^(k)_j)·g⁻¹ + R_j)_j`, where the `τ^(k)` run through `𝒯_t`, `g` is an isomorphism from `⊕_k V_(τ^(k))` to `M_t`, and the map `v ↦ (R₁v, …, R_Dv)` has rank at most `t^(−10)·dim M_t`." Check: on `κ^16`, `diag(π₅, π₆)` and `I₂ ⊗ π₈` differ by rank `3 + 2 = 5`, rank distance `5/32`.
   - §7.2 Check: `n = 27`, `H_t = 9ℤ/27ℤ`: `ξ = 9` is neither zero-sum nor charged, and 24 values are charged.
   - §8.2: "A cross on `X` is a pair of smooth connected curves `H₁, H₂` with `H₁² = H₂² = 0` and `H₁·H₂ = 1`, the one intersection point `z` being transversal, such that `H₁ + H₂` is ample; `y` and `x` are local equations of `H₁` and `H₂` at `z`." Check: for `d = 2`, the transition `1 + x·E₂₁ + xy·E₁₂` has letters `u₀₀ = I`, `u₁₀ = E₂₁`, `u₁₁ = E₁₂`, `u₀₁ = 0`.
   - §8.3: "`V` has finite étale monodromy when `V ≅ 𝒱 ⊗_𝔽 O` for a locally constant étale sheaf `𝒱` of finite-dimensional vector spaces over a finite field `𝔽 ⊂ κ`."
   - §2.1 (b): "Split `HQ(Y) = N ⊕ N^⊥` with `N` the span of the divisor classes of `Y_k̄`; the cup product is nondegenerate on `N` (Hodge index on each component of `Y_k̄`) and Frob-equivariant, so both summands are Frob-stable. Frob permutes a finite generating set of `N`, hence is semisimple there with `dim N^Frob = ρ(Y)`. On `N^⊥`, `(C_ℚ)` gives `ker(Frob − 1) = 0`, hence `ker (Frob − 1)^m = 0` for all `m`. So `T − 1` divides the characteristic polynomial of Frob on `HQ(Y)` exactly `ρ(Y)` times."
   - §5.1 (a): "Normalise the closure of `Γ` in a projective space over `B` and resolve it by AdicCoefficientsAndComparisonsPartII §0.11. `Y` is integral and dominates the Dedekind scheme `B`, so `π` is flat; `H⁰(Γ, O_Γ) = K` and `B` normal give `π_*O_Y = O_B`, hence connected fibres; a regular scheme of finite type over a perfect field is smooth; the valuative criterion extends the `K`-point."

   §8.1 and the addition to JacobianChallenge need the same treatment.

3. **F03** (P2) The scope section says this roadmap "does not restate" the equivalences of MotivesAndAlgebraicCycles §7.2 and that §7.2 "cannot hold" the Brauer-group statement, but §7.2 on main records it as a proof target and §§2.2, 5.1 (b) and 5.3 prove three of its arrows.

   A reader who wants to know where "divisor Tate implies finiteness of the Brauer group" is planned finds two owners and a scope paragraph that denies it. MotivesAndAlgebraicCycles §7.2 (README on main, second paragraph of the section) says: record as separate proof targets that, for a smooth projective surface fibred with connected fibres over a smooth projective curve with smooth generic fibre of Jacobian `J`, divisor Tate, finiteness of the Brauer group, finiteness of `Sha(J)` and BSD for `J` over the function field are equivalent. This design proves "divisor Tate ⇒ `H²(Y, 𝔾_m)` finite" in §2.2 (every dimension, `p`-part included), "`Br(Y) ≅ Ш(J/K)`" in §5.1 (b), and "one primary part of `Ш` finite ⇒ BSD" in §5.3. The scope section says of Layer 2 that "MotivesAndAlgebraicCycles §7.2 cannot hold them" (line 1079) and of the equivalences that this roadmap "states the parts that need its own carriers of Layer 4 (§§5.1–5.4) and does not restate the rest" (lines 1097–1100); §2.2 needs no carrier of Layer 4 and is one of the arrows.

   A roadmap on main is the earlier owner, so the change is made here, and it is one paragraph: say arrow by arrow what is proved here and how each differs from §7.2's target (§2.2: every dimension, the whole of `H²(Y, 𝔾_m)`, for one `ℓ`; §5.1 (b): the isomorphism, with a section; §5.3: every abelian variety, with the L-function, `Ш` and the formula of Layer 4, which §7.2 does not define), and that the converse arrows (finiteness of `Br` or of `Ш(J)` ⇒ divisor Tate; BSD ⇒ finiteness) remain §7.2's. Then delete "cannot hold them" for the Brauer statement, or restrict it to the pole order and the Artin–Tate formula, which do need WeilConjectures.

**Summary.** The mathematics of the design is sound wherever I could compute or read it: every sampled locator holds, every Check I recomputed is true, the supplier sections all exist on main and state what is used, and both statement-file headlines agree clause by clause with the files. Three findings need a fix round: several proof routes rest on inputs that are named only in prose and that no section, supplier or library declaration provides; Layers 7–8 and three routes follow the manuscript's text clause by clause and reuse its examples; and the scope section misdescribes the overlap with the equivalences that MotivesAndAlgebraicCycles §7.2 already records as proof targets. There are seven small corrections and three format notes, none blocking.

Source independence: 16 passages compared with 6 sources (OAI26TCD, OAI26CC, TAT66, MIL86, MOR19, KAH23), 9 of them shared with OAI26TCD (R02); largest share OAI26TCD, 25 of 66 locators; contents compared with OAI26TCD (Parts I–III, Sections 1–14): independent (the layers put the published consequences first and do not map onto its sections in order).

Research link: Layers 1–5 state Tate (1966), Milne (1975, 1986), de Jong–Morrow (2019), Ambrosi (2018), Kahn (2023) and Kato–Trihan (2003) on divisor classes, Brauer groups and BSD over function fields; Layers 6–9 state the reduction of the OpenAI manuscript (2026). README summary and references; sources read as listed below.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the fourth headline and Layers 6–10, carried by the unrefereed OAI26TCD and its statement files in github.com/openai/math. Field: arithmetic geometry. The other headlines are in Sém. Bourbaki 1966, Ann. of Math. 102 (1975), Amer. J. Math. 108 (1986), Invent. Math. 153 (2003), read from the texts and their Numdam records.

## C01 — The Check of §1.4 speaks of a curve "whose closed points all have degrees 2 or 3", and no curve over a finite field is like that.

A smooth projective curve over `𝔽_q` has closed points of every sufficiently large degree, so the Check as written tests an empty case. What it means is true and worth keeping: say "a curve with no rational point but with closed points of degrees 2 and 3 has divisors of degree `3 − 2 = 1`", and keep the second sentence on even degrees.

## C02 — §6.1 defines spectral points on a finite set and the binary wire again, although SpectralPointsOfPlacedTensors defines both and the sections §6.2 rests on speak of its objects.

ArithmeticTensorPrices §9.2 (b) evaluates the wire `E_ab(q)` and §9.3 (b) produces "a spectral point `Φ_S` on `S` over `K` (SpectralPointsOfPlacedTensors 4.2)". SpectralPointsOfPlacedTensors, an open new roadmap earlier in the merge order, defines the spectral point on a party set in its Conventions, in the words §6.1 uses, and the wire `E_ab(q) = Δ_{a,b}(q)` in its §1.2. So the step "`w_xy` has value `V₁({x, y})·log₂ 2`" in §6.2 needs `w_xy = E_xy(2)`, which nothing states. Cite SpectralPointsOfPlacedTensors §1.2 for the wire in §6.1 and on the needs of §6.2, and say that spectral points are those of its Conventions.

## C03 — In §6.1 the parenthesis "where `a` is the scale `a·log₂ F(Δ_S(2))`" defines `a` by itself.

OAI26TCD Definition 2.18 calls `δ(S) = H(Δ_S(2))` the scale of `H = a·log₂ F`, and `F(Δ_S(2)) = 2` gives `δ(S) = a`. Write "where `a` is the scale `δ(S) = H(Δ_S(2))` of `H = a·log₂ F`".

## C04 — §4.5 introduces `Lie 𝒜` and `χ(B, Lie 𝒜)` in one clause and its `*Needs:*` line names no provider for either.

The factor `q^χ(B, Lie 𝒜)` is a clause of the headline formula. NeronModelsAndSemistableAbelianVarieties §§1.9 and 2.2, the only suppliers on the line, do not mention a Lie algebra (I searched its README), and no section is cited for the Euler characteristic of a coherent sheaf on a curve over `𝔽_q`. Say in §4.5 that `Lie 𝒜` is the dual of the pullback of `Ω¹_(𝒜/B)` along the zero section and `χ = dim H⁰ − dim H¹` over `𝔽_q`, and cite the supplier sections for relative differentials of a smooth group scheme and for coherent cohomology (SchemeAndStackFoundations §2.6 has the latter).

## C05 — §10.5 leaves out one clause of the statement file's headline.

`Comparator.birch_swinnerton_dyer` asserts, between the existence of completions and degrees and the quantifier over `A`, that every place satisfies `Setup`: the algebraic closure of `K` in the closure of `K_v` is an algebraic closure of `K`, the integral closure of the completed local ring is local, and a geometric Frobenius exists (OAI26CC, FunctionFieldBSD.lean, the structure `Setup` and the clause `∀ v, v.Setup`). §10.4 does not define it and §10.5 does not state it. Add it to both. All three parts hold: the relative algebraic closure of `K` in an algebraically closed field is algebraically closed, the integral closure of a complete discrete valuation ring in an algebraic extension of its fraction field is local, and the Frobenius of the residue field lifts.

## C06 — §3.4 applies DeligneWeightsAndPurity §9.6 over `K^s`, and that section is stated over an algebraically closed field with a subfield of which it is an algebraic closure.

For `K` finitely generated of positive transcendence degree over `𝔽_p`, `K^s` is not algebraically closed. The statement of §3.4 is true, because `H^*(X_(K^s)) = H^*(X_K̄)` and `Gal(K^s/K) = Aut(K̄/K)`; one clause saying so, with the supplier section for invariance of étale cohomology under purely inseparable extensions, closes the step. The same remark applies to the use of §9.6 in §3.2.

## C07 — §10.2 (a) allows "a universal sign of `c₁`" between two Kummer packages, and the file leaves no such freedom.

In the file, `picIso_cl` ties `picIso (cl L)` to `e.ses.extClass` of an extension whose local lifts of `1` differ by the transition functions, and `c1_proj` ties `c₁` to composition with `(ses h n).extClass`; both are Mathlib's `extClass`, so two packages have the same `c₁` under the isomorphism. The sign can only arise in (b), between the package's `c₁` and the Kummer class of EtaleCohomologyFoundations §0.9. Move the clause there.

## N01 — The three statement-file names are written `Comparator.…`; in the files they are `OAI.ArithmeticGeometry.FunctionField.Comparator.…`. Say once that the namespace is omitted.

## N02 — §10.2 has no Check. One that would fail for a wrong model: an adic package whose transition maps are zero has `HZ_P = 0`, and the field `transition` (`lower ≫ incl = ℓ • incl`) excludes it on `ℙ¹_k̄`, where `ℓ • incl ≠ 0` at level `n + 1 ≥ 2`.

## N03 — §5.2 and §10.2 cite "JacobianChallenge Layer E, with its addition" and "SchemeAndStackFoundations Layer 2, with its addition". When the package writes the two units, the `*Needs:*` lines cite their section ids, not the layers.

## Questions for the author

- The addition to SchemeAndStackFoundations assumes only that the abelian sheaf categories in universes `u` and `u + 1` are Grothendieck abelian, while its route uses that every cover is refined by a cover indexed in universe `u`. I could neither derive the second from the first nor find a counterexample. Is the intended hypothesis a dense essentially `u`-small subsite (as `Scheme.AffineEtale` is for the small étale site)?
- §5.3: I could not read KT03. Is the main theorem at p. 541 stated for `Ш` over all places with the volume normalisation of GS20 Conjecture 2.2, so that GS20 Proposition 4.4 and Corollary 4.5 are the bridge to BSD(A) of §4.5? If so, cite them on §5.3 as the bridge.

## Verified sound

**Sampled sources (15 targets), read at their locators.** OAI26TCD: Definitions 2.1–2.6 and Theorem 2.7 (pp. 8–9), Lemma 2.12 (p. 10, proof p. 16 uses the functional of Theorem 2.20), Definition 2.18 and Theorem 2.20 (p. 15), Lemma 3.1 (p. 18), Definitions 3.2–3.10 (pp. 19–21), Theorem 3.11 (p. 21), §3.5.1 (p. 22), Theorem 5.1 (p. 25), §12.4 (p. 61), Lemma 13.1 and Proposition 13.2 (pp. 62–63), Corollary 14.1 and proof (pp. 74–76), §1.2 and (1.1) (p. 2): all as cited. TAT66: Theorem 3.1 (p. 424), Conjecture (C) (p. 426), Theorem 5.2 (p. 436). MIL75 Theorem 6.1 (p. 528, characteristic ≠ 2). MIL86 Proposition 0.3 (p. 300), Theorem 0.4 (p. 301), Remark 8.7 (p. 348), Lemma 9.1 (p. 349: `H²(X, 𝔾_m)` finite for every smooth projective `X` given `T′(X, 1, ℓ)` for one `ℓ`). MIL88 Remark 6.5 (p. 94), §8 (p. 100). GEI21 Theorem 1.1 and formula (1). MOR19 Corollary 1.5, Proposition 4.1, Lemma 4.2, Theorem 4.3. KAH23 Théorèmes 1–2, Proposition 3, Remarque 1 (arXiv v3). GS20 Conjectures 2.1–2.2, Proposition 4.4, Corollary 4.5. CTS09 §2. OAI26CC: both files in full for the definitions and the three theorems. §§1.1, 4.1 and 4.4 carry no source locator; their supplier sections were read instead.

**Library declarations opened at the pins.** Mathlib: `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean; an infimum of kernels over a family `f : V → Type u` of field extensions, coefficients `TopRep ℤ (Field.absoluteGaloisGroup K)`), `CategoryTheory.Sheaf.H` (CategoryTheory/Sites/SheafCohomology/Basic.lean), `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean, values in `WithTop ℤ`). Tau Ceti: `LineBundleClass`, `AbelianVariety` (a structure over a field), `IsFunctionField` (a `Prop`, not a class), `Place`, `Place.degree`, `Place.Completion`, `CoordTensor.restrictLE`, `asymptoticSpectrum` (no nonnegativity clause; it follows), `subsingleton_brauerGroup_of_finite`. All 14 exist under the names the README gives.

**Supplier citations.** Every cited section exists on main; none is dropped or defined only by an open revision.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5, F.4.6 | yes | yes | §0.9 Kummer class for `n` invertible on qcqs `X`; F.4.4 finite generation over separably closed `k`; F.4.5, F.4.6, F.3 read by their opening statements |
| 1.1 | SchemeAndStackFoundations §3.4 | yes | yes | heading and opening read |
| 1.2 | MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 | yes | yes | §7.2: predicate, restriction/norm, rational ⇒ integral over finite fields; §2.7: derived limit, Checks on `ℙ¹` |
| 1.2 | SchemeAndStackFoundations §§3.4, 5.1; PurityForFlatCohomology §7.4 | yes | yes | §5.1 divisor class comparison; §7.4 by its title |
| 1.2 | EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4, F.4.6 | yes | yes | as for 1.1 |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | finite-extension norm in its API |
| 1.4 | EtaleCohomologyFoundations §0.11; MotivesAndAlgebraicCycles §2.7; FunctionFieldArithmetic §0.2 | yes | yes | §0.2: divisor of degree one for `k` finite, `k` integrally closed in `F` |
| 2.1 | SchemeAndStackFoundations §5.10; WeilConjectures §§1.4, 3.2 | yes | yes | §5.10 over an algebraically closed field, used on `Y_k̄`; §3.2 needs no geometric connectedness |
| 2.2 | SchemeAndStackFoundations §2.22 | yes | yes | Brauer group of a scheme |
| 2.3 | MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §5.10; WeilConjectures §3.2 | yes | yes | see R01 for what is missing |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.4; PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9 | yes | yes | see R01 |
| 3.2, 3.4 | MotivesAndAlgebraicCycles §§7.2, 2.7; DeligneWeightsAndPurity §9.6 | yes | yes | see C06 |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a; JacobianChallenge §§E.3, E.4; NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9 | yes | yes | §1.9 Dedekind gluing |
| 4.3 | ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; EtaleCohomologyFoundations §F.4.5 | yes | yes | §6.3 for any nonarchimedean local field of residue characteristic ≠ ℓ; §5.6 for arbitrary `A`, same convention |
| 4.4 | HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10, 1.11; JacobianChallenge §E.3 | yes | yes | weights `[k(D):k]`; `b(P, P) = 2ĥ_(O)(P)`; Lang–Néron for regular finitely generated `K/k` |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §§1.9, 2.2 | yes | yes | see C04 |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11; JacobianChallenge §D.8; SchemeAndStackFoundations §§2.1, 2.22 | yes | yes | §0.11: noetherian quasi-excellent of dimension ≤ 2 |
| 5.2 | AbelianSchemesAndArithmeticModuli §§A6.3, A6.5; JacobianChallenge Layer E | yes | yes | Layer E ends at E.7; the embedding is nowhere in JacobianChallenge or AbelianSchemesAndArithmeticModuli (searched) |
| 6.1, 6.2 | AsymptoticSpectra §§1.2, 3.1; ArithmeticTensorPrices §§8.5, 9.2, 9.3 | yes | yes | see C02 |
| 8.1, 8.3 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3; SchemeAndStackFoundations §1.21 | yes | yes | openings read |
| 10.2 | SchemeAndStackFoundations §2.1, Layer 2 | yes | yes | Layer 2 lifts coefficients only towards the fppf and pro-étale sites; no comparison of `Sheaf.H` across universes on one site (searched Layer 2 and the pinned libraries) |
| 10.4, 10.5 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 2.2 | yes | yes | |

**Adversarial table** (values computed in this review).

| statement | instances | values | result | change |
|---|---|---|---|---|
| 1.1 twist | `ℙ¹`; `Spec k′` | twisted `H²`: Frob `= q·q⁻¹ = 1`; untwisted: `q`, no fixed vector; two geometric points: `H² = 0` | holds | none |
| 1.2 (c) | torsion in `HZ`; rational ⇒ integral | `ℓ^N(Frob x − x) = 0` ⇒ `ℓ^N x` fixed; `T_ℓ Br` torsion-free ⇒ invariants lie in `NS ⊗ ℤ_ℓ`, Lang and `Br(k) = 0` descend | holds | none |
| 1.2 Check | Enriques, `ℓ = 2` | `HZ_tors = ℤ/2 = ⟨cl ω⟩` | holds | none |
| 1.4 Check | degrees of closed points | every curve has points of all large degrees | Check's hypothesis empty | C01 |
| 2.1 Checks | `E × E` ordinary; `ℙ²/𝔽_(q²)` over `𝔽_q` | eigenvalues `q, q, α², q, q, ᾱ²`: multiplicity 4 `= 2 + 2`; `P_2 = 1 − q²T² = (1 − qT)(1 + qT)`: multiplicity 1 `= ρ(Y)`, `ρ(Y_k̄) = 2` | holds | none |
| 2.3 | `ℙ²`; `E × E′`, `a ≠ b` | `1 = 1`; `∏(α_i − β_j) = ∏_i (a − b)α_i = q(a − b)²`, left side `q(a − b)²/q² = (a − b)²/q`; `α(Y) = 0 − 1 + 2 = 1` ⇒ `#Br = (a − b)²`; with `q^α` upstairs `(a − b)²/q²` | holds; exponent downstairs | none |
| 2.3 locator | MIL86 0.4 (b) | stated with `χ(X, 𝔾_m)` | not the displayed form | R01 |
| 3.1 | hypothesis over extensions; route | MOR19 4.3 passes to `k′ ⊇ k`; route uses pole criterion for a threefold | statement safe; input unowned | R01 |
| 4.3 Check | constant `E₀`; `q = 2`, trace 1 | `(1 − α/q)(1 − ᾱ/q) = N₀/q`, `L(A, 1) = q/N₀²`; `N₀ = 2`, `L = 1/2` | holds | none |
| 4.3 (a) | split multiplicative | inertia invariants of `H¹`: weight 0, `P_v = 1 − T` | holds | none |
| 4.4, 4.5 | rank 0; constant `E₀` over `𝔽_q(t)`; `(1 − q^(1−s))^r` | `Reg = 1`; `q/N₀² = #Ш·q/N₀²` ⇒ `#Ш = 1`; `q^(−χ)` would give `q²`; `1 − q^(1−s) ∼ (s − 1) log q`, GS20 Cor. 4.5 has `Disc(h)/(log q)^r` | holds | none |
| 5.1 | `E₀ × ℙ¹`; genus 0 | `Br = Br(E₀) = 0 = Ш`; `Γ = ℙ¹`: `J = 0`, `Br(Y) = Br(B) = 0` | holds | none |
| 5.2 | kernel of `i_*` | invariants of `J(K^s)/A(K^s)`: finite group by subgroup of `B′(K)`; finitely generated and torsion | finite | none |
| 6.1 | `#S = 2`; three points, flattening rank | `F(w) = 2`, `a = ‖x − y‖`; wire values `2, 2, 1` ⇒ `a, a, 0`; `F(w) ≤ 2` ⇒ `a ≥ diam S` | holds | C03 |
| 6.2 | unit square | `V₁ = 2`; side `Φ = √2`; diagonal `Φ = 2^(√2/2) ≈ 1.633` | holds | C02 |
| 7.1 API | telescoping; kernels | `rk(AB − A′B′) ≤ rk(A − A′) + rk(B − B′)`; `dim ker AB ≤ dim ker A + dim ker B` | holds | R02 |
| 7.2, 7.3 | `n = 25`, `H = 5ℤ/25`; identity test | `ξ = 10` neither; 20 charged values; `ρ(id) = 1` | holds | R02 |
| 8.4 (ii) | charge `a/P` | `P` a power of `q`, prime to `ℓ`: invertible mod `ℓ^t` | well defined | none |
| 9.1 | `R < q·t^13`, `s < 2t²` | `qAR < q²A·t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C·t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `log dim W = O(log t)`; `D = d² = t^28` | holds | none |
| 10.1, 10.2 (a) | Picard package; Kummer package | a line is determined by its atlas, so `sub` and `pull_cl` fix the group law and pullback; `kernel`, `transition`, `canonical`, `picIso_cl`, `c1_proj` fix `F_n`, `lower`, `coeff`, `picIso`, `c₁` | unique, no sign | C07 |
| 10.3 | quantifier order; empty `X` | `∃ P ∀ ℓ ∃ T ∀ k, X, Ω`; `krullDim ∅ = ⊥ ≤ 2`, both sides 0 | agrees with the file | none |
| 10.5 | clauses of the file | 11 conjuncts read; `Setup` absent from the README; `atShift v.q (P v) s = P_v(A, q_v^(−s))` | agrees but for one clause | C05 |

Downstream use: divisor Tate in characteristic `p` (§3.3, the manuscript's Main Theorem), 5 clauses: `K` finitely generated over `𝔽_p` → Mathlib; `X` smooth projective → Mathlib; `Pic(X) ⊗ ℚ_ℓ` → Tau Ceti `LineBundleClass`, §1.1; `H²(X_(K^s), ℚ_ℓ(1))^(G_K)` → MotivesAndAlgebraicCycles §§2.7, 7.2; hypothesis SurfaceTate(p) → §1.2.

Downstream use: BSD(A) (§5.4), 9 clauses: `K`, places, `K_v` → Tau Ceti `IsFunctionField`, `Place`, `Place.Completion`; `A`, `A^∨` → Tau Ceti `AbelianVariety`, JacobianChallenge §E.3; `Ш` → §4.2, Mathlib `tateShafarevich`; `L(A, s)` and its order → §4.3, ArithmeticGaloisRepresentations §6.3, `meromorphicOrderAt`; rank and torsion → §4.4; `Reg` → §4.4, HeightsRationalPointsAndObstructions §0.21; `c_v` → NeronModelsAndSemistableAbelianVarieties §2.2; `χ(B, Lie 𝒜)` → §4.5 by its own clause, supplier not named (C04); hypothesis → §1.2.

Downstream use: the divisor headline of the statement file (§10.3), 6 clauses: Picard package → §10.1; Kummer package → §10.1; existence → §10.2 (b) with the planned addition; `cycleQ`, `pullQ(Frob)` → §10.1; dimension ≤ 2 → §§1.3 (a), 1.4; hypothesis → §1.2.

**Duplication and ownership.** No roadmap on main states the Artin–Tate formula for surfaces, Kato–Trihan, de Jong–Morrow or `Ш` over function fields (searched by object). The one overlap is R03. TorsorPointsAndPairingIncrementsForTateShafarevichClasses treats number fields only; ArithmeticTensorPricesPartII proves existence of geometric prices in characteristic 0 only, so `(P′)_p` has no other owner.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, TorsorPointsAndPairingIncrementsForTateShafarevichClasses, ArithmeticTensorPrices, MordellLawrenceVenkateshPartII, LefschetzPencilsAndVanishingCycles; shared: spectral points on a finite party set and the wire `E_ab(q)`, owner SpectralPointsOfPlacedTensors (C02); nothing else shared.

**Supplier order.** Output of the two checks:

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 53 roadmaps, 195 edges, 0 problem(s)

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No upward or cyclic citation. The README contains no gap token and no "must provide" line; the two planned supplier statements are described as sections the package adds, to roadmaps on main, at the end of JacobianChallenge Layer E and SchemeAndStackFoundations Layer 2, and neither is stated in the supplier, in Mathlib or in Tau Ceti today. No notion was moved down from a later roadmap.

**Principles.** No `Suggested.lean` at this stage, so no sorry'd data and no `set_option`. No computational algorithm. No machine path, pull-request number or date in the README. The inputs `(P′)_p`, J6, J7, J8 are hypotheses in the text of every statement that uses them.

## Not verifiable

- KT03 (paywalled, recorded as uncertified): §5.3 was checked only against what OAI26TCD (p. 2) and GS20 (§1, Conjecture 2.2) say of it.
- This lane does not elaborate, and the design has no Lean file: the one-tactic probe and the `#check` comparison do not apply.
- The printed pages of MIL75 and MIL86 were taken from the running heads of an OCR text; formulas in those extractions are partly illegible, so the displayed formulas of Theorems 6.1 and 0.4 were not compared symbol by symbol.
- Open revisions of ArithmeticTensorPrices were not read; its sections were read on main.
- Automatic checks set aside as false positives: the three statement-file names reported as found nowhere are names of the source's files, not of the pinned libraries (N01).

## Source issues

- none

## For the human reviewers

- Scope: the fourth headline and Layers 6–9 rest on OAI26TCD alone, a machine-written manuscript that is not refereed and claims the Tate conjecture for divisors; the README asserts none of its inputs. Decision 1 was applied.
- Licence: the two statement files state "Released under Apache 2.0" in their headers; the manuscript's PDF carries no licence in the text read. Layer 10 defines its packages after those files, so the package's Lean file is likely to adapt them (openai/math, lean/ComparatorChallenges/TateDivisorsSurface.lean and FunctionFieldBSD.lean).
- Licence: MIL75 and MIL86 were read from the author's own page, recorded in the manifest as an open repository.
- MotivesAndAlgebraicCycles §7.2 on main lists "BSD for `J` over the function field" as a proof target without defining its terms; they are defined only here, later in the merge order (R03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "72e079d94c3cdc42541ec5cbfba71488cd637116", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
