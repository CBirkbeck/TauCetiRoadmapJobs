# Triage report: TARGET-SamplingFromExpandingNets (board issue #41558)

**Verdict: `design`**, roadmap `SamplingFromExpandingNets`.

- It is a new roadmap, Part I of a two-part family whose Part II is board target #41559.
- No open target or design plans its objects, and no roadmap, open pull request or library owns
  them.
- It does not continue an existing roadmap in the same direction. It consumes the
  HyperfiniteLengthCategories family and compares with MetricPoincareInequalities.

## 1. Consolidation with the open targets and designs

I compared by mathematical object: clocks, beats, screens, readers, rigs, lasers, menus,
permutation nets on flags, expansion, ports, gossip, midpoint programs, tiles, towers, the
transform of a beat, short convolutions and synchrony.

- **SamplingFromExpandingNetsPartII** (#41559). This is the continuation by the same filer:
  returns, fills, tolls, rays, levels, the decrement chain, marches and the sampling theorem (its
  §19(b)). It cites this part by section (§4 below). There is no overlap: Part II starts where
  this part stops.
- **MetricPoincareInequalities** (design #42700). It owns the same arguments for maps from
  finite state spaces into metric spaces with real distances. This target restates them for legal
  maps into flags, with residue averages over hyperfinite types, distances in G.R and negligible
  errors. Both filings say no section of MPI is applied. MPI's triage already lists this target
  as a consumer by comparison and binds its numbering. Not a merge.
- **HyperfiniteLengthCategories Parts I–VI** (designs #42849, #42868, #42875, #42876; targets
  #41556, #41557). They own the framework and are suppliers. I read the HLC-VI issue text (no
  board file yet): its §§10–16 are arenas, views, integral flags, midpoints, quadrilateral gaps,
  tapes, sectors and gradings. None is a net, gossip, a tower or a beat.
  - Its §13(e) "menus" are finite sets of permutations of packets: a homonym (C6 of the triage
    file).
- **ExtractionOfGaussianFlags Parts I, III, IV, V** (#42163, #42165–#42167). Parts I, III and IV
  cite this target (consumers). Part V's "permutation menus from a short gate list" and "rays"
  are its own objects.
  - Part III says it carries the arguments of this target's §§8–9 over to flags with midpoint
    errors. That is a different statement downstream of this one, so it is not a merge. I note in
  the triage file that its design should cite §§8–9 for the exact case.
- **ObstructionToMixingPartIII** (#41708) and **VerticalFluxReductionPartII** (#42192):
  consumers.
- **ControlledPermutationNetworks** (#42691): permutations of bit strings built from controlled
  gates. A different subject.
- **ActivationOfProjectedProductsPartII**: its triage already notes that its rig is not this
  target's rig.

## 2. Is it planned already?

Searches with `roadmaps grep` (main and the heads of 451 open roadmap pull requests, READMEs):

- `SamplingFromExpandingNets`: no match on main or in any open pull request.
- `gossip`, `midpoint averag`, `expanding net`, `Synchrony`: no match.
- `lazy walk`: only standard Markov-chain material in a bulk pin-bump pull request (#5447).
- `operator coefficients`, `block Toeplitz`, `Toeplitz`, `frequency response`,
  `cyclotomic polynomial`, `orthogonality of characters`, `Φ_N(`, `values in an abelian group`,
  `transform with values`, `rank … convolution`. None states A1 or A2 (§5):
  - the character-orthogonality matches (GowersUniformityNorms, BooleanFunctionAnalysis,
    CommunicationComplexity, ShortGRH, RiemannHypothesisForDirichletLFunctions parts,
    CompactGroupsPartII, AnalyticNumberTheoryPartI) are all complex-valued;
  - ToeplitzOperators owns block Toeplitz operators on Hardy spaces, which is infinite-dimensional
    operator theory;
  - the "rank … convolution" matches are sheaf convolution and ℓ-adic settings.
- A board issue search (`gh issue list --search "SamplingFromExpandingNets in:body"`, read only)
  found seven open issues: this one, Part II and the five consumers listed in the triage file.

## 3. Checks of the suppliers' section ids

Every id the filing takes from another roadmap was checked in that roadmap's filed text (board
designs) or its README (main).

- **HLC-I.** §§4–12 by headings: internal types §4, transfer §5, internal maps and [n] §6, hyper
  arithmetic §7, horizon and testable types §8, legality §§9–12. HLC-I's triage lists this
  target as citing §§5–7. The filing cites the wider §§4–12, which all exist.
- **HLC-II.**
  - §1 orders of magnitude.
  - §2(e): testable iff |I|ₕ ≼_H 1, used in §1(b).
  - §6: res.
  - §7(d) and §12(a): small types.
  - §8: extrema.
  - §12(d): avg over I × J as iterated averages.
  - §13(e): f(i) ≤ f(i + 1) for i < n with n moderate gives f(0) ≤ f(n), the exact ascent used
    in §§9, 14, 15.
  - §14(f): internal permutations.
- **HLC-III.**
  - §9(c): U ≤ V with dim V ≤ dim U gives U = V.
  - §12: maps, images, kernels.
  - §15: Πₕ, single, eval.
  - §16: copi, sums, joins.
  - §17(d): dim Π = Σ dim.
  - §18(e): the sum of 2^b copies of f keeps ker f when id + id has kernel ⊥.
  - §19(b): peeling.
  - §19(c): triangular rank.
- **HLC-IV.**
  - §2: within [a, b].
  - §4(a): span.
  - §4(d): (X + Y)_t ≤ c iff X_a ⊓ Y_b ≤ c whenever t ≤ a + b.
  - §6: layer lifts.
  - §8(c): codes; X ≤ Y iff x_i ≤ y_i at atoms of positive mass.
  - §9: joint frame.
  - §10: moment, pair.
  - §11(d): feed. The filing's feed(F, f, 0) is f(F_t) ⊔ 0_t, so it has cuts ⊤ for t ≤ 0 and
    f(F_t) for t > 0, as filed.
- **HLC-VI** (issue text only):
  - §10(b): d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y).
  - §12(d): d² = Σ_i (res x_i − res y_i)²·mass(i) in a frame.
  - §13(a): pseudometric and triangle inequality.
  - §13(b): mid = scale(X + Y, 1/2) and the CN inequality.
- **MPI** (filed text):
  - §5(a)–(c): one round, and invariant convex families.
  - §6(b), (c), (f): contraction, the energy sum, varying laws.
  - §7(b)–(d): Jensen and the cost of consensus.
  - §8(c): the product inequality Var ≤ 2·avg Var(rows) + 2·avg Var(columns), whose first
    inequality is this target's §8(b).
  - §8(d): lifting with residual moves.
  - §9(c)(iii): the relative form with k ≥ 8K′. This target's §17(a) takes K′ = 4,000,000 and
    k ≥ 32,000,000, as the Classification says.
  - §11: the products, with §11(c) the balanced replacement product.
  - §12: iteration.
- **SamplingAndDiscreteFourierAnalysis** (main): Conventions (`ZMod.dft` with e(−jk/N)), §1.1,
  §1.2, §2.1. No open pull request changes it (`roadmaps overlaps`).
- **ConvolutionLayersAdjointsAndSpectra** (main) §2.1: block diagonalisation of the real
  multi-channel circular convolution. #7134 changes this roadmap and keeps §2.1 (checked at its
  head).
- **ExpanderConstructions** (main) §§2.2, 3.1, 3.2, 4.1. #5447 (a pin bump) keeps them (checked at
  its head).

## 4. Consumers (ids read from their issue texts)

- **Part II (#41559)** cites:
  - §§1–6;
  - §8, with (b) and (d);
  - §9;
  - §10(b);
  - §11(a);
  - §14, with (b);
  - §15(a)–(d);
  - §18(e);
  - §§19–20, with 20(a) and 20(c);
  - §21.

  Its §5 states the Lean's `SAM/Augment.lean` form of A2(i) at λ = 1.
- **ObstructionToMixingPartIII (#41708)** cites §§1, 1(a), 3–7 and 21, and Part II §19(b).
- **ExtractionOfGaussianFlags (#42163)** cites §§1 and 6.
- **ExtractionOfGaussianFlagsPartIII (#42165)** cites §§1, 1(a), 2, 2(a), 2(b), 6, 6(c), 8, 8(a),
  8(c) and 8(d), and compares §9(b)(i)–(ii).
- **ExtractionOfGaussianFlagsPartIV (#42166)** cites §2.
- **VerticalFluxReductionPartII (#42192)** cites §6.

## 5. The two additions asked of SamplingAndDiscreteFourierAnalysis

**A1, at Layer 1: the transform with values in an abelian group.** I searched for the clauses by
object.

- **Mathlib:**
  - `ZMod.dft` (Analysis/Fourier/ZMod) is defined for complex vector spaces only, with
    `ZMod.dft_dft`.
  - `IsPrimitiveRoot.geom_sum_eq_zero` needs a domain.
  - `AddChar.sum_eq_ite` (Algebra/Group/AddChar) needs characters into a domain.
  - `AddChar.sum_apply_eq_zero_iff_ne_zero` (Analysis/Fourier/FiniteAbelian/PontryaginDuality)
    is for complex characters.
  - `Polynomial.prod_cyclotomic_eq_X_pow_sub_one`, `Polynomial.cyclotomic.dvd_X_pow_sub_one`
    and `Polynomial.cyclotomic_dvd_geom_sum_of_dvd` exist and serve the route.
- **Tau Ceti:**
  - `AddChar.fourierTransform` and `AddChar.fourierTransformEquiv`
    (TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual) transform functions on a finite module
    with values in a commutative semiring through a character, inverted over a finite field
    when Σφ = 0. That is another generality: it has no endomorphism of an abelian group.
  - `ZMod.dft_addConvolution` (TauCeti/Analysis/Fourier/ZMod) is complex-bilinear.
- **Conclusion:** only special cases or other generalities are stated, so the whole of A1 is
  recorded as the addition.

**A2, at Layer 2: convolutions with operator coefficients.**

- Mathlib has no rank bound for multiplication by an operator-valued polynomial. I searched
  `LinearAlgebra`, `Polynomial` and `Matrix` for Toeplitz, convolution and rank.
- Tau Ceti has none either (`grep` for dft, Toeplitz and convolution rank).
- ConvolutionLayersAdjointsAndSpectra §2.1 is the real cyclic case with T = N and U = X, where
  (ii) is an equality.
- **Conclusion:** the whole of A2 is recorded as the addition, with that section cited for its
  case.

**Routes and examples checked by hand.**

- **A1(i).** With g = gcd(a, N), d = N/g > 1 and τ = ζ^g, the sum is (N/d)·Ψ(ζ) with
  Ψ = (X^N − 1)/(X^g − 1). Ψ is a product of Φ_m over the m dividing N but not g, so Φ_N divides it
  (g < N).
- **A1(ii).** The coefficient computation gives 𝓕_(ζ⁻¹)∘𝓕_ζ = N. A nonzero x₀ with N·x₀ = 0 has a
  constant function killed by 𝓕_ζ. Bijectivity: 𝓕_(ζ⁻¹) is 𝓕_ζ followed by z ↦ −z.
- **A1, the Γ form.** The image of a nonzero χ is a subgroup of order d > 1 and its fibres have one
  size.
- **A1, N = 6.** Φ_6(−1) = 3, and Σ_(z<6) (−1)^(2z) = 6 ≠ 0.
- **A2(i).** I checked the change to powers of s − λ (unitriangular with scalar entries, so it
  preserves U^T), the coefficient of (s − λ)^m, and the filtration W_m.
  - The ρ clause: independence over K(s) gives the T·ρ independent elements s^r·A·u_k.
  - The minors argument at λ.
  - The example A = s^p − s over 𝔽_p: every A(λ) = 0 and ρ = 1.
  - Cyclic times: A = 1 − s with N = T = 2 gives dim C = 1 < 2·1.
- **A2(ii).** 𝓕_v(C x)(z) = R(z)(Σ_r u^(zr) x_r), using v^(zr)∘f_i = f_i∘u^(zr).
  - The N = 6 counterexample: v = −1 and A = 1 − s², with u = −1 on X. C is injective on
    polynomials of degree < 4, so dim C = 4, while every R(z) = 1 − (−1)^(2z) = 0.
  - The bound by values: a polynomial of degree < N with N distinct zeros is 0.
- I did not rerun the filed random tests (2,893, 5,000 and 591 cases). They stay Checks of the
  filing.

## 6. Checks of the filed mathematics (spot checks)

Machine-written sources, so I recomputed the constants and identities most likely to slip.

- **§1(b).** n ≼ q^10 gives 2^n ≤ (2^(q^10))^(2^k) ≤ N_H^(2^k), so the type is testable by HLC-II
  §2(e).
- **§8(a), the e-inequality.** gap(A, A∘e) ≤ 2gap(A, B) + 4gap(B, B∘e) + 4gap(B∘e, A∘e), and the
  last term equals gap(B, A) by reindexing. Total 6gap(A, B) + 4gap(B, B∘e).
- **§16(a).** The slice term is ≤ 2·land + 2(2·land + 16·swap) = 6·land + 32·swap, using §8(a) at
  a = 1/2 (variance(F) ≤ 2variance(H) + 16gap). Doubled, plus 2·air: 12·land + 64·swap + 2·air.
- **§16(b).** The key weights 1/2 (turn), 1/4 (swap) and 1/4 (cloud) give 4·edge = 2·turn + swap +
  sky.
- **§16(c).** e = p(v), A = F(u, i, ·), B = F(v, i, ·), averaged over u, v, i, gives 6·air +
  4·turn.
- **§16(d).** 7202·air ≤ₐ 720,200·sky; then 720,200·sky + 64·swap + 4800·turn ≤ 10⁶·(sky + swap +
  2·turn) = 4·10⁶·edge(move).
- **§17(a).** V₀ ≤ₐ 24R̄ + 8·10⁶Ē + 16Ḡ. Then 32·10⁶Ē ≤ 2V₀ and Ḡ ≤ Ē_s, so V₀ ≤ₐ 48R̄ + 32Ē_s and
  avg price ≤ₐ 48R̄ − 68Ē_s ≤ 48R̄.
- **§18(c).** f(r) = alarm(h − r), with §10(a) decay at a = 1/48 over h ≼ L steps and alarm(0) = 0.
  §10(b) makes res((1/48)^h) non-negligible.
- **§18(e).**
  - Tickets have 25 + (s + 3)·2^25 bits, and 3·2^25 + 25 < 2^27 ≤ h₀/2^23 for h₀ ≥ 2^50, so they
    fit in h₀ bits.
  - The least h with n ≤ h₀(2^h − 1) has h₀(2^h − 1) < 2n + h₀ and h ≤ 5L.
  - So every window is slim.
- **§19(b).** s = 2^(b−1−e) gives s·a ≡ N/2 (mod N) for a = 2^e·o with o odd, and reindexing
  negates the sum.
- **§19(c).** With all weights equal, triangular rank gives res(N)·dim X ≤ dim range F_u, hence
  ker F_u = ⊥.
- **§20(b).** For lanes s ≤ r, encode(s) = encode(r + δ_i) forces s = r and i = j, since
  r + δ_i < T + M² = N.
- **§20(c).** res(N)(x − y) ≤ res(M)²·x, and res(M)²/res(N) ≺_d 1.
- **§21.** (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)². For each z, (a, b) ↦ (A_z, B_z) is a
  bijection of [N] × [N]. δ_i ≤ M², as num(i) ≼_q 1 ≤ M.
- **§3(c), Reads.** The Lean's last clause (`Rig.lean`, `Reads`) is one-directional
  (a ∈ θ → b ∈ θ). With the symmetric hypothesis this is the filed "both in θ or both outside".

No error was found.

## 7. Sources and locators

Both are fetched through the sources service, recorded in
`packages/SamplingFromExpandingNets/sources.toml`, and pass `sources check` (0 problems). There is
no needs-references request.

**OAI26TSF** (M2, `paper.pdf` at commit 25d68c0, author page, certified).

- Printed pages equal page positions. Running heads: OAI26TSF line 14627 (p. 294), 14677 (p. 295),
  14723 (p. 296), 14987 (p. 301), 16813 (p. 338), 16958 (p. 341), 17216 (p. 346).
- Items:
  - §11.1, OAI26TSF line 14648;
  - §11.1.1, line 14655;
  - Definition 11.3, line 14678;
  - Definition 11.4, line 14693;
  - (11.1), line 14707;
  - Theorem 11.6, line 14733;
  - Definition 11.11, line 14988;
  - Theorem 12.9, line 16847;
  - §12.4.2, line 16979;
  - the paragraph "One matrix for all occurrences of a bit", line 17222.
- The filed Differences agree with the text:
  - K ≥ 10, e_j = exp((log d)^j) and e_3.2 ≤ N ≤ e_3.3, lines 14659–14667;
  - graphs on bit strings of each length 0..H with at most H/L^10 fair bits, lines 14663–14666;
  - 2 invertible, line 14670;
  - |X| ≤ 10, line 14675;
  - the expected-rank conclusion, line 14736.

**OAI26lib** (openai/math `lean/OAI` at commit 25d68c0, author page, certified).

- Keyed by `EllipticRank/SAM/Supply.lean`. Its extraction lines are the file lines + 4:
  OAI26lib line 23 `Site` (file line 19), line 48 `Supply` (44), line 94 `Port.supply` (90).
- 30 more SAM files and three located files were read through scratch manifests at the same commit.
  These are working copies, not recorded in the roadmap's manifest.
- Every filed file:line range agrees. Declarations at the filed lines:
  - **Layer 1:**
    - `Clock.lean`: 18 `Clock`, 37 `Fast`;
    - `Balance.lean`: 38 `Balanced`;
    - `Deck.lean`: 15 `Deck`, 48 `refresh`;
    - `Bits.lean`: 91 `Slim`, 92 `Tiny`;
    - `Rig.lean`: 20 `Beat`, 39 `Screen`, 51 `Reads`, 66 `Rig`, 104 `Laser`, 123 `Play`, 126
      `Choir`, 155 `Menu`, 167 `Menu.Solves`;
    - `Port.lean`: 21 `Net`, 34 `Expands`, 44 `Port`;
    - `Spec.lean`: 16 `Sampling`, 30 `phaseShift`, 35 `echo`, 40 `Synchrony`.
  - **Layer 2:**
    - `Gossip.lean`: 83 `gossip`, 105 `variance_gossip`;
    - `Price.lean`: 44 `variance_pair`, 70 `price`, 97 `gap_shift`;
    - `Walk.lean`: 69 `walk`, 91 `Wind`, 154 `stroll`;
    - `Decay.lean`: 38 `decay`, 111 `decay_gap`;
    - `Embed.lean`: 46 `Embeds`, 62 `Expands.base`;
    - `Marks.lean`: 44 `Holds`, 54 `Marks`, 87 `Shows`, 159 `Shows.merge`;
    - `Unroll.lean`: 106 `game`, 148 `game_succ`;
    - `Trace.lean`: 20 `Trace`, 86 `run`;
    - `Cast.lean`: 23 `Cast`;
    - `DAG.lean`: 53 `DAG`;
    - `Mix.lean`: 26 `Mix`, 60 `Mild`, 68 `mild_decay`, 79 `shrink`, 106 `cost`;
    - `Decouple.lean`: 26 `variance_bound`, 59 `decouple`.
  - **Layer 3:**
    - `Zig.lean`: 18 `Tile`, 30 `move`, 131 `bound`;
    - `Power.lean`: 24 `Wind.discount`, 74 `Block`, 91 `block_discount`;
    - `Tower.lean`: 18 `Window`, 119 `net`;
    - `Climb.lean`: 84 `alarm`, 135 `expands`;
    - `Supply.lean`: 19 `Site`, 44 `Supply`, 90 `Port.supply`.
  - **Layer 4:**
    - `Tone.lean`: 18 `Time`, 117 `orthogonal`;
    - `Fourier.lean`: 24 `pulse`, 70 `fourier_ker`, 92 `T`, 132 `ray`, 136 `conv`, 143 `tuned`, 149
      `Good`, 178 `bound_dim`;
    - `Lead.lean`: 31 `Clock.lost`, 77 `leading`;
    - `Sync.lean`: 146 `synchrony`.
  - **Part II and located files:**
    - `Sampling.lean`: 86 `sampling`;
    - `Augment.lean`: 73 `augment`;
    - `XTR/Metric.lean`: 45 `mid`, 56 `d_mid_sq`;
    - `RankCircuits/SQ/RawPts.lean`: 49 `d`;
    - `RankCircuits/NSA/Step.lean`: 38 `Legal.ascend`, 47 `Legal.descend`.
- The hypotheses of `Sampling` and `Synchrony` in `Spec.lean` match the filed §7(a) and §7(c)
  exactly. So do `Expands` (any `d : G.R`) and `Port`. The theorem `sampling` proves `Sampling c V`
  for all c and V.

## 8. Why `design` and these instructions

- No owner exists, so the verdict is not `duplicate`.
- The objects are new. The theory is the collection's own, built on the HLC family, which it
  consumes rather than extends, so the verdict is not `part-ii`.
- No open target or design plans the same theory, so the verdict is not `merge-into`.
- The corrections C1–C8 in the triage file come from the checks above:
  - C1: six consumers cite ids;
  - C2: manuscript lines become pages, library lines become declaration names, as the family's
    other triages require;
  - C3: the forward pointers to Part II;
  - C4: the Lean's arbitrary error scale;
  - C5: the additions are comparisons, not route inputs;
  - C6 and C7: homonyms and letter clashes.

## 9. Suspicious text

None. No issue, file or fetched text contained an instruction addressed to the agent.
