# Review of TwistedBundlesAndHermitianPencilsPartII (pull request #7915 at 77b9f38)
**Verdict:** accepted

**Summary.** Accepted with no findings. The head is the commit the previous review read, so that review had no finding to repair, and its four small corrections and two format notes are unrepaired and repeated below (C01–C04, N01–N02). A second full pass recomputed the statements (the identity and the solution behind 4.1(e), the digit lemma, the threshold of 2.1(b), the mark formula and the pencil of 3.2, the four supplier additions) and reread the sources and the cited supplier sections; nothing stated is false or unowned. Three small corrections are new (C05–C07): a false clause and a wrong merge order in the pull request's description, and two source paths that do not follow the README's own path rule. Seven small corrections and two format notes in all, none blocking. One licence question is left for the human reviewers.

## C01 — The sentence on values in Convention (i) holds only for points that induce the same map on residue fields

Not repaired (the head is unchanged). Read literally, the sentence in Convention (i) (line 66), "whether two values at points over the same point of X are equal, or distinct, does not depend on that choice", lets a reader compare values at two points with the same image, and there the comparison depends on the generator. Take X = Spec 𝔽₄ over 𝔽₂, L = 𝒪, s = ω, K = 𝔽₄, t the identity and t′ the Frobenius point. With the generator 1 the values are ω and ω², distinct; with the generator ω they are 1 and 1, equal.

Every later use (1.1(d)(v), 1.1(f), the corner values of 1.2) compares K-points over one K-point of the base, read after one generator there, and that is true. A sentence that says exactly that would do: "whether the values at K-points lying over one K-point s, read after one generator of s^*L, are equal or distinct does not depend on that generator".

## C02 — The route of 2.2(e) attributes the finiteness of p to StableReduction §2.5, which does not state it

Not repaired. At line 512 the route says p is finite "(StableReduction §2.5, in Tau Ceti as `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`)". StableReduction §2.5 on main covers tensor powers, global generation, relative ampleness and relative Proj; the word "finite" occurs there only in "finitely generated". The Scope paragraph of this README says the result is cited from Tau Ceti and "not added to StableReduction §2.5". The declaration exists at the pin (`TauCeti/AlgebraicGeometry/LineBundle/FinitePullback.lean`: a proper morphism along which a class pulls back to an ample one is finite), and it is on the *Needs:* line, so the step is owned. Writing "(Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`)" makes the sentence agree with the Scope paragraph.

## C03 — Two open pull requests add AlgebraicModuliForArithmeticGeometry §1.10, and two add SchemeAndStackFoundations §4.26

Still so at the open heads. This pull request adds AlgebraicModuliForArithmeticGeometry §1.10 (powers and composites of relatively very ample line bundles), and #7685 adds a different §1.10; it adds SchemeAndStackFoundations §4.26 (the embedding of a blow-up), and #7690 adds a different §4.26. The second to merge renumbers its addition and its citations.

## C04 — The pull request's summary calls the endpoint "a Fermat rather than a Hermitian surface", which the head contradicts

Not repaired. The summary block's paragraph on approach and generality says the roadmap "ends at a Fermat rather than a Hermitian surface". The Comparison of 4.1 (lines 860–864) says the endpoint is the Fermat surface of degree q + 1, the zero locus of the nondegenerate Hermitian form diag(1, −1, 1, −1); OAI26TCD Definition 8.1 (p. 40) defines a Hermitian surface as such a zero locus and notes the diagonal form. Text that matches the head: "ends at the diagonal (Fermat) model T^(q+1) = x^(q+1) − y^(q+1) + (−w)^(q+1) of a Hermitian surface, rather than the manuscript's affine model z^a − z = x^a·y − x·y^a".

## C05 — The description's Validation paragraph says that the diff outside the roadmap folder "has 0 path(s)", and the pull request changes three files outside the folder

The same description lists them two paragraphs earlier: the READMEs of AlgebraicModuliForArithmeticGeometry (15 added lines, §1.10), AlgebraicVectorBundles (60, §4.3) and SchemeAndStackFoundations (82, §§4.26–4.27). A reader who takes the Validation paragraph at its word expects a pull request confined to one folder. Text that is right: "outside the roadmap folder the diff changes only the three supplier READMEs named above, where it adds §1.10, §4.3 and §§4.26–4.27".

## C06 — The merge-order block says no open pull request must merge first, and the README's *Needs:* lines cite two roadmaps that exist only in open pull requests

