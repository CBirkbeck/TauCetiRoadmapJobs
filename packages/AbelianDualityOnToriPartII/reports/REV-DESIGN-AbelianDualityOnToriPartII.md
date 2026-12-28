<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48216#issuecomment-8137793543 -->
Review (claude) of 35aa02c

Verdict: accepted

**Source independence:** 13 passages compared with 5 sources (the routes of 0.11, 1.3, 2.5, 2.6, 3.7(a), 3.8 and 3.9 and the guide to Layer 3 with the formal library's files and module text; 3.10(a), (c), (d) with Milne; 3.10(f) with the manuscript; the route of the planned section with Tate; Suzuki by theorem headings only), none shared; largest share OAI26lib, cited in 11 of 12 sections; contents compared with its folder `CompactSupportDuality`: the sections follow the files' import order, which the needs force (1.1 → 1.2 → 2.4 → 2.6 → 3.7 → 3.8 → 3.9; only 1.3 and 2.5 are free), and Layer 0 and 3.12 are the roadmap's own: independent.

**Research link:** the sections state, for the torus over `𝔽_p`, the duality that Milne (2006, III, Theorems 8.2 and 9.4, Corollary 9.7) and Suzuki (2020, Theorem 3.1.3) prove by flat duality, and serve the Birch–Swinnerton-Dyer formula over function fields given one finite primary part of `Ш`; README 3.10 and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headline is carried only by the unrefereed Lean library of github.com/openai/math. Field: arithmetic geometry. No cited author (OpenAI; Milne; Suzuki, Nagoya Math. J. 240, 2020; Tate, Ann. Sci. ENS 1, 1968) is the pull request's author. Fit: 0.11 is statable on Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false statement, no missing hypothesis, no upward or cyclic supply and no departure from the filed text. Every statement I recomputed holds (0.11 in full, the Checks of Layers 1–3, the grid sign, the sign bookkeeping of the two characters), the sampled source locators are right, and every cited supplier clause exists and states what is used at the heads I read. There are five small corrections (the main ones: two supplier ids that two open additions number alike, and a duality theorem kept conditional on a class that Part I's design now proves) and five format notes, none blocking.

## C01 — The ids `SchemeAndStackFoundations §2.27` and `§2.28` are given by two different open additions that number their sections alike, so one of the two citations will be renumbered.

The README cites §2.27 for Godement cochains on the small étale site (the addition of RankGapsOnThickCrosses) and §2.28 for (RE) (the addition of DivisorClassesOnSurfacesOverFiniteFieldsPartIII). At the head of pull request 7685 of the roadmap repository, SchemeAndStackFoundations has `2.27 Godement cochains on the small étale site` and `2.28 Divisor sequences and Euler characteristics along nilpotent ideals`; at the head of pull request 8864 it has `2.27 Cohomology of henselian local rings with arbitrary coefficients` and `2.28 Torsion of cohomology above the non-torsion locus`; pull request 8268 uses 2.26 and 2.27 again. The second to merge renumbers its addition and its citations, so one of this README's two ids will name another section.

The needs line of 1.2 already cites the Godement section by layer and description, which survives the renumbering. Do the same wherever the bare id stands: the route of 1.2(b) (line 437), the Conventions on (RE) (line 98), the list of classes in 3.9 (line 926), the Dependencies of Layers 1 and 3 (lines 524 and 1056) and the contracts (lines 1109, 1226, 1235–1237): name the section by its title and the roadmap that adds it, with the id as an expectation.

## C02 — The duality theorem of 3.12(b), and the headline of the Summary, keep the top class as a hypothesis although Part I's design proves it, and call (RE) a class "of Part I".

A reader takes from the Summary (lines 28–32) and from 3.12(b) that the duality at the characteristic still rests on an open class. The sentence of the route, that (Top) and (RE) "enter through AbelianDualityOnTori 2.8(e), 3.11(c) and 3.12(c), which take them as classes" (line 1024), describes Part I before it had a design. At the head of Part I's design, §2.14 proves the top class, §3.11(e) gives a calibrated rich trace "with no further hypothesis", and §3.12(d) gives the step at `ℓ ≠ p` with none of its four classes; only §2.8(e) still takes (RE), and (RE) is the statement of the SchemeAndStackFoundations section on torsion above the non-torsion locus, not a class of Part I.

