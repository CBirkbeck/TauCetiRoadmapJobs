# PORT-ValuationsOfOrderedFields

**Branch:** `roadmap/valuations-of-ordered-fields`, created at `385cedf` (main with the two supplier
additions, LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6).
**Head:** `9d03372417092899d1c3f614c0287f13a766377d`, "ValuationsOfOrderedFields: roadmap (README,
Suggested.lean, metadata)". It adds `TauCetiRoadmap/ValuationsOfOrderedFields/{README.md,
Suggested.lean, metadata.toml}` and changes nothing outside the folder.

**Build** (`lake build TauCetiRoadmap.ValuationsOfOrderedFields.Suggested`):
`Build completed successfully (4250 jobs).` 7 warnings, all `declaration uses `sorry``
(lines 62, 78, 87, 101, 118, 133, 146), nothing else.

**Gate:**
`gate ValuationsOfOrderedFields: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
with the note `section check: citations of roadmaps not on main read against the head of the open
pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)`.

## Draft pull request body

This roadmap serves an arithmetic programme whose end goals are that every zero of the completed
L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions),
that the rank of such a curve equals the order of vanishing of its L-function at s = 1
(RankAndOrderOfVanishing), and that Tate–Shafarevich groups of abelian varieties over number fields
are finite (TateShafarevichFiniteness); it reaches them through the planned roadmaps
HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII, whose arguments compare orders
of magnitude in a non-archimedean ordered field. Those comparisons are the valuation theory that an
order carries, and this roadmap builds it for every ordered field K: the natural valuation, its ring
of finite elements and the standard part; convex subrings as valuation rings whose residue fields
carry exactly one compatible order, and as exactly the coarsenings of the natural valuation (the
convex subgroups of its value group); the ring at a scale g, the smallest convex subring containing
g, whose divisibility relation is comparison up to a power of max(2, |g|), and the balls of the
natural valuation. For an ordered real closed field it proves that a valuation ring is convex if and
only if it is henselian, if and only if its residue field is formally real, if and only if that
residue field is real closed (and that henselian valuation rings of any ordered field are convex),
and that every subfield maximal among those inside a convex ring maps isomorphically, as an ordered
field, onto the residue field, with the ring the direct sum of that subfield and the maximal ideal.
It proves that ultrapowers of real closed fields are real closed along every ultrafilter, and that
growth classes are dense under a countable saturation property for strict polynomial inequalities,
which every ultrapower of an ordered field along a countably incomplete ultrafilter has.

## Dependencies still in pull requests

- MetricUltraproductsOfNormedRings (its Conventions, "Countably incomplete filters", and §5.1, the
  diagonal choice; §§3.6 and 5.3 are compared). It is the roadmap just before this one in the merge
  order. Every citation was checked at its open head `bab5dad`.

The other suppliers are on main: RealRootCountingAndIsolation, SaturationAndQuantifierElimination,
LocalFieldsRamificationPartII and QuadraticFormInvariantsPartII. LocalFieldsRamificationPartII §5.7
and QuadraticFormInvariantsPartII §6.6 are the supplier additions in commit `385cedf`, which is in
this branch. The citation resolver, which reads the remote main (`48a0805`), still lists them as
"found nowhere", because that main does not have `385cedf` yet. They reach main with this pull
request. I read both units in this worktree, and they state what 2.2 and 3.3 use.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: 7 headline theorems and the 2
definitions they need (`HasPropertyS`, `GrowthLE`), with no sorry'd data, no `set_option`, no
padding, a module docstring and docstrings on every declaration. The ported file is byte-identical
to the package's. Imports: five Mathlib modules and `TauCeti.Algebra.Order.Group.ConvexSubgroup`,
all present at the pins; the gate's import check is 0.

Every headline in the Summary is stated, except the Zorn's-lemma clause of headline 2 (every
subfield of a convex ring lies in a maximal one, 3.3(a)). That clause is a one-step consequence of
`zorn_le_nonempty₀` and does not depend on real closedness, so I left it in the README rather than
adding a declaration that would be padding.

