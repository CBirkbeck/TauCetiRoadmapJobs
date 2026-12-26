Verdict: part-ii
Name: NonstandardExtensionsAndTransferPartII
Base: NonstandardExtensionsAndTransfer
Owner: none

# Nonstandard extensions and transfer, Part II: slow scales, overspill along slow scales, and saturation along slow scales

## Scope

Part I (NonstandardExtensionsAndTransfer, open pull request #8484, merge order 528) ends with
overspill on internal subsets of *ℕ (3.4), countable saturation and saturation along good
ultrafilters (4.7–4.9), standard parts (5.10–5.12), and the list of results that hold in every
nonstandard extension (1.14, 5.15). It has no filter of slow scales and no overspill from the scale
2 to infinite scales. This Part II starts at that point and keeps the filed arrangement in three
layers, which the dependencies force.

**Layer 1. Slow scales in an ordered field (filed §§1–3).** For any ordered field K:

- the filter Slow(K) of sufficiently slow infinitesimals and its image Swell(K) under inversion;
- properness, the criterion on infinite bounds, and the exact condition under which T-indexed
  intersections stay in the filter (filed §1(e): every T-family of infinitesimals has an
  infinitesimal upper bound; for nonarchimedean K this says that the set of infinitesimals has
  cofinality greater than #T);
- countable intersections under property (S), and intersections of fewer than λ sets in a
  λ-saturated nonstandard extension;
- growth along Swell(K) under (S) (filed §2);
- the reduction of the comparisons at a scale to the single form e ≺_q 1, with the internal
  quantifier reduction through peak and valley (filed §3).

**Layer 2. Overspill along slow scales (filed §§4–6).**

- In a proper ℵ₁-saturated nonstandard extension (Part I 1.14): normal families of properties of
  q, and their closure rules (filed §4(a)); overspill from q = 2 to all sufficiently slow infinite q
  (filed §4(b)); failure under negation (filed §4(c)).
- In the universe of HyperfiniteLengthCategories: tests, the space of tests, witnesses and
  overspill for legal tests (filed §5), and the closure rules of legal tests with their consequence
  for formulas (filed §6).

**Layer 3. Saturation along slow scales (filed §7), and the record of applications (filed §8,
which makes no statement).** In the same universe: infinitesimal bounds for families indexed by
the maps ℕ → ℕ, intersections of continuum many conditions, internal size at most the continuum,
pairs, reduction to the shelf grid, and uniform overspill.

**Cited, not restated.**

- Comparison relations, the ring at a scale, growth classes and property (S): ValuationsOfOrderedFields.
- Laws of the relations, scales, residue fields and fixed scales: HyperfiniteLengthCategoriesPartII.
- The universe, legality, testable types, countable saturation and overspill on ℕˢ:
  HyperfiniteLengthCategories.
- Saturation for conditions indexed by ℕ → ℕ, and the shelf grid: VerticalFluxReductionPartII §16.
- Stamps: RestrictionSpacesOfStations 1.6.
- Internal sets, overspill, saturation and nonstandard extensions in general: Part I.

**Not treated.** The collection's tactic that reduces a goal to legality plus the value at 2 (the
roadmap states the rules, not the tactic); Loeb measures; saturation properties of ordered fields
beyond those named above (Part I and ValuationsOfOrderedFields list these as not treated).

**Ids.** The filed text cites its suppliers by short or older ids. The design must use the
current ids:

| Filed id | Current id | What it is |
|---|---|---|
| Part I §n, n = 1–12 | §k.n | Part I's own short form: §2(d) = §1.2(d), §3 = 2.3, §4 = 3.4, §5 = 3.5, §7 = 4.7, §8 = 4.8, §9(d) = §4.9(d) |
| Part I §14, §15 | 1.14, 5.15 | |
| ValuationsOfOrderedFields §5(d) | §2.3(d) | at the head of #8690 |
| ValuationsOfOrderedFields §10, §10(b) | §4.2, §4.2(b) | at the head of #8690 |
| HyperfiniteLengthCategories §n | §k.n | the family's short form: §1(a) = §1.1(a), §8 = 3.8, §13 = 4.13 |
| HyperfiniteLengthCategoriesPartII §1, §2, §4, §6, §7, §14 | 1.1, 1.2, 1.4, 2.6, 2.7, 5.14 | "§4, Relation" ((S) for ℝˢ) is 1.4(c); the filed §6(b) and §7(a) are 2.6(b) and 2.7(a), and are right |
| RestrictionSpacesOfStations §6(a) | 1.6 | stamps and slots |
| VerticalFluxReductionPartII §16(a), (b) | filed ids | VFR-II has no design yet; its design may renumber them |

**Corrections and simplifications found in triage.**

- In filed §4(a) the family "x ∈ X₀" is normal only for an internal X₀ ⊆ X. The witness 1 − 1_(X₀)
  must be internal, and the Check of filed §4 shows that an external X₀ fails.
- In filed §4, ℵ₁-saturation already implies properness. The standard internal sets
  {N ∈ *ℕ : N ≥ e(m)}, m ∈ ℕ, have the finite intersection property, and a common element lies
  outside e(ℕ). The hypothesis "proper" can be kept as filed, with this recorded as a remark.
- Several clauses of filed §3 are supplier statements, and the design should cite them, not prove
  them again:
  - §3(c) is ValuationsOfOrderedFields §2.3(d): x ≺_g y iff y ≠ 0 and x/y ∈ m_g, with m_g the
    elements e for which e ≺_g 1.
  - The max clause of §3(a), and §3(b), (f) and the first claim of (e), follow from the convexity of
    the ideal m_g (ValuationsOfOrderedFields §§2.1(b), 2.3(a), (d)) and from the laws of
    HyperfiniteLengthCategoriesPartII 1.1(b).
  - New in §3 are the min clause of (a), clause (d), the second claim of (e), and (g).
- Two clauses of Layer 1 have their key step in ValuationsOfOrderedFields:
  - The countable bound of filed §1(f) is the interpolation clause of ValuationsOfOrderedFields
    §4.2(a), applied to a_n = max(0, c_0, …, c_n) and b_n = 2^(−n).
  - The bound k of filed §2(a) is ValuationsOfOrderedFields §4.2(c), applied to the growth classes
    [2] < [1/x]: a class [k] strictly between them is exactly an infinite k with x ≺_k 1.
  - These are citations. What Part II adds is the filter, its intersection properties, and the
    passage to every q with 0 < q ≤ k.

## Final targets

Section numbers are the filed ones. The design may renumber them in its k.n form; if it does, it
should keep a table like the one above.

**Headline theorems (as filed).**

1. *Overspill along slow scales in a saturated nonstandard extension* (filed §4(b)).
   - Setting: 𝔐 is a proper ℵ₁-saturated nonstandard extension of a standard universe (Part I
     1.14), and *ℝ its ordered field.
   - A family (p_x)_(x∈X) of properties of q ∈ *ℝ, over an internal X, is *normal* if some internal
     e : X → *ℝ has p_x(q) ⟺ e(x) ≺_q 1 for all x ∈ X and all q ∈ *ℝ.
   - Claim: if (p_x) is normal and p_x(2) holds for every x, then there is an infinite C > 0 such
     that p_x(q) holds for all x ∈ X and all infinite q with 0 < q ≤ C.
   - For a single x, three conditions are equivalent: p_x(2); p_x(q) at all sufficiently slow
     infinite q; p_x(q) for some q.
   - Case of Part I: the ultrapower along a countably incomplete ultrafilter (Part I §5.15(d)).
2. *Overspill for legal tests* (filed §5(d)).
   - Setting: the universe of HyperfiniteLengthCategories, with ℝˢ its field.
   - A *test* is a map p from ℝˢ to propositions. Tests carry the space in which a family
     (f_i)_(i∈I) over a probe is a plot iff some internal e : I → ℝˢ has, for q = 2 and for all
     sufficiently slow infinite q, f_i(q) ⟺ e_i ≺_q 1 for every i ∈ I.
   - Claim: if p is a legal test and p(2) holds, then p(q) holds at all sufficiently slow infinite
     scales q of ℝˢ.
   - Filed §5(e) characterises legality: p is legal iff p(q) ⟺ p(2) at all sufficiently slow
     infinite q.
3. *Intersection of continuum many conditions* (filed §7(b)).
   - Setting: the same universe.
   - Claim: let P(q, t) be any property of q ∈ ℝˢ and t ∈ T, with #T ≤ 𝔠. If, for each t, P(q, t)
     holds at all sufficiently slow infinite scales q, then at all sufficiently slow infinite q,
     P(q, t) holds for every t.
   - It rests on filed §7(a): every family of infinitesimals of ℝˢ indexed by the maps ℕ → ℕ has an
     infinitesimal upper bound. That clause takes the saturation of VerticalFluxReductionPartII
     §16(b) as an input; §16(b) has status T2 there.

**Further final targets (as filed).**

4. Filed §1(a)–(d): Slow(K) and Swell(K) are filters on every ordered field K.
   - ∅ ∉ Slow(K) ⟺ ∅ ∉ Swell(K) ⟺ K is nonarchimedean.
   - The criterion by an infinite bound C > 0.
   - The eventual facts: q > 0, 1 ≺ q, and q ≤ C for each given infinite C > 0.
5. Filed §1(e)–(g): intersections.
   - For every set T, three conditions are equivalent: (i) every T-family of infinitesimals has an
     infinitesimal upper bound; (ii) T-indexed intersections stay in Slow(K); (iii) the same for
     Swell(K).
   - Under (S) they hold for countable T, and Slow(K), Swell(K) are proper `CountableInterFilter`s.
   - In a λ-saturated nonstandard extension (λ uncountable) they hold for #T < λ.
   - Along a countably incomplete κ⁺-good ultrafilter they hold for #T ≤ κ (Part I §4.8(a)).
   - They fail for #T = 𝔠 along every nonprincipal ultrafilter on ℕ.
6. Filed §2(a)–(e): growth, for K with (S).
   - An infinitesimal x has x ≺_q 1 for all 0 < q ≤ k, for some infinite k.
   - An infinite y has 1 ≺_q y at all sufficiently slow infinite q.
   - x is infinitesimal ⟺ x ≺_q 1 at all sufficiently slow infinite q ⟺ x ≺_q 1 for some q.
   - Countably many such conditions hold together.
   - In ℝˢ, every scale G > ⊥ has ⊥ < of(q) < G at all sufficiently slow infinite q.
7. Filed §3(d), the second claim of (e), and (g).
   - Statement: for d : X → K internal (K = *ℝ of a nonstandard extension, or ℝˢ),
     ∀j d(j) ≺_q 1 ⟺ peak(d) ≺_q 1.
   - Statement: ∃j d(j) ≺_q 1 ⟺ valley(d) ≺_q 1, when X is hyperfinite or some ε > 0 has ε ≺_q 1.
8. Filed §4(a), (c): the closure rules of normal families, and the failure of normality under
   negation. In (a), X₀ is internal; see Scope.
9. Filed §5(a)–(c), (e) and §6(a)–(g): the space of tests and witnesses on testable types; the
   closure rules for propositions, ∧, ∨, quantifiers over testable internal types and over proofs,
   flakes, val on R_G for G > ⊥, and the comparisons; and the consequence for formulas built from
   them (filed §6(g)), with the Check that negation is not legal.
10. Filed §7(a), (c)–(f).
    - The infinitesimal bound for ℕ^ℕ-indexed families (a).
    - Internal size at most the continuum, with its closure (c).
    - Pairs (d).
    - Reduction to the shelf grid (e).
    - Uniform overspill over an A of internal size at most 𝔠, for a legal map A → tests (f).

**General forms (new final targets, beside the filed ones, which stay final targets as filed).**

- **G1.** Filed §5(c)–(e) hold for every countably directed stage system with a horizon H
  (HyperfiniteLengthCategories 0.14, 3.8(b), 4.13), with ℝˢ its standard internal type of ℝ. The
  collection's universe is the case HyperfiniteLengthCategories 4.15(a). The full ultrapower along
  a countably incomplete ultrafilter is the case 4.15(b), where G1 should be compared with headline
  1.
  - The routes use only these hypotheses: retracts onto probes (3.8(d)), legality on testable
    types (4.10), the closure rules (4.11) and countable saturation (4.13(e)).
  - (S) for ℝˢ follows from 4.13(e) as in the route of HyperfiniteLengthCategoriesPartII 1.4(c);
    at this generality it is written here.
  - The flake rules of §6(d)–(e), which use the residue fields of HyperfiniteLengthCategoriesPartII
    Layer 2, stay at that roadmap's generality (the collection's universe).
