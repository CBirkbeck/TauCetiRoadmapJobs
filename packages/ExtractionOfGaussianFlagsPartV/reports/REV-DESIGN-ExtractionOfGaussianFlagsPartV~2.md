<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47351#issuecomment-8110070190 -->
Review (claude) of 17afe51

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources (7 manuscript passages at the locators above, 13 docstrings of the library), none shared beyond forced terms of at most 6 words ("legal family of pairwise orthogonal idempotents" at OAI26TSF line 18321); largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib's folders: Layers 1, 2, 4 take Lookup, Dither and Taylor, Layer 3 takes Lab and Lookup/Activate, and 3.22 → 2.9 and 3.23 → 1.4 force Layers 1 and 2 before 3 (see the human reviewers' section).

**Research link:** the four layers are the tools of the second half of the collection's formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026), which its results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups use; rests on the README Summary and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection, whose library carries 1.3, 2.7(b), 3.12 and 4.24 (files read). Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first review are repaired, and I found no new one. The Horn clause of 3.18(a) now asks for a twin over Y, as the filed text and the collection's library do, and the sentence on the derivatives of the squared hinge in 4.24 is now true; the five small corrections of the first review are applied as well. The fifteen sampled sections, the eight sections the first review had not computed, and every passage the repair changed agree with the library's declarations and with my own computations, and both gates are clean. There are two small corrections and two format notes, none blocking.

## Earlier findings, one by one

- **F01 (P2), the Horn clause of 3.18(a): repaired.** The clause now reads "Twins (X, X′) → (X̂, X̂′) and (Y, Y′) → (Ŷ, Ŷ′) carry OppBits and SplitBits, giving OppBits(X̂, X̂′) and SplitBits(X̂, Ŷ, Ŷ′), and with a wire Z → Ẑ carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ)." This is `Twin.compl`, `Twin.split` and `Twin.horn` of Lab/Cable.lean (two twins and one wire), and the filed §18(a). The route names the five literal cuts, and the instance of the first review stands as a Check; I recomputed it (table below).
- **F02 (P2), the Comparison of 4.24: repaired.** It now reads "whose second derivative is 2w(s, x) and whose third derivative 2ϕ(x/s)/s is of size 1/s, with no bound uniform in s; hence the remainder min(1, 2|y|/s)·y²". From the closed form of the Check I get φ_s′ = 2(xΦ(x/s) + sϕ(x/s)), φ_s″ = 2Φ(x/s), φ_s‴ = 2ϕ(x/s)/s, with supremum 2/(s√(2π)).
- **C01, locator names: repaired.** `Cal` and `Span` (Lab/Bay.lean), `ZBox` (Lab/Integer.lean), `Slice` with its `tray` (Lab/Slice.lean), `throwCut` (Lab/Projector.lean): each is a declaration of the file named.
- **C02, the Summary's short menu: repaired.** "on every read set r of at least m(m + 1) + |I| positions such that g descends to the set of i with e(i) ∈ r": the hypothesis of 1.3 and of the library's `small_menu`.
- **C03, the sections behind "testable", "legal" and "internally finite": repaired.** 2.5 lists HyperfiniteLengthCategories 4.9–4.11; 2.7, 2.9 and 3.10 list 3.6, 3.8 and 4.9–4.11; 3.23 lists 3.6 and 3.8; the Dependencies and the plan follow. The headings exist in that design (3.6 internal finiteness, 3.8 testable index types, 4.9–4.11 legality).
- **C04, the testable types of 3.22(c): repaired.** "The type of hands is testable, and for the projector of a packed tray in (c) so are the types of 0/1 matrices, keys and hands of draws of 2.9": the four class arguments of `Tray.Packed.project` (Lab/Project.lean).
- **C05, what ExtractionOfGaussianFlagsPartVI names: repaired.** "It names, as a comparison, the section on martingale differences that this roadmap adds to RandomMatrices."
- **N01, the family's sections without a section sign:** unchanged, as the note allowed; it is N01 below, with what I measured.