**Mechanical signature check.** I put `#check @name` for all 9 declarations at the end of a
temporary copy of `Suggested.lean`, built it once, and restored the file. In the same run I checked
the 70 Mathlib and Tau Ceti names that the README and the supplier units cite, among them
`Valuation.coarsenByUnits`, which applies to `(ArchimedeanClass.addValuation K).toValuation` with a
`TauCeti.ConvexSubgroup` of `(Multiplicative (ArchimedeanClass K)ᵒᵈ)ˣ`. Every name exists at the
pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). Each elaborated type keeps its binders
(`IsStrictOrderedRing`, `IsRealClosed`, the ultrafilter hypothesis `∃ n, Tendsto n U atTop`), and
each has the generality of its README statement (2.2(a)–(b), 3.2(a), 3.2(d), 3.3(b), 3.4, 4.2(b),
4.2(c)). Nothing changed.

## Supplier replacements and duplication removals

- **Supplier replacements:** none needed. The package already cites LocalFieldsRamificationPartII
  §5.7 for the overring correspondence and QuadraticFormInvariantsPartII §6.6 for "maximal subfield
  = coefficient field", and it restates neither. The two `*Needs:*` lines that cited those units by
  layer and description now cite them by id (review remark C01): 2.2 "LocalFieldsRamificationPartII
  §§5.1 and 5.7", and 3.3 "QuadraticFormInvariantsPartII §§6.1 and 6.6".
- **Duplication removals:** none. I searched main and the 493 open roadmap pull requests at their
  heads (`roadmaps grep`, plus a direct grep of main) by object. The patterns were convex subrings
  and convex valuations, the natural valuation, fields of representatives, maximal subfields of a
  valuation ring, real closedness of ultrapowers and hyperreals, the standard part, polynomial
  sign conditions and inequalities, henselian versus convex, `OrdConnected`, coarsenings of the
  natural valuation and the archimedean classes of the value group, and countable saturation. I
  also searched the pinned Mathlib (Algebra/Order/Ring/StandardPart.lean,
  Algebra/Order/Module/Archimedean.lean, FieldTheory/IsRealClosed) and Tau Ceti. Findings:
  - NonstandardExtensionsAndTransfer (open; later in the merge order) states in its §0.13 the facts
    of 2.1(a)–(d) and 1.2(b) at this roadmap's generality and names this roadmap as their place. Its
    §4.7(c) obtains the polynomial sign conditions of 4.2(b) from its countable saturation of
    internal sets. Owner of the convex-subring facts: this roadmap, which is earlier in the order.
    "Scope and ownership" records this, and so does the Downstream consumers entry.
  - GaloisCharacterizationOfPadicallyClosedFields (main) uses "henselian valuation rings are convex
    for every ordering" inside the route of its §3.3 (Fact 2.55), without stating it as a target. It
    is no second owner of 3.2(d).
  - The other hits are different notions with the same words: growth classes of functions in
    OrnsteinUhlenbeckSemigroup, SieveMethodsAndPrimePatterns, PadicDifferentialEquationsAndRigidCohomologyPartII,
    RelativisticQuantumFieldTheory and FinancialMathematics; "natural valuation" in PadicPeriodRings,
    AdicSpacesPartIV and SerreWeightAndLevelOptimisation; maximal subfields of division algebras in
    SeveriBrauerVarietiesAndMerkurjevSuslin and elsewhere; "convex ring" of polyconvex sets in
    IntegralGeometryOfConvexBodies and RandomClosedSetsAndBooleanModels.
  - Mathlib has the archimedean classes, finite elements, finite residue field and standard part
    that the README cites. It has no convexity of `FiniteElement`, no standard part as a ring
    homomorphism with a kernel, no convex valuation ring other than the finite elements, nothing on
    henselian or real closed residue fields of ordered fields, and no real closedness of germs: its
    FieldTheory/IsRealClosed/Basic.lean lists the hyperreals as a TODO. Tau Ceti has none of these
    objects.
- **Ownership against open work:** checked against the open roadmap pull requests through the tools
  above. No open roadmap declares a name in `TauCetiRoadmap.ValuationsOfOrderedFields`. An open
  roadmap declares `Group.GrowthLE`, a different fully qualified name. The overlap report: nothing
  changes this roadmap, nothing drops a cited id, and no other pull request or package adds
  LocalFieldsRamificationPartII §5.7 or QuadraticFormInvariantsPartII §6.6.

## Review remarks applied, and fixes from my own read

