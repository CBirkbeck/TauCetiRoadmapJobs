Verdict: design
Name: WeightedResolutionCharacteristicZero
Base: none
Owner: none

# Weighted resolution in characteristic zero: the invariant and canonical centre of an ideal, the drop of the invariant, principalization and resolution by stack-theoretic weighted blow-ups

**Why a new roadmap.** Nothing on main, at the head of an open roadmap pull request, on the board or
in the pinned libraries plans the invariant of Abramovich–Temkin–Włodarczyk, the saturated coefficient
algebra `G(I, a)`, the maximal admissible centre `J(I)`, the drop of the invariant under the weighted
blow-up of that centre, or the principalization and resolution functors that iterate it (searches in
`reports/TARGET-WeightedResolutionCharacteristicZero.md`). ResolutionOfSingularitiesCharacteristicZero
(on main) owns the classical algorithm: marked ideals, presentations, an invariant that records the
history of exceptional divisors, ordinary blow-ups in smooth centres with normal crossings, and the
extension to quasi-excellent schemes; it states no weighted blow-up, no stack and no admissible centre
of maximal invariant, and its scope fixes "one blowup construction throughout". The weighted theory is
a different algorithm with a different output class (smooth Deligne–Mumford stacks), so it does not
continue that roadmap in its direction: it reuses that roadmap's order, derivative ideals and tangent
ideals and builds a separate theory on them. The board design WeightedBlowUps owns the blow-ups,
valuative `ℚ`-ideals and centres used here and names "the invariant, admissibility in the resolution
algorithm, maximal contact, coefficient ideals and the resolution theorem" as outside it; the open
targets WeakFactorizationOfBirationalMaps, ToroidalEmbeddings and ToroidalSemistableReduction and the
design NormalizedLinksAndModelFunctions plan birational cobordisms, toroidal embeddings, semistable
reduction and spaces of valuations, which are other objects. So the verdict is a new design, not a
duplicate, a Part II or a merge.

## Scope

The roadmap owns, over a field `k` of characteristic zero:

- the saturated coefficient algebra `G(I, a) ⊆ 𝒪_Y[T]` and the coefficient ideal `C(I, a) = G_{a!}` of
  an ideal on a smooth `k`-scheme, their compatibility with smooth pullback, the identities between
  their graded pieces and derivatives, and their homogeneity (invariance under change of maximal
  contact);
- the criterion of admissibility of a reduced centre through its weighted blow-up and the weak
  transform `E^{−ℓ}·I·𝒪_{Y′}`;
- the invariant `inv_I(p)`, its independence of choices, constructibility, upper semicontinuity and
  invariance under smooth morphisms; the well-ordered sets `Γ_n` of its values; the characterisation
  of the centre at a point as the unique admissible centre of maximal invariant; the global maximal
  admissible centre `J(I)` and its compatibility with smooth morphisms; their extension to smooth
  Deligne–Mumford stacks of finite type over `k`;
- the drop of the maximal invariant under the blow-up of the reduction of `J(I)` (and of its root
  stacks), principalization of nowhere-zero ideals on smooth Deligne–Mumford stacks of finite type
  over `k`, and its functoriality for smooth morphisms;
- embedded resolution of DM pairs without history (Abramovich–Temkin–Włodarczyk, cited as ATW,
  Theorem 1.2.2, Corollary 1.2.3), the re-embedding principle, non-embedded resolution of reduced
  pure-dimensional Deligne–Mumford stacks of finite type over `k`, and the stabilisers of the output
  together with the abelian quotient singularities of its coarse space when the ambient space is a
  scheme.

Stated elsewhere and consumed: the order of an ideal, derivative ideals and their iterates, the tangent
ideal and the existence of order-one elements in it (ResolutionOfSingularitiesCharacteristicZero);
valuative `ℚ`-ideals, preimages, centres, reduced centres, the unit centre, admissibility of a centre as
a definition, weighted blow-ups of centres over schemes and over Deligne–Mumford stacks, root stacks
along the exceptional divisor, charts, coarse spaces and strict transforms (WeightedBlowUps); algebraic
and Deligne–Mumford stacks, their points, properties of morphisms, root stacks, quasi-coherent sheaves
and coarse moduli spaces (SchemeAndStackFoundations Layer 1); reduced and regular stacks and closed
substacks with their ideals (StackPointsAndResidualGerbes Layer 0).

Not in this roadmap (named by locator only, as filed): coarse resolution through relative
destackification (ATW, Theorem 8.1.3, whose proof applies the preprint Bergh–Rydh, Theorem (7.1)); the
destackification of the output for a pair of schemes (ATW §1.6, asserted without proof; Bergh 2017,
Theorem 1.2 needs a standard pair, and the closed immersion `X_n ⊂ Y_n` is not a smooth morphism, so its
functoriality does not apply); the logarithmic variant (Quek; Abramovich–Quek), for a later roadmap after
ToroidalEmbeddings and the weighted toroidal blow-ups that WeightedBlowUps leaves to a later part; the
excellent Deligne–Mumford champs of McQuillan; the preprints of Włodarczyk (cobordant resolution) and of
Abramovich–Belotto da Silva–(Quek–)Temkin–Włodarczyk; the classical algorithm, normal crossings
principalization and quasi-excellent schemes (ResolutionOfSingularitiesCharacteristicZero); weak
factorization; foliations (AlgebraicFoliations and a later roadmap); positive and mixed characteristic
(Temkin 2023, Example 6.4.17: for `x² + y²z` over a perfect field of characteristic 2 the local centres
exist along the pinch locus and do not glue); computational implementations.

