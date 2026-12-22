<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7962216929 -->
Red team round 2 pass b (claude) of a809a76

Verdict: accepted

**Source independence:** 9 passages compared with 5 sources (OAI26TCD: Proposition 13.2 with its proof on pp. 62 and 63, §12.4 and Theorem 5.1; GS20: Conjecture 2.2, Propositions 4.2–4.4 and Corollary 4.5; MOR19: Corollary 0.3, Theorem 1.4 and Corollary 1.5; MIL86: Lemma 9.1; TAT66: §3), none copied, longest shared run 5 words; the route of §9.1 (a) has the seven steps of OAI26TCD §12.4 in the order the deduction forces (see the human reviewers); largest share OAI26TCD, 26 of 115 locators; contents compared with OAI26TCD (§§1–14 in three parts): independent, Layers 1–5 stand before the joints where the manuscript has them last (§§13–14), and the order 7 → 8 → 9 is forced by the needs lines of §§8.2, 8.5 and 9.1.

**Research link:** Layers 1–5 state, given the surface statement, the results of Tate (1966), Milne (1975, 1986, 1988), Kato and Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser and Suzuki (2020); Layers 6–10 state the deduction of OpenAI (2026). Rests on the README's References and on the texts opened at their locators, KT03 and GAB83 excepted.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for §§9.1 and 10.3–10.8, carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math, unrefereed). Field: arithmetic geometry. Other headlines refereed: Compositio Math. 68 (1988) and Sém. Bourbaki 306 verified at Numdam; the remaining venues as the README gives them. No author matches the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The three findings of the first round are repaired at this head and the
repairs introduce no error. A full second pass (every line of
`packages/DivisorClassesOnSurfacesOverFiniteFields/README.md`, of `Suggested.lean`, of the two units under
`additions/` and of the filed text) found no false statement, no unowned prerequisite and no departure
from the filed text. Accepted; two small corrections and two format notes, none blocking.

Source independence: 9 passages compared with 5 sources (OAI26TCD: Proposition 13.2 with its proof on pp. 62 and 63, §12.4 and Theorem 5.1; GS20: Conjecture 2.2, Propositions 4.2–4.4 and Corollary 4.5; MOR19: Corollary 0.3, Theorem 1.4 and Corollary 1.5; MIL86: Lemma 9.1; TAT66: §3), none copied, longest shared run 5 words; the route of §9.1 (a) has the seven steps of OAI26TCD §12.4 in the order the deduction forces (see the human reviewers); largest share OAI26TCD, 26 of 115 locators; contents compared with OAI26TCD (§§1–14 in three parts): independent, Layers 1–5 stand before the joints where the manuscript has them last (§§13–14), and the order 7 → 8 → 9 is forced by the needs lines of §§8.2, 8.5 and 9.1.

Research link: Layers 1–5 state, given the surface statement, the results of Tate (1966), Milne (1975, 1986, 1988), Kato and Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser and Suzuki (2020); Layers 6–10 state the deduction of OpenAI (2026). Rests on the README's References and on the texts opened at their locators, KT03 and GAB83 excepted.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for §§9.1 and 10.3–10.8, carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math, unrefereed). Field: arithmetic geometry. Other headlines refereed: Compositio Math. 68 (1988) and Sém. Bourbaki 306 verified at Numdam; the remaining venues as the README gives them. No author matches the pull request's.

## The findings of round 1, at this head

- **Pass a, F01 (P2), §3.3 (c) and roots of unity outside `ℚ_ℓ`: repaired.** Part (c) now reads (lines
  556–562): "the generalized eigenspace `W_n` of `Frobⁿ` on `HQ(X)` for the eigenvalue `1` is the
  `Frobⁿ`-fixed subspace, it is the `ℚ_ℓ`-span of the classes of line bundles on `X_(k_n)`, and Frob acts
  semisimply on it. Consequently, for every root of unity `ζ ∈ ℚ̄_ℓ`, of order `n`, the generalized
  eigenspace of Frob on `ℚ_ℓ(ζ) ⊗ HQ(X)` for `ζ` is an eigenspace, and it lies in the `ℚ_ℓ(ζ)`-span of
  the classes of line bundles on `X_(k_n)`." I recomputed the new Check (restriction of scalars of `ℙ¹`
  from `𝔽_(q³)`, `ℓ = 2`): `T² + T + 1` has no root in `𝔽_2`, so it is irreducible over `ℚ_2`; with `F`
  the cyclic shift, `F(h₁ + ω²h₂ + ωh₃) = ωh₁ + h₂ + ω²h₃ = ω·(h₁ + ω²h₂ + ωh₃)`; `F³ = 1` gives
  `W_3 = ℚ_2³`. The route's last step (a vector killed by a power of `F − ζ` is killed by a power of
  `Fⁿ − 1`, since `T − ζ` divides `Tⁿ − 1`) is right. No new error.
- **Pass b, F01 (P2), the two comparisons behind §10.2 (b): repaired.** The text now has (lines 1591–1598)
  "through two comparisons at each finite level: the cohomology of `μ_(ℓⁿ)` as a sheaf of `ℤ/ℓⁿ`-modules
  … is the cohomology of its underlying sheaf of abelian groups … (EtaleCohomologyFoundations §F.1, its
  finite-coefficient cohomology); and the lift of that abelian sheaf one universe up does not change its
  cohomology". EtaleCohomologyFoundations §F.1 is on the needs line of §10.2 (line 1609), in the
  Dependencies of Layer 10 and in that roadmap's contract. I opened §F.1 on main: its paragraph
  "Finite-coefficient cohomology and coherent actions" asks to "identify the underlying abelian `D⁺`
  cohomology and pullback with SchemeAndStackFoundations §2.1", which is the step used. No new error.
