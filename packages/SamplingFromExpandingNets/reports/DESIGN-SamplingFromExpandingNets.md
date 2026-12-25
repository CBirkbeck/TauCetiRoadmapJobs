# Design report: SamplingFromExpandingNets

Deliverables: `packages/SamplingFromExpandingNets/design/README.md`,
`packages/SamplingFromExpandingNets/design/plan.json` (4 layers, 21 targets, 55 tests, 2 gaps, both
supplier additions to SamplingAndDiscreteFourierAnalysis) and
`packages/SamplingFromExpandingNets/sources.toml` (two keys, unchanged except `cited_for`, now in
the design's ids).

## What the design covers

All twenty-one filed sections, in four layers named by their mathematics, numbered L.N with N the
family's section number (§N of the family is L.N here, clause letters kept), so every id the six
citing board targets use exists (§18(e) is 3.18(e), §9(b)(iii) is 2.9(b)(iii)):

- Layer 1, clocks, budgets and the contracts: 1.1 clocks and their orders of magnitude; 1.2
  balanced maps, decks and bit budgets; 1.3 beats, screens, readers; 1.4 rigs and lasers; 1.5 plays,
  choirs, solving menus; 1.6 nets, expansion, ports; 1.7 the sampling and synchrony properties.
- Layer 2, gossip and midpoint programs on flags: 2.8–2.15 (one round of gossip, lazy walks and
  gossip laws, telescoping and decay at a clock, embeddings and prices, marks, tree games, traces,
  casts and runs on ranked graphs, gossip runs and consensus).
- Layer 3, the supply of expanding nets: 3.16 tiles, 3.17 powering, 3.18 towers and the supply
  theorem.
- Layer 4, beats and synchrony: 4.19 the transform of a beat, 4.20 short convolutions, 4.21
  synchrony.
- The two filed additions to SamplingAndDiscreteFourierAnalysis, stated in full under "Exact
  supplier contracts", as sections the package adds at the end of its Layers 1 and 2.

The layer order is forced by the dependencies: Layer 2 runs gossip on the nets of 1.6 and the decks
of 1.2; Layer 3 needs the gossip laws (2.9), the decay at a clock (2.10), prices (2.11) and the runs
on ranked graphs (2.14) for the gates of 3.18(b); Layer 4 needs 1.1–1.3 and 1.7 only, and its 4.21
proves the contract of 1.7(c).

Decisions binding the design (triage items C1–C8 checked and applied):

- **C1 (filed ids).** Kept by the L.N convention, stated in the Conventions.
- **C2 (citations).** The manuscript is cited by printed number and page (§11.1.1 p. 294;
  Definitions 11.3, 11.4 and (11.1) p. 295; Theorem 11.6 p. 296; Definition 11.11 p. 301; Theorem
  12.9 p. 338; §12.4.2 p. 341 with its paragraph p. 346), never by lines of build/main.tex; I checked
  the running heads in the cached text (OAI26TSF lines 14626–14627, 14722–14723, 14986–14987,
  17215–17216) and the items at OAI26TSF lines 14648, 14655, 14733 and 14988. The library is cited by
  file and declaration name, never by line.
- **C3 (direction).** No *Needs:* line names SamplingFromExpandingNetsPartII or any consumer. The
  filed "Route: Part II §19(b)" of §7(a) is the prose sentence after 1.7 ("proved in the
  collection's Lean development and stated in the second part of this roadmap"). The comparisons
  with MetricPoincareInequalities, ExpanderConstructions, ConvolutionLayersAdjointsAndSpectra and
  SamplingAndDiscreteFourierAnalysis are in a "Comparison" paragraph of each section, outside the
  *Needs:* lines (the filing says each route is complete without them; MetricPoincareInequalities'
  own accepted package keeps compared sections off its *Needs:* lines in the same way).
- **C4 (error scale).** 2.11, 3.16 and 3.17 are stated at an arbitrary ω ∈ G.R, as the filed scope
  note of Layer 3 says and the Lean has (Zig.bound, Wind.discount and block_discount take any
  d : G.R); 1.6(b) defines expansion at any ω; 2.10, 2.15 and 3.18 keep d = res q.
- **C5 (the additions).** Recorded as two gaps of plan.json with supplier
  SamplingAndDiscreteFourierAnalysis (on main, active), sections "Layer 1: the discrete Fourier
  transform on ZMod N" and "Layer 2: circulant matrices", and stated in full in the README's supplier
  contract for that roadmap. 4.19 and 4.20 name them in their Comparison paragraphs; they are not
  route inputs, so they are not prerequisites of 4.19 and 4.20 in plan.json (the gap entries'
  `neededBy` names the section that cites each one, and the `detail` says so).
- **C6 (homonyms).** Menu, rig, port and the sampling property are distinguished once in the
  Conventions.
- **C7 (letters).** The cloud net is κ; the error scale of Layer 3 is ω; a choir is Γ and a menu 𝔐;
  the permutation of 2.8(a) is σ; the integer of a jump in 4.19 is r (κ being taken). Notation table
  in the Conventions.
- **C8 (statuses).** 1.3–1.7 are "Status: definitions"; every other section is T1; 3.18(e) and 4.21
  carry "proved in the collection's Lean development", as filed.

## The suppliers of the HyperfiniteLengthCategories family: why the section check reports them

HyperfiniteLengthCategories and its Parts III, IV and VI are board targets with triage verdict
`design` and no design; HyperfiniteLengthCategoriesPartII has a design on a board branch (commit
5367a1d), not yet accepted. None is on
main, in an open roadmap pull request or in `merge-order/ORDER.txt`, and the board index lists no
package under review. Every object of this roadmap is made of theirs (ℝˢ, scales, G.R, legality,
length categories, flags, the distance), and the filed text cites them throughout.

I did not move their statements down here: they are five whole roadmaps (the universe, residue
fields and sums, length categories, flags, the distance of flags) that their own filed targets own,
and restating them would make a second owner. This is the case of the board-only supplier, handled
the same way by the accepted designs of SimultaneousFeasibilityOfPricesPartII and by the design of
HyperfiniteLengthCategoriesPartII itself: the *Needs:* lines cite them with section signs, and the
section check reports each such citation as `UNRESOLVED … no roadmap has that name` until they are
roadmap pull requests. Citation forms:

- HyperfiniteLengthCategoriesPartII by the ids of its design (its Conventions: §N is L.N); I read
  each cited section there: §1.1 (laws), §1.2 (scales; (e) testability), §2.6 (G.R and res), §2.7(d)
  (small types), §3.8 (extrema; (e) maxima attained), §4.12 (sums and averages; (a) small types, (d)
  products and reindexing), §4.13 (telescoping; (e) exact ascent and descent), §5.14 ((f) internal
  permutations).
- HyperfiniteLengthCategories, PartIII, PartIV and PartVI by the family's numbers, read in their
  `filed.md` on the board: Part I §§4–12; Part III §9 (objects and subobjects, (c) dim), §12 (maps,
  images, kernels), §§15–16 (products, codiagonal, sums, joins), §17 ((d) dim Π = Σ dim), §18 ((d) sums
  over bijections, (e) sums of 2^b copies), §19 ((b) peeling, (c) triangular rank); Part IV §2 (flags),
  §4 ((a) span, (d) the cut criterion of +), §6 (layer lifts), §8 (frames and codes), §9 (joint frame),
  §§10–11 (moment, pair, feed); Part VI §10 ((b) d² through pair), §12 ((d) d² in a frame and the bound
  by res(b)²·dim V), §13 ((a) pseudometric, (b) mid and the CN inequality).

**For the worker:** if these roadmaps are still not in the merge order when this roadmap is
packaged, the package waits for them. When Parts I, III, IV and VI fix their numbering, the
citations follow the family's convention (§N is L.N if they adopt Part II's), and the *Needs:*
lines are rewritten to those ids.

## Ownership against open work

- `roadmaps grep` (main and the 498 open roadmap pull requests): "gossip" and "expanding net" occur
  only in MetricPoincareInequalities (#8467, an open package of this board), which this roadmap
  compares and does not apply; "synchron" occurs only in bulk pin-bump pull requests ("synchronous");
  "midpoint program", "permutation net", "tower of tiles" and "operator coefficients" have no other
  owner.
- `roadmaps overlaps SamplingFromExpandingNets`: "no roadmap SamplingFromExpandingNets on main or in
  an open roadmap pull request" (no second copy, no dropped ids).
- The board packages: SamplingFromExpandingNetsPartII (triage) starts after this part; the
  ExtractionOfGaussianFlags parts, ObstructionToMixingPartIII and VerticalFluxReductionPartII are
  consumers (triage). The triage's consolidation (its report §1) found no other plan of these objects,
  and I found none.
- This roadmap owns its objects because they are the collection's own (clocks, beats, rigs, lasers,
  menus, nets on flags, towers of tiles); the one general notion close to them, Poincaré inequalities
  for metric targets, is owned by MetricPoincareInequalities, earlier in the merge order, and is
  compared.
- No README name is backticked except Mathlib declarations; plan.json proposes names in the
  SamplingFromExpandingNets namespace.

## Adversarial pass

Each row: the statement, the instances tried, the values computed, the result and the change. D
stands for dim V.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention shift(Y, a)_t = Y_(t−a) | Y = const_0, a = 1 | cut ⊤ iff t − 1 ≤ 0 iff t ≤ 1: const_1 | direction pinned | witness in Conventions |
| Convention d(const_a, const_b)² | a = 0, b = 1 | one frame, codes 0 and 1, Σ mass = D: d² = D | used in Checks | witness in Conventions |
| Averaging ≤ₐ_ω | errors ε_i ≺_ω 1 on testable I | avg ε ≤ max ε = ε_(i₀) ≺_ω 1 (max attained, HLC-II 3.8(e)) | holds | stated once in Conventions |
| 1.1(a) chain | g = 2 (finite) | S = q², q-power 2 bounds S: 1 ≺_q S fails | g infinite needed | Check |
| 1.1(a) 1 ≺_M v(G) | N ≤ v(G)^k, N > Mⁿ ∀n | v(G)^k > M^(nk) ∀n ⇒ v(G) > M^n ∀n | holds | none |
| 1.1 d = res q | q ≤ N, N moderate | res q ≥ res 2ⁿ = 2ⁿ ∀ standard n; without N moderate, res q may be 0 | holds | Check (junk value) |
| 1.1(b) | n ≼ q^10 | 2ⁿ ≤ (2^(q^10))^k ≤ horizonN^k ⇒ testable (HLC-II 1.2(e)) | holds | Needs adds HLC-I §5 (transfer) |
| 1.2(a) balanced averages | f : [3] → [2] surjective, fibres 2, 1; g = 1_{1} | avg g∘f = 1/3, avg g = 1/2 | balance needed | non-example Check |
| 1.2(a) degenerate | I = J = ∅ | 0 ∣ 0, ∅ ≅ ∅ × K | consistent | none |
| 1.2(b) refresh | (i, j) ↦ (write(i, j), read(i)) twice | (write(write(i,j), read i), read(write(i,j))) = (i, j) | involution | none |
| 1.2(b) second law | I = [3], J = Bit, write onto {0,1} | first law holds; f = 1_{2}: 1/3 vs 0 | second law needed | non-example Check |
| 1.2(b) t ≥ n | write = id | both sides avg f | holds | none |
| 1.2(c) [N] tiny | L·g³ ≤ L⁴ ≤ 2^L = q | L infinite ⇒ L⁴ < 2^L | holds | Check |
| 1.2(c) [2^(q²)] | q² ≼ q? | q² ≤ q·2ᵏ fails (q infinite) | not tiny | Check |
| 1.3(a) beat, sign action | w(a) = (−1)^a | N/2 = 2^(Lg³−1) even ⇒ w(N/2) = id; id = −id with ker(id+id) = ⊥ ⇒ X = 0 | excluded | non-example Check |
| 1.3(a) zero object | X = 0 | w = 0 = id = −id; ker(id+id) = ⊥ = ⊤ | a beat | Check |
| 1.3(b) screen of ∅ | A empty | all = none ⇒ ⊤ = ⊥ ⇒ X = 0 | degenerate | Check |
| 1.3(c) reader | two good labels, equal coordinates, θ splits | equal states at every time by induction ⇒ last clause fails | unreadable | Check |
| 1.3(c) Lean form | Rig.lean Reads last clause a ∈ θ → b ∈ θ | symmetric in a, b ⇒ "both in or both out" | same | none |
| 1.4(b) loss | W = σ_x(good) ≤ ⊤ | dim X − dim W ≥ 0, dim ≥ 0 ⇒ h ≥ 0 | holds | Check |
| 1.4(b) coverage | p = 0 | 0 ≤ freq | vacuous at p = 0 | Check |
| 1.5(c) solving | k = 0 | X^0 = 0, dim ker = 0 ≤ res(m)h + b·dim X + ε for h, b ≥ 0, ε ≥ 0 | holds | Check |
| 1.6(a) variance/edge | one vertex | 0 = 0 | expands | Check |
| 1.6(b) identity net | I = Bit, F = (const_0, const_1) | variance (0 + D + D + 0)/4 = D/2, edge 0 | not expanding unless D ≺_d 1 | non-example Check |
| 1.6(b) invariant subset | W of density w, F = const_0 on W, const_1 off | edge 0, variance 2w(1 − w)D | not expanding | non-example Check |
| 1.6(b) swap net | I = Bit, one seed σ | edge d(F0, F1)², variance d²/2 ≤ 100·edge | expands | Example |
| 1.6(c) Port, s = 0 | one permutation | allowed by the definition; content in seeds | consistent | none |
| 1.7(a) quantifier order | Spec.lean Sampling | ∀[Fast], Port →, dim →, ∀ I D, …, ∀ a, ∃ menu, M.Solves (∀ k X Z r …) | menu before k, X, Z, rig, p, h, f, b | as filed |
| 1.7(b) phase | (1,0,2), (0,1,2), (1,1,2) | 2, 4, 6 | a ↔ n, b ↔ n² | Check |
| 1.7(c) one context | I = {j} | echo = v(·)∘f_j, dim equal | equality | Check |
| 1.7(c) injectivity | num(i) = num(j), f_i = −f_j | every echo has the two terms cancel | fails without injectivity | non-example Check |
| 2.8 first inequality | z ≤ x + y; X, Y, Z = const_0, const_(1/2), const_1, a = 1 | D ≤ D/4 + D + D/4; without a·z²: D ≤ D/2 false | holds; middle term needed | Check |
| 2.8 derivation | a·z² ≤ azx + azy ≤ (ax² + az²)/2 + (a²z² + y²)/2 | ⇒ az² ≤ ax² + a²z² + y² ⇒ z² ≤ x² + az² + y²/a | correct | none |
| 2.8(a) variance with 4a⁻¹ | y = d(F_i,H_i) + d(F_j,H_j), y² ≤ 2(·)² + 2(·)² | avg ⇒ (2/a)(gap + gap) = 4a⁻¹gap | correct | none |
| 2.8(a) σ-inequality | 2 + 4 + 4 split | 2gap(A,B) + 4gap(B,Bσ) + 4gap(Bσ,Aσ) = … + 4gap(B,A) ⇒ 6, 4 | correct | none |
| 2.8(b) | 2d(F(i,j),F(k,j))² + 2d(F(k,j),F(k,s))² averaged | 2avg_j var(F(·,j)) + 2avg_k var(F(k,·)) | correct | none |
| 2.8(c) | F = (const_0, const_1), g swap | var D/2 → 0, gap(F,Fg) = D: 0 ≤ D/2 − D/2 | equality | Check |
| 2.8(c) one vertex | g = id | var 0, gap 0 | holds | filed Check kept |
| 2.8(d) | a < 0 | X ≤ shift(X, 2a) with antitone flags ⇒ ⊤ = ⊥ ⇒ D = 0 | bound holds trivially | none |
| 2.8(d) within [0,1] | const_0, const_1 | d² = D = res(1)²·D | attained | Check |
| 2.9(a) | walk(s+1) = step_s∘walk(s); refresh entry s | avg over (j, b): (f(w) + f(p(j)w))/2 | correct order | none |
| 2.9(b)(ii) | φ(r+1) ≤ φ(r) | law at r, midpoint convexity, (a) at length k − r − 1 | φ(k) ≤ φ(0) by exact descent | none |
| 2.9(b)(iii) | Σ_(s<n) of (i) | Σ avg edge/2 ≤ V₀ − V_n ≤ V₀; Σ = res(n)·avg | correct | none |
| 2.9(b)(iv) | C = d(F₀(i), ·)², CN convex | avg over i and s gives edge(stroll_n) | correct | none |
| 2.9 identity seeds | p(j) = id | walks id, gossip(id, F) = mid(F, F) = F, gaps 0 | consistent | Check |
| 2.9 stroll_1 | n = 1 | only s = 0, walk of length 0 = id | identity net | Check (Cesàro 𝒜_1 = I) |
| 2.10(a) length | f(i) = res(min(i, M))/res(M), n = M | steps 1/res M ≺_d 1; f(M) − f(0) = 1 | fails at n = M (not ≼_q 1) | non-example Check |
| 2.10(a) legality of the example | res on moderate arguments only | min(i, M) is moderate for all i | legal (HLC-II 2.7(b)) | example chosen so |
| 2.10(a) decay | a = 1/2, f(i) = res(2^(−i)) | f(3) = 1/8 = res(a³)f(0) | holds | Check |
| 2.10(b) Bernoulli | a ≥ 2^(−k), 1/a ≥ 1 + 2^(−j) | (1/a)^(2^j) ≥ 1 + 2^j·2^(−j) = 2 | correct | Mathlib `one_add_mul_le_pow` |
| 2.10(b) a = 1/2 | m = t | res(2^(−t)) = res(1/S), 1 ≺_q S ⇒ ≺_d 1 | holds | Check |
| 2.10(b) m ≼ L | a^(−m) ≤ (2^m)^k ≤ q^(k′) | res(a^m) ≥ d^(−k′) > 0 | holds | none |
| 2.11(a) | f = id, F within [0, 1] | feed(F, id, 0) = F | holds | Check |
| 2.11(b) | |u − v| ≤ ε ≺ 1, u ≤ √D | |u² − v²| ≤ ε(2u + ε) ≺_ω 1 when D ≼_ω 1 | only F needs [0, 1] | none |
| 2.11(b) price | swap net vs identity net on Bit | D/2 − 100D vs D/2 | defect sign | Check |
| 2.12 m = 1 | U(0) = ⊤, U(1) = W | cuts ⊤ (t ≤ 0), W (0 < t ≤ 1), ⊥ (t > 1) | holds | Check |
| 2.12(b) constant | U ≡ ⊤ | flag = const_1 = mid(const_1, const_1); merge ⊤ | consistent | Check |
| 2.12(b) splits | k = l + (k − l), both ≤ m | k/(2m) = (l/m + (k − l)/m)/2 | correct | none |
| 2.13(a) | s = 0 → 1 | game(1, i) = ⋁_j X(r(0,i,j,L)) ⊓ X(r(0,i,j,R)) | holds | Check |
| 2.13(b) J empty | X ≡ ⊤ | empty join: game(1, i) = ⊥ | J nonempty needed | non-example Check |
| 2.14(a) sizes | σ = M, n = L | (Lg² + L + 3)L = L²g² + L² + 3L ≤ 3L²g² = 3t² | fast clock suffices | Check |
| 2.14(a) sizes | ((M′+1)·2 + 1)ⁿ vs 2^((e+n+3)n) | 2^(e+n+1) + 3 ≤ 2^(e+n+3) | holds | none |
| 2.14(a) a = b = id | mid(Y, Y) = Y | constant trace | holds | Check |
| 2.14(c) ends | constant along moderate range | exact ascent/descent (HLC-II 4.13(e)) + HLC-III §9 | equality, not =ₐ | as filed |
| 2.15(b) | edge ≥ (var − η)/10⁶ | avg var ≤ var − (var − η)/(2·10⁶) = ρ·var + η/(2·10⁶) | ρ = 1 − 1/2,000,000 | Check |
| 2.15(b) rate | ρ standard | res(ρ) = ρ; res(ρ^t) ≺_d 1; 1 ≼_d res(ρ^m) for m ≼ L | t rounds needed | Check |
| 2.15(d) mild | expanding (100) ⇒ mild (10⁶) | 100·edge ≤ 10⁶·edge, edge ≥ 0 | holds | Check |
| 2.15(d) score | S = −d(·, Z) | d(mid,Z)² ≤ (a² + b²)/2 − (a − b)²/4 = ((a + b)/2)² | midpoint concave, 1-Lipschitz | Check |
| 2.15(d) score −d² | Lipschitz on all flags? | |d(X,Z)² − d(Y,Z)²| ≤ d(X,Y)(d(X,Z) + d(Y,Z)), unbounded | not admissible | noted in Check |
| 2.15(d) (avg f)² ≤ avg f² | avg((f − avg f)²) ≥ 0 | linear, monotone avg (HLC-II 4.12) | holds | route says so |
| 3.16(a) | variance ≤ 2·avg_u var_u + 2·air; var_u ≤ 2land_u + 2(2land_u + 16swap_u) | 2(6land + 32swap) + 2air = 12land + 64swap + 2air | correct | none |
| 3.16(a)–(c) computed | U point, I = Bit, x(0,1) = 1, others 0 | var 6/16·D = 3D/8; air 0; land D/4; swap D/2; turn D/2; sky 0; (a) 3D/8 ≤ 35D; (b) 3D/2 = 3D/2; (c) D/2 ≤ 2D | hold | Check (replaces the filed random test) |
| 3.16(b) | key weights 1/2, 1/4, 1/4 | edge(move) = turn/2 + swap/4 + sky/4 | 4·edge = 2turn + swap + sky | none |
| 3.16(c) | σ = p(v), A = F(u,i,·), B = F(v,i,·) | 6·avg d²(F(u,i,i′),F(v,i,i′)) = 6air; 4·avg d²(F(v,i,i′),F(v,i,p(v)i′)) = 4turn | correct | none |
| 3.16(d) constants | 12·(avg price + 600air + 400turn) + 64swap + 2air | 7,202air ≤ₐ 720,200sky; 720,200 ≤ 10⁶, 64 ≤ 10⁶, 4,800 ≤ 2·10⁶ | 4·10⁶·edge(move) | Check |
| 3.16(d) on the example | slices i = 0: D/2 − 100D, i = 1: 0 | 12·avg price = −597D; RHS −597D + 1,500,000D ≥ 3D/8 | holds | Example |
| 3.17(a) | V₀ ≤ 24R̄ + 8·10⁶Ē + 16Ḡ; 32·10⁶Ē ≤ 2V₀; Ḡ ≤ Ē_s | V₀ ≤ 48R̄ + 32Ē_s; V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s | correct | Check |
| 3.17(a) threshold | res k ≥ 8·10⁶ only | 8·10⁶Ē ≤ 2V₀: not absorbable | 32·10⁶ needed for factor 1/2 | Check |
| 3.17(b) vs Lean Block | Power.lean Block fields within, kick, pick | match filed clauses | as filed | none |
| 3.18(a) windows | i = 0, 1, 2 | 1, |U|, |U|³ = |U|^(2²−1) | holds | Check |
| 3.18(b) ranks | (i+1, s′) vs (i, 0) | (h−i−1)(k+1) + s′ < (h−i)(k+1) for s′ ≤ k | gates rank-decreasing | none |
| 3.18(c) | f(r) = alarm(h − r), a = 1/48 | res((1/48)^h)·alarm(h) ≤ₐ alarm(0) = 0; 1 ≼_d res((1/48)^h) for h ≼ L | alarm(h) ≤ₐ 0 | Example in Layer 2 |
| 3.18(e) tickets | k = 2^25 | 25 + (s+3)·2^25 ≤ h₀/2^15 + h₀/2^23 ≤ h₀ (2^40 s ≤ h₀, 3·2^25 + 25 < 2^27 ≤ h₀/2^23) | fits | Check |
| 3.18(e) height | h₀ = 2^50, n = 3·2^50 | h = 2; 3h₀ ≤ 2n + h₀ = 7h₀ | holds | Check |
| 3.18(e) h ≤ 5L | h₀(2^(5L) − 1) ≥ 2^(5L) − 1 ≥ n | n + 1 ≤ q⁵ | holds | none |
| 3.18(e) example with s = 0 | single permutation on 2^(2^50) vertices | expansion fails for D not ≺_d 1 | example set at s ≤ 2^10 | Example fixed |
| 3.18(d) vs Lean | Climb.expands hypotheses | Fast, bal, ex at a.d, vol, large, k ≼ 1, h ≼ L, windows testable | match | none |
| 4.19(a) | f = −f | f + f = 0, range ≤ ker(id + id) = ⊥ | f = 0 | none |
| 4.19(b) | a = 2^e·o, s = 2^(b−1−e) | s·a = (N/2)·o ≡ N/2 mod N (o odd) | sum = −sum ⇒ 0 | none |
| 4.19(b) a = N | u(zN) = id | sum of N copies of id, kernel ⊥ | excluded | non-example Check |
| 4.19(b) N = 6 | u = (−1)^a | Σ_(z<6) (−1)^(2z) = 6 | power of 2 needed | non-example Check (6·id ≠ 0 unless 3·id = 0) |
| 4.19(b) N = 4 | J² = −1 on ℤ² | 1 + J − 1 − J = 0; 1 − 1 + 1 − 1 = 0; 1 − J − 1 + J = 0 | holds | Check |
| 4.19(c) | triangular rank, equal weights | res(N)·dim X ≤ rank F_u = res(N)dim X − dim ker | ker F_u = ⊥ | none |
| 4.20(a) | coordinate z of F_v∘ray_r | Σ_i v(z(r + δ_i)) f_i = tuned(z)∘u(zr) (r + δ_i < N) | correct | none |
| 4.20(b) | encode(s) = encode(r + δ_i), s ≤ r | s, r + δ_i < N ⇒ s = r + δ_i ⇒ s = r, i = j | correct | none |
| 4.20(b) T = N | δ = 1, r = N − 1 | encode(N) = 0 collides with lane 0 | short lanes needed | non-example Check |
| 4.20(b) one tap | I = {j}, δ = 0 | res(T)·dim f(U) ≤ res(N)·dim f(U) | holds | Check |
| 4.20(c) | res(T) = res(N) − res(M)² | res(N)(x − y) ≤ res(M)²x; res(M)²/res(N) = res(2^(2Lg² − Lg³)) ≤ d^(−n) ∀n | ≺_d 1 | Check |
| 4.21 phase identity | a = b = 0, n = 1, m = 2, z = 1 | (−2)·2 + 1·4 + 1 = 1 = 1·(2 − 1)² | holds | Check |
| 4.21 delays | num(i) ≤ q^k ≤ 2^(Lg²) = M | δ_i = (num i − num j)² ≤ M² | good data | none |
| 4.21 reindexing | (a, b) ↦ (a − 2nz, b + z) mod N | inverse (a + 2nz, b − z) | bijection of [N]² | Check |
| A1(i) route | k = gcd(a, N), d = N/k > 1 | Σ = (N/d)·Ψ(ζ), Ψ = Π_(m∣N, m∤k) Φ_m ∋ Φ_N | 0 | none |
| A1 N = 1 | Φ_1 = X − 1 | ζ = 1; (i) vacuous; (ii) 𝓕∘𝓕 = 1 = N | holds | none |
| A1(ii) N = 2 on ℤ | ζ = −1 | 𝓕(x) = (x₀+x₁, x₀−x₁), 𝓕∘𝓕 = 2; image {m ≡ n mod 2} | injective, not onto | Check |
| A1(ii) N = 2 on ℤ/2 | ζ = 1 = −1 | Φ_2(1) = 2 = 0; constant 1 ↦ (0, 0) | not injective | Check |
| A1 N = 6 | ζ = −1 on ℤ | ζ³ = −1, Φ_6(−1) = 3, Σ_(z<6) ζ^(2z) = 6 | Φ_N needed | Check |
| A1(iv) | ζ = exp(−2πi/N) | ζ^(zt) = e(−zt/N): 𝓕_ζ = `ZMod.dft`; 𝓕_ζ(𝓕_ζx)(−t) = N·x(t) = `ZMod.dft_dft` | agrees with Mathlib | none |
| A2(i) route | basis change to powers of s − λ | unitriangular, scalar entries, preserves U^T; coefficient map W_m ↠ A(λ)(U), W_(m+1) ⊆ ker | T·dim A(λ)U ≤ dim C(U^T) | none |
| A2(i) λ = 1 | f₀ = f₁ = 1, δ = 0, 1, T = 2, N = 3, char ≠ 2 | C(x₀, x₁) = (x₀, x₀ + x₁, x₁), rank 2 = 2·1 | equality | Check |
| A2(i) ρ | A = s^p − s over 𝔽_p | A(λ) = 0 ∀λ ∈ 𝔽_p, ρ = 1, dim C = T | ρ > every value | Check |
| A2(i) cyclic | f = 1, −1, δ = 0, 1, N = T = 2, λ = 0 | (x₀ − x₁, x₁ − x₀): rank 1 < 2 | (i) fails cyclically | Check |
| A2(ii) N = 6 | v = u = −1, f = 1, −1 at δ = 0, 2, T = 4 | C = mult. by 1 − s², rank 4; R(z) = 1 − (−1)^(2z) = 0 | v^(N/2) = −1 insufficient | Check |
| A2(ii) route | 𝓕_v(Cx)(z) | Σ_r Σ_i v^(z(r+δ_i)) f_i x_r = R(z)(Σ_r u^(zr) x_r) | in R(z)(U) | none |
| A2(iv) | A = 1 + s, T = 2, three points | at most one point is −1: Σ ≥ 2 = dim C | holds | Check |
| A2(v) | ConvolutionLayersAdjointsAndSpectra §2.1, n′ = 1 | K_p = Σ_(δ_i ≡ −p) f_i ⇒ symbol P(u) = Σ_i e(−uδ_i/N) f_i = R(u) | block diagonal ⇒ equality | none |

Context (item 2 of the pass): every statement is quantified over a scale G, a length category C at G
and a clock c, or over objects of C; the standing hypotheses (testable nonempty index types for
averages, legality, dim V ≼_d 1 where errors are compared) are stated in the section's own
sentence or in the Conventions. Generality (item 3): the error scale is ω in 2.11, 3.16 and 3.17 as
the filed scope note says; nothing is narrowed below the filed statements. Vacuity (item 6): the
synchrony property quantifies over arbitrary beats and maps, tied to the construction by locking
and stability; Port, Sampling and Supply are definitions whose content the theorems 3.18(e) and
4.21 (and Part II) supply. Interfaces (item 11): every comparison named in prose is a Comparison
paragraph naming the exact section, never a promise.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

Two, both supplier additions to SamplingAndDiscreteFourierAnalysis (on main), carried as filed:

- `sdfa-transform-abelian-group`: the discrete Fourier transform with values in an abelian group on
  which an endomorphism is a root of the N-th cyclotomic polynomial (orthogonality, inversion,
  injectivity and bijectivity criteria, the finite abelian group form, the R-linear form, the
  identification with `ZMod.dft`), at the end of its Layer 1.
- `sdfa-convolution-operator-coefficients`: lower bounds T·dim A(λ)(U) ≤ dim C(U^T) and T·ρ ≤
  dim C(U^T), the upper bound by the transform, the extension to modules of finite length, the bound
  by N distinct values and the comparisons, at the end of its Layer 2.

Both are stated in full, with routes and Checks, in the README's contract "From
TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis". Their routes use only Mathlib
(`Polynomial.prod_cyclotomic_eq_X_pow_sub_one`, `Polynomial.cyclotomic.dvd_X_pow_sub_one`,
`LinearMap.finrank_range_add_finrank_ker`, `Polynomial.card_roots'`,
`Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`, `ZMod.dft`, `ZMod.dft_dft`), each read at
the Mathlib pin 9a422c5 (files named in the README). The triage proposed `Matrix.det_vandermonde`
for the bound by values; the Lagrange lemma is the direct statement and is cited instead.

## Sources

- OAI26TSF and OAI26lib, both already in `sources.toml` (author page, certified), read from the
  worker's cache. Every SAM file named in a Locator line was read in the cache (the triage's working
  copies at commit 25d68c0): Clock, Balance, Turn, Deck, Bits, Rig, Port, Spec, Gossip, Price,
  Marks, Decouple, Walk, Decay, Embed, Unroll, Trace, Cast, DAG, Mix, Zig, Power, Tower, Climb,
  Supply, Tone, Fourier, Lead, Sync, Sampling; none contains `sorry`, `admit`, an axiom or
  `native_decide`. The statements I checked line by line against the filing: Clock and Fast
  (Clock.lean), Beat, Screen, Reads, Rig, Laser, Play, Choir, Menu, Menu.Solves (Rig.lean), Net,
  variance, edge, Expands, Port (Port.lean), Sampling, phaseShift, echo, Synchrony (Spec.lean), Site,
  Supply, Port.supply (Supply.lean), synchrony (Sync.lean), Zig.Std.move and Zig.bound (Zig.lean),
  Wind.discount, Block, block_discount (Power.lean), expands (Climb.lean), Mild, rate, mild_decay,
  shrink (Mix.lean), decouple (Decouple.lean), Clock.lost and leading (Lead.lean).
