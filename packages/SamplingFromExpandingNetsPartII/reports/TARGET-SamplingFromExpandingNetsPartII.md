# Triage report: TARGET-SamplingFromExpandingNetsPartII (board issue #41559)

Verdict: **part-ii**, name SamplingFromExpandingNetsPartII, base SamplingFromExpandingNets.

## Why this verdict

- **Part II of a filed two-part family.** The filing calls itself Part II of SamplingFromExpandingNets,
  and Part I is filed as board target #41558. Part I is claimed by another worker and was being
  triaged during this run. No triage branch of it existed yet.
- **The direction of supply is one way.**
  - Part I states the objects and the contract Sampling(c, V) (its §7(a)) as a definition.
  - Part II proves that contract, citing Part I §§1–11, 14–15, 18–20 on its Needs lines.
  - Part I mentions Part II §19(b) only in the Route line of its §7(a), as a forward pointer in
    prose. Part I's sections are a definition with no proof obligation, so there is no cycle.
- **The family's precedent.** The HyperfiniteLengthCategories family made each later part a
  Part II roadmap on its base (Part IV's triage, #42871). This verdict does the same.
- **Not a merge.** Nothing else on the board plans this theory (see the consolidation search
  below). The consumers cite §19(b) as a hypothesis they discharge here, not as theory they own.
- **Not a duplicate.** No roadmap on main, at an open pull request head, or in a board package
  states the sampling theorem, rigs, lasers, menus, the twist inequality, tolls, tremolos, cues,
  marches or the decrement chain.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design that the brief
lists. For every OAI-family target with "no file on the board yet", I read the whole issue body
read-only with `gh issue view`. That covered 61 issues besides Part I's: #41556–#42778 in the families
ObstructionToMixing, InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals,
ExtractionOfGaussianFlags, VerticalFluxReduction, GlobalAndLocalRegisters,
RestrictionSpacesOfStations, SimultaneousNearMinimizers, EllipticCurveEnvironments and the others
listed. I grepped them for the name and for the objects.

- **Part I (#41558).** It is the base, not an overlap. Its sections are disjoint from Part II's:
  §§1–21 against §§1–19, numbered separately. Every Part I id that Part II uses exists in Part I's
  filed text. Checked: §1 clocks; §2(a)–(c); §3(a)–(c); §4; §5; §6(a)–(c); §7(a); §8 opening,
  (b), (d); §9; §10(b); §11(a); §14 opening (held) and (b); §15(a)–(d); §18(e); §19 (Time);
  §20 opening, (a), (c).
- **ExtractionOfGaussianFlagsPartV (#42167).** Its §§10–16 (Lean `XTR/Lab`) have "rays",
  "opposed pairs", "calibrated systems", "spin", "folds" and "waves". I read §§10–16 in full.
  - Its rays are legal families of flags over an ensemble.
  - Its opposed pairs are mild rays with X + X′ ≈ 0, that is, up to p-tiny errors, with splitting
    "=ₐ 0".
  - Its spin(j) is a curve x ↦ ±1/2, and its waves are beams of whole rays.

  Part II's rays are pairs of meters (§6), its opposite pairs are exact (p + m = 0 for single
  flags, §2), spin_w is a return, and wave(n, k, p) is a product flag. These are homonyms with
  different objects and different Lean files, so there is no merge. C5 and C6 of `target.md`
  record them.
- **ObstructionToMixing I–III, InterpolationAtRetainedPlacesPartV,
  RestrictionToSynchronizedIntervalsPartVIII.** These are consumers of §19(b) (below), not
  overlaps.
- **MetricPoincareInequalities (#42700).** It owns the finite, real-valued metric Poincaré
  calculus. Part II only compares with it (C4).

## Duplication search (step 1)

I ran `roadmaps grep` (main plus all open roadmap pull request heads), filtering out the mega-PRs
#4629, #7284, #3027, #5447 and #2772. Patterns and results:

| Pattern | Result |
|---|---|
| `SamplingFromExpandingNets` | no match |
| `expanding net` | no match |
| `decrement chain` | no match |
| `gossip` | no match |
| `twist inequality` | no match |
| `heat inequality` | no match |
| `Sampling linear maps` | no match |
| `bound for consecutive` | no match |
| `consecutive times` | unrelated hits (PoincareBendixson, StableLevyTrees) |
| `Lovász extension along chains` | no match (the addition A2 is not yet ported) |
| `Theorem 11\.6` | other works only (Roller, Zworski, Kato) |
| `laser` | other senses only (Strassen's laser method, Epstein–Glaser) |
| `random signs` | RandomPerceptrons (#7773), other objects |
| `lazy walk` | scalar random walks only: ComparisonOfMarkovChains, ElectricalNetworksAndRandomWalks, EntropySpeedAndLiouvillePropertyOfRandomWalks §5.1 |
| `opposite pair` | ContinuousRankLatticesAndFiltrationsPartII §§4.5–4.6 (#7002) and unrelated hits |

I read ContinuousRankLatticesAndFiltrationsPartII §§4.1–4.6 in full (`roadmaps show --pr 7002`).
They treat cone structures on real CAT(0) metric spaces, the box sum ⊞, opposite pairs x ⊞ x′ = 0
and cancellation sets.

- This is the real, metric counterpart of filed §2. It is not an owner of §2: flags are
  pseudometric (HyperfiniteLengthCategoriesPartVI §13(a): "not a metric"), their distances lie in
  R_G, and + on flags is not associative.
- §2's return bounds (c), (d), (f) for arbitrary X have no counterpart there. CRLF II §4.5(b) has
  only the exact identity on the cancellation set.
- Hence comparison C6 and the general statement G1.

The open pull request list (`open-pull-requests.md`) and `board-packages-index.txt` contain no
SamplingFromExpandingNets, HyperfiniteLengthCategories or MetricPoincareInequalities entry. The
merge order on origin/main contains neither family, and has ContinuousRankLatticesAndFiltrations
at lines 6, 7 and 9 (I, III, IV) and Part II at line 530.

The pinned libraries need no search by name. The objects (ℝˢ, scales, length categories, flags)
do not exist in Mathlib or Tau Ceti; HyperfiniteLengthCategoriesPartIV's triage records the same.

## Suppliers checked (step 5)

Every supplier id the filing cites was read where it stands:

- **HyperfiniteLengthCategories I–IV.** Board files `packages/<Name>/filed.md`. I extracted the
  clauses with a script and read each.
  - I §5, §10(c).
  - II §1, §6, §7(d) (small types are testable), §8(e) (maxima attained), §11(e), §12(b), (d),
    §13 and §13(e) (exact ascent and descent).
  - III §9(c), §12(c) (rank–nullity on every subobject), §15(c)–(d), §16(c)–(d), §17(d), §18(c).
    The filing writes "§16(d)" for "conv is the map out of the product". The map out of the
    product, copi, is in §16(c); the join is §16(d). `target.md` cites §16(c)–(d).
  - IV §2(c), §4(d), §5(e)–(f), §§6–7 and §7(c), §10(a)–(c), §11(a), (c), (d).
- **HyperfiniteLengthCategoriesPartVI (#41557, issue body).** §5, §6 with (c), §10 (fine points:
  π(fine X, fine Y) = pair(X, Y)), §11 (hyperproducts of flags), §13(a) (pseudometric with the
  four-point estimate), §13(b) (mid, the CN inequality, the midpoint pairing).
- **MetricPoincareInequalities (filed text on the board).** §5(c), §6(b), §6(f) ("varying laws"),
  §7(d) (cost of consensus), §8(b)–(d). §8(d) has the constant 96K + 16, as filed §10 says.
- **CATZeroSpaces §1.1 (main).** `isCATZeroSpace_tfae`. Condition (ii) is the CN inequality that
  the filing names.
- **MatroidOptimization §§4.2–4.4 (main).** The Lovász extension, the base polytope, Lovász's
  theorem (convex iff submodular). It has no overlap or packing inequality for supermodular
  functions. Hence G2: its route is Σ f(e_i) = Σ L(1_(e_i)) ≤ L(Σ 1_(e_i)) ≤ L(b·1_p) = b·f(p),
  by superadditivity of the concave, positively homogeneous L (4.4 for −f) and monotonicity of
  L for monotone f (the layer form of 4.2).
- **SamplingAndDiscreteFourierAnalysis (main).** Layers 1–2 hold the DFT on ZMod N and circulant
  matrices. Its 6.3 is the Whittaker–Shannon sampling theorem, a homonym (C5). The Layer 2
  addition is Part I's request. Part I's filed text writes it in full, and its clause (i) at
  λ = 1 is the vector-space form of step (1) of filed §5.

**Additions.** The filing requests no new addition of its own. It names two additions owned by
other packages:

- **A2 of HyperfiniteLengthCategoriesPartIV (MatroidOptimization, id 4.7 there).** Its triage
  searched it and found it stated nowhere.
- **Part I's SamplingAndDiscreteFourierAnalysis Layer 2 addition.** My search found no statement
  of the bound for consecutive times. The patterns "consecutive times" and "bound for
  consecutive" hit only unrelated roadmaps. Mathlib has no rank bound for polynomial
  multiplication by an operator-valued polynomial.

Both are comparisons here (C7). A route in this part reaches A2 only through H.IV §10. Step (1) of
§5 proves its own case in place.

## Consumers (step 5)

I grepped the 61 issue bodies for `SamplingFromExpandingNetsPartII`, `SEN-II` and the objects.
Hits:

| Issue | Target | Citation |
|---|---|---|
| #41706 | ObstructionToMixing | §19(b) (Scope) |
| #41707 | ObstructionToMixingPartII | §19(b) (Scope, sources) |
| #41708 | ObstructionToMixingPartIII | §19(b); NeedsSampling = "Sampling(c, V) for every scale G, signature kx, length category C at G with signature kx, clock c of G and object V of C", Part III §21(e) |
| #41812 | InterpolationAtRetainedPlacesPartV | §19(b) behind hypothesis (i) |
| #42334 | RestrictionToSynchronizedIntervalsPartVIII | "SEN-II §19(b)" in its chain |

Other targets cite Part I only: ExtractionOfGaussianFlags #42163, #42165 and #42166, and
VerticalFluxReductionPartII #42192. The collection's end goals are open pull requests #7619
(TateShafarevichFiniteness), #7620 (RankAndOrderOfVanishing) and #7622
(ZerosOfEllipticLFunctions). They do not mention the sampling property or expanding nets (grep at
their heads); they consume it through the targets above.

## Sources (step 6)

Both works were fetched through the sources service and recorded in
`packages/SamplingFromExpandingNetsPartII/sources.toml`, which `sources check` reports with 0
problems. Nothing is missing, and no `needs-references.toml` was written.

### OAI26TSF (M2, `paper.pdf` at commit 25d68c0, author-page, certified)

Printed pages were read from the running heads; they equal the page positions:

| Place | Witness | Printed page |
|---|---|---|
| §11.1 | `OAI26TSF line 14648` | 294 |
| §11.1.1 | `OAI26TSF line 14655` | 294 |
| Definitions 11.3, 11.4 | `OAI26TSF lines 14678, 14693` | 295 |
| (11.1) | `OAI26TSF line 14707` | 295 |
| Theorem 11.6 | `OAI26TSF line 14733` | 296 |
| Definitions 11.11, 11.12 | `OAI26TSF lines 14988, 15027` | 301 |
| Definition 11.13 | `OAI26TSF line 15051` | 302 |
| Definitions 11.14, 11.15 | `OAI26TSF lines 15211, 15220` | 305 |
| Lemma 11.16 | `OAI26TSF line 15290` | 307 |
| Definition 11.19 | `OAI26TSF line 15432` | 309 |
| Definition 11.20 | `OAI26TSF line 15571` | 312 |
| Definition 11.21 | `OAI26TSF line 15589` | 313 |

Running heads checked: `OAI26TSF lines 14627, 14677, 14723, 14987, 15039, 15193, 15289, 15392,
15541, 15588`.

The filed differences (i)–(v) agree with the text:

- the conclusion p|X| − E rank M/N ≤ h + d^(−a): `OAI26TSF line 14736`;
- the rank hypothesis p|V| − |ΔV| ≤ h with the threshold test in the untiled case:
  `OAI26TSF lines 14724–14732`;
- the tiled and untiled laws: `OAI26TSF line 14689`;
- K ≥ 10: `OAI26TSF line 14659`;
- graphs for each length 0..H: `OAI26TSF line 14663`;
- |X| ≤ 10: `OAI26TSF line 14675`.

### OAI26lib (`lean/OAI`, commit 25d68c0, author-page, certified, keyed by `SAM/Sampling.lean`)

I read 47 files under `SAM` through the service: the 36 of the Source lines (Sampling, the
manifest key, among them), Spec, Rig and Port, and the Part I files the filing cites by line
(Marks, Cast, Mix, Decouple, Supply, Lead, Fourier, Tone). An extraction line is the file line + 4.

The filed line ranges checked, each at its first and last line:

- Spec 16–27 (`def Sampling`);
- Rig 155–174 (`Menu`, `Menu.Solves`) and 129 (`Stage`);
- Port 21–49;
- Return 15–147, Twist 22–137, Augment 22–122 and 73 (`augment`);
- Transfer 19–142 and 20–22 (`Elastic`);
- Hinge 14–116, Cool 14–189, March 21–139, Start 17–62, Rise 22–119, Phase 16–86;
- Sampling 21–60 (`Can`, `Can.step`, `Can.powers`, `Can.run`), 64–106 (`Cue.cash`, `sampling`)
  and 86 (`theorem sampling (c : Clock G) (V : C.Obj) : Sampling c V`, `OAI26lib line 90`);
- the single-line citations: Marks 44 (`Holds`) and 35 (`d_sq_unit`); Cast 28 (`holds`);
  Mix 26, 79 and 106 (`Mix`, `shrink`, `cost`); Decouple 59 (`decouple`); Supply 19, 44 and 90
  (`Site`, `Supply`, `Port.supply`); Lead 31 (`Clock.lost`); Fourier 149 and 178 (`Good`,
  `bound_dim`); Tone 18 (`Time`); Rig 51 (`Reads`);
- the first line of every other Source range.

All agree. No file read contains `sorry`, `axiom` or `admit`.

The statement of `Sampling` (`OAI26lib (SAM/Spec.lean) lines 20–31`) and of `Menu.Solves`
(`OAI26lib (SAM/Rig.lean) lines 171–178`) match filed §19(b) clause for clause. That includes the
order of quantifiers: the menu is chosen before k, X, Z, the rig, p, h, f and b.

## Mathematical checks

I checked these routes in full and found no error:

- **§2(c).** From superadditivity pair(X + p, m) + ‖m‖² ≤ pair(R X, m), the expansion of
  ‖R X‖² and ‖p‖ = ‖m‖.
- **§2(d).** E ≤ 2W by ‖R X‖ ≤ ‖X‖. W ≤ d(X, R X)(‖p‖ + ‖X‖) through (c) and the Lipschitz bound
  of the pairing.
- **§2(f).** (2a + c)² ≤ 8a² + 2c² with c² ≤ 2W ≤ 4W.
- **§4(d).** W_(P,M)(F) = res(u)·Σ_(1≤t≤n+k) crossing(wall(x, t)) from §1(d). The sliding sum
  Σ (f(t ∸ k) − f(t)) = k·f(0) holds because f vanishes beyond n.
- **§5 step (1).** cum ∘ (ray_t − ray_(t+1)) = ray_t needs t + 1 + d_i < N, so that no coordinate
  wraps. J(m) ≤ cum(J(m+1) ⊓ ker fold) gives dim J(m+1) ≥ dim J(m) + dim (Σf)(U), and telescoping
  gives T·dim (Σf)(U) ≤ dim conv(Π U).
- **§6(d).** The pose of the seed ray: the readings are ≤ 6P²M, and the error is at most
  2P + 2 ≤ 10P² for P ≥ 2. Resolution: 2PM(x_i − y_i) ≤ M + 1.
- **§7(a).** §4(d) with u = 1/M and k = M, so res(u)·res(k) = 1.
- **§7(d).** fee_i ≤ Λρ_i with Λ the bracket of K₀. Then xΛρ_i ≤ ε + (xΛ)²ρ_i²/ε, and
  ρ_i² = work_i.
- **§8(d).** Refresh at slot j turns merge(W, b) into test(t + 1). The bend (§2(g)) with
  U, D = S·(warm, cold) and §2(h) give avg ≤ res(P)/res(S) + 2res(B)res(P)/res(n), and both terms
  are negligible.
- **§10(a).** The cost identity 4·edge(move, F) = 2a + b + D. Then
  1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge(move, F) ≤ 1,000,000·edge(move, F).
- **§12(a), (c).** The first level is §7(d) with eval(δ, 0) = bare δ. Halving ε and
  effort ≤ dim X ≤ res P conclude.
- **§13(b)–(c).** The one-step inequality holds with increment p(1 − p), not only 1:
  (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p), and the cases x < p were checked separately.
  So the induction gives E j² ≤ max(i − pn, 0)² + n·p(1 − p), which implies the filed bound.
  (c) follows with i = k ≤ pm.
- **§18(b).** E_(cool(p,1,i)) = res(p)·dim(band(i−1, i) ⊓ U), since band(i, i) = ⊥. The bound
  band(j, j+1) ⊓ U ≤ key_j(key_j⁻¹(U)) holds, and the row identity eval_0 ∘ run ∘ key_j = eval
  gives the one-row cue.
- **§19(a)–(b).** The cue at U = ⊤ and i = k, with dim band(j, k) = dim X^k − res(j)·dim X and
  E res j ≤ b. Then j = res(q^a) and δ = ε/(2j). The contradiction against 1 ≼_d ε uses
  k ≤ p·q^a ≤ q^a < M. The Lean does the same (`cap : k < c.M` at `OAI26lib line 102`).
- **G1.** The flag route of §2(a)–(d), (f) uses only these facts, each available in a CAT(0) cone
  (ContinuousRankLatticesAndFiltrationsPartII):
  - d(A ⊞ C, B ⊞ C) ≤ d(A, B) (4.2(e));
  - superadditivity (4.2(b));
  - ‖A ⊞ B‖² = ‖A‖² + ‖B‖² + 2⟨A, B⟩ (4.2(a));
  - A ⊞ 0 = A and commutativity (4.2(d));
  - ⟨·, z⟩ is ‖z‖-Lipschitz (4.1(d));
  - ‖x‖ = ‖x′‖ (4.5(a));
  - R(0) = x ⊞ x′ = 0.

  So it carries over. With W = −g, (d) gives d(z, R z)² ≤ −2g(z) ≤ 2d(z, R z)(‖x‖ + ‖z‖), so
  R z = z exactly on the cancellation set.

The sections not listed (§§1, 3, 9, 11, 14–17) were read for consistency with their Lean files
and the cited supplier clauses, not re-derived. `target.md` (Risks) asks the design to re-derive
the longest of them.

## Notes for the design

- **The filed Needs lines.** Several name MPI sections and the two additions, which are
  comparisons by the filing's own Classification lines. `target.md` C4 and C7 move them to the
  Classification lines.
- **Notation.** The filing's letters differ from Part I's: δ and d_i where Part I has e and δ_i.
  Several names have a different sense in Part I: mark, gate, price, cost, tickets, pulse
  (`target.md` C5).
- **The tiled case.** M2's tiled case is not in the Lean and no consumer cites it. It stays a
  difference in §19's Classification and is not a final target.

## Suspicious passages

None. The filed text and the issue bodies read contain no instruction addressed to an agent.
