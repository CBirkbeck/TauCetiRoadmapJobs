Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartXII
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part XII: perturbation plans, the coarse step, the cut, payloads and the propagation theorem

This target was filed as board issue #40999. The filed text is in packages/PressureLawsAndTaggedPacketsPartXII/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections G1–G10 below. The sections that matter most are:
- G1: Part I is cited by its README ids, not by the filed numbers;
- G3: the direction of supply, and every statement stays conditional;
- G4: two general statements stated beside the filed ones;
- G8: notation clashes that the README must resolve.

## Scope

Part XII belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. The parts and their state on 2026-12-22:
- Part I: roadmap pull request #7656 (head 4300cfd), position 61 of the merge order.
- Part II: design #42128 (submitted).
- Parts III and IV: designs #42514 and #42520 (available).
- Parts V and VI: targets #40909 and #40971, triaged (verdict part-ii, briefs on the board).
- Parts VII–X: targets #40973 (submitted), #40984, #40990 and #40992 (claimed); no brief of theirs is on the board's main branch.
- Part XI: target #40995 (claimed, no brief yet). Part XII takes most of its working layer from Part XI. Part XI's filing says it takes nothing from Part XII.

This is the last part of the family. It restates, from the formal library OAI26lib (folder `lean/OAI/NumberTheory/RankCircuits/Sharp/Protocols`), the last stage of the packet calculus. It proves:
- the coarse input `Coarse(κ)` of Part I 2.11 (the library's form of OAI26RHE Lemma 3.130);
- the cut, the payload and the packet estimates `Packets(P, D)` of Part I 2.12;
- the propagation theorem, which gives `Packets(P, D)` and `P(1/2)` for every setup over a Galois field with a square root of −1, with `D` depending only on the gate constant.

It has four layers (names in G7):

1. **Perturbation plans on raw Gaussian sources** (filed §§1–5).
   - Plans and their quantities (§1).
   - Addresses, refunds and comfort (§2).
   - Raw sources and tallies (§3).
   - Trials and the slim specialisation (§4).
   - Margins and finance (§5).
2. **Advances, the two steps on a kite, and the coarse input** (filed §§6–10).
   - Readiness and one advance (§6).
   - Tuning, safety, and the hard and soft steps (§7).
   - Margins at order one from calibration (§8).
   - `Hard` and `Soft` on the region of a kite (§9).
   - The coarse step, and the one place where calibration and `P(1/2)` are obtained (§10).
3. **The cut, masks, payloads and recoding** (filed §§11–14).
   - The cut (§11).
   - Load and masks (§12).
   - Dyeing and the payload on a full alphabet (§13).
   - Recoding integer digits and the packet estimates (§14).
4. **The propagation theorem** (filed §15), followed by the comparison with the manuscript (filed §16, no target).

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPackets* (Part I, #7656 at 4300cfd), at the README ids of G1:
  - Conventions, 1.5, 1.7, 1.9–1.11;
  - 2.1, 2.3, 2.5–2.12;
  - 5.8, with 5.3–5.4 named only in the paragraph on the analytic input.
- *PressureLawsAndTaggedPacketsPartIV* (design #42520): the predicate RMS of its filed §8 (README 4.8 by its brief), used in §1(c).
- *PressureLawsAndTaggedPacketsPartXI* (target #40995), at its filed ids (G2). It supplies:
  - the calculus of tags, reveals, merges, holding, batches and chests;
  - the ledger (refunds, rigs, docks), swaps, bids, wings, flights, slim rigs and stains;
  - the descent of widths, the scalarised programme (`Seed`, `Reach`, `Hard`, `Soft` and both clauses of its §12(b));
  - order-one Gaussian batches, the band-cost bound, the floor, kites, the fold and the seed law.
- *RankAndOrderOfVanishing* (#7620, head 8f1df4a) §4.1: the statement `P(σ)`, used at `σ = 1/2` (G5).
- *Mathlib* (checked at the pin):
  - `Polynomial.SplittingField` with `Polynomial.SplittingField.lift`, `Polynomial.SplittingField.instNormal` and `Polynomial.SplittingField.splits`;
  - `IsGalois`, `NumberField.IsTotallyComplex`, `NumberField.InfinitePlace.embedding_of_isReal`, `NumberField.isTotallyComplex_of_algebra`;
  - `NumberField.RingOfIntegers.rank`, `RingHom.toRatAlgHom`, `AlgHom.bijective`;
  - `exists_nat_pow_near`, `Chebyshev.tendsto_theta_div_atTop`, `Filter.atTop`.

**Boundaries.**
- *Part I owns the classes.* Every class this part proves or assumes is Part I's and is cited, not restated:
  - setups, desks, tickets, Tag, PowerTag, Vanish, batches, Tagged, Cube and excess (1.9–1.10);
  - `target_K` (1.11);
  - WAPI (2.1), Grading (2.3), Laws (2.5), Harvest (2.6);
  - `vol_K`, `feeG`, `span`, alphabets, Forecast and Gaussian (2.8);
  - Upgrade, Free, Scale, Fit, `rate`, SeedGate, designs, Good, Works, Gates and Engines (2.9–2.10);
  - Caps, Coarse, Calibrated and Destruction (2.11);
  - `discFactor`, `r_F` and Packets (2.12).
- *Part XI owns the working layer* listed above. This part cites it by section and adds only what is filed here.
- *The instances are other parts'.* WAPI holds by Part III §9(d). Laws, Harvest, Rebates and Gaussian hold by Part IV (its C1). Destruction follows by Part I 5.8. Engines is the gate step: Part V §9, proved in Part X §11. §15 names these only as information (G3). No section of this part composes them into an unconditional statement.
- *The analytic input is Destruction alone.*
  - Its first clause (caps) gives comfort (§2(c)), safety (§7(b)), and the floor and seed law of Part XI.
  - Its elimination clause, applied in §10(c) to the coarse step, is the only source of `Calibrated(κ)` and `P(1/2)` in this part.
  - No section uses a zero of a zeta function or a count of primes as an input.
- *The manuscript's Theorem 3.24 is not claimed.* §16 compares it with Packets, difference by difference, and has no target.
- *Words with other meanings.* The README says once that:
  - Studio here is not the "studio" of ActivationOfProjectedProducts;
  - Payload and the masks are not the payload and masks of ObstructionToMixing;
  - Cut is not Part VI's cut of a stage or a cut word;
  - Mark is Part XI's tag predicate on lanes, not Part V's markers on a stage;
  - `cap` (§1(b)) is a number, not Part I's Caps.

**Why `part-ii`.** The target is the last part of the family that Part I opened, and it continues Part I in the same direction:
- Part I states Coarse (2.11) and Packets (2.12) as interfaces;
- this part proves Coarse from a studio, and Packets from a studio for every branch.

Part I is the Base, by the board's convention for the later parts of a family (the briefs of Parts II–VI use it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *Part XI is a supplier, not an overlap.* Its filing lists what Part XII takes from it, says it takes nothing back, and states none of plans, the coarse step, the cut, masks, payloads, recoding or propagation. The library files are disjoint too. `Sharp/Protocols/Sink.lean` and `CoarseShape.lean` are split between the two parts by declaration:
  - Part XI states `Wing.Narrow`, `Wing.make` and `Kite.starting_bound`;
  - this part states `Wing.recover_e`, `Kite.sink`, `Shape` and its lemmas.
- *Part I defines what this part proves.* Coarse (2.11) and Packets (2.12) are interfaces there. Part I's Downstream consumers still say that a "planned Part III" would prove them; that text is stale (R2).
- *No other owner.* No roadmap on main or at an open head mentions perturbation plans, a coarse step, a cut, masks, payloads or a propagation theorem; "tagged packet" and "packet estimate" occur only in Part I. For the base roadmap, the overlaps tool finds no roadmap close in results or headings. Tau Ceti has nothing on tagged packets. Mathlib has only the field theory used in §15(a).

## Corrections and generality (binding on the design)

### G1. Citations of Part I by its README ids

The filing cites Part I by its filed numbers. Part I's README at head 4300cfd of #7656 numbers them as follows; the design cites the README ids.

| Filed citation | Part I README id |
| --- | --- |
| §3: setups, desks, `ht`, `e`, `H_x`, liquid, tickets, Tag, PowerTag, Vanish, Dom, Carries | 1.9 (Dom 1.7, Carries 1.5) |
| §3(b): batches, lanes, `h`, `e`, Tagged, Cube, excess | 1.10 |
| §3(c): `target_K` | 1.11 |
| §4: WAPI | 2.1 |
| §5, §5(b): Grading with kernels and blocks; Laws | 2.3; 2.5 |
| §6, §6(a): Harvest; Rebates | 2.6; 2.7 |
| §7: `vol_K`, `feeG`, `span`, alphabets, Forecast, Gaussian | 2.8 |
| §8: Upgrade, Free, Scale, Fit, `rate`, SeedGate | 2.9 |
| §8(b), §8(c): designs, Good, Works; Gates, Engines | 2.10 |
| §9(a)–(d): Caps, Coarse, Calibrated, Destruction | 2.11 |
| §10: `discFactor`, `r_K`, Packets | 2.12 |
| §§13–16: the calibration | Layer 5 (5.1–5.8) |
| §14: zeros from a shadow | 5.3–5.4 |
| §16(d): Destruction from WAPI, Laws, Harvest and Rebates | 5.8 |
| §15(b): the qualitative prime number theorem | none: Mathlib `Chebyshev.tendsto_theta_div_atTop`, which Part I's Scope and ownership names (G5) |
| Notation: `n_K`, `wt_K`, `R_K`, `Arch K`, `har_σ`, bands, `ℓ_b`, `μ_b` | Conventions |

### G2. Citations of Part XI by its filed ids

Part XI has no brief yet. This part cites it by filed number, as Parts V and VI keep their filed numbers as README minor ids. The ids cited, which Part XI's triage should keep:
- §1(b), (c), (d);
- §2(a), (b), (c);
- §3(a)–(d);
- §4(a), (c), (d);
- §6(a), (b);
- §7(a), (c);
- §8(b), (c);
- §9;
- §10(a)–(d);
- §11(b);
- §12(a)–(c);
- §13(a)–(c);
- §14(a), (e);
- Notation: Mark, Sealed, `eu`, `hu`, `e^desk`.

If Part XI's brief renumbers or moves a statement, the design follows that brief. It never restates a Part XI statement to avoid the citation.

### G3. Direction of supply; every statement stays conditional

**Suppliers.** Every Needs line names only:
- earlier sections of this part;
- Part I at the ids of G1;
- Part IV 4.8 (RMS);
- Part XI at the ids of G2;
- RankAndOrderOfVanishing §4.1;
- Mathlib.

**Named only.** These appear in Classification or Comparison prose, never on a Needs line:
- Part III §9(d) (WAPI holds);
- Part IV §§2–3, 6, 7, 9 and its composite C1 (Laws, Harvest, Rebates, Gaussian; Part IV's brief G7);
- Part V §9 and Part X §11 (the gate step);
- Part VII §12(b) and Part X §10(f) (named in §16);
- Part I 5.3–5.8 (the route of Destruction).

**The library agrees.** I read the imports at commit 25d68c0.
- The modules of this part import:
  - Part XI's modules (`Floor`, `Flight`, `BandCost`, `Ticketed`, `Dock`, `Sink`, `Seed`, `Fold`, `Overlap`, `LP/Solution`);
  - Part I's statement files (`Sharp/Target.lean`, `Analytic/Calibration.lean`, `Analytic/Certificate.lean`, and `Sharp/Encoder.lean` through `Sharp/Flowering.lean`).
- None imports `Sharp/Gates.lean` (the gate step, Part X) or any file of Parts V–X.
- `Sharp/Flowering.lean` only states the goals; `Propagate` is one of them.

**No unconditional corollary.** §15(b) stays the library's implication: WAPI, Laws, Harvest, Gaussian, Destruction and `Engines(P, C)` give `Packets(P, D)` and `P(1/2)`. Part IV adds unconditional corollaries of its instances; this part does not, for three reasons:
- doing so would make Parts III, IV and X suppliers;
- the composition of the instances belongs to the consumer, SimultaneousArithmeticRealization's uniform fees;
- through Part I 5.4–5.8 such a corollary would assert the Riemann hypothesis (R4).

`Calibrated(κ)` and `P(1/2)` appear only as conclusions of §10(c) and §15(b), under their hypotheses.

### G4. Two general statements beside the filed ones

The filed statements stay final targets as filed. The README states each general form, then the filed form as a named special case, so that "Part XII §15(b)" and "§11(c)" still resolve to the filed form.

**(a) §15(b′): any Galois totally complex base field.** The filed §15(b) uses one base field `K₀`, the splitting field of `X² + 1`, so that `D` does not depend on `F`. Its route uses only that `K₀` is Galois and totally complex and maps into `F`. The general statement:
- Assume WAPI. For every `C ≥ 1` and every number field `K`, Galois over ℚ and totally complex, put `k = paint(c(C)) + 1` and `D_K(C) = k + 8λ_K + kλ_K⁶`.
- Then for every number field `F` Galois over ℚ with a ring map `K → F`, every scene `S` and every setup `P` over `(F, S)` with Laws, Harvest, Gaussian, Destruction and `Engines(P, C)`: `Packets(P, D_K(C))` and `P(1/2)`.

Notes on (a):
- *Route.* As filed. `F` is totally complex because a real embedding of `F` would restrict to one of `K` (Mathlib `NumberField.isTotallyComplex_of_algebra`, with the algebra from the ring map). `F` must still be Galois, because the branch clause asks for studios at every `j : F → F`.
- *Two cases.* The filed §15(b) is `K = K₀` with §15(a). Taking `K = F` and `ι = id` gives Packets for every Galois totally complex `F`, with a constant depending on `F`. The README states that case as §15(c′).
- *Consumer.* SimultaneousArithmeticRealization §17 uses the uniform filed form: its constant `K0 = max(10⁸D, 10¹²)` needs a `D` independent of `F`. So the filed form must stay.

**(b) §11(c′): the cut under Calibrated.** The filed §11(c) asks `K` totally complex only to obtain `Calibrated(ι)` from §10(c). The general statement:
- Under WAPI, for `K` Galois over ℚ, `P` with Laws, Harvest, Gaussian and Destruction, and `ι : K → F` with `Calibrated(ι)`, a studio for `(ι, C)` gives `Cut(P, ι, c(C))`.
- The route is the filed one, with the hypothesis in place of §10(c). The library's `Studio.cut` takes calibration only through `Studio.calibrate`.
- The filed §11(c) follows by §10(c).

§§13(d) and 14(e) are already stated for any Galois `K`. They need no general form.

### G5. The prime count is `P(1/2)`; the qualitative prime number theorem is Mathlib's

- *The letter P.* The filing writes the statement as `P`, beside the setup `P`. Part I writes `P(1/2)` (its Conventions), the statement `P(σ)` of RankAndOrderOfVanishing §4.1 at `σ = 1/2`. The design does the same everywhere.
- *A note for §15's prose.* RankAndOrderOfVanishing §4.1(c) states `P(1/2)` as a target, through GeneralizedRiemannHypothesisFromWindowBounds §5.2. This part does not cite that and does not compete with it: its `P(1/2)` is a conclusion under the hypotheses of §15(b).
- *The qualitative prime number theorem.* The filing calls it "Part I §15(b)", but Part I has no such section. It is Mathlib's `Chebyshev.tendsto_theta_div_atTop`, as Part I's Scope and ownership and Part IV's brief (its G7) record.

### G6. Section ids are the filed numbers

Others cite this part by its filed numbers:
- SimultaneousArithmeticRealization (#41546) §17 cites §15(a) and §15(b);
- Part XI cites §§10, 10(c) and 11.

As in the briefs of Parts V and VI, the minor id is the filed number.

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–5 | 1.1–1.5 |
| Layer 2 | §§6–10 | 2.6–2.10 |
| Layer 3 | §§11–14 | 3.11–3.14 |
| Layer 4 | §§15–16 | 4.15, 4.16 |

Further rules:
- If a check refuses non-contiguous ids, use 2.1–2.5, 3.1–3.4 and 4.1–4.2.
- Either way, the Conventions carry a table from every filed § to its README id.
- Every section keeps its clause letters (a), (b), …. The general forms of G4 are the clauses §11(c′), §15(b′) and §15(c′), not new sections.

### G7. Layers named by their mathematics

- Layer 1: perturbation plans on raw Gaussian sources.
- Layer 2: advances, the two steps on a kite, and the coarse input.
- Layer 3: the cut, masks, payloads and recoding.
- Layer 4: the propagation theorem.

§16 stays the last section of Layer 4, marked as a comparison with no target, as Part II's brief (its G10) does for its comparison section. No layer is named after a chapter or paragraph of a source.

### G8. Notation the README must disambiguate

The filing gives one letter several meanings. The design renames so that each symbol has one meaning in the README, and gives the library names in Source lines.
- **u.** It is used three ways:
  - the plan unit `1/(n_K L)` (§1(b));
  - the kite parameter `u ∈ [0, 1]` (§§9–11; Part XI);
  - the tuning parameter of §7 ("tuned at (u, A)", `e^(−u)`, `Au⁴`).

  Rename the tuning parameter and the plan unit.
- **rate.** Part I 2.9 defines `rate(m, L, a, b) = (m/L)aμ_b`. §1(b) defines a second `rate = 2wt_K d₀`, the refund rate (library: `Plan.rate` in `Address.lean`). Rename the second, for example "the refund rate".
- **ρ_i = toll − price_i.** This clashes with the refund rate ρ of Part XI's `Refundable(mail, ticket, ρ)`, which §2(b) instantiates. Rename `ρ_i`.
- **θ = 2·fee** (the postage). This clashes with Chebyshev's `θ` in `P(1/2)` (Part I's Conventions) and with the `θ` of Lemma 3.130's interval in §10's comparison. Rename the postage.
- **x.** It is the extra of "ready with extra x", a batch, and the cost coordinate `h.x` of a pair. Rename the extra.
- **h.** It is the plan's `a/L`, a pair in a lot, and the per-lane height `h_x`. Rename the plan's `h`.
- **B.** It is Good's bound (Part I 2.10) and the alphabet `B ⊆ O_K` (§§13–14, as in Part I 2.12's Packets). Both come from Part I. Keep both and say once which is which; the alphabet appears only in Layer 3.
- **P.** The setup, and the statement `P(1/2)` (G5).
- **Constants.** `C`, `D` and `ε` are reused across §§9–15: the gate constants, Cut's `D`, Packets' `D`, the sink's `ε`. Each section declares its own.
- **Names kept for citation.** Studio, Shape, Safe, Cut, Payload, Mask, Plan, Margin, Ready, Tune. These are Lean names of this roadmap only where `Suggested.lean` defines them.

### G9. Locators

**The manuscript (OAI26RHE).** It is cited by printed numbers only, never by lines of `build/main.tex` as the filing's Known sources does. The printed pages equal the page positions. I checked each in the PDF text:
- Theorem 3.24, p. 122;
- §3.6, p. 242;
- 3.6.9, the paragraph "Removing a lowest digit" and Definition 3.127, p. 261;
- Definition 3.128, p. 262;
- 3.6.10 and Lemma 3.130, p. 264;
- 3.6.11, p. 266;
- 3.6.12 and Definition 3.136, p. 273;
- Definition 3.137, p. 274;
- 3.6.13 and Lemma 3.138, p. 276;
- 3.6.14 and Definition 3.139, p. 278;
- Definition 3.140, p. 279;
- 3.6.15, p. 280;
- 3.6.16, p. 282;
- 3.6.17, p. 284;
- §3.8, p. 287.

**The library (OAI26lib).** It is cited by path and declaration name. The filed Source lines give file line numbers; the README converts them to declaration names (list under Final targets), and line numbers go in reports only.

**The comparison claims of §§10 and 16.** I checked them against the PDF text and found them accurate:
- Lemma 3.130's hypotheses `t³ ≤ m ≤ 2e^(t/2)`, `ma = e^t`, the interval `(1 − θ, 1.5 + θ)` with `θ < e^(−5t)`, and the bounds `aX ≤ Cmt` and deficit at most `e^(−t)`;
- the claim inside its proof, applied at a fixed large `g`, then `√t`, then `3t`;
- Theorem 3.24's `l ≤ .61`, the loss `ϵDm`, the logarithmic height error with the base dimension, the absolute constant and the discriminant coefficient `m/2`.

The design keeps these as comparison prose, in its own words.

### G10. Small facts and their owners

- *§12(a), `1 ≤ discFactor(m) ≤ 4`.* Part I 2.12 defines `discFactor` but states no bound (its Checks give values). The bound is this part's (library `disc` in `Load.lean`). The filed "(Part I §10)" is a pointer to the definition.
- *§14(a).* This is a corollary of Part XI §1(b) (transport of PowerTag along `κ′ ∘ j = κ`). It is stated here as filed, T1. The bijectivity of a ring endomorphism of a number field is Mathlib's `AlgHom.bijective` applied to `RingHom.toRatAlgHom`.
- *§15(a).* The filed T1 route is elementary. The README may name Mathlib's `IsCyclotomicExtension.Rat.isTotallyComplex` (`n = 4`) and `NumberField.isTotallyComplex_of_algebra` as alternatives. The library proves it as `tc_of_i` and `common_field` (`IField.lean`).
- *RMS.* RMS is Part IV's (filed §8: `r ≥ 0` and `Σ_i x_i² ≤ #I·r²`). §1(c) cites it and does not define it again.
- *Defined here.* Plan, its quantities, comfortable, available, raw sources, trials, margins, readiness, Safe, tuning, Shape, Studio, Cut, load, paint, masks, w-small and "uses", Payload, `digits(B)` and `λ_K`.

## Final targets

**Statuses.** The status words are as filed:
- T1: the route is complete from Mathlib, the cited sections and earlier sections.
- T2: the statement is exact, and the route is an outline of the library's steps with what each takes.

Nothing was built: the library is consulted as text. "Proved in the collection's Lean development" marks a statement with a closed term in the library.

**Library paths.** Paths are under `lean/OAI/NumberTheory/RankCircuits/Sharp/Protocols` of OAI26lib at commit 25d68c0 unless written otherwise.

**What each entry fixes.** Each target restates every clause of its filed section in the design's own words, with the renamings of G8. The summaries below fix the objects, the headline claims and the corrections; they do not repeat every clause.

### Layer 1: perturbation plans on raw Gaussian sources

- **T1 (§1) Plans and their quantities.**
  - *Definition.* A plan over `K` is a design (Part I 2.10) with:
    - a wing `t = (b, m, L, a)` (Part XI §10(a));
    - reals `C, D, B, g` and a mode;
    - such that `1 ≤ C`, `1 ≤ D`, `1 ≤ B`, `C ≤ g`, `Good` holds in that mode, and `B ≤ w_i` for every sensor.
  - *Quantities.* As filed (§1(b)).
  - *(c) Fits and noise,* through RMS (Part IV 4.8).
  - *(d), T1.*
    - `0 < ε ≤ 1`;
    - `0 < price_i ≤ C`; the route gives `price_i ≤ C log 2`;
    - `0 ≤ error_i ≤ n_K` and `Σ_i u·error_i ≤ ε`;
    - the excess identity at order one and the `feeG` identity. I checked the second: `target_K(b) + wt_K μ_b(vol_K(w) − ℓ_b) = μ_b(w + (1 − γ)/2) + edge(b)`.
  - Library: `Plan.lean` (`Plan`, `Plan.u`, `Plan.h`, `price`, `eps`, `size`, `error`, `shelf`, `limit`, `refCost`, `price_bound`, `error_bound`); `Padded.lean` (`room`, `wall`, `Fits`, `Noise`); `Address.lean` (`depth`, `rate`, `parcel`, `cue`, `ticket`); `Raw.lean` (`period`); `Slim.lean` (`pads`); `Finance.lean` (`toll`, `quote`, `charge`); `Margin.lean` (`premium`, `spread`); `Tally.lean` (`cap`); `RankCircuits/Analytic/Marker.lean` (`target`).
- **T2 (§2) Addresses, refunds and comfort.**
  - (a) T1: the owner sum `Σ_σ f(owner σ) = 2Σ_j f(j)`; parcels are a bijection; `Σ_σ rangeLog(cue_σ) = 2·#N·size`; the postage identity.
  - (b) T2: under Laws, the ticket is refundable at the refund rate (Part XI §6(a)).
  - (c) T1: **comfort.** For `K` Galois and `P` with Destruction, every `B` has some `W` such that every plan with that `B` and all `w_i ≥ W` is comfortable.
  - (d) T2: for a comfortable plan and `X` fitting sensor `i`, `H_x(X) ≤ #N(shelf_i + ℓ_(b_i))`. With Mark (order one), `H_x(X) ≤ #N·shelf_i`, by the second clause of Caps.
  - Library: `Address.lean` (`addresses`, `parcels`, `refund`, `postage_eq`, `cue_cost`); `Padded.lean` (`Comfortable`, `eventually_comfortable`, `Comfortable.plain`, `Comfortable.marked`, `Comfortable.cap`).
- **T3 (§3) Raw sources and tallies.**
  - (a) Raw sources, and availability.
  - (b) **Theorem.** If `P` has Gaussian, some `T` makes every plan with `T + B ≤ w_i` available.
  - (c) Four facts on a raw source.
  - (d) The three tallies.
  - Status T1. Library: `Raw.lean` (`Raw`, `Available`, `available`, `reading`, `marked`, `inj`, `bound`, `noise`); `Tally.lean` (`sensor_fee`, `entropy`, `liquid`).
- **T4 (§4) Trials and the slim specialisation.**
  - (a) **Theorem.** An available plan that works has a trial over every `N` with `period | #N`.
  - (b) The properties of the trial's rig.
  - (c) The fuel bound, then `pin` and `slim` for a comfortable plan.
  - Status T2. Library: `Trial.lean` (`Trial`, `Works`, `trial`, `mail`, `entropy`, `liquid`, `noise`, `marked`); `Slim.lean` (`pin`, `slim`).
- **T5 (§5) Margins and finance.**
  - (a) Margins with an extra.
  - (b) **Theorem (coarse margin).** Under Laws and Harvest, `K` Galois: a plan in hard mode with `prem(K, C, D)(g + log L) ≤ x` has a margin with extra `x`, all `r_i = 0`.
  - (c) Withdrawal.
  - (d) Finance: the free read in soft mode, the cold estimate, and the settled bid.
  - Status: (a) a definition; (b)–(d) T2. Library: `Margin.lean` (`Margin`, `ref_bound`, `coarse`, `Margin.withdraw`); `Finance.lean` (`refocus`, `free`, `cold_estimate`, `bid`, `settled`).

### Layer 2: advances, the two steps on a kite, and the coarse input

- **T6 (§6) Readiness and one advance.**
  - (a) Ready with an extra.
  - (b) T1: `e^b + e^a ≤ e^(b + Lε)` when `a ≤ b − g`.
  - (c) **Theorem (advance)**, T2, as filed: one wing step from `lot_t(w)` to `lot_t(w′)` with the cost increment `Φ(Δ) + x`, and the clip to `lot_t(v − g)`.
  - Library: `Advance.lean` (`Ready`, `feeFor`, `shift`, `fit_clip`, `advance`).
- **T7 (§7) Tuning, safety, and the hard and soft steps.**
  - (a) T1: under tuning, `1 ≤ u` and `20ε ≤ e^(−u)`, with the two bounds on `Φ`. I checked both chains:
    - soft: `Φ ≤ (110C + 132)ε + 4εΔ ≤ e^(−u)(1 + Δ)`;
    - hard: `Φ ≤ 312Cu²ε + 21Cu²Δ ≤ 500Cu²(Δ + ε)`, then `≤ Au⁴(max(0, d) + e^(−u) + 1/L)`.
  - (b) T1: **Safe** from the floor (Part XI §13(c)), for `K` Galois and `P` with Destruction.
  - (c), (d) **The hard step and the soft step,** T2.
  - Library: `Tune.lean` (`Tune`, `bounds`, `soft_fee`, `hard_fee`); `Update.lean` (`Safe`, `safe`, `hard`, `soft_step`).
- **T8 (§8) Margins at order one from calibration.**
  - **Theorem.** `Calibrated(ι)` and reals `C ≥ 1`, `B ≥ 1`, `a > 0`, `g` give `W` such that every plan with these `C, g, B`, wing constant `a` and all `w_i ≥ W` has a margin with extra 0.
  - T1. I checked the four steps; Part I 2.11's Calibrated is used at order 1 with lower bound `min(a/C, 1/B)`, upper bound `Ca` and error `δ`.
  - Proved in the collection's Lean development. Library: `MarginSharp.lean` (`distance`, `rent`, `sharp`).
- **T9 (§9) Hard and Soft on the region of a kite.**
  - Setting: `K` Galois; `P` with Laws, Harvest, Gaussian, Destruction; `Gates(ι, C, D)`.
  - (a) Ready plans on every `wing_k(u)`.
  - (b) `Hard(region_k, L, A, c)` under either alternative for `c`.
  - (c) `Soft(region_k, p, A)` under `Calibrated(ι)`.
  - T2. Proved in the collection's Lean development. Library: `Perturb.lean` (`Kite.plans`, `Kite.hard`, `Kite.soft`).
- **T10 (§10) The coarse step.**
  - (a) Shape of a kite; sink; recovery of entropy from the deficit. T2. I checked the arithmetic:
    - `p = 1/3`;
    - `r = e^(−4t) ≤ p/10000`;
    - `L·drift ≤ e^(−3t)`;
    - `log(3L/r) ≤ 6t`;
    - `lag ≤ At`.
  - (b) **Theorem.** Under WAPI, Laws, Harvest, Gaussian and Destruction, for `K` Galois and `κ : K → F`, `Studio(P, κ, C)` gives `Coarse(κ)` (Part I 2.11). T2, with the last steps written in full. I checked them:
    - `3n_K L e^(−10t) ≤ e^(−t)` for `n_K, L ≤ e^t`;
    - `excess ≤ E m² e^(−t) t` from `La = e^t`.
  - (c) **Where calibration enters.** If `K` is moreover totally complex, the elimination clause of Destruction gives `Calibrated(κ) ∧ P(1/2)`. It is a composition; §11(c) uses the first component and §15(b) the second.
  - The comparison with Lemma 3.130 stays as comparison prose (G9).
  - Proved in the collection's Lean development. Library: `CoarseShape.lean` (`Shape`, `shape`, `Shape.scale`, `Shape.ends`, `Shape.excess`, `Shape.lag_bound`); `Sink.lean` (`Wing.recover_e`, `Kite.sink`); `Coarse.lean` (`Studio`, `Studio.reach_coarse`, `Studio.coarse`, `Studio.calibrate`).

### Layer 3: the cut, masks, payloads and recoding

- **T11 (§11) The cut.**
  - (a) `Cut(P, ι, D)`.
  - (b) The constants `s(C)`, from the sharp clause of Part XI §12(b) at `10000C`, and `c(C) = s(C) + 11`.
  - (c) **Theorem.** Under WAPI, `K` Galois and totally complex, `P` with Laws, Harvest, Gaussian and Destruction: a studio for `(ι, C)` gives `Cut(P, ι, c(C))`.
  - (c′) **General form** (G4(b)): `Calibrated(ι)` in place of "totally complex".
  - Status T2. I checked step (3): `r(8R_K + 16(w + 1)) ≤ p`, `w > 0` from `4r_K/e^w ≤ e^(−g)`, and `p ≤ p log(3/p)` for `p ≤ 1/3`.
  - Proved in the collection's Lean development. Library: `Cut.lean` (`Cut`, `Studio.stretch`, `Studio.cutRate`, `Studio.cutRate_pos`, `Studio.cut`).
- **T12 (§12) Load and masks.**
  - (a) T1: `discFactor` bounds; a dyadic `L` with `L² ≤ m²·discFactor(m)`; monotonicity of `load` in its constant; `paint(D) = 10⁸D`.
  - (b) T2: the identity `h_x = mμ_(L·b)(L e_t + (L/q_t)cost_t)` and the height bound. I checked the constant: `8⁶·64 + 13 < 10⁸`.
  - (c) Masks.
  - (d) **Theorem.** Under Laws, `Cut(P, ι, D)` with `D ≥ 1` gives a mask for `(ι, paint(D), b, ℓ, m, w, g)`, for bands with `b_b ≤ 3a_b/2`. T2.
  - Library: `Load.lean` (`load`, `load_slack`, `disc`, `dyad`, `paint`, `height_cost`, `pricing`, `pay`, `Mask`, `Cut.mask`); `Sharp/Target.lean` (`discFactor`).
- **T13 (§13) Dyeing and the payload.**
  - (a) T1: w-small sets, and batches that use them lie in `Cube(w + 2)`.
  - (b) **Theorem (dye).** T2.
  - (c) `Payload(P, ι, C)`.
  - (d) **Theorem (payload).** Under WAPI and Laws, `K` Galois: `Cut(P, ι, D)`, `D ≥ 1` and `paint(D) + 1 ≤ C` give `Payload(P, ι, C)`. T2.
  - Library: `Dye.lean` (`Small`, `Uses`, `Small.cubic`, `Mask.copy`, `Mask.dye`); `Payload.lean` (`Payload`, `Cut.payload`).
- **T14 (§14) Recoding and the packets.**
  - (a) Transport of integer tags to every `j : F → F`.
  - (b) `digits(B)` is small.
  - (c) **Theorem (recode),** T2.
  - (d) T1: `λ_K = 2(n_K + R_K + r_K)` and the absorption inequality. I checked the route: `discFactor·R_K/2 + λ_K ≤ 2λ_K ≤ 8λ_K log(2/ℓ)`, using `log(2/ℓ) ≥ 1/2`.
  - (e) **Theorem (packets),** T1 given (a)–(d). `Payload(P, ι, C)` and `Payload(P, j, C)` for every `j : F → F` give `Packets(P, D)` (Part I 2.12), with `C + 8λ_K + Cλ_K⁶ ≤ D`. I checked `n_K e^(−λ_K g) ≤ e^(−g)` for `g ≥ 1`.
  - Library: `Recode.lean` (`digit_tag`, `digits`, `dig_small`, `recode`); `Spin.lean` (`lint`, `lint_bound`, `Payload.absorb`, `Payload.packets`).

### Layer 4: the propagation theorem

- **T15 (§15) Propagation.**
  - (a) T1: a number field with a square root of −1 is totally complex. The splitting field `K₀` of `X² + 1` over ℚ is a number field, is Galois over ℚ, contains a square root of −1, and maps into every number field that contains one.
  - (b) **Theorem (propagation).** Assume WAPI. For every `C ≥ 1` there is `D ≥ 1` such that for every number field `F` Galois over ℚ with a square root of −1, every scene `S` and every setup `P` over `(F, S)` with Laws, Harvest, Gaussian, Destruction and `Engines(P, C)` (Part I 2.10): `Packets(P, D)` (Part I 2.12) and `P(1/2)`.
    - The library's `D` is `k + 8λ_(K₀) + kλ_(K₀)⁶` with `k = paint(c(C)) + 1`. It depends on `C` only.
    - T1 as a composition of §§10(c), 11(c), 13(d) and 14(e).
  - (b′) and (c′) **General forms** (G4(a)).
  - Classification prose: where each hypothesis is discharged (G3, named only), and the library's consumers (`EllipticRank/Ambient/{Fees, Score, Toll}.lean`, `RankCircuits/Frost/Swatch.lean`, `BSD/RADCOM/C02/Market/Sources.lean`).
  - Proved in the collection's Lean development. Library: `IField.lean` (`tc_of_i`, `common_field`); `Propagate.lean` (`propagate`); the statement is `Propagate` in `Sharp/Flowering.lean`.
- **§16 Comparison with the manuscript.** No target. It sets Theorem 3.24, half-space case, against Packets: the thirteen differences and the five differences of route, as filed, in the design's own words, with the locators of G9.

**Headlines for `Suggested.lean`.** Part I's `Suggested.lean` records its setup-level statements as not statable at the pins: the carriers of its Layers 1–2 (frames, signal models, ghost sequences, worlds, flows, setups, the interfaces) are missing. Every theorem of this part about setups is in the same position: §§2(c)–(d), 3(b), 4–5, 6(c), 7(b)–(d), 8, 9, 10(b)–(c), 11(c), 12(d), 13(b)–(d), 14(c), 14(e), 15(b). `Suggested.lean` states what can be stated, in this order (R3):
1. §15(a): Mathlib only.
2. §12(a) and §12(b):
   - `discFactor`, the dyadic `L` and `load_slack`;
   - the height bound of §12(b), as a real inequality in the wing's parameters and the two per-lane reals `h_x`, `e_x`. A batch enters only through those reals.
3. §14(d): the absorption inequality, stated for every real `r ≥ 0` in place of `r_K`. The route needs only that, and the general form avoids defining the tiling radius.
4. §7(a): the tuning bounds on `Φ`, as real inequalities.
5. §6(b), §13(a) and §14(b): `Arch K` and `har_σ` defined locally.

The docstring lists the setup-level theorems as not statable, with the missing carriers, as Part I's does.

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPackets** (Part I; roadmap pull request #7656, head 4300cfd; merge order position 61). The ids of G1.
- **PressureLawsAndTaggedPacketsPartXI** (target #40995, claimed; no brief, not in the merge order). The ids of G2. Part XI rests on Parts I, IV and V.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available). RMS (filed §8, README 4.8 by its brief).
- **RankAndOrderOfVanishing** (roadmap pull request #7620, head 8f1df4a). §4.1, the statement `P(σ)`. Part I cites it too.
- **Mathlib**: the names listed under Scope.
- **Named, not suppliers** (G3): Part III §9(d); Part IV §§2–3, 6, 7, 9 and C1; Part V §9; Part VII §12(b); Part X §§10(f), 11; Part I 5.3–5.8.

## Consumers

- **This family.** None. This is the last part, and no part takes anything from it:
  - Part XI's filing says so;
  - Parts V and X name Part XII only in their Consumers remarks. Part X names §§9–11 through Gates and §15 through Engines. Part V names "the coarse step of Part XI and the cut of Part XII", which is stale: the coarse step is §10 here (R2).
- **SimultaneousArithmeticRealization** (target #41546). Its §17, the uniform fees, applies §15(b) at the gate constant to get `D`, with `K0 = max(10⁸D, 10¹²)`, and uses §15(a) for `ℚ(i)`. It needs the uniform filed form (G4(a)).
- **InterpolationAtRetainedPlaces** (targets #41808–#41812). It takes `Packets(P, c)` of Part I 2.12 as a hypothesis, discharged through SimultaneousArithmeticRealization §17. So it is an indirect consumer.
- **The library's consumers.**
  - `EllipticRank/Ambient/Fees.lean`, `Score.lean` and `Toll.lean` compose §15(b) with the other goals.
  - `RankCircuits/Frost/Swatch.lean` applies the two clauses of Packets.
  - `BSD/RADCOM/C02/Market/Sources.lean` applies §§11(c) and 13(d) directly. No board target restates that file.
- **End goals named by the filing.** ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620) and TateShafarevichFiniteness (#7619). None of them cites this part or Packets at its head.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf` in the preprint's folder.
  - Licence: Apache-2.0; licence class author-page; certified in this package's `sources.toml`, under the same key as Parts I–VI.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators: as in G9.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Protocols/Propagate.lean`.
  - Read through the sources service at the same commit:
    - `Sharp/Protocols/`: `Plan`, `Padded`, `Address`, `Raw`, `Tally`, `Trial`, `Slim`, `Margin`, `Finance`, `Advance`, `Tune`, `Update`, `MarginSharp`, `Perturb`, `CoarseShape`, `Sink`, `Coarse`, `Cut`, `Load`, `Dye`, `Payload`, `Recode`, `Spin`, `IField`, `Propagate`;
    - `Sharp/`: `Target`, `Flowering`, `Flourish`, `Gates`;
    - `Analytic/Marker.lean`.
- **Part XI's filing** (issue #40995), read-only, for the ids of G2. It is a board text, not a source of the roadmap.
- **Nothing else is needed.** No book or paper is cited. The general facts are Mathlib's or the cited sections'. No references request was filed.

## Risks

- **R1. Sequencing.** Part XI, the main supplier, is a claimed target without a brief. Part IV is an available design, and neither is in the merge order. The section gate refuses citations of roadmaps that are neither on main nor in the merge order, so the design waits until:
  - Parts IV and XI are designed and ordered;
  - Parts III, V, VII and X are ordered, for the sections that §§15–16 name. If they are not, that prose names those parts without section ids until they are.

  RankAndOrderOfVanishing (#7620) must be merged or ordered too; Part I has the same dependency.
- **R2. Coordination with other briefs and with Part I.**
  - *Part XI's triage* should keep the ids of G2, and should own Mark, Sealed, the wings, kites and the scalarised programme exactly as this brief imports them.
  - *Part I's README* (#7656) still says, in its Summary, Downstream consumers and Scope, that a "planned Part III" would prove engines, the coarse input and the packet estimates with `P(1/2)`. In the twelve-part family:
    - engines are Part V §9 with Part X §11;
    - Coarse is §10(b) here;
    - Packets and `P(1/2)` are §15(b) here.

    Part III's brief records the same staleness. A revision of Part I should point there; this job cannot edit it.
  - *SimultaneousArithmeticRealization* cites "PL-XII §15(a), §15(b)", which G6 keeps.
  - *Part V's Consumers remark* places the coarse step in Part XI. Part V's design should point it at §10 here.
- **R3. The acceptance test.** Every theorem of this part about setups needs the carriers of Part I's Layers 1–2 and of Part XI. Part I already declares those not statable at the pins. So `Suggested.lean` tests only the arithmetic and field-theoretic headlines listed under Final targets, and the setup-level theorems are recorded in its docstring as not statable. Further constraints:
  - no sorry'd data, no `set_option`, and no `.choose` in a definition;
  - `s(C)`, and hence `c(C)`, is defined in the library through a choice (`Studio.stretch`). It can only be a parameter, or the statement must take "some constant".
- **R4. Unrefereed sources, and the family's composite claim.**
  - Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built. I checked every T1 route of the filing by hand, and the T2 routes' arithmetic where it is written. I found no error; the corrections are about ownership, citation and generality.
  - This part proves `Coarse(κ)` from a studio. Under WAPI, Laws, Harvest and Rebates, Part I 5.2, 5.5 and 5.4 turn `Coarse(κ)` into a shadow and so into `Z(ℚ)`; this is the route of Part I 5.8. Composing this part with Part I and with the instance parts would assert the Riemann hypothesis. This is why G3 forbids an unconditional corollary. The README must say, as Part I's Scope does, that no section asserts a Riemann hypothesis, and that `Calibrated(κ)` and `P(1/2)` here are conclusions under the hypotheses of §§10(c) and 15(b).
- **R5. Notation** (G8). The filing reuses u, rate, ρ, θ, x, h and B with up to three meanings each, and two of them collide with Part I's `rate` and Chebyshev's `θ`. A README that kept them would mislead reviewers.
- **R6. The general forms are new statements.** G4 states results the library does not state: any Galois totally complex base field in §15(b′), and Calibrated in place of total complexity in §11(c′). Their routes are the filed routes. The design must check that no step uses `K₀` beyond being Galois, totally complex and mapping into `F`, and that no step of §11 uses total complexity except through §10(c). I found none.
