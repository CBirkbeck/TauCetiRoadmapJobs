<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8031194578 -->
Review (claude) of 485308d

Verdict: needs_changes

**Source independence:** 11 passages compared with 6 sources, none shared (the longest common runs are formulas and the hypotheses of Poonen's Theorem 1.2); largest share KLE05, 9 of 26 locators in the README and its units; contents compared with KLE05 §5: independent (its order 5.4, 5.9, 5.10, 5.11 against §1.1, §1.2, §2.3, §2.4, which use 5.11, 5.9, 5.4, 5.11, and Layer 3 has no counterpart there).

**Research link:** the Jacobian retract and the Picard functor of a pointed variety are inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2015, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only that library states. Field: algebraic geometry. Refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Poonen, Ann. of Math. 160 (2004); Brion, arXiv copy. Venues from the texts and the manifest. No author matches the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The naturality statement §2.4 (b) is statable at the pins, and the module docstring's reason for leaving it out is refuted by the pinned Tau Ceti

   A reader of `Suggested.lean` is told that the roadmap's acceptance test cannot express "naturally in
   pointed maps", the clause of the first headline of the Summary that §3.7 uses to turn injectivity of
   `u^*` on `H¹(O)` into finiteness of `g`; so the finished roadmap would be tested on §2.4 (a) alone, which
   the zero comparison between unrelated pairs does not distinguish from a natural one.

   The docstring (module docstring, "Not statable at the pins", lines 40–46) gives two reasons. The second,
   that the statement needs "an identification of the cohomology of the pulled-back structure sheaf
   `u^* O_X` with that of `O_Y`", is not so at the pin: Tau Ceti has
   `AlgebraicGeometry.Scheme.Hom.cohomologyPullback` (TauCeti/AlgebraicGeometry/Cohomology/Pullback.lean),
   `TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyMap` (TauCeti/AlgebraicGeometry/Cohomology/LongExactSequence.lean)
   and `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTrivialIso`
   (TauCeti/AlgebraicGeometry/LineBundle/Functoriality.lean, already imported). The first, that naturality
   needs the canonical comparison map as a construction, is true of a per-pair existential, as the docstring
   says, but not of one existential over the whole family. I added the following to a copy of the file,
   with the two imports `TauCeti.AlgebraicGeometry.Cohomology.Pullback` and
   `TauCeti.AlgebraicGeometry.Cohomology.LongExactSequence`; it elaborates under the defaults (ten `sorry`
   warnings, no other message):

   ```lean
   def pullbackH1 {S : Scheme.{u}} {X Y : Over S} (v : Y ⟶ X) :
       Scheme.Modules.Cohomology (InvertibleSheaf.trivial X.left).obj 1 →+
         Scheme.Modules.Cohomology (InvertibleSheaf.trivial Y.left).obj 1 :=
     (Scheme.Modules.cohomologyMap (InvertibleSheaf.pullbackTrivialIso v.left).hom.hom 1).comp
       (AlgebraicGeometry.Scheme.Hom.cohomologyPullback v.left (InvertibleSheaf.trivial X.left).obj 1)

   theorem exists_natural_lie (k : Type u) [Field k] :
       ∃ φ : ∀ (X : Over (Spec (.of k))) (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (D : Over (Spec (.of k)))
           [GrpObj D] (P : LineBundleClass (X ⊗ D).left), Represents X x D P →
           (Multiplicative (Scheme.Modules.Cohomology (InvertibleSheaf.trivial X.left).obj 1) →*
             (dualNumberPoint k ⟶ D)),
         (∀ X x D [GrpObj D] P h, Function.Injective (φ X x D P h) ∧
           ∀ w, reduction w = 1 ↔ w ∈ Set.range (φ X x D P h)) ∧
         ∀ (X Y : Over (Spec (.of k))) (x : 𝟙_ _ ⟶ X) (y : 𝟙_ _ ⟶ Y) (D E : Over (Spec (.of k)))
           [GrpObj D] [GrpObj E] P Q (hP : Represents X x D P) (hQ : Represents Y y E Q) (v : Y ⟶ X)
           (_ : y ≫ v = x) (g : D ⟶ E) [IsMonHom g]
           (_ : LineBundleClass.pullback (Y ◁ g).left Q = LineBundleClass.pullback (v ▷ D).left P) c,
           φ Y y E Q hQ (Multiplicative.ofAdd (pullbackH1 v c.toAdd)) = φ X x D P hP c ≫ g := by
     sorry
   ```

   The statement is true by the route of §2.4: for `w ∈ D(k[ε])`, the class of `g ∘ w` under `Q` is
   `(1 × w)^*(1 × g)^*Q = (1 × w)^*(u × 1)^*P = (u × 1)^*` of the class of `w` under `P`, and the units
   sequence is natural under `u × 1`. The clause on the first line of the conjunction is needed: without
   it the family of trivial maps satisfies the naturality (`1 ≫ g = 1`).

   The smallest change: state §2.4 (b) in `Suggested.lean` in this form (with the hypotheses on `X` and `D`
   and the scalar clause that `exists_lieEquiv_cohomology_one` carries, and the map `u^*` on `H¹(O)` as a
   definition with a real body), give it its name in §2.4 (b) of the README, and delete the paragraph "Not
   statable at the pins" from the module docstring. `exists_lieEquiv_cohomology_one`, the filed form of
   §2.4 (a), stays beside it.

**Summary.** The package needs one change before it is accepted: the naturality of the tangent-space
isomorphism, §2.4 (b), a headline of the Summary and the input of the finiteness argument of §3.7, is
declared "not statable at the pins" in `Suggested.lean`, but it can be stated in a dozen lines with
declarations the pinned Tau Ceti has, and a copy of the file with the statement added elaborates. The
mathematics of the nine sections and of the four supplier units was recomputed and found sound, every
sampled locator holds, and the file elaborates with `sorry` as its only warning. There are three small
corrections and four format notes, none blocking.

## C01 — Six *Needs:* lines cite a whole layer of a supplier where one new section is used

The *Needs:* lines of §§2.3, 2.5, 3.6, 3.7, 3.8 and 3.9 name `AlgebraicModuliForArithmeticGeometryPartII
Layer 2`, `GroupSchemesOverABase Layer 4`, `NeronModelsAndSemistableAbelianVarieties Layer 3` and
`SchemeAndStackFoundations Layer 4` (lines 290, 375, 436, 469–470, 521–522 and 554), while the routes, the
Dependencies paragraphs and the contracts use exactly §2.13, §4.10, §3.15 and §4.26. Work is scheduled
from the *Needs:* lines, so §2.3, say, would wait for all of Layer 2 of
AlgebraicModuliForArithmeticGeometryPartII, including its sections on Brauer obstructions and numerical
local systems, which it does not use. Once the four units stand in their suppliers, write the exact ids
on these lines (`AlgebraicModuliForArithmeticGeometryPartII §2.13`, `GroupSchemesOverABase §4.10`,
`NeronModelsAndSemistableAbelianVarieties §3.15`, `SchemeAndStackFoundations §4.26`). In §3.7 the route
does not use §2.13 itself (properness of `D` is a hypothesis and `E` comes from §2.3), so that item can
go from its line.

## C02 — The route of §3.9 replaces a clause (b) that the routes of §§3.7 and 3.8 never use

The route of §3.9 (line 547) takes "NeronModelsAndSemistableAbelianVarieties §3.15 (a′) and (b′) in
place of (a) and (b)", but the route of §3.7 uses only §3.15 (a) and proves finiteness itself from §2.4,
and the route of §3.8 uses §3.15 only through §3.7. A reader looks for the step where (b) entered and
finds none; likewise the contract for that roadmap (lines 791–794) gives the finiteness clause "for
§§3.7, 3.8 and 3.9". Say "(a′) in place of (a)" and, in the contract, that §3.15 (b) and (b′) are the
form of the finiteness statement on the Picard schemes themselves, whose argument §3.7 repeats for an
arbitrary representing pair.

## C03 — "The nodal cubic" has representing group `𝔾_m` only when its node is split

The Check of §2.4 (lines 340–342) and the Examples of Layer 2 (line 390) say that for the nodal cubic
with a smooth rational point `D = 𝔾_m`. Over a field `k` that is not algebraically closed a nodal cubic
whose tangent directions at the node are conjugate (`y² = x³ + ax²`, `a` a non-square) has for `Pic⁰`
the norm-one torus of `k(√a)`, not `𝔾_m`. The values the Check computes (`Lie(D) = k`, `h¹ = 1`) hold in
both cases. Name the curve (`y² = x³ + x²`) or write "a one-dimensional torus, `𝔾_m` when the node is
split".

## N01 — "gains" in the Summary reads as a narrative of the change

"which gains properness of its identity component", "which gains the abelian quotient", "which gain
hypersurface sections" (lines 34–40) describe the suppliers before and after this roadmap; once the
sections stand there, "which proves" or "whose §2.13 proves" says the same without a before.

## N02 — The docstring of `exists_abelianQuotient` attributes the statement to Brion's Theorem 5.2.2

That theorem is about equivariant compactifications; the statement is a step of its proof for proper `G`
(BRI16 lines 2076–2086). The README and the unit say "Theorem 5.2.2 and its proof"; the docstring would
say the same.

## N03 — Two of the new ids are also taken by other open work

`GroupSchemesOverABase §4.10` is also added by the open pull request that adds
TwistedBundlesAndHermitianPencils (multiplication by an invertible integer), and
`SchemeAndStackFoundations §4.26` by those that add ResolutionInPositiveCharacteristic,
TwistedBundlesAndHermitianPencilsPartII and one more, each on another subject: the second to merge
renumbers its addition and its citations.

## N04 — The reference for BRI16 gives the series without volume or year

"Proc. Sympos. Pure Math.;" in the References and in the manifest's venue: the volume and year of the
published version would let a reader find it.

## Questions for the author

- `GroupSchemesOverABase §4.10 (ii)` is stated in characteristic `p` only, and §3.6 (a) of this roadmap
  adds the case of characteristic `0` (Cartier's theorem, where the quotient is the identity). Would a
  text on group schemes over a field not state (ii) in every characteristic, so that §3.6 (a) is its
  citation with commutativity added? I did not raise it: the filed text files the two in this division.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 transport and action of `σ` | elliptic `E`, `P = (x₀, y₀)`, `σ` | `a ∘ Spec σ` is the ring map `x ↦ σ(x₀)`; `id × Spec σ` sends the ideal `(x − x₀, y − y₀)` to `(x − σx₀, y − σy₀)` | both give `σP`: evaluation is equivariant, as the Check says | none |
| §1.1 `Lie` | `𝔾_m`; `μ_p` in char. `p`; `Spec k` | `{1 + bε}`, `(1+bε)(1+b′ε) = 1 + (b+b′)ε`, `ε ↦ aε` gives `1 + abε`; `(1+bε)^p = 1` for all `b`, so `Lie(μ_p) = k` while `μ_p(k̄) = 1`; `0` | Checks true; a definition by points fails on `μ_p` | none |
| §1.2 (a) algebraic triviality, neutral, based | `ℙ¹ × ℙ¹` with `pr₂^*O(1)`, `pr₁^*O(1)` | first: fibres trivial, restriction to `{x} × T` is `O(1) ≠ 0`; second: restriction trivial, fibre degree `1`, a connecting family has constant degree `0` | neutral not based; based not neutral | none |
| §1.2 (b) primitivity | `E`, `P = O(Δ − {O}×E − E×{O})`, law with origin `O′ ≠ O` | at `(O′, O′)`: `P_(O′) = 2·P_(O′)`, so `O([O′] − [O]) = 0`, false | the shifted law is excluded | none |
| §1.2 (c) (vi) | `K` algebraically closed, `T = Spec K` | every class on `X′` is based (`Pic Spec K = 0`); neutral at `t = id` gives algebraic triviality over `K`; the converse by base change of a connected variety with a rational point | image is the algebraically trivial classes | none |
| §1.2 (c) (vii), second clause | `T` geometrically connected, `F` zero at a rational `t₀` | over `K`: `F_K` on `X_K × T_K` joins `F_t` to `0` through the `K`-points `t`, `t₀` | neutral | none |
| §1.2 (d) | the open head of DivisorClassesOnSurfacesOverFiniteFields, §10.4 | its `0`-family: zero on `{0} × T` and algebraically trivial at every `Ω`-point; its `Dual(D, L)`: `0`-family, unique `f`, `(1×m)^*L = (1×pr₁)^*L + (1×pr₂)^*L` | the same four clauses as `Represents` at `x = 0` | none |
| §2.3 `exists_represents` | `Spec k`; `ℙ¹`; elliptic; Enriques, char. 2, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂`, finite, connected, not reduced | holds; smoothness rightly not claimed | none |
| §2.3 route | a `T`-point of `G` | lies in the open `G⁰` iff every geometric point does; a fibre lies in `G⁰(Ω)` iff algebraically trivial (§2.13 (ii), which needs only `X_Ω` proper with `H⁰ = Ω`) | `G⁰` represents `Pic⁰_x` | none |
| §2.4 (a) | `Spec k`; elliptic; `E₁×E₂`; `y² = x³ + x²`; Enriques, char. 2 | `0 = 0`; `1 = 1`; `2 = 2`; `Lie(𝔾_m) = k`, `h¹ = 1`; `Lie(μ₂) = k`, `h¹ = 1` | holds without smoothness or properness | C03 (name the curve) |
| §2.4 (a) route | a class on `X[ε]` trivial on `X` | based since `Pic Spec k[ε] = 0`; neutral since a geometric point of `Spec k[ε]` factors through `Spec k`; kernel of `Pic X[ε] → Pic X` is `H¹(X, O_X)` by the split units sequence | `Lie(D) = H¹(X, O_X)`, scalars through `ε ↦ aε` | none |
| §2.4 (b) | `w ∈ D(k[ε])`, compatible `(u, g)`; the family of trivial maps | class of `g ∘ w` under `Q` equals `(u × 1)^*` of the class of `w` under `P`; the trivial family satisfies naturality alone | true; statable only together with the clauses of (a) | R01 |
| §2.5 (a), (b) | `ℙ¹`; elliptic with origin `x` | image `{0}`, `g = 0`; `g(O([z])) = z` since `O([z]) − [x′]` has degree `0`; `σ` fixes `[x′]` and preserves degree | retraction additive and equivariant | none |
| §2.5 (c′) | `n = 0`; supersingular `E`, `n = p` | `M⁰ = 1` (excluded by `n ≠ 0`); `[p]` finite surjective, so onto on `k̄`-points although `E[p](k̄) = 0` | holds for every `n ≠ 0` | none |
| §3.6 (a) | `μ_p / 𝔽_p`; `α_p × E`; char. 0 | `Q = 0`; `Q = E`, `D(k̄) = E(k̄)`; `D` smooth, `q = id` | holds | none |
| §3.6 (b) | `μ_p → Spec 𝔽_p`; `pr₁ : E×E → E` | `r = 0`, `r ∘ f = 0 = p·1`, so `n = p` and not `1`; `r ∘ pr₁` kills `{0}×E`, `n·1` does not | `n ≠ 1` in general; finiteness needed | none |
| §3.6 (b) arithmetic | `r = e ∘ s ∘ q_A ∘ (m·1_A)` | `q_A f (m·1_D) = q_A f e q_D = φ q_D`; `r f = e s φ q_D = n′ e q_D = n′m·1_D`; `s = u ∘ p` with `p ∘ incl_B = N`, `u ∘ φ₀ = M`, `s φ = NM` | `n = n′m ≠ 0` | none |
| §3.7 | `dim X = 0, 1`; `E₁×{0} ⊂ E₁×E₂` | `C = ℙ¹`, `D = E = Spec k`; `C = X`, `g` an isomorphism; `u^* : k² → k`, `g` the projection, not finite | injectivity on `H¹` is what gives finiteness | C01 (its *Needs:*) |
| §3.8 (a) | `A = 0`; `A = E₀` | `B = Spec k`, `C = ℙ¹`, `n = 1`; `C = E₀^∨`, `g₀` an isomorphism, `n = 1`; in general `g f = s ∘ ret ∘ ev ∘ g₀ = s g₀ = n` | holds | none |
| §3.8 (b) | `Spec k`; Enriques, char. ≠ 2 | `A = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K_Y = 0` in the image, `K_Y` not | `n = 2` needed | none |
| §3.8 (c) | torsion `L`, `mL = ev_P(d)` | `u′^*(mL) = ev_Q(g₀ d)`, `m·ret(u′^*L) = g₀ d`, `f(u′^*L) = ev_P(r g₀ d) = n₁ m L` | `n = n₁m` | none |
| §3.9 | `A = 0` over `𝔽_q`; Poonen's Theorem 3.1 | `C = ℙ¹`, `n = 1`; for each `d` a hypersurface that no form of degree `≤ d` cuts smoothly (POO04 line 474) | degrees must depend on `X` | C02 (its route) |
| Unit §2.13 (i) | nodal curve; DVR `V ⊇ k`, `k = k̄` | `G⁰ = 𝔾_m`, not proper; `X_V` regular, integral, special fibre an integral Cartier divisor, so `Pic X_V → Pic X_K` onto; the `V`-point lies in the open and closed `G⁰` | smoothness needed; valuative criterion holds | none |
| Unit §2.13 (ii) | `E`, `O(Δ − {O}×E)`; rigidifying a family | fibre at `t` is `O([t] − [O])`, trivial at `O`; the twist by `pr_T^*(F|_({x}×T))` changes a fibre over a rational point by a class on `Spec k`, zero | one family suffices | none |
| Unit §4.10 (i) | `μ_p`; `𝔾_a`; `{Y^p = tX^p}`, `t ∉ k^p` | `Q = 1`; `Q = 𝔾_a^(p)`; reduced over `k`, over `k^perf` the equation is `(Y − t^(1/p)X)^p`, index `p`, `n = 1`, image `Spec k[X^p]` inside the twist `(Y′ − tX′)^p = 0` | the bound on `n` is read over `k^perf` | none |
| Unit §4.10 (ii) | `α_p × E` | image of `F` is `E^(p)`; `G → Q` finite as a corestriction of the finite `F` into a closed subscheme; ample pulls back to ample along an affine map | holds without commutativity | none |
| Unit §3.15 (a) | `d = 0, 1, 2`; step `X ⊃ Y` | `H¹(X, L^(−n)) = 0` for `1 < d`: `H⁰(O_X) → H⁰(O_Y)` onto and `H¹(O_X) → H¹(O_Y)` injective; `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i + 1 < d` | induction closes with `n₀ = max(2, m₀)` | none |
| Unit §4.26 (p) | `ℙ¹`, `n = 2` | `V` = `l·H⁰(O(1))`, dimension `2`; member `x + y`, smooth of dimension `0` for `y ≠ x` | holds | none |
| Unit §4.26 (q), (p′) | `Z = ∅`, `T = {0}`; `ℙ¹` with the first-order point; `X ⊆ ℙ^N`, `dim X = m` | `1·ζ_U(m+1)⁻¹`; `#H⁰(Z) = q²`, `#T = q − 1`, `ζ_(𝔸¹)(2)⁻¹ = 1 − 1/q`, density `(q−1)²/q³`; `#T = q^N − q^(N−m)`, `0` for `m = 0` | agrees with POO04 Theorems 1.1, 1.2; `dim X ≥ 1` needed | none |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §§A.1, A.3, E.2 | yes | yes | `LineBundleClass` with pullback; `eulerDegree` and its invariance under field extension; projectivity of abelian varieties |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 | yes, at its open head | yes | packages, their uniqueness, `0`-families and `Dual` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 | yes | yes | disjoint union of open quasi-projective subschemes; `X → Spec H⁰` a contraction |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit`: with a section and `O_T → (f_T)_* O_(X_T)` an isomorphism for every `T`, `Pic_(X/B)(T) ≅ ker σ_T^*` naturally in `T`; the route supplies the hypothesis from `H⁰(X, O_X) = k` and flat base change |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership tested at geometric points |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | open, quasi-compact, geometrically irreducible, commutes with field extension |
| §2.3 | SchemeAndStackFoundations §§0.11, 2.6 | yes | yes | `Γ(X_k′, O) = Γ(X, O) ⊗ k′`; flat base change |
| §§2.3, 2.5, 3.7, 3.8 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (§2.13) | the unit | yes | C01 |
| §2.4 | SchemeAndStackFoundations §§2.3, 2.11 | yes | yes | `exact_sequence` of `H¹`; `hilbert90` with the Zariski clause |
| §2.4 | JacobianChallenge §A.1 | yes | yes | |
| §2.5 | JacobianChallenge §§A.3, D.4–D.7, E.7 | yes | yes | the standing curve there is smooth, proper, geometrically connected of dimension one; D.6 asks a rational point, given |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes | yes | finite-type quotient satisfying the quotient predicates; `smooth_of_charZero`; `exists_flat_closedImmersion_factorization` |
| §3.6 | JacobianChallenge §§E.2, E.7; ModularCurves §0.2; SchemeAndStackFoundations §1.17 | yes | yes | killed by its rank is stated in §0.2 |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | image, faithfully flat onto it, complement up to isogeny |
| §§3.6, 3.8 | GroupSchemesOverABase Layer 4 (§4.10); §4.8 | the unit; yes | yes | C01 |
| §§3.7, 3.9 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria`; finiteness descends as proper and affine do (both listed as local on the base for the fpqc topology) |
| §§3.7, 3.8, 3.9 | NeronModelsAndSemistableAbelianVarieties Layer 3 (§3.15) | the unit | yes | C01, C02 |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5; JacobianChallenge §§E.3, E.4 | yes | yes | numerically trivial classes; dual and biduality by the switched Poincaré bundle |
| §3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | E.3: the dual abelian variety with its Poincaré bundle normalised on both zero sections; E.4: biduality by the switched Poincaré bundle, over every field, so over finite `k` as §3.9 uses them |
| §3.9 | SchemeAndStackFoundations Layer 4 (§4.26) | the unit | yes | C01 |
| unit §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a; GroupSchemesOverABase §4.6; FunctorOfPoints §6.2; PurityForFlatCohomology §7.4 | yes | yes | discrete valuation rings suffice for finite type over a Noetherian base; regular local rings factorial |
| unit §2.13 | SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes | yes | `picard_excision_sequence` gives the surjection for locally factorial `X` |
| unit §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12; JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli §A3.1; AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | relative Frobenius; `generic_flatness`; `surjectiveHom_flat`; `amplePowersAndFixedTwists` |
| unit §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.26 | yes (4.26: the unit) | yes | `ample_serre_vanishing`, `cm_serre_duality` |
| unit §3.15 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a; AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13; GroupSchemesOverABase §4.6 | yes (2.13: the unit) | yes | |
| unit §4.26 | SchemeAndStackFoundations §4.13 | yes | yes | `bertini_smoothness` for a generating system whose morphism is an immersion |

No supplier cites a new section, so no cycle among sections arises; the units add the edges
NeronModelsAndSemistableAbelianVarieties → GroupSchemesOverABase and → AlgebraicModuliForArithmeticGeometryPartII,
AlgebraicModuliForArithmeticGeometryPartII → GroupSchemesOverABase, FunctorOfPoints and
PurityForFlatCohomology, and GroupSchemesOverABase → JacobianChallenge and
AlgebraicModuliForArithmeticGeometry, all between roadmaps on main.

The dependency check: `depcheck: 113 roadmaps, 513 edges, 0 problem(s)`. The section check:
`sections: 0 finding(s)` against main at 9f030c76cf5e, DivisorClassesOnSurfacesOverFiniteFields read at
the head of the open pull request that adds it. No UPWARD, CYCLE, UNRESOLVED or HELD line.

## Verified sound

- **Principles.** No route-specific shortcut (every statement over an arbitrary field, §3.9 with finite
  fields), no re-planned roadmap, no upward or cyclic supply, no algorithm, no sorry'd data, no
  `set_option`; `metadata.toml` has `topic = "math.AG"` and `core = true`.
- **Elaboration.** `Suggested.lean` elaborates at the pins with nine `declaration uses 'sorry'` warnings
  and nothing else. The eleven definitions have real bodies; every hypothesis is in the declaration's own
  signature (no `variable` block), compared declaration by declaration with the README.
- **Padding.** Each of the nine theorems was tried with `rfl`, `infer_instance`, `simp` and `trivial` on
  a copy: all nine fail. None restates a definition, mirrors a Check or treats a boundary case.
- **Headlines.** From the Summary: representability (§2.3, `exists_represents`); tangent space (§2.4 (a),
  `exists_lieEquiv_cohomology_one`; (b) is R01); abelian quotient and splitting (§3.6,
  `exists_abelianQuotient`, `exists_comp_eq_zpow_of_isFinite`); Jacobian retracts (§3.9 (b),
  `exists_jacobianRetract`), with `exists_picVar`, `exists_pointedCurve_finite`, `exists_picProjector`
  and `exists_zpow_eq_of_eulerDegree_eq_zero`. Nine of ten stated.
- **Names.** The twenty backticked names the README gives as this roadmap's own are all declared. Opened
  at the pins: `TauCeti.AlgebraicGeometry.IsProjective` (Morphisms/Projective.lean, a closed immersion
  into the projective bundle of a finite-type module, so over `Spec k` a closed subscheme of a projective
  space), `LineBundleClass.eulerDegree` (LineBundle/Degree.lean), `AbelianVariety` (proper, geometrically
  integral group scheme), `AbelianVariety.TangentSpace` (the Zariski tangent space at the origin) and
  `finrank_tangentSpace_eq_dim`, `Smooth.geometricallyIntegral_of_section`,
  `TauCeti.geometricallyConnected_of_section`, `rigidifiedPicardFunctor`, `picardScheme`,
  `IsRegular.of_smooth`, `Scheme.Modules.Cohomology`; Mathlib
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
  `AlgebraicGeometry.GeometricallyConnected.connectedSpace` (it asks the morphism to be open),
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`, `AlgebraicGeometry.smooth_of_grpObj`,
  `AlgebraicGeometry.UniversallyClosed.of_comp_surjective`, `TrivSqZeroExt.map`,
  `CategoryTheory.Sheaf.H`.
- **Supplier units.** Each of the four goes to the end of its layer under the next free id (§2.12, §4.9,
  §3.14 and §4.25 are the last units; no sentence of the suppliers mentions 2.13, 4.10, 3.15 or 4.26), in
  the form of the layer's last unit, with no record line, no gap wording and no hidden text; each cites
  sources only by locators this README or the supplier gives (Milne's Proposition 1.26 (a) is in
  GroupSchemesOverABase §4.5). The declaration of §4.10 (ii) appended to the supplier's `Suggested.lean`
  elaborates: 26 `sorry` warnings against 25 before, no other message.
- **Sources at their locators (9 targets sampled, all sections).** KLE05 Theorem 5.4 (p. 37, line 1788:
  projective for `X` projective, geometrically integral and geometrically normal), Remark 5.6 (p. 39),
  Exercise 5.7 (p. 39), Definition 5.9 (p. 41, chains of families with geometric end points; the README
  says its form is the one-step one), Proposition 5.10 (pp. 41–42), Theorem 5.11 with (5.11.1), (5.11.2)
  (pp. 42–43). BRI16 Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2 and proof (pp. 44–45).
  POO04 Theorems 1.1, 1.2 (p. 2), Lemmas 2.2, 2.4, 2.6 (pp. 4–6), Theorem 3.1 (p. 9), Remark 2 after
  Theorem 3.7 (p. 11, citing Gabber without a number). MILJV Theorem 10.1 (p. 198) and proof
  (pp. 198–200, infinite field). OAI26TCD Lemma 13.1 (p. 62), Proposition 13.2 (pp. 62–63), and the five
  differences the README lists against its proof. OAI26lib, PicardSchemes/ProjectSpec.lean: the classes
  PicVar, JacobianRetract (with `[Infinite k]`, `n` before `K`) and PicProjector have the hypotheses and
  quantifier order of §3.8 (b), (a), (c).
- **Duplication.** LefschetzPencilsAndVanishingCycles §3.10 on main quotes a special case of Poonen's
  Theorem 1.2 (a surface, a section missing one closed point), not the theorem nor the pointed form;
  GeometricSatakeAndFusion §4.9 has the Frobenius image over an algebraically closed field only;
  JacobianChallengePartII §4.1 has algebraic equivalence by chains. The section E.8 that
  DivisorClassesOnSurfacesOverFiniteFields adds to JacobianChallenge (a closed immersion of `A` into the
  Jacobian of a complete-intersection curve of `A^∨`, infinite field) is another statement than
  NeronModelsAndSemistableAbelianVarieties §3.15 (every smooth projective pointed `X`, a finite
  homomorphism), and the README's Scope says so.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields (open; Layer 10 and its two additions), TwistedBundlesAndHermitianPencilsPartII (open; its additions to SchemeAndStackFoundations), JacobianChallenge, JacobianChallengePartII, AbelianSchemesAndArithmeticModuli (main); nothing shared: the dual and the Jacobian are JacobianChallenge's and cited, `Dual(D, L)` is DivisorClassesOnSurfacesOverFiniteFields §10.4's and compared in §1.2 (d).
- Downstream use: the Jacobian retract (§3.8 (a), which the filed target of DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses, and §3.9 (b)), 7 clauses: abelian variety `A` → Tau Ceti `AbelianVariety`; pointed curve `C` → Mathlib and Tau Ceti predicates; `n ≠ 0` → `ℤ`; `A(i)` → `pointOver` (§1.1); `Pic C′` → `LineBundleClass` of the pullback; equivariance → `transport`, `baseChangeEndo` (§1.1); `g ∘ f = n` → the group of points. Stated as `exists_jacobianRetract`; it elaborates with no hypothesis beyond the README's.
- Downstream use: representability (§2.3), 5 clauses: `X` projective, smooth, geometrically connected → `IsProjective`, `Smooth`, `GeometricallyConnected`; `x` → a morphism from the unit; `D` → `GrpObj`, `IsCommMonObj`; `P` → `LineBundleClass (X ⊗ D).left`; represents → `Represents` (§1.2). Stated as `exists_represents`.
- Filed text: 9 numbered sections, with the scope, status, convention and end-goal paragraphs, compared; departures: none. Two things a reader of the filed text will notice, neither a departure: the filed route of §6 (b) took its quotient from ModularCurves §0.10, which constructs the quotient for the group schemes of its §0.2 and proves representability for affine `G`, so it does not cover the proper `D`; the package takes it from GroupSchemesOverABase §§4.1 and 4.9, and no statement changes. Addition 3 (c) of the filed text (board issue 41544) is carried as §3.8 (a), in this roadmap and not in the unit for NeronModelsAndSemistableAbelianVarieties, with the reason in Scope. The filed §§1(a), 1(e), 2, 3(b), 5(b), 12(b) of Part I are followed to §§10.1, 10.2, 10.4, 10.6 and 10.7 at its open head.

Source independence: 11 passages compared with 6 sources, none shared (the longest common runs are formulas and the hypotheses of Poonen's Theorem 1.2); largest share KLE05, 9 of 26 locators in the README and its units; contents compared with KLE05 §5: independent (its order 5.4, 5.9, 5.10, 5.11 against §1.1, §1.2, §2.3, §2.4, which use 5.11, 5.9, 5.4, 5.11, and Layer 3 has no counterpart there).

Research link: the Jacobian retract and the Picard functor of a pointed variety are inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2015, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only that library states. Field: algebraic geometry. Refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Poonen, Ann. of Math. 160 (2004); Brion, arXiv copy. Venues from the texts and the manifest. No author matches the pull request's.

## Not verifiable

- GAB01: paywalled, recorded as uncertified; cited only through Poonen's report of it, which I read.
- OAI26lib: only PicardSchemes/ProjectSpec.lean is at hand. The statuses of the provenance section for
  the other files ("no class argument", closed terms, instance arguments) are carried from the filed text
  and were not checked against the files.
- The venues of KLE05, BRI16, POO04 and MILJV were read from the texts themselves and the manifest, not
  from the publishers' pages.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records the two OpenAI sources (a public code repository under Apache 2.0, not refereed) with licence class `author-page`, and MILJV, read from its author's own page, with `open-repository`.
- Reuse: §3.8 (a)–(c) and the theorems `exists_jacobianRetract`, `exists_picVar`, `exists_picProjector` have the hypotheses and quantifier order of the classes JacobianRetract, PicVar, PicProjector of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes/ProjectSpec.lean; names and carriers differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "485308da81578daf966672b549f99cb70e3fa182", "job": "REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