The description says "The open pull requests that must merge first are in the merge order below", and the merge-order block below it says "No open pull request must merge before this one; this pull request (#7915) can merge as soon as it is approved". TwistedBundlesAndHermitianPencils (cited in the *Needs:* lines of 4.2 and 4.3, and in a supplier-contract subsection) is not on main: #7673 adds it. RankGapsOnThickCrosses (cited in the *Needs:* lines of 1.2, 3.1 and 4.2) is not on main either: #7685 adds it. Merged first, this README would cite two roadmaps main does not have. The block is generated; it should list #7673 and #7685 before this pull request.

## C07 — Two source paths do not follow the path rule of Convention (iv)

Convention (iv) says an OAI26lib locator names a file under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SurfaceDeformation` unless it begins with `FunctionFieldBSD/` or `Transcendence/`. Two locators then point at files that are not there. In the Locator of 3.2 (line 760), "SurfaceFlags/Over.lean (origin)": the file with `origin` is `FunctionFieldBSD/SurfaceFlags/Over.lean`, not under SurfaceDeformation. In Convention (iii) (line 112), "the class Spectral of SurfaceDeformation/Book.lean": by the rule this reads as SurfaceDeformation/SurfaceDeformation/Book.lean; the Locator of 1.1 has it right as "Book.lean". Writing "FunctionFieldBSD/SurfaceFlags/Over.lean" and "Book.lean" fixes both.

## N01 — In the added AlgebraicVectorBundles §4.3, the *Needs:* line has no blank line before it

Unchanged. In `TauCetiRoadmap/AlgebraicVectorBundles/README.md` the *Needs:* line follows the last line of the route for (c) directly, so it renders inside that paragraph. A blank line before it, inside the new unit, fixes this.

## N02 — The docstring of `exists_frobenius_factorization` uses the title of 4.1(d) for 4.1(f)

Unchanged. The docstring (`Suggested.lean` line 241) is headed "README 4.1(f), explicit parametrisation"; in the README that is the title of 4.1(d), and 4.1(f) is "the hypersurface form". It would read "README 4.1(f), the hypersurface form of 4.1(d)".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1(a), (e) cover | S = Spec k ⊔ Spec k with a 3-point source; d = 0, 1 | ranks 1 and 2: no degree; book 1 gives ∅; T + a₀ gives S with u = −a₀ | holds | none |
| 1.1(d)(iii) scaling | P = T² + a₁T + a₀, s = 0 | coefficient s^(d−i)a_i ∈ (L⊗M)^(d−i); P^(0) = T²; with s^i: 0·T² + 0·T + a₀ | holds | none |
| 1.1(f) local isomorphism | Y = X = k[T]/(T²), ν: T ↦ 0; d distinct values | one value 0 only; with d distinct values 1, u, …, u^(d−1) are independent in a d-dimensional fibre, so surjective | holds | none |
| 1.2 Checks | T² − y² − w²; T² − yw; 𝔽₃ at c_W | corners give T² − 1 twice; T² twice; T² + 1 takes 1, 2, 2 on 𝔽₃ | holds | none |
| 2.1(b) bound | general h, d > h(8h)²; ℙ², d = 65 | hm² − d < h(2m − 1); (a+b+c+e)² ≤ 4(hm² − d) < 8hm < m²; m = 9, 81 − 16 = 65, r = 4 < 9 | holds | none |
| 2.1(b) step | K = f^*H^(n+r) ⊗ A | (p^*K ⊗ E^(−n))² = K·K − 2n·0 + n²·(−1) = K·K − n² | holds | none |
| 2.2 Check, characteristic 2 | t² + xt + yw | partials (t, w, y, x): no common zero; value 1 at (0:0:0:1); B(P, ·) = x; D: t² = yw; corner t² = 0 | holds | none |
| 2.2(d) positioning | OAI26lib Position.lean (`Surface.position`, `position`) | same conjuncts; m ≤ 2^(m+1) ≤ p^(m+1) < p^(m+1) + 1 | holds | none |
| 2.2(f) | ℙ² ⊔ ℙ²; flat over a regular local ring of dimension 2 | two disjoint lines; a system of parameters stays regular, depth ≥ 2; Stacks 0FD9 hypotheses as written | holds | none |
| 2.3 projected sheet | spectral sheet U | charpoly of T on R[T]/(P) is P, ν = id; p_A⁻¹(V) dense and integral gives X_A reduced and irreducible | holds | none |
| 3.2(c) marks | general d, at τ_(b,i) and τ_(b,j) | z^(1−d)·z^(d−1)·∏_(j≠i)(a_(b,i) − a_(b,j)) × remaining pairs = δ; factor u − z·a_(b,i) = 0; degree (d−1) + 2d(d−1) − (d−1) | holds | none |
| 3.2(d) pencil | at φ = (1:0); d = 2 example | P = base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; W-factor 2μ_A + 2iμ_Z vanishes at (1 : i) | holds | none |
| 4.1(b), Checks | d = p, 0, 1 | F_p = (T − x + y + w)^p for p odd and p = 2; F_0 = 0 (elaborated); ∂F_d/∂X_i = ±d·X_i^(d−1) | holds | none |
| 4.1(e) identity | symbolic, c^q + c = −1 | (X+(c+1)b)^(q+1) − (X+cb)^(q+1) = X^q b + X b^q + (c^q + c + 1)b^(q+1); F = U^q a^q + U a^(q²) + W^q + W = v^q + v + DU | holds | none |
| 4.1(e) solution | D ≠ 0; D = 0 | r^q + r + D^q b′^q + Db′ − D^q b′^q − Db′ = 0; D ≠ 0: U = −(v^q + v)/D; D = 0: v^(q²) = v | holds | none |
| 4.1(f) in Lean | one tactic; abstract K with no k-structure | not closed by `rfl`, `simp`, `trivial`, `infer_instance`; k-structure on K comes from s∘F^e | holds, not padding | none |
| 4.2(a) | Spec ℝ, n = 2; ℙ² with 𝔸² | Br(ℝ)[2] = ℤ/2 ≠ 0, no factorisation; H²(ℙ², μ_n) = ℤ/n·c₁(O(1)) | holds | none |
| 4.2 Check, Frobenius twist | η = β∘γ with β any scheme morphism | residue field ≅ K; k is the largest algebraically closed subfield, so transcendence degree 2 is kept and the surface would be rational | holds | none |
| 4.2(d) in Lean | n = 0; one tactic | (0 : k) ≠ 0 is false, so n ≥ 1; not closed by one tactic | holds | none |
| 4.3(a) digit lemma | A = B = ℤ; A = ℤ²; t = 0 | y′ = D₀x − ℓ^t c′H has degree 0; D₀x = r(uy′) + ℓ^t(u′y′ + c′H); Σ i·v_i < ℓ²N values; t = 0: u = 0, u′ = 1 | holds | none |
| 4.3(b)–(c) | OAI26lib HermitianSpec.lean (`Sheet.Lattice`, `Hermitian`), Digits.lean (`lattice_digits`) | same quantifier order: m, L, c first, then t, ζ, α, r, digits | holds | none |
| Convention (i) values | X = Spec 𝔽₄, s = ω, t = id, t′ = Frobenius | generator 1: ω, ω²; generator ω: 1, 1 | false as literally read | C01 |
| 2.2 route, finiteness | StableReduction §2.5 on main | no finiteness statement; Tau Ceti lemma exists | misattributed | C02 |
| AVB §4.3(b) | e ↦ we | c_i ↦ w^(−(d−i))c_i, a_i = c_i e^(d−i) unchanged | holds | none |
| SSF §4.26 | 𝔸² at the origin; 𝔸¹, I = (t); 𝔾_m, I = (t − 1) | {xT₁ = yT₀}; b = id, E = ℙ⁰; t a nonconstant unit, units of k[s] constant | holds | none |
| SSF §4.27 | two planes; curve; s = xy | two lines; two points (depth 1); line pair connected; (b): normal connected gives integral, equidimensional, S₂ | holds | none |
| AMAG §1.10 | blow-up of ℙ² at a point | (H − E)² = 0; (2H − E)² = 4 − 1 = 3 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | main | yes | linear schemes |
| 1.1 | AlgebraicVectorBundles §4.2 | main | yes | relative Spec |
| 1.1 | AlgebraicVectorBundles §4.3 | added here | yes | (a)–(c) as the contract says |
| 1.2 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | flags, U_z, pullback |
| 1.2 | RankGapsOnThickCrosses §1.2 | #7685 head | yes | flag over π in degree d |
| 1.2 | StableReduction §2.5 | main | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | `amplePowersAndFixedTwists` |
| 2.1 | SchemeAndStackFoundations §0.3 | main | yes | `relativeProj_closedImmersion` |
| 2.1 | SchemeAndStackFoundations §4.11 | main | yes | blow-ups |
| 2.1 | SchemeAndStackFoundations §4.26 | added here | yes | id also added by #7690 (C03) |
| 2.1 | SchemeAndStackFoundations §5.9 | main | yes | χ formula of the pairing |
| 2.1 | StableReduction §4.1 | main | yes | blow-up projective |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.10 | added here | yes | id also added by #7685 (C03) |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | projection formula with degree |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main | yes | E² = −1, π^*D·E = 0 |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | `bertini_smoothness` |
| 2.2 | SchemeAndStackFoundations §4.27 | added here | yes | Stacks 0FD9 |
| 2.2 | ModularCurves §0.9 | main | yes | miracle flatness |
| 2.2 | StableReduction §2.5 | main | ampleness yes, finiteness no | C02 |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | degree d |
| 3.1 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | marks over U_z |
| 3.1 | RankGapsOnThickCrosses §1.2 | #7685 head | yes | split flags, panels |
| 4.1 | SchemeAndStackFoundations §0.9a | main | yes | certificate, case c = 1 |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | #7673 head | yes | exact sequence (a) |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | #7673 head | yes | ℓ-adic limit |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | #7673 head | yes | kernel of κ |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | #7673 head | yes | injectivity at η |
| 4.2 | RankGapsOnThickCrosses §1.1 | #7685 head | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §0.9 | main | yes | Check only |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | main | yes | universal homeomorphisms |
| 4.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | main | yes | absolute Frobenius is the identity |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | main | yes | homotopy invariance |
| 4.2 | SchemeAndStackFoundations §2.22 | main | yes | Br into H²(𝔾_m) |
| 4.2 | PurityForFlatCohomology §7.9 | main | yes | (b), through Part I §3.1 |
| 4.2 | PurityForFlatCohomology §8.10 | main | yes | through Part I §3.1 |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | #7673 head | yes | kernel of c₁ |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | #7673 head | yes | pairs, π, exact sequence |
| 4.3 | SchemeAndStackFoundations §3.3 | main | yes | degrees on curves |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | (i) |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main | yes | (b) |
| 4.3 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness |
| AVB §4.3 | AlgebraicVectorBundles §§4.1, 4.2 | main | yes | own sections |
| SSF §4.26 | StableReduction §4.1 | main | yes | Rees algebra |
| SSF §4.26 | SchemeAndStackFoundations §§0.3, 0.8, 4.11 | main | yes | étale coordinates in §0.8 |
| SSF §4.27 | SchemeAndStackFoundations §4.13 | main | yes | (S₂) |
| AMAG §1.10 | SchemeAndStackFoundations §0.3 | main | yes | Veronese |
| AMAG §1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | definition |

- Source locators checked: 148 declaration names in 58 OAI26lib files named by the Locator lines and Convention (iii), each found as a declaration in its file, no file containing `sorry` or `axiom`; this round `FunctionFieldBSD/PicardSchemes/Bertini.lean` (the instance `bertini`) was read too. Two paths are misnamed (C07). In OAI26TCD: Definitions 8.1 and 8.2, display (8.1), Proposition 8.3, Lemmas 8.4, 8.5 and 10.3, Remark 10.4 and Theorem 3.11, with their printed pages. In Stacks: Morphisms Lemma 38.7, Definition 39.1 and Lemma 44.7; Varieties Lemmas 0FD8 and 0FD9.
- Library declarations: all 60 Mathlib and Tau Ceti names in the README located at the pins; opened and read: `isFinite_of_isAmple_pullback`, `flat_of_locallyQuasiFinite_to_projectivePlane`, `classIntersectionNumber`, `IsProjective`. Tau Ceti has no spectral cover and no étale Kummer Chern class, as the module docstring says.
- Cross-roadmap citations resolved: 49, as in the table (34 on main, 11 at the heads of #7673 and #7685, 4 of sections this pull request adds); the comparison citations (K3Surfaces §0.2, EllipticSurfacesAndUniruledness §1.5, EndoscopicTransferAndUnitaryTraceComparison §3.8) opened as well.
- Automatic checks: all passed at this head. Re-run here: "depcheck: 79 roadmaps, 291 edges, 0 problem(s)"; "sections: 0 finding(s)", with RankGapsOnThickCrosses (#7685 at 2ce376f) and TwistedBundlesAndHermitianPencils (#7673 at 2c3f882) read at their heads.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, each "declaration uses sorry". The 19 elaborated types match the README statements; no binder is lost. A scratch copy with one tactic in place of each `sorry` fails on all four theorems; two sanity examples elaborate (F₀ = 0; no sheet of degree 1).
- Headlines: 2.1(b), 2.2(d), 4.1(f) and 4.2(d) are stated; the pencil, the Chern-class clauses and the lattice are named in the docstring as not statable, with the missing carriers.
- Filed text: 10 sections compared (§§7–16 of board issue 40708, with its conventions and closing paragraphs); departures: none. The filed additions to SchemeAndStackFoundations §§4.11 and 4.13 and to AlgebraicModuliForArithmeticGeometry §1.4 are carried as the end-of-layer sections §§4.26, 4.27 and §1.10; the filed StableReduction §2.5 addition is cited from Tau Ceti, which has it. The filed universe-0 statements stay as targets beside the general ones.
- Beyond the filed text: 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), (c), (d), the general-universe statements, the Lean targets and the AlgebraicVectorBundles §4.3 addition; all reviewed as above.

Downstream use: positioning 2.2(d), 7 clauses: k algebraically closed → Mathlib `IsAlgClosed`; surface → 2.1 (`IsSmoothProjectiveSurface`); all large d → ∃ d₀ ∀ d ≥ d₀; sheet U → 1.2 (`PlaneSheet`); f birational over k → 2.1 (`IsBirationalOver`); X_U, D_U smooth → Mathlib `Smooth` with `lineIdeal`; degree p^e + 1 → second clause of 2.2(d). Stated in Lean as `exists_planeSheet_birational`. The design of Part III cites this clause as written.

Downstream use: pencil 3.2(d), 6 clauses: spectral sheets → 1.2 with 1.1(c); base and places → 3.1(b); family → 3.1(c) (book 1.1(b), spectral cover through AlgebraicVectorBundles §4.3, gauge 3.1(a), marks on U_z per RankGapsOnThickCrosses §1.1); containment → 3.1(d); B = ℙ¹_k with (1:0), (0:1) → 3.2(d); panel flags → 3.1(e) with RankGapsOnThickCrosses §1.2. Not statable at the pins; the docstring says so.

Downstream use: endpoint 4.2(b) with 4.3(e), 8 clauses: k and q → Mathlib `CharP`, `IsAlgClosed`; sheet with book F_(q+1) → 4.1(a), (c) and 1.2; smoothness → 4.1(b) via SchemeAndStackFoundations §0.9a; root datum → Part I, Convention (iii); H² groups → Mathlib `Sheaf.H`, Tau Ceti `GmEtale`; c₁ → Part I §1.1; Br → SchemeAndStackFoundations §2.22; lattice → 4.3(b) with Part I §4.3 and Convention (i). The 𝔾_m clause is stated in Lean (4.2(d)).

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, DynamicalDegreesOfRationalMaps, LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII; nothing shared. Spectral covers over a general base: AlgebraicVectorBundles §4.3 (added here); the spectral curve over a curve of EndoscopicTransferAndUnitaryTraceComparison §3.8 is the special case and is cited as a comparison. Point-blow-up numbers: NeronModelsAndSemistableAbelianVarietiesPartII §4.0, cited. The digits of RankGapsOnThickCrossesPartII §9.4 are another notion.

Source independence: 10 passages compared with 4 sources (OAI26lib, OAI26TCD, StacksMorphisms, StacksVarieties); longest shared run 8 words, the hypotheses of Stacks 0FD9 in SchemeAndStackFoundations §4.27, which the mathematics forces; the manuscript comparisons share runs of at most 6. Largest share: OAI26lib, about 58 of 72 locators. Contents compared with OAI26lib's flat SurfaceDeformation file list: Layers 2, 3 and 4 each need only Layer 1 and group the files by mathematics. Independent.

Research link: the roadmap supplies the surface geometry (positioning, pencil, Fermat endpoint with H²(𝔾_m)[n] = 0) for the deformation argument toward the Tate conjecture for divisors over finite fields in OAI26TCD (OpenAI, 2026), §8 and Theorem 3.11; the endpoint makes explicit Shioda's 1974 unirationality of Fermat surfaces of degree p^ν + 1. Rests on the README and OAI26TCD §8.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics, personal-mathematics and importance tests. The positioning, the pencil, the endpoint and the lattice are carried by OAI26lib (openai/math: Position, Pencil, HermitianSurfaces/Chern, HermitianSpec). Field: algebraic geometry. No author match (OpenAI and the Stacks authors, against CBirkbeck). The lowest rung is Mathlib's finite flat morphisms.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `PlaneSheet` and `exists_planeSheet_birational` follow the shape of OAI26lib's `Sheet` (SurfaceDeformation/Sheet.lean) and `Surface.position` (Position.lean). That repository, openai/math, is under Apache-2.0 with the copyright line left blank. Names and binders differ.
