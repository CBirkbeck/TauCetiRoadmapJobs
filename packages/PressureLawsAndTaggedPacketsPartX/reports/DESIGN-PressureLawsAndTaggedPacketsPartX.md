# DESIGN-PressureLawsAndTaggedPacketsPartX

## What the design covers

`packages/PressureLawsAndTaggedPacketsPartX/design/README.md` and `design/plan.json` design Part X of the twelve-part PressureLawsAndTaggedPackets family. They state the filed §§1–11 as 1.1–1.6, 2.7–2.8, 3.9–3.10 and 4.11, keeping the filed clause letters, and add the clauses that the triage (G1, G6, G7) binds the design to:
- **Layer 1, tests at one radio.**
  - 1.1: channels, slots, and the frozen-map clauses (d)(i)–(v), which are claims M1–M3 moved here by Part V's brief.
  - 1.2: tags. 1.3: read depths, with any ℤ-basis.
  - 1.4: decoders at 2 and at every prime.
  - 1.5: routing, seeds and chords. 1.6: purchases.
- **Layer 2.**
  - 2.7: reports, plus claims M4–M7: steps are upgrades, barriers give slopes, the split and ground moves, and the proof of ConsoleSupply.
  - 2.8: the seed and perturbation gates.
- **Layer 3.**
  - 3.9: chip systems, with the explicit grid and the lower bound 30, and the digit supply for every number field.
  - 3.10: units, mixing, cells, parcels and Hartley approximation at every N ≥ 2 and every tiling radius, plus the layout supply.
- **Layer 4.**
  - 4.11: Transmission; the gate step from its premises; GateStep and GateStepAll holding, with the explicit constant 10⁶·e^(2·10⁶).

Both checks are clean (output below). Statuses are carried as filed:
- T2: 1.2(a), 1.3(a) and 3.10(f).
- 4.11(c) is a composition.
- Everything else is T1 or definitions.