The repaired pattern of F01 (a wire where the library needs a twin) does not occur elsewhere: the nearness clause of 3.18(a) is `Twin.eq` (a twin and a wire); 3.18(b) is `Twin.add` (three twins); 3.19(a) is the glass's `pair` (two wires, and wires suffice: the pairing is a sum of dimensions of meets of literal cuts, which show preserves up to p-tiny errors); 3.20(b) is `Wire.cost` and `Twin.energy`; 3.22(b) is `Projector.follow` (two wires). The repaired pattern of F02 (a claim of non-smoothness) has no other instance.

## C01 — The Check of 3.13 on opposed constants rests on a section that no line of needs lists.

The Check computes pair(Z, const_c) + pair(Z, const_(−c)) = res(c)·tr Z − res(c)·tr Z "by the shift and pairing identities of HyperfiniteLengthCategoriesPartVI §2.5(c)". That section exists and states π(X, c(a)) = a·tr X, so the Check is true; but 3.13 needs only 3.11, neither 3.10 nor 3.11 lists that section, the Notation bullet of the Conventions names §§2.6, 2.7, 3.10 and 4.12–4.14 of that roadmap, and the plan's supplier entry has the same six. Only the supplier contracts say §§2.5–2.7. Either say on the Check that the section is used by the Check only, or add it to the lines of 3.10 and to the two lists.

## C02 — The plan's target 3.18 has one test where the section has two Checks.

The repair added to 3.18 the Check that the Horn clause needs a twin over Y, the negative control for the corrected statement, and changed the statement in the plan; the plan's tests for 3.18 still hold the identity cable alone. Someone who writes the package from the plan loses the one instance that tells the corrected clause from the earlier one. Add the test (the cable with links ⊤–⊤, ⊥–⊥, ℓ₁–ℓ₁ and ℓ₁–ℓ₂, on which Horn(0, bit ℓ₁, bit ℓ₂) fails).

## N01 — The sections of the five HyperfiniteLengthCategories roadmaps are still cited without a section sign.

The Conventions say so. I ran the section check on a copy of the README with the sign restored: each such citation is then answered "no roadmap has that name", because the five are accepted designs with no roadmap folder yet. In the bare form the check reads none of them as a section of this roadmap (2.5 lists HyperfiniteLengthCategoriesPartII 2.6 and 2.7 while 2.6 needs 2.5, and no cycle is reported), so no false edge arises; the supplier edges are simply not read. The sign goes back on every one of them, the entries added for C03 included, when those roadmaps have folders.

## N02 — One more homonym for the list "Other meanings stay apart".

SamplingFromExpandingNetsPartII, one of the closest open roadmaps, calls a pair of meters a ray; a ray here (3.10) is a legal family of flags over an ensemble. One clause in the list would say so.

## Verified sound

**Gates.** Dependency check:

    candidate: ExtractionOfGaussianFlagsPartV is not in the merge order yet; checked as if placed after ExtractionOfGaussianFlagsPartIV (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 960 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)
    sections: 0 finding(s) against 2617dbc727e5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line.

