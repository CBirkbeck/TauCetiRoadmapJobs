<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8038101719 -->
Red team round 2 pass b (claude) of 0213895

Verdict: accepted

**Source independence:** 14 passages compared with 6 sources (KLE05 Theorem 5.4, Remark 5.6, Definition 5.9, the proofs of Proposition 5.10 and Theorem 5.11; BRI16 Lemma 2.9.1 with its proof and the proof of Theorem 5.2.2; POO04 Theorems 1.2, 3.1 and 3.7 with its remarks; MILJV Theorem 10.1; OAI26TCD §13.1 and the proof of Proposition 13.2; OAI26lib PicardSchemes/ProjectSpec.lean), none shared beyond forced phrases of at most eight words; largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible in full, it is a folder of modules with no table of contents and one of its files was read in this pass; against KLE05, the most cited text with a table of contents: independent (Theorem 5.4 ↔ §2.3, Definition 5.9 ↔ §1.2, Theorem 5.11 ↔ §§1.1 and 2.4, not in the source's order). The order of §§1.2–3.9 is forced by the needs lines: 2.3 and 2.4 need 1.2; 3.7 needs 2.3 and 2.4; 3.8 needs 2.5, 3.6 and 3.7; 3.9 needs 3.8.

**Research link:** §§2.3–2.4 are the representability and tangent-space theorems for `Pic⁰` as in Kleiman (2005); §3.6 is the proper case of Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, with Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…", here the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only its library carries. Field: algebraic geometry. Other headlines: Kleiman (AMS, 2005), Brion (Proc. Sympos. Pure Math. 94, 2017), Poonen (Ann. of Math. 160, 2004); venues from the manifest. No author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 14 passages compared with 6 sources (KLE05 Theorem 5.4, Remark 5.6, Definition 5.9, the proofs of Proposition 5.10 and Theorem 5.11; BRI16 Lemma 2.9.1 with its proof and the proof of Theorem 5.2.2; POO04 Theorems 1.2, 3.1 and 3.7 with its remarks; MILJV Theorem 10.1; OAI26TCD §13.1 and the proof of Proposition 13.2; OAI26lib PicardSchemes/ProjectSpec.lean), none shared beyond forced phrases of at most eight words; largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible in full, it is a folder of modules with no table of contents and one of its files was read in this pass; against KLE05, the most cited text with a table of contents: independent (Theorem 5.4 ↔ §2.3, Definition 5.9 ↔ §1.2, Theorem 5.11 ↔ §§1.1 and 2.4, not in the source's order). The order of §§1.2–3.9 is forced by the needs lines: 2.3 and 2.4 need 1.2; 3.7 needs 2.3 and 2.4; 3.8 needs 2.5, 3.6 and 3.7; 3.9 needs 3.8.

Research link: §§2.3–2.4 are the representability and tangent-space theorems for `Pic⁰` as in Kleiman (2005); §3.6 is the proper case of Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, with Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…", here the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only its library carries. Field: algebraic geometry. Other headlines: Kleiman (AMS, 2005), Brion (Proc. Sympos. Pure Math. 94, 2017), Poonen (Ann. of Math. 160, 2004); venues from the manifest. No author matches.

**Summary.** Accepted: no finding. Every finding of round 1 is repaired at this head and no repair
introduced an error. Two small corrections and four format notes, none blocking. Every Lean statement
and every README target was instantiated again on degenerate cases and found true as typed; every
supplier citation was resolved again on main or at the open head, and every pinned declaration was
grepped at the pins.

## Round 1 findings at this head

| Round 1 remark | State | Witness at this head |
|---|---|---|
| pass a, F01 (§1.1 rebuilt the dual-number tangent space that FunctorOfPoints §5.1 owns) | repaired | §1.1: "The *Lie algebra* `Lie(G)` is the tangent space of FunctorOfPoints §5.1 of the functor of points of `G` (Tau Ceti `TauCeti.CommAlgCat.pointsFunctor`) at the origin, Tau Ceti's `TauCeti.FunctorOfPoints.tangentSpace`"; the first bullet cites FunctorOfPoints §§4.4 and 5.1 for the module structure, the linear differential and the Zariski comparison, and only "The addition of FunctorOfPoints §5.1 on `Lie(G)` is the group law of `G`" stays as this roadmap's statement. The needs line of §1.1, the Dependencies of Layer 1, Scope and the contracts carry §§4.4 and 5.1. I recomputed the kept statement: with `u = ι₁(v)·ι₂(w)` in `G(k[ε₁, ε₂])`, `ε₂ ↦ 0` gives `v·e = v`, `ε₁ ↦ 0` gives `w`, and `ε₁, ε₂ ↦ ε` gives `v·w`; FunctorOfPoints §5.1 defines the sum by the same map `εᵢ ↦ ε`. |
| pass a, F02 (filed citation ModularCurves §0.10 re-pointed in §3.6 (b)) | repaired | The report of the repair records the row for the filed §6 (b), route and Needs, as corrected after that finding, with the filed wording ("MC §§0.2, 0.10") beside the new citations. Checked against the finding: ModularCurves §0.10 is headed "Quotients by finite locally free subgroups", is stated "for a group scheme `G` as in §0.2" and proves the quotient a scheme "for `G` affine over `S`"; a proper `D` of positive dimension is not affine, so the correction stands. |
| pass a, F03 and pass b, C02 (descent of finiteness cited to SchemeAndStackFoundations §0.11) | repaired | §3.7: "`g` is finite, its base change along `E_k̄ → E`, which is surjective, flat and quasi-compact, being `g_k̄` (Tau Ceti `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`)". The instance is in `TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean` with the docstring "A morphism whose base change along a surjective, flat and quasi-compact morphism is finite is finite". It is on the needs lines of §§3.7 and 3.9 and in the unit for NeronModelsAndSemistableAbelianVarieties. `D ×_E E_k̄ = D_k̄`, so the base change is `g_k̄`. |
| pass b, F01 (the library does not have §3.9 or §2.5 (c′)) | repaired | Conventions: "proves the statements corresponding to §§1.1–3.8, with §2.5 (c) in place of (c′) … §2.5 (c′) and §3.9 are not in it"; the provenance opening says the same; item (4): "this roadmap alone also over every field in §3.9". Read again in PicardSchemes/ProjectSpec.lean: `JacobianRetract.retract` and `PicProjector.retract` bind `[Infinite k]` (OAI26lib lines 48 and 62), `PicVar` does not (line 36). |
| pass b, F02 (filed citation SchemeAndStackFoundations §4.6 re-pointed in the unit for NeronModelsAndSemistableAbelianVarieties) | repaired | Unit §3.15, route of (b′): "the torsor form is SchemeAndStackFoundations §4.6, and AlgebraicModuliForArithmeticGeometry §7.3 for proper `X`"; its needs line lists §4.6. |
| pass a, C01–C05; pass b, C01, C03, C04, N01, N02 | repaired, C04 of pass a partly (C01 below) | Provenance of §3.7 names the lemma RepresentsZero.exists_curve and the fields pointed and connected; of §1.1 names Lie.lean and Dual.lean; route of §3.8 (a) passes through "§2.3 for `(B, 0)`" and biduality; item (5) credits the dual to the library and cites JacobianChallenge §§E.3 and E.4; the docstring of `exists_lieEquiv_cohomology_one` says it is the value of the natural family at one pair; the Segre sentence of the unit §4.26 reads `ι ∘ φ_V = Segre ∘ (φ_(W₁), φ_(W₂))` in words; the bullet of §2.3 names ResolutionInPositiveCharacteristic §8.1, which at that roadmap's open head is headed "The statement (R₀)_k and (R)_k ⇒ (R₀)_k"; "§10.2 (a) of that roadmap" is now the full name; the contract says "named in Scope only". |
| pass a, N01 and N02; pass b, N03 (two adders of one id; needs lines by layer and title) | settled as not actionable | The reasons hold: which change merges first is not decided here, and the section check reads the layer form. N03 below repeats the one remark the overlap asks for. |

## C01 — The docstring of `Suggested.lean` still calls §3.8 (a) "the input of" a roadmap that does not exist yet

The README was corrected in round 1 to say that DivisorClassesOnSurfacesOverFiniteFieldsPartIII is
planned (Summary, Downstream consumers, Scope). The module docstring of `Suggested.lean` (line 41) keeps
"3.8 (a), the input of DivisorClassesOnSurfacesOverFiniteFieldsPartIII", in the present tense. That
roadmap is neither on main nor an open pull request; on the board it is a filed target with no design.
A reader of the Lean file alone takes it for an existing consumer. Write "the input of the planned
DivisorClassesOnSurfacesOverFiniteFieldsPartIII".

## C02 — The unit for GroupSchemesOverABase cites Brion's Lemma 2.9.1 for (i), and its own last Check shows that the lemma's proof does not give the bound as written

Nothing stated is wrong: clause (i) of §4.10 is true and the route of the unit proves it, reading the
nilpotency index over `k^perf`. But the citation "(Brion, …, Lemma 2.9.1 and Proposition 2.9.2,
p. 26)" stands directly after the statement, and a reader who opens the lemma finds a proof that takes
the index over `k` and then appeals to compatibility with field extensions (BRI16 lines 1235–1239). The
unit's Check on `{Y^p = tX^p}` is the instance where that reading fails (the group is reduced over `k`,
so the index over `k` is `1`). One clause would connect the two: after the citation, "whose proof reads
the bound after base change to a perfect field, as the route below does". The source issue is recorded
below.

