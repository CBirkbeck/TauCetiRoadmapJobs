# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request #8589 at fc80de9)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: a Check in §1.1 is false in characteristic 3, where `2 = 1/2`. The fix is one clause. No other statement, Check, route or supplier addition (AlgebraicModuliForArithmeticGeometryPartII §2.13, GroupSchemesOverABase §4.10, NeronModelsAndSemistableAbelianVarieties §3.15, SchemeAndStackFoundations §4.26) was found false, and every supplier citation resolves to a section that states what is used. There are three small corrections and one format note. The only item left for a human is a licence note on the formal library whose class shapes three `Suggested.lean` statements follow.

## R01 (P2) — The scalar-action Check of §1.1 says it pins the direction of the action in every characteristic other than 2, but in characteristic 3 it cannot tell `a` from `a⁻¹`

This Check is the roadmap's negative control for the convention that `a ∈ k` acts on `Lie` through `ε ↦ aε` and not through `ε ↦ a⁻¹ε`. In characteristic 3 it passes for both conventions. The second Check of §1.1 (line 152) says "in characteristic different from `2`, `a = 2` multiplies `b` by `2`, not by `1/2`, which pins the direction of the scalar action". In characteristic 3, `2·2 = 4 = 1`, so `1/2 = 2`. Multiplying `b` by 2 is then multiplying it by `1/2`, and the sentence is false there.

Smallest repair: write "in characteristic different from `2` and `3`", or "for any `a` with `a² ≠ 1`, for instance `a = 2` when the characteristic is not 2 or 3".

## C01 — Two other open pull requests also add GroupSchemesOverABase §4.10, and three also add SchemeAndStackFoundations §4.26

At the heads read:
- #7673 adds a different GroupSchemesOverABase §4.10: multiplication by an invertible integer on a connected commutative group scheme.
- #7690, #7915 and #8268 each add a different SchemeAndStackFoundations §4.26: monomial ideals along a strict normal crossings support, the embedding of a blow-up, and deformation with fixed determinant.

Whichever of each pair merges second must renumber its addition and every citation of it.

## C02 — §1.2 defines neutral classes without naming the chain form that JacobianChallengePartII §4.1 on main already owns

A reader comparing the two may take them for two definitions of one object. JacobianChallengePartII §4.1 defines, for projective flat `Y → S`, the subgroup of `Pic(Y)` of classes that are algebraically equivalent to `O` on every geometric fibre, through chains of connected families of finite type. For `X` projective, §1.2 (a) (lines 167–177) defines the same kind of subgroup of `Pic(X × T)`, but with one family and rational end points (as filed). It cites neither JacobianChallengePartII §4.1 nor anything that relates the two.

Repair: add one clause to §1.2 (a), for instance: "for `X` projective with `H⁰(X, O_X) = k` these are the classes of JacobianChallengePartII §4.1's `Pic⁰(X × T/T)`, chains and one family agreeing over an algebraically closed field by AlgebraicModuliForArithmeticGeometryPartII §2.13 (ii) and KLE05, Proposition 5.10".

## C03 — The description says nothing but new README sections changes in the supplier folders, but GroupSchemesOverABase/Suggested.lean also gains an import and a declaration

A reader of the description would not know that another roadmap's Lean file changes. The description says "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". At the head, `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean` gains the import of `TauCeti.AlgebraicGeometry.Morphisms.Projective` and the theorem `exists_abelianQuotient_of_isProper` for §4.10 (ii).

Repair: "(new sections at the end of a layer, cited from this roadmap, with the declaration `exists_abelianQuotient_of_isProper` and its import added to GroupSchemesOverABase's `Suggested.lean`; nothing else in those folders changes)". On the same line, the validation sentence says that no file outside the roadmap's folder changes. That is untrue as it stands, since the four supplier folders change; the changes are allowed only because they are supplier additions. It would read better as "no path changes outside this folder and its supplier additions".

## N01 — Two supplier additions cite sources missing from that roadmap's references, and no addition records this roadmap as a consumer

