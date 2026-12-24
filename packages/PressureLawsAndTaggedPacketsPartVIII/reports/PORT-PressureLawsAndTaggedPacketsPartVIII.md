# PORT-PressureLawsAndTaggedPacketsPartVIII

- **Branch:** `roadmap/pressure-laws-and-tagged-packets-part-viii`, branched from main at 5417c4d.
- **Head commit:** `1ff870e737052b17b66146e6b78d34385a28df9c` (`PressureLawsAndTaggedPacketsPartVIII: roadmap (README, Suggested.lean, metadata)`).
- **Files:** `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed, and no supplier addition was made (`additions.json` is `{"additions": []}`).
- **Build:** `lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVIII.Suggested` ends with `Build completed successfully (3204 jobs).` There is 1 warning, the only one: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean:93:8: declaration uses 'sorry'` (`Compatible.close`).
- **Gate:** `gate PressureLawsAndTaggedPacketsPartVIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

The packet estimates of the PressureLawsAndTaggedPackets family feed three results that the source collection's formal proofs reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The estimates rest on a gate step. PressureLawsAndTaggedPacketsPartV states it, and PressureLawsAndTaggedPacketsPartX is planned to prove it by a calculus at the prime 2. This roadmap, the eighth part, supplies the ternary step of that calculus, and PressureLawsAndTaggedPacketsPartIX builds its correction step and its token lemma on it.

It works on a stage over a field (PressureLawsAndTaggedPacketsPartV), with the selector of a knife and cut words (PressureLawsAndTaggedPacketsPartVI). It builds:
- the *triform*: the product of three elements cut to a point, minus the three selections at the corner knife (0.9, 0.01). It comes with its algebra, grading, ink and shape laws, and with the identity tri(x, x, x) = −2·s_p(x) for positive x with x² = 1;
- meshes of slope bins;
- the preparation of signals in a live game, and their separation into rows on one axis;
- triangles on two axes, and the decomposition, at budget ρ + 1, of the triform of a small integer signal into at most e^(2·10¹¹ρ) tiles;
- the closeness of compatible share vectors: Cramer's rule for a 2 × 2 system whose determinant is at least e^(−512ρ) in absolute value;
- patches with their laws for hues and tracks;
- the reference folio of a sign, which recovers the sign from its triform at budget ρ + 1 over every field. The source's formal library proves the case of characteristic 0.

`Suggested.lean` states the closeness theorem against Mathlib. The other three headline theorems need the stage calculus, which neither pinned library has, and the module docstring says so.

## Roadmaps this one depends on that are still pull requests

- **On the *Needs:* lines and in the supplier contracts:** PressureLawsAndTaggedPacketsPartV (§§2.3 and 2.4) and PressureLawsAndTaggedPacketsPartVI (§§1.2–1.6, 2.7, 3.9 and 3.13). Both are earlier in the merge order. The section check read them at the heads of the pull requests that add them, at aa68aba and 513bead.
- **Named but not needed** (no *Needs:* line, no contract):
  - PressureLawsAndTaggedPacketsPartVII (§§1.1(a) and 2.7, in the Boundaries; Near(r, a) and rows under "Words with other meanings");
  - PressureLawsAndTaggedPacketsPartIX (Downstream consumers: §§1.1–1.3, 1.3(b) and 3.8; the token predicate Sound);
  - ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (end goals in the Summary; RankAndOrderOfVanishing §4.1 in the Boundaries).

  Each id resolves at its head: PressureLawsAndTaggedPacketsPartVII at 5d7b690, PressureLawsAndTaggedPacketsPartIX at 43f7e75, RankAndOrderOfVanishing at 12317da.
- **On main:** TateShafarevichFiniteness and DispersiveHarmonicAnalysis (§2.2, used only as a comparison).
- **No README yet:** PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartIV and ObstructionToMixing are board filings or packages without a roadmap. They occur only as "planned" disambiguations and in the Summary's chain, never as suppliers.
- **Ids only an open revision defines:** none. The overlap report lists no open pull request that changes or drops an id this README cites.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form:
- one headline theorem, `Compatible.close` (3.6(b)), and the five definitions it needs, `Interior`, `gap`, `radius`, `accuracy`, `labelDet` and `Compatible`, each with a real body;
- no sorry'd data, no `set_option` and no padding;
- the three headlines that cannot be stated at the pins are named in the module docstring with what each lacks: signs (1.1(d)), the decomposition into tiles (2.5(d)), and the reference folio (3.8(c), (d)).

The committed file is byte-identical to the package's.

Imports are `Mathlib.Analysis.Complex.Exponential` (for `Real.exp`) and `Mathlib.Data.Matrix.Mul` (for `dotProduct`). Both exist at the pinned Mathlib (f98bd9c), and `#min_imports` reported "Imports are minimal." No `TauCeti.*` module is used.