## N01 — LefschetzPencilsAndVanishingCycles §3.10 on main already states one case of Poonen's theorem with Taylor conditions

Its first theorem ("Bertini with a Taylor condition at one point": a surface over a finite field, a form
not vanishing at a closed point, "taken from the source and … not derived in this section", with the
same locator, Poonen 2004, Theorem 1.2, p. 2) is the case `Z` one reduced point, `T` the nonzero values,
of clause (q) of the unit §4.26. It is a special case and not the statement the unit adds, so there is
no second owner; the unit would be easier to place for a reader if it said so in half a sentence.

## N02 — §3.9 states its three targets by reference to §§3.7 and 3.8, and its needs line lists §3.8 only

"the statement of §3.7 with `k` an arbitrary field" and "The routes of §§3.7 and 3.8": the route of
§3.7 is reused, not its result, so no dependency is lost and no cycle would arise from listing it
(§3.7 does not need §3.9). Listing §3.7, or marking it as used for the wording only, would match the
text.

## N03 — Two adders of one id

GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 are also added by other open pull
requests and board packages; the second to merge renumbers its addition and its citations.

## N04 — Two `cited_for` entries of the manifest name a section that does not cite the source

GAB01 and OAI26TCD carry `cited_for = ["3.8"]`; the README cites the first in Scope and the second in
the section on provenance, not in §3.8.

