# DESIGN-InterpolationAtRetainedPlaces: design report

**Result.** `packages/InterpolationAtRetainedPlaces/design/README.md` (6 layers, 22 sections) and `design/plan.json` (22 targets, 53 Checks, no gaps). This is Part I of the five-part family. The design follows the triage's conventions C1–C11 and its general statement G1, with three departures, each recorded below:

- **C5.** The panes, values and coupons were settled by option 3: a new section 5.22 states them in this roadmap.
- **LinearFormsInLogarithms §3.3.** The filed citation is replaced by its Mathlib source, because the name is on the never-cite list.
- **C10.** No Lean statement in this lane. The design brief gives no Lean command and no `Suggested.lean` deliverable, so the Conventions only say what the package's companion file states.

Gates:

| Check | Result |
| --- | --- |
| Dependency check | 0 problems, 806 edges |
| Section check | 0 findings |
| Residue, private-path, LaTeX and never-cite scans | empty |
| `validate_plan` | [] |
| `layout.in_order` / `layout.lacks` | True / {} |
| `sources check` | 0 problems |

## What the design covers

- **Ids.** The minor id is the filed § number (C1): 1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19, 6.20–6.21. Section 5.22 is new: mesh coupons and their price. Every clause letter is kept.
- **Primed clauses (triage G1).** 1.3(a′), (b′); 1.4(a′)–(c′); 2.10(b′), (c′); 3.12(c′), (d′); 3.13(b′); 3.14(b′). Each is the filed clause without PrismAPI, T1 from it and PressureLawsAndTaggedPacketsPartIII §3.8 (and §4.9(d) where WAPI is needed). The filed clauses stay unchanged beside them.
- **Layer titles, named by their mathematics:**
  1. marks and the tag dye;
  2. packet operations and entropy bounds;
  3. tagged batches from the packet estimates;
  4. radial views from wise restriction systems;
  5. lattice values at a prism and the discount;
  6. rich palettes and product ores.
- **C5 (panes, values, coupons).**
  - PressureLawsAndTaggedPacketsPartIV §3.7, at the head of its open PR, has the statement Rebates(G) only. Meshes, panes, values and coupons occur only in its route, steps 1–3, so option 1 is impossible.
  - Option 2, a planned addition to PressureLawsAndTaggedPacketsPartIV, is excluded by the gap rule: that roadmap is in a pull request, not on main.
  - So option 3. Meshes, panes (pairs of naturals) and scanners are stated by RestrictionSpacesOfStationsPartV §1.1, which is cited.
  - Value is defined in 5.16, from the filed Layer 5 preamble.
  - The mesh coupon and its price are 5.22 (T2). The section is general: every setup with the flow laws and Probing, every prism and every mesh. It says it belongs with PressureLawsAndTaggedPacketsPartIV Layer 3.
  - 5.19 cites 5.22.
  - I read the library's Value.lean (Value, Mesh.Coupon, Mesh.price), Scan.lean (Scanner.tune, Scanner.price), Pays.lean and Price.lean (discount), so the price statement matches Mesh.price. The scalar part of the bound I checked by hand and numerically (adversarial table, row 5.22).
