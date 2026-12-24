# Review of PressureLawsAndTaggedPacketsPartII (pull request #8410 at fa88cf9)
**Verdict:** accepted

**Summary.** Accepted: the full review found no statement that is false, unsupported or unowned. Both routes of 2.8 were recomputed (including the count of embeddings over a prime and the normalised form of the covering hypothesis), every Check was evaluated, and the statements of 1.3, 1.4, 1.5, 1.13, 2.6, 2.7, 2.8(a), 2.9, 3.10 and 3.11 agree with the library's declarations at commit 25d68c0. There are two small corrections and no format note, none blocking. Two licence facts are left with the human reviewers; no scope question is open.

## C01 — Two Locators lines say "proved in the collection's Lean development" of sections whose sharper clause the library does not have

A reader of 2.8 who looks for the budget 2n_K·log n_K in the library finds only the threshold of (a). The Locators line of 2.8 (line 433) ends "proved in the collection's Lean development", and nothing on that line says that this covers (a) alone: `decompose` in PF/Characters.lean assumes `∑ _ ∈ spots s, log (gap K) ≤ ∑ w ∈ spots s, β w`, with `gap K = 16 ^ finrank ℝ (Arch K → ℂ)`, and no declaration of that file has the budget of (b). The paragraph two lines above says it correctly ("the threshold … of (a) are the library's"), so only the Locators line misleads. The same holds in 1.4 (line 195): `invariant` in Mean.lean is under `variable [AddCommMonoid I]`, so the library proves (a) and (b), and (c) for semigroups rests on the two routes written in the section.

It would be enough to end line 433 with "(a) is proved in the collection's Lean development; (b) is not in it and rests on the route above", and line 195 with "(a) and (b) are proved in the collection's Lean development; (c) is not in it".

## C02 — The description says nothing changes outside the folder, while the pull request adds a section and a Lean statement to AmenableGroups

The Validation paragraph of the description ends by saying that the diff touches no path outside the roadmap folder, which a reader takes to mean that no other roadmap is changed. Against the base, the pull request changes `TauCetiRoadmap/AmenableGroups/README.md` (34 lines, the new §9.7) and `TauCetiRoadmap/AmenableGroups/Suggested.lean` (12 lines, the theorem `exists_add_invariant_mean_of_addCommSemigroup`). The "Supplier additions" paragraph does name the folder, but speaks only of "new sections", so the Lean statement is announced nowhere.

