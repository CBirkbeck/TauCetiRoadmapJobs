# PORT-PressureLawsAndTaggedPacketsPartXI

Port of `packages/PressureLawsAndTaggedPacketsPartXI` into `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/`
(`README.md`, `Suggested.lean`, `metadata.toml`).

- **Branch:** `roadmap/pressure-laws-and-tagged-packets-part-xi`, from `6a08b50`.
- **Head commit:** `820666fb6ed0b79cf441fdaeeaf07af828df9d1d`
  ("PressureLawsAndTaggedPacketsPartXI: roadmap (README, Suggested.lean, metadata)"). Nothing outside
  the folder changed, and the working tree is clean.
- **Build** (`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI.Suggested`):
  `Build completed successfully (4020 jobs).` There are 2 warnings, both "declaration uses `sorry`",
  at lines 117 and 129 (`programme_coarse` and `programme_sharp`). There are no errors and no other
  warnings.
- **Gate:** `gate PressureLawsAndTaggedPacketsPartXI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  (note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)`).

## Draft pull request body

Adds the roadmap PressureLawsAndTaggedPacketsPartXI, the eleventh of the twelve parts of the
PressureLawsAndTaggedPackets family. The programme it serves ends in three results that the source
collection's formal assemblies reach from named inputs: every zero of the completed L-function of an
elliptic curve over ℚ lies on the central line `Re s = 1` (ZerosOfEllipticLFunctions), the rank of such
a curve equals the order of its L-function at `s = 1` (RankAndOrderOfVanishing), and Tate–Shafarevich
groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them
through PressureLawsAndTaggedPacketsPartXII, which proves from the calculus built here the coarse input
of PressureLawsAndTaggedPackets and the propagation theorem behind the collection's packet estimates;
this roadmap proves none of the three results. Over a setup of desks over a number field in the sense
of PressureLawsAndTaggedPackets, whose interfaces enter only as hypotheses, it builds the working
calculus of that step: consequences of the flow laws, the calculus of tags and power tags, reveals and
merges of desks, batches and chests (with a two-sided count of the integers of `K` in a cube of side
`e^w`), a ledger of cold costs, tapes, receipts and refundable mail, swaps, bids, wings and flights,
a radix descent of widths, a scalarised two-objective programme, order-one Gaussian batches, the floor
of the deficit, and kites with their seed exchange. Its headline theorems are:

- **Swap balance.** Under the pressure laws, a swap of a desk with injective signal into a rig has an
  exact balance of entropy, `combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y`, and its prices
  satisfy `r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket)`.
- **Descent of widths.** Under the world and tag rules, the pressure laws and harvest, for `K` Galois,
  a batch tagged on `(κ, b, m)` in the cube of width `w` gives, for `v ≤ w` with `4r_K ≤ e^v`, one in
  the cube of width `v` with no larger excess and per-lane entropy lower by at most
  `n_K(w − v + 4r_K e^(−v) + 3e^(v−w))`.
- **The scalarised programme.** For every `C ≥ 1` there is `D ≥ 1` such that, for large `t` and
  `M ≥ e^(t/10)`, a region of cost–deficit pairs with a seed law at cost `0 ≤ X ≤ Ct` and lag
  `1 ≤ Θ ≤ Ct` and a hard step reaches cost `Dt` and deficit `e^(−10t)` at arbitrarily large widths;
  a sharp form adds a soft step and reaches cost `X + D(p log(3/p) + g⁶/M)` at deficit `e^(−g)`.
- **Seed law.** Under the world and tag rules, the pressure laws, harvest and Gaussian coupons, with a
  seed gate and caps (given by destruction or by the rebates), the region of a kite has the seed law at
  cost `(p + 16τ)R_K/2 + 10p log(3/p)` and lag `(3D + R_K + 20) log(3L/τ)`.

`Suggested.lean` states both clauses of the programme theorem with the eight definitions they need;
the swap balance, the descent and the seed law need the desks, batches and flows of
PressureLawsAndTaggedPackets, which are not in Mathlib or Tau Ceti at the pins, and its docstring says
so.

