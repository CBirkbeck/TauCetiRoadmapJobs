# Review of ActivationOfProjectedProductsPartV (pull request #8490 at d6fc2f4)
**Verdict:** accepted

**Summary.** Accepted: this review has no finding of its own; the previous review's one finding (ActivationOfProjectedProducts and its Parts II and IV exist nowhere in the repository) is deferred on the board's record and still stands, and its three small corrections are repaired. The mathematics that can be checked holds: every Check was recomputed, the 15 sampled sections agree with the formal library's declarations and their hypotheses, and the 12 manuscript locators of 3.15 are right. There is one small correction and no format note. The human reviewers decide when this pull request may merge relative to the three absent suppliers.

## Deferred findings

- D01 — stands

## C01 — The Downstream consumers say that ActivationOfProjectedProductsPartIII names five sections of this roadmap; at its open head it names none

A reader who follows the sentence to Part III looks for citations that are not there. Under "Downstream consumers" (line 608) the README says "ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIII and ActivationOfProjectedProductsPartIV name 1.4, 1.5(e), 2.9(d), 3.14(c) and 3.14(d) in prose", and the Numbering paragraph of the Conventions (line 22) says that the other parts of the family cite its sections as §1–§15. ActivationOfProjectedProductsPartIII, the one of the four that can be read (an open pull request), mentions this roadmap twice (its Summary, and its Scope under what it leaves to Parts IV and V), each time as "the planned ActivationOfProjectedProductsPartV" that carries a bank at the prime 2 to the inequality, with no section number.

