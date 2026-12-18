<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37966#issuecomment-7829780304 -->
Review (claude) of 4942634

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its folders): independent.

**Research link:** the four headlines are statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11-abc-roth-subspace-class-groups, where they carry its prime-defect bound; the README names Arakelov degrees and Frobenius prime-sum bounds on arithmetic Gaussian geometries as the planned uses. Rests on the README's consumers and on AAC26's files; no refereed paper is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for AAC26, the only source (GitHub repository, unrefereed, read in the cache), which carries all four headlines; two headlines are stated here under weaker hypotheses than the source's. Field: mathematics. No cited author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: I found no false, vacuous or unsupported statement, no upward or cyclic supply and no second owner of any of its objects. Every one of the 23 sections was set beside the source file it cites, every cited supplier section was opened where the supplier now stands, and every statement of the sampled sections and of the four headline theorems was recomputed on instances (table below). There are seven small corrections and two format notes, none blocking; the most useful are an unclear last sentence in 2.2(c), a route step in 3.5 that names more lattice words than the supplier gives, and two `*Needs:*` lines that omit sections their routes cite.

## C01 — The last sentence of 2.2(c) says that (g3) "may be checked over K", but the left side of (g3) lives in T, which has no K-matrices

An implementer cannot tell what is claimed for (g3). In 2.2(c) (line 180) T is a closed system over A only, so `lr(sat(Σ_i v_i·V_(α_i)))` is defined for matrices v over A and for no others; what the two identities before it give is that the family generated over A equals the family generated over K (this is (g1)), and that every K-column span `Σ_i v_i·U_i` is an A-column span (this concerns the right side of (g3) only). On the instance of the Check "Denominators", v = (1/2) over ℚ: the right side `rank((1/2)·W) = rank(W) = 1` makes sense, the left side `(1/2)·o` is not an operation of the ℚ system read over ℤ.

Smallest change: "So (g1) may be checked over K, and the ranks on the right of (g3) are ranks of K-column spans; (g3) itself is asked for matrices over A."

## C02 — Two `*Needs:*` lines omit sections that their statement or route cites

An implementer who reads only the `*Needs:*` line of 2.4 or 4.4 is sent to too few supplier sections.

- 2.4 (line 221) takes from LatticeSystemsWithRealScalingAndPlaces 2.4(a) that the levelwise join and meet of two L² filtrations are L² filtrations. At that roadmap's head, 2.4(a) says only that the integrable filtrations form a shift lattice; that its L² points are the L² filtrations is 2.4(b), and that L² points are closed under ⊓ and ⊔ is 1.5(a). Cite "2.4(a), (b) and 1.5(a) there" in the statement, add 1.5 to the `*Needs:*` line of 2.4 and to the list under "From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces".
- 4.4 (line 483) uses LatticeSystemsWithRealScalingAndPlaces 5.2(c) and 5.4(a) for the left-continuity step, and its `*Needs:*` line (line 486) lists neither. Add "LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4".

Both citations resolve and state what is used; only the lists are short.

## C03 — In the Checks of 2.1, "Here r(tV) = t·r(V), so (c) is an equality" draws the equality in (c) from a fact that does not give it

A reader looks for an argument from images to the truncation bound (c) and finds none. The equality in (c) does hold for the finite-length realisation, by direct computation: `trunc_φ[V′]` is E^ι on (−∞, −φ], V′ on (−φ, 0] and 0 after, so `rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len(E) = φ·rel(V, V′)`. The equality `r(tV) = t·r(V)` is the equality case of (R4), a different clause. Smallest change (line 162): "Here r(tV) = t·r(V), so (R4) is an equality, and so is (c): rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len(E)."

## C04 — Two of the five terms that the Conventions attribute to the source do not occur in the source files read

The Conventions (line 31) say that "closed system, pure subspace, saturated realisation, local data and prime defect are the source's". In the 473 files of AAC26 that I could search, which carry no prose (one docstring marker in all of them), the first, second and fifth correspond to identifiers of the source (a closed submodule system, a purity predicate, prime-defect axioms), but neither "saturated realisation" nor "local data" occurs, in any letter case: the structure cited for 2.1 (AAC26, SRI/ClosedSubPurePureData.lean line 22) and the one cited for 5.1 (SRI/Local.lean line 24) carry machine-made names. A reader who searches the source for the two terms finds nothing. Smallest change: "The terms closed system, pure subspace and prime defect are the source's; saturated realisation and local data are this roadmap's names for the structures of SRI/ClosedSubPurePureData.lean and SRI/Local.lean."

## C05 — The Check "Integrability is needed" of 1.3 fails for the empty index type

The Check (line 116) says that the constant family o^ι has no closed upper bound. For ι empty, o^ι = 0 is the only subspace, the constant family has the closed upper bound 0, and the integrand `lr(Y_β) − card ι·1_(β<0)` is 0, so the family is integrable and 1.3(b) holds with n(Y) = 0. The Check's own argument (`rel(shift_β(o^ι), o^ι) = β·card ι` is unbounded) needs card ι > 0. Smallest change: "For ι nonempty, the constant family o^ι has no closed upper bound".

## C06 — The third step of the route of 3.5 lists "integer images" among the values of lattice words, which the cited supplier section does not give