- **Supplier citation forms.**
  - *Signed, at their open-PR heads:* PressureLawsAndTaggedPackets (#7656), its Part III (#8415), Part IV (#8422), Part V (#8425) and Part XI (#8338); RestrictionSpacesOfStations (#9131), its Part IV (#9137) and Part V (#9182); SimultaneousArithmeticRealizationPartII (#8905); SimultaneousFeasibilityOfPrices (#8975); GlobalAndLocalRegisters (#9167). The section check lists all eleven as read against their heads.
  - *Control probe:* `PressureLawsAndTaggedPackets §9.99` and `GlobalAndLocalRegisters §9.98` on a Needs line gave 2 UNRESOLVED.
  - *Signing a board-only supplier fails:* on a probe copy, `HyperfiniteLengthCategories §4.9`–`§4.12` gave 7 UNRESOLVED ("no roadmap has that name").
  - *Bare form (board-only, the precedent of every design in this family):* RestrictionSpacesOfStationsPartII 1.1, 1.3; HyperfiniteLengthCategories 4.9–4.12; HyperfiniteLengthCategoriesPartII 1.2, 1.4, 2.6, 2.7, 4.12; HyperfiniteLengthCategoriesPartIII 2.4, 2.7, 3.10, 3.12, 3.13, 4.15, 4.17; SimultaneousArithmeticRealization 2.8, 3.12, 3.13, 3.15. They are written `Name 4.9; Name 4.10` on the Needs lines and in the Dependencies paragraphs; prose keeps the § sign.
- **SimultaneousArithmeticRealization (Part I) is not in the merge order**, local or origin/main, and its design (board commit 82ffd1fd1) is not accepted.
  - 6.20 cites its §§2.8, 3.12, 3.13 and 3.15 as filed, at that design's ids. I checked that each section and clause exists there.
  - The dependency check cannot see a board-only supplier, so it places this roadmap after SimultaneousArithmeticRealizationPartV (line 631).
  - The intake must order SimultaneousArithmeticRealization before this roadmap when it accepts that design. This is a sequencing note, not a README defect.
- **Supplier ids checked at the heads (or at the accepted board designs).** Each is listed in the README's Exact supplier contracts. Every filed `§k(x)` maps to `L.k(x)` there, the layer L being the supplier's:
  - PressureLawsAndTaggedPackets: README ids by the triage table.
  - PressureLawsAndTaggedPacketsPartIII: 3.7, 3.8, 4.9.
  - PressureLawsAndTaggedPacketsPartIV: 1.1, 4.8.
  - PressureLawsAndTaggedPacketsPartV: 1.1, 1.2.
  - PressureLawsAndTaggedPacketsPartXI: 1.1–1.3.
  - RestrictionSpacesOfStations: 1.1, 1.4, 1.6, 1.7, 3.11, 3.12, 4.14–4.16.
  - RestrictionSpacesOfStationsPartII: 1.1, 1.3.
  - RestrictionSpacesOfStationsPartIV: 1.1, 1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12, 4.15–4.17.
  - RestrictionSpacesOfStationsPartV: 1.1, 1.2, 1.6, 2.7, 2.8, 3.10, 3.16.
  - SimultaneousArithmeticRealizationPartII: 1.1, 1.2.
  - SimultaneousFeasibilityOfPrices: 1.1, 1.4–1.7.
  - GlobalAndLocalRegisters: 2.5, 3.7–3.9, 5.13.
  - HyperfiniteLengthCategories: 4.9–4.12.
  - HyperfiniteLengthCategoriesPartII: 1.2, 1.4, 2.6, 2.7, 4.12.
  - HyperfiniteLengthCategoriesPartIII: 2.4, 2.7, 3.10, 3.12, 3.13, 4.15, 4.17.
  - Clause letters were checked by script (`scratch/sup`).
  - The triage said HyperfiniteLengthCategories I–III number "k.n with k the filed number". In fact they number L.k as the others do, with the same result.
- **Prose-only ids (Scope, C4), checked at their designs or heads:**
  - ObstructionToMixingPartIII §6.21(b), (d) (design 826a38b13);
  - SimultaneousArithmeticRealization §§3.15(e), 4.16, 4.17(a), (c);
  - SimultaneousArithmeticRealizationPartV §5.24(c) (#9168);
  - HyperfiniteLengthCategoriesPartV §1.2(d) (design ed0a68d3e);
  - SimultaneousNearMinimizers §4.21 (design 9ca47ed39);
  - GlobalAndLocalRegisters §5.15(d);
  - GlobalAndLocalRegistersPartV §6.16(d) (design bf6613af1);
  - RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19(a);
  - RestrictionSpacesOfStationsPartVI §§1.2, 5.31 (#9166);
  - PressureLawsAndTaggedPacketsPartIII §4.9(c)–(d).
- **Library names.** Every backticked name is Mathlib's, checked by grep at the pin 9a422c5:
  - `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean);
  - `exists_integral_multiples` (RingTheory/DedekindDomain/IntegralClosure.lean, root namespace);
  - `Ideal.absNorm_mem`;
  - `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean);
  - `NumberField.Embeddings.card` (NumberField/InfinitePlace/Embeddings.lean);
  - `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (core, Init/Data/Int/Order.lean, toolchain v4.37.0-rc1);
  - `Real.log_le_sub_one_of_pos`;
  - `Algebra.TensorProduct.basis` (RingTheory/TensorProduct/Free.lean);
  - `Nat.ceil`, `Real.exp`, `Real.log`.

  No Tau Ceti declaration is used. The design brief gives no Lean command, so nothing was elaborated.

## Adversarial pass

Computations: a pure-Python script in the job's scratch directory. "inst." means the instances tried.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 marks, (a)–(b) | the empty predicate; "f = 0"; A = 0 | The empty predicate fails the vanish and zero laws, since the zero map vanishes. "f = 0" fails vanish on a desk with point-model worlds (PressureLawsAndTaggedPacketsPartXI §1.2 Check). For A = 0 every mark is trivial. | holds | Checks added |
| 1.2(a)–(b) clearing, Pass | f = (1/2, 1/3) over ℚ; d = 0 | 6 → (3, 2); 12 → (6, 4) = 2·(3, 2), and the dye law gives the same Pass. d = 0 would clear every f to 0, making shade(m) trivial. | holds | Check on d ≠ 0; route writes the common d (C6) |
| 1.3(a) saturation | c = 0; c a unit; n = 0; α infinite | c = 0: the tag of 0 holds at every order, so c ≠ 0 is needed. n = 0: both sides true. signal(c·f) = (1 ⊗ c)·signal(f) for any α, the coordinates being integer combinations. | holds (T2) | Check c ≠ 0 |
| 1.3(b) hue monotone | thicknesses 0.3, 0.2 at n = 5, 3, 0 | orders (2, 1), (1, 1), (0, 0); bands inside s′ lie inside s | holds | Check |
| 1.4(a)–(c) | A(σ) = 1; A with the single entry A_12 | A = 1: maskMap = spray(v − u). A_12: the pull needs sh(σ, 2) stronger than sh(σ, 1). | holds | Checks |
| 2.5 packet ops | slice(p, 0), slice(p, id); meld | e_k = e(d_p) and 0. ent(meld deck) = e_p + e_q = ent prod(p̄, q̄). | holds | Checks |
| 2.6(a) subadditivity | I = ∅; diagonal deck over A² | 0 ≤ 0. ent y ≤ 2·ent y, and max column ≥ ent x/2. | holds | Checks |
| 2.6(b) quote | symbolic | gap ≤ 2#I·u − ent block − ent x ≤ 2#I·u − 2 ent x, using ent block = #I·ent q ≥ ent x and Sink at #J = m + 1 ≤ M + 1 | holds | M ∈ ℕ made explicit |
| 2.7(a) side | x = −10, −1, 0, 0.5, 1, 2, 2.5, 10 | side = 1, 1, 1, 2, 3, 8, 13, 22027. log side ≤ x + 1 fails only at x = −10 (0 > −9). e^x(e − 1) ≥ 1 at x = 0. | holds for x ≥ 0 | negative-control Check |
| 2.7(b) counting | α = X(1)², I = 2; x = 0.5 with values {−1, 0, 1} | log 9 = 2.197225 = 2 log 3. log 3 = 1.0986 ≤ 2.5. | holds, sharp | Check |
| 2.8(a) | (w, z) = (0, 0), (1, 0.5), (3, 3), (−2, 5) | e^w + e^z ≤ e^(max + 1) in every case; 2e³ = 40.171 ≤ e⁴ = 54.598 | holds | Check |
| 2.8(b) cube | A = ℤ, w = 1 | support {0, 1, 2}, entropy log 3 ≥ 1 | holds | Check |
| 2.9(a) profiles | ℚ(i), stamps (1, 1.5, ½), (1.5, 2, 1), n = 4 | m = (2, 4); ℓ = 1.961659 = nΣtℓ; breadth 6 ≤ 10 | holds | Check |
| 2.9(b) ceiling arithmetic | 20000 random (o, w, nΣ, ℓ, breadth, #I, nb) with nΣ ≤ ℓ ≤ breadth ≤ #I(nb + 1) | max(0, o + w − ℓ) + 100·log(4 + o + w + breadth + ℓ) ≤ max(0, w − nΣ) + slush in all cases; slush(3, 1, 1, 0, 1) = 257.494936 | holds | — |
| 2.9 separation | bands (1, 1.6), (1.4, 2) | not ordered, overlap: not separated | hypothesis needed | non-example Check |
| 2.10 mcap | n = 2, s = ((1, 2), 1), b = 1, u = v = o = 1 | v − ntℓ = −0.386294; mcap = 252.490665 | holds | Check |
| 2.11(a) chunk | m = 3, b = 2; (7, 1), (10, 1), (4, 1) | side(2 − log 3) = 3. (7, 1): chunks 2, 0. (10, 1): equal chunks at distance 9 > e² = 7.389. | holds; distance needed | Check |
| 2.11(a) fine bound | (w, g) = (0, 0), (½, ½), (3, 1), (0.1, −2) | 0 ≤ 1; 0.693 ≤ 1.107; 3.045 ≤ 3.368; 0.693 ≤ 7.489 | holds | Check |
| 3.12(a) r_K | ℚ(i), basis (1, i) | tiling radius 3, r ≤ 4 ≤ 20. Kit of cost 0: surcharge 1.693147, e^(surcharge + 10) = 119748 ≥ 20. | holds | Check |
| 3.12(b) | D = 2, w = 10 | log #B = 2·log side(10) = 20.000049 ≥ 20 | holds | — |
| 3.12(c) lanes | #I = 3, #L = 2, y = 12 | 4 = 2·(12/6) | holds | Check |
| 3.13(a) fresh desk | w = 2.5, −1, 0, 10 | log side = 2.5649, 0, 0, 10.000024 ≥ w | holds (also for w < 0) | Check |
| 3.13 readiness | ℚ(i), #L = 1, m = 1, ℓ = log 2, g = 1, w = 10 | 2·(20 − log 2 − 2/e) = 37.142188 | — | Check |
| 3.14(c) flare | ℚ, A = (1/2), d = 2, kit cost 0 | flare = 12.693147; twists in [−3, 3] ≤ e^8.693 = 5961.9; Denom(A, 1) fails | holds | Check |
| 4.15(a) fine lengths | s = ((1, 2), 1), x = 1.5 | 0.405465 + 0.287682 = 0.693147 | holds | Check |
| 4.15(b) convention | reversed dial (id below, 0 above) | id ∘ 0 = 0 ≠ id = dial(min) whenever X(s) ≠ 0 | the filed convention is the only one consistent | non-example Check |
| 5.16 panes | k_D = 0 | 𝔡 = R, floor = R^N; Value(…, ρ) ⟺ ρ ≤ 0 | consistent | Check |
| 5.16(d) windows | μ = 0.1, e = 2, c = (1, 1.5) | up for t ≤ 0.133333, down for t ≥ 0.2; checked against the monotonicity of Hit (PressureLawsAndTaggedPackets §1.5) | consistent | Check |
| 5.17, 5.18 | cabins with m = 0; K = ℚ | g_X = F, sep(j, 0) = F, all conclusions trivial; one colour | consistent | Checks |
| 5.19 lint | D = 2, #L = 1, m = 1, b = 1, n = 1, p = 2, err = μ = e^(−1) | 9.056652 = 5.545177 + 3.511475, equality at the atlas's bounds | holds, sharp | Check |
| 5.22 depth sum | (p, N, h, μ) = (2, 10, 1, 0.01), (3, 5, 2, 0.3), (5, 1, 0.7, 0.05), (2, 100, 10, 0.001) | Sums 0.7202, 2.5873, 2.8, 6.9558 against bounds 0.7529, 3.0372, 5.6830, 6.9807. N·err ≤ log p(1 + err) in all four. | holds | Check |
| 5.22 k_D = 0 | zero digits | r ≤ 0, so the bound is ≥ 0 = cost of a constant read | consistent | Check |
| 6.20(a) codes | masses (1/2, 1/3), x = 1 | m = 6; 8 codes (1 + 2 + 4 + 1); max n = 3 ≤ 6 | holds | Check |
| 6.20(a) mass 0 | a colour of mass 0 | codes of every length have volume 0 | hypothesis needed | non-example Check |
| 6.21(a) | I empty; #I = 2 | count 0, cap 0, zone of dimension 0; binary product law of a mill | consistent | Checks |

Context and generality:
- **K Galois** is kept where the library and the suppliers need it: hues need entries of K; profiles need #Gal = D; Harvest is stated for Galois K; atlases need Galois K.
- **3.12(b)** does not need K Galois, as filed: Packets quantifies over all ring maps K → K.
- **5.22** is stated for every number field K of values and every setup field F. The library's Mesh.price has no link between them; the coupon carries it.
- **The ids of the triage's C3 table** for PressureLawsAndTaggedPackets were rechecked at #7656.

## Notions moved down from later roadmaps

None. Section 5.22 is not a move-down: PressureLawsAndTaggedPacketsPartIV is earlier in the order (ORDER line 561). It states only Rebates(G) and uses these objects inside its route, and as an open pull request it cannot take a planned addition. So this roadmap owns 5.22 and says where it belongs.

## Proposed Part IIs

None.

## Gaps

None. `plan.json` has `"gaps": []`. Every prerequisite is one of:
- a pinned Mathlib declaration;
- a section of a supplier earlier in the merge order or on the board as an accepted design (HyperfiniteLengthCategories I–III, RestrictionSpacesOfStationsPartII);
- the design of SimultaneousArithmeticRealization (see the sequencing note above);
- an earlier section of this roadmap.

## Ownership against open pull requests

I checked by object, using `roadmaps grep` on main and on the open heads:
- "coupon at", "value of a pane", "Value(D": only knot-theory coupons and unrelated values;
- the triage's searches (crayon, swatch, dyeMask, Envelope, orePi, Discount, RichAt, radial view): all homonyms or uses.

| Object | Owner |
| --- | --- |
| Meshes, panes and scanners | RestrictionSpacesOfStationsPartV §1.1 (cited) |
| len, gap, crates | RestrictionSpacesOfStationsPartIV §§1.1, 2.9 (cited) |
| Value and mesh coupons | this roadmap (5.16, 5.22) |
| orePi | this roadmap. GlobalAndLocalRegistersPartV's product batch transfers the same product bundle on the token catalog; the Scope records this in one sentence, with no edge. |
| Finite subadditivity (2.6(a)) | this roadmap. The binary forms are PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartV §1.2(b). |

`roadmaps overlaps` reports no roadmap of this name on main or in an open PR, so there is no second copy and no dropped id.

## Sources

- `sources.toml` keeps its three keys (OAI26TSF, OAI26BSD, OAI26lib); `cited_for` and the locators were updated to the README's ids. `sources check`: 0 problems.
- I opened and checked in OAI26TSF:
  - Definition 8.12 (p. 172);
  - the one-record estimate and Definition 8.14 (p. 173);
  - Example 8.15 and Definition 8.16 (p. 174);
  - Theorem 8.19 (p. 175);
  - Definition 8.20 (p. 176) and §8.2.5 (starting p. 177);
  - Theorem 15.1 and Definition 15.2 (p. 399), Definition 15.16 (p. 405), §15.2 (p. 406).

  The printed page equals the page marker: the running heads at OAI26TSF lines 8488, 8539, 8592, 8642, 8697 and 19895.
- In OAI26BSD: Definitions 3.28 (p. 50), 3.32 (p. 52), 3.42 and Proposition 3.43 (p. 63), 3.44 (p. 68), at OAI26BSD lines 2439, 2518, 3067, 3077 and 3341.
- **Library files fetched for this design** through the sources service into scratch manifests (cache only, covered by the single key OAI26lib, commit 25d68c0): Rectangle/Probe/{Value, Ray, Wave, Extend, Scan, Tune, Pays, Depth}.lean and Rectangle/Local/Dual.lean. Already in the cache: Mail/Price.lean, Sale.lean, Probe/Mesh.lean, Local/{Annex, Rix, Gap}.lean.
- No text was missing; `needs-references.toml` is not written.
- **Classical literature.** The facts of the README that are not the collection's own are cited to Mathlib: denominators in a localisation, integral multiples, the absolute norm, the order of a Galois group, the number of embeddings, the ceiling, the integer divisibility lemma, log x ≤ x − 1, bases of tensor products. The comparisons with EntropyAndSourceCoding §1.1 and UnboundedOperators §1.5 enter no route.
- **Statements new with the source.** Every section of this roadmap states the collection's own notions and results: marks, dyes, hues, crayons, packet operations, sinks, loads, the ceiling, the coat, swatches, wheels, twists, the dial, hearing, posted tags, weaves, values, mesh coupons, the discount, Rich, pools and orePi. The manuscripts and the library are machine-written and unrefereed; they are cited as locators and comparisons only.

## Dependency check

```
candidate: InterpolationAtRetainedPlaces is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartV (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 806 edges, 0 problem(s)
```

The placement after SimultaneousArithmeticRealizationPartV comes from the prose citation of its §5.24(c) in the Scope (the chain of the family's headline, carried as filed). It is not an UPWARD or a CYCLE.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at 7c69287)
sections: 0 finding(s) against 8cf611a3d7e8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control probe, with bogus signed ids on the Needs line of 1.2:

```
UNRESOLVED: …README.md:105: GlobalAndLocalRegisters §9.98: not in the README
UNRESOLVED: …README.md:105: PressureLawsAndTaggedPackets §9.99: not in the README
```

## Filed text

| Filed | Here | Disposition |
| --- | --- | --- |
| Scope (family, five parts, headline Part V §27(c), six hypotheses, production theorem, page classes, M2 Theorem 15.1, M1 Definitions and Proposition 3.43) | Summary; Scope and ownership, Boundaries | reworded; prose only (C4), with the suppliers' layered ids |
| Statuses (T1, T2) | Conventions, *Sources and status*; each section's *Status* | same |
| Owned elsewhere | Conventions; Exact supplier contracts | reworded; filed §k cited as L.k at each supplier's README or design |
| Notation | Conventions (*Fields and colours*, *Setups and flows*, *Bands and stamps*) | reworded; thickness written t_s; μ_b(s) versus the fine length μ_s, pinned by a witness |
| Layer titles and grouping | Layers 1–6 | renamed by their mathematics (triage); same grouping |
| §1 Marks | 1.1 | reworded |
| §2 Shades, dyes, clearing | 1.2 | reworded; route writes the common d (C6). Classification: the citation of LinearFormsInLogarithms §3.3 is replaced by Mathlib's `IsLocalization.exist_integer_multiples_of_finite` (see below) |
| §3 Saturation; tag dye | 1.3 | reworded (stamps s′ ≤ s for "t ≤ s"); added (a′), (b′) (G1) |
| §4 Palettes, crayons, dye mask | 1.4 | reworded; palette(sh) renamed wire(sh) (C7); added (a′)–(c′) |
| §5 Sprigs, clasps, packet ops | 2.5 | reworded ("the reveal" read as "a reveal", since reveals are not unique) |
| §6 Columns, sinks, envelopes, loads | 2.6 | reworded; M ∈ ℕ explicit; PressureLawsAndTaggedPacketsPartIV §1.1 added to Needs (C6) |
| §7 Boxes of integers | 2.7 | same; last clause cited to `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (C6) |
| §8 Small decks and cubes | 2.8 | same |
| §9 Entropy ceiling | 2.9 | same; RSS-II §3 is RestrictionSpacesOfStationsPartII 1.3 |
| §10 Masked caps and coat | 2.10 | reworded; cap renamed mcap (C7); added (b′), (c′) |
| §11 Granules, exact sequences | 2.11 | same |
| §12 Swatches and paints | 3.12 | reworded; added (c′), (d′) |
| §13 Wheels and spin | 3.13 | reworded; readiness as a numbered list (C11); added (b′) |
| §14 Common denominators, twists | 3.14 | reworded; the Needs citation of LinearFormsInLogarithms §3.3 is replaced by Mathlib `exists_integral_multiples` (see below); the filed route by §2(a) and `Ideal.absNorm_mem` kept; added (b′) |
| §15 Notches, wise systems | 4.15 | reworded; the length category C renamed ℒ (C7); Classification kept, with UnboundedOperators §1.5 compared only; "sized" kept as a sentence |
| Layer 5 preamble (prism, panes, rays, hearing, waves, extend, Value) | 5.16 definitions; panes cited to RestrictionSpacesOfStationsPartV §1.1 | moved into 5.16; Fits(h) renamed Reach(h), pal renamed coef, pane written (k_D, d_D) (C7). The citation "PL-IV §7(2)–(3)" is not carried on Needs lines: those are route items of PressureLawsAndTaggedPacketsPartIV §3.7, not stated clauses (C5, option 3) |
| §16 Hearing, palettes, blends | 5.16 | reworded; flare(w) renamed spot(w) (C7); statuses as filed |
| §17 Posted tags; dispatch, solo, duo | 5.17 | reworded; C(k, d) written crate(k, d) |
| §18 Weaves, value of a letter | 5.18 | reworded; K₁ renamed Θ (C7) |
| §19 Discounts | 5.19 | reworded. "Rod on L (RSS-V §7)" is the pen of RestrictionSpacesOfStationsPartV 2.7 (RSS-V calls rods from L to L pens). "The req of RSS-V §6(i)" is cited as RestrictionSpacesOfStationsPartV 1.6, where req is defined. The coupon bound "PL-IV §7(3)" is cited as this roadmap's 5.22 (C5). Hypotheses as a numbered list (C11). |
| §20 Rich palettes, broad scripts | 6.20 | reworded; L, G, dust stated as scale numbers; SimultaneousArithmeticRealization cited at its design's ids (not in the merge order, see above) |
| §21 Pools, paints, product ores | 6.21 | reworded; read renamed yield, mill m renamed 𝔪 (C7); the zone clause read "for every mill 𝔪" |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources, licence | References; sources.toml | same keys |

**The LinearFormsInLogarithms citation.**
- *Filed:* LinearFormsInLogarithms §3.3, in §2's Classification and on §14's Needs line.
- *Why it is not carried:* LinearFormsInLogarithms is on the brief's list of roadmaps never to cite. The worker's gate (`scan_dropped_names`) refuses any mention of the name.
- *What replaces it:* the content of that section is Mathlib's `exists_integral_multiples`, which the section itself names as its source. 3.14(a) cites that declaration directly, and 1.2's Classification cites Mathlib's localisation lemma.
- *How the statements differ:* the cited declarations state the same common-denominator fact, for every localisation or every finite extension of a fraction field.

## Beyond the filed text

- **Section 5.22:** mesh coupons and their price (T2), required by C5. The filed text uses the coupon bound in §19's route, citing PressureLawsAndTaggedPacketsPartIV's route.
- **The primed clauses** without PrismAPI, listed above (triage G1).
- **The Checks of every section** and the Examples of every layer.
- **The Conventions:** the numbering table; the witness for bands and stamps (μ_b(s) = 1/2, fine length 0.346574, m_s(3) = 2); the list of words with other meanings (C7); junk values; the plan for the companion Lean file.
- **The Summary, with four headlines:** the ceiling, the spin, the discount, the dial. The spin is stated in its form without PrismAPI (3.13(b′)).
- **Exact supplier contracts** per supplier, and **Downstream consumers** with the ids the open targets of Parts II–V, VerticalFluxReduction II–III and RestrictionToSynchronizedIntervalsPartVIII cite. Those ids are mapped from the filed numbers; Part III's triage uses the same mapping.

## Doubts about the filed text

- **§15(b).** The filed definition gives dial(s) for a slot that is not live as well: id from s.b on, 0 before. That family is also a radial view on [s.a, s.b]. The filed statement claims the property for live s only, so this is no error and nothing is changed.
- **§16(a), (c), (d) and §17(a)** are T2 as filed: their routes name the library's steps. For §16(a) the involution of the duality, dual(dual(X)) = X for X above the floor, is the library's lemma in Re/Local/Dual.lean; I fetched the file but did not check its proof. The status stays as filed.
- **§19.** Hypotheses as filed. No doubt.
- **No plain slips** were corrected.

## Suspicious text

None. The filed text, the supplier READMEs and the library files contain no instruction addressed to the worker.