The sentence would be true as: "The other parts of the family name this roadmap as the end of the chain by which the activation inequality of ActivationOfProjectedProductsPartII §4.15(c) is proved; where they name its sections, these are 1.4, 1.5(e), 2.9(d), 3.14(c) and 3.14(d)." No stated result is touched.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now reads "It also cites ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV as suppliers on 14 of its 16 *Needs:* lines. These three are not yet roadmaps of the repository … and this pull request cannot merge before them", and the sentence that called everything else a consumer is gone.
- C02 — repaired. Item 4 of 3.15 (line 583) reads "The kN copies of its Definition 8.42, which share y, are here the repeats I × Fin k of Â, with #I = N"; OAI26TSF Definition 8.42 (p. 203; OAI26TSF line 10114) takes kN copies with a common fresh y.
- C03 — repaired. The Conventions (line 21) read "The hypothesis of 3.14(f) that the scene has modular prices is not a deep term: no section of this roadmap discharges it", and the paragraph after the route of 3.14 (line 560) agrees.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), (c) repetition | R, W singletons; W = ∅; multipliers shared across shards | load #W·Σmass ≤ M·Σmass; claim 1·1·c; ∅: 0 = #R·0·c; shared: needs #R·#W ≤ M | holds; library Activates.repeatOn (both) asks Nat.card W ≤ M | none |
| 1.2 good grid (opened for 1.3, 1.4) | q = 10⁻⁶, P = 10⁶, t = 1 | V = 10⁶, U = 2·10⁶, H = 2·10¹²; (H+U)U = 4·10¹⁸ + 4·10¹²; ×(1−3q) = 4·10¹⁸ − 8·10¹² ≤ 4·10¹⁸ | route (i)–(iv) rederived; slack needed | none |
| 1.3(a) grid labels | (H, U, V) = (1, 2, 3), λ = (0, 5), r = 1; U = 3, p = 0.05 | kx 1, kz 2, left (0, 2), right (1, 1); knots 1/4, 1/3; scores 0, −0.0778, −0.1444 vs 0, 0.0333, −0.0333 | holds; without intercept knot 1/3 wins | none |
| 1.3(b), (c), (f) | widths, centres, fuel | wX + wY = (1+t)wX = wZ; (1+t)r·w/(2U) < w/(2V); (1−1000q)(1−200q)(1−q)² ≥ 1 − 1202q ≥ 1 − 10⁴q | holds; rate_X/rate_Y = load(B) | none |
| 1.4 light from a matrix certificate (headline) | certificate without blocks | claim 0; c·h ≤ (1−10⁴q)·log 2·Σclaim·h ≤ (1−1000q)·log 2·Σfuel | library ACT.Activates.light: Activates A 1 claim → Light A claim; Light itself unreadable (D01) | none |
| 1.5 collars (headline (e)) | K = [−1, 1], ℓ = 1, h = q = 1/10; h ≤ 0 | exact 0.070888; library bound 0.064137; asked 0.042426; Σrx ≤ q·ry; (1−1000q)(1−4q) ≥ 1 − 1004q | holds; spot_good: 0 < c, h ≤ 1, v ∈ cone; spot_offers: 0 < h ≤ q ≤ 1/10 | none |
| 1.16 Λ-mass between levels | ι = ∅, (1, 2); d = 1, K = [0, 1]; ℓ = h = 1 | 1 − 1/2 = 1/2; (1/(2√2))·(1/2) = 0.176777 = direct integral of (1/2)·abs(p)⁻³; 2 − 2/3 = 4/3 | holds; length for mass gives 1/2, the whole slab | none |
| 2.6 crowds and calls | ι = ∅, X = {x}, Y = {y}; no wires | cap = 2·log 2·D/Z = sum of two post rates; no wires: 0 ≤ 0 | library base (every d), price_zero and high_bound (0 ≤ ρ), Call as stated | none |
| 2.7 meshing | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2] | faces −p₁ and p₁ + p_∗/2 cut at 0 and −1/2: three pieces; [−1, 0] meets cone(L₂) without being inside | apart, covering, facing; library mesh_sector same statement | none |
| 2.8 comparison and relay | guard hypotheses; α | library offer_guard: 0 < d, 0 ≤ t i; station_price: Radar, kit, good x held at core(m); station on finite nonempty Ω with onto port | statements agree; dab value −log 2/d rests on Part IV §4.14(a) (D01) | none |
| 2.9 answer, credit, call (headline (e)) | arithmetic; one edge | toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; beat = 0.0866434; both orders give 2·f_x·f_y = 0 | library credit, answer, call [WAPI] (bank) : Call E agree; (e) = (d) + WAPI holds | none |
| 3.10 digits | ℤ/8: x = 6, 5; ℤ/9: x = 7; k = 0 | 6 ↦ (0, 1, 1) and 7 ↦ (1, 2) by `decide`; 2·5 = 2 = 2 + 0; 4·5 = 4 = 0 + 4; 6 + 6 = 3 = lift(1) | holds in every base; k ≥ 1 needed for injectivity | none |
| 3.11(c) recovery | share q_∗ = a | d(1−a) + (d + 1/a)a = d + 1 ≥ d + ρ iff ρ ≤ 1; at depth d + 1 only d + a | holds; library recover: 0 < a, Range a (1−a), ρ ≤ 1 | none |
| 3.12 trays, exchange | a = 1/2, d = 0, ρ = 1 | (d+D′)(H + cap) + ρ·act ≤ β + d·cap + 2D′·cap ⇒ act ≤ β + 2cap − 2H | holds; library exchange: 0 < a, 0 ≤ ρ ≤ 1, 0 ≤ d, disjoint roots | none |
| 3.13 release | k = 3; time 2 at b = 1/2 and 3/4 | times 6, 4, 2; 4·(1/2) = 2 = 1 + 1; 4·(1/4) = 1 < 1.5; total 2k + 1 − (b−a)·time ≥ 2k + 1 − (b−a)2k | holds; b ≤ 1/2 needed; library release same depths | none |
| 3.14(a)–(c) (headline) | a = b = 1/4, k = 2; ι = ∅, k = 3 | factor 1, loss 8; cap(Â) = 4·log 2·D/Z = 3 + 1; ρ ∈ [0, 1] by Ready.narrow (b−a)2k ≤ 1 | library glow, play, Call.spirit, Ready, val, Spirit agree clause by clause | none |
| 3.14(d)–(f) (headline) | F = ℚ(2^(1/3)); any number field | x³ − 2 separable: 3 embeddings; `IsAlgClosed.lift` gives K →+* ℂ_[2] for every number field K (elaborated) | compositions sound; bank and Part IV §2.8(b) unreadable (D01) | none |
| 3.15 comparison | Definitions 8.41, 8.42, Proposition 8.43, §8.6.1, 8.61, 8.62, §9.5, Theorem 14.1 | factor (1 − (b−a)(k−1)/(1−b))₊, difference over N; kN copies; a_i = (k−i)/(1−b); hA(1−A/M); U = ⌊(1+t)S⁴⌋, V = ⌊S⁴⌋, H′ = ⌊S⁷⌋ | all seven items agree with the manuscript | none |
| Downstream consumers, the family | ActivationOfProjectedProductsPartIII at its open head | two mentions of this roadmap, as "planned", no section number | sentence inaccurate for Part III | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 1.1 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 1.2 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 1.3 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 1.3 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 1.3 | ActivationOfProjectedProductsPartIV 3.10 | no: not on main, no open pull request | not verifiable | D01 |
| 1.4 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 1.4 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 1.5 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 1.5 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 1.5 | ActivationOfProjectedProductsPartIV 3.10 | no: not on main, no open pull request | not verifiable | D01 |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 1.16 | PressureLawsAndTaggedPackets §1.2 | yes (open pull request head) | yes: Λ, slab masses; band (1, 2) has mass 1/2 | for the first Check only |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes (open pull request head) | yes: the fresh sector station on a finite nonempty α, slope mass(K)·log #α |  |
| 2.6 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 1.2 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 5.12 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProducts 5.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartII 1.18 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 2.6 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 2.7 | ActivationOfProjectedProductsPartII 3.11 | no: not on main, no open pull request | not verifiable | D01 |
| 2.7 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | yes (open pull request head) | yes: configurations, holding, records, shifts, pull-backs |  |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open pull request head) | yes: costs over (S, K), flavours, the shift law |  |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open pull request head) | yes: clocks, horizon, reels, trials, stocks with onto port, stations, labs, kits |  |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 2.8 | ActivationOfProjectedProducts 1.2 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProducts 2.4 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProducts 4.10 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartII 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartII 1.2 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartIV 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartIV 4.16 | no: not on main, no open pull request | not verifiable | D01 |
| 2.8 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request | not verifiable | D01; for the second Check only |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | yes (open pull request head) | yes: the world rules, the tag rule, WAPI |  |
| 2.9 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open pull request head) | yes: costs over (S, K), flavours, the shift law |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes (open pull request head) | yes: arenas for C at v (b) |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open pull request head) | yes: WAPI holds (d) |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 2.9 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProducts 4.10 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProducts 5.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 1.2 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 4.16 | no: not on main, no open pull request | not verifiable | D01 |
| 2.9 | ActivationOfProjectedProductsPartIV 4.17 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open pull request head) | yes: sectors, faces, cones (a), angular mass and null boundaries (b), polar form of Λ (c), charts (f) |  |
| 3.11 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 3.11 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.12 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request | not verifiable | D01 |
| 3.13 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes (open pull request head) | yes: the world rules, the tag rule, WAPI |  |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open pull request head) | yes: costs over (S, K), flavours, the shift law |  |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | yes (open pull request head) | yes: modular prices of a scene (e) |  |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes (open pull request head) | yes: arenas for C at v (b) |  |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open pull request head) | yes: WAPI holds (d) |  |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | yes (open pull request head) | yes: scenes with modular prices, recalled |  |
| 3.14 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartIV 2.8 | no: not on main, no open pull request | not verifiable | D01 |
| 3.14 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.15 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request | not verifiable | D01 |
| 3.15 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request | not verifiable | D01 |
| 3.15 | ActivationOfProjectedProductsPartIV 3.11 | no: not on main, no open pull request | not verifiable | D01 |
| 3.15 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request | not verifiable | D01 |