- **Pass b, F02 (P2), the route of the unit added to JacobianChallenge: repaired.** The route of
  `additions/abelian-variety-in-jacobian.md` is rearranged under four labels and no longer runs sentence
  by sentence beside OAI26TCD, Proposition 13.2, proof (OAI26TCD lines 3100–3116): surjectivity of
  `φ_L` is now derived from JacobianChallenge E.3 (a bundle invariant under the translations of an
  abelian subvariety is algebraically trivial there, and cannot be ample unless the subvariety is `0`)
  where the manuscript uses the projective linear group, and the Koszul step gives its degrees.
  Recomputed: `M = t_x^*O(−jH) ⊗ O(jH)` gives `M(−jH) = t_x^*O(−jH)`; `Hⁱ(O(−jH))` is dual to
  `H^(g−i)(O(jH)) = 0` for `i < g`; `K_j` sits in homological degree `j − 1`, so `Hᵃ(N)` receives only
  `H^(a+j−1)(K_j)` with `a + j − 1 ≤ g − 1` when `a ≤ 1` and `j ≤ g − 1`, all zero; `H⁰(N) = H¹(N) = 0`
  makes restriction bijective on `H⁰` and injective on `H¹`. E.5 (the homomorphism `φ_L`) is on the
  unit's needs line and exists on main with that statement. Both source locators of the unit are ones
  the README gives (§5.2, lines 994–996). No new error.
- **Small corrections and format notes of round 1** (a/C01–C03, a/N01–N02, b/C01–C02, b/N01–N03): each
  is applied as the repair report says; I read the changed sentences of §§2.2, 4.2, 4.3, 4.4, 6.1, 6.2,
  8.1, 10.3 and 10.7 and of the Summary, Scope and contracts, and checked the three added supplier
  sections (SchemeAndStackFoundations §0.13, DeligneWeightsAndPurity §0.10 (ii),
  SpectralPointsOfPlacedTensors §1.2) at their roadmaps.

## C01 — The route of §5.1 (a) rests on Stein factorization, and that of §5.3 on henselian lifting of points, without naming the supplier sections that state them

An implementer of the regular model in §5.1 (a) reads "Stein factorization gives connected geometric
fibres" (line 968) and finds no owner for it: the needs line of §5.1 (lines 976–977) lists
SchemeAndStackFoundations §§2.1, 2.2, 2.22 and 4.13 only. The theorem is stated in
SchemeAndStackFoundations §4.9 ("The theorem on formal functions and Stein factorisation": its
`stein_factorization`, with Zariski's connectedness theorem, that `f_*O_X = O_Y` for a proper morphism
of Noetherian schemes gives geometrically connected fibres), which
AlgebraicModuliForArithmeticGeometryPartII §3.1 cites for the same use. In the same way the route of §5.3 (b) uses that
`𝒜(𝒪_v) → 𝒜(κ(v))` is onto (line 1064), which is *henselian_smooth_lifting* of SchemeAndStackFoundations §0.14 on an
affine open of `𝒜` over the complete, hence henselian, ring `𝒪_v`; §4.2 cites that section for the same
fact, §5.3 does not. Both suppliers are already suppliers of the layer, so no edge between roadmaps
changes. Would add SchemeAndStackFoundations §4.9 to the route and the needs line of §5.1, and §0.14
to those of §5.3, with the Dependencies paragraph of Layer 5 and the contract following.

## C02 — Two Checks apply the Artin–Tate formula to `E × E′` without saying why the divisor statement holds there

The Check of §2.2 (lines 323–324) and the second Check of §2.3 (lines 363–368) conclude
`#Br(E × E′) = (a − b)²` from §2.3, whose hypothesis is `(C_ℚ)(Y, ℓ)`; neither says that the hypothesis
holds for `Y = E × E′`, so a reader may take the value as a consequence of the roadmap alone. It holds by
Tate's theorem for abelian varieties over finite fields, which MotivesAndAlgebraicCycles §7.2 lists in
its register of known divisor cases ("abelian varieties over finite fields (strong Tate)"). The
computation itself is right (recomputed below: both sides are `(a − b)²/q`). Would add the clause
"`(C_ℚ)` holding for the abelian surface `E × E′` by MotivesAndAlgebraicCycles §7.2" to the two Checks.

## N01 — The package report's note for the port still gives the Dependencies sentence of JacobianChallenge Layer E as "E.8 uses D.8 and E.1–E.4"; since the route was rewritten the unit's needs line also lists E.5, and the list line written at the port should say E.1–E.5.

## N02 — SchemeAndStackFoundations §2.26 is added by this package and by several other open pull requests and board packages: the second to merge renumbers its addition and its citations.

## Supplier citations