GroupSchemesOverABase §4.10 cites Brion's *Some structure theorems for algebraic groups*, which GroupSchemesOverABase's References lacks. SchemeAndStackFoundations §4.26 cites Poonen 2004, which SchemeAndStackFoundations' References lacks (it has Poonen 2017 only). None of the four additions adds a line naming DivisorClassesOnSurfacesOverFiniteFieldsPartII among the supplier's downstream consumers. All of these are optional additions to the suppliers' own lists.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result | Change |
|---|---|---|---|---|
| §1.1 scalar Check | `𝔾_m`, `a = 2`, characteristic 5 and 3 | README: `2 ≠ 1/2` away from characteristic 2; computed: characteristic 5, `1/2 = 3 ≠ 2`; characteristic 3, `2·2 = 1`, so `1/2 = 2` | false in characteristic 3 | R01 |
| §1.1 `Lie(μ_p)` Check | `μ_p` over `𝔽_p` | `(1+bε)^p = 1+pbε = 1` for all `b`: `Lie = k`; `μ_p(k̄) = 1` | holds | none |
| §1.1 direction of `σ` | `E`, `P = (x₀, y₀)`, `σ ∈ Aut(K/k)` | transport `Spec σ ≫ P` gives `(σx₀, σy₀)`; `(id⊗σ)` sends ideal `(x−x₀, y−y₀)` to `(x−σx₀, y−σy₀)` | the two agree | none |
| §1.2 Poincaré class `O(Δ − {O}×E − E×{O})` | restrictions | to `E×{t}`: `[t]−[O]`; to `{O}×E`: `[O] − 0 − [O] = 0` (based) | holds | none |
| §1.2 group-law Check, `y⋆z = y+z−O′` | point `(O′, O′)` | `O′⋆O′ = O′` forces `P|X×{O′} = 0`; actually `[O′]−[O] ≠ 0` | primitivity fails, as the Check says | none |
| §1.2 (c) (i), (ii), (iv), (vi) | `g∘m` against `m∘(g×g)`; `T = Spec K` | both pull back `P` to `(1×pr₁)^*Q + (1×pr₂)^*Q`; uniqueness gives equality; over `K̄` every class is based, since `Pic Spec K = 0` | holds | none |
| §1.2 (d) against Part I §10.4 | 0-families, `Dual(D, L)` | Part I: trivial on `{0}×T`, fibres over every `Ω` trivial by one family over a connected, separated, quasi-compact, locally finite type `T`; §1.2: same | the two agree | none |
| §2.3 `exists_represents` | `Spec k`; `ℙ¹`; `E`; Enriques surface in characteristic 2 with `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ E`; `D = μ₂`, projective and not reduced | holds | none |
| §2.4 (a) `Lie(D) ≅ H¹(O)` | `Spec k`, `E`, `E₁×E₂`, nodal cubic, Enriques `μ₂` | dimensions Lie / h¹: 0/0, 1/1, 2/2, 1 (`𝔾_m`) / 1 (arithmetic genus), 1/1 | equal in each case | none |
| §2.4 nodal-cubic Check | `y²+xy=x³`, characteristic 2, 3 and other | only singular point `(0,0)`; tangent cone `y(y+x)`; at `(0:1:0)`, `z+xz=x³` has `∂_z = 1` | holds | none |
| §2.4 (b) naturality | `φ_Y(u^*c)` against `φ_X(c)≫g` | `(1×gv)^*Q = (1×v)^*(u×1)^*P = (u×1)^*L_c = L_{u^*c}`; uniqueness | holds | none |
| §2.4 `P|X×{0} = 0` | primitivity at `(0, 0)` | `P₀ = 2P₀`, so `P₀ = 0` | holds | none |
| §2.5 (a), (b), (c′) | `ℙ¹`; `E`; supersingular `E`, `n = p` | image `{0}`, `g = 0`; `g(O([z])) = z`, `deg(O([z])−[x′]) = 0`; `[p]` surjective, `E[p](k̄) = 0` | holds | none |
| §3.6 (a) | `μ_p/𝔽_p`; `α_p × E`; characteristic 0 | `q` the structure map; projection onto `E`, `D(k̄) = E(k̄)`; `D` smooth, `q = id` | holds | none |
| §3.6 (b) | `μ_p → Spec 𝔽_p`; `E×E → E`; route | only `r = 0`, `r∘f = 0 = p·1 ≠ 1`; projection kills `{0}×E`; `r∘f = e∘s∘φ∘q_D = n′m·1_D` | `n = p` needed; finiteness of `f` needed; holds | none |
| §§3.7 and 3.9 (a) | `dim X = 0`, `1`; `E₁×E₂` with the curve `E₁×{0}` | `C = ℙ¹`, `D = E = Spec k`; `g` an isomorphism by (iv); `h¹` goes 2 → 1, projection not finite | holds | none |
| §§3.8 (a) and 3.9 (b) | `A = 0`; `A = E₀` | `C = ℙ¹`, `n = 1`; `C = B`, `s = g₀⁻¹`, `n = 1` | holds | none |
| §3.8 (b) | Enriques surface, characteristic ≠ 2; `X = Spec k` | `Pic⁰ = 0`, `Pic^τ = ℤ/2`: `n = 2` works, `n = 1` fails at `K_Y`; `A = 0`, `Pic = 0` | holds | none |
| §3.8 (c) route | torsion `L`, `mL = ev_P(d)` | `m·f₀(u′^*L) = f₀(ev_Q(g₀d)) = ev_P(r g₀ d) = n₁mL` | holds | none |
| AlgebraicModuliForArithmeticGeometryPartII §2.13 | nodal cubic; `E` with `O(Δ − {O}×E)` | `G⁰ = 𝔾_m`, not proper, so smoothness is needed; restriction `O([t]−[O])`, and `O_E` at `t = O` | holds | none |
| GroupSchemesOverABase §4.10 | `μ_p`, `𝔾_a`, `α_p×E`, `Y^p = tX^p` | `Q = 1`; `𝔾_a^(p)`; `E^(p)`; `n = 0` gives a non-smooth `Q`, `n = 1` gives `Spec k[X^p]` | holds | none |
| NeronModels… §3.15 | `ℙ²`; `E₁×E₂`; `d = 0` | lines through `x`, `H¹ = 0`; projection not finite; `C = ℙ¹_F` | holds | none |
| SchemeAndStackFoundations §4.26 | `ℙ¹`, `n = 2`; `Z = ∅`; first-order `Z` in `ℙ¹`; count in (p′) | `dim V = 2`; `ζ_U(m+1)⁻¹`; `((q−1)/q²)(1−1/q) = (q−1)²/q³`; `#T = q^N − q^(N−dim X) > 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §A.1 | yes | yes | `LineBundleClass` and its pullback |
| §1.1 | JacobianChallenge §A.3 | yes | yes | `eulerDegree`, invariant under field extension |
| §1.1 | JacobianChallenge §E.2 | yes | yes | abelian varieties projective |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.1 | FunctorOfPoints §4.4 | yes | yes | schemes are locally representable functors |
| §1.1 | FunctorOfPoints §5.1 | yes | yes | tangent space through dual numbers; `ε ↦ aε`; Zariski comparison at a rational point |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, at #8015 | yes | Picard packages, projectivity |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.2 | yes, at #8015 | yes | uniqueness and standard packages |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, at #8015 | yes | 0-families, `Dual(D, L)` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Picard scheme, quasi-projective pieces, field extension |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.2 | yes | yes | `H⁰` finite, `Γ(X_A) = B⊗A` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes (added) | yes | (i) properness, (ii) one family |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | rigidified classes |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership tested at geometric points |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | `G⁰` open, quasi-compact, geometrically irreducible |
| §2.3 | SchemeAndStackFoundations §0.11 | yes | yes | `field_extension_descent` |
| §2.3 | SchemeAndStackFoundations §2.6 | yes | yes | flat base change |
| §2.4 | SchemeAndStackFoundations §2.3 | yes | yes | connecting map of `1→A→B→Q→1` |
| §2.4 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` (étale `H¹(𝔾_m) = Pic`) |
| §2.4 | JacobianChallenge §A.1 | yes | yes | `Pic` |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes (six) | yes | degree; `Pic⁰` of the curve, the identity component, projective; `[n]` finite and surjective |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes | yes | (ii) |
| §3.6 | GroupSchemesOverABase §4.1 | yes | yes | fppf quotient, categorical |
| §3.6 | GroupSchemesOverABase §4.5 | yes | yes | `smooth_of_charZero` |
| §3.6 | GroupSchemesOverABase §4.6 | yes | yes | geometric irreducibility |
| §3.6 | GroupSchemesOverABase §4.9 | yes | yes | `exists_flat_closedImmersion_factorization` |
| §3.6 | GroupSchemesOverABase §4.10 | yes (added) | yes | (ii) |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | — |
| §3.6 | ModularCurves §0.2 | yes | yes | killed by its rank |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotients |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | isogenies, `surjectiveHom_flat`; images; Poincaré reducibility |
| §3.7 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria`, locally quasi-finite |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes (added) | yes | (a) |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §§2.5, 2.13 | yes | yes | `Pic^τ` finite type, numerically trivial points; (ii) |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | `π₀` étale, kernel `G⁰` |
| §3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | dual, Poincaré class, biduality |
| §3.9 | SchemeAndStackFoundations §§0.11, 4.26 | yes | yes | `unramified_criteria`; (p′) |
| §3.9 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes (added) | yes | (a′), (b′) |
| §3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | dual, Poincaré class, biduality |
| AMAG-II §2.13 | AMAG §7.6.1a; GroupSchemesOverABase §4.6; FunctorOfPoints §6.2; PurityForFlatCohomology §7.4; SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes (each) | yes | DVR criterion; factorial; `picard_excision_sequence`; `IsRegular.of_smooth` |
| GSB §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12; JacobianChallenge §E.2; ASAM §A3.1; AMAG §1.4 | yes (each) | yes | universal homeomorphisms integral; relative Frobenius; generic flatness; `surjectiveHom_flat` |
| NM §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6, 4.26; AMAG §§7.3, 7.6.1a; AMAG-II §§2.1, 2.13; GSB §4.6 | yes (each) | yes | `cm_serre_duality`, `ample_serre_vanishing`, `picard_infinitesimal_lifting` |
| SSF §4.26 | SchemeAndStackFoundations §4.13 | yes | yes | `bertini_smoothness` for a system whose map is an immersion |

- Source locators checked against the text (22):
  - KLE05: Theorem 5.4 (p. 37), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 (p. 41), Proposition 5.10 (pp. 41–42), Theorem 5.11 with (5.11.1) (p. 42) and (5.11.2) (p. 43).
  - BRI16: Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2 and its proof (pp. 44–45).
  - POO04: Theorems 1.1 and 1.2 (p. 2), Lemma 2.2 (p. 4), Lemmas 2.4 and 2.6 (p. 5 onward), Theorem 3.1 (p. 9), Remark 2 after Theorem 3.7 (p. 11).
  - MILJV: Theorem 10.1 and its proof (pp. 198–200).
  - OAI26TCD: Lemma 13.1 (p. 62), Proposition 13.2 (pp. 62–63).
  - OAI26lib: ProjectSpec.lean, classes `PicVar`, `JacobianRetract`, `PicProjector`.
- Library declarations opened at the pins:
  - Mathlib: `isCommMonObj_of_isProper_of_geometricallyIntegral` (Group/Abelian.lean:131), `IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean:373), `GeometricallyConnected.connectedSpace` and the fibre-product instances (Geometrically/Connected.lean:91–108), `smooth_of_grpObj` (Group/Smooth.lean:63), `UniversallyClosed.of_comp_surjective` (Morphisms/UniversallyClosed.lean:77).
  - Tau Ceti: `FunctorOfPoints.tangentSpace` (Infinitesimal/TangentSpace.lean:61), `tangentMapLinear` (InfinitesimallyLinear.lean:391), `derivationMulEquivTangentKer` (Tangent/Basic.lean:565), `AbelianVariety` (Basic.lean:78), `AbelianVariety.TangentSpace` (TangentSpace.lean:89), `Smooth.geometricallyIntegral_of_section` (:63), `IsRegular.of_smooth` (Regular/Scheme.lean:92), `IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact` (Descent/MorphismProperty.lean:176), `picardScheme` (PicardFunctor/Scheme.lean:82), `pullbackTrivialIso` (LineBundle/Functoriality.lean:591), `cohomologyBaseModule` (Cohomology/Module/Base.lean). The `k`-structure on `H¹` comes from `X.hom`; `X.left ↘ Spec k = X.hom` was checked by `rfl`.
