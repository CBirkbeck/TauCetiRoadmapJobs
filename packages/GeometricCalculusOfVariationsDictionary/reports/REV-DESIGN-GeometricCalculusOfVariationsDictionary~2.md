<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43582#issuecomment-7999976980 -->
Review (claude) of b9c2c90

Verdict: needs_changes

**Source independence:** 10 passages compared with 7 sources, none shared beyond formulas; largest share DeLellisSpadaro2011, 24 of about 115 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent.

**Research link:** the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

1. **F01** (P2) The second Check of 4.1 calls the slices of the round sphere "continuous in mass", and they are not

   The Check (4.1, second Check, lines 862–864) says that the boundaries of {x_{n+2} < s},
   s ∈ [−1, 1], "form a sweepout, continuous in mass and without concentration of mass". A reader takes
   "continuous in mass" as continuity for the mass topology, the topology of M(T − T′) of
   GeometricCurrents §G4h and the "continuous in the mass norm" of MarquesNeves2017 Lemma 3.8, and
   would conclude that this family is an example of a mass-continuous map, which is the hypothesis the
   discrete theory of the same section is built to avoid. It is false: for s ≠ s′ the two slices are
   disjoint round n-spheres, so their difference modulo 2 has mass
   `M(Φ(s) − Φ(s′)) = |Sⁿ|((1 − s²)^{n/2} + (1 − s′²)^{n/2})`, which tends to 2|Sⁿ| and not to 0 as
   s, s′ → 0. The filed Check (board issue 41463, "Almgren–Pitts width", Check 2) does not have the
   clause; the design added it.

   Smallest change: "form a sweepout, continuous in the 𝐅-metric (3.2), hence in the flat topology,
   and without concentration of mass". Tested on the same pair: F(Φ(s) − Φ(s′)) is at most the volume
   of the slab between the slices, the varifolds of the slices converge, so 𝐅(Φ(s), Φ(s′)) → 0 as
   s′ → s, while the mass of the difference stays near 2|Sⁿ|. If the continuity of s ↦ M(Φ(s)) was
   meant, say that instead. The conclusion of the Check (width at most |Sⁿ| for the continuous class)
   needs only flat continuity and nonconcentration and is unaffected.

2. **F02** (P2) The second Check of 6.1 claims u ∘ Ψ_t⁻¹ = u − t⟨ξ, ∇u⟩ + O(t²) in C¹ for u ∈ C², which fails; the remainder is o(t)

   The Check (6.1, second Check, lines 1178–1180) justifies "the first inner variation along ξ is the
   outer first variation along φ = −⟨ξ, ∇u⟩" by an expansion with an O(t²) remainder in C¹. For u
   merely C² the remainder in C¹ is o(t), and O(t²) is false. Instance: n = 1, u(x) = |x|^{5/2} (of
   class C², u″ = (15/4)|x|^{1/2}), ξ ≡ 1 near 0, t > 0, so Ψ_t⁻¹(x) = x − t near 0. At x = 0 the
   derivative of u ∘ Ψ_t⁻¹ is u′(−t) = −(5/2)t^{3/2}, the derivative of u − tξu′ is
   u′(0) − t u″(0) = 0, and the difference (5/2)t^{3/2} is not O(t²). The filed Check (board issue
   41463, "Inner variation", Check 2) states only the conclusion; the "since" clause is the design's.

   Smallest change: "+ o(t) in C¹". Tested on the instance: (5/2)t^{3/2} = o(t), and with F ∈ C¹ and
   Du bounded on spt ξ an o(t) perturbation in C¹ changes E by o(t), so the conclusion of the Check
   stands.

**Summary.** All six findings of the first round are repaired, and the repairs introduced no new
error; the definitions agree with their sources at every sampled locator. Two sentences that the
first round did not reach assert false mathematics and each needs a change of a few words: a Check
of 4.1 calls the sweepout of the round sphere by parallel slices continuous in mass, and a Check of
6.1 claims a second-order remainder in C¹ that a C² function does not give. There are two small
corrections and three format notes, none blocking.

## C01 — 1.6 states a fact about the generalised-C¹ maps of 1.10, which is defined later and needs 1.6

