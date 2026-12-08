# FIX-DESIGN-ToroidalEmbeddings~2: repair of the design review

Review settled: `REV-DESIGN-ToroidalEmbeddings` (findings F01–F04, small corrections C01–C05, format notes
N01, N02; its adversarial table calls the findings R01–R04). Files changed:
`packages/ToroidalEmbeddings/design/README.md`, `packages/ToroidalEmbeddings/design/plan.json`,
`packages/ToroidalEmbeddings/sources.toml`. A design has no `Suggested.lean`, so nothing was elaborated and
there is no `#check` comparison to report.

## F01 (P1) — applied differently

9.3 now states its own *log Jacobian criterion*: in characteristic 0, a dominant morphism of irreducible
toroidal schemes of finite type is log smooth at a closed point x exactly when `Ω¹_log(X/B)` is free of
rank `dim X − dim B` there (route: Denef, Proposition 3.3, then Kato's chart criterion). Both comparisons
use it; gap dropped, CR.5.1 added, one Check.

Verification. The finding holds: the gap had no criterion for morphisms, and CR.5:log-algebra.3 (content
`TauCetiRoadmap/CrystallineCohomology/README.md` line 7990) needs an étale-local chart of f with finite
kernel. Neither suggested repair closes the step:
- The suggested gap (charts `Q → P` of f at x and f(x), completed map formally smooth) follows from
  CR.5:log-algebra.3 and the fact that smoothness of a finite-type map at x can be tested on completions.
  It assumes what is missing: a chart of f compatible with the formal toric coordinates of
  Abramovich–Karu, Definition 1.2 (abramovich-karu2000 lines 192–199), which only gives isomorphisms of
  completions.
- Central charts are no chart of f in general. For `Bl₀A² → A²` at a point p of E off both strict
  transforms (`x = u`, `y = uv`, v a unit), `M̄_{f(p)} → M̄_p` is `ℕ² → ℕ`, `(a, b) ↦ a + b`, with kernel
  `ℤ(1, −1)`. Also `f*(y) = uv` is no image of a sharp chart. This is now the second 9.3 Check. The chart that
  works is `ℕ² → ℕ ⊕ ℤ`, `(a, b) ↦ (a + b, b)`, through u and the unit v; its lattice map is bijective.
- Denef (denef2013 lines 112–410, read in full) proves the needed step elementarily. Definition 3.1 is the
  log Jacobian condition. Proposition 3.3 shows that this condition makes f, étale locally, a toric
  morphism between étale charts when `k(x) = k` or `k(x)` is algebraically closed; it uses Lemmas 3.5, 3.6,
  3.8 and a Hensel step. Remark 3.2 (lines 124–132) shows that formal toric models give the condition.
  Remark 3.4 (lines 256–268) shows the residue-field condition is needed for the toric-chart form, so the
  route first passes to a finite Galois extension. On Denef's own example (`z = yx⁴` on `y² = x − 1`, point
  a with `k(a) = ℚ(i)`): `f*dlog z = (4 + x/(2y²))·dlog x`, which is 4 at a, so f is log étale at a, as the
  criterion says. I replaced Hensel's lemma by the étale isogeny `ε ↦ ε^E` (det E ≠ 0 in characteristic 0).
- Ownership: no roadmap on main or at an open head states a log Jacobian criterion (`roadmaps grep` for
  log Jacobian and Jacobian criterion, and grep of main). CrystallineCohomology CR.5.1 supplies `Ω¹_log`
  only (content README lines 8469–8510, with the toric-chart Check at line 8505). So 9.3 owns the
  criterion, inside Layer 9's comparison.
- Same pattern: the third 9.3 bullet (any field of characteristic 0) relied on an unstated descent of log
  smoothness from k̄. It now descends the freeness of `Ω¹_log(X/B)` and applies the criterion over k.
  The plan's 9.3 has the new statement, hypotheses, Denef locator, prerequisites, API and test. The scope,
  "From TauCetiRoadmap.CrystallineCohomology" and the Layer 9 Dependencies now name CR.5.1.

## F02 (P2) — applied

7.3 route: "radical … exactly when the image monoid is saturated, that is when the lattice map is onto" →
radical exactly when, for σ and each face σ′ with image cell τ′, the lattice points of σ′ map onto those of
τ′. The source's slip is named; plan 7.3 and the AK `version_note` match.