- Cross-roadmap citations resolved: 77 Needs items in the two tables above. The overlap facts were checked at the heads of #7673, #7690, #7915, #8268 and #8015.
- Automatic checks, rerun:
  - Dependency check: `depcheck: 118 roadmaps, 533 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against ee1648fd958d`, with Part I read at #8015.
  - The full gate with the supplier-gap rule passed with every count at zero.
- Elaboration:
  - `Suggested.lean`: only the 10 `sorry` warnings, in 39 s.
  - `GroupSchemesOverABase/Suggested.lean` with the added declaration: only `sorry` warnings.
  - One-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`, `exact ⟨_, rfl⟩`) on a copy of the file: all 10 theorems fail it, so none is padding.
  - Elaborated types (`#check @name`) compared with the README: no lost binders, and the generality matches.
- Downstream use, §3.8 (a) (Part III's input, under the README's Downstream consumers), 8 clauses:
  - `k` infinite → Mathlib `Infinite`; `A` → Tau Ceti `AbelianVariety`.
  - `C`, its point, projective, smooth, geometrically connected, dimension 1 → Tau Ceti `IsProjective`; Mathlib `Smooth`, `GeometricallyConnected`, `topologicalKrullDim`.
  - `n ≠ 0` → `ℤ`; `K`, `i`, `C′` → Mathlib `pullback`; `A(i)` → §1.1 `pointOver` with the `GrpObj` hom group; `Pic C′` → `LineBundleClass`.
  - Equivariance → §1.1 `transport`, `baseChangeEndo`.
  - Existence → §§2.3, 2.5 (b), 3.6 (b), 3.7; NeronModels… §3.15; JacobianChallenge §§E.3–E.4.
  - In Lean it is `exists_jacobianRetract` at `[Infinite k]`, with no further instance.