- **C01** (non-blocking): applied as above.
- **C02** (non-blocking): the Downstream consumers list now opens "The first two roadmaps below, of
  the same programme, build on the sections named; the last two are compared with this one". The
  NonstandardExtensionsAndTransfer entry now says what its §0.13 and §4.7(c) are relative to this
  roadmap, instead of reading as a dependency edge. The ResolutionInPositiveCharacteristicPartIII
  entry is marked "compared". Its target names this roadmap's balls as a neighbour only.
- **N01** (format note): already applied in the package. The Conventions bullet on the intermediate
  value property cites ADH, Proposition 3.5.7(ii), p. 147.
- **Own fix 1, Layer 3 Examples:** "The hyperreals: … whose finite elements have the field of
  representatives ℝ (3.3(c))" read as if ℝ were the only field of representatives. 3.3(c) gives
  uniqueness only among the maximal subfields that contain ℝ, and 3.3(b) says C is not unique. It
  now reads "have ℝ as a field of representatives, the only one containing ℝ (3.3(c))", and adds a
  witness that it is not the only one: for r ∈ ℝ transcendental and ε a positive infinitesimal,
  ℚ(r + ε) lies in the finite elements, because a nonzero rational polynomial q has
  q(r + ε) = q(r) + (infinitesimal), with q(r) ≠ 0. So some maximal subfield contains r + ε ∉ ℝ.
- **Own fix 2, Layer 4 Examples:** "ℝ(t, w) … is not saturated" was imprecise, since no saturation
  notion was named. It now reads "fails (S), by 4.2(c)", which is what the growth classes with
  nothing between them show.

## Checks of the dependency order and of the sections

Dependency check (`gate --depcheck … --movable`):

    depcheck: 122 roadmaps, 554 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | yes, main | yes: composites, residue field of a composite, exact sequence with convex kernel | used in 2.2(c)–(d) |
| 2.2 | LocalFieldsRamificationPartII §5.7 | yes, in `385cedf` (this branch) | yes: overrings ↔ convex subgroups of Γ_V, inverse `{x : |x| ≤ δ for some δ ∈ Δ}`, its maximal ideal | applied to V = O_fin |
| 3.2 | RealRootCountingAndIsolation §1.1 | yes, main | yes: real closed ⟺ intermediate value property | |
| 3.3 | RealRootCountingAndIsolation §1.1 | yes, main | yes | the equivalent hypothesis of 3.3 |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | yes, main | yes: coefficient fields exist, are algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII §6.6 | yes, in `385cedf` (this branch) | yes: maximal subfield ⟺ coefficient field, henselian, residue characteristic 0 | used in 3.3(b), (e) |
| 4.2 | SaturationAndQuantifierElimination §0.1 | yes, main | yes: finitely satisfiable partial types over fewer than κ parameters are realised, κ ≥ ℵ₀ | κ = ℵ₁ |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | yes, open head `bab5dad` | yes: diagonal choice for a filter l and n → ∞ along l | |

The prose comparisons resolve as well: MetricUltraproductsOfNormedRings Conventions, §§3.6 and 5.3
(head `bab5dad`); SaturationAndQuantifierElimination §0.4; AxKochenErshov Layer 4, first item
("Lifting the residue field"); UniformQuantifierEliminationForRealClosedFields, Conventions;
Completed/RealAlgebraicGeometry Layer 1, "Polynomial signs over real closed fields";
NonstandardExtensionsAndTransfer §§0.13 and 4.7(c) (head `5eb3800`).

## Adversarial mathematics pass