The sentence of 1.6 on generalised-C¹ maps whose one-sided derivatives match crosswise (lines
301–305) uses C_f and the class of 1.10, while 1.10 lists 1.6 among its needs; the `*Needs:*` line
of 1.6 rightly omits 1.10, so the sentence has no place in the build order of 1.6. The first Check
of 1.10 already says the same on [[x]] + [[−x]]. Would the author move the sentence to 1.10 (as a
bullet there, after the Remark it cites), or keep it in 1.6 marked as a comparison that 1.10 proves?

## C02 — The last Check of 6.2 uses HarmonicMapsDictionary §4.3, which neither the Needs line of 6.2 nor the Dependencies of Layer 6 mention

The supplier contracts list that section "in a Check of 6.2", but a reader of Layer 6 alone does not
see the edge. I opened the section at its open head: it has S_u = ½|du|²g − u*h and "the derivative
is minus the integral", which agrees with T = ½|Du|² I − DuᵀDu and the sign of 6.2. Add to the
Dependencies of Layer 6 that the last Check of 6.2 compares with HarmonicMapsDictionary §4.3 (used
by the Check only).

## N01 — In the Summary (statement 3) and the first Check of 5.5, "ℱ̄ ≤ ℱ on W^{1,q}(U)" presupposes w ∈ W^{1,p}(U), which W^{1,q}(U) does not give when U has infinite measure; write W^{1,q}(U) ∩ W^{1,p}(U), or bounded U.

## N02 — The second Check of 4.3 ("the constant 0 = γ has energy vol(M)/(4ε)") is for the potential (1 − u²)²/4 of the first Check and for closed M; say so.

## N03 — 6.2 writes u : Ω → ℝ^m while the Conventions fix values in ℝ^N for Layers 5–6 (and m is the domain dimension of Layers 1–2); use one letter.

## Earlier findings, one by one

