# PKG-GeometricCalculusOfVariationsDictionary

The package of the accepted design: `packages/GeometricCalculusOfVariationsDictionary/README.md`,
`Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and the two units under
`additions/`. The design's seven layers, thirty-two sections, every Check and every worked example
are kept; the plan (`design/plan.json`) is unchanged, both of its `gaps` entries being realised as
supplier additions.

## Headline theorems

| Headline (README) | Status at the pins |
|---|---|
| 1.1 Listing values in increasing order is an isometry of A_Q(ℝ) into ℝ^Q | stated: `qDist_eq_dist_sortedValues` |
| 1.3 Lipschitz extension of Q-valued maps, C(m, Q) independent of n, with the sup bound (De Lellis–Spadaro 2011 Theorem 1.7) | stated: `exists_qLipschitz_extension` |
| 1.6 Rademacher's theorem for Q-valued maps (De Lellis–Spadaro 2011 Theorem 1.13) | stated: `ae_isQStronglyDifferentiableAt` |
| 1.8 Area formula and boundary of the graph current of a Lipschitz Q-valued map (De Lellis–Spadaro 2015 Corollary 1.11, Theorem 2.1) | not statable: no graph current. It is the push-forward, along the Lipschitz graph maps, of restrictions of the integration current to measurable sets, which are not normal; Tau Ceti's `Distribution.lipschitzPushforward` is defined only for normal currents with compact support |
| 2.1 Real Q-valued maps on a bounded open set: W^{1,2} exactly when the ordered sheets are | stated: `memQW1p_two_iff_sortedValues` |
| 2.1 Dirichlet energy of a real Q-valued map = sum of the sheets' energies | stated: `qDirichletEnergy_eq_sum_of_sortedValues` |
| 3.3 The boundary map 𝐈_{n+1}(M; ℤ/2) → B_n(M; ℤ/2) is a two-sheeted covering with fibres {U, U + [[M]]} | not statable: no integral currents modulo 2 on a manifold and no flat metric on them. Tau Ceti has real currents on a manifold and their mass, and integer-rectifiable/integral currents only on open subsets of a finite-dimensional inner product space; neither library has flat chains modulo p |
| 3.5 ω_k nondecreasing in k, scaling cⁿ under c²g, ω₁(S^{n+1}) ≤ \|Sⁿ\| | not statable: same carriers missing, and the sweepouts of 3.4 are defined through the class of the 3.3 cover |
| 5.6 For a convex Carathéodory integrand, ℱ ≤ ℱ̄ (ℒ ≥ 0) | stated: `integralFunctional_le_relaxedFunctional` |
| 6.2 First inner variation of ∫ F(Du) at a Lipschitz map is −∫ T : Dξ | stated: `hasDerivAt_integral_comp_innerVariation` |
| 6.2 λx_n⁺ is stationary for the Alt–Caffarelli energy exactly when λ = Q (λ, Q > 0) | stated: `altCaffarelli_halfSpace_stationary_iff` |

The module docstring of `Suggested.lean` names the three that are not statable, with what each
lacks. Definitions in the file, each with a real body and each needed by a stated headline:
`qPoint`, `qDist`, `sortedValues` (1.1), `IsQStronglyDifferentiableAt` (1.6),
`IsQSobolevBound`, `MemQW1p`, `qDirichletEnergy` (2.1), `integralFunctional` (5.1),
`relaxedFunctional` (5.5), `altCaffarelliEnergy` (6.1). Nothing else is in the file: no API
lemma, Check or example.

The README's Summary lists four statements; I folded the Lipschitz extension and Rademacher
theorems into its first statement and rewrote its third and fourth to carry exactly the hypotheses
of the layers (convexity for ℒ ≥ 0, p = q for the vanishing; λ, Q > 0).

## Elaboration

`lake env lean` on the package's `Suggested.lean`, run from the content checkout: exit 0,
**8 warnings, all `declaration uses 'sorry'`**, no other message. The header is `module`, then
twelve Mathlib module imports and `TauCeti.Analysis.Sobolev.W1p.Basic` (all `public import`), no
bare `import Mathlib`, no `set_option`. `#min_imports` suggested an odd single Mathlib module
(`Mathlib.Analysis.LocallyConvex.AbsConvexOpen`) plus the Tau Ceti module; I used meaningful
modules instead and checked that the file elaborates with them.