The new clauses are written here with the filed routes.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) rational(𝔹) = 𝒬 | M = ℤ, K = ℚ | 1/2 ∈ rational(ℤ): 2·(1/2) = ι(1) | true | none |
| 1.1(a) last claim, saturation | M = ℤ, I = 2ℤ | ι(1) ∈ rational(2ℤ) = ℚ, 1 ∉ 2ℤ | fails without saturation | kept hypothesis; Check added |
| 1.1(a) last claim, injectivity (triage G7(e) said it is needed) | M = ℤ/2 | 𝒬_M = K ⊗ ℤ/2 = 0; 𝔹_M = (ℤ/2)^(n_K) ≠ 0; only saturated ideal is 𝔹_M; kernel of ι_M is the ℤ-torsion in general | holds without injectivity | 1.1(a′) stated for every commutative ring, ι_M injective or not; route uses torsion + saturation; Check added |
| 1.1(b) port(I) | I = 𝔹; I = 0 (saturated, 𝕎 torsion-free) | port(𝔹) everything; emb(x) ∈ port(0) iff x = 0 | true | none |
| 1.1(c) cell criterion | U = ∅ (a cell); E = ℝ | e_(F,∅)x = 0 ∈ Π; E = ℝ gives the forward direction of "on iff cells" | true | none |
| 1.1(d)(ii) finite interpolation | α = ∅, α = {a}, α = {a, b} with M = K·δ_a | ∅ and singleton: M ∋ 1 = every function; K·δ_a separates a, b but 1 ∉ K·δ_a | needs a subalgebra (constants) | Check added |
| 1.1(d)(iv) splitting | a = −b | no t with −b < t < a | hypothesis −b < a needed | none |
| 1.1(d)(v) trivial hue | α a singleton, f constant c | frozen (no two points); proj_(F,U)(c·1) = 0 on positive U (unit law, 0 ∉ p^jU) | both sides true | none |
| 1.2(a) tags | n = 0 | tags(v, 0) = 𝔹, port everything; Tag of order 0 always holds | agree | Check |
| 1.3(a) gauge | d ≤ 0; p \| n saturation step | exp(−p^j d) ≥ 1 bounds every entry of 𝕎; gauge(d) = 𝕎 | true | added "gauge(d) = 𝕎 for d ≤ 0" (follows) |
| 1.3(d) Paid ⇔ Hit | d = 0 | depth(0) everything; Hit(l, 0, 0, ·) asks Deep at c ≤ 0 only | both always true | Check |
| 1.3(b′) any basis | change of ℤ-basis | extension of J to 𝔹 = ⊕ J ⊗ β_i in any basis (O_K free); Hit closed under ℤ-combinations | true | clause (b′) |
| 1.4(b) doubling vs step at 2 | K = ℚ (π = 2, r = 1); ℚ(i) (π = 1 + i, r = 2) | 2y ∈ port_(n+1) ⇔ y ∈ port_n; 2 = −i(1 + i)², −i a unit | consistent | Checks |
| 1.4 at odd p (triage G7(a)) | p = 3, K = ℚ, π = 3, r = 1 | 2 ∉ L_1 (3 ∤ 2 in 𝒬/noise, 2 a unit there) | doubling law and Part VII's layers fail at p = 3 | layers clause kept at 2 only; strictness "every m ≥ 2" as in PressureLawsAndTaggedPacketsPartIII 4.10 |
| 1.5(d) window lemma | L = 1, t = 1, δ = 0; t ≤ 0 | r_s = r_o; Mathlib log t = log\|t\|, w = r_s L/r_o > 0 still satisfies the hypothesis | true in both | junk remark added; no hypothesis t > 0 added (would narrow the filed statement) |
| 1.5(e) seed routing | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = 10^(−4)e^(−128) ≤ 1/1000; \|w − 1\| ≤ 0.025; w·b ⊆ (0.8775, 1.1275) ⊂ c; at ε = 1: b_c ≥ 5a/2 > 2a | true; vacuous at ε = 1 | Check |
| 1.5(e) δ ≤ ε/100 | ε = 1 | e^(−128) ≈ 2.6·10^(−56) ≤ 0.01; ε⁴ ≤ ε | true | none |
| 1.5(c) depth transfer | λ = 0; λ < 0 | λ = 0: premises and conclusion both Paid(−h, ·); λ < 0 breaks λ r_s aμ ≤ fee | λ ≥ 0 needed | kept |
| 1.5(g) resolution | k = 0 | 2^0 divides every difference, so each f_j is constant, hence frozen | true | none |
| 1.6(a) gifts | q = 0; f constant in separation | Q(t + t′ + 0) = Q(t + t′); constant map determined by the empty test | true | Check |
| 2.7(a) | trivial hue vs any hue η | tune(x) = 0 lies on η, so still(trivial) ⊆ still(η) and blind(η) ⊆ blind(trivial) | true | Check |
| 2.7(e) at t = 0 | slice at rate r | Mark(l, 0·r) = Mark(l, 0): rootedness at rate-0 slices (used by ground) | consistent | none |
| 2.7(f) split | slopes at t + e^(−32g) and −t + e^(−32g) | −(−t + e^(−32g)) = t − e^(−32g) < t + e^(−32g) | 1.1(d)(iv) applies | none |
| 2.8 prefix fuel constant | C_f = 1, W = 0 | B_f = 1000·17 = 17000 ≥ 1 | true | none |
| 3.9(a′) grid | \|z\| ≤ 1; two points of one bucket | 4·Re z ∈ [−4, 4]; distance ≤ √2/4 ≈ 0.353553 < e^(−1) ≈ 0.367879 | chip system, 81 buckets | clause (a′) |
| 3.9(a″) lower bound | area count | #𝒞·πe^(−2)/4 ≥ π ⇒ #𝒞 ≥ 4e² ≈ 29.556 | ≥ 30 | clause (a″) |
| 3.9(a) wrong model | grid {−2..2}² with 2·Re, 2·Im | 0.24 + 0.24i, −0.24 − 0.24i in bucket (0, 0), distance ≈ 0.678823 > e^(−1) | not a chip system | Check |
| 3.9(b) chip counts | ℚ; ℚ(i) | ℚ: focus = wide = 324; ℚ(i): wide 4·81² = 26244 | true | Check |
| 3.9(d) geometric bound | n = 0; n = 2, h = 1, b = 0; variant h·e^b | 0 ≤ (1+h)e^b; 1 + e^(−1) ≈ 1.367879 ≤ 2; variant at n = 1, h = 1/2: 1 ≤ 0.5 false | true; variant false | Check |
| 3.9(e) cost arithmetic | H = 1, N = 324 | N(H + 2) = 972; Σe^(−κ) ≤ 972e^(−972) ≤ 1; (H + 1)κ − i = 1944 = D − 1, D = 1945 | true | Check |
| 3.10(a) units | K = ℚ; imaginary quadratic (one place) | u = 2^(j+1), c = 2^(−j−1), w = (j + 1)log 2 − h ≥ W; e = 1 works | true | Check |
| 3.10(a) route | w ≥ W, bound off v | w ≥ j log N − h > W from N^j > e^(W+h), \|e\|_v ≥ 1; ratio (\|σe\|/\|e\|_v)^n e^(h+q) → 0 | true | none |
| 3.10(c) cells | n = 1, W = 0; x = 0 | inside ⇔ 0 < x < 1/2; x = 0: \|0 − 1/4\| = 1/4 not < 1/4 | true | Check |
| 3.10(d) parcels | k = 0; ℚ, k = 1 | 1 class; 2 classes, representatives bounded by 2r_ℚ | true | Check |
| 3.10(f) thin call | A = 1, g = 1; general g ≥ 1 | 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; 960g ≤ 235600Ag² | true | Check |
| 3.10(f) overhead | library Widths.lean | overhead(A, H) = 1 + H·(1000H·AH)·3000A + H = 1 + 3·10⁶A²H³ + H | agrees with filed D | none |
| 4.11(c′) grid constant | #𝒞 = 81 | (10⁶+1)(10⁶+2) = 1000003000002; ×324 = 324000972000648; charge = 324000972000649; C₀ = 324000973000649 < 10^15; 10⁴⁰C₀ < 10^55; e^(10⁶) ≈ 10^434294 | A = e^(10⁶), C = 10⁶e^(2·10⁶) | clause (c′) |
| 4.11(c′) general chip system | #𝒞 = 30; #𝒞 ≤ e^(10⁶)/10^53 | C₀ = 120000361000241 > 10^14; 10⁴⁰C₀ < 10^47 + 0.41e^(10⁶) < e^(10⁶) | A = e^(10⁶) | stated |
| 4.11 GateStep vs GateStepAll | F = ℚ(2^(1/3)) (not Galois) | covered by GateStepAll only | both stated | Check |
| Context: standing hypotheses | Layer 1 under K Galois | library `Radio` carries `[IsGalois ℚ K]`; 3.9–3.10(a)–(e) need only a number field; Layouts asks Galois and totally complex | in scope | none |
| Duplication by object | finite interpolation; isodiametric; Dirichlet; Kronecker | no Mathlib/Tau Ceti lemma for interpolation in a K-subalgebra of α → K (searched SeparatesPoints, Stone–Weierstrass, Lagrange); the others are pinned declarations | cited | interpolation written in full in the route of 1.1(d)(ii) (triage G1 rule) |

