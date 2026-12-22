### 1.10 Powers and composites of relatively very ample line bundles

Prove that relative very ampleness through trivial projective bundles of finite rank is stable under positive powers and under composition. Let `f:X→Y` and `g:Y→Z` be morphisms of schemes, I and J finite sets, `a:X→P^I` and `b:Y→P^J` morphisms to projective spaces over ℤ such that `(f,a):X→Y×P^I` and `(g,b):Y→Z×P^J` are immersions, `L=a*O(1)`, `N=b*O(1)` and `n≥1`. Let `v:P^I→P^{I_n}` be the n-th Veronese embedding, `I_n` the set of monomials of degree n in the variables indexed by I (the closed immersion of `Proj` of the n-th Veronese subring, which is `P^I`, given by the surjection onto that subring from the polynomial ring on `I_n`), and `σ:P^I×P^J→P^{I×J}` the Segre embedding; both are closed immersions, with `v*O(1)≅O(n)` and `σ*O(1)≅O(1)⊠O(1)`. Then `(f,v∘a):X→Y×P^{I_n}` is an immersion with `(v∘a)*O(1)≅L^n`, and `(g∘f,σ∘(a,b∘f)):X→Z×P^{I×J}` is an immersion with `(σ∘(a,b∘f))*O(1)≅L⊗f*N`. So L^n is very ample relative to f, and `L⊗f*N` is very ample relative to `g∘f`, in the sense of §1.4, each through an immersion into a trivial projective bundle of finite rank.

Here f and g are arbitrary morphisms of schemes; no properness or finiteness hypothesis is needed.

For the proof, the Veronese embedding is a closed immersion by SchemeAndStackFoundations §0.3 (a surjection of graded algebras generated in degree one), with Tau Ceti's `AlgebraicGeometry.Proj.veroneseIso` identifying `Proj` of the Veronese subring with `P^I`, and the Segre embedding is Tau Ceti's `AlgebraicGeometry.Proj.segre` (a closed immersion, `AlgebraicGeometry.Proj.isClosedImmersion_segre`). Then `(f,v∘a)` is `(id_Y×v)∘(f,a)`, and `(g∘f,a,b∘f)` is the composite of `(f,a)` with the base change `(g,b)×id` of `(g,b)`, followed by `id_Z×σ`; base changes and composites of immersions are immersions (Mathlib `AlgebraicGeometry.IsImmersion`), as in the closed-immersion case of Stacks, Morphisms, Lemma 29.44.7 (01WE).

*Needs:* §1.4, SchemeAndStackFoundations §0.3, Mathlib `AlgebraicGeometry.IsImmersion`, Tau Ceti `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`, `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre`, `AlgebraicGeometry.Proj.veroneseIso`.

**Checks.**

- For `X=Y=P¹_k`, f the identity, a the identity and n=2, `(f,v∘a)` is the graph of the conic embedding of `P¹_k` in `P²_k`, with `L²=O(2)`.
- For the blow-up `p:R→P²_k` of a k-point with exceptional curve E, `L=p*O(1)⊗O(−E)` is very ample relative to p (the pencil of lines through the point embeds R in `P²_k×P¹_k` over `P²_k`) but has square 0, so it is not very ample over k; with `N=O(1)` very ample over k, `L⊗p*N=p*O(2)⊗O(−E)` is very ample over k, of square 4−1=3.