## Adversarial pass: declarations and targets

22 declarations of `Suggested.lean` (12 definitions, 10 theorems; the file has no `variable` block, so
every binder stands in the declaration's own signature and the elaborated types supplied for this head
show none dropped) and the one declaration of the unit for GroupSchemesOverABase. No Lean was run.

| Statement | Context (binders in scope) | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|---|
| `pointOver`, `transport`, `baseChangeEndo` (§1.1) | `k K : Type u`, fields, `i : k →+* K`, `σ.comp i = i` | elliptic `E`, `P = (x₀, y₀)`, `σ` an automorphism | `P ∘ Spec σ` is the ring map `x ↦ σx₀`, so coordinates `(σx₀, σy₀)`; `1 ⊗ σ` sends `x − x₀` to `x − σx₀` | both act through `Spec σ` in the same direction; `z ↦ O([z] − [O])` equivariant | none |
| `dualNumberPoint`, `reduction`, `lieScalar` (§1.1) | `k` a field, `G : Over (Spec k)` | `𝔾_m`: `t ↦ 1 + bε`; `μ_p` in characteristic `p` | `ε ↦ aε` gives `1 + abε`; `ε ↦ 0` gives `1`; `(1 + bε)^p = 1` for all `b`, so the kernel is `k` though `μ_p(k̄) = 1` | scalar multiplies `b` by `a`; `Lie(μ_p) = k` | none |
| group law is the addition of FunctorOfPoints §5.1 (§1.1) | `G` a group scheme, `v, w` in the kernel | `u = ι₁(v)·ι₂(w)` | `ε₂ ↦ 0`: `v·e = v`; `ε₁ ↦ 0`: `w`; `εᵢ ↦ ε`: `v·w` | holds | none |
| `IsAlgebraicallyTrivial` | `S` a scheme, `Y T : Over S`, `T` separated, locally of finite type, quasi-compact, connected | `L = 1`, `T` the unit, `s = t`; `O(1)` on `ℙ¹` | both restrictions `1`; fibres of a family over a connected base have constant degree, `1 ≠ 0` | trivial class passes, `O(1)` fails | none |
| `IsNeutral` | `K : Type u` algebraically closed, `t : Spec K ⟶ T.left` | `T = Spec k[ε]`; `T` without rational point | a geometric point of `Spec k[ε]` factors through `Spec k`; the quantifier runs over all geometric points, so the condition is not vacuous | as filed | none |
| `IsBased`, `IsPrimitive` | `x` a rational point; `[GrpObj B]` | `pr₂^*O(1)`, `pr₁^*O(1)` on `ℙ¹ × ℙ¹`; `E` with law of origin `O′ ≠ O` | pullbacks along `τ ↦ (x, τ)`: `O(1)` and `O`; at `(O′, O′)`: `P_(O′) = 2P_(O′)` forces `[O′] − [O] = 0` | first not based, second based; the moved law is not primitive | none |
| `Represents` and §1.2 (c) (vi) | `[GrpObj D]` | `X = Spec k`; `K` algebraically closed, `L` on `X_K` | `D = Spec k`, `P = 1`; `L` neutral on `X × Spec K` iff algebraically trivial (`F = K` one way; a connected variety with a rational point is geometrically connected the other way), and every class is based since `Pic Spec K = 0` | image of the evaluation is the algebraically trivial classes | none |
| §1.2 (d) against DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head of that roadmap | its "algebraic triviality", "`0`-families", "duals" | one family, a connected separated quasi-compact `K`-scheme locally of finite type, two `K`-points; restriction `0` on `{0} × T` and geometric fibres algebraically trivial; `0`-family, unique `f`, and `(1 × m)^*L = (1 × pr₁)^*L + (1 × pr₂)^*L` | the three clauses are `IsNeutral ∧ IsBased`, the universal property and `IsPrimitive` | none |
| `exists_represents` (§2.3) | `X` projective, smooth, geometrically connected, `x` | `Spec k`; `ℙ¹`; elliptic; singular Enriques in characteristic `2`; primitivity of `P` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂` projective, connected, not reduced; both sides of primitivity are based classes on `X × D × D` with classifying map `m` | holds; smoothness of `D` rightly not asserted | none |
| `exists_lieEquiv_cohomology_one` (§2.4 (a)) | `X` separated, locally of finite type, quasi-compact; `D` commutative; `hP` | `X = Spec k`; elliptic; nodal cubic `y² + xy = x³`; unit of `D` | `H¹ = 0`, `D(k[ε])` one point; `1 = 1`; tangent cone `y(y + x)`, two rational directions in every characteristic, `D = 𝔾_m`, `Lie = k`, `h¹ = 1`; `P|_(X×{e}) = 2P|_(X×{e})` so the class of the unit is `0` | holds for every variety; `reduction v = 1` is "restricts to the trivial class" | none |
| `exists_lieEquiv_cohomology_one_natural` (§2.4 (b)), `cohomologyOnePullback` | all pairs at once, `[IsMonHom g]`, `y ≫ u = x`, compatibility | `a = φ_X(c)`; the zero family | `(1 × (g ∘ a))^*Q = (1 × a)^*(u × 1)^*P = (u × 1)^*L_c = L_(u^*c)`; the zero family is natural but not injective for `H¹ ≠ 0` | holds; the clauses of (a) inside the statement exclude the zero family | none |
| scalar clause of §2.4 | `a ∈ k` | cocycle `1 + εc_ij` | pullback along `ε ↦ aε` is `1 + aεc_ij`, the class of `a·c`; `lieScalar a` is composition with the same map | same direction on both sides | none |
| §2.5 (a), (b) | `X` a smooth proper geometrically connected curve, `K` any field | `ℙ¹`; elliptic; `σ` not surjective | image `{0} = ker deg` on `ℤ`; `g(O([z])) = z`; pullback along a field embedding keeps the degree and fixes `[x′]` | holds over every `K` | none |
| `exists_zpow_eq_of_eulerDegree_eq_zero` (§2.5 (c′)) | `k` algebraically closed, `X` projective smooth connected, Krull dimension `1`, `n ≠ 0` | `n = −1`; `n = p` on a supersingular curve; `n = 0` | `M = L⁻¹`; `[p]` finite surjective so onto on `k`-points though `E[p](k) = 0`; `M⁰ = 1 ≠ L` in general | holds; `n ≠ 0` is needed and present | none |
| `exists_abelianQuotient` (§3.6 (a)) | `D` proper, geometrically connected, commutative | `μ_p/𝔽_p`; `α_p × E`; characteristic `0`; `D = Spec k` | `Q = 0`, structure map; `Q = E`, `D(k̄) = E(k̄)`; `D` smooth, `q = id`; `Q = 0` | holds | none |
| `exists_comp_eq_zpow_of_isFinite` (§3.6 (b)) | `D`, `A` proper, geometrically connected, commutative; `f` finite | `μ_p → Spec 𝔽_p`; `α_p → Spec k`; `pr₁ : E × E → E`; the route's arithmetic | `r = 0`, `r ∘ f = 0 = p·1`, so `n = p` and `n = 1` fails; same; `r ∘ pr₁` kills `{0} × E`, `n·1` does not; `q_A ∘ f ∘ (m·1_D) = φ ∘ q_D`, `r ∘ f = e ∘ s ∘ φ ∘ q_D = n′m·1_D`, and `s = ψ′ ∘ pr₁ ∘ π′` gives `s ∘ φ = ab·1_Q` | holds; finiteness needed and present | none |
| §3.7 and `exists_pointedCurve_finite` (§3.9 (a)) | `X` projective smooth geometrically connected, `D` proper, `hP` | `dim X = 0, 1`; `E₁ × {0} ⊂ E₁ × E₂`; kernel of `g` | `C = ℙ¹`, `D = E = Spec k`; `C = X`; `u^* : k² → k`, `g` a projection, not finite; `Ω_(D/E)` at `0` is dual to `ker Lie(g) = ker u^*` | injectivity on `H¹` gives unramified at `0`; holds | none |
| `exists_jacobianRetract` (§§3.8 (a), 3.9 (b)) | `A : AbelianVariety k`; `C`, `n` before `K` | `A = 0`; `A` elliptic; quantifier order | `C = ℙ¹`, `n = 1`; `C = A^∨`, `g₀` an isomorphism, `n = 1`; `g ∘ f = s(K) ∘ ret ∘ ev_Q ∘ g₀(K) = (s ∘ g₀)(K) = n` | holds; `C`, `n` independent of `K` | none |
| `exists_picVar` (§3.8 (b)) | `K` algebraically closed | `X = Spec k`; Enriques in characteristic `≠ 2` | `A = 0`, `Pic = 0`; `Pic⁰ = 0`, `Pic X_K` finitely generated so a divisible `A(K)` injecting into it is `0`, `2K_Y = 0` in the image, `K_Y` not | holds; `n = 2` needed there | none |
| `exists_picProjector` (§§3.8 (c), 3.9 (c)) | `K` algebraically closed | torsion `L`, `mL = ev_P(d)` | `u′^*(mL) = ev_Q(g₀d)`; `f(u′^*L) = ev_P(r(ret(ev_Q(g₀d)))) = ev_P(n₁d) = n₁m·L` | holds with `n = n₁m` | none |
| unit AlgebraicModuliForArithmeticGeometryPartII §2.13 | `X` proper, `H⁰ = k` | nodal cubic; elliptic `E` with `O(Δ − {O} × E)`; a discrete valuation ring `V ⊇ k` | `G⁰ = 𝔾_m`, not proper; fibre over `t` is `O([t] − [O])`, over `O` trivial; `X_V` regular and integral, special fibre an integral Cartier divisor, so `Pic X_V → Pic X_K` onto | smoothness needed in (i); (ii) by one family | none |
| unit GroupSchemesOverABase §4.10 | characteristic `p`, `G` of finite type | `μ_p`; `𝔾_a`; `α_p × E`; `{Y^p = tX^p}`, `t ∉ k^p`; `{Y^(p²) = tX^(p²)}` | `Q = 1`; `Q = 𝔾_a^(p)`; `k[x]/(x^p)` has `p`-th powers in `k`, so `Q = E^(p)`; reduced over `k`, `n = 1` gives `k[X^p]`; reduced over `k`, `n = 1` gives `v^p = tu^p`, not geometrically reduced, `n = 2` gives a line | the bound must be read over `k^perf`, as the unit says | none |
| unit NeronModelsAndSemistableAbelianVarieties §3.15 | `F` any field, `X` smooth projective geometrically connected, `x` | `d = 0, 1, 2`; the step `Y ⊂ X` | `C = ℙ¹`; `C = X`; `H¹(L^(−n)) = 0` gives `H⁰(O_X) → H⁰(O_Y)` onto and `H¹(O_X) → H¹(O_Y)` injective; `Hⁱ(Y, L^(−a))` lies between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i < d − 1` | holds, also with varying degrees `n_j ≥ max(2, m₀)` | none |
| unit SchemeAndStackFoundations §4.26 | `X` smooth projective geometrically connected, `dim X ≥ 1` | (p): `ℙ¹`, `n = 2`; (q): `Z = ∅`; `ℙ¹` with a first-order point; (p′): `X ⊆ ℙ^N` | `dim V = 1·2 = 2`, general member `x + y`; `#H⁰(∅) = 1`, density `ζ_U(m + 1)⁻¹`; `(q − 1)/q² · (1 − 1/q) = (q − 1)²/q³ = (1/q)(1 − 1/q)(1 − 1/q)`; `#T = q^N − q^(N − dim X) > 0` | holds; `dim X ≥ 1` needed and present | none |
| `TauCetiRoadmap.GroupSchemesOverABase.exists_abelianQuotient_of_isProper` | `p` prime, `CharP k p`, `G : Grp (Over (Spec k))`, proper, geometrically connected | against the unit's clause (ii) | projective; an abelian variety and a morphism of group objects, finite, flat, surjective, universally injective | same generality; no commutativity, as the unit says | none |