- **G2.** Filed §2(e) for every ordered field K with (S) and every H′ ∈ K with 1 ≺ H′, with the
  scales below H′ of HyperfiniteLengthCategoriesPartII 1.2(f).
  - Claim: for every scale G > ⊥ below H′, at all sufficiently slow infinite q, 1 ≺_q v(G), so
    q lies below H′ and ⊥ < of(q) < G.
  - The filed clause is the case K = ℝˢ, H′ = H.
- **G3.** Filed §1(g) for *K, where K ∈ 𝒮 is any ordered field of the standard universe, not only
  ℝ. The route uses only the internal definition principle (Part I §5.15(a)) and λ-saturation.
  - Filed §3(g) and §4 stay at *ℝ, since peak and valley need least upper bounds of bounded
    internal sets (Part I §2.3(d)), which transfer from the completeness of ℝ.

## Suppliers

All are earlier in the merge order, or must be placed before this roadmap.

- **NonstandardExtensionsAndTransfer** (Part I; open PR #8484; merge order 528):
  - Conventions: countable incompleteness; nonprincipal ultrafilters on ℕ are countably
    incomplete.
  - §1.2(d): infinite elements of *ℕ.
  - 1.14 with (b): nonstandard extensions, proper and λ-saturated; an infinite element.
  - §2.3(b): the internal definition principle.
  - §2.3(d): least elements, and least upper bounds of bounded internal subsets of *ℝ.
  - §3.4(a), (d): overspill; infinitesimal prolongation.
  - §3.5(d): extrema on hyperfinite sets.
  - §4.7(a), (c): countable saturation; polynomial sign conditions.
  - §4.8(a), (b): κ⁺-good gives κ⁺-saturated; along an ultrafilter on ℕ, not 𝔠⁺-saturated.
  - §4.9(d): an infinite lower bound for countably many infinite elements.
  - §5.15(a), (b), (d): which clauses hold in every nonstandard extension, in every proper one, and
    in the ultrapower.
- **ValuationsOfOrderedFields** (open PR #8690; merge order 526):
  - §2.1(b) and §2.3(a), (d): the ring P_g at a scale with its convex maximal ideal m_g; the four
    comparison relations as divisibility and membership in m_g.
  - §4.1: growth classes.
  - §4.2(a): property (S); its interpolation between an increasing and a decreasing sequence
    (the key step of filed §1(f)).
  - §4.2(b): ultrapowers along countably incomplete ultrafilters have (S).
  - §4.2(c): density of growth classes (the key step of filed §2(a)).
  - All are cited; no addition is asked.
- **HyperfiniteLengthCategories** (accepted board design; merge order 529; not yet on main or in an
  open PR, so the design cites it in the bare form):
  - §1.1(a): letters. §1.2: fresh coordinates. §1.3(c): horizonCount and rootCount.
  - 2.4–2.5: internal types, transfer and ★.
  - §3.6(a), (c): pairs; internal cardinality and [n].
  - 3.7: hyper arithmetic.
  - §3.8(b)–(d): testable types, probes, closure under products and dependent pairs, retracts onto
    probes.
  - §4.9(a), (d): spaces, plots, and the calculus of legal functions.
  - §4.10(a)–(c): plots on internal types are internal; legal maps on testable types are internal.
  - §4.11(a)–(c): ★ preserves plots; logic and definitions by cases; data.
  - §4.12(b): quantifiers over testable types, the model for filed §6(c).
  - §4.13(b)–(e): [H] testable; overspill on ℕˢ; countable saturation.
  - 4.15: the collection's universe and the full ultrapower as instances.
- **HyperfiniteLengthCategoriesPartII** (accepted board design; merge order 527; bare form):
  - §1.1(a), (b): the relations and their laws.
  - §1.2(b)–(d), (f): the horizon, scales, of, v, moderate and tiny elements; the general form.
  - §1.4(c): (S) for ℝˢ.
  - §2.6(a), (b): R_G, val, res.
  - §2.7(a), (b): the law of R_G; lifts.
  - §5.14(b)–(d): Q_i, the horizon, Slack_i, Cloud_i.
- **VerticalFluxReductionPartII** (triaged; its design job #43228 is open; not in the merge order):
  - Filed §16(a): tinyHorizon; std n ≤ Cloud_2 ⇒ ≤ tinyHorizon; the shelf grid [horizonN] ×ᵢ
    [horizonN], with internal maps f_k (k : ℕ → ℕ) onto the internal letters.
  - Filed §16(b): saturation for internal predicates indexed by the maps ℕ → ℕ, on internally
    finite types of internal cardinality at most tinyHorizon (status T2).
  - Used only in Layer 3 (filed §7(a), (b), (e), (f)).
- **RestrictionSpacesOfStations** (open PR #9131; merge order 624): 1.6, stamps and slots (filed
  §7(c)).
- **Mathlib**, at the pin:
  - `Filter`, `Filter.map`, `Filter.NeBot`.
  - `CountableInterFilter` (`Mathlib/Order/Filter/CountableInter.lean`), with its instance for
    `Filter.map` in the same file.
  - `Cardinal.mk_real` (`Mathlib/Analysis/Real/Cardinality.lean`).
  - `Cardinal.mk_set_nat`, `Cardinal.continuum_mul_self`, `Cardinal.aleph0_power_aleph0`,
    `Cardinal.continuum_power_aleph0` (`Mathlib/SetTheory/Cardinal/Continuum.lean`).
  - `ArchimedeanClass.mk`, for infinitesimal and infinite elements as in Part I's Conventions.
  - `Filter.Germ` with its ordered field instances, for the ultrapower.
- **Tau Ceti**: nothing on slow scales, property (S) or overspill along scales; no declaration is
  used.
- **Additions asked of suppliers**: none. The filed text asks no supplier for a statement, and the
  search found every cited statement where it stands (see the report).

## Consumers

- **Direct consumers.** The planned roadmaps that restate the collection's files which apply this
  part (filed §8):
  - under `lean/OAI/NumberTheory/RankCircuits`: Torque/Biscuit (Batter, Choreo), Assembly (Dance,
    Tack, Quoin), Echo/Saturate and Por/Recur;
  - EllipticRank/Down/Badge.
  - None of them is filed yet: no board package and no open PR names these files.
- **End goals.** Through them, the programme's ZerosOfEllipticLFunctions (open PR #7622) and
  RankAndOrderOfVanishing (board), which state their results given named inputs. The filed text
  says that the proofs on Tate–Shafarevich groups do not import this part.
- **Part I** lists HyperfiniteLengthCategories, SimultaneousNearMinimizers and
  VerticalFluxReductionPartII as its consumers. This part is a further consumer, not a supplier, of
  all three.

## Sources

- **OAI26lib** (key shared with Part I): the formal library of the public repository openai/math
  at commit 25d68c0, folder `lean/`, Apache-2.0; machine-written, not refereed, consulted as text;
  author page; recorded in `sources.toml`. Files restated, cited by file and declaration:
  - `RankCircuits/NSA/Slow.lean`: Slow, Swell, eventually_slow_iff, the NeBot and
    CountableInterFilter instances, upper_seq_tiny, slow_pos, slow_tiny, slow_ge, via_slow,
    via_swell, swell_pos, swell_inf, swell_le, swell_tiny, swell_lt, slow_tiny', slow_lt.
  - `RankCircuits/NSA/Whisk/Test.lean`: check, Approximates, space and its law, witness, overspill,
    const, both, either, all, some.
  - `RankCircuits/NSA/Whisk/Formula.lean`: Flake, fspace, through, le, much, big, neg.
  - `EllipticRank/Down/Swell.lean`: swell_many, Common and its instances, swPair, swIntro.
  - The filed line numbers are file lines and agree with these declarations. The §8 files are
    located only.
- **The manuscript** *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (OpenAI, preprint, December 19, 2026 edition, same repository): named in the preamble
  only; no statement depends on it, and it is not recorded.
- **No book or paper** is needed. The routes are elementary (ordered fields, filters, cardinal
  arithmetic) and cite Part I for nonstandard analysis. Part I's GN and DGL stay Part I's sources.
- **Nothing is missing.** No text is requested.

## Risks

1. **The VerticalFluxReductionPartII dependency.**
   - Layer 3 (filed §7(a) second claim, (b), (e), (f)) needs VFR-II §16(a)–(b). VFR-II is only a
     triaged target, with no design and no place in the merge order.
   - This puts the whole roadmap after VFR-II, and so after VFR-II's own suppliers
     (SimultaneousNearMinimizers, GlobalAndLocalRegisters, HyperfiniteLengthCategoriesPartIII and
     others).
   - VFR-II's design may renumber §16, and its §16(b) is T2.
   - Layers 1–2 do not depend on VFR-II. The design should cite §16 by its filed ids, in the bare
     form, and recheck at package time.
2. **Board-only suppliers.** HyperfiniteLengthCategories and its Part II are accepted board designs,
   on neither main nor an open PR. Their citations must use the bare form (`Name 4.13`) in every
   *Needs* line and Dependencies paragraph until they open PRs. Part I, ValuationsOfOrderedFields
   and RestrictionSpacesOfStations have open PRs and take signed citations.
3. **Statements over formulas.** Filed §6(g) and the "built from comparisons" phrasing of §4(a) are
   statements over a syntax of formulas. `Suggested.lean` cannot state them as one theorem without
   an inductive type of formulas, which would be data.
   - The design should state the closure rules (§4(a), §6(a)–(f)) as the theorems.
   - It should give (g) as their consequence in prose, or define a small formula type with a body.
4. **What `Suggested.lean` can state.** The collection's universe is built by
   HyperfiniteLengthCategories, a roadmap and not a Tau Ceti module, so `Suggested.lean` cannot
   import it.
   - The headlines that `Suggested.lean` states should be the general ones: §§1–3 for an ordered
     field, and §4(b) for the ultrapower `Filter.Germ` along a countably incomplete ultrafilter,
     with internal sets as germs of sets, as in Part I's formal conventions.
   - The universe statements (§§5–7) stay in the README, unless the design defines a minimal
     interface with bodies.
5. **Unrefereed source.** The formal library is machine-written. Every route is this roadmap's and
   was checked by hand at triage: §1(e)–(g), §2(a), §3(c)–(e), (g), §4(a)–(c), the Relation and
   Checks of §4, §5(e), §7(a), (b), (e). One defect was found, the missing internality of X₀ in
   §4(a).
6. **Cycle watch.** No supplier cites this part. A cycle would appear if a later roadmap restating
   the filed §8 files became a supplier of VFR-II, SimultaneousNearMinimizers or
   HyperfiniteLengthCategories. The design should check the merge order when it places this
   roadmap.