Verification. The printed proof (abramovich-karu2000 lines 536–538) asserts the single-cone equivalence.
For `x²y`: `P = ℕ²`, `I = (2,1) + ℕ²`, `2·(1,1) = (2,2) ∈ I`, `(1,1) ∉ I`, so I is not radical. Yet `ℕ² → ℕ`,
`(a,b) ↦ 2a + b`, is onto (`(0,b) ↦ b`), and the image monoid `ℕ(2,1)` is saturated in `ℕ²`. The facewise
condition fails on the ray `e₁` (`ℕ → 2ℕ`). For `xy`, all four faces map onto and `(xy)` is radical. For the
Kummer quotient, `(1/2, 1/2)` is missed on the quadrant and `(2,0) = 2·(1,0) ∈ I`, `(1,0) ∉ I`. Radical
over any field equals radical as a monoid ideal: `P^gp` is torsion-free, so the nilradical is homogeneous.
The theorem, which quantifies over every cell, is unchanged.

## F03 (P2) — applied

`kato-local-structure` → three gaps, each with its own hypotheses, `needs` and `neededBy`:
`kato-completed-local-structure` (Kato (3.2); 9.1, 9.2), `log-regular-generization` (Kato (7.1); 9.1) and
`log-regular-tor-independence` (Kato (6.1); 5.3). `log-etale-cancellation` now keeps cancellation only.
The edit covers the Needs lines and routes, four contract lines in `(gap:slug)` form, the scope, the plan
gaps and prerequisites, and the manifest `cited_for`.

Verification. Uses: 5.3 uses only the Tor-vanishing; 9.1 uses the completed form and generization; 9.2
uses the equal-characteristic completed form. 9.3 now uses none of them (F01). "A strict log étale morphism
is étale" is used nowhere. 4.4, steps 2 and 5, uses cancellation, and 9.3's strict étale charts use the
converse direction, which follows from the chart criterion with the identity chart. CR.5:log-algebra.4
(content README lines 8060–8140) states none of the three clauses: its log-smoothness route mentions the
completed-ring argument only in a proof sketch.

## F04 (P2) — applied

6.2 last bullet: "components are closures of strata, pairwise disjoint" → "closures of strata of positive
codimension, pairwise disjoint …; components of codimension one contribute the identity, as for c = 1". A
negative-control Check was added for W = X. The plan's 6.2 statement, API and test match.

Verification. For X connected and regular, W = X has the zero ideal, and `Bl_X X` is the Proj of
`O_X ⊕ 0 ⊕ ⋯`, which is empty. ConeComplexesAndSubdivisions §3.3 takes x "outside the zero cells", τ
nonzero (open head, `roadmaps show`). Positive instances: the three fixed points of P² give six rays
`±e₁, ±e₂, ±(e₁ + e₂)`, which agrees with the Cremona Check of 4.5; W = ∅ gives the identity. Pattern: 6.3's
barycentric steps run over nonzero cells only (ConeComplexesAndSubdivisions §5.1, "nonzero cells … down to
the rays"), so no codimension-zero step occurs there.

## C01 (small correction) — applied

2.2, first Check: "(X, ∅) is a toroidal scheme exactly when X is regular" → "(X, X), with U = X and empty
boundary, …", citing AdicCoefficientsAndComparisonsPartII §4.1's pair (X, Z) with Z = ∅. The plan test
matches. 9.2's `(Spec L, ∅)` is in the (X, Z) notation of log regular pairs and is unchanged.

## C02 (small correction) — applied

9.1 route: "the completion of `A_{P,k} × A^n` at the point over the vertex and the origin" → "of
`A_{P,k} × G_m^n` at the point (vertex, 1)", citing the local models of Abramovich–Karu §1.3
(abramovich-karu2000 lines 224–225). Plan 9.1 matches.

Pattern: 9.2's route also uses `A_{P,k} × A^n_k`, but with the log structure of P only, not as a toric
variety with its torus, so it is correct and unchanged.

## C03 (small correction) — applied

4.3: composition of log étale morphisms is now "immediate from the unique-lifting definition of
CrystallineCohomology CR.5:log-algebra.3". That section lists only "Log smooth morphisms compose" (content
README line 7974). The other citations of the section (base change in 4.1, log smooth composites in 7.1)
are stated there.

## C04 (small correction) — applied

