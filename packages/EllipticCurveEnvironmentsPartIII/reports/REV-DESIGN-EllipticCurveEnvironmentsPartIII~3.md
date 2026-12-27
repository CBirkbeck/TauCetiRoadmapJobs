<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47484#issuecomment-8114133731 -->
Review (claude) of 25080d5

Verdict: needs_changes

**Source independence:** 28 passages compared with 3 sources (the statements of the 15 sampled sections against the declarations of OAI26lib, 5 module and declaration docstrings of OAI26lib, 8 manuscript comparisons against OAI26BSD and OAI26TSF), none copied (one nine-word run, N02); largest share OAI26lib, 18 of 29 locator lines; contents compared with OAI26lib's module list: each section restates one file (2.7 two), which the filed text fixes; the four layers regroup files of three folders and the order inside a layer is forced by the needs lines (1.1 → 1.2 → 1.3 → 1.4, 2.5 → 2.6, 2.7 → 2.8, 3.11 → 3.13 and 3.14, 3.14 and 4.15 → 4.16 → 4.17): independent.

**Research link:** The README places these local estimates and interfaces under OpenAI's 2026 manuscripts on ranks, zeros of completed L-functions and Tate–Shafarevich groups (OAI26BSD §3.2 and Theorem 3.7, OAI26TSF §2.2 and Definition 2.9), whose formal library OAI26lib carries the statements; this rests on the README and on the three sources as read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Three supplier-contract lines state facts about n with no guard n ≥ 1, and are false at n = 0

   A reader of the contracts takes them as what the suppliers are asked to state, and at n = 0 these three lines ask for false statements; the previous round repaired the same slip for P ≠ 0 in the disc identities, and it survives here for n.

   In "From TauCetiRoadmap.EllipticCurveEnvironments", the line for §1.1 (line 573 of `packages/EllipticCurveEnvironmentsPartIII/design/README.md`) reads "the grids G_n, with #G_n = n² and n·|P| ≥ 1 for nonzero P ∈ G_n". The grid is defined for every n ∈ ℕ as the kernel of multiplication by n (EllipticCurveEnvironments §1.1(b)), so G₀ = T², which this README itself uses (Γ₀ = T² in the second Check of 2.7, and "n ≥ 1 since |0|_w = 0" in the route of 1.2(c)). At n = 0 and any nonzero P the line reads 0·|P| = 0 ≥ 1, and #G₀ = 0 for an infinite group. The supplier has the guard: its §1.1(b) says "For n ≥ 1" before both clauses, and so do the two uses here, 1.1(g) and 1.2(c).

   In "From TauCetiRoadmap.LocalDifferentsThroughEmbeddings", the line for §4.10 (line 599) reads "1/n ≤ |n|_w ≤ n" after a clause in which n is an integer ("p ∤ n"). At n = −1 it reads −1 ≤ 1 ≤ −1, and at n = 0 it divides by zero. The Conventions state it correctly ("1/n ≤ |n|_w ≤ n for n ≥ 1", line 31), and the supplier's §4.10(a) has |n|⁻¹ ≤ |n|_w ≤ |n| for 0 ≠ n ∈ ℤ.

   In "From Mathlib", the line for 2.9 (line 545) says "ℂ has exactly n n-th roots of unity"; at n = 0 every nonzero number is a 0-th root of unity. Mathlib's `Complex.card_rootsOfUnity` assumes n ≠ 0, as the neighbouring line for `Complex.isPrimitiveRoot_exp` already says.

   Add the guard to each: "for n ≥ 1, #G_n = n² and n·|P| ≥ 1 for nonzero P ∈ G_n"; "1/n ≤ |n|_w ≤ n for n ≥ 1"; "ℂ has exactly n n-th roots of unity for n ≥ 1". At n = 1 the three then read #G₁ = 1 with no nonzero point, 1 ≤ 1 ≤ 1, and one root; at n = 2 with P = [(1/2, 0)], 2·(1/2) = 1 ≥ 1, 1/2 ≤ |2|_w ≤ 2 at every place (|2|_w is 2, 1/2 or 1), and two roots ±1. No numbered statement changes.

**Summary.** Both findings of the previous round are repaired, and this round every supplier section of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings could be read in their accepted designs and states what is used. One finding remains, of the same kind as the one just repaired: three lines of the supplier contracts state facts about an integer n without the guard n ≥ 1 and are false at n = 0 (one also at n < 0). There are one finding (P2), one small correction and four format notes.