- Downstream use, §2.3, 7 clauses: `X` projective, smooth, geometrically connected → Tau Ceti and Mathlib predicates; `x` → unit morphism; `D`, group, commutative → Mathlib `GrpObj`, `IsCommMonObj`; `P` → `LineBundleClass`; `Represents` → §1.2; projective → `IsProjective`; route → AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.13; AlgebraicModuliForArithmeticGeometry §7.6.1a; ComplexComparisonPartII §C3.2f.1; GroupSchemesOverABase §4.6.
- Filed text: 9 sections and Additions 1–3 of board issue 41544 compared; departures: none.
  - Statements and statuses are carried as filed.
  - Addition 3 (c) is §3.8 (a), as the filed §8 route says.
  - One route citation, Addition 3 (a) step (3), is replaced by a direct `H⁰(Y, O_Y) = F` argument. It is not a statement.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields (#8015), TwistedBundlesAndHermitianPencils (#7673), TwistedBundlesAndHermitianPencilsPartII (#7915), JacobianChallenge, JacobianChallengePartII and AbelianSchemesAndArithmeticModuli.
  - `Dual(D, L)` and 0-families: Part I §10.4 owns the statement-file form; §1.2 here owns the general predicate, compared in §1.2 (d).
  - Abelian varieties in Jacobians: JacobianChallenge §E.8, which #8015 adds; not used here.
  - Fibrewise algebraically trivial classes: JacobianChallengePartII §4.1, chain form; see C02.
  - Dual abelian variety: JacobianChallenge §E.3, cited.
  - Pointed and Taylor-condition Bertini: no owner other than SchemeAndStackFoundations §4.26. LefschetzPencilsAndVanishingCycles §3.10 only quotes Poonen's theorem for a surface.

Source independence: 27 passages compared with 6 sources (KLE05, BRI16, POO04, MILJV, OAI26TCD, OAI26lib); shared wording only where the statement forces it (Poonen's Theorem 1.2 hypotheses, "generated by the pⁿ-th powers"); largest share KLE05, 5 of 15 README locators; contents compared with KLE05 §§1–6 (arXiv text): independent.

Research link: §§2.3–3.9 supply the Picard-scheme and Jacobian-quotient inputs that OAI26TCD (unrefereed) uses in Proposition 13.2 to pass from the Tate conjecture for divisors to finiteness of `Ш`. That is the embedding method the manuscript cites to Milne (Arithmetic Duality Theorems III, Corollary 9.3). The theorems are Kleiman 2005, Brion 2017, Milne 1986, Poonen 2004 (README; OAI26TCD p. 62).

Scope: mainstream mathematics — Kleiman, The Picard scheme (FGA Explained, AMS 2005), Brion (Proc. Sympos. Pure Math. 94, 2017; header on the text read), Milne, Jacobian varieties (Arithmetic Geometry, Springer 1986; printed chapter read), Poonen (Ann. of Math. 160, 2004); Kleiman and Poonen read as arXiv texts, venues not printed there.

## Not verifiable

- Published page numbers of KLE05 and POO04: only the arXiv versions were read; the README cites the arXiv numbering explicitly.
- GAB01 (Gabber 2001): recorded as uncertified. It is cited only through POO04, Remark 2 after Theorem 3.7, which was read.
- "Milne, Proposition 1.26 (a)" in GroupSchemesOverABase §4.10 (Milne, *Algebraic groups*): not in the sources cache. It is the locator GroupSchemesOverABase §4.5 already gives.
- The provenance list of OAI26lib files and declarations: only PicardSchemes/ProjectSpec.lean was read.

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), p. 26: the proof picks `n` from the nilpotency index over `k`, then cites compatibility with field extension; read literally, `n = 1` fails for `Y^{p²} = tX^{p²}`, `t ∉ k^p`; it should be: take the nilpotency index after base change to `k̄` or `k^perf`; affects the proof.

## For the human reviewers

- Licence: `exists_picVar`, `exists_jacobianRetract` and `exists_picProjector` follow the shapes of the classes `PicVar`, `JacobianRetract` and `PicProjector` of OAI26lib (openai/math, PicardSchemes/ProjectSpec.lean), with other names, binders and carriers. The filed text states the licence as Apache 2.0.