### Decisions taken in triage

- **D1. Class of spaces for the local theory.** ATW use "smooth variety" without a definition, and
  Quek, §2, takes a `k`-variety to be integral, separated and of finite type. Every statement of the
  filed Layers 1–3 is Zariski-local on `Y` (the invariant is pointwise; the global centre of 3 (g) is
  glued by the local uniqueness of 3 (d)), and the carriers of WeightedBlowUps 5.1, 5.2 and 6.5 are
  stated on regular Noetherian schemes, component by component. So the targets of the local theory are
  stated for **smooth `k`-schemes of finite type** (not necessarily connected or separated); the
  printed case of a smooth variety is a specialisation. Quasi-compactness is kept: it is what makes
  `max inv_I` exist, `inv_I` being constructible with values in a well-ordered set.
- **D2. Stacks.** The stack-level targets are stated for Deligne–Mumford stacks smooth and of finite
  type over `k`, as in ATW, Definition 1.2.1 and §6.3. ATW print "smooth stack" in Remark 5.1.4,
  Theorem 6.1.1 (3) and Theorem 6.2.1, but their proofs pass to étale covers by schemes. The extension
  to smooth algebraic stacks by descent along smooth atlases (every ingredient is compatible with
  smooth surjective morphisms) is not a target: no consumer asks for it and no source proves it; a
  design may add it with a written route. Theorem 8.1.1 prints "stack"; its argument uses étale-local
  embeddings, and it is read for Deligne–Mumford stacks, as filed.
- **D3. Pairs with a component inside `X`.** The steps of Layer 5 are stated for `X` nowhere dense in
  `Y`. ATW's Theorem 1.2.2 also admits `X` containing components of `Y` (invariant `()` there, ideal
  zero, blow-up empty); that case reduces to the nowhere-dense one by deleting those components, which
  is what the step does (the blow-up of the zero Rees algebra is empty, WeightedBlowUps 4.1). Stated as
  a Check, not as a separate target.
- **D4. Normalisation.** ATW, Definition 5.1.1 (2), prints `a_i = b_i / ∏_{j<i} b_j!`. The recursion
  printed right after it (`inv_{I[1]}(p) = (a_1, inv_{I[2]}(p)/(a_1 − 1)!)`), the example of ATW §7.1
  (`a_2 = 180/4! = 15/2`), Quek, Definition 6.2, and Temkin 2023, §6.4.18, use `(b_j − 1)!`; the
  printed form would give `a_2 = 180/5! = 3/2 < a_1 = 5`, against `a_1 ≤ a_2`. The roadmap uses
  `a_i = b_i / ∏_{j<i} (b_j − 1)!` and records the correction. In ATW, Theorem 1.2.2 (3), the base
  change printed as `×_Y Y_1` is read as `×_Y Y′`.
- **D5. Items filed as "to be established before design", settled here.**
  (i) *Coefficient ideals.* The ideal `Σ_{j<a} D^j(I)^{a!/(a−j)}` of the worked examples of
  ResolutionOfSingularitiesCharacteristicZero lies in `C(I, a)`: the summand `D^j(I)^{a!/(a−j)}` is a
  product of `a!/(a − j)` factors of weight `a − j`, of total weight `a!`. The inclusion is strict for
  `I = (x⁴, y³) ⊆ k[x, y]`, `a = 3`: `D(I) = (x³, y²)`, `D²(I) = (x², y)`, and
  `x⁷y = x⁴·x³·y ∈ I·D(I)·D²(I)` has weight `3 + 2 + 1 = 6`, while the monomial ideal
  `I² + D(I)³ + D²(I)⁶` has no generator dividing `x⁷y` (its generators with `y`-degree at most one are
  `x⁸`, `x⁹`, `x¹²` and `x¹⁰y`).
  (ii) *Isomorphism over the smooth locus.* Under the hypotheses of Corollary 1.2.3 (1), let `Y°` be the
  complement of the non-smooth locus of `X`. On `X ∩ Y°`, smooth of codimension `c`, the invariant is
  `(1, …, 1)` (`c` entries) everywhere (3 (f) below), so the first centre of `(X ∩ Y°, Y°)` is all of
  `X ∩ Y°` and `F(X ∩ Y°, Y°)` is empty; Corollary 1.2.3 (2) for the open immersion `Y° → Y` then says
  that every step of `F(X, Y)` has empty centre over `Y°`, so `X_n → X` is an isomorphism over the
  smooth locus. This is now a target (T10), resting on 3 (f).
  (iii) *Blow-up of a reduced centre on a Deligne–Mumford stack.* Owned by the WeightedBlowUps design:
  6.5 (last item: the blow-up of the Rees algebra the `R_{J_U}` define, through 4.7 and 3.5), with that
  design's declared gap on graded algebras over stacks.
  (iv) *Destackification of the output for pairs of schemes* (filed 6 (c)) stays named, for the reason
  given under Scope.