| Earlier remark | Repaired passage | Result |
|---|---|---|
| F01 frequency limit for the zero map | 2.4: "either u ≡ Q[[0]] on some ball about x, and I_x(r) is defined for no small r, or H_x(r) > 0 for every 0 < r < dist(x, ∂Ω) and I_x is nondecreasing, so that the limit exists"; new non-example Check | repaired; agrees with DeLellisSpadaro2011 Theorem 3.15 (line 2249) and DeLellisHirschMarcheseStuvard2022 Theorem 9.2 (line 1218) |
| F02 polar form of homogeneity | 1.5: "for one (equivalently every) 0 < r < R, u(y) = (\|y\|/r)^α · u(r y/\|y\|) for 0 < \|y\| < R, and moreover u(0) = Q[[0]] when α > 0" | repaired; the added clause at 0 is needed (the repair's instance with u(0) = Q[[e]] recomputed) |
| F03 Lipschitz composition cited to a C¹ chain rule | 2.2: "\|a\| is the supremum of ⟨θ, a⟩ over a countable dense set of unit vectors θ ∈ ℝ³ … by the infimum step of 2.1"; the citation is gone from the Needs line | repaired; `TauCeti.W1p.posPart` exists at the pin (Analysis/Sobolev/W1p/ChainRule.lean, with p ≠ ∞) |
| F04 mixed list of layers and sections | Layer 3 Dependencies: "Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1 and 5.2 … GeometricMeasureTheory Layer 5 and GeometricMeasureTheory §7.3" | repaired; no other Needs line or Dependencies paragraph has the form |
| F05 "b = min E is positive" | 5.6: "E ∩ (0, 1] is closed in (0, 1], contains 1 and misses (0, K^{−3/2}), its least element b is at least K^{−3/2} > 0" | repaired |
| F06 "For bounded Ω" added to a filed statement | 2.1: the bullet is stated for every open Ω, with the route for finite measure or p = ∞ and "for Ω of infinite measure and p < ∞ both classes are empty" | repaired |
| C01–C05, N01–N04 | 4.3 and Scope name AllenCahnPhaseTransitions §1.1 (read at its open head: C², W ≥ 0, zeros ±1, surface tension ∫√(2W)); 4.2 uses spt² and cites GeometricCurrents §G4g; constancy entry has 2c ≡ 0 mod p and the converse; 3.3 cites §G4f; 1.6 reworded; "The domain is not fixed: members of 𝒫_k may be defined on different complexes"; Zhou2020 attribution; GasparGuaraco2018 cited in the Scope; "a continuous map Φ" | all applied |

## Adversarial table

Rows for the passages the repairs changed, the sampled targets, the headline statements and the
targets of R01 and R02; the first round's rows with computed values are relied on for the rest.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.2 G_s, ι, parts | (S, ±1), S = [[a]] + [[−a]]; (T, 1) vs Q[[η(S)]] | 2a² + 2a² + 0, distance 2a; G(T, Q[[η(S)]])² = \|T ⊖ η(T)\|² + Q\|Δη\|² ≤ G_s², so T⁺ is 1-Lipschitz; metric balls about Q[[P]] meet both sheets, balls about a non-collapsed point stay in one sheet | holds; quotient topology = metric topology |
| 1.5 polar form | √z, r = 1/4, z = 1/2; α = 0; u(0) = Q[[e]] with α = 1 | (2)^{1/2}·(±1/2) = ±√(1/2); any u(0) allowed; Q[[e]] ≠ Q[[2e]] | holds with the clause at 0 |
| 1.6 jet uniqueness | two families in one block | ∏(s − ⟨ζ, L_j h⟩) equal as polynomials, factors monic of degree 1 in s, irreducible | holds |
| 1.7 graph varifold | [[x]] + [[−x]]; Lipschitz sheet | multiplicity 2 on one point, H¹-null; singular values of Df_i ≤ Lip, J ≤ (1 + Lip²)^{m/2} | holds |
| 1.8 graph current | [[x]] + [[−x]] on [−1, 1] | boundary (δ_(1,1) − δ_(−1,−1)) + (δ_(1,−1) − δ_(−1,1)); mass 2·2√2 | holds |
| 2.1 Lipschitz tests | Ω = ℝ^m, p < ∞; φ ≡ 1 | G(u, Q[[e]]) ≥ √Q − \|u\| ≥ √Q/2 on a set of infinite measure; 1 ∉ Lᵖ | both classes empty, as stated |
| 2.2 agreement, Dir | ([[x]] + [[−x]], sign x) | u⁺ ⊖ η = [[x⁺]] + [[−x⁺]], Dir = 2 + 2 + 0 = 4; \|∂_j(v ⊕ z)\|² = Σ\|∂_j v_i\|² + Q\|∂_j z\|² since Σ_i ∂_j v_i = 0 | holds |
| 2.3 two competitor classes | glued map on Ω′ ⋐ Ω″ | G(v, T) − G(u, T) ∈ W₀^{1,2}(Ω′), \|∂Ω′\| = 0, Dir(u, Ω″ ∖ Ω′) finite and cancels | holds |
| 2.4 frequency | Q[[0]]; Q[[c]]; √z; scaling | H ≡ 0; D = 0, I = 0; D = 2πr, H = 4πr², I = 1/2; ρ^{2−m}/ρ^{1−m}·(1/ρ)·ρ gives I(ρr) | holds |
| 3.1 nonconcentration | circle of radius s, ball of radius r | s ≤ r: ≤ 2πs ≤ 2πr; s > r: arc 2s·arcsin(r/s) ≤ πr | holds |
| 3.2 𝐅-metric | δ_a, δ_b with d ≤ 2 and d > 2 | f(a) − f(b) = d/2 + d/2; 1 + 1 | holds |
| 3.3 double cover | two small fillings; section | difference a cycle of mass ≤ 2CF < vol M, so 0; M(Q(T) − Q(T′)) ≤ C F(T − T′); sheets separated by M(U − U₀) ≤ Cδ against ≥ vol M − Cδ | holds given the two planned sections |
| 3.4 sweepouts | slices on the circle; j ≤ k | lift 0 → [[S^{n+1}]]; Φ*(λᵏ) = Φ*(λʲ) ∪ Φ*(λ^{k−j}) | holds |
| 3.5 ω_k | c²g | masses × cⁿ, balls B_r^{c²g} = B_{r/c}^g | holds |
| 4.1 second Check | slices at s ≠ s′ | M(Φ(s) − Φ(s′)) = \|Sⁿ\|((1 − s²)^{n/2} + (1 − s′²)^{n/2}) → 2\|Sⁿ\| | R01 |
| 4.2 almost minimizing | ε₁ ≤ ε for a second metric; T = 0, T₁ = 2[[σ]] | M(T_N) ≥ M(T) − ε₁ ≥ M(T) − ε; spt² = ∅ | holds |
| 4.3 inclusion of classes | W(γ) = 0 at the local maximum | W ≡ 0 near γ, infinitely many critical points | holds |
| 4.4 min-max hypersurface | minimizing sequence | limit has mass L on compact M | holds |
| 5.5 relaxation | constant sequence; U′ ⊆ U | ≤; restriction keeps weak convergence and lowers ℱ | holds; N01 |
| 5.6 Maniá | u = x | E ∩ (0, 1] = {1}, 1/3 − 2/5 + 1/7 = 8/105 | holds |
| 6.1 second Check | u = \|x\|^{5/2}, ξ ≡ 1 near 0 | C¹ remainder (5/2)t^{3/2} at x = 0 | R02 |
| 6.2 energy–momentum | E = ∫F(Du) along u ∘ Ψ_t; λx_n⁺; area | ∫(Duᵀ∂F − F I)_{ji} ∂_i ξ_j; λ²∫ξ_n − Q²∫ξ_n; ∂F = F P g⁻¹, T = √det g · g⁻¹ | holds |
| 7.1 Möbius energy | unit circle; corner | 2[−½cot(θ/2) + 1/θ]_0^π = 2/π, E = 4; degree −2, positive | holds |
| Planned: constancy mod p | orientation-reversing loop; local filling of ∂R/p | c ≡ −c mod p; θ − pφ constant by integral constancy | holds; general |
| Planned: small fillings mod p | T = R + ∂S, M(R) + M(S) ≤ 2F | R a cycle of small mass, filled with mass ≤ C M(R)^{(k+1)/k} ≤ C M(R); k = 0: mass < 1 forces R = 0 | holds; general |

## Dependency and section checks

Direction check: "GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked as
if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its design is
accepted)" and "depcheck: 96 roadmaps, 416 edges, 0 problem(s)". No UPWARD or CYCLE line.