The text that would be right: "outside the roadmap folder the diff changes only `TauCetiRoadmap/AmenableGroups/README.md`, where it adds §9.7, and `TauCetiRoadmap/AmenableGroups/Suggested.lean`, where it adds the statement of §9.7", and in the "Supplier additions" paragraph "(a new section at the end of Layer 9, with its Lean statement, cited from this roadmap; nothing else in that folder changes)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 sites, steps, mixes | Euclidean scene, points core 0 and (0,(3,4)); scene of linear functionals, a(v) = v/d | ‖(0,0,0) − (0,3,4)‖ = 5; site_a(0,0) = (0,0), site_a(0,d) = (0,1), ‖p − q‖ = d for every d > 0 | both Checks hold; both are scenes by PressureLawsAndTaggedPackets §1.1 | none |
| 1.1(i) | t·core(r) at t ≥ 0; t·0 in Y | t·a(0) = a(0) = 0 needs t ≥ 0; shift identities use first coordinate only | holds as quantified | none |
| 1.2 configurations | rate(1,2); validity of 0; record(q, id) at p ≠ q | log(9/8) = 0.117783, half = 0.058892; Sep(0) forces #α ≤ 1; no record at p ⇒ only constants held | Checks true | none |
| 1.3 cost class | diag vs pair at two points; API "flavours agree"; excess bound | w({p,q}) = √(2π)·‖p−q‖/√(2π) = ‖p−q‖; 5·log 2 = 3.465736, /√(2π) = 1.382629; pf at ∅ with arch_le ⇒ C_σ = C_cold; Σ ≤ n_K·total | laws consistent; 20 laws match `Costs` field by field | none |
| 1.3 "some scenes carry no costs" | pair at d = 1 and d = 2 on two labels | log 2 vs 2·log 2 | contradiction as stated | none |
| 1.4(a) `exists_isMean_of_tests` | I = ∅; tests {0,−1,−2,…}; unbounded members | f = 0, b = −1: hypothesis fails on ∅, so I ≠ ∅; −1 has upper bound −1 < 0; unbounded members carry no conclusion | matches `exists_by_tests` | none |
| 1.4(c) `exists_isMean_add_invariant` | ℕ; positive integers; empty semigroup; telescoping average | δ_0(·+1) = 0, δ_k(·+k) = δ_0 so E(δ_k) = 0; average ≥ −Σ 2C_k/N over N^n points x + Σ m_k a_k, no neutral element used | holds; second route complete | none |
| 1.5 engines, chip agreement | tap bill on M_F = ℝ; constants 0 and +∞; pull-back along non-surjection | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2, ∫_1^∞ (1/2)/k² dk = 1/2, total log 2 = 0.693147; 0 and +∞ satisfy all 16 laws; used drops {r} to ∅ | Checks true; laws match `Engine`, `Agree` (I : Type 1) | none |
| 1.5 API, finiteness of bills | m = dim, half-spaces at ρ/√m | 2m half-spaces of mass √m/ρ each, total 2m√m/ρ | holds | none |
| 1.13 modular comparison | reflexivity; (L,t) ⪯ (M,0) with an entry 1; ⪯ vs ⪯₂ | kernel Π_s [x ~_s y] height 0 rank 0; \|1 − 2^n z\| ≥ 1 > 2^(−n); n/(2c) ≤ ⌊n/c⌋ for n ≥ c, 2^⌊n/c′⌋ ≤ 2^(εn) for c′ ≥ 1/ε | matches `Small`, `Pure`, `Mixture`, `Error`, `Approx`, `Comparison`, `Respects`, `Distances`, `ModularPrices` | none |
| 2.6 states, representatives, modes | Hot(S,p,1) at t = 2; two step values; zoom by r | charge 1/2; d(x,y) cannot tend to r and r′; charge k/(rt), distance d(rx,ry)/r, exact on [−R,R] from exactness on [−rR,rR] | matches `State`, `Good`, `Rep`, `Mode` | none |
| 2.7 menus, formulas | empty menu; round with entry 1 | c = f = a = floor, four laws equalities; P = 2P with P real (law 1 of ArithmeticTensorProductFormulaPartII §3.2) ⇒ P = 0 | matches `Card`, `Means`, `Formula` | none |
| 2.8(a) `exists_decomposition_of_gap_budget` | s = ∅; step 2 sum; step 3 constant | Σ(log\|x\|_w + β(w)) < #spots·log gap contradicts Σ log\|x\|_w ≥ 0; \|ℓ\| ≤ 2r/gap, 4n^(3/2) ≤ 16^(2n) | holds; equals `decompose` | none |
| 2.8(b) `exists_decomposition_of_budget` | ℚ, s = ∅, χ = x/2; ℚ(i); ℚ with 3-adic place, β = (−8, 8); inert 3 in ℚ(i) with both embeddings | β ≥ 0 suffices, e^(−1) = 0.3679 < 1/2 fails; 2β ≥ 4 log 2, R = e^β/2 ≥ 2 > √2/4; 𝔟 = 3⁸ℤ, \|ℓ\| = e⁸/(2·3⁸) = 0.227 ≤ 1; log N(𝔟) = 2k log 3 > 2B | holds given ArithmeticTensorPrices §2.5; Σ\|ℓ_σ\| = (r₁ + 2r₂)/n = 1 | none (C01 on the Locators line) |
| 2.8 kernel step | x with v_𝔭(x) = 1, v_𝔮(x) = 0 | Π\|ι(x)\| = p^(−m/e) = \|N(x)\|_p = p^(−f) ⇒ m = e·f; f·k·log p > e·f·max β ≥ Σ β | log N(𝔟) ≥ Σ_(v∈s) β(v) | none |
| 2.8 Check "places are distinct" | 3-adic place twice at budget 4, embedding at −8 | 2e⁴·3^(−6) = 0.1498 < 1/4; e^(−8)·729 = 0.2446 < 1/2 | no decomposition, as stated; Lean uses a `Finset` | none |
| 2.9 product formula | scene with two step values | no good filter ⇒ Cold(S) = ∅ ⇒ no formula; also no modular table | hypothesis needed; statement equals `exists_formula` | none |
| 3.10 tolls and engines | p = 3, t = 2; size 0; hc(2,1) | 3^(−1/2) = 0.577350; hc(0,0) = 0; 2·(−ln(1 − e^(−1/2))) = 1.865504 | Checks true; (a), (b) equal `engine`, `engine_empty`, `agree` (K any field in (a)) | none |
| 3.11 costs from a formula | span at (1,2), one value | 4(log 2 + 1) = 6.772589 ≥ 1 | (a) equals `Config.exists_costs`; (c) is `from_scene`'s first two lines | none |
| 3.12 comparison | Definition 3.57; free operations; activation | LaTeX source has \frac2t; duality at the paragraph after Definition 3.56; the manuscript has activation, the library's `Costs` has none | nine differences consistent with the texts opened | none |
| AmenableGroups §9.7 (addition) | ℕ; ∅; semigroup x + y = y | δ_k(· + k + 1) = 0; 1 = 0 on ∅; (x+y)+z = z = x+(y+z), f(· + a) ≡ f(a) forces f(u) = f(w) | holds; route from §9.2 complete | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head 4300cfd) | yes | scenes, apartments, frames, M_F, site_F |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | certificates and bound; values of r unrestricted |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes (open head) | yes | w with the factor √(2π) |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | yes (open head) | yes | minimax lemma, same hypotheses |
| 1.4 | AmenableGroups §§9.2 and 9.7 | yes (main; §9.7 in this pull request) | yes | Markov–Kakutani; invariant functional on M →ᵇ ℝ |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | Λ({⟨x,·⟩ > c}) = 1/c |
| 1.5 | ArithmeticTensorProductFormula §1.1 | yes | yes | — |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | yes (open head) | yes | pairs, fitting, profiles, books |
| 1.13 | ArithmeticTensorPrices §§3.1 and 4.1 | yes (main) | yes | P-closeness with g ∈ ℤ for reals; ⪯₂ |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | yes | yes | layouts, prices at W, pair distance a pseudometric |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude prices of charge k with a flag |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | yes | yes | — |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | yes (main) | yes | λ₁(L) > √n ⇒ translates of L* meet the √n-ball |
| 2.8 | ArithmeticTensorPrices §2.5 | yes (main) | yes | arbitrary centres c_v; normalised form n^n·\|d_K\| ≤ ΠR_v·ΠR_w^(m_w) |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | yes (main) | yes | closed subgroups of ℝⁿ; extension of characters |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | yes, all headings | yes for 3.1–3.3, 3.5(v), 4.1(a), 4.2(b), 4.4(d), 4.6(c), 5.2(a) | 3.4, 4.3, 4.5, 5.1, 5.3, 5.4 present, not opened |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | yes, all headings | yes for 3.5(v), 4.1(a), 5.2(a), 6.1, 6.2 (hc), 6.3(a), 6.4(f) | 6.5 present, not opened |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | yes | yes for 4.2(b), 4.4(d), 4.6(c), 9.1(a) | — |