Every needs line of the README, one row per citation, read against main, or against the head of the
open pull request that adds the roadmap (SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII).
The note quotes the heading found; "body read" means I read the paragraph that states what is used,
"heading and opening read" that I read the heading and the first sentences and rely for the rest on
the statement being the section's subject.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes, main | yes | "0.9 Algebraic cycle classes and the projective bundle formula"; heading and opening read |
| 1.1 | EtaleCohomologyFoundations §F.3 | yes, main | yes | "F.3 Finiteness, Artin vanishing and generic acyclicity"; body read at the paragraph used |
| 1.1 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | "F.4.2 Classical realization and finite-level cohomology limits"; heading and opening read |
| 1.1 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | "F.4.4 Integral finiteness, perfectness and derived reduction"; heading and opening read |
| 1.1 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | "F.4.5 Rational realization and finite-dimensional cohomology"; heading and opening read |
| 1.1 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | "F.4.6 Continuous actions and finite-level operation comparison"; heading and opening read |
| 1.1 | SchemeAndStackFoundations §3.4 | yes, main | yes | "3.4 Picard groups: divisor classes, excision, Picard groupoids"; heading and opening read |
| 1.2 | MotivesAndAlgebraicCycles §2.4 | yes, main | yes | "2.4 Künneth components and cycle maps from Chern classes"; heading and opening read |
| 1.2 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | "2.7 Étale realization and all-degree comparison"; heading and opening read |
| 1.2 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | "7.2 Tate predicates, arithmetic variants and known divisors"; body read at the paragraph used |
| 1.2 | SchemeAndStackFoundations §3.4 | yes, main | yes | "3.4 Picard groups: divisor classes, excision, Picard groupoids"; heading and opening read |
| 1.2 | SchemeAndStackFoundations §5.1 | yes, main | yes | "5.1 Rational equivalence, Chow groups and the divisor class comparison"; heading and opening read |
| 1.2 | PurityForFlatCohomology §7.4 | yes, main | yes | "7.4 Regular local rings are factorial"; heading and opening read |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | "F.3 Finiteness, Artin vanishing and generic acyclicity"; body read at the paragraph used |
| 1.2 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | "F.4.2 Classical realization and finite-level cohomology limits"; heading and opening read |
| 1.2 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | "F.4.4 Integral finiteness, perfectness and derived reduction"; heading and opening read |
| 1.2 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | "F.4.6 Continuous actions and finite-level operation comparison"; heading and opening read |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | "7.2 Tate predicates, arithmetic variants and known divisors"; body read at the paragraph used |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes, main | yes | "0.11 Algebraic smooth trace and curve duality"; heading and opening read |
| 1.4 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | "2.7 Étale realization and all-degree comparison"; heading and opening read |
| 1.4 | FunctionFieldArithmetic §0.2 | yes, main | yes | "0.2 Divisors of degree one"; body read at the paragraph used |
| 2.1 | MotivesAndAlgebraicCycles §2.2 | yes, main | yes | "2.2 Classical Weil cohomology"; heading and opening read |
| 2.1 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | "2.7 Étale realization and all-degree comparison"; heading and opening read |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes, main | yes | "1.2 Numerical Néron–Severi theorem for proper schemes over a field"; body read at the paragraph used |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes | "2.12 Finiteness of rational τ-classes over finite fields and torsion over locally finite fields"; body read at the paragraph used |
| 2.1 | WeilConjectures §1.4 | yes, main | yes | "1.4 The cohomological determinant comparison"; heading and opening read |
| 2.1 | WeilConjectures §3.2 | yes, main | yes | "3.2 The projective Weil factors"; heading and opening read |
| 2.2 | SchemeAndStackFoundations §2.11 | yes, main | yes | "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward"; heading and opening read |
| 2.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre"; heading and opening read |
| 2.2 | SchemeAndStackFoundations §2.22 | yes, main | yes | "2.22 Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme"; body read at the paragraph used |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | "F.3 Finiteness, Artin vanishing and generic acyclicity"; body read at the paragraph used |
| 2.3 | MotivesAndAlgebraicCycles §0.4 | yes, main | yes | "0.4 Algebraic equivalence over the ground field"; heading and opening read |
| 2.3 | SchemeAndStackFoundations §2.11 | yes, main | yes | "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward"; heading and opening read |
| 2.3 | SchemeAndStackFoundations §5.10 | yes, main | yes | "5.10 Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equivalence, Hodge index"; heading and opening read |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | "RG2.3.7 Lang's theorem and lifting"; heading and opening read |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes | "2.12 Finiteness of rational τ-classes over finite fields and torsion over locally finite fields"; body read at the paragraph used |
| 2.3 | WeilConjectures §3.2 | yes, main | yes | "3.2 The projective Weil factors"; heading and opening read |
| 2.4 | CrystallineCohomology §CR.4.7 | yes, main | yes | "CR.4.7 The crystalline comparison, Frobenius, slopes and the Nygaard filtration"; heading and opening read |
| 2.4 | CrystallineCohomology §CR.4.8 | yes, main | yes | "CR.4.8 Logarithmic Hodge–Witt sheaves"; heading and opening read |
| 2.4 | SchemeAndStackFoundations §2.10 | yes, main | yes | "2.10 Comparison morphisms between the topologies of a scheme"; heading and opening read |
| 2.4 | SchemeAndStackFoundations §2.11 | yes, main | yes | "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward"; heading and opening read |
| 2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, main | yes | "RD.7.7 Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projective varieties (Katz–Messing)"; heading and opening read |
| 2.4 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | "2.9 Crystalline realization"; heading and opening read |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes, main | yes | "3.4 Existence of Lefschetz pencils"; body read at the paragraph used |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes, main | yes | "3.5 Characteristic two, low dimension and finite fields"; body read at the paragraph used |
| 3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes, main | yes | "5.11 Frobenius polynomials of the fibres"; body read at the paragraph used |
| 3.1 | DeligneWeightsAndPurity §9.12 | yes, main | yes | "9.12. Invariant and vanishing cohomology of a hyperplane section are orthogonal complements"; body read at the paragraph used |
| 3.1 | EtaleCohomologyFoundations §F.7 | yes, main | yes | "F.7 Projective bundles, blow-ups and weak Lefschetz"; heading and opening read |
| 3.1 | CrystallineCohomology §CR.3.5 | yes, main | yes | "CR.3.5 Computations and tests"; heading and opening read |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, main | yes | "RD.7.7 Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projective varieties (Katz–Messing)"; heading and opening read |
| 3.1 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | "2.9 Crystalline realization"; heading and opening read |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | "7.2 Tate predicates, arithmetic variants and known divisors"; body read at the paragraph used |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, main | yes | "0.9 Limits of schemes, Noetherian approximation and spreading out"; heading and opening read |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, main | yes | "3.5 Norms of invertible sheaves"; heading and opening read |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, main | yes | "4.12 Generic flatness, flattening, domination and Chow's lemma"; heading and opening read |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini"; body read at the paragraph used |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, main | yes | "4.16 Alterations"; heading and opening read |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, main | yes | "4.19 de Jong's alteration theorem over a field"; heading and opening read |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, main | yes | "0.8 Algebraic proper supports and finite traces"; heading and opening read |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | "F.0.4 Étale topological invariance"; heading and opening read |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, main | yes | "F.6 Smooth purity, Gysin maps and cycle classes"; heading and opening read |
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, main | yes | "G.2 Nagata compactification over a qcqs base"; heading and opening read |
| 3.2 | DeligneWeightsAndPurity §7.12 | yes, main | yes | "7.12. Weight bounds for `H^i_c` and `H^i` over a finite field, and purity of the image `H^i_c → H^i`"; body read at the paragraph used |
| 3.2 | DeligneWeightsAndPurity §8.3 | yes, main | yes | "8.3. Generic mixedness of `R^i f_*` over a base of finite type over `ℤ[1/ℓ]`"; body read at the paragraph used |
| 3.2 | DeligneWeightsAndPurity §9.6 | yes, main | yes | "9.6. The hard Lefschetz theorem"; body read at the paragraph used |
| 3.3 | EtaleCohomologyFoundations §0.9 | yes, main | yes | "0.9 Algebraic cycle classes and the projective bundle formula"; heading and opening read |
| 3.3 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | "F.4.2 Classical realization and finite-level cohomology limits"; heading and opening read |
| 3.3 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | "F.4.4 Integral finiteness, perfectness and derived reduction"; heading and opening read |
| 3.3 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | "F.4.6 Continuous actions and finite-level operation comparison"; heading and opening read |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, main | yes | "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward"; heading and opening read |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, main | yes | "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre"; heading and opening read |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, main | yes | "7.15. Purity for proper smooth varieties and rational homology manifolds over a finite field"; body read at the paragraph used |
| 3.4 | DeligneWeightsAndPurity §9.6 | yes, main | yes | "9.6. The hard Lefschetz theorem"; body read at the paragraph used |
| 3.4 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | "F.0.4 Étale topological invariance"; heading and opening read |
| 3.4 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | "2.7 Étale realization and all-degree comparison"; heading and opening read |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | "2.9 Crystalline realization"; heading and opening read |
| 3.5 | CrystallineCohomology §CR.3.2 | yes, main | yes | "CR.3.2 Base change and perfectness"; heading and opening read |
| 3.5 | CrystallineCohomology §CR.3.3 | yes, main | yes | "CR.3.3 Products, Chern classes and the Leray spectral sequence"; heading and opening read |
| 3.5 | CrystallineCohomology §CR.3.4 | yes, main | yes | "CR.3.4 Frobenius"; heading and opening read |
| 3.5 | EtaleCohomologyFoundations §F.7 | yes, main | yes | "F.7 Projective bundles, blow-ups and weak Lefschetz"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §0.12 | yes, main | yes | "0.12 Étale neighbourhoods and the henselization of a pair"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §0.14 | yes, main | yes | "0.14 Henselian pairs: characterisations, permanence, finite étale algebras, Elkik"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §0.15 | yes, main | yes | "0.15 Néron–Popescu desingularization"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §3.5 | yes, main | yes | "3.5 Norms of invertible sheaves"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §4.13 | yes, main | yes | "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini"; body read at the paragraph used |
| 3.5 | SchemeAndStackFoundations §4.19 | yes, main | yes | "4.19 de Jong's alteration theorem over a field"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §5.1 | yes, main | yes | "5.1 Rational equivalence, Chow groups and the divisor class comparison"; heading and opening read |
| 3.5 | SchemeAndStackFoundations §5.7 | yes, main | yes | "5.7 Coherent and perfect classes: `K_0`, `G_0` and the K-theoretic pushforward"; body read at the paragraph used |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | "1.0a Native additive points and multiplication kernels"; body read at the paragraph used |
| 4.1 | JacobianChallenge §E.3 | yes, main | yes | "E.3 The higher-dimensional Picard functor and dual"; body read at the paragraph used |
| 4.1 | JacobianChallenge §E.4 | yes, main | yes | "E.4 Duality API"; body read at the paragraph used |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, main | yes | "1.1 The Néron mapping property"; heading and opening read |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | "1.9 Spreading out and the Dedekind local-to-global construction"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §0.13 | yes, main | yes | "0.13 Ind-étale algebras and the properties of the henselization"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §0.14 | yes, main | yes | "0.14 Henselian pairs: characterisations, permanence, finite étale algebras, Elkik"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §0.15 | yes, main | yes | "0.15 Néron–Popescu desingularization"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, main | yes | "0.31 G-rings under henselization and adic completion"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §2.10 | yes, main | yes | "2.10 Comparison morphisms between the topologies of a scheme"; heading and opening read |
| 4.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre"; heading and opening read |
| 4.3 | ArithmeticGaloisRepresentations §6.3 | yes, main | yes | "6.3 The Tate curve and local Euler factors"; body read at the paragraph used |
| 4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes, main | yes | "5.6 The local Euler polynomial at bad places"; body read at the paragraph used |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | "IG.0.T3 Rational constructible trace formula for all powers"; heading and opening read |
| 4.3 | DeligneWeightsAndPurity §0.10 | yes, main | yes | "0.10. The characteristic power series `det(1 − tF)` and traces of powers"; body read at the paragraph used |
| 4.3 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | "F.4.5 Rational realization and finite-dimensional cohomology"; heading and opening read |
| 4.4 | HeightsRationalPointsAndObstructions §0.10 | yes, main | yes | "0.10 Polarized function fields"; body read at the paragraph used |
| 4.4 | HeightsRationalPointsAndObstructions §0.19 | yes, main | yes | "0.19 Néron–Tate heights"; body read at the paragraph used |
| 4.4 | HeightsRationalPointsAndObstructions §0.21 | yes, main | yes | "0.21 The symmetric bilinear form"; body read at the paragraph used |
| 4.4 | HeightsRationalPointsAndObstructions §1.10 | yes, main | yes | "1.10 Lang–Néron"; body read at the paragraph used |
| 4.4 | HeightsRationalPointsAndObstructions §1.11 | yes, main | yes | "1.11 The function-field height kernel"; body read at the paragraph used |
| 4.4 | JacobianChallenge §E.3 | yes, main | yes | "E.3 The higher-dimensional Picard functor and dual"; body read at the paragraph used |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | "1.9 Spreading out and the Dedekind local-to-global construction"; heading and opening read |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, main | yes | "1.11 The invariant-differential lattice"; heading and opening read |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | "2.2 The component group"; heading and opening read |
| 4.5 | SchemeAndStackFoundations §2.6 | yes, main | yes | "2.6 Quasi-coherent cohomology"; heading and opening read |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes, main | yes | "0.11 Universal resolvability of quasi-excellent surfaces"; body read at the paragraph used |
| 5.1 | JacobianChallenge §D.8 | yes, main | yes | "D.8 The Jacobian over any field"; heading and opening read |
| 5.1 | SchemeAndStackFoundations §2.1 | yes, main | yes | "2.1 Pullback and higher direct images on sites"; heading and opening read |
| 5.1 | SchemeAndStackFoundations §2.2 | yes, main | yes | "2.2 Leray and Čech spectral sequences"; heading and opening read |
| 5.1 | SchemeAndStackFoundations §2.22 | yes, main | yes | "2.22 Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme"; body read at the paragraph used |
| 5.1 | SchemeAndStackFoundations §4.13 | yes, main | yes | "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini"; body read at the paragraph used |
| 5.2 | JacobianChallenge §E.3 | yes, main | yes | "E.3 The higher-dimensional Picard functor and dual"; body read at the paragraph used |
| 5.2 | JacobianChallenge Layer E (its section on abelian varieties in Jacobians) | no: the unit is this package's addition §E.8; main's layer ends one unit earlier | yes, as the unit is written | reviewed as part of the package; cited by layer and title on this line, by id elsewhere |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes, main | yes | "A6.3 Images of homomorphisms over the original field"; body read at the paragraph used |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes, main | yes | "A6.5 Poincaré complete reducibility"; body read at the paragraph used |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, main | yes | "1.11 The invariant-differential lattice"; heading and opening read |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | "2.2 The component group"; heading and opening read |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, main | yes | "2.3 The Chevalley decomposition of the identity fibre"; heading and opening read |
| 5.3 | ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | "RG2.3.7 Lang's theorem and lifting"; heading and opening read |
| 5.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | "2.6 Quasi-coherent cohomology"; heading and opening read |
| 5.3 | SchemeAndStackFoundations §2.7 | yes, main | yes | "2.7 Cohomology with supports and local cohomology"; heading and opening read |
| 6.1 | AsymptoticSpectra §1.2 | yes, main | yes | "1.2 The duality theorem"; heading and opening read |
| 6.1 | AsymptoticSpectra §3.1 | yes, main | yes | "3.1 Restriction and tensor rank"; heading and opening read |
| 6.1 | SpectralPointsOfPlacedTensors §1.2 | yes, head of its open pull request | yes | "1.2 Labels and wires"; body read at the paragraph used |
| 6.2 | ArithmeticTensorPrices §8.5 | yes, main | yes | "8.5 Geometric prices"; body read at the paragraph used |
| 6.2 | ArithmeticTensorPrices §9.2 | yes, main | yes | "9.2 Sums, labels, wires and moving legs"; body read at the paragraph used |
| 6.2 | ArithmeticTensorPrices §9.3 | yes, main | yes | "9.3 Prices for the trivial absolute value"; body read at the paragraph used |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes, head of its open pull request | yes | "1.1 Grouping along maps of party types"; body read at the paragraph used |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes, head of its open pull request | yes | "1.2 Labels and wires"; body read at the paragraph used |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes, head of its open pull request | yes | "1.3 Placed tensors and ordinary sums"; body read at the paragraph used |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, head of its open pull request | yes | "8.4 Dual-test prices"; body read at the paragraph used |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, main | yes | "4.1 Gerbes and relative locality"; heading and opening read |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, main | yes | "4.2 Bandings and band-preserving equivalences"; heading and opening read |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, main | yes | "4.3 Neutralizations and derived classification"; heading and opening read |
| 8.3 | SchemeAndStackFoundations §1.21 | yes, main | yes | "1.21 Quotient stacks, line bundles with a section, root stacks"; heading and opening read |
| 9.1 | ArithmeticTensorPrices §8.5 | yes, main | yes | "8.5 Geometric prices"; body read at the paragraph used |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, main | yes | "0.9 Algebraic cycle classes and the projective bundle formula"; heading and opening read |
| 10.2 | EtaleCohomologyFoundations §F.1 | yes, main | yes | "F.1 Derived sheaves and coherent diagrams"; body read at the paragraph used |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, main | yes | "2.1 Pullback and higher direct images on sites"; heading and opening read |
| 10.2 | SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf cohomology) | no: the unit is this package's addition §2.26; main's layer ends one unit earlier | yes, as the unit is written | reviewed as part of the package; cited by layer and title on this line, by id elsewhere |
| 10.3 | ArithmeticTensorPrices §8.5 | yes, main | yes | "8.5 Geometric prices"; body read at the paragraph used |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, main | yes | "1.1 The Néron mapping property"; heading and opening read |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | "2.2 The component group"; heading and opening read |
| 10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | "1.9 Spreading out and the Dedekind local-to-global construction"; heading and opening read |
| 10.6 | SchemeAndStackFoundations §4.13 | yes, main | yes | "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini"; body read at the paragraph used |
| 10.6 | StableReduction §4.1 | yes, main | yes | "4.1 Blowups as projective morphisms"; body read at the paragraph used |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | "1.9 Spreading out and the Dedekind local-to-global construction"; heading and opening read |
| E.8 (addition) | JacobianChallenge D.8 | yes, main | yes | "D.8 The Jacobian over any field"; heading and opening read |
| E.8 (addition) | JacobianChallenge E.1, E.2 | yes, main | yes | "E.1 Cube and square", "E.2 Abelian varieties and projectivity"; headings and openings read |
| E.8 (addition) | JacobianChallenge E.3 | yes, main | yes | algebraically equivalent to zero ⇔ invariant under all geometric translations; `dim A^∨ = dim A`; body read |
| E.8 (addition) | JacobianChallenge E.4 | yes, main | yes | biduality `A ≅ A^{∨∨}`; body read |
| E.8 (addition) | JacobianChallenge E.5 | yes, main | yes | `φ_L(a) = t_a^*L ⊗ L⁻¹` as a homomorphism `A → A^∨`; body read |
| E.8 (addition) | SchemeAndStackFoundations §§2.6, 2.20, 4.13 | yes, main | yes | quasi-coherent cohomology, Serre duality, `bertini_smoothness`; headings read, §4.13 at the Bertini paragraph |
| 2.26 (addition) | SchemeAndStackFoundations §§2.1, 2.2, 2.5 | yes, main | yes | pullback on sites, Leray and Čech spectral sequences, flasque sheaves; headings and openings read |
| 2.26 (addition) | Tau Ceti `CategoryTheory.Sheaf.H.pullback` | yes, pin | yes | `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean` |
| 2.26 (addition) | Tau Ceti `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor` | yes, pin | yes | named in `TauCeti/AlgebraicGeometry/Sites/Etale/ULift.lean` |