Section check: "citations of roadmaps not on main read against the head of the open pull request
that adds each: HarmonicMapsDictionary; PolyhedralAndCubicalComplexesDictionary" and "sections:
0 finding(s)".

Planned additions: both entries name GeometricCurrents, which is on main, and its layer "G4. Weak
and flat convergence, deformation and compactness", whose last unit on main is G4k. Both statements
are in the generality of that roadmap (any p, any compact boundaryless M, any k), neither is stated
on main or in an open roadmap (searched by object: constancy, fillings and isoperimetric inequality
modulo p), and the README lists both under that supplier as sections the package adds. The only
target that uses them is 3.3, and the plan's prerequisites say so.

## Verified sound

- Sample of 15 targets against the texts (arXiv versions): 1.2 (DeLellisHirschMarcheseStuvard2022
  Definitions 2.1, 2.2, 2.4, (2.1)–(2.6), Remark 2.3, Proposition 2.6, Corollary 2.8); 1.7
  (MinterWickramasekera2024 Section 1.4, v(g)); 1.8 (DeLellisSpadaro2015 Lemma 1.1, Proposition 1.4,
  Lemma 1.9, Corollary 1.11, Theorem 2.1); 2.2 (DeLellisHirschMarcheseStuvard2022 Definition 3.1,
  (3.1); DeLellisHirschMarcheseSpolaorStuvard2026 Section 3, (3.1)–(3.2)); 2.3 (DeLellisSpadaro2011
  after Definition 0.7; DeLellisHirschMarcheseStuvard2022 Definition 6.2;
  DeLellisHirschMarcheseSpolaorStuvard2026 Theorem 3.7); 2.4 (DeLellisSpadaro2011 Definition 3.13,
  Remark 3.14, Theorem 3.15; DeLellisHirschMarcheseStuvard2022 Definition 9.1, Theorem 9.2); 3.1
  (MarquesNeves2017 Section 3.7; Zhou2020 Definition 1.10); 3.2 (MarquesNeves2017 Section 2.1;
  MarquesNeves2016 Section 2; Zhou2020 Section 1); 3.4 (MarquesNeves2017 Definition 4.1, Remark 4.2;
  Zhou2020 Section 5); 4.1 (MarquesNeves2017 Sections 2.1–2.5, Definitions 2.3, 2.4, 2.6;
  MarquesNeves2016 Definitions 3.1, 3.3–3.5 and the sentence after 3.1; Zhou2020 Section 1.1); 4.2
  (MarquesNeves2017 Definitions 2.9, 2.10, which differ from the filed form as the README says); 4.4
  (MarquesNeves2017 Definition 2.6, Proposition 2.7; MarquesNeves2016 Theorem 3.8; Zhou2020
  Definition 5.1); 5.5 (DeFilippisMingione2025 Definitions 1–3, (1.13)–(1.15)); 6.2
  (ChanFernandezRealFigalliSerra2026 (3.2)–(3.3), Definitions 3.1, 10.1; HirschSpolaor2026 (1.2));
  7.1 (Bishop2025 (1.1), Theorem 1.2, Definition 8). Every number and hypothesis agrees. The author
  flagged no locator as unverified.
