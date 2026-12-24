# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request #8589 at 6b03e1e)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the scalar-action Check of §1.1 in characteristic 3) is repaired, and the comparison of neutral classes with the chain form of JacobianChallengePartII §4.1, added to §§1.2 and 2.3, is true and follows from the sections it cites. There are two small corrections, both about the pull request's description and the shared section numbers, and no format note. One licence note is left for the human reviewers.

## C01 — Other open pull requests add a different GroupSchemesOverABase §4.10 and a different SchemeAndStackFoundations §4.26

At the heads read, #7673 also adds a GroupSchemesOverABase §4.10, and #7690, #7915 and #8268 each add a SchemeAndStackFoundations §4.26, all with other content. The second to merge renumbers its addition and its citations; for this roadmap those are the citations of GroupSchemesOverABase §4.10 in §3.6 and of SchemeAndStackFoundations §4.26 in §3.9, with the Scope and supplier-contract entries. The description already says this; nothing is asked of the README now.

## C02 — The description says that nothing but the new sections changes in the supplier folders, but AlgebraicModuliForArithmeticGeometryPartII also gains list entries, and a record file is added under `goals/`

A reader of the description would not expect the other edits to `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`. The description says "new sections at the end of a layer, cited from this roadmap, with the declaration `exists_abelianQuotient_of_isProper` … nothing else in those folders changes" and, under Validation, "no path changes outside this folder and its supplier additions". At the head, beside §2.13, that README gains a sentence at the end of its Layer 2 Dependencies, a sentence in its Downstream consumers naming this roadmap, a paragraph and a sentence in its supplier contracts (Tau Ceti; SchemeAndStackFoundations) and three new contract subsections (GroupSchemesOverABase, FunctorOfPoints, PurityForFlatCohomology); and the pull request adds `goals/fingerprint-changes/AlgebraicModuliForArithmeticGeometryPartII-8d48cf66.toml`.

Text that would be right: "…; in AlgebraicModuliForArithmeticGeometryPartII also the entries for §2.13 in its Layer 2 Dependencies, its supplier contracts and its downstream consumers; nothing else in those folders changes", and "no path changes outside this folder, its supplier additions and the fingerprint-change record `goals/fingerprint-changes/AlgebraicModuliForArithmeticGeometryPartII-8d48cf66.toml`".

## Deferred findings

- D01 — stands

## Earlier findings (previous review, at fc80de9)

