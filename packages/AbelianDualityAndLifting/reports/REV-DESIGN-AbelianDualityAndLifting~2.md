<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48149#issuecomment-8137483222 -->
Review (claude) of d70d3be

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources, none shared; largest share OAI26lib, 69 of 77 locator groups (a module file counted once; the repair added none); contents compared with OAI26lib: independent. SGA7VII was not read (uncertified in the manifest); the passages of OAI26TCD were not re-read this round.

**Research link:** OpenAI (2026), OAI26TCD §13, uses polarizations, Poincaré biextensions and Frobenius/Verschiebung in its function-field arithmetic argument. The README serves the duality and extension inputs to that line of research; Proposition 13.2, Lemma 13.7 and §§13.3.1–13.4.1 substantiate the connection (README provenance section and the first round's reading of those pages).

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OAI26lib formal statements inspected here. The subject is algebraic geometry; its geometric background includes Grothendieck–Dieudonné, Publ. Math. IHÉS 32 (1967), verified from EGA4-4. The native group, scheme, tangent and cohomology carriers exist at the pins; research use is documented above.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three findings of the first round are repaired, and a full second pass over the seven sections, the eight planned supplier sections and the plan found no false statement, no unowned prerequisite and no departure from the filed text. Every library declaration the repair cites was opened at the pins and says what the design uses it for. There are four small corrections and three format notes, none blocking; the package stage applies them.

## The findings of round 1

- **F01 (the zero-group Check of the plan): repaired.** The plan's test of target 1.1 now reads "every biadditive pairing of S with H is 0 (P(0, y) = 0); an arbitrary pairing need not be (G = H = S = P^1_k: O(1) is a pairing of degree 1); (S, S, 0) is a dual pair". Recomputed: `Pic(ℙ¹ ×_(ℙ¹) ℙ¹) = ℤ`, `deg O(1) = 1 ≠ 0`; for biadditive `P`, `P = P(0, 0) = 2·P(0, 0)` gives `P = 0`. The README Check of §1.1 (lines 278–281) says the same. The other degenerate tests of the plan were re-read: "S empty: every pairing is 0" holds (`Pic ∅ = 0`).
- **F02 (proofs already owned): repaired.** §2.3 (lines 355–360) now reads "Seven are cited: (flat), (killed), (quasi-inverse), (positive degree), (rank), (residue degree) and (degree of a composite) are each the statement of the declaration or section named at it, which this section uses and does not prove again"; §2.4 (lines 473–475) cites (split) and (multiplication); §1.1 (a2) is cited; the ownership paragraph (lines 929–943) lists only the clauses kept. Each citation was opened (table of declarations below). Two leftovers of the same pattern are C02 and C04.
- **F03 (status of the last clause of (e)): repaired.** §1.1 (e), line 191: "this last clause is argued here and is not in the formal library"; Status, lines 254–258: "(a2) and (c)–(g) are proved in the collection's Lean development with no class argument, except the last clause of (e) … which is T1 by the route written there … and is not in the formal library". Confirmed in the source: OAI26lib, AbelianVarieties/PairAdj.lean, has `iff_pull`, `comp`, `killed`, `adj_n` (for a natural number), `base`, `Bi.Faithful.hom_ext`, `PairAdj.unique` and `Cart.Comm.natural_multiple` and imports only Slice and Kernel: no dual abelian scheme.

## C01 — The expected id §3.15 of the section planned for SchemeAndStackFoundations is not the next id of its Layer 3

A reader who looks for §3.14 in SchemeAndStackFoundations finds nothing, and the package stage is given an id its supplier will not take. On main, Layer 3 of SchemeAndStackFoundations ends with `### 3.8 Invariant differentials and the pullback of forms along Abel–Jacobi`; no heading or label `3.9` to `3.14` exists there, and the README of that roadmap cites none after a bare section sign. Two open revisions of that roadmap each add a `### 3.9` (one also `### 3.10`), so the id the unit finally takes depends on the order of the merges. The design writes §3.15 in the list of §1.1 (line 246), in the route of §1.1 (g) (line 225), in the ownership paragraph (line 942), in the supplier contracts (line 1211) and in the plan's entry `tangent-modules-group-scheme-over-base`. The other seven expected ids were checked against main and are the next free ones (A1.10 after A1.9, A2.11 and A2.12 after A2.10, A3.14 after A3.13, A7.10 after A7.9, ShimuraCompactifications 6.19 after 6.18, GroupSchemesOverABase 5.6 after 5.5).

The smallest change: write §3.9 as the expected id (the package gives the unit its final id and the citations follow it), or cite the section only by its layer and subject, as the Needs lines already do.

## C02 — The surjectivity criterion is listed both among the six clauses proved here and among the statements "already in the library, and cited rather than restated"

An implementer cannot tell whether (surjectivity criterion) of §2.3 is an obligation. §2.3 (lines 355–360) counts it among "the other six" to prove, and the ownership paragraph (line 933) owns "the two criteria for isogenies"; the paragraph "Already in the library" (lines 975–977) lists "the surjectivity criterion for isogenies". Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_of_surjective_of_dim_eq` (AbelianVariety/Isogeny/Dimension.lean) takes a surjective `f` and `A.dim = B.dim`; the clause here takes `dim A ≤ dim B`, and the route (lines 407–409) adds only that a surjection has `dim B ≤ dim A`. Say in one place which it is: for instance, that the equal-dimension form is the library's and the clause with the inequality follows from it in one step.

## C03 — §3.5 (d) is said to belong beside HodgeTateAndCanonicalSubgroups §0.27 and is stated here

The ownership paragraph (lines 942–943) says that the `n`-fold duality of Frobenius and Verschiebung "belongs beside HodgeTateAndCanonicalSubgroups §0.27 and is stated here". HodgeTateAndCanonicalSubgroups is on main, so a statement that belongs to it would be a planned section of it, like the other eight, and a statement of this roadmap needs no such sentence. Nothing is unowned either way: (d) is a target of §3.5 with a complete route (§0.27 for `n = 1`, composites and duals in the opposite order for the iterates). Would the author either plan it as a ninth section, at the end of the layer of §0.27, or drop the clause "belongs beside … §0.27" and keep (d) as this roadmap's own, as the filed text has it (an instance stated with its citation)?

## C04 — The field case of the last clause of §1.1 (e) is JacobianChallenge §E.4, which the section does not name

§1.1 (e) (lines 189–196) argues that, for Poincaré classes of abelian schemes over `S`, the dual homomorphism `f^∨` is the unique `g` adjoint to `f`. Over a field, JacobianChallenge §E.4 ("Duality API") constructs `f^∨ : B^∨ → A^∨` "characterized by the normalized-bundle isomorphism `(f × 1)^* P_B ≅ (1 × f^∨)^* P_A`", which is this clause for `S = Spec k`. The statement over a general base is this roadmap's and stays; a clause "over a field this is JacobianChallenge §E.4", with that section on the Needs line, would tell the reader what is new.

## N01 — "The filed form" and "the filed route" (lines 389, 392, 500, 638, 671) name the text the roadmap was made from, which a reader of the roadmap does not have; "the formal library's form" (it is the library's statement in each case) says the same.

## N02 — Layer 5 of GroupSchemesOverABase opens with the standing hypothesis "G is smooth, separated and of finite presentation over S, with connected fibres"; the section planned for it (line 1233) states its own hypotheses, and one clause saying that it does not take the layer's (connected fibres are not needed for `[n]` to be étale) would keep the unit from being read under them.

## N03 — In the supplier contracts (lines 1042–1043) `TauCeti.AlgebraicGeometry.LineBundleClass.pullback` is listed under LineBundle/Class.lean; it is declared in LineBundle/Functoriality.lean.

## Verified sound

The whole README (1295 lines), the plan (14 target entries in 7 sections, 40 tests, 8 planned supplier sections) and the manifest were read. Pins: Mathlib `9a422c5b432b`, Tau Ceti `f98bd9c3c208`; content main `6a8afe17b`. This is a design: there is no `Suggested.lean`, so no elaboration, no one-tactic probe and no `#check` run apply; elaboration: not available (this lane does not elaborate). The README presents no backticked name as its own declaration. No machine path, pull-request number, `set_option`, computational algorithm or "must provide" contract occurs in the README or the plan; every `gap:` prerequisite of the plan is declared by one of its eight `gaps` entries.

### Sources: the sampled sections

All seven sections were sampled. The formal library was read at commit `25d68c0` of its repository.

| Section | Read | Result |
|---|---|---|
| 1.1 | OAI26lib, AbelianVarieties/PairAdj.lean (structure `PairAdj`, `adj_n` with `n : ℕ`, `PairAdj.unique` from a faithful pairing); LieAlgebras/Tan.lean (`Tan` as the kernel of the dual-number reduction, `Module R`, the semilinear `tanMap`, `Tan.ext_local`, `lieTan` for local `R`, `tanPt` along a Cartesian arrow) | supports (e) without its last clause, and (g) clause by clause |
| 1.2 | InfinitesimalLifting/HopSpec.lean, classes `AVUpper` and `AVLower`: for a field `k`, `A` with `AbVar`, every point `x`, `h¹ ≤ rdim x` and `rdim x ≤ h¹` | as stated |
| 2.3 | AbelianVarieties/IsogenySpec.lean, class `IsogenyTheory`: fourteen fields `image`, `flat`, `finite`, `of_finite` (`B.dim ≤ A.dim`), `of_surjective` (`A.dim ≤ B.dim`), `dim`, `killed`, `quasiInv`, `degree_pos`, `finrank`, `residueDegree` (generic point), `degree_comp`, `etale_mul` and `of_fibers` (both locally Noetherian) | fourteen clauses, same hypotheses; the inequalities point as written |
| 2.4 | AbelianVarieties/DualSpec.lean: `PolarEquation`, `IsProductFamily`, class `DualTheory` with sixteen fields (`exists_dual` … `cube`, `mul` over a locally Noetherian `S`, `n : ℕ`) | sixteen clauses, same hypotheses; `diagonal` is `L + [−1]^*L` |
| 3.5 | AbelianVarieties/FrobSpec.lean (`FVAdjunction.fr`, `.versch`: locally Noetherian `S`, `IsBi`, Cartesian arrows along `S.iterateFrobenius p h n`); VerschSpec.lean (`Isogeny a.versch ∧ degree = (p ^ n) ^ A.dim`); RelativeFrobenius/Versch.lean (`fr_comp_versch`, `versch_comp_fr`; no uniqueness statement) | (a) without uniqueness, (b), (c) as filed; uniqueness correctly said to be absent |
| 3.6 | AbelianVarieties/ExtensionSpec.lean, class `ExtensionCriteria`: `divide` and `realize` over a commutative ring `k` with `Spec k` locally Noetherian, `DualPair A D B.pic`, `n ≠ 0`, rows of `B.flip`, `(y = 0 → c = 0)` | (e) as stated, with the direction of "only if" |
| 3.7 | AbelianVarieties/PairSpec.lean: `DualPair.base`; class `PairSpreadTheory.spread` (locally Noetherian `S`, prime `p = 0`, `IsBi`, a field point with `IsDual`; an open `U` and every `v : T → S` into it) | (a) as stated |

EGA4-4: Corollaire 17.9.5 (EGA4-4 line 3056: both morphisms locally of finite presentation, the source flat over `S`; isomorphism tested on fibres) and Corollaire 18.12.6 (line 7398: closed immersion ⇔ proper monomorphism) cover their uses in the planned §A1.10. Stacks, Tag 054F (Stacks line 269: a specialisation in a locally Noetherian scheme is realised by a discrete valuation ring). The four passages of OAI26TCD are cited in the provenance section only, were verified with their printed pages in round 1 and were not changed by the repair; they were not re-read.

### Library declarations opened at the pins

Tau Ceti (paths under `TauCeti/`): `GroupScheme.degree`, `degree_eq_finrank`, `degree_pos`, `finrank_hom_hom_left` (finite, flat, surjective `f`; every point of the target), `degree_comp` (`f` finite flat surjective, `g` finite flat), `IsogenyOfDegree` in AlgebraicGeometry/GroupScheme/Degree.lean; `GroupScheme.factorisationDual`, `comp_factorisationDual`, `factorisationDual_comp` (commutative group objects of `Over S`, `f` locally of finite presentation, constant degree `n`) in GroupScheme/Isogeny/FactorisationDual.lean; `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` in GroupScheme/KilledByRank.lean; `AbelianVariety.smooth`, `isCommMonObj`, `ofGeometricallyIntegral`, `dim` in AbelianVariety/Basic.lean; `AbelianVariety.flat_of_surjective` in AbelianVariety/FaithfullyFlat.lean; `isIsogeny_of_surjective_of_dim_eq` in AbelianVariety/Isogeny/Dimension.lean; `AbelianVariety.image`, `imageι`, `toImage`, `toImage_imageι` in AbelianVariety/Image.lean; `AbelianScheme.IsIsogeny`, `isIsogeny_iff_isFinite_and_surjective` in AbelianScheme/Isogeny.lean; `Smooth.geometricallyIntegral_of_section`; `finrank_tangentSpace_eq_dim`; `Scheme.Hom.flat_of_flat_pullback_fiberι`; `Scheme.iterateFrobenius`, `iterateFrobenius_pullback`, `Hom.iterateRelativeFrobenius`, `iterateRelativeFrobeniusCommGrpHom`, `relativeFrobeniusCommGrpHom`, `Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`; `EllipticCurveGeom.verschiebung`, `etale_mulBy_left_of_forall_intCast_ne_zero`; `tangentKer`, `derivationLinearEquivTangentKer`; `FunctorOfPoints.tangentSpace`; `LineBundleClass`, `LineBundleClass.pullback`, `.pairing`, `.ParallelogramLaw`; `GroupScheme.mumfordClass`; `Scheme.Modules.Cohomology`; `Scheme.Modules.frameTorsor`. Mathlib: `Scheme.Hom.finrank` (AlgebraicGeometry/Morphisms/FlatRank.lean), `IsFinite.of_isProper_of_locallyQuasiFinite` and `Scheme.Hom.isOpen_quasiFiniteAt` (ZariskisMainTheorem.lean), `descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`, `isCommMonObj_of_isProper_of_geometricallyIntegral`, `smooth_of_grpObj`, `CategoryTheory.Limits.isBilimitOfTotal`, `DualNumber`. All exist with the hypotheses the README gives them. By object, the pinned Tau Ceti has no biextension, no Verschiebung outside elliptic curves and Witt vectors, no isomorphism locus of a homomorphism of abelian schemes and no `h¹` of an abelian variety.

### Supplier sections resolved

On main: AbelianSchemesAndArithmeticModuli §§A0.1, A0.3 ((1) is the universal isomorphism `O_T → (π_T)_*O`), A1.1 (relative dimension locally constant), A1.2 ((1) zero-preserving maps to a separated group are homomorphisms, (2) commutativity), A1.5 (`[n]^*L`, `[2]^*L ≅ L³ ⊗ [−1]^*L`), A1.8 ((2) bijective restriction over a connected Dedekind base), A2.1 ((2) `Pic⁰` smooth proper of the relative dimension of `A`, any base), A2.2, A2.3 (the Mumford bundle is `(id × φ_L)^*P`; `φ_(O(0))(a) = O([−a] − [0])`), A2.10 (`Pic⁰` the kernel of `L ↦ φ_L`), A3.1 (with surjectiveHom_flat), A3.2 ((1) rank `|n|^(2g)`), A3.5 (the convention `F(v + x) = β([M])(x)·F(v)`), A4.4, A4.5a, A6.1 (degree of an isogeny `= [K(A) : K(B)]`), A6.3, A6.5, A6.16 (`NS` torsion-free), A7.2 (weight-`χ` functions are the sections of `c(χ)`); JacobianChallenge §§E.1, E.2, E.3, E.5, E.7; AlgebraicModuliForArithmeticGeometry §7.2 (`universal_functions`); SchemeAndStackFoundations §§0.9, 1.15, 2.9, 2.9a, 3.8, 4.1; GroupSchemesOverABase §4.9 (`exists_flat_closedImmersion_factorization`); ModularCurves §§0.2 (killed by the rank), 0.10; FunctorOfPoints §§4.4, 5.1; ShimuraCompactifications §6.18 (flat, finitely presented commutative `G`; `V` unique for smooth `G`); HodgeTateAndCanonicalSubgroups §0.27 (`V_A = (F_(A^∨))^∨`, both composites `[p]`, agreement with §6.18, `deg V = p^g`); EllipticSurfacesAndUniruledness §0.4. At the heads of the open pull requests that add them: DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2 ((b) quantifies over every `k`-scheme `T`; (c) (i)–(vii); (d)), 2.3, 2.4, 3.6 ((b): finite `f`, proper geometrically connected commutative groups); DivisorClassesOnSurfacesOverFiniteFields §§10.1 (the definition of projective through `Proj ℤ[x_i]`), 10.4, 10.6, 10.7; ResolutionInPositiveCharacteristic §8.1. Each states what the design uses.

The eight planned sections: each supplier is on main under `TauCetiRoadmap/`; each statement is in the supplier's generality (abelian schemes over any scheme, smooth commutative group schemes over any scheme, group schemes over a base) and belongs to the layer named; none is stated already in a roadmap on main, in Mathlib or in Tau Ceti (searched by object: "biextension" on main occurs only as identities of Poincaré and Mumford bundles; no isomorphism locus, no iterated Verschiebung, no étaleness of `[n]` beyond abelian schemes and elliptic curves, no tangent module over a base beyond the affine Hopf case and the field case of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1); each is listed under its supplier as a section the roadmap adds. C01 and N02 concern two of the entries.

### Adversarial pass

`E` is an elliptic curve with origin `0`; `P` the Poincaré class of `E × E` under `a ↦ O([−a] − [0])`.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| plan test `zeroGroup` (F01) | `G = H = S = ℙ¹_k`, `P = O(1)`; biadditive `P` | `deg 1 ≠ 0`; `P = 2P ⇒ P = 0` | true as repaired |
| 1.1 (e), kernels | `f = g = [2]`, `j : E[2] → E` | `([2] × j)^*P = (1 × [2]j)^*P = (1 × 0)^*P = P(x, 0) = 0` | true |
| 1.1 (e), last clause | `f = [2]` | both sides `2P`; second adjoint `g′`: `P(x, g y) = P(x, g′ y)` for the universal `x`, faithfulness gives `g = g′` | true; status as filed |
| 1.1 (f), faithfulness | `X = A × T`, `x = pr₁`, `t = pr₂` | same row gives `(1 × y)^*P = (1 × z)^*P` in `Pic(A × T)`, so `y = z` by uniqueness of the classifying map | true |
| 1.1 (g), locality | `a, b : Spec R[ε] → G` equal over every `R_𝔭[ε]` | equaliser closed (`G` separated) with ideal `I`, `I_𝔭 = 0` for all `𝔭`, so `I = 0` | true; uses separatedness of the Conventions |
| 1.1 (g), scalars | `𝔾_m`, `b = 2, 3`, `a = 2`; `μ_p` over `𝔽_p` | `(1 + 2ε)(1 + 3ε) = 1 + 5ε`; `a·(1 + 3ε) = 1 + 6ε`; `(1 + bε)^p = 1` so `Tan = R` | Checks true |
| 1.2 | `Spec k`, `E`, `E₁ × E₂`; `E × α_p`; `𝔾_a` | `(h¹, rdim) = (0,0), (1,1), (2,2)`; `1·p + 1·0 = p > 1`; `0 < 1` | true; both controls separate |
| 2.3 (rank), cited | `ℤ/4 → ℤ/2` over `k`; `F` on `E` | rank `2` at both points of the target; `p` at every point | covered by `finrank_hom_hom_left` over the one-point base |
| 2.3 (quasi-inverse), cited | `F : E → E^(p)`; `[2]`; `id` on `Spec k` | `n = p, 4, 1`; composites `[p], [4], [1]` | covered; `n = 1` impossible for `F` |
| 2.3 (degree of a composite), cited | `[2]` then `[3]` | `36 = 4 · 9` | covered (`f` surjective, as the declaration asks) |
| 2.3 criteria | `E → E²`, `x ↦ (x, 0)`; `pr : E² → E` | finite, `dim B = 2 > 1`; surjective, `dim A = 2 > 1`; neither an isogeny | inequalities as in the source |
| 2.3 (image) | `E → E × 𝔾_a`, `x ↦ (x, 0)` | `C = E`, `q = id`, `i` a closed immersion; `C` reduced, connected, proper, smooth | a target that is not an abelian variety is covered |
| 2.4 (polar), sign | `L = O(0)`, `a` of order 3 | `φ(a) = t_a^*O(0) − O(0) = O([−a] − [0]) ≠ O([a] − [0])` | Check true |
| 2.4 (diagonal) | `x = y = id`; `L = O([a])`, `2a ≠ 0` | `[2]^*L − 2L = (3L + [−1]^*L) − 2L = L + [−1]^*L`; degree `4 − 2 = 2`; differs from `2L` by `[−a] − [a] ≁ 0` | true |
| 2.4 (cube) | cube for `(x, y, −y)` | `x^*L − (x+y)^*L − (x−y)^*L − 0 + x^*L + y^*L + (−y)^*L = 0` | the clause; at `x = y = id` it is `[2]^*L = 3L + [−1]^*L`, not `4L` |
| 2.4 (torsion) | `L = O([t] − [0])`, `2t = 0` | `row(2y) = 2L = 0 = row(0)`, injective rows give `2y = 0`; `y = t` (`−t = t`) | true |
| 2.4 (multiplication), cited | `S = Spec k ⊔ Spec k`, `A = E ⊔ Spec k`, `n = 2` | ranks `4` and `1` on the two loci | the splitting by relative dimension is needed and given |
| 2.4 (comparison) | `(1 × c)^*𝒫 − P` for the classifying `c` | pulled back from `D`; on `0 × D` both vanish (`P(0, y) = 0`) | `P` is the Poincaré class in `Pic(A ×_S D)`, not only modulo `Pic D` |
| 3.5 (a) | `𝔾_m`, `𝔾_a`, `α_p`, `n = 0` | `F = x^p`, `V = 1`; `V = 0`; `F = 0 = [p]` so every `V` works; `F₀ = V₀ = 1` | Checks true; smoothness needed for uniqueness |
| 3.5 (b′) | pull back along `1 × F_d` | left `(1 × [pⁿ])^*P = pⁿP`; right `((a F_a) × (d F_d))^*P = (Frobⁿ)^*P = pⁿP`; difference a character on `A × ker F_d`, a unit pulled back from `ker F_d`, `1` on `0 × ker F_d` | true over every base with `p = 0` |
| 3.5 (c′), (d) | `E` ordinary or supersingular; `g = 2`, `n = 2` | `deg V = p`, `deg [p] = p²`; `p⁴` each, composite `p⁸` | consistent with (c) and with `V_A = (F_(A^∨))^∨` |
| 3.6 sign of rows | frames of a line `L_y` under scaling | a weight-one function is linear on `L_y`, a section of `L_y⁻¹ = L_(−y)`; so the row extension is `E_(−y)` in the convention of §A7.2 | true |
| 3.6 (e) realize | push-out `(𝔾_m × A)/{(c(h), −h)}` | weight-one functions `z·F(a)` with `F(a + h) = c(h)F(a)`, so the class is `β⁻¹(c)`; `s(h) = (1, h) ∼ (c(h), 0)`; row at `y` is `E_(−y)`, so `y = −∂c` | true, with the sign stated |
| 3.6 (e) divide | Ext sequence of `0 → A[n] → A → A → 0` | `Hom(A, 𝔾_m) = 0`; lift of `A[n] → A` to `E_(−y)` ⇔ `−y ∈ n·A^∨(S)` ⇔ `y ∈ n·A^∨(S)` | true over every `S` |
| 3.6 trivial biextension | `L = O`, `l = r = 0` | rows `𝔾_m × Y`; class `0` dual only if `A_s^∨ = 0`, so `A = D = S` | Check true |
| 3.7 (b), planned §§A1.10, A2.11 | Poincaré class; `(1 × [p])^*𝒫` on `E/ℤ_(p)`; two components with `𝒫` and `0`; `[p]` on `𝔾_a/ℤ_(p)` | loci `S`, `∅` (degree `p²` on both fibres), one component; `{η}` open not closed | true; properness needed for closedness |
| planned §A1.10 (a) | kernel `K` finite of fibre rank 1 | `O_U → π_*O_K` surjective by Nakayama and split by the zero section, so `K = U` | route complete |
| planned §A1.10 (b) | discrete valuation ring, `f_η` an isomorphism | inverse extends (§A1.8 (2)), composites are identities by uniqueness; open and stable under specialisation in a Noetherian scheme is closed | route complete |
| planned §6.19 | induction | `V_n F_n = V_1 [pⁿ⁻¹] F_1 = [pⁿ]`; `F_n V_n = F′ [p] V′ = [pⁿ]` | true |
| planned §3.15 | `GL₂`, `I + εM`, `I + εN` | product `I + ε(M + N)` in either order | the kernel is an abelian group for every group scheme |
| planned §5.6 | `𝔾_a/𝔽₂`, `n = 2, 3`; `𝔾_m/ℤ[1/n]` | differentials `0`, `1`; `d(xⁿ) = n xⁿ⁻¹ dx`, invertible | invertibility needed; connected fibres not needed |

### Checks of direction and sections

```text
candidate: AbelianDualityAndLifting is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every supplier is on main or is a new roadmap in an open pull request earlier in the order; none is on the list of roadmaps never to be cited. No open pull request changes this roadmap, drops an id it cites, or defines an id only in a revision. Two open revisions of SchemeAndStackFoundations add a `§3.9` to the layer this roadmap adds to: the second to merge renumbers its addition and its citations (C01).

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII and DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open), AbelianSchemesAndArithmeticModuli, ModularCurves and TateShafarevichFiniteness (main). Shared objects and owners: the representing predicate, the Picard tangent space and the splitting of finite homomorphisms, DivisorClassesOnSurfacesOverFiniteFieldsPartII (cited); the group law as the addition of the Lie algebra over a field, DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, with the form over a base planned for SchemeAndStackFoundations; the dual abelian scheme, multiplication, isogenies and degrees, AbelianSchemesAndArithmeticModuli (cited); groups killed by their rank and fppf quotients, ModularCurves (cited). Nothing is owned twice; the list by results is empty.

### Headline theorems and downstream use

The headlines of the Summary are the dual with `h¹ = dim` (§§2.4, 1.2), openness of duality (§3.7), the adjunction and degree of Verschiebung (§3.5) and the two extension criteria (§3.6); each is stated in its layer with the same hypotheses. The statements taken for the downstream-use check are the filed headline (the class of the dual) and the two interfaces the consumers list names most.

Downstream use: the dual of an abelian variety, 7 clauses: abelian variety over a field → Tau Ceti `AbelianVariety`, §1.1 (a1); "in duality by `P`" → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b), §1.1 (b); existence and `dim D = dim A` → §2.4 (existence), (dim), PartII §2.3, AbelianSchemesAndArithmeticModuli §§A2.1, A2.2; exchange → §2.4 (swap), biduality of §A2.2; polarisation equation on all sections → §2.4 (polar), §A2.3; unique classifying homomorphism of a biadditive class → §2.4 (universal), PartII §1.2 (c) (ii); `h¹ = dim` → §1.2, PartII §2.4.

Downstream use: extension criteria, 6 clauses: commutative groups over any `S` with a dual pair → §1.1 (b), §2.4 (comparison), planned §A2.11; biextension and row extension → §3.6, planned §A2.12; `n ≠ 0` and `A[n]` finite locally free → §A3.2 (1), §2.4 (multiplication); sign of the row extension → Conventions (iii), (iv), §A7.2; divide → planned §A7.10 (ii); realize with its restriction to `A[n]` → planned §A7.10 (i), (ii), §A3.5.

Downstream use: duality locus, 5 clauses: abelian schemes over any `S` and a biadditive class → §1.1 (a), (b); classifying homomorphism → §A2.2, §A1.2 (1); fibrewise duality ⇔ fibrewise isomorphism → §1.1 (f), PartII §1.2 (c) (iv); open and closed → planned §§A1.10, A2.11; dual pair after every base change into the locus → §3.7 (b), §2.4 (descent), PartII §1.2 (c) (v).

### Filed text

All references are to the filed text of board issue 45396.

| Filed section | In the design | Comparison |
|---|---|---|
| §1 with Additions 1–8 | §1.1; supplier contracts | carried; the zero-group Check `corrected: F01`; the status of the last clause of (e) as filed; coverage (a2) `cited:` Tau Ceti and JacobianChallenge §E.2; `([n], [n])` stated for every integer, which contains the filed natural-number form by filed §1 (c); additions at the ends of their layers under new ids |
| §2 | §1.2 | both inequalities, the route and the statuses as filed; the library's route in the provenance section |
| §3 | §2.3 | fourteen clauses with the filed hypotheses; seven `cited:` (Tau Ceti declarations, AbelianSchemesAndArithmeticModuli §A6.1), each cited statement at least as general as the filed one; the two clauses over a base stated over every `S` with the locally Noetherian form named as the special case |
| §4 | §2.4 | sixteen clauses and the comparison; (split) `cited:` DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b), (multiplication) `cited:` AbelianSchemesAndArithmeticModuli §A3.2 (1) |
| §5 | §3.5 | (a), (b), (c) as filed, statuses as filed; (b′), (c′), (d) added and marked as not in the formal library |
| §6 | §3.6 | (a)–(e) as filed, over every `S` with the filed `Spec k` forms named as the special case |
| §7 | §3.7 | (a) as filed; (b) added |

Citations of the family follow the texts to the names they have now (the filed §§1–4 and 6 of the second part are its §§1.1, 1.2, 2.3, 2.4 and 3.6; the top's §§1(a), 3(b), 5(b) are DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.4, 10.6). The Summary opens with the end goal as filed, in its own words.

Filed text: 7 sections compared; departures: none.

Beyond the filed text: the open-and-closed form of the duality locus and of the isomorphism locus; (b′), (c′) and (d) of §3.5; the general-base forms of §§2.3, 2.4 and 3.6; integer multipliers; the negative controls of the Checks; the Tau Ceti declarations named at the cited clauses.

### Source independence, research link, scope

Thirteen passages were put beside their sources: the seven sampled sections against the class files, §1.1 (e) and (g) and §3.5 (a) against PairAdj.lean, Tan.lean and Versch.lean, and the three uses of EGA4-4 and Stacks. The sources are Lean declarations and a French text; the README's sentences are its own, and what coincides is forced (formulas, lists of hypotheses). The formal library is a collection of modules without a table of contents; the README's three layers follow its Needs lines (§1.1 before §1.2 and §2.3, both before §2.4, §2.4 before §§3.5–3.7), and it places both `h¹` inequalities before the dual where the library proves the lower one after it.

Source independence: 13 passages compared with 3 sources, none shared; largest share OAI26lib, 69 of 77 locator groups (a module file counted once; the repair added none); contents compared with OAI26lib: independent. SGA7VII was not read (uncertified in the manifest); the passages of OAI26TCD were not re-read this round.

Research link: OpenAI (2026), OAI26TCD §13, uses polarizations, Poincaré biextensions and Frobenius/Verschiebung in its function-field arithmetic argument. The README serves the duality and extension inputs to that line of research; Proposition 13.2, Lemma 13.7 and §§13.3.1–13.4.1 substantiate the connection (README provenance section and the first round's reading of those pages).

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OAI26lib formal statements inspected here. The subject is algebraic geometry; its geometric background includes Grothendieck–Dieudonné, Publ. Math. IHÉS 32 (1967), verified from EGA4-4. The native group, scheme, tangent and cohomology carriers exist at the pins; research use is documented above.

## Not verifiable

- SGA7VII (Exposé VII) is recorded as uncertified and was not read; the definition of a biextension in the planned §A2.12 was checked as mathematics (uniqueness of normalised trivialisations from §A0.3 (1)), not against that text.
- Elaboration is not available in this lane, and a design has no Lean file: nothing was elaborated.
- The formal library was read as text; its build and the proofs behind its closed terms were not checked. The assembly file's closed terms were not re-read this round.
- The construction of the Verschiebung for non-affine flat finitely presented commutative group schemes is ShimuraCompactifications §6.18's; its source (SGA 3, Exposé VII_A) was not opened.

Automatic checks set aside as false positives: the six unresolved citations of SchemeAndStackFoundations §3.15 and AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10 are the sections the plan's `gaps` entries plan; at the design stage they are no defect (C01 is about the number of the first, not its absence).

## Source issues

- none

## For the human reviewers

- Licence: the manifest records OAI26lib and OAI26TCD (repository github.com/openai/math, Apache-2.0 per its LICENSE files) with licence class "author-page"; the texts are machine-written and unrefereed by the repository's own description.
- Not tested: SGA7VII is cited by its locator only (paywalled, uncertified in the manifest); its wording was not compared.
- Scope rests on maintainers' Decision 1 for OAI26lib; the sources' author is OpenAI, which matches no name of the pull request's author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d70d3be730164ced259f087398a6f408ffec3775", "job": "REV-DESIGN-AbelianDualityAndLifting~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
