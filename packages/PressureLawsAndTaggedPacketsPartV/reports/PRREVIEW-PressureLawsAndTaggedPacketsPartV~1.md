# Review of PressureLawsAndTaggedPacketsPartV (pull request #8425 at 89e6608)
**Verdict:** accepted

**Summary.** Accepted: there are no findings, so this folder is ready for a human's final approval.

The mathematics held up on every sampled section and on the three headline theorems: the deck Ruzsa inequality and its joint-deck form, the germ stage, and the gate step from its premises. The supplier addition to EntropyAndSourceCoding also holds; it adds Ruzsa's entropy inequality with a homomorphism and the submodularity of products of independent labels. Every numeric Check recomputes correctly.

There are three small corrections and one format note, none blocking:
- this pull request and another both add a section 1.4 to EntropyAndSourceCoding;
- the README cites labels (i) and (ii) that the added section does not carry;
- the description misdescribes the empty `Suggested.lean`.

Nothing is left for a human to decide.

## C01 — This pull request and the one adding EntropyProfilesAndGaussianModels both add a section 1.4 to Layer 1 of EntropyAndSourceCoding

The second to merge renumbers its addition and its citations.

- This pull request's section 1.4 is "Entropy of products of independent labels in groups".
- Pull request #7099, at e54258b, adds "1.4 The equality case of relabelling".

If this pull request merges second, its section becomes 1.5. The citations of EntropyAndSourceCoding §1.4 in this README then change with it: lines 118, 122, 460, 466 and 515.

## C02 — The README cites "statements (i) and (ii)" of EntropyAndSourceCoding §1.4, but the added section has no such labels

A reader who looks for (i) in the supplier finds two unlabelled bullets. That section's own route and Checks call them "the first statement" and "the second statement". The labels appear in two places:
- the Comparison paragraph of 1.2 (line 122);
- the contract under From TauCetiRoadmap.EntropyAndSourceCoding (line 515).

Either write "the first and second statements of EntropyAndSourceCoding §1.4" in those two places, or label the two bullets (i) and (ii) in the addition.

## C03 — The description says the Lean "states only real-bodied definitions and theorems", but `Suggested.lean` declares nothing

Its module docstring explains why: none of the three headline theorems is statable at the pins, because neither library has flows, scenes, tripods data, stages or setups. A reader of the description would expect signatures.

A sentence that would be right: "`Suggested.lean` states no declaration: none of the three headline theorems is statable at the pins, and its docstring names the carriers each one lacks."

## N01 — The new section 1.4 of EntropyAndSourceCoding cites Tao's paper inline and uses `ProbabilityTheory.IndepFun`, but neither appears in that roadmap's own lists

