# GATE-EntropyProfilesAndGaussianModels~1: answers to the human review of the roadmap pull request

Head before: `ab2688a`. Head after: `8d0aab17a` (one commit, `TauCetiRoadmap/EntropyProfilesAndGaussianModels/README.md` only; `Suggested.lean` unchanged).

Comments answered: review-6407058284 (igor-kortchemski, an AI-assisted review). It makes seven distinct
requests, numbered H01–H07 below in the order they appear. Its opening paragraph, its "Coverage" and
"Not checked" paragraphs and the remark that the direct proof "also supplies Part II §8.3" state findings
and make no request of this roadmap. comment-7834754101 (igor-kortchemski) only swaps the labels
`awaiting-review` → `awaiting-author` and carries no mathematical point. The review contains no instruction
outside the job (no command, credential or change of tooling). Nothing in it is flagged as suspicious.

## H01 (igor-kortchemski) — applied

§9.7: the old route said that the one-sided derivatives of icr in the shift of an identity column are both `1 + rank(pr_j D) − rank(D)`, and that atomless labels make the limit differentiable. Both claims are false. The reviewer's instance gives `f(h) = icr((1 1), (const_0, const_0), (0, h)) = max(0, h)` by 9.3, with slopes 0 and 1 at h = 0, while the formula gives 1 + 0 − 1 = 0. The `const_0` columns have atoms whatever the labels in A are. The route (README `### 9.7`, around line 1110) is replaced, in my own words, by the direct argument the reviewer proposed.

- *Encoding.* A step (a, ℓ) becomes label a at shift −ℓ, and a W-column becomes `const_0` at shift 1.
- *One block.* All m identity columns are added at one shift h. Then `f(t) − f(s) = ∫_(s,t] (m − r(b)) db`.
- *Secants.* For every δ > 0, `m − (f(δ)−f(0))/δ ≤ r(0) ≤ m − (f(0)−f(−δ))/δ`.
- *Limits.* Pass to the limit at fixed δ, then let δ → 0, using the continuity of r at 0 (ContinuousRankLatticesAndFiltrations §1.2(c), §4.2, §10.2; RealisationOfMatrixRankFunctionals §1.3 for monotonicity).

I checked each step:

- the column filtration is W^ρ for b ≤ h and the v-span for b > h, because `(const_0)_(b−h) = W` iff b ≤ h;
- m − r increases, which gives both secant inequalities;
- for b < 1 the W-columns stay W.

Follow-on changes:

- *Needs:* of 9.7 is now `9.2; 9.3, used by a Check only; RealisationOfMatrixRankFunctionals §1.3; ContinuousRankLatticesAndFiltrations §1.2, §4.2, §10.2`. The old one was `9.4, 9.6; … ; Mathlib ConvexOn.slope_mono_adjacent`.
- The route is complete, so Conventions → Routes now lists "two exceptions" (7.3(a), 7.4) instead of three.
- The Layer 9 Dependencies line now reads "9.7 uses 9.2 and RealisationOfMatrixRankFunctionals §1.3".
- The Mathlib contract line for `ConvexOn.slope_mono_adjacent`, now unused, is deleted.
- The RealisationOfMatrixRankFunctionals §1.3 contract now says "used in 9.1, 9.2 and 9.7".
- A negative-control Check "*Constant columns have atoms*" records the reviewer's instance.

The statement of 9.7 is unchanged. It is true, and the new route proves it.

## H02 (igor-kortchemski) — applied

The supplier lists now put `§` before every id, e.g. §6.1 `*Needs:* ContinuousRankLatticesAndFiltrations §1.3, §7.1, §7.2, §8.1` (was `… 1.3, 7.1, 7.2, 8.1`), and §9.7 `… §1.2, §4.2, §10.2`. The rule appears in `.github/scripts/README.md` of the content repository: a list after a name is read as that roadmap's only when the name governs the list (`Name §a, §b`); otherwise a bare id can fall back to the README's own section. Here 7.1, 7.2 and 8.1 are also sections of this roadmap. This is also the form the roadmap already uses for EntropyAndSourceCoding §1.4 and ProbabilisticAndMetricNumberTheory §5.1a.

Lines changed:

- all 16 `*Needs:*` lines that cite ContinuousRankLatticesAndFiltrations, its Part II, RealisationOfMatrixRankFunctionals or GaussianTailsAndOrthantProbabilities: 6.1, 6.2, 7.1–7.4, 9.1–9.7, 10.2–10.4;
- the Dependencies paragraphs of Layers 6, 7, 9 and 10. In Layer 7, "7.4 uses 7.2 and 12.3–12.4 there" became "… ContinuousRankLatticesAndFiltrations §12.3 and §12.4". In Layer 10, "4.1–5.1" became "§4.1, §4.2 and §5.1", which matches the 10.2 *Needs:* line.

