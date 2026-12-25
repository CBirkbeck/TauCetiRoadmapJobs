# DESIGN-SamplingFromExpandingNetsPartII

Design of the roadmap SamplingFromExpandingNetsPartII, Part II of SamplingFromExpandingNets: the collection's proof of its sampling theorem. Deliverables: `packages/SamplingFromExpandingNetsPartII/design/README.md`, `packages/SamplingFromExpandingNetsPartII/design/plan.json`, and `packages/SamplingFromExpandingNetsPartII/sources.toml` (only the `cited_for` keys changed, to the design's ids).

## What the design covers

- **Shape.** Four layers, 19 sections with the filed numbers as minor ids (triage C1): Layer 1 = 1.1–1.5 (painted flags, returns, fills, tolls, the twist inequality), Layer 2 = 2.6–2.12 (the one-row theorem), Layer 3 = 3.13–3.17 (many rows), Layer 4 = 4.18–4.19 (rows by induction, cash and the sampling theorem). The short form §n(x) = §k.n(x) is declared in the Conventions; the consumers' "§19(b)" is §4.19(b).
- **Every filed clause is a statement of the README**, in its own words, with hypotheses as filed, a route written out (status T1 throughout, as filed), a *Needs:* line, a Locator line (OAI26lib file and declaration names, plain type) and, where they earn their place, Checks. Each layer ends with Examples and Dependencies.
- **Headline.** 4.19(b), stated unfolded and as Sampling(c, V) of SamplingFromExpandingNets §7(a) for every scale, signature, length category, clock and object (triage C8), with the menu chosen before k, X, Z, the rig, p, h, f and b. Verified against SAM/Spec.lean (Sampling) and SAM/Rig.lean (Menu, Menu.Solves): `OAI26lib (SAM/Spec.lean) lines 20–31` of the worker's extraction; `SAM/Rig.lean` extraction lines 159–178; `SAM/Sampling.lean` (sampling) at `OAI26lib line 90`.
- **Summary.** Opens with the filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through ObstructionToMixingPartIII, whose veto rests on NeedsSampling = 4.19(b) (ObstructionToMixingPartIII triage, `packages/ObstructionToMixingPartIII/target.md`); the layer guide stands under `## How to read the build` (the overview is about 500 words).
- **Statement check against the formal library.** I fetched the 51 SAM files the Locator lines name through the sources service (into a scratch manifest; the package manifest keeps its single OAI26lib key) and read the declaration statements of every file. Every filed statement matches its declaration (hypotheses, quantifier order, constants: K₀ = headFactor, factor = 32·res(rate^L), 1,000,000 in Hinge.mild, Pose, Room, OK, Enough, Level, Cue, Ticketed, the stack order via `finProdFinEquiv`). None of the 51 files contains sorry, admit, axiom or native_decide (grep over the extractions).
- **Plan.** `plan.json`: 22 targets (one per section, with the clause targets 2.11.b, 2.12.c, 4.19.a and 4.19.b split out), no gaps; `validate_plan` of the design lane returns no problem ("plan OK").

### Supplier ids