- No source is missing; there is no `needs-references.toml` request.
- Classical literature: the References are the collection's two texts only. The statements new with
  the collection are its framework objects and theorems 1.1–4.21 (clocks, beats, screens, readers,
  rigs, lasers, menus, nets on flags, expansion with constant 100, ports, gossip on flags, marks, tree
  games, midpoint programs, tiles, powering, towers, the supply theorem, the transform of a beat,
  short convolutions twisted by beats, synchrony). The classical facts the README uses are cited to
  the roadmaps that own them (MetricPoincareInequalities, ExpanderConstructions,
  SamplingAndDiscreteFourierAnalysis, ConvolutionLayersAdjointsAndSpectra) or to Mathlib
  declarations (cyclotomic factorisation, Bernoulli's inequality, rank–nullity, the Lagrange
  vanishing lemma, `ZMod.dft`); the two additions have complete routes from Mathlib, so I fetched no
  textbook for them.

## Checks of the tools

Dependency check (`gate --candidate`):

    candidate: SamplingFromExpandingNets is not in the merge order yet; checked as if placed after MetricPoincareInequalities (the intake inserts it when its design is accepted)
    depcheck: 125 roadmaps, 564 edges, 0 problem(s)

No UPWARD and no CYCLE line. Its place after MetricPoincareInequalities is consistent with the
triage; the true place is after the HyperfiniteLengthCategories parts once the intake has inserted
them.