9.2: "(asserted in Brown–Mazzon (1.10.5))" → the perfect-field statement, together with the first bullet,
gives the correspondence between log regular varieties and toroidal embeddings without self-intersection
that Brown–Mazzon (1.10.5) assert (brown-mazzon2019 lines 198–201). The plan's 9.2 locator matches. The
manifest note already described (1.10.5) this way.

## C05 (small correction) — applied

In the scope's "Outside this roadmap" bullet, WeakFactorizationOfBirationalMaps is now "planned", and
WeightedBlowUpsPartII and NormalizedLinksAndModelFunctionsPartII are now "proposed". None of the three is
in `packages/`, on main or in `roadmaps list`; WeightedBlowUps, NormalizedLinksAndModelFunctions and
ToroidalSemistableReduction are board packages. The dependency check is unchanged (162 edges).

## N01 (format note) — applied

Denef is now cited: a consequence bullet in 9.2 (étale-chart and formal-chart definitions agree over an
algebraically closed field, by 9.1 and 9.2) cites Proposition 2.1, Lemma 2.3 and Remark 2.4, and 9.3 cites
§3 (F01). Denef is in the References; the manifest's `cited_for`, locator and `version_note` are updated.

## N02 (format note) — applied

7.1, second bullet: the chart's "group kernel is finite" → "group kernel and the torsion of whose group
cokernel are finite of orders invertible at x′", as CR.5:log-algebra.3 states it (content README line 7990).
The plan's 7.1 statement matches.

## Dependency check

    candidate: ToroidalEmbeddings is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 162 edges, 0 problem(s)

There is no UPWARD and no CYCLE line, and the edge count is the same as before the edits. The one new
supplier section (CrystallineCohomology CR.5.1) belongs to a roadmap on main that was already a supplier.
`roadmaps resolve` on the edited README finds no citation and no Lean name "found nowhere". It did not
check Mathlib or Tau Ceti names on this host, but no such name changed.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.3 log Jacobian, ⇐ | `(x,y) ↦ xy` at 0, char 0 | `dlog t ↦ dlog x + dlog y`; coker free, rank 1 = 2 − 1 | log smooth (7.1 Check) | none |
| 9.3 log Jacobian | `Bl₀A² → A²` at p ∈ E, `x = u`, `y = uv` | rows `(1, 0)`, `(1, 1/v)`, det `1/v ≠ 0`; rank 0 | log étale | Check added |
| 9.3 log Jacobian | blow-up at `(0,1)`, point `E ∩` strict transform of `x = 0`, `x = x₁t`, `y = 1 + t` | rows `(1, 1)`, `(0, t/(1+t))` → `(1,1)`, `(0,0)` at q; coker dim 1 ≠ 0 | not log étale, as the 4.3 Check says | none |
| 9.3 log Jacobian | Kummer `A² → A²/μ₂` at 0 | `dlog v, dlog(u/v) ↦ dlog x ± dlog y`, det −2 | log étale iff char ≠ 2 | none |
| 9.3 log Jacobian, `k(x) ≠ k` | Denef's `z = yx⁴` on `y² = x − 1` over ℚ, `k(a) = ℚ(i)` | `dlog y = (x/(2y²))·dlog x`; `f*dlog z = (4 + x/(2y²))·dlog x`, 4 at a | log étale; toric-chart form needs the Galois step | Galois step in route |
| 9.3 degenerate | `id` of `Spec k`; `A¹ → Spec k`; `Spec k → A¹` (U_B = A¹) | rank 0 = 0; rank 1 = 1; rank 0 ≠ −1 | true; true; excluded (not dominant, not log smooth) | none |
| 9.3 char p | `s ↦ s^p` | `dlog s ↦ p·dlog s = 0` | not log smooth; char 0 needed | Check extended |
| 9.3 formal ⇒ Jacobian | `s ↦ s²`, char 0 | lattice map `ℤ → ℤ`, ×2, injective after `⊗ k` | log étale | none |
| 9.3 central charts | `Bl₀A²` at p | `ℕ² → ℕ`, kernel `ℤ(1,−1)`; `ℕ² → ℕ ⊕ ℤ`, `(a,b) ↦ (a+b, b)`, det 1 | central chart fails, unit chart works | Check added |
| 7.3 route | `xy`; `x²y`; Kummer | faces all onto, `(xy)` radical; ray `ℕ → 2ℕ`, `(2,2) ∈ I ∌ (1,1)`; `(1/2,1/2)` missed, `(2,0) ∈ I ∌ (1,0)` | facewise iff radical | route corrected |
| 6.2 last bullet | W = X; W = three fixed points of P²; W = ∅; W = `{x = 0}` in `A²` | `Bl = ∅`, zero cell; six rays `±e₁, ±e₂, ±(e₁+e₂)`; identity; Cartier, identity, star at ray identity | positive codimension needed | hypothesis, Check |
| 2.2 Check | `A¹` with U = X; node with U = X; U = ∅ | regular, toroidal; not log regular; U not dense | Check holds as `(X, X)` | C01 |
| 9.1 model | `A²`, boundary `x = 0`, origin | `A¹ × G_m` at `(0, 1)`: boundary `{0} × G_m`; `A¹ × A¹` would add `y = 0` | `G_m^n` | C02 |
| 7.1 chart | `ℕ → ℕ`, `1 ↦ p` in char p | cokernel `ℤ/p`, not invertible | criterion excludes it | N02 |
| 4.4 step 3 clause | `A²`, `u = (1,1)` | fraction field of R is `k(x, y)`, generic point in U | lift exists | Q2 |
| 9.2 new bullet | nodal cubic in `A²` over k̄ | formal toroidal with self-intersection; étale chart `xy = 0`, not simple; not a toroidal scheme | consistent with 9.1, 9.2 | N01 |
| gaps | consumers of each clause | Tor: 5.3; completed: 9.1, 9.2; generization: 9.1; cancellation: 4.4; strict-étale clause: none | one slug per statement | F03 |