An implementer who follows the step literally needs `v·e(U)` to be the value of a lattice word for an arbitrary integer matrix v. RealisationOfMatrixRankFunctionals 2.2(c), the section cited (line 358), gives `e + e′`, `t·e + e″`, `e ∩ e′` and powers; a bare image `t·e` is a lattice word only for right-invertible t (2.2(b) there), and for v = (0) the image of a lattice is 0, not a lattice. What the step needs is of the form the supplier does give: `N_S(φ) = ind(S + scale_φ(o^ρ)) − ind(scale_φ(o^ρ))`, and `Σ_i v_i·V_t(x_(a_i), b_i) + scale_φ(o^ρ)` is `t·e + e″` with e the direct sum of the words `o ∩ V` and e″ the truncation. Smallest change: "o ∩ V, direct sums, and v·e + scale_φ(o^ρ) for an integer matrix v are values of lattice words at these families (RealisationOfMatrixRankFunctionals 2.2(c)), and N_S(φ) = ind(S + scale_φ(o^ρ)) + φ·card ρ".

## C07 — The source locators of 1.2 and 1.3 cover some of their parts only

A reader who opens the cited file for the remaining parts does not find them. AAC26, LSD/SubCarrier.lean, cited for all of 1.2 (line 90), has the lattice and its real-valued structure (lines 84–107: parts (a), (b)) and rank–nullity with the nonexpanding image map (lines 109–125: part (d)); it has neither the truncation identity (c) nor the action (e). AAC26, SRI/AlgebraMapIff.lean, cited for all of 1.3 (line 119), has the windows and the lattice of the family (lines 31–79 and 96–134: parts (a), (b)) and no statement of (c). Smallest change, in the form 1.1 and 2.2 already use: "(AAC26, LSD/SubCarrier.lean, for (a), (b) and (d).)" and "(AAC26, SRI/AlgebraMapIff.lean, for (a) and (b).)", each with the file that holds the remaining parts, or the words "this roadmap's" for them.

## N01 — In the route of 1.3(a) (line 102), `scale_(−max(a, c))(o^ι)` is `scale_(−c)(o^ι)`, since a ≤ c is assumed; the maximum can go.

## N02 — The Summary and the Scope section speak of "local systems", while Layer 5 defines "local data" and never a local system; one name for the quadruple (T, U, a, r) would let a reader match the headline "Local systems" to 5.1.

## Questions for the author

- none

## Verified sound

**Dependency check.** Its output on the design README:

    candidate: ArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionalsPartII (the intake inserts it when its design is accepted)
    depcheck: 41 roadmaps, 141 edges, 0 problem(s)

No UPWARD and no CYCLE line. The seven suppliers (ContinuousRankLatticesAndFiltrations and its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals and its Part II, EntropyProfilesAndGaussianModels and its Part II) are all earlier in the merge order; none is on the list of roadmaps never to cite. No `gap:` token and no "must provide" line occurs in the README. The five statements whose natural home is a supplier that is still a pull request (1.1, 1.2, 1.3, 2.4, 6.2) are each stated here in a section of its own with the sentence naming the roadmap and layer where it belongs (lines 61, 90, 119, 240, 659), as the rule for such suppliers asks; each uses only earlier sections of this roadmap and supplier sections.

