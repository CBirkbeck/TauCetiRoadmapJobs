# Design report: DESIGN-HyperfiniteLengthCategoriesPartIV

Deliverables: `packages/HyperfiniteLengthCategoriesPartIV/design/README.md` (688 lines),
`packages/HyperfiniteLengthCategoriesPartIV/design/plan.json` (4 layers, 14 targets, 42 tests,
2 gaps) and `packages/HyperfiniteLengthCategoriesPartIV/sources.toml` (two keys added: Cor18,
Gra11).

## What the design covers

The roadmap is Part IV of the HyperfiniteLengthCategories family, a Part II roadmap on the base
HyperfiniteLengthCategories (`parent` in plan.json). It states the flag calculus of one object V of
a length category at a scale G, in the collection's form: flags are legal decreasing maps
ℝˢ → Sub V constant between the points of a grain, with lengths, integrals and distances in R_G.

- **Numbering.** Filed §N is section k.N, with every clause letter kept: §§1–4 → 1.1–1.4,
  §§5–7 → 2.5–2.7, §§8–11 → 3.8–3.11, §§12–13 → 4.12–4.13. The Conventions table states the map.
  Two units are new: 3.14 (the filed addition to ContinuousRankLatticesAndFiltrationsPartIII, an
  own section because that roadmap is an open pull request) and 4.13(e) (triage's G1, §13(c) over
  every testable index type).
- **Layers** (the filed four, each named by its mathematics; the order is forced: 1.2 needs grains,
  1.3–1.4 build flags from flags, Layer 2 needs boxes, 3.8 computes the lifts of Layer 2, 3.9 needs
  3.8 and 1.4, 3.10–3.11 are proved in a joint frame, Layer 4 needs the bounds of 3.10–3.11):
  1. flags, their lattice and the cone operations (1.1–1.4);
  2. layer integrals (2.5–2.7);
  3. frames and the cone (3.8–3.11, 3.14);
  4. charts and points (4.12–4.13).
- **Supplier addition.** The filed §10 addition, the Lovász extension along chains of a lattice,
  is planned at the end of MatroidOptimization Layer 4 as §4.7 (MatroidOptimization is on main and
  Layer 4 ends at §4.6). Its full text is in "Exact supplier contracts", with the clause triage
  added (X + Y does not depend on the jump sets), a route, Checks and Needs.
- **Family suppliers.** Parts I–III have only triaged targets on the board (no design, no
  package, no pull request, not in ORDER.txt). They are cited at the ids k.N their filed layer
  structure gives (Part I §§5, 6–8, 9–12 → 2.5, 3.6–3.8, 4.9–4.12; Part II §§1–2, 6–7, 8–9, 10–13 →
  1.1–1.2, 2.6–2.7, 3.8–3.9, 4.10–4.13; Part III §§1–2, 4, 8, 9–14, 16 → 1.1–1.2, 2.4, 2.8,
  3.9–3.14, 4.16), the collection's convention for these families. On the *Needs:* lines and in
  the Dependencies paragraphs they are written without the section sign, one id per item; the
  Conventions bullet "The family" states the form. `depgraph.supplier_edges` (worker python, on
  the README) keeps all three: HyperfiniteLengthCategories 13 lines, PartII 13, PartIII 14.
- **Lean.** No `Suggested.lean` at the design stage. Conventions ("Formal statements") plans the
  acceptance test: 3.14's frame identities and integral identities against the pinned Mathlib;
  the headlines of Layers 1–4 need the carriers of Parts I–III, which the pinned Mathlib and
  Tau Ceti do not contain, and the docstring names them (precedents: the SFP III and PL-VI
  packages). The README backticks only Mathlib and Tau Ceti names; the library's names are in
  plain type.

## Suppliers checked at their texts

- **MatroidOptimization** (main): §4.2 (lovaszExtension, values at indicators, homogeneity,
  constants), §4.4 (convexOn_lovaszExtension_iff), Layer 4 ends at §4.6, "Throughout this layer
  α is a finite type and f : Finset α → ℝ" (so §4.7 states its own setting).