- R01 — repaired. §1.1, second Check, now reads "a scalar `a ≠ 0` with `a² ≠ 1`, such as `a = 2` in characteristic different from `2` and `3`, multiplies `b` by `a`, not by `a⁻¹`". Computed: `a² ≠ 1` is exactly `a ≠ a⁻¹`; in characteristic 5, `2⁻¹ = 3 ≠ 2`; in characteristic 3, `2² = 1` and the Check no longer uses `a = 2` there.
- C01 — stands as C01 above (the description now states it).
- C02 — repaired. §1.2 (a) now says "for `X` projective with `H⁰(X, O_X) = k`, the neutral classes on `X × T` are the elements of `Pic⁰(X × T/T)` (§2.3)", §2.3 states and derives the comparison, and its *Needs:* line, the Layer 2 Dependencies, the Scope and the supplier contracts cite JacobianChallengePartII §4.1.
- C03 — partly repaired. The description names the declaration and import added to GroupSchemesOverABase's `Suggested.lean`; its sentence "nothing else in those folders changes" is now untrue for another reason (C02 above).
- N01 — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result | Change |
|---|---|---|---|---|
| §1.1 scalar Check | `𝔾_m`; `a = 2` in characteristic 5, 3; `a = −1` | README: needs `a² ≠ 1`; char 5: `2·3 = 1`, `3 ≠ 2`; char 3: `2² = 1`, excluded; `a = −1`: `a = a⁻¹`, excluded | holds | none |
| §1.1 `Lie(μ_p)` Check | `μ_p` over `𝔽_p` | `(1+bε)^p = 1 + pbε = 1` for every `b`: `Lie = k`; `μ_p(k̄) = {1}` | holds | none |
| §1.1 direction of `σ` | `E`, `P = (x₀, y₀)` | transport gives `(σx₀, σy₀)`; pullback of `(x−x₀, y−y₀)` along `id × Spec σ` is `(x−σx₀, y−σy₀)` | the two agree | none |
| §1.2 definitions, Checks | `Spec k`; `ℙ¹×ℙ¹` with `pr₂^*O(1)` and `pr₁^*O(1)`; `E` with `O(Δ−{O}×E−E×{O})` | all based classes on `T` are 0; neutral not based; based with fibre degree 1 ≠ 0; restriction to `{O}×E`: `[O]−[O] = 0` | hold | none |
| §1.2 primitivity Check | law `y⋆z = y+z−O′` at `(O′, O′)` | primitivity would give `P|_(X×{O′}) = 2P|_(X×{O′})`, so 0; actual value `O([O′]−[O]) ≠ 0` | primitivity fails, as stated | none |
| §1.2 (c) (i)–(vii) | `T = Spec K`; `g∘m` against `m∘(g×g)` | both pull `P` back to `(1×pr₁)^*Q + (1×pr₂)^*Q`; uniqueness in (b) gives equality; `Pic Spec K = 0` so every class is based | hold | none |
| §§1.2, 2.3 comparison with JacobianChallengePartII §4.1 | `X = Spec k`; `X = ℙ¹`, `pr₁^*O(1)`; `T = ∅`; a non-reduced projective `X` with `H⁰ = k` | `Spec k`: every class neutral / every class in `Pic⁰(T/T)` (that section's own Check); `ℙ¹`: degree 1 on fibres, in neither; `∅`: all in both; route: chain ⇔ `G⁰_Ω(Ω)` ⇔ one family, over `G⁰_Ω`, connected, separated, of finite type | holds | none |
| §2.3 `exists_represents` | `Spec k`; `ℙ¹`; `E`; Enriques surface, characteristic 2, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ E`; `D = μ₂` connected, projective, not reduced (smoothness not claimed) | holds | none |
| §2.4 (a), (b) | `Spec k`; `E`; `E₁×E₂`; nodal cubic; Enriques `μ₂` | dim Lie / h¹: 0/0, 1/1, 2/2, 1/1, 1/1; kernel classes on `X[ε]` are based (`Pic Spec k[ε] = 0`) and neutral; `P|_(X×{0}) = 2P|_(X×{0})` so 0 | holds | none |
| §2.4 nodal cubic Check | `y² + xy = x³` in characteristic 2, 3, other | partials vanish only at `(0,0)`; tangent cone `y(y+x)`, two rational lines in every characteristic | holds | none |
| §2.5 (a), (b), (c′) | `ℙ¹`; `E`; supersingular `E`, `n = p` | image `{0}`, `g = 0`; `g(O([z])) = z` since `deg(O([z])−[x′]) = 0`; `[p]` finite surjective on `k̄`-points, `E[p](k̄) = 0` | holds | none |
| §3.6 (a) | `μ_p/𝔽_p`; `α_p×E`; characteristic 0 | `Q = 0`, `q` the structure map; `Q = E`, `D(k̄) = E(k̄)`; `D` smooth, `q = id` | holds | none |
| §3.6 (b) | `μ_p → Spec 𝔽_p`; projection `E×E → E`; route identity | only `r = 0`, `r∘f = 0 = 1^p ≠ 1`; `r∘f` kills `{0}×E`; `r∘f = e∘s∘q_A∘f∘m = e∘s∘φ∘q_D = n′m·1_D` | holds; `n = 1` impossible; finiteness needed | none |
| §§3.7, 3.9 (a) | `dim X = 0, 1`; `E₁×E₂` with `E₁×{0}` | `C = ℙ¹`, `D = E = Spec k`; `g` an isomorphism; `h¹` 2 → 1, projection not finite | holds | none |
| §§3.8 (a), 3.9 (b) | `A = 0`; `A = E₀` | `C = ℙ¹`, `n = 1`, `f = g = 0`; `C = B`, `s = g₀⁻¹`, `n = 1`; in general `g∘f = s∘(retraction∘evaluation)∘g₀ = n` | holds | none |
| §3.8 (b), (c) | Enriques surface, characteristic ≠ 2; `X = Spec k` | `Pic⁰ = 0`, `Pic^τ = ℤ/2`: `2K_Y = 0` in the image, `K_Y` not; `A = 0`, `Pic = 0`; (c): `f(u′^*L) = n₁m·L` | holds | none |
| §3.9 Check (degrees depend on `X`) | POO04 Theorem 3.1 | source: for `n ≥ 2`, `d ≥ 1` a smooth hypersurface that no form of degree ≤ `d` cuts smoothly; README: the same with `N` for `n` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §§A.1, A.3, E.2 | yes | yes | Picard group, degree, projectivity of abelian varieties |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.1 | FunctorOfPoints §§4.4, 5.1 | yes | yes | local representability; tangent space through dual numbers |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | rigidified representatives |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 | yes, at the head of #8015 | yes | Picard packages; uniqueness and existence; `0`-families and `Dual(D, L)` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.13 | yes (§2.13 added by this pull request) | yes | §2.1 for every proper `X`; §2.13 (i) for geometrically normal `X`, (ii) for proper `X` with `H⁰ = k` over an algebraically closed field |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | — |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | identity-component Picard sheaf |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | identity component over a field |
| §2.3 | SchemeAndStackFoundations §§0.11, 2.6 | yes | yes | descent along field extensions; flat base change |
| §2.3 | JacobianChallengePartII §4.1 | yes, on main | yes | `Pic⁰(Y/S)` by chains; agreement with the identity component when the fibre's Picard sheaf is represented |
| §2.4 | SchemeAndStackFoundations §§2.3, 2.11 | yes | yes | exact sequence of `H¹`; Hilbert 90 |
| §2.4 | JacobianChallenge §A.1 | yes | yes | — |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes | yes | — |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes | yes | (ii) |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9, 4.10 | yes (§4.10 added by this pull request) | yes | §4.10 (ii) for proper geometrically connected `G` in characteristic `p` |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | — |
| §3.6 | ModularCurves §0.2 | yes | yes | killed by its rank |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotients |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | — |
| §3.7 | SchemeAndStackFoundations §0.11 | yes | yes | unramified criteria |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes (added by this pull request) | yes | (a), infinite field |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §§2.5, 2.13 | yes | yes | — |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | component group |
| §3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | dual and biduality |
| §3.9 | SchemeAndStackFoundations §§0.11, 4.26 | yes (§4.26 added by this pull request) | yes | (p′), finite field |
| §3.9 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes | yes | (a′), every field |
| §3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | — |

- Source locators checked against the text (17): KLE05 Theorem 5.4 (p. 37, KLE05 line 1788), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 (p. 41), Proposition 5.10 (pp. 41–42), Theorem 5.11 with (5.11.1) (p. 42) and (5.11.2) (p. 43); BRI16 Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2 and proof (pp. 44–45); POO04 Theorem 1.2 (p. 2), Theorem 3.1 (p. 9), Remark after Theorem 3.7 (p. 11); MILJV Theorem 10.1 (pp. 198–199 read); OAI26TCD Lemma 13.1 and Proposition 13.2 (pp. 62–63). No locator is flagged unverified in the README.
- Library declarations located at the pins (11): Tau Ceti `geometricallyConnected_of_section`, `Smooth.geometricallyIntegral_of_section`, `AbelianVariety.finrank_tangentSpace_eq_dim`, `rigidifiedPicardFunctor`, `picardScheme`, `derivationMulEquivTangentKer`, `FunctorOfPoints.tangentMapLinear`, `IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`, `IsRegular.of_smooth`; Mathlib `IsFinite.of_isProper_of_locallyQuasiFinite`, `isCommMonObj_of_isProper_of_geometricallyIntegral`, in the files the README names. The carriers of `Suggested.lean` are checked by its elaboration.
- Cross-roadmap citations resolved: the 28 rows above (43 sections), each heading found at this head, at main for JacobianChallengePartII §4.1 (identical text) and at the head of #8015 for Part I; the statements of AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.13, GroupSchemesOverABase §4.10, NeronModelsAndSemistableAbelianVarieties §3.15, SchemeAndStackFoundations §4.26 and JacobianChallengePartII §4.1 were read again against their use.
- Automatic checks, rerun: the dependency check, `depcheck: 120 roadmaps, 550 edges, 0 problem(s)`; the section check, `sections: 0 finding(s) against ee1648fd958d`, Part I read at the head of #8015; no path changes outside the folder, the four supplier folders and the fingerprint record; no unit of this folder changes fingerprint; `metadata.toml` has `core = true`.
- Elaboration: `Suggested.lean` (unchanged since the previous review) elaborates with the 10 `sorry` warnings only; no `set_option`, no sorried data. One-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`, `exact ⟨_, rfl⟩`) on a copy: all 10 theorems fail it, none is padding. Elaborated types compared with the README: no lost binder, same generality.
- Downstream use: §3.8 (a) (the input of the planned Part III, named under Downstream consumers), 8 clauses: `k` → Mathlib field, `Infinite` dropped in §3.9 (b); `A` → Tau Ceti `AbelianVariety`; `C` projective, smooth, geometrically connected, dimension 1, pointed → Tau Ceti `IsProjective`, Mathlib `Smooth`, `GeometricallyConnected`, `topologicalKrullDim`; `K`, `i`, `C′` → `pointOver`, Mathlib `pullback`; `A(i)`, `Pic C′` → hom group of a `GrpObj`, `LineBundleClass`; equivariance → `transport`, `baseChangeEndo` (§1.1); `g∘f = n` → §§2.3, 2.5 (b), 3.6 (b), 3.7 and JacobianChallenge §§E.3–E.4; in Lean → `exists_jacobianRetract`, which elaborates with no further instance.
- Downstream use: §2.3, 6 clauses: `X` projective, smooth, geometrically connected → pinned predicates; `x` → morphism from the unit; `D` commutative group → Mathlib `GrpObj`, `IsCommMonObj`; `P` → `LineBundleClass`; `Represents` → §1.2; existence, projectivity → AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.13, AlgebraicModuliForArithmeticGeometry §7.6.1a, ComplexComparisonPartII §C3.2f.1, GroupSchemesOverABase §4.6.
- Filed text: 9 sections and Additions 1–3 of board issue 41544 compared; departures: none. The repaired Check of §1.1 is not a filed statement; beyond the filed text this head adds the comparison of neutral classes with JacobianChallengePartII §4.1 in §§1.2 and 2.3, which the filed Addition 1 (ii) mentions in passing and which is derived from the cited sections.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields (#8015), TwistedBundlesAndHermitianPencils (#7673), TwistedBundlesAndHermitianPencilsPartII (#7915), JacobianChallenge, JacobianChallengePartII, AbelianSchemesAndArithmeticModuli; `Dual(D, L)` and `0`-families: Part I §10.4 owns the statement-file form, §1.2 here the general predicate, compared in §1.2 (d); fibrewise algebraically trivial classes: JacobianChallengePartII §4.1 owns the chain form, cited and compared in §2.3; dual abelian variety: JacobianChallenge §E.3, cited. No other open roadmap names this roadmap or states its retracts.

Source independence: 17 passages compared with 5 sources (KLE05, BRI16, POO04, MILJV, OAI26TCD), none shared beyond what the statements force; largest share KLE05, 5 of 15 README locators; contents compared with KLE05 §§1–6: independent (three layers ordered by their dependencies, against a text on the relative Picard functor).

Research link: §§2.3–3.9 supply the Picard-variety and Jacobian-quotient inputs behind the passage from the Tate conjecture for divisors to finiteness of `Ш` over global function fields (OAI26TCD, Proposition 13.2, unrefereed); the theorems themselves are Kleiman 2005, Brion 2017, Milne 1986 and Poonen 2004 (README References; texts read).

Scope: mainstream mathematics — Kleiman, The Picard scheme (FGA Explained, AMS 2005), Brion (Proc. Sympos. Pure Math. 94, 2017), Milne, Jacobian varieties (Arithmetic Geometry, Springer 1986; printed chapter read), Poonen (Ann. of Math. 160, 2004); Kleiman, Brion and Poonen read as arXiv texts, venues as the README gives them.

## Not verifiable

- Published page numbers of KLE05, BRI16 and POO04: the arXiv versions were read, and the README cites that numbering explicitly.
- GAB01: recorded as uncertified; cited only through POO04, Remark 2 after Theorem 3.7, which was read.
- The files of OAI26lib named in the section on provenance: not opened again in this round.

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), p. 26: the source picks the exponent from the nilpotency index over `k`, then appeals to compatibility with field extension; it should be the nilpotency index after base change to a perfect field, as for `Y^p = tX^p` with `t ∉ k^p`; affects the proof.

## For the human reviewers

- Licence: `exists_picVar`, `exists_jacobianRetract` and `exists_picProjector` follow the shapes of the classes PicVar, JacobianRetract and PicProjector of OAI26lib (openai/math, PicardSchemes/ProjectSpec.lean), with other names, binders and carriers; the filed text gives that library's licence as Apache 2.0.
