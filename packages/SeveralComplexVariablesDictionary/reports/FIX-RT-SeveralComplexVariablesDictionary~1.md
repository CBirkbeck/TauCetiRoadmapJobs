# FIX-RT-SeveralComplexVariablesDictionary~1: repair of red-team round 1

Two reviews (passes a and b of the same head) each raised one finding (P2). They overlap on §4.3 and
are settled together below. Review b's F01 also covers §4.6. Every small correction (a: C01–C03;
b: C01–C06) was checked and applied. The format notes (a: N01; b: N01–N02) are settled as said
below. None is disputed.

## RT-SeveralComplexVariablesDictionary~1a/F01, RT-SeveralComplexVariablesDictionary~1b/F01 (P2) — applied

Both findings are right. The §4.3 route used two inputs that nothing provides: Hironaka's Thom
stratification and real curve selection for semianalytic sets. Its "collar" and "trivial family"
steps were also uncited. The §4.6 route used the factorization of surface modifications on the
strength of PP16 alone.

Old → new:
- **§4.3.** The closing sentence "taken from the sources at the places just given" is gone. Two new
  targets open the list.
  - *Thom stratifications:* a finite Whitney stratification of a ball (AlgebraicTopologyPartII §16.1a)
    with complex analytic strata, `{x}` a stratum, `V_x` a union of strata, no critical point off
    `V_x`, and condition `(a_f)`. Cited to Hironaka, HL73 Theorem (1.2.1), and Sea19 §4 (proof of
    Theorem 4.2).
  - *Curve selection:* for `A` semianalytic at `a` (`TauCeti.SemianalyticAt`), with `a` in the
    closure of `A`.
- **§4.3 route.** It now derives the transversality of small spheres to the strata from curve
  selection. The collar and chart steps are Thom's first isotopy lemma (AlgebraicTopologyPartII
  §16.1e) applied to two-stratum closed sets.
- **§4.6.** New target, *factorization of modifications of surfaces*: a proper modification of
  two-dimensional complex manifolds with compact exceptional locus is a finite composite of point
  blow-ups (PP16 Proposition 3.12). The route now cites it.

Pattern: I searched the README for every route that takes a classical input "from the sources"
(grep for "taken from", "classical input", Hironaka, Thom, Whitney, curve selection, blow-ups). Only
these two routes did. The conic structure of §4.2 and the fibrations of §4.4 carry no route; only
§4.2's attribution changed (b/C01). The new citations are also on the §4.3 *Needs:* line, in the
Layer 4 Dependencies paragraph, in `## Scope and ownership` and in `## Exact supplier contracts`
(new `### From TauCetiRoadmap.AlgebraicTopologyPartII`; RealAnalyticGeometry §1.0; Tau Ceti
`TauCeti.SemianalyticAt`). b/N01, which asks for an owner of Whitney stratifications, is settled
here too.

Where review a's repair was refined: it identified the collar step with Thom's first isotopy lemma.
That step lives on the smooth fibre `F_δ`. Under the embedded form of §16.1e it applies to the
closed set `{(r, y) : y ∈ F_δ, ρ₀(y) ≤ r²}`, stratified by its interior (open) and its boundary (a
hypersurface by transversality). The projection to `r` is proper and a submersion on both strata,
and the API item of §16.1e gives diffeomorphisms on each stratum. The same holds for `t` with
`ρ_{χ(t)}`. The cut-off `χ` keeps every member of the family a convex combination, so the base can
be an open interval. Review b remarked that Sea19 Theorem 3.2 (1) is a consequence of (a) and (b).
The route had cited it rather than derived it, so the derivation is now written out: an arc in the
critical set of `ρ₀|S` would make `ρ₀ ∘ p` constant `= 0`.

Ownership: the three statements are stated here, not as supplier additions. My search, by object,
of main, the open heads and the board packages:
- *Curve selection.* ComplexComparisonPartII §C-1.5 is the holomorphic form. ShimuraVarieties §3.4e
  gives only continuous definable arcs in an o-minimal structure, and §3.4c states no
  differentiability. The route needs `(ρᵢ ∘ p)′` to have a sign near `0`, which a merely continuous
  arc does not give. BernsteinKushnirenkoRootCounts §2.2 is algebraic branches over fields.
  RealAnalyticGeometry R1 states the local normal decomposition but no arcs. An addition there would
  have to cite a locator that the READMEs give or derive the lemma from R1's sections. Arcs analytic
  at their endpoint need Puiseux expansions of roots, which R1 does not carry.