- **D6. Ownership of definitions shared with WeightedBlowUps.** The invariant of a centre (filed 2 (b))
  and admissibility of a centre for an ideal (filed 2 (e), ATW Definition 2.4.1 (2)) are WeightedBlowUps
  6.5; the unit centre is WeightedBlowUps 6.5's zero valuative ideal `0 = v(𝒪_Y)`, presented by the
  family `(1)` (ATW and Quek write it `(1)`); preimages under smooth morphisms of smooth `k`-schemes with
  several components are WeightedBlowUps 5.2 (second item) and 6.5 (third item). This roadmap consumes
  them and owns the admissibility *criteria* (through the blow-up, through coefficient ideals) and
  everything about centres of maximal invariant.

## Final targets

Standing hypotheses: `k` a field of characteristic zero; `Y` a smooth `k`-scheme of finite type (D1)
for T1–T7, a Deligne–Mumford stack smooth and of finite type over `k` for T7 (stack part)–T12; `I` a
coherent ideal of `𝒪_Y`; `p` a point. The filed item each target carries is given in brackets; the
design numbers its own sections by their mathematics.

- **T1 — the coefficient algebra** [1 (b)–(d)]. For an integer `a ≥ 1`, `G(I, a)` is the graded
  subalgebra of `𝒪_Y[T]` generated by the `D^i(I)·T^{a−i}`, `0 ≤ i ≤ a − 1`, with graded pieces `G_j`,
  and `C(I, a) = G_{a!}` (ATW, Definition 4.1.1; for `a = 1`, `G_j = I^j`). Prove: for a smooth morphism
  `Y_1 → Y`, `D^i`, `G(·, a)` and `C(·, a)` commute with pullback (ATW §4.1, after Definition 4.1.1); and,
  when `a` is the largest order of `I` on `Y`, `D(G_{j+1}) = G_j` for all `j ≥ 0`, `ord_p(G_j) = j` for
  `j ≥ 1` at every `p` with `ord_p(I) = a`, a maximal contact element of `(I, a)` at `p` is one of
  `(G_j, j)`, and `(D^i(G_N))^N ⊆ (G_N)^{N−i}` for `0 ≤ i < N` when `N = a!` or `N = r·lcm(1, …, a)`
  with `r ≥ a − 1` (Quek, Lemma 5.4 (iii), (iv), (viii) and Corollary 5.5, for the trivial logarithmic
  structure; Kollár, Seattle lecture, Proposition 99, which ATW cite as the book's Proposition 3.99).
- **T2 — homogeneity** [1 (e)]. If `I` has order at most `a` on `Y`, `x_1`, `x′_1` are maximal contact
  elements of `(I, a)` at `p` (sections of `D^{a−1}(I)` of order one at `p`) and `x_2, …, x_n ∈ 𝒪_{Y,p}`
  complete both to regular systems of parameters, there are a scheme `Ỹ`, a point `p̃` and morphisms
  `φ, φ′ : Ỹ → Y`, étale at `p̃` with `φ(p̃) = φ′(p̃) = p`, such that `φ^*x_1 = φ′^*x′_1`,
  `φ^*x_i = φ′^*x_i` for `i ≥ 2` and `φ^*G_j = φ′^*G_j` for all `j` (ATW, Theorem 4.3.1). Route: the `G_j`
  are MC-invariant (Quek, Lemma 5.4 (v)), and Quek, Theorem 5.1, proves the invariance of maximal contact
  for MC-invariant ideals; ResolutionOfSingularitiesCharacteristicZero §4.1 proves the corresponding
  étale gluing for its homogenized ideal and is the model for the construction of `Ỹ`.
- **T3 — admissibility through the blow-up and the weak transform** [2 (f), (g)]. Let `I` be nowhere
  zero, `J̄` a reduced centre with non-empty support (WeightedBlowUps 6.5), `π : Y′ → Y` its blow-up with
  exceptional ideal `E`, and `ℓ ≥ 1` an integer. Then `J̄^ℓ` is `I`-admissible exactly when
  `I·𝒪_{Y′} = E^ℓ·I′` for an ideal `I′`, which is then unique, the *weak transform* (Quek, Proposition
  4.4; ATW §5.2 and Definition 5.2.2). Near a point of its support, with `J̄ = (x_1^{1/w_1}, …,
  x_k^{1/w_k})`, `J̄^ℓ` is `I`-admissible exactly when `I` lies in the ideal spanned by the monomials `x^b`
  with `Σ b_iw_i ≥ ℓ`, since that ideal is `I_{ℓJ̄}` (WeightedBlowUps 6.2, last clause, and 5.1); on
  completions this is the monomial test of ATW, Remark 5.2.3, stated there without proof. Also prove the
  admissibility calculus the invariant needs, for `J = (x_1^{a_1}, …, x_k^{a_k})`: if `J^{c_j}` is
  `I_j`-admissible for each `j`, then `J^{Σc_j}` is `∏I_j`-admissible, and admissibility for `I_1` and
  `I_2` gives admissibility for `I_1 + I_2`; if `J` is `I`-admissible then `J^{(a_1−1)/a_1}` is
  `D(I)`-admissible; and `J` is `I`-admissible exactly when `J^{(a_1−1)!}` is `C(I, a_1)`-admissible
  (ATW, Lemmas 5.2.6, 5.2.7, 5.2.9, the last used where `ord_p(I) = a_1`).
- **T4 — the invariant** [0 (a), 3 (a)–(c)]. Define `inv_I(p)` by a maximal contact sequence: `()` if
  `I_p = 0`, `(0)` if `I_p = 𝒪_{Y,p}`, and otherwise `(a_1, …, a_k)` with `b_i = ord_p(I[i])`,
  `I[i + 1] = C(I[i], b_i)|_{V(x_1, …, x_i)}` and `a_i = b_i/∏_{j<i}(b_j − 1)!` (ATW, Definition 5.1.1,
  corrected as in D4). Order finite sequences of rationals lexicographically with a proper initial
  segment larger than the sequence. Prove: `a_1 ≤ ⋯ ≤ a_k` and `k ≤ dim 𝒪_{Y,p}`; the values at points
  with `I_p ≠ 0, 𝒪_{Y,p}` lie in a well-ordered set `Γ_n`, `n = dim Y`, depending only on `n`, nested in
  `n`, in which the denominator of each entry is bounded by the preceding entries (ATW §5.1, Theorem
  1.2.2, Theorem 1.2.5 (3)); `inv_I(p)` does not depend on the maximal contact sequence; `inv_I` is
  constructible and upper semicontinuous (Mathlib `UpperSemicontinuous`, equivalently closed
  superlevel sets by `upperSemicontinuous_iff_isClosed_preimage`, the order being linear); and
  `inv_{I·𝒪_{Y′}} = inv_I ∘ f` for every smooth `f : Y′ → Y` (ATW, Theorem 5.1.3, attributed there to
  ATW 2020).
- **T5 — unique admissibility** [3 (d)–(f)]. For `I_p ≠ 0, 𝒪_{Y,p}` and `J = (x_1^{a_1}, …, x_k^{a_k})`
  the centre of a maximal contact sequence: `J` is `I`-admissible at `p`; `inv_I(p)` is the largest
  invariant of a centre admissible for `I` near `p` with `p` in its support; near `p`, `J` is the only
  such centre with that invariant, hence independent of choices; and near `p` the support of `J` is the
  locus `{inv_I = inv_I(p)}` (ATW, Theorem 5.3.1, Theorem 1.2.5 (1), (2)). Consequences:
  `inv_{I^m}(p) = m·inv_I(p)` and `inv_{C(I, a_1)}(p) = (a_1 − 1)!·inv_I(p)` (ATW, Corollary 5.3.3; Quek,
  Corollary 6.8). Smooth points: for a closed subscheme `X` with ideal `I_X`, of codimension `c ≥ 1` at
  `p ∈ X`, `inv_{I_X}(p) ≥ (1, …, 1)` (`c` entries), with equality exactly when `X` is smooth over `k` at
  `p` (ATW §6.3, last paragraph, stated there without proof; route: if the first `c` entries are `1`,
  the maximal contact elements lie in the successive ideals, so `(x_1, …, x_c) ⊆ I_X`, and the
  codimension forces equality with the prime `(x_1, …, x_c)`).
- **T6 — the maximal admissible centre** [3 (g)]. For `I` nowhere zero with `V(I) ≠ ∅` there is a
  unique `I`-admissible centre `J(I)` whose support is the locus where `inv_I = max inv_I` and whose
  invariant is `max inv_I`; near each point of its support it is the centre of T5; and for a smooth
  `f : Y′ → Y`, either `f⁻¹J(I)` is the unit centre or `f⁻¹J(I) = J(I·𝒪_{Y′})` (ATW, Theorem 6.1.1 (1),
  (2), Definition 6.1.2).
- **T7 — stacks** [3 (h), 2 (d)]. For a Deligne–Mumford stack `𝒴` smooth and of finite type over `k`
  and a coherent ideal `I` on `𝒴`, `inv_I` descends to a function on `|𝒴|` (SchemeAndStackFoundations
  §1.20, `Stacks.points`) independent of the presentation (ATW, Remark 5.1.4), and for `I` nowhere zero
  the centres `J(I·𝒪_U)` on the étale covers `U → 𝒴` by schemes form a centre `J(I)` on `𝒴` in the sense
  of WeightedBlowUps 6.5 (ATW, Theorem 6.1.1 (3), Definition 2.4.3). ATW, Remark 2.4.5 (stated without
  proof) is not asserted.
- **T8 — the invariant drops** [4 (a), (b)]. For `𝒴` as in T7 and `I ≠ 𝒪_𝒴` nowhere zero, with
  `max inv_I = (a_1, …, a_k)`, reduced centre `J̄` of `J(I)` with weights `w_1 ≥ ⋯ ≥ w_k` (so
  `J(I) = J̄^{a_1w_1}`), and `c ≥ 1`: let `𝒴′_c → 𝒴` be the blow-up of `J̄^{1/c}` (for `c = 1` the blow-up
  of `J̄`; in general the `c`-th root stack of it along `E`, WeightedBlowUps 6.1, 6.5) and
  `I′ = E^{−a_1w_1c}·I·𝒪_{𝒴′_c}`. Then `𝒴′_c` is a Deligne–Mumford stack smooth and of finite type over
  `k` and `max inv_{I′} < max inv_I` (ATW, Theorem 6.2.1). Writing `P_1(𝒴, I) = (𝒴′_1, I′)`: for a smooth
  `f : 𝒴″ → 𝒴`, either `f⁻¹J(I)` is the unit centre or `P_1(𝒴″, I·𝒪_{𝒴″}) = P_1(𝒴, I) ×_𝒴 𝒴″`
  (ATW, Theorem 6.3.1 (1)).
- **T9 — principalization** [4 (c)–(e)]. Iterating `P_1` from `(𝒴, I)` reaches the unit ideal after
  finitely many steps, at the least `n` with `I_n = 𝒪_{𝒴_n}`; the sequence `P(𝒴, I)` is compatible with
  every smooth morphism after removing the steps whose centre has become the unit centre (ATW, Theorem
  6.3.1 (2)). The total transform `I·𝒪_{𝒴_n}` is then an invertible ideal.
- **T10 — embedded resolution without history** [5 (a), (b)]. For a DM pair `(X, Y)` (ATW, Definition
  1.2.1: `Y` a quasi-compact Deligne–Mumford stack smooth over `k`, `X` a closed substack) with `X`
  non-empty and nowhere dense in `Y` (D3), `inv_{(X,Y)} = inv_{I_X}`, `J(X, Y) = J(I_X)`, the step
  `F_1(X, Y)` is the blow-up `Y_1 → Y` of its reduction and `X_1` is the strict transform of `X`
  (WeightedBlowUps 4.4, 4.7). Prove: the support of the reduced centre is the locus of `X` where
  `inv_{(X,Y)}` is maximal; `max inv(X_1, Y_1) < max inv(X, Y)`; for a smooth `f : Y′ → Y`,
  `inv_{(X′,Y′)} = inv_{(X,Y)} ∘ f` and either the pulled-back centre is the unit centre or
  `(X′_1, Y′_1) = (X_1, Y_1) ×_Y Y′` (ATW, Theorem 1.2.2). For the maximal sequence `F(X, Y)` of steps whose
  centres are nowhere dense in `X_i`: `X_n → X` is proper and birational; if `X` is generically reduced
  and of constant codimension in `Y`, then `X_n` is smooth over `k`, `F` is compatible with smooth
  morphisms after removing empty steps (ATW, Corollary 1.2.3), and `X_n → X` is an isomorphism over the
  smooth locus of `X` (D5 (ii)).
- **T11 — non-embedded resolution** [5 (c), (d)]. Re-embedding: for `Y_1 = Y × 𝔸¹` with coordinate `x_0`
  and `X ⊆ Y = V(x_0)`, `inv_{(X,Y_1)}(p) = (1, inv_{(X,Y)}(p))` with parameters `x_0, x_1, …, x_k`, and
  the strict transforms of `X` under `F_1(X, Y)` and `F_1(X, Y_1)` agree (ATW §8.1; Quek, Lemma 1.3, the
  logarithmic form). Then there is an assignment `F_ner`, to every reduced pure-dimensional
  Deligne–Mumford stack `X` of finite type over `k`, of a proper, birational and generically
  representable morphism `F_ner(X) → X` with `F_ner(X)` regular, such that
  `F_ner(X_1) = F_ner(X) ×_X X_1` for every smooth `X_1 → X` (ATW, Theorem 8.1.1, D2).
- **T12 — stabilisers and coarse spaces** [5 (e), 6 (a)]. The stabilisers of a weighted blow-up of a
  reduced centre embed locally in `I_𝒴 × 𝔾_m`; hence when `Y` is a scheme the stacks `Y_i` of T10 and
  their closed substacks `X_i` have finite abelian (diagonalisable) stabilisers, and the coarse moduli
  spaces of `Y_n`, and of `X_n` under the hypotheses of Corollary 1.2.3 (1), have abelian quotient
  singularities (ATW §8.2, with a sketch, and Remark 1.2.4; SchemeAndStackFoundations §1.23 for coarse
  spaces; WeightedBlowUps 6.1, 6.3 for the stabilisers `μ_e` and the coarse space of one step).

**Checks** (each recomputed in triage):

- The cusp `I = (y² − x³)` on `𝔸²`: `inv = (2, 3)` at the origin (maximal contact `y`,
  `C(I, 2)|_{V(y)} = (x³)`), `J(I) = (y², x³)`, weights `(3, 2)`, `J̄ = (y^{1/3}, x^{1/2})`, `ℓ = 6`; after
  one step the weak transform is `(y′² − 1)` and `(1 − x′³)` on the two charts, so `max inv` drops to
  `(1)`; `F(X, Y)` has one step and `P(Y, I)` two.
- ATW §7: `x⁵ + x³y³ + y^k`. For `k ≥ 8`, `b_2 = 180` and `inv = (5, 15/2)`, weights `(3, 2)`,
  `ℓ = 15`; for `k = 7`, `b_2 = 168` and `inv = (5, 7)`, weights `(7, 5)`, `ℓ = 35`; for `k = 7` the centre
  `(x⁵, y^{15/2})` is not admissible (`y⁷` has weighted value `14/15 < 1`). With the printed `b_j!` the
  case `k ≥ 8` would give `a_2 = 3/2 < a_1`, which refutes that reading (D4).
- `I = (x⁴, y³)`, `a = 3`: `x⁷y ∈ C(I, 3)` but not in the coefficient ideal of
  ResolutionOfSingularitiesCharacteristicZero (D5 (i)).
- ATW, Remark 5.3.2 (2): `(x_1⁶, x_2⁶)` and `(x_1⁵, x_2^{15/2})` are both admissible for `(x_1³x_2³)`; only
  the first has the maximal invariant.
- ATW §8.3: after the first step for its example the next reduced centre is tangent to the exceptional
  divisor, so principalization here is not principalization with normal crossings in the sense of
  ResolutionOfSingularitiesCharacteristicZero §5.1.
- `I = (x^a)` on `𝔸¹`: `inv = (a)`, `J̄ = (x)`, the blow-up of a Cartier centre with weight one is the
  identity, and the weak transform is `(1)` after one step.
- A component of `Y` contained in `X` (D3): the zero ideal there has `inv = ()` and empty blow-up.
- Characteristic: over a perfect field of characteristic 2, `x² + y²z` has local centres along its pinch
  locus that do not glue (Temkin 2023, Example 6.4.17); the characteristic-zero hypothesis is used.

**Named, not targets.** Coarse resolution (ATW, Theorem 8.1.3: proof through the preprint Bergh–Rydh,
Theorem (7.1), whose hypotheses are not verified there); destackification of `X_n ⊂ Y_n` for schemes
(ATW §1.6); the comparison with ResolutionOfSingularitiesCharacteristicZero's invariant; Quek's and
Abramovich–Quek's logarithmic theorems; McQuillan's excellent champs; the preprints listed under Sources.

## Suppliers

- **ResolutionOfSingularitiesCharacteristicZero** (on main): §§1.2, 1.10 (order of an ideal at a point,
  `0` and `∞` cases, regular-local multiplicativity), §2.15 (derivative ideals, order-one equations in
  the `(d−1)`-st iterate), §4.1 (iterated derivative ideals glued on smooth schemes, maximal order, the
  tangent ideal `T(I) = D^{μ−1}(I)`, its order-one elements and maximal-contact hypersurfaces, étale gluing
  for the homogenization), the worked examples (the coefficient ideal of D5 (i)), §5.1 (for the
  comparison in the Checks only).
- **WeightedBlowUps** (board design, `packages/WeightedBlowUps/design/README.md` at its design pull
  request on the board; not yet in the merge order, which it enters after acceptance): 3.1 and 3.5 (Rees
  algebras, on schemes and stacks), 4.1, 4.4 (blow-up of a Rees algebra, flat base change, strict
  transforms), 4.7 (over an algebraic stack), 5.1–5.4 (valuative `ℚ`-ideals, preimages, idealistic
  exponents), 6.1–6.3 (the model, weighted regular parameters, charts, smoothness, root stacks `B_{cw}`,
  stabilisers, coarse spaces, strict transform of a coordinate hypersurface, the centre becoming `E`),
  6.5 (centres, reduced centres, `J = J̄^ℓ`, the unit centre, admissibility, preimages along regular
  morphisms, centres on Deligne–Mumford stacks and their blow-ups). The filing cited that target's filed
  letters; the design's sections replace them: filed 3 (a) → 3.1; 4 (d) → 4.4; 5 (a)–(d) → 6.1–6.3;
  5 (e) → 6.2 (monomial valuation, through LocalUniformization §1.2); 7 (a) → 5.1; 7 (b) → 6.5;
  7 (c) → 5.3; 7 (d) → 5.4, 6.5; filed Layer 9 → the proposed WeightedBlowUpsPartII (named only here).
- **SchemeAndStackFoundations** (on main): §0.8 (étale coordinates), §§1.19–1.21 (algebraic and
  Deligne–Mumford stacks, `Stacks.points`, inertia, smooth, finite type and proper morphisms of stacks,
  presentations, root stacks), §1.22 (quasi-coherent modules on stacks), §1.23 (coarse moduli spaces,
  tame stacks), §4.11 (modifications and strict transforms of schemes), §4.13 (regular schemes).
- **StackPointsAndResidualGerbes** (on main): §0.1 (reduced and regular stacks), §§0.3–0.5 (immersions,
  closed substacks and quasi-coherent ideals, the pullback ideal `ℐ·𝒪_𝒴`, reduced induced substacks),
  §1.3 (automorphism groups, for stabilisers).
- Through WeightedBlowUps: LocalUniformization §1.2 (monomial valuations), IntegralClosureOfIdealsAndReductionsPartII
  §§7.2–7.4 (integral closure and the valuative criterion; open roadmap pull request), which the
  admissibility calculus of T3 uses directly.
- **Mathlib**: `AlgebraicGeometry.Scheme`, `Scheme.IdealSheafData` with `comap`, `Smooth`, `Etale`,
  `IsRegularLocalRing`, `Derivation`, `KaehlerDifferential`, `MvPowerSeries` (formal decomposition, ATW
  Proposition 4.4.1), `UpperSemicontinuous`, `upperSemicontinuous_iff_isClosed_preimage` (for a
  `LinearOrder` codomain). **Tau Ceti**: `IdealSheafData.blowup` and its affine charts,
  `TauCeti.AlgebraicGeometry.IsRegular`, `isRegularLocalRing_stalk_of_smooth`,
  `TauCeti.RingTheory.MvPolynomial.OrderAt`.

Required from owners and not yet stated by them (gaps for the design to declare): dimension, pure
dimension and codimension of closed substacks for Deligne–Mumford stacks of finite type over a field;
birational and generically representable morphisms of Deligne–Mumford stacks (no roadmap on main or in
an open pull request states either; owner SchemeAndStackFoundations Layer 1 or StackPointsAndResidualGerbes);
the strict transform of a closed substack under the blow-up of a Rees algebra over a stack base
(WeightedBlowUps 4.4 states it over schemes and 4.7 the base change, so it is a one-line request to that
design if 4.7 does not carry it); a definition of abelian quotient singularities (owned nowhere; the
design may define it in its stabiliser section).

Merge order: after WeightedBlowUps and its suppliers (IntegralClosureOfIdealsAndReductionsPartII,
LocalUniformization, ConeComplexesAndSubdivisions), and after ResolutionOfSingularitiesCharacteristicZero,
SchemeAndStackFoundations and StackPointsAndResidualGerbes. No consumer is earlier.

## Consumers

- A later logarithmic roadmap on weighted toroidal resolution (Quek; Abramovich–Quek), after
  ToroidalEmbeddings and the logarithmic part of WeightedBlowUps: it reuses the coefficient algebras,
  the admissibility calculus and the drop argument, and compares its invariant, for the trivial
  logarithmic structure, with T4.
- A roadmap on McQuillan's resolution of excellent Deligne–Mumford champs and on weighted resolution of
  quasi-excellent schemes with enough derivations (Temkin 2023, §7.2.2), which would compare its centres
  and invariants with T4–T6.
- WeightedBlowUpsPartII (proposed: destackification), if a later revision states coarse resolution once
  its destackification theorem is planned; then T10–T12 are its input.
- Roadmaps that need resolution or principalization compatible with all smooth morphisms, hence with
  étale-local constructions and with Deligne–Mumford stacks, and computations of invariants of
  singularities through the canonical centre and its monomial valuation. The planned
  WeakFactorizationOfBirationalMaps asks for principalization with normal crossings, which this roadmap
  does not give (T9, Checks), so it is not a consumer.

## Sources

All recorded in `packages/WeightedResolutionCharacteristicZero/sources.toml`; every text the targets
rest on was read.

- ATW: D. Abramovich, M. Temkin, J. Włodarczyk, *Functorial embedded resolution via weighted blowings
  up*, Algebra Number Theory 18 (2024), 1557–1587 (open access; journal numbering; arXiv 1906.07106v3
  numbers differently and is not used). Definition 1.2.1, Theorem 1.2.2, Corollary 1.2.3, Remark 1.2.4,
  Theorem 1.2.5, §1.6, §1.7, Definitions 2.4.1, 2.4.3, Remark 2.4.5, Definition 4.1.1, §4.2, Theorem
  4.3.1, Proposition 4.4.1, Corollary 4.4.2, Definition 5.1.1, Theorem 5.1.3, Remark 5.1.4, §5.2 with
  Definition 5.2.2 and Lemmas 5.2.6–5.2.9, Theorem 5.3.1, Remark 5.3.2, Corollary 5.3.3, Theorem 6.1.1,
  Definition 6.1.2, Theorems 6.2.1, 6.3.1, §6.3, §7, §8.1 with Theorems 8.1.1, 8.1.3, §§8.2, 8.3.
- Quek, *Logarithmic resolution via weighted toroidal blow-ups*, Algebr. Geom. 9 (2022), 311–363 (open
  access; published numbering, arXiv 2005.05939v7 writes the same numbers in parentheses): Lemma 1.3,
  §2, Definition 3.1, Lemma 3.2, Definition 3.6, Lemma 3.7, §4.4, Proposition 4.4, Theorem 5.1, Lemma
  5.4, Corollary 5.5, Definition 6.2, Corollary 6.8, Theorem B.10, Definition B.11; named: §§3–7,
  Theorems 1.1, 1.2, 1.4, 1.5, 7.1, 7.2.
- Kollár, *Resolution of singularities – Seattle lecture*, arXiv math/0508332v3: Theorem 92, Proposition
  99 (the book *Lectures on resolution of singularities*, Ann. of Math. Stud. 166, which ATW cite as
  Theorem 3.92 and Proposition 3.99, was not opened).
- Włodarczyk, *Simple Hironaka resolution in characteristic zero*, J. Amer. Math. Soc. 18 (2005),
  779–822: read as arXiv math/0401401v1, §2.9 (Lemmas 2.9.4–2.9.5); ATW cite the journal's Lemma 3.5.5.
- ATW 2020, *Principalization of ideals on toroidal orbifolds*, J. Eur. Math. Soc. 22 (2020),
  3805–3866, read as arXiv 1709.03185v1: §2.9.4, §5.3 (the source of ATW 2024, Theorem 5.1.3).
- Temkin, *Relative and logarithmic resolution of singularities*, Oberwolfach Semin. 50 (2023), read as
  arXiv 2303.00407v1: §§6.4.1–6.4.2, Example 6.4.17, §6.4.18, §6.5, §7.2.2, §7.3 (an exposition without
  proofs; terminology and examples only).
- Bergh, *Functorial destackification of tame stacks with abelian stabilisers*, Compos. Math. 153
  (2017), read as arXiv 1409.5713v1: Theorem 1.2 (scope of the named destackification).
- Named only: Abramovich–Quek, Épijournal Géom. Algébrique 8 (2024), Theorems A–D, 5.8–5.11, Lemma
  5.13, Remark 5.14; McQuillan, Geom. Funct. Anal. 30 (2020), 858–909, read as arXiv 1906.06745v1 (I.a,
  I.f, III.a, V.r, VI.l, VI.m, VII.a, VII.g, VII.h; journal paywalled, not opened); Bergh–Rydh, arXiv
  1905.00872v1, Theorem B, Theorem (7.1); Włodarczyk, arXiv 2203.03090v4, Theorems 1.1.2, 1.1.4, 1.1.6,
  §4; Abramovich–Belotto da Silva–Quek–Temkin–Włodarczyk, arXiv 2503.13341v1;
  Abramovich–Belotto da Silva–Temkin–Włodarczyk, arXiv 2503.00926v2; Włodarczyk, *Weighted resolution of
  singularities. A Rees algebra approach*, Oberwolfach Semin. 50 (2023) (paywalled, `uncertified`).
- Dropped from the filing: Olsson, *Algebraic spaces and stacks*, §10.2.7, and McQuillan–Panazzolo
  2013, I.iv.3. The first is attribution for the stack-theoretic Proj over a stack, which
  WeightedBlowUps owns and records; the second is a citation inside McQuillan, whose subject is named
  only.

## Risks

1. **The main supplier is itself a design under review.** Every centre, blow-up and coarse-space
   statement used in T3–T12 is WeightedBlowUps 4.4, 4.7, 5.x, 6.x, and its stack base rests on that
   design's declared gap on graded algebras over stacks (SchemeAndStackFoundations §1.22). A change of
   its numbering or of its centre conventions (the unit centre `0`, `k ≥ 1`) must be followed here.
2. **No stacks at the pins.** Mathlib and Tau Ceti have no algebraic stacks, so T7–T12 are README
   specifications and `Suggested.lean` can state only scheme- and ring-level headlines. Candidates:
   unique admissibility (T5) for a Noetherian regular local ring essentially of finite type over `k`,
   with admissibility of `(x_1^{a_1}, …, x_k^{a_k})` written as membership of `I` in the ideal spanned by
   the monomials `x^b` with `Σ b_i/a_i ≥ 1` (WeightedBlowUps 6.2 for this description); upper
   semicontinuity of `inv_I` on `PrimeSpectrum A` for a smooth `k`-algebra `A` (T4) once the invariant
   is defined without sorry'd data; the coefficient-ideal comparison (D5 (i)). Mathlib has no "regular
   system of parameters" at the pin; it is expressible through the cotangent space `m/m²`.
3. **Missing stack foundations.** Dimension and codimension of substacks, birational and generically
   representable morphisms of Deligne–Mumford stacks, and abelian quotient singularities have no owner
   (gaps above); T10–T12 cannot be completed without them.
4. **Terse or unproved steps in the sources.** ATW §6.3 (last paragraph) and §8.2 are stated with at
   most a sketch; Theorem 5.1.3 is proved by reference to ATW 2020; Theorem 4.3.1 is quoted from
   Kollár's book, which was not opened (the Seattle lecture and Quek, Theorem 5.1, are the readable
   routes). The design must write these routes, and the misprint of Definition 5.1.1 (D4) must not
   enter it.
5. **Two coefficient ideals.** ResolutionOfSingularitiesCharacteristicZero's worked examples use a
   smaller coefficient ideal than `C(I, a)` (D5 (i)); a design that consumes the wrong one gets a
   different invariant. The roadmap must use ATW's saturated `G_{a!}` and cite the other only for the
   comparison.
