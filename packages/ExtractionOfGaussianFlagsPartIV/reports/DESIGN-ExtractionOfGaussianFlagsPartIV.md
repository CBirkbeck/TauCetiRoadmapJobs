# Design report: DESIGN-ExtractionOfGaussianFlagsPartIV

**Written:**
- `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`: the design in README form;
- `packages/ExtractionOfGaussianFlagsPartIV/design/plan.json`: the same plan as data (7 layers, 22 targets, 40 tests, 2 gaps);
- `packages/ExtractionOfGaussianFlagsPartIV/sources.toml`: `cited_for` and the OAI26lib locator moved to the new ids; no key added or removed (`sources check`: 0 problems).

No text is missing; `needs-references.toml` is not written.

## What the design covers

Part IV of the six-part family of ExtractionOfGaussianFlags, a `part-ii` on it (`parent` = ExtractionOfGaussianFlags). It carries all twenty filed sections, with their clause letters, as sections L.k (§k of the family = section k of Layer L), in the filed layer grouping:

| Layer | Sections | Mathematics |
| --- | --- | --- |
| 0 | 0.21, 0.22 | the quotient of a lattice by an isotone valuation with values in a linearly ordered abelian group modulo a convex subgroup (the filed addition to ContinuousRankLatticesAndFiltrationsPartIII); the stop lemma over any linearly ordered field |
| 1 | 1.1 | bends, the grading bill and the averaged loss of shifted bins |
| 2 | 2.2–2.7 | boards and their four conditions; the fast power; the choice of a mask and a radius; the zoom; grids and dragged families; the bundle theorem |
| 3 | 3.8–3.10 | the grading bill of a board, the brake, the choice of bins; floats and nests; the grounding theorem |
| 4 | 4.11–4.14 | injective doubling and Fano in Sub V; the modular quotient of cut arrays and marks; the stop lemma on Bool³; the pivot theorem |
| 5 | 5.15–5.19 | sides, splices, tight sectors and rolls; the pivot sector; sampling and stacking; the reset and locating; Produces |
| 6 | 6.20 | the first half of the extraction theorem |

Headlines: 5.19(b) (Produces) and 6.20 (Fields from equipment and no port), as filed; the general 0.21 and 0.22, and the lattice form of Fano's theorem for ProjectiveConfigurationTheorems.