**Binder check.** I put `#check @name` for all 18 declarations in one scratch file and elaborated
it once. Each elaborated type matches its README statement: every hypothesis is in the signature
(no section `variable`s are used at all); the smoothness hypotheses elaborate to
`ContDiff ℝ (↑⊤) ξ`, i.e. C^∞, not analytic; the Lipschitz constants are `NNReal`, which is what
excludes the negative-K instance below. Nothing changed as a result, except the README was edited
to match two signature choices: (a) the definitions of 1.1, 1.6 and 2.1 are stated in the README
for a general normed additive group / normed spaces, as in Lean; (b) 5.5's relaxation is stated
for real-valued functions (N = 1), as in De Filippis–Mingione and in Lean.

## Review notes applied

- **C01** (the Lipschitz approximation bullet of 2.1 stated for 1 ≤ p ≤ ∞ but bounded only for
  p < ∞): the bullet now reads "For bounded Lipschitz Ω, 1 ≤ p < ∞ and λ > 0".
- **N01** (last Check of 1.3): "slope ±1 almost everywhere on every interval (k − 1, k), so
  |g′| = √n almost everywhere there".

## Supplier additions (the plan's `gaps`)

Both `gaps` entries are realised as units appended to the end of GeometricCurrents Layer G4
(after §G4k, before `## G5.`), recorded in `additions.json`:

| slug | unit | id | title |
|---|---|---|---|
| `mod-p-top-dimensional-constancy` | `additions/mod-p-top-dimensional-constancy.md` | G4l | Constancy modulo p |
| `mod-p-small-fillings` | `additions/mod-p-small-fillings.md` | G4m | Small fillings modulo p |

- Ids: Layer G4's units are `### G4a.` … `### G4k.` on main and at both open revisions of
  GeometricCurrents; no line of its README mentions G4l or G4m, and no board package's
  `additions.json` adds to GeometricCurrents. Form: `###` heading with the id and title, prose,
  `*Needs:*` line, `Checks:` list, as G4k has.
- Neither statement exists already: searched GeometricCurrents (its G2 states integral constancy,
  its G3 twisted integral constancy; nothing modulo p), all roadmaps on main and in open pull
  requests, and the pinned libraries (Tau Ceti has no currents modulo p).
- Each unit carries a route visible from the sections its Needs line cites, and cites sources only
  with locators this roadmap's README gives (3.3 cites both): G4l, De Pauw–Hardt Theorem 7.6 and
  DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4 (the nonorientable loop argument, read);
  G4m, Almgren 1962 Theorem 2.4 in the form MarquesNeves2017 Section 3.1 uses it (p = 2,
  k = dim M − 1; read in MarquesNeves2017). The general-p, general-k route of G4m asks for the
  isoperimetric inequality modulo p, obtained by running G4a's deformation theorem with masses
  modulo p; that step is part of what the unit asks to be proved.
- No Lean: GeometricCurrents' `Suggested.lean` carries signatures only for headline theorems, and
  currents modulo p on a manifold are not statable at the pins, so neither unit has a `.lean`
  file.
- No `gaps` entry was removed from the plan; the README names no `gap:` and no "must provide".

## Duplication sweep and ownership

Searched by object in every roadmap on main and at the heads of all open roadmap pull requests
(`roadmaps grep`, README and Lean), and in the pinned Mathlib and Tau Ceti: Q-valued /
multiple-valued functions, A_Q and special Q-points, frequency function, Dir-minimizers, volume
spectrum, Almgren–Pitts, sweepouts, widths, almost minimizing, concentration of mass, 𝐅-metric,
(p, q)-growth, Lavrentiev, Lebesgue–Serrin / relaxation, inner and domain variations,
energy–momentum, Möbius energy / O'Hara, Allen–Cahn, double-well, two-valued sections, graph
currents, Kirszbraun. Findings:

- Almgren–Pitts and sweepouts appear only in other roadmaps' out-of-scope lists (Varifolds on
  main; MinimalSurfacesInThreeManifolds and PolyhedralAndCubicalComplexesDictionary, open).
  Poincare3D's "almost minimizing families" are loop families under Ricci flow, a different
  object.
- Energy–momentum: LocalVariationalFieldTheory Layer 4 (on main) states formal Noether currents of
  jet-bundle Lagrangians; 6.2 is the analytic inner variation at a Lipschitz map. Not a duplicate;
  I added one bullet under "Cited, not restated" in Scope saying so.
