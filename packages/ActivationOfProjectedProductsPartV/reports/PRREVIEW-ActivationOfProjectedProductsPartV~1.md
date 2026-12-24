# Review of ActivationOfProjectedProductsPartV (pull request #8490 at 359a25d)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason. The three roadmaps that supply nearly every object the statements use are ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV. None of them is on main, in an open pull request or in the merge order. That leaves studios, problems, certificates, Light, banks and the activation inequality itself without an owner anyone can read. The checks pass only because the 102 citations of those roadmaps carry no section sign. The mathematics I could check holds: I compared every sampled section with the formal library and the manuscript, and recomputed every Check. There are three small corrections and no format notes. The order in which the family is ported is left to the human reviewers.

## R01 (P1) — The three roadmaps that supply nearly every object of the statements exist nowhere in the repository, so every headline is stated with objects nobody owns

No target of Layers 1–3 can be written or checked against its supplier. The statements take their objects from ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV:
- studios, problems, groupings, blocks and both kinds of certificate;
- prisms and Light, banks, beacons, coasts, cabins and Radar;
- traces, feet, bids and the entropy at a foot;
- the predicate "satisfies the activation inequality" that 3.14(c)–(f) conclude.

None of the three roadmaps is on main, in an open pull request, or in the merge order.

How I know:
- **The citations.** 14 of the 16 *Needs:* lines (all but those of 1.16 and 3.10; lines 79, 111, 155, 175, 212, 287, 310, 342, 380, 456, 495, 522, 562, 588) carry 102 citations of 33 distinct sections of these roadmaps, and the Dependencies paragraphs repeat all 102.
- **Where I looked.** Main has no folder for any of the three. The index of open roadmap pull requests has ActivationOfProjectedProductsPartIII (#8480) and this one, and no other part of the family. The merge order lists Part III and Part V but not Parts I, II and IV. On the board, each of the three has only its filed text and a design review that asks for changes.
- **Why the checks pass.** The citations are written without a section sign. On a copy of the README with the sign added to each, the section check reports 35 `UNRESOLVED` lines, each "no roadmap has that name".
- **The downstream-use check.** For 3.14(e), the filed headline, three clauses have no provider:
  - the studio (Part II §2.6(a));
  - the bank (Part IV §1.1(d));
  - the activation inequality itself (Part II §4.15(c)).
- **The description.** Its "Depends on" block lists five pull requests, none of them these three.

The smallest repair is a matter of order, not of text:
- This pull request (already a draft) waits until the three roadmaps are open pull requests or on main and stand before it in the merge order.
- Then the 102 citations take their section signs. On the board that form was settled as not actionable until the suppliers can be read, and I do not raise it again.
- The three roadmaps go into the "Depends on" block, and each cited clause is checked against their text.

Restating the three roadmaps here would re-plan them, so that is not the repair. Of the cited objects, only chunks and Wet (cited as Part II §4.14(d) in 1.3 and 1.5) have a readable statement today: ActivationOfProjectedProductsPartIII §2.18. Its scalar case (Σ_j R(x_0j) ≤ 4q·R(y_00)) and matrix case (n ≤ q²·l, l(α + β) ≤ m·β) agree with the uses in 1.5(d) and 1.3(e).

## C01 — The description says that everything outside the merge-order list is a consumer, and the head contradicts it

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." It also says that the check placing every supplier before its consumers in the merge order found no problem.

But ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are suppliers on 14 *Needs:* lines. They are neither on main nor in the "Depends on" block. That check, which keeps a roadmap from merging before the texts it cites, finds nothing only because those citations carry no section sign, so it does not read them as supplier edges; a reader of the description is told the order is safe when it is not.

Text that would be right: "It also cites ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV as suppliers on 14 of its 16 *Needs:* lines; they are not yet roadmaps of the repository, and this pull request cannot merge before them."

## C02 — Item 4 of 3.15 counts the copies of the standalone test as N; the manuscript takes kN

Item 4 (line 583) says "The N copies of its Definition 8.42 that share y are the repeats I here". Definition 8.42 of OAI26TSF (p. 203) takes kN copies with a common fresh y, as item 1 of the same list says. Here they correspond to the repeats I × Fin k with #I = N (3.13, 3.14(a)).

Would read: "The kN copies of its Definition 8.42, which share y, are the repeats I × Fin k here, with #I = N; the shards R are added (1.1)."

## C03 — The modular-prices hypothesis is called a deep term, but by the Conventions' own definition a deep term is one that another section discharges

The Conventions (line 21) define a deep term as "a hypothesis a filed statement carries and another section discharges", and then list the hypothesis of 3.14(f) that the scene has modular prices; line 560 repeats this. No section of the roadmap discharges that hypothesis (only WAPI is discharged, by PressureLawsAndTaggedPacketsPartIII §4.9(d)), and 3.14(f) is not a filed statement. So a reader looks for a discharge that does not exist.

Would read: "…; and the hypothesis of 3.14(f) that the scene has modular prices, which no section of this roadmap discharges."

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), (c) repetition | R, W singletons, M ≥ 1; W = ∅ | load #W·Σmass ≤ M·Σmass; claim 1·1·c = c; W = ∅: no indices, 0 = #R·0·c | holds; library Activates.repeatOn needs Nat.card W ≤ M, same | none |
| 1.1 edges | multipliers shared across shards | load at y becomes #R·#W·Σmass, needs #R·#W ≤ M; README needs #W ≤ M | README = library edge (x.1 = z.1, y.1 = z.1, x.2.1 = z.2.1) | none |
| 1.2 good grid | q = 10⁻⁶, P = 10⁶, t = 1 | V = 10⁶, U = 2·10⁶, H = 2·10¹²; (H+U)U = 4·10¹⁸+4·10¹² > 4·10¹⁸; ×(1−3q) ≈ 4·10¹⁸−8·10¹² | Check true; slack 1 − 3q needed | none |
| 1.2 route (iv) | Lane nonempty | (1+load)(1−100q)x₀ = (1−50q)(1+load)x₀ − 50q(1+load)x₀, last ≥ 1 as qx₀ ≥ q⁻² | holds; matches Grid.round hypotheses | none |
| 1.3(a) grid labels | H=1, U=2, V=3, λ=(0,5), r=1 | kx 1, kz 2, left (0,2), right (1,1); knots 1/4, 1/3, gap 1/12 ≤ 5/12; slope 1/2 | matches Ink.lean x, z, left, right, slope | none |
| 1.3(a) intercept | U=3, r=1, p=0.05 | with fee: 0, −0.0778, −0.1444; without: 0, 0.0333, −0.0333 | Check true, wrong model picks knot 1/3 | none |
| 1.3(f) fuel | products over {∗}⊔ι | U^n_ax·ΠwX = r^n·Πw; (1−1000q)(1−200q)(1−q)² ≈ 1−1202q ≥ 1−10⁴q | holds | none |
| 1.4 light (headline) | certificate without blocks | claim 0; empty prism valid for c ≤ 0 only | rests on Part IV §3.9, unreadable | R01 |
| 1.5(b) collar | K=[−1,1], ℓ=1, h=q=1/10 | exact 0.0707107/0.9975 = 0.070888; library 0.0707107/1.1025 = 0.064137; asked 0.042426 | 0.042426 < 0.064137 < 0.070888; spot_offers same hypotheses | none |
| 1.5(a) h ≤ 0 | h = −1, 0 | cuff empty; cuff in {p_∗ = ℓ}; interior ∅ in both | holds; spot_good: 0 < c, h ≤ 1, v ∈ cone | none |
| 1.5(c) every σ | arbitrary interior σ_i | at (0, 1−δ, δ) image dir((1−δ)u+δu′) interior, independent of σ; compactness gives ε | general form true; library fixes one σ | none |
| 1.16 Λ-mass | ι=∅, (1,2); d=1, K=[0,1]; ℓ=h=1 | 1−1/2 = 1/2; 0.353553·1/2 = 0.176777 = direct integral; 2−2/3 = 4/3 = 1/(1−1/4) | agree; length for mass gives 1/2, whole slab | none |
| 2.6(c), (d) | ι=∅, X={x}, Y={y} | cap 2·log2·D/Z = two post rates log2·D/Z | matches Crowd.base (every real d), high_bound (ρ ≥ 0) | none |
| 2.7 mesh | K=[−1,1], L₁=[0,2], L₂=[−3,−1/2] | cuts at 0 and −1/2: {[−1,−1/2],[−1/2,0],[0,1]}; [−1,0] meets cone(L₂) | apart, covering, facing; matches mesh_sector | none |
| 2.8 guard depth | face −p_∗, d > 0 | dab = −(log2/d)·p_∗, value −log2/d < 0 on dir(x) | needs Part IV §4.14(a), unreadable | R01 |
| 2.9(c), (d) arithmetic | beat = log2/8 ≈ 0.0866434 | toll/Z ≤ ρ·act − (credit−toll)/Z ⇔ credit/Z ≤ ρ·act; beat·c/Z ≤ (beat/D)·act ⇔ c·D/Z ≤ act | holds; library call [WAPI] (bank) : Call E | none |
| 2.9(a) ordered pairs | one edge (x, y, z) | raw = f_x·f_y; both orders 2·f_x·f_y = 0 in ℤ/2 | Check discriminates | none |
| 2.9(e) calls (headline) | studio with bank arena at v | Call(E) ← 2.9(d) + PressureLawsAndTaggedPacketsPartIII §4.9(d) | composition sound; Light, bank unowned | R01 |
| 3.10(a)–(c) | ℤ/8, x = 6, 5 | 6 → (0,1,1), MSB-first 3; 2·5 = 2 = 2+0; 4·5 = 4 = 0+lift(1) | holds; finFunctionFinEquiv.symm 6 = ![0,1,1] by decide | none |
| 3.10(d) base N | ℤ/9, x = 7; k = 0 | 7 = 1+2·3; lift 2+lift 2 = 12 = 3 = lift(2+2); ℤ/1 zero ring | holds; k ≥ 1 needed; ![1,2] by decide | none |
| 3.11(c) depths | share q_∗ = a | d(1−a)+(d+1/a)a = d+1 ≥ d+ρ iff ρ ≤ 1; with d+1: only d+a | holds; both hypotheses used | none |
| 3.12(f) exchange | a=1/2, d=0, ρ=1 | (d+D′)(H+cap)+ρ·act ≤ β+d·cap+2D′·cap ⇒ act ≤ β+2cap−2H | holds; Check true | none |
| 3.13(b) release | k=3; T=2, b = 1/2, 3/4 | times 6,4,2; (T+2)(1−b) vs (1−b)T+1: 2 = 2; 1 < 1.5 | b ≤ 1/2 needed; total 2k+1−(b−a)T ≥ 2k+1−(b−a)2k | none |
| 3.14(a) cap | ι=∅, singletons, k=3 | cap(Â) = 4·log2·D/Z = xCap 3·log2·D/Z + yCap log2·D/Z | matches Pack.cap | none |
| 3.14(b) | a=b=1/4, k=2; (b−a)2k = 1 | factor 1, loss 8; at narrow limit LHS 0 ≤ RHS | matches Spirit.lower, val, Ready (b ≤ 1/2, k > 0) | none |
| 3.14(c)–(f) (headline) | F = ℚ(2^(1/3)) | x³−2 separable; ℂ_2 closed, char 0: 3 embeddings | composition sound; studio, bank, predicate unowned | R01 |
| 3.15 comparison | Prop 8.43, Def 8.42, p. 203 | factor (1−(b−a)(k−1)/(1−b))₊, (Act∗−L/a)/N; kN copies vs item 4's N | items 1–3, 5–7 true; item 4 miscounts | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 1.1 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.2 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 1.3 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.3 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.3 | ActivationOfProjectedProductsPartIV 3.10 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.4 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.4 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 1.5 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.5 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.5 | ActivationOfProjectedProductsPartIV 3.10 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 1.16 | PressureLawsAndTaggedPackets §1.2 | yes (its open pull request head) | yes: Λ and slab masses | for the first Check only |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes (its open pull request head) | yes: fresh sector station on α |  |
| 2.6 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 1.2 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 5.12 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProducts 5.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartII 1.18 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.6 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 2.7 | ActivationOfProjectedProductsPartII 3.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.7 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | yes (its open pull request head) | yes: configurations, holding, records |  |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (its open pull request head) | yes: costs over (S, K), flavours, shift law |  |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (its open pull request head) | yes: stations, reels, prices at a flavour, labs, kits |  |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 2.8 | ActivationOfProjectedProducts 1.2 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProducts 2.4 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProducts 4.10 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartII 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartII 1.2 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartIV 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartIV 4.16 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.8 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id; for the second Check only |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | yes (its open pull request head) | yes: world rules, tag rule, WAPI |  |
| 2.9 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (its open pull request head) | yes: costs over (S, K), flavours, shift law |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes (its open pull request head) | yes: arenas for C at v (b) |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (its open pull request head) | yes: WAPI holds (d) |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 2.9 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProducts 4.10 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProducts 5.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 1.2 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 4.16 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 2.9 | ActivationOfProjectedProductsPartIV 4.17 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (its open pull request head) | yes: sectors, cones, angular mass, polar form of Λ, charts (f) |  |
| 3.11 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.11 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 4.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.12 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 2.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 2.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 3.12 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.13 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes (its open pull request head) | yes: world rules, tag rule, WAPI |  |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (its open pull request head) | yes: costs over (S, K), flavours, shift law |  |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | yes (its open pull request head) | yes: modular prices (e) |  |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes (its open pull request head) | yes: arenas for C at v (b) |  |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (its open pull request head) | yes: WAPI holds (d) |  |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | yes (its open pull request head) | yes: scenes with modular prices |  |
| 3.14 | ActivationOfProjectedProducts 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProducts 3.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProducts 3.7 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProducts 3.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProducts 4.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartII 4.14 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartII 4.16 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartIV 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartIV 2.8 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.14 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.15 | ActivationOfProjectedProductsPartII 4.15 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.15 | ActivationOfProjectedProductsPartIV 3.9 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.15 | ActivationOfProjectedProductsPartIV 3.11 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |
| 3.15 | ActivationOfProjectedProductsPartIV 3.13 | no: not on main, no open pull request, not in the merge order | not verifiable | R01; bare id |