## Notions moved down; claims moved here

- No notion moves down from a later roadmap.
- Part V's brief (its G1) moved claims M1–M7 of Part V §§6–7 into this part. Part VI's brief (its G3) agrees. They are:
  - 1.1(d)(i)–(v): M1–M3, with coding and splitting;
  - 2.7(d)–(g): M4–M7.
- The ground move needs the marker law through Barrier.mark (SH/Realize/Moves.lean uses it in Step.ground). By Part V's rule its route is therefore not internal to Part V, so it is stated here, in 2.7(f). The compact move stays in Part V (its list R).
- The filed citation "Part VI §1(a)" (equal cuts) follows the text to PressureLawsAndTaggedPacketsPartV 2.3(f). The briefs of Parts V (G2) and VI (G1) placed the basic facts there.

## Proposed Part IIs

None.

## Gaps

None. plan.json has `"gaps": []`.
- Finite interpolation is proved in full inside the route of 1.1(d)(ii), as the triage's G1 asks. It is not a separate statement, because Part XI's brief does not state it as a clause.
- The isodiametric inequality is a Tau Ceti declaration.

## Sources

- **Manuscript locators.** OAI26RHE locators were checked in the cached extraction. Printed pages equal page positions:
  - 3.6.3 p. 244 (extraction line 12469);
  - Lemma 3.122 and "Reduction to bits" p. 251 (12806, 12826);
  - 3.6.6 p. 255 (13042);
  - 3.6.8 p. 257 (13123);
  - "Combining tags on a packet" p. 258 (13206);
  - "Multiplying the order at a prime P" and "Encoding the initial digits" p. 259 (13231, 13246);
  - "A uniform construction at order m" and "Specializing the masks" p. 260 (13281, 13292);
  - 3.6.14 and Definition 3.139 p. 278 (14181, 14213);
  - Definition 3.140 and "Encoding the archimedean coordinates" p. 279 (14235, 14249).