Source independence: 28 passages compared with 3 sources (the statements of the 15 sampled sections against the declarations of OAI26lib, 5 module and declaration docstrings of OAI26lib, 8 manuscript comparisons against OAI26BSD and OAI26TSF), none copied (one nine-word run, N02); largest share OAI26lib, 18 of 29 locator lines; contents compared with OAI26lib's module list: each section restates one file (2.7 two), which the filed text fixes; the four layers regroup files of three folders and the order inside a layer is forced by the needs lines (1.1 → 1.2 → 1.3 → 1.4, 2.5 → 2.6, 2.7 → 2.8, 3.11 → 3.13 and 3.14, 3.14 and 4.15 → 4.16 → 4.17): independent.

Research link: The README places these local estimates and interfaces under OpenAI's 2026 manuscripts on ranks, zeros of completed L-functions and Tate–Shafarevich groups (OAI26BSD §3.2 and Theorem 3.7, OAI26TSF §2.2 and Definition 2.9), whose formal library OAI26lib carries the statements; this rests on the README and on the three sources as read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these theta-model notions and estimates. The subject is arithmetic geometry; native Weierstrass, valuation and local-factor interfaces connect it directly to the pinned libraries. OAI26lib and the OpenAI 2026 manuscripts are the identified sources, not refereed venues.

## C01 — DeligneWeightsAndPurity §0.20 exists only in an open revision of that roadmap

The route of 2.9(a), the Scope paragraph and the contract "From TauCetiRoadmap.DeligneWeightsAndPurity" cite clause (vii) of DeligneWeightsAndPurity §0.20. On main that roadmap has no §0.20; the section is at the head of its open revision (pull request 9167, heading "0.20. The cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups", clauses (v)–(vii)), where I read it: clause (vii) is the fixed field over a subfield, equal to the subfield only for a perfect one, as the contract says. The README says who adds it and 2.9's needs line rests on the Tau Ceti declaration alone, so nothing waits on that revision. When the package is written, its description and its merge-order paragraph should name that revision as the place of §0.20, or the three mentions can cite the Tau Ceti declaration alone.

## N01 — In the first Check of 3.14, "which is not minimal" can be read as a claim about every equation with v(Δ) ≥ 12

The scaled equation is not minimal because the equation it came from has smaller v(Δ); an equation with v(Δ) ≥ 12 can be minimal (multiplicative reduction with v(Δ) = 12). Would "which is not minimal, the original having smaller v(Δ)" suit?

## N02 — Item 2 of "Relation to the manuscripts" stays close to the manuscript's wording

"a nonzero point of order n is at distance at least a constant times 1/n from zero" shares a nine-word run with OAI26BSD §3.2.2, p. 26 (in the extraction, OAI26BSD line 1236). It is one short mathematical clause, attributed, and no finding; the filed text's form ("at distance ≫ 1/n from zero at infinity") is further from the source.

## N03 — "The filed (b) and (c)" and "the filed (a)" are process words

In the routes of 3.14 (line 388) and 4.16 (line 449) a reader of the roadmap cannot know what "filed" refers to. "Clauses (b) and (c) keep that hypothesis, which the collection's route uses" says the same.

## N04 — The needs lines of Layers 1–2 name EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings without their section ids

They send the reader to the layer's Dependencies paragraph, which lists the ids with signs. Both suppliers now have accepted designs with exactly these ids (table below), so the package can write the ids on the needs lines themselves.

## Questions for the author

- EllipticCurveEnvironmentsPartII §0.17 and LocalDifferentsThroughEmbeddings §4.10 both state the absolute values of integers at the places of ℂ and the loss factor, and Part II's scope says it owns them. This design cites LocalDifferentsThroughEmbeddings §4.10, as the filed text does, and already needs Part II. Which of the two is the owner is for those two roadmaps; is there a reason to prefer the later supplier here?

## Verified sound

I read the whole README (4 layers, 18 numbered sections, the comparison with the manuscripts, scope, contracts), `design/plan.json` (empty `gaps`, seven consumers) and `sources.toml`; nothing was edited but this report and the verdict. Maintainer notes for this roadmap: none.

### Previous findings