- **GraphConnectivityAndFlows** (main) §4.1: submodularity is `TauCeti.IsSubmodular`.
- **Tau Ceti** at the pin: `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean,
  `∀ a b, f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`, `[Add K] [LE K] [Lattice L]`).
- **ContinuousRankLatticesAndFiltrations** at the head of #6941 (6bd1b31): §2.1 (staircase), §2.2
  (meets of joins of two chains: homomorphism from finitely generated upper sets, distributive
  image; modular L with ⊥, decreasing maps on linear orders), §§3.2, 3.3, 7.1, 7.2, the opening of
  Layer 8, §§8.1–8.3 (read for the comparisons).
- **ContinuousRankLatticesAndFiltrationsPartIII** at the head of #7443 (941929c): §2.1(a)–(h)
  (isotone valuation, real-valued), Layer 3 = §§3.1–3.3, real-valued Conventions.
- **ContinuousRankLatticesAndFiltrationsPartIV** (open pull request): §§4.2, 5.1 (comparisons, as triage read
  them; not cited on any Needs line).
- **Mathlib at the pin** (9a422c5): `IsModularLattice` (Order/ModularLattice.lean:90),
  `sup_inf_assoc_of_le` (:163), `Finset.max'` (Data/Finset/Max.lean:134, `min'` by `to_dual`),
  `Finset.card_image_le` (Data/Finset/Card.lean:233), `Int.floor_le`
  (Algebra/Order/Floor/Defs.lean:307), `Int.lt_floor_add_one` (Algebra/Order/Floor/Ring.lean:128),
  `Finset.sum_range_sub` (additive form of `Finset.prod_range_div`,
  Algebra/BigOperators/Group/Finset/Basic.lean:934). Mathlib's `Flag` is a maximal chain (not
  used). No Lovász or Choquet extension (grep).
- **Family texts** (board, data): the filed texts of Parts I–III were read for every cited
  section and clause letter; Part III §9(c) gives dim ≥ 0, dim ⊥ = 0, strict increase and
  modularity; Part II §1 gives the growth relations used in 2.5(f).
- **OAI26lib**: every Flags file the sections name was read at 25d68c0 (cached extractions);
  declaration names were listed from the files. Flags/Code.lean, which the service refuses as a
  raw file, was read through its GitHub page at the same commit (fetched without the manifest, no
  new key): Code, marks, le_iff, eq_iff, within_iff, box_iff, Ordered, lift_eq, lift_defect,
  Ordered.lift, lift_add, tr agree with filed §8(c)–(e). Lean checks: boxCuts is
  `if b < t then ⊥ else if t ≤ a then ⊤ else f (X.cut t)` (the case order of 1.3(b)); cross is 0
  for illegal h; Chart has fields carrier, unit, pos, bounded (g-moderate (dim/unit).val), le
  (g ≤ G); Point is `{s // ∃ X, X.Fits g ∧ lower V X = s}` with lower = {Z | Tiny (Z.over X)}.

## Ownership and overlaps

- `roadmaps overlaps HyperfiniteLengthCategoriesPartIV`: "No roadmap HyperfiniteLengthCategoriesPartIV
  on main or in an open roadmap pull request" (new roadmap; nothing to compare at heads).
- `roadmaps grep -i --readme-only` over main and the open heads: "Lovász" (only MatroidOptimization
  §§4.1–4.6 and MatroidHodgeTheory's citation of it state the extension; no extension along chains
  of a general lattice), "Harder–Narasimhan" (ArithmeticKTheory, AutomorphicLFunctionsAndLocalFactors:
  slopes of bundles, not filtrations of a modular lattice), "Dedekind" / "generate a distributive"
  (no two-chain theorem), "Choquet" (Choquet's lemma only), "modular lattice of finite length",
  "two chains", "flag cone" (matroid flag cones). Triage's searches ("length categor", "integrated
  leakage", "joint frame", "grain", "step map", "finite-step filtration") were not repeated beyond
  these; their result stands: no other owner of the flag calculus at a scale.
- The CRLF family is the real-valued counterpart; its sections stay comparisons (triage C5), and
  only CRLF I §2.2 (for 3.14(ii)) and CRLF III §2.1 (filed citation, 2.7) are on Needs lines.
- Ownership against open pull requests was checked through the tools above (index of
  2026-12-25T01:30Z). No declaration name in the README is a fully qualified name from another
  roadmap.

## Adversarial mathematics pass

Witness script: a Python script in the job's scratch directory (exact rationals; standard case
R_G = ℚ, res = id; lattices: subspaces of 𝔽₂² and 𝔽₂³ with dim, the pentagon N5), 32 checks, all
passing. Hand computations are marked "hand".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) lo, hi, ceil | s = {x}; s = {0, 1}, t = 1/2 | lo = hi = x, ceil_s t = x (t ≤ x); ceil_{0,1}(1/2) = 1, ceil(1) = 1 | holds | none |
| 1.1(b) image cardinality | constant f = 5 on [3] | card{5} = 1 ≤ 3 | holds for every f (packing, C7) | wording of C7 carried |
| 1.1(b) s + r | s = {0, 1}, r = {0, 1} | s + r = {0, 1, 2}, card 3 ≤ 4 | holds | none |
| 1.2 grained ⇒ left-continuous | 1_u on {0, 1} (hand) | cuts ⊤ at 0, u at 1/2 and 1, ⊥ at 3/2 | holds | witness in Conventions |
| 1.2(a) box | s = {2, 5}; s = {−3, 1} | box 5; box 3; hi s = 1 fails (X_(−2) = X_1 ≠ ⊤) | holds | Check added |
| 1.2(c) within iff const bounds | a > b with ⊤ ≠ ⊥ (hand) | both sides false (overlap (b, a] forces ⊤ = ⊥) | holds both directions | none |
| 1.2 trivial lattice | ⊤ = ⊥ | one flag | holds | Check |
| 1.3(a) modular lattice of flags | levelwise in V3 (script 2.7(a) uses ⊓, ⊔) | tr(X⊓Y)+tr(X⊔Y) = tr X + tr Y on 100 triples | holds | none |
| 1.3(b) box map, a > b | case order of boxCuts | box(X, f, 2, 1) = const_1 (⊥ first); other order const_2 | holds as Lean | statement makes the order explicit; Check |
| 1.3(c) indicators | two lines of 𝔽₂² | 1_u ⊓ 1_w = 0, 1_u ⊔ 1_w = const_1, incomparable | holds | Check |
| 1.4(b) combine characterisation | + on 200 random pairs of flags in V3, all c ∈ Sub V3 | criterion agrees at every test point | holds | none |
| 1.4 non-associativity | three lines of 𝔽₂² | 1_u + 1_v = const_1; cuts on (1, 2]: w vs u | not associative, none stated | Check |
| 1.4(d) scale a ≤ 0 | scale(X, −1) on random X | = 0 | holds | Check and Conventions witness |
| 1.4(d) shift formula | shift(X, 5/2) | cut at t = X_(t−5/2) at all test points | holds | none |
| 1.4(d) clamp | clamp(1_u, 1/2, 2) (hand) | ⊤ to 1/2, u on (1/2, 1], ⊥ after; grain {1/2, 1} | holds | Check |
| 1.4(d) clamped grain | general proof (hand) | for t ≤ a all clamped points ≥ t; for a < t ≤ min(b, hi s), min(ceil_s t, b) ≥ t | holds | route sentence added |
| 1.4(d) d₁ bracket within | X within [a, b], Y within [c, d] | boxes add: b + b′ | holds | none |
| 1.4(e) moves | lattice iso u (hand) | images preserve ⊓, ⊔; + by the characterisation | holds | none |
| 2.5(a) mesh measure | 5 cases incl. a > b and no points | (−7/10, 11/10], e = 3/10: mass 9/5, mean 3/20 (|3/20 − 1/5| = 1/20); (2, −1]: mass 0; (0, 1/10], e = 1/3: mass 0 ≤ e from 1/10; (−5/3, 22/7], e = 2/5: mass 24/5 vs 101/21, mean 3/5 vs 31/42 | all bounds hold | Checks |
| 2.5(e) stair sign | stair(−2, y) (hand) | −y on (−2, 0], integral −2y = res(−2)y | holds | Check |
| 2.5(e) pulse a ≥ b | pulse(1, 0, y) | 0, not −y | max(·, 0) needed | Check |
| 2.5(f) levelwise comparison | s = 2, c infinite moderate, d = 1/√(res c) (hand) | levelwise ≤ₐ_2 holds on all t, but ∫F = √(res c) infinite; hypothesis fails on (c, 2c] | the moderate-level clause is needed | non-example Check |
| 2.5(f) route | d ≺_s 1, B = d^(−1/2) (hand) | B·d = d^(1/2) ≺_s 1; ∫K = 2 res(c) d ≤ 2Bd | route valid | none |
| 2.6(a) cross on [a, b] | 100 random pairs, h(x, y) = 2 dim x + dim(x⊓y)² − 5 | both sides equal | holds | none |
| 2.6(b) constants | const_(−1) (hand) | density h(⊥) − h(⊤) on (−1, 0]; lift = −(h(⊤) − h(⊥)) | holds | Check |
| 2.6(c) exchange | 40 pairs, h = dim(x⊓y)² + dim x − 2 dim y | equal | holds | none |
| 2.6 indicator | h = dim² − 3dim + 7, u of dim 2 in V3 | lift(1_u, h) = h(u) − h(⊥) = 5 − 7 = −2 | holds | Check |
| 2.7(a) valuation, over, triangle | 100 random triples in V3 | identities and inequalities hold | holds | none |
| 2.7(a) tr const_(−1) | V3 | −3 = −dim V | holds | Check, Conventions witness |
| 2.7(a) over direction | 1_u, 0 | over(1_u, 0) = dim u, over(0, 1_u) = 0 | holds | Conventions witness |
| 2.7(b) first two inequalities | all 16⁴ quadruples of Sub 𝔽₂³ | no violation | holds | none |
| 2.7(b) strictness | x = y = ℓ₁, z = ℓ₂, w = ℓ₃ (hand) | 1 < 0 + 2 | inequality, not identity | Check |
| 2.7(b) maps | composite, sum (hand) | via D(g a, g b) ≤ D(a, b), (f + g)(x) ≤ f x ⊔ g x | holds | none |
| 2.7(d) Lipschitz with k < 0 | (hand) | hypothesis forces Sub V trivial; both sides 0 | no hypothesis on k needed | none |
| 2.7(d) within bounds | X, Z within [0, 1], f = id, V3 (hand) | leak ≤ rank f = 3 | holds | none |
| 3.8 frame axioms | one atom; high = ⊤ variant (hand) | one atom frame, mass dim V; high = ⊤: post ⊓ high = ⊤ ≠ ⊥, every a marked by false | both identities needed | Checks |
| 3.8(a) Σ mass, telescoping | joint frames of 150 random pairs in V3, random φ | Σ mass = 3; Σ step_φ = φ(⊤) − φ(⊥) | holds | none |
| 3.8(e) defect formula | 150 pairs, random φ; two lines, φ = −dim² | lift + lift(defect) = Σ x·step; two lines: steps 0, −1, −3, 0; Σ y·step = −3, lift(1_v) = −1, lift(1_v, defect) = −2 | holds; defect needed for unordered codes | Check |
| 3.8(e) tr | 150 pairs | tr X = Σ x·mass | holds | none |
| 3.9 frame identities, codes, x + y ordered | 150 random pairs in V3 | all hold | holds | none |
| 3.9 two lines | 1_u, 1_v (script) | masses 0, 1, 1, 0; tr 1 = dim u; pair 0; d₁ 2 | holds | Check |
| 3.9 total order needed | no tie-break (hand) | Σ steps = φ(u) + φ(v) − 2φ(⊥) ≠ φ(⊤) − φ(⊥) for φ = [· = ⊤] | tie-break needed | Check |
| 3.9 modularity needed | N5, X = 1_b, Y: 1, c, a at 0, 1, 2 (script search: 15 failing pairs) | p = (1, 0): lo b, high c, pre a, post 1; post ⊓ high = c ≠ a | modular law needed | Check |
| 3.10(b) superadditivity | h = dim² on 150 pairs; h = −dim² on two lines | holds; −dim²: −2 > −4 | supermodularity needed | non-example Check |
| 3.10(b) modular h | h = dim | equality (tr additive) | holds | Check |
| 3.10(c) pair symmetric, superadditive | 150 pairs; random Z | pair(X, Y) = pair(Y, X); pair(X, Z) + pair(Y, Z) ≤ pair(X + Y, Z) | holds | none |
| 3.10(c) indicators | two lines of 𝔽₂² | pair(1_u, 1_w) = 0 = dim(u ⊓ w) | holds | Check |
| 3.10(c) constants | a = b = −1 (hand) | pair = dim V, tr const_(−1) = −dim V | holds | Check |
| 3.10(c) box bounds | Z with box b (hand) | slopes between const_(−b) and const_b give ±res(b)(dim v − dim u) | holds | none |
| 3.10(d) frame formulas | 150 pairs | over = Σ max(x − y, 0)·mass; d₁ = Σ |x − y|·mass | holds | none |
| 3.11(a) cone identities | 60 random pairs in V3 | + commutative, 0 + X = X, X + const_(3/2) = shift, scale distributes, seg symmetric, seg(X, X, t) = X | holds | none |
| 3.11(c) bracket bound | 200 random brackets with a = 1/2; const_0 vs const_(1/2) | d₁ ≤ 3/2; equality at the constants (= (1/2)·3); naive bound 3 not attained | holds, bound sharp | Check |
| 3.11(c) pair bound | const_c, const_c (hand) | res(c)²·dim V | sharp | Check |
| 3.11(d) feed | zero map (hand) | feed(X, 0, Y) = Y, leak_0 = 0 | holds | Check |
| 3.11(d) clamp with a > b | both clamps = const_b (hand) | leak = 0 ≤ anything | holds | none |
| 3.14(i) | N5 witness | fails without modularity | modular hypothesis needed | Check |
| 3.14(ii) consequence | chains 1 > c > a > 0, 1 > b > 0 of N5 (hand) | generate N5, not distributive | modular hypothesis needed | Check |
| 3.14(iv) defect identity | two lines, φ = −dim² | −4 − (−1) − (−1) = −2 = 0 + (−2) | holds | Check |
| 3.14(iv) pairing, d₁ | two lines | Σ a b m = 0, Σ |a − b| m = 2 | holds | Check |
| A2 (MatroidOptimization §4.7) | N5 (not modular): 300 random h (132 supermodular), 20 pairs of step maps each | supermodular ⇒ superadditive; non-supermodular fails at 1_x + 1_y | iff holds without modular law | Checks in the addition |
| A2 identity | N5, h = (0, 1, 3, 2, 7) on (0, a, c, b, 1), x = c, y = b | difference 2 = h(0) + h(1) − h(c) − h(b); with h(1) = 4: −1 | holds | Check |
| A2 added clause | 200 random enlargements of the jump set in N5 | X + Y unchanged | holds | clause carried (triage) |
| A2 reduction | f on {1, 2} of MatroidOptimization §4.2, Checks (hand) | Λ_f(X_w) = |w 1 − w 2| | agrees | Check |
| 4.12 chart of the scale | g = G, u = 1 (hand) | read x = res_G(val x) = x | holds | Check |
| 4.12 coarser chart | g < G, u = 1, x = res(1/v(G)) (hand) | x ≠ 0 (1/v(G) moderate, not tiny); val x g-tiny; read x = 0 | identification at g | Check |
| 4.12(c) chart-small | |pair| ≤ res(b)² dim V / u (hand) | val(res b) − b G-tiny ⇒ g-tiny; product of g-moderates | holds | none |
| 4.13 points down-closed | Z ≤ X, e.g. const_(−M) with M not g-moderate (hand) | over(Z, X) = 0, so Z ∈ ⟨X⟩ | points are not classes; a d₁ definition gives a trivial order | Check |
| 4.13 tiny shifts | const_0, const_ε, ε G-tiny | d₁ = |res ε| dim V = 0 | same point | Check |
| 4.13(b) box clause | 1_u, box 1 | constant(−1) ≤ ⟨1_u⟩ ≤ constant(1) | holds | Check |
| 4.13(c) outline | against boundedPoint (triage read it); mesh point with res c(t) = res(b_i + 1) | c(t_i) ≤ b_i + 2; distance ≤ res(b_i + 1)/res v(G), g-tiny | T2 kept | none |
| 4.13(e) (G1) | J = I (probe), retract (hand) | p_j = p_(ρ(σ j)) bounded by the probe's a | holds given (c) | new clause |
| Context: dim ⊥ = 0 | Part III §9(c) | used in tr const_a = res(a) dim V and Σ mass = dim V | in scope (Standing data) | Conventions states it |
| Division and junk | scale t/a (a > 0 only), rel = x/u (u > 0), B = d^(−1/2) (d > 0), ceil_s x only for x ≤ hi s, back_s = hi s + 1 if none (cut ⊥) | every denominator nonzero; junk values give ⊥ consistently | holds | none |