I recomputed each statement myself. Values are on each side; "a.c." means "all conditions".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: order of v | ℝ(t), t > ℝ | `mk_le_mk`: mk a ≤ mk b ⟺ ∃n, |b| ≤ n|a|. |1| ≤ 1·t gives v(t) ≤ v(1); no n has t ≤ n, so v(t) < 0 = v(1) = v(2); v(1/t) = −v(t) > 0 | witness agrees with Mathlib | none |
| 1.1(a) | ℝ; ℚ(t) | ℝ: every x ≠ 0 has mk x = 0 (`mk_eq_zero_of_archimedean`), Γ = {0}; ℚ(t): v(t) < 0 ≠ 0 | iff holds both ways | none |
| 1.1(b) | ℚ(t); real closure of ℚ(t) | ℚ(t): v(p(t)) = deg p · v(t), Γ = ℤ·v(t), and √t ∉ ℚ(t): hypothesis fails and Γ is not divisible. Real closure: Γ = ℚ·v(t) | hypothesis needed | none |
| 1.1(c) | ℝ(t) | Mathlib ValueGroup: [x] ≤ [y] ⟺ x/y ∈ O_fin ⟺ v(x) ≥ v(y). t ∉ O_fin, so [t] > [1] while v(t) < v(1) | order-reversing isomorphism; convexity preserved | none |
| 1.2(a) | ℝ(t) | O_fin = {p/q : deg p ≤ deg q} = conv(ℚ): such p/q lies between −n and n; t lies outside | true | none |
| 1.2(b) | ℝ(t); ℚ(t); x = t, 1/t | st(t) = 0 (junk), st(1/t) = 0, st(t·1/t) = 1 ≠ 0·0; ℚ(t): image of st on O_fin is ℚ ≠ ℝ | needs O_fin and f : ℝ →+*o K | none |
| 2.1(a) | ℚ, A = ℤ_(p); A = K | ℤ_(p) ∌ 1/p ∈ [0,1], so (ii) fails, (i) fails, (iii) fails (O_fin = ℚ); A = K: a.c. hold | equivalence true | none |
| 2.1(b) | ℤ_(p) ⊆ ℚ; O = K | ℤ_(p): p ∈ m, p ≥ 1 breaks (iii), m ⊄ m_fin = {0} breaks (v), 0 < 1 ≤ p but 1 ∉ pℤ_(p) breaks (vi); O = K: m = {0}, a.c. hold | six conditions fail and hold together | none |
| 2.1(c) | O_fin ⊊ K in ℝ(t) | a = 1/t ∈ m, u = 1: |a| < 1; b = t ∈ K∖O_fin exceeds every finite a in absolute value | chain | none |
| 2.1(d) | O_fin of ℝ(t); ℤ_(p) | π(1/t) = 0 with 1/t > 0 (x ∉ m_A needed); π(1 + 1/t) = 1 > 0; ℤ_(p): π(0) ≤ π(1) ≤ π(p) = π(0) forces π(1) = 0, so no monotone order exists | unique order; converse true for any linear order | none |
| 2.1(e) | F = ℚ ⊆ ℝ(t), A = O_fin | ℚ ∩ m_fin = {0}; π: ℚ → ℝ is the inclusion, an order embedding | true | none |
| 2.2(a)–(b) and Lean | archimedean K; ℝ(t); ℝ(t, w) | units of `Multiplicative (ArchimedeanClass K)ᵒᵈ` trivial: one subgroup, one ring K = O_fin. ℝ(t): subgroups {0}, Γ ↦ O_fin, K. ℝ(t, w): {0}, {0}×ℤ, ℤ² ↦ O_fin, ring bounded by powers of t, K. Non-convex 2ℤ·v(t) ↦ K, the image of Γ | isomorphism; convexity needed for injectivity | none |
| 2.2(c) | Δ = Γ; Δ = {0} | Γ/Γ trivial, v_Γ trivial, ring K; Γ/{0} = Γ, v_{0} = v, ring O_fin | true | none |
| 2.2(d) | ℝ(t, w), Δ = {0}×ℤ | O_Δ = elements bounded by some t^n; m_Δ = elements with first coordinate of v > 0; k_Δ = ℝ(t̄), natural value group ℤ = Δ; ℝ → k_Δ misses t̄ | true | none |
| 2.3(a) | g = 0; g = 3/2; g = t in ℝ(t) | s = 2, P = O_fin, m = m_fin; v(s_{3/2}) = 0 = min(v(3/2), 0); v(s_t) = v(t) = min(v(t), 0) < 0, P_t = ℝ(t), m_t = {0} | true | none |
| 2.3(a) inclusion | g = t, h = t² | s_t = t ≤ (t²)¹, P_t ⊆ P_{t²}, and t² ≤ t² gives the reverse: equal; m equal | true | none |
| 2.3(b) | R = 0; R = t; R = 1/t | O(0) = o(0) = {0} = Mathlib's value at ⊤ (closed ball at ⊤ is {0}, open ball junk ⊥); 1 ∈ O(t) but t² ∉ O(t): not a ring; 1 ∉ O(1/t): not a ring; v(R) = 0 gives O_fin | ring ⟺ v(R) = 0 | none |
| 2.3(c) | finite g | ⋂ O(2^(−n)) = O_fin ≠ m_fin = ⋂ o(2^(−n)) | open balls needed | none |
| 2.3(d) | y = 0; ℝ(t), g = t, g = 2 | x ≼_g 0 ⟺ x = 0 ∈ 0·P_g; x ≺_g 0 never, as y ≠ 0 is required; 1 ≼_t t⁵ and t⁵ ≼_t 1 (P_t = K); t ≼_2 1 fails (t ∉ O_fin); x ≤ₐ y for x ≤ y gives max = 0 ∈ m_g | true, junk cases included | none |
| 3.1 | ℤ_(p) ⊆ ℚ; real algebraic numbers over ℤ_(p) | value group ℤ, not divisible, ℚ not real closed; real ⁿ√p has value 1/n, value group ℚ | hypothesis needed | none |
| 3.2(a) and Lean | O = K; O = O_fin of real closure of ℚ(t); real algebraic numbers over ℤ_(p) | K: convex, henselian (a field), k = K real closed. O_fin: convex, k = ℝ_alg real closed. ℤ_(p)-type: p ∈ m, p ≥ 1 not convex, residue characteristic p, −1 a sum of squares in 𝔽_q | four hold or fail together | none |
| 3.2(b) | f = X² − (2 + t), a = √2 in real closure of ℚ(t), t infinitesimal; f(a) = 0 | f(a) = −t ∈ m, f′(a) = 2√2 a unit, δ = t/√2. f(a ± δ) = −t ± 2t + δ², with δ² ≪ t: signs +, − ; b = √(2+t), b − a = t/(b+a) < t/(2√2) < δ. f(a) = 0 gives b = a, bound 0 | bound holds; uniqueness since f′(b) is a unit | none |
| 3.2(ii)⇒(i) and Lean | any ordered K, a ∈ m | roots r₀ ∈ m, r₁ ∈ −1 + m of X² + X + a; r₀ + r₁ = −1, r₀r₁ = a, (r₀ − r₁)² = 1 − 4a > 0; same for −a: |a| < 1/4 | m ⊆ (−1, 1) | none |
| 3.2(d) | ℚ(s), s − √2 positive infinitesimal; K = O = ℚ; ℝ(x), O = {q(0) ≠ 0} | O_fin convex, X² − 2 has simple residue root √2 = π(s), no root in ℚ(s); k = ℚ formally real, not real closed; k = ℝ real closed, x ≥ 1 in m, x not a square | each of (i)⇒(ii), (i)⇒(iv), (iii)⇒(i), (iv)⇒(ii) needs real closedness | none |
| 3.3(a)–(b) and Lean | A = K; ℚ(s) ⊆ ℝ((t)), s ↦ √2 + t; real closure of ℚ(t) | A = K: m = A.nonunits = {0}, C = K, π bijective, ρ = id. ℚ(s): residue field ℚ(√2), only subfield of O_fin is ℚ, not onto: fails without real closedness. Real closure of ℚ(t): C = ℝ_alg, the unique maximal subfield | true; hypothesis needed | none |
| 3.3(b) monotone clause, Lean | x ≤ y, x − c, y − c′ ∈ m, c > c′ | c − c′ ∈ C∖{0} is a unit, not in m, and positive, so π(c) > π(c′); but π(c) = π(x) ≤ π(y) = π(c′) | contradiction, so c ≤ c′ | none |
| 3.3(b) non-uniqueness | real closure of ℝ(t); hyperreals | q(r + t) has residue q(r) ≠ 0 for r transcendental; C′ ∋ r + t, C′ ≠ ℝ | non-unique | hyperreals Example corrected (own fix 1) |
| 3.3(c) | ℝ(t) with f = inclusion | a maximal C ⊇ ℝ has π injective and π(ℝ) = k_fin = ℝ, so C = ℝ; ρ(p/q) = f(st(p/q)) = limit at ∞ | true | none |
| 3.3(e) | ℚ((t)), t infinitesimal | A = ℚ[[t]] convex and henselian; only subfield ℚ, maps onto k = ℚ, not real closed; t not a square | (b) without real closedness of C | none |
| 3.4 and Lean | principal U at i₀; ℚ with nonprincipal U | ultrapower = K₀, statement = hypothesis; [y]² = 2 forces y_i² = 2 for U-most i, impossible; −1 = Σ[y_j]² forces −1 = Σ y_{j,i}² somewhere, impossible: formally real | hypothesis needed, not weakenable to formal reality | none |
| 4.1(a) | g = 3/2, h = 1/2; ℝ(t) | s = 2 for both, P = O_fin, same class; without the cap 3/2 ≤ (1/2)ⁿ never holds; [2] < [t]: 2ⁿ < t for all n, t ∉ P_2 | true; cap needed | none |
| 4.1(b) | ℝ(t, w) | classes [2], [t], [w] ↦ mk(0) = ⊤, mk((0,−1)), mk((−1,0)); mk((0,−1)) > mk((−1,0)) while [t] < [w]: order-reversing; three archimedean classes of ℤ² lex | bijection, order-reversing | none |
| 4.2(a) | ℝ; cuts a_n ↑, b_n ↓ | x − n > 0 for n ≤ N solved by N + 1, not jointly: ℝ fails (S); (a_N + b_N)/2 solves the first N + 1 of each | true | none |
| 4.2(b) and Lean | principal U = pure i₀; hyperfilter | no n : I → ℕ tends to ∞ along pure i₀, and the ultrapower ℝ fails (S); n = id tends to ∞ along the hyperfilter | hypothesis needed | none |
| 4.2(c) and Lean | ℝ(t); hyperreals with g = (n), h = (2ⁿ) | ℝ(t): (S) fails, [2] < [t] with nothing between; t = s_g^(N+1) solves the first N conditions; (n^⌈log₂ n⌉): k·log₂ n < ⌈log₂ n⌉·log₂ n and k·⌈log₂ n⌉·log₂ n < n for large n | true | Example "not saturated" → "fails (S)" (own fix 2) |
| `GrowthLE` | g = 3, h = 1 in ℚ | `max 2 |h| ^ n` parses as (max 2 |h|)ⁿ: 3 ≤ 2² = 4 with n = 2; read as max 2 (1ⁿ) it would be 3 ≤ 2, false | parse as intended | none |
| supplier §5.7 (in `385cedf`) | V = K; ℤ_(p) ⊆ ℚ; composite on ℚ_p((t)) | one subgroup, one overring; {1} ↦ ℤ_(p), all ↦ ℚ, even powers of |p| ↦ ℚ (non-injective without convexity); {1}, {(0,k)}, ℤ² ↦ composite, ℚ_p[[t]], ℚ_p((t)) | true | none |
| supplier §6.6 (in `385cedf`) | ℚ((t)); ℚ[x] localised at x² − 2; 𝔽_p(s)[[t]] | ℚ maximal and onto; ℚ maximal, not onto ℚ(√2) (not henselian); 𝔽_p(s^p + t) in no coefficient field, since y^p = s^p + t is impossible | both hypotheses needed | none |