## Roadmaps this one depends on that are still pull requests

- **PressureLawsAndTaggedPackets** (new-folder pull request, head `4300cfd`): the only roadmap on a
  `*Needs:*` line. Sections used: §§1.1, 1.3–1.11, 2.1–2.3, 2.5–2.9 and 2.11–2.13; §5.8 is named in
  prose only (Scope and ownership). In the merge order it stands two lines above this roadmap, with PressureLawsAndTaggedPacketsPartXII
  between them (Unresolved, below).
- Named in prose only, not as suppliers: RankAndOrderOfVanishing §4.1 (the statement `P(1/2)`, in the
  paragraph on the analytic input; open, head `12317da`, §4.1 defines `P(σ)`), ZerosOfEllipticLFunctions
  (Summary; open), ParetoEfficiencyAndScalarization (Compared only and the classification of 4.12; open).
  TateShafarevichFiniteness (Summary) is on main.

The dependency check shows no UPWARD, CYCLE or `moved:` line.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file unchanged: the module docstring, `Pair`, `Region`,
`Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` (the definitions the two theorems need, with real
bodies) and `programme_coarse`, `programme_sharp`. It has no padding, no sorry'd data, no `set_option`,
no `lemma`, one Mathlib import (`Mathlib.Analysis.SpecialFunctions.Log.Basic`) and no Tau Ceti import.
The three other headlines (3.8(c), 4.11(b), 5.14(e)) are not statable at the pins and the docstring says
what each lacks. No headline statable at the pins is missing.

