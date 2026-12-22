<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7958289434 -->
Red team round 1 pass b (claude) of f3e4003

Verdict: needs_changes

**Source independence:** 16 passages compared with 6 sources (OAI26TCD, OAI26CC, OAI26lib, MOR19, GS20, MILJV); one route shared clause by clause with OAI26TCD (R02); the statements of §§7.3, 8.4 and 8.5 keep every clause of Theorems 2.7, 3.11 and 5.1, as transcriptions of named inputs must; largest share OAI26TCD, 26 of 115 locators; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, Layers 1–5 precede the joints and Layers 7 → 8 → 9 are forced by the Needs lines of §§8.2, 8.5 and 9.1.

**Research link:** Layers 1–5 are the reductions of de Jong and Morrow (2019), Ambrosi (2018) and Kahn (2023), the Artin–Tate and Brauer statements of Tate (1966) and Milne (1975, 1986, 1988), and the theorem of Kato and Trihan (2003) with Geisser and Suzuki (2020); Layers 6–10 state the inputs of OpenAI (2026); README, References, and the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for §§9.1 and 10.3–10.8, carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math, unrefereed). Field: arithmetic geometry. Other headlines refereed: Compositio Math. 68 (1988) and Sém. Bourbaki 306 verified at Numdam; the remaining venues as the README gives them. No author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison of the standard packages with Layer 1 in §10.2 (b) rests on the change of universe alone, and leaves out the passage from sheaves of `ℤ/ℓⁿ`-modules to sheaves of abelian groups that the filed text cites EtaleCohomologyFoundations §F.1 for

   An implementer of §10.2 (b) is told that "through the universe comparison SchemeAndStackFoundations §2.26
   … their `HZ_P`, `cycleQ` and Frobenius are `HZ`, `cl` and Frob of §1.1" (lines 1554–1559), and the Needs
   line of §10.2 (lines 1570–1571) lists §§1.1 and 10.1, EtaleCohomologyFoundations §0.9 and
   SchemeAndStackFoundations §2.1 and its universe section. That is one step of two. The groups of §1.1 are
   the finite levels "as in EtaleCohomologyFoundations" (Conventions, lines 72–74), and that roadmap's carrier
   is sheaves of `Λ`-modules: its paragraph "Carrier and universes" defines an étale `Λ`-module sheaf as an
   object of `Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)`, and its `Hⁱ(X, μ_(ℓⁿ))`, the Kummer class of §0.9
   and the limits of §F.4.2 are cohomology of `μ_(ℓⁿ)` as a sheaf of `ℤ/ℓⁿ`-modules with values in the
   universe of `X`. The groups of a Kummer package (§10.1, line 1486) are Mathlib's `CategoryTheory.Sheaf.H`
   of sheaves of abelian groups one universe up. The new SchemeAndStackFoundations §2.26 compares abelian
   sheaves in universe `u` with their lifts to `u + 1`; it says nothing about module sheaves. The missing step
   is stated by EtaleCohomologyFoundations §F.1, in its paragraph on finite-coefficient cohomology ("Identify
   the underlying abelian `D⁺` cohomology and pullback with SchemeAndStackFoundations §2.1"), and the filed
   text uses exactly that: §9 (★) of board issue 40539 opens with "ECF §F.1 identifies the cohomology of a
   sheaf of ℤ/ℓ^n-modules with that of its underlying sheaf of abelian groups", and lists ECF §F.1 in the
   Needs of §9 and in "Owned elsewhere". The README cites §F.1 nowhere, so the citation was dropped on the
   way and the identification of §10.2 (b) is written as if §2.26 supplied all of it; §§10.3 and 10.5 rest
   on it.

   Smallest repair: in §10.2 (b) say that the finite levels of §1.1 are first read as cohomology of the
   underlying sheaves of abelian groups by EtaleCohomologyFoundations §F.1 (finite-coefficient cohomology,
   compatible with pullback and with the Kummer connecting maps), and then lifted by
   SchemeAndStackFoundations §2.26; add EtaleCohomologyFoundations §F.1 to the Needs line of §10.2, to the
   Dependencies paragraph of Layer 10 (line 1876) and to the entry "From
   TauCetiRoadmap.EtaleCohomologyFoundations" (line 2042). I tested the repaired sentence on `ℙ¹_k̄`: the
   module-sheaf group `H²(ℙ¹_k̄, μ_(ℓⁿ)) = ℤ/ℓⁿ` goes to the same group for the underlying abelian sheaf by
   §F.1 and to its lift by §2.26, and `c₁(O(1))` to the generator at each step, which is the Check of §1.1.

2. **F02** (P2) The route of the unit added to JacobianChallenge (§E.8) follows the manuscript's proof of its Proposition 13.2 sentence by sentence

   A roadmap states a theorem and the idea of its proof in its own words; a proof plan that tracks a
   source's paragraph clause by clause is the source's expression, and here it would enter another
   roadmap's folder. In `additions/abelian-variety-in-jacobian.md`, lines 11–20, the route runs: for every
   `M` in `Pic⁰` and every `j ≥ 1` the bundle `M(−jH)` is a translate; Serre duality and Serre vanishing; the
   Koszul resolution; restriction bijective on `H⁰` and injective on `H¹`; `M = O` gives geometric
   connectedness and injectivity on tangent spaces; an `M` trivial on `Γ` has a nonzero section whose
   divisor is effective and numerically trivial, hence zero; so the kernel is trivial and the map is a
   closed immersion. OAI26TCD lines 3104–3116 (Proposition 13.2, proof, p. 62) has the same seven steps in
   the same order, one sentence each; the longest runs of consecutive shared words are five ("Serre duality
   and Serre vanishing"; "has a nonzero section, whose"), but every clause of the unit has its counterpart
   and nothing is arranged differently. The statement of the unit, its Checks and the README's §5.2 are in
   the roadmap's own words and are not concerned.

   Smallest repair: write the route again, arranged by what it proves. For instance: "Route. Choose `H` so
   ample that `Hⁱ(A^∨, O(jH)) = 0` for `i > 0` and `j ≥ 1` (SchemeAndStackFoundations §2.6), and let `Γ` be
   the intersection of `g − 1` general members of `|H|` through `0`, smooth by Bertini's theorem over the
   infinite field `k` (SchemeAndStackFoundations §4.13). *Vanishing.* Over an algebraic closure, `φ_(jH)` is
   onto (E.3), so each `M ∈ Pic⁰(A^∨)` has `M(−jH) ≅ t_x^*O(−jH)` for a point `x`; translation does not
   change cohomology, and Serre duality (SchemeAndStackFoundations §2.20) gives `Hⁱ(M(−jH)) = 0` for
   `i < g`. *Comparison.* In the Koszul complex of the `g − 1` equations of `Γ`, tensored with `M`, every
   term but `M` is a sum of bundles `M(−jH)` with `1 ≤ j ≤ g − 1`; so `H⁰(A^∨, M) → H⁰(Γ, M|_Γ)` is
   bijective and `H¹(A^∨, M) → H¹(Γ, M|_Γ)` injective. *The kernel.* With `M = O` the comparison gives
   `H⁰(Γ, O_Γ)` of dimension one, so `Γ` is geometrically connected, and makes the tangent map
   `H¹(A^∨, O) → H¹(Γ, O)` of `Pic⁰(A^∨) → Jac(Γ)` injective. A geometric point of the kernel is an `M`
   with `M|_Γ` trivial; by the comparison it has a nonzero section, and an effective divisor algebraically
   equivalent to zero on `A^∨` is zero, so `M ≅ O`. A homomorphism of abelian varieties whose kernel has
   one geometric point and no tangent vector is a monomorphism, and a proper monomorphism is a closed
   immersion." I checked this text on the unit's own instance `g = 1`: `Γ = A^∨`, the Koszul complex is `M`
   alone, both comparison maps are identities and the map is the biduality isomorphism. The locator of
   MILJV for the curve and of OAI26TCD for the closed immersion can stay as citations of the result.

Two findings (both P2), two small corrections and three format notes. Every line of
`packages/DivisorClassesOnSurfacesOverFiniteFields/README.md` (2231 lines), of `Suggested.lean` (86 lines), of
the two units under `additions/` and of the filed text was read. No stated result was found false.

## C01 — §2.2 cites a finiteness statement over a separably closed field for a group over `𝔽_q`

In the route of §2.2 (line 304), "`H²(Y, μ_ℓ)` being finite (EtaleCohomologyFoundations §F.3)" is about
`Y` over the finite field `𝔽_q`. The finiteness theorem of §F.3 (`VanishingCycles.etaleFiniteness`) is
for a proper scheme of finite type over a separably closed field, and §F.4.4 has the Check "A
nonseparably closed field is not covered". The step is sound: the groups `Hⁱ(Y_k̄, μ_ℓ)` are finite by
§F.3 and the Hochschild–Serre sequence, which the same Needs line cites (SchemeAndStackFoundations
§2.15), gives the finiteness over `𝔽_q`. Say so in the sentence, as the route of §3.3 (b) does.

## C02 — §4.2 applies SchemeAndStackFoundations §0.31 to the henselization of a local ring, which that section states for the henselization of a pair

The route of the last bullet of §4.2 (lines 800–802) cites §0.31 for the regularity of the map from the
henselization of the local ring of `B` at `v` to its completion. §0.31 states it for a ring `R` of finite
type over `ℤ` and an ideal `I`, for the pair `(R^h, I^h)`. With `R` the coordinate ring of an affine
neighbourhood of `v` and `I` the maximal ideal of `v` this is the henselization of the local ring by
§0.13's *henselization_recognition* (the second Check of §0.31 uses it for `ℤ` and `(p)`), which the
Needs line of §4.2 does not list. Add §0.13 there, with half a sentence in the route.

## N01 — Seven texts add a section numbered 2.26 to SchemeAndStackFoundations

The open pull requests of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
RankGapsOnThickCrossesPartII and the packages of RankGapsOnThickCrosses, its Part II,
TwistedBundlesAndHermitianPencils and this roadmap each add a §2.26 there, with different subjects (at the
three heads: the ℓ-adic Kummer sequence, étale direct images along integral morphisms, the two-lattice
sequence). The second to merge renumbers its addition and its citations.

## N02 — Four places cite another roadmap's section as "§… there"

§4.4 (b) ("§0.10 there"), §6.2 ("§§9.2 (b) and 9.3 (c) there"), §8.1 ("§4.2 there", "§4.3 there") and the
first Downstream entry ("§6.3 there") give the section without the roadmap's name beside it. The Needs
lines are in full form; writing the name in these four sentences too keeps a reader, and a tool, from
reading them as sections of this roadmap.

## N03 — The unit for SchemeAndStackFoundations names the pullback on cohomology without its namespace

In `additions/universe-lift-sheaf-cohomology.md`, "`Sheaf.H.pullback` of §2.1" is Tau Ceti's
`CategoryTheory.Sheaf.H.pullback`, as §2.1 of that roadmap writes it; the unit's Needs line lists the
Mathlib and Tau Ceti names it uses but not this one.

## Supplier citations

Every item of every `*Needs:*` line that cites another roadmap, opened at main or at the head of the open
pull request that adds the roadmap (151 rows).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EtaleCohomologyFoundations §0.9 | yes, on main | yes |  |
| 1.1 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | finiteness is stated for proper schemes over a separably closed field; over `𝔽_q` (§2.2) it is reached with the Hochschild–Serre sequence the same Needs line cites |
| 1.1 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes |  |
| 1.1 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes |  |
| 1.1 | EtaleCohomologyFoundations §F.4.5 | yes, on main | yes |  |
| 1.1 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes |  |
| 1.1 | SchemeAndStackFoundations §3.4 | yes, on main | yes |  |
| 1.2 | MotivesAndAlgebraicCycles §2.4 | yes, on main | yes |  |
| 1.2 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | the Kummer cycle map and the trace with `Tr(c₁(O(1))) = 1`; its Check has Frobenius acting by `q` on untwisted `H²(ℙ¹)` |
| 1.2 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the predicate, its finite-extension norm, and the target that rational implies integral divisor Tate over a finite field |
| 1.2 | SchemeAndStackFoundations §3.4 | yes, on main | yes |  |
| 1.2 | SchemeAndStackFoundations §5.1 | yes, on main | yes |  |
| 1.2 | PurityForFlatCohomology §7.4 | yes, on main | yes |  |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | finiteness is stated for proper schemes over a separably closed field; over `𝔽_q` (§2.2) it is reached with the Hochschild–Serre sequence the same Needs line cites |
| 1.2 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes |  |
| 1.2 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes |  |
| 1.2 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes |  |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the predicate, its finite-extension norm, and the target that rational implies integral divisor Tate over a finite field |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes, on main | yes |  |
| 1.4 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | the Kummer cycle map and the trace with `Tr(c₁(O(1))) = 1`; its Check has Frobenius acting by `q` on untwisted `H²(ℙ¹)` |
| 1.4 | FunctionFieldArithmetic §0.2 | yes, on main | yes | `exists_divisor_degree_eq_one` |
| 2.1 | MotivesAndAlgebraicCycles §2.2 | yes, on main | yes |  |
| 2.1 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | the Kummer cycle map and the trace with `Tr(c₁(O(1))) = 1`; its Check has Frobenius acting by `q` on untwisted `H²(ℙ¹)` |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes, on main | yes |  |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, on main | yes | (b): numerically trivial sheaves have finite order over an algebraic extension of a finite field |
| 2.1 | WeilConjectures §1.4 | yes, on main | yes |  |
| 2.1 | WeilConjectures §3.2 | yes, on main | yes |  |
| 2.2 | SchemeAndStackFoundations §2.11 | yes, on main | yes | `fppf_kummer_sequence`, and the étale sequence for `n` invertible |
| 2.2 | SchemeAndStackFoundations §2.15 | yes, on main | yes | `etale_galois_comparison` and the profinite Hochschild–Serre sequence |
| 2.2 | SchemeAndStackFoundations §2.22 | yes, on main | yes | `Br′(X)`, the torsion of `H²(X_ét, 𝔾_m)` |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | finiteness is stated for proper schemes over a separably closed field; over `𝔽_q` (§2.2) it is reached with the Hochschild–Serre sequence the same Needs line cites |
| 2.3 | MotivesAndAlgebraicCycles §0.4 | yes, on main | yes |  |
| 2.3 | SchemeAndStackFoundations §2.11 | yes, on main | yes | `fppf_kummer_sequence`, and the étale sequence for `n` invertible |
| 2.3 | SchemeAndStackFoundations §5.10 | yes, on main | yes |  |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | (a) and (b) |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, on main | yes | (b): numerically trivial sheaves have finite order over an algebraic extension of a finite field |
| 2.3 | WeilConjectures §3.2 | yes, on main | yes |  |
| 2.4 | CrystallineCohomology §CR.4.7 | yes, on main | yes |  |
| 2.4 | CrystallineCohomology §CR.4.8 | yes, on main | yes |  |
| 2.4 | SchemeAndStackFoundations §2.10 | yes, on main | yes |  |
| 2.4 | SchemeAndStackFoundations §2.11 | yes, on main | yes | `fppf_kummer_sequence`, and the étale sequence for `n` invertible |
| 2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, on main | yes | Katz–Messing, for every finite extension as well |
| 2.4 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | (a)–(c), (b′) and the curve statements |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes, on main | yes |  |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes, on main | yes |  |
| 3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes, on main | yes | the gcd lemma, with nondegeneracy of the vanishing part as a hypothesis (DeligneWeightsAndPurity §9.12) |
| 3.1 | DeligneWeightsAndPurity §9.12 | yes, on main | yes |  |
| 3.1 | EtaleCohomologyFoundations §F.7 | yes, on main | yes | weak Lefschetz: isomorphism below the middle degree, injection at it |
| 3.1 | CrystallineCohomology §CR.3.5 | yes, on main | yes | crystalline weak Lefschetz for members of high multiples |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, on main | yes | Katz–Messing, for every finite extension as well |
| 3.1 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | (a)–(c), (b′) and the curve statements |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the predicate, its finite-extension norm, and the target that rational implies integral divisor Tate over a finite field |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, on main | yes |  |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, on main | yes | `lineBundleNorm` with `_pullback` and `sectionNorm` |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, on main | yes |  |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, on main | yes | *regularLocus_eq_smoothLocus* and `bertini_smoothness` over an infinite field |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, on main | yes |  |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, on main | yes | `alteration_theorem`: an alteration open in a regular projective scheme |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, on main | yes | the paragraph on finite traces: rank and the norm on Kummer classes |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | the paragraph on étale topological invariance, second in that section |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, on main | yes | smooth purity and Gysin maps of smooth pairs; the semi-purity of §3.2 is derived from them on a stratification |
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, on main | yes |  |
| 3.2 | DeligneWeightsAndPurity §7.12 | yes, on main | yes |  |
| 3.2 | DeligneWeightsAndPurity §8.3 | yes, on main | yes |  |
| 3.2 | DeligneWeightsAndPurity §9.6 | yes, on main | yes | hard Lefschetz over an algebraically closed field, Galois-equivariant for a model |
| 3.3 | EtaleCohomologyFoundations §0.9 | yes, on main | yes |  |
| 3.3 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes |  |
| 3.3 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes |  |
| 3.3 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes |  |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, on main | yes | `fppf_kummer_sequence`, and the étale sequence for `n` invertible |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, on main | yes | `etale_galois_comparison` and the profinite Hochschild–Serre sequence |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, on main | yes | (ii): Weil numbers of weight `i` for proper smooth `X₀` |
| 3.4 | DeligneWeightsAndPurity §9.6 | yes, on main | yes | hard Lefschetz over an algebraically closed field, Galois-equivariant for a model |
| 3.4 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | the paragraph on étale topological invariance, second in that section |
| 3.4 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | the Kummer cycle map and the trace with `Tr(c₁(O(1))) = 1`; its Check has Frobenius acting by `q` on untwisted `H²(ℙ¹)` |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | (a)–(c), (b′) and the curve statements |
| 3.5 | CrystallineCohomology §CR.3.2 | yes, on main | yes |  |
| 3.5 | CrystallineCohomology §CR.3.3 | yes, on main | yes |  |
| 3.5 | CrystallineCohomology §CR.3.4 | yes, on main | yes |  |
| 3.5 | EtaleCohomologyFoundations §F.7 | yes, on main | yes | weak Lefschetz: isomorphism below the middle degree, injection at it |
| 3.5 | SchemeAndStackFoundations §0.12 | yes, on main | yes |  |
| 3.5 | SchemeAndStackFoundations §0.14 | yes, on main | yes |  |
| 3.5 | SchemeAndStackFoundations §0.15 | yes, on main | yes |  |
| 3.5 | SchemeAndStackFoundations §3.5 | yes, on main | yes | `lineBundleNorm` with `_pullback` and `sectionNorm` |
| 3.5 | SchemeAndStackFoundations §4.13 | yes, on main | yes | *regularLocus_eq_smoothLocus* and `bertini_smoothness` over an infinite field |
| 3.5 | SchemeAndStackFoundations §4.19 | yes, on main | yes | `alteration_theorem`: an alteration open in a regular projective scheme |
| 3.5 | SchemeAndStackFoundations §5.1 | yes, on main | yes |  |
| 3.5 | SchemeAndStackFoundations §5.7 | yes, on main | yes | `chow_blowup_formula`, stated inside the section on `K_0` and `G_0` |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a | yes, on main | yes |  |
| 4.1 | JacobianChallenge §E.3 | yes, on main | yes | the dual and its Poincaré bundle |
| 4.1 | JacobianChallenge §E.4 | yes, on main | yes |  |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main | yes |  |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | `DedekindGluing` and the global existence theorem |
| 4.2 | SchemeAndStackFoundations §0.14 | yes, on main | yes |  |
| 4.2 | SchemeAndStackFoundations §0.15 | yes, on main | yes |  |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, on main | yes | *IsGRing.henselization_adicCompletion*, for a ring of finite type over `ℤ` and any ideal |
| 4.2 | SchemeAndStackFoundations §2.10 | yes, on main | yes |  |
| 4.2 | SchemeAndStackFoundations §2.15 | yes, on main | yes | `etale_galois_comparison` and the profinite Hochschild–Serre sequence |
| 4.3 | ArithmeticGaloisRepresentations §6.3 | yes, on main | yes | the paragraph **Local Euler factors**, residue characteristic `≠ ℓ` |
| 4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes, on main | yes | `LocalEulerPolynomial`, every nonarchimedean local field; Check `1 − T` for a split Tate curve |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, on main | yes |  |
| 4.3 | EtaleCohomologyFoundations §F.4.5 | yes, on main | yes |  |
| 4.4 | HeightsRationalPointsAndObstructions §0.10 | yes, on main | yes | curve weights `[k(D):k]` |
| 4.4 | HeightsRationalPointsAndObstructions §0.19 | yes, on main | yes |  |
| 4.4 | HeightsRationalPointsAndObstructions §0.21 | yes, on main | yes | `neronTateForm`, `self = 2ĥ`, the Poincaré comparison |
| 4.4 | HeightsRationalPointsAndObstructions §1.10 | yes, on main | yes |  |
| 4.4 | HeightsRationalPointsAndObstructions §1.11 | yes, on main | yes | positive definite on the trace quotient of `A(K)` |
| 4.4 | JacobianChallenge §E.3 | yes, on main | yes | the dual and its Poincaré bundle |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | `DedekindGluing` and the global existence theorem |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, on main | yes |  |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes |  |
| 4.5 | SchemeAndStackFoundations §2.6 | yes, on main | yes |  |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes, on main | yes | a regular projective modification of a quasi-excellent surface |
| 5.1 | JacobianChallenge §D.8 | yes, on main | yes |  |
| 5.1 | SchemeAndStackFoundations §2.1 | yes, on main | yes |  |
| 5.1 | SchemeAndStackFoundations §2.2 | yes, on main | yes |  |
| 5.1 | SchemeAndStackFoundations §2.22 | yes, on main | yes | `Br′(X)`, the torsion of `H²(X_ét, 𝔾_m)` |
| 5.1 | SchemeAndStackFoundations §4.13 | yes, on main | yes | *regularLocus_eq_smoothLocus* and `bertini_smoothness` over an infinite field |
| 5.2 | JacobianChallenge §E.3 | yes, on main | yes | the dual and its Poincaré bundle |
| 5.2 | JacobianChallenge Layer E (its section on abelian varieties in Jacobians) | no: the unit is this package's addition §E.8; main's Layer E ends at §E.7 | yes, as the unit is written | reviewed as part of the package (R02) |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes, on main | yes |  |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes, on main | yes | `poincareReducibility`, over the original field |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, on main | yes |  |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes |  |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, on main | yes |  |
| 5.3 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | (a) and (b) |
| 5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes |  |
| 5.3 | SchemeAndStackFoundations §2.7 | yes, on main | yes |  |
| 6.1 | AsymptoticSpectra §1.2 | yes, on main | yes |  |
| 6.1 | AsymptoticSpectra §3.1 | yes, on main | yes |  |
| 6.2 | ArithmeticTensorPrices §8.5 | yes, on main | yes |  |
| 6.2 | ArithmeticTensorPrices §9.2 | yes, on main | yes | (b) |
| 6.2 | ArithmeticTensorPrices §9.3 | yes, on main | yes | (b) and (c) |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes, at the head of its open pull request | yes | read at the head of its open pull request |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes, at the head of its open pull request | yes | read at the head of its open pull request |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes, at the head of its open pull request | yes | read at the head of its open pull request |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, at the head of its open pull request | yes | read at the head of its open pull request; the definitions and laws, not part (d) |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main | yes |  |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, on main | yes |  |
| 8.3 | SchemeAndStackFoundations §1.21 | yes, on main | yes |  |
| 9.1 | ArithmeticTensorPrices §8.5 | yes, on main | yes |  |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, on main | yes |  |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, on main | yes |  |
| 10.2 | SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf cohomology) | no: the unit is this package's addition §2.26; main's Layer 2 ends at §2.25 | yes for the change of universe; not for the passage from module sheaves to abelian sheaves (R01) | reviewed as part of the package |
| 10.3 | ArithmeticTensorPrices §8.5 | yes, on main | yes |  |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main | yes |  |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes |  |
| 10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | `DedekindGluing` and the global existence theorem |
| 10.6 | SchemeAndStackFoundations §4.13 | yes, on main | yes | *regularLocus_eq_smoothLocus* and `bertini_smoothness` over an infinite field |
| 10.6 | StableReduction §4.1 | yes, on main | yes |  |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | `DedekindGluing` and the global existence theorem |
| E.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `ample_serre_vanishing`, for a proper scheme over a Noetherian ring and an ample sheaf; the unit added to JacobianChallenge uses it on `A^∨` over an algebraic closure of `k` |
| E.8 | SchemeAndStackFoundations §2.20 | yes, on main | yes | `cm_serre_duality`, for a proper Cohen–Macaulay scheme of pure dimension over a field, with the form for locally free sheaves that the unit uses |
| E.8 | SchemeAndStackFoundations §4.13 | yes, on main | yes | `bertini_smoothness`, for a general member of a linear system giving an immersion, over an infinite field; for members through `0` it applies on `A^∨ ∖ {0}` to the sections of the high multiple vanishing at `0`, and smoothness at `0` is the independence of `g − 1` general differentials there |

## The adversarial pass

`Suggested.lean` declares nothing (a module docstring and an empty namespace), so the table of its
declarations has no row; its docstring's claims about the pins are in the last rows below.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Frobenius | `μ_n(k̄)`, `H²(ℙ¹_k̄)` twisted and untwisted | `g ↦ (id × Spec g)^*` is a left action, `g` on `μ_n(k̄)`; geometric Frobenius: `1` on `H²(ℙ¹, ℤ_ℓ(1))`, `q` on `H²(ℙ¹, ℤ_ℓ)` | agrees with MotivesAndAlgebraicCycles §2.7, Checks | none |
| 1.1 `HZ`, `cl` | `ℙ¹`; `Spec k′`; `X₁ ⊔ X₂` | `ℤ_ℓ·cl(O(1))`; `0`; direct sum | sound | none |
| 1.2 (a)–(c) | `ℙ²`; Enriques, `ℓ = 2`; `Spec k ⊔ Spec k`; `y = x/ℓ^m` with `Frob x − x` torsion | `ℤ_ℓ`; torsion `ℤ/2 = cl(ω)`; `0`; `ℓ^N x` fixed | sound; the wrong model "torsion dropped" is excluded by the Enriques Check | none |
| 1.3 (a)–(c) | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | `HQ = ℚ_ℓ²`, swap, fixed part the diagonal `= ℚ_ℓ·cl(O(1))`; integrally `ℤ_ℓ·(1,1)` | sound | none |
| 1.4 | curve with points of degrees 2 and 3; dimension 0 | degree `3 − 2 = 1`; `HZ = 0` | sound | none |
| 2.1 (a), (b) | `ℙ²`, `ℙ¹ × ℙ¹`; `E × E` ordinary; `ℙ²/𝔽_(q²)` over `𝔽_q`; `(F − 1)²u = 0` | `P_2`: `1 − qT`, `(1 − qT)²`; six roots `q` (×4), `α²`, `ᾱ²`, `ρ = 2 + 2 = 4`; factor `1 − q^(2−2s)`, simple pole, `ρ(Y) = 1` against `ρ(Y_k̄) = 2`; `⟨(F−1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` | sound; `P_2(Y/𝔽_q, T) = P_2(Y/k′, T^f)` keeps the multiplicity | none |
| 2.2 | `ℙ²`; `Spec 𝔽_q`; `E × E′`; `E/P` in the Kummer argument | `Br = 0`; `0`; `(a − b)²`; torsion-free and finite-by-torsion, so `0` | sound | C01 |
| 2.3 Artin–Tate | `ℙ²`; `E × E′`, traces `a ≠ b` | both sides `1`; `∏(q − α_iβ_j) = q²·Res = q³(a − b)²`, left side `(a − b)²/q`, `α(Y) = 0 − 1 + 2 = 1`, so `#Br = (a − b)²`; exponent in the numerator would give `(a − b)²/q²` | sound; the sign of the exponent is pinned | none |
| 2.4 (a)–(d) | `ℙ¹`; `Spec k`; `Spec k ⊔ Spec k`, `n = 1`; `ψ = p⁻¹F`, `ψ^m = 1` | `F(h) = ph`; `k^×/(k^×)^(pⁿ) = 0 = H⁰(W_nΩ¹_log)`; `H¹ = (ℤ/p)²`, pairing `a₁b₁ + a₂b₂` perfect; Galois descent along `K₀/ℚ_p` cyclic of degree `m` | sound | none |
| 3.1 | `ℙ³` with a quadric section; the gcd lemma with `P = (1 − qT)^(μ+1)` | plane restricts to the sum of the two rulings; some member has `μ(S/k″) ≤ μ(X/k) ≤ μ(X/k″)`, injectivity gives equality | sound | none |
| 3.2 (a), (b) | `[x : y] ↦ [x² : y²]`, `ℓ = 2` | trace ∘ pullback `= 2`, invertible in `ℚ_2` only | sound; rational coefficients are needed and stated | none |
| 3.3 (a)–(c) | `𝔾_m` for (b); non-split quadric for (c); Enriques | `E = ℤ_ℓ`, `P = 0`, `T_ℓ Br = ℤ_ℓ`: the route fails without properness, the statement holds; `F = [[0,1],[1,0]]`, eigenvector `(1, −1)` at `ζ = −1` not over `k` | sound | none |
| 3.4 | `e = 2`; `ℙ³`; `ℙ² ⊔ ℙ¹` | reduces to 3.3 (a); line `= η·plane`; one-cycles give `ℚ_ℓ ⊕ 0` of `ℚ_ℓ²` | sound; pure dimension is needed and stated | none |
| 3.5 (a)–(c) | line in `ℙ²`; two conics over `𝔽₅`; `Θ ⊂ Jac`, genus 3; `φ^*φ_*D̃` | conics `x² + y² − 2z²`, `x² + 2y² − 3z²`: four points `(±1, ±1, 1)`, `1 + 1 − 2 = 0`, `1 + 2 − 3 = 0`, transversal by Bézout; `Pic(X′)` of rank 5, ratio `1/4`; `h⁰(Θ) = 1`; `e·f·Σ D′` on both sides | sound; MOR19's ground field is perfect (line 41), as stated | none |
| 4.2 `Ш` | `A = 0`; constant `E₀` over `𝔽_q(t)` | `0`; `Br(E₀ × ℙ¹) = 0`; Mathlib's `ContinuousCohomology.tateShafarevich` restricts one module along `G_(K_v) → G_K`, as the definition here | sound | C02 |
| 4.3 `L(A, s)` | `A = 0`; constant `E₀`; split multiplicative place | `1`; `L(A,1) = 1/((1−α)(1−ᾱ)(1−α/q)(1−ᾱ/q)) = q/N₀²`, `= 1/2` for `q = 2`, trace `1`; `P_v = 1 − T` | sound; arithmetic Frobenius on homology would give `1 − qT` | none |
| 4.4 heights | rank 0; elliptic curve | `Reg = 1`; `⟨P, φ(P)⟩ = (log q)·2ĥ(P)` | sound | none |
| 4.5 BSD(A) | `A = 0`; constant `E₀` | `1 = 1`; `q/N₀² = #Ш·q¹/(N₀·N₀)`, `#Ш = 1`; `q^(−χ)` would force `q²` | sound; formula (1.1) of OAI26TCD read at line 82 | none |
| 5.1 | `E₀ × ℙ¹`; a modification of a regular generic fibre | `Br = 0`; proper birational onto a regular curve is an isomorphism, so the generic fibre stays `Γ` | sound | none |
| 5.2 | elliptic `A`; `(J/A)(K) → B′(K)` | `Γ = A^∨`; finite kernel, finitely generated and torsion, so finite | sound | R02 (the unit it cites) |
| 5.3 (a), (b) | `O` and `O(−2∞)` on `ℙ¹`; `U = ℙ¹`, `𝔸¹`, `𝔾_m`; `tω₀` | `q^(−1)` twice; `vol = q`, `N₀ = 1·q·(N₀/q)`, `N₀²/q = q(N₀/q)²`; `tω₀` on `𝔸¹` gives `qN₀` (4 against 2) | sound; `q^(−χ)` pinned | none |
| 6.1, 6.2 | two points; three points with a flattening rank; unit square | `F(w) = 2`; wire values `2, 2, 1`; `V₁ = 2`, `Φ = √2` on a side, `2^(√2/2) ≈ 1.633 ≤ 2` on a diagonal | sound | none |
| 6.3 (i), (ii) | `m = 0`; `𝔽₂`, `Q = {e₁}`; `w_aa`; `π = 0` | packet `(1, z)`; `e₁` passes, `e₂` fails; `π(1) = 2π(1)`, so `0`; fails only the wire law | sound; compared clause by clause with ArithmeticTensorPricesPartII §8.4 at its head (`m ≥ 1` there) | none |
| 7.1–7.3 | `diag(π₅, π₆)` against `I₂ ⊗ π₈`; `n = 27`, `H = 9ℤ/27` | `(3 + 2)/32`; 24 charged values; the three rank inequalities checked by telescoping and coranks | sound; agrees with OAI26TCD Definitions 2.1–2.6 and Theorem 2.7 | none |
| 8.1–8.5 | trivial gerbe; `Z₂` with `1 + xE₂₁ + xyE₁₂`; a cross | charges add; `u₁₁` invisible on both reduced branches; `H² = 2H₁·H₂ = 2` | agrees with Theorems 3.11 and 5.1 clause by clause | none |
| 9.1 | `q = 4`, `A = C = 1`; `t = 1, 2, 3` | `R < qt^13`, `qAR < q²At^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2Ct^(−11) ≤ t^(−10)` for `t ≥ 2C`; `s = 1, 4, 16`; `log dim W = O(log t)` | sound | none |
| 10.1, 10.2 | `O(1)` on `ℙ¹` with frames `x₀`, `x₁`; identity pullback; zero transition maps | `g_(i∞) = t`, `g_(∞η) = x₀/x₁` of order `1` at `∞`, degree `+log q`; `pullZ(id) = id`; excluded by the transition law | sound apart from R01; agrees with OAI26CC (`Projective`, `Atlas`, `Kummer`) | R01 |
| 10.3 | empty scheme; dimension ≤ 1 | both sides `0`; §1.4 | quantifier order as in `Comparator.tate_divisors_surface` | none |
| 10.4, 10.5 | `A = Spec K`; `(num, den) = (0, 1)`; geometric `σ` | all data trivial, formula `1`; excluded by `L(s) ≠ 0`; `P_v(t) = det(1 − (t/q_v)σ)` is `P_v(A, T)` at `T = t/q_v`, Euler product `∏ P_v(A, q_v^(−s))^(−1)` | sound | none |
| 10.6 | `X` smooth, `a = O_X`; a curve | identity; normalization | (R₀) agrees with `Resolution.Available` | none |
| 10.7, 10.8 | `A = Spec K`; each of (1)–(9) under one finite primary part | `Ш = 0`; unique extending sections by the valuative criterion, `ĥ_P(nx, ny) = n²ĥ_P(x, y)` for the symmetric Poincaré class | no clause false; classes agree with `KatoTrihan`, `MinSha` | none |
| unit §2.26 | degree 0; a separably closed field | lift of global sections; both sides `0` in positive degrees | not stated in the supplier, the pinned libraries or another roadmap | N03 |
| unit §E.8 | `g = 1`; `E₁ × E₂` | biduality; `h⁰ ≥ 5`, `Γ² ≥ 10`, genus `≥ 6`; Koszul terms `H^(i+j)(M(−jH))`, `j ≤ g − 1`, vanish for `i = 0` and in the kernel for `i = 1` | statement and Checks sound | R02 |
| `Suggested.lean`, docstring | each named declaration | `Scheme.muEtale`, `Scheme.GmEtale`, `Scheme.kummerSequence` (big étale and fppf sites), `Pseudofunctor.IsGerbe`, `ValuationSubring.decompositionSubgroup`, `inertiaSubgroup`, `TauCeti.CoordTensor`, `asymptoticSpectrum` found at the pins; no Kummer class in `Sheaf.H` on the small étale site found | no statable headline is missing | none |

## Verified sound

- Read: 2231 lines of the README, 86 of `Suggested.lean` (0 declarations), both units under `additions/`
  with `additions.json`, the filed text (14 sections). Targets read: 42 numbered sections. Checks
  read and recomputed: 72 bullets, none false, none vacuous.
- Headline theorems (Summary): divisors and one-cycles (§§3.3, 3.4), one surface (§§2.1–2.3),
  Birch–Swinnerton-Dyer (§§5.2, 5.4), the surface statement (§9.1), the statement-file forms (§§10.3,
  10.5, 10.8). None is statable at the pins, for the reasons the module docstring gives; nothing is
  stated in their place, and nothing in the file is padding.
- Sibling and supplier citations: 151 opened (table above), 149 on main or at an open head, 2 this
  package's additions. Library names: 30 checked at the pins, all found
  (`ContinuousCohomology.tateShafarevich`, `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`,
  `AlgebraicGeometry.Scheme.ord`, `TauCeti.Place.degree`, `TauCeti.subsingleton_brauerGroup_of_finite`,
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor` among
  them).
- Ownership: TwistedBundlesAndHermitianPencils (open, earlier in the merge order) reaches Tate in
  codimension one from its strong property in its §5.3 and says that the predicate `(C_ℚ)` is this
  roadmap's; it defines none of the targets stated here. The three Downstream entries were checked at
  the heads of the five roadmaps they name. Ownership against the open pull requests was checked for the
  closest ones the overlap list names, not for all 451.
- Locators verified in the texts: 63 (OAI26TCD 22, MOR19 9, GS20 6, KAH23 6, OAI26lib 4, MIL88 4, MIL86 3,
  OAI26CC 3, AMB18 2, GEI21 2, TAT66 2, MIL75 1, CTS09 1, MILJV 1), all at the place cited; printed pages
  of MIL86, MIL88, TAT66, MIL75 and MILJV recomputed from the first page of each article.
- The dependency check printed `depcheck: 80 roadmaps, 313 edges, 0 problem(s)`. The section check printed
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds
  each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)`
  and `sections: 0 finding(s) against b9dd876d85e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED
  (a roadmap new to main) block)`.
- Policy: no `lemma`, no `set_option`, no pull-request number, no machine path, no `gap:` token and no
  "must provide" line in the README, the Lean file or the units; the pull request changes only the
  package folder.
- The earlier repair's settled small correction on the form of the two citations of the added units
  (by layer and title on the Needs lines) is not raised again.
- Filed text: 14 sections compared; departures: R01

## Not verifiable

- KT03 (uncertified) and GAB83 (waived): cited by locator; the texts were not read, so the normalization
  of §5.3 (a) was checked against GS20, Conjecture 2.2, only.
- MIL86, Theorem 0.2, Proposition 0.3, Corollary 1.12, Theorem 1.14, Proposition 1.15, Lemmas 6.1 and
  6.2, Proposition 6.3 and Proposition 9.2; TAT66, Theorem 3.1; MIL75, Theorem 4.1: the scans' small
  capitals did not survive recognition and a search did not find the headings, so these eleven locators
  were not opened. No remark rests on them.
- No Lean was run (this pass may not), so that `Suggested.lean` elaborates was not checked here; it has
  no declaration.

## Questions for the author

- §10.7 derives (a) from the added (c), the theorem of Kato and Trihan read in the notions of §10.4,
  where the filed text (§12 of board issue 40539) gives (a) no route and names the collection's proof as
  the only one known. I found no clause of (1)–(9) false under one finite primary part, but could not
  read KT03. Is it intended that (a) is now proved without (R), so that (R) is a hypothesis of §10.7 (b)
  and §10.8 only through the filed wording?

## Copyright, licences and scope

Wording, arrangement and reuse were compared as the three lines say; R02 is the one passage that follows a
source.

Source independence: 16 passages compared with 6 sources (OAI26TCD, OAI26CC, OAI26lib, MOR19, GS20, MILJV); one route shared clause by clause with OAI26TCD (R02); the statements of §§7.3, 8.4 and 8.5 keep every clause of Theorems 2.7, 3.11 and 5.1, as transcriptions of named inputs must; largest share OAI26TCD, 26 of 115 locators; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, Layers 1–5 precede the joints and Layers 7 → 8 → 9 are forced by the Needs lines of §§8.2, 8.5 and 9.1.
Research link: Layers 1–5 are the reductions of de Jong and Morrow (2019), Ambrosi (2018) and Kahn (2023), the Artin–Tate and Brauer statements of Tate (1966) and Milne (1975, 1986, 1988), and the theorem of Kato and Trihan (2003) with Geisser and Suzuki (2020); Layers 6–10 state the inputs of OpenAI (2026); README, References, and the texts read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for §§9.1 and 10.3–10.8, carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math, unrefereed). Field: arithmetic geometry. Other headlines refereed: Compositio Math. 68 (1988) and Sém. Bourbaki 306 verified at Numdam; the remaining venues as the README gives them. No author matches the pull request's.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9 (arXiv v2): the source says a line through the divisor in its linear system gives a pencil, and writes the Picard group of the blow-up with one exceptional divisor; it should be noted that an ample divisor may be the only member of its system and that the base locus may be disconnected; affects the proof.

## For the human reviewers

- Licence: Layers 7–10 restate, in prose, the theorems of OAI26TCD and every definition of the two statement files of OAI26CC (openai/math; the filed text reports an Apache 2.0 licence with an unfilled copyright line). Whether that licence covers the manuscript is yours to read.
- The unit for JacobianChallenge (`additions/abelian-variety-in-jacobian.md`, line 19) cites the unrefereed OAI26TCD, Proposition 13.2, for a closed-immersion criterion, in a roadmap whose other sources are published.
- §10.6 states a resolution statement (R) in every dimension in positive characteristic as a named input; the README says (lines 1765–1769) that no document of the collection announces it and that the formal library supplies its own term.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3e4003fcfb88857291367766273fd352bca7dc9", "job": "RT-DivisorClassesOnSurfacesOverFiniteFields~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