**Principles.** No route-specific shortcut (Layers 1–2 are over every commutative ring; Layers 3–6 for every column functional below J with bounded defect, the source's prime functionals being instances); no re-planned roadmap; single direction of supply; no copied passage; no algorithm; no Lean file at this stage, hence no `sorry`'d data and no `set_option`. No machine path, pull-request number, date or process word in the README (searched).

**Sources (step 2).** The one source, AAC26, is a tree of Lean files without theorem numbers, so locators are file names. All 24 cited files are in the cache; I read the statements of every declaration in each and set them beside all 23 sections (the 15 sampled ones first). For the sampled sections:

| section | file(s) | what the file states | agrees? |
| --- | --- | --- | --- |
| 1.2 | LSD/SubCarrier.lean | lattice of pure subspaces with meet ∩ and join the saturation of the sum, modular and strictly monotone local rank, limits of monotone sequences, rank–nullity, nonexpanding image map (lines 84–125) | yes for (a), (b), (d); see C07 |
| 1.3 | SRI/AlgebraMapIff.lean | windows with log index `a·card ι + ∫_a^c lr`, and the least closed upper bound of a decreasing integrable family of pure subspaces with log index the integral (lines 31–134) | yes for (a), (b); see C07 |
| 2.2 | SRI/ClosedSubPurePureData.lean, LSD/EvalEvalBound.lean | existence from generators under dense generation, purity, a top generator and the rank condition for every integer matrix (lines 32–37; inputs lines 38–78 of the second file); M over ℚ, T over ℤ | yes; uniqueness and (c) are marked as the roadmap's |
| 2.3 | SRI/ClosedSubPurePureData.lean | equivariance from a densely generating set, mass 1, rank-preserving action (lines 132–145) | yes |
| 2.4 | SRI/InfMemTerm.lean | modularity of first moments, n(y ⊔ 0) = n + o, ind(n ∩ o), and the sum criterion with conclusion r(y_0 ⊔ y′_0) ⊆ (n ∩ o) + (n′ ∩ o) (lines 17–137) | yes; the source's hypothesis is the inequality m(y ⊔ y′) ≤ ind(n + n′), equivalent to the README's equality by 2.4(b) |
| 3.2 | SRI/NormIdentity.lean, SRI/SubmoduleSystemIdentity2.lean, SRI/SubUZero.lean | the formula for N of o ∩ scale_c(U x) (line 85), monotonicity in the dilation (line 70), purity and local rank of the limit (line 52), monotonicity in β, dilation law, value at zero (lines 57–68); hypotheses: closure conditions, column axioms, pair | yes |
| 3.3 | SRI/SubmoduleSystemIdentity2.lean | U(x) as least closed upper bound of the scaled steps (line 77), equivariance (line 91) | yes |
| 3.5 | SRI/SubmoduleSystemIdentity2.lean, SRI/CoordLeWithZero.lean | transport with c > 0, a zero index, hypothesis for unit-column matrices and all dilations, conclusion for every integer matrix and φ ≥ 0 (lines 110–117; log-index form lines 88–94) | yes |
| 4.1 | CLM/DetGtFromBlocks.lean, SRI/SubUZero.lean | reflection identity (line 26), defect bound from row allocations (line 190), functionals below J with the column axioms (SubUZero line 32) | yes |
| 4.2 | CLM/DetGtFromBlocks.lean, CLM/InrBoundEqStep.lean, CLM/LimConstAddLe.lean, CG/DistLePow.lean | J on two-column tests (line 146), the cube of disjoint copies (lines 96–175), the cube inequality (CG line 30), equality of the prime functional and J on two-column tests (InrBoundEqStep line 23) | yes; for prime functionals of a power-invariant model, as the README says |
| 4.3 | CLM/AevalEqRange.lean, SRI/IdealBound.lean | the integral of saturated local ranks equals J (AevalEqRange line 30); two-sided bounds (IdealBound lines 29–35) | yes |
| 4.5 | SRI/SubmoduleSystemIdentity.lean | equality of local ranks under block copies (line 80) | yes, at φ = 1, as the README says |
| 5.2 | SRI/Low.lean | a closed B above the scaled realised column filtration with rel(B, U[s]) = J − Δ_ℓ (line 98) | yes |
| 6.1 | SRI/Low.lean | one-step identity (line 31) and the chain inequality (line 52) | yes |
| 6.3 | SRI/MatrixLeENNReal.lean; SRI/HpurePure.lean, SRI/Low.lean, SRI/IntervalIntegralHanti.lean, SRI/Matrix.lean | existence of one row allocation with the stated column sums bounding the sum over all primes (lines 21–29); shares (IntervalIntegralHanti lines 59, 167, 189); compactness (Matrix lines 37–59) | yes |

The eight sections outside the sample (1.1, 2.1, 3.1, 3.4, 4.4, 5.1, 5.3, 6.2) were read in the same way and agree with FH/AppEqRel.lean, SRI/ClosedSubPurePureData.lean (lines 22–30, 73–103), SRI/CoordLeWithZero.lean and SRI/NormIdentity.lean, SRI/IdealBound.lean, CLM/AevalEqRange.lean (lines 55–128), SRI/Local.lean, SRI/SubmoduleSystemIdentity.lean (line 70) and SRI/IntervalIntegralHanti.lean (line 59). The author flagged no locator as unverified. The manifest records AAC26 once, with all 23 sections under `cited_for`.

**Adversarial pass (step 3).** Values are mine. "ℚ system" is the finite-length system of E = ℚ read over ℤ; "K² system" the finite-length system of E = K² with lines ℓ₁, ℓ₂; G(1, ϑ) = φ_N(ϑ) − ϑ·(1 − Φ(ϑ)).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: direction of scale | ℚ system, t = 1 | scale_1(o) = ℚ on (−∞, −1]; ind = −1; rel(o, scale_1 o) = 1 | agrees with LatticeSystemsWithRealScalingAndPlaces 3.2, 4.4 Checks | none |
| Conventions: G | d = 1, ϑ = 0, ±1; d = 0 | G(1, 0) = 0.39894; G(1, −1) = 0.24197 + 0.84134 = 1.08331; G(1, 1) = 0.08332; G(1, −1) − G(1, 1) = 1.0000 = ϑ; G(0, ϑ) = max(−ϑ, 0) | holds | none |
| 1.1(a)–(d) | 𝔽₂², f(0) = ℓ₁; [0, 1], R = {(q, min(2q, 1))}; 𝔽₂², ℓ₂ ↦ ℓ₁; R = {(0, 0)}; dual lattice | rd(ℓ₁, ℓ₂) = 2 > 1 = rd(0, ℓ₂); rd(f 0, f(1/4)) = 1/2 > 1/4; rd(f ℓ₂, f ℓ₃) = 2 ≤ 2, f(ℓ₁ ⊓ ℓ₂) = 0 ≠ ℓ₁; id and 0 both extend; −val(a ⊔ b) − val(a ⊓ b) = −val a − val b and (iii), (iv) exchange | every Check true and each tells a wrong variant apart; ⊔-preservation: val(f a ⊔ f b) = val a + val b − val(a ⊓ b) = val f(a ⊔ b) | none |
| 1.2(a) (headline) | K² system, ι = 1, two lines; ι = ∅ | lr = 1/2 each; join sat([ℓ₁] + [ℓ₂]) = o, lr 1; meet 0; 1 + 0 = 1/2 + 1/2; 𝒫(∅) = {0}, total rank 0 | holds | none |
| 1.2(c) | S = 0 ⊆ o; S = S′; φ = 0 | rel(o, scale_φ o) = φ = φ·(1 − 0); 0 = 0; rel(S′, o^ι) = 0 | holds | none |
| 1.2(d) | E = K, ι = 2, S = [K·(1, 0)], t = (1 1); S = o², same t, characteristic 2; scalar condition at ℓ, S = o, t = (ℓ) | 1 = 1 + 0; 2 = 1 + 1; N_(ℓ·o)(φ) = max(φ − 1, 0), sat(ℓ·o) = o, 1 = 1 + 0 | holds; saturation needed | none |
| 1.3(a), (b) | Y = o^ι up to c ∈ {2, −1, 0}, 0 after; K² system, Y = o up to 0, [ℓ₁] on (0, 1], 0 after; window a = −1, c = 1 of Y = o^ι up to 0; ι = ∅ | 2·card ι = ∫_0^2 card ι; −card ι = ∫_(−1)^0 (−card ι); 0 = 0; n(Y) = K² up to 0, ℓ₁ on (0, 1], ind 1/2 = ∫_0^1 1/2; N = o, ind 0 = −card ι + card ι; n = 0 | holds | C05 for the Check at ι = ∅ |
| 2.1 calculus | K² system: r(V) = [V]; lines ↦ [ℓ₀]; doubled field system | lr([ℓ]) = 1/2 = rank ℓ; r(ℓ₁ ∩ ℓ₂) = 0 ≠ [ℓ₀] = r ℓ₁ ∩ r ℓ₂; lr(r W) = 2 > 1 = lr(o); (c): rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len E | holds; (R3) excludes the non-exact realisation | C03 |
| 2.2 (headline) | field system of ℚ over ℤ, W ↦ o; v = (2 3), (0), the 2 × 1 column (1, 1); added index with V_b = 0; v/2 | lr(sat(2o + 3o)) = lr(o) = 1 = rank(W); 0 = 0; lr(diagonal) = 1 = rank(diagonal); lr(0) = 0 ≠ 1; (1/2)·W = W | holds; (g3) needed; rank formula: lr(sat p(X ∩ ker k)) = lr(sat [k; p]X) − lr(sat kX) recomputed by three uses of 1.2(d) | C01 |
| 2.3 | trivial group; K² system, h the swap of coordinates, V = K·(1, 0) | tautology; r(hV) = [K·(0, 1)] = a_h(r V) | holds | none |
| 2.4(a)–(c) | K² system, y = y′ = 1_(ℓ₁); non-exact realisation, y = shift_(−1/2)(1_(ℓ₁)), y′ = shift_(−1/2)(1_(ℓ₂)) | ind(n + n) = 1/2 = m(y ⊔ y); ind(n(y) + n(y′)) = 0 < 1/2 = m(y ⊔ y′), and r(ℓ₁ + ℓ₂) = o ⊄ (K² up to −1/2, ℓ₀ on (−1/2, 0]) | holds; the hypothesis is needed; ind((n ∩ o) + (n′ ∩ o)) = m((y ⊔ y′) ⊓ const_0) recomputed by modularity | C02 |
| 3.1 | x = zero; x against zero | c_f(zero, zero) = 2·max(−ϑ, 0) = 0 on ϑ ≥ 0; 4∫_0^∞ G(d, ϑ) dϑ = 2·E max(dZ, 0)² = d² | holds | none |
| 3.2(a)–(c) (headline) | ‖x‖ = 1, β = 0, φ = 1, t = 0, 2; x = zero, β = ±1; dilation | 0.68437; e²·(G(1, −e⁻²) − G(1, 0)) = 7.389·(0.47026 − 0.39894) = 0.527; limit 1/2 = P(Z ≥ 0); max(φ − β, 0) − max(−β, 0) = N of scale_β(o), resp. of o; V_t(D_ξ x, ξβ) = V_(t+log ξ)(x, β) | decreasing to the stated local rank; left derivative of G(0, ·) at 0 is −1 = −P(0 ≥ 0) | none |
| 3.3(a) | any x; zero | ind n = ∫ (P(‖x‖Z ≥ β) − 1_(β<0)) dβ = E(‖x‖Z) = 0 = f(Id((x), (0))); steps o up to 0 give n = o | holds | none |
| 3.4(b) | Id((zero), (β)); the grid sum with ψ = (K + 1)φ | β − φ ≤ β ≤ β; −(K + 1)φ·card ρ + Σ_(abs k ≤ K) N = Σ (N − φ·card ρ·1_(k<0)) − φ·card ρ | holds; route recomputed | none |
| 3.5 | zero family, S = o; x′ = D_c x under scale, c = 2 | N_o(cφ) = cφ = c·N_o(φ); A_(2b)(D_2 x) = A_b(x), N_S(2φ) = 2·N_S(φ) | holds | C06 (route) |
| 4.1(c), (d), (f) | (1 ℓ^k) with zero labels: ℓ = 2, k = 3; ℓ = 3, k = 2; (1 1) | defect 3 ≤ log 9/log 2 = 3.170; 2 ≤ log 10/log 3 = 2.096; log 2/log 3 = 0.631; ξJ − B ≤ f(D_ξ s) ≤ ξJ | holds; bounded per matrix only | none |
| 4.2 (headline) | x = x′; x′ = zero, ‖x‖ = 1, ϑ = 0; k = 1; scaling d = 1, k = 2 | max(ϑ, 0); 0.39894; 2d² ≤ 2d²; ∫_0^∞ 2G(2, u) du = 2 = 4·∫_0^∞ 2G(1, t) dt | holds; edges by context and move, diagonals k·d, limit k → ∞ then ξ → ∞ recomputed | none |
| 4.3(a) | Id((x), (β)); ρ = ∅ | E(‖x‖Z) + β = β = J; 0 = 0 | value is J, not f | none |
| 4.4 | v = (1), (0); f = Δ₂, v = (2) | P(‖x‖Z ≥ b) on both sides; 0 = 0; lr(2·A) = rel(A, o) = 0 ≠ P(‖x‖Z ≥ b), sat(scale_1 A) = A | holds; saturation needed | C02 (Needs) |
| 4.5 | trivial datum; φ = 0; zero family | tautology; 0 = 0; pow_c(zero) = zero = Σ zero | holds | none |
| 5.1 (headline) | f = Δ_ℓ and f = J; zero | ℓ^k·o = scale_k(o); q·o = o; r((F zero)_b) = o for b ≤ 0, 0 after = A_b(zero); (g1)–(g3) of 2.2 are EntropyProfilesAndGaussianModelsPartII 9.1, 3.2(b), 4.4 | holds | none |
| 5.2 | Δ₂ at (1 8), zero labels, shifts 0, 3 | U[s] = o + 8·scale_(−3)(o) = o, ind 0; B_s = shift_3(o), ind 3 = J(s); rel = 3 = J − Δ₂ | holds | none |
| 5.3 (headline) | comparable steps; x = x′, b ≤ b′ | r of the larger step on both sides; A_b(x) + A_(b′)(x) = A_b(x) | holds; hypothesis of 2.4(c) is f(s) = J(s) for a raised two-column test | none |
| 6.1 | n = 1, P_0 = 0, P_1 = o, V_0 = 0, B = scale_ϑ(o); n = 2 as in the Check; n = 0 | ϑ = rel(scale_ϑ o, scale_(2ϑ) o) = ϑ; ϑ ≤ ϑ; 0 ≤ rel(B, L) | holds; the inclusion A_(k−1) ⊆ P_(k−1) + scale_(kϑ)(V_(k−1)) + scale_((k+1)ϑ)(o^ρ) checked term by term | none |
| 6.2 | v = (1), y = const_0, c = β, g = 1_(a ≤ β) | sh = 1 = g(β − δ) | sharp | none |
| 6.3 (headline) | one row, u = 1/3, q = 12; u = 0; ρ = ∅; n = 0; v_i·W ⊆ S_i; S_n ≠ W^ρ | left: log 2·2·(2/3) + log 3·(2/3) = 0.92420 + 0.73241 = 1.65661 = (2/3)·log 12; right: 0.36620 + 0.27031 + 1.65661 = 2.29312; cap log 13 = 2.56495; log abs(q) = log abs(q); 0 = 0; 0 = 0; term 0; column sums add to less than card ρ | holds; S_n = W^ρ needed; shares by 6.2 with c = −nϑ, δ = 1 and c = −(i + 1)ϑ, δ ≤ ϑ recomputed | none |
| 6.3, classical analogue | [[2, 1], [1, 3]]; [[1, 1], [1, −1]] | (6/7)·log 6 = 1.5358; Σ η(w) = 0.8202; 2.3560 ≥ log 7 = 1.9459 ≥ log 5 = 1.6094; 0 < log 2 | true, and marked "not an instance" | none |

Context: Layer 3 carries CA(Q, f), the closure conditions and a closed realisation; 3.1 assumes only the one-sided bound, which f ≤ J and pair for J give, and 4.2 uses 3.1 only, so 4.2 does not rest on the pair hypothesis it proves. Vacuity: 2.3, 3.5, 6.2 and 2.4(c) each tie their free data to the construction by a hypothesis that fails on a named instance. Every existential used later (closed realisation, action, saturated realisation, local data) is unique where it is used, and the left side of 6.3(b) does not depend on the choice.

**Library declarations opened at the pins.** Mathlib: `uniformly_extend_spec` and `uniformly_extend_unique` (Mathlib/Topology/UniformSpace/UniformEmbedding.lean), `Real.negMulLog`, `Real.negMulLog_nonneg`, `Real.continuous_negMulLog` (Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean), `IsCompact.tendsto_subseq` (Mathlib/Topology/Sequences.lean), `IsCompact.exists_isMaxOn` (Mathlib/Topology/Order/Compact.lean), `ENNReal.tsum_eq_iSup_sum` (Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean), `padicValInt`, `padicValInt.mul` (Mathlib/NumberTheory/Padics/PadicVal/Basic.lean), `ProbabilityTheory.gaussianReal` (Mathlib/Probability/Distributions/Gaussian/Real.lean; variance 0 is the Dirac mass, which is the convention P(0·Z ≥ β) = 1_(β≤0)), `Antitone.intervalIntegrable`, `intervalIntegral.integral_comp_sub_right` (Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean), `MeasureTheory.intervalIntegral_tendsto_integral_Ioi` (Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean), `MeasureTheory.integral_tendsto_of_tendsto_of_monotone` (Mathlib/MeasureTheory/Integral/Bochner/Basic.lean), `Matrix.fromCols` (Mathlib/Data/Matrix/ColumnRowPartitioned.lean), `Matrix.permanent` (Mathlib/LinearAlgebra/Matrix/Permanent.lean), `OrderDual` (Mathlib/Order/OrderDual.lean). Tau Ceti: `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean, for a metric space with `IsCATZeroSpace`), `TauCeti.IsCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero.lean). All 20 exist where cited. The pinned Tau Ceti has no closed systems, purity predicate, saturated realisations or row allocations (searched by object), so the sentence under "From Tau Ceti" holds.

