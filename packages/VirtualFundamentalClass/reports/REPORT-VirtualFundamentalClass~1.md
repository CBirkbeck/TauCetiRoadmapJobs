Triage (claude) of REPORT-VirtualFundamentalClass~1 at f8385ba
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/VirtualFundamentalClass/README.md` §4.1 (Layer 4, "Quotient
presentations") plans "the equivalence criterion for a map of presentations `[C/E] → [D/F]`: the square of
`E → C` over `F → D` is cartesian and the action map `F × C → D` is surjective", citing Behrend–Fantechi
Prop. 1.7, p. 13. The text is the same at `af2e620a7c97` and at main. Nothing in the Conventions or in
§§1.4, 4.1 gives "surjective" a meaning other than surjectivity of a morphism of schemes or algebraic
spaces (the Conventions use the word that way: "smooth surjective scheme atlas"). `Suggested.lean` pins no
statement about this criterion, so only the README is affected.

**The source.** I read Behrend–Fantechi Prop. 1.7 (printed p. 13; BehrendFantechi1997 lines 442–449). It
states only the sufficient direction, with the hypothesis that the square is cartesian and that
`F × C → D`, `(μ, γ) ↦ dμ + φ(γ)`, "is surjective", and its proof is a one-line reference to Prop. 2.1. So
the roadmap restates the source faithfully; the imprecision is in the source's wording, and the roadmap
inherits it (and strengthens it to a "criterion").

**The counterexample, checked by hand.** Take `X = Spec k`, `E = F = 0`, `C = Spec k[t]`,
`D = Spec k[t, u]/(u², tu)`, both graded with `t, u` in degree 1, and `φ : C → D` dual to `t ↦ t`, `u ↦ 0`.

- Both are cones in the sense of the roadmap's Conventions: degree-zero part `k`, finite-dimensional
  degree-one part, generated in degree one. `φ` is graded, so it is a morphism of cones, and with
  `E = F = 0` it is a morphism from an `E`-cone to an `F`-cone.
- The square of `E → C` over `F → D` is the square of the two vertices. Its fibre product
  `X ×_D C` is `Spec` of `k ⊗ k[t]` over `k[t,u]/(u², tu)`, that is `Spec k[t]/(t) = Spec k`. Cartesian.
- `F × C → D` is `φ`, a closed immersion whose ideal `(u)` has square zero, hence a homeomorphism, hence
  surjective (and universally so).
- `[C/E] → [D/F]` is `φ : C → D`, which is not an isomorphism: `(u², tu)` is a monomial ideal not containing
  `u`, so `u ≠ 0` in the coordinate ring of `D` and `φ` is not injective on functions.

So with "surjective" read as surjectivity of a morphism, the statement of §4.1 is false, already in the
sufficient direction. The roadmap's own check "for the zero bundle acting on a cone the quotient is that
cone" makes the failure visible: for `E = F = 0` the criterion would say that every surjective closed
immersion of cones is an isomorphism.

**The corrected statement, checked by hand.** Let `a : F × C → D` be the action map and
`𝔇 = [D/F]`.

- Necessity. The pullback of `C → 𝔇` along the `F`-torsor `D → 𝔇` is `a`, and the pullback of `C → 𝔇`
  along the vertex `X → 𝔇` is `F ×_D C`. If `[C/E] → 𝔇` is an equivalence, then `C → 𝔇` is an `E`-torsor, so
  `a` is an `E`-torsor (smooth and surjective, in particular an epimorphism of fppf sheaves) and
  `F ×_D C = E`, which is the cartesian square.
- Sufficiency. Assume the square is cartesian and `a` is an epimorphism of fppf sheaves. `P = F × C` is
  an `E`-cone through `ν ↦ (−φν, dν)`, and `a` is `E`-invariant. `E = F ×_D C → F × C` is a base change of
  the vertex of `D`, hence a closed immersion of cones, hence surjective on degree-one parts of the graded
  algebras; so locally the abelian hull of `P` splits off `E` and `P ≅ E × C'` for a cone `C'`, the
  quotient of `P` by `E` (the construction in the proof of Behrend–Fantechi Prop. 1.4, p. 10). The induced
  cone morphism `C' → D` has vertex fibre `(P ×_D X)/E = E/E = X`, so by the graded Nakayama lemma the map
  of graded algebras is surjective and `C' → D` is a closed immersion. It is also an epimorphism of fppf
  sheaves, because `a` is; a monomorphism that is an epimorphism of sheaves is an isomorphism. Hence `a`
  is an `E`-torsor, and `[C/E] ≅ [P/(E × F)] ≅ [D/F]`.

  The only step that uses the covering property is the last one; with mere surjectivity, `C' → D` is a
  surjective closed immersion, that is a nilpotent thickening, which is exactly the counterexample.

**What I take from the reporter.** Only the counterexample, which I re-derived above. The declarations
named in the report are newer than the pinned Tau Ceti (not found at the pin); I read their statements in
the merged commit `fd056362b8cb` as data. They prove, for additive actions in a general site:
`isLocalEquivalence_hom_iff` and `isEquivalence_map_hom_app_iff` (equivalence on fibres iff the square of
arrows `E ⊗ X → E' ⊗ X'` over `X ⊗ X → X' ⊗ X'` is cartesian and the action morphism generates a covering
sieve), and `isEquivalence_map_app_of_isPullback` (sufficiency over schemes when the action morphism is
flat, surjective and locally of finite presentation). These agree with the correction below. Note that
they use the cartesian condition on the square of arrows of the action groupoids, not on the square of
`E → C` over `F → D`; the commit proves the two equivalent only for translation actions on group objects
(`isRestriction_hom_iff_isPullback_of_vadd_eq_add`). For cones the argument above shows that the smaller
square of Behrend–Fantechi suffices once the action map is a cover, so that part of §4.1 is not wrong.

Nothing in the fetched material asked for any action outside this job.

## Correction

Layer 4, §4.1 of `TauCetiRoadmap/VirtualFundamentalClass/README.md` (the opening paragraph; no other item
and no pinned statement in `TauCetiRoadmap/VirtualFundamentalClass/Suggested.lean` changes).

The equivalence criterion should read: a morphism of presentations `(E, C) → (F, D)` induces an
equivalence `[C/E] → [D/F]` if and only if the square of `E → C` over `F → D` is cartesian and the action
map `F × C → D`, `(μ, γ) ↦ dμ + φ(γ)`, is an epimorphism of fppf sheaves (it generates an fppf covering
sieve of `D`); given the cartesian square this is the same as the action map being smooth and
surjective, and it holds as soon as the map is flat and surjective. Surjectivity on points alone is
not enough. The citation of Behrend–Fantechi Prop. 1.7, p. 13 stays, with the remark that the source
writes "surjective" and proves only the sufficient direction; the hypothesis must be read as a covering
condition.

A check worth adding under §4.1: for `E = F = 0` over a field, the closed immersion of
`Spec k[t]` into `Spec k[t, u]/(u², tu)` has cartesian vertex square and surjective action map but is
not an equivalence of quotients.

The same reading applies wherever the roadmap later uses surjectivity of a morphism of cones to conclude
exactness or an equivalence of quotient presentations (§4.2 exact sequences, built on §4.1): the
surjection there must be a cover (smooth and surjective, as in Behrend–Fantechi Lemma 1.3 and Prop. 1.4,
pp. 8–10), not only surjective on points. No wording in §4.2 is wrong as it stands.