## Questions for the author (the review's)

- Kato, *Toric singularities*, (8.3): the manifest records it as uncertified, and Ulirsch (ulirsch2017
  lines 874–875) cites (8.3) with (4.1) only for normality of log smooth schemes. I did not add an unread
  locator. The perfect-field statement keeps its own route.
- 4.4, step 3: the clause was added. The generic point of `Spec R` maps into U, over which f is an
  isomorphism, so the valuative criterion applies.

## Sources

Nothing was fetched and no `needs-references.toml` was written. Every locator checked is in a cached
text: denef2013 lines 46–97 and 112–410; abramovich-karu2000 lines 155–240 and 527–538;
adk2013 lines 108–154; brown-mazzon2019 lines 190–204; ulirsch2017 lines 860–880.
`sources.toml` changes:
- denef2013: `cited_for` (9.2, 9.3), locator and `version_note`. The preprint has no journal record; the
  note says §3 and Proposition 2.1 with Lemma 2.3 were read in full and checked.
- abramovich-karu2000 and abramovich-temkin2017: `version_note` records the two printed-proof slips of the
  review's "Source issues" (Lemma 5.2; Lemma 5.3.5 and Corollary 5.3.6). I recomputed the second: for
  `J = {a/2 + b/3 + c/7 ≥ 1}`, `(1,2,6)` has weight 85/42 ≥ 2, and no split into two elements of weight
  ≥ 1 exists (`21a₁ + 14b₁ + 6c₁ ∈ {42, 43}` has no solution).
- `cited_for` of kato1994, abramovich-temkin2017 and illusie2014-vi: the old slug is replaced by the new
  ones.

## For the maintainer

- The gap `kato-local-structure` no longer exists. It is now three gaps on CrystallineCohomology
  CR.5:log-algebra.4: `kato-completed-local-structure`, `log-regular-generization` and
  `log-regular-tor-independence`. `log-etale-cancellation` on CR.5:log-algebra.3 no longer asks for "strict
  log étale is étale".
- 9.3 now owns a log Jacobian criterion, which CrystallineCohomology does not state. Its plan locator
  source is denef2013, an arXiv preprint whose route I checked line by line. A reviewer who wants a
  published locator could look at Kato's 1989 Proposition 3.12, which Denef's Remark 3.2 cites. I did not
  read it: the only copy found is on a third party's page.
- No plan target was renamed, and no other roadmap cites this one. ToroidalSemistableReduction and the
  proposed WeakFactorizationOfBirationalMaps, which consume 7.1–7.3 and 9.3, should read 7.3's facewise
  criterion, which is unchanged as a theorem, and 9.3's characteristic-0, dominance and irreducibility
  hypotheses.
- Ownership against open pull requests was checked with `roadmaps grep`, which covers the open heads, and
  with ConeComplexesAndSubdivisions read at its head (§§3.3, 5.1).