Section check (`gate --sections`): exit 1, 71 findings against content main 249946c, all of the form
`UNRESOLVED … HyperfiniteLengthCategories[PartN] §k: no roadmap has that name`, the board-only family.
The first lines:

    UNRESOLVED: TauCetiRoadmap/SamplingFromExpandingNets/README.md:144: HyperfiniteLengthCategories §5: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/SamplingFromExpandingNets/README.md:144: HyperfiniteLengthCategories §7: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/SamplingFromExpandingNets/README.md:144: HyperfiniteLengthCategories §8: no roadmap has that name
    sections: 71 finding(s) against 249946c89781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

By roadmap and id:

| Roadmap | Ids (count) |
| --- | --- |
| HyperfiniteLengthCategories | §5 ×2, §6 ×4, §7 ×1, §8 ×3, §9 ×1, §10 ×1 |
| HyperfiniteLengthCategoriesPartII | §1.1 ×3, §1.2 ×1, §2.6 ×4, §3.8 ×1, §4.12 ×8, §4.13 ×4, §5.14 ×3 |
| HyperfiniteLengthCategoriesPartIII | §9 ×2, §12 ×6, §15 ×4, §16 ×5, §17 ×2, §18 ×1, §19 ×2 |
| HyperfiniteLengthCategoriesPartIV | §2 ×2, §4 ×2, §6 ×1, §8 ×1, §9 ×1, §10 ×1, §11 ×1 |
| HyperfiniteLengthCategoriesPartVI | §10 ×2, §12 ×1, §13 ×1 |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Every HyperfiniteLengthCategoriesPartII id
cited is a heading of its design README (1.1, 1.2, 2.6, 3.8, 4.12, 4.13, 5.14); every id of the other
parts is a section of their filed text. These lines clear when the family's packages are roadmap pull
requests; they cannot be cleared by an edit of this README.