The supplier's References has no entry for the paper, and its From Mathlib contracts do not list `ProbabilityTheory.IndepFun`. The rules for additions allow one line in each list.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 decks, sums, prod | x over ℤ with support {0, 1} | support(x + flip x) = {−1, 0, 1} ≠ {0}; prod(x, x) has 4 points, the diagonal 2 | Checks true; monoid, not group | none |
| 1.1 second generator | point(a) against mk(c, s, const a) | dropping c from the empty context identifies them; reindexing keeps the number of desks | Check true | none |
| 1.2(b) boundary laws | FullAt(x, d), r = d; StartsGE with probe reads | (r − d)·ent = 0, equal to the StartsGE zero law; probes are determined by reveals(s) (Part I §1.6 Can) | consistent | none |
| 1.2(e) Ruzsa, headline | x = 0; φ = 0, b = 0; X, Z, W iid uniform on ℤ/3 | x = 0 gives subadditivity; φ = 0 gives ent x ≤ ent(x + z); uniform case: 2 log 3 on both sides | true; matches library `ruzsa_map` | none |
| 1.2(g) joint deck | A = B a fair bit in ℤ/2, C an independent fair bit, φ = id | LHS H(C) + H(A + B) = log 2; RHS H(C + A) + H(B − C) = 2 log 2 | true; equals OAI26RHE p. 216 inequality at φ = id | none |
| 1.2(g) route | σ(s, t) = (s, t − φs) on (X + U, φU + V) | image (X + U, V − φX); map additive, so coordinates are x + map(p, pr₁) and map(p, pr₂) + flip(map(x, φ)) | correct | none |
| 1.2(f) defect, excess | point(a); x over ℤ/2 | δ(point a) = 0, excess ent(point(2a, 0)) − ent(point(a, a)) = 0; diagonal sum would give −ent x | true; bounds (ent + δ) + (ent + 2δ) − 2ent = 3δ | none |
| 2.3(f) basic facts | point action, c = 0 and c ≠ 0 | cut_n(c) + cut_{−n}(−c) = id for c ≠ 0; at c = 0 the sum is 0 | true | none |
| 2.3 tilt flip | l = (i, r, s), t ≠ 0 | site tilt_{−l}(t) = (t, ray(i, s)) = site(−tilt_l(−t)); site(−tilt_l(t)) = (−t, ray(i, s)) | sign correct | none |
| 2.3 point action rate | nonzero x, ceilings (±h, c) | under ceiling (n, c) iff c ≥ 0; Ge(r) needs r ≤ 0, Le(r) needs r ≥ 0 | rate 0 only | none |
| 2.4 rules, headline-adjacent | pair rule at c = 0; batch n = 3, a = 2, b = 0.9 | 2/e = 0.7358 ≤ 1; 3e^−2 = 0.40601 ≤ e^−0.9 = 0.40657; 3 > e | true | none |
| 2.5 germ stage, headline | t = {1, 2} in the point action; principal ultrafilter; same-sign offsets | pieces id, 0, 0, 0; principal misses the upper set of (t₀ ∪ {c}, ε₀); offsets give 2·id | true; library `lens`, `ultra = Ultrafilter.of atTop` | none |
| 2.5 Tot uniqueness | two families g, g′ with equal germs f_j | choice lemma with F_i = row(t_i): g_i = g′_i on all pieces at 𝒰-most i | sums agree | none |
| 3.6(a)(ii) injectivity | ℤ/2 in place of W(A_w) | (ℤ/2)^{n_K} ≠ 0, K ⊗ ℤ/2 = 0; W(A_w) ⊆ (ℤ → A_w) is torsion-free | hypothesis used correctly | none |
| 3.6(a)(v) unit on hue | point (i, r), r > 0 | cut_h(r/2) and cut_{−h}(−r/2) fix s_i(1); their product projects to ∅, so s_i(1) = 0 | true | none |
| 3.6(c) steps, upgrade | library `Step` fields; Part I §2.9 Upgrade | first four clauses identical; the last clause, applied at home stations with the trivial hue and (vii), gives Vanish_z(f) | matches | none |
| 3.7(a) barrier, fees | t = 0, 1, −1, −10 | 0.5, 0.853553, 0.146447, 0.002481 ≤ 0.1; fee(t) + fee(−t) = 1 | true | none |
| 3.7(b) split cost | g = 1, t = 0 | price(e^8) = 8.692994, price(e + e^8) = 8.694000; cost 0.000503 ≤ 0.003648 ≤ e^−1 | true | none |
| 3.7(b) compact cost | T = e^{32g}, g ≥ 1 | fee(−T) ≤ 1/T; #Pad(e^g) ≤ 3e^g; e^−32g(g + 2) ≤ e^−g | true | none |
| 3.7(e) ConsoleSupply | library `Console.supply` hypotheses | the library assumes [Angular P] [Grading P], as the README does; Laws contains both (Part I §2.5) | matches | none |
| 4.8(b) digits | wide mode of ℚ, H = 1, 2; threshold k | D = 3.1490, 5.5975; ratio 6.8283903 at k = 34, 6.8284011 at k = 35 | Check true, k ≥ 35 exact | none |
| 4.8 small Checks | 3/4 and 1/3 in ℚ; Supplies at w = 1; tint on L = 4 | 4·3/4 = 3; 1/3 ∉ ℤ[1/2]; a_b < a_b fails; (1, 1, ϖ, ϖ) | true | none |
| 4.9 gate step, headline | library GateStep, transmission, gates | ∃ C ≥ 1, ∀ F Galois, Tripods S, Laws P → Engines P C; transmission drops Galois | matches (a)–(c) | none |
| 4.9 Engines over ℚ | F = ℚ | only K ≅ ℚ maps into ℚ, and ℚ is not totally complex, so Engines is vacuous | Check true | none |
| EntropyAndSourceCoding §1.4, first | ℤ/2, X = Z a fair bit, W = 0; X, Z, W iid uniform on G | 2 log 2 against log 2 (independence needed); 2 log abs(G) on both sides | true | none |
| EntropyAndSourceCoding §1.4, second | ℤ/2, B = Y; independent fair bits | 2 log 2 against log 2 when B = Y; both sides 2 log 2 when independent | true; route checked via H(X∣V) ≤ H(X∣S) | none |
| EntropyAndSourceCoding §1.4 Lean | elaborated; also against the other open revision's header | no error, sorry warnings only; finite values of Z, W, B follow from s₁, s₂, t₁ | elaborates, true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, head 4300cfd | yes: flows, contexts, Q, ent_c | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes: reads, tests, ≤, Can; Q, reveals; flow laws | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head 80c867c | yes: bounded, shifted, additive tests; (a)–(f) incl. growth bound (d), triangular law (e) | |
| 2.3 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes: scenes, frames, cells; cut, intersection, unit, products, tandem laws | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, head 23f50cc | yes: tripods datum on any set J, both clauses | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 and 2.9 | yes | yes: W(A) ⊆ ℤ → A, e^W laws, signal a ring map; forward, Carries; Dom; Vanish; Sound; Upgrade | |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, head 820666f | yes: (d)(ii) finite interpolation, (d)(iii) separation | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes | yes: Grading's desk e = log#α and merge clause; Angular's first clause, flankFee | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 | yes | yes: Scale, Fit, Cube; designs, Good | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, head bc161b8 | yes: layer structures at 2, strictness, Local | |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes | yes: tag rule; Laws as conjunction; Engines over Galois totally complex K | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 | yes | yes: PrismAPI with fine and local fractions; Local | |
| EntropyAndSourceCoding §1.4 (addition) | ProbabilisticAndMetricNumberTheory §§5.1a and 5.2 | yes, main | yes: chain rule; nonnegativity of finite mutual information (inside §5.2) | |