- **Library files read.** OAI26lib was read through the sources service at commit 25d68c0:
  - already cached: TS/{Transmission, Frozen, Station, Reports, Decoder, Radio, Slots, Homing, Perturbation}; SH/{Gates, Flowering, Zoom, Layout}; SH/Realize/{Barrier, Moves, Console}; PL/{Peel, Supply, Complete}; DeskTheory/Vanish; Analytic/Box; ER/Ambient/Fees; ER/Production;
  - fetched into scratch manifests in this job: TS/{Channel, Tags, DepthGauge, Routing, Seeding, Purchase, SeedGate}; PL/{Trial, Parameters, Radio, Mix, Beacon, Places, Residue, Intervals, Widths, Roster, Grid, Mixer, Tiles, Messages, Tokens, Errors}.

  All are under the existing key OAI26lib. The package manifest is unchanged except `cited_for`. `sources check` reports 0 problems.
- **Sources not read.** None that the roadmap needs. Not opened: lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean, which 4.11's prose names as the second place where `gates` is applied. The prose carries the filed locator.
- **Import-closure counts.** The filed counts (125 files under TS/Transmission.lean, 54 under PL/Complete.lean, none in RC/Analytic/Zeta, DES or PNT.lean) were not recounted. The README does not repeat them. Its Conventions say only that no section uses a zero of a zeta function or the statement P.
- **Classical facts.** Finite covers, Dirichlet's unit theorem, Kronecker's theorem, the ideal norm and localisation are cited to Mathlib declarations; the isodiametric inequality to Tau Ceti. GlobalFields, GeometryOfNumbersAndQuadraticArithmetic and IrreducibilityCriteriaAndPrimeDivisors (on main) are compared.
- **New with the source.** The only References entries are the source texts. Every numbered statement of 1.1–4.11 is the collection's own construction, new with OAI26RHE/OAI26lib: channels, tags, depth gauges, decoders, routing, gifts, steps, consoles, chip systems, peeling, layouts and the gate step. The exceptions are the classical inputs just listed and three clauses written here:
  - finite interpolation (classical, written in the route);
  - the grid chip system and its lower bound;
  - the general forms 1.1(a′), 3.10(a′)/(b′)/(d′)/(e′).

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 343 edges, 0 problem(s)
```

The check places Part X right after PressureLawsAndTaggedPackets, the only roadmap supplier it can see. Parts III, IV, V, VI, VII, IX and XI are not in the merge order: Parts III and IV are board designs, and the rest are triaged targets. **The intake should place Part X after Parts III–VII, IX and XI** (triage G2): after Part IX, Part VIII coming before it, after Part XI, and before Part XII.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 560ed2ad1bc3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Bare form for board-only siblings.** PressureLawsAndTaggedPacketsPart{III, IV, V, VI, VII, IX, XI} exist only on the board, with no open PR. On Needs and Dependencies lines they are cited in the bare form, with the full name before every id (`PressureLawsAndTaggedPacketsPartV 3.6; PressureLawsAndTaggedPacketsPartV 4.8`), as Parts III and IV did for their board-only siblings. A probe on a scratch copy tested this. It added `PressureLawsAndTaggedPacketsPartV §3.6`, `PressureLawsAndTaggedPackets 9.99`, `Isoperimetry Layer 9`, `GlobalFields §3.99` and an own `§1.77`:
- it gave UNRESOLVED for each bogus id, so signed citations of Part I, main roadmaps and own ids are read;
- the single signed Part V citation made every bare Part V id read as "no roadmap has that name" (22 lines).

So the bare form is the only form the check accepts until those parts have open PRs; then every sibling citation should be signed.

**Ids are those the sibling briefs fix.** Each sibling is cited by its brief's id scheme, minor id = filed number: Part III 2.4, 3.7, 3.8, 4.9, 4.10 (its design); Part IV 4.8 (its design); Part V 2.3–2.5, 3.6–3.7, 4.8–4.9; Part VI 1.3–1.6, 3.12; Part VII 2.5, 3.8, 3.9, 4.11, 4.12; Part IX 2.6, 3.9, 4.10, 4.11; Part XI 1.2. If any sibling design falls back to contiguous ids, those citations change.

`roadmaps resolve` finds no unresolved cross-roadmap citation and no unknown Lean name. Mathlib and Tau Ceti names were checked by grep at the pins, since this host does not check them:
- Mathlib: `IsCompact.finite_cover_balls` (alias in Topology/MetricSpace/Pseudo/Basic.lean), `NumberField.Embeddings.card`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `NumberField.Units.dirichletUnitTheorem.exists_unit`, `Ideal.absNorm_span_natCast`, `IsLocalization.mem_map_algebraMap_iff`, `NumberField.RingOfIntegers.basis`, `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`, `Real.add_one_le_exp`, `Filter.Germ`;
- Tau Ceti: `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean).