- Source locators checked against the text: the 12 OAI26TSF locators of 3.15:
  - Definitions 8.41, 8.42 and Proposition 8.43, p. 203;
  - Theorem 8.45, p. 204;
  - the depths a_i = (k − i)/(1 − b) of §8.6.1, p. 206;
  - Definition 8.61 and Assumption 8.62, p. 222;
  - §9.5, from p. 262, with the check of Assumption 8.62 on p. 264;
  - §14.2 and Theorem 14.1, p. 387, with U = ⌊(1+t)S⁴⌋, V = ⌊S⁴⌋ and H′ = ⌊S⁷⌋ on pp. 389–390; the proof ends on p. 391.

  The printed page equals the page position (the running head reads 204 on the 204th page). Also 28 OAI26lib files of Apex at commit 25d68c0, with the declarations named by the Locators lines of the 15 sampled sections opened.
- Library declarations opened at the pins by `#check`: Mathlib `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `finProdFinEquiv_apply_val`, `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`, `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow`, `Function.Embedding.nonempty_of_card_le`, `IsCompact.eventually_forall_of_forall_eventually`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero` and `IsAlgClosed.lift`, all with the forms the README states. Tau Ceti `TauCeti.zmodAddMulEquiv` and `TauCeti.zmodAddMulEquiv_symm_apply` (Data/ZMod/AddMulEquiv.lean). Three `decide` examples on `finFunctionFinEquiv` elaborate.
- Cross-roadmap citations resolved:
  - 126 citations on the *Needs:* lines: 24 to the five open supplier heads, all found and stating what is used; 102 to the three family roadmaps, found nowhere (R01).
  - Citations in prose, all found: PressureLawsAndTaggedPacketsPartV §§3.7 and 4.8(b), BooleanCircuitsAndBitArithmetic §4.1, ConvexAnalysisAndDuality Layer 1 (§§1.1–1.4 on main), ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1, ActivationOfProjectedProductsPartIII §2.18.
  - Consumers: TateShafarevichFiniteness (on main) and RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open, #7620, #7622) do not cite this roadmap, as the README says.