- Two-valued sections (HarmonicMapsDictionary §7.1) and double-well potentials
  (AllenCahnPhaseTransitions §1.1, open) were already settled by the design (cited, respectively
  stated here with the sentence saying where they belong).
- Kirszbraun appears only in ArithmeticTensorPricesPartII and CATZeroSpaces (open), for
  pseudometrics, not Q-valued maps.

**Removals: none.** No definition or theorem of the design is stated elsewhere. Ownership against
open pull requests was checked by these searches over all open heads; no declaration of
`Suggested.lean` reuses a name of another roadmap's Lean file.

Notions moved down from later roadmaps: none. (The Allen–Cahn objects of 4.3 belong with
AllenCahnPhaseTransitions, an open pull request outside the merge order; the design states them
here with a sentence saying so, and the package keeps that.)

## What the README could not support

Nothing of the design was dropped. Two statements were made more precise because the Lean
signature exposed degenerate cases: the sup bound of the Lipschitz extension needs B nonempty
(stated, with the reason), and K ≥ 0.

## Sources

- Fetched for the supplier units and 3.3: `DePauwHardt2014` (J. Math. Anal. Appl. 418, DOI
  resolved by the service) and `Almgren1962` (Topology 1); both paywalled, recorded
  `uncertified`, and cited only by the locators that the texts citing them give
  (DeLellisHirschMarcheseSpolaorStuvard2026 bibliography [10] with "Theorem 7.6" in Section 12.4;
  MarquesNeves2017 reference [2] with "Theorem 2.4" in Section 3.1). My first fetch of Almgren1962
  used a DOI I supplied, which the service resolved to a different paper (Atiyah–Hirzebruch); I
  removed that entry and re-fetched by author and title, which recorded the right work.
- Manifest locators widened: DeLellisHirschMarcheseSpolaorStuvard2026 (Section 12.4, cited for
  3.3) and MarquesNeves2017 (Section 3.1).
- Read in the cached texts for this package: De Lellis–Spadaro 2011 Theorem 1.7 with (1.8), the
  proof of Theorem 1.7 (Whitney decomposition), Definition 1.9 and Theorem 1.13 (lines 495–502,
  562–600, 629–640, 780–790); DeLellisHirschMarcheseSpolaorStuvard2026 Section 9 line 1775 and
  Section 12.4 (lines 2337–2346) and reference [10] (line 2418); MarquesNeves2017 Section 3.1 and
  Lemma 3.2 (lines 425–454) and reference [2] (line 1350).
- No `needs-references.toml`: every text cited is either in the cache or settled as uncertified.
- The Summary names no end goal: the filed text's "Why it matters" opens with a census statement,
  not an end goal, and no consumer or supplier statement gives one.

## Adversarial pass