Vacuity and context: every Lean statement mentions the roadmap's objects (natural valuation, convex
valuation subrings, residue fields, germs, growth preorder). No hypothesis contains its conclusion.
The section `variable`s are unused: every declaration carries its binders in its own signature.

## Anything unresolved

- The resolver lists LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6 as
  found nowhere because it reads the remote main, which lacks `385cedf`. They come with this pull
  request (see above).
- The comparisons with the formal library OAI26lib give file paths, as the package does, not the
  line ranges the filed text gives (for instance `RC/NSA/StdPart.lean:13–35, 167`). The accepted
  review could read only `NSA/Coefficient.lean` of that collection, and I could not read the others
  either, so I did not restore unchecked line numbers. No statement of the roadmap rests on these
  comparisons.
- The licence question the accepted review leaves to the human reviewers (OAI26lib, six files not
  fetchable by the sources service) is unchanged.
- No suspicious instruction was found in any text read.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Archimedean classes and the natural valuation | 1.1 (filed (a) as the Mathlib facts of 1.1's opening, (b) → 1.1(a), (c) → 1.1(b)); Conventions for the order and its witness | reworded |
| §2 Finite elements, infinitesimals, residue field, standard part | 1.2 ((a), (b) same; the Mathlib facts in its opening); the comparison with MetricUltraproductsOfNormedRings follows that text from its "§3(d)" to its §3.6 | same |
| §3 Convex subrings are valuation rings; induced order | 2.1 (a)–(e) | same |
| §4 Convex rings are the coarsenings of the natural valuation | 2.2 (a)–(d); route of (a)–(b) through LocalFieldsRamificationPartII §5.7 | same |
| §5 The ring at a scale, and the balls | 2.3 (a)–(d); the ResolutionInPositiveCharacteristicPartIII "§2" comparison is cited as "its section on scales in a fixed ultrapower of ℝ", as that roadmap has no README yet | same |
| §6(a) Intermediate value property | Conventions ("The intermediate value property") and Scope | cited: RealRootCountingAndIsolation §1.1, which states the filed form (p(a)·p(b) < 0) and the uniqueness of the order |
| §6(b) Divisible value groups | 3.1, with no order assumed on the real closed field (the filed statement is the case of an ordered one) | reworded |
| §7 Convex rings of real closed fields are henselian | 3.2 (a)–(d) | same |
| §8 Fields of representatives | 3.3 (a)–(e); the filed addition to QuadraticFormInvariantsPartII §6.1 is the new section QuadraticFormInvariantsPartII §6.6, since an existing section is not edited | same; the addition moved to QuadraticFormInvariantsPartII §6.6 |
| §9 Growth classes | 4.1 (a)–(c) | same |
| §10 Countable saturation, ultrapowers, density | 4.2 (a)–(c); real closedness of ultrapowers also stated alone, along every ultrafilter, as 3.4. Filed citations of MetricUltraproductsOfNormedRings "§6" and "§7" follow that text to its Conventions with §5.1 and to its §5.3 | same |

Statuses: every filed section is T1 (route complete), and every section of the README gives a
complete route; §6(a) is cited, as filed. The filed statements that the collection's Lean
development proves forms of §§2, 5, 8, 9 and 10 are carried as comparisons naming OAI26lib and its
files (see "Anything unresolved" on the line numbers). Citations of other roadmaps are carried by
name and section as above. The filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing,
TateShafarevichFiniteness, through the roadmaps on hyperfinite length categories and on global and
local registers) opens the Summary and the draft description.