**Sources.** The author flagged no locator as unverified. For the fifteen sampled sections I opened the library files named on the Locator lines in the cache at commit 25d68c0: Lookup/{Compile, Sequence, Line, Local, Rep, Activate}, Dither/{Cone, Corner, Send, Fix, Codec}, Lab/{Metric, Chord, Tail, Bay, Integer, Reel, Bits, Fold, Horn, Room, Cable, Glass, Cost, Green, Lift, Tray, Slice, Projector, Project} and Taylor.lean: 31 files, none with `sorry`, `axiom` or `native_decide` among the 23 I scanned for them. 110 locator names of these files were matched by script against the declarations of the file named; all are there. For each sampled section I read the statements of its main declarations and set them beside the README: `lookup` and `length` (1.2); `Tilt` and `cone` (2.5); `through`, `line`, `jump`, `final_rank`, `cross`, `corner` (2.6); `send`, `cost_bounds`, `leak_send`, `leak_image`, `leak_send_lower` (2.8); `Codec`, `pad`, `encode`, `codec` (2.9); `Near.mono`, `Ray.chain` (3.11); `Opp`, `Splits`, `Bay`, `Cal`, `Beam`, `Span` (3.13); `Reel`, `mark`, `spin`, `pair`, `over`, `spin_pair`, `spin_flip`, `Opp.bits`, `spin_iff`, `beam_bits`, `split_of_bits`, `Near.high`, `over_of_le`, `near_of_over` (3.15); `Score`, `Fold` and its laws, `Horn`, `horn`, `Horn.high`, `Wave` and its laws (3.16); `room`, `pull` and its laws (3.17); `Green`, `Go`, `Cable`, `Wire`, `Twin` and its laws, `bay` (3.18); `sun`, `rise`, `start`, `trace`, `Bay.Wave.energy`, `one`, `Wire.cost`, `Twin.energy`, `green_iff`, `go_iff`, `bad_bounds`, `Ladder`, `of_transfer` (3.20); `Tray` and its laws, `Slice`, `link`, `parse`, `cable`, `linked`, `twin`, `energy`, `d2`, `within` (3.21); `Keyed`, `Ray.word`, `Keyed.block`, `Keyed.echo_key` (3.23); `curve`, `taylor`, `combo`, `taylorC`, `heat` (4.24). Hypotheses and conclusions agree clause by clause. Manuscript locators read at the page: OAI26TSF §13.2.2 with Definition 13.10 (p. 354, lines 17673 and 17676), §13.2.6 (p. 365, line 18224), Definition 13.14 (p. 367, line 18321), §13.2.7 (p. 371, line 18490), §13.2.9 (p. 379, line 18910; the test with three bounded derivatives at lines 18993–18994); OAI26BSD Definition 4.46 and Lemma 4.47 (p. 173, lines 8563 and 8568).

