Verdict: design
Name: NormalizedLinksAndModelFunctions
Base: none
Owner: none

# Normalized links and model functions: centred semivaluations, punctured tubes, model functions and skeleta

**Input.** The design's input is the full filed statement, board issue #26497. The brief quotes it
truncated; the issue holds Layers 1–5, the paragraphs "General pairs", "Consumed from existing
roadmaps" and "Not in scope", and the source list. Sibling targets cite this target by the filed labels
(Layer 1 (a) to Layer 5 (e)): ToroidalSemistableReduction cites Layer 5, ToroidalEmbeddings cites the
material it leaves out. The design therefore keeps a table from the filed labels to its own section
numbers. Statements, hypotheses and locators of the filing were checked on a sample (see the report);
they are careful. Where this file differs from the filing, this file takes precedence: corrections,
generality, settled marks, moved items, renamed suppliers.

**Why `design`.** The following have no owner on main, at the heads of the 384 open roadmap pull
requests, among the board's packages, in Mathlib or in Tau Ceti:
- Thuillier's space `X^ℶ` with its centre map;
- the scaling action in general, the punctured tube `T(X, Z)` and the normalized link `NL(X, Z)`;
- functions of ideals on these spaces and their link with integral closure;
- piecewise linear functions of flag ideals;
- model functions of algebraic models over a discrete valuation ring;
- the dual complex of an snc divisor on an excellent scheme;
- the retractions of Jonsson–Mustaţă, Mustaţă–Nicaise and Boucksom–Favre–Jonsson, and their limit
  theorems.