No statement needed a new hypothesis. The changes are the Checks listed, the explicit case order
of box maps and clamps (1.3(b), 1.4(d)), and the route sentence for the clamped grain.

## Notions moved down from later roadmaps

None. No Needs line cites a roadmap later in the merge order; Parts V and VI and the consumers are
named in prose only (triage C4).

## Proposed Part IIs

None. The flag calculus continues in HyperfiniteLengthCategoriesPartV and PartVI, which are filed
targets.

## Gaps

Two `gaps` entries in plan.json, both filed additions:

1. `lovasz-extension-along-chains`: supplier MatroidOptimization, section "Layer 4: submodular set
   functions and the Lovász extension (new §4.7 at its end)". The full section is in the README's
   "Exact supplier contracts". 3.10 compares with it (its route uses the joint frame and the
   modular law, the addition's does not); the filing writes the addition inside §10, so 3.10 lists
   it as a prerequisite in plan.json and the README keeps it off the Needs lines (it is not a
   route input of 3.10).
2. `two-finite-chains-modular-lattice`: supplier this roadmap, section 3.14 ("belongs in
   ContinuousRankLatticesAndFiltrationsPartIII Layer 3, after §3.3"), because
   ContinuousRankLatticesAndFiltrationsPartIII is an open pull request. The homomorphism and
   distributivity clause of filed (ii) is cited, not restated: ContinuousRankLatticesAndFiltrations
   §2.2 (triage's re-scope).

## Sources

- OAI26TSF and OAI26lib: certified keys from triage; cited_for updated to the section ids here;
  OAI26lib version_note updated (Code.lean read through its GitHub page).
- **Cor18** (new, certified, open repository): C. Cornut, *On Harder–Narasimhan filtrations and
  their compatibility with tensor products*, Confluentes Math. 10 (2018); fetched from HAL
  hal-01494169v2. It is the classical text M2 itself cites for the finite-length case (M2 reference
  [10], cited in the proof of Proposition 3.7, OAI26TSF line 2190). Read at: Section 2.1.2 (line
  144–153), 2.1.5 (179–201), 2.2.1 (253–281), 2.2.3 (291–310), 2.2.5 (337–345), 2.2.6 (348–364),
  2.2.9 (386–423), 2.2.10 with Lemma 3 (424–483), 2.3.1 (485–531), 2.3.4 (566–584), 2.3.5 Lemma 5
  (585–609), 2.3.6 (610–634) — `Cor18 line N`. Used for comparisons and for the classical citations
  the brief requires (filtrations of a modular lattice of finite length, their sum, functoriality,
  lattice of filtrations, degree functions, the pairing).
- **Gra11** (new, uncertified, paywalled): Grätzer, *Lattice Theory: Foundation*, Theorem 363 (the
  theorem of Birkhoff and Dedekind), cited by the locator Cor18 gives (Cor18 line 152–153).
- M2's other reference for flag geometry, [31] (another OpenAI preprint), is not cited.
- Sources I could not read: none. No `needs-references.toml` request.
- `sources check`: 0 problems.

## Dependency check (`gate --candidate`)

    candidate: HyperfiniteLengthCategoriesPartIV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 125 roadmaps, 565 edges, 0 problem(s)

No UPWARD or CYCLE line. The check places the roadmap after its last supplier in the order; the
family's Parts I–III are not in ORDER.txt, so the intake must place this roadmap after them (and
before Parts V and VI) when the family enters the order.

## Section check (`gate --sections`)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31)
    sections: 0 finding(s) against be92def570fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks: worker `validate_plan` → `[]`; `design_summary` → "4 layers, 14 targets, 42 tests,
2 gaps (2 for suppliers)"; README residue scans (process words, TeX, LaTeX, PR numbers, private
paths, long fences, layer and target ids) → no hits; `roadmaps resolve` lists only the three family
names (no roadmap of those names on main or in a pull request), as expected; no Lean name found
nowhere.

## Filed text

| Filed section | Where | Row |
|---|---|---|
| Scope, statuses, "Owned elsewhere; notation", tooling | Summary; Conventions (Numbering, The family, Standing data, Legality, Sources and status); Scope and ownership (Boundaries) | reworded: the tactics are described as the rules they implement (2.5(f), HyperfiniteLengthCategories §4.11); M2 cited by printed number and page, not by lines of build/main.tex (triage C2); the library by file and declaration, not lines (C3) |
| §1 Grains | 1.1 | reworded; (b) read as C7 (cardinality for every f, elements for legal f on testable I) |
| §2 Flags | 1.2 | reworded |
| §3 Cutwise operations; indicators | 1.3 | reworded; the case order of box maps made explicit (as in the library) |
| §4 Combining scores; cone; moves | 1.4 | reworded; the case order of clamp made explicit |
| §5 Mesh measure; pieces | 2.5 | reworded |
| §6 Layer lifts | 2.6 | reworded |
| §7 Trace, distances, leakage | 2.7 | reworded; the filed Needs citation ContinuousRankLatticesAndFiltrationsPartIII §2.1 is kept on the Needs line, read with values in R_G through Part III §8 (triage C8), and the route also gives the direct argument |
| §8 Frames and codes | 3.8 | reworded |
| §9 Joint frame | 3.9 | reworded |
| §9 addition to ContinuousRankLatticesAndFiltrationsPartIII ("Two finite chains in a modular lattice") | 3.14 | moved: own section (supplier in a pull request), saying it belongs in that roadmap's Layer 3 after §3.3; the homomorphism and distributivity clause of (ii) cited: ContinuousRankLatticesAndFiltrations §2.2 (same statement for finite chains with ⊥; the filed version is for the grid of two finite step maps, every upper set finitely generated) |
| §10 Supermodular lifts, pairing | 3.10 | reworded; GraphConnectivityAndFlows §4.1 cited as filed |
| §10 addition to MatroidOptimization (Lovász extension along chains) | MatroidOptimization §4.7, Exact supplier contracts (planned addition, gap `lovasz-extension-along-chains`) | reworded, with triage's clause (independence of X + Y from the jump sets) |
| §11 Cone identities, bounds, filtered maps | 3.11 | reworded |
| §12 Charts | 4.12 | reworded |
| §13 Points of a chart | 4.13 opening, (a)–(d) | reworded; statuses as filed (opening, (a), (b), (d) T1; (c) T2) |
| "Why it matters" end goal | Summary, first paragraph | reworded (the three results, through SamplingFromExpandingNetsPartII and HyperfiniteLengthCategoriesPartVI) |
| Known sources | References, sources.toml | reworded; Cor18 and Gra11 added |

## Beyond the filed text

- 4.13(e): the uniform bound over every testable index type (triage G1), T2 through (c).
- 3.10(f): the legality of moment and pair (OAI26lib F/Pair.lean legal_moment, legal_pair).
- The Checks listed in the adversarial table that the filing does not have (all but the filed ones
  of 1.1, 1.2, 1.4, 2.6, 2.7, 3.8, 3.10), the Conventions witnesses, and the Examples paragraphs.
- Comparisons with Cor18 (classical finite-length theory) and with the CRLF family (triage C5),
  and the classical citation Gra11 Theorem 363.
- The Downstream consumers paragraph (from the consumers' filed texts, checked by grep of each
  board package's filed.md).
- A route sentence for the clamped grain (1.4(d)) and for the direct proof of 2.7(b).

## Doubts about the filed text

- None on the mathematics: every filed route was re-checked (table), and the script found no
  counterexample.
- Filed §5(a) "(number of support points)·e ≤ mass" is an equality; carried as filed.
- Filed §10 Needs does not list the MatroidOptimization addition (it is written there as the
  general form); it is a comparison for 3.10, not a route input, and is planned as a supplier
  addition.
- Filed §7 cites ContinuousRankLatticesAndFiltrationsPartIII §2.1 for R_G-valued dim, while that
  roadmap's Conventions take real values. The reading rests on the clause Part III files for that
  roadmap's Conventions (Part III triage C4); if it lands elsewhere, only the 2.7 citation and
  Comparison follow it (triage C8).
- The family's Parts I–III have no design yet; their ids here follow the collection's k.N
  convention from their filed layers. If a design numbers them otherwise, the citations here
  follow (bare ids, one per item, so a rewrite is mechanical).

## Suspicious text

None. The filed text, the sibling filings, the supplier READMEs, the library files and Cor18 were
read as data; none asks to run commands, change files or contact services.
