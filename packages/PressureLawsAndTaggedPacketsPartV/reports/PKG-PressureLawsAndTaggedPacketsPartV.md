# PKG-PressureLawsAndTaggedPacketsPartV

The accepted design (packages/PressureLawsAndTaggedPacketsPartV/design/, accepted with 0 findings by the second design review) is written out as `README.md`, `Suggested.lean`, `metadata.toml`, one supplier addition to EntropyAndSourceCoding (`additions.json`, `additions/entropy-products-independent-labels.md` and `.lean`) and the updated `sources.toml`. Section ids 1.1–1.2, 2.3–2.5, 3.6–3.7 and 4.8–4.9 are kept: Part VI's design and Part IX's open pull request cite them.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Ruzsa inequality for decks: for a flow with the flow laws, decks x, z over an abelian group A, b over an abelian group B, φ : A → B a homomorphism, ent(x) + ent(φ(z) + b) ≤ ent(x + z) + ent(b − φ(x)); hence 0 ≤ δ(x) ≤ ent(x) | 1.2(e), (f), (g) | not statable at the pins: lacks flows, contexts with their costs Q and entropies, tests and the flow laws (PressureLawsAndTaggedPackets §§1.6–1.8), on which decks are built |
| The germ stage: for an action of a scene over a field K on a commutative K-algebra A, a tripods datum with line apartments and partitions, the germs along an ultrafilter finer than the filter of large pairs form a stage into which A embeds | 2.5(c) | not statable at the pins: Mathlib has `Filter.Germ` and `Ultrafilter.of`, but scenes, frames and cells (PressureLawsAndTaggedPackets §1.1), actions (its §1.3 laws), the tripods datum (ArithmeticTensorProductFormulaPartX §4.3) and stages (2.3) are absent; stating them would be a long encoding of the README's definitions |
| The gate step from its premises: the prism statement, Local, DigitSupply and Layouts give C ≥ 1 with Engines(P, C) for every setup with Laws over a Galois F on a scene with a tripods datum on seven axes | 4.9(b) | not statable at the pins: lacks setups, the pressure laws and engines (PressureLawsAndTaggedPackets §§1.9, 2.5, 2.10), designs (its §2.10), the prism statement and layer structures (PressureLawsAndTaggedPacketsPartIII §§3.7, 4.10) |

The design's Summary listed a fourth headline, the budget rules of games (2.4(c)). It is an elementary lemma of the calculus (chain witnesses; Σ e^(−a−c_i) ≤ e^(−a)), not a deep result, and a game needs stages through its watches; the Summary now names it in the description of games, and the docstring of `Suggested.lean` says so. `Suggested.lean` therefore states nothing: a module docstring naming the three headlines and what each lacks, an empty namespace, and one import (`Mathlib.Order.Filter.Germ.Basic`, the carrier the germ-stage headline names; the gate refuses a file with no import line).

## Elaboration

- `Suggested.lean` (`lake env lean`, from the content checkout): exit 0, no messages, 0 `sorry` warnings. No declaration, so the `#check @name` binder comparison has nothing to compare.
- The addition's declarations, appended to a scratch copy of `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` exactly as the worker's `_with_declarations` appends them: 17 `sorry` warnings (the 15 of the file and the 2 new theorems), no other message. `#check @TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair` and `#check @…labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun` were elaborated once in one scratch file: every binder of the unit is present (Ω with its measurable space; groups G, G′ with measurable singletons; φ : G →* G′; a probability measure; measurable labels; `X ⟂ᵢ[μ] (Z, W)`, resp. `B ⟂ᵢ[μ] (Y, X)` and `Y ⟂ᵢ[μ] X`; finite sets containing the values of each label); nothing changed.

## Checks run