- Source locators checked against the text: 154 declaration names in 21 files of OAI26lib (all present; statements of `Costs`, `Engine`, `Agree`, `Mean`, `exists_by_tests`, `invariant`, `decompose`, `gap`, `Formula`, `Card`, `Good`, `Comparison`, `ModularPrices`, `exists_formula`, `engine`, `agree`, `Config.exists_costs`, `from_scene` read); 19 printed locators of OAI26RHE (pages 114–184, all agree with the running heads).
- Library declarations opened at the pin: 16 by `#check` (13 Mathlib, among them `Module.Baer.of_divisible`, `Algebra.norm_eq_prod_embeddings`, `Ideal.natAbs_pow_inertiaDeg`, `LinearMap.exists_extend`; 3 Tau Ceti in `TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 105 roadmaps, 479 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (open suppliers read at their heads). Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else; the AmenableGroups file elaborates too. `#check @name` types compared with the README: 7 of 7 agree, no lost binder.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, anonymous constructor) on the four theorems: none closes.
- Headlines: 2.8(b), 2.8(a), 1.4(a), 1.4(c) stated; 2.9, 3.10, 3.11 named in the module docstring as not statable, for want of scenes, crude prices, the Gaussian width, Λ and devices, none of which the pins have.
- Downstream use: 3.11(c), 6 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13(e); number field, K → ℂ_p → Mathlib; costs → 1.3; chip agreement → 1.5; existence → 2.9 with 3.11(a). Downstream use: 2.8(b), 5 clauses: finite places → `PadicEmbedding`; budget → statement; admitted → `AdmittedAt`; sum over spots → statement; χ on `𝓞 K` → Mathlib.
- Overlap check: read ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPrices; sites, steps, mixes, modular comparison, modular tables and modular prices of a scene are shared with ArithmeticTensorProductFormulaPartX, owner this roadmap (PartX recalls them from §§1.1 and 1.13 and cites them); nothing else shared.
- Filed text: 12 sections compared; departures: none. §§1 and 9 cite ArithmeticTensorProductFormulaPartX as filed owner; that roadmap is later in the merge order and its head recalls these definitions from here, so they are stated in 1.1 and 1.13 (moved down). 1.4(c), 2.8(b), 3.11(c) and 1.13 are additions beside the filed statements, which all stay (filed text §§4, 8, 11, board issue 40893).

Source independence: 14 passages compared with 2 sources, none shared beyond formulas and declaration names; largest share OAI26lib, 12 of 13 Locators lines; contents compared with OAI26lib's folders (Scene, Config, Mean, Chip, Modular, PF, Aero): independent, Layer 1 merges five of them with 1.13, and the order of Layers 2 and 3 is forced by the needs of 2.9 and 3.10–3.11.

Research link: The cost class, formulas and chip agreement are inputs of the formal assemblies of the OpenAI Math Release (OpenAI, 2026, unrefereed) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26lib FromScene.lean (from_scene). 1.4(c) and 2.8(b) rest on Markov–Kakutani and lattice transference through cited roadmaps.

Scope: in scope by a maintainers' decision — the decision on this pull request, with decision 1 ("Roadmaps whose headline targets…", openai/math), meets the published-mathematics test: OAI26lib at 25d68c0, unrefereed, carries 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11 (declarations opened); 2.8(b) and 1.4(c) are in neither development and cite no refereed source. Field: number theory. Authors: OpenAI, not the pull request's author. Fit: serves ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness.

## Not verifiable

- The route files of 2.9, 3.10 and 3.11 that were not among the texts available to this review (16 under PF, among them Rules, Value, Stable, Prices, Game, Reservoir, Books, Relocate; 10 under Aero, among them Board, Rent, Wire, Peak, Plain, Lift, Truss, Rig): the outlines of the T2 routes were not checked against them. The theorems they lead to were read (`exists_formula`, `engine`, `agree`, `Config.exists_costs`).
- ArithmeticTensorProductFormulaPartII §§3.4, 4.3, 4.5, 5.1, 5.3, 5.4 and 6.5: headings confirmed at the open head, text not opened; they enter only the T2 outlines.
- Whether the library builds without `sorry` or added axioms: the files were read as text and nothing was built; the README claims no more.

## Source issues

- none

## For the human reviewers

- Licence: `exists_isMean_of_tests` has the statement and the binder names `h0`, `hadd` of `exists_by_tests` in openai/math, lean/OAI/NumberTheory/RankCircuits/Mean.lean; the filed text reports that repository as Apache-2.0 with an unfilled copyright line.
- Licence: both sources (OAI26RHE, OAI26lib) are unpublished and machine-written; the README restates them and quotes no passage (14 passages compared).