- Automatic checks:
  - The dependency check: `depcheck: 116 roadmaps, 519 edges, 0 problem(s)`.
  - The section check: `sections: 0 finding(s)`. With signs on the family citations it gives 35 `UNRESOLVED` lines, "no roadmap has that name".
  - Nothing changes outside the folder.
  - `lake env lean` on Suggested.lean prints nothing: it has no declaration, so there is no `sorry` and no signature to compare by `#check @name`. The docstring's reason that no headline is statable holds: the pins have no sector, studio, prism or activation carrier, and none of the three suppliers has a Lean file.
- Filed text: one target (board issue 41539), its 15 numbered sections and preamble paragraphs compared; departures: none. Beyond the filed text: 1.16, 2.9(e), 3.10(d), 3.14(e) and (f), and the Conventions' witnesses, each checked above. The filed §7 need on ConvexAnalysisAndDuality is carried in prose and under "Compared only", since its route does not use it.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartIII; the main and results lists are empty. What is shared:
  - sectors, Λ and fresh sector stations are owned by PressureLawsAndTaggedPacketsPartIV §§5.10–5.11 and cited;
  - the Λ-mass between two levels (1.16) is owned here, with the sentence placing it in that roadmap's Layer 5, since that supplier is still a pull request;
  - chunks and Wet are stated by ActivationOfProjectedProductsPartIII §2.18 and cited here to the absent Part II (R01);
  - the cabins of PressureLawsAndTaggedPacketsPartV §3.7 are another object.