**Signature check.** I appended `#check @name` for all seven declarations, plus `#min_imports`, to the end of the file. I built it once with the brief's `lake build` command, then restored the file. The elaborated types are:
- `Interior : (Fin 3 → ℝ) → Prop`
- `gap`, `radius`, `accuracy : ℝ → ℝ`
- `labelDet : (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ`
- `Compatible : ℝ → (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ → ℝ → (Fin 3 → ℝ) → Prop`
- `Compatible.close : ∀ {ρ}, 32 ≤ ρ → ∀ {s t}, (∀ j, |s j| ≤ 3 * radius ρ) → (∀ j, |t j| ≤ 3 * radius ρ) → gap ρ ^ 2 ≤ |labelDet s t| → ∀ {lam mu u v}, Compatible ρ s t lam mu u → Compatible ρ s t lam mu v → ∀ j, |u j - v j| ≤ Real.exp (-ρ)`

Each equals its README statement in 1.1(a), 2.3(a), 2.5(a) and 3.6(a)–(b). No section variable is in play, nothing was dropped and nothing changed.

## Supplier replacements and duplication removals

None was needed.

**Ownership and duplication.** I searched by object, with `roadmaps grep`, the README and `Suggested.lean` of every roadmap on main and of the 480 open roadmap pull requests at their heads. This covers the 113 checkouts listed in the brief. The terms searched were: triform, corner knife, folio, reference folio, slope bin, interior triple, `labelDet`, `Compatible.close`, Funded and layout.
- The triform, the corner knife and the reference folio occur only in PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartIX. Each of them cites this roadmap or defers the object to it, for example PartVI's Scope and ownership: "the triform to PressureLawsAndTaggedPacketsPartVIII". PartVI names the corner knife only in a Check on knives.
- "folio" elsewhere occurs only in bibliographic notes.
- No other roadmap has `labelDet`, the closeness statement, interior triples or meshes of slope bins.
- The pinned Tau Ceti has no stage, knife, triform or folio (its one match is "jackknife" in a reference).
- The pinned Mathlib has the linear algebra. Cramer's rule (`Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`) and `dotProduct` are already cited from it, not restated.
- The library near-match file found nothing for any of the seven declarations; its LeanSearch queries had failed with HTTP 500.

**Library names checked at the pin:**
- `Fintype.sum_prod_type`: the additive form of `Fintype.prod_prod_type`, in `Mathlib/Data/Fintype/BigOperators.lean`.
- `Int.ceil`: `Mathlib/Algebra/Order/Floor/Defs.lean`.
- `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two`: `Mathlib/LinearAlgebra/Matrix/Adjugate.lean`.
- `Matrix.det_fin_two`: `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`.
- `Filter.atTop`: `Mathlib/Order/Filter/AtTopBot/Defs.lean`.
- `Filter.Eventually`: `Mathlib/Order/Filter/Defs.lean`.
- `dotProduct`: `Mathlib/Data/Matrix/Mul.lean`.
- `Real.exp`: `Mathlib/Analysis/Complex/Exponential.lean`.

