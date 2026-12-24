# Design report: DESIGN-ActivationOfProjectedProductsPartIV

The design is in `packages/ActivationOfProjectedProductsPartIV/design/README.md` (740 lines) and `design/plan.json`. The plan has 4 layers, 29 targets and 33 tests, and no gaps. `sources.toml` keeps its two entries, OAI26TSF and OAI26lib; `sources check` reports 0 problems.

## What the design covers

The design follows the filed text section by section: filed §n is README section k.n. It keeps the filed clause labels and adds a few general clauses and one new section.

- **Layer 1.** 1.1 covers stencils, desks, Full and Ask, and the bank class. 1.2 covers chords and products that miss a window, for an action of PressureLawsAndTaggedPacketsPartV 2.3(b). 1.3 covers glasses and lenses.
- **Layer 2.** 2.4: stages, reaches and the midpoint step. 2.5: local worlds, evaluation algebras, dials, rehearsals and the lift (T2), plus the new clause (d). 2.6: reels, tunes and rigs (T2). 2.7: tickets and the bank inequality at one hydro engine. 2.8: banks from pools (a), from scenes with modular prices (b), and the new clause (c) for the costs of every formula.
- **Layer 3.** 3.9: tints, spots, facets, prisms and light. 3.10: momentum cells and boxes. 3.11: bins and zones. 3.12: lexicographic scores, plus (c) and (d) in ℝⁿ. 3.13: beacons and the shine theorem, plus (c) and (d) at every beat.
- **Layer 4.** 4.14: halos, coasts and the desk of a beacon. 4.15: reading a literal bit under WAPI. 4.16: cabins and the radar statement, plus (a) at every prime. 4.17: the radar theorem, plus (f) at every prime. 4.18 (new section): the radar without WAPI, for scenes with modular prices, and for the star scene with no hypothesis.

**Statuses.** Every filed status is kept: T1, "T1 given …", T2, definitions, and "proved in the collection's Lean development".
- The added statements are T1 and written here.
- 2.5(d) is T1. 4.17(f) and 4.18 are T1 given the sections cited.

**End goal.** The Summary names the end goals the filed "Why it matters" gives:
- ZerosOfEllipticLFunctions;
- RankAndOrderOfVanishing;
- TateShafarevichFiniteness.

It names the chain through ActivationOfProjectedProductsPartII (which states the inequality) and ActivationOfProjectedProductsPartV (which proves it).

## Suppliers, their state, and citation forms

| Supplier | State | Ids cited | Form on Needs/Dependencies |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets | open PR, ORDER 62 | §§1.1–1.5, 2.1 | signed |
| PressureLawsAndTaggedPacketsPartII | open PR, ORDER 535 | §§1.1–1.5, 1.13, 2.7, 2.9, 3.10, 3.11 | signed |
| PressureLawsAndTaggedPacketsPartIII | open PR, ORDER 536 | §§1.1, 1.2, 1.3, 2.4, 4.9 | signed |
| PressureLawsAndTaggedPacketsPartIV | open PR, ORDER 537 | §5.10 | signed |
| ArithmeticTensorProductFormulaPartII | open PR, ORDER 534 | §1.4 | signed |
| ArithmeticTensorProductFormulaPartX | open PR, ORDER 566 | §§2.5, 3.3, 4.2 | signed |
| PressureLawsAndTaggedPacketsPartV | accepted board design, ORDER 567, no PR | 2.3 | bare (`PressureLawsAndTaggedPacketsPartV 2.3`) |
| ActivationOfProjectedProductsPartII | board design (fork branch chris-x23/DESIGN-…PartII, commit 4f9344d); not in ORDER, no PR | 4.14 | bare |
| ActivationOfProjectedProductsPartIII | board design (fork branch chris-x23/DESIGN-…PartIII, commit 9af9318); not in ORDER, no PR | 3.15, 3.16 | bare |