A grep after the change finds no bare supplier id left in any *Needs:* or Dependencies line. I did not run the goal reader, so the reviewer's count of 44 restored edges is not reproduced here. The gate's depcheck reads 136 edges with 0 problems.

## H03 (igor-kortchemski) — applied

The *Needs:* of §10.3 now ends `GaussianTailsAndOrthantProbabilities §2.4, used by a Check only`. The Sheppard Check's own citation now reads `(GaussianTailsAndOrthantProbabilities §2.4)`. On main (328cbd6), GaussianTailsAndOrthantProbabilities `### 2.4 Sheppard's quadrant formula` states `P(x₀ > 0, x₁ > 0) = 1/4 + arcsin(ρ)/(2π)` for `multivariateGaussian 0 (corrMatrix2 ρ)` with |ρ| ≤ 1. Since ‖x‖, ‖x′‖ > 0, the axes are null, so the closed quadrant of the Check has the same mass. ρ = ⟨x, x′⟩_I/(‖x‖‖x′‖) has |ρ| ≤ 1 by 5.3(b).

## H04 (igor-kortchemski) — applied

§4.7 Check "*Injectivity is needed*" (line 474): x is now fixed as F(π_({0})) on the binary alphabet. The conclusion changed from "Its norm is ‖x‖/√2, not ‖x‖" to "Its squared norm is (log 2)/2, not ‖x‖² = log 2 (5.4 and 5.5, later sections, used by this Check only)". With x = zero, both sides are 0, so the old Check separated nothing. The same pattern occurs in the 5.5 Check (line 600), which now reads "has squared norm (log 2)/2 = ‖x‖²/2".

## H05 (igor-kortchemski) — applied

The Layer 7 Examples (line 793) now say "K^n with normalised rank, n ≥ 2". For n ≥ 2, a line ℓ has ℓ ⊠ ℓ = ℓ ∩ ℓ = ℓ (ContinuousRankLatticesAndFiltrations §13.3(b)), of rank 1/n against rank(ℓ)² = 1/n². For n = 1 the full class is independent of itself: in bases adapted to S and T, S ⊠ T is the block of the first dim S × dim T entries, so its dimension is dim(S)·dim(T). No other example or Check of the roadmap claims self-dependence: the 7.2 Check and the 6.1 Check use K², and the Layer 9 Examples make no independence claim.

## H06 (igor-kortchemski) — applied

§10.3, line 1181. Old: "follow from the chain law alone. The closure conditions enter only through Q(zero) and Q(D_ξ x)". New: "follow from the chain law alone for x a filtration on some I. The closure conditions enter only through the finite support of every x with Q(x), Q(zero) and Q(D_ξ x)". A negative-control Check records the reviewer's instance: Q holds only for the constant path ⊤, which never takes the value ⊥ and so is a filtration on no I. The chain law is then vacuous, F ≡ const_1 satisfies it, and m(F(⊤)) = 1. The Lean statements already have this domain. The elaborated type of `Alphabet.IsGaussianOnChains.single` takes `A.IsPartitionFiltration I x`, and `pair` takes the filtration hypotheses and no `IsStablePathPredicate`.

## H07 (igor-kortchemski) — applied

§8.7 Check (line 964). Old: "For J satisfying pair on a common chain each term is G(0, 0) = 0". New: "When each x_i is a filtration on some I_i, as under the closure conditions (8.5), x_i is on a common chain with itself over I_i, and for J satisfying pair each term is G(0, 0) = 0". The same implicit domain occurs in the 8.4 Check (line 895), which now reads "For x a filtration on I with Q(x), pair at x′ = x, where d = 0, reads J(T(x, x, ϑ)) = max(ϑ, 0)".

## Supplier citations of the changed sections

Every *Needs:* line listed under H02 changed only in form (§ marks), except those of 9.7 and 10.3. I checked every row below against the cited heading:

- ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals at the heads of their open pull requests;
- ContinuousRankLatticesAndFiltrationsPartII at its head;
- GaussianTailsAndOrthantProbabilities on main (328cbd6).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | 1.3(d): complete lattice, meet distributes over directed joins |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | definition of ∗ |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | 7.2(b) m(x ∗ y) = m(x) + m(y) |
| 6.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | 8.1(d) x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | 1.3(d) |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | left-continuity (2) |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | 3.3(b) dilations, 0·x = const_0 |
| 6.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | definition of ∗ |
| 6.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | 7.2(a) x ∗ const_c = shift_c x |
| 7.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems |
| 7.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, powers, column images, S ⊠ T |
| 7.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families, 9.4(b) least system |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank laws |
| 7.1 | ContinuousRankLatticesAndFiltrations §12.5 | yes | yes | rank-distance closure is finite-mass |
| 7.1 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | independence of generated families, mass 0 or 1 |
| 7.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | S ⊠ T, powers |
| 7.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | modularity, strict monotonicity, rank–nullity |
| 7.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | 1.3(b), (d) |
| 7.3 | ContinuousRankLatticesAndFiltrations §2.2 | yes | yes | joins of meets of two chains, distributive sublattice |
| 7.3 | ContinuousRankLatticesAndFiltrations §§4.1–4.3 | yes | yes | quadrant uniqueness, ν, m, M, 4.3(a) |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = ∫ (s − t)² dν |
| 7.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | n_c form of ∗ |
| 7.3 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | laws of ∗ |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | sub-quotients |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | 12.4(a) lax morphisms, 12.4(b) graded systems |
| 9.1 | RealisationOfMatrixRankFunctionals §1.3 | yes | yes | column span v[U] |
| 9.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations |
| 9.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank |
| 9.1 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(1) as continuous rank lattice |
| 9.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rank distance, 1.2(c) |
| 9.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | directed joins |
| 9.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | integrability conditions (5), (6) |
| 9.2 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under maps of controlled rank |
| 9.2 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | layer cake through ν |
| 9.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | images do not increase rank distance |
| 9.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ρ) continuous rank lattice |
| 9.2 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | 12.4(a) lax morphisms |
| 9.2 | RealisationOfMatrixRankFunctionals §1.3 | yes | yes | column spans, monotone in U |
| 9.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, ν |
| 9.3 | ContinuousRankLatticesAndFiltrations §5.2 | yes | yes | ∫ abs(s − t) dν ≤ val(⊤)^(1/2)·d |
| 9.3 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | 7.2(b) m(shift_c y) |
| 9.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rank distance |
| 9.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | left limits |
| 9.4 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation |
| 9.4 | ContinuousRankLatticesAndFiltrations §5.2 | yes | yes | levelwise L¹ bound |
| 9.4 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | ∗ |
| 9.4 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | 7.2(a), (b) |
| 9.4 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | 8.1(d) monotonicity of m |
| 9.5 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation |
| 9.5 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | power map image filtration |
| 9.5 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | ∗ |
| 9.5 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | 7.2(b), 7.2(e) |
| 9.5 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | 8.1(d) |
| 9.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank laws |
| 9.5 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | images commute with joins |
| 9.6 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 9.7 | RealisationOfMatrixRankFunctionals §1.3 | yes | yes | API bullet "v[U] is monotone in U" (new use) |
| 9.7 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | 1.2(c): rd(a, b) = val(b) − val(a) for a ≤ b; ⊔ jointly Lipschitz (new use) |
| 9.7 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | μ_x([a, ∞)) = val(x_a), so no atom ⇒ a ↦ x_a rank-distance continuous (new use) |
| 9.7 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank(W^ρ) = card(ρ)·mass; images do not increase rank distance (new use) |
| 10.2 | ContinuousRankLatticesAndFiltrations §4.1 | yes | yes | quadrants determine finite measures |
| 10.2 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | ν_(y,y′) |
| 10.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | 5.1(c) d² = M + M − 2M |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| 10.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | ν_(x,x) on the diagonal |
| 10.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | moments |
| 10.3 | ContinuousRankLatticesAndFiltrations §5.3 | yes | yes | d is a metric |
| 10.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | strict monotonicity of rank |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | 4.1(b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | cone theorem |
| 10.3 | GaussianTailsAndOrthantProbabilities §2.4 | yes (main) | yes | Sheppard's quadrant formula, \|ρ\| ≤ 1; used by a Check only (new) |
| 10.4 | ContinuousRankLatticesAndFiltrations §4.1 | yes | yes | quadrant uniqueness for n = 2 |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.7, old route: "both one-sided derivatives are 1 + rank(pr_j D) − rank(D)" | v = (1), label const_0 at shift 0, one identity column at h, field system of mass 1 | f(h) = max(0, h) (9.3); left slope 0, right slope 1 at h = 0; formula 1 + 0 − 1 = 0 | false | route replaced (H01) |
| 9.7, new route, W-column | v = (1) labelled W (const_0 at shift 1), mass 1 | r(b) = 1 for b ≤ 1, f flat on (−∞, 1]; secants give 1 − 0 ≤ r(0) ≤ 1 − 0 | r(0) = 1 recovered | none |
| 9.7, new route, atomless step | v = (1) labelled (a, 0), μ_(z(a)) uniform on [0, 1], so r(b) = 1 − b on [0, 1] and 1 for b ≤ 0 | δ = 0.1: lower bound (1/δ)∫_(0,0.1] (1 − b) db = 0.95, upper bound (1/δ)∫_(−0.1,0] 1 db = 1; as δ → 0 both → 1 = r(0) | true | none |
| 9.7, why W is encoded at shift 1 | the same W column at shift 0 | r = 1 on b ≤ 0, 0 after; bounds 0 and 1, so r(0) is not pinned | shows continuity at 0 is needed | none (route already uses shift 1) |
| 9.7 Check "Constant columns have atoms" | h = −1, 0, 1 | f = 0, 0, 1 | slopes 0 and 1 at 0 | added Check |
| 4.7 Check, injectivity witness | x = F(π_({0})); and x = zero | ‖x‖² = log 2 ≈ 0.693 against ‖T_W x‖² = (log 2)/2 ≈ 0.347; at x = zero both 0 | separates only for x ≠ zero | x fixed (H04) |
| 5.5 Check | the same witness | (log 2)/2 = ‖x‖²/2 | true | values written out |
| Layer 7 example, self-independence of the full class | n = 1: S = line in K², T = K²; n = 2, 3: S = T = ℓ | n = 1: dim(S ⊠ T) = 2 = 1·2; n = 2: 1/2 against 1/4; n = 3: 1/3 against 1/9 | fails only for n ≥ 2 | n ≥ 2 added (H05) |
| 10.3 sentence "chain law alone" | Q = {constant ⊤}, F ≡ const_1; Q = finitely supported filtrations, x = F(π_({0})), I = {0} | first: chain law vacuous, m(F ⊤) = 1 ≠ 0; second: p = (log 2)^(1/2), μ_(F x) = N(0, log 2), m = 0 | false without finite support, true with it | domain added, negative Check (H06) |
| 8.7 Check, x′ = x | x_i filtrations on I_i | J(T(x_i, x_i, 0)) = 0 + G(0, 0) = E max(0, 0) = 0 | true on filtrations; pair says nothing otherwise | domain explicit (H07) |
| 8.4 Check, pair at d = 0 | ϑ = 2, ϑ = −1 | ϑ + G(0, ϑ) = ϑ + max(−ϑ, 0) = 2 and 0 = max(ϑ, 0); 9.3 gives icr((1 1), (const_0, const_0), (0, ϑ)) = max(0, ϑ) | true | domain explicit (H07) |
| 10.3 Sheppard Check with §2.4 | ρ = 0; x′ = x (ρ = 1); x = F(π_({0})), x′ = N_({0})(⊤) on I = {0} (ρ = −log 2/log 2 = −1) | 1/4; 1/2 = P(‖x‖Z ≥ 0); P(Z ≥ 0, −Z ≥ 0) = 0 = 1/4 + arcsin(−1)/(2π) | true | Needs added (H03) |
| Conventions → Routes, "two exceptions" | routes of 7.3(a), 7.4, 9.7 | 7.3(a) and 7.4 are still outlines; 9.7 is now complete | true | three → two |

## Lean signatures

`Suggested.lean` is unchanged in this round. I compared the elaborated types in the worker's signatures file with the README statements touched here (10.3: `Alphabet.IsGaussianOnChains`, `.apply_zeroPath`, `.single`, `.pair`). `single` binds `A.IsPartitionFiltration I x` and `A.IsStablePathPredicate Q`. `pair` binds the filtration and common-chain hypotheses and no closure conditions. This agrees with the repaired sentence of 10.3 and its Lean paragraph. I wrote no new `#check` scratch file, because no declaration changed. No declaration lost a section binder (0 flagged in the signatures file).

## Ownership

The repairs add no construction, carrier or comparison: they rewrite one route, fix witnesses and domains, and change the form of citations. So ownership against open work does not change. The new citations are of sections already listed in the supplier contracts (RealisationOfMatrixRankFunctionals §1.3, ContinuousRankLatticesAndFiltrations §1.2, §4.2, §10.2, GaussianTailsAndOrthantProbabilities §2.4). The overlap file lists no open pull request that changes this roadmap and no dropped id.

## Build and gate

- `lake build TauCetiRoadmap.EntropyProfilesAndGaussianModels.Suggested`: `Build completed successfully (6682 jobs).` The only warnings are the nine `declaration uses 'sorry'` on the headline theorems (lines 315, 331, 340, 418, 435, 455, 488, 503, 526).
- Gate (`--base origin/main --supplier-gaps add`), after the commit:
  `gate EntropyProfilesAndGaussianModels: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable --pr 7099`): `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- Commit `8d0aab17a` "EntropyProfilesAndGaussianModels: review repairs (secant route for 9.7, § on supplier ids, nonzero witness, explicit domains)". Not pushed.
- Sources: no new source was cited, fetched or requested, and there is no `needs-references.toml`.