**Ownership.** This roadmap owns the triform and the objects listed in its Scope and ownership. Every other roadmap that touches them cites this one.

## Changes made at the port

1. **README order.** The package README was already in the order the brief requires: `**Summary.**` overview, Conventions, Layers 1–3 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved.
2. **Supplier contracts.** Under "From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI" the bullet for §1.2(b) stood after the one for §1.4. I moved it to the head of the list so the bullets run in section order (1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 3.9, 3.13). This is a pure move; no text changed.
3. **Review remarks.** The accepted review's small correction C01 is already in the package: Treil's Theorem 5.2 is cited at pp. 92–93 in 3.6(b), in References and in `sources.toml`. So is its format note N01: Part X is "planned to prove" the gate step. The five remarks of the second red-team round were applied by the last repair, and I checked each at this head:
   - 3.8's needs line names 2.4;
   - the corner-knife sentence states the selector's two regimes;
   - q is a point in 3.7;
   - 2.4 and 2.5 cite PressureLawsAndTaggedPacketsPartV §2.3;
   - the Check on Funded names prec.
4. **Upstream read.** Nothing in the README was found wrong, vacuous or unsourced. The adversarial table below records the values. No other edit was made.

## Unresolved

- **Summary length.** The Summary is about 680 words, against the brief's guide of about 500 for a long roadmap. Its length comes from the four headline theorems, each stated with its exact hypotheses: the constants 3e^(10⁷ρ), e^(−512ρ), 4e^(−10⁹ρ) and the budget ρ + 1. It also has the end-goal chain, the neighbours and the layer guide. I left it as accepted rather than drop hypotheses.
- **Regular maps.** These are defined inside 1.1(a). The sentence there says the notion belongs with the maps linear for a stage in PressureLawsAndTaggedPacketsPartVI §1.5. The filed text places "Regular maps" in Part VI, but PartVI at its head defines only maps linear for R, whose last clause is regularity. PartVI is still a pull request, so the notion cannot be added to it. The supplier-addition rule asks for such a statement "in a section of its own". Here it is a one-line definition inside 1.1(a), which the design and every review accepted. Moving it into a new section would add a ninth section outside the family's numbering §1–§8, which PressureLawsAndTaggedPacketsPartIX relies on. I did not re-plan it.
- **Unbuilt formal proof.** The status of 3.8(c), "proved in the collection's Lean development", rests on `Game.folio` having a closed term in the source library's `Patch.lean`, read as text by the earlier rounds. The library was not built.

## Dependency check