**Supplier citations (step 5).** Each was opened at the supplier's present text: the six open roadmaps at their heads, RealisationOfMatrixRankFunctionalsPartII in its accepted design on the board. Abbreviations: CRL = ContinuousRankLatticesAndFiltrations, CRL2 its Part II, LS = LatticeSystemsWithRealScalingAndPlaces, RM = RealisationOfMatrixRankFunctionals, RM2 its Part II, EP = EntropyProfilesAndGaussianModels, EP2 its Part II.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CRL 1.1, 1.2, 1.3 | yes | yes | axioms (i)–(iv); rd a metric, joint continuity 1.2(c); completeness 1.3(c) |
| 1.2 | LS 4.2, 4.3, 5.1–5.4, 8.1; 6.1 (Checks) | yes | yes | 5.3(c)–(e), 5.4(a)–(c), 5.1(a), (b), the splitting of 5.2 |
| 1.2 | CRL 1.1, 10.1 | yes | yes | axiom (iii) of 10.1 |
| 1.3 | LS 3.2, 4.3, 4.4, 5.3; 11.1, 11.2 (Check) | yes | yes | 3.2(a), (b); 4.3(b), (c); 4.4(a), (c); 5.3(b); 11.2(a) is the case ι = 1, Y = r ∘ s |
| 1.3 | CRL 1.3 | yes | yes | 1.3(b) directed joins |
| 2.1 | LS 5.3, 5.4; 6.1, 11.1 (Checks) | yes | yes | the non-exact realisation is the Check of 11.1 |
| 2.1 | CRL 10.1–10.3 | yes | yes | rank–nullity 10.2; Sub(ι) a continuous rank lattice 10.3 |
| 2.2 | CRL 9.4, 10.2 | yes | yes | normal form 9.4(a) with U_j ∈ 𝒰 ∪ {W} |
| 2.2 | RM 1.3, 2.3, 3.1 | yes | yes | rank formula 3.1; the Check "Denominators" is the second Check of 1.3 |
| 2.2 | LS 4.1, 5.3, 5.4 | yes | yes | (C1); 5.3(d); 5.4(b) |
| 2.3 | CRL 9.3, 12.1 | yes | yes | rank-preserving actions preserve rel |
| 2.3 | LS 8.1 | yes | yes | actions preserve purity, lr, sat and closed bounds |
| 2.4 | LS 2.4, 3.2, 11.1–11.3 | yes | yes, with 1.5(a) | see C02; 11.2(b), 11.3(a)–(c) |
| 2.4 | CRL 3.1, 4.3 | yes | yes | L² filtrations and marginals |
| 3.1 | LS 1.2, 1.4, 3.2, 3.4, 4.4 | yes | yes | distance formula 1.4; ρ decreasing 1.2(b); chain 4.4(d) |
| 3.1 | EP 5.3, 5.5, 8.1, 8.3, 8.6 | yes | yes | common chain with zero 5.3(d); d_I(x, zero) = ‖x‖ 5.5; diagonal bound 8.6 |
| 3.1 | EP2 6.4 | yes | yes | the four clauses of a closed realisation |
| 3.2 | LS 2.1, 2.2, 4.4, 5.1, 5.3 | yes | yes | geodesic point as least upper bound of shifted meets 2.1(a), 2.2(b); at τ = η/ξ, s = ξβ it gives the stated inclusion |
| 3.2 | EP 5.3, 5.5 | yes | yes | d_I(D_η x, D_ξ x) = abs(ξ − η)·‖x‖ |
| 3.2 | CRL 10.1 | yes | yes | axioms (ii), (iii) |
| 3.3 | LS 3.2, 8.1 | yes | yes | |
| 3.3 | EP 4.5 | yes | yes | g·D_ξ x = D_ξ(g·x) |
| 3.3 | RM2 6.4 | yes | yes | existence and uniqueness of the action under move and stability of Q |
| 3.4 | LS 4.1, 4.3, 5.2, 5.3 | yes | yes | |
| 3.4 | CRL 10.1 | yes | yes | |
| 3.4 | EP 8.1 | yes | yes | |
| 3.5 | RM2 2.2 | yes | yes | stated for all real c, b; used with c > 0, b = 0 |
| 3.5 | RM 2.2 | yes | yes for t·e + e″ | see C06 |
| 3.5 | LS 4.3 | yes | yes | |
| 3.5 | EP2 6.4 | yes | yes | |
| 4.1 | EP 8.1–8.5 | yes | yes | (star), Gibbs bound 8.2, scale, mono, raise |
| 4.1 | EP2 5.1, 6.4, 9.1, 11.4 | yes | yes | (normal) for all pairs is a clause of 11.4 |
| 4.1 | RM2 6.3 | yes | yes | |
| 4.2 | EP 4.7, 7.1, 7.3, 8.3, 8.4, 10.2 | yes | yes | copies as transports 4.7(a), (e); Pythagoras 7.3(b) at equal first moments |
| 4.2 | EP2 8.1, 9.1 | yes | yes | 8.1(a)–(d) |
| 4.2 | CRL2 5.1 | yes | yes | for every CAT(0) pseudometric space |
| 4.2 | LS 2.2, 3.4 | yes | yes | |
| 4.3 | LS 5.2, 5.4 | yes | yes | N_S(ψ)/ψ increases to the rate by convexity 5.2(a), (b) |
| 4.4 | EP 9.1, 9.2 | yes | yes | |
| 4.4 | EP2 8.1, 9.1 | yes | yes | representation; rank((F x)_b) = P(‖x‖Z ≥ b) |
| 4.5 | EP 4.6 | yes | yes | pow_c and sums commute with D_ξ and send zeros to zero |
| 4.5 | EP2 11.3, 11.4 | yes | yes | |
| 5.1 | EP2 6.5, 8.1, 8.5, 9.1 | yes | yes | 6.5(c); generation by steps up to closure is a clause of 9.1 |
| 5.1 | RM2 3.1, 6.3, 6.4, 7.2 | yes | yes | 7.2(b) |
| 5.2 | EP 9.1, 9.2 | yes | yes | |
| 5.2 | LS 3.2, 4.1 | yes | yes | |
| 5.3 | EP 9.2; EP2 8.1 | yes | yes | 8.1(e) |
| 5.3 | LS 4.3, 11.3; 11.4 (Check) | yes | yes | |
| 5.3 | CRL 10.1 | yes | yes | |
| 6.1 | LS 4.1, 4.4, 5.3 | yes | yes | |
| 6.1 | CRL 10.1 | yes | yes | axioms (iii), (iv) |
| 6.2 | EP 8.2, 9.1, 9.2 | yes | yes | |
| 6.2 | CRL 10.2 | yes | yes | |
| 6.3 | EP 8.2, 8.4, 9.1, 9.2 | yes | yes | |
| 6.3 | EP2 8.1 | yes | yes | |
| 6.3 | RM2 1.1 | yes | yes | |
| 6.3 | LS 4.3, 4.4 | yes | yes | |
| 6.3 | CRL 10.2 | yes | yes | |

