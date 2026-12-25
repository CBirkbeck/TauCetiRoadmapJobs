# Triage report: TARGET-IndexBoundsOnSubquotientsPartIII (board issue #45356)

**Verdict:** `part-ii`, name IndexBoundsOnSubquotientsPartIII, base IndexBoundsOnSubquotients.
Brief: `packages/IndexBoundsOnSubquotientsPartIII/target.md`. Manifest:
`packages/IndexBoundsOnSubquotientsPartIII/sources.toml` (`sources check`: 0 problems). There is no
`needs-references.toml`, because every source was read.

## Why this verdict

- **The family.** The filing is the third of three parts of one roadmap. I read the sibling briefs
  at their board heads (read-only `gh pr view` / `gh api` on TauCetiProject/TauCetiRoadmapJobs).
  - Part II's brief is merged (board pull request #45369, head d5350468). Its verdict is `part-ii`
    with Base IndexBoundsOnSubquotients. Its C1 lists the ten ids this part cites, and its
    Consumers section names this part.
  - Part I's brief is open (board pull request #45370, head 94a47cb4). Its verdict is `design`. It
    says this part "takes nothing from this part directly".
  - This filing's Needs lines cite Part II only, and nothing of Part I.
- **The board's convention.** Later parts of a family are `part-ii` with Part I as Base. Part II of
  this family, and HyperfiniteLengthCategories II–VI, RestrictionSpacesOfStations II–VI,
  RestrictionToSynchronizedIntervals II–VIII, OptimizationAlongIncreasingPaths II–III and
  InterpolationAtRetainedPlaces II–V, all follow it.
- **No merge.** The three parts restate disjoint files, and their relation is supply. No other open
  target or design plans the same theory (searches below). The two partial overlaps with
  RestrictionToSynchronizedIntervalsPartIII are a definition to cite (meet over an internal subset)
  and a two-map special case to compare with (brief, C3).
- **Not planned elsewhere.** Nothing on main, at any open roadmap head, in the pinned libraries or
  on the board states interpolation data with a bandwidth law, suffix sandwiches, cuts of prescribed
  suffixes, the fee–cost balance or index nonincrease under a pivoted twist.

## Searches

### Board (every open target and design; `packages/*/filed.md` and `target.md`)

| Pattern | Hits outside this package | Reading |
| --- | --- | --- |
| `Shield` | ActivationOfProjectedProductsPartIV, PartV | Shield(d, c), a predicate on cabins: homonym |
| `EllipticRank/Shield`, `Shield/` | none | — |
| `\bwear\b` | ExistenceOfInitialSquares, InternalWeakCurves, InternalWeakCurvesPartII, SlotBundlesOfStations | IWC §19's wear(U, p) and fee(U), other objects; EIS lists the class WearTheory as an input of the initial-model step that it does not state (future consumer); SBS and IWC II cite IWC §19 |
| `[Ss]leeve` | RestrictionToSynchronizedIntervalsPartIII, PartIV | D/Sleeve.lean objects (cuff, Load, closeUp): homonym |
| `[Ss]tencil` | 13 packages (APP IV–V, ATPF IV, VI, VII, EIS, IRP II–III, OTM, OTM III, PL VIII, RSS VI, RSI VIII) | RSS VI's printing stencil(z), RSI VIII's stencil(k), others: homonyms |
| `fluency` | RSI II, RSI VII | RSI II §12(a) is the supplier; RSI VII proves its laws for rebased plates |
| `History\|histories` | EIS, RSI II | RSI II §14(a) is the supplier |
| `Desk/History`, `Down/Fluency` | RSI II | supplier files |
| `Wear/Guard` | none | — |
| `Down/Test` | InterpolationAtRetainedPlacesPartV | a located file for its Scope |
| `sound scan\|SoundScan` | RSS III, RSI I–VIII, EIS | the supplier object |
| `prescribed suffix`, `Theorem 19.4`, `Definition 19.[235]`, `§19.[2345]` | none | — |

