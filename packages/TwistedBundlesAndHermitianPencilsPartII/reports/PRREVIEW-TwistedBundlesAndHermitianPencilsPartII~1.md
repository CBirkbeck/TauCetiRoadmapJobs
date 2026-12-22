# Review of TwistedBundlesAndHermitianPencilsPartII (pull request #7915 at 77b9f38)
**Verdict:** accepted

**Summary.** Accepted with no findings: the positioning, the pencil, the endpoint and lattice statements, the four `Suggested.lean` targets and the four supplier additions (AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.26–4.27, AlgebraicModuliForArithmeticGeometry §1.10) hold up under computation and against their sources, including the identity behind 4.1(e), the digit lemma, the threshold of 2.1(b) and Stacks 0FD9 against §4.27(a). There are four small corrections and two format notes, none blocking: an imprecise sentence in Convention (i), a misattribution to StableReduction §2.5, two supplier ids that other open pull requests also add, and one sentence of the pull request's summary. One licence question is left for the human reviewers.

## C01 — The sentence on values in Convention (i) holds only for points that induce the same map on residue fields

Read literally, the sentence lets a reader compare values at two different points of X with the same image, and there the comparison depends on the generator. The sentence in Convention (i) (line 66) says that "whether two values at points over the same point of X are equal, or distinct, does not depend on that choice". Take X = Spec 𝔽₄ over 𝔽₂, L = 𝒪, s = ω, K = 𝔽₄, t the identity and t′ the Frobenius point. With the generator 1 the values are ω and ω², which are distinct. With the generator ω of L at the point they are 1 and 1, which are equal.

Every later use (1.1(d)(v), 1.1(f), the corner values of 1.2) compares K-points over one K-point s of the base, read after one generator of s^*L, and that is true. Would you say exactly that? For example: "whether the values at K-points lying over one K-point s, read after one generator of s^*L, are equal or distinct does not depend on that generator".

## C02 — The route of 2.2(e) attributes the finiteness of p to StableReduction §2.5, which does not state it

At line 512 the route says that p is finite "(StableReduction §2.5, in Tau Ceti as `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`)". StableReduction §2.5 on main covers tensor powers, global generation, relative ampleness and relative Proj, and states no finiteness criterion. The Scope paragraph itself says this result is cited from Tau Ceti and "not added to StableReduction §2.5". Writing "(Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`)" makes the sentence match the Scope paragraph. The declaration exists at the pin (`TauCeti/AlgebraicGeometry/LineBundle/FinitePullback.lean`).

## C03 — Two open pull requests add AlgebraicModuliForArithmeticGeometry §1.10, and two add SchemeAndStackFoundations §4.26

This pull request adds AlgebraicModuliForArithmeticGeometry §1.10 (powers and composites of relatively very ample line bundles). The revision of that roadmap in #7685 adds a different §1.10 (detection of cohomology on thickenings). This pull request also adds SchemeAndStackFoundations §4.26 (the embedding of a blow-up), and #7690 adds a different §4.26 (ideal sheaves monomial along a strict normal crossings support). Whichever pull request merges second renumbers its addition and its citations.

## C04 — The pull request's summary calls the endpoint "a Fermat rather than a Hermitian surface", which the head contradicts

The summary block, in its paragraph on approach and generality, says the roadmap "ends at a Fermat rather than a Hermitian surface". The Comparison of 4.1 (README lines 861–864) says that the endpoint is the Fermat surface of degree q + 1, the zero locus of the nondegenerate Hermitian form diag(1, −1, 1, −1). So the endpoint is a Hermitian surface in the sense of OAI26TCD Definition 8.1 (p. 40), and that definition notes that such a surface is isomorphic to the diagonal model. Text that matches the head: "ends at the diagonal (Fermat) model T^(q+1) = x^(q+1) − y^(q+1) + (−w)^(q+1) of a Hermitian surface, rather than the manuscript's affine model z^a − z = x^a·y − x·y^a".

## N01 — In the added AlgebraicVectorBundles §4.3, the *Needs:* line has no blank line before it

In `TauCetiRoadmap/AlgebraicVectorBundles/README.md` the *Needs:* line (line 760) follows the last line of the route directly, so it renders inside that paragraph. A blank line before it, inside the new unit, fixes this.

## N02 — The docstring of `exists_frobenius_factorization` uses the title of 4.1(d) for 4.1(f)