`signs` on the README: `signs: 0 problem(s)`.

`roadmaps resolve`: the cross-roadmap citations found nowhere are the five board-only roadmaps (one
lead each); "Lean names found nowhere: None" (Mathlib names were not checked by the tool on this host;
I checked each at the pin by hand, above).

`sources check sources.toml`: `sources.toml: 0 problem(s)`.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope | Summary; Conventions (Numbering); Scope and ownership | reworded; the pointer to Part II §19(b) is the prose sentence after 1.7 (C3) |
| What the statuses mean | Conventions (Reading the sources); the Status line of each section | reworded; statuses as filed |
| Owned elsewhere; notation | Conventions (The universe, Standing data, Letters); Exact supplier contracts | cited: the HyperfiniteLengthCategories parts by name and section; HLC-II ids follow its design's own convention (§N is L.N, so its §12(d) is §4.12(d)); MPI ids follow its package's convention (§N is L.N); the MPI remark kept as the Comparison paragraphs |
| Layer 1 heading | Layer 1 | reworded title |
| §1 | 1.1 | reworded; the Difference line as a Comparison by printed page (C2) |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; status definitions |
| §4 | 1.4 | reworded; status definitions |
| §5 | 1.5 | reworded (a choir is Γ, a menu 𝔐, C7); status definitions |
| §6 | 1.6 | reworded; "expands at d ∈ G.R" stated at any ω ∈ G.R, which is the filed generality; MPI §1(a) moved from the Needs line to the Comparison paragraph |
| §7 | 1.7 | reworded; (a) a definition; "Route: Part II §19(b)" as prose (C3); the M2 differences by printed page |
| Layer 2 heading | Layer 2 | reworded title |
| §8 | 2.8 | reworded (the permutation e is σ); the filed Check kept; MPI §§4, 5, 8 moved to the Comparison paragraph |
| §9 | 2.9 | reworded; MPI §§6–7 moved to the Comparison paragraph |
| §10 | 2.10 | same in substance, reworded |
| §11 | 2.11 | reworded, at an arbitrary ω as the filed Layer 3 note says; MPI §3(a) moved to the Comparison paragraph |
| §12 | 2.12 | reworded |
| §13 | 2.13 | reworded |
| §14 | 2.14 | reworded |
| §15 | 2.15 | reworded; MPI §§5–7 moved to the Comparison paragraph |
| Layer 3 heading and its note on ω | Layer 3 introduction; 3.16, 3.17, 2.11 | reworded |
| §16 | 3.16 | reworded (the cloud net c is κ, C7); the filed random Check (300 cases) is carried as one exact computed tile |
| §17 | 3.17 | reworded, at ω |
| §18 | 3.18 | reworded (κ for the cloud net, h₀ for the port size); (e) "proved in the collection's Lean development" as filed; ExpanderConstructions §4.1 and MPI §12 in the Comparison paragraph |
| Layer 4 heading | Layer 4 | reworded title |
| §19 | 4.19 | reworded (the integer of a jump is r); SDFA Conventions, §§1.1–1.2 in the Comparison paragraph |
| §19, the addition at SDFA Layer 1 | Exact supplier contracts, From SamplingAndDiscreteFourierAnalysis, the section added at the end of Layer 1; plan.json gap `sdfa-transform-abelian-group` | reworded; clauses (i)–(iv) as filed; the N = 6 example kept as a Check |
| §20 | 4.20 | reworded; SDFA Layer 2 and ConvolutionLayersAdjointsAndSpectra §2.1 in the Comparison paragraph |
| §20, the addition at SDFA Layer 2 | the section added at the end of SDFA Layer 2; plan.json gap `sdfa-convolution-operator-coefficients` | reworded; clauses (i)–(v) as filed; the two exact counterexamples kept as Checks; the filed random tests (2,893, 5,000 and 591 cases) are carried as exact small instances (λ = 1, s^p − s, the bound by values), since a Check is a computation a reader can redo |
| §21 | 4.21 | reworded; "proved in the collection's Lean development" as filed |
| Why it matters | Summary, first paragraph; Downstream consumers | reworded; end goal as filed |
| Known sources | References; sources.toml | reworded; manuscript lines replaced by printed numbers and pages (C2) |