**Binder check.** I appended `#check @name` for the ten declarations to the file, elaborated it once
with the build command, and restored the file (byte-identical to the package's, confirmed by `diff`).
The ten elaborated types are identical to the worker's list in `signatures.md`. There is no `variable`
block, every hypothesis of the two theorems is in its own signature, and each type matches README
4.12(a)–(b) clause by clause. Nothing changed.

## Supplier replacements and duplication removals

None. No statement of the README is stated by Mathlib or Tau Ceti at the pins, by a roadmap on main, or
by an open roadmap pull request.

- Every library name the README cites was elaborated at the pins in the same scratch run (34 names):
  `ConvexOn`, `Ideal.pow_right_mono`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`,
  `Subalgebra`, `IsGalois`, `MeasureTheory.measure_biUnion_finset`,
  `MeasureTheory.measure_biUnion_finset_le`, `MeasureTheory.measure_mono`, `Real.volume_pi_closedBall`,
  `Nat.le_ceil`, `Real.add_one_le_exp`, `Filter.atTop`, `Filter.Eventually`, `Filter.Frequently`,
  `csInf_le`, `le_csInf`, `Real.exp`, `Real.log`, `Real.eulerMascheroniConstant`,
  `NumberField.RingOfIntegers`, `NumberField.discr`, `Chebyshev.tendsto_theta_div_atTop`, and Tau Ceti
  `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`
  (TauCeti/Topology/LocallyConstant/SeparatesPoints.lean). All exist with the statements the README
  gives them.
- By object (`roadmaps grep` over main and the open heads): "PowerTag" and "tagged packet" occur only in
  PressureLawsAndTaggedPackets (the supplier); "chest(" and "refundable" occur nowhere; "Ruzsa" hits are
  the Shannon-entropy and additive-combinatorics forms (EntropyAndSourceCoding, AlmostPeriodicityAndBohrSets,
  GowersInverseTheorem and the like), not the flow entropy of 3.8(a); "flow entropy" on main is the
  entropy of a measure-preserving flow (ClassicalErgodicTheory); "scalarisation" hits are
  ParetoEfficiencyAndScalarization (compared, not used, in 4.12) and unrelated uses; "finite
  interpolation" hits on main are polynomial interpolation (InformationTheoreticCryptography,
  PadicDifferentialEquationsAndRigidCohomology) and Runge-type interpolation (GlobalHolomorphicFunctions),
  none a subalgebra of functions on a finite set separating the pairs a function distinguishes.
- Pinned Tau Ceti: no desk, power tag, combine, refundable mail, `AtWidth` or `Reach` (the hits for
  "combine", "Reach" and "lower envelope" are unrelated: vector-bundle atlases, kernel reachability, a
  Laplacian lower envelope). Pinned Mathlib: only the asymptotic lattice counts
  (`ZLattice.covolume.tendsto_card_div_pow` and variants), not the two-sided count of 1.4(b) with the
  tiling radius; Stone–Weierstrass for real `C(X, ℝ)` only, not 1.2(d)(ii).
- Restatement of the supplier: 0.15 states consequences of the flow laws of PressureLawsAndTaggedPackets
  §1.8, not the laws (read at its head: the laws, the nonnegativity of costs and `ent ≤ rangeLog` are
  cited, not restated); 1.1(b) extends PowerTag from the bands inside `b` (§1.9) to every `c ⊆ b` and
  says so.

**Ownership against open work.** The open roadmap pull requests were searched with the tools (index of
2026-12-23, 463 open heads at the last run), and the board's packages of the family were read. One
ownership question is open and is not settable in this port (Unresolved, below).

## Changes made in the port

1. **Package review C01 applied** (REV-PKG-PressureLawsAndTaggedPacketsPartXI/C01, small correction;
   the round-1 red-team version of the same remark had been disputed on the ground that the paragraph is
   right for the family's twelve parts, which it is). Scope and ownership, paragraph on the instances of
   the classes: after "Destruction follows from the others by PressureLawsAndTaggedPackets §5.8" two
   sentences are added saying that these names follow the family's numbering in twelve parts, and that
   the Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the same
   instances under other names (the world rules, the tag rule, the pressure laws, harvest, rebates and
   Gaussian coupons under a PressureLawsAndTaggedPacketsPartII; engines, the coarse input and the packet
   estimates under a PressureLawsAndTaggedPacketsPartIII). Checked against the supplier at `4300cfd`
   (its Summary, Downstream consumers and Scope and ownership). The sentence is a comparison, without
   process narrative.
2. **Timeless wording.** Downstream consumers: "*PressureLawsAndTaggedPacketsPartXII* is to use …" and
   "*PressureLawsAndTaggedPacketsPartX* is to use …" → "… uses …".

The other remarks of the accepted review (C02–C05, N01) and of both red-team rounds were already applied
in the package (FIX-RT~1, FIX-RT~2); I checked each in the text. The README was already in the shape the
brief asks for (Summary, Conventions, Layers 0–5 each with Examples and Dependencies, Downstream
consumers, Scope and ownership, Exact supplier contracts, References), so no reordering was needed.
`metadata.toml` is the package's (`topic = "math.NT"`, `core = true`): the roadmap builds number theory
(costs and entropies of signals in rings of integers, lattice-point counts, toward zeros of L-functions),
as for the base roadmap, whose metadata is the same.

**Read as an upstream reviewer.** I found nothing a mathematician would flag as wrong, vacuous or
unsourced beyond the two items above. The recomputations are in the table below.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.15(a) shift invariance | one desk of entropy e, t = exact(1, id), start s ≤ 1, shift x | both sides (1 − s)e by the reveal law (Q(v, s, reveals(1)) = Q(v, 1, 0) + (1 − s)e) | holds | none |
| 0.15(b) growth | one desk, t = 0, d = 2; start −1, d = 0 | Q(v, 0, exact(2, id)) = 2e = 2·ent(id); at s = −1: e > 0 = Q(v, −1, 0) + 0 | holds for s ≥ 0, fails for a negative start (Check) | none |
| 0.15(b) route | convexity of φ(z) = Q(v, s, t + exact(z, f)), a → ∞ | φ(d) ≤ (1 − 1/a)φ(0) + d·ent(f) + Σ(E − s_i)e_i/a → φ(0) + d·ent(f) | step valid; the convexity law of the supplier's §1.8 has exactly the form "t + u shifted by x" used | none |
| 0.15(c) | constant map; injective h; two desks e₁, e₂ | ent(const) = 0; ent(h∘f) = ent(f); ent(id on product) = e₁ + e₂ | holds | none |
| 0.15(d) triangular law | A = ℤ/2 fresh desk twice, f = g = u = id; without u | 2 log 2 = 1.3863 on both sides; without u: ≤ log 2 = 0.6931 < 1.3863 | holds; the variant fails (Check) | none |
| 1.1(c) overlap | b = (1, 2), l = (1, 1.5), r = (1.45, 2); gap pair (1, 1.4), (1.5, 2) | a_r = 1.45 < b_l = 1.5; band (1.35, 1.55) inside b, in neither of the gap pair | holds; a_r < b_l needed | none |
| 1.1(d) split | b = (1, 2), t = 1.45 and 1.499, y = 10, y < 0 | ℓ_l + ℓ_r = 0.405465 + 0.321584 = 0.727049 and 0.693814 vs ℓ_b = 0.693147; ratios 1.5, 1.3793; 16ℓ_r = 5.145; (μ_l + μ_r)·10 = 5.2299 ≤ 5.5; for y < 0 the left side is negative since μ_l + μ_r − μ_b = 1/t − 1/m > 0; ℓ_c ≥ (b − a)/(4a) ≥ ℓ_b/4 | holds (16 is generous: 4 suffices) | none |
| 1.2(d)(ii) interpolation | {1, 2, 3}, M = {g : g(1) = g(2)}, f = (1, 1, 0) and (1, 0, 0); two points over ℤ and ℚ; α empty | (1, 1, 0) ∈ M; (1, 0, 0) ∉ M and breaks the hypothesis; ℤ-subring {(a, a + 2b)} misses (0, 1), ℚ has (0, 1) = ½(0, 2); α empty: the empty function lies in M | holds; field and unital subalgebra needed | none |
| 1.3(e) per lane | 3 lanes, desk e = 6, ht = 3 | e = 2, h = 1, excess = 1 − 2mμ/n, 3·excess = 3 − 6mμ/n | holds | none |
| 1.3(c) reveal batch | block on B → range f, lanes #B·#I | e per lane #B·H/(#B·#I) = H/#I; h ≤ #B(r + ε#I)/(#B#I) = r/#I + ε | holds | none |
| 1.4(b) chest count | ℚ at e^w = 100 and at e^w = 4 (r = 1); ℚ(i) at e^w = 100 | ℚ: #101, log 101 − log 100 = 0.00995 ≤ 0.04r; e^w = 4: #5, log 5 − log 4 = 0.2231 ≤ 1; ℚ(i): Hartley image {(u, v): u ≡ v mod 2}, covolume 2 = √4, #chest = 51² + 50² = 5101, log = 8.5372 vs 2·log 100 − log 2 = 8.5172, gap 0.0200 ≤ 0.08r | holds | none |
| 1.4(b) route | u = 2r/e^w ≤ 1/2 | log(1 + u) ≤ u; log(1 − u) ≥ −u/(1 − u) ≥ −2u (at u = 1/2: −0.693 ≥ −1) | holds | none |
| 1.4(c) | Cubic(u), Cubic(v), e^u + e^v ≤ e^w | ‖har(x + y)‖ ≤ e^u/2 + e^v/2 ≤ e^w/2 | holds | none |
| 2.5 Check | d = 1/2, H > 0 | depth-blind cold cost: H ≤ H/2 false | the Check separates | none |
| 2.6 Check | fresh desk on two points, ρ = 1 | e_y = log 2, e_k = 0, income = log 2; ht_k + log 2 ≤ 0 impossible | Refundable(id, 0, ρ) fails for ρ > 0; holds at ρ = 0 | none |
| 2.7(c) | b = (1, 2), #t = 1, ε = 1 | δ = 1/2, c = (1, 3.2974), ℓ_c = 1.1931, loss #N(log 2 + ½) ≤ #N(log 2 + 1) | holds | none |
| 3.8(c) balance and expense | Y constant, X injective; chain of ticket bounds | combine = H_x(X) = e_x; liquid_k(ticket∘pr₂) + r ≤ liquid_z(ticket∘pr₂) ≤ ht_x + liquid_y(ticket), receipt and tape add ρ·income and Σ r(S_i) | holds | none |
| 3.9 payout | I empty, E = Δ = 0; symbolic sum | losses sum ≤ E + u·combine − u·e_x = Δ + E; Σ p_i·loss_i ≤ D(Δ + E) − (D − q)Δ = qΔ + DE; θ(M − u·income) ≤ B·(mail loss) uses θ ≤ B, B ≥ 0 | holds | none |
| 3.10(a) wing | b = (1, 3/2), a = 1, m = 3, L = 4 (Fit: ½ ≤ 1, 1.5 ≤ 2, 1.5 ≤ 1.7; Scale: 3 ≤ 4 ≤ 6) | p = 1/3, q = 1/4, high band (4, 6), μ = 1/12, a·m·μ = 1/4; ℓ_b = 0.4055 ≤ 0.6667 ≤ 1.6219; (L/m)p = 4/9 > p | holds; the inverse rate is excluded | none |
| 3.10(a) cost identity | general wing | a·excess(L·b, m)/L = a·h/L − a·m·μ_b·e/(L²n) = h_t − q_t·e_t | holds | none |
| 3.10(b) flight | 3.9 at u = eu, ν = hu, Δ = gain | cost(z) + Σ credit ≤ hu·ht_x − q_t e_t(x) + C + (q′ − q_t)gain + DE + B(gain + E) + ε | holds | none |
| 3.10(c) clip | stain of the full chest batch at v′, 1.4(b) lower count | deficit = fuel(v′) + (V′ − v′)/L + gain − eu·H + (4r/e^(v′) + 4r/e^(V′))/L = fuel(V′) + … | holds | none |
| 4.11(a) register | ℚ, n = 10, k = 2, f = (3, 7), nearest-integer rounding, e^w = 14 | roll (0, 3, 37); mirrors 0.37, 3.7; digits 0, −1; decoding 3, 7; closeness 0.7, 0.37 ≤ 14/18 = 0.778; with n^(k−i): 370 | holds; the inverse scaling fails | none |
| 4.11(b) radix | w = 10, v = 5, r = 2; general n | n = 154, log n = 5.0370 ≤ 5.0674; e^w/153 + 4 = 147.96 ≤ 148.41; in general log n ≤ (w − v) + u/(1 − u) + 2e^(v−w) ≤ w − v + 4r/e^v + 2e^(v−w) | holds | none |
| 4.11(b) wing form | per-lane bound divided by n_K L | deficit(v, y) ≤ fuel(w) − (w − v)/L − e_t(x) + (w − v + …)/L = deficit(w, x) + (4r/e^v + 3e^(v−w))/L | holds | none |
| 4.12(c) exchange inequality | symbolic, Exchange(k, zs) | t-terms: zst − st + (1 − z)st = 0; k-terms (3 − z)sk ≤ 3sk (k ≥ 0 as zs ≤ 1); constants (3 − z)s on both sides | holds | none |
| 4.12(c) weight step | z = s = 1/2, Θ = 1; general | w(1) − w(1/2) = 20.3178 − 11.1986 = 9.1192 ≥ 5.4486; in general w(2s) − w(s) = 3Θs log(8/(zs)) + 3Θs(4 − 2 log 2) ≥ that + zs | holds | none |
| 4.12(c) envelope | A = {(0, 3), (2, −1)} | B = 0, 1, 2, 2 at s = 0, 1/4, 1, 3; with x + sd at s = 3: −1 | holds; d + 1 needed | none |
| 4.12(c) width lemma | X = Θ = 1, z = 1/2 | Y = 101, Y/z² = 404, margin excess 24 + 15 = 39 | holds | none |
| 4.12(b) coarse | C = 1; the route's steps at g = C, t^(1/4), 10t | 101 + 408 + 5 + 14 = 528 = 122 + 406 | holds | none |
| 4.12(b) Lean | one-pair region R ≡ {(0, 0)}, J ≡ {(0, 0)}, X = 0; R ≡ ∅ | Exchange at t = 0 needs 0 ≤ v − u ≤ 2, Θ log 4 ≥ 0; Hard holds for C ≥ 0, M > 0; Reach holds; for R ≡ ∅ Seed fails (high clause needs a member) | hypotheses satisfiable, conclusion not among them; total functions (`M⁻¹`, `log (3/p)`, `log (8/(v − u))`) only at nonzero arguments under the hypotheses | none |
| 5.13(b) edge | every band; refBand (1, 3/2) | 2·edge = μ log(1/(aμ)) + b⁻¹ log(b/a), so the bound is b⁻¹ log(b/a) ≤ μ, i.e. log z ≤ z − 1; edge 0.318257 ≤ 0.349769 | holds | none |
| 5.13(b) target | ℚ and ℚ(i) at refBand | target_ℚ = −0.267360 + 0.318257 = 0.050897 ≤ 1.464816; target_ℚ(i) = −0.219413 + 0.318257 = 0.098844 ≤ 1.580341 | holds | none |
| 5.13(a) cost of the low wing | general | a·feeG − aμ(vol − ℓ)/n + 100(a/a_b)e^(−g) + 5p e^(−g) ≤ a·target + 200e^(−g) + 10e^(−g) | holds | none |
| 5.13(c′) floor | Caps(κ, m, T) of the supplier's §2.11 on the high band (ratio ≤ 1.7 ≤ 2) | e_t ≤ fuel_t(w) + Te^(−w)/L; T = 0 gives deficit ≥ 0 | holds without Laws and without a Galois hypothesis | none |
| 5.14(a) narrow wing and kite | b_b = (3/2)a; base (1, 3/2), τ = 1/30000 | p = 1/3 at the boundary; fit 1.5 + 2τ ≤ 1.7(1 − 2τ); p(wing 2) − p = 9.630e−5 ≤ 5.333e−4; p(wing 1) − p(wing ½) = 2.407e−5 ≤ 1.333e−4 | holds | none |
| 5.14(e) constants | the kite over ℚ, D = 1 | starting = 7.3241 ∈ [0, 30] (p log(3/p) ≤ 3/e); lag = 23·log 90000 = 262.37 ≥ 1 and ≥ 12 log 9 = 26.37 | holds | none |
| Summary headlines | against 3.8(c), 4.11(b), 4.12(b), 5.14(e)–(e″) | same hypotheses (Layers 3 and 5 assume Laws; the seed law with caps from destruction or rebates) | agree | none |
| Scope clause added | the supplier's Summary, Downstream consumers and Scope and ownership at `4300cfd` | Part II: world rules, tag rule, pressure laws, harvest, rebates, Gaussian; Part III: engines, coarse input, packet estimates; §5.8: Destruction under WAPI, Laws, Harvest, Rebates | the added sentences are true | clause added |

Context (item 2): no `variable` block; every hypothesis is in the signature. Generality (item 3): the
README and the Lean quantify identically (every region, real `X`, `Θ`, `M`, `p`, `g`).

## Checks

- Dependency check:

      depcheck: 94 roadmaps, 406 edges, 0 problem(s)

  (an earlier run in this job, before the board's index changed, printed `depcheck: 96 roadmaps, 414
  edges, 0 problem(s)`). No UPWARD, CYCLE or `moved:` line for this roadmap.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
      sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (checked
  against main at `494e9cb`, the tool's index, and 463 open heads).
- `roadmaps overlaps PressureLawsAndTaggedPacketsPartXI`: no open pull request changes this roadmap; no
  cited id is dropped.

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (paragraph on the classes) | PressureLawsAndTaggedPackets, Downstream consumers | yes (head `4300cfd`) | yes | names a planned PressureLawsAndTaggedPacketsPartII (world rules, tag rule, pressure laws, harvest, rebates, Gaussian coupons) and PartIII (engines, coarse input, packet estimates) |
| Scope and ownership (paragraph on the classes) | PressureLawsAndTaggedPackets, Scope and ownership | yes | yes | the same grouping of the instances |
| Scope and ownership (paragraph on the classes) | PressureLawsAndTaggedPackets §5.8 | yes | yes | Destruction under WAPI for setups with Laws, Harvest and Rebates (unchanged) |

Not changed but re-read at the head: §1.8 (the flow laws, in the form 0.15 uses), §§1.10–1.11 (batches,
excess, edge, target; the Check values of 5.13 recompute), §2.3 (fresh desks with `ht = 0`, merges,
images, kernels and blocks, as 1.2(a)–(b), 1.4(d) and 2.6 use them), §2.9 (Scale, Fit, rate, SeedGate,
as 3.10 and 5.14 use them), §2.11 (Caps on bands with `b ≤ 2a`, Destruction), §2.12 (`r_F ≥ 1`, a
fundamental domain of volume `abs(d_F)^(1/2)` inside the sup-ball of radius `r_F`), §2.13 (caps from
Laws and Rebates); RankAndOrderOfVanishing §4.1 at `12317da` (defines `P(σ)`).

## Unresolved

- **PressureLawsAndTaggedPacketsPartXII restates this roadmap.** Its accepted package on the board (not
  an open pull request, so outside the brief's duplication sweep, which removes nothing for it) states,
  as its own Layer 0, "the working layer filed for the planned eleventh part
  (PressureLawsAndTaggedPacketsPartXI), stated here because the coarse step and the cut cannot be stated
  or proved without it", numbered §0.k after the filed §k, with its own `Suggested.lean` stating the two
  clauses of the programme theorem. The merge order lists PressureLawsAndTaggedPacketsPartXII directly
  above this roadmap. Both filed texts give this material to Part XI ("Part XII takes from this part …";
  Part XII's Scope). This roadmap cannot cite a board package, so it keeps its statements; it is the
  first of the two to become a roadmap pull request. Two owners of the same objects are a duplication
  the family has to settle: the natural repair is that PressureLawsAndTaggedPacketsPartXII cites this
  roadmap's sections (by the §n of the filed numbering, as its consumers line here records) and drops its
  Layer 0, and moves below this roadmap in the merge order. Until then this README's Summary and
  Downstream consumers describe Part XII as the filed texts do, which its package does not yet follow.
- The family's numbering differs between this roadmap (twelve parts, from the filed texts) and the open
  PressureLawsAndTaggedPackets (a Part II and a Part III); the README now says so (Changes, item 1). The
  supplier's paragraphs are the ones to bring into line at its next revision.

## Filed text

| Filed | Here | Carried |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions (Numbering); Downstream consumers; Scope and ownership | reworded (as in the package). The port makes the consumer lines timeless ("uses") and adds the sentence on the supplier's naming of the family's parts |
| The analytic input | Scope and ownership, "The analytic input" | corrected: RT-PressureLawsAndTaggedPacketsPartXI~1a/C02 (filed "the statement P of RankAndOrderOfVanishing §4.1" → "the statement P(1/2) of RankAndOrderOfVanishing §4.1"). "Part I §15(b)": cited: Mathlib `Chebyshev.tendsto_theta_div_atTop`, which Part I at its head names for the prime number theorem (it has no §15); the filed "proved there without hypothesis" holds of the Mathlib theorem. "Part I §16(d)" follows the text to PressureLawsAndTaggedPackets §5.8, where Part I states destruction |
| What the statuses mean | Conventions, "Sources and status" | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; Part I ids follow its text to §§1.1–1.11 and 2.1–2.13. Part IV §§1, 8(c) and Part V §§1–2 are refused by the section check (not roadmaps on main, in an open pull request or in the merge order before this one), recorded as this brief records a supplier gap: the statements used are stated here (Part IV §1 as §0.15, with a sentence saying it belongs with Part IV's first layer; Part IV §8(c) as the route of 1.4(b) from PressureLawsAndTaggedPackets §2.12; Part V §2 as the route of the Ruzsa inequality in 3.8(a)). From Mathlib: same |
| Notation and conventions | Conventions | reworded (letters renamed as in the design; library names kept) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; (d)(ii) a clause of its own; the remark on Part V §6(a) became the consumer line for PressureLawsAndTaggedPacketsPartX (the triage's decision) |
| §3 | 1.3 | reworded (values of the signal read entrywise; Doubts) |
| §4 | 1.4 | same statement; route of (b) direct |
| §5 | 2.5 | same |
| §6 | 2.6 | reworded |
| §7 | 2.7 | same |
| §8 | 3.8 | reworded; the deck identification of combine kept as prose with the deck defined, without the refused Part V citation; (b′) added |
| §9 | 3.9 | reworded (w, L → ν, B) |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded |
| §12 | 4.12; `Suggested.lean` | reworded (Λ → Θ); (a)–(b) declared as `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `programme_coarse`, `programme_sharp`; status "proved in the collection's Lean development" kept |
| §13 | 5.13 | same; (c′), (c″) added |
| §14 | 5.14 | reworded (r → τ); (e′), (e″) added |
| Why it matters | Summary (end goal and chain); Scope and ownership | reworded |
| Known sources | References; locators in each section; Compared only | reworded; printed numbers only |

The port touched two rows (Scope paragraph, through the consumer lines and the paragraph on the classes);
every other row is the package's as accepted.

## Beyond the filed text

Added in the port:
- The two sentences of Scope and ownership comparing the family's twelve-part numbering with the
  supplier's naming of its Parts II and III (a comparison read in the supplier at its head).

Carried from the package (added there and reviewed): Layer 0, §0.15 (consequences of the flow laws);
1.2(c′) and 1.2(d)(ii); 3.8(b′); 5.13(c′), (c″); 5.14(e′), (e″); the edge bound for every band; the
existence of rounding maps; reveals and merges as predicates; the direct routes of 1.4(b) and 3.8(a); the
Checks; the comparisons with Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`
and with ParetoEfficiencyAndScalarization; the list of homonyms; the definitions of `Suggested.lean`.

## Doubts about the filed text

- §3(a): "each value of y's signal is a value of f" cannot compare maps on different lane sets; the
  README reads it entrywise, as the library's `Out` does (from the design).
- The analytic input: the filed characterisation of Part I §16(d) ("whose step on zeros Part I records
  and does not follow") is not borne out word for word by PressureLawsAndTaggedPackets §5.8 at its head,
  which states destruction with a route through 5.2 and 5.4–5.7; the README keeps the filed point in a
  neutral form (from the design).
- §12(c): the filed margin bound zX(98 − 100z) + zΘ(65 − 70z) is weaker than a computable one; both are
  positive for z ≤ 1/2.
- §12(b), status "proved in the collection's Lean development": I did not open OAI26lib in this port.
  Earlier lanes read LP.lean, LP/Coarse.lean, LP/Iterate.lean and LP/Solution.lean at commit 25d68c0;
  LP/Seed.lean (the width lemma) could not be opened by any lane. The status stays as filed.
- Part IV §§1, 8(c) and Part V §§1–2 are not roadmaps and cannot be suppliers; their statements are
  carried here (row "Owned elsewhere"). This is not a doubt about the mathematics.
- None of the filed statements was found false.

## Suspicious passages

None.


Pull request: #8338 (roadmap/pressure-laws-and-tagged-packets-part-xi at 820666f)