The smallest change: in 3.12(b) and its route cite AbelianDualityOnTori §§2.14, 3.11(e) and 3.12(d), state the theorem given (RE) alone (or with no class, citing the SchemeAndStackFoundations section for (RE)), keep the present form as the statement that follows from it, and write "the class (RE)" without "of Part I" in the Summary. The list of what is left to AbelianDualityOnTori (line 1088) then also names §2.14. The statement as written is true, so this does not block.

## C03 — The needs line of 0.11 carries the inputs of the second route, which exists only for `R = 𝔽_p`, so the ring-theoretic section is scheduled behind residue duality on affine curves.

0.11(a)–(d) are proved "on coefficients" for every commutative ring by the first route, which needs only the Laurent rings, the end maps and the identification of `π`. The needs line (lines 197–201) adds JacobianChallenge §B.2 and the planned SchemeAndStackFoundations section "for the second route", and the plan gives the target 0.11 the prerequisite `gap:completed-compact-cohomology-residue-duality`. An implementer of the acceptance test's core statement then waits for a section on completed cohomology with supports that the statement does not use; and "for the second route" is a remark inside a paragraph that is read as needs.

Would the author keep the comparison as its own clause, say 0.11(e): "over `𝔽_p`, (a), (b) and (d) are the case `X = ℙ¹`, `S = {0, ∞}`, `E = O`, `ω₀ = dT/T` of the planned section", carrying those two needs and the plan's `gap` prerequisite, and leave (a)–(d) with the first route's needs alone? The filed "Use here" paragraph is then still carried, and nothing else changes.

## C04 — In 3.10(c), Lemma 8.1 of Milne's Chapter III is cited with Theorem 8.2 for the perfect pairing, but it states something else.

Lemma 8.1 (MilneADT line 10367, printed p. 289) says that for a quasi-finite étale group scheme the flat and the étale cohomology with compact support agree; the pairing `H^r(U, N^D) × H^(3−r)_c(U, N) → ℚ/ℤ` is Theorem 8.2 alone (line 10382, p. 290). The filed text has the clause on Lemma 8.1 ("for quasi-finite étale `N` flat and étale `H_c` agree"); the README dropped it and left the lemma attached to the pairing. Restore the clause, or cite Theorem 8.2 alone for the pairing.

## C05 — The contract entry for AbelianDualityOnTori §3.12(c) omits the hypothesis that `D(U_p)` is finitely generated.

Part I states the step at `ℓ ≠ p` for a dual pair `(A, D, [B])` "with `D(U_p)` finitely generated"; the contract (line 1166) says "for a rich trace and a dual pair". The use in step (iii) of 3.9 has the hypothesis, so no statement is affected; add the four words to the contract so that it says what the supplier says.

## N01 — "Filed" in the body.

The Numbering paragraph of the Conventions ("Filed `§N` is the section with minor id `N`", "are new and continue the count") and the paragraph of 1.2 beginning "The filed text of this section also states" (line 424) refer to a text the reader does not have. Say what the numbering is (sections are numbered consecutively across layers, 0.11 and 3.12 after them) without the history.

## N02 — Family suppliers are named on the needs lines without section ids.

The needs lines say "the sections of … that the Dependencies of this layer list for this section". I tried the ids on the needs line of 0.11 (`NeronModelsAndHeights §1.1; CrystalsAndSyntomicWindowsPartII §1.2`) on a copy: the section check then reports both as citations of roadmaps that do not exist yet, so the device is forced today. When those roadmaps are in the roadmap repository, move the ids from the Dependencies paragraphs onto the needs lines. In the Dependencies of Layer 1 (line 520) write "the *Laurent examples* of CrystalsAndSyntomicWindowsPartII §1.2", since a bare `§1.2` reads as this roadmap's own.

## N03 — A choice of route in 3.12.

"(UV) by AbelianDualityAndLiftingPartII 1.2(e), whose route uses no class argument, or by AbelianDualityAndLiftingPartII 1.6" (line 1018): name one.