The objects that do exist elsewhere are imported or compared below. The verdict is not `part-ii`:
TropicalAndBerkovichArithmetic builds spectra, analytification and the geometry of curves over
nontrivially valued fields. This target uses its Layer 0 and goes in another direction, valuation
spaces of birational geometry over a trivially valued field and over a discrete valuation ring. No
open target or design plans these objects, so there is nothing to merge with:
- ToroidalEmbeddings (#26516) names this target for the Berkovich side.
- ToroidalSemistableReduction (#26535) names this target's Layer 5 for dual complexes and skeleta.
- WeightedBlowUps, WeightedResolutionCharacteristicZero and WeakFactorizationOfBirationalMaps do not
  touch these objects.

The suggested name is kept. No roadmap, pull request or package uses it.

## Scope

**Owned here** (Final targets below):
1. The space `X^ℶ` of semivaluations with a centre on a scheme locally of finite type over a
   trivially valued field. It comes with centre and support maps, functoriality, the scaling action,
   the values `v(𝔟)` of ideals, and the comparison with the analytification.
2. Tubes, punctured tubes `T(X, Z)` and normalized links `NL(X, Z) = T(X, Z)/ℝ_{>0}`. Their
   dependence on the formal completion alone and their invariance under modifications outside `Z`.
   The link at infinity, the equal-characteristic comparison, and the comparison with
   Zariski–Riemann spaces.
3. The generic fibre `𝒳̂_η` of the completion of a model over a complete discrete valuation ring,
   with its reduction map.
4. Divisorial points in each source's sense. Functions `log|𝔞|` of ideals and vertical fractional
   ideals. Integral closure tested on the punctured tube.
5. Piecewise linear functions of flag ideals (trivially valued field) and algebraic model functions
   `𝒟(X)` (discrete valuation ring). The functions of `m`-primary ideals at a smooth point. Their
   density, the density of divisorial points, and the evaluation embedding.
6. Dual complexes of strict normal crossings divisors on excellent schemes, and their cone complexes.
   Monomial points and skeleta in the three settings (JM), (MN), (BFJ16) with their retractions, and
   the limit theorems of JM, BFJ08, BdFFU and BFJ16.

**Moved to a later extension (D2).** Filed Layer 5 (e), the deformation retraction and homotopy type
of Thuillier §§3–4, together with:
- Thuillier §§2–3: the skeleton `S(X)` of a toric variety and of a simple toroidal embedding, the
  contraction of Théorème 3.26 and Corollaire 3.27;
- Thuillier Définition et Proposition 4.6: the incidence complex of a normal crossings divisor that
  is not strict;
- Proposition 4.7 and Théorèmes 4.8, 4.10;
- Fantini Remark 3.18;
- the subjects of the filed paragraph "General pairs".

The proposed home is `NormalizedLinksAndModelFunctionsPartII` (toroidal skeleta, homotopy types and
general pairs). It would consume:
- this roadmap;
- ToroidalEmbeddings Layer 0 (simple toroidal embeddings, after Thuillier §3);
- LogCalabiYauPairs §3.1 (dual complexes of normal crossing pairs);
- a toric-scheme owner over any field (WeilConjectures §6.2).

**Imported, never restated** (sections under Suppliers):
- Berkovich spectra, their topology, compactness, pull-back, completed residue fields, analytic
  atlases and analytification: TropicalAndBerkovichArithmetic Layer 0.
- Valuation rings with a centre on a scheme: AdicCoefficientsAndComparisonsPartII §PA.1.7.
- Integral closure of ideals, the valuative criterion, values of valuations on closures, Rees
  valuations and divisorial valuations with respect to a Noetherian domain:
  IntegralClosureOfIdealsAndReductionsPartII.
- Monomial and quasi-monomial valuations: LocalUniformization.
- Cones with integral structure and cone complexes: ConeComplexesAndSubdivisions.
- Strict normal crossings divisors: SchemeAndStackFoundations §4.17.
- Resolution and principalization in characteristic zero: ResolutionOfSingularitiesCharacteristicZero.
- Density of divisorial points over a trivially valued field, for integral quasi-projective varieties:
  ArakelovGeometryAndAbelianHeightsPartII §2.4.

**Not here** (as filed, confirmed):
- Berkovich spectra of Banach rings and general analytic spaces: TropicalAndBerkovichArithmetic
  Layer 0, AlgebraicModuliForArithmeticGeometry §7.10.2.
- Zariski–Riemann spaces of valuation rings of every rank: AdicCoefficientsAndComparisonsPartII
  Layer PA.1, ClassicalAdicEtaleCohomology §2.4.
- Models of a function field as sets of local rings (EGA I §8; Zariski–Samuel II, VI §17): a later
  roadmap.
- Integral closure and Rees valuations as ring theory: IntegralClosureOfIdealsAndReductionsPartII.
  Normalized blow-ups as a theory (universal property, Rees algebra description, contracted ideals):
  no owner. ICP2's Scope and ownership lists them as its unfiled continuation, and only the
  composite of blow-up and normalization is used here (D3).
- Monomial valuations and local uniformization: LocalUniformization.
- Model metrics, measures and local heights over nontrivially valued fields:
  TropicalAndBerkovichArithmetic Layer 6, ArithmeticDynamics.
- The structure sheaf of the normalized space (Fantini §§4–6, beyond the topological statements of
  Layer 2 (g)); tubular descent of coherent sheaves (Ben-Bassat–Temkin Theorem 2.4.8): later.
- Surfaces: the valuative tree, vertex sets and essential valuations (Fantini §§7–10; de Felipe
  Theorem B): later.
- Log discrepancy, weight functions, multiplier ideals (JM §§5–7; BdFFU §§3–5; MN §§4–6),
  pluripotential theory, and test configurations with Gauss extensions (BJ §§1.2–1.4, 2.2): later.
- Toroidal embeddings with their cone complexes, and subdivisions of a dual complex realised by
  blow-ups (BFJ16 Theorem 3.15): ToroidalEmbeddings.
- Dual complexes of normal crossings divisors that are not strict: LogCalabiYauPairs §3.1 (open pull
  request #4246) for normal crossing pairs on smooth varieties over a field; the later extension
  above on excellent schemes (D6).

**Decisions.**
- **D1. Filed supplier labels.** The filing cites a target name that became another roadmap:
  "ReesValuationsAndNormalizedBlowUps" is IntegralClosureOfIdealsAndReductionsPartII (ICP2, #4686).
  Its labels map as follows:
  - Layer 0 (c), ring form: ICP2 §5.1 (persistence `φ(Ī) ⊆ (IS)‾`). The sheaf form has no owner.
  - Layer 1 (b): §7.3.
  - Layer 1 (f): §7.4.
  - Layer 1 (h): §7.6.
  - Layer 4 definitions, (a), (c), (d): §§12.1–12.4.
  - Divisorial valuations: §12.7.
  - Layer 7 (a), (c), (d), normalized blow-ups: outside ICP2 (see D3).

  "LocalUniformization (2.2)" is the LocalUniformization design's §1.2 (monomial valuations of every
  Noetherian regular local ring, real weights `α ∈ ℝ_{≥0}^d`, after MN Proposition 2.4.4), §2.5
  (quasi-monomial valuations) and §5.4 (Abhyankar valuations are quasi-monomial). The filing's worry
  that the (MN) monomial points rest on a statement marked outside JM's setting is void: §1.2 covers
  every regular local ring.

  "ConeComplexesAndSubdivisions Layer 0 (a), (b)" is that design's §§0.1–0.2 and §§1.1–1.2 (its
  report's label table).
- **D2. Homotopy type moves out.** Filed 5 (e) rests on Thuillier Théorème 3.26 and Proposition 4.7,
  that is on the toric and toroidal skeleta of Thuillier §§2–3. The filing's own "Not in scope"
  defers those to a later extension, and ToroidalEmbeddings' filing records them as unowned. Keeping
  5 (e) here would plan Thuillier §§2–3 inside a roadmap whose other layers do not need them. So 5 (e)
  goes to the Part II with them (Scope). The strict dual complex of 5 (a), which the limit theorems
  need, stays.
- **D3. Normalized blow-ups.** Filed Layer 4 (a)(i) and BFJ16's vertical blow-ups use the normalized
  blow-up of a vertical ideal only through two facts: it is the normalization (Mathlib
  `Scheme.Hom.normalization`) of the blow-up (Tau Ceti `Scheme.IdealSheafData.blowup`), and the
  pulled-back ideal is invertible there. The design uses exactly this composite and develops no theory
  of normalized blow-ups. Integral closures of ideal sheaves are stated on affine opens, which ICP2
  §5.2 (localization) makes consistent; no sheaf object is introduced.
- **D4. Divisorial density over a trivially valued field** is imported from
  ArakelovGeometryAndAbelianHeightsPartII §2.4, which states it for positive-dimensional integral
  quasi-projective varieties over any trivially valued field (dimension zero: the trivial valuation).
  BJ Theorem 2.14 for a projective variety, possibly reducible, follows component by component. The
  reduction is BJ's own, in the proof of Lemma 2.15, and rational multiples are dense by continuity of
  scaling. It is a Check here, not reproved by BJ's test-configuration route.
- **D5. Two kinds of model functions.** Over a discrete valuation ring, BFJ16's `𝒟(X)` is built from
  algebraic models. TropicalAndBerkovichArithmetic §6.1 builds model functions from formal models,
  and its §6.4 proves their density over every complete nontrivially valued rank-one field. The two
  classes are different objects until they are compared. BFJ16 Corollary 2.3 is proved here by its own
  route (Proposition 2.2 and the lattice Stone–Weierstrass theorem). The design states the comparison
  "the two classes agree for `X` projective over a complete discrete valuation ring" as a target if
  it finds a source, else as a Check of the common range. Neither density statement is restated by the
  other roadmap.
- **D6. Dual complexes.** LogCalabiYauPairs §3.1 (open pull request #4246, not in the board's merge
  order) defines the dual complex and cone complex of a normal crossing pair, strict or not, on a
  smooth variety over a field. Filed 5 (a) defines them for strict normal crossings divisors on
  locally Noetherian excellent schemes (Thuillier Définition et Proposition 4.4). On smooth varieties
  the two meet. The design states the comparison with LogCalabiYauPairs §3.1 in the common range,
  next to the filed comparisons with StableReduction §1.4 and TropicalAndBerkovichArithmetic §0.23.
  It does not import from a roadmap outside the merge order. The filing's claim that ToroidalEmbeddings
  owns non-strict complexes is wrong: that filing disclaims them.
- **D7. Settled in triage.** Four of the filing's "to be established before design" marks have
  proofs from cited results, sketched under the targets: the carrier of 1 (b), the scaling action of
  1 (e), all of 3 (c), and the order-independence of `|Δ(D)|` with the cone complex in 5 (a). The
  design re-checks them and states them as targets.
- **D8. Generality.**
  - Thuillier states §1 for schemes locally of finite type ("localement algébriques"). Layers 1–2 are
    stated there; compactness is for finite type, Hausdorffness for separated.
  - The base field is arbitrary throughout Layers 1–3.
  - BJ assume `k` algebraically closed. Their arguments for (1.1)–(1.2), (2.1)–(2.6), Lemma 2.3 and
    Theorem 2.2 use only that `X^an` is compact Hausdorff and that the functions `v ↦ v(𝔟)`
    generate its topology. So Layer 1 (f), 3 (b), 4 (a)(ii) and 4 (b)(ii) are stated for `X` proper
    over any field, with that generation statement proved there. BJ's setting becomes a Check.
  - BFJ08's setting is a smooth closed point of an affine variety over an algebraically closed field
    of characteristic zero. The filing narrowed it to `X` smooth; the design uses the source's
    setting.
  - BFJ16 assume residue characteristic zero globally (§1.1). The design checks whether §2
    (Proposition 2.2, Corollaries 2.3–2.5) uses it, and drops it there if not. Mustaţă–Nicaise
    already give divisorial density in every residue characteristic.
  - Filed 3 (c) holds without normality, integrality or separatedness (sketch below).
- **D9. Lean carriers.** The pins have no Berkovich space, no analytification and no formal
  completion of a scheme along a closed subscheme. `Suggested.lean` states its headlines on the
  topological carrier of 1 (b): pairs `(c, p)` of a point `c` and a `MulRingSeminorm` `p` on the stalk
  at `c` with `p ≤ 1` and `p < 1` exactly on the maximal ideal, topologized affine-locally. For
  proper `X` this carrier is `X^an` (1 (g)). Over a discrete valuation ring the same pattern on an
  `R`-model, with `p(ϖ) = e^{−1}`, is the set `𝒳̂_η` of 2 (f): a point of `𝒳̂_η` is the extension
  of `Spec H(x) → X` to the valuation ring. No analytic-space structure is asserted in Lean.

## Final targets

Conventions:
- `k` is a field with the trivial absolute value.
- `X` is a `k`-scheme locally of finite type.
- `c` and `s` are the centre and support maps.
- `|f|(x)` is the value of `x` at `f`, and `v_x(f) = −log|f|(x)` (natural logarithm).
- For a closed subscheme `Z` with ideal `I_Z`, `𝔛` is the completion of `X` along `Z`.

Sources are cited as Th, Fa, BBT, dF, BFJ08, JM, BdFFU, BJ, BFJ16, MN (keys of `sources.toml`), in
the numbering of the versions recorded there.

**Layer 1. The space `X^ℶ`.**

(a) *Affine case.* For a finitely generated `k`-algebra `A` with the trivial norm, `(Spec A)^ℶ` is the
spectrum `M(A)` (TropicalAndBerkovichArithmetic §0.1): seminorms `p ≤ 1`, with pointwise convergence
(§0.3).
- It is compact Hausdorff (§§0.7–0.8), empty exactly when `A = 0`, and contravariant (§0.9).
- Every point is trivial on `k^×`, since `p(λ)p(λ⁻¹) = 1` with both factors at most 1. It is
  non-archimedean, since it is bounded by 1 on the image of `ℤ`.
- The support `{p = 0}` and the centre `{p < 1}` are primes, the support inside the centre. The
  centre is Tau Ceti's `Valuation.centerIdeal` of `p`, read as a valuation of `A` itself with values
  in `ℝ_{≥0}`; it is prime by `Valuation.isPrime_centerIdeal`.
- `p` induces an absolute value on the residue field of its support, with completion `H(p)`.

[Th Remarque 1.4 (1), Proposition 1.9 (2); dF Lemma 2.8.]

(b) *Definition and carrier.* As a set, `X^ℶ` is the set of pairs `(c, p)`, where `c ∈ X` and `p` is
a `MulRingSeminorm` on `𝒪_{X,c}` with `p ≤ 1` and `p < 1` exactly on the maximal ideal. On an affine
open `U`, `c⁻¹(U)` is `M(𝒪(U))`, and the topology is glued from these. Thuillier's `k`-analytic
structure, with `c = r_X` and `s = ρ_X` a morphism of locally ringed spaces, is stated in prose with
it. [Th Proposition et Définition 1.3, Remarque 1.4, Proposition 1.6; Fa 2.17, 2.21, 2.26.]

*Settled in triage* (filed as "to be established"): the set of pairs is `X^ℶ`. A point of `M(A)`
with centre `𝔭` has `p(s) = 1` for `s ∉ 𝔭`, so it extends uniquely to `A_𝔭` by
`p(a/s) = p(a)`, with the stated bounds. Restriction is the inverse.

For `X` separated, `X^ℶ` is the set of points `x` of `X^an` for which `Spec H(x) → X` extends,
necessarily uniquely, to `Spec H(x)°`. It is compact when `X` is of finite type and Hausdorff when
`X` is separated. [Fa 2.26; dF §2.2.]

(c) *Centre and support.* [Th Propositions 1.6, 1.9 (1), (3), proof of 1.12; Fa 2.21; dF §2.2;
BJ §1.1.3.]
- `c` is anticontinuous; `s` is continuous; `c(x)` lies in the closure of `s(x)`.
- Every pair `ζ ∈ {ξ}‾` is realised by some point with support `ξ` and centre `ζ`.
- For each `ξ` exactly one point `σ(ξ)` has `c = s = ξ`. It carries the trivial absolute value of
  `κ(ξ)`, and these are exactly the points with trivial absolute value.

(d) *Functoriality.* A morphism `f : Y → X` gives `f^ℶ` with `c ∘ f^ℶ = f ∘ c` and
`s ∘ f^ℶ = f ∘ s`. For a closed immersion, `f^ℶ` is a closed immersion with image `s⁻¹(Y)`.
[Th Proposition et Définition 1.3, Propositions 1.5 (2), 1.10 (3); Fa 2.22, 2.26.]

(e) *Scaling.* `ℝ_{>0}` acts on `X^ℶ` by `(c, p) ↦ (c, p^t)`: continuously, compatibly with `c`, `s`
and every `f^ℶ`, with fixed points exactly the `σ(ξ)`, and freely off them.
- *Settled in triage* (filed as "to be established" for general `X`). `p^t` is again a
  multiplicative seminorm because `p` is non-archimedean (1 (a)). It has the same support and
  centre. On each `M(A)` the map `(t, p) ↦ p^t` is continuous coordinatewise, and it commutes with
  restriction maps, so it glues. `p^t = p` for some `t ≠ 1` forces `p` to take only the values 0 and
  1, which by 1 (c) means a point `σ(ξ)`.
- The sources' forms are Checks: [Fa 3.1–3.5, 3.11] on special formal schemes, [BJ §§1.1.4–1.1.5]
  on `X^an`. ArakelovGeometryAndAbelianHeightsPartII §7.6 (1) is the case of curves of genus at
  least one and their squares.

(f) *Ideals.* For a coherent ideal `𝔟` and `x ∈ X^ℶ`, `v_x(𝔟)` is the least `v_x(f)` over the germs of
`𝔟` at `c(x)`; it is attained on any generating set and lies in `[0, ∞]`. Let `Z` be the zero locus of
`𝔟`.
- `v_x(𝔟) > 0` iff `c(x) ∈ Z`, and `v_x(𝔟) = ∞` iff `s(x) ∈ Z`.
- `v_x(𝔟𝔟′) = v_x(𝔟) + v_x(𝔟′)` and `v_x(𝔟 + 𝔟′) = min`.
- `x ↦ v_x(𝔟)` is continuous.
- For `X` proper (D8), these functions generate the topology. For `X` separated,
  `log|𝔟| = −v(𝔟)` is the function `x ↦ max |f|(x)` of [Fa 3.14].

[BJ §1.1.3, (1.1), (1.2), as a Check for projective varieties over an algebraically closed field;
JM §1.2 with (1.1) and Lemma 4.1 on `Val_X`, nonzero ideals, finite values.]

(g) *Comparison with the analytification.* Let `X^an` be the analytification of
TropicalAndBerkovichArithmetic §0.22 over `k`. Forgetting the centre gives `i_X : X^ℶ → X^an`.
- It maps each `U^ℶ` isomorphically onto an affinoid domain.
- It is an isomorphism onto an analytic domain iff `X` is separated, and onto `X^an` iff `X` is
  proper.

[Th Proposition 1.10 (1)–(3), stated there for `X` locally of finite type.]

**Layer 2. Tubes, punctured tubes, normalized links.**

(a) *Tubes.* [Th Proposition 1.5, Définition et Proposition 1.7, Remarque 1.8; Fa 2.21–2.23, 2.26;
BBT §2.4.2.]
- `c⁻¹(Z)` is open in `X^ℶ`, and equals `𝔛^ℶ`.
- `T(X, Z) = c⁻¹(Z) ∖ s⁻¹(Z)` is open and is Thuillier's generic fibre `𝔛_η`. It depends only on `𝔛`
  and is functorial for adic morphisms.
- Locally, for `I_Z = (f_1, …, f_r)`, it is the set where every `|f_i| < 1` and some `|f_i| > 0`.
- It is empty when `Z = ∅` and when `Z ⊇ X` as sets.

(b) *Invariance.* If `f : X′ → X` is proper and an isomorphism over `X ∖ Z`, then `f^ℶ` restricts to
an isomorphism `T(X′, f⁻¹Z) → T(X, Z)`; for `X`, `X′` separated it is equivariant for scaling. So
`T(X, Z)` is unchanged by blowing up a centre inside `Z`. [Th Proposition 1.11; BBT Proposition 4.5.1,
for `X ∖ Z` dense; Fa 2.27, 3.5.]

(c) *Link at infinity.* For `X` proper and `U = X ∖ Z`, `T(X, Z) = U^an ∖ U^ℶ`, which depends only on
`U`. [Th proof of Théorème 4.10; BBT §3.3.2.]

(d) *Normalized link.* For `X` separated, `NL(X, Z) = T(X, Z)/ℝ_{>0}` with the quotient topology.
[Fa 2.1, 2.2, 2.5, 2.23, 2.28, 3.4, 3.6, 3.10, 3.11, 3.14, 3.15, 4.21, Proposition 5.7, proof of 6.4;
dF Definition 2.4.]
- *Structure.* It is Fantini's normalized space `T_𝔛` of the special formal scheme `𝔛`. The quotient
  map is open. It is Hausdorff, and compact because it is covered by the normalized spaces of
  finitely many affine pieces of finite type over `k[[t]]`.
- *Specialization.* The centre induces an anticontinuous specialization onto `Z`. It is surjective
  under Fantini's admissibility condition (4.21).
- *Slice.* The slice `v(I_Z) = 1` maps homeomorphically onto `NL(X, Z)`.
- *Invariant functions.* A function on `T(X, Z)` constant on orbits descends to `NL(X, Z)`; for
  instance `v(f)/v(g)` where `v(f) < ∞` and `0 < v(g) < ∞`.
- *Closed points.* Let `k` be algebraically closed, `X` integral separated of dimension `d > 0`, and
  `x` a closed point with local ring `(𝒪, m)`. Then `NL(X, x)` is homeomorphic to the space of
  semivaluations `ν : 𝒪 → [0, ∞]` trivial on `k` with `ν(m) = 1`. If `𝒪̂` is a domain, restriction
  from the space for `𝒪̂` is a homeomorphism [dF Lemma 2.6, Propositions 2.9, 3.1].

(f) *Over a complete discrete valuation ring.* Setting (MN):
- `R` is a complete discrete valuation ring with fraction field `K`, residue field `k` and
  uniformizer `ϖ`, and `|a| = exp(−v_K(a))`.
- `X` is a normal integral separated `K`-scheme of finite type.
- An `R`-model is a normal flat separated `R`-scheme `𝒳` of finite type with `𝒳_K ≅ X`; no
  properness is required.

The generic fibre `𝒳̂_η` of the `ϖ`-adic completion is a compact analytic domain of `X^an`: the set of
`x` for which `Spec H(x) → X` extends to `Spec H(x)° → 𝒳`. It is all of `X^an` when `𝒳` is proper and
empty when `𝒳_k` is. The reduction map `red_𝒳` is anticontinuous. [MN (1.9.1), (2.2.1), (2.2.2).]
Setting (BFJ16) adds: residue characteristic zero (D8), `X` smooth connected projective, and models
normal projective flat integral; `red_𝒳` is the centre map. [BFJ16 §1.1.] *Check:* the adic form is
AdicSpacesPartIII §R2.8 (*good-reduction-locus*).

(g) *Equal characteristic.* Let `𝔜_t` be special over `k[[t]]` and `𝔜` the same formal scheme over
`k`. For `0 < r < 1`, the Berkovich space of `𝔜_t` over `k((t))` with `|t| = r` is the slice
`|t| = r` of `𝔜^ℶ`. That slice maps homeomorphically onto the complement in `T_𝔜` of the zero locus
of `t`. For `𝔜_t` of finite type, `T_𝔜` is homeomorphic to the Berkovich generic fibre of `𝔜_t`.
[Fa 4.6–4.8, 4.11.]

(h) *Zariski–Riemann comparison.* For `k`, `X`, `x` as at the end of (d), let `RZ(X, x)` be the
valuation rings of `k(X)` over `k` dominating `𝒪`. These are the rings centred at `x` in
AdicCoefficientsAndComparisonsPartII §PA.1.7's `Val_K(X)′`.
- The map `π : RZ(X, x) → NL(X, x)` of [dF §2.3] is a continuous surjection, sending a rank-one
  valuation ring to the class of its valuation [dF Proposition 2.12].
- At a normal point of a surface, `π` induces a homeomorphism from the largest Hausdorff quotient
  [dF Proposition 5.1].

**Layer 3. Divisorial points, functions of ideals, integral closure.**

(a) *Divisorial points, in each source's sense.*
- (BJ) `t·ord_E`, with `t ∈ ℚ_{>0}` and `E` a prime divisor on a normal projective birational model
  of a component, together with the trivial valuation of each component [BJ §§1.1.1, 1.1.3].
- (JM, BdFFU, BFJ08) `c·ord_E`, with `c ∈ ℝ_{>0}` and `E` on a normal scheme proper birational over
  `X`; the trivial valuation is not counted [JM §1.3, Remark 3.9; BdFFU §2.1; BFJ08 §1.4].
- (MN, BFJ16) For a component `E` of `𝒳_k` of multiplicity `N_E`, `x_E` is the unique point of
  `red_𝒳⁻¹(ξ_E)`, with valuation `ord_E/N_E` [MN (2.4.1), (2.4.10); BFJ16 §2.4].

The design relates these to ICP2 §12.7 (divisorial with respect to a Noetherian domain) and to
MultiplierIdealsOfPairsAndPointSeparation §9.10a (divisors over `X`).

(b) *Functions of ideals.*
- `log|𝔟| : X^ℶ → [−∞, 0]` is continuous and homogeneous of degree one for scaling [BJ §2.1, (2.1)].
- In (BFJ16) define vertical ideals and fractional ideals and vertical blow-ups (D3). For a vertical
  fractional ideal `𝔞` of a model, `log|𝔞|` is continuous and real-valued on `X^an`
  [BFJ16 §1.1, (2.1)].
- On `T(X, Z)` these functions are homogeneous; they give functions on `NL(X, Z)` only on a slice or
  as ratios (2 (d)).

(c) *Integral closure on the punctured tube.* Let `X` be locally of finite type over `k`, `Z ⊆ X`
closed and nowhere dense, and `I, J` coherent ideals with `V(I) ⊆ Z`. Then `J(U) ⊆ (I(U))‾` for every
affine open `U` exactly when `v_x(J) ≥ v_x(I)` for every `x ∈ T(X, Z)`. Consequently, if moreover
`V(J) ⊆ Z`, then `I` and `J` have the same integral closure on every affine open iff
`log|I| = log|J|` on `T(X, Z)`.

On each affine open it suffices to test the Rees valuations of `I(U)` (ICP2 §12.1). `I(U)` lies in
no minimal prime because `Z` is nowhere dense. Each Rees valuation is, up to scaling, a point of
`T(X, Z)`: its support is a minimal prime and its centre lies in `V(I)`.

*Settled in triage* (filed as "to be established", with `X` normal, integral and separated; none of
these is needed):
- (⇒) Let `x` have support `𝔮` and centre in an affine `U`. Then `v_x` is a valuation of
  `Frac(𝒪(U)/𝔮)`, nonnegative on `𝒪(U)/𝔮`. Persistence (ICP2 §5.1) and ICP2 §7.4 give
  `v_x(J) ≥ v_x(Ī) ≥ v_x(I)`.
- (⇐) Use ICP2 §7.3 (c). For a minimal prime `P` of `𝒪(U)` and a discrete valuation ring `V`
  between `𝒪(U)/P` and `κ(P)` with centre in `V(I)`, the valuation of `V` is a point of `T(X, Z)`,
  because `P ∉ Z`; so the hypothesis gives `JV ⊆ IV`. If the centre is not in `V(I)`, then
  `IV = V`. When `𝒪(U)/P` is a field, `P ∉ V(I)` because `Z` is nowhere dense.

Checks: `Z = ∅` forces `I = 𝒪_X`; the filed normal integral case.

**Layer 4. Piecewise linear functions and model functions.**

(a) *Three settings.*
- (i) *(BFJ16), `v_K(ϖ) = 1`.* `Div_0(𝒳)` is the group of vertical Cartier divisors and
  `φ_D = log|𝒪_𝒳(D)|`. `𝒟(X)` (respectively `𝒟(X)_ℤ`) is the space of the `φ_D` for `ℚ`-divisors
  (integral divisors) on all models [BFJ16 §2.5, Definition 2.1]. [BFJ16 Proposition 2.2 and proof:]
  - `D` is determined by the values of `φ_D` at the `x_E`, and is effective iff `φ_D ≥ 0`.
  - For a vertical ideal `𝔞`, `𝔞·𝒪` is `𝒪(D)` on the normalization of the blow-up (D3), and
    `log|𝔞| = φ_D`.
  - On each model, the group generated by the `log|𝔞|` is `𝒟(X)_ℤ`. It is stable under maxima and
    separates points.
- (ii) *Trivially valued, `X` proper over any field (D8).*
  - Flag ideals are `𝔾_m`-invariant coherent fractional ideals on `X × 𝔸¹`, trivial on `X × 𝔾_m`;
    equivalently `Σ_λ 𝔞_λ ϖ^{−λ}` with `(𝔞_λ)` decreasing, `𝒪_X` for `λ ≪ 0` and `0` for `λ ≫ 0`.
  - `φ_𝔞 = max_λ (log|𝔞_λ| + λ)` is continuous and real-valued, and is multiplicative and
    max-additive in `𝔞`.
  - `PL(X)` is their `ℚ`-span. It is stable under finite max and min and under the `ℚ_{>0}`-action
    `(t·φ)(v) = tφ(t⁻¹v)`, contains `ℚ`, and separates points.

  [BJ §2.1, (2.2)–(2.6), Definition 2.1, Lemma 2.3.]
- (iii) *(BFJ08), at a smooth closed point `0` of an affine variety over an algebraically closed field
  of characteristic zero, `n ≥ 2`.* `V̂` is the set of semivaluations of `𝒪(X)` trivial on `k` with
  `ν(m) > 0`, and `V` its slice `ν(m) = 1`. `V` is compact. `V̂` minus the point infinite on `m` is
  `T(X, 0)`, so `V` is the slice of 2 (d), and `log|𝔞| = −ν(𝔞)`. [BFJ08 Setting, §§1.2–1.3,
  Definition 1.3, Remark 1.4.]

(b) *Density.* By the lattice Stone–Weierstrass theorem (Mathlib
`ContinuousMap.sublattice_closure_eq_top`):
- (ii) `PL(X)` is dense in `C(X^ℶ, ℝ)` [BJ Theorem 2.2].
- (iii) the `ℚ`-span of the `log|𝔞|`, for `𝔞` `m`-primary, is dense in `C(V, ℝ)` [BFJ08
  Proposition 1.15 and proof].
- (i) `𝒟(X)` is dense in `C(X^an, ℝ)` [BFJ16 Corollary 2.3]; for its relation with
  TropicalAndBerkovichArithmetic §6.4, see D5.

(c) *Density of divisorial points.*
- (i) [BFJ16 Corollary 2.4]; (MN) in every residue characteristic [MN Proposition 2.4.12].
- (ii) Imported (D4) from ArakelovGeometryAndAbelianHeightsPartII §2.4. BJ Theorem 2.14 (`X^div`
  dense; equal to `X^an` in dimension zero) is a Check.

(d) *Evaluation.* In (i), `x ↦ (D ↦ φ_D(x))` is a homeomorphism of `X^an` onto its image in the limit
over the models of the real duals of the `Div_0(𝒳)`; the image is described in 5 (d). [BFJ16
Corollary 2.5.]

**Layer 5. Dual complexes, monomial points, skeleta, retractions, limit theorems** (filed (a)–(d);
(e) moved, D2).

(a) *Dual complexes, strict case.* Let `Y` be locally Noetherian excellent and `D` a strict normal
crossings divisor (SchemeAndStackFoundations §4.17; multiplicities as in Th Définition 4.1 enter
through the reduction only). Stratum points are generic points of irreducible components of the
intersections `D_J`.
- [Th Définition et Proposition 4.4 (1), (3), and (2) as corrected here.] For a total order on the
  components, the incidence complex `Δ(D)` is the colimit over `Supp D` of the standard simplices on
  the ordered sets of components through each point. Its non-degenerate `q`-simplices are the
  stratum points on `q + 1` components.
- *Correction.* The simplicial set depends on the order: for three components in a chain, the orders
  1 < 2 < 3 and 2 < 1 < 3 give non-isomorphic simplicial sets. Thuillier prints its independence.
- *Settled in triage.* `|Δ(D)|` is independent of the order, and its points are the pairs `(η, w)`,
  with `η` a stratum point and `w` a positive family indexed by the components through `η` with sum
  1 [MN (3.1.2) for sncd-models]. Realization commutes with colimits; the geometric simplex on a
  finite set needs no order; and the colimit may be taken over the finite poset of stratum points,
  because every point lies on exactly one irreducible component of the regular scheme `D_{J(x)}`.
- *Cone complex.* `Σ(Y, D)` is a cone complex in the sense of ConeComplexesAndSubdivisions §§1.1–1.2
  [JM §4.2; BFJ16 §3.1; BFJ08 §1.5].
  - *Settled in triage:* cells are the stratum points together with the generic points of `Y`. The
    cone of a cell is `ℝ_{≥0}^{J(η)}` with lattice `ℤ^{J(η)}`. The face for `J′ ⊆ J(η)` is the
    unique stratum point of `D_{J′}` generalizing `η`. That §1.1 allows two cells to share several
    faces is what makes components meeting in several strata admissible.
- When every `D_J` is irreducible or empty, `Δ(D)` is the simplicial complex of the sources
  [BFJ16 Definition 1.1, §3.1; BFJ08 §1.5].
- Comparisons in the common range: StableReduction §1.4 (dual graph of a nodal curve),
  TropicalAndBerkovichArithmetic §0.23 (hybrid models), LogCalabiYauPairs §3.1 (D6).

(b) *Monomial points.*
- *(JM).* [JM §1.2, Definition 3.2, §3.1, Lemma 4.5, Remarks 3.8, 3.9.] `X` is separated, regular,
  connected, Noetherian and excellent over `ℚ`, and `Val_X` carries the topology of 1 (f).
  Log-smooth pairs `(Y, D)` are those of JM. `QM_η(Y, D)` consists of the monomial valuations of
  LocalUniformization §1.2 at `η`. `v ↦ (v(D_i))` maps it homeomorphically onto `ℝ_{≥0}^r`.
  `QM(Y, D)` is the finite union of these, each closed in it, and `QM(X, ∅)` is the trivial
  valuation.
- *(MN).* [MN (2.2.5), (2.4.2), Lemma 2.4.4, Proposition 2.4.6, (2.4.8), (2.4.9), (3.1.3),
  Proposition 3.1.4.] The monomial points `v_α`, `Σ α_i N_i = 1`, of a regular point `ξ` of an
  sncd-model are built in every residue characteristic from LocalUniformization §1.2. They have
  the stated centre and values. For `X` regular and connected, `(ξ, w) ↦` the point with
  `α_i = w_i/N_i` maps `|Δ(𝒳_k)|` homeomorphically onto the skeleton `Sk(𝒳)`, which is empty when
  `𝒳_k` is.
- *(BFJ16).* [BFJ16 Definition 1.1, §3.1, Theorem 3.1.] SNC models; `ev_𝒳`; the dual complex
  `Δ_𝒳`; `ev_𝒳(X^an) = Δ_𝒳`; and the unique continuous section `emb_𝒳` with the stated centres.

(c) *Retractions.*
- *(JM).* `r_{Y,D}` is continuous, the identity on `QM(Y, D)`, satisfies `r(v)(𝔞) ≤ v(𝔞)` with
  equality for ideals of divisors supported on `D`, and is compatible with domination. The connected
  component fixed by the proof of Lemma 4.6 is used. [JM §4.3, Lemmas 4.6, 4.7, Corollary 4.8.]
- *(MN).* `ρ_𝒳 : 𝒳̂_η → Sk(𝒳)` is a continuous retraction with `|f|(x) ≤ |f|(ρ_𝒳(x))`, and is
  compatible with morphisms of sncd-models. [MN (3.1.5), Propositions 3.1.6, 3.1.7.]
- *(BFJ16).* `p_𝒳 = emb_𝒳 ∘ ev_𝒳` is a continuous retraction with `φ_D ∘ p_𝒳 = φ_D`,
  `log|𝔞| ≤ log|𝔞| ∘ p_𝒳`, and the compatibilities between SNC models. [BFJ16 Definition 3.4,
  Lemma 3.5, Propositions 3.6, 3.12 (ii).]

(d) *Limit theorems.*
- (i) *(JM).* Log-smooth pairs are directed. The retractions give a homeomorphism
  `Val_X ≅ lim QM(Y, D)`. Quasi-monomial valuations are dense. Divisorial valuations are dense in
  `QM(Y, D)` for `D ≠ ∅`, and in `Val_X` when `dim X ≥ 1`. [JM Definition 3.2, Theorem 4.9,
  Corollary 4.10, Remarks 3.9, 4.11.] *As corrected here:* Remark 4.11 is printed without the
  dimension hypothesis; for `dim X = 0`, `Val_X` is the trivial valuation, which is not divisorial.
- (ii) *(BFJ08).* `V` is the limit of the dual complexes of the simple modifications above `0`.
  `V`'s quasi-monomial points are the union of those complexes. The group of the `log|𝔞|` is the
  group of integral piecewise affine functions and the colimit of the groups of exceptional
  divisors. [BFJ08 §§1.1, 1.4–1.7, Lemma 1.6, Definitions 1.7, 1.12, Proposition 1.11,
  Theorem 1.13, Proposition 1.14.] Stated by the design from the source (the filing left it
  unstated), and related to (i) on the slice.
- (iii) *(BdFFU).* For a normal complex variety and a normalizing subscheme `N`, the slice
  `ν(I_N) = 1` is the limit of the dual complexes of good resolutions of `N` along the retractions
  `r_π`. [BdFFU Definitions 2.1, 2.2, Theorem 2.3, Proposition 2.4.] *As corrected here:*
  `r_π(ν)(𝔞) ≤ ν(𝔞)` in Proposition 2.4 (b); the arXiv text prints `≥`, against its own proof.
- (iv) *(BFJ16).* Every model is dominated by an SNC model. The `ev_𝒳` give
  `X^an ≅ lim Δ_𝒳`. `p_𝒳 → id` pointwise. Quasi-monomial points are dense. [BFJ16 Corollaries
  3.2, 3.9.] The comparison with TropicalAndBerkovichArithmetic §0.23 (hybrid models over `ℂ((t))`)
  is a Check.

In (i) and (iv) the existence and cofinality of pairs and models are
ResolutionOfSingularitiesCharacteristicZero §§5.1, 7.5, 7.7.

## Suppliers

Each roadmap is on main or earlier in the board's merge order. `ORDER.txt` positions are in
brackets; main roadmaps not listed there merged earlier.
- **TropicalAndBerkovichArithmetic** (main) [252]:
  - imported: §§0.1, 0.3, 0.7–0.9 (spectrum, topology, compactness, Hausdorff, pull-back); §0.15
    (completed residue fields); §§0.19, 0.21 (affinoid domains, analytic atlases; trivially valued
    objects included); §0.22 (analytification over any complete non-archimedean field, the trivial
    one included);
  - compared only: §§0.23, 0.28, 0.31, 6.1, 6.4.
- **ArakelovGeometryAndAbelianHeightsPartII** (main) [374]: §2.4 (D4); §2.1 and §7.6 (1) for
  comparison.
- **AdicCoefficientsAndComparisonsPartII** (main) [425]: §PA.1.7.
- **IntegralClosureOfIdealsAndReductionsPartII** (#4686) [430]: §§5.1, 5.2, 7.3, 7.4, 12.1–12.4,
  12.7. Its §§7.6 and 12.3 serve the later general pairs.
- **LocalUniformization** (board design) [431]: §§1.2, 2.5, 5.4.
- **ConeComplexesAndSubdivisions** (#4702) [459]: §§0.1–0.2, 1.1–1.2.
- **SchemeAndStackFoundations** (main): §4.17 (`SNCData`, `IsStrictNormalCrossings`), §0.21
  (excellent schemes), §4.11 (modifications).
- **ResolutionOfSingularitiesCharacteristicZero** (main) [21]: §§5.1, 7.5, 7.7.
- **For comparison only:**
  - AdicSpacesPartIII §R2.8 (*good-reduction-locus*);
  - StableReduction §1.4;
  - MultiplierIdealsOfPairsAndPointSeparation §9.10a;
  - ArithmeticDynamics §4.1a;
  - DiamondsAndVStacks §D5.13 and AdicSpacesPartIII §R2.3 (general pairs, later);
  - LogCalabiYauPairs §§3.1–3.2 (#4246, not in the merge order, D6).
- **Mathlib:** `MulRingSeminorm`; `ContinuousMap.sublattice_closure_eq_top`;
  `AlgebraicGeometry.Scheme.IdealSheafData`; `Scheme.Hom.normalization`; the valuative criteria for
  separatedness and properness.
- **Tau Ceti:** `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`,
  `Valuation.isPrime_centerIdeal` (`TauCeti/RingTheory/Valuation/Center.lean`); the blow-up
  `Scheme.IdealSheafData.blowup` with `blowupToBase` (`TauCeti/AlgebraicGeometry/Blowup/`).

## Consumers

- ToroidalSemistableReduction: dual complexes of snc divisors on excellent schemes, and skeleta of
  models over a complete discrete valuation ring (Layer 5). Its filing names this roadmap as their
  owner.
- The proposed `NormalizedLinksAndModelFunctionsPartII`: toroidal skeleta, homotopy type and general
  pairs (D2).
- ToroidalEmbeddings, whose filing leaves the Berkovich side here: the embedding of its cone complex
  in `X^ℶ` comes with the Part II.
- Later roadmaps that build modifications through valuations centred in a closed subset, valuative
  multiplier ideals and log discrepancy (JM §§5–7, BdFFU §§3–5), weight functions and the
  Kontsevich–Soibelman skeleton (MN §§4–6), pluripotential theory over trivially valued fields (BJ
  §§3–), non-archimedean Monge–Ampère theory (BFJ16 §§4–), and surface singularities (Fantini §§7–10).

## Sources

All in `sources.toml`. Every text cited for a target was read: certified, operator-local or open
repository.

| Key | Work | Read | Cited for |
|---|---|---|---|
| Th | Thuillier, manuscripta math. 123 (2007) | published, operator-local | 1 (a)–(d), (g); 2 (a)–(c); 5 (a); Part II |
| Fa | Fantini, Trans. AMS 370 (2018) | arXiv 1412.4676v2 numbering | 1 (b), (e); 2 (a), (b), (d), (g) |
| BBT | Ben-Bassat–Temkin, Adv. Math. 234 (2013) | arXiv 1201.4227v3 | 2 (a)–(c) |
| dF | de Felipe, Trans. AMS (2019) | arXiv 1711.03909v1 numbering | 1 (a); 2 (d), (h) |
| BFJ08 | Boucksom–Favre–Jonsson, Publ. RIMS 44 (2008) | arXiv math/0702487v2 | 3 (a); 4 (a)(iii), (b); 5 (a), (d)(ii) |
| JM | Jonsson–Mustaţă, Ann. Inst. Fourier 62 (2012) | arXiv 1011.3699v3 | 1 (f); 3 (a); 5 (a)–(d) |
| BdFFU | Boucksom–de Fernex–Favre–Urbinati, LMS LNS 417 (2015) | arXiv 1307.0227v1 | 3 (a); 5 (d)(iii) |
| BJ | Boucksom–Jonsson, Ann. Fac. Sci. Toulouse 31 (2022) | arXiv 1801.08229v4 | 1 (e), (f); 3 (a), (b); 4 (a)(ii), (b), (c) |
| BFJ16 | Boucksom–Favre–Jonsson, J. Algebraic Geom. 25 (2016) | arXiv 1201.0187v2 | 2 (f); 3; 4 (a)(i), (b)–(d); 5 |
| MN | Mustaţă–Nicaise, Algebr. Geom. 2 (2015) | arXiv 1212.6328v3 | 2 (f); 3 (a); 4 (c); 5 (a)–(c) |
| ACP | Abramovich–Caporaso–Payne, Ann. Sci. ÉNS 48 (2015) | Numdam | scope (non-strict complexes) |
| EGA1 | EGA I, Publ. Math. IHÉS 4 (1960), Ch. I §8 | Numdam | scope |
| ZS2 | Zariski–Samuel, Commutative Algebra II, VI §17 | uncertified (no legal copy) | scope only |

The operator also holds published copies of BFJ08, BJ, JM and MN. The design compares the arXiv
numbering cited here with them. Nothing is requested: no `needs-references.toml` was written.

## Risks

1. **Size.** Five layers in five source settings. If the design is over size, the cut is:
   - Layer 5 (d)(ii)–(iii) (BFJ08, BdFFU limit descriptions);
   - Layer 2 (g)–(h);
   - all three go to the Part II of D2.

   Layers 1–4 and 5 (a)–(c), (d)(i), (iv) form the core.
2. **Statability.** No Berkovich space, analytification or formal completion along a closed
   subscheme exists at the pins. Headlines must be stated on the carrier of D9. Analytic-space
   structure (1 (b), (g), 2 (a), (f), (g)) stays in prose. The BJ generation-of-topology statement
   for proper `X` over any field (1 (f), D8) must be proved, not assumed.
3. **Normalized blow-ups and closures of ideal sheaves have no owner** (D3). If the design needs
   more than the normalization of a blow-up (the universal property, or `(Iⁿ)‾` read on it), it must
   raise a gap. ICP2 does not own them; its unfiled continuation does.
4. **Open suppliers.** ICP2 (#4686), ConeComplexesAndSubdivisions (#4702) and LocalUniformization
   (a design, no pull request yet) may renumber. LocalUniformization §1.2's real-weight monomial
   valuations in every regular local ring carry the (MN) monomial points.
5. **Residue characteristic in BFJ16.** If §2 of BFJ16 needs residue characteristic zero, (i) keeps
   it; MN's statements cover every residue characteristic.
6. **Corrections rest on this triage's reading.**
   - Th 4.4 (2): the order-dependence counterexample is in the report.
   - BdFFU 2.4 (b): checked against the proof in arXiv v1; the printed volume was not opened.
   - JM Remark 4.11, dimension zero.
7. **LogCalabiYauPairs outside the merge order.** If it is ordered before this roadmap, the common
   range of 5 (a) should import its §3.1 instead of only comparing with it.