No dependency is named only in prose: every "standard" step of a route is a cited section or a pinned declaration.

**Duplication and ownership (step 4).** Searched every roadmap on main and at the open heads, by object, for: asymptotic steps, saturated realisations, the prime defect bound, pure subspaces, the defect lattice, the chain inequality, nonexpanding extension. Results: LatticeSystemsWithRealScalingAndPlaces defines pure subspaces and leaves saturated realisations and local systems at primes to later roadmaps (its Scope, "Not here"); EntropyProfilesAndGaussianModelsPartII leaves "the integral structure of Gaussian geometries at primes" to this roadmap (its Scope), and its route 7.2 uses asymptotic steps and two-sided bounds for J without stating them as targets, which the README's "Boundaries with neighbours" records; RealisationOfMatrixRankFunctionalsPartII lists this roadmap as consumer of its 1.1, 2.2, 6.3, 6.4, 7.2. No statement of the README is stated by Mathlib, by Tau Ceti at the pin, by a roadmap on main or by an open roadmap. The overlap facts list no other open pull request changing this roadmap, no dropped id and no id defined only by an open revision.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII (no roadmap on main is close); the lattice of a decreasing family: LatticeSystemsWithRealScalingAndPlaces owns the one-coordinate form 11.2 for a realisation, this roadmap the form 1.3 in ι coordinates for families of pure subspaces, citing 11.2(a) as a Check; asymptotic steps: this roadmap (used, not stated, in EntropyProfilesAndGaussianModelsPartII 7.2); nothing else shared.