- **Prose citations keep the sign.** That includes the citations of the three board-only suppliers.
- **Why the bare form.** The section check cannot read the three board-only suppliers in signed form. Probe 2 below shows this.
- **Ids of the two sibling designs.** They are those of the designs I read:
  - ActivationOfProjectedProductsPartII uses minor id = the family's § (4.14 = §14). Its 4.14(e) has knots and `tangent(c, z) = 2cz − c²`.
  - ActivationOfProjectedProductsPartIII uses the same scheme: 3.15 = §15 (cages and Hydro), 3.16 = §16 (the hydro theorem).
  - Its Conventions define R(S, L). 3.15 uses it, so the README cites 3.15 for it.

**Merge order.**
- The depcheck places this roadmap after PressureLawsAndTaggedPacketsPartV, ORDER line 567.
- It cannot see ActivationOfProjectedProductsPartII or ActivationOfProjectedProductsPartIII: neither is in ORDER or in a PR.
- The intake must place this roadmap after both, once their designs are accepted.
- When they get PRs, the bare citations should be signed again: `ActivationOfProjectedProductsPartII §4.14` and `ActivationOfProjectedProductsPartIII §§3.15 and 3.16`.

**Citations followed to where the board placed the text.**
- Filed "ArithmeticTensorProductFormulaPartX §5 (modular prices)":
  - ATPF X's numbering table maps its §5 to 2.4–2.5.
  - Its 2.5 recalls the definition, which PressureLawsAndTaggedPacketsPartII §1.13(e) owns.
  - 2.8 cites both.
- Filed "ATPF X §12(a)" is ATPF X §4.2. For any nonempty set of axes the README cites §4.2(a′).
- Filed "PL §1(b)" for actions is cited as PressureLawsAndTaggedPackets §1.3, which holds the laws, and PressureLawsAndTaggedPacketsPartV 2.3(b), which owns the action notion (triage G4).
- Filed "PL III §§2(a), 2(b), 3, 4(b)–(c), 9(d)" are PressureLawsAndTaggedPacketsPartIII §§1.2(a), 1.2(b), 1.3, 2.4(b)–(c) and 4.9(d), by its numbering table.
- Filed "PL IV §10" is §5.10.
- Filed "PL II §§1–5, 7, 9–11" are §§1.1–1.5, 2.7, 2.9, 3.10–3.11.
- Filed "ATPF II §1(c), (d)" is ATPF II §1.4(c), (d).

## Notions moved down from later roadmaps

None. ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIII are not later in the merge order; they are not in it yet. Each has a design of its own on the board, and the family's direction II → III → IV is the one their designs and this one take. Their objects are cited, not restated, following the precedent of the PressureLawsAndTaggedPackets parts (Part III cited Part II bare while Part II was a board design).

ActivationOfProjectedProductsPartII's design names this roadmap only in prose (its 4.15 route and its Conventions), and so does ActivationOfProjectedProductsPartIII's (Downstream consumers, 3.17). Neither puts it on a *Needs:* line, so the family has no cycle.

## Proposed Part IIs

None needed.

4.17(f) proves the radar at every prime. The filed text, and ActivationOfProjectedProductsPartII's design, keep the activation inequality at the prime 2. A general-prime activation inequality would extend ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartV, not this roadmap.

## Gaps

None. `plan.json` has `"gaps": []`.

## Ownership against open pull requests

I checked by object with `roadmaps grep` on main and on the 479 open heads. Searches: beacon, radar, `halo(`, lex-positive/lexicographically positive, bank inequality/is a bank, local world, evaluation algebra, hydro engine, stencil.