- Source locators checked against the text: 12 of OAI26TSF (Definitions 8.41 and 8.42 and Proposition 8.43 on p. 203, Theorem 8.45 on p. 204, §8.6.1 from p. 205 with the depths on p. 206, Definition 8.61 and Assumption 8.62 on p. 222, §9.5 from p. 262 with the check on p. 264, §14.2 and Theorem 14.1 on pp. 387–388, the proof to p. 391, the sizes on pp. 389–390); the printed page is the page position.
- OAI26lib at commit 25d68c0: 30 files of Apex opened; every declaration name on the 15 Locators lines exists in the file named, none of the files has a `sorry`, and the statements of the theorems named in the table were read with their hypotheses.
- Library declarations opened at the pins by `#check`: 13 Mathlib names of the README (`finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `finProdFinEquiv`, `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`, `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow` in Mathlib/Algebra/Order/Ring/Pow.lean, `Function.Embedding.nonempty_of_card_le` in Mathlib/Data/Fintype/EquivFin.lean, `IsCompact.eventually_forall_of_forall_eventually`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsAlgClosed.lift`) and Tau Ceti `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean); all have the forms the README states.
- Cross-roadmap citations resolved: 126 on the *Needs:* lines (24 to the five open supplier heads, all found and stating what is used; 102 to the three family roadmaps, found nowhere, D01); in prose BooleanCircuitsAndBitArithmetic §4.1, ConvexAnalysisAndDuality Layer 1, ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1, PressureLawsAndTaggedPacketsPartV §§3.7 and 4.8, ActivationOfProjectedProductsPartIII §2.18, all found.
- Automatic checks: the dependency check prints `depcheck: 117 roadmaps, 526 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`; nothing changes outside the folder; `lake env lean` on TauCetiRoadmap/ActivationOfProjectedProductsPartV/Suggested.lean prints nothing (the file has no declaration, so no `sorry`, no signature to compare and nothing for the one-tactic probe). No fingerprint changes.
- Filed text: 15 sections compared, with the four preamble paragraphs of board issue 41539; departures: none. Item 4 of the filed §15 is carried as corrected (kN copies; the filed "N copies" contradicts OAI26TSF Definition 8.42). Beyond the filed text: 1.16, 2.9(e), 3.10(d), 3.14(e), (f) and the Conventions' witnesses, each in the table.
- Headline theorems: light from certificates (1.1, 1.4, 1.5(e)), calls from a bank (2.9(d), (e)), the activation inequality (3.14(c)–(f)). None is statable at the pins (no sector, problem, studio, prism, arena or trace carrier in Mathlib or Tau Ceti), and the module docstring names each with what it lacks. The pull request's title and description agree with the head.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.

Overlap check: read PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartIII (the lists for main and for results are empty); sectors, Λ and fresh sector stations are PressureLawsAndTaggedPacketsPartIV's (§§5.10, 5.11) and cited; the Λ-mass between two levels (1.16) is owned here with the sentence placing it in that roadmap's Layer 5; chunks and Wet are stated by ActivationOfProjectedProductsPartIII §2.18, which itself assigns them to the planned Part II; the cabins and Digits of PressureLawsAndTaggedPacketsPartV are other objects. A search of the open roadmaps and main for cuffs, crowds, calls, meshing and the digit statements found no second owner.

Downstream use: 3.14(e) (the filed headline), 8 clauses: studio → ActivationOfProjectedProductsPartII §2.6(a) (absent, D01); number field → Mathlib `NumberField`; costs over (S, F) → PressureLawsAndTaggedPacketsPartII §1.3; v : F → ℂ_2 → Mathlib `PadicComplex`; arena at v → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → ActivationOfProjectedProductsPartIV §1.1(d) (absent, D01); the activation inequality → ActivationOfProjectedProductsPartII §4.15(c) (absent, D01); WAPI discharged → PressureLawsAndTaggedPacketsPartIII §4.9(d).

Downstream use: 3.14(f) (what the hosts of SimultaneousArithmeticRealization carry), 5 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field → Mathlib; costs with bank arenas at every embedding → ActivationOfProjectedProductsPartIV §2.8(b) (absent, D01); an embedding into ℂ_2 → `IsAlgClosed.lift` with `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (elaborated in a trial statement); conclusion → 3.14(e).