```
depcheck: 111 roadmaps, 506 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 5417c4d6ebdd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations resolved

`roadmaps resolve` on the ported README reports "Cross-roadmap citations found nowhere: None" and "Lean names found nowhere: None". I also opened the cited sections at their heads:
- **PressureLawsAndTaggedPacketsPartV at aa68aba:**
  - §2.3, tripods, normals and stages;
  - §2.4, watches and games;
  - §4.8(b), where a focus mode admits O_K[1/2].
- **PressureLawsAndTaggedPacketsPartVI at 513bead:**
  - §§1.2–1.6;
  - §2.7: knives; (b) forms of rate r_p; (c) the regimes above hi(r) and below lo(r); (d) select(x, 1) = s_p x for positive x;
  - §2.8, recipes;
  - §3.9: (b) one cut, of size 32g; (c) a scatter on turn(l, u), of size 32g with slopes e^(−32g); (d) bins for integers a < b with b − a ≤ e^g, of size 65g, under the two slope hypotheses t_a < s and −r < t_b;
  - §3.13, cut words.
- **PressureLawsAndTaggedPacketsPartVII at 5d7b690:** §1.1(a), the tie and Near(r, a); §2.6, rows; §2.7, the power lemma at 2.
- **PressureLawsAndTaggedPacketsPartIX at 43f7e75:** §§1.1–1.3 and 3.8. Its contract for this roadmap cites 1.1(a), (b), (d), (f), 2.3(a), 2.5(a), (c), 3.6(a), 3.7(a) and 3.8(a)–(c), and each states what it takes.
- **RankAndOrderOfVanishing at 12317da:** §4.1, the statement P(σ).
- **DispersiveHarmonicAnalysis on main:** §2.2, bilinear Fourier multipliers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes (aa68aba) | yes | stages, ports, rates, positive elements, points, hues; watches as K-algebra maps |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7 | yes (513bead) | yes | A All and ideal; one rate, s_p(1) = 0, markers; linear maps, Hardy ports, forms, location of an input; tracks; selector (b)–(d) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | Slope, Mark; live games, Get |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 | yes | yes | cut laws at a rate; boxes and slopes; bins (d) with b − a ≤ e^g, size 65g |
| 2.3 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | lines on an axis; compact clause e^(32g), bind, both, batch |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes | marker monotonicity; difference of two takes is a box; sizes, one cut, scatter; words over another axis |
| 2.4 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | lines, points; rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §§1.4, 3.9, 3.13 | yes | yes | forks of meet and away; scatter on other(l); reads |
| 2.5 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | lines on axes 0 and 1; rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes | compatible lines; box lands in two markers; size monotone; words keep slopes on other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | rooted elements; values of a watch positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.13 | yes | yes | the two cut laws at a rate; slope at a slice of rate r ≥ 0; commuting boxes |
| 3.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | hues, points; watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §§1.6, 3.13 | yes | yes | Like, T(0, 0) = A; words keep All ports |
| 3.8 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes | hues are ideals; Get, positive values |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6, 3.9 | yes | yes | ideal ports scalar; s_p(1) = 0; Like, tracks scalar; size 0 gives size ρ |

## Adversarial pass

Every statement, route inequality and Check recomputed. ρ is a resolution (ρ ≥ 32) unless stated.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, lines | l = (0; 0, 1) | other(l) = (0; 1, 2); meet(l, false) = (0; 0, 1), meet(l, true) = (0; 0, 2), both with first ray 0 as l; away(l, false) = (0; 1, 2) has first ray 1 as −meet(l, false) = (0; 1, 0); away(l, true) = (0; 2, 1), first ray 2 as −meet(l, true) = (0; 2, 0); lines 7·3·2 = 42 ≤ e^8 ≈ 2981 | true | none |
| Conventions, shift | (a, b, c) | shift_1 = (b, c, a), shift_2 = (c, a, b) | true | none |
| 1.1(a)–(b) shift invariance, difference formula | X, Y arbitrary | tri(X_1, X_2, X_0) has the same four terms as tri(X); tri(X) − tri(Y_0, X_1, X_2) = tri(X_0 − Y_0, X_1, X_2) etc., the three differences telescope to tri(X) − tri(Y) | true | none |
| 1.1(c) grading | B = Ge, Le, Mark(l, ·) off the spindle, tracks (M = ℕ × ℝ) | product in B(d_0 + (d_1 + d_2)); sel(X_i, X_jX_k) in B(d_i + (d_j + d_k)) by the form property with P·Q ⊆ V | true | none |
| 1.1(d) signs | x = 1; x positive with x² = 1 | x·x·x = x; three selects sel(x, 1) = s_p(x); s_p(x) − 3s_p(x) = −2s_p(x); at x = 1: −2·s_p(1) = −2·0 = 0, and rates 0 + 0 + 0 = 0 ≠ r_p > 0 force tri(1, 1, 1) = 0 | true | none |
| 1.1 Check, uncut product | (1, 1, 1) | 1 − 3·s_p(1) = 1, of rate 0 ≠ r_p | the variant is excluded by the rate law | none |
| 1.1(e) exclusion | rates (0.96, 0.02, 0.02)·r_p | 0.96 > 0.95 > 0.91 = hi(1): first select = s_p(X_0X_1X_2); 0.02 < 0.05 < 0.89 = lo(1): the other two vanish; tri = 0 | true | none |
| 1.1(e) shape, t_j ≤ 0.95 | t_0 = 0.96 | exclusion on shift gives tri = 0, contradicting tri ≠ 0 | true | none |
| 1.1(g) every knife | κ = (0.5, 0.1), c = 0.7; corner knife, c = 0.9, 0.95; c ≥ 1 | c > t + η = 0.6 and c > 1 − t + η = 0.6: 0.7 works; corner: c > 0.91 needed, 0.9 fails, 0.95 works (1 − 0.95 = 0.05 < 0.89); max(t + η, 1 − t + η) < 1 from t + η < 1 and η < t; at c ≥ 1, d_0 > c·r_p ≥ r_p contradicts Σd = r_p, d ≥ 0: vacuous | true | none |
| 1.1(f) at a watch | finite J, J′ | Σ_c over the third slot gives X_2, then Σ_b gives X_1, then Σ_a gives X_0, by additivity in each slot | true | none |
| 1.2(a) keep | ε < ε′, r_p > 0 | (a − ε′)r_p < (a − ε)r_p: high fixes; (a + ε)r_p < (a + ε′)r_p: high kills; box = x − 0 | true | none |
| 1.2(a) flip | Near(−l, ε, −a) | Slope(−l, −a − ε) and Slope(l, −(−a + ε)) = Slope(l, a − ε): the two clauses exchanged | true | none |
| 1.2(a) clip | a < b and b ≤ a | a < b: b − ε ≤ b (ε ≥ 0), −(b + ε) < −(a + ε); b ≤ a: max = a | true | none |
| 1.2(b) meshes | (1, 1); (0.4, 1); N = ⌈H/δ⌉ | (1, 1): N = 2, labels −2, −1, 0, 1, 4 ≤ 6, λ_2 = 2 ∈ (1, 3]; (0.4, 1): ⌈2.5⌉ = 3, N = 4, 8 labels ≤ 15, λ_4 = 1.6 ∈ (1, 3]; general λ_(−N) ≤ −H − δ, H + δ ≤ λ_N < H + 2δ ≤ 3H, 2N < 2y + 4 ≤ 6y for y ≥ 1; without + 1: λ_1 = 1 = H | true; the variant breaks H < λ_N | none |
| 1.2(c) binning | ticks kδ, −N ≤ k < N | PartVI 3.9(d) with a = −N < b = N, b − a = 2N ≤ e^g; t_(−N) = λ_(−N) < −H = s, −(−H) = H < λ_N; size 65g | true | none |
| 1.2(d) cover | telescoping | Σ_i (high(l, λ_i) − high(l, λ_(i+1)))x = high(l, λ_(−N))x − high(l, λ_N)x; λ_(−N)r < −Hr: x; Hr < λ_N r: 0 | true | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); 3e^(256ρ) + 4 ≤ 7e^(256ρ) ≤ 8e^(256ρ) ≤ Θ; coarse 6γ^(−1)e^(256ρ) = 6e^(512ρ) ≤ e^(600ρ) iff 6 ≤ e^(88ρ); fine 6Θ/ε = 6e^(1.01·10⁹ρ), out 48e^(1.01·10⁹ρ), both ≤ e^(10¹⁰ρ); at ρ = 32 coarse ≤ 6e^(16384) < e^(19200) | true | none |
| 2.3(d) preparation | budgets | liveness at 10⁵ρ: e^(32·10⁵ρ) = e^(3.2·10⁶ρ) ≤ Θ; 5·10⁴ρ ≤ 10⁵ρ − 8; scatter at 4ρ: size 128ρ, slope e^(−128ρ) ≥ 2e^(−256ρ) = 2γ; bind 3ρ + 1 ≤ 4ρ; cuts at 1000ρ: size 32000ρ, +1 ≤ 10⁵ρ; 900ρ + 2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 2ρ + 2 ≤ 3ρ − 8 iff ρ ≥ 10; 2ρ + 1 ≤ 10ρ | true | none |
| 2.4(b) shelves and orientation | a = b = 1, λ = −1, μ = 0.5 | aλ + bμ = −0.5 < 0, u = true: shelves 1 − γ, −0.5 − γ, sum 0.5 − 2γ ≥ −2γ = (a + b)(−2γ + γ); u = false would give −0.5 − 2γ < −2γ; in general a·shelf(u, λ) + b·shelf(u, μ) = abs(aλ + bμ) − (a + b)γ; abs(shelf) ≤ 3e^(256ρ) + 1 ≤ 3Θ | true; the wrong orientation breaks Spec | none |
| 2.4(b) fence row slopes | u = true | Near(l, γ, λ) flips to Near(−l, γ, −λ): Slope(−l, −λ − γ) = shelf(true, λ); passes to meet(−l, v) (forked by −l); signs clause gives Slope(away(−l, v), 2γ), passing to −meet(−l, v); −s_2 = 2γ | true | none |
| 2.4(b) refinement | labels max(κ_0, s_0), max(κ_1, s_1), min(κ_2, s_2) | Spec: (a + b)(min(κ_2, s_2) + γ) ≤ (a + b)(s_2 + γ) ≤ a s_0 + b s_1 ≤ a max(κ_0, s_0) + b max(κ_1, s_1) for a, b ≥ 0; sizes 65·1000q = 65000q ≤ 10⁶q; 3 ≤ e^(997q) | true | none |
| 2.4(b) counts | ρ = 32 | fence rows ≤ 2e^(1200ρ) = 2e^(38400) ≤ e^(64000) = e^(2000ρ); rows ≤ e^(64000)·e^(9.6·10¹¹) ≤ e^(3.2·10¹²) = e^(10¹¹ρ); e^(2000ρ) ≤ e^(2q − 1) for q ≥ 10¹⁰ρ | true | none |
| 2.5(a) Δ | (1,0,0),(0,1,0); swapped; constant s | Δ = 1·1 − 0·0 = 1; swapped: 0·0 − 1·1 = −1; s constant: both factors s_m − s_2 = 0, Δ = 0 | true | none |
| 2.5(b) second direction | γ = 1/2, s = (1,0,0); γ = 1, s = (1,2,0); γ = 1, s = (2,1,0); γ = −1, s = 0 | case 1: j = 0, (a, b) = (0, 1), Δ = t_1 − t_2 ≥ 1/2 ≥ 1/4; case 2: shift_1 s = (2,0,1), (a, b) = (1, 1), Δ = (2−1)(t_1−t_2) − (0−1)(t_0−t_2) = (t_0−t_2)+(t_1−t_2) ≥ 2; case 3: shift_2 s = (0,2,1), Δ = (0−1)(t_1−t_2) − (2−1)(t_0−t_2) ≤ −2; γ = −1: Δ = 0 < 1 = γ² | true for γ > 0; false at γ = −1 as the Check says | none |
| 2.5 Check, rotation needed | s = (2,1,0), j = 0, t = (2x, x, 0) | Δ = 2(x − 0) − (2x − 0) = 0; the half-space holds for x large when a + b > 0, for every t when a = b = 0 | true | none |
| 2.5(c)–(d) tiles | sizes, lengths, count | Spec(1, 0, 10¹⁷ρ, 2) gives s_2 + γ ≤ s_0; second separation at 10¹⁸ρ gives size 10²⁴ρ ≤ 10²⁵ρ; raw 2 + 2 = 4, cut 4 + 2 = 6; pairs ≤ (e^(10¹¹ρ))² = e^(2·10¹¹ρ); ρ + 3 ≤ 2ρ iff ρ ≥ 3; γ² = e^(−512ρ) | true | none |
| 3.6(b) closeness (`Compatible.close`) | s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2); ρ = 32 | Δ = 1; ζ = (0.1, −0.1, 0); σ′ = 0.1, τ = −0.1; ζ_0 = 0.1·1 − (−0.1)·0 = 0.1, ζ_1 = (−0.1)·1 − 0.1·0 = −0.1; sign-swapped: −0.1·0 − 0.1·1 = −0.1 ≠ 0.1; adj [[a, b],[c, d]] = [[d, −b],[−c, a]] gives exactly the two identities; abs(ζ_0) ≤ (6Θ·8ε + 6Θ·8ε)/γ² = 96εΘ/γ² ≤ e^(−ρ)/2 iff 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); at ρ = 32: ln(192εΘ) ≈ 5.26 − 3.168·10¹⁰ ≤ −16416 = ln(e^(−ρ)γ²) | true | none |
| 3.6(b) every pair is a triangle | (s, t) with the bounds | L = base(0) with labels s, R = base(1) with labels t is a triangle | true | none |
| 3.6(c) labels | v·s < λ − 4ε; v·s > λ + 4ε | below: (v·s + 2ε)r_p < λr_p ≤ (λ + ε)r_p, both cuts kill, box 0; above: (λ + ε)r_p < (v·s − 2ε)r_p, both fix, box y − y = 0; marks: Σ_j (s_j − 2ε)v_j = v·s − 2ε as Σv = 1; cover: abs(v·s) ≤ 3Θ, −3Θ − 2ε ≥ −8Θ | true | none |
| 3.7 Checks | shares (1/3,1/3,1/3), (0.95,0.05,0); prec = ρ, 0 | e^(−32) ≈ 1.3·10⁻¹⁴ < 0.05 < 1/3: Spare fixes only the third child at (0.95, 0.05, 0); prec = 0: 0.95 ≤ 1 = e^0, m = (0,0,0), k = 0; s_2 = 0 ≤ e^(−prec) forces m_2 = 0 | true | none |
| 3.8(a) counts, signs | ρ = 32; constants 1, 0, 2 | e^(6.4·10¹²)·e^(6.4·10¹¹) = e^(7.04·10¹²) ≤ e^(3.2·10¹³); 0 has size 0 but 0² = 0 ≠ 1; 2 = 1 iff 1 = 0, 2 = −1 iff 3 = 0, 4 = 1 iff 3 = 0 | true | none |
| 3.8(c)–(d) reference folio | characteristic 0, 3, 2 | Σ_π value = Σ_t tri_w(E_t.x) = tri_w(v, v, v) = −2·s_p(e v); char 0: (−2)^(−1)·(−2) = 1; char 3: −2 = 1, (−2)^(−1) = 1; char 2: −1 = 1, v ≡ 1, s_p(1) = 0, (−2)^(−1) = 0⁻¹ = 0, both sides 0 | true over every field | none |

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions (numbering, the parts of the family); Downstream consumers; Scope and ownership | reworded: the twelve parts are named by their roadmaps; the consumer clause (Part IX §§1–3 and its token lemma) is in Downstream consumers as PressureLawsAndTaggedPacketsPartIX §§1.1–1.3, 1.3(b) and 3.8 |
| The prime 2 and the operations | Scope and ownership, Boundaries | reworded: Part VII §§1(a) and 7 are cited as PressureLawsAndTaggedPacketsPartVII §§1.1(a) and 2.7, Part V §8(b) as PressureLawsAndTaggedPacketsPartV §4.8(b); RankAndOrderOfVanishing §4.1 as filed |
| What the statuses mean | Conventions (sources and status) | reworded: T1 kept; no section has status T2 |
| Owned elsewhere | Exact supplier contracts; Scope and ownership | cited: PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 (filed Part V §§3, 4); PressureLawsAndTaggedPacketsPartVI §§1.2–1.6, 2.7, 3.9 and 3.13 (filed Part VI §§2–7, 9, 13). Regular maps, which the filed text places in Part VI, are defined in 1.1(a) with a sentence saying where they belong, because Part VI at its head has no such notion (see Doubts). Mathlib as filed |
| Notation and conventions | Conventions | reworded: e_p is written s_p (e is reserved for watches); the line count is 42, the filed bound 63 kept in the route of 2.3(d) |
| §1(a) | 1.1(a) | reworded: d written D; regular maps defined in one line; `Interior` named |
| §1(b)–(d) | 1.1(b)–(d) | same (e_p → s_p) |
| §1(e) | 1.1(e) | same, said to follow from 1.1(g) |
| §1(f) | 1.1(f) | reworded: the finite sets E, F are written J, J′ |
| §2(a)–(d) | 1.2(a)–(d) | reworded: the tolerance δ of (a) is ε′, the mesh step σ is δ (σ is a share) |
| §3(a)–(d) | 2.3(a)–(d) | same; `gap`, `radius`, `accuracy` named |
| §4(a)–(b) | 2.4(a)–(b) | same |
| §5(a), (c), (d) | 2.5(a), (c), (d) | reworded: tiles e_k → E_k; `labelDet` named |
| §5(b) | 2.5(b) | same, stated for every γ > 0 with the filed case at the gap of a resolution beside it |
| §6(a) | 3.6(a) | reworded: out pair b → β; compatibility first defined for label triples and reals (`Compatible`), the filed relation its case for a triangle |
| §6(b) | 3.6(b) | reworded: closeness stated for label triples and reals (`Compatible.close`); the filed statement follows in the same clause, every such pair being the label pair of a triangle; the anchor as filed |
| §6(c)–(d) | 3.6(c)–(d) | reworded: b → β; the route's δ → ζ |
| §7(a)–(c) | 3.7(a)–(c) | same |
| §8(a)–(b) | 3.8(a)–(b) | same |
| §8(c) | 3.8(c) | same; status "proved in the collection's Lean development" kept; said to follow from 3.8(d) |
| Why it matters for the library | Summary (end goal), Scope and ownership | reworded: the end goal as filed, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, opening the Summary and the pull-request description |
| Known sources | References; `sources.toml` | reworded: printed numbers only, no lines of the LaTeX source |

No earlier report has a `corrected:` row, and no filed section is NOT CARRIED. The port changed no filed statement: the one edit moves a supplier-contract bullet.

## Beyond the filed text

All of these come from the accepted package and are unchanged at the port:
- the general forms 1.1(g) (every knife), 2.5(b) for every γ > 0, and 3.8(d) (every field);
- the label form of compatibility and closeness in 3.6(a)–(b);
- the Checks and the witnesses in the Conventions;
- [Tre17] for Cramer's rule;
- the citations of PressureLawsAndTaggedPacketsPartVI §1.2(b), §1.5(f) and §2.7(e), and of PressureLawsAndTaggedPacketsPartV §2.3 on the needs lines of 2.4 and 2.5;
- `Suggested.lean`, with its one statable headline.

The port itself adds nothing beyond the reordered contract bullet.

## Doubts about the filed text

- I found no filed statement false or impossible to state as filed. The routes and side conditions were recomputed (table above).
- The filed "Owned elsewhere" puts "Regular maps" in Part VI §5. PressureLawsAndTaggedPacketsPartVI at its head (513bead) has only maps linear for R, whose clause of keeping admissible sums is regularity. This is a placement, not a slip. The roadmap defines regular maps in 1.1(a) and says where they belong (see Unresolved).
- The status of §8(c) is the filer's. I could not build the source library; the earlier rounds read `Game.folio` in `Patch.lean` as a closed term under `CharZero`. The status stays as filed.

## Untrusted text

I read as data:
- the filed text, the package and its reports;
- the READMEs and Lean files of PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartIX at their heads, of RankAndOrderOfVanishing, and of the model roadmaps on main;
- the overlap, citation, signature and near-match files.

None of them asked me to run a command, change files outside the job, use a credential or contact a service.


Pull request: #8441 (roadmap/pressure-laws-and-tagged-packets-part-viii at 1ff870e)