The docstring at `Suggested.lean` line 241 is headed "README 4.1(f), explicit parametrisation". In the README, "explicit parametrisation" is the title of 4.1(d), and 4.1(f) is "the hypersurface form". It would read "README 4.1(f), the hypersurface form of 4.1(d)".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1(a), (e) cover | S = Spec k ⊔ Spec k, three-point source; d = 0, 1 | ranks 1 and 2, so no degree; d = 0 gives the empty scheme; d = 1 is an isomorphism (Nakayama on the unit) | holds | none |
| 1.1(d)(iii) scaling | P = T² + a₁T + a₀, s = 0 | s^(d−i): P^(0) = T²; with s^i: 0·T² + 0·T + a₀, not monic | holds, Check correct | none |
| 1.1(d)(v), (f) local isomorphism | Y = X = k[T]/(T²), ν: T ↦ 0 | one k-point with value 0, so the 2 distinct values are absent; with distinct values the Vandermonde determinant ≠ 0 gives surjectivity on the fibre | holds | none |
| 1.2 sheet | T² − y² − w²; T² − yw; (x² : y² : w²) | corners give T² − 1, roots ±1, cone singular at (1:0:0:0); T² at both corners; D = {x² = 0} not reduced | Checks correct | none |
| 2.1(b) threshold | ℙ², H = O(1), h = 1, d = 65 | m = 9, 81 − 65 = 16 = 4², r = 4 < 9; A = p^*O(9) ⊗ E^(−4), A·A = 81 − 16 = 65 | holds | none |
| 2.1(b) bound | general h, d > h(8h)² | hm² − d < h(2m − 1); (a+b+c+e)² ≤ 4(hm² − d) < 8hm < m² as m > 8h | holds | none |
| 2.1 pairing normalisation | ℙ², O(1)·O(1) | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0 = 1; χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 = 1 | agree | none |
| 2.2 Check: characteristic 2 | quadric t² + xt + yw | partials (x, t, w, y) have no common zero; value 1 at (0:0:0:1); B(P, v) = x; D: t² = yw; corners t² = 0; with y first, t(t + x) | holds | none |
| 2.2(f) with SSF §4.27(a) | ℙ² ⊔ ℙ²; curve with an ample degree-2 section; Stacks 0FD9 hypotheses | two disjoint lines; two points; 0FD9 asks proper, ample, regular s, depth ≥ 2, connected, as written | holds | none |
| 2.2(d) positioning | the same statement in OAI26lib Position.lean (`Surface.position`, `position`) | same conjuncts: over k, isomorphism over a nonempty open, X_U and D_U smooth; d = p^(m+1) + 1 ≥ m | holds | none |
| 2.3 projected sheet | a spectral sheet U with book P | charpoly of T on R[T]/(P) is P, so A = U and ν = id; schematic dominance gives X_A reduced | holds | none |
| 3.1(c), 3.2(c) marks | d = 2, b = Y, i = 0 | at u = a_(Y,0): (a_Y0 − a_Y1)(a_Y1 − a_Y0)(a_W0 − a_W1)(a_W1 − a_W0) = δ; at u = a_(Y,1): 0; degree N^(2d(d−1)) | holds | none |
| 3.2(d) pencil | evaluation at φ = (1:0); ink example | P(φ) = base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; δ vanishes at (1:−1), (1:i); reordered list gives (1:1) | holds | none |
| 4.1(e) identity | symbolic in characteristic p | (X+(c+1)b)^(q+1) − (X+cb)^(q+1) = X^q b + X b^q + (c^q + c + 1)b^(q+1); F = U^q a^q + U a^(q²) + W^q + W = v^q + v + DU | holds | none |
| 4.1(e) solution | D ≠ 0 and D = 0 | D ≠ 0: b′ = v/D, U = −(v^q + v)/D matches; D = 0: v^q = −v gives v^(q²) = v, so v ∈ 𝔽_(q²) | holds | none |
| 4.1(b) degenerate degrees | d = p, 0, 1 | F_p = (T − x + y + w)^p; F_0 = 0 and F_d(0,0,0,1) = 1 for d ≥ 1 (both elaborated in Lean); F_1 is a plane | holds | none |
| 4.1(f) in Lean | try to factor through Spec K via an abstract embedding K ↪ k | γ restricted to k would have image K, which is not algebraically closed, so no shortcut | not trivial; holds | none |
| 4.2(a) Check | Spec ℝ, n = 2 | Br(ℝ) = ℤ/2 ≠ 0; ψ^* = id on H²(ℝ, ℤ/2) = ℤ/2 cannot factor through H²(Y) = 0 | holds | none |
| 4.2(b), (d) | Fermat surface of degree q + 1, n prime to p | unirational, so Br[ℓ] = 0 (f_*f^* = p^m on ℓ-torsion); (n : k) ≠ 0 excludes n = 0 | holds | none |
| 4.3(a) digit lemma | A = B = ℤ; A = ℤ² with j the first projection | m = 1, a₁ = 0, c = 1, x = ℓ^t y; Σ i·v_i ≡ r⁻¹x₂ (mod ℓ^t); bounded digits give at most Nℓ² residues | holds | none |
| 4.3(b) at ℓ = char k | t ≥ 1 and t = 0 | no root datum of order p^t (Part I, Convention (iii), needs n invertible); t = 0 gives ℤ/1 = 0 | Check correct | none |
| Convention (i) values | X = Spec 𝔽₄, L = O, s = ω, t = id, t′ = Frobenius | generator 1: ω and ω², distinct; generator ω: 1 and 1, equal | false as literally read | C01 |
| 2.2 route, finiteness | StableReduction §2.5 on main | covers powers, generation, relative ampleness, relative Proj; no finiteness; the Tau Ceti lemma exists | misattributed | C02 |
| AVB §4.3(b) gluing | e ↦ we | c_i ↦ w^(−(d−i))c_i, so a_i = c_i e^(d−i) is unchanged; a w^(−i) rescaling would not glue | holds | none |
| SSF §4.26 Checks | chart (u, t) ↦ (u, ut); I = (t) on 𝔸¹ | fibres over (0,0), (1,0), (0,1): line, point, empty; Rees algebra k[t][U], b = id, E = ℙ⁰ | holds | none |
| AMAG §1.10 Check | blow-up of ℙ² at a point | (H − E)² = 1 − 1 = 0; (2H − E)² = 4 − 1 = 3 | holds | none |
| `exists_birational_veryAmple_selfIntersection_eq` | σ empty; quantifier order | Proj of k with σ empty is ∅; ∃ d₀ ∀ d ≥ d₀ as in the README; no single tactic closes it | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | main | yes | linear schemes |
| 1.1 | AlgebraicVectorBundles §4.2 | main | yes | relative Spec |
| 1.1 | AlgebraicVectorBundles §4.3 | added here | yes | spectral covers, charpoly, local iso |
| 1.2 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | flags, U_z |
| 1.2 | RankGapsOnThickCrosses §1.2 | #7685 head | yes | flags over a base in degree d |
| 1.2 | StableReduction §2.5 | main | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | amplePowersAndFixedTwists |
| 2.1 | SchemeAndStackFoundations §0.3 | main | yes | relativeProj_closedImmersion |
| 2.1 | SchemeAndStackFoundations §4.11 | main | yes | blow-ups |
| 2.1 | SchemeAndStackFoundations §4.26 | added here | yes | id also added by #7690 (C03) |
| 2.1 | SchemeAndStackFoundations §5.9 | main | yes | χ formula of the pairing |
| 2.1 | StableReduction §4.1 | main | yes | blow-up projective, O(1) = I·O |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.10 | added here | yes | id also added by #7685 (C03) |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | projection formula with degree |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main | yes | E² = −1, π^*D·E = 0 |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | bertini_smoothness |
| 2.2 | SchemeAndStackFoundations §4.27 | added here | yes | Stacks 0FD9 |
| 2.2 | ModularCurves §0.9 | main | yes | miracle flatness, constancy of rank |
| 2.2 | StableReduction §2.5 | main | yes, except finiteness | C02 |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | degree d |
| 3.1 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | marks on U_z |
| 3.1 | RankGapsOnThickCrosses §1.2 | #7685 head | yes | split flags, panels |
| 4.1 | SchemeAndStackFoundations §0.9a | main | yes | certificate; geometric integrality for c < n |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | #7673 head | yes | Kummer at finite level |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | #7673 head | yes | finite generation (c) |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | #7673 head | yes | ker κ = S |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | #7673 head | yes | injectivity at η, smooth case |
| 4.2 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §0.9 | main | yes | Check only |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | main | yes | topological invariance |
| 4.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | main | yes | absolute Frobenius acts as identity |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | main | yes | cone proposition, 𝔸^m |
| 4.2 | SchemeAndStackFoundations §2.22 | main | yes | Br inside H²(𝔾_m) |
| 4.2 | PurityForFlatCohomology §7.9 | main | yes | (b) injectivity |
| 4.2 | PurityForFlatCohomology §8.10 | main | yes | image description |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | #7673 head | yes | kernel of c₁ |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | #7673 head | yes | pairs, π |
| 4.3 | SchemeAndStackFoundations §3.3 | main | yes | degrees on curves |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | Nakai–Moishezon (i) |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main | yes | (b) torsion |
| 4.3 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness |
| AVB §4.3 | AlgebraicVectorBundles §§4.1, 4.2 | main | yes | own sections |
| SSF §4.26 | StableReduction §4.1 | main | yes | Rees algebra, O(1) |
| SSF §4.26 | SchemeAndStackFoundations §§0.3, 0.8, 4.11 | main | yes | étale coordinates in §0.8 |
| SSF §4.27 | SchemeAndStackFoundations §4.13 | main | yes | (S₂) |
| AMAG §1.10 | SchemeAndStackFoundations §0.3 | main | yes | Veronese closed immersion |
| AMAG §1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | definition |