Headline theorems of the README (Summary): representability (§2.3), the tangent space with its
naturality (§2.4), abelian quotients and splitting (§3.6), Jacobian retracts, torsion classes and
projectors over every field (§§3.8 (b), 3.9), with the divisibility of §2.5 (c′). All are stated; §§3.7,
3.8 (a) and 3.8 (c) are the cases of infinite `k` of `exists_pointedCurve_finite`,
`exists_jacobianRetract` and `exists_picProjector`. No stand-in, no sorry'd data, no `set_option`, no
`lemma`. `exists_lieEquiv_cohomology_one` is the value of the natural family at one pair; it is the filed
form of the statement and its docstring says so (round 1, settled).

## Supplier citations

Every section of the README and the four units are new. "Found" is the heading on main unless a head is
named.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §§A.1, A.3, E.2 | yes | yes | Picard group; `eulerDegree`; projectivity of abelian varieties |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.1 | FunctorOfPoints §§4.4, 5.1 | yes | yes | `pointsFunctor_isLocallyRepresentable`; `tangentSpace`, module structure, `tangentSpaceEquivZariski` |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 | yes, at its open head | yes | compared clause by clause above |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 | yes | yes | separated, locally of finite type, quasi-projective pieces, field extension; constants |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership at every geometric point |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | open, quasi-compact, geometrically irreducible, field extension |
| §2.3 | SchemeAndStackFoundations §§0.11, 2.6 | yes | yes | `Γ(X_{k'}, O) = Γ(X, O) ⊗ k'`; flat base change |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.13 (unit) | unit of this package, id free (last unit on main is §2.12) | yes | (i) and (ii) |
| §2.4 | SchemeAndStackFoundations §§2.3, 2.11 | yes | yes | exact sequence of `H¹`; `hilbert90` |
| §2.4 | JacobianChallenge §A.1 | yes | yes | |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes | yes | degree; representability; degree-zero piece; neutral component; `[n]` finite locally free and surjective for `n ≠ 0` |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII §2.13 (unit) | unit | yes | (ii) |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes | yes | quotient with the predicates of §1.17; `smooth_of_charZero`; `exists_flat_closedImmersion_factorization` |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | |
| §3.6 | ModularCurves §0.2 | yes | yes | "a finite locally free commutative group scheme of rank `N` is killed by `N`" |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotients |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | isogenies; `abelianImage`; `poincareReducibility` |
| §3.6 | GroupSchemesOverABase §4.10 (unit) | unit, id free on main (last unit §4.9) | yes | (ii) |
| §3.7 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria`: unramified iff `Ω = 0` at the point; unramified implies locally quasi-finite |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §3.15 (unit) | unit, id free (last unit §3.14) | yes | (a) |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | `Pic^τ` of finite type, numerically trivial classes |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | `π₀` étale with kernel `G⁰` |
| §3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | dual as the neutral component of `Pic`; biduality by the switched Poincaré bundle |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.13 (unit) | unit | yes | (ii) |
| §3.9 | SchemeAndStackFoundations §0.11; JacobianChallenge §§E.3, E.4 | yes | yes | as in §§3.7, 3.8 |
| §3.9 | NeronModelsAndSemistableAbelianVarieties §3.15 (unit); SchemeAndStackFoundations §4.26 (unit) | units, ids free on main (last unit §4.25) | yes | (a′); (p′) |
| unit §2.13 | its own §§2.1, 2.2; AlgebraicModuliForArithmeticGeometry §7.6.1a; GroupSchemesOverABase §4.6 | yes | yes | |
| unit §2.13 | FunctorOfPoints §6.2 | yes | yes | `universallyClosed_iff_dvr`, finite type over a locally Noetherian target |
| unit §2.13 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| unit §2.13 | SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes | yes | "proper" among the seven properties; `picard_excision_sequence`; `IsRegular.of_smooth` |
| unit §4.10 | its own 4.5, 4.6 | yes | yes | Milne, Proposition 1.26 (a), is the locator §4.5 itself gives; the Check on `Y^p = tX^p` is in §4.5 |
| unit §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12 | yes | yes | universal homeomorphisms; Frobenius; generic flatness |
| unit §4.10 | JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli §A3.1; AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | `surjectiveHom_flat` is named in §A3.1 |
| unit §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 | yes | yes | `ample_serre_vanishing`; `cm_serre_duality` |
| unit §3.15 | SchemeAndStackFoundations §4.26 and AlgebraicModuliForArithmeticGeometryPartII §2.13 (units) | units | yes | (p), (p′); (i) |
| unit §3.15 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a; AlgebraicModuliForArithmeticGeometryPartII §2.1; GroupSchemesOverABase §4.6 | yes | yes | `picard_infinitesimal_lifting` |
| unit §4.26 | its own §4.13 | yes | yes | `bertini_smoothness`: infinite field, a generating system whose morphism is an immersion |

Citations outside needs lines, also resolved: GeometricSatakeAndFusion §4.9 (states the Frobenius image
over an algebraically closed field only, as the unit says); JacobianChallengePartII §4.1 (chains of
families); NeronModelsAndSemistableAbelianVarieties §3.10 (`JacobianIsogenyFactor`);
DivisorClassesOnSurfacesOverFiniteFields §§5.2, 10.6, 10.7 and its section "Abelian varieties in Jacobians
of curves" added to JacobianChallenge Layer E, at its open head (a closed immersion into a Jacobian, a
different statement from §3.8 (a)); ResolutionInPositiveCharacteristic §§8.1 and 9.4 at its open head;
SchemeAndStackFoundations §1.1 and AbelianSchemesAndArithmeticModuli §A6.30 (provenance). No cited
roadmap cites this one back. The three declined suppliers of the brief are not cited.

Pinned declarations found at the pins, by name and file: the eleven Tau Ceti names of the needs
line of §1.1, `TauCeti.geometricallyConnected_of_section`, `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor`,
`TauCeti.AlgebraicGeometry.picardScheme`, `AlgebraicGeometry.Scheme.Hom.cohomologyPullback`,
`TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyMap`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTrivialIso`, `TauCeti.derivationMulEquivTangentKer`,
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`,
`TauCeti.AlgebraicGeometry.IsRegular.of_smooth`; Mathlib
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`, `AlgebraicGeometry.smooth_of_grpObj`,
`AlgebraicGeometry.UniversallyClosed.of_comp_surjective`,
`AlgebraicGeometry.GeometricallyConnected.connectedSpace` with the fibre-product instances after it.
`TauCeti.AlgebraicGeometry.IsProjective` asks for a closed immersion into the projective bundle of a
finite-type quasi-coherent module, which over `Spec k` is a projective space, as the Conventions say;
`LineBundleClass.eulerDegree` is `χ(L) − χ(O_X)` with the truncation at degree `2`, defined for every
scheme over a field.