Citations in the text outside the needs lines, opened as well: SchemeAndStackFoundations §5.7 holds
`chow_blowup_formula` under a heading on `K_0` and `G_0` (the id is right, the heading does not name
it); ArithmeticGaloisRepresentations §6.3 states its local Euler factors "over a nonarchimedean local
field", so it covers the equal-characteristic completions of §4.3, although the section opens with the
Tate curve over a finite extension of `ℚ_p`; NeronModelsAndSemistableAbelianVarieties §3.10 (named in
Scope only) and AdicCoefficientsAndComparisonsPartII §0.12 (named in §10.6 and the provenance note
only) exist with the statements described. The five roadmaps under "Downstream consumers" name this
roadmap at their heads; PlanarPricesInPositiveCharacteristic §6.3 and RankTestsAndBlockApproximation
§§7.3 and 8.7 exist there.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius | `ℙ¹`, untwisted and twisted `H²` | `(Fr_X × 1)^* ∘ (1 × Spec φ)^* = id` for `φ = (x ↦ x^q)`, so pullback along `id × Spec(φ⁻¹)` is `(Fr_X × 1)^*`: eigenvalue `q` on `H²(ℙ¹_k̄, ℚ_ℓ)`, `1` on `H²(ℙ¹_k̄, ℚ_ℓ(1))` | agrees with the Check of §1.1 | none |
| §1.2 (c), first half | `y = x/ℓ^m` fixed | `Frob x − x` torsion, killed by `ℓ^N`; `ℓ^N x` fixed | holds | none |
| §1.2 (c), second half | `X` with torsion in `HZ` (Enriques, `ℓ = 2`) | `E → HZ^Γ` onto (`cd Γ = 1`), `E/P ⊆ T_ℓ H²(𝔾_m)` torsion-free, `HZ^Γ/M` torsion ⇒ `M = HZ^Γ`; the class of `ω_X` generates `ℤ/2` | holds with torsion | none |
| §1.3 Check | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | `HQ = ℚ_ℓ²`, swap, fixed part `ℚ_ℓ(1, 1) = ℚ_ℓ·cl O(1)` | holds | none |
| §2.1 (b) | `ℙ²`; `ℙ¹ × ℙ¹`; `E × E` ordinary; `ℙ²_(𝔽_(q²))` over `𝔽_q`; a curve; `Spec k`; `∅` | `(1, 1)`; `(2, 2)`; `H¹ ⊗ H¹` has `α², q, q, ᾱ²`, so multiplicity `4 = 2 + rank End E`; `1 − q^(2−2s)` has a simple zero, `ρ = 1`; `P_2 = 1 − qT`, `ρ = 1`; `P_2 = 1`, `ρ = 0`; `0 = 0` | holds | none |
| §2.1 (b), converse step | `(F − 1)²u = 0` | `⟨(F − 1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0`, so `(F − 1)u ∈ C ∩ C′^⊥ = 0` | holds | none |
| §2.3 | `ℙ²`; `E × E′`, traces `a ≠ b` | `1 = 1`; `∏(1 − α_iβ_j/q) = q⁻⁴·q²·Res`, `Res = ∏_i g(α_i) = (a − b)²·α₁α₂ = q(a − b)²`, left side `(a − b)²/q`; right side `#Br·1/(q¹·1)` | `#Br = (a − b)²`; exponent of `q` in the denominator | C02 |
| §2.4 Checks | `ℙ¹`; `Spec k`; `Spec k ⊔ Spec k` | `F h = p h`; `k^×/(k^×)^(pⁿ) = 0 = H⁰(W_nΩ¹_log)`; `H¹(Y, ℤ/p) = (ℤ/p)²`, pairing `a₁b₁ + a₂b₂` perfect | holds | none |
| §3.2 Check | squaring map of `ℙ¹`, `ℓ = 2` | pullback then trace is `2` on `ℤ_2` | invertible in `ℚ_2` only | none |
| §3.2 (b) | `𝔾_m`; `𝔾_m²`; `E × 𝔾_m` | `H² = 0`; `H²(1) = ℚ_ℓ(−1)`, eigenvalue `q`, no invariants, `Pic = 0`; `H¹(E) ⊗ H¹(𝔾_m)(1) = H¹(E)`, weight `1`, no invariants beyond `Pic` | holds | none |
| §3.3 (b) route | `𝔾_m` (not proper) | `E = ℤ_ℓ`, `P = 0`, `T_ℓ Br = ℤ_ℓ` | the step fails without properness, as the Check says | none |
| §3.3 (c) | quadric with swapped rulings; restriction of scalars from `𝔽_(q³)`, `ℓ = 2` | eigenvectors `(1, 1)`, `(1, −1)`; `ω`-eigenline `h₁ + ω²h₂ + ωh₃ ∉ ℚ_2³` | holds in the repaired form | none |
| §3.4 | `ℙ² ⊔ ℙ¹` (not of pure dimension) | one-cycles give `ℚ_ℓ ⊕ 0` in `H²(1) = ℚ_ℓ²` | pure dimension needed and stated | none |
| §3.5 Checks | two conics over `𝔽₅`; theta divisor in genus `3` | `1 + 1 − 2 = 0`, `1 + 2 − 3 = 0` at `(±1, ±1, 1)`, four points `= 2·2`, so transversal; `−2, −3 ≠ 0` in `𝔽₅`; `h⁰(Θ) = 1` | hold | none |
| §3.5 (b), cyclic cover | `B ∈ |nY|`, `w^n = s_B` | `φ^*O(Y) = O(Ỹ)`, `w` vanishes on the reduced ramification divisor, `φ_(Y*)φ_Y^* = n` | (c) applies to `Ỹ ⊂ X̃` | none |
| §4.2 route | torsor with a `K_v`-point | `K_v = colim C_i[1/π]`, `C_i` smooth over the henselization, section by henselian lifting | a `K_v^h`-point | none |
| §4.3 Check | `E₀ ⊗ 𝔽_q(t)` | `(1 − α/q)(1 − ᾱ/q) = (q − a + 1)/q = N₀/q`, `(1 − α)(1 − ᾱ) = N₀`, `L(A, 1) = q/N₀²`; `q = 2`, `a = 1`: `1/2` | holds | none |
| §4.5 predicate | `A = 0`; `E₀ ⊗ 𝔽_q(t)` | `1 = 1`; `q/N₀² = #Ш·1·q¹·1/N₀²` | `#Ш = 1`, sign of `χ` right | none |
| §5.3 (b), adelic measure | `O` and `O(−2∞)` on `ℙ¹` | `q^(−1)·1` and `q^(+1)·q^(−2)`, both `q^(−1)` | `q^(−χ)` right | none |
| §5.3 (b), volume | `U = ℙ¹`; `𝔸¹`; `𝔾_m`; `tω₀` on `𝔸¹` | `q = 1·q·1`; `N₀ = q·(N₀/q)`; `N₀²/q = q(N₀/q)²`; `qN₀ ≠ N₀` | holds; the excluded form fails | none |
| §5.3 (b), count of points | abelian and toric parts | `q^b∏(1 − ᾱ_i/q) = ∏(1 − α_i)`; `q^t∏(1 − ζ_j/q) = ∏(q − ζ_j)` | `#𝒜⁰(κ) = q_v^g P_v(q_v⁻¹)` | none |
| §6.1 Checks | two points; three points; any `S` | `F(w) = 2`, `a = ‖x − y‖`; flattening rank gives `2, 2, 1`; `1 ≤ F(w_xy) ≤ 2` gives `a ≥ diam S` | hold | none |
| §6.2 Check | unit square | `V₁ = 2`, `Φ = √2` on a side, `2^(√2/2) ≈ 1.633` on a diagonal | holds | none |
| §6.3 (i), `m = 0` | `z` a restriction of `s` | packet `(1, z)`, one word, `1 ≤ 2^(εn)` | covering holds for every `V` | none |
| §6.3 Check | `π(1)` | `π(1) = π(1 ⊗ 1) = 2π(1)`, so `0` | wire law at `a = b` follows | none |
| §7.1 | `diag(π₅, π₆)` against `I₂ ⊗ π₈`; `π_j ⊗ π_k` | `(3 + 2)/32`; `jk/256` | hold | none |
| §9.1 route | `q = 4`, `A = C = 1`; general | `qAR < q²A t^13 ≤ t^14` iff `t ≥ q²A`; `Cs/R < 2C t^(−11) ≤ t^(−10)` iff `t ≥ 2C`; `dim W = O(t^(26(q+1)))` | hypotheses of J6 and J8 met | none |
| §10.1 Check, direction | `O(1)` on `ℙ¹` | `g_(∞η) = x₀/x₁`, order `1` at `∞`, degree `log q`; `g_ij g_jk = g_ik` for `g_ij = e_j/e_i` | agrees with §§10.2 (b) and 10.4 | none |
| §10.4 | `A = Spec K` | `P_v = 1`, `(num, den) = (1, 1)`; `(0, 1)` excluded by `L(s) ≠ 0`; `P_v(q_v^(1−s)) = det(1 − q_v^(−s)σ)` | agrees with §4.3 | none |
| §10.6 | `X` smooth, `a = O_X`; a curve | `I = O_X`, `f = id`; normalization | (R) holds there; (R₀) in dimension one | none |
| E.8, Check | `E₁ × E₂` | no abelian surface in `ℙ³` (a smooth quartic is simply connected), `h⁰ = Γ²/2 ≥ 5`, genus `1 + Γ²/2 ≥ 6` | holds | none |