- Source locators checked: 40 OAI26lib file locators with every declaration they name, all found in the named files and none containing `sorry`. In OAI26TCD: Definitions 8.1 and 8.2, display (8.1), Proposition 8.3, Lemmas 8.4, 8.5 and 10.3, Remark 10.4 and Theorem 3.11, with their pages. In Stacks: Morphisms Lemma 38.7 (p. 85), Definition 39.1 (p. 86) and Lemma 44.7 (p. 103), and Varieties Lemmas 0FD8 and 0FD9.
- Library declarations opened at the pins: 9 Mathlib (FlatRank, LocalProperties/Invertible, FreeLocus `rankAtStalk_eq`, SchemeTheoreticallyDominant, SumFourSquares) and 18 Tau Ceti (Chow/SurfaceIntersection/Basic, Sites/Etale/MultiplicativeGroup, the Blowup files, LineBundle/FinitePullback, ProjectivePlane, Veronese, Segre, EffectiveCartierDivisor/AffineLine, TotalSpace/FunctorOfPoints, BaseIdeal/Basic, Blowup/Submodule/Projective).
- Cross-roadmap citations resolved: 50, as in the table; 12 comparison citations opened (K3Surfaces §0.2(i) and its Layer 0 Examples, EllipticSurfacesAndUniruledness §1.5, EndoscopicTransferAndUnitaryTraceComparison §3.8, Part I Conventions (i), (iii) and (vi)).
- Automatic checks: all passed at this head. Re-run here: the dependency check printed "depcheck: 79 roadmaps, 291 edges, 0 problem(s)". The section check printed "sections: 0 finding(s)", with RankGapsOnThickCrosses (#7685 at 2ce376f) and TwistedBundlesAndHermitianPencils (#7673 at 2c3f882) read at their heads.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the four `sorry` warnings. A scratch copy with `#check @name` for the main declarations matches the README's statements. Two sanity examples elaborate: F₀ = 0, and F_d(0,0,0,1) = 1 for d ≥ 1. No headline closes with one tactic; each is an existence statement of a deep result.
- Headlines: 2.1(b), 2.2(d), 4.1(f) and 4.2(d) are stated. The pencil and the Chern-class and lattice clauses are named in the docstring as not statable. Checked at the pin: Tau Ceti has no étale Kummer c₁ and no book or spectral-cover carrier.
- Filed text: 10 sections compared (§§7–16 of board issue 40708, with its conventions and closing paragraphs); departures: none. The filed additions to SchemeAndStackFoundations §§4.11 and 4.13 and to AlgebraicModuliForArithmeticGeometry §1.4 are carried as the new end-of-layer sections §§4.26, 4.27 and §1.10. The filed StableReduction §2.5 addition is cited from Tau Ceti, which already has it.
- Beyond the filed text: 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), (c) and (d), the general-universe statements, the Lean targets and the AlgebraicVectorBundles §4.3 addition. All were reviewed as above.