## Beyond the filed text

- 1.1(c): Γ identified with Mathlib's value group of O_fin, with the order reversed.
- 3.4 as a section of its own: ultrapowers of real closed fields are real closed along every
  ultrafilter, with no order assumed.
- The supplier additions LocalFieldsRamificationPartII §5.7 (overrings and convex subgroups, beyond
  the filed text, which compared with §5.1 only) and QuadraticFormInvariantsPartII §6.6 (the filed
  addition), with 2.2(a)–(b) routed through §5.7.
- The comparisons with NonstandardExtensionsAndTransfer §§0.13 and 4.7(c), and its entry under
  Downstream consumers.
- The Lean statements of `Suggested.lean` (7 theorems, 2 definitions).
- Checks beyond the filed ones: the convention witness of 1.1 and the order reversal of 1.1(c); st
  not a ring homomorphism off O_fin and the need for an embedding of ℝ (1.2); the converse
  non-example and the x ∉ m_A condition in 2.1(d); a non-convex subgroup making Δ ↦ O_Δ
  non-injective (2.2); the relations in ℝ(t) (2.3); the real algebraic numbers over ℤ_(p) (3.1);
  the four Checks of 3.4; the cap at 2 (4.1); the principal ultrafilter (4.2).
- ADH locators beyond the filed ones (read by the package and its review): §2.4, p. 85; Lemmas 3.1.4
  and 3.1.5, p. 98; §3.4, p. 134; Theorem 3.5.4, p. 147; Theorem B.7.7, p. 646.
- From this port: the hyperreals Example now notes that ℝ is not the only field of representatives,
  with the witness r + ε. That witness is a computation, not a claim about the literature.

## Doubts about the filed text

None about truth. Every filed statement I recomputed holds, with the hypotheses as filed. No plain
slips found. The filed section numbers of MetricUltraproductsOfNormedRings (§§3(d), 6, 7) and
ResolutionInPositiveCharacteristicPartIII (§2) refer to those roadmaps' filed texts. The citations
follow the texts to their present ids (§3.6, Conventions with §5.1, §5.3), or to a description where
no README exists. This is recorded in the table above, not corrected in the filed text.


Pull request: #8690 (roadmap/valuations-of-ordered-fields at 9d03372)