| Previous remark | Repaired passage | Status |
| --- | --- | --- |
| F01, the Summary's bound 1/p over a general valued field | Summary, first headline (line 7): "The same parameter and scaling laws hold … ; there nonzero points of finite order have ρ(P)⁴ ≥ \|p\| for every prime p with \|p\| < 1, which is 1/p at the places of ℂ over p and 0 in characteristic p." | Repaired. It is 1.1a(a), (d), (f). On K = 𝔽₂((u)), norm(u) = 1/2, P = (u⁻², u⁻³) on y² = x³: ρ⁴ = 1/16 ≥ norm(2) = 0. |
| F02, coordinate identities at P = 0 | Contract for Part II §2.7 (line 588): "ρ(P)²max(1, \|x(P)\|) = 1 and ρ(P)³max(1, \|y(P)\|) = 1 for P ≠ 0"; §2.7a (line 589): "the same identities, for P ≠ 0, and the ultrametric law …" | Repaired. Part II §2.7(b) and §2.7a(ii) both read "For P ≠ 0". |
| (same pattern, repaired unasked) | 1.1a, Check "Characteristic p" (line 97): "over ℚ_p with the p-adic absolute value, \|p\| = 1/p" | Sound: for the square of the p-adic absolute value, norm(p) = p⁻². |

The repaired pattern in the rest of the text: every other disc identity carries P ≠ 0 (Conventions, 1.1a, route of 1.1a) or holds at 0 (2.6: δ²·norm(x) ≤ s reads 0 ≤ s); every other 1/p is at a place of ℂ over p. The same kind of dropped guard, for n, is R01.

### Supplier citations resolved this round

EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings have accepted designs on the board's main branch, where the merge order lists them (lines 173 and 638, the second after ZerosOfEllipticLFunctions and GlobalAndLocalRegisters). The previous round could not read them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveEnvironmentsPartII §2.7 | yes | yes | (a) ρ_g(P) = norm(g·P) archimedean, max(1, norm(x))^(−1/2) over a prime |
| 1.1 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes | (a) nonarchimedean exactly at finite worlds; norm(p) = 1/p; 1/norm(n) bounds for n ≠ 0 |
| 1.1 | EllipticCurveEnvironments §§1.1, 3.10 | yes | yes | 1.1(b) for n ≥ 1; 3.10(a) isomorphism keeping x, y; 3.10(c) action by additive bijections |
| 1.1a | EllipticCurveEnvironmentsPartII §2.7a | yes | yes | (i) ultrametric law and ρ(nP) ≤ ρ(P); (ii) the two identities for P ≠ 0; no discriminant condition |
| 1.1a | EllipticCurveEnvironments §3.9 | yes | yes | (b) chord identities need only points on (a, b); (f) coefficients in F. Mathlib's slope satisfies the two chord equations whenever P + Q ≠ 0, with no smoothness |
| 1.2 | EllipticCurveEnvironmentsPartII §§2.7, 4.14, 4.15 | yes | yes | 2.7(a) loss form for P − Q; 4.14(b) loss(2) ≤ s; 4.14(c) δ ≤ sρ, ρ ≤ sδ, δ ≤ s; 4.15(b)–(d), factorisation with max(d, 0) factors and c ≥ 0 |
| 1.2 | EllipticCurveEnvironments §§1.1, 2.5, 2.6, 2.7 | yes | yes | 2.6(b) products; 2.7(a) division by ψ_a; 2.7(b) degree 0 |
| 1.3 | EllipticCurveEnvironmentsPartII §§1.3, 2.7, 4.14, 4.15 | yes | yes | 1.3(b) elliptic on a set, translation; 2.7(d) x surjective; 4.14(c) δ = ρ at standard places |
| 1.4 | EllipticCurveEnvironmentsPartII §§1.1, 1.6, 2.7, 4.14, 4.15 | yes | yes | 1.6(a) σ^d·x^a·y^b off 0; 4.14(c) interval [1/s, s]; 4.14(e) bounds on a, b; 4.14(f) bounds on X, Y |
| 1.4 | EllipticCurveEnvironments §4.11; LocalDifferentsThroughEmbeddings §4.10 | yes | yes | 4.11(b) good primes are ≥ 5, so 2 is not good |
| 2.5 | EllipticCurveEnvironments §4.12; LocalDifferentsThroughEmbeddings §4.10 | yes | yes | 𝔅 finite, primes outside good and ≥ 11 |
| 2.6 | EllipticCurveEnvironments §§3.8, 4.12, 4.13; EllipticCurveEnvironmentsPartII §4.14 | yes | yes | 4.13(d): k ≥ 100, ℓ ≤ k < d, d ≥ 100, p ∉ 𝔅 prime to N; 4.14(a), (d), (e) |
| 2.7 | EllipticCurveEnvironments §§4.11, 4.12, 4.13; EllipticCurveEnvironmentsPartII §2.8 | yes | yes | every v within C of ν(Γ); ν(g·P) = ν(P) on Γ_n, n ≥ 1; 2.8(a) f(nx) = n²f(x) |
| 2.8 | EllipticCurveEnvironments §§2.7, 4.13; EllipticCurveEnvironmentsPartII §§1.1, 1.6, 3.11 | yes | yes | 4.13(d) membership in S_k and the fixed-element law; 1.6(b) bijection; 3.11(b) ratios r, r², r³ |
| 2.9 | LocalDifferentsThroughEmbeddings §§1.1, 1.2 | yes | yes | 1.1(d)–(e); 1.2(b) lattice laws; 1.2(c) index [K : ℚ] |
| 3.10 | EllipticCurveEnvironments §3.9 | yes | yes | (a) smoothness, (c) curves of type (a, b), (e) comparison with Mathlib's points |
| 3.14 | EllipticCurves §4.1 | yes, main | yes | heading "4.1 The reduction predicates" |
| 4.15 | RankAndOrderOfVanishing §§2.1, 2.2, 5.1, 5.2, 5.3 | yes, open head | yes | P_p(E, T) and rk(E) in its Conventions; RB, ZF, Rad in 5.1; the joint statement's conclusion in 5.3 |
| 4.15 | ZerosOfEllipticLFunctions §§1.3, 2.1, 2.2 | yes, open head | yes | completion of level N and sign w; the hypothesis and its equivalence with ZF(E) |
| 4.16 | EllipticCurves Layer 3 | yes, main | yes | the layer is the Hasse bound; it has no numbered section to cite instead |
| 4.17 | EllipticCurveEnvironments §§4.11, 4.13, 4.14; EllipticCurves Layer 8 | yes | yes | tr_W counts nonsingular points; 4.14(b) matching; (c) admissible; (d) the statement at β; Layer 8 owns the minimal-pair model |