Dependency check:

    depcheck: 98 roadmaps, 421 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against c551d3ba3ff9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Control: the same README with `§` before the ids of the three board-only suppliers gives 5 blocking lines (`UNRESOLVED: … PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name`, and the same for ArithmeticTensorProductFormulaPartX §4.3, PressureLawsAndTaggedPacketsPartIII §4.10 twice and §3.7). PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX are accepted designs on the board (merge order 535, 536, 565, before this roadmap at 566) with no roadmap pull request (`roadmaps list`, index of 2026-12-23T16:52Z). So on the `*Needs:*` lines and in the `### Dependencies` paragraphs their ids are written with the roadmap's name and no sign (`PressureLawsAndTaggedPacketsPartIV 1.1`, `ArithmeticTensorProductFormulaPartX 4.3`, `PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPacketsPartIII 4.10`); routes, Conventions, Scope and contracts keep the signs. When those suppliers become roadmap pull requests, the signs go back on (a review raising the unsigned form before then cannot be met without blocking the gate).

Full gate on a scratch clone of the content repository at c551d3b with this folder added and the addition applied to EntropyAndSourceCoding (`gate <clone> PressureLawsAndTaggedPacketsPartV --base c551d3b --supplier-gaps add`): every count 0, `OK` (readme-ids-missing=0, section-needs=0, outside-folder=0, gaps=0, metadata=0). The worker's `additions.package_problems` on the package: 0 problems; `apply_package`: the unit lands after `### 1.3 Fano's inequality`, before `### Examples`, under the id 1.4 it carries (no renumbering).