The README follows the sibling designs of HyperfiniteLengthCategoriesPartIII and PartVI for the numbering convention (a table from the family's §k to L.k), for citing board-only suppliers in L.k form, and for the Formal-statements bullet.

## Suppliers and their state

| Supplier | State | Cited as |
| --- | --- | --- |
| HyperfiniteLengthCategories, PartII, PartIII, PartIV, PartVI | accepted board designs; in the merge order (lines 527–533); not on main, no open pull request | their L.k ids, read from the designs on the board (checked clause by clause, below) |
| SamplingFromExpandingNets | open pull request (head 095dbb5); merge order line 620 | §1.2(a) (balanced maps), resolved by the section check |
| ContinuousRankLatticesAndFiltrationsPartIII | open pull request (head 941929c); merge order line 7 | §§2.1, 3.1, 3.2 (and §3.3 in prose), resolved |
| ProjectiveConfigurationTheorems | on main | §1.3 in prose; "Layer 1 (its section on the lattice form of Fano's theorem)" on Needs lines, for the section the package adds |
| CATZeroSpaces | on main | §1.1, in a classification only |
| ExtractionOfGaussianFlags, PartII, PartIII | board targets with triage, no design; not in the merge order | L.k ids derived from the layer grouping their triages recommend (Part I: L1 §§1–2, L2 §§3–9, L3 §§10–14; Part II: L1 §§1–2, L2 §§3–8, L3 §§9–11, L4 §§12–15, L5 §§16–26; Part III: L1 §§1–8, L2 §§9–17); the Conventions say that a citation means the section the family numbers k, whatever id it takes |

Clauses checked in the supplier designs on the board, before citing: HyperfiniteLengthCategoriesPartII §§1.2(c)–(d), 2.6(a)–(b), 3.8(e), 4.12(a)–(d), 5.14(a)–(f); HyperfiniteLengthCategoriesPartIII §§0.21, 2.7, 2.8, 3.9(b)–(c), 3.13(a), 3.14(a)–(b), 4.15, 4.17(c)–(d); HyperfiniteLengthCategoriesPartIV §§1.2(c), 1.3(a), 1.4(d), 2.5(f), 2.6(b), 2.7(a), 3.8(d), 3.9(a), 3.10(c)–(d), 3.11(c); HyperfiniteLengthCategoriesPartVI §§2.5(d), 2.7(a), 3.10(b), 4.11, 4.13(a)–(e), 4.14(a)–(d), 4.15(a)–(d), 4.16(a)–(d); HyperfiniteLengthCategories §§2.5, 3.6, 3.7 (ℝˢ a linearly ordered field), 3.8(b), 4.9; SamplingFromExpandingNets §1.2(a); ContinuousRankLatticesAndFiltrationsPartIII §§2.1(a)–(h), 3.2, 3.3 at the head of its pull request; the filed texts of Parts I–III at §§4, 5, 7, 8 (I), 11, 15, 26 (II), Conventions, 1, 4, 8–11, 15–17 (III).

Every filed HLC citation keeps its section number: the HyperfiniteLengthCategories designs number filed §k as L.k with the same k (HyperfiniteLengthCategoriesPartVI §3.10(b) is d² = pair + pair − 2pair, §4.13(b) the CN inequality, §4.16 the bins with ht, err, center, line, part and trim, as the filed text says). One filed citation moved: "the addition to [ContinuousRankLatticesAndFiltrationsPartIII's] Conventions written in HLC-III §8" is HyperfiniteLengthCategoriesPartIII §0.21 in that design ("'The addition ... written in §8', as the family cites it, is 0.21", its Conventions).

## Notions moved down, planned-here statements and proposed Part IIs

- No notion is moved down from a later roadmap: Parts V and VI and VerticalFluxReduction are consumers only, named in prose.
- 0.21 (the filed addition to ContinuousRankLatticesAndFiltrationsPartIII, "a section after §3.3") is planned here: its owner is still an open pull request, and the brief plans such a statement in this roadmap, in a section that says where it belongs (0.21 says it belongs after §3.3 there). ExtractionOfGaussianFlagsPartV and VerticalFluxReduction, which the triage records as citing "the addition written in Part IV §12", find it at 4.12(a) → 0.21. plan.json gap `valuation-quotient-convex-subgroup`, supplier ExtractionOfGaussianFlagsPartIV, section Layer 0.
- The lattice form of Fano's theorem is a supplier addition to ProjectiveConfigurationTheorems (on main), at the end of its Layer 1; its full statement, route, Checks and Lean signature stand under "From TauCetiRoadmap.ProjectiveConfigurationTheorems". plan.json gap `lattice-form-of-fano`.
- Proposed Part IIs: none.

## Ownership against open work

- `roadmaps overlaps ExtractionOfGaussianFlagsPartIV`: no roadmap of that name on main or in an open pull request; nothing to overlap.
- `roadmaps grep -i --readme-only` (main and all open heads; the very large multi-roadmap pull requests ignored): `located cube`, `stop lemma`, `cut arrays?`, `shifted bins`: no match. `isotone valuation`: only ContinuousRankLatticesAndFiltrationsPartIII (#7443 head), which has the real case only (§3.3). `convex subgroup`: only unrelated hits (quasiconvex subgroups, valuations). `Fano.{0,60}(lattice|subgroup|halving)` and `(lattice|subgroups?).{0,60}Fano`: bibliography entries and Fano varieties, no lattice inequality.
- Pinned libraries: Mathlib has `IsModularLattice` with instances on `Submodule`, `AddSubgroup` of a commutative group and `OrderDual`, and none on products; no Fano-type lattice inequality in Mathlib or Tau Ceti (the Tau Ceti hits are the minimax Fano method and bibliographies). Tau Ceti has `TauCeti.ConvexSubgroup` with the quotient order (multiplicative), no lattice quotient by a valuation.
- So this roadmap owns boards, winners, zooms, grids, nests, floats, marks, hits, piers, rolls, docks, the reset, 0.21 and 0.22, as the triage found.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.21(i) transitivity | Λ = ℤ, N = 2ℤ, chain 0 < a < b < c with val 0, 1, 2, 3 | rel(c, a) = 3 − 1 = 2 ∈ N, rel(a, b) = 0, rel(c, b) = 3 − 2 = 1 ∉ N | fails without convexity; convexity is in the hypotheses | Check added |
| 0.21(ii)–(iii) | Λ = ℝ × ℝ lexicographic, N = 0 × ℝ, chain with val (0,0), (0,1), (1,0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; v̄ = 0, 1 in Λ/N ≅ ℝ | two classes, v̄ strictly increasing | Check added |
| 0.21 vs comparison of values | lines ℓ₁ ≠ ℓ₂ of K², Λ = ℤ, N = 0 | val equal (1, 1); rel(ℓ₁, ℓ₂) = 1 − 0 = 1 | classes distinct, as (ii) says | Check added |
| 0.21 degenerate | N = Λ; N = 0 with the pentagon of ContinuousRankLatticesAndFiltrationsPartIII (values 0, 1, 1, 1, 2) | N = Λ: one class, Λ/N = 0; pentagon: rel(a, c) = 1 − 1 = 0 = rel(c, a), classes {0}, {a, c}, {b}, {1} | agrees with §3.3 there | none |
| 0.22 | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂w | (xor): x ⊕ y ∈ span; (ind): nonzero combinations of a basis are nonzero; Φ(e₁₂₃, 8/10) ≠ 0 | conclusion fails when Fano fails: the hypothesis is needed | Check added |
| 0.22 thresholds over any ordered field | K = ℚ | 2·(3/10) + 1/20 = 13/20 ≤ 4/5; 2·(1/10) + 1/20 = 1/4 ≤ 3/10 | route uses only these | generality: ℝˢ → any linearly ordered field (0.22 added) |
| 0.22 bases | (e₂₃, e₁₃, e₁₂₃), (e₁₂, e₁₃, e₂₃) | determinants over 𝔽₂: 1 and 0 (e₁₂ ⊕ e₁₃ ⊕ e₂₃ = 0); every basis used in the route has determinant 1 | route sound (checked against Reef/Trio.lean, stop) | none |
| 1.1(a) identity, bend ≥ 0, quadGap bound | three lines ℓ₁, ℓ₂, ℓ₃ in a plane, X = 1_ℓ₁, Y = 1_ℓ₂, Z = W = 1_ℓ₃ | bend = 1/2; d(mid, Z)² + 2bend = 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap(X, Z, Y, Z) = 8 − 2 = 6 ≥ 4·bend = 2; reversed sign gives −1/2 | holds; wrong sign excluded | Checks added |
| 1.1(a) clamp, d₁ | a > b: clamp(Z, a, b) = const_b; X = const_1, Y = const_(−1) | bend(·, ·, const_b) = 0 ≤ bend; mid = const_0, d₁ = 0 ≤ dim V | holds | none |
| 1.1(b) | bins with n = 0 | single slice (⊥, ⊤), lo = ⊥, fat(⊥) = 0: left side 0; trim Z = const_a and excess(X, const_a, r + ht) ≤ excess(X, const_a, r) as ht ≥ 0 | holds | Check added |
| 1.1(c) | ht > 0 needed for /ht; edge bound at Z = X, W = Y | quadGap(X, Y, X, Y) = 4d(X, Y)², loss_g(X, X, U) = 0: loss_g(X, Y, U) ≤ 4d², consistent with loss ≤ d² | holds | none |
| 2.2(c) | dim V = 1, X = const_1, Y = 0, r = 1/2 and r = 0 | ex(1/2) + ex(−1/2) = 1/4 + 9/4 = 5/2 = 2(1 + 1/4); at r = 0: 2D = 2; D = 1 ≤ 2·(1/4) + 2·(1/4) = 1 | holds, the bound attained | witness and Check added |
| 2.2(d) | the sizes | |Reed|ₕ = 2^60·β^1502·Slack_700000001 ≤ β^1504 ≤ Slack_695000000 | holds by (S2) | Check |
| 2.3 | n = 0, 3, 4; exponent 2; exponent idx^600000000 | 10^6·flex(0) = 0; ⌊3/4⌋ = 0; 4^wind ≥ 4^10 ≈ 1.05·10^6; with n²: 10^6 > 16; log₂ flex(β) ≈ wind·Qbits_510000000/idx^700000000 | holds for wind = idx^800000000, fails for the two wrong exponents | Checks added |
| 2.4(c) | the constant; n = 0; |S|ₕ bound | c₀ = 8·(4·10^6)² = 1.28·10^14; prize(S, 0) ≤ 2^200(r dim V)²/(Q_0²(|S|ₕ+1)) < (r dim V)²/c₀; c₀·2^200·(β + 1)² ≤ Slack_700000001·β² | holds | Checks added |
| 2.4(c) last clause | x/dim V ≤ μ = r/res(β)^37 | κ_R²x/ϖ = x/echo ≤ √c₀(β + 1)/res(β)^37 ≤ res(β)^(−35), water-tiny by (S2) | holds | Check added |
| 2.5(b) | n = 3, 5 | (3 + 1/Q_0)/(1/Q_0) = 3Q_0 + 1 ≤ 4 + 3Q_0; (5 + 1/Q_0)/(1 + 1/Q_0) ≤ 5 | holds; the factor Q_0 is forced at n ≤ 3 | Check added |
| 2.5(a) | κ_R·res(amp) = 1 | ex(zoom(S), zoom(∅), 1) = κ_R²·echo(S, n) = ϖ | holds | Check added |
| 2.6(a) | A = K = on = {1}, B = {1, 2}; on = ∅ | write(read x) loses the bit at 2; |block S|ₕ = |S|ₕ·0 = 0 | read∘write = id only one way | Check added |
| 2.7(a) | sizes | extent·|A|ₕ ≤ β³; (extent + 1)|f|ₕ ≤ 2β³ ≤ β^100 | holds by (S2), (S3) | Check |
| 3.8(b) Ridge | (water, 509999960), (water, 509999990), (wave, 509999930) | Q_509999962 water-moderate; Q_509999992 not water-moderate; Q_509999932 wave-moderate, locTier ≤ QS_509999930 | first and third hold, second fails | Check added |
| 3.8(c) choice of k | c₁ = v(ledgerD)(1 + val c)(1 + 1/val m), k = ⌈c₁⌉ | err·dragFee/m ≤ (b/k)·val c/val m ≤ b/v(ledgerD), T-tiny for T < ledgerD and b T-moderate | holds | none |
| 3.9(b)–(c) | n = 0, k = 2 | Nest = V², dim = 2 dim V; d(sewBox X, sewBox Y)² = 2d(X, Y)²; excess doubles | Float(sewBox, 1) fails, Float(sewBox, 2) holds | Checks added |
| 3.10 | b = 1; n = 0 | −1 + n·grain ≥ 1 for n ≈ 2Q_509999970; n = 0: sewBox(Z) = pi shift(Z, 1) within [0, 2] | grounding needs the covering bins | Check added |
| 4.11(a)–(b) | 𝔽₂³, ℤ³ (coordinate lines, line of (1,1,1)); 𝔽₂³ and ℚ³ (coordinate planes, x₁ + x₂ + x₃ = 0) | right side of the first = even-sum vectors, (1,1,1) has sum 3; dual: joins x₂ = x₃, x₁ = x₃, x₁ = x₂ meet in the line of (1,1,1) ⊄ X over 𝔽₂; over ℚ the joins x₂ + x₃ = 0 etc. meet in 0 | Two and halving needed; both inequalities fail without them | Checks added |
| 4.11 vs ProjectiveConfigurationTheorems §1.3 | four points in general position, 2 ≠ 0 | the three meets are the diagonal points, not collinear, span the plane | consistent | Check added |
| 4.12(a) | dim V = 1, one index, m = 1 | Lk(⊤, ⊥) = 1, Lk(⊥, ⊤) = 0 | ⊥ < ⊤ in Shoal | Check added |
| 4.12(b) join bound | X = Y = const_(3/8), t = 3/4, s = 3/8 and s = 1/2 | at s = 1/2 the cuts are ⊥ while (X + Y)_(3/4) = ⊤: Lk = 1 | 2s ≤ t is needed | Check added |
| 4.12(b) nearness | atoms with x ≥ t, y < s, s + strip ≤ t | (x − y)² ≥ strip² = 10^(−6), so avg lk ≤ 10^6·D | holds | none |
| 4.12(c) | which leakages the hits bound | topHit ⊇ dim(X_strip ⊓ Y_strip), lk(Y_strip, X_(−strip)); bottomHit ⊇ lk(X_strip, Y_(−strip)), lk(⊤, X_(−strip) ⊔ Y_(−strip)) | exactly the four leakages of the two conclusions | none |
| 4.13(c) | basis vs non-basis; braid | non-basis: 4^|R| patterns against 8^|R| tapes, no permutation; braid²(1,1) = (1,1); key(braid u) = (u₁ ⊕ u₂, u₂, u₃) | holds | Checks added |
| 4.14(b) thresholds | s = 1/10, t = 1/4; threshold 1/10 of (ind) | 2s + 9·strip = 0.209 ≤ 0.25; 1/10 − strip − upcost = 0.096 ≥ 0.001 | holds | Check added |
| 4.14(b) loud | y = 0, r = 2, x = 3/2 and x = 1/2 | (1/2)² = 1/4 ≤ 2·4; x = 1/2 gives 0 | holds; r = res(Q_2)/2 is pebble-moderate | Check added |
| 5.15(a) | constants; start = 0 for plus | (strip − grain)² ≈ 9.98·10^(−7) ≥ 10^(−8); (10^(−4) − grain − 10^(−6))² ≈ 9.8·10^(−9) ≥ 10^(−10); start = 0: y = const_0, z = 0 gives dim obj = dim V > 0 = 10^10·excess | holds; start = 0 would break the mass bound | Check added |
| 5.15(b) | s = ∅ | splice(∅, y, x) = x: identity reads avg_y avg_x F(x, x) = avg_x F(x, x) | holds | Check added |
| 5.15(c) tightness of slices | one slice of a slicing | each term of Σ_i excess(see_i X, see_i Y, r) ≤ excess(X, Y, r) is ≥ 0 | holds | none |
| 5.16(c) | Ridge(wave, 509999930); b = 1/10000 | wave-moderate and not wave-tiny; Weir at QS_509999930 = beach | holds | none |
| 5.17 | K a point | W = obj(t), dim W = wt(t), D = tick, Γ = rock, p = 1 | holds | Check added |
| 5.18(a)–(b) | a = b = ∅; tails at i = 100, 509999900 and 509999990 | change 0 at ∅; pebble ≤ QS_i ≤ locTier < wave for 100 ≤ i ≤ 509999900; grain² = Q_509999970^(−2) is wave-tiny, not water-tiny | the LocStep range is what the route reaches | Checks added |
| 5.18(c) | located-cube clauses of ExtractionOfGaussianFlags §2.7(a), one by one | X(∅) = 0 by block ∅ = ∅; gate through push focused; perm through move; flat through blocks and Away; signal through singleton blocks; growth and tails through |block a|ₕ = |a|ₕ | every clause covered | none |
| 5.19(a) | |A|ₕ, |f|ₕ | |U|ₕ + 3; push(w, σ) fixes the three new points, braid does not, push(w, ·) injective: |f|ₕ = |l|ₕ + 1 | holds | Check added |
| 6.20 | Fields asks G ≤ H, equipment gives G < H; ledgerD ≤ G from equipment | — | holds | none |
| Context | every statement's standing hypotheses | 4.12: I testable nonempty, m > 0 stated; 0.22: `OrderBot` and Fano for all quadruples stated; 2.2: A small at locTier stated; 2.6(b): "reads its masks" ties X to the masks | in scope | none |
| Conventions, mark witness | const_(1/2), dim V = 1, m = 1 | mark at 1 ≤ ⊥; at 1/4 the cut is ⊤ of dimension 1 | direction pinned | witness |
| (S1)–(S3) | grain, β, locTier types | 1/Q_509999970 wave-tiny, not water-tiny; β > water-moderate; Slack_700000001·q ≤ β | hold by HyperfiniteLengthCategoriesPartII §5.14(b)–(d) | none |

Duplication by object: the pinned libraries have none of the objects; Mathlib's `IsModularLattice.sup_inf_le_assoc_of_le` is used for 4.13(a), not restated as a target of its own (4.13(a) is a filed statement, kept and routed through it).

## Gaps

| Slug | Supplier, section | Needed by | Note |
| --- | --- | --- | --- |
| lattice-form-of-fano | ProjectiveConfigurationTheorems, Layer 1: configuration theorems over a division ring | 4.11 | general: abelian group, lattice of subgroups closed under ∩, + and halving; instances: modules with 2 a unit, odd finite abelian groups |
| valuation-quotient-convex-subgroup | ExtractionOfGaussianFlagsPartIV, Layer 0 (0.21) | 4.12 | belongs after ContinuousRankLatticesAndFiltrationsPartIII §3.3; owner still an open pull request |

## Sources

- OAI26TSF: the cached extraction, read at §13.2 (p. 352) and §13.2.5 (pp. 361–365), witnesses OAI26TSF line 17534 (§13.2), 18018 (§13.2.5), 18026 (Definition 13.11), 18069, 18136, 18203 (the paragraphs) and 18214 (Definition 13.13). Page markers agree with the printed pages given by the manifest's version note. The comparisons of 2.4, 2.7, 3.10, 4.11, 4.14, 5.16, 5.18 and 6.20 are checked against these paragraphs.
- OAI26lib: Fields.lean (the keyed file) and, fetched through the sources service into scratch manifests at commit 25d68c0 (one per file, not added to the package manifest, the same work as the key OAI26lib): Grade/Pay.lean, Reef/Two.lean, Reef/Trio.lean, Reef/Shoal.lean, Reef/Mark.lean, Reef/Chime.lean, Reef/Produce.lean. Their statements match 1.1, 4.11, 0.22/4.13(a)–(b), 4.12(a)–(b), 4.14 and 5.19 as written (for instance Pay's loss bounds carry 16r·(bill/ht); Trio's stop has the thresholds 1/10, 3/10, 8/10 and the bases used in the route; Two's Fano is the filed inequality; Produce's augment gives |f| ≤ |l| + 1). The other files named at the locators (Surf, Ex, Drop, Ramp, Contest, Winner, Zoom, Wake, Route, Grid, Drag, Bundle, Brake, Float, Center, Overlap, Beam, Span, Side, Splice, Roll, Pivot, Cool, Dock, Reset, Locate) were not opened in this design; their declaration names are the filed ones, and the triage checked eleven files at the commit.
- Sources I could not read: none needed.
- Statements new with the source: OAI26TSF and OAI26lib are the only references. Boards, the contest and the zoom, grids and dragged families, nests and floats, the brake and the choice of bins, marks, hits and Quiet, the stop lemma, the pivot theorem, rolls, docks, the reset, and the proofs of Produces and of the first half are the collection's own. 0.21 is written here; its real case with N = 0 is ContinuousRankLatticesAndFiltrationsPartIII §3.3, which carries that roadmap's classical sources. The lattice form of Fano's theorem is written here with its route; its classical counterpart is Fano's theorem on diagonal points, ProjectiveConfigurationTheorems §1.3, with the sources cited there. The CN inequality enters through HyperfiniteLengthCategoriesPartVI §4.13(b), classified against CATZeroSpaces §1.1.
- Suspicious text: none found in the filed text, the triage or the fetched files.

## Dependency check and section check

Dependency check (`gate --candidate`):

```
candidate: ExtractionOfGaussianFlagsPartIV is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 801 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 110 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 110 findings are `UNRESOLVED: ... <Roadmap> §x: no roadmap has that name`, for the eight board-only suppliers, for instance `UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/README.md:89: HyperfiniteLengthCategoriesPartIII §0.21: no roadmap has that name`. By roadmap:

| Roadmap | Findings | State |
| --- | --- | --- |
| HyperfiniteLengthCategories | 10 | accepted board design, in the merge order, no pull request |
| HyperfiniteLengthCategoriesPartII | 17 | same |
| HyperfiniteLengthCategoriesPartIII | 10 | same |
| HyperfiniteLengthCategoriesPartIV | 12 | same |
| HyperfiniteLengthCategoriesPartVI | 27 | same |
| ExtractionOfGaussianFlags | 13 | board target, no design |
| ExtractionOfGaussianFlagsPartII | 5 | board target, no design |
| ExtractionOfGaussianFlagsPartIII | 16 | board target, no design |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no UNRESOLVED line for a roadmap on main or in an open pull request (ContinuousRankLatticesAndFiltrationsPartIII, SamplingFromExpandingNets, ProjectiveConfigurationTheorems and CATZeroSpaces all resolve). The accepted design of HyperfiniteLengthCategoriesPartVI, run through the same check now, gives 95 findings of the same kind for its board-only siblings: the check reads only main and open pull requests, so citations of the family's board designs are unresolved until those reach a pull request. I believe these are not defects of the README; they resolve when the suppliers are submitted.

Further checks: `signs` on the README: 0 problems. `roadmaps resolve`: the only leads are the eight board-only suppliers (layer citations of the Conventions line); Lean names found nowhere: none. `sources check`: 0 problems. plan.json: every target has the nine fields, every prerequisite is of the five kinds, every `target:` and `gap:` resolves. The README has no `$`, no LaTeX delimiter and no machine path.

## Filed text

| Filed section | Where | Carried |
| --- | --- | --- |
| Scope (six parts, headlines, layers 1–6) | Summary; How to read the build; Conventions (numbering); Scope and ownership | reworded; layer grouping kept, sections renumbered L.k by the numbering table |
| Statuses (T1, closed terms, the two additions general) | Conventions (Sources and statuses); every section's Status line | same (2.2 and 5.15 say T1 and name their definitions) |
| Owned elsewhere; notation | Conventions (other parts, standing data, mean squares, smallness, notation, words); Exact supplier contracts | reworded; ids in L.k form; filed letters renamed where one letter had several objects (Notation table) |
| Sizes, (S1)–(S3) | Conventions (Sizes) | same |
| §1 | 1.1 | same, reworded (flag T renamed U) |
| §2 | 2.2 | same, reworded (permutations σ, π) |
| §3 | 2.3 | same |
| §4 | 2.4 | same, reworded (gain → κ, mass → ϖ, C → c₀, file f → φ) |
| §5 | 2.5 | same, reworded |
| §6 | 2.6 | same, reworded (row bijection → ι); SEN §2(a) cited as SamplingFromExpandingNets §1.2(a) |
| §7 | 2.7 | same, reworded (the menu g → f) |
| §8 | 3.8 | same, reworded (price → c₁, its quotient → q₁) |
| §9 | 3.9 | same, reworded (the flag p → Z) |
| §10 | 3.10 | same, reworded (t → m′) |
| §11 | 4.11 | same; the addition to ProjectiveConfigurationTheorems cited as the section the package adds to its Layer 1 |
| §12 | 4.12 | same, reworded (loss(a, b) → Lk(a, b)); the addition to ContinuousRankLatticesAndFiltrationsPartIII moved to 0.21 (its owner is an open pull request); "the addition to its Conventions written in HLC-III §8" cited as HyperfiniteLengthCategoriesPartIII §0.21, where that design placed it |
| §13 | 4.13 | same, reworded (forms a–g → e_S, C → Φ, pair → duo) |
| §14 | 4.14 | same, reworded |
| §15 | 5.15 | same, reworded (sides σ → ω, shifts q → p) |
| §16 | 5.16 | same |
| §17 | 5.17 | same |
| §18 | 5.18 | same, reworded (LocStep's b → ν) |
| §19 | 5.19 | same |
| §20 | 6.20 | same |
| Addition after ProjectiveConfigurationTheorems §1.3 (in §11's Needs) | Exact supplier contracts, From TauCetiRoadmap.ProjectiveConfigurationTheorems; plan.json gap | same, as a supplier addition; the Check on 𝔽₂³ split into the first inequality (lines) and the second (planes) |
| Addition after ContinuousRankLatticesAndFiltrationsPartIII §3.3 (in §12's Needs) | 0.21 | moved: planned here (owner in an open pull request); statement same, Γ written Λ |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources; licence | References; sources.toml | M2 cited by printed number and page, not by lines of build/main.tex; the library by file and declaration |

## Beyond the filed text

- 0.22, the stop lemma over any linearly ordered field (the filed 4.13(b) is its case K = ℝˢ), added for generality and statable at the pins.
- Layer 0 as the home of 0.21 and 0.22.
- The numbering table, the supplier-numbering convention, the notation table, the conventions with witnesses, and the Formal-statements bullet.
- Checks: 40 in plan.json, among them the Fano-failing family for 0.22, the convexity and lexicographic Checks of 0.21, the dual-Fano failure over 𝔽₂³, the join-bound and threshold Checks of 4.12 and 4.14, and the start = 0 Check of 5.15.
- Downstream consumers, Scope and ownership, and Exact supplier contracts.

## Doubts about the filed text

- No filed statement was found false. Each route was recomputed at the instances of the table; the routes of §§1, 11, 12(a), 13(b) and 19 were also checked against the library files named above.
- Parts I–III of the family have no design yet. The citations of them follow the filed section numbers through the L.k grouping their triages recommend; should a design group them otherwise, the Conventions sentence makes the citation mean the section the family numbers k.
- The statuses "proved in the collection's Lean development" are carried as filed. I opened eight of the thirty-odd library files named at the locators; the others were not opened here.