- **SamplingFromExpandingNets (Part I).** Triage only (board target #41558, merged triage PR #42908); no design. Cited by its filed numbers §1–§21 with clause letters (its triage C1 keeps them). On *Needs:* lines and in Dependencies: `SamplingFromExpandingNets 20` (no sign), elsewhere `SamplingFromExpandingNets §20(c)`.
- **HyperfiniteLengthCategories, Parts II, III, IV.** Designs on board PRs #45021 (head 6629125), #45038 (5367a1d), #45041 (10dce54), #45046 (6bd711b), read at those heads with `gh api …/contents/packages/<Name>/design/README.md?ref=<sha>`. Their ids are k.n with n = the family's filed number (their Conventions say so), so the filed H.II §13 is HyperfiniteLengthCategoriesPartII §4.13, H.III §16 is HyperfiniteLengthCategoriesPartIII §4.16, H.IV §10 is HyperfiniteLengthCategoriesPartIV §3.10. Two places where the HLC IV design splits a filed section: indicators are 1.3 (filed "§2"), and "X + 0 = X" is 3.9(b); I cite those design ids.
- **HyperfiniteLengthCategoriesPartVI.** Triage only (#42889); cited by filed numbers §5, §6, §10, §11, §13.
- **Form on Needs lines.** All six suppliers are board-only (none on main, none in a content PR, none in the merge order), so the unsigned "Name id" form is used on *Needs:* lines and in the Dependencies paragraphs, one id per item; signed forms appear only in routes, Conventions, Scope and contracts. With that form the section check gives 0 findings (below); a signed form would be UNRESOLVED ("no roadmap has that name") until the suppliers are content PRs.
- **Every supplier citation checked.** A scratch script parsed every "Supplier id(clause)" of the README (121 distinct citations) and checked that the section exists in the supplier's design README (or filed text, for Part I and HLC VI) and that each cited clause letter occurs in it: 0 problems. I read the content of the clauses the routes rely on (HLC II §§1.1, 2.7(d), 3.8(e), 4.11(e), 4.12(b)–(d), 4.13(a)–(e); HLC III §§3.9(c), 3.12(c), 4.15(c)–(d), 4.16(c)–(d), 4.17(d), 5.18(c); HLC IV §§1.2(c), 1.3(c), 1.4(d), 2.5(e)–(f), 2.6, 2.7, 3.9(b), 3.10(a)–(c), 3.11(a), (c), (d); HLC I §§2.5, 4.10(c); HLC VI §§5, 6(a), (c), 10(b), 11, 13(a)–(b); Part I §§1–11, 14–15, 18–20 in its filed text).

## Adversarial pass

One row per statement or clause group; values computed by hand.

| Statement | Instances tried | Values (left / right) | Result | Change |
|---|---|---|---|---|
| 1.1(a) cover | I = ∅ (so p empty); one f_0 = p | s(∅) = ⊥ ≤ U; s(p) ≤ U given | holds | none |
| 1.1(b) painted flags, canvas | x ≡ b; x = 1_p; scale with b = 0; scale with b = −1 | canvas = const_b; 1_(s(p)); scale(X, 0) = 0 painted by 0; scale(X, −1) = 0 but −x paints shift(1_(s(¬p)), −1) ≠ 0 | b ≥ 0 is needed and stated | none |
| 1.1 cuts with ≤ (convention) | x = 1_p, grain {0, 1} | ≤: cuts ⊤, s(p), ⊥ on (−∞,0], (0,1], (1,∞) = 1_(s(p)); <: cut s(p) at t = 0 ≠ ⊤ | the < variant is not a flag | Check added |
| 1.1(c) ink | n = 0 | grain {0}, ink = const_0 = 0 | holds | none |
| 1.1(d) walls | n = 1, u = 1, x = 1_p; u = 0; negative side n = 1 | pair(F, 1_(s(p))) = moment(F, s(p)); 0 = 0; pair(F, shift(1_(s(¬p)), −1)) = moment(F, s(¬p)) − tr F | holds | Check added |
| 1.2(a) contraction | p = m = 0 | ret = id, d ≤ d | holds | none |
| 1.2(b)–(d) | plane: u, v, w lines with pairwise meets ⊥, s({a}) = u, s({b}) = v, P = 1_u, M = shift(1_v, −1), X = 1_w | P + M = shift(const_1, −1) = 0; ret(1_w) = 1_v; ‖P‖² = 1 = ‖M‖²; width = 0 − (0 − 1) = 1; energy = 1 + 1 − 0 = 2 ≤ 2; (d) right side √2·2 ≥ 1 | holds, (d) with equality | Check added |
| 1.2(c) rebate | same | −0 − (1 − 1)/2 = 0 ≤ pair(1_v, M) = 1 − 1 = 0 | holds with equality | none |
| 1.2 opposite needed | p = m = const_1 | ret 0 = const_2 ≠ 0 | hypothesis needed | Check added |
| 1.2 order of the sum (convention) | plane | (1_w + P) + M = 1_v; 1_w + (P + M) = 1_w | the order matters | Conventions witness and Check |
| 1.2(e) | Y = 0; Y = 1_v (computed (1_v + M) + P = 1_v), X = 1_w | 0 ≤ 0; pair(1_w, 1_v) = 0 ≤ pair(1_v, 1_v) = 1 | holds | none |
| 1.2(f) weak | X = 1_w, Y = 1_v; Y = X | 2 ≤ 8·2 + 0; 2 ≤ 8·1 | holds | none |
| 1.2(h) | u = 0 | width_(0,0) = 0 = res(0)·width | holds | none |
| 1.3 fill | f = 0; f injective; rank-one f on a plane with kernel ℓ, X = 1_ℓ, 1_w, const_1 | 0; tr X; 1 − 1 = 0 = dim f(ℓ); 1; 2 − 1 = 1 = rank f; complement variant gives 1 at 1_ℓ | definition determined; complement variant wrong | Checks added |
| 1.3(b) Lipschitz | rank-one f, X = 1_w, Y = 0 | |1 − 0| = 1 ≤ d(1_w, 0)·(2 + 2·2) = 6 | holds | none |
| 1.4(a) supermodularity | plane, F = 1_w | mass({a}) + mass({b}) = 0 ≤ mass(∅) + mass(A) = 1 | holds | none |
| 1.4(b) overlap, blackouts | e_i = p, |I|ₕ = b; b = 1; b = 0 | equality res(b)·mass(p); 0 ≤ 0; monotonicity | holds, attained | Checks added |
| 1.4(c) tolls, terminal | plane, F = 1_w, y = id; F = 1_u | toll = 1 − 0 − 0 = 1, crossing({a}) = 1, mass(A) = 1 ≤ 0 + 0 + 1; toll = 0 | holds (terminal with equality) | Check added |
| 1.4(d) price of a toll | k = 0 | 0 ≤ width_(P,M)(F) (≥ 0, P + M = 0) | holds | none |
| 1.5 twist | zero pairs, k = η = 0, F = 1_U; one tap at delay 0 | sees (0,0,0,0) since f(⊤) ≤ ⊤, f(⊥) = ⊥; dim f(U) both sides | holds | Check added |
| 1.5 hypotheses in context | η ≺_q 1 gives η G-moderate; (p′, m′) must be opposite for "0 is the return at 0" (step 3) | — | all stated in the theorem | none |
| 2.6(d) seed ray | P = 2; offsets (2P, P) vs (P, P) | readings ≤ 6P²M = 24M ≤ 40M; error ≤ 2P + 2 = 6 ≤ 40; with (P, P) the law error ≈ 2P²M = 8M ≫ 40 | offsets determined | Checks added |
| 2.6(d) resolution | general | 2PM(x_i − y_i) ≤ M + 1 ≤ 2M ⇒ x_i − y_i ≤ 1/P | holds | none |
| 2.6(a) Room | B = 1 | 1 ≤ 1 ≼_S 1; n ≤ M ≤ M² | holds | none |
| 2.7(c)–(d) | F = 0 | 0 ≤ h; 0 ≤ h + ε (h ≥ 0 for nonempty D, 4.18(a)) | holds | Check added |
| 2.7(d) K₀ | absorption step | yΛρ ≤ ε + (yΛρ)²/ε since (yΛρ − ε/2)²/ε + 3ε/4 ≥ 0 | holds | none |
| 2.8(a) merge | q = 2, b = (b_0, t) | coefficients (b_0 + 1, t + 1) = test(W, b, 1, t + 1); first meters differ by S·W_(1,1) | holds | Check added |
| 2.8(b) Enough | B ≤ S^j, n = S^(j+1) | n/B ≥ S ≻ every power of q; t(j + 1) ≤ (j + 1)L² ≼ q | holds | none |
| 2.9(b) | zero ray (Pose(c, P, 1), Room(c, 1)) | spin = id, reverb(a, w, z) = a: fill ≤ₐ fill | holds | Check added |
| 2.9(c) elastic | plausible wrong: midpoint convex | mark = res(p)tr − avg fill is midpoint concave (fill convex, 1.3(b)); −fee = pair(·, warm) + pair(·, cold) concave (midpoint pairing) | the stated direction is the one both scores satisfy | none |
| 2.10(a) cost identity | ticket weights | 4·(1/2, 1/4, 1/4) = (2, 1, 1) | holds | Check added |
| 2.10(a) mild constant | K = 100 | 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge; 96·100 + 16 = 9616 ≤ 10⁶ | holds | Check added |
| 2.10(b) gate keeps vertex | s = k, β₁ = 0 | changes only steps ≥ k; vertex at k uses steps < k | holds | none |
| 2.10(c) bisection | L = 1; L = 2, b = (1, 0) | target b_0, pivot 0; target 2, pivot(0) = 1 < 2 (b_0 = 1), pivot(1) = 2 ≮ 2 (b_1 = 0) | holds | Check added |
| 2.11 factor | ρ = 1 − 1/2·10⁶ | ρ ≥ 1/2 ⇒ factor ≥ 32/d; ρ^(2·10⁶) < e^(−1) < 1/2 ⇒ d ≤ (64/factor)^(2·10⁶) ≤ (1/factor)^(4·10⁶) | holds with standard exponents | Check added |
| 2.11(b) transfer | K = 0 | conclusion avg f(F) ≤ₐ b; hypothesis f(X) ≤ₐ b on held X, and (a) moves avg f(F) to the run's end, whose flags are held | consistent | none |
| 2.12(c) one row | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≤ h + ε; −avg ≤ 0; avg rank ≥ dim X − ε up to negligible | holds | Check added |
| 2.12(b) last claim | K·res P ≤ d^j, ε ≥ d^(−i), d ≤ (1/factor)^r | factor^(r(i+j))·K·res P ≤ ε | holds | none |
| 3.13(a) | stop 0 | cool(p, 1, 0) = δ_0 (max(−1, 0) = 0) | holds | Conventions witness |
| 3.13(b) | n = 0; i ≥ n (no clipping); one-step scalar inequality at x = 0.5, 1, 2 with p = 0.5 | i² ≤ i²; E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; 0.125 ≤ 1, 0.5 ≤ 1.25, 2.5 ≤ 3.25 (left (1 − p)max(x, 0)² + p·max(x − 1, 0)², right max(x − p, 0)² + 1) | holds; the bound without + n fails for 0 < p < 1 | Check added |
| 3.13(c) | k = pm, b = √(res m) | E res j ≤ √(res m) | holds | Check added |
| 3.14(a) | k = 2 | dim left(1) = dim X; dim band(1, 2) = 2dim X − dim X; band(1,1) = ⊥ | holds | Check added |
| 3.14(b) notes | note_j = M − (j+1) vs M − j | wall at M − j = {c < j} vs {c ≤ j} | definition determined | Conventions witness and Check |
| 3.14(b) cost bound | dim X^k ≼_d 1, res S ≻ every d^n | cost(cols < j) ≤ dim X^k/(2res S) ≺_d 1 | holds | none |
| 3.14(d) tremolo | sees with κ = S and −S | eval_j(up_t) = ⊥ for t > S·note_j, so slot_j(up_t) ≤ 0_(t − S·note_j); same for down | holds | none |
| 3.15(a) tip | constants | 1 + dim (moment) plus 2 + 2dim (fill) = 3 + 3dim | holds | none |
| 3.15(c) heat | j ≤ i | dim Pt − stock_U(j) = moment(1_Pt, left(i)) − moment(1_Pt, left(j)) exactly | holds | Check (one row) added |
| 3.16(b) tally | q = 0; v(q) − v(0) | 0 ≤ₐ 0; E band − avg run ≤ v(q) − v(0) by 3.16(a) and 3.14(a) | holds | Check added |
| 3.16 row order (convention) | q = 2, m = 3 | index 4 = (1, 1) (finProdFinEquiv (j, t) ↦ t + m·j) | holds | Conventions witness |
| 3.17 marches | rows | res(q)·res(m)·(h + ε) = res(qm)·(h + ε) | consistent with Ticketed | Check added |
| 4.18(a) | D empty | no design, loss condition vacuous, any h (h < 0 allowed) | D nonempty is needed and stated | none |
| 4.18(b) | m = 1, i = 0 and i = j + 1 | E = res(p)·dim(band(j, j+1) ⊓ U) exactly; i = 0: ≤ 0 | holds | Check added |
| 4.19(a) cash | k = m, p = 1, b = √(res m) | bound h + √(res m)dim X vs dim X^k = res(m)dim X | holds; meaningful regime | Check added |
| 4.19(b) sampling | a = 0; k = 0 | k ≤ 1, b ≥ 1: dim ker ≤ dim X ≤ b·dim X; X^0 has dim 0 | holds | Checks added |
| 4.19(b) quantifier order | menu before the rig | the Lean's Menu.Solves quantifies k, X, Z, r, p, h, f, b inside ∃ M | matches | none |
| Context (all) | standing hypotheses | opposite pair in 1.2(b)–(h); F within [0, 1] in 1.3(c), 1.4(b)–(d); OK(c, P) and the laser in 2.6–2.12; [k] G-small in 3.14–3.17 | in each statement | none |
| Generality | every scale, signature, length category, clock, object | statements are at the Lean's generality; no special case is stated | — | none |
| Duplication by object | pinned Mathlib and Tau Ceti | no hyperfinite length categories, flags at a scale or the collection's framework (grep: "hyperfinite", "ultrapower", "nonstandard" hit only forcing and tableaux files; Mathlib `Hyperreal` is the ultrapower ℝ*, a different object); the Lovász extension and the CN inequality are compared with MatroidOptimization and CATZeroSpaces, not restated | no duplication | none |

## Notions moved down from later roadmaps

None.

## Proposed additions for other roadmaps

No route here needs them; recorded for the owners, not planned here (triage G1, G2):
- **Returns along an opposite pair in a CAT(0) cone**, as a section at the end of ContinuousRankLatticesAndFiltrationsPartII Layer 4 (after its §4.5): for opposite x, x′ and R(z) = (z ⊞ x) ⊞ x′, the bounds ‖R z‖ ≤ ‖z‖, d(R z, R w) ≤ d(z, w), the rebate inequality, d(z, R z)² ≤ −2g(z) and d(z, R z)² ≤ 8d(z, w)² − 8g(w). The route of 1.2(a)–(d), (f) carries over with that roadmap's 4.2(a), (b), (e).
- **Overlap, packing and blackouts for monotone supermodular set functions**, as a section at the end of MatroidOptimization Layer 4, through the Lovász extension (route in the comparison of 1.4).

## Gaps

None. `plan.json` has `"gaps": []`.

## Sources

- OAI26lib and OAI26TSF, both already in `sources.toml` (certified, author-page). I read the 51 SAM files of the Locator lines through the sources service (`sources fetch` into a scratch manifest with `--licence-class author-page --authors "OpenAI"`; the package manifest keeps its single OAI26lib key) and checked the manuscript's printed pages of Theorem 11.6 and Definitions 11.11–11.21 (running heads at `OAI26TSF lines 14627, 14723, 14987`; Theorem 11.6 at `OAI26TSF line 14733`).
- `sources check`: 0 problems. No text is missing; no `needs-references.toml` was written.
- Classical facts: the CN inequality is cited to CATZeroSpaces §1.1 through HyperfiniteLengthCategoriesPartVI §13(b), the Lovász extension to MatroidOptimization §§4.2 and 4.4, the finite metric Poincaré arguments to MetricPoincareInequalities; the binomial mean and variance in the Check of 3.13 are computed in place. The two entries of `## References` are the collection's texts; every section 1.1–4.19 is the collection's own (as its Classification lines say), and I take all of them to be new with it.

## Ownership against open pull requests

`roadmaps overlaps SamplingFromExpandingNetsPartII`: "No roadmap SamplingFromExpandingNetsPartII on main or in an open roadmap pull request". `roadmaps grep` (main and all open heads) for "twist inequality", "decrement chain", "tremolo", "heat inequality", "price of a toll", "bound for consecutive times": no match; "expanding net" and "SamplingFromExpandingNets": only MetricPoincareInequalities (#8467), which names this roadmap as a comparing consumer; "opposite pair": unrelated hits. Board packages: the citers are the consumers below and the HLC IV and ExtractionOfGaussianFlagsPartV triages (homonyms, recorded in the Conventions).

## Downstream consumers checked

Board targets citing this part (grep of `packages/*/filed.md` and `target.md`): ObstructionToMixing, ObstructionToMixingPartII, ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartV, RestrictionToSynchronizedIntervalsPartVIII and SamplingFromExpandingNets; 18 occurrences of "SamplingFromExpandingNetsPartII §19(b)" and 2 of "SEN-II §19(b)", nothing else. ObstructionToMixingPartIII's triage already maps §19(b) to 4.19(b).

## Dependency-check output

```
candidate: SamplingFromExpandingNetsPartII is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 563 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The placement after the last line of the order is because none of the suppliers is in the merge order yet (all six are board-only); MetricPoincareInequalities, CATZeroSpaces, MatroidOptimization, ContinuousRankLatticesAndFiltrationsPartII and SamplingAndDiscreteFourierAnalysis are compared only and kept off supply lines.

## Section-check output

```
sections: 0 finding(s) against 5ed0bb89b3ae (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citation resolution

`roadmaps resolve` lists, as found nowhere, only the board-only suppliers and consumer (HyperfiniteLengthCategories, Parts II, III, IV and VI, SamplingFromExpandingNets, ObstructionToMixingPartIII), one id each; these are read at the board heads above and checked by the scratch script (121 citations, 0 problems). It did not check Lean names on this host; the four Mathlib names of the README (`finProdFinEquiv` in Mathlib/Logic/Equiv/Fin/Basic.lean, `Equiv.addLeft` and `Equiv.addRight` as the additive forms of the protected `Equiv.mulLeft`/`Equiv.mulRight` in Mathlib/Algebra/Group/Units/Equiv.lean, `Fintype.equivFin` in Mathlib/Data/Fintype/EquivFin.lean) were checked at the pin.

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Scope | Summary, Conventions, Scope and ownership | reworded; "nothing was built here", "no length category is constructed" kept |
| What the statuses mean | Conventions (Sources and statuses) | reworded; T1 as filed (T2 is not used by any section) |
| Owned elsewhere; notation | Conventions (The framework, The clock, Letters, Words with other meanings) and Exact supplier contracts | reworded; H.I–H.VI written with full names, HLC I–IV cited by their design ids k.n (n = filed number), HLC VI and Part I by filed numbers |
| The manuscript M2 (differences (i)–(vii), counterparts) | 4.19, Comparison | reworded; printed pages in place of lines of build/main.tex (triage C2) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; the return is written ret_(p,m), the energy and width spelled out, W′ for the filed Wt |
| §3 | 1.3 | reworded; the MatroidOptimization addition (the Lovász extension along chains of a lattice) is cited in the Comparison line, not on the *Needs:* line, as the route does not use it (the filed Classification says the Lean argues by the pairing; triage C7) |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; slack η (filed e), second opposite pair (p′, m′) (filed (q, s)), delays δ_i (filed d_i); the SamplingAndDiscreteFourierAnalysis Layer 2 addition is cited in the Comparison line, not on the *Needs:* line, as step 1 proves its case in place (triage C7) |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded; designs e (filed δ), the mask of (a) written ν (filed e) |
| §8 | 2.8 | reworded; "|[n]|ₕ = 2^e with e ≼ q" written as "[n] is tiny (SamplingFromExpandingNets §2(c))" with the filed form beside it |
| §9 | 2.9 | reworded; the elastic function written ψ |
| §10 | 2.10 | reworded; nets α, γ (filed c, d); "MPI §8" on the filed *Needs:* line is cited in the Comparison line as MetricPoincareInequalities §§3.8(b)–(d) (its ids at its content PR; the filed Classification says it is not an instance; triage C4) |
| §11 | 2.11 | reworded; scores f, Φ_i, Ψ_i (filed S, E_i, P_i); "MPI §§5–6" cited in the Comparison line as MetricPoincareInequalities §§2.5(c) and 2.6(b) in the form §2.6(f) (triage C4) |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded; choirs Γ (filed M) |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded; the family of setlists Λ (filed R) |
| §17 | 3.17 | reworded; "MPI §7" cited in the Comparison line as MetricPoincareInequalities §2.7(d) (triage C4) |
| §18 | 4.18 | reworded; in (c) "[q^a] G-small", which a ticketed draw with q^a rows presupposes (as in the Lean's Can), is written out |
| §19 | 4.19 | reworded; the menu written ℳ (filed M); stated also as Sampling(c, V) of SamplingFromExpandingNets §7(a) (triage C8) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources, licence class | References, `sources.toml` | reworded |

## Beyond the filed text

- The Checks of every section (all written here, with the computed values of the table above), and the five convention witnesses (order of the sum in a return, cuts with ≤, the decrement chain at 0, the row order of a stack, the notes).
- The comparisons of 1.2 with ContinuousRankLatticesAndFiltrationsPartII §4.5 and of 1.4 with MatroidOptimization §§4.2 and 4.4 (triage C6), and the counterpart of the width (M2 Definition 11.19) in 1.2.
- The Mathlib names `finProdFinEquiv`, `Equiv.addLeft`, `Equiv.addRight` and `Fintype.equivFin` (2.10(b), 3.16), which the routes of the finite statements use.
- The renamed letters of the Conventions, the homonym list, the Downstream consumers section, and the id map to the HLC designs.

## Doubts about the filed text

None that a statement is false or a status not borne out: every filed statement matches its declaration at commit 25d68c0, and no file contains sorry or axiom. Two notes, not changes:
- §13(b): the filed route proves the sharper E j² ≤ max(i − pn, 0)² + n·p(1 − p) (the one-step identity has increment p(1 − p)); the statement keeps the filed + n, which is what the Lean states (Cool.Std.tail).
- §10(a): the route's constant is 9,616 and the statement's is 1,000,000 (the Lean's); both are as filed.

## Suspicious passages

None. The filed text, the triage files, the sibling designs and the Lean files read contain no instruction addressed to an agent.