- Locators checked:
  - OAI26RHE: 23, at printed pages 214–282. The page markers equal the printed pages; running heads read on pp. 244–245.
  - Tao10: 2 (Theorem 1.10 (16), p. 5; its proof on pp. 8–9).
  - OAI26lib: 27 files opened at 25d68c0, including `ruzsa_map`, `dpi`, `fusion_excess`, `lens`, `Tripods`, `GateStep`, `ConsoleSupply`, `transmission`, `gates`, `Console.supply`, `Step`, `DigitSupply`, `Rate.untilt`, `matches_split`, `Port.Stable.on_iff` and `Hue.closed`.
- Library declarations: 16 Mathlib and Tau Ceti names elaborated with `#check` at the pins, among them `Filter.Germ.const_inj`, `Ultrafilter.of_le`, `isLocalizedModule_iff_isBaseChange` and `Filter.Germ.algebra` (TauCeti/Order/Filter/Germ.lean). No scene, tripods, deck or flow-law carrier exists at either pin.
- Cross-roadmap citations resolved: the 13 rows above.
  - Prose citations: RankAndOrderOfVanishing §4.1; PressureLawsAndTaggedPackets §§2.11 and 5.8; SaturationAndQuantifierElimination §0.4; MetricUltraproductsOfNormedRings; AlmostPeriodicityAndBohrSets §3.1.
  - Consumer claims of Parts VI, IX and XII.
  - The Part VII, VIII and X board packages, for the routes left to them.
- Automatic checks:
  - The gate passes every check. The dependency check reports 108 roadmaps, 497 edges, 0 problems; the section check reports 0 findings.
  - `Suggested.lean` elaborates with no warning and declares nothing. EntropyAndSourceCoding's `Suggested.lean` elaborates with `sorry` warnings only. Its two added theorems carry every binder in their own signatures, since they follow the namespace's `end`.
- Filed text: 9 sections compared (§§1–9 of board issue 40909, with its end goal); departures: none.
  - The route of 1.2(a)–(b) carries an earlier repair's correction (Part IV §1.1(d) added), which I checked against that clause.
  - The tripods citation follows ArithmeticTensorProductFormulaPartX to its §4.3.
- Beyond the filed text, all checked and true:
  - 1.2(g), at the manuscript's generality;
  - 2.3(f);
  - 3.6(a)(vi);
  - GateStepAll and the composition 4.9(c).

