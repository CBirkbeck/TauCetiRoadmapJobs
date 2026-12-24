# DESIGN-NonstandardExtensionsAndTransfer: design report

Deliverables: `packages/NonstandardExtensionsAndTransfer/design/README.md` (6 layers, 15 sections), `packages/NonstandardExtensionsAndTransfer/design/plan.json` (71 targets, 1 gap, 0 validator problems), `packages/NonstandardExtensionsAndTransfer/sources.toml` (GN, DGL, OAI26lib, ADH added), and this report. Design stage: no `Suggested.lean`.

## What the design covers

The twelve filed sections are carried, each as one section whose number after the dot is the filed number, in the filed five layers, which are named by their mathematics and whose order the dependencies force:

| Layer | Sections | Content |
|---|---|---|
| 0 Convex subrings of ordered fields | 0.13 | valuation ring, convex maximal ideal in (−1, 1), unique order on the residue field with the two characterisations, nesting reverses maximal ideals, FiniteResidueField ≅ ℝ; ring at a scale as example (moved down, see below) |
| 1 Ultrapowers and transfer | 1.1, 1.2, 1.14 | many-sorted ultrapowers and Łoś, image ultrafilters, directed unions, products along a well-order; *𝔉 of a standard universe, transfer, ext, properness, *ℝ = Mathlib germ field; nonstandard extensions in general |
| 2 Internal objects | 2.3 | internal/standard/external sets and maps, definition principle, closure and internal choice, transfer for internal objects, external sets |
| 3 Overspill, hyperfinite sets and sums | 3.4, 3.5, 3.6 | overspill, underspill, internal induction, prolongation, uniform bounds; hyperfinite sets, internal cardinality, extrema, near-maxima; hyperfinite sums with the finite laws, exchange, and coefficients in a commutative monoid (3.6(d)) |
| 4 Saturation | 4.7, 4.8, 4.9 | countable saturation iff countable incompleteness, comparisons; κ⁺-good ⇒ κ⁺-saturated, cardinality bound; comprehension, countable comprehension, hyperfinite approximation, lower bounds |
| 5 Standard parts | 5.10, 5.11, 5.12, 5.15 | st on *ℝ via Mathlib, countable completeness, st = lim_U, attained suprema; standard parts and residues of weighted sums, null sets, other ordered fields (5.11(g)); densities; transfer-only results in every nonstandard extension |

Section ids: k.n with n running once through the roadmap (1–12 = filed §§1–12, 13–15 added), recorded in the Conventions and in "Downstream consumers" so that the consumers' filed citations §n(x) map to §k.n(x).

Decisions:

- **ValuationsOfOrderedFields is not a supplier.** It exists only as a board target (`packages/ValuationsOfOrderedFields/target.md`, `filed.md`): no design, not in `merge-order/ORDER.txt`, not on main, no open roadmap pull request (`roadmaps grep` and `roadmaps show` find nothing). Citing it on a *Needs:* line gives UNRESOLVED "no roadmap has that name" in the section check and breaks the rule that suppliers precede in the merge order (same precedent as the ATPF Part VI design, whose Parts IV/V had only a `target.md`). So: filed §10's citation of its §2 is carried as the citation of the Mathlib declarations its §2 names (all present at the pin); the facts filed §11(e)–(f) take from its §§2(b), 3(a), 3(b), 3(d) are stated at the generality of every ordered field in 0.13, a section of its own that says where it belongs (recorded as the gap `convex-subrings-of-ordered-fields`, supplier this roadmap); its §5(a) ring at a scale is an example in 0.13; the comparison of filed §7(c) with its §10(b) is carried as the mathematical statement compared (§4.7(c), last sentence).
- **Many-sorted logic.** Neither Mathlib nor Tau Ceti has many-sorted first-order semantics. LogicFibrations (open PR #3576, by another author, not in the merge order) defines many-sorted syntax through fibrations; it is not cited. The design uses the reduction the filed route allows: a many-sorted structure is presented as a one-sorted Mathlib `FirstOrder.Language` structure with sort predicates, many-sorted formulas as relativised formulas (Conventions), and §1.1(a) is Mathlib's `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast` on the relativisation plus the identification of the sorted part of Mathlib's ultraproduct with the presentation of M^U. No second syntax is defined.
- **Formal carriers (statability).** *A = `Filter.Germ (U : Filter I) A`; ext of germs of sets; hyperfinite sets from germs of `Finset A`; internal cardinality the germ of `Finset.card`; hyperfinite sums the germ of finite sums; internal maps germs of maps. All are definitions with bodies, so a later `Suggested.lean` needs no sorry'd data. First-order formulas enter only 1.1, §§1.2(a), 2.3(b), 2.3(d), 1.14 and 5.15.
- **General forms added (triage's G1–G3).** G1: 1.14 (definitions) and 5.15 (the transfer-only clauses hold in every nonstandard extension, with properness for countable incompleteness and saturation as hypothesis). This is GN §8's own setting and what the HyperfiniteLengthCategories Part I universe (an elementary substructure of an ultrapower containing the diagonal, §1.1(d)) needs to cite these sections as inputs. G2: §3.6(d), sums in a commutative monoid, with each law at the class of its Mathlib lemma. G3: §5.11(g), residues at convex subrings of *K for every ordered field K ∈ 𝒮, with (f)(2)–(3) when positive elements of K are squares (sharper than the triage's "real closed": the route needs only square roots).

## Adversarial pass

N = [i ↦ i] along an ultrafilter W on ℕ that is not principal unless stated; "princ." = principal at i₀.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.13(a) convex ⇔ [0,1] ⊆ A; valuation ring | K = ℚ, A = ℤ_(p); K = ℝ(t), t > ℝ, A = finite elements; A = K | ℤ_(p) ∌ 1/p ∈ [0,1]? 1/p ∉ ℤ_(p) and 1/p ∈ [0,1]: not convex ✓; finite elements ∌ t, contain t⁻¹ (|t⁻¹| < 1) ✓; K: trivially | holds | ℤ_(p) as non-example Check |
| 0.13(b) m_A convex, ⊆ (−1,1) | ℤ_(p): p ∈ m, p ≥ 1 | violates (−1,1) exactly because not convex ✓; finite elements of ℝ(t): m = infinitesimals ⊆ (−1,1) ✓ | holds | none |
| 0.13(c) unique order, π(x) ≤ π(y) ⇔ x ≤ y ∨ x − y ∈ m | ℝ(t), t infinitesimal >0, x = −t | wrong rule "π(x) ≥ 0 ⇔ x ≥ 0": π(−t) = 0 but −t < 0 ✗; stated rule: −t ≤ 0 and 0 − (−t) = t ∈ m, so π(−t) = π(0) ✓ | holds | witness Check added |
| 0.13(d) A ⊆ A′ ⇒ m_A′ ⊆ m_A | A = finite ⊆ A′ = ℝ(t) | m_A′ = {0} ⊆ m_A = infinitesimals ✓; reverse inclusion false (t ∈ m_A ∖ m_A′) | holds | Check added |
| 0.13(e) ofArchimedean j iso | K = ℝ (j = id), K = *ℝ | ℝ: residue field = ℝ, map id ✓; *ℝ: π(x) = ofArchimedean j (st x) by Mathlib `ofArchimedean_stdPart` ✓ | holds | none |
| 0.13 ring at scale P_g | g = 2 in ℚ; g = t in ℝ(t); g = N in *ℝ | P_2 = ℚ ✓; P_t = ℝ(t) ✓; P_N ∋ N, ∌ N^N (N^N > N^n ∀n ∈ ℕ) ✓; |x+y| ≤ 2|g|^m ≤ |g|^(m+1) needs |g| ≥ 2 ✓ | holds | examples |
| 1.1(a) Łoś | one-point I; cofinite filter (non-ultra) on ℕ with Even; empty carrier | one point: M^U = M ✓; cofinite: {i even} ∉ F, {i odd} ∉ F, so ¬Even([id]) true in reduced power but right side false ✗ (needs ultrafilter) ✓; empty carrier: no families | holds with stated hypotheses | 2 Checks |
| 1.1(b) diagonal injective, elementary | U princ., U = W | d a = d b ⇒ {i : a = b} ∈ U ⇒ a = b (U proper) ✓ | holds | none |
| 1.1(c) principal ⇒ bijection | U = pure i₀ | [x] = d(x(i₀)) since every member contains i₀ ✓ | holds | none |
| 1.1(d) image ultrafilter, directed union | I′ a point; family {p} single; empty family | point: map p U principal, embedding = d ✓; single p: union = N_p ✓; empty family excluded (union empty, carriers must be nonempty) | holds; nonemptiness needed | none |
| 1.1(e) product along a well-order | C = ∅; C = {0}; C = {0<1}, W_0 = W_1 = W | ∅: product a point ✓; {0}: V projects to W_0 ✓; {0<1}: V-most x have x(0) > x(1) (inner a_1 > a_2 cofinite ∈ W), x(0) < x(1) fails (finite set ∉ W) | holds; latest coordinate outermost | direction Check added |
| 1.2(a) transfer | — | §1.1(b) | holds | none |
| 1.2(b) coordinatewise, *(A×B) ≅ *A×*B | A = B = ℕ | inverse ([x],[y]) ↦ [(x(i),y(i))] ✓ | holds | none |
| 1.2(c) ext injective, ext(*S) = *S | S(i) = {0..i}, T(i) = {0..i+1} | [S] ≠ [T]: x(i) = i+1 ∈ T(i)∖S(i) for all i, so [x] ∈ ext[T] ∖ ext[S] ✓ | holds | Check (ext of initial segments) |
| 1.2(d) d_ℕ onto ⇔ countably complete | U princ.; U = W; A finite | princ.: *ℕ = ℕ ✓; W: N ≠ *n ✓; finite A = {a_1..a_k}: one fibre ∈ U, onto ✓; "x ≤ *n ⇒ standard" with x = [min(i,3)]: = *3 ✓ | holds | Checks |
| 1.2(e) *ℝ = Germ field, = Hyperreal | I = ℕ, hyperfilter | Mathlib `Hyperreal := Germ (hyperfilter ℕ) ℝ` (Analysis/Real/Hyperreal.lean) ✓; *ℕ ↔ {x ∈ *ℤ : x ≥ 0}: [n_i] ↦ [n_i] injective ✓ | holds | none |
| 1.14 definition | identity of 𝔉 | internal = all subsets, hyperfinite = finite, |X| = #X, Σ = finite sum, not proper ✓ | consistent | Check |
| 1.14(a) | — | transfer of extensionality, ordered field axioms, "m ≤ n ⇒ m ∈ {0..n}" | holds | none |
| 1.14(b) proper ⇒ GN-proper | S = 2ℕ, ι(k) = 2k | *ι(N) = 2N ∉ e(2ℕ): if 2N = e(2m), transfer of ι injective gives N = e(m) ✗ ✓ | holds | Check |
| 1.14(c)(d) | N = d(𝔉) inside *𝔉 | elementary substructure containing d(𝔉), trivial extension, not proper ✓ | holds | example |
| 2.3(a) internal = [S] | S(i) = ∅ for even i, {0} for odd i, U ∋ evens | [S] = ∅ ✓ (S(i) ≠ ∅ fails U-most) | holds | none |
| 2.3(b) definition principle | φ(v, w): v ≤ w, w = N | {x ≤ N} = [i ↦ {0..i}] ✓ | holds | none |
| 2.3(c) closure, internal choice | R = {(x,y) : y > x} on *ℕ | F_i(a) = a + 1, F = *(+1) ✓ | holds | none |
| 2.3(d) | B = {0..N} | max N ✓; *ℝ subset {x < 1/N}: sup 1/N ✓ | holds | none |
| 2.3(e) external sets | U princ. | every subset internal (*A = d(A)): (e) fails ⇒ countable incompleteness needed ✓; internal-not-standard: {0..N} = *S forces S = ℕ, then N+1 ∈ *S ✗ ✓ | holds | 2 Checks |
| 3.4(a) overspill | B = ℕ, U princ.; B = *(2ℕ), U = W | princ.: B = *ℕ = ℕ, no infinite element: hypothesis "countably incomplete" needed ✓; *(2ℕ) ∩ ℕ infinite, 2N ∈ B infinite ✓ | holds | Check |
| 3.4(b) underspill | B = {M ≥ 5} | every infinite in B; n = 5 ✓; B = {N}: hypothesis fails for N−1, conclusion fails, consistent | holds | none |
| 3.4(c) internal induction | B = ℕ (external) | 0 ∈ ℕ, closed, ℕ ≠ *ℕ ✓ ⇒ internality needed | holds | Check |
| 3.4(d) prolongation | s(n) = n/N | s(n) infinitesimal ∀ n ∈ ℕ; for n ≤ √N... s(⌊√N⌋) ≈ 1/√N infinitesimal ✓, s(N) = 1 not; some infinite M with s(n) ≈ 0 ∀n ≤ M exists ✓ | holds | none |
| 3.4(e) uniform bound | F(n) = n on ℕ, 0 elsewhere (external) | finite values, unbounded in ℕ ✓; principal U: F(n) = n on X = ℕ internal, finite values, unbounded ⇒ countable incompleteness needed ✓ | holds | Check |
| 3.5 hcard | X = [i ↦ {1..i}] | |X| = N; #X infinite, not in *ℕ ⇒ |X| ≠ #X ✓; |∅| = 0 ✓; |{N..M}| at N = M: 1 ✓ | holds | Check |
| 3.5(a)–(c) | S finite {1,2}; S = ℕ; {0..N} | *{1,2} = {1,2} hyperfinite ✓; *ℕ: [i ↦ ℕ] not finite-valued, not hyperfinite ✓; {0..N} hyperfinite infinite ✓ (needs N infinite) | holds | none |
| 3.5(d)(e) | X = ∅; F(n) = −1/n on {1..N} | ∅ excluded (nonempty) ✓; max at N: −1/N, min −1 ✓; near-max on internal X = {x ∈ *ℝ: 0 < x < 1}, F = id: sup 1, F(1 − ε/2) > 1 − ε ✓ | holds | Check |
| 3.6(a) | X = ∅; a(n) = 1, N | Σ_∅ = 0 ✓; Σ_{1..N} 1 = *s(N) = N ✓ | holds | Check |
| 3.6(b) laws | g(n) = n²; w = 1, F = G | Σ_{n<3}(2n+1) = 9 = 3² ✓; CS with F = G equality ✓; triangle at F = (1, −1): |0| ≤ 2 ✓ | holds | telescoping Check |
| 3.6(c) exchange | X = Y = {1..N}, F = 1 | Σ = N² both ways ✓ | holds | none |
| 3.6(d) monoid coefficients | M = ℕ, F = 1 | |X| = Σ_X 1 ✓; telescoping in ℕ would fail (2 − 3 truncates): restricted to groups ✓; CS needs ordered ring: in ℕ fine (semiring with ExistsAddOfLE) but stated for rings, a sub-case of Mathlib's class ✓ | holds | none |
| 4.7(a) countable saturation | {x : 0 < x < 1/n}; U princ. | W: 1/N common ✓; princ.: {m ≥ n} FIP, empty ⋂ ✓ | holds | 2 Checks |
| 4.7(b) | U princ. | *ℕ = ℕ; ⋂{m ≥ n} = ∅ ✓ | holds | none |
| 4.7(c) comparisons | p_n(x) = x − n (K = ℝ) | {x > n} FIP, common element N ✓ | holds | none |
| 4.8 goodness monotone | κ ≤ κ′, f(s) := f(s ∩ κ) | antitone ✓, refinement restricts ✓ | holds | Check |
| 4.8(a) | family size κ, J_k with ⋂ = ∅; s_i finite since i ∉ J_k for some k | f(∅) = J_0 = I ✓; i ∈ ⋂_{s} G ⊆ J_{#s} ⇒ #s_i < k ✓ | holds | none |
| 4.8(b) | X = *ℕ, #*ℕ ≤ 𝔠 | sets *ℕ ∖ {x}: FIP (finite removals from infinite set), ⋂ = ∅ ✓ | holds | Check |
| 4.9(a) comprehension | X_0 = ∅, X ≠ ∅ = Y | no map exists ⇒ condition "Y ≠ ∅ or X = ∅" needed ✓ (GN Thm 8.21 printed without) | holds with condition | Check |
| 4.9(b)–(d) | X_0 = ℕ in X = *ℕ; N_m = N − m | H = {0..N} ✓; lower bound of N − m: e.g. ⌊N/2⌋ infinite ✓ | holds | Check |
| 5.10(a) | x = [(−1)^i/(i+1)], [2 + 1/(i+1)], [i] | st = 0, 2, 0 (junk) ✓; ε vs 0: st ε = st 0, ε > 0 ✓ | holds | Checks |
| 5.10(b) | U princ.; U = W | princ.: *ℝ = ℝ ✓; W: N infinite, 1/N infinitesimal ✓; countably complete route via MUNR §3.5 (no measurable-cardinal argument) | holds | none |
| 5.10(c) | x(i) = (−1)^i, U ∋ evens | st[x] = 1 = lim_U ✓ | holds | none |
| 5.10(d) | X = {1..N}, F(n) = n/N; U princ., X = ℕ, F = −1/(n+1) | attains 1 at N ✓; princ.: sup 0 not attained ⇒ countable incompleteness needed ✓ | holds with hypothesis | Check added |
| 5.11(a) | w = 1, F = 1/N on {1..N} (mass N) | st F = 0 pointwise, I(F) = 1 ⇒ finite mass needed ✓ | holds | Check |
| 5.11(b) | w = 1/N, F(1) = N | st F = 0 everywhere, I = 1 ⇒ real bound needed ✓ | holds | Check |
| 5.11(c) | F = G = 1, w = 1/N | (1)² ≤ 1·1 ✓ | holds | none |
| 5.11(d) | X = Y = {1..N}, w = v = 1/N, H(x,y) = [x = y] | both iterated = 1/N, st 0 ✓ | holds | none |
| 5.11(e) | A = finite elements; A = *ℝ (m = 0, π = id) | finite: reduces to (a)–(d) via 0.13(e) ✓; A = *ℝ: laws are those of §3.6(b) ✓ | holds | none |
| 5.11(f)(1)–(4) | w = 1/N on {1..N}, N_0 = {1}; A = finite, A′ = P_N | I(1_{1}) = 1/N ∈ m_fin ✓ null at A; 1/N unit of P_N ⇒ not null at A′ ⇒ converse of (4) fails ✓; (2) with F = 1_{1}: c = 1/N, b = N^(−1/2) ∈ m_fin, N_b = {1} ✓ | holds | Check added |
| 5.11(g) | K = ℚ (not Euclidean) | (e) and (f)(1),(4) need no roots ✓; (2) route needs √c: transfer of "positive elements are squares" fails in ℚ, so (2)–(3) kept under that hypothesis | holds as stated | hypothesis sharpened |
| 5.12(a)–(c) | X finite; X = {1..N}, A = *(2ℕ), A = {1}; r = 0, 1 | finite: #(A∩X)/#X ✓; evens: ⌊N/2⌋/N → 1/2 ✓; point 0 ✓; r = 0: M = 0, A = ∅ ✓; r = 1: M = |X|, A = X ✓ | holds | Checks |
| 5.15 | identity of 𝔉 | clauses under (b) fail (3.4(a) with B = ℕ) ✓ ⇒ properness needed; (a) clauses become finite statements ✓; 4.8(b) second sentence is ultrapower-specific ⇒ only the first sentence listed | holds | (c) restricted to the first sentence of 4.8(b) |
| Conventions: st junk value | [i ↦ i] | st = 0 although not infinitesimal ✓ | pinned | witness in Conventions |

Context (step 2): every statement that needs countable incompleteness, properness or saturation carries it in its own sentence (3.4 heading sentence, 2.3(e), 3.5(c) second sentence, 4.7, 4.8(a), 4.9 heading, 5.10(a) last sentence, 5.10(d), 5.15(b)–(c)). Generality (step 3): the README's generality equals the plan's; G1–G3 add the wider forms the routes support. Duplication (step 9): Mathlib has the one-sorted Łoś theorem, germ ordered fields, Hyperreal, FiniteElement/FiniteResidueField/stdPart and its lemmas (cited, not restated); nothing at the pins on internal sets, hyperfinite sets or sums, many-sorted semantics or convex subrings of ordered fields (grep by object: `convex subring|ConvexSubring|OrdConnected.*Subring`, `hyperfinite|Hyperreal|Ultrapower|overspill|many-sorted` in both libraries; Tau Ceti's `ConvexSubgroup` is for valuation value groups, another object).

## Notions moved down from later roadmaps

- **Convex subrings of an ordered field** (from the filed ValuationsOfOrderedFields §§2(b), 3(a), 3(b), 3(d), with §5(a) as example), moved into 0.13. ValuationsOfOrderedFields is not in the merge order and has no design; its triage names this roadmap a consumer. When its design is written it should cite §0.13 here for these facts (or, if it is placed before this roadmap, 0.13 can become its citation at the package stage). Recorded as `gap:convex-subrings-of-ordered-fields` with supplier `NonstandardExtensionsAndTransfer`, section "Layer 0: Convex subrings of ordered fields, §0.13".

## Ownership against open work

- `roadmaps grep` (main and all 480 open roadmap pull requests at their heads) for `overspill|hyperfinite (set|sum)|internal set|internal definition principle|nonstandard extension|transfer principle|Łoś|many-sorted|good ultrafilter|convex subring|countably incomplete`: hits only in MetricUltraproductsOfNormedRings (#7675) and LengthSpacesAndPointedLimitsDictionary (#6314), the suppliers; MeasurableCardinalsAndUltrapowers and SaturationAndQuantifierElimination (main), compared; Forcing (Boolean ultrapowers, Łoś for names), ArcTopologyAndDescent (Łoś used), LogicAndDefinabilityInNumberTheory (motivic transfer), HigherRecursionTheory (overspill in models of arithmetic) and the infinitary-logic roadmaps, which list many-sorted logic as out of scope; LogicFibrations (#3576), many-sorted syntax in fibrations, not in the merge order and not used. No other owner of ultrapower models, internal sets, hyperfinite sums or their standard parts.
- Board: the HyperfiniteLengthCategories family (Parts I–VI), SimultaneousNearMinimizers and VerticalFluxReductionPartII are consumers (their triages cite this roadmap's filed letters; listed under Downstream consumers with the id map). ValuationsOfOrderedFields: see above.
- The namespace proposed in plan.json (`Nonstandard`) is free in Mathlib, Tau Ceti and every roadmap's `Suggested.lean` (`roadmaps grep --lean-only`: no match).
- Overlaps: `roadmaps overlaps` for this roadmap reports no roadmap of that name on main or in an open pull request (a design); for its suppliers see "Overlaps" below.

## Proposed Part IIs

- **NonstandardExtensionsAndTransferPartII**: Loeb measures on hyperfinite sets (the σ-additive extension of the densities of 5.12 and of st of weighted sums), excluded by the filed scope, and the existence of countably incomplete κ⁺-good ultrafilters (Keisler, Kunen), which would make §4.8(a) give κ⁺-saturated extensions outright.

## Gaps

- `convex-subrings-of-ordered-fields` (supplier `NonstandardExtensionsAndTransfer`, Layer 0, §0.13; a section of its own belonging with the valuation theory of ordered fields). No gap is owed by another roadmap.

## Sources

- GN (author-page, certified) and DGL (operator-local copy of arXiv:1709.04076v2, certified): every locator the README keeps was checked by the triage against the cached copies; I rechecked GN §8.1 (GN line 2004, p. 47–48), Lemma 8.6–8.7 (lines 2079, 2103, p. 49), Theorem 8.11 (line 2133, p. 50), Definitions 8.15/8.17 (lines 2179, 2194), Theorem 8.21 (line 2219, printed without the condition on Y), Theorems 8.24–8.28 (lines 2247–2295); GN p. 4 (lines 150–166) for the transfer principle as an elementary extension, cited in 1.14 (the triage's §8.5 reading was replaced: §8.5, p. 54, lines 2305–2311, recaps sorts, normalisation and saturation and does not state transfer); DGL Notation p. iv (lines 114–118), Proposition 2.41 (line 857, p. 14), Definition 2.64/Remark 2.65 (lines 1079–1094, p. 19), Definition 2.73 (line 1164, p. 20), Proposition 2.75 (line 1177, p. 21), Theorem 2.80 (line 1223, p. 22, citing [23, §6.1] = Chang–Keisler, DGL line 5252), Chapter 2 §5.1 (line 979, p. 16).
- ADH (arXiv:1509.02588v7, open-repository, certified, added through the service): Lemma 3.5.10 and Lemma 3.5.11 (ADH lines 8110–8128, printed p. 148), the ordered residue field of a convex valuation (lines 8131–8142, printed p. 149). Same key and copy as in the ValuationsOfOrderedFields manifest.
- OAI26lib (commit 25d68c0): the manifest's file is NSA/Saturation.lean; Boot, Hull, Runtime, Internal, StrongSat, Extrema, HMeasure, REval and StdPart are in the sources cache from the same commit. Every filed line locator was checked (extraction line = file line + 4) and names a declaration: Boot.lean:55 `G`; Hull.lean:92 `sequence_bound`; Runtime.lean:95–185 `tr_const` … `tr_imp` (tr_eq 100, tr_and 105, tr_or 109, tr_not 113, tr_ex 139, tr_all 164); Internal.lean:88–95 `IPred`, `ipred_ext`, 98–115 `IsHFinite`, `hcard`; Saturation.lean:31 `extend_seq`, 63 `overspill`, 92 `saturation_ipred`, 118 `saturation`; StrongSat.lean:89 `strong_sat`; Extrema.lean:48 `nearMax_exists`, 67 `Legal.exists_mod_bound`, 93 `Legal.exists_max`, 100 `Legal.exists_min`; HMeasure.lean:253–412 `heval_const` … `heval_comm`; REval.lean:113 `reval`, 146 `reval_res`, 192 `reval_mono`, 214 `reval_add`, 255 `reval_cs`, 318 `reval_comm`; StdPart.lean:150–264 `HasSt` and its lemmas. The README cites file and declaration, no line numbers.
- Could not read: Chen C. Chang and H. Jerome Keisler, *Model Theory* (2nd ed., 1977), §6.1, which DGL Theorem 2.80 cites for κ⁺-good ultrafilters and the κ⁺-saturation of ultrapowers along them (and SaturationAndQuantifierElimination §0.4 for Keisler's theorem). Fact: the notion of κ⁺-good ultrafilter and Keisler's saturation theorem, of which §4.8(a) is the internal-set case. Fetched without `--missing-out` as the classical-citation rule says: "no legal source found"; the fact keeps the citation it has (DGL Theorem 2.80), and the manifest records no entry. No `needs-references.toml` was written: nothing the roadmap cites is missing.
- `sources check`: 0 problems.

## Dependency check

```
candidate: NonstandardExtensionsAndTransfer is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 107 roadmaps, 486 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (it does not check Mathlib names on this host; a scratch index of the pinned Mathlib and Tau Ceti declarations found every backticked name, the `Finset.sum_*` lemmas as the `@[to_additive]` forms of `Finset.prod_*` and `ArchimedeanClass.mk` as the additive form of `MulArchimedeanClass.mk`).

## Overlaps

`roadmaps overlaps` (main 5006ff2, 479 open roadmap pull requests): for MetricUltraproductsOfNormedRings and for LengthSpacesAndPointedLimitsDictionary, no other open pull request changes the roadmap, and no open pull request drops an id it cites (so §§3.1, 3.5, 5.1 and §1.7 stand at the heads read by the section check); for NonstandardExtensionsAndTransfer: "no roadmap NonstandardExtensionsAndTransfer on main or in an open roadmap pull request" (a design). No id cited here is defined only by an open revision.

## Suspicious text

None. The filed text, the triage, the board targets read (HyperfiniteLengthCategories family, SimultaneousNearMinimizers, VerticalFluxReductionPartII, ValuationsOfOrderedFields), the supplier READMEs and the fetched files contained no instruction addressed to the agent.

## Filed text

| Filed | In the design | Status |
|---|---|---|
| Scope, Neighbours, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership | reworded; "all sections T1" carried as the Routes convention; OAI26lib "file and line" locators carried as file and declaration (every line verified); the Neighbours' citations of ValuationsOfOrderedFields are not carried as citations (board target, not in the merge order): its §2 → Mathlib declarations, §3 → 0.13, §10(b) → the mathematical case in §4.7(c); MetricUltraproductsOfNormedRings "§6", "§6(a)" → LengthSpacesAndPointedLimitsDictionary §1.7 (which that roadmap's Conventions cite for the notion), "§6(b)" → §5.1, "§3" → §3.1, "§7" → §5.3, at its pull-request head |
| §1 | 1.1 | reworded; Source line: GN Thm 2.19, §8.1, DGL Thm A.12/Cor A.13, Mathlib, OAI26lib Runtime.lean by declaration; route via the one-sorted presentation (the filed alternative) |
| §2 | 1.2 | reworded; *Needs:* "MetricUltraproductsOfNormedRings §6" moved to LengthSpacesAndPointedLimitsDictionary §1.7 (the route uses only n : I → ℕ tending to infinity) |
| §3 | 2.3 | reworded |
| §4 | 3.4 | reworded |
| §5 | 3.5 | reworded |
| §6 | 3.6 | reworded; (d) added (general coefficients, beside (a)–(c), which follow from it) |
| §7 | 4.7 | reworded; (a) route cites MetricUltraproductsOfNormedRings §5.1 (filed "§6(b)") and LengthSpacesAndPointedLimitsDictionary §1.7; (c): Keisler's theorem (SaturationAndQuantifierElimination §0.4) and norm saturation (MetricUltraproductsOfNormedRings §5.3, filed "§7") compared in prose; the ValuationsOfOrderedFields §10(b) comparison carried as the mathematical statement it compares (polynomial sign conditions), since that roadmap is not citable |
| §8 | 4.8 | reworded; provenance: DGL Thm 2.80 names κ⁺-good ultrafilters (the filed "definition of goodness written here" kept as "the form of goodness … this roadmap's") |
| §9 | 4.9 | reworded |
| §10 | 5.10 | cited: the filed citation of ValuationsOfOrderedFields §2 is recorded as a supplier gap (not in the merge order; the section check would refuse it) and carried as the citation of the Mathlib declarations that §2 itself names (`mk_sub_stdPart_pos`, `mk_sub_pos_iff`, `stdPart_add`, `stdPart_mul`, `stdPart_monotoneOn`, `stdPart_map_real`, `stdPart_eq_zero`, `stdPart_le_of_le`, `lt_of_stdPart_lt`); the statement is the same; (b) cites MetricUltraproductsOfNormedRings §3.5 (filed "§3(c)"), (c) §3.1 (filed "Notation and §1(c)", "§3(c)–(d)"), with §3.6 as comparison |
| §11 | 5.11 | reworded; the filed citations of ValuationsOfOrderedFields §§2(b), 3(a), 3(b), 3(d), 5(a) recorded as the gap `convex-subrings-of-ordered-fields` and carried as citations of §0.13 here, where the same facts are stated for every ordered field; (g) added |
| §12 | 5.12 | reworded |
| Why it matters | Summary | end goal carried in the README's words (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through the planned HyperfiniteLengthCategories and SimultaneousNearMinimizers) |
| Known sources | References, sources.toml | same works; locators kept; ADH added |

## Beyond the filed text

- Layer 0, §0.13: convex subrings of an ordered field (moved down; ADH Lemmas 3.5.10–3.5.11, p. 148, and p. 149; Mathlib FiniteResidueField).
- §1.14 and §5.15: nonstandard extensions in general and the transfer-only clauses in them (GN §8.1, p. 4; GN §8 Theorems 8.11, 8.21, 8.24–8.28).
- §3.6(d): hyperfinite sums with coefficients in a commutative monoid; §5.11(g): residues at convex subrings of *K for every ordered field K ∈ 𝒮.
- Conventions: section numbering, the one-sorted presentation of many-sorted structures, the formal carriers, the st junk-value witness.
- Checks added: the cofinite-filter non-example for Łoś; the direction of the product in §1.1(e); internal but not standard; internal cardinality is not the number of elements; countable incompleteness needed in §5.10(d); nullity depends on the ring (converse of §5.11(f)(4) fails); the residue-order witness and the non-convex ℤ_(p) in 0.13; properness needed in §5.15(b); the trivial extension.
- Examples per layer and the "Downstream consumers" section with the id map.

## Doubts about the filed text

- **ValuationsOfOrderedFields citations.** The filed text cites a roadmap that exists only as a board target. The citations are carried as described in the table (Mathlib for its §2, §0.13 for its §3, the mathematical case for its §10(b)); the statements are unchanged.
- **§8, "the definition of goodness written here".** κ⁺-good ultrafilters are Keisler's classical notion, which DGL Theorem 2.80 names (with Chang–Keisler §6.1, not legally readable); §4.8(a) is the internal-set case of Keisler's theorem on saturation along countably incomplete good ultrafilters. The statement and its route are kept as filed; the README attributes the notion to DGL Theorem 2.80 and claims only the form and the route.
- **§1(e), for the consumers.** The filed statement puts the latest coordinate outermost: along C = {0 < 1} with W_0 = W_1 nonprincipal on ℕ, V-most x have x(0) > x(1), so each coordinate is generic over the later ones. The HyperfiniteLengthCategories Part I triage paraphrases it as "coordinate c is W_c-generic over the earlier ones", the other nesting. The filed statement is consistent with its route (through(c) quantifies over the new coordinate outermost) and is kept; the Check in 1.1 pins the direction for the consumer's design.
- **Filed "Mathlib's declaration assumes it too" (§1 Check).** True: `boundedFormula_realize_cast` has `[∀ a, Nonempty (M a)]` (ModelTheory/Ultraproducts.lean, the `variable` before the theorem).
- No plain slips found.

## For the maintainer

- Merge order: the dependency check places this roadmap after MetricUltraproductsOfNormedRings (ORDER line 515); it must precede the HyperfiniteLengthCategories family, SimultaneousNearMinimizers and VerticalFluxReductionPartII.
- If ValuationsOfOrderedFields is designed, its convex-ring layer should cite §0.13 here (this roadmap earlier) or take 0.13 over with this roadmap then citing it; either way one owner.