**Completeness (step 6).** Every one of the 23 sections has its hypotheses in the statement, a `*Needs:*` line, a source locator and Checks; every layer ends with Examples and Dependencies. All 63 Checks were evaluated; all are true (one at a degenerate index excepted, C05) and each tests something (negative controls in 1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 4.4, 6.3). The organisation is the roadmap's own: the layers are named by their mathematics, and the order 1 → 2 → 3 → 4 → 5 → 6 is forced (2.1 needs 1.2; 3.3 needs 1.3; 4.2 needs 3.1 and 4.3 needs 3.4, 3.5; 5.1 needs 2.2, 4.4; 6.3 needs 5.1, 5.2). Elaboration: not available (this lane does not elaborate); a design has no Lean file.

**Headline theorems (step 7).** From the Summary: (1) the continuous rank lattice of pure subspaces (1.2(a)); (2) existence and uniqueness of a saturated realisation from generators (2.2(a)); (3) local systems: two-column tests, asymptotic steps, the realisation of M and its equivariance and two-step additivity (4.2, 3.2, 5.1, 5.3); (4) the prime defect bound (6.3). Each is stated in the layers with the same hypotheses. None is statable against the pinned libraries alone: closed systems, finite-mass systems and column functionals are defined only in suppliers that are not in Tau Ceti; the package stage decides what its Lean file can carry.