`roadmaps resolve` on the README lists three leads, all expected: PressureLawsAndTaggedPacketsPartIV §1.1, ArithmeticTensorProductFormulaPartX §4.3 and PressureLawsAndTaggedPacketsPartIII §4.10, found nowhere because those roadmaps are board designs. Each was read at its board design: Part IV 1.1 (definitions of bounded, shifted and additive tests; clauses (o), (a)–(f), the growth bound in (d), the triangular law and its equality case in (e), the calculus of ent in (f)); ATPF Part X 4.3 (the tripods datum on a set J with both clauses); Part III 3.7 (prisms and PrismAPI with fine and local fractions), 3.8 (PrismAPI holds) and 4.10 (layer structures at 2 with strictness, silence, decoding, padding; Local with r ≥ 1).

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (#7656 head) | yes: flows, contexts, Q, ent_c, Dom | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | yes | yes: tests, ≤, exact reads; the flow laws | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV 1.1 | board design | yes: (a)–(f) and the test definitions | unsigned, board-only |
| 2.3 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes | yes: scenes, frames, cells, sites; cut, intersection, unit, products, tandem laws | |
| 2.3 | ArithmeticTensorProductFormulaPartX 4.3 | board design | yes | unsigned, board-only |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 | yes | yes: e^W with the laws over A_inf, signal a ring map; forward; Carries reflexive and transitive; desks Sound at x_v under Probing | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3, 2.4 | yes | yes: flankFee(n) = (1 + n₁/‖n‖)/2 and the flank clause of Angular | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9, 2.10; PressureLawsAndTaggedPacketsPartIII 4.10 | yes; board design | yes: Scale, Fit, Cube; designs, Good; layer structures and Local | |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10; PressureLawsAndTaggedPacketsPartIII 3.7, 4.10 | yes; board design | yes: tag rule; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors; Engines over Galois totally complex K | |
| Conventions | PressureLawsAndTaggedPackets §5.8 | yes | yes: Destruction under WAPI, Laws, Harvest, Rebates; route through §§2.13, 3.8, 5.2, 5.4–5.7 | review note C03 |
| 1.2 (comparison only) | EntropyAndSourceCoding §1.4 | the addition | yes | not on a *Needs:* line: nothing rests on it |

## Review notes applied

- C01 (imports of the gate step's proof): applied. The bullet of "Comparison with the manuscript" now says that through Sharp/Flowering.lean (whose last theorem takes the hypothesis MNP) and MNP.lean, which imports Price/Defs.lean of lean/OAI/NumberTheory/ExtendedRiemannHypothesis, the closure contains that one file of definitions. Checked in the cached library text: MNP.lean imports `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Defs` (OAI26lib, file MNP.lean, line 9 of the worker's extraction); Flowering.lean names MNP in a goal and in the hypotheses of its last theorem (its extraction, lines 23 and 66).
- C02 (Parts XI and XII and the decks): applied differently, by the sources. PressureLawsAndTaggedPacketsPartXI, now an open roadmap pull request, states and proves its own Ruzsa inequality for combine (its §3.8(a)), says that no deck is used, and takes seed gates only through the class SeedGate. The Summary now names Parts XI and XII only as the parts through which the engines reach the packet estimates; the consumer line for Part XI is removed; `## Scope and ownership` says how Part XI §3.8(a) is the case of the first corollary of 1.2(e) for one-desk decks at start 0.
- C03 (the sentence on §5.8): applied: "rests on PressureLawsAndTaggedPackets §5.8, which that roadmap proves, under the world and tag rules, from the pressure laws, harvest and rebates, through its §§2.13, 3.8, 5.2 and 5.4–5.7" (Part I at its pull request head: §5.8 and its route).
- N01 (the plan's `gap:` prerequisites of 1.2c and 1.2e): not applied in the plan, which a package does not edit (its one permitted change concerns an entry already stated elsewhere, and this one is not). The README states that no clause of 1.2 rests on EntropyAndSourceCoding §1.4, and no *Needs:* line names it.

Further corrections:
- Downstream consumers: PressureLawsAndTaggedPacketsPartIX (open pull request) cites 2.3, 2.3(e), 2.4, 2.4(a), 2.4(c), 4.8, 4.8(b) and 4.8(c), and no id of Layer 3 or 4.9; its line now says so (the design had "and 4.9"). The line "PressureLawsAndTaggedPacketsPartIII names 4.9(b)" is removed: Part III is a supplier, earlier in the merge order, not a consumer. Part VI's line adds 4.8, which its design cites.
- 3.7 *Status*: (e) carries the filed status word T2 again ("T2: a named statement, proved in the collection's Lean development …"); the design had dropped the word.
- Summary: the end goal and the chain in the first two sentences; three headlines with their hypotheses; 550 words.

## Supplier addition

`entropy-products-independent-labels` → EntropyAndSourceCoding, "Layer 1: entropy of families of labels", `### 1.4 Entropy of products of independent labels in groups`, with declarations `labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair` and `labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun`.

- Not stated already: EntropyAndSourceCoding on main ends Layer 1 at 1.3 (submodularity, Shearer, Fano); ProbabilisticAndMetricNumberTheory §§5.1a, 5.2 have the chain rule, additivity under independence and mutual information; the pinned Tau Ceti `TauCeti/InformationTheory/LabelEntropy.lean` and `LabelEntropy/Shearer.lean` have label entropy, pairs, independence and submodularity of restrictions, and no inequality for sums or products of labels in a group; Mathlib has the set forms only (`Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`); no roadmap README on main or at an open head has "Ruzsa" beside an entropy except PressureLawsAndTaggedPacketsPartXI (the flow cost, not Shannon entropy).
- The id: 1.4 is the next free id on main; no sentence of the supplier names 1.4. The open pull request that adds EntropyProfilesAndGaussianModels also adds a 1.4 (The equality case of relabelling) to the same layer: the second to merge renumbers its addition and its citations.
- Generality: any groups and a homomorphism, labels with finitely many values; in Lean each label is read into a finite set containing its values, so the Lean statement has the README's generality (finitely many values of Z, W, B and X follow from the membership hypotheses). Mutual independence of B, Y, X is written as B independent of (Y, X) and Y independent of X.
- The package form carries the unit alone. The unit cites Tao's Theorem 1.10 in full (title, arXiv:0906.4387v5, inequality (16), p. 5), the locator this README gives; the supplier's `## References` has no entry for Tao, and the package format has no place for that list line. Its other prose comparison, AlmostPeriodicityAndBohrSets §3.1, is not a need.
- The filed text asked for the addition "after §1.1"; the brief's rule appends at the end of the layer, so it is §1.4.

## Duplication sweep (by object)

Nothing was removed: no definition or theorem of the design is stated by Mathlib, the pinned Tau Ceti or another roadmap.
- Decks and their Ruzsa inequality: PressureLawsAndTaggedPacketsPartXI (open, earlier in the merge order) defines a deck in prose, uses none, and states the Ruzsa inequality for combine (its §3.8(a)), the special case for one-desk decks at start 0. Kept here as the general statement (any decks, a homomorphism, a third deck b); `## Scope and ownership` says how they differ. "Deck" in NoPatchRuleByDiagonalization (terminals) and ArithmeticTensorProductFormulaPartVI (mixers) are other objects.
- Consequences of the flow laws: cited from PressureLawsAndTaggedPacketsPartIV 1.1, not restated.
- Germs and ultrafilters: Mathlib (`Filter.Germ`, `Ultrafilter.of`, `Ultrafilter.eventually_or`, `Filter.Germ.const_inj`), cited. First-order and metric ultraproducts (SaturationAndQuantifierElimination §0.4, MetricUltraproductsOfNormedRings) are compared only. "Germ stage" in Hyperfunctions is another object (Banach germ stages).
- Stages, watches, games, consoles, Digits, DigitSupply, Layouts, GateStep, ConsoleSupply, Transmission: `roadmaps grep` finds them in no other README on main or at an open head.
- Ownership against open pull requests was checked with `roadmaps grep`, `roadmaps show` (PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartXI) and the overlap report (no overlaps, no dropped ids).

Notions moved down from later roadmaps: none. What the README could not support: nothing beyond the three headlines that are not statable in Lean.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, Ruzsa for decks (1.2(e)) | x = 0; Shannon analogue in S₃ | x = 0: ent(φz + b) ≤ ent(z) + ent(b) by subadditivity and monotonicity; z = x, w = flip x gives ent(x) + ent(x + flip x) ≤ 2ent(x + x) | true | hypotheses written as in 1.2(e) |
| Summary, germ stage (2.5(c)) | principal ultrafilter at (t₀, ε₀); equal offsets for l and −l | principal: indices above (t₀ ∪ {c}, ε₀) miss it, c ∉ t₀ not decided; equal offsets give cut_n(ε) + cut_(−n)(ε) = 2·id in the point action | hypotheses needed, true | "every family of partitions" added, as 2.5(c) has it |
| Summary, gate step (4.9(b)) | F = ℚ; GateStepAll vs GateStep | K with a ring map to ℚ is ℚ, not totally complex: Engines vacuous; GateStepAll restricts to Galois F | true | wording |
| Conventions, §5.8 sentence | Part I §5.8 at its head | Needs §§2.1, 2.5–2.7, 2.11, 2.13, 3.8, 5.2, 5.4–5.7; route 2.13, 5.2, 5.5, 5.4, 3.8, 5.6, 5.7 | true | C03 |
| Comparison, import closure | Flowering.lean, MNP.lean | MNP.lean line 9 imports ERH Price.Defs; Flowering names MNP in its goal and last theorem | true | C01 |
| Scope, Part XI §3.8(a) | x := deck(y, Y), z := deck(x, X), w := deck(z, Z) in the corollary of 1.2(e) | ent(Y) + ent(X + Z) ≤ ent(Y + X) + ent(flip Y + Z), and combine(y, −Y, z, Z) = ent(flip(deck(y, Y)) + deck(z, Z)) | true | new paragraph |
| Consumers | Part IX head; Part VI design; Part XI head | Part IX: 2.3 (15), 2.3(e) (1), 2.4 (18), 2.4(a) (1), 2.4(c) (7), 4.8 (16), 4.8(b) (1), 4.8(c) (13), 4.9 (0); Part VI: 2.3(a)–(f), 2.4(a)–(c), 4.8, 4.8(b); Part XI: none | corrected | lines fixed |
| Addition (i) | ℤ/2, X = Z fair bit, W = 0; X, Z, W uniform independent on G; S₃ with φ = id and φ = sign, 6000 random laws with X independent of (Z, W); X uniform on {e, (12)}, Z uniform on S₃, W = Z⁻¹ | dependent: 2 log 2 = 1.386294 vs log 2 = 0.693147 (fails, so independence needed); uniform: 2 log abs(G) both sides; random: max(lhs − rhs) = −0.028740; last: 0.693147 ≤ 3.583519 | true | equality Check added |
| Addition (ii) | ℤ/2, B = Y, Y, X independent fair bits; S₃, φ = id and sign, 6000 random independent laws | dependent: 1.386294 vs 0.693147; random: max(lhs − rhs) = −0.006666; route: claim ⟺ I(S; X) ≤ I(V; X) ⟺ H(X ∣ V) ≤ H(X ∣ S) | true | none |
| Addition, triangle form | (i) with φ = id, (Y, Z⁻¹, X) for (X, Z, W) | H(Y) + H(X·Z⁻¹) ≤ H(Y·Z⁻¹) + H(X·Y⁻¹), Y independent of (Z⁻¹, X) | true | none |
| Addition, Lean context | `#check @` of both | all binders present; measurability of products from finitely many values and singleton classes | true | none |
| 1.1 Checks | x with support {0, 1} over ℤ | support(x + flip x) = {−1, 0, 1}; prod(x, x) 4 points, diagonal 2 | true | none |
| 1.2(f) | excess; δ(prod) | (ent + δ) + (ent + 2δ) − 2 ent = 3δ; ent(prod(x + x, y + y)) − ent(prod(x, y)) = δ(x) + δ(y) | true | none |
| 2.3 point action | c = 1, −1, 0; rate | id, 0, and 0 + 0 ≠ id at c = 0; Ge(r) needs r ≤ 0, Le(r) needs r ≥ 0 | true | none |
| 2.3(f)(iv) tilt flip | t ≠ 0 | site(tilt_(−l)(t)) = (t, ray(i, s)) = site(−tilt_l(−t)); site(−tilt_l(t)) = (−t, ray(i, s)) | true | none |
| 2.4(c) | c = 0; n = 3, a = 2, b = 0.9 | 2/e = 0.735759 ≤ 1; e^1.1 = 3.004166 ≥ 3 > e; 3e^(−2) = 0.406006 ≤ e^(−0.9) = 0.406570 | true | none |
| 2.5(b) | t = {1, 2} in the point action | pieces id, 0, 0, 0, sum id | true | none |
| 3.6(a)(ii) | ℤ/2 in place of W(A_w) | (ℤ/2)^(n_K) ≠ 0 maps to K ⊗ ℤ/2 = 0: not injective; W(A_w) torsion-free over ℂ_p | true | none |
| 3.6(a)(iv) | forward world, d > 0 | cut_h(−d) kills ε(signal δ_a); cut_(−h)(d) = id − cut_h(−d) fixes it; in Ge(0) | true | none |
| 3.7(a), (b) | t = 0, ±1, −10; g = 1 | fee 0.5, 0.853553, 0.146447, 0.002481 ≤ 0.1; fee(t) + fee(−t) = 1; #Pad(e) = 5; e^32 = 7.896·10^13; 3e^(−32) ≤ e^(−1) | true | none |
| 3.7(d) | N = ∅; N ≠ ∅ | cost 0 by Step(x, x, id, 0); 0.9·#N·c < #N·c | true | none |
| 3.7(e) status | filed text | filed T2 | carried | "T2" restored |
| 4.8 binary digits | H = 1, 2 | κ₀ = 1.227947, D = 3.149042; κ₀ = 1.838200, D = 5.597494 | true | none |
| 4.8 admissibility, Supplies, tint | 3/4, 1/3; w = 1; L = 4, m = 4, 2 | 4·(3/4) = 3 (focus only), 1/3 neither; b not inside b; (1, 1, 1, 1), (1, 1, ϖ, ϖ) | true | none |

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| Scope, the analytic input, the statuses, owned elsewhere, notation | Summary, Conventions, Scope and ownership | reworded; citations follow the filed ones to the ids the suppliers have now (Part I §§1–5, 8, 9, 16 → README ids 1.1–1.9, 2.1–2.5, 2.9–2.11, 5.8; Part III §§7, 8, 10 → 3.7, 3.8, 4.10; Part IV §1 → 1.1; ArithmeticTensorProductFormulaPartX §12(b) → 4.3; RankAndOrderOfVanishing §5 → §4.1) |
| §1 | 1.1 | same, (a)–(c) |
| §2 | 1.2 | same, (a)–(f); (g) added beside (e), which follows from it |
| §2, the addition to EntropyAndSourceCoding | EntropyAndSourceCoding §1.4 (the supplier addition) | moved: at the end of Layer 1 as 1.4, not after §1.1; (i), the triangle form, the additive form, (ii), route and both Checks same |
| §3 | 2.3 | same, (a)–(e), on any set J of axes (seven from Layer 3 on); (f) added |
| §4 | 2.4 | same |
| §5 | 2.5 | same; the partition stated as the standard one |
| §6(a) claims: still functions form a K-subalgebra; frozen iff still; trivial-hue criterion | not in this roadmap | NOT CARRIED: absent from the accepted design, which leaves them to PressureLawsAndTaggedPacketsPartX (the triage of that part takes them as its §1(d)) |
| §6 otherwise | 3.6 | same; the tuner given by a formula, with existence and uniqueness |
| §6(c), under Probing a step is an upgrade | not in this roadmap | NOT CARRIED: absent from the accepted design (left to PressureLawsAndTaggedPacketsPartX) |
| §7(a), a barrier gives the slope at every station; §7(b) split and ground moves | not in this roadmap | NOT CARRIED: absent from the accepted design (left to PressureLawsAndTaggedPacketsPartX, its §§7(d)–(g) in that triage) |
| §7 otherwise | 3.7 | same; (e) as the named statement ConsoleSupply, status T2 as filed |
| §8 | 4.8 | same |
| §9 | 4.9 | same: (a), (b) with the filed status; GateStepAll and (c) added; the outline kept |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, `sources.toml` | same |

## Beyond the filed text

1.2(g) (the Ruzsa inequality for a joint deck); 2.3(f) (basic facts on cuts and tilts); claims (i)–(iv) of 3.6(a) with complete routes; GateStepAll, Transmission as a named statement and 4.9(c); all Checks and worked examples of the design; the comparison with the manuscript; the consumer list; the Scope paragraph on PressureLawsAndTaggedPacketsPartXI §3.8(a); the Tao10 citation (opened in arXiv v5); in the addition, the equality Check and the Lean signatures.

## Doubts about the filed text

- "The decks serve Parts XI and XII": PressureLawsAndTaggedPacketsPartXI at its open pull request uses no deck and states its own Ruzsa inequality for combine; the filed Part XII cites this part only for §9. Not a statement; the consumer list follows the roadmaps.
- The filed seven claims of §§6–7 rest on lemmas of later parts (as the filed text itself says for three of them); the accepted design moves them to Part X, a roadmap that is so far only a triage. Their rows read NOT CARRIED, as the brief asks; the human reviewers were told at the design stage.
- No other doubt: the filed statuses of 3.7(e) and 4.9(b) (proved in the collection's Lean development) were checked by the design reviews against Sharp/Realize/Console.lean and Sharp/Gates.lean.

## Sources

No new source. `sources.toml`: the Tao10 note now cites EntropyAndSourceCoding §1.4; the OAI26lib locator names MNP.lean (used in the comparison). No `needs-references.toml` request.