- *Thom stratifications.* AlgebraicTopologyPartII §16.1a defines Whitney stratifications but gives
  no existence theorem for analytic sets. MixedHodgeModulesAndIrregularHodgeTheory §1.1 is Verdier's
  theorem for algebraic maps, without `(a_f)` and without holomorphic germs.
- *Factorization.* SchemeAndStackFoundations §§4.11–4.13 has Castelnuovo contraction for schemes,
  and EllipticSurfacesAndUniruledness lists the algebraic factorization (Stacks 0C5R–0C5S) among
  its references. Neither covers analytic resolutions.

So the three are stated where Layer 4 uses them, in the form its routes need. `## Scope and
ownership` says so.

## Small corrections applied (no dispute)

- **a/C01** (`Suggested.lean` docstring): "no holomorphic cotangent bundle" is replaced. The
  docstring now says the pins have `TauCeti.CotangentBundle` (checked at
  `TauCeti/Geometry/Manifold/VectorBundle/Cotangent/Basic.lean:105`) but no projectivization, no
  complex contact structure (Tau Ceti's `IsContactDistribution` is over ℝ), no sheaf of operators
  and no linear stack.
- **a/C02**: a line in `## Scope and ownership` now leaves Bergman spaces and kernels to
  SingularHermitianMetricsAndL2Methods §3.6 ("Bergman spaces and Bergman kernels", on main, nested
  under RiemannHypothesisForDirichletLFunctions).
- **a/C03**: the Layer 3 Dependencies paragraph now says §3.1 uses holomorphic maps on open sets
  and open subsets, and §3.2 uses Mathlib's unit disc.
- **b/C01**: the §4.2 conic structure is now attributed to "Milnor for an isolated singular point,
  Burghelea–Verona in general; Sea19 Theorems 3.1 and 3.2 (2)". The same change is made in the
  docstring of `conicStructure` and in the module docstring's "two of Milnor's theorems".
- **b/C02**: §3.5 now says Kim25 uses the name for the closed boundary orbit. Its last Check now
  computes instead of quoting Kim25: each `Z` with `Z*Z = 1` is a peak point of
  `(1 + tr(Z*W)/q)/2`, so `S_{p,q,0}` lies in the Shilov boundary of `A(D_{p,q})`. The Lean
  docstring cites Kim for the name only.
- **b/C03**: the lisse clause moved from §1.8 to the third bullet of §1.9 (GS26 §3.4, after
  Definition 3.8, the place the reviewer gives; checked in the text). §1.8 keeps the pointer.
- **b/C04**: the §1.6 *Needs:* line now reads §§1.1–1.5.
- **b/C05**: §4.5 now cites "FdBP24 §1.3, Question 1.2 and the definition after it" (was "before
  it"), and the FdBP24 locator in `sources.toml` is fixed the same way. Checked: the definition of
  topological type follows the question (FdBP24 lines 251–254).
- **b/C06**: the polydisc route and the bidisc Check now treat `a = 0` (then `b = 0`, the constant
  map serves, and `z = w`).
- **a/N01, b/N02**: no change. The layer-form *Needs:* citations of `C-1.6`, `C0.8` and `C1.10` stay
  until the port, as both notes say. A bare `ComplexComparisonPartII §C0.8` on a *Needs:* line is
  UNRESOLVED before the units are in the supplier.

## Checks

- `lake env lean packages/SeveralComplexVariablesDictionary/Suggested.lean` (from the content
  checkout): exit 0. The only messages are the seven `declaration uses 'sorry'` warnings, at lines
  113, 126, 136, 155, 179, 194 and 208.
- `#check @name` for all 12 declarations, in one scratch copy elaborated once: every type equals the
  recorded signature. Only docstrings changed; no binder, hypothesis or name changed.
- Dependency check: `depcheck: 121 roadmaps, 557 edges, 0 problem(s)`.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
      sections: 0 finding(s) against 721a307d2d76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve`: the same two leads as before, `ComplexComparisonPartII §C0.8` and `§C1.10`.
  Both are this package's own additions, written as units and cited in layer form on the *Needs:*
  lines. No Lean name is unresolved.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | AlgebraicTopologyPartII §16.1a | yes (main) | yes: Whitney stratifications of a closed subset of a smooth manifold, condition (b), convergence of tangent spaces; first Check: an open stratum satisfies (b) | on main, earlier in the order (266 < 494) |
| §4.3 | AlgebraicTopologyPartII §16.1e | yes (main) | yes: embedded form, proper on a closed Whitney stratified set and a submersion on every stratum gives local triviality; API: diffeomorphisms on each stratum | |
| §4.3 | RealAnalyticGeometry §1.0 | yes (main) | yes: sets semianalytic at a point, Boolean operations, analytic preimages (*In Tau Ceti:* `TauCeti.SemianalyticAt`) | |
| §4.3 | ComplexKahlerGeometry §3.4 | yes (main) | yes: complex analytic sets and germs | already cited in Layer 4 |
| §4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes (open head) | yes: local constancy of `f` on its reduced critical locus | the same use as the §4.1 Check |
| §4.3 | ComplexComparisonPartII §C-1.5 | yes (main) | named as the form not used | prose, not *Needs:* |
| §4.6 | ComplexComparisonPartII Layer C0 (its section on the resolution of complex analytic germs) | the unit this package adds, `C0.8` | yes: blow-ups along closed submanifolds | unchanged citation |

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Thom stratifications (§4.3) | `f = z₀` on `ℂ²` | level sets `{z₀ = c}`, tangent space `{v₀ = 0} = T_y V` at `y ∈ V ∖ {0}` | `(a_f)` holds | — |
| | `f` constant | `V_x = W`, strata `{x}`, `W ∖ {x}`; `(a_f)` vacuous | holds | — |
| | `n = 0`, `f = zᵏ` | level tangent spaces `{0} ⊇ T_0{0} = {0}` | holds | — |
| | node `xy` at `(x₀, 0)` | `ker(y, x) → ker(0, x₀) = ℂ∂_x = T(x-axis)` | holds | — |
| | `x² + y² − 2xz²` (HL73 Ex. (1.1.4)) | at `(t², 0, t)`: `f = −t⁴`, grad `(0, 0, −4t³)`, level plane `{v_z = 0}` ∌ `∂_z` | fails if the whole `z`-axis is one stratum | Check added; `{x}` a stratum is in the statement |
| Curve selection (§4.3) | `a ∈ A` | constant `p ≡ a` | holds | — |
| | `A = (0, 1)`, `a = 0` | `p(s) = s` | holds | — |
| | cusp `v² = u³, v > 0` | `p = (s², s³)`; `u` of order `k` gives `v` of order `3k/2`, so `k` even ≥ 2 and `p′(0) = 0` | an immersed-arc variant is false | Check added |
| Transversality of small spheres (route) | `A₁`, `f = z₀² + z₁²` | stratum `z₁ = iz₀`: `ρ₀ = 2|z₀|²`, critical only at `0` | transverse | — |
| `F_δ` transverse on the shell (route) | `f = xy` | on `F_δ ≅ ℂ^×`, `ρ₀ = |x|² + |δ|²/|x|²` is critical only where `|x|² = |δ|`, i.e. `ρ₀ = 2|δ|` | transverse for `r² > 2|δ|`; fibres are annuli for all `r` in `I`, `χ = 0` | — |
| | `f = zᵏ`, `n = 0` | `F_δ` is `k` points inside `B_r` once `|δ|^{1/k} < inf I`; the boundary stratum is empty | the isotopy lemma gives `k` points, `χ = k` | — |
| Chart independence (route) | `ρ₁ = |Az|²`, `A` linear invertible, on a line `L` through `0` | `ρ₁|L = c ρ₀|L` with `c = |Av|² > 0` | positive multiple, never negative | — |
| Factorization (§4.6) | `u = id` | empty exceptional locus, `k = 0` | holds | — |
| | one point blow-up of `ℂ²` | `E ≅ ℙ¹`, `E² = −1`, `k = 1` | holds | — |
| | two blow-ups (origin, then a point of `E₁`) | exceptional curves `E₁′² = −1 − 1 = −2`, `E₂² = −1` | only `E₂` is contractible first | Check added |
| | blow-ups at the points `(k, 0)`, `k ∈ ℕ`, of `ℂ²` | non-compact exceptional locus, infinitely many components | not a finite composite | the compactness hypothesis is needed (kept) |
| | proper degree-2 cover `z ↦ z²` of `ℂ^×` | locally biholomorphic, nowhere injective | not a modification (the base case needs injectivity on a dense open set) | — |
| Polydisc `a = 0` (§3.1) | `z = w` | both sides `0`; the constant disc | holds | route fixed |
| `S_{p,q,0}` peak functions (§3.5) | `p = 2, q = 1`, `Z = (1, 0)ᵀ` | `f = (1 + w₁)/2 = 1` iff `w₁ = 1` iff `W = Z` on `|w|² ≤ 1` | peak | Check rewritten |
| | `p = q = 2`, `Z = 1` | `W = diag(1, e^{iθ})`: `tr = 1 + e^{iθ} ≠ 2` for `θ ≠ 0`; `W = 1` gives `f = 1` | peak at `1 ∈ U(2) = S_{2,2,0}` | — |
| Lisse clause (§1.9) | `E/E·x`; `E/E·x²` | `μ^{dR}` of ranks 1 and 2 (existing Checks) | consistent | moved from §1.8 |

## Beyond the filed text

- Three new targets: Thom stratifications and curve selection (§4.3), and the factorization of
  modifications of surfaces (§4.6).
- Four new or rewritten Checks: the HL73 example, the cusp arc, the order of blow-ups, and the
  peak functions of `S_{p,q,0}`.
- New citations: AlgebraicTopologyPartII §§16.1a and 16.1e, RealAnalyticGeometry §1.0, Tau Ceti
  `TauCeti.SemianalyticAt`, and (scope only) SingularHermitianMetricsAndL2Methods §3.6.
- Two new sources, both open on Numdam, recorded through the sources service:
  - HL73: Hamm–Lê 1973, Theorem (1.2.1) and Example (1.1.4).
  - BM88: Bierstone–Milman 1988, Lemma 6.3 (1).
- New locators on recorded sources: CNPP06 §3 (proof of Proposition 3.8) and PP16 Proposition 3.11.

## Notes for the maintainer

- The general curve selection lemma for semianalytic sets is cited through texts that name or apply
  it: Sea19 §§3–4, and CNPP06's proof of Proposition 3.8, whose own reference is Looijenga's LMS
  Lecture Note. I found no legal full copy of that book: Cambridge's landing page and only a preview
  of the 2nd edition at International Press. BM88 Lemma 6.3 (1) states the one-dimensional case. I
  stopped looking there and filed no request. If a human supplies a citable text, the target can
  take its locator, or move to RealAnalyticGeometry Layer R1 as an addition.
- Hironaka 1977 (Sea19's reference [127]) is not open. HL73 Theorem (1.2.1), after Pham, is the
  primary locator for condition `(a_f)`, with Sea19 for the point stratum and condition (b).
- No name that other roadmaps cite changed. No new Lean declaration was added: the three new targets
  are route tools, not headline theorems.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Microdifferential algebroid | §1.6 | same (the *Needs:* line adds §1.1, after b/C04) |
| de Rham microlocalization along a Legendrian | §1.8, with its lisse clause in §1.9 | moved: the clause "lisse when M is regular along Λ" now stands in §1.9 (after b/C03, because §1.8 cannot need §1.9); its needs stay as an earlier repair left them (corrected: F03) |
| Simple microdifferential module | §1.9 | same (third bullet extended by the lisse clause) |
| Kobayashi pseudodistance | §3.1 | same (route and bidisc Check now cover `a = 0`) |
| Shilov boundary | §3.5 | same (Kim25 citation reduced to the name; last Check recomputed) |
| Link of an isolated singularity | §4.2 | same (attribution of the conic structure corrected) |
| Milnor fiber | §4.3 | same statement; its route now rests on two new targets of §4.3 and on AlgebraicTopologyPartII §§16.1a and 16.1e |
| Embedded topological type | §4.5 | same (locator corrected to "the definition after it", after b/C05) |
| Geometric genus of a normal surface singularity | §4.6 | same statement; new factorization target for its route |
| Scope ("Bergman kernels in SingularHermitianMetricsAndL2Methods") | `## Scope and ownership` | carried (after a/C02) |
