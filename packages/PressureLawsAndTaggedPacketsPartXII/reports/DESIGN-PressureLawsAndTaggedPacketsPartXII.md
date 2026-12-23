# DESIGN-PressureLawsAndTaggedPacketsPartXII: design report

Deliverables: `packages/PressureLawsAndTaggedPacketsPartXII/design/README.md` (about 1600 lines),
`packages/PressureLawsAndTaggedPacketsPartXII/design/plan.json` (97 targets in 5 layers),
`packages/PressureLawsAndTaggedPacketsPartXII/sources.toml` (the two certified entries, `cited_for` and
the library locator updated). No source text was added, no new source was fetched, and no
`needs-references.toml` was written.

## What the design covers

- **Layer 0, the working calculus of tagged batches (§§0.1–0.14).** Tags and power tags, overlapping
  bands and the split of a band; reveals, merges, Holds, vanishing and the separation lemma, with the
  consequences of the flow laws used below (0.2(e)); batches from images and reveals, marks and sealed
  batches; chests, with the counts of lattice points of `𝒪_K` in Hartley boxes (0.4(b)); cold costs,
  shots and tapes; receipts and refundable mail; docks; combine with the Ruzsa inequality for flow
  entropies, rigs and swaps; bids and their payout; wings, flights, slim rigs, the clip and stains;
  the radix register and the descent of widths; the scalarised two-objective programme (Exchange,
  AtWidth, Seed, Reach, Hard, Soft, its coarse and sharp clauses, scalarisation and the width lemma);
  order-one Gaussian batches, band costs and the floor; kites, gaps, the seeder, the seed exchange and
  the seed law. §0.k states the filed §k of the working layer filed for Part XI (see "Notions moved
  down").
- **Layer 1 (§§1.1–1.5), filed §§1–5:** plans and their quantities; addresses, refunds, comfort and
  padded envelopes; raw sources and tallies; trials and the slim specialisation; margins, the coarse
  margin, withdrawal and finance.
- **Layer 2 (§§2.6–2.10), filed §§6–10:** readiness and the advance; tuning, safety, the hard and the
  soft step; margins at order one from calibration; Hard and Soft on the region of a kite; the shape
  of a coarse kite, the sink, the coarse step `Studio ⇒ Coarse(κ)` and the place where calibration and
  `P(1/2)` are obtained; the comparison with OAI26RHE Lemma 3.130.
- **Layer 3 (§§3.11–3.14), filed §§11–14:** the cut, with its general form under calibration; load and
  masks; dyeing and the payload; recoding and the packet estimates.
- **Layer 4 (§§4.15–4.16), filed §§15–16:** the propagation theorem, its general forms over any Galois
  totally complex base field, where its inputs are proved and the library's consumers; the comparison
  with OAI26RHE Theorem 3.24 (no target).

The end goal named by the filed "Why it matters" (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing,
TateShafarevichFiniteness, reached through the packet estimates of PressureLawsAndTaggedPackets) opens
the Summary.

## The main design decision: Part XI is not a consumable supplier

The filed text takes most of its working layer from PressureLawsAndTaggedPacketsPartXI, by section and
declaration ("Owned elsewhere and not restated: … From Part XI …"), and cites PressureLawsAndTaggedPacketsPartIV
§8 (RMS). At the time of this design:

- PressureLawsAndTaggedPacketsPartXI is a triaged board target (`packages/PressureLawsAndTaggedPacketsPartXI/target.md`,
  no design), not on main, not in an open roadmap pull request and not in the merge order; the same
  holds of Parts IV and V (triaged; Part IV's design was not found on this board checkout or in the
  index of packages under review, which is empty for this family).
- A test README citing `PressureLawsAndTaggedPacketsPartXI §3.10` and `PressureLawsAndTaggedPacketsPartIV §4.8`
  on a `*Needs:*` line gave, from the section check:
  `UNRESOLVED: … PressureLawsAndTaggedPacketsPartIV §4.8: no roadmap has that name` and
  `UNRESOLVED: … PressureLawsAndTaggedPacketsPartXI §3.10: no roadmap has that name` (the dependency
  check ignores unknown names: `depcheck: 86 roadmaps, 343 edges, 0 problem(s)`).

The brief allows consumption only of roadmaps on main or earlier in the merge order, makes an
`UNRESOLVED:` line a defect, records a refused filed citation as a supplier gap, and plans a statement
whose owner is not a roadmap on main in this roadmap, "in a section of its own that says where it
belongs". So the design states the working layer here, as Layer 0, numbered so that §0.k is the filed
§k of Part XI (its triage fixes README ids with the same minor numbers: 1.1–1.4, 2.5–2.7, 3.8–3.10,
4.11–4.12, 5.13–5.14). Layer 0's opening paragraph and `## Scope and ownership` say where it belongs.
Every citation of Part XI, IV and V on a `*Needs:*` line became a citation of the Layer 0 section that
states it; the three refused citation groups are recorded in `plan.json` as gaps with this roadmap as
supplier and Layer 0 as section.

Consequence for the family (for the maintainers): Part XI's filing says it takes nothing from Part XII.
If Part XI is designed after this design is accepted, its statements are already stated here, and by
"cite, do not restate" its design would cite Layer 0; if instead Part XI is designed and ordered
first, Layer 0 becomes a set of citations (a swap that is a deletion, with the id map §0.k ↔ Part XI's
section k). The triage of this target (its R1) foresaw waiting for Part XI; the design does not wait,
and makes the swap mechanical.

## Notions moved down from later roadmaps

| Here | Filed for | What |
| --- | --- | --- |
| §§0.1–0.14 | PressureLawsAndTaggedPacketsPartXI filed §§1–14 | the whole working layer: tags, reveals, merges, Holds, vanishing, batches, marks, chests, cold costs, tapes, receipts, Refundable, docks, combine, rigs, swaps, bids, wings, flights, Slim, clip, stain, radix register, descent, the programme of §12, order-one batches, band costs, floor, narrow wings, kites, fold, Gap, seeder, seed exchange, seed law |
| §0.2(e) | PressureLawsAndTaggedPacketsPartIV filed §1(a), (d), (e), (f) | the consequences of the flow laws (costs nonnegative and monotone, the growth bound, the calculus of `ent`, the triangular law) |
| §0.4(b) | PressureLawsAndTaggedPacketsPartIV filed §8(c) | lattice points of `𝒪_K` in Hartley boxes, the rounding map, the chest count |
| §0.8(a) | PressureLawsAndTaggedPacketsPartV filed §2(e) | the Ruzsa inequality, stated for flow entropies of signals on contexts instead of decks |
| Conventions | PressureLawsAndTaggedPacketsPartIV filed §8 | `RMS(y, r)` |

Ownership was checked by object against main, the open pull requests and the board: no roadmap on main
or at an open head mentions perturbation plans, `Sharp/Protocols`, a radix register or a scalarised
two-objective programme in this sense (`roadmaps grep`: no match); "tagged packet" occurs only in
PressureLawsAndTaggedPackets (#7656); the Ruzsa inequality occurs in many roadmaps, always for Shannon
entropy or sumsets, a different object (the flow entropy is a price, as the filed text of Part IV
records), so §0.8(a) duplicates none of them; "scalarised" on main is the scalarised class of
CohomologyOfGroups, unrelated; GeometryOfNumbersAndQuadraticArithmetic (main) has covolumes and
lattice counts but no count of `𝒪_K` in Hartley boxes, so §0.4(b) has no other owner. On the board the
only other owner of Layer 0's material is Part XI's own filed text (with Parts IV and V for the three
facts above).

## Proposed Part IIs

None. When PressureLawsAndTaggedPacketsPartXI is ordered before this roadmap, the swap above is a
revision of this roadmap, not a Part II.

## Gaps

`plan.json` records three gaps, each with supplier `PressureLawsAndTaggedPacketsPartXII` and a Layer 0
section, for the refused filed citations: `working-layer-of-part-xi` (§§0.1–0.14),
`flow-consequences-and-boxes` (§§0.2(e), 0.4(b)), `ruzsa-for-flow-entropy` (§0.8(a)). All three are
planned as targets of Layer 0; no prerequisite is left open.

## Sources

- OAI26RHE and OAI26lib, both certified in `sources.toml` under the keys of the base roadmap. No
  source was fetched; the brief's rule on classical citations asked for none (see below).
- Locators of OAI26RHE re-checked in the cached extraction (printed page = page marker): Theorem 3.24
  p. 122 (OAI26RHE line 6194), §3.6 p. 242 (line 12384), 3.6.9 and Definition 3.127 p. 261 (lines
  13320, 13360), Definition 3.128 p. 262 (line 13389), Lemma 3.130 p. 264 (line 13464), 3.6.11 p. 266
  (line 13590), 3.6.12 p. 273 (line 13981), Definition 3.137 p. 274 (line 14004), Lemma 3.138 p. 276
  (line 14097), 3.6.14 p. 278, 3.6.15 p. 280, 3.6.16 p. 282, 3.6.17 p. 284, §3.8 p. 287 (line 14648).
- OAI26lib files read as text at commit 25d68c0 (statements read in full): `Sharp/Protocols/{Plan, Padded,
  Address, Raw, Tally, Trial, Slim, Margin, Finance, Advance, Tune, Update, MarginSharp, Perturb,
  CoarseShape, Sink, Coarse, Cut, Load, Dye, Payload, Recode, Spin, IField, Propagate}.lean`,
  `Sharp/Flowering.lean`, `Sharp/LP.lean`, `Sharp/LP/Solution.lean`, `Sharp/Protocols/Wings.lean`,
  `Sharp/Protocols/Flying.lean`, the signatures of `Sharp/Protocols/{PowerTag, Seed, Floor}.lean` and
  of `combine`/`ruzsa` in `Sharp/Protocols/Mixing.lean`; the declaration lists of the other Layer 0
  files. The Layer 0 statements follow Part XI's filed text, checked against these.
- Sources I could not read: none needed.
- Classical citations: the facts this README states that the collection did not originate are the
  field theory of 4.15(a), the bijectivity of algebra endomorphisms of a finite-dimensional field,
  ranks of rings of integers, measure additivity and the elementary inequalities for `exp` and `log`;
  each is cited to its Mathlib declaration at the pin. Everything else (desks, flows, batches, wings,
  plans, the programme, the cut, payloads, propagation, and the Ruzsa inequality and lattice counts in
  the flow and Hartley forms used here) is stated with the collection as its source, and I take all of
  it to be new with OAI26RHE/OAI26lib.

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartXII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 87 roadmaps, 350 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The suppliers are PressureLawsAndTaggedPackets (merge order 62) and
RankAndOrderOfVanishing (61), so the design is placed right after PressureLawsAndTaggedPackets.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 3ab47ea587fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Section
ids with gaps in their minor numbers (2.6–2.10, 3.11–3.14, 4.15–4.16) are accepted by the check.

## Supplier citations checked

| Cited | At | Found | States what is used |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets §§1.3–1.11 | #7656 at 4300cfd | yes | signal models, ghosts, worlds, tests, flows and the flow laws, setups, batches, `edge`, `target_K` |
| PressureLawsAndTaggedPackets §§2.1–2.3, 2.5, 2.6 | same | yes | WAPI with the tag rule, Probing, Grading (fresh, monotone tickets, merge, image, kernel, block), the pressure laws, harvest with its clause through `κ : L → K` |
| PressureLawsAndTaggedPackets §2.8 | same | yes | Gaussian coupons, `vol_K`, `feeG_b`, `span`, alphabets, forecasts |
| PressureLawsAndTaggedPackets §§2.9, 2.10 | same | yes | Upgrade, Free, Scale, Fit, `rate`, SeedGate; designs, Good, Works, Gates, Engines |
| PressureLawsAndTaggedPackets §2.11 | same | yes | Caps (two clauses), Coarse, Calibrated, destruction |
| PressureLawsAndTaggedPackets §2.12 | same | yes | `discFactor`, `r_F` with its tiling, Packets (two clauses) |
| PressureLawsAndTaggedPackets §5.8, §§5.3–5.4 | same | yes | named in prose only |
| RankAndOrderOfVanishing §4.1 | #7620 at 12317da | yes | `P(σ)`: some `C > 0` with `abs(θ(y) − y) ≤ C y^σ(1 + log y)²` for `y ≥ 1` |
| Mathlib (all names in the supplier contracts) | pin 9a422c5 | yes | read at the pin: `Polynomial.SplittingField.lift`/`.splits` (FieldTheory/SplittingField/Construction.lean), `Polynomial.SplittingField.instNormal` (FieldTheory/Normal/Basic.lean:91), `isGalois_iff`, `Algebra.IsSeparable.of_integral` (FieldTheory/Separable.lean:711, characteristic zero), `NumberField.IsTotallyComplex` and `NumberField.isTotallyComplex_of_algebra` (TotallyRealComplex.lean:219, 238; total complexity of the base passes to the extension), `NumberField.InfinitePlace.embedding_of_isReal`, `.not_isReal_iff_isComplex`, `RingHom.toRatAlgHom`, `AlgHom.bijective` (LinearAlgebra/FiniteDimensional/Basic.lean:672, finite-dimensional simple algebras), `NumberField.RingOfIntegers.rank` (NumberField/Basic.lean:443), `exists_nat_pow_near`, `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_mono`, `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Chebyshev.tendsto_theta_div_atTop` (LSeries/WeakPNT.lean:98) |

`Real.one_sub_inv_le_log_of_pos` is at Analysis/SpecialFunctions/Log/Basic.lean:314 (`1 − x⁻¹ ≤ log x`
for `x > 0`) and `isGalois_iff` at FieldTheory/Galois/Basic.lean:60. Tau Ceti: no declaration is used; Tau Ceti has no lemma "a square root
of `−1` gives total complexity" (grep of `IsTotallyComplex` at the pin).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1(c) Overlap needs `a_r < b_l` | `b = (1, 2)`, `l = (1, 1.5)`, `r = (1.5, 2)`, inner band `(1.4, 1.6)` | cut at `1.5` gives `(1.4, 1.5)`, `(1.5, 1.6)`; neither is strictly inside `l` or `r` | strictness needed | Check added |
| 0.1(d) split | `b = (1, 2)`, `s → 1.5` | `ℓ_l + ℓ_r → 0.405465 + 0.287682 = 0.693147`; `μ_l + μ_r → 1/3 + 1/6 = 1/2`; `16ℓ_r > 4.603` | holds | Check |
| 0.1(d) for negative `y` | `y = −10` | `(μ_l + μ_r − μ_b)·(−10) ≤ 0 < μ_b` | holds; bands chosen after `y` | none |
| 0.1(b) at order 0 | `m = 0` | `branch^0` is the whole ring | every map tagged; 1.2(d) uses it | none |
| 0.2(e) growth bound | `t = 0`, `u = exact(d, f)`, `x = d`, `s = 0` | `u` shifted by `−d` is `exact(0, f) ≤ reveals(0)` | gives `cold(exact(d, f)) ≤ d·ent(f)`, the flow law | consistent |
| 0.2(e) triangular law, degenerate | `g = 0`, `u` constant | `ent_c(f) ≤ ent_(c×c′)(f ∘ pr₁) = ent_c(f)` | equality | none |
| 0.4(b) chest of `ℚ` | `e^w = 100`, `r_ℚ ∈ [1, 1.5]` | `101` points; `log 101 − log 100 = 0.00995 ≤ 0.04`; with `abs(har) ≤ e^w`: `201`, `0.698` | holds; wrong normalisation excluded | Check |
| 0.4(b) lower count at the boundary | `4r_K = e^w` (`z = 2r_K/e^w = 1/2`) | `e^(−2z) = 0.3679 ≤ 1 − z = 0.5` | holds | none |
| 0.4(c) cubes add | `e^u = e^v = 1`, `e^w = 2` | `1/2 + 1/2 = 1 = e^w/2` | holds | none |
| 0.6(a) `Refundable(mail, 0, 0)` | ticket `0`, `ρ = 0` | reveal: `ht_k + r ≤ ht_x = liquid(0)` | holds | none |
| 0.8(a) Ruzsa, degenerate | `Y ≡ 0` | `combine(x, X, y, 0) = H_x(X)`, `combine(y, 0, z, Z) = H_z(Z)` | reduces to subadditivity | none |
| 0.8(a) Ruzsa against the library | `Mixing.lean` line 57 | `y.H Y + combine x X z Z ≤ combine x X y Y + combine y (−Y) z Z` | same statement | none |
| 0.9 payout, degenerate | `E = 0`, `Δ = 0` | losses `≥ 0` with sum `≤ 0` | all losses vanish | none |
| 0.10(a) prices | band `(1, 1.5)`, `m = 3`, `L = 4`, `a = 1` | `p = 1/3`, `q = 1/4`, `a·m·μ_high = 3·(1/3)/4 = 1/4` | holds | Check |
| 0.10(a) `ℓ_b ≤ 2p ≤ 4ℓ_b` at the edge of Fit | `a = 1`, `b = (0.5, 0.85)` | `p = 0.823529`, `ℓ = 0.530628`, `2p = 1.647059 ≤ 4ℓ = 2.122511` | holds | none |
| 0.10(a) `cost = a·excess(high, m)/L` | definitions | `h_t − q e_t = (a/L)(h − (m μ_b/(L n_K))e)`, `μ_high = μ_b/L` | holds; excess on the low band would differ by `L` | Check |
| 0.10(a) fuel bounds | `n = 1`, `m = L = 1`, `ℓ = log 1.7`, `R = 0`, `w = 5` | `fuel = 4.469 ∈ [4, 5]` | holds | none |
| 0.11(a) register | `ℚ`, `n = 10`, `f = (3, 4)`, nearest rounding | `roll = (0, 3, 34)`, mirrors `3.4`, `0.34`, digits `0`, `0`, errors `0.4`, `0.34 ≤ 10/18 = 0.556` | holds | Check |
| 0.11(a) fixed point of the error | `E = (E + e^w/2)/n` | `E = e^w/(2(n − 1))` | as stated | none |
| 0.11(b) wing form | definitions | `fuel(v) = fuel(w) − (w − v)/L` | `deficit(v, y) ≤ deficit(w, x) + (4r_K/e^v + 3e^(v−w))/L` | none |
| 0.12(a) Hard on a constant region | `R ≡ {(0, 0)}` | `0 ≤ e^(−g)`, `0 ≤ Cg⁴(e^(−g) + 1/M) + c(g)` needs `C ≥ 0`, `M > 0`, `c ≥ 0` | holds; `Reach(R, x, d)` fails for `d < 0` | Check, `C ≥ 0` added |
| 0.12(b) against the library | `Sharp/LP.lean` lines 71–87 | coarse and sharp clauses as stated | same | none |
| 0.12(b) coarse constant | `C = 1` | `122 + 406 = 528` | as stated | none |
| 0.12(c) envelope | `A = {(0, 0), (1, −1)}` | `B_A(s) = min(s, 1)` | nondecreasing, `≥ 0` | Check |
| 0.12(c) width lemma | `z = 1/2`, `X = 0`, `Θ = 1` | `Y = 50`, `d ≤ 200` | as stated | none |
| 0.13(a) low cost | `a/a_b ≤ 2`, `p ≤ 2` | `100·2 + 5·2 = 210` | matches `210e^(−g)` | none |
| 0.13(a) low deficit | `(1 + log 2π)/2 = 1.418939` | `g + 1 − 1.418939 + 5e^(−g) < g + 2` | holds | none |
| 0.13(b) at the reference band, `ℚ(i)` | `b = (1, 3/2)` | `edge = 0.318257 ≤ 0.349768`; `target = 0.098844 ≤ 1.580` | holds | Check |
| 0.13(b) at `ℚ`, `b = (1, 2)` | `edge = 0.346574`, `target = 0.089374` | `a_b·target ≤ 10` | holds | none |
| 0.13(c) floor sign | cube clause of Caps | `deficit ≥ −Te^(−w)/L` (with `ℓ_high = ℓ_b`) | holds | stated from Caps |
| 0.14(a) kite price | band `(1, 3/2)`, `r = 1/30000` | `p = 1/3`; `p(wing(1)) = 1/(1 − r) − 1/(1.5 + r) = 0.333381 ≤ p + 8r = 0.333600` | holds | Check (formula corrected in drafting) |
| 0.14(a) `q ≤ 2p` | `p + 16r ≤ p(1 + 0.0016)` | `≤ 2p` | holds | stated in (a) |
| 0.14(a) fold deficit | `r = 1/30000` | `log(1 + r) + log(1 + 2r) = 1.0·10⁻⁴ ≤ 3r = 1.0·10⁻⁴` | holds (concavity) | none |
| 0.14(e) `starting(K)` | `p = 1/3`, `r = p/10000` | `(10/3)log 9 = 7.324`, `(p + 16r)/2 = 0.1669` | `≤ R_K + 30` | Check |
| 1.1(d) `feeG` identity | `ℚ(i)`, `(1, 3/2)`, `w = 0` | left `0.070464 + 0.318257 = 0.388721`; right `0.098844 + (2.144730 − 0.405465)/6 = 0.388721`; without `−R_K/2`: `0.504246` | holds | Check |
| 1.1(d) price bound | sensor band `(1, 2)`, `a = 1` | `1/2 ≤ C log 2 = 0.693` | holds | Check |
| 1.2(a) owners | `ℚ(i)`, one owner; `ℚ` | `2f(j)`; `Arch ℚ` has one element | no design over `ℚ` | Check |
| 1.2(a) `uₕρ₀ = uₑω` | `a = 2`, `L = 4`, `n = 2`, `fee = 1` | `0.5·0.5 = 0.25 = (1/8)·2` | holds | none |
| 1.2(b) postage | `[F : K] = 2`, `n_K = 2` | `4` embeddings of `F` per owner; `postage = (1/4)·4·d₀ = d₀ = ρ₀` | holds | written into the route |
| 1.2(d) shelf bound | `T e^(−room) ≤ e^(−prec)` | sum `≤ vol_K(w) + 3·error ≤ shelf + ℓ` | holds with slack | none |
| 1.3(d) second tally | alphabet bound | `eu_N e_x ≥ cap + Σ limit − 9Σuₑ error ≥ … − 9ε` | holds | none |
| 1.4(c) fuel | Good's entropy clause over `n_K L` | `(v − R/2)/L − ε − mℓ/(nL) ≤ uₑ(size − U − pads)` | holds | none |
| 2.6(b) | `g = L = 1` | `1.367879 ≤ 1.444668` | holds | Check |
| 2.7(a) soft chain | `C = 1` | `242 ≤ 1000`; `1000ε ≤ e^(−τ)` iff `e^τ ≥ 1000` | holds (`τ ≥ 10000`) | Check |
| 2.7(a) hard chain | `C = 1`, `τ = A = 10000` | `212Cε + 100Cτ²ε ≤ 312Cτ²ε`; `11C + 10Cτ² ≤ 21Cτ²`; `1500Cτ³ ≤ Aτ⁴` | holds | none |
| 2.7(a) without doubling | `g = τ` | `20e^(−τ) ≤ e^(−τ)` false | `g = 2τ` needed | Check |
| 2.8 step (1) | `(1 + log 2π)/2 = 1.418939` | lower side `n(R/2 + B) + log 2`, upper `4.5n − n(R/2 + B)`, both `≤ n(R/2 + B + 6)` | holds | Check |
| 2.8 against the library | `MarginSharp.lean` lines 60–81 | calibration at order 1 with `min(a/C, 1/B)`, `Ca`, `δ`; no Galois hypothesis | same | route (3) rewritten in drafting |
| 2.9(b) premium | `2·prem ≤ A`, `log L ≤ t` | `prem(2g + log L) ≤ (A/2)(2g + t) ≤ A(t + g)` | holds | none |
| 2.10(a) at `t = 10` | `r = e^(−40)` | `4.25·10⁻¹⁸ ≤ 3.3·10⁻⁵`; `L·drift ≤ e^(−30)`; `log(3L/r) ≤ 51.1 ≤ 60` | holds | Check |
| 2.10(a) dyadic range | `t = 22` | `e^(8.8) = 6634`, `2e^(11) = 119748`, `t³ = 10648`; `m = 8192` passes `e^(0.4t)`, fails `t³` | the library's range differs from the manuscript's | Check |
| 2.10(b) step (3) | `n_K, L ≤ e^t` | `3e^(2t)e^(−10t) = 3e^(−8t) ≤ e^(−t)` | holds | none |
| 2.10(b) against the library | `Coarse.lean` lines 33–81 | Studio, reach_coarse, coarse, calibrate with the stated instances | same | none |
| 3.11(c) the choice of `r` | `4r_K e^(−w) ≤ e^(−1)`, `r_K ≥ 1` | `e^w ≥ 4e = 10.87`, `w ≥ 2.386` | denominators positive | "`w > 1`" added |
| 3.11 cost assembly | — | `start + 16r(w + 1) = pR/2 + r(8R + 16(w + 1)) + 10p log(3/p) ≤ pR/2 + p + 10p log(3/p)` | holds | none |
| 3.11 `p ≤ p log(3/p)` | `p = 1/3` | `0.3333 ≤ 0.7324` | holds (fails only for `p > 3/e`) | Check |
| 3.11 deficit | sink and fold | `3e^(−g) + 4r ≤ 4e^(−g)` | holds | none |
| 3.11(b) the constant | `Cut.lean` lines 45–48 (`.choose`) | any constant of the sharp clause works | choice-free statement | reworded |
| 3.12(a) dyadic `L` | `m = 3, 5, 8` | `16 ≤ 36`, `64 ≤ 100`, `64 ≤ 64`; factor `1` at `m = 3`: `16 ≤ 9` false | holds | Check |
| 3.12(a) a value of `load` | `ℚ`, `D = 1`, `ℓ = log 2`, `m = 1`, `w = 0`, `g = 1` | `1.059660 + 1.442695 = 2.502355` | computed | Check |
| 3.12(b) constant | — | `8⁶·64 + 13 = 16777229 < 10⁸` | holds | Check |
| 3.12(b) `log(3/p) ≤ 10 log(2/ℓ)` | `p ≥ ℓ/32`, `ℓ = 1` (worst case) | `log 96 = 4.564 ≤ 6.931` | holds | none |
| 3.12(d) recovery | `L ≤ 2m`, `g = 1` | `8m e^(−8) = 0.00268m ≤ 0.0368m` | holds | none |
| 3.12(d) cut hypothesis | `r_K ≤ e^w`, `g ≥ 1` | `4r_K ≤ e^(w + 4g)` (`e^4 = 54.6`) | holds | none |
| 3.13(a) | `ℚ(i)`, `1 + i` | `abs(σ) = √2`, `har ∈ {2, 0}`, `2 ≤ 2.83`, `2 ≤ 5.22` | holds | Check |
| 3.13(d) entropy | — | `m(ℓ_l + ℓ_r) + 2·n m e^(−g)/4 ≤ mℓ_b + n m e^(−g)` | holds | none |
| 3.14(d) absorption | `ℚ`, `r = 1`, `C = 1`, `D = 4129`, `m = 1`, `ℓ = 1`, `w = 0`, `g = 1` | left `4 + 0.693 + 4096 = 4100.69`; right `4129·0.693 + 4129 = 6991.0` | holds | Check |
| 3.14(e) `n_K e^(−λg) ≤ e^(−g)` | `n = 1, 2`, `g = 1` | `0.0183 ≤ 0.368`; `0.00067 ≤ 0.368` | holds | Check |
| 3.14(a) | `F = ℚ(i)`, `j` conjugation | `j⁻¹ = j`, `k = j ∘ ι` fixes `ℤ` | holds | none |
| 4.15(a) | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | totally complex with `i`; totally complex without `i`; real | one direction only | Check |
| 4.15(b′) | real place of `F` | restricts along `K → F` to a real place of `K` | `F` totally complex | general form added |
| 4.15(b) vs (b′) at `K = F` | `D_F(C)` depends on `F` | the planned uniform fees need `D` independent of `F` | filed form kept beside | none |
| Context (item 2) | 1.2(c), 2.7(b), 0.13(c) need `K` Galois for caps; 2.8 needs none; 3.12(d) needs the pressure laws only | read against the library's `variable` lines | hypotheses in scope as stated | none |
| Vacuity (item 6) | Cut, Payload, Studio | each quantifies over data tied to the setup; Studio contains Gates, not the conclusion | not vacuous | none |
| `P(1/2)` witness | `y = 1` | `abs(θ(1) − 1) = 1 ≤ C` | `C ≥ 1` | none |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope (preamble) | Summary, layer openings, `## How to read the build` | reworded; the list of the twelve subjects is not reproduced, the Summary names the development and its first part |
| The analytic input (preamble) | Conventions, "The analytic input"; 2.10(c) | reworded; "Part I §15(b)" is Mathlib `Chebyshev.tendsto_theta_div_atTop` (Part I has no such section; its Scope names this declaration): a plain slip, corrected; "Part I §16(d)" is PressureLawsAndTaggedPackets §5.8 |
| What the statuses mean (preamble) | Conventions, "Statuses" | reworded; T1/T2 carried at every route |
| Owned elsewhere (preamble) | Scope and ownership; supplier contracts | Part I citations at its README ids (§§1.3–1.11, 2.1–2.3, 2.5, 2.6, 2.8–2.12); Part XI items moved to Layer 0 (the section check refuses them: recorded as the gap `working-layer-of-part-xi`); Part IV §8 (RMS) moved to Conventions (gap `flow-consequences-and-boxes`); Part III §9 and Part V §9 named in prose in 4.15 as filed sections of the planned parts |
| Notation and conventions (preamble) | Conventions | reworded, with the renamings `u → uₑ`, plan's `h → uₕ`, `θ → ω`, refund `rate → ρ₀`, `ρ_i → dep_i`, extra `x → η`, tuning `u → τ`, `m : N → M` → `ν`, bid parameters `(u, w, …, L, …)` → `(e₀, h₀, …, sp, …)`, lag `Λ → Θ` |
| §1 Plans and their quantities | 1.1 | reworded (renamings); RMS defined in Conventions; wings from 0.10(a) |
| §2 Addresses and padded envelopes | 1.2 | reworded; Part XI §§3(c), 6(a) → 0.3(c), 0.6(a) |
| §3 Raw sources and tallies | 1.3 | reworded; Part XI §1(b) → 0.1(b) |
| §4 Trials and the slim specialisation | 1.4 | reworded; Part XI §§2(a), 2(c), 4(a), 6(b), 7(a), 7(c), 8(b), 10(c) → 0.2(a), 0.2(c), 0.4(a), 0.6(b), 0.7, 0.8(b), 0.10(c); "receives" written as `Holds(y, z, id)` |
| §5 Finance and margins | 1.5 | reworded; Part XI §§2(a), 3(d), 6(b), 9, 13(b) → 0.x |
| §6 Readiness and one advance | 2.6 | reworded (`a`, `b` of (b) renamed `y`, `z`; extra `η`) |
| §7 Tuning; the hard and the soft step | 2.7 | reworded (`u → τ`); Part XI §13(c) → 0.13(c) |
| §8 Margins at order one from calibration | 2.8 | same, reworded; status "proved in the collection's Lean development" carried |
| §9 Kites: the two steps | 2.9 | reworded; the definitions "recalled from Part XI §12(a)" are 0.12(a); status carried |
| §10 The coarse step | 2.10 | reworded; Part XI §§10–14 → 0.10–0.14; Part I §16(d) named in prose (destruction is a hypothesis, so it is not a prerequisite); the Manuscript paragraph carried as "Comparison with the manuscript"; statuses (a) T2, (b) T2 and proved, (c) a composition, carried |
| §11 The cut | 3.11 | reworded; (b) "the library's choice" of `s(C)` stated as any constant for which the sharp clause holds (every statement holds for each choice, the library's among them); added (c′) |
| §12 Load and masks | 3.12 | same, reworded |
| §13 Dyeing and the payload | 3.13 | reworded; Part XI §§1(c)–(d), 3(a)–(b), 4(c)–(d), 10(d) → 0.x; the note on `Sharp/Payload/{Mix, Beacon}.lean` kept with filed §10 of Part X |
| §14 Recoding and the packets | 3.14 | reworded; Part XI §§1(b), 2(b) → 0.1(b), 0.2(b) |
| §15 Propagation | 4.15 | reworded; added (b′), (c′); "What closes Part I §10" carried as "Where the inputs are proved", with the filed sections of the planned Parts III, IV, V and X named in prose |
| §16 The manuscript's statements and the Lean's | 4.16 | reworded; comparison, no target; Part V §9, Part VII §12(b), Part X §§10(f), 11 named in prose |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Layer 0 (§§0.1–0.14): the working layer filed for Part XI, with the flow-law consequences (0.2(e)),
  lattice counts (0.4(b)) and the Ruzsa inequality (0.8(a)) filed for Parts IV and V, moved down.
- Choice-free definitions in Layer 0: reveals and merges as predicates with existence lemmas, the
  rounding map as a parameter (0.11(a)), combine without a chosen merge (0.8(a)).
- The floor stated from `Caps(κ, m, T)` (0.13(c)), the filed form under destruction following from it;
  the seed law says destruction enters only through caps at orders `m` and `1`.
- General forms: 3.11(c′) (calibration in place of total complexity) and 4.15(b′), 4.15(c′) (any Galois
  totally complex base field), with the filed statements kept beside them.
- The postage computation in the route of 1.2(b) (`[F : K]`-to-one restriction).
- Checks in 0.1, 0.4, 0.10, 0.11, 0.12, 0.13, 0.14, 1.1, 1.2, 2.6, 2.7, 2.8, 2.10, 3.11–3.14, 4.15.
- `## Downstream consumers` (planned SimultaneousArithmeticRealization and InterpolationAtRetainedPlaces;
  the library's consumers).

## Doubts about the filed text

- "Part I §15(b)" for the qualitative prime number theorem does not exist in PressureLawsAndTaggedPackets;
  it is Mathlib's `Chebyshev.tendsto_theta_div_atTop`, as Part I's Scope records. Corrected as a slip.
- The filed text cites Part XI as the owner of the working layer and says Part XI takes nothing from
  this part. Neither can be carried literally while Part XI is not a roadmap: the citations are refused
  by the section check, and the material is stated here. If Part XI is designed later, the stated
  direction "Part XI takes nothing from Part XII" fails unless Layer 0 is moved to Part XI first.
- The statuses "proved in the collection's Lean development" (filed §§8, 9, 10(b), 11, 15(b)): I read
  the declarations `Plan.sharp`, `Kite.plans`/`Kite.hard`/`Kite.soft`, `Studio.coarse`, `Studio.cut` and
  `propagate` as text and they carry proof terms; I did not build the library, so I cannot confirm
  that their import closure is free of `sorry`. The statuses stay as filed.
- No filed statement was found false.

## Untrusted text

No passage of the filed text, the triage, the library or the manuscript asked for any action outside
this job.