## Beyond the filed text

- The Conventions: the numbering map, the witnesses of the shift convention and of
  d(const_a, const_b)², the rule for averaging comparisons, the notation table of letters.
- Checks not in the filing: in 1.1 (finite g; the junk value of res), 1.2 (unbalanced surjection; the
  second refresh law; budgets), 1.3 (sign action, zero object, screen of the empty type, unreadable
  labels), 1.4, 1.5, 1.6 (identity net; invariant subset), 1.7 (one context; injectivity; phase),
  2.8 (swap; the middle term; attained bound), 2.9, 2.10 (polynomial length; decay; a = 1/2), 2.11,
  2.12, 2.13, 2.14, 2.15 (rate; mildness; a score), 3.16–3.18, 4.19–4.21, and the Checks of the two
  additions other than the filed counterexamples; the Examples of each layer.
- Needs not in the filed lines but used by the filed routes: HyperfiniteLengthCategories §5
  (transfer) in 1.1; HyperfiniteLengthCategoriesPartII §3.8 for averaged comparisons; 1.1 in 4.19
  (the clock's N); 1.3 in 4.20; HyperfiniteLengthCategoriesPartII §4.12 in 4.21.
- Mathlib declarations named in routes: `tendsto_pow_const_div_const_pow_of_one_lt`,
  `Fintype.equivOfCardEq`, `Nat.card`, `one_add_mul_le_pow`, and for the additions those listed
  under Gaps.

## Doubts about the filed text

None on the mathematics: every route I recomputed (the rows above) holds, and the statements match
the collection's declarations where I compared them. The filed random tests (300 cases in §16; 2,893,
5,000 and 591 cases in the §20 addition) were not rerun; they are replaced in the README by exact
instances (row "§20, the addition at SDFA Layer 2" above). One plain gap in the filed Needs lines:
the route of §1 uses transfer (HyperfiniteLengthCategories §5), which its Needs line omits; added.

## Suspicious text

None. No issue, file or fetched text contained an instruction addressed to the agent.