- Downstream use: 3.14(e) (the filed headline), 8 clauses:
  - studio → ActivationOfProjectedProductsPartII §2.6(a), absent;
  - number field → Mathlib `NumberField`;
  - costs over (S, F) → PressureLawsAndTaggedPacketsPartII §1.3;
  - v : F → ℂ_2 → Mathlib `PadicComplex`;
  - arena at v → PressureLawsAndTaggedPacketsPartIII §1.2(b);
  - bank → ActivationOfProjectedProductsPartIV §1.1(d), absent;
  - the activation inequality → ActivationOfProjectedProductsPartII §4.15(c), absent;
  - WAPI discharged → PressureLawsAndTaggedPacketsPartIII §4.9(d).

  Downstream use: 3.14(f) (what the hosts of SimultaneousArithmeticRealization carry), 5 clauses:
  - scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e);
  - number field → Mathlib;
  - costs with bank arenas at every embedding → ActivationOfProjectedProductsPartIV §2.8(b), absent;
  - embedding into ℂ_2 → `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`;
  - conclusion → 3.14(e).

  Downstream use: 2.9(e), 4 clauses:
  - crowds and activation → 2.6, on ActivationOfProjectedProducts §§4.9, 4.11, 5.12, absent;
  - Light → ActivationOfProjectedProductsPartIV §3.9(e), absent;
  - bank → its §1.1(d), absent;
  - WAPI → PressureLawsAndTaggedPacketsPartIII §4.9(d).

  No trial statement of these in Lean could be written: the carriers are missing.