## Verified sound

- **Read in full:** the README (2280 lines, 42 targets in 10 layers), `Suggested.lean` (86 lines, 0
  declarations, so no table of declarations beyond this count), the two units under `additions/` with
  `additions.json`, `sources.toml`, and the filed text (14 numbered sections).
- **Checks:** the 36 Checks blocks of the README and the two of the additions were read and recomputed
  where they compute (the table above); none is false, none vacuous.
- **Locators opened this round, 33:** TAT66 Theorem 3.1 (p. 424), §4 Conjecture (C) (p. 426), Theorem 5.2
  (p. 436), the printed pages read from the first printed number `415`; GS20 Conjectures 2.1 and 2.2,
  Propositions 3.2 and 4.2–4.4, Corollary 4.5; MIL86 Lemma 9.1 (its statement read; the headings of ten
  further cited results located); MIL88 Proposition 6.4, Remarks 6.5 and 6.7, §8; MOR19 Theorem 0.2,
  Theorem 1.4, Corollary 1.5, Theorem 2.6, Corollary 3.4 and the standing hypothesis "`k` perfect";
  OAI26TCD Main Theorem and Theorem 1.1 (p. 1), Theorem 1.2 (p. 2), Theorem 2.7 (p. 9), Definition 2.18
  and Theorem 2.20 (p. 15), Lemma 3.1 (p. 18), Theorem 3.11 (p. 21), Theorem 5.1 (p. 25), §12.4 (p. 61),
  Lemma 13.1 and Proposition 13.2 (pp. 62–63), Corollary 14.1 (p. 74); OAI26CC, TateDivisorsSurface.lean,
  the definitions of projective morphisms, atlases, lines, coboundaries, ratios, inverse images and the
  Picard package, which §10.1 states faithfully.