Rows for every statement written or changed in this package. "README ↔ Lean" means the README
statement and the Lean signature were compared and agree.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `qDist` (1.1, infimum over representing tuples) | Q = 0; Q = 1; T = [[0]] + [[2]], S = 2[[1]]; the variant ⨅ over all tuples with a Prop condition | Q = 0: √(empty sum) = 0; Q = 1: ‖P − S‖; G² = min(1 + 1, 1 + 1) = 2; in ℝ an iInf over a false Prop is sInf ∅ = 0, which would make every distance 0 | the subtype form (nonempty, bounded below) gives the true minimum | wrote the Lean definition over subtypes |
| `qDist_eq_dist_sortedValues` (1.1) | a = 0, b = 1, c = 0, d = 3; general a ≤ b, c ≤ d; Q = 3, T = 2[[0]] + [[1]], S = [[0]] + 2[[1]]; Q = 0 | monotone 0 + 4 = 4, crossed 9 + 1 = 10, so G = 2 = dist((0,1),(0,3)); crossed − monotone = 2(b − a)(d − c) ≥ 0; sorted (0,0,1), (0,1,1), dist 1 = G; both sides 0 | holds | none |
| `exists_qLipschitz_extension` (1.3) | B = ∅ with Q = n = 1; K = −1 with B a point; K = 0; Q = 1 componentwise (B = {0, …, n}, f(k) = e₁ + ⋯ + e_k) | B = ∅: hypothesis holds with M = 0 for P = 0 and P = 1, forcing g ≡ [[0]] and g ≡ [[1]]: impossible, so the sup clause needs B ≠ ∅; K = −1: conclusion asks qDist ≤ −C·dist < 0 for x ≠ y: impossible, so K ≥ 0 (`NNReal`); K = 0 forces f constant on B and g constant works; componentwise: \|g′\|² = n a.e., so no n-free constant that way | holds as stated (B.Nonempty, K : ℝ≥0) | added the B ≠ ∅ clause and its reason to the README |
| `IsQStronglyDifferentiableAt` (1.6) | [[x]] + [[−x]] at 0; Q = 1; the weaker variant without L_i = L_j | common slope L: G² = 2x²(1 + L²), not o(x²), so not strongly differentiable; slopes {1, −1} allowed in the weak notion; Q = 1: o(‖h‖) of the single sheet is Fréchet differentiability | definition separates the two notions | none |
| `ae_isQStronglyDifferentiableAt` (1.6) | Q = 1, u = \|x\|; u = [[x]] + [[−x]]; m = 0; Q = 0 | fails only at 0 (null); fails only at 0; ℝ⁰ is a point, h = 0, the o-condition reads 0 = o(0); Sym H 0 is a point | holds | route's Q = 1 case cites `LipschitzOnWith.ae_differentiableWithinAt` (u Lipschitz on Ω only) |
| `IsQSobolevBound`, `MemQW1p` (2.1) | Q = 1, bounded U; U = ℝ, p = 2, Q = 1; measurability | G(u, T) = \|u − T\|; on ℝ, \|u\| ∈ L² forces {\|u\| ≤ 1/2} of infinite measure, where \|u − e\| ≥ 1/2, so the class is empty (as the README's non-example says); off one null set the G(u, T_i) for a countable dense {T_i} are Borel, so u is Lebesgue measurable | holds; Lean drops "measurable", which the conditions imply | README sentence on measurability |
| `qDirichletEnergy` (2.1) | [[x]] + [[−x]] on (−1, 1); u ∉ W^{1,2} | least ψ = \|∂(−\|x\|, \|x\|)\| = √2, ∫_{−1}^{1} 2 = 4; ⨅ over no ψ in ℝ≥0∞ = ⊤ | holds | none |
| `memQW1p_two_iff_sortedValues` (2.1) | [[x]] + [[−x]] on (−1, 1); u = [[0]] + [[1_{x>0}]]; U = ℝ unbounded, u = 2[[0]] | sheets ∓\|x\| ∈ W^{1,2}, both sides true; sheet 1_{x>0} ∉ W^{1,2} and G(u, 2[[0]]) = 1_{x>0} ∉ W^{1,2}, both false; on ℝ the sheets 0 are in W^{1,2} but G(u, 2[[1]]) = √2 ∉ L²(ℝ): the iff fails, so boundedness is needed | holds with bounded U | none |
| `qDirichletEnergy_eq_sum_of_sortedValues` (2.1) | [[x]] + [[−x]]; 2[[x]] on (−1, 1); boundary of the sorted cone | 4 = 2 + 2; sheets (x, x): Σ∫\|∇\|² = 4, least ψ for G is √2: ∫ 2 = 4; where a_i = a_{i+1}, ∂a_i = ∂a_{i+1} a.e. and the direction ∂_j a/\|∂_j a\| is a limit of (a − t)/\|a − t\| with t in the cone, so sup_T \|∂_j G(u, T)\| = \|∂_j a\| | holds | none |
| `integralFunctional` (5.1, N = 1) | F = ½\|z\|², w = 2x₁ + x₂ on the unit square; F negative | \|∇w\|² = 5, value 5/2 (the scalar analogue of 5.1's Check); ENNReal.ofReal reads F through its positive part | holds | README says "read through its positive part" |
| `relaxedFunctional` (5.5) | p = q, F = \|z\|^p; no admissible sequence | constant sequence gives ≤, weak lsc of the norm ≥, so ℱ̄ = ℱ; ⨅ over none = ⊤ = inf ∅ | holds | README: N = 1, no growth needed for the formula |
| `integralFunctional_le_relaxedFunctional` (5.6) | F = \|z\|^p; nonconvex F(z) = 2z⁴ − 2z² + 1, B = (0, 1), p = q = 4; p = 1 and p = ∞ | equality; F has (4,4)-growth (μ = 1: (2 − ν)z⁴ − (2 + 2ν)z² + 1 − ν ≥ 0 iff ν ≤ 1/5; 2(z² + 1)² ≥ F), sawtooth slopes ±2^{−1/2}: ℱ = F(2^{−1/2}) = 1/2 < 1 = ℱ(0), so ℒ(0, B) < 0 without convexity; Mazur's lemma applies in every normed space, Fatou gives norm-lsc | holds; convexity necessary | new negative-control Check in 5.6 |
| `hasDerivAt_integral_comp_innerVariation` (6.2) | n = N = 1: F = z², u = x²; F = z², u = \|x\|; F = z⁴, u = x; n = 0 | d/dt ∫4(x + tξ)²(1 + tξ′)² = ∫(8xξ + 8x²ξ′) = −8∫xξ, formula ∫ u′²ξ′ = ∫4x²ξ′ = −8∫xξ; ∫(1 + tξ′)² has derivative 2∫ξ′ = 0, formula ∫ξ′ = 0; 4∫ξ′ = 0 and 3∫ξ′ = 0; ξ = 0, both 0 | holds; sign agrees with the Conventions' witness +∫u′²ξ′ | none |
| `altCaffarelliEnergy` (6.1) | v = 2x₂⁺, Q = 1, D = (−1, 1)² | (4 + 1)·2 = 10 | holds | none |
| `altCaffarelli_halfSpace_stationary_iff` (6.2) | λ = Q; λ = 2, Q = 1, ξ = φ e_n with ∫_{x_n=0} φ = c > 0; Q = −1, λ = 1; n + 1 = 1 | derivative (Q² − λ²)∫ξ_n: Dirichlet part ∫_{x_n>0} λ²(2∂_nξ_n − div ξ) = −λ²∫ξ_n, volume part −Q²∫_{x_n>0} div ξ = Q²∫ξ_n; 0; −3c ≠ 0; Q = −1 gives a stationary λ = 1 ≠ Q, so Q > 0 is needed; on ℝ the hypersurface integral is ξ(0) | holds with λ, Q > 0 | none |
| 1.3 last Check (N01) | n = 3, j = i + 1, x ∈ (i, i + 1/2) and (i + 1/2, i + 1) | g_i = x − i + 1 (slope 1), then i + 2 − x (slope −1); tent points are measure 0; \|g′\|² = 3 a.e. | holds a.e. | "almost everywhere" added |
| 2.1 Lipschitz approximation (C01) | p = ∞ | λ^{−p} is meaningless at p = ∞ | holds for p < ∞ | "1 ≤ p < ∞" added |
| 2.1 *Real values* route | n = 1, interior and boundary points of the cone | see the energy row | holds | none |
| G4l (constancy modulo p) | open Möbius band, p = 2, 3, 4; changing the orientation on A; m = 1 | boundary −2[[c]] ≡ 0 mod 2, ≢ 0 mod 3; 2T: boundary −4[[c]] ≡ 0 mod 4, multiplicity 2 ∈ (−2, 2], mass mod 4 = 2·area; change 2c[[A]] ≡ 0 iff 2c ≡ 0; m = 1: a set of perimeter < 1 in an interval is null or full | holds | none |
| G4l route | B₁ with ‖B₁‖(K) < ε | θ − φ = β₁ + pβ′, so θ ≡ φ off {β₁ ≠ 0}, of measure ≤ ‖B₁‖(K) < ε (\|β₁\| ≥ 1 there); jumps of φ outside pℤ: H^{m−1} ≤ ‖A‖(K) by G4e's comparison applied to pA′ + A ≡ A | holds | none |
| G4m (small fillings modulo p) | k = 0; M = S¹, p = 2, δ_x + δ_y at arc distance d < 1 | 0-chain of mass < 1 is 0, so C = 2; F² = d (A = 0 forced, B odd on one arc); fillings of length d and 2π − d differ by [[S¹]] | holds | none |
| Summary statements 1–4 | as in the rows above | as above | each is a statement the layers make, with the same hypotheses | rewritten |

## Dependency and section checks

Dependency check (on the final README):

```
depcheck: 118 roadmaps, 530 edges, 0 problem(s)
```

Section check against the content repository's main (on the final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
sections: 0 finding(s) against 1b00eade1b3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check reads the README over a clone of main and applies no supplier addition, so an
exact `GeometricCurrents §G4l` or `§G4m` on a *Needs:* line is `UNRESOLVED` until the worker
applies the units. The *Needs:* line of 3.3 therefore cites the two new units by their layer and in
words: `GeometricCurrents Layer G4 (the sections on constancy modulo p and on small fillings modulo
p at the end of that layer)`, beside `GeometricCurrents §§G4e, G4f and G4h`. Everywhere else (the
prose of 3.3, the Layer 3 Dependencies, Scope and ownership, the supplier contracts) the exact ids
§G4l and §G4m stay, and once the units are on main the *Needs:* line can name them so too. With
the exact ids on that line, appending the two units to GeometricCurrents Layer G4 (before `## G5.`)
in a throwaway local clone of the content checkout under the scratch directory and running the same
check there gave:

```
sections: 0 finding(s) against 53fbe14840b0 (CYCLE, UNRESOLVED and HELD block)
```

## Worker check repairs

- `tex`: the README wrote superscripts and subscripts with braces outside code spans (237 groups:
  `W^{1,2}`, `S^{n+1}`, `∫_{−1}^{1}`, `1_{u>0}`, …). Each group is now written in the form
  GeometricCurrents uses (`ℝ^(n+1)`): a group of one character loses its braces (`∫_(−1)^1`), any
  other has parentheses (`W^(1,2)`, `S^(n+1)`, `1_(u>0)`, `Σ_(i=1)^Q`). Code spans and code blocks
  are untouched (braces are allowed there). A mechanical comparison confirms that the README differs
  from its earlier text only in brace and parenthesis characters, line for line; the worker's TeX
  scan now gives 0 hits.
- `section-needs`: the two `UNRESOLVED` lines of line 821 (3.3), repaired as described above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | GeometricCurrents §G4l | as the addition `mod-p-top-dimensional-constancy` | yes: two fillings differ by 0 or [[M]], and [[M]] has boundary 0 modulo 2 | on the *Needs:* line as GeometricCurrents Layer G4 and in words; resolves once applied (simulated) |
| 3.3 | GeometricCurrents §G4m | as the addition `mod-p-small-fillings` | yes: fillings of mass ≤ C F for F < ν, k = n, p = 2 | on the *Needs:* line as GeometricCurrents Layer G4 and in words; resolves once applied (simulated) |
| 5.1, 5.5 | PDE §1.1 | on main | yes: `TauCeti.W1p` with value and gradient | — |
| G4l | GeometricCurrents §§G2, G4c, G4e, G4f; GeometricMeasureTheory Layers 3 and 4 | on main | yes: top-dimensional integer-rectifiable currents, flat decompositions, mass modulo p and its comparison, locally integral currents modulo p; integer-valued BV, scalar coarea, relative isoperimetric inequality (GeometricMeasureTheory Layer 4, n ≥ 2; m = 1 handled in the unit) | — |
| G4m | GeometricCurrents §§G4a, G4c, G4e, G4f, G4g, G4h | on main | yes: deformation and filling estimates, flat norm, mass modulo p, B_k(M; ℤ/p) | — |

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Homogeneous Q-valued map | 1.5 | same |
| Differentiable Q-valued map | 1.6 | same (De Lellis–Spadaro's notion added beside it as "strongly differentiable") |
| Graph of a Q-valued map | 1.7 | reworded (Check 1 through v(Γ_u, 1), Varifolds §2.2) |
| Graph current of a Q-valued function | 1.8 | reworded (Check 3 for the extension to [−1, 1]) |
| Q-valued Sobolev map | 2.1 | reworded (p = ∞ admitted; the Lipschitz-test clause and Check 1 for bounded Ω, both classes empty for infinite measure and p < ∞) |
| Dir-minimizing Q-valued map | 2.3 | same |
| Almgren frequency function | 2.4 | corrected: F01 of the first design review (filed "I_x(0) = lim I_x(r), which exists because I_x is nondecreasing by Almgren's monotonicity theorem"; now: either u ≡ Q[[0]] near x, with no frequency, or H_x > 0 and I_x nondecreasing) |
| Two-valued section of a vector bundle | 1.4 | cited: HarmonicMapsDictionary §7.1 (the comparison with A₂(ℝⁿ) and the three Checks stated in 1.4) |
| Space of Q-points | 1.1 and 1.2 | moved (special Q-points in 1.2) |
| Q-valued function | 1.3 | same |
| Cohomological sweepout | 3.3 and 3.4 | reworded ("a continuous map"; Z_n(M; ℤ/2)_0 read as GeometricCurrents §G4h's B_n(M; ℤ/2); the class of the double cover defined in 3.3) |
| Volume spectrum | 3.5 | same |
| Min-max minimal hypersurface | 4.4 (with 4.3) | same |
| Uniform nonconcentration of mass | 3.1 | same |
| F-metric in geometric min-max theory | 3.2 | same (the varifold of a current cited as GeometricCurrents §§G6.1 and G6.7) |
| Almgren–Pitts width | 4.1 | same ("PolyhedralAndCubicalComplexes (proposed)" followed to PolyhedralAndCubicalComplexesDictionary §§4.1–4.2, where the board placed it) |
| Almost minimizing varifold | 4.2 | reworded (spt read as the support modulo 2, GeometricCurrents §G4g) |
| (p,q)-growth condition | 5.2 | same |
| (p,q)-ellipticity condition | 5.3 | same (Check 3 with n ≥ 2) |
| Local minimizer of an integral functional | 5.4 | same |
| Lebesgue–Serrin–Marcellini relaxation | 5.5 | same, with Check 1 corrected: N01 of the third design review (filed "for w ∈ W^{1,q}(U)"; now "for w ∈ W^{1,p}(U) ∩ W^{1,q}(U)") |
| Lavrentiev gap | 5.6 | same |
| Inner variation | 6.1 | same |
| Stationary point under inner variations | 6.2 | reworded (maps into ℝ^N, the letters of Layers 5–6), with Check 1 corrected: N01 of the fourth design review (filed "along −⟨ξ, ∇u⟩"; now "along ⟨ξ, ∇u⟩" for the section's convention u ∘ Ψ_t, "−⟨ξ, ∇u⟩" for u ∘ Ψ_t⁻¹) |
| Möbius energy of a curve | 7.1 | same ("TotalCurvatureAndFaryMilnor (pr 3336) Layer 4" is refused by the dependency check; closed rectifiable curves and arclength are GeometricMeasureTheory §§1.1–1.2) |
| Rules for this roadmap | whole roadmap | same (one place per notion; no gaps, the two notions GeometricCurrents lacked being its new §§G4l–G4m; one numbered section with its own Needs line per definition; `Suggested.lean` as the brief's acceptance test) |

The filed rule "Suggested.lean declares the definitions that the pinned libraries can already
express, and the checks as statements where they are short" is carried in the form this brief
requires: the file states the headline theorems and only the definitions they need; the Checks stay
in the README.

## Beyond the filed text

- From the design (unchanged): strongly differentiable maps, regular and singular points (1.9),
  generalised-C¹ maps (1.10), special Q-valued Sobolev maps (2.2), the boundary double cover as a
  theorem (3.3), the Allen–Cahn energy and its varifolds (4.3), relaxed minimizers (5.5), stability
  (6.2), integral functionals (5.1).
- In this package: the eight headline statements of `Suggested.lean` and their README bullets (the
  isometry of A_Q(ℝ) with its Lean form, the precise quantifiers of the Lipschitz extension with the
  B ≠ ∅ clause, Rademacher on an open set, the real-values theorem and energy formula of 2.1, ℱ ≤ ℱ̄
  for convex integrands with its route, the first-variation formula and the Alt–Caffarelli
  equivalence of 6.2); the general normed-group form of the definitions of 1.1, 1.6 and 2.1; the
  measurability remark of 2.1; a new 5.6 Check (negative Lavrentiev gap without convexity); the
  Scope bullet on LocalVariationalFieldTheory; `## How to read the build`; the GeometricCurrents
  units §§G4l and G4m with sources DePauwHardt2014 and Almgren1962.

## Doubts about the filed text

Carried from the design report, unchanged: the Lipschitz-test clause and Check 1 of the Q-valued
Sobolev map fail for Ω of infinite measure and p < ∞ (both classes empty); the ellipticity-ratio
growth in Check 3 of (p, q)-ellipticity needs n ≥ 2; the filed "differentiable" is weaker than De
Lellis–Spadaro's Definition 1.9 (carried as filed, the source's notion added as "strongly
differentiable"); the filed almost-minimizing definition uses absolute cycles and 𝐅 on all of M,
unlike Marques–Neves Definition 2.9; its Check 4 is true only through the metric-independence of
3.2. None is acted on beyond what the design did.