## Checks run

Direction of supply:

    depcheck: 118 roadmaps, 533 edges, 0 problem(s)

Needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
    sections: 0 finding(s) against 969a9843f9ee (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The pull request changes only the package folder (README.md, Suggested.lean, additions.json, the four
units and one Lean file under additions/, metadata.toml, sources.toml, three reports). No gap wording,
no pull-request number, no machine path and no line number of a source in the README, the Lean file,
the units or the manifest.

## Verified sound

- Declarations read: 22 of `Suggested.lean` and 1 of the unit for GroupSchemesOverABase, each against
  its README statement and its elaborated type; README targets read: 9 sections (§§1.1–3.9), every
  clause; units read: 4, whole.
- Checks tested: 49 (README 34, units 15), each recomputed; none false, none vacuous. The Checks that
  separate the definitions from their wrong variants (direction of the scalar action, direction of `σ`,
  basedness, neutrality, primitivity, the bound over `k^perf`) do separate them.
- Locators verified in the texts: KLE05 Theorem 5.4 (p. 37), Remark 5.6 and Exercise 5.7 (p. 39),
  Definition 5.9 (p. 41), Proposition 5.10 (pp. 41–42), Theorem 5.11 with (5.11.1) (p. 42) and (5.11.2)
  (p. 43); BRI16 Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2 and proof (p. 44); POO04
  Theorems 1.1 and 1.2 (p. 2), Lemmas 2.2 (p. 4), 2.4 and 2.6 (pp. 5–6), Theorem 3.1 (p. 9), Remark 2 after
  Theorem 3.7 (p. 11); MILJV Theorem 10.1 (printed p. 198, the next page headed 199); OAI26TCD Lemma
  13.1 and Proposition 13.2 (p. 62, proof to p. 63); OAI26lib PicardSchemes/ProjectSpec.lean (the three
  classes). 21 locators; all support what they are cited for. Remark 5.6 of KLE05 does state properness
  of `Pic⁰` for proper normal `X`, as the unit §2.13 says.
- Sibling and supplier citations checked: the 40 rows of the table above and the citations outside
  needs lines listed under it.
- Supplier additions: each unit is at the end of its layer with the next free id, in the supplier's
  style, with a needs line and no record line; each source locator in a unit is one that this README's
  References or the supplier's README gives; none of the four statements is stated on main (searched by
  object: properness of the identity component of a Picard scheme; Frobenius image over a general field;
  Poonen's theorem with Taylor conditions, of which one case is on main, N01; pointed curve sections).
- Ownership against open work: the closest roadmaps (DivisorClassesOnSurfacesOverFiniteFields and its
  addition to JacobianChallenge, at their open head; JacobianChallenge, JacobianChallengePartII,
  AbelianSchemesAndArithmeticModuli on main) were read for the objects of §§1.2–3.9; no second owner.
  No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
- Filed text: 9 sections compared (with the scope, status and conventions paragraphs and the three
  additions); departures: none. The row `corrected` for the filed §6 (b) (ModularCurves §0.10) was
  checked against its finding and stands. The filed statements for infinite `k` (§§7, 8 (a), 8 (c))
  stay as targets §§3.7, 3.8 (a), 3.8 (c) beside the added general forms of §3.9; §2.5 (c) stays beside
  (c′). The filed remark that geometric connectedness of the sections comes from an addition written
  elsewhere is carried by a direct derivation in the unit §3.15 from SchemeAndStackFoundations §2.6.

## Not verifiable

- No Lean was run in this pass (the brief allows none): that the file and the unit's declaration
  elaborate rests on the elaborated signatures supplied for this head, which cover `Suggested.lean`
  only. The unit's declaration was read against the header of the supplier's `Suggested.lean` (it
  imports Tau Ceti's abelian varieties and declares the universe at the top level).
- OAI26lib: of the files the section on provenance names, only PicardSchemes/ProjectSpec.lean was read
  in this pass; the statements about the others are records of the library, checked by the earlier
  passes, and no target rests on them.
- GAB01 is paywalled and recorded as uncertified; it is cited only as reported by POO04, Remark 2 after
  Theorem 3.7, which was read.
- The printed pages of the published versions of KLE05, BRI16 and POO04: the README cites the arXiv
  versions and says so.

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), proof, p. 26: the source says the image of a high Frobenius is reduced because nilpotents of the coordinate ring over the ground field die, then invokes field extensions; it should be read with the nilpotency bound taken after base change to a perfect field, where the image ring is a quotient by the killed elements; affects the proof.

## For the human reviewers

- **Licence.** `exists_picVar`, `exists_jacobianRetract`, `exists_picProjector` follow, clause for clause, the classes PicVar, JacobianRetract, PicProjector of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes/ProjectSpec.lean; the manifest records Apache 2.0.
- **Not tested.** The source with the largest share, OAI26lib, is a folder without a table of contents and one of its files was read in this pass; the arrangement was compared with KLE05 and with the needs lines only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0213895e10d3227e3db71e8f89d6f4230411187f", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