Downstream use: positioning 2.2(d), 7 clauses: k algebraically closed → Mathlib `IsAlgClosed`; surface → 2.1 (`IsSmoothProjectiveSurface`: Mathlib `IsIntegral`, `SmoothOfRelativeDimension`, Tau Ceti `IsProjective`); all large d → the ∃ d₀ ∀ d ≥ d₀ quantifier; sheet U → 1.2 (`PlaneSheet` on Mathlib `Proj` and `finrank`, Tau Ceti `zeroIdealSheaf` and `pullbackSections`); f birational over k → 2.1 `IsBirationalOver` (Mathlib `morphismRestrict`); X_U, D_U smooth → Mathlib `Smooth`, `IdealSheafData.subschemeι`; degree p^e + 1 → second clause of 2.2(d). Stated in Lean as `exists_planeSheet_birational`. Part III's design uses this clause as written.

Downstream use: pencil 3.2(d), 6 clauses: spectral sheets → 1.2 with 1.1(c); base and places → 3.1(b); family → 3.1(c) (book 1.1(b), spectral cover 1.1(d)(i) through AlgebraicVectorBundles §4.3, gauge 3.1(a), marks on U_z per RankGapsOnThickCrosses §1.1); containment → 3.1(d); B = ℙ¹_k with places (1:0), (0:1) → 3.2(d); panel flags → 3.1(e), RankGapsOnThickCrosses §1.2. Not statable at the pins (no book carrier); the docstring says so.