Downstream use: 2.9(e), 4 clauses: crowds and activation → 2.6; Light → ActivationOfProjectedProductsPartIV §3.9(e) (absent, D01); bank → its §1.1(d) (absent, D01); WAPI → PressureLawsAndTaggedPacketsPartIII §4.9(d). No trial statement of the three could be written in Lean beyond the embedding: the carriers are missing.

Source independence: 14 passages compared with 2 sources, none shared beyond runs of at most six words that name objects (in OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, Assumption 8.62, the depths of §8.6.1, the sizes in the proof of Theorem 14.1; in OAI26lib: the docstrings of Cloning, cuff, Valid.works, ACT.Activates.light, guard, time and Call.spirit); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26lib's folders and OAI26TSF §§8.6, 8.7 and 14.2: independent (Layer 1 joins the folders ACT and Hop, and Layer 3 follows Layers 1 and 2 because 3.14 needs 1.1, 1.4, 1.5 and 2.9).

Research link: Layers 1–3 prove the formal library's counterpart of Proposition 8.43 with Assumption 8.62 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*: the activation inequality carried by the collection's assemblies for zeros and ranks of elliptic curves and finite Ш. Rests on the README Summary and OAI26TSF pp. 203, 222, 264.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets published mathematics, personal mathematics, and importance and fit: the headlines are openai/math declarations at 25d68c0 (ACT.Activates.light, Hop.Activates.light, call, Call.spirit, hospitality), read; OAI26TSF and OAI26lib are unrefereed, by OpenAI. Field: number theory. No author matches CBirkbeck.

## Not verifiable

- Every clause of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV that the README uses: no text on main or in an open pull request (D01). This covers the 102 citations and the Checks of 1.4, 2.6 and 2.8 that rest on Part IV §§1.1(a), 3.9 and 4.14(a).
- The sentence of Downstream consumers that the hosts section of SimultaneousArithmeticRealization uses 3.14 on its *Needs:* line: that roadmap has no README on main or in an open pull request.
- The route of 3.14(f) through Part IV §2.8(b): the library makes that composition only for the star scene (Hospitality.lean, hospitality, from the hypothesis Star.Goal).

## Source issues

- none

## For the human reviewers

- D01 stands at this head: 102 *Needs:* citations go to ActivationOfProjectedProducts and its Parts II and IV, which are neither on main nor open pull requests nor in the merge order. When this pull request may merge relative to them is yours to decide.