**Adversarial table** (the passages the repair changed, the sampled sections, the sections the first review gave no computed values for, and the headlines).

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.18(a) Horn clause, repaired | Go at the literal cuts a = cut(X, i), a′ = cut(X′, 1 − i), b = cut(Y, j), b′ = cut(Y′, 1 − j), c = cut(Z, i + j) | clauses 1–2 are OppBits of the two waves, clause 3 is SplitBits(X, Y, Y′), clause 4 is Horn at (i, j); the image's clause 4 is Horn(X̂, Ŷ, Ẑ) at (i, j); with c = cut(X, i) clause 4 is trivial and the image gives OppBits and SplitBits | holds; equals `Twin.horn`, `Twin.split`, `Twin.compl` | none |
| 3.18 new Check | links (⊤, ⊤), (⊥, ⊥), (ℓ₁, ℓ₁), (ℓ₁, ℓ₂); dims 1, 0, 1/2, 1/2 | complementary pairs among the walls of ⊤, ⊥, ℓ₁: only (⊤, ⊥), (⊥, ⊤); a ⊓ b = ⊤ forces c = w = ⊤, else a ⊓ b = ⊥; budget 1/2 ≤ 1·1/2; cuts of bit(ℓ₁): ⊤, ℓ₁, ⊥; Horn(0, bit ℓ₁, bit ℓ₂) at (0, 1): leak(ℓ₁, ℓ₂) = 1/2; no linked cut complements ℓ₁ | holds | none |
| 4.24 Comparison, repaired | derivative of the closed form | d/dx[(s² + x²)Φ + sxϕ] = 2xΦ + (s + x²/s + s − x²/s)ϕ = 2(xΦ + sϕ); then 2Φ(x/s); then 2ϕ(x/s)/s ≤ 2/(s√(2π)), 0.798 at s = 1, 7.98 at s = 0.1 | holds | none |
| Summary, short menu | against 1.3 and `small_menu` | r, s with e(i) ∈ r iff i ∈ s; g descends to s | agrees | none |
| 1.1 | (1 2 3) on three points; n = 0 | (1 3)(1 2), last factor first: 1 → 2, 2 → 3, 3 → 1; f(δ)² = f(0) = 1; empty product for \|X\| ≤ 1 | holds | none |
| 1.2(b) | `length m n` = (4n)((m+1)(m+1+m)); n = 3, m = 2; strong case | 4·3·3·5 = 180 ≥ 75, 150; `Pres k true` is respects and keeps, and keeping implies respecting | holds; equals `lookup` | none |
| 1.3 (headline) | counting for σ; the three cases of u ∈ r | \|r\| − \|s\| ≥ m(m + 1) + \|I\| − \|s\| places for D and I ∖ s; u = e(i): value g(x∘e)(i); otherwise σ(u) outside ι(D ⊔ I), in ι(D) or ι(j), j ∉ s, all fixed; CNOT sends 00, 01 to 00, 11 | holds; equals `small_menu` | none |
| 1.4 | `Scripts`, `scripts`, `echo_off`, `echo_at` | hypotheses \|ℱ\|ₕ·2^\|I\|ₕ ≤ 2^m and m(m+1) + \|I\|ₕ ≤ \|U\|ₕ; echo fixes u off the image; echo at e(j, i) is g(z)(i) | agrees | none |
| 2.5(a), (b) | the route's algebra; r = iΔ; b = 1…4 | two steps added: Δ − 2η ≤ [r(ρ+1, c+2) − r(ρ, c)] + a(c+1)/2 + a(c+2) − (3/2)a(c), which is w(j+1) − w(j); columns ≤ 2b² + b − 1 < 2m; (B + B²)(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη; bounds −2Δ, −2Δ, 0, 4Δ against 2Δ, 6Δ, 12Δ, 20Δ | holds; (a) equals `cone` | none |
| 2.6 | dim V = 1, m = 2, X the second row; (b) | fill = ⊤, row 1, ⊥; prof = 0, 0, 1; slab = ⊥, V; prof(X ⊔ Y, i+1) ≤ prof(X, i+1) + prof(Y, i+1) − prof(Z, i+1) from the modular law and Z ⊔ T ≤ (X ⊔ T) ⊓ (Y ⊔ T) | holds; equals `jump`, `final_rank`, `cross`, `corner` | none |
| 2.7 (headline) | the step from 2.6(c); cost algebra; two axes | left side averaged ≥ dim V/2 − 2ε + increment/2, so Δ = dim V, η = 2ε; 2M(dim V/2 + ε) + M dim V − 2(M(dim V − 4ε) − 4B dim V) = 8B dim V + 10Mε; C(40, 20)/4²⁰ = 0.12537, deficit 2.507, bound 37.49 against 2m − 8b = 8; √(272/π) = 9.305 | holds | none |
| 2.8(a)–(d) | projection k² → k with A = ℓ₁, B = ker; A = ker, B = ⊥, U = ⊤; A = U = ⊤, B = ℓ₁, Y = ⊥; the Check | (b): D(feed A, feed B) = 2 − 1 = 1 ≤ 1; (c): 1 ≤ 0 + cost(f, ⊤) = 1; (d): 1 ≤ 0 + 1 + 1; Check: 2 ≤ 0 + 0 + 2; route of (d): D(x, n ⊓ y) = D(x, n) + D(x ⊓ n, y), f(X ⊓ f⁻¹Z) = f(X) ⊓ Z, (Y ⊔ hi) ⊓ P = Y ⊔ (hi ⊓ P) for Y ≤ P | holds; equals the five declarations of Dither/Send.lean | none |
| 2.9(a)–(c) | averaging over the bit; inversion of a key; the size identity | avg dim deal = (avg dim X₁ + avg dim X₀)/2; avg_y(d(y) + d(invert y)) = 2·avg d ≤ 4β; dim obj(out) − D(plug(hi∘S, lo∘P), plug(lo∘S, lo∘P)) = Σ_src(lo S − hi S) + Σ_other(hi P − lo P) = dim plug(lo∘S, hi∘P) − dim plug(hi∘S, lo∘P) | holds; equals `Codec`, `codec` with δ = 4(8B·dim V + 10Mε) | none |
| 3.10 | dims 1 and 3, a = ⊤, ⊥ | mass 2; dim a = (1/2)/2 = 1/4 against 1/2 | holds | none |
| 3.11(c), (f), (g) | expansions | d2(X + Y, Z) ≤ energy X + energy Y + 2pair(X, Y) + energy Z − 2pair(X, Z) − 2pair(Y, Z); c(n) − c(0) = d/(1 + d), d/(1 + d)² ≤ 1/4; (E(u² − v²))² ≤ E(u − v)²·E(u + v)² | holds; `Near.mono` has q ≼_p 1, as (d) says | none |
| 3.12(a)–(c) (headline) | subspaces of 𝔽₂³, all 16; three lines | the five laws of (c) on the 6112 cases (a, b, x, y) with a, b complements and both Ports hypotheses: 0 violations; leak(ℓ₁, ℓ₂) = 1/2 | holds | none |
| 3.13 | const_c, const_(−c); the last clause of (a) | sum 0, energies (res c)²; energy(X + X′) = (energy X + pair(X, X′)) + (energy X′ + pair(X′, X)) | holds | C01 |
| 3.15(a)–(c) | r = 1, x = 0; integers in [−r, r]; a non-integer c; r = 0 | Σ h = (x + r) − r = x; h₀(0) + h₁(0) = 0; step pairing dim(meet) − (dims)/2 + 1/4, energy 1/4; flip(h_i)(x) = 1/2 iff x > −i iff x ≥ 1 − i at integers, and for −i < c < 1 − i the two differ by 1; 1[x ≥ i, x′ ≥ 1 − i] + 1[x < i, x′ < 1 − i] ≤ (x + x′)²; (x − y)² ≤ 2r\|x − y\|; empty edge set and X = 0 | holds; equals the declarations of Lab/Reel.lean and Lab/Bits.lean | none |
| 3.16 | constants 1, 2, 3; zero wave | high(const_c, i) = ⊤ iff i ≤ c; Horn(1, 2, 3) holds, Horn(1, 2, 2) fails at (1, 2) | holds; `Score` has the six fields the README lists | none |
| 3.17 | Ω = {1, 2, 3}, g = (1 2), h = (2 3) | pull(X, gh)(1) = X(2) = pull(pull(X, g), h)(1) | holds; equals `pull_mul` | none |
| 3.19 | the glass laws | leak(⊤, ⊥) = 1 gives dim show ⊥ =ₐ 0; leak(a, ⊥) = dim a gives dim show a =ₐ dim a; show ≡ ⊥ fails the first | holds; equals `Glass.dim`, `Glass.pair`, `wire` | none |
| 3.20(a)–(d) | f = id; three lines; all subspaces of 𝔽₂³ | f² = sun f − flip(sun(flip f)): max(f, 0)² + max(−f, 0)²; f(x) = start + Σ rise(i)·1[x ≥ t_i]; the criterion of (c) on 53 824 five-tuples with complements: 0 disagreements; bad = 0 and 1; bad ≤ 2 + 2 + 1 | holds; equals `green_iff`, `go_iff`, `bad_bounds`, `Ladder`, `of_transfer` | none |
| 3.21(a), (b) | tray (⊥, ℓ₁) in a plane; slices | share 1/2; leak(up ⊤, up ⊥) = 1/2 = share·1; share·dim(down ℓ₂) = 0 ≤ 1/2; share·dim(down ⊤) = 1/2 ≤ 1; cuts of see(R): ⊤ for t ≤ i, ⊥ for t > j | holds; equals the declarations of Lab/Tray.lean and Lab/Slice.lean | none |
| 3.22(c) | δ for the pad; Half | 4(8B dim V + 10Mε·dim V/2) = (32B + 20Mε)·dim V; divided by M·share·dim V: (32B/M + 20ε)/share; B/M = 1/5 at b = 4; Half(⊤, ⊤, ε) needs 2 ≤ 1 + ε | holds; equals `Half.stable`, `Tray.Packed.project` | none |
| 3.23 | echo with s ≠ ∅; `Keyed`, `Ray.word`, `block`, `echo_key` | \|r\| ≥ n ≥ m(m + 1) + \|I\|ₕ from the n bits e(j, i₀) | holds | none |
| 4.24(a)–(c) (headline) | the four sign cases; s = 1, x = 10, y = 0.1; φ₁(0.3) | 0, 0, −(a + y)² ∈ [−y², 0], (a + y)² ≤ y²; 103.01 − 101 − 2 = 0.01 > 0.002 with the wrong weight; 1.09·0.617911 + 0.3·0.381388 = 0.78794; remainder ≤ 2(\|t\|/s)t²E\|Z\|³ | holds; equals `taylor`, `combo`, `heat`, `taylorC` | none |
| RandomMatrices, planned section | Taylor remainder; integrability | \|∫₀¹(1 − t)(h″(x + ty) − h″(x))y² dt\| ≤ min(αy², κ\|y\|³/6); h′ of linear growth against square-integrable S and ξ | holds | none |