- *beacon*:
  - ArithmeticTensorProductFormulaPartV (#8409) has η-beacons of palettes (its 7.1), another object; the Conventions now name it among the homonyms.
  - PressureLawsAndTaggedPacketsPartXII names a library file Beacon.lean, another object.
- *lex-positive*: one hit on main, "complex-positive" in TaubesGromov, a false match of the pattern.
- *local world*, *evaluation algebra*: homonyms in other subjects (#4629, main), and PressureLawsAndTaggedPacketsPartIII. That roadmap's Downstream consumers say "ActivationOfProjectedProductsPartIV is to state the local worlds" and its Scope says they are not stated there. So 2.5 is their owner.
- *radar*, *halo*, *bank inequality*, *hydro engine*: no match.
- The board's sibling designs:
  - ActivationOfProjectedProductsPartII owns problems, groupings, fleets and tangents (cited).
  - ActivationOfProjectedProductsPartIII owns cages, Hydro and the hydro theorem (cited).

No declaration of a `Suggested.lean` is named. There is no Lean file at the design stage, and the README backticks no name of its own.

## Adversarial pass

The values were computed by hand or in pure Python (scratch). "Library" means checked against the OAI26lib text fetched at 25d68c0. Witness lines are lines of the worker's extraction, the file's line + 4.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) validity of Full, Ask | I empty; α = {1, 2} with f_i held at core 0 | I = ∅: Full = Ask = ∅, Valid unchanged; leaves of song_j are the f_i, held at 0 | holds | none |
| 1.1(d) bank class, empty fleet | F with no chunk | credit = 0, Ask = ∅; the inequality reads cost(c, ts + Full) ≤ cost(c, ts) + cap(L), the price that add_test with slack (d, 0) charges, as realizable profiles are ≤ max\|f\| ≤ 1 | consistent | Check kept, sentence added |
| 1.1 Check: slots force inputs | a fleet with one slot | Wet asks R(s) > 0 (AX/Shape.lean, Wet.rate), so mass(D(s)) > R(s) > 0, and a point of the closure lies in some U(i) | holds | none |
| Wet and payoff witness | chunk (1, 1, 1), q = 0.01 | R(y) = 25: 1 ≤ 4·0.01·25 = 1, Wet holds, payoff 0.8, credit 1.6 at h = 2; R(y) = 24: 0.96 < 1, Wet fails | holds | Check added |
| kept is ordered | chunk (1, 1, 1) | kept(j; x, y) holds, kept(j; y, x) fails (AX/Weave/Stencil.lean, Fleet.kept) | holds | Check added |
| 1.2(a)(i) renaming | I = {1, 2}, φ constant | full relation: (x₁ + x₂)² = y²; equality relation fails the iff, and x = (1, 1) gives 2 against 4 | the hypothesis is needed | Check added |
| 1.2(a)(iv) chords in an ultrametric ring | ℂ_2: x = (1), y = (3); x = (9/4), y = (1/4) | −8 has val 3·log 2 ≥ log 2; second pair: val(x − y) = val(2) ≥ log 2, but x² − y² = 5 has norm 1 | the hypotheses val ≥ 0 are needed | Check added |
| 1.2(b) vanishing | U or V empty; point action; L′ a cell | empty: x or y = 0; point action: windows miss 0, so e_U x = x forces x = 0 (vacuous); L′'s first cut has constant −(a_U + a_V) ≠ 0 and the second is allowed since 0 ∉ L′ | holds | route written in full |
| 1.3(a)–(b) glasses | trivial glass; pieces of hyperplane cuts | U itself is a glass; it meets (b) only if U ⊆ B(p, ε); hyperplanes are Λ-null (density, PressureLawsAndTaggedPacketsPartIV §5.10(c)) | holds | Check added |
| 1.3(d) focus | d = 1, δ = 0.3, gap 1 | a_σ + a_τ − b_ζ = m_σ + m_τ − n_ζ, the shifts 2(d − B) cancelling; three errors δ/3 give ≥ d − δ | holds | Check added |
| 2.4(a) commands | the empty command | Reach(b, β, true) ⟺ cost(b) ≤ β; the forward direction is Keeps with w = 0 | holds | Check added |
| 2.4(c) midpoint | cost(b) = −∞ | the convex law asks real values (PressureLawsAndTaggedPacketsPartII §1.5), so nothing follows; with cost(b) > −∞ the costs of b + p and b + q are real | hypothesis needed | Check added |
| 2.5 value of a word | α = {1, 2}, no record at core(x) | held maps are the constants; retractions are the constant maps onto 1 or onto 2; leaf (1, 0) gets val(1) or 0 (RC/Virtual/Value.lean, selector, pick, leaf_eq) | depends on r for unheld leaves | r made a parameter; clause (d) and Check added (triage G5) |
| 2.5 A_W(x) | 𝔽 = ℝ (\|2\| > 1) | ultrametric and ‖2a‖ = 2‖a‖ ≤ ‖a‖ force a = 0, so A_W(x) = 0 there; the statement stays true | holds | none |
| 2.5 completion | RC/Virtual/Evaluation.lean | A is a SeparationQuotient, and RC/Virtual/Completion.lean is a separate construction | "except completeness" is right | Check added |
| 2.5(b) dial charge | the library's Reach.buy | needs a window U, val(x(u)) ≥ 0 and a ≥ 0 (AX/Chorus/Dial.lean lines 103–117) | as filed | route cites Yard/Fence, not the cages of ActivationOfProjectedProductsPartIII §3.15(b) |
| 2.6 Sound | glass identity | Σ_σ tone_σ = e_(D(s))(sw_s), so the clause ⟺ e_(D(s)) fixes sw_s | holds | Check added |
| 2.7(e), (d) tickets | d(L) = 1, h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | (kept, 6, 1, 2.375) and (kept, 2, 1, 1.875) average to (kept, 4, 1, 2.125) = (kept, (10 + 6)/4, 1, 2 + 1/4 − 1/8) | holds | Check added; a first attempt with a_σ = 1 < h = 4 broke a_σ ≥ d(L) ≥ h_k and was replaced |
| 2.7(f) limit δ → 0 | payoff linear in h | p + 4·payoff(h/4) = p + payoff(h) = p + credit | holds | none |
| 2.8(a) pool bank | constant engines | +∞ satisfies blank and earn (∞ + x = ∞) but is in no pool; 0 would force C_v = 0, against pair (log 2 on two labels) | hypotheses needed | Check added |
| 2.8(b), (c) | scene of linear functionals (two step values) | no representatives, so no formula (PressureLawsAndTaggedPacketsPartII §2.6, Checks); (c) vacuous, (b) not applicable | consistent | Check added |
| 3.9 tints | (1e−6, 1e−6, 1e−12, 0); (…, 2e−12, 0); (…, 2e−12, 1) | δ ≤ q·h = 1e−12: good, not good, good (w > 0) | holds | Check added |
| 3.9 empty prism | no facets | c·h ≤ 0, so c ≤ 0 | holds | filed Check kept |
| 3.10(a) | {p_∗ > 0} | a cut with constant 0 of Mom ∋ 0 is excluded; Λ({p_∗ > 0}) = ∞ | holds | Check added |
| 3.10(b) boxes | ι = ∅, box [1, 2] | Λ((1, 2)) = 1 − 1/2 = 1/2, κ = c_0 = 1, dens(2) = 1/4, (1 − q)/4 < 1/2 | holds | Check added |
| 3.11(a) bins | q = h = 10⁻⁶ | n = 692800; n·h = 0.6928 ≥ 0.692731; c_0 = 1.000032 ≥ 1 + 32q; c_(n−1) = 1.999506 ≤ 1.999968; c_1 − c_0 = 1.000133e−6 > 1.000052e−6 | holds | Check added |
| 3.11(a), symbolic | general q ≤ 10⁻⁶ | 2/(1 + 32q) ≤ 2 − 32q ⟺ q ≤ 1/32; (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; (2 − 32q)(1 + 2q) = 2 − 28q − 64q² < 2 − 10q; step/(1 + step) > (1 + 20q)h ⟺ 80q > (1 + 20q)(1 + 100q)h | holds | none |
| 3.11(b) rigidity | i ≠ k | (c_i + c_k)(1 + 20q)h < 2\|c_i − c_k\| < 2qh + (c_i + c_k)h, so c_i + c_k < 1/10, impossible as c ≥ 1 | holds | none |
| 3.11(d) selection | w = 0 against w > 0 | at w = 0 the X-term 2c_i·χ(p) is linear in c_i (no tangent selection), so (b) is needed; at w > 0, 2\|x − c_j\| ≤ c_j·h < c_j(1 + 20q)h < \|c_j − c_k\| | holds | Check added |
| 3.12(a)/(c) | K = {(0,0,1), (1,−5,0), (0,1,−3)}; non-closed K | f = (21, 4, 1) gives 1, 1, 1; {(0,1,0)} ∪ {(1/m, −1, 0)} forces β ≥ 1 and −β ≥ 1 | compactness needed | Checks added; (c) in ℝⁿ added (G6(a)) |
| 3.13(b)/(d) credit | one facet, q = h = 10⁻⁶ | credit/b = 692784.76·φ ≥ c ≤ 692454.03·φ, ratio 1.000478; (1 − 2q)(1 − 20q)(1 − 600q) = 0.999378 ≥ 1 − 622q ≥ 1 − 1000q; thresholds c_i(1 − 2q)b ≤ 2b | holds at every b > 0 | Check added; (c), (d) at every beat added (G6(b)) |
| 4.14(a) halos | ι = ∅, d = 0.1 | halo = {p_∗ > −d}; p_∗ = −0.05 gives dab = 0.346574 < log 2; p_∗ = −0.2 gives dab = 1.386294 > log 2 | holds | Check added |
| 4.14(b) moments | ι = ∅, band (1, 2); ι a point, K = [−1, 1] | log 2 (= PressureLawsAndTaggedPackets §1.2); log 2/√2 = 0.490129 | holds | Check added |
| 4.14(d) capture | d < qδ, p_∗ + p′_∗ ∈ (1 + 10q, 2 − 10q) | s(1 + q) ≤ 2 − 8q − 8q² + 2q³ ≤ 2; s(1 − q) > 1 + 9q − 10q² ≥ 1 + q; so p′_∗ ∈ (δ, 2δ) and p_∗ ∈ (1, 2) | holds | none |
| 4.15 literal bit | p = 2, band (1, 2) | d ≤ log 2/2 = 0.346574; the radar uses d = log 2/4, d·b_b = log 2/2 (AX/Hoist/Bool.lean takes every prime) | holds | Checks added |
| 4.16 cabin | one entry joining (i, k), sea empty | air_j = wire_i·wire_k; In at core(2·beat) and core(2·beat/δ) | holds | Check added |
| 4.16(a), 4.17(f) constants | p = 2 filed; p = 3, b = log 3/18; the manuscript's s | p = 2: 2b = dep·minima, dep·2·minima = log 2/2 ≤ log 2. p = 3: 9b = log 3/2 = 0.549306 ≤ 1.098612, 2b = 0.122068 ≤ log 3. s = log p/(2p²) is log 2/8 = beat at p = 2 | holds | general prime added (G6(c)) |
| 4.17(f) chord identity at p | p = 3 with bits mod 2 | chord − air − echo ∈ 2ℤ has norm 1 in ℂ_3, so no bound; mod p it lies in pℤ, norm ≤ 1/p | reduction mod p needed | cabins at p read modulo p; Check added |
| 4.17 each step at p | (b), (c), (d), (e), the limit | dab_p gives val ≥ log p; h_k ≤ 2b ≤ log p; 4.15(c) on ratio-p bands needs dep·p·minima ≤ log p; add_test slack −2b + dep·q₁ ≥ 0 needs dep·minima ≥ 2b; Ready gives capture into area ⊆ area_p; ell(band_p) = log p; d ≤ 1/4 keeps halos in {q₁ > −1/4} | every step carries | 4.17(f) stated, T1 given the cited sections |
| 4.17 toll | one X-wire, colour mass m | depth = log 2/4 = 0.173287; contribution (log 2)²·m/4 = 0.120113·m | holds | Check added |
| 4.18 | the star scene | WAPI by PressureLawsAndTaggedPacketsPartIII §4.9(d); modular prices by ArithmeticTensorProductFormulaPartX §4.2(a′) | both deep terms discharged | section added (triage G7) |

**Context checks.**
- 2.7(f) carries E(c, empty) > −∞ and real endpoints.
- 2.8(a) needs c valid, hence good (stages need good configurations).
- 4.17 asks d ≤ 1/4 for the localisation of 1.2(b), with Z(j) ⊆ {q₁ > 1}.

**Generality.**
- 2.4 and 2.7 hold over every normed field (earn_literal takes `NormedField`).
- 1.2(a)(iv) holds in any ultrametric normed ring.
- 1.2(b) holds for any action over a commutative ring (AX/Weave/Miss.lean takes an Action).
- 4.15 holds at every prime (AX/Hoist/Bool.lean).

**Duplication by object.**
- Mathlib has none of these objects.
- Every Mathlib tool named was found at the pin, with its file:
  - `geometric_hahn_banach_open`, `lebesgue_number_lemma_of_metric`, `IsCompact.uniformContinuousOn_of_continuous`;
  - `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Convex.addHaar_frontier`, `Real.add_one_le_exp`;
  - `IsCompact.exists_isMinOn`, `isCompact_iff_ultrafilter_le_nhds`, `InnerProductSpace.toDual`, `Convex.add`;
  - `IsOpen.add_left` (to_additive of IsOpen.mul_left), `SeparationQuotient`, `IsUltrametricDist`, `PadicComplex`;
  - `EuclideanSpace`, `ZMod`, `EReal`, `Ultrafilter`, `MvPolynomial`, `Nat.floor`.
- The brief gives no Lean command, so these were checked by grep at the pin.

## Sources

- **OAI26TSF (cached).** Locators checked in the extraction against the running heads:
  - Proposition 8.43 at line 10117, p. 203;
  - Definition 8.44 at line 10134 and Theorem 8.45 at line 10139, p. 204;
  - Theorem 8.45 states the standalone test modulo p with bands of ratio p, lines 10141–10147;
  - §8.6 at line 10189, p. 205;
  - §8.6.2 at line 10306, p. 207, with s = log(p)/(2p²) at line 10308;
  - Definition 8.61 at line 11061 and Assumption 8.62 at line 11094, p. 222.
- **OAI26lib.** I fetched every file named in the locators through the sources service, at commit 25d68c0, into scratch manifests under the OAI26lib key. The package manifest's version note says so. The files:
  - 50 Apex files;
  - RC/Virtual: Names, Acquire, Implement, Evaluation, Yard, Fence, Band, Project, Execute, Multiply, Value, Probe, Quote, Pull, Block, Pool, Arena, Completion;
  - RC/Spectrum: Test, Arena;
  - Apex/Shape.lean.
- **Declarations read:**
  - Stencil, Desk, Scores, Good, Fits, credit, cap (Stencil.lean 26–96);
  - Sheet.full, ask, song (Book.lean 54–109);
  - Bank (API.lean 24);
  - Chunk, Wet, payoff, Fleet (Shape.lean 17–83);
  - Theater, Keeps, Reach, Cmd, Trio, Reach.mid (Base.lean 27–179);
  - Row, Aux, key, name (Names.lean 28–70);
  - World, Ok, Bound, Tap (Acquire.lean 31–209);
  - selector, pick, value, value_leaf (Value.lean 49–89);
  - Guarded, Dial, Dial.trio, Reach.buy (Dial.lean 26–117);
  - endpoint, Amplifies, lift (Lift.lean 30–115);
  - Tint, GoodX/Y/Z, Facet.Good, fuel (API.lean 24–103);
  - Bins (17–141);
  - Beacon, Good, beat, minima (Beacon.lean 23–77);
  - tip, halo, dab, halo_iff (Halo.lean 30–88);
  - Coast, joins, Ready (Routing.lean 67–85);
  - depth, band, area, desk, fits (Station.lean 34–88);
  - Cabin, air, In, Out, Shield, Back (Surface.lean 32–115);
  - toll, Radar (API.lean 33–43);
  - radar (Rate.lean 103);
  - lit, Lit, Beam, beam (Bool.lean 25–60).
- **Classical facts** (Hahn–Banach, Lebesgue number, Heine–Cantor, dominated convergence, null frontiers of convex sets) are cited to Mathlib declarations at the pin. No other book or paper is cited.
- **Statements new with the collection.** The two entries of References are the manuscript and its formal library, one source collection. I take these to originate there: the bank class and every statement of Layers 1–4 about stencils, desks, lenses, local worlds, dials, rigs, tickets, prisms, bins, beacons, halos, cabins and the radar. The general clauses 2.5(d), 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f) and 4.18 are written here.
- **Unreadable sources.** None. I wrote no `needs-references.toml`.

## Dependency check (final README)

```
candidate: ActivationOfProjectedProductsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 497 edges, 0 problem(s)
```

## Section check (final README)

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Probes on scratch copies.**
- Probe 1 added a bogus `PressureLawsAndTaggedPacketsPartIII §9.99` to a *Needs:* line. The check gave `UNRESOLVED: … PressureLawsAndTaggedPacketsPartIII §9.99: not in the README` (1 finding), so the signed citations are read.
- Probe 2 signed the citations of the three board-only suppliers. The check gave 13 findings `… : no roadmap has that name`, for ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartIII §§3.15 and 3.16, and PressureLawsAndTaggedPacketsPartV §2.3. The bare form is the one the check accepts.
- An earlier run showed a trap: a prose phrase "PressureLawsAndTaggedPacketsPartIII §1.3, step 7" made the check skip that supplier (the word after the comma reads as a locator), although the run still reported 0 findings. I reworded the phrase, and PressureLawsAndTaggedPacketsPartIII is now read (#8415 at bc161b8).

**`roadmaps resolve`** lists only the three expected board-only names, PressureLawsAndTaggedPacketsPartV §2.3 and the two sibling parts. It reports no Lean name found nowhere.

**Worker scans.** Process residue, private paths, LaTeX, PR numbers and long fences all return []. The never-cite list (`dropped-names.txt`, 13 names) has no match.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Statement, Scope, Notation, Owned elsewhere, status words | Summary; Conventions (numbering, family, notation, status words, homonyms); Scope and ownership | reworded. "pool" moves from the list of own words to PressureLawsAndTaggedPacketsPartIII §1.3 (triage G8). The filed "PL §1(b)" for actions is followed to PressureLawsAndTaggedPacketsPartV 2.3(b), and the laws to PressureLawsAndTaggedPackets §1.3 |
| §1 Stencils, desks, Full and Ask, the bank class | 1.1 | reworded; the Check is the same; the manuscript comparison is kept as a locator note |
| §2 Chords and products that miss a window | 1.2 | reworded; (iii) cites emit of ActivationOfProjectedProductsPartIII §3.15; (b) cites the action of PressureLawsAndTaggedPacketsPartV 2.3(b) |
| §3 Glass and lenses | 1.3 | reworded |
| §4 Stages, reaches and the midpoint step | 2.4 | reworded; R(S, 𝔽) cited from ActivationOfProjectedProductsPartIII §3.15 |
| §5 Dials and amplification | 2.5 | reworded; the retraction r is a parameter of the value of a word, with the added clause (d) (triage G5); the endpoint cites the quotes of PressureLawsAndTaggedPacketsPartIII §1.3 |
| §6 Reels, tunes and rigs | 2.6 | reworded |
| §7 Tickets and the bank inequality at one engine | 2.7 | reworded; status as filed (T1 given 2.4–2.6; (f) proved in the collection's Lean development) |
| §8 Banks from scenes | 2.8 | (a) reworded, the pool cited from PressureLawsAndTaggedPacketsPartIII §1.3, not restated (cited: PressureLawsAndTaggedPacketsPartIII §1.3 for the definition of a pool, which is the filed one); (b) same, its hypothesis "ATPF X §5" followed to ArithmeticTensorProductFormulaPartX §2.5, where that roadmap's numbering puts its §5, recalling PressureLawsAndTaggedPacketsPartII §1.13(e); the deep-term sentence cites ATPF X §4.2 for the filed "§12(a)" |
| §9 Tints, spots, facets, prisms and light | 3.9 | reworded; the Check is the same |
| §10 Momentum cells and boxes | 3.10 | reworded |
| §11 Bins and zones | 3.11 | reworded |
| §12 Lexicographic scores | 3.12 | same, plus (c) and (d) |
| §13 Beacons and the shine theorem | 3.13 | reworded, plus (c) and (d) |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | reworded; the interior slopes are carried by the coast (triage G5) |
| §15 Reading a literal bit | 4.15 | reworded |
| §16 Cabins, shields and the radar statement | 4.16 | reworded, plus (a) |
| §17 The radar theorem | 4.17 | reworded; steps (a)–(e) kept with their labels; plus (f) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |
| Known sources | References; sources.toml | reworded; pages, not lines of build/main.tex |

## Beyond the filed text

- **2.5(d).** The value of a word whose leaves c holds does not depend on the retraction, with a non-example Check.
- **2.8(c).** The costs of every formula have bank arenas at every finite place (triage G6(d)).
- **3.12(c), (d).** Lexicographic separation and scores in ℝⁿ (G6(a)).
- **3.13(c), (d).** Beacons and the shine theorem at every beat b > 0 (G6(b)).
- **4.16(a) and 4.17(f).** The radar at every prime (G6(c)). Bits are read modulo p, with the constraints 2b ≤ dep(i)·minima(i) and dep(i)·p·minima(i) ≤ log p. The manuscript's constants meet both.
- **4.18.** The radar without WAPI; for scenes with modular prices; for the star scene with no hypothesis (G7).
- **Checks.** All Checks except the filed ones of 1.1 and 3.9.
- **Conventions.** The valuation witness, the homonym list (with ArithmeticTensorProductFormulaPartV's η-beacons added), the choices, and the "Formal statements" list.
- **Downstream consumers.**
- **Manuscript locators.** Proposition 8.43 with Assumption 8.62, as the counterpart of the activation inequality, cited in Downstream consumers.

## Doubts about the filed text

- **§5, the value at x of a word with a leaf that c does not hold.** It is defined through "the library's chosen map r", and it depends on that choice. In the instance α = {1, 2} with no record at core(x), the leaf (1, 0) has the values val(1) and 0 for the two retractions.
  - The filed definition is carried with r as a parameter.
  - The statements use only held words (every test of a valid pair is held), whose values do not depend on r (2.5(d)).
  - This is a clarification. The filed statements stay as filed.
- **The evaluation algebra.** PressureLawsAndTaggedPacketsPartIII's README (its 1.3, the end of the route of (a)) describes it as "the separation quotient of the bounded signals, completed". The filed §5 says "completeness apart".
  - RC/Virtual/Evaluation.lean defines A as a `SeparationQuotient`.
  - RC/Virtual/Completion.lean is the separate completion that PressureLawsAndTaggedPacketsPartIII's realizability uses.
  - The README reads Evaluation.lean, as filed. PressureLawsAndTaggedPacketsPartIII reads Completion.lean as well.
- I found no filed statement false and no filed status unsupported by its locator.

## Untrusted text

Nothing I read asked me to run commands, change files, contact services or change how I work. I read the filed text, the triage, the supplier READMEs at their heads, the sibling designs on fork branches, the library files and the manuscript.

A hook refused one command of mine that piped a board file into a Python one-liner. I read the file with ordinary tools instead.