- Downstream use: the prime defect bound 6.3(b) (taken from the Downstream consumers, ArakelovDegreesOnArithmeticGaussianGeometries), 8 clauses: normal represented model → 4.1 with EntropyProfilesAndGaussianModelsPartII 9.1, 5.1; local data at every prime → 5.1; step subspaces U_j → EntropyProfilesAndGaussianModelsPartII 9.1; the chain S_i in Sub_M(ρ) with column images → ContinuousRankLatticesAndFiltrations 9.2, 10.1; S_n = W^ρ → hypothesis; row allocations and E → EntropyProfilesAndGaussianModels 8.2; rel_ℓ and o_ℓ → 5.1 with LatticeSystemsWithRealScalingAndPlaces 3.1, 4.1; the sum over primes → Conventions, Mathlib `ENNReal.tsum_eq_iSup_sum`.
- Downstream use: a saturated realisation from generators over a ring of integers, 2.2(a) with 2.2(c) (FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 7 clauses: finite-mass system over L of mass 1 read over 𝓞_L → ContinuousRankLatticesAndFiltrations 10.1, LatticeSystemsWithRealScalingAndPlaces 4.5; closed system over 𝓞_L → LatticeSystemsWithRealScalingAndPlaces 4.1; pure, lr, sat → 4.2, 5.4 there; dense generated family → ContinuousRankLatticesAndFiltrations 9.4, 10.3, and 2.2(c); top generator → (g2); the rank condition → (g3) with RealisationOfMatrixRankFunctionals 1.3; the conclusion → 2.1.
- Downstream use: existence and uniqueness of local data, 5.1(a) (ArithmeticGaussianGeometriesPartII), 6 clauses: J-dominated f with bounded defect → 4.1; closed realisation → EntropyProfilesAndGaussianModelsPartII 6.4, unique by RealisationOfMatrixRankFunctionalsPartII 6.3; the action of 𝒢 → RealisationOfMatrixRankFunctionalsPartII 6.4; asymptotic steps → 3.2; the saturated realisation → 2.1, 2.2 with 4.4; isomorphisms of closed systems → RealisationOfMatrixRankFunctionalsPartII 3.1.

**Copyright (step 8).** Wording: the source is Lean code whose files carry no prose, so there is no sentence to share; I compared the README's statements of the 15 sampled sections and five further passages (the definition of 2.1, the route of 1.1(c), the route of 4.2, the Conventions on closed realisations, the statement of 6.2) with the declarations at their locators: each is a mathematical statement written in the roadmap's notation, with none of the source's identifiers. Arrangement: the source's folders are not the layers (files of its step-rank-integrals folder are cited in all six layers; Layer 1 draws on three folders, Layer 4 on three). Reuse: none (no table, figure or data taken over; no Lean file).

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its folders): independent.

