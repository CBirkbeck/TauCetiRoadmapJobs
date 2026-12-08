# Design report: DESIGN-ToricWeakFactorization

Deliverables: `packages/ToricWeakFactorization/design/README.md` (8 layers, 0–7, 35 numbered
targets), `packages/ToricWeakFactorization/design/plan.json` (the same plan as data; the worker's
`design.validate_plan` returns no problem, `design_summary`: "8 layers, 35 targets, 39 tests, 0
gaps"), `packages/ToricWeakFactorization/sources.toml` (locators and `cited_for` moved to the design's
numbering; `sources check`: 0 problems, 15 works). No `needs-references.toml` is written: every text
the design relies on was read or is settled (uncertified or waived).

Baseline: Mathlib `2fd255d997f47c0b5d834ee416c7015d55444ce5`, Tau Ceti
`1b1ccf4b088b32fa3f23f2de1127433254a81e1e` (the pins of the content repository's `lake-manifest.json`).
Content main `e3d2722`. Supplier ConeComplexesAndSubdivisions read at the head `b098b63` of its open
roadmap pull request #4702 (the last line of the merge order).

## What the design covers

| target.md item | README | notes |
|---|---|---|
| T1 relative projective factorization | 6.1 | route: 5.2 → 4.5/5.4 → 5.3 (d) → level fans 5.3 (b), (c) → collapses 3.2 |
| T2 weak factorization (i)–(iii) | 6.2 | via 0.4 and 6.1 twice; needs neither Layer 1 nor 3.6 |
| T3 chains ⟺ cobordisms | 3.7 | AMR Proposition 6.1, with the collapse lemma 3.2 and 3.4 |
| T4 π-desingularization | 4.5 (with 4.1–4.4) | route read from W09 §4 (types, centres, Steps 1–6) |
| T5 (a) De Concini–Procesi, (b) toric Moishezon | 1.3, 1.4 | 1.3 in the general form (Φ regular, Ψ any fan with larger support); own route 1.2 |
| T6 regular generalized cone complexes | 7.2 | triage route §5.5 (no domination) |
| T7 (a) final objects, (b) functoriality, (c) equivariance | 7.4 | (c) directly from (b) applied to h ∈ H |
| T8 two regular cone complexes | 7.3 | triage route §5.6 |
| 0.1–0.3 | 0.1, 0.2, 0.3 | 0.2 split off as the bookkeeping of projective subdivisions of fans |
| (T2 route) common refinement | 0.4 | made a target: regular, projective over both fans |
| 1.1 completion | 1.1 | Rohrer |
| 1.2, 1.3 domination | 1.2 (separation lemma), 1.3 | |
| 1.4 Moishezon, AMR Thm 4.5 | 1.4 | |
| 1.5 relative refinements | — | not planned: no target needs it (see Decisions) |
| 2.1 definitions | 2.1, 2.2 | AMR Definition 2.2 with all three conditions |
| 2.2 circuit structure | 2.3 | |
| 2.3, 2.4 circuit operations | 2.4 | general and regular forms in one section |
| 2.5 composition | 2.5 | |
| 2.6 cobordism of moves | 3.4 | moved: its conclusion uses collapsibility (3.1, 3.3) |
| 3.1–3.5, Matsuki check | 3.1–3.7 | collapse of a source circuit stated as 3.2 |
| 4.1 level fans of a polytope (Hu) | 5.3 (locator) | the absolutely projective complete case of 5.3, not a separate target |
| 4.2–4.5 relatively projective cobordisms, level fans | 5.1–5.3 | |
| 5.1, 5.2 π-desingularization and preservation | 4.5, 5.4 | |
| Layer 6 checks | 2.4, 2.3, 6.1 Checks | |

Renumbering for the consumers (their filings cite the target's T-numbers or the filed letters):
T1 → 6.1, T2 → 6.2, T3 → 3.7, T4 → 4.5, T5 → 1.3 and 1.4, T6 → 7.2, T7 → 7.4, T8 → 7.3; cobordisms of
fans → 2.1–2.5; relatively projective cobordisms → 5.1–5.4.

### Decisions taken against the target, with reasons

1. **Layer order.** π-desingularization (Layer 4) now precedes relatively projective cobordisms
   (Layer 5). The triage's D3 put them the other way because of the projectivity clause of
   π-desingularization; that clause is 5.4 and lives in Layer 5, so 4.5 itself needs nothing from
   Layer 5. The cobordism of a sequence of moves (target 2.6) moved to 3.4, since its conclusion is
   collapsibility.
2. **The level-fan route is made complete and avoids an unprinted claim.** The target's 4.5 needed
   "the circuits at one critical value act on disjoint parts of the level fan" (W09 asserts it inside
   the proof of Theorem 4.7.1, wlodarczyk2009 lines 1384–1385, without proof). 5.3 (d) instead perturbs
   the witness h by `εk`, k linear on the cones of the compactification with generic values at the
   rays, which keeps relative projectivity (5.1, openness) and makes all critical values distinct;
   then between consecutive values exactly one circuit collapses (3.2). The perturbation is checked on
   an example (5.3, second Check: two circuits with critical value 0 separated to `ε` and `0`, convex
   for `0 < ε < 1`). The level fans are identified with AMR's collapse sequence (proof of Proposition
   6.1): the least points of `h − λt` form the lower boundary of `Σ_{>λ}`.
3. **Relative projectivity.** Defined in the additive form (5.1), with the two lemmas the triage said
   must be stated: openness under small perturbation and composition with a projective subdivision of
   the compactification (the relative analogue of ConeComplexesAndSubdivisions §4.3).
4. **5.2 for simplicial base.** The cobordism of a projective subdivision needs Δ₀ simplicial (to
   normalise ψ at the ray generators) and Δ₁ simplicial (boundary cones), not regular. The base is the
   lower boundary (AKMW, proof of Theorem 2.7.1, puts it at the top; recorded in Conventions).
5. **Equivariance (T7 (c)).** The triage's route went through the quotient Δ/H; (b) applied to the
   automorphisms h ∈ H (surjective face maps with `f ∘ h = f`) gives it at once, also for generalized
   cone complexes.
6. **Simultaneous star subdivisions.** AT §3.2 (6) and §3.3 use them without a well-definedness
   condition. Star subdivisions at the barycentres of two faces of one cone do not commute (7.1 Check:
   in `ℝ³_{≥0}`, `e₁+e₂` then `e₂+e₃` gives `⟨e₁, e₁+e₂, e₃⟩` among the maximal cones, the other order
   gives `⟨e₁, e₃, e₂+e₃⟩`), so 7.1 asks that no cone have two faces from the family, and proves that
   pullbacks along surjective face maps of steps taken in a cone complex satisfy it.
7. **Target 1.5 (relative refinements) is not planned.** The triage kept it as "of its own value";
   no target of the design uses it (T2 and T6 are routed without domination), and the principle "a
   source's results that no target needs are not planned" applies. 1.3 keeps the general domination
   statement (Φ regular, Ψ any fan whose support contains that of Φ), which is what 1.5 would add.
8. **Hu's level fans of a polytope** (target 4.1) are the absolutely projective complete case of 5.3
   and are cited there (Hu, Lemma 4.1, Proposition 4.3) rather than planned separately: nothing
   consumes the polytope form, and its sign (maxima) would need a separate translation.
9. **Cobordism definition.** AMR Definition 2.2 with all three conditions (2.2.1)–(2.2.3), as AMR do
   ("we put all of these conditions as parts of the definition"); the triage's open choice between
   one-point and every-point boundary tests is settled as every point (AMR), with the one-point form
   of W09 recorded.
10. **Kept from the triage.** T2 (ii)/(iii) from T1 via a common regular refinement projective over
    both fans (0.4); T6 by the second barycentric subdivision without domination; T8 from T6; T5 (a)
    on the separation route (report of the triage, §5.12), now written as 1.2 with its termination
    measure checked on an example.

## Adversarial pass

One row per statement; values computed by hand (and recomputed where a Check repeats an object).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 0.1 elementary step (dim ≥ 2) | quadrant along quadrant; along `ℝ≥0e₁`; subdivision at (1,2) | new ray (1,1); along a ray Φ itself (CC §3.3); `det(e₁,(1,2)) = 2` | holds; dimension bound needed to count lengths | Checks added |
| 0.1 empty fan | Δ = ∅ | support ∅, no cones, no σ to subdivide | joined only to itself | API bullet |
| 0.2 projective subdivision | star at (1,1) with ψ = 0 and ψ = −min | `ψ(e₁+e₂) = −1 ≠ 0 = ψ(e₁)+ψ(e₂)`; zero function additive on `e₁, e₂` | additivity clause necessary | Check |
| 0.3 cancellation | Z = Ψ; Ψ = Φ; quadrant ⊒ star(1,1) ⊒ star(1,1),(1,2) | function `−min(a,b) + ε·ψ′` restricted to ⟨(1,1),e₂⟩ stays convex, additive only in common cones | holds; converse (Ψ projective) not claimed | first-draft Check that tested nothing deleted |
| 0.4 common regular projective refinement | quadrant at (1,1) vs at (1,2) | W rays e₁,(1,1),(1,2),e₂; dets `1, 1, 1`; W = Δ*⟨(1,1),e₂⟩, = Δ′ star at (1,1) | holds, Z = W | Check |
| 0.4 empty support | Δ = Δ′ = ∅ | Z = ∅ | holds | none |
| 1.1 completion | quadrant; quadrant ∪ ⟨−e₁,−e₂⟩ | add ⟨e₂,−e₁⟩, ⟨−e₂,e₁⟩ | holds; cones only added | Check |
| 1.2 separation | ℙ², ℓ = e₂*; cone ⟨(1,2),(0,−1)⟩, ℓ = e₂* | ℓ values (1,0,−1) → one step adds (−1,0), ℓ = 0; values 2, −1 → (1,1) ℓ=1, then (1,0) ℓ=0; m: 2 → 1 → stop | measure decreases as claimed | Checks |
| 1.2 new cones | ⟨a,a+b⟩, ⟨b,a+b⟩, ⟨c,a+b⟩ | ℓ(a+b) = m − q ∈ [0,m); ⟨b,a+b⟩ cut iff q < m; ⟨c,a+b⟩ cut ⇒ ⟨a,c⟩ cut | (i)–(iii) of the route hold | none |
| 1.3 domination | ℙ² vs ℙ¹×ℙ¹; rank 0, 1 | two steps (rays (−1,0), (0,−1)); every single step leaves ⟨e₂,(−1,−1)⟩ or ⟨(−1,−1),e₁⟩ across two quadrants; rank 1 unique fan | holds; one step insufficient | Checks |
| 1.3 straddle ⇒ contained | C straddling no H_j | y ∉ H_j (j with L ⊄ H_j), last point w of [y,z] in σ′, `ℓ_F(y) > 0 > ℓ_F` beyond w | contradiction shows C ⊆ σ′ | none |
| 1.4 toric Moishezon | ℙ² (projective); WeilConjectures §6.4 fan | chain length 0; §6.4 fan projective over itself, not absolutely | statement has content; relative ≠ absolute | Check |
| 2.1 π-strict convexity | `ℝ≥0v₀`; ⟨(1,0),(1,1)⟩; ⟨(1,0),(−1,1)⟩ | x = y = v₀ violates; π-images ℝ≥0 vs ±1 | AMR form excludes vertical ray (W09's admits it) | Checks |
| 2.2 cobordism | one-circuit cone over quadrant; two stacked rays | lower ⟨(e₁,0),(e₂,0)⟩, upper two cones; stacked rays: two lower cones over ℝ≥0 | definition separates | Checks |
| 2.2 no dependent cone | Σ with only independent cones | vertical segments degenerate ⇒ ∂₋ = ∂₊ = Σ | holds | API |
| 2.3 circuit structure | `((1,2),1) − (e₁,0) − 2(e₂,0) = v₀` | r = (−1,−2,1); lower = quadrant; upper ⟨e₂,(1,2)⟩ (det −1), ⟨e₁,(1,2)⟩ (det 2) | signs: lower = faces omitting a positive ray | Check; Conventions witness |
| 2.3 both signs occur | all r_j > 0 | Σ v_j = 0 with positive weights contradicts π-strict convexity | holds | in statement |
| 2.4 regular circuit | ℤ³ flop v₄ = (1,1,−1) | relation 2v₀, r = (−½,−½,½,½); facet dets 1, −1, −1, 1; det(u₁..u₄) = 2; v₁+v₂ = v₃+v₄ = (1,1,0) | π-nonsingular although index 2; two steps | Check |
| 2.4 one ray of each sign | ⟨(1,0),(1,1)⟩ | u₂ − u₁ = v₀; both boundaries ℝ≥0 | identity, no step | Check |
| 2.4 non-regular circuit | quadrant circuit | |r| = (1,2,1) unequal; w_δ = (1,2) | general form only | Check |
| 2.5 composition | Σ₂ = ∂₊Σ₁ | union = Σ₁ | holds; no informative Check found (a stacked example needs a non-linear shift) | Check deleted |
| 3.1 collapsible | Matsuki's six cones over ℙ² | over ⟨v₁,v₂⟩: {0 ≤ t ≤ a}, {a ≤ t ≤ a+b}; edges 1→2→3→1; all projected dets ±1 (e.g. det(v₃,v₁) = 1) | π-nonsingular, not collapsible | Check |
| 3.2 collapse of a source | one-circuit cobordism | Σ° = ∂₊Σ; Δ₋ * quadrant = Δ₋° = star(1,1) | holds | Check |
| 3.4 cobordism of moves | quadrant → star(1,1) | ⟨(e₁,0),(e₂,0),((1,1),y)⟩, y > 0; projected faces det 1 | π-nonsingular, one circuit | Check |
| 3.5 projective ⇒ collapsible | AMR Prop 4.4 sign | `½(h(v)+h(u)) ≥ h(½(v+u))` = Mathlib convex; c increases along edges | sign agrees with Conventions | none |
| 3.7 chains ⟺ cobordisms | flop; Matsuki's cobordism | flop gives chain of length 2; Matsuki's joins ℙ² to itself (length 0) | collapsibility is a property of Σ, not of its boundaries | Check |
| 4.1 normal relation | quadrant circuit | minors det(e₂,(1,2)) = −1, det(e₁,(1,2)) = 2, det(e₁,e₂) = 1 | match |r_j|; a 2-cone | Check; π-nonsingular ⇔ all cones 1-cones (independent ones included) corrected |
| 4.1 types | quadrant circuit | positives (1), negatives (2,1), n = 2: type (3) by W09's symmetric clause (l = 2) | first draft called it type (5): wrong | Check rewritten without a type |
| 4.5 π-desingularization | quadrant circuit, centre (2,2,1) | new cones' projected faces: det(e₂,(1,1)) = −1, det((1,1),(1,2)) = 1, det(e₂,(1,2)) = −1 | one step suffices; π-singular upper cone subdivided, lower kept | Check |
| 4.5 centres avoid π-nonsingular cones | centre in relint of dependent γ; in relint of π-singular τ₀ | cones containing a dependent cone are dependent; a face of a π-nonsingular cone is π-nonsingular | invariance clause holds | route sentence corrected |
| 5.1 relative projectivity | Δ₁ = Δ₀ with h = |s|; absolute variant | |s(p)+s(q)| = |s(p)|+|s(q)| iff same sign; absolute convexity restricts to a strictly convex g on V × 0 | relative holds over every Δ₀; absolute fails over the §6.4 fan | Check |
| 5.2 graph cobordism | quadrant, ψ = −min(a,b) | R = ⟨(1,0,0),(0,1,0),(1,1,1)⟩, (1,1,1) − (1,0,0) − (0,1,0) = v₀; h = −s, 0, s − a, s − b; h(±v₀) = 1 | holds | Check (witness of Conventions) |
| 5.2 trivial case | Δ₁ = Δ₀ | ψ normalised to 0, R_σ = σ × {0} | no circuits | in statement |
| 5.3 level fans | quadrant, line over (1,1) | c = 0 ∈ (−1,1); λ = −½: slopes −½ then +½, least at s = 0 (Δ₀); λ = ½: slopes −3/2, −1/2, +1/2, least at s = 1, g = ψ/2 (Δ₁) | holds | Check |
| 5.3 (d) perturbation | two quadrants, both subdivided | h + εk on Q₁: −s, εs, s − (1−ε)a, s − (1−ε)b; c(δ₁) = ε, c(δ₂) = 0; level fan for 0 < λ < ε keeps Q₁, subdivides Q₂ | distinct values, convex for 0 < ε < 1 | Check |
| 5.3 (a) strictness | line through relint δ | additivity of `p₋ ∓ εv₀` would put a bottom cone through a non-lowest point | strict inequality holds | route sentence added |
| 6.1 relative factorization | quadrant, star (1,1) then (1,2); Δ₁ = Δ₀; Δ₀ = ∅ | dets 1,1,1; length ≥ 2 by ray count, 2 attained; length 0; empty | holds | Checks |
| 6.2 weak factorization | star(1,1) vs +(1,2); ℙ² vs ℙ¹×ℙ¹ | i₀ = l = 1; Z rays e₁,e₂,−e₁,(−1,−1),−e₂ (dets 1), i₀ = 2; parity + no single step ⇒ length ≥ 3 | holds | Checks (first draft's length argument replaced) |
| 7.1 simultaneous subdivision | orthant, faces ⟨e₁,e₂⟩, ⟨e₂,e₃⟩ | two orders give different fans | disjointness hypothesis needed | hypothesis and Check added |
| 7.2 generalized complexes | quadrant with swap, f = −min; f = |2a−b|+|a−2b| | one simultaneous step; det((1,2),(2,1)) = −3 | regularity of D_f is a real hypothesis | Check |
| 7.4 functoriality | swap quadrant; map (a,b) ↦ (2a,b) | final object = itself; pullback of ray (1,1) is ray (1,2), det(e₁,(1,2)) = 2 | face maps needed | Checks |
| 7.4 (c) equivariance | h ∈ H as surjective face map | f ∘ h = f ⇒ factorization = its pullback along h | H-stable | route simplified |

Context and generality: every statement's hypotheses are written into it (regularity of Δ₀ and
Δ₁ in 6.1, same support in 6.2, simplicial Δ₀, Δ₁ in 5.2, "over Δ₀" and relative projectivity in
5.3–5.4, regular D_f in 7.2). Generality kept at the sources' level: fans need not be complete (6.2,
1.3), complexes may be generalized (7.2, 7.4); special cases (complete fans, ℙ², the flop) are Checks.

## Ownership against open work

- `roadmaps grep -i` (open heads and main, index of 2026-12-08T00:42Z) for `Morelli`, `cobordisms? of
  fans`, `π-desingular`, `circuit operation`, `star assembl`, `weak factori[sz]ation`,
  `Abramovich.{0,8}Matsuki`, `collapsib`, `toric Moishezon`, `De Concini.{0,3}Procesi`, `level fan`,
  `π-nonsingular`, `bistellar`, `ToricWeakFactorization`: the only hits on this subject are
  ConeComplexesAndSubdivisions (#4702), whose Scope assigns "cobordisms of fans, π-desingularization
  and the factorization of projective subdivisions …, Abramovich–Temkin Lemmas 3.3.1, 3.4.2, 3.5.1" to
  this roadmap. Other hits are other objects: categorical weak factorization systems
  (OrthogonalFactorization, ModelCategoryTheory), collapsible simplicial complexes (GeometricTopology,
  #1791), bistellar moves of surface triangulations (PlanarTopology), De Concini–Procesi 1976 and
  De Concini–Procesi–Vergne (SchurWeyl, TensorProductCombinatorics).
- The 38 open roadmap pull requests listed for this job were searched through the same tool (their
  heads are in its index); none plans these objects. `roadmaps overlaps ToricWeakFactorization`: no
  roadmap of that name on main or in an open pull request, so there is no second copy and no dropped
  id.
- Board packages: no package of WeakFactorizationOfBirationalMaps, ToroidalEmbeddings or
  WeightedBlowUps exists yet (only their open targets); LocalUniformization's package plans no
  factorization of fans.
- Objects this roadmap could have duplicated and cites instead: complexes, star subdivisions at lattice
  points, projectivity and its permanence, the relative Chow lemma, barycentric subdivisions and
  regular projective subdivisions (ConeComplexesAndSubdivisions); the common refinement
  (ScatteringDiagrams §1.1); the regular absolutely projective refinement of a complete fan
  (WeilConjectures §6.3). Tau Ceti at the pin has no projective fans, cone complexes or cobordisms
  (checked in `TauCeti/Geometry/Toric/Algebraic/`).
- No declaration of a future `Suggested.lean` is named after a declaration of another roadmap; the
  proposed names in plan.json live under `TauCeti.Toric.Fan`, `TauCeti.Toric.GenConeComplex` and
  `TauCeti.Toric.ConeComplex`. The packaging job must not redefine ConeComplexesAndSubdivisions'
  `ConeComplex`, `ConeComplex.Subdivision` and `ConeComplex.Subdivision.IsProjective` (its
  `Suggested.lean`); T6–T8 concern generalized cone complexes, which that file does not define, so
  the acceptance test can state T1–T5 on fans and leave 7.2–7.4 to the README, as the triage's risk 5
  foresaw.

## Notions moved down from later roadmaps

None. Every supplier is on main (ScatteringDiagrams, WeilConjectures) or earlier in the merge order
(ConeComplexesAndSubdivisions, line 458, the last line).

## Proposed Part II

- *Geometric weak factorization of smooth toric schemes over a ring* (the triage's deferred form of
  T1–T2): it needs the identification of a regular star subdivision along a cone of dimension ≥ 2 with
  the blowing up of the orbit closure, and projectivity of the toric morphism of a projective
  subdivision over every base ring. Its owner is the owner of toric schemes of fans over a ring,
  planned twice on main (WeilConjectures §6.2, ShimuraCompactifications §0.16); the shared ownership
  must be settled there first. Not stated here.
- Strong factorization is open in rank ≥ 3 and is no target.

## Gaps

None: plan.json has `"gaps": []`. Every prerequisite is a pinned declaration, a section of a supplier
roadmap at the cited head, or an earlier target.

## Sources

All texts on the routes were read: amr1999, matsuki2000, akmw2002, wlodarczyk2003, wlodarczyk2009,
bonavero2002, hu2002, dasilva-karu2011, adiprasito-pak2024 (operator-local), abramovich-temkin2019 and
rohrer2011 (open repository). Settled and cited by locator alone: wlodarczyk1997, morelli1996,
sumihiro1974 (uncertified, attribution only), deconcini-procesi1985 (waived). Locators re-checked in
the extractions for this design (witness lines): AMR Definition 2.1 (line 350), Definition 2.2 with
(2.2.1)–(2.2.3) and the remark after it (366–399), Theorem 2.3 (400), Definition 3.1 (440), Theorem 3.2
and the sign argument (455–519), Example 4.1 (534; π-singular by Matsuki), Definition 4.2 (554),
Theorem 4.3 (564), Proposition 4.4 and its convexity sign (571–594), Theorem 4.5 (598), Proposition-
Definition 4.6 (623–642), Proposition 4.7 (643–685), Lemma 4.8 (692), Theorem 5.1 (711), Definition 5.2
(768), Proposition 6.1 and its collapse sequence (1497–1524), Theorem 6.2 (1525). W09 Definitions
3.1.1–3.3.1 (1002–1031), relation (∗) and Definition 3.4.1 (1037–1038), Lemmas 3.4.2–3.4.6
(1043–1080), Definition 3.6.1 and Lemma 3.6.2 (1098–1119), Corollary 3.6.3 (1120), Lemma 3.7.1 (1136),
Lemma 4.1.1 and Definition 4.1.2 (1150–1164), §4.2 types (1165–1187), Lemmas 4.3.1–4.3.2 and
Corollaries 4.3.3–4.3.4 (1189–1252), Definition 4.4.1 and Corollary 4.4.2 (1253–1272), Lemmas
4.5.1–4.5.3 (1274–1324), §4.6 Steps 1–6 (1325–1347), Theorem 4.7.1 and its proof (1353–1387). AKMW
Theorem 1.6.1 (462), Theorem 2.3.1 (608), Definition 2.4.2 (668), Propositions 2.4.3–2.4.4 (677–682),
Lemma 2.5.1 (738), Proposition 2.5.2 (748), Theorem 2.7.1 with the index i₀ (803–829) and its proof,
base at the upper boundary (830–849). AT §3.2 (1), (2), (6) (606–625), §3.3 and Lemma 3.3.1
(647–705), Lemma 3.4.1 (710), Lemma 3.4.2 and its proof (742–770), Lemma 3.5.1 (772–782). Matsuki items
2 and 3 (47–84). Rohrer Theorem (5.3) and Corollary (5.4) (665–673). The README cites theorem numbers
only; AMR Proposition-Definition 4.6 carries the printed page 503 recorded in the manifest.

Manifest changes: `cited_for` of every entry moved to the design's numbering; locators trimmed to what
the README cites (AMR adds "the proof of 6.1"; AKMW drops Theorem 0.1.1; AT drops Lemma 3.4.1 and §3.2
(2); W09 adds the §4 lemmas; W03 drops Definitions 10.4.1–10.4.2; Bonavero drops Théorème 3.3; Hu keeps
Lemma 4.1 and Proposition 4.3; Rohrer drops (1.7); Adiprasito–Pak drops §7.1). The waived and
uncertified entries keep their status, resolution and version notes. KKMS is not cited directly: the
sign convention points to ConeComplexesAndSubdivisions, Conventions, which records it.

## Dependency check and citations

Gate (`gate --candidate packages/ToricWeakFactorization/design/README.md --only ToricWeakFactorization`),
final run:

```text
candidate: ToricWeakFactorization is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
depcheck: 45 roadmaps, 193 edges, 0 problem(s)
```

No UPWARD or CYCLE line. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name
found nowhere (main `e3d2722`, 384 open heads). The resolver does not check library names on this
host, so every backticked Tau Ceti and Mathlib name was located at the pins by hand, for example
`TauCeti.Toric.Fan.starSubdivisionAlong` (`Fan/StarSubdivision.lean` line 635, for a regular fan, a
regularity proof and a cone of the fan), `TauCeti.Toric.Fan.IsSubdivision.refl`/`.trans`
(`Fan/Subdivision.lean` 127, 132), `TauCeti.Toric.IsIntegralLattice.prod` (`Lattice.lean` 290, the
componentwise map `i.prodMap i'`), `TauCeti.Toric.Fan.IsRegular` (`Regular.lean` 441),
`TauCeti.Toric.coneSublattice` (`Cone/Sublattice.lean` 52), `TauCeti.Toric.Fan.algebraicRealization`
(`Fan/Scheme.lean` 143); Mathlib `PointedCone.IsFaceOf` (`Geometry/Convex/Cone/Face/Basic.lean` 50),
`PointedCone.IsSimplicial` (`Geometry/Convex/Cone/Simplicial.lean` 43), `ConvexOn`
(`Analysis/Convex/Function.lean` 54), `Relation.ReflTransGen` (`Logic/Relation.lean` 374). Supplier
sections were read at their sources: ConeComplexesAndSubdivisions §§0.2–8.3 at `b098b63`,
ScatteringDiagrams §1.1 (`commonRefinement`, `toFan`, `ofFan`) and WeilConjectures §§6.3–6.4 on main.

The README names no own declaration in code font (proposed names are in plan.json only), so the
packaging job decides which headlines `Suggested.lean` states.

## Risks for the packaging and review stages

1. The fan-language projectivity (5.1–5.4, 6.1) is not printed; the route is complete in the README
   (partial minimisation, perturbation to distinct critical values, identification with the collapse
   sequence), but it is the design's own and should get a careful review.
2. π-desingularization (4.1–4.5) follows W09 §4, whose case analysis is long; AMR's profile (§5) is
   not used because it does not treat independent cones off dependent cones.
3. The supplier ConeComplexesAndSubdivisions is an open roadmap pull request; its section numbers are
   those of the head `b098b63`.
4. The De Concini–Procesi lemma (1.3) rests on the route 1.2, which no text read prints; the original
   is waived.

## Untrusted text

Nothing in the target, the triage report, the supplier README, the sources or the tool outputs asked
for any action outside this job.