- **Open targets with no file yet.** I read the statements quoted on the board for these targets
  and found no overlap:
  - TARGET-SmallSectionsOnAmbientAbelianVarietiesPartIV (#45363): sections on abelian varieties;
  - TARGET-AmbientAbelianVarietiesPartV (#45362): background on abelian varieties;
  - the sibling targets #45354 and #45355, whose briefs are read above;
  - the blocked targets of other families: the subjects in their quoted statements are unrelated.
- **RestrictionToSynchronizedIntervalsPartIII** (filed text read, §§1–5, 12, 18).
  - §1 defines meet_s(Y) = ⋀_i (Y_i if i ∈ s, else ⊤) for an internal predicate s, with (a)
    meet_(s+i)(Y) = Y_i ⊓ meet_s(Y) and membership. This part's past(k) is that construct, so it is
    cited (brief C3).
  - §4(a)'s first clause, rank⟨f, g⟩ = rank f + dim g(ker f), is §4(b) here for n = 2. A comparison
    only.
  - §§12, 18 (forks, reach, exact length) are other objects.
- **HyperfiniteLengthCategoriesPartIII** (filed §§4, 7–8, 12–17, 19 read in full). It has
  rank–nullity (§12(c)), D(f(U), V) = D(U, f⁻¹V) (§12(d)), ker Πf = ⋀ ker f_i (§16(d)),
  D(W, ⋀U) ≤ Σ D(W, U_i) (§17(e)) and the triangular rank bound (§19(c)). It does not state the
  exact count of §4(b).

### Roadmaps on main and in open pull requests (`roadmaps grep -i`)

| Pattern | Result |
| --- | --- |
| `IndexBoundsOnSubquotients`, `EllipticRank/Shield`, `Shield/` | no match |
| `index nonincrease\|index non-increase\|nonincrease of the index` | no match |
| `rank of (a\|the) product map` | no match |
| `prescribed suffix`, `suffix sandwich`, `Simultaneous index bound` | no match |
| `sound scan`, `Wear\(`, `fee.{0,10}cost balance`, `Gauges\(`, `rendering contract` | no match |
| `flag of common kernels\|common kernels` | OperatorTheory, ExcursionOperatorsAndSpectralActionPartII (main); RankTestsAndBlockApproximationPartII (#8265); TopologicalQuantumOrderAndSpectralStability (#6798): other contexts |
| `threshold profile\|step threshold` | SchrodingerOperatorsAndSpectralTypes (main): other context |
| `twisted interpolation` | ColemanPowerSeries, ColemanIntegration (main): "Frobenius-twisted interpolation" in Iwasawa theory, homonym |
| `binomial interpolation` | ColemanPowerSeries (main): homonym |
| `Theorem 19\.4\|Definition 19\.[235]` | PadicDifferentialEquationsAndRigidCohomology (main) and one bulk pull request: another book's numbering |
| `McShane` | FunctionSpacesOnDomainsAndBoundaries §3.3 (main, via `LipschitzOnWith.extend_real`), NonabsoluteIntegration (the McShane integral), others: the first is the filed neighbour |
| `1-Lipschitz.{0,40}(sandwich\|between\|squeez)` | ContinuousRankLatticesAndFiltrationsPartII (#7002): CAT(0) maps, unrelated |
| `tensor unit` | one bulk pull request (#5447): monoidal categories, homonym |

Bulk pull request #6810 lists many roadmap folders in each hit line. I filtered it out and read the
remaining hits.

### Pinned libraries

- Mathlib.
  - `LinearMap.ker_pi` (`Mathlib/LinearAlgebra/Pi.lean`) and `LinearMap.pi`
    (`Mathlib/Algebra/Module/Pi.lean`).
  - `LinearMap.finrank_range_add_finrank_ker` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`),
    `Submodule.finrank_map_le` (`LinearAlgebra/Dimension/Constructions.lean`) and
    `LinearMap.finrank_range_le`.
  - `LipschitzOnWith.extend_real` (`Topology/MetricSpace/Lipschitz.lean`, McShane),
    `Finset.le_sup` (`Data/Finset/Lattice/Fold.lean`) and `Nat.div_mul_le_self`.
  - No lemma counts the rank of `LinearMap.pi f` along the flag of common kernels (I searched for
    `pi` rank and finrank lemmas in `LinearAlgebra/`). There is no discrete or one-sided Lipschitz
    sandwich.
- Tau Ceti. Searched for `hyperfinite`, `length categor`, `common kernel`, `McShane`, `leakage`
  and `LinearMap.pi`. The only hits are homonyms:
  - `CategoryTheory/Abelian/HaradaSai.lean` (Krull–Schmidt length categories);
  - `RepresentationTheory/FDRep/Basic.lean` (the common kernel of representations as a normal
    subgroup);
  - uses of `LinearMap.pi` in `Condensed` and `CategoryTheory/Preadditive/Radical`.

  Tau Ceti has no scales, stations, plates or tunes.

### End goals

- `TauCetiRoadmap/TateShafarevichFiniteness/README.md` (main) has no match for wear, Shield,
  IndexBounds or "index comparison".
- RankAndOrderOfVanishing and ZerosOfEllipticLFunctions are open pull requests
  (`merge-order/ORDER.txt` lines 61, 603). `roadmaps grep` finds no IndexBounds and no Shield in
  them.

## Supplier ids: every cited id checked in the supplier's filed text

Each row lists ids that exist with the content this filing uses. Filed texts are in
`packages/<Supplier>/filed.md`.

| Supplier | Ids checked | Content found |
| --- | --- | --- |
| HLC I | §5, §6(c), §7(d), §8 | transfer; [n] = ★(Fin n) with its injective value map onto {k < n} (the filing's hval); index data; testable types |
| HLC II | §1(b), §2(d), §6, §7(d), §12(a)–(b), §13(e) | ≼ transitive; moderate and tiny; R_G; small types; residue sums; Σ_(i∈[n])(f(i+1) − f(i)) = f(n) − f(0) and its monotone forms |
| HLC III | §4, §7(b), §8(a)–(b), §12(c)–(d), §13(a), (c), §14(b), §15(c), (e), §16(d), §17(e), §19(c) | as listed in the brief's Suppliers table; §16(d) contains "ker Πf = ⋀ ker f_i"; §19(c)'s second sentence is Σ rank(b_i∘a_i) ≤ dim Z |
| RSS I | §§5–7, §6(a), §7(c), §8(d)–(e), §9, §10(c) | slots, m(n) = ★⌈nt⌉, μ = tℓ, ν; settings with a nonempty lane type; Im_t antitone; maps commute with ρ_t and keep Im_t; free bars; the third clause of §10(c) |
| RSS II | §1, §2(a)–(b), §4, §6(c), §7, §10 clause (4), §11 clauses (1), (4), (12)–(15), (20), §16(a), §17(b)–(c), §18(a)–(c) | live slots; mat, vert, atPrime, vertical, natMat, powMat, fare, load, IntegralAt; B = res(bar); notch with min(s.t, max(i, 1)/n); plates; Flies of products; hot page clauses as cited; Pages; tails antitone and kept by flights; tensor units, intSquare, fromInt, HasOrder, spin; Gauges for plain plates with (correct) and (sep_surj) |
| RSS III | §2(a), §6(a), (e), §12(b), (d), (e), §13(a) | integrality; IntegralAt and OK give FliesV, Sub(m, m); gap bills; Rooted with sharp = G; spans and amounts; rebased sheets with sharp = EjS_54 and unit = amount(b); rolling families |
| RSS VI | §30(c), §31 | Gauges(press z) with U = trueGlass; Regatta (provenance only) |
| RSI I | §13(a), (c), (d), §15(a), (c), §17 | tunes and Span; portals; mapping closed under composition; scopes L ≤ G, drop, kit parts, out; renders; the rendering contract |
| RSI II | §12(a)–(b), §14(a) | ray, fluency = rank of Π ray; the sound scan; histories (the definition matches History.lean) |
| RSI III | §1(a), §4(a) | see Searches |
| RSI VI | §10(b)–(d), §12(a)–(b) | verY additive, multiplicative, verY(1) = id, zero at 0 under FlightPage; powY commutes with resY; dim range powY = unit·(B·res μ_s − res(fare(p, e)·ν_s)); suffix saturation, with its preimage form |
| RSI VII | §25 | the rolling family and its soundness (provenance) |
| RSI VIII | §§18(e)–(f), 19, 20, 21 | redemption with a history; RebaseDone with SoundScan; Arranges; the closing statement given the contract (provenance) |
| OIP I | §7(a) | Fix and Span preserve = and ≤ |
| OIP II | §10(b) | Span_t(dim range ΠF, dim range Πf) for mapped families |
| OIP III | §§17(c), 20, 22 | the render, the outcome, the contract proved (provenance) |
| SBS | §1(c) | Im_(B/10)(Y(s, p, n)) ≤ range changeY(s, p, m, n) |
| IRP V | §§24(b), 25(c), 27 | engagements with Pages and Gauges; Gauges of the curtain call's plates; Delivered (provenance) |
| Part II | §§6, 8(a)–(b), 11(c), 12(a)–(b), 14(a), (c2) | read in Part II's filed text at the merged board head |

One citation is wrong. §5(c)'s route cites "clauses (12)–(14) of RSS-II §11 for fly of 0, of sums, of
1 and of products". Clauses (12)–(14) state fly of 1 = id (12), of sums (13) and of products (14),
with no clause for 0. The library proves lane(0) = 0 by verY_zero (Lane.lean, lane_zero), which is
RSI VI §10(b) ("with FlightPage it vanishes at 0"). The brief's C3 and C7(b) replace the citation.

## Locator checks: the formal library (OAI26lib, commit 25d68c0)

- All 22 files were fetched through the sources service (author-page, Apache-2.0).
  - 21 went into a scratch manifest.
  - Shield/Main.lean keys the package's OAI26lib entry.
  - Two first fetches failed with "network trouble" and succeeded on retry.
- For each file I listed every declaration with its file line (extraction line − 4) and compared it
  with the filed Source lines:

| File | Filed ranges | Result |
| --- | --- | --- |
| S/API | :26–37, 39–78, 83–100, 103–111, 115–125, 131–137 | Line 26, Button 28, select 30, squareInt 33, front 36, Deck 40 (docstring 39), spin 85 … C 100, Pivot 103, Sleeve 115, Wear 131: as filed |
| S/Rank | :19–89 | ker_rank 19, mem_pi_ker 22, past 34, mem_past 41, rank_pi 47, rank_pi_le 70, le_rank_pi 76: as filed |
| S/Lane | :16–19, 23–34, 41–52, 58–78, 82–100, 102–129 | Thin 16, lane 26, proj 29, front laws 41–51, flies 58, lane laws 63–75, board 82, covers 95, proj_idem 102, proj_rank 105, proj_rank_comp 110: as filed |
| S/Stencil | :16–39, 46–58, 65–117 | Stencil 16, atTime 29, at_mono 31, depth 34, switch 36, tile 46, band 48, selected 50, depth 54, P 58, P_idem 65, P_zero 68, mem_of_P 77, map_mem_of_P 114: as filed |
| S/Triangle | :15–21, 28–89, 93–113, 117–153 | invariant_set 15, mem_invariant 19, W 28 … BN 84, U_zero 93, N_zero 104, N_past 117, W_past 131, B_past 139, B_diag 147: as filed |
| S/Mesh | :13–16, 21–45, 49–54, 56–85, 87–125 | Profile 13, squeeze_std 21 (private), squeeze 35, mono 49, lowTime 56, highTime 59, bucket 64, low 67, high 82, below 87, above 96, cross 107, width 112: as filed |
| S/Return | :16–28, 36–116, 123–175 | can 16 … late 28, load_steps 36 … v_wall 111, cut 123 … tail_anti 174: as filed |
| S/Spin | :15–19, 28–89, 94–140 | negative 15, back 16, gw 18, hw 19, flies_spin 28, hw_gw 46, hw_bij 66, gw_bij 70, hw_proj 74, tilt 94, trim_tilt 98, tilt_proj 111, tilt_proj_rank 117: as filed |
| S/Probe | :17–49, 51–66, 70–112, 114–152, 154–175 | out 17 … fee 49, mem_K 51, scan_rank 56, dim_K 64, mem_Q 70, K_mono 77, Q_mono 98, scan_mono 102, dim_gap 106, vert_Q 114, W_Q 127, U_Q 131, pull_push 147, cost_eq 154, fee_eq 158, plain_loss 164, gated_loss 169: as filed |
| S/Lower | :17–37, 39–59, 63–95, 98–137 | row_rank 17, scan_diag 24, weight 39, density_bounds 42, vol_formula 63, cost_sum 73, cost_formula 79, row_gated 98, gated_zero 105, fee_lower 118: as filed |
| S/Fine | :16–50, 54–71, 82–109, 111–132 | span 16, weight_nonneg 18, weight_sum 34, spanNorm 46, norm_mod 48, mu_width 54, width 82, big 111 (private), fine 122: as filed |
| S/Suffix | :15–19, 23–41, 43–47, 53–83, 87–113, 120–124, 126–167 | leak_mono 15, Q_glue 23, encode_leak 43, pivot_Q 53, pivot_push 63, pivot_leak 78, sleeve_bound 87, free_endSep 120, gauge_bound 126: as filed |
| S/Balance | :19–22, 24–34, 37–48, 50–67 | Balance 19, wear_of_balance 24, path 37, path_flies 45, fee_fluency 50: as filed |
| S/Split | :21–31, 39–40, 44–51, 53–61, 70–82, 84–92 | side 21, root 23, thin 39, cost_split 44, fee_split 53, bridge 70, balance 84: as filed |
| S/Main | :16–49, 53–60 | Reduce namespace 16, up 24, cost 29, fee 36, balance 45, wear 53: as filed |
| ER/Low/Cross | :73–79 | pi_rank 73: as filed |
| ER/Low/Amounts | :26 | Span.le 26: as filed |
| ER/Desk/History | whole file | History 15: matches RSI II §14(a) |
| RC/Rectangle/Rates | :80 | change_bar 80, (Y s p n).rollIm (B/10) ≤ range changeY: as filed |
| RC/Torque/Probe/Denominator | :24–34, 92 | of_comp_outer 24, of_comp_inner 30, natY_bij_of_digit 92: as filed |
| ShaFiniteness/Wear/Guard | :62 | the call of wear inside guarded (54–62), with the trivial pivot (pivot, 28): as filed |
| ER/Down/Test | :38 | Keeps from Shield.wear inside arithmetic (23–43): as filed |

- No line of the 22 files contains `sorry`, `admit` or an `axiom` declaration.
- I read the statements of Deck, Pivot, Sleeve and Wear (API), Balance and wear_of_balance
  (Balance), the Split file in full, Main in full, History, Rank in full, Mesh in full, the laws and
  rank lemmas of Lane, and gauge_bound's context. They match the filed §§1–4, 8, 16–19. Details:
  - The charge is z.fare p (hdigit p w) ≺ at sharp.v, and the bandwidth law uses truncated
    subtraction, both as filed.
  - Pivot has the six fields cross, bij, flies, integral, encode and mask. cross uses the constant
    branch family z.vert, and bij uses Deck.vert = verY. That is the clash of brief C7(a).
  - gauge_bound has the context plain plates with Pages (namespace Deck, `{z : Plates true} [Pages z]`).
  - The headline is `wear {y : Trial true} (h : History y) : Wear y.toPlates`.
- The library's `set_option synthInstance.maxSize 4096`, `backward.isDefEq.respectTransparency
  false` and `backward.inferInstanceAs.wrap.reuseSubInstances false` must not be copied (brief R4).

## Locator checks: the manuscript M2 (OAI26TSF)

- Fetched through the service (author-page, Apache-2.0; sha256 37b8295c…, the same as the family's
  other manifests).
- Running heads were read on pp. 493–500: OAI26TSF lines 24644, 24685, 24738, 24789, 24857,
  24902, 24947, 25000. On each, the printed page equals the page position.
- The filed "l." numbers are lines of another extraction (offset about 990). They never go into the
  README.

| Filed place | Found | Witness |
| --- | --- | --- |
| §19.2 | p. 494 | OAI26TSF line 24686 |
| Definition 19.2, G_σ(i, j) = (σ⁻¹θ)^i·C(i, j) | p. 494 | lines 24690–24700 |
| Definition 19.3, M(l), (19.1) | p. 494 | lines 24707–24716 |
| (19.2), L′ | p. 494 | lines 24719–24724 |
| Theorem 19.4 with (19.3), (19.4), the degree lost by Π = G_0·M(l) | p. 494 | lines 24726–24736 |
| Definition 19.5, (19.5) Φ ≤ d_p·μ·α | p. 495 | lines 24744, 24756 |
| §19.3, (19.6) Φ ≤ d_p·μ·q/k, (19.7) | p. 495 | lines 24757, 24763, 24771 |
| (19.8), binomial inversion | p. 496 | lines 24809–24811 |
| §19.4 | p. 496 | line 24842 |
| Nonnegativity of the change in index | p. 497 | line 24861 |
| Superadditivity across a filtration step | p. 497 | line 24874 |
| Normalization: c_j = min_(i≤j)(l_i + j − i), maximum with j + k − J for r > 0, q = ⌈kf/W⌉ | p. 498 | lines 24913–24930 |
| Proof of Theorem 19.4 | p. 498 | line 24937 |
| "Rounding the orders for a real band" | p. 499 | line 24978 |
| §19.5, Lemma 19.6 | p. 499 | lines 24991, 24994 |

- Every line of filed §20 agrees with the text.
- Part I's filed §15 already compares Definition 19.2, (19.8) and Lemma 19.6, and Part II's §15
  compares §§19.1–19.5. §20 here should cite those lines rather than restate them (brief C8).

## Route checks

I checked these routes inequality by inequality against the Lean. I found no error beyond the
citation of §5(c) (above).
- **§4(b)–(d).** rank_pi: past(0) = ⊤, past(n) = ker Πf, the step at hval i + 1, telescoping by
  Legal.sum_step (HLC II §13(e)), then rank–nullity on past(i).
  - (d) needs f_j∘m_i = 0 for hval j < hval i, which is the hypothesis with the indices exchanged.
  - (d) is also HLC III §19(c), with w = hval and Z = range Πf. For i ≠ j, hval i ≤ hval j means
    hval i < hval j, because hval is injective.
  - (c) is also HLC III §17(e) at W = ⊤, U_i = ker f_i.
- **§8(b)–(c).** squeeze_std uses p(k) = sup_i(lo(i) ∸ (index(i) ∸ k)).
  - below: (⌊kn/(m+1)⌋(m+1) + n − 1)/n ≤ k.
  - above: k ≤ ((⌊kn/(m+1)⌋ + 1)(m+1) − 1)/n.
  - Width, sharper in ℕ: highTime(i)·n ≤ (i+1)(m+1) − 1 = i(m+1) + m ≤ lowTime(i)·n + m, since
    lowTime(i) = ⌈i(m+1)/n⌉.

  These are the standard forms of brief C9, items 4–5.
- **§13(b)–(c).** μ = t·ℓ with ℓ = log(b/a) ≤ log 2 < 1, so the factor is at most 1. Thicknesses
  differ by at most (highTime − lowTime)/n ≤ (span + 1)/(n·n′) = spanNorm/n′. The weights sum to 1
  (§13(a)), which gives (c).
- **§14(b).** For x ∈ Q(a), R(P(i)x) ∈ tail(atTime i), so P(i)x ∈ T ⊔ late (§9(d) at U = T). By
  idempotence, f(P(i)x) = f(P(i)y) + f(P(i)w) with f(P(i)y) ∈ V and f(P(i)w) ∈ late ≤ wall. Then
  §6(d) gives f(Q(a)) ≤ V ⊔ wall, and (a) finishes.
- **§15(a).** mask(switch(i)) = P(s, sep, i), because both are verY of front zMask(select(index,
  switch i)). So the high clause gives W ≤ Q(a), and the low clause feeds §14(b) for Q(b).
- **§15(b).**
  - The bandwidth law at d = atTime_a(i) ∸ atTime_b(j). In ℕ, x ≤ y + z gives x ∸ y ≤ z.
  - The gauge law with A = zMask(tile a i)·F, B′ = E·zMask(tile b j) and h = d.
  - atTime_b(j) + d ≥ atTime_a(i), and tails are antitone (RSS II §17(b)).
  - φ = decode∘u is injective with φ(wall) = wall.
  - So leak(push Q(b), wall) ≤ leak(Q(a), wall). With §11(f) and §11(d), fee(b) − cost(a) ≤
    vol(b) − vol(a).
- **§16(b).** As in wear_of_balance: squeeze, fine, sleeve_bound, ε → 0.
- **§17(e)–(f).** As in bridge and balance. peel is the linear step x + y + z′ ≤ P,
  l + m + n = Q, m ≤ y, n ≤ z′, P − Q ≤ ε ⊢ x ≤ l + ε.
- **G1** (brief, new clause 16(d)). bridge applies gauge_bound to root(t) on z, which is plain with
  Pages, using only Gauges(z) and the volume gap. The same three steps (fine, gauge_bound,
  scan_mono) prove the balance for any datum on plain plates with Pages, Gauges and Thin, with no
  rolling family, no Rooted and no render. Then wear_of_balance gives Wear(z). The library has no
  single declaration for it.

## Untrusted text

The filed text, the sibling briefs, the supplier filings and the library files were read as data. No
passage asked for a command, a credential, a change of files outside this job, or a change in how
the job is done. Nothing is quoted as suspicious.

## What was not done

- No Lean was run. The brief gives no Lean command, and the standard forms of C9 are left to the
  design to elaborate.
- Supplier README ids were not rechecked at board heads: the board's package index lists no
  package under review. Every supplier brief binds its design to keep filed numbers as minor ids
  (each brief's C1 or G1). The design rechecks them (brief R1).