The comparison citations (EllipticCurves §§1.10, 4.2; HeightsRationalPointsAndObstructions §§1.16, 1.18; RestrictedPowerSeries §§1.2, 2.4; HyperellipticCurves §3.3; EllipticCurveModularity Layer R29.4; EllipticCurvePeriodsAndModularParametrizations §3.2) resolve to headings on main. No supplier cites this roadmap on a needs line; no roadmap of the never-cite list is cited (the filed comparison with LinearFormsInLogarithms §1.4 is carried as mathematics, as the design's report records).

The dependency check:

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The plan's `gaps` list is empty and the README has no `gap:` token and no "must provide" line. With the board's main order the roadmap goes after LocalDifferentsThroughEmbeddings, its last supplier.

### Sources: the seeded sample

The manifest's cached text of OAI26lib is EC/Parameter.lean alone; I read the other seventeen files of its locator through the sources service at the same commit 25d68c0 (no manifest entry added: the work has its key). All fifteen sampled sections were read against the declarations named in their locator lines; every declaration named exists in its file. Numbers in brackets are lines of the file.

| Section | File and declarations read | Hypotheses compared |
| --- | --- | --- |
| 1.1, 1.1a | EC/Parameter.lean: param_key (17), param_bound (29), v_param (59), param_add (64), param_nsmul (82), rho_exact (94), rho_unit (100), rho_grid_unit (104), rho_grid (111), rho_exact_deep (125), rho_tors (139) | ultrametric class for (a)–(f); r < 1; ρ⁴ < norm(n); 0 < n in (g); ρ⁴ < 1/p. The source is over ℂ with integer a, b; 1.1a is marked as argued here |
| 1.2 | EC/Sampling.lean: avoidance (24), sample_bound (38), grid_max (90), packing (107), avoid_points (123), vanish_bound (130), pair_unit (147), Flat, Fills, fills_add (165–178), fills (180) | card κ < card ι; 1 ≤ L; d.toNat < card ι; slack = 1 and ultrametric in (c), (e); 2 ≤ d |
| 1.3 | EC/DiskMax.lean: World.exists_between (23), Model.exists_between (42), rim (56), rim_neBot (68), schwarz (137), ell_schwarz (158), ell_lipschitz (165) | 0 < a < b; 0 < b ≤ 1; rim = comap of the left neighbourhoods; 0 < r ≤ 1, slack = 1; conclusion B·(ρ/r) |
| 1.4 | EC/Coefficient.lean: World.exists_count (24), World.cauchy (32), v_two (73), y_big (92), part_bound (118), cauchy_delta (137), coeff_bound (174), mon_bound (187) | injective on the finite set; bound on the whole circle; exponents 4d + 2 and 2d |
| 2.5 | EC/Relief.lean: relief (19), allow (23), Clear (25), TwoWay (27), allow laws (61–71) | 0 ≤ t and r ≤ exp t in the last law; TwoWay has x ≠ 0 |
| 2.6 | EC/Coin.lean: d_exp (26) to sigma_twoWay (154) | exponents 100, 4, 6, 5, 11, 2; nonzero points in the lower bounds |
| 2.8 | EC/CoeffField.lean: Model.mon_ratio (19), X_mem, Y_mem, mon_mem (31–45), coeff_mem (49) | factor ratio^d; membership asked on all of the full group; d + 1 seed points |
| 2.9 | EC/Fix.lean: fixes (22), Stable (30), Stable.arithmetic (64), stable_closure (80), fixes_closure (87), fixes_finite (91), kill (104), radicals (117) | index ≠ 0; finite stable set; index dividing index·card A; n ≠ 0, finite family |
| 3.10 | EC/Standard.lean: standard (19), shortCurve_delta (24), standard.nonsingular (32), standard.curve (74), Curve.finite (118) | smoothness for (b), (c); finiteness for every group carrying the datum |
| 3.12 | Reef/Pt.lean: dx, dy (102–103), gradient (105), dy_eq_zero_iff (112), Chord (118), secant, tangent_iff, eq_of_x, ne, unique, symm (128–164), chord (179), x_add, y_add, third, derivative (208–221), finiteness (229) | P ≠ 0 in the gradient and 2-torsion clauses; both chord equations |
| 3.13 | Reef/Transport.lean: Pt.map (25), map_injective (28), exists_map (57), map_surjective (69), map_map (72), change (85), x_change, y_change (96, 103), map_change (112), spread (135), act (147), spreadChange_act (178) | ellipticity in the source's change; coordinates in the range of f for the image |
| 4.15 | Arithmetic.lean: HW.pointRank (24), HW.localFactor (30), HW.Euler to CompletionExistence (36–80) | cardinal rank; reciprocal of the local polynomial at p^(−s); predicates quantified over elliptic E |
| 4.16 | HW/Local.lean: lp (24), den (29), res_card (32), den_ne (55), localFactor_reg (90), Nice (99) | 1 ≤ Re s; no ellipticity; (c) is marked as argued here |
| 4.17 | HW/Model.lean: exists_short (32), eventually_lp (66), exists_env (87) | Δ(W) ≠ 0; cofinitely many primes; r ≤ pointRank as cardinals; r = 0 or (r = e.r and untwisted); integer trace |

The eight manuscript comparisons were read at OAI26BSD §3.2 (p. 24), Theorem 3.7 (pp. 25–26), §3.2.2 (pp. 26–27), §3.2.4 (p. 28) and OAI26TSF §2.2 with Definition 2.7 (p. 20) and Definition 2.9 (p. 22); each says what the manuscript says there. All three works are in the manifest.

### Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract, grids (R01) | n = 0, P = [(1/2, 0)]; n = 2, same P | 0·(1/2) = 0 against 1; G₀ = T² infinite against 0² = 0; at n = 2: 2·(1/2) = 1 ≥ 1 and #G₂ = 4 | false at n = 0 | R01 |
| Contract, integers at places (R01) | n = −1, 0, 12 over 3 | −1 ≤ 1 ≤ −1 fails; 1/0; 1/12 ≤ 1/3 ≤ 12 holds | false without n ≥ 1 | R01 |
| Summary, general-field clause | K = 𝔽₂((u)), P = (u⁻², u⁻³) on y² = x³; ℚ_p with the squared absolute value | ρ = 1/2, norm(t) = norm(u) = 1/2; norm(2) = 0 ≤ 1/16; norm(p) = p⁻² and ρ⁴ = ρ_std⁸ ≥ p⁻² | holds | none |
| 1.1a key identity | 50 random rational (x, u, m, τ, a, b); P = (−2, 3), Q = (−1, 4) on y² = x³ + 17 | left minus right equals 3m²(xuX − τ² + b) + 2mτ(xu + uX + Xx − a + 2mτ) + τ²(x + u + X − m²) in all 50; example: −(72 + 27 − 48) = −51 = −3·17·1 | identity and sign hold | none |
| 1.1a(b), size of the defect | r < 1, norms of x, u, X at least r⁻² | norm(τ)² = product ≥ r⁻⁶; norm(m) ≤ r²·norm(τ); numerator ≤ r²·norm(τ)²; quotient ≤ r²/norm(τ) ≤ r⁵ | holds | none |
| 1.1(a), (d) witnesses | Q = (3, 5) on y² = x³ − 2 | 2Q = (129/100, −383/1000); x(4Q) = 2340922881/58675600 with 58675600 = (2²·5·383)²; ρ(2Q) = 1/2, 1/5; ρ(4Q) = 1/4 = (1/2)(1/2) over 2 and 1/5 = 1·(1/5) over 5 | hold | none |
| 1.1(g) over a prime | n·ρ < 1 | ρ⁴ ≤ ρ < 1/n ≤ norm(n), so ρ(nP) = norm(n)·ρ(P) = 0 with norm(n) > 0 | holds for n ≥ 1 | none |
| 1.2(b) | d ≤ 0; one sample | d⁺ = 0 < 1, B = R·(s³L)⁰ = R; the product of the factorisation is empty | holds | none |
| 1.2(a) strictness | K = I, P_i = X_i | δ(X_i − P_i) = 0 for every i, so no i passes | strict count needed | none |
| 1.3(b) | f = σ, B = r; r > 1 | ρ ≤ r·ρ/r; for r > 1 the set a < ρ < r is empty for a ≥ 1, the hypothesis holds for B = 0 and the conclusion norm(σ)/W ≤ 0 fails | r ≤ 1 needed | none |
| 1.4(a) | f = 1 + X at a place over 2, n = 3, x = 1 | Σ_k f(ζ^k) = 3 = 3c₀, Σ_k ζ^(−k) f(ζ^k) = 3 = 3c₁, norm(3) = 1 = loss | holds | none |
| 1.4(b) exponents | R → s⁴; d = 0 | s²·A·(s⁴)^d = s^(4d+2)·A; d = 0 gives s²A; 3s ≤ s⁸ needs s ≥ 2 at archimedean places, where s = max(2, C_geo) | holds | none |
| 2.5 | x = 1/2, t = log 2; x = 1/11, 11 ∉ 𝔅 | norm over 2 is 2 = e^t; norm over 11 is 11 > A = 1 | as the Checks say | none |
| 2.6 | ℓ = 11, k = 100; k = 99 | log d = 239.79 ≤ 10⁴; log N = 7676.7 ≤ 10⁶; 100k³ ≤ k⁴ fails at 99 | holds for k ≥ 100 | none |
| 2.6, ζ | telescoping sum of slopes | Σ_(i<N) m(iP, P) = ζ(NP) − N·ζ(P) with m(0, P) = 0 = m(−P, P); norm(ζ) ≤ coin⁵/norm(N) ≤ coin⁶ | holds | none |
| 2.8 | d = 5, weights 0, 2, 3, 4, 5 | (d − i) + 2a(i) + 3b(i) = 5 each time | exponent d | none |
| 2.9(d), (e) | infinite index; n = 2, x = √2 | index·card reads 0 and every number divides 0; index 2 divides 1·2¹ | hold | none |
| 3.10 | y² = x³ + 1 over 𝔽₅, 𝔽₃ | 6 points over 𝔽₅; over 𝔽₃ the solution (2, 0) is singular, 3 nonsingular points with 0 | as the Checks say | none |
| 3.11, 3.13(b) | c = (2, 0, 0, 0), E: y² = x³ − 16x + 16 | c·E: a₄ = −1, a₆ = 1/4; (0, 1/2) ↦ (0, 4), 16 = 16; inverse (0, 4) ↦ (0, 1/2) | direction as stated | none |
| 3.12 | general a₁, …, a₄ by hand; the chord of slope 1 above | second equation from the difference of the curve equations; derivative identity = second equation − (m + a₁)·first; example (−1)(−6) = 6 = 12 − 6 | hold | none |
| 3.14(e) | all 2⁵, 3⁵, 5⁵ curves, nonsingular points with 0 | minimum and maximum (1, 5), (1, 7), (2, 10) against 2q + 1 = 5, 7, 11; y² + y = x³ + x has 5; y² = x³ + 2x + 1 has 7; y² = x³ over 𝔽₅ has 5 | holds, attained at 2 and 3 | none |
| 4.15, 4.16 | y² = x³ + 1 at 5 and 7; a = ±p, z = ±1/p | counts 6 and 12, a = 0 and −4, L₅(1) = 5/6, L₇(1) = 7/12; 1 − 1 + 1/p = 1/p ≠ 0 at the corner; 5·5^(−2s) = −1 at s = 1/2 + iπ/(2 log 5) | hold; 1/2 sharp | none |
| 4.17(b), (d) | W: y² = x³ + 1 at 3 and 2 | at 3: 3 nonsingular points, tr_W = 1, lp = 1 ≠ 1 − X + 3X²; at 2: 2 nonsingular points, tr_W = 1 | only 2 and 3 can fail | none |
| 4.17(c) | r = 0; r ≥ 1 | 0 ≤ rank always, first disjunct; for r ≥ 1 matching gives r = r_e and ρ = 1 | holds | none |

### Library declarations

All 98 backticked declaration names resolve at the pinned Mathlib and Tau Ceti, and the 17 Tau Ceti file paths of the contracts exist. Opened this round: Mathlib `WeierstrassCurve.localPolynomial` (Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean; four cases as 4.15(b) says, cardinalities by `Nat.card`); Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` and `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction` (TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean; hypotheses on the minimal equation only); `WeierstrassCurve.frobeniusAngle`, `WeierstrassCurve.cos_frobeniusAngle`, `WeierstrassCurve.map_localPolynomial_eq_mul` (FrobeniusAngle.lean; the last two assume good reduction at p); `WeierstrassCurve.HasGoodReductionAt`, `WeierstrassCurve.hasGoodReductionAt_smul`, `WeierstrassCurve.hasGoodReductionAt_baseChange_of_not_dvd` (MinimalModel/GoodPrimes.lean; no ellipticity, p ∤ Δ for an integral equation). For the rest I rely on the previous round's table of opened declarations, whose rows carry what each states.

### Duplication and overlap

By object: the short curve, changes of variables on points, transport, comparison of minimal models, point counts under changes, minimal-pair models, the local polynomial at good and bad primes and the Frobenius angle are in the pinned libraries and are cited, not owned (Scope, third paragraph). What the roadmap owns (the parameter x/y with its defect, sampling, the rim, coefficient bounds, coins, the coefficient field, the chord predicate, the bound 2q + 1, niceness, environments for every curve) is stated by no roadmap on main or open; the disc function and its laws are Part II's and are cited. No second copy of this roadmap is on main and no open pull request changes it. The one overlap fact, §0.20 of DeligneWeightsAndPurity, is C01.

Overlap check: read EllipticCurveEnvironments, EllipticCurveEnvironmentsPartII, LocalDifferentsThroughEmbeddings, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, EllipticCurves; theta models, places, bases, environments and the existence statement are EllipticCurveEnvironments'; the disc function, slack, weights and the Weierstrass basis are Part II's; worlds and fixing subgroups are LocalDifferentsThroughEmbeddings'; rk(E), P_p(E, T), RB, ZF, Rad are RankAndOrderOfVanishing's; completions and the elliptic Riemann hypothesis are ZerosOfEllipticLFunctions'; reduction predicates, Hasse and minimal-pair models are EllipticCurves'. Nothing is owned twice with this roadmap. For ExplicitConsequencesOfAbc, EllipticLegendreCharacterInterfaces and GenusOneCurvesAndJacobians I rely on the previous round's reading.

### Headlines and downstream use

Headlines: the local parameter and torsion (1.1, 1.1a), sampling (1.2(b)), coefficients (1.4(a)), environments for every elliptic curve over ℚ (4.17(c)). Each Summary bullet has the hypotheses of its section. This is a design: there is no `Suggested.lean`, and this lane does not elaborate.

Downstream use: environments for every elliptic E/ℚ (4.17(c), the filed headline), 7 clauses: Hamel projection β and the existence statement at β → EllipticCurveEnvironments §§1.3(a), 4.14(d); E elliptic with an admissible W and c·E = W_ℚ → 4.17(a), Tau Ceti `WeierstrassCurve.exists_minimalPairModel`, EllipticCurveEnvironments §4.14(c); r ≤ rk(E) → 4.15(a), 3.11, Mathlib `Module.le_rank_iff`; environment e → EllipticCurveEnvironments §4.13(c); r = 0 or (r = r_e and untwisted) → EllipticCurveEnvironments §4.14(a)–(b); nice at almost all p with angle α_p → 4.16(b), 4.17(b), EllipticCurveEnvironments §4.14(a); integrality of 2√p·cos α_p → matching, EllipticCurveEnvironments §4.14(b).

Downstream use: the parameter and torsion at a place (1.1(a), (d), (e), (g), used by the EllipticCurveTorsorPoints parts), 5 clauses: theta model and T² → EllipticCurveEnvironments §3.10; place w and its absolute value → EllipticCurveEnvironments §4.11(a), LocalDifferentsThroughEmbeddings §4.10; ρ_w → EllipticCurveEnvironmentsPartII §2.7(a); grid G_n → EllipticCurveEnvironments §1.1(b); the statements over a general valued field → 1.1a with EllipticCurveEnvironmentsPartII §2.7a.

Downstream use: the coefficients of a job lie in its field (2.8), 5 clauses: job, S_k and the full group → EllipticCurveEnvironments §4.13(c); monomial sections → EllipticCurveEnvironmentsPartII §1.6; values in S_k on the full group → EllipticCurveEnvironments §4.13(d); infinitely many seed points → 2.7; fixed elements lie in S_k → EllipticCurveEnvironments §4.13(d).

### Fidelity to the filed text

The filed text is that of board issue 42589, sections §1–§18.

| Filed section | In the design | Result |
| --- | --- | --- |
| §1 | 1.1, route at 1.1a | reworded; `corrected: F02` of the first round (the quotient form guarded by nonzero y, v, Y); the filed Check on y² = x³ − x is replaced by Checks that compute nonzero values |
| §2 | 1.2 | same; "a place over a prime with s_w = 1" written "a standard place" |
| §3 | 1.3 | same; (a) cited to Mathlib and Tau Ceti, the filed density argument kept as a Check |
| §4 | 1.4 | same; the comparison with LinearFormsInLogarithms §1.4 carried without the name, that roadmap being one never cited |
| §5–§8 | 2.5–2.8 | same |
| §9 | 2.9 | same; the citation of GlobalAndLocalRegisters' item (vii) follows it to DeligneWeightsAndPurity §0.20 (C01) |
| §10–§13 | 3.10–3.13 | cited to the library declarations the filed text names; statements kept |
| §14 | 3.14(a)–(e) | same; (f) added beside them |
| §15 | 4.15 | cited to RankAndOrderOfVanishing and ZerosOfEllipticLFunctions; the local factor same |
| §16 | 4.16(a), (b) | same; (c) added |
| §17 | 4.17(a)–(c) | same, status of (c) as filed (given the existence statement); (d) added |
| §18 | Relation to the manuscripts | reworded, eight items and the closing line kept |

Filed text: 18 sections compared; departures: none.

## Beyond the filed text

1.1a (the parameter over every nonarchimedean valued field), 3.14(f) (no inverting of 2 and 3), 4.16(c) (Re s > 1/2 and the Frobenius angle), 4.17(d) (every prime not dividing Δ(W)), the convention witnesses, the negative-control Checks and the supplier contracts. Each was checked as mathematics above; R01 is about the contracts.

## Not verifiable

- Lean elaboration and the one-tactic probes: not available (this lane does not elaborate), and a design has no `Suggested.lean`.
- Whether any author of the cited manuscripts or library is the author of this roadmap: the sources name OpenAI as author; the files give no more.
- Automatic checks set aside as false positives: the two citation leads "no roadmap LocalDifferentsThroughEmbeddings" and "no roadmap EllipticCurveEnvironmentsPartII": both are accepted designs on the board's main branch, read there.

## Source issues

- none

## For the human reviewers

- Each numbered section restates one file of the Apache-2.0 library openai/math (lean/OAI, commit 25d68c0), as the README says; a later `Suggested.lean` that follows those files' names and binders would need the licence read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "25080d52830543106d56868f65f94c0810e027f5", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