## N04 — The acceptance test names a statement the roadmap's own route does not use.

The Conventions (line 128) plan to state in Lean "the surjectivity of `π − 1` on `k[T, T⁻¹]` used in 1.3". In 1.3 it belongs to the formal library's route, recorded beside the roadmap's own, which cites SchemeAndStackFoundations §2.16. At the package stage it would read as a computation, not a headline; 0.11 alone is the natural content of the Lean file.

## N05 — A reference with no citation.

The References list Tate's Section 3, Theorems 2 and 3 with the Corollary (p. 155); the text cites only Section 4, Theorem 5 and its Corollary. Cite them where the planned section uses the residue theorem, or drop them from the list.

## Questions for the author

- In 2.4(b), "Under (Cart), `F(Y(s))` is the kernel of `u`": `u` is defined through the Euler derivation of a seed, so is the statement for every `s` with a seed (the formal library's `exact_u` takes a seed)? 3.8(d) uses it at the identity of `G_p`, which has one. I could not tell from the sentence which `s` are meant; the two readings agree where the roadmap uses it.
- 3.8(a) is T2 and its comparison of boundaries is the library's. I checked that the formal statement has no sign and the hypotheses the README gives, but I did not derive the sign independently of the library; did the author?

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.11(a) kernel | `w ∈ R[T, T⁻¹]`; `diff a = 0` | `ι_∞(w)[−i] = w[i]`, so `diff(ιw)(i) = w[i] − w[i] = 0`; conversely `a_0[i] = a_∞[−i]` vanishes for `i < ord a_0` and `i > −ord a_∞` | holds | none |
| 0.11(a) onto | arbitrary `f` | `i ≥ 0`: `f(i) − 0`; `i < 0`: `0 − (−f(i))` | `diff = f` | none |
| 0.11(b) | `z = T^j`; `a = (T⁻¹, 0)`, `z = T` | `(T^j a_0)[0] − (T^(−j) a_∞)[0] = a_0[−j] − a_∞[j]`; value `1 = diff a (−1)` | holds | none |
| 0.11(b) sign at `∞` | `R = ℤ`, `⟨ι(1), 1⟩` | `1 − 1 = 0`; without the sign `2` | sign needed | none |
| 0.11(c) | `i ∈ ℤ` | `(T^i a_0)[0] − (T^(−i) a_∞)[0] = diff a (−i)` | holds | none |
| 0.11(d) formula | general `a`; `a = (T⁻¹, 0)`, `z = T` | `a_0[pi] − a_∞[−pi] − diff a (i)`; `⟨C₁a, T⟩ = −1`, `diff a (−p) − diff a (−1) = 0 − 1` | holds | none |
| 0.11(d) image | `diff a (0) = 0`; `a = (1, 0)` | `b(p^k m′) = Σ_(j<k) diff a (p^j m′)` solves `b(pi) − b(i) = diff a (i)`, at `i = 0` it reads `0 = diff a (0)`; `(1, 0)` pairs to `1` with `1 ∈ ker(z^p − z)` | iff holds both ways | none |
| 0.11 `π` at both ends | basis `T` and `T⁻¹` of `𝔽_p((T))` | `c_0^p` is the part with exponents in `pℤ` for either basis, so `(πb)[j] = b[pj]` | same map | none |
| 1.1 seed values | `G_p`, identity | `π(T) = 0`, `π(T^p) = T`, `C₁(T^p) = T − T^p`, `dlog₁ T = 1` | holds | none |
| 1.1(d) non-locus | `Spec G_p[X]`; `Spec 𝔽_p` at `T = 1` | rank `p²` over `p`-th powers, a one-element basis gives `p`; over a perfect field `Σ c_i^p` is not unique | neither is a locus | none |
| 1.1(f) | a field `K`; doubled closed point over a discrete valuation ring | compatible families over `Spec K` are Galois-fixed elements (the automorphisms of `K^sep` are among the maps); two sections agreeing over `K` | criterion holds; separatedness needed | none |
| 1.1(f) injectivity | `r ↦ 0` in `O_y` | `r·O_y = 0`, `O_y` flat and nonzero over the domain `O_x`, so `r = 0` | holds | none |
| 1.2(a) Four | `G_p`; `G_p[x]/(x^p − x + 1)` | `(πb − b)[0] = 0`; `C₁(x^p) = x − x^p = 1` | exact on stalks only | none |
| 1.2(b) | `i ≥ 2`; `i = 1` | `H^(i−1)(ends) = 0 = H^i(U_p)`; `HC¹ = (L_p × L_p)/G_p ≅ 𝔽_p^ℤ` | holds | none |
| 1.2(d) value `1/p` | rich `tr` | `p·y = 0` puts `y` in the image of `δ_(E₂)`; `HC²(𝔾_a) = 0` puts it in the image of `δ_(E₁)`; tails onto | `f` injective | none |
| 1.2(d) source | `χ = f ∘ g` | `f(Σ z[j]·diff a (−j)) = f(Σ z[j]·g(T^j)) = f(g(z))` | holds | none |
| 1.3 and Layer 1 Example | `G_k`; `p = 2`, `c = T` | `ker C₁ = 𝔽_p = dlog₁(G_k^×)` (`dlog₁(cT^i) = i`); `b[0] = e^p`, `e − e^p = c[0]`; `C₁(T) = −T = T` | exact, `C₁` onto | none |
| 2.4 Check | `𝔾_m`, `J = id` and `J = 0` | `C = π − 1 = C₁`; `C(dlog₁ T) = π(1) = 1 ≠ 0` | consistent | none |
| 2.5 local identity | general `n` with `M = Lᵀ`; `z = w = 1`, `l = 0` | `z·π(w) − z^(p)·w + z^(p)·w − (Mz)·w = z·C(w)`; without the last term `1 ≠ 0` | holds | none |
| 2.6(b) (4) against (5) | `x = U.i z` | `C₁(dlog₁ a − z^(p)·u(y)) = −C₁(z^(p)·u(y)) = pc(U.i z)·u(y)` by 2.5 and `C(u y) = 0` | the two laws agree | none |
| 2.6(b) (5) | Cartier law, `δ^(p−1)P = P − (πP)^p` | `(πP)^p − P^p = (pc(x)·u(y))^p`, Frobenius injective | holds | none |
| 3.7(a) | the chase; the explicit grid over `ℤ` | `∂x_B = a(−x_A)`; all four squares and `t∘m = 0` checked on generators; `δ_L δ_bot(1) = [α]`, `δ_top δ_R(1) = [−α]` | sign `−1` | none |
| 3.7(c) | the five conditions | edge of the shuttle; `read∘W.i = dlog`; projection; `wild∘read = dot z∘l∘W.p`; `read∘shuttle = 0` | formula with `−` | none |
| 3.7(d) | `loomF`, `loomV` | (ends) from 2.6(b)(2) and (6); (defect) `pc(x)·u(y)` with `z = basePC x̃`, resp. `z = u y`, `l = pcLaw`; `C` at `(y, vup x)` is `B′` at `(F V x, y)` | both are looms | none |
| 3.8(c), (d) | the two characters | `−χ∘U.p = ψ∘basePC`, `cap = −ψ(basePC x̃) = χ(U.p x̃)`; `−χ = ψ∘u`, `cap = −ψ(u y) = χ(y)` | signs cancel | none |
| 3.8 lock criterion | general | `m′ = f m₀`; `(χ − d m₀)∘g = 0`; `χ − d m₀ = d m₁`, `f m₁ = 0` | criterion holds | none |
| 3.8 high degrees | `i = 3`, `i ≥ 4`; V-watch | `HC^(i−2)(𝔾_a^n) = HC^(i−1)(𝔾_a^n) = 0` for `i ≥ 4`; `vLift`, `U.p` injective on `HC^i`, `i ≥ 3`, onto on `HC²` | holds | none |
| 3.9 (ii) | composition of watches | `(B, B′, F_X, V_Y)` then `(B′, B, V_X, F_Y)` gives `(B, B, V_X∘F_X, V_Y∘F_Y) = (p, p)` | test at `p` | none |
| 3.9, 3.12 statements | against the formal text | nine classes at `p`, five more for the theorem; no finite generation in the test at `p`, finite generation in the assembly | as stated | none |
| 3.12(b) | against Part I's design | §2.14 proves (Top); §3.11(e), §3.12(d) take no class | true, weaker than available | C02 |
| Planned section (i) | `n ≫ 0`; the limit | `Γ(U, E) ∩ ⊕ m^nΛ = H⁰(E(−nD)) = 0`; `V/Γ → lim V/(Γ + V_n)` injective (`Γ` closed) and onto (correct `v_(n+1)` by elements of `Γ`, convergent) | holds | none |
| Planned section Checks | `ℙ¹`, `S = {∞}`; `k` countable | `t^(−1) dt = −du/u`, residue `−1`; `k^ℕ` uncountable, `K^h/k[t]` countable | hold | none |
| Second route of 0.11 | transpose on a full dual | the image of `φ^*` is the annihilator of `ker φ` (extend from `im φ`) | holds over a field | C03 |

## Verified sound

- **Principles.** No shortcut, no re-planned roadmap (the base is cited, never restated beyond recalls marked as such), no algorithm, no Lean file at this stage. One direction of supply: Part I's design names this part in prose and in its consumers only; none of its needs lines cites it.
- **Sources, the seeded sample.** 0.11, 1.1, 1.2, 1.3, 2.4, 2.5, 2.6, 3.7, 3.8 and 3.9 against fourteen of the formal library's files (`Law`, `Scalar`, `Residue`, `WildBr`, `Steps`, `Transpose`, `Shift`, `Whistle`, `Grid`, `Loom`, `Cotype`, `Wild`, `Watch`, `Duality`) at the commit of the references: albums, seeds, leads, loci and laws have the fields 1.1 gives them; the Four of 1.2(a) is built from four fields of the Cartier class; the library's (W_p) takes (QC) and the Cartier class and proves `C₁` onto the geometric torus; the six properties of the whistle and the definition of the shift are those of 2.6; the V-character and the V-watch take no restricted Verschiebung class and no dual pair, the F-watch takes both; `diff` is the coefficient of `T^i` at the first end minus that of `T^(−i)` at the second (OAI26lib line 20 of `Residue.lean`), `signal` is `tr` after the two connecting maps, `double_δ` has the sign and the five hypotheses of 3.7(a), `Loom.formula` has the minus sign, `cotype_formula` has none and the four hypotheses of 3.8(a), `short_pc` takes the Artin–Schreier class and `short_vector` none, `four_u` takes the Cartier and restricted Verschiebung classes and the dual pair `(Y, X, [B^t])`, and the instance takes nine classes for the test at `p` and five more (OAI26lib lines 110–111 and 138–139 of `Duality.lean`). 3.10: all twelve Milne locators (the running heads give printed page = file page − 8: Theorem III.5.1 on 267, Theorem 8.2 on 290, Corollary 9.7 on 298, II Proposition 5.1 on 197 with the vanishing for `r ≥ 3`, Theorem 5.2 on 199), the eleven Suzuki locators (pages 3, 40, 41, 61, 65, 67, 69, 72, 73), Section 13.2.1 of the manuscript on p. 64, and Tate's Theorem 5 (p. 158) with its Corollary (p. 159) and Theorems 2–3 (p. 155).
- **Suppliers resolved.** On main: SchemeAndStackFoundations §§2.6, 2.10 (`quasiCoherent_topology_comparison`), 2.16 (`curve_Gm_cohomology`, `H^q = 0` for `q ≥ 2`), 3.1, 3.3 and the heading "Layer 3: curves, divisors and Picard objects" (last unit 3.8); JacobianChallenge §B.2 (the trace as a sum of Tate's residues, `serreDuality_exists_trace`); AbelianSchemesAndArithmeticModuli §A0.3 (1). At the open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII: §1.2(a)–(c), on Mathlib's small étale site. At the heads of the family's designs on the board: every clause of AbelianDualityOnTori the README cites (1.1(d), 1.2(b), 1.3(c), (d), 1.4(b), 1.5(b), 2.6(a)–(d), 2.7(c), 2.8(b)–(e), 3.9(a)–(e), 3.10(c)–(e), 3.11(a)–(d), 3.12(c)); CrystalsAndSyntomicWindowsPartII 1.2(a), (b), (e), 2.4 with its clauses (1)–(10), 2.7, 2.8, 3.5(c) with the ten laws by name, 3.5(d), (e); CrystalsAndSyntomicWindows 1.1(f)(ii), 2.3(h), (i), 3.4; CrystalsAndSyntomicWindowsPartVI 1.1(e), (f); AbelianDualityAndLifting 1.1(a), (b), (g), 2.3, 2.4, 3.5(a)–(c′), 3.6(a)–(e); AbelianDualityAndLiftingPartII 1.2(b), (c), (e), 1.6; NeronModelsAndHeights 1.1(a) (end maps over every ring). Each states what is used.
- **Library names at the pins.** Tau Ceti: `TauCeti.LaurentSeries.residueForm` and `residueForm_single_right` (`RingTheory/LaurentSeries/CoefficientDuality.lean`; the form is the coefficient of `X⁻¹` of the product, as the contract says), `TauCeti.IsRegularLocalRing.isDomain` (`RingTheory/RegularLocalRing/Basic.lean`), `TauCeti.IsStrictlyHenselianLocalRing` (`RingTheory/Henselian/Strict.lean`), `LaurentPolynomial.instIsPrincipalIdealRing` (`Algebra/Polynomial/Laurent/PrincipalIdealRing.lean`), `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (`AlgebraicGeometry/Cohomology/Affine.lean`), `TauCeti.finsum_repartitionDualComponent_eq_zero`, `TauCeti.AlgebraicGeometry.residueTraceDualityHom`, `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`. Mathlib: `IsRegularLocalRing`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, `CategoryTheory.Sheaf.H`, `CategoryTheory.ShortComplex.ShortExact.δ` (`Algebra/Homology/HomologySequence.lean`), `CategoryTheory.Abelian.Pseudoelement`. Neither library has biextensions or universal vector extensions, as the Conventions say.
- **The planned addition.** Its supplier is on main, the layer exists, the statement is in the generality of a text on curves (any field, any nonempty finite `S`, any vector bundle), it is listed under its supplier as a section the package adds, the expected id 3.11 is free on main and at the three open heads I read (3.9 and 3.10 are taken there), and no roadmap on main or open, nor either library, states it (searched by object: completed cohomology with supports, `H¹_c(U, E)`, `E(−nD)`).
- **Duplication.** 0.11 is not in the libraries (Tau Ceti has the one-field residue form and its nondegeneracy, not the two-ended quotient); laws, the residue character, looms and watches appear in no other roadmap I read.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, RestrictionToSynchronizedIntervals; nothing shared (the sheaf of points and (RE) are DivisorClassesOnSurfacesOverFiniteFieldsPartIII's and cited; Godement cochains are RankGapsOnThickCrosses's addition and cited; see C01 for the ids).

- **Dependency check.**

      candidate: AbelianDualityOnToriPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
      depcheck: 179 roadmaps, 1069 edges, 0 problem(s)

- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
      sections: 0 finding(s) against 5502f2323b70 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Headlines.** Residue duality on the torus (0.11), the residue character (1.2(d), (e)), the test at `p` (3.12(a)) and the duality theorem (3.9, 3.12(b)); each is a section with its hypotheses. Only 0.11 is statable at the pins, as the Conventions say; there is no Lean file to elaborate at this stage, and this lane does not elaborate.

Downstream use: the instance of the duality class (3.9; the filed headline and what FunctionFieldLeadingTermsPartII plans to apply), 9 clauses: prime `p` → Mathlib; good compact frame of `𝔾_m` → AbelianDualityOnTori 1.1(d); trace and calibration → AbelianDualityOnTori 3.9(b) with `cup_n`, `endPair`, `ord_v` of its 1.1 and 1.5(a); commutative groups → AbelianDualityAndLifting 1.1(a); biextension and its flip → AbelianDualityAndLifting 3.6(a); dual pair → AbelianDualityAndLifting 1.1(b); `HC^i` → AbelianDualityOnTori 1.1(c); Splits and compatibility → AbelianDualityOnTori 2.6(b), 3.9(c); the fourteen classes → the owners listed in 3.9, each resolved above.

Downstream use: the test at `p` (3.12(a)), 5 clauses: rich trace → AbelianDualityOnTori 3.10(d); dual pair → as above; `cap(tr, B)` → AbelianDualityOnTori 3.10(c); Lock → AbelianDualityOnTori 2.6(c); torsion clause → `HC^i` as above.

Downstream use: duality of `HC¹(𝔾_a^m)` with `G_p^m` (1.2(e)), 4 clauses: `HC¹` of the vector group → 1.1(h) with CrystalsAndSyntomicWindowsPartVI 1.1(f); `signal` → 1.2(d); `dot z` → 1.2(e); the residue reading → 0.11(b).

Source independence: 13 passages compared with 5 sources (the routes of 0.11, 1.3, 2.5, 2.6, 3.7(a), 3.8 and 3.9 and the guide to Layer 3 with the formal library's files and module text; 3.10(a), (c), (d) with Milne; 3.10(f) with the manuscript; the route of the planned section with Tate; Suzuki by theorem headings only), none shared; largest share OAI26lib, cited in 11 of 12 sections; contents compared with its folder `CompactSupportDuality`: the sections follow the files' import order, which the needs force (1.1 → 1.2 → 2.4 → 2.6 → 3.7 → 3.8 → 3.9; only 1.3 and 2.5 are free), and Layer 0 and 3.12 are the roadmap's own: independent.

Research link: the sections state, for the torus over `𝔽_p`, the duality that Milne (2006, III, Theorems 8.2 and 9.4, Corollary 9.7) and Suzuki (2020, Theorem 3.1.3) prove by flat duality, and serve the Birch–Swinnerton-Dyer formula over function fields given one finite primary part of `Ш`; README 3.10 and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headline is carried only by the unrefereed Lean library of github.com/openai/math. Field: arithmetic geometry. No cited author (OpenAI; Milne; Suzuki, Nagoya Math. J. 240, 2020; Tate, Ann. Sci. ENS 1, 1968) is the pull request's author. Fit: 0.11 is statable on Mathlib.

Filed text: 10 sections compared, with the scope, notation, the Addition of §2 and the end goal; departures: none. The étale site is Mathlib's, the filed citation of "DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1–2" following that roadmap to its §1.2 as it is at its head (it has no site of its own and no bridge); the filed home "SchemeAndStackFoundations §3.3" of the Addition is the planned section at the end of the layer that holds §3.3; the filed (RE) citation follows the section to the id its package gives it; the statuses T1 and T2 are as filed in every section.

## Not verifiable

- Twelve of the twenty-six files of the formal library that the README names (`Gen`, `LawEt`, `PocketLaw`, `Column`, `High`, `Trace`, `Weave`, `Grids`, `Lock`, `Spec`, `EtaleCohomology/QC.lean`, the assembly file) were not read in this round: I stopped at the files that carry the sampled statements. 1.1(f)–(h), 1.2(e), the coordinate identities of 3.7(b), (d) and the fourteen closed terms of 3.9 were checked against the suppliers and by computation, not against these files.
- The published Nagoya numbering of Suzuki's article: only arXiv v4 was read, as the manifest says.
- Elaboration: not available in this lane, and a design has no Lean file.
- The search for other owners of a "grid lemma" or a "specialization criterion" among the open roadmaps returned only unrelated hits for those words; I did not read every hit.

## Source issues

- none

## For the human reviewers

- Scope: the headline (3.9) is carried by the Lean files under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of github.com/openai/math, machine-written and not refereed; I read decision 1 as covering that folder of the collection.
- Licence: the vocabulary (album, seed, lead, law, loom, watch) and the letters of the grid in 3.7(a) are those of that library, whose `lean/LICENSE` the manifest records as Apache-2.0 with an unfilled copyright line.
- Not tested: 12 of the 26 files of the source with the largest share were not read (list under Not verifiable).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "35aa02c94c72c996c6547b8a7d60b2b176bca4fc", "job": "REV-DESIGN-AbelianDualityOnToriPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