Research link: the four headlines are statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11-abc-roth-subspace-class-groups, where they carry its prime-defect bound; the README names Arakelov degrees and Frobenius prime-sum bounds on arithmetic Gaussian geometries as the planned uses. Rests on the README's consumers and on AAC26's files; no refereed paper is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for AAC26, the only source (GitHub repository, unrefereed, read in the cache), which carries all four headlines; two headlines are stated here under weaker hypotheses than the source's. Field: mathematics. No cited author is the pull request's author.

## Not verifiable

- Elaboration: not available in this lane, and a design has no Lean file; no signature was checked.
- The correctness of the source's proofs: I compared statements and hypotheses, and recomputed the README's routes myself; I did not recheck the Lean proofs, and none of the cached files was compiled.
- Whether the repository of AAC26 has documentation outside the Lean files that uses the terms of C04: only the 473 cached files were searched.
- The planned consumers ArakelovDegreesOnArithmeticGaussianGeometries and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry are neither on main, nor open pull requests, nor packages I could read; the README says only that they are planned to use sections of this roadmap, and gives them no ownership. ArithmeticGaussianGeometriesPartII is a package on the board.
- Ownership against open pull requests was checked through the search over their heads and by reading the five closest roadmaps, not by reading all of them.

## Source issues

- none

## For the human reviewers

- **Licence.** The manifest records AAC26 as `licence_class = "author-page"`, Apache-2.0 by its `version_note`, fetched as raw files of a GitHub repository at commit 91ea0fd; I did not open the repository's licence or notice file (`packages/ArithmeticGaussianGeometries/sources.toml`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "49426342e752a761d3f06320c3c0f3d929543bba", "job": "REV-DESIGN-ArithmeticGaussianGeometries", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