Source independence: 13 passages compared with 2 sources, none shared beyond runs of at most six words that name objects ("the outputs read at depth one"):
- in OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, Assumption 8.62, the depths of §8.6.1 and the sizes in the proof of Theorem 14.1;
- in OAI26lib, the docstrings of Cloning, Grid, Ink.select, knot, Ready and hospitality.

Largest share: OAI26lib, 15 of 16 Locators lines. Contents compared with OAI26lib and with OAI26TSF §§8.6, 8.7 and 14.2: independent. OAI26lib has no table of contents. Its folders ACT and Hop, Relay and Leak fall into Layers 1, 2 and 3 as the filed text's layers do: not one to one, since Layer 1 joins two folders, and Layer 3 follows Layers 1 and 2 as the needs of 3.14 force.

Research link: Layers 1–3 prove the formal library's counterpart of Proposition 8.43 with Assumption 8.62 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*: the activation inequality that the collection's assemblies for zeros and ranks of elliptic curves and for finite Ш carry. This rests on the README Summary and OAI26TSF pp. 203, 222 and 264.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets published mathematics, personal mathematics, and importance and fit: the headlines are openai/math declarations at 25d68c0 (ACT.Activates.light, Hop.Activates.light, call, Call.spirit, hospitality), read; OAI26TSF and OAI26lib are unrefereed, by OpenAI. Field: number theory. No author matches CBirkbeck.

## Not verifiable

- Every clause of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV that the README uses: no text in the repository or an open pull request, only filed texts on the board. This covers the 102 citations and the Checks of 1.4, 2.6 and 2.8 that rest on Part IV §§1.1(a), 3.9 and 4.14(a).
- The sentence of Downstream consumers that the hosts section of SimultaneousArithmeticRealization uses 3.14 on its *Needs:* line: that roadmap is a board design with no readable README. Its filed text does make the activation inequality a field of its hosts.
- The route of 3.14(f) through Part IV §2.8(b): the library proves the composition only for the star scene (Hospitality.lean, hospitality, from a hypothesis `Star.Goal`).

## Source issues

- none

## For the human reviewers

- Porting order: 102 *Needs:* citations of this pull request go to ActivationOfProjectedProducts and its Parts II and IV. All three are board designs whose reviews ask for changes, and none is in the merge order. The pull request cannot merge before them; deciding the order of porting is yours.