Downstream use: endpoint 4.2(b) with 4.3(e), 8 clauses: k and q → Mathlib `CharP`, `IsAlgClosed`; sheet with book F_(q+1) → 4.1(a), (c) and 1.2; smoothness → 4.1(b) via SchemeAndStackFoundations §0.9a; root datum → Part I, Convention (iii); H²(X, μ_n) and H²(X, 𝔾_m) → Part I, Convention (i) (Mathlib `Sheaf.H`, Tau Ceti `GmEtale`, `muEtale`); c₁ → Part I §1.1; Br → SchemeAndStackFoundations §2.22; lattice → 4.3(b) with Part I §4.3 for H²(X, D; ℤ/ℓ^t) and π, and Convention (i) for trivial along D. The 𝔾_m clause is stated in Lean (4.2(d)); the rest is named in the docstring.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, DynamicalDegreesOfRationalMaps, LogCalabiYauPairs and AlgebraicModuliForArithmeticGeometryPartII. Nothing is shared. The point-blow-up numbers are owned by NeronModelsAndSemistableAbelianVarietiesPartII §4.0 and cited. The digits of RankGapsOnThickCrossesPartII §9.4 are another notion. The only collisions are the ids of C03.

Source independence: 12 passages compared with 4 sources (OAI26lib, OAI26TCD, StacksMorphisms, StacksVarieties). The longest shared run is 8 words: the hypotheses of Stacks 0FD9 in SchemeAndStackFoundations §4.27, which the mathematics forces; the manuscript comparisons share runs of at most 6. Largest share: OAI26lib, about 45 of 67 locators. Contents compared with OAI26lib's flat SurfaceDeformation file list: the layers group its files by mathematics, in the order the Needs lines force. Independent.

Research link: the roadmap supplies the surface geometry (positioning, pencil, and the Fermat endpoint with H²(𝔾_m)[n] = 0) for the deformation argument toward the Tate conjecture for divisors over finite fields in OAI26TCD (OpenAI, 2026), §8 and Theorem 3.11. The endpoint makes explicit Shioda's 1974 unirationality of Fermat surfaces of degree p^ν + 1. This rests on the README and OAI26TCD §8.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics, personal-mathematics and importance tests. The positioning, the pencil, the endpoint and the lattice are carried by OAI26lib (openai/math: Position, Pencil, HermitianSurfaces/Chern, HermitianSpec). Field: algebraic geometry. No author match (OpenAI and the Stacks authors, against CBirkbeck). The lowest rung is Mathlib's finite flat morphisms.

## Not verifiable

- OAI26lib `FunctionFieldBSD/PicardSchemes/Bertini.lean` (the instance `bertini` named in Convention (iii)) is not in the worker's sources cache, so it was not opened.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `PlaneSheet` and `exists_planeSheet_birational` follow the shape of OAI26lib's `Sheet` (SurfaceDeformation/Sheet.lean) and `Surface.position` (Position.lean). That repository is openai/math, under Apache-2.0 with the copyright line left blank. The names and binders differ.