- Supplier sections reopened this round: GeometricCurrents §§G4g and G4h on main (support modulo p
  with the Check spt 2[[σ]] = σ, spt²(2[[σ]]) = ∅; B_k = ∂𝐈_{k+1}, flat and mass topologies,
  continuity of ∂); HarmonicMapsDictionary §4.3 and AllenCahnPhaseTransitions §1.1 at their open
  heads. Every supplier named in a `*Needs:*` line is on main or earlier in the merge order.
- Principles: no route-specific shortcut, no re-planned roadmap, no algorithm, no machine path,
  pull-request number or process word in the README, the plan or the manifest. There is no Lean
  file at the design stage; this lane does not elaborate.
- Organisation: seven layers named by their mathematics, each resting on several sources.
- Downstream use: the structure theorem for Dir-minimizing special Q-valued maps
  (DeLellisHirschMarcheseSpolaorStuvard2026, README consumers), 6 clauses: special Q-points → 1.2;
  W^{1,2}(Ω, 𝒜_Q) → 2.2; Dir-minimizing → 2.3; singular set → 1.9; frequency I_x(0) → 2.4;
  α-homogeneous → 1.5.
- Downstream use: a relaxed minimizer under (p, q)-growth and ellipticity minimizes ℱ
  (DeFilippisMingione2025, README consumers), 5 clauses: ℱ → 5.1; growth → 5.2; ellipticity → 5.3;
  local and relaxed minimizer → 5.4, 5.5; Lavrentiev gap → 5.6.
- Downstream use: ω_k(M) = Σ m_i area(Σ_i) for min-max hypersurfaces (Zhou2020 Section 5), 4
  clauses: ω_k → 3.5; sweepouts and nonconcentration → 3.1, 3.4 (class λ̄ → 3.3, with the two
  planned GeometricCurrents sections); hypersurfaces with multiplicities → 4.4; regular and singular
  sets → Varifolds §9.1.
- Filed text: 25 sections compared; departures: none. The frequency function (2.4) is carried as
  corrected in the first round (corrected: F01); the clause of R01 and the clause of R02 are the
  design's additions to filed Checks, not filed text.

Overlap check: read GeometricCurrents, Varifolds, GeometricMeasureTheory (main), HarmonicMapsDictionary and AllenCahnPhaseTransitions (open); shared objects: currents and cycle spaces modulo p, owner GeometricCurrents (cited); two-valued sections and the stress–energy tensor, owner HarmonicMapsDictionary (cited); double-well potentials, stated in 4.3 with the comparison to AllenCahnPhaseTransitions §1.1, which is outside the merge order.

Source independence: 10 passages compared with 7 sources, none shared beyond formulas; largest share DeLellisSpadaro2011, 24 of about 115 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent.

Research link: the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

## Not verifiable

- Bishop2025 (1.1): the number and its place are confirmed, the displayed formula is unreadable in
  the recognised text; the normalisation of 7.1 was checked by the value 4 on the circle.
- OHara1991 and HutchinsonTonegawa2000: paywalled, cited without locators, not read.
- Agreement of the arXiv numbering with the published versions named in the References.
- Guaraco2018, LiWang2025, Bellettini2025, HeWentworthZhang2026, GasparGuaraco2018 and
  MarquesNeves2014 were outside the sample and were not reopened this round.
- Ownership against open pull requests was checked by searching the open roadmaps for the objects
  named in the Overlap line, not by reading every open roadmap.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, equation (3.41): the source says a map on B_ϱ is α-homogeneous when f(y) equals |y|^α times f at the point ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b9c2c9005047603ffa908e01f00b908988f6317f", "job": "REV-DESIGN-GeometricCalculusOfVariationsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
