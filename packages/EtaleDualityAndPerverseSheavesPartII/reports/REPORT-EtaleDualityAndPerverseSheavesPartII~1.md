Triage (claude) of REPORT-EtaleDualityAndPerverseSheavesPartII~1 at df368a3
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is present unchanged on main, in Layer 0, §0.1 of
`TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/README.md` (interface list, sixth item). The
definition it refers to is in the opening paragraph of §0.1: f : X → Y is maximally ℓ′-finite if
(a) κ(η)/κ(f(η)) is finite for every maximal point η of X, and (b) every maximal point μ of Y in the
image of f has a maximal point η of X above it with [κ(η) : κ(μ)] ∈ ℓ′. Maximal dominance is a
separate predicate and is not part of it. The item states stability under composition with no
hypothesis on either map. `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` has
no declaration for this item, so only the README is concerned.

**The definition is the source's.** It agrees with ILO-final-II, Définition 1.1.8 (ILO-final-II
lines 72–75), so this is not a `wrong-definition` case: the definition stays, the composition claim
is what fails.

**The source does not make the composition claim.** I read both versions:

- ILO14, Exposé II, Proposition 1.2.7 (ILO14 lines 1264–1265) asserts stability under base change
  only. The citation in the anchor covers the base-change half and nothing else.
- The only composition statement in §1 is inside the proof of Proposition 1.2.6 (ILO14 lines
  1255–1256; ILO-final-II lines 133–134): the composite of two maximally finite *dominant* morphisms
  of finite type is again such. That is the case ℓ = 1 with maximal dominance assumed.
- ILO-final-II, Remarque 2.3.2 (i) (lines 277–279) records that the generating families of the
  topology are not stable under composition; it is about the families, not this predicate, and I do
  not rest the verdict on it.

**Counterexample for condition (b), checked by hand.** ℓ = 2, X = Spec ℚ(i), Y = Spec ℚ ⊔ Spec ℚ(i),
Z = Spec ℚ, f the inclusion of the second summand, g the structure map.

- f: the one maximal point of X has trivial residue extension; the only maximal point of Y in the
  image of f is Spec ℚ(i), with degree 1 above it. So f is maximally 2′-finite.
- g: both residue extensions are finite (degrees 1 and 2); the maximal point of Z has the point
  Spec ℚ of Y above it of degree 1. So g is maximally 2′-finite.
- g ∘ f: the maximal point of Z is in the image and the only point above it has degree 2 ∉ 2′.

All three schemes are finite reduced ℚ-schemes, hence objects of alt/Spec ℚ, and f, g are morphisms
of alt/Spec ℚ (so both are maximally dominant). The claim therefore fails inside alt/S as well: the
defect is that f misses a maximal point of Y, not a lack of dominance.

**Counterexample for condition (a), checked by hand.** ℓ = 1, Z = 𝔸²_k, Y = Bl_0 𝔸², ξ the generic
point of the exceptional divisor, X = Spec κ(ξ) ⊔ Y with f : X → Y the evident map, g : Y → Z the
blow-up. The maximal points of X are the point Spec κ(ξ) (trivial residue extension over ξ) and the
generic point of Y (trivial), so f is maximally finite; g is birational, so maximally finite. Under
g ∘ f the maximal point Spec κ(ξ) goes to the origin with residue extension κ(ξ)/k = k(t)/k, which
is not finite. Here f is not maximally dominant (ξ is not a maximal point of Y).

**The corrected statement is true** (my proof). Let f : X → Y, g : Y → Z be maximally ℓ′-finite, f
maximally dominant, and every maximal point of Y in the image of f.
(a) For η maximal in X, f(η) is maximal in Y, so κ(η)/κ(f(η)) and κ(f(η))/κ(g(f(η))) are both finite.
(b) Let μ be a maximal point of Z in the image of g ∘ f. It is in the image of g, so there is a
maximal ν of Y over μ with [κ(ν) : κ(μ)] ∈ ℓ′. By hypothesis ν is in the image of f, so there is a
maximal η of X over ν with [κ(η) : κ(ν)] ∈ ℓ′. Degrees multiply, and ℓ′ is closed under products (ℓ
prime; all positive integers for ℓ = 1; {1} for ℓ = ∞).
Both extra hypotheses are needed, by the two counterexamples.

**What I take from the reporter.** The two counterexamples (re-verified above) and the name of the
proved replacement. I read the merged commit 7bb4b0f of `TauCetiProject/TauCeti` as data: in
`TauCeti/AlgebraicGeometry/Morphisms/MaximallyPFinite.lean`,
`AlgebraicGeometry.Scheme.Hom.IsMaximallyPFinite.comp` has hypotheses `g.IsMaximallyPFinite P`,
`f.IsMaximallyPFinite P`, `f.IsMaximallyDominating` and `genericPoints Y ⊆ range f`, and concludes
`(f ≫ g).IsMaximallyPFinite P`. That matches the statement proved above. The declaration is newer
than the roadmap's pin (the pinned Tau Ceti has no `IsMaximallyPFinite`); I did not elaborate it.

**Uses inside the roadmap are unaffected.** §0.2 and §0.3 compose proper *surjective* maximally
ℓ′-finite morphisms of alt/S; surjectivity gives the image hypothesis and morphisms of alt/S are
maximally dominant (ILO II 1.1.10), so the corrected statement covers them. The base-change half of
the item is ILO14 II 1.2.7 and is not in question.

## Correction

One item changes: Layer 0, §0.1, sixth item of the interface list in
`TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/README.md`. It should say, in substance:

- The predicate of maximal ℓ′-finiteness of a morphism. It is stable under base change in alt
  (ILO II 1.2.7). It is stable under composition g ∘ f when f is maximally dominant and every
  maximal point of the target of f lies in the image of f; in alt/S, where every morphism is
  maximally dominant (ILO II 1.1.10), this holds in particular for f surjective or dominant.
  Without the image condition composition fails already in alt/Spec ℚ for ℓ = 2:
  Spec ℚ(i) → Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ.

The ℚ(i) example (and, if wanted, the blow-up example showing that maximal dominance of f is needed
for the finiteness condition outside alt/S) belongs in the **Checks** list of §0.1. Once the pin
includes it, the item can name `AlgebraicGeometry.Scheme.Hom.IsMaximallyPFinite.comp`.

No other item, no definition and nothing in
`TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` needs to change.