The worker's README scans (process residue, dropped names, anchors) report nothing, and no never-cite name occurs.

## Ownership and overlaps

- `roadmaps overlaps PressureLawsAndTaggedPacketsPartX` says no roadmap of that name is on main or in an open PR. No second copy exists, and no open PR drops an id cited here.
- `roadmaps grep` on main and the 446 open heads found no owner of chip systems, DigitSupply or the gate step.
- "saturated ideal" and "finite interpolation" match only other objects: torus ideals, holomorphic interpolation, and rigid cohomology.
- Part I (#7656 at 4300cfd) is cited at its README ids, which resolve.
- Within the family, the triage's ownership table holds:
  - definitions belong to Parts I and V;
  - the stage calculus is Part VI's, the gate calculus Parts VII and IX's;
  - the separation lemma is Part XI's, at its §2(d), which its brief keeps there (G4).
- Part V's brief moved M1–M7 here; no other brief claims them.

## Filed text

| Filed § | Here | Carried |
| --- | --- | --- |
| §1 | 1.1 | reworded. The rings are renamed 𝕎, 𝔹, 𝒬 (A, B, Q clash with the constants A, B and the costs Q), ε is renamed emb, P (port) is renamed Π, and the closed set C is renamed E. "Part VI §1(a)" follows the text to PressureLawsAndTaggedPacketsPartV 2.3(f), where the briefs of Parts V and VI placed it. Clauses (a′) and (d) are added. |
| §2 | 1.2 | reworded; Part I ids mapped (filed §§1(c)–(d), 3(a), 4, 5(a) → §§1.4, 1.5, 1.9, 2.1, 2.2). |
| §3 | 1.3 | reworded. The Teichmüller element t is renamed θ and c_i is renamed coord_i. (b′) is added, along with "gauge(d) = 𝕎 for d ≤ 0" in (a). |
| §4 | 1.4 | reworded. ϖ is renamed π and d is renamed 𝔇. The citation of Part V §6(a) for coding and frozen maps becomes 1.1(d), where Part V's brief moved those claims. The clauses at every prime are added. |
| §5 | 1.5 | reworded. σ is renamed λ in (c), ϖ is renamed π, and the design d is renamed Θ. The junk remark on log t is added to (d). |
| §6 | 1.6 | reworded. σ is renamed λ and the test u is renamed t′. |
| §7 | 2.7 | reworded. (d)–(g) are added; the triage's G1 binds them. |
| §8 | 2.8 | reworded. "Works(d, P, …)" reads "Θ works for (P, …)". |
| §9 | 3.9 | reworded. (f) is stated for a chip system 𝒞; the filed form takes the library's. (a′), (a″) and (f′) are added. The citation "Bound(z, w, x) of Part VII (R5)" becomes the local notation Bound_w with a pointer to the gate calculus's name, since Part VII's brief leaves the owner of Bound open. |
| §10 | 3.10 | reworded. (f) is stated for every admissible H; the filed text has the library's chosen H, which is one of them. (a′), (b′), (d′) and (e′) are added. The filed Needs citations "GlobalFields §§3.3, 3.5, IrreducibilityCriteriaAndPrimeDivisors §2.1, GeometryOfNumbersAndQuadraticArithmetic §4.4" ("for the general statements and the comparison") are carried in the Comparison paragraph. They are not prerequisites of the routes, which use Mathlib. |
| §11 | 4.11 | reworded; (a), (b) and (c) as filed, and (c′) added (GateStepAll holds; the grid constant). The filed lower bound #𝒞 ≥ 30 is moved to 3.9(a″) with its citation of Isoperimetry Layer 2, and 4.11's prose cites it. The filed Needs entry "Part IV §§2–3" is carried in 4.11's prose, where the filing uses it: Laws for a kit. It is not a prerequisite. |

## Beyond the filed text

- 1.1(a′): the claims of §1(a) for every commutative ring, with no injectivity.
- 1.1(d)(i)–(v) and 2.7(d)–(g): claims M1–M7, moved here by Part V's brief.
- 1.3(b′): any ℤ-basis.
- "gauge(d) = 𝕎 for d ≤ 0".
- 1.4: decoders at every prime.
- 3.9(a′): the grid chip system with 81 buckets.
- 3.9(a″): the lower bound, as a statement.
- 3.9(f′): every H > 0, with the grid constants.
- 3.10(a′), (b′), (d′): any N ≥ 2. 3.10(e′): any tiling radius.
- 4.11(c′): GateStepAll holds; with the grid, C = 10⁶·e^(2·10⁶); and A = e^(10⁶) for every chip system of at most e^(10⁶)/10^53 buckets.
- The Checks listed in the adversarial table.
- The Conventions' letter table and witnesses.

## Doubts about the filed text

- No filed statement is believed false.
- The triage's G7(e) says that the last claim of §1(a) needs injectivity of ι. It does not: the kernel of ι_M is torsion, and saturation absorbs it. The README states 1.1(a′) without injectivity and keeps the filed (a).
- The import-closure counts of the filed §11 remark were not recounted (see Sources). That paragraph is not a statement, and the README leaves the counts out.
- lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean was not opened. Its filed role (a second application of `gates`) is carried as filed.
- Plain renamings, not corrections: the letters of the Conventions (π for the element of O_K as in PressureLawsAndTaggedPacketsPartIII 4.10, Θ, 𝔇, λ, Π, θ, emb, 𝕎, 𝔹, 𝒬).