Overlap check: I read PressureLawsAndTaggedPacketsPartVI, PartIX, PartIV and PartXII, and PressureLawsAndTaggedPackets (the open vocabulary list; the other two lists are empty), and also PressureLawsAndTaggedPacketsPartXI. What they share with this roadmap, and its owner:
- stages, ports, games and modes: owned here, and cited by Parts VI and IX;
- the Ruzsa inequality for combine: PartXI §3.8(a) owns that case and PartXII §0.8(a) restates it; the general deck form is owned here;
- flows and their calculus: owned by PressureLawsAndTaggedPackets and Part IV, and cited here.

Downstream use: 4.9(b), the gate step, 6 clauses:
- prism statement → PressureLawsAndTaggedPacketsPartIII §3.7;
- Local → PressureLawsAndTaggedPacketsPartIII §4.10;
- DigitSupply → 4.8(b), with Mathlib `IsGalois` and `NumberField.IsTotallyComplex`;
- Layouts → 4.8(c), with PressureLawsAndTaggedPackets §§2.9 and 2.10;
- F, S and P → Mathlib `IsGalois`, PressureLawsAndTaggedPackets §§1.1 and 1.9, and 2.3(a) with ArithmeticTensorProductFormulaPartX §4.3;
- Laws and Engines → PressureLawsAndTaggedPackets §§2.5 and 2.10.

Not statable at the pins, as the docstring says.

Downstream use: 1.2(e), 5 clauses:
- flow and flow laws → PressureLawsAndTaggedPackets §§1.7 and 1.8;
- decks → 1.1(a);
- ent → 1.2(a);
- map, flip and + → 1.1(c);
- abelian groups and a homomorphism → Mathlib `AddMonoidHom`.

Not statable: there is no flow at the pins.

Downstream use: 2.5(c), 6 clauses:
- action → 2.3(b) and PressureLawsAndTaggedPackets §1.3;
- tripods datum with line apartments → 2.3(a) and Conventions;
- partitions → 2.5(b);
- ultrafilter finer than atTop → Mathlib `Ultrafilter.of` and `Ultrafilter.of_le`;
- germs → Mathlib `Filter.Germ` and Tau Ceti `Filter.Germ.algebra`;
- stage → 2.3(d).

Not statable: there is no scene at the pins.

Source independence: 12 passages compared with 3 sources, none shared beyond forced formulas:
- OAI26RHE: Definitions 3.113–3.115 on pp. 244–245, the aligned-entropy inequality on p. 216, 3.6.1 on p. 242 and 3.6.4 on p. 246;
- OAI26lib: the docstrings of Game, Microscope, Deck, Fee, Zoom and Tripods;
- Tao10: Theorem 1.10.

The largest share of locators is OAI26lib's, about 84 of 101. Contents compared with OAI26lib's folder layout and with OAI26RHE 3.4.26–3.6.16: independent. Only the needs lines fix the order of the layers.

Research link: 4.9(b) is the library's form of the order-raising step of the packet estimates in OAI26RHE 3.6.3–3.6.8 (OpenAI, 2026), which Parts XI and XII carry toward the zeros and ranks of elliptic L-functions. 1.2(e) is the flow analogue of Ruzsa's entropy triangle inequality (Tao, 2010, Theorem 1.10). This rests on the README and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math at 25d68c0 (unrefereed) carries all three headlines (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean `lens`, Sharp/Gates.lean `gates`, each opened). Field: number theory. No cited author (OpenAI; Tao) matches the pull request's author.

## Not verifiable

- The import-closure claims in the comparison with the manuscript, for Sharp/Test/Transmission.lean and Sharp/Realize/Console.lean. Six modules of those closures are not in the sources cache, among them Analytic/RMS.lean, Analytic/Shuffle.lean and Cash.lean, so I could not read their imports. The part of the closures I did read contains no zeta or prime-count file.
- Tao10 in its published form (Combin. Probab. Comput. 19 (2010)). I read arXiv v5, whose numbering the README uses.

## Source issues

- **Misprint** in Tao10 at (12), p. 4: the source names the distance after "Rusza"; it should be "Ruzsa"; affects nothing.
- **Misprint** in Tao10 after Theorem 1.10, p. 5: the source writes "comparision"; it should be "comparison"; affects nothing.

## For the human reviewers

- none
