# Repair report: FIX-DESIGN-TriangulatedGenerationAndDecompositionsDictionary~4

Files changed: `packages/TriangulatedGenerationAndDecompositionsDictionary/design/README.md` (one
bullet of `## Conventions`). `design/plan.json` and `sources.toml` are unchanged. The review has one
finding (F01), no small corrections and no format notes. There is no `Suggested.lean` at the design
stage, so nothing was elaborated and no `#check` comparison applies.

## F01 (P2) — applied

Conventions, Hom-finiteness Witness: "D^b(coh X) of a projective scheme over k is Hom-finite;
D^b(mod k[ε]) is not" → "D^b(coh X) of a smooth projective scheme X over k is Hom-finite, since Ext
groups of coherent sheaves on it are finite-dimensional and vanish above dim X. Smoothness matters:
Spec k[ε] is projective over k, but D^b(coh Spec k[ε]) = D^b(mod k[ε]) is not Hom-finite".

Verification of the finding. Spec k[ε] is the closed subscheme x² = 0 of A¹ ⊂ ℙ¹, so it is
projective over k. On an affine Noetherian scheme coherent sheaves are finitely generated modules,
so D^b(coh Spec k[ε]) = D^b(mod k[ε]). The periodic resolution ⋯ → k[ε] → k[ε] → k with every map
multiplication by ε gives, after Hom(−, k), zero differentials, so Ext^m(k, k) = k for every m ≥ 0
and ⊕ₘ Hom(k, Σᵐ k) is infinite-dimensional. The old sentence therefore contradicted itself, as the
review says.

Why the new sentence is true. For X smooth projective over k, each Ext^m(F, G) of coherent sheaves
is finite-dimensional (the local-to-global spectral sequence, with coherent Ext sheaves and finite
cohomology on a proper scheme). Splitting X into its connected components, each smooth projective
of pure dimension at most dim X, Serre duality gives Ext^m(F, G) ≅ Ext^(d−m)(G, F ⊗ ω)^∨ on a
component of dimension d, which vanishes for m > d. Bounded complexes have finitely many cohomology
sheaves, so the truncation triangles give finite total dimension. The new second sentence names
Spec k[ε] as projective and not smooth, so the Witness now separates the right hypothesis from its
plausible wrong variant (projective alone).

Pattern. I searched the README and the plan for every other claim about Hom-finiteness or about
D^b(coh X) of a projective scheme:

- Summary, exceptional-collections headline: Hom-finiteness is a hypothesis, no claim about
  schemes; unchanged.
- 3.1, opening paragraph ("For T Hom-finite over an algebraically closed field this means
  End(E) = k"): a finite-dimensional division algebra over an algebraically closed field is k;
  true, unchanged.
- 3.1(iii), (vi): Hom-finiteness is a hypothesis; unchanged.
- 3.2 Remark ("For a projective variety X over a field and a collection of perfect complexes, the
  hull is right admissible"): true without smoothness, since Hom(E, Σᵐ F) = H^m(X, E^∨ ⊗ F) with
  E^∨ ⊗ F bounded coherent when E is perfect, and such cohomology on a projective scheme is
  finite-dimensional and vanishes outside finitely many degrees; unchanged.
- 3.2 opening paragraph and the Layer 3 Examples (del Pezzo of degree one, 1-nodal): ask only for a
  right admissible hull; unchanged.
- 4.1 geometric case: already assumes X smooth projective; unchanged.
- plan.json: no copy of the Witness (its keys are `roadmap`, `title`, `parent`, `summary`,
  `baseline`, `layers`, `suppliers`, `consumers`, `gaps`; the Hom-finiteness strings in layer 2 are
  hypotheses and the smooth projective one in layer 3 is the ⊠ hypothesis of 4.1); unchanged.

## Adversarial pass on the changed sentence

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Hom-finite: smooth projective X | X = Spec k, dim 0 | D^b(coh X) = D^b(k); Hom(V, Σᵐ W) = ⊕ᵢ Hom(Hⁱ V, H^(i+m) W), nonzero for finitely many m, each finite-dimensional | holds | none |
| Hom-finite: smooth projective X | X = ℙ¹, F = O, G = O(−2) | Ext⁰ = H⁰(O(−2)) = 0, Ext¹ = H¹(O(−2)) = k, Ext^m = 0 for m ≥ 2 > dim X = 1 | holds, vanishing above dim X | none |
| Hom-finite: smooth projective X | X = ℙ¹ ⊔ ℙ², not equidimensional | Ext decomposes over the components; vanishing above 1 and above 2 respectively, so above dim X = 2 | holds | none |
| Hom-finite: smooth projective X | X = ∅ | D^b(coh ∅) = 0, all Hom spaces 0 | holds trivially | none |
| non-example: projective, not smooth | X = Spec k[ε] | Ext^m(k, k) = k for every m ≥ 0, sum infinite-dimensional | not Hom-finite, as stated | new clause names it projective |
| non-example: singular projective curve | nodal cubic, k(p) at the node | Ext^m(k(p), k(p)) ≠ 0 for all m ≥ 0 (the local ring is not regular, so k(p) has infinite projective dimension) | not Hom-finite; not covered by the new sentence | none |
| smooth but not proper | X = A¹ | Hom(O, O) = k[x], infinite-dimensional | not Hom-finite; excluded by "projective" | none |
| regular, not smooth (imperfect k) | X regular projective over k = 𝔽_p(t) | Ext sheaves vanish above dim X, cohomology above dim X, so Ext^m = 0 for m > 2 dim X and each is finite-dimensional | Hom-finite; the sentence states sufficiency only, so no conflict | none |
| 3.2 Remark, singular X | nodal cubic, E = O, F = k(p) | Hom(O, Σᵐ k(p)) = H^m(k(p)) = k for m = 0, 0 otherwise | finite, as the Remark says | none |

## Checks

Dependency check, run after the edit:

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD or CYCLE line for this roadmap.

## For the maintainer

- The changed sentence cites no other roadmap, so no supplier citation changed and the citation
  table is not needed this round. No new construction was added, so no ownership search against
  open pull requests was needed.
- No supplier addition and no gap; `gaps` in the plan stays empty.
- The review's question for the human reviewers (whether tilting objects of a triangulated category
  belong with TiltingTheory) is a maintainer's decision; nothing was changed because of it.
- No name that other roadmaps cite changed.