- **Sibling citations checked:** the 154 of the README's needs lines and those of the two additions (the
  table above, 163 rows), with the text-only citations listed under it; all resolve.
- **Library names at the pins:** every Mathlib and Tau Ceti declaration named in the README, in the
  docstring of `Suggested.lean` and in the additions was found at the pins, with the file the contracts
  give; all eight imports of `Suggested.lean` name modules that exist. The docstring's negative claims
  hold: the small étale site has `GmEtale`, `muEtale` and `isLimitMuEtaleKernelFork` and no epimorphism
  of the power map; `kummerSequence` is on the big site; no declaration relates `LineBundleClass` to
  `Sheaf.H`.
- **`Suggested.lean`:** headline theorems listed from the Summary (divisors and one-cycles; one surface;
  Birch and Swinnerton-Dyer; the surface statement; the two statement-file headlines); none is statable
  at the pins for the reasons the docstring gives, and nothing stands in their place. No padding, no
  `set_option`, no sorry'd data, `theorem`/`lemma` not applicable.
- **Ownership:** searched by object, on main and in the open roadmaps, for the Artin–Tate formula, the
  theorem of Kato and Trihan, the variational Tate statement, Gabber's torsion theorem and `Ш` over
  function fields: no second owner (the hits are a perfect-ring variant of another formula in
  PurityForFlatCohomology and class formations in ClassFieldTheory).