**Library declarations opened at the pins.** Mathlib: `Finset.prod_range_div` with its additive form `Finset.sum_range_sub` (Algebra/BigOperators/Group/Finset/Basic.lean); `Submodule.finrank_sup_add_finrank_inf_eq` over a division ring and `LinearMap.finrank_range_add_finrank_ker` (LinearAlgebra/FiniteDimensional/Lemmas.lean); `Module.finrank_pi_fintype` (LinearAlgebra/Dimension/Constructions.lean); `Submodule.pi` (LinearAlgebra/Pi.lean); `discrim_le_zero` (Algebra/QuadraticDiscriminant.lean); `IsModularLattice`, `sup_inf_assoc_of_le` (Order/ModularLattice.lean); `Equiv.Perm` (Logic/Equiv/Defs.lean), `ZMod` (Data/ZMod/Defs.lean); the six Gaussian declarations of Probability/Distributions/Gaussian/Real.lean. Tau Ceti: `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (value 2v√(2v/π)), `TauCeti.RankDegree.Semistable`, `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`. All exist under the names and files the README gives. Neither library has a replacement bound for martingale differences.

**Supplier citations resolved.** ControlledPermutationNetworks §§1.1, 1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.1–7.4 at its open head: 6.1 states that a word of length L is one of every length L′ ≥ L, 5.7 the trivial factors, 7.3 the lengths (2n − 1)(m + 1)(2m + 1) and twice that, 7.4 the fixed sequence. ExtractionOfGaussianFlags §1.2 (owe and tail against `gaussianReal` 0 1, clause (d)) and §2.7(d) (apart, bad, flag transfers, with the values 0 and 1 of the Check of 3.20). ExtractionOfGaussianFlagsPartIV §0.21, clauses (ii) and (iii). ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2(e), 3.1–3.3. The five HyperfiniteLengthCategories designs: every cited id is a heading there, and the Conventions' account of which layer holds which sections is right for all five; I read §§4.13(a), (e), 4.14(a), 2.5(c), 2.6(c), 2.7(c) and 4.12 of Part VI for what 1.4, 2.8, 3.11, 3.13, 3.14 and 3.21 take from them. On main: StandardDistributions §1.10 (absolute moments), RandomMatrices §§0.1, 2.5 and 10.1, MartingaleCentralLimitTheorem §1.1. ExtractionOfGaussianFlagsPartVI cites this roadmap at 1.1, 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, all present, and its use of 3.18 is through twins and wires.

**The planned addition.** `martingale-difference-replacement`: RandomMatrices is on main; its Layer 2 (concentration, replacement and norm bounds) ends at §2.6, and no sentence of its README cites a §2.7 of its own, so the expected id is free; the statement is a bound for one finite row under any filtration, at the generality of that layer's §2.5; a search of the open roadmaps and of main for a replacement inequality for martingale differences finds only the comparison in ExtractionOfGaussianFlagsPartVI; the README lists it under its supplier as a section the package adds, with its route, and says it is on no route here. No target takes it as a prerequisite, which agrees with that. No finding.

**Duplication audit.** Nothing in Layers 1–4 restates Mathlib, Tau Ceti or another roadmap: 1.2(a) is cited, the wall is the case of ExtractionOfGaussianFlagsPartIV §0.21, the Gaussian moments are cited. A search of the open roadmaps and main for the wall, calibrated systems, the squared hinge and random 0/1 maps finds them only here and, as uses, in ExtractionOfGaussianFlagsPartVI. The overlap facts list no dropped id, no open revision of this roadmap and no second copy.

Overlap check: read ExtractionOfGaussianFlagsPartVI, SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlags; the quotient of a lattice by a valuation modulo a convex subgroup is owned by ExtractionOfGaussianFlagsPartIV §0.21 and cited here; nothing else shared (the rays of SamplingFromExpandingNetsPartII are another object, N02).

**Headline theorems.** The short menu (1.3), the rank of a random 0/1 map (2.7(b), (d)), the wall (3.12(a)), the Gaussian expansions (4.24). A design has no Lean file; the Conventions plan one that states 1.3, 2.5(b), 2.7(d) and 4.24 and names the statements at a scale as not statable, with their carriers. This lane does not elaborate.

Downstream use: keyed invariance 3.23(b), 9 clauses: U, R internally finite → HyperfiniteLengthCategories §3.6; tapes testable → §3.8 there; room → 3.17; keyed, menus, align, sew, pure, himage → 3.23 and HyperfiniteLengthCategoriesPartVI §4.13(e); Scripts → 1.4; hlength p-moderate → 1.2 and HyperfiniteLengthCategoriesPartII §1.1; implant, echo → 1.4; ≈ → 3.10; the word step → 3.11(f).

Downstream use: a packed tray has a projector, 3.22(c), 7 clauses: tray, share → 3.21; room → 3.17; tilt, B → 2.5; Half, packed → 3.22(c); codec → 2.9; δ ≺_p M·mass → 3.22(a); testable matrices, keys, hands, hands of draws → 3.22 and 2.9.

Downstream use: the one-step expansions 4.24(a), (c), 5 clauses: Z → Mathlib `ProbabilityTheory.gaussianReal`; owe, tail → ExtractionOfGaussianFlags §1.2; w → 4.24; s > 0 → the statement; c₃ → StandardDistributions §1.10 and `TauCeti.Probability.integral_abs_pow_three_gaussianReal`.

Source independence: 20 passages compared with 3 sources (7 manuscript passages at the locators above, 13 docstrings of the library), none shared beyond forced terms of at most 6 words ("legal family of pairwise orthogonal idempotents" at OAI26TSF line 18321); largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib's folders: Layers 1, 2, 4 take Lookup, Dither and Taylor, Layer 3 takes Lab and Lookup/Activate, and 3.22 → 2.9 and 3.23 → 1.4 force Layers 1 and 2 before 3 (see the human reviewers' section).

Research link: the four layers are the tools of the second half of the collection's formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026), which its results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups use; rests on the README Summary and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection, whose library carries 1.3, 2.7(b), 3.12 and 4.24 (files read). Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI.

Filed text: 25 sections compared; departures: none. The one departure of the first round, in 3.18(a), is repaired to the filed wording of §18(a) (board issue 42167). Where the filed text cites "the addition written in Part IV §12" and "the addition written in HLC Part III §8", the design cites ExtractionOfGaussianFlagsPartIV §0.21 and HyperfiniteLengthCategoriesPartIII §0.21, the names those texts have now; the filed "addition to RandomMatrices §2.5" is planned as a section at the end of that roadmap's Layer 2. 2.5(b), 2.7(d), 1.4(c) as a lettered clause, the Checks and the Needs entries for the base sections are beyond the filed text, and I found each true.

## Not verifiable

- Elaboration: not available in this lane, and a design has no Lean file.
- The library's proofs were read as text, not built; "closed term" rests on the absence of `sorry`, `axiom` and `native_decide` in the files scanned.
- The statements of 3.14 and 3.19–3.22 at a scale were compared with the library's statements and their routes checked line by line where the table shows values; I did not construct a model of a length category at a scale with a non-archimedean residue field, so the instances are finite-dimensional ones with p-tiny meaning zero.

Automatic checks set aside as false positives: the five "found nowhere" citations of HyperfiniteLengthCategories and its Parts II, III, IV and VI; they are accepted designs on the board, earlier in the merge order.

## Source issues

- none

## For the human reviewers

- Layers 1, 2 and 4 take the library's folders Lookup, Dither and the file Taylor, and Layer 3 takes Lab with Lookup/Activate; the filed text (board issue 42167) fixes these layers. Whether a formal library's folder layout counts as a source's arrangement is yours to decide.
- 2.5(b) and 2.7(d), over an ordered field and a division ring, are the design's own general forms; the collection's library proves the forms at a scale. No refereed source states either.
- All three sources are machine-written and unrefereed (openai/math at commit 25d68c0, Apache-2.0, copyright line of the licence not filled in).
- The HyperfiniteLengthCategories family is cited from accepted board designs with no roadmap folder; the section check cannot read those citations (N01), and this roadmap cannot be ported before they have folders.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "17afe51b24ffdbbabacde4d45e853b4257e43f63", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