- **Merge order.** `depcheck: 80 roadmaps, 313 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Sections.** `sections: citations of roadmaps not on main read against the head of the open pull
  request that adds each: SpectralPointsOfPlacedTensors …; ArithmeticTensorPricesPartII …` and
  `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a
  roadmap new to main) block)`.
- **Policy:** the pull request changes only the package folder; no machine path, pull-request number or
  extraction line number in the README, the Lean file, the additions or the manifest; no gap wording;
  no roadmap of the never-cite list is cited.
- **Settled remark kept settled:** the needs lines of §§5.2 and 10.2 cite the two additions by layer and
  title, as the package repair explained (the ids resolve only once the units are in their suppliers);
  the reason still holds.
Filed text: 14 sections compared; departures: none

Where the filed sections stand (board issue 40539): §§1–3 are §§10.1, 10.2 and 10.4; §4 is §§6.1–6.3;
§5 is §10.6; §§6–8 are §§7.1–8.5; §9 is §9.1 (b) with §§1.3, 1.4 and 6.2, its lemma (★) being the
SchemeAndStackFoundations §2.26 unit with EtaleCohomologyFoundations §F.1; §10 is §1.2; §11 is §10.3 (c)
beside (a) and (b); §12 is §10.7 (a) and (b), with (c) added and (a) said to follow from it; §13 is
§10.8; §14 is §§2.1–2.3, 3.2–3.4 and Layer 5, its clause on roots of unity as corrected in round 1 (finding F01 of
pass a; the repair's report carries the row `corrected:` for it). Statuses are as filed or stronger.

## Not verifiable

- KT03 (uncertified) and GAB83 (waived): cited by locator, not read; §5.3 (a) and the theorem of Gabber
  in §2.2 rest on them. The normalization of §5.3 (a) was checked against GS20, Conjecture 2.2.
- OAI26CC, FunctionFieldBSD.lean, and the files of OAI26lib other than Comparator.lean: not among the
  texts held. §§6.3, 10.4, 10.6 and 10.7 were compared with the filed text (§§3, 4 (d), 5 and 12, board
  issue 40539), with which they agree, and §6.3 with ArithmeticTensorPricesPartII §8.4.
- MIL75 and the bodies of ten MIL86 results: headings located, statements not reread this round.
- No Lean was run in this pass; `Suggested.lean` has no declaration to compare.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9 (arXiv v2): the source says a line in the linear system of the smooth ample divisor gives the pencil, and the blow-up has one exceptional class; it should be a pencil in a multiple, with one exceptional class for each component of the base locus; affects the proof.

## For the human reviewers

- **Licence.** The route of §9.1 (a) (lines 1469–1475) has the seven steps of OAI26TCD §12.4 (lines 3057–3063) in the same order, with its own thresholds; longest shared run 4 words. The filed text files this route as the manuscript's.
- **Licence.** §§7.3, 8.4, 8.5, 10.1 and 10.4 restate, clause by clause and in prose, theorems of OAI26TCD and the definitions of the statement files of OAI26CC (Apache 2.0 by the filed text, copyright line unfilled).
- **Licence.** `additions/abelian-variety-in-jacobian.md` cites the unrefereed OAI26TCD, Proposition 13.2, in JacobianChallenge, whose other sources are published.
- **Not tested.** FunctionFieldBSD.lean and the OAI26lib files other than Comparator.lean were not available: §§10.4, 10.6 and 10.7 were compared with the filed text only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a809a76edcd9333fb43abe510fe7ea8c6517cd9d", "job": "RT-DivisorClassesOnSurfacesOverFiniteFields~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
