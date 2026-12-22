Verdict: design
Name: SamplingFromExpandingNets
Base: none
Owner: none

## Scope

This is a new roadmap, Part I of a two-part family. Part II is its own board target (#41559) and
becomes the roadmap SamplingFromExpandingNetsPartII on this base. The filed text
(`packages/SamplingFromExpandingNets/filed.md`) is the specification. The report
(`reports/TARGET-SamplingFromExpandingNets.md`) records the searches and the checks of the filed
mathematics.

The roadmap states, in the form of the collection's Lean development (folder
`lean/OAI/NumberTheory/EllipticRank/SAM` of openai/math), the objects and two contracts of the
collection's sampling theorem. It proves two theorems: the supply of expanding nets of every slim
size from one port (§18(e)) and synchrony (§21). The objects are clocks, beats, screens, readers,
rigs, lasers, solving menus, permutation nets, expansion and ports. They live over the
collection's framework: internal types, legal families, scales, residue fields, length categories
at a scale and flags, all from the HyperfiniteLengthCategories family. Nothing on main, in the open
roadmap pull requests, on the board or in the pinned Mathlib and Tau Ceti states any of these
objects (report, §§1–2).

The roadmap owns four layers, as filed and named by their mathematics:

- **Layer 1, the objects and the contracts (§§1–7).** Clocks and their orders of magnitude (§1).
  Balanced maps, decks and bit budgets (§2). Beats, screens and readers (§3). Rigs and lasers
  (§4). Plays, choirs, menus and solving (§5). Nets, variance, edge energy, expansion and ports
  (§6). The sampling property Sampling(c, V) and the synchrony property Synchrony(c, C) (§7).
  Sampling(c, V) is only a definition here; it is the headline of Part II.
- **Layer 2, gossip and midpoint programs (§§8–15).** Distances, gaps and one round of gossip
  (§8). Lazy walks and gossip in law (§9). Telescoping at a clock and geometric decay (§10).
  Embeddings and expansion defects (§11). Marks (§12). Tree games (§13). Midpoint programs:
  traces, casts and DAG runs (§14). Gossip runs and consensus (§15).
- **Layer 3, the supply of expanding nets (§§16–18).** Tiles (§16). Powering by lazy walks
  stopped at a uniform time (§17). Towers, their gates, and the supply theorem (§18).
- **Layer 4, beats and synchrony (§§19–21).** The transform of a beat (§19). Short convolutions
  (§20). The synchrony theorem (§21).

The order of the layers is forced. Layer 2 runs gossip on the nets of §6 and the decks of §2.
Layer 3 needs the consensus and midpoint programs of §§14–15 (the gates of §18(b) are a DAG run)
and the decay of §10. Layer 4 needs only §§1–3 and the HLC parts, and its §21 proves the contract
of §7(c).

Boundaries. These are owned elsewhere and imported by name and section, never restated:

- **HyperfiniteLengthCategories, Parts I–IV and VI** (board designs #42849, #42868, #42875,
  #42876; Part VI is target #41557, claimed). They own the universe, scales, R_G and residue
  sums, length categories, flags, the distance d and mid. See Suppliers for the sections.
- **MetricPoincareInequalities** (board design #42700). It states the Poincaré calculus on finite
  state spaces. This roadmap compares its §§6, 8–9, 11 and 15–18 with it, and applies no
  section of it (filed Conventions). That roadmap's triage keeps its section numbers for these
  comparisons.
- **SamplingAndDiscreteFourierAnalysis** (main). Its Conventions and §§1.1–1.2 and 2.1, plus
  the two additions A1 and A2 below, are the classical statements behind §§19–20.
  ConvolutionLayersAdjointsAndSpectra §2.1 and ExpanderConstructions §§2.2, 3.1, 3.2 and 4.1
  (main) are compared only.
- **Part II** (#41559) owns the sampling theorem (its §19(b)) and everything after the contracts:
  returns, fills, tolls, rays, levels, the decrement chain and marches. This part never cites
  it (C3).

### Corrections and conventions (binding on the design)

- **C1, section ids.** Six board targets cite this part by the filed ids `§k(x)` (see
  Consumers): Part II nearly everywhere, ObstructionToMixingPartIII §§1, 3–7 and 21, and
  ExtractionOfGaussianFlags Parts I, III and IV §§1, 2, 6 and 8, and VerticalFluxReductionPartII
  §6. Keep the section numbers and the item letters, including §9(b)(i)–(iv) and §§15(a)–(d),
  18(e), 20(a)–(c).
- **C2, citations of M2.** Cite the manuscript by printed number and page, never by lines of
  `build/main.tex` as the filing does. Printed pages equal page positions in the PDF at commit
  25d68c0. Checked against the running heads:
  - §11.1 and §11.1.1, p. 294;
  - Definitions 11.3 and 11.4 and the graph inequality (11.1), p. 295;
  - Theorem 11.6, p. 296;
  - Definition 11.11, p. 301;
  - Theorem 12.9, p. 338;
  - §12.4.2, p. 341, whose paragraph "One matrix for all occurrences of a bit" is on p. 346.

  Cite the formal library by file path and declaration name at commit 25d68c0, as the family's
  other triages require (HyperfiniteLengthCategories C5). For example: `SAM/Supply.lean`,
  `Port.supply`; `SAM/Sync.lean`, `synchrony`. The filed line locators were checked and are
  right; the declaration names are in the report and in the manifest's version note.
- **C3, direction of supply.**
  - No Needs line cites Part II or a consumer.
  - The filed "Route: Part II §19(b)" of §7(a) becomes a prose pointer: "proved in the second
    part of this roadmap". The same holds for the pointer to Part II §5 (the Lean's
    `SAM/Augment.lean` form of A2(i) at λ = 1).
  - The comparisons with MetricPoincareInequalities, ExpanderConstructions,
    ConvolutionLayersAdjointsAndSpectra and SamplingAndDiscreteFourierAnalysis live in this
    roadmap's Classification lines. None of those roadmaps may cite this one.
  - MetricPoincareInequalities' remark that its §§5–9 hold over ordered fields stays a remark
    there, as its triage settled.
- **C4, generality of Layer 3's error scale.** As the filing notes and the Lean confirms
  (`Expands (d : G.R)`, `Zig.bound {d : G.R}`, `Wind.discount`, `block_discount`,
  `Expands.base`), §§11, 16 and 17 hold with any e ∈ G.R in place of d = res q. The design states
  them for every e. §§6(c), 10, 15 and 18 keep d = res q: the tower uses §10(b) at the clock.
- **C5, the two additions.** A1 and A2 (Suppliers) are general statements written into
  SamplingAndDiscreteFourierAnalysis. They are not inputs of the routes of §§19–20: those routes
  are complete from HLC-III and §§1–3. Name them in the Classification lines of §19 and §20, and
  in the Needs lines only as "(compared)". Deliver them as addition units in the package lane.
  Until the units have ids, cite them in layer form: "SamplingAndDiscreteFourierAnalysis Layer 1
  (its section on the transform with values in an abelian group)" and "Layer 2 (its section on
  convolutions with operator coefficients)".
- **C6, homonyms.** The README says once, in its Conventions, that these are this roadmap's own
  objects:
  - "menu" (§5), not the menus of HLC-VI §13(e), which are finite sets of permutations of packets;
  - "rig" (§4), not the rig of a context in ActivationOfProjectedProductsPartII;
  - "port" (§6(c)), not a port numbering or port map (LocalCertificationOfGraphProperties);
  - "Sampling" (§7(a)), not the Whittaker–Shannon sampling of SamplingAndDiscreteFourierAnalysis
    Layer 6.
- **C7, letters.** The filing reuses c for the clock and for the cloud net in §§16–18. It reuses
  d for res q and for the distance d(X, Y), and M for the clock size 2^(Lg²) and for a choir.
  - Rename the cloud net (for example κ) in the README and keep a notation table.
  - Keep e for designs: Part II's filing maps its δ to this part's e.
- **C8, statuses.** §§3–7 are definitions. Every other section is T1, with the inequalities that
  the Lean leaves to tactics written out. §§18(e) and 21 are closed terms of the collection's
  Lean (`Port.supply`, `synchrony`); nothing is built here.

## Final targets

Notation as filed. A clock c at a scale G has L, g ∈ ℕˢ with 1 ≺ g ≤ L, 2^(L·g³) G-moderate and
2^((2^L)^10) ≤ N_H. It puts q = 2^L, t = Lg, S = 2^(Lg), M = 2^(Lg²), N = 2^(Lg³) and d = res q ∈
G.R, and it is fast when 2^(t²) is G-moderate. "Slim" means n bits with n ≼ q^4, and "tiny" means
n ≼ q (§2(c)).

1. **§18(e), the supply theorem (headline).**
   - *Data.* Every scale G, signature, length category C at G, clock c at G and object V of C.
   - *Hypotheses.* c is fast, Port(c, V) holds (§6(c)), and dim V ≼_d 1.
   - *Conclusion.* Supply(c, V): for every slim internal type A there are a slim I, a tiny J, a
     net p : J →ᵢ HPerm(I) expanding on V at d, and a balanced internal map I →ᵢ A. Expanding
     means variance(F) ≤ₐ_d 100·edge(p, F) for every legal F from I to the flags of V within
     [0, 1] (§6(b)).
   - *Lean.* `SAM/Supply.lean`, `Port.supply`. Status T1.
2. **§21, the synchrony theorem (headline).** For every scale G, signature, length category C at
   G and clock c, Synchrony(c, C) of §7(c) holds:
   - *Hypotheses.* [N] is G-small and nonempty. X, Z are objects and I is G-small. u, v are beats
     on X, Z (§3(a)). num : I →ᵢ ℕˢ is injective internal with every num(i) ≼_q 1. f is a legal
     family with every f_i : X → Z locking u to v. U ≤ X is u-stable with dim U ≼_d 1.
   - *Conclusion.* For every j ∈ I,
     dim f_j(U) ≤ₐ_d avg_(a∈[N]) avg_(b∈[N]) dim echo(a, b)(U), where
     echo(a, b) = Σ_i v(a·num(i) + b·num(i)²)∘f_i.
   - *Lean.* `SAM/Sync.lean`, `synchrony`. Status T1.
3. **Supporting theorems, final targets as filed.** Statuses T1.
   - **§16(d), the tile inequality.** Take a net p with vertices I and seeds U, and a cloud net
     κ with vertices U and seeds J expanding on V at e, for any e ∈ G.R (C4). If every F(z) is
     within [0, 1], then
     variance(F) ≤ₐ_e 12·avg_u avg_i price(p, i′ ↦ F(u, i, i′)) + 4,000,000·edge(move(p, κ), F).
     Lean: `Zig.bound`.
   - **§17(a)–(b), powering.** If 32,000,000 ≤ res k, then for a block of the tile,
     (1/48)·avg_x price(stroll_k(move(p, κ)), Y_0(x)) ≤ₐ_e avg_x price(p, Z(x)).
     Lean: `Wind.discount`, `block_discount`.
   - **§18(d), the tower expands.** Hypotheses: a fast clock; balanced tickets; κ expanding at d;
     dim V ≼_d 1; 32,000,000 ≤ res k, k ≼ 1, h ≼ L; every window W_i (i ≤ h) testable. Then
     net_h expands on V at d. Lean: `SAM/Climb.lean`, `expands`.
   - **§15(b) and (d), contraction and consensus.**
     - Mild nets contract the variance by ρ = 1 − 1/2,000,000 per round, up to ≤ₐ_d.
     - The consensus bound avg_i avg_x S_i(F(walk(p, x, t)(i))) ≤ₐ_d b holds for midpoint
       concave, ℓ-Lipschitz S_i with ℓ ≼_d 1.
     - Lean: `mild_decay`, `shrink`, `decouple`.
   - **§14(a)–(c), exact midpoint programs.** For a fast clock and n ≼ t, traces, casts and DAG
     runs exist as legal flags held by every endomorphism that holds the data.
   - **§19(c), injectivity of the transform of a beat.** For a beat u, ker F_u = ⊥, with
     pick_t∘pulse_v = Σ_z u(z·(v − t)). Lean: `SAM/Fourier.lean`, `fourier_ker`.
   - **§20(a)–(c), short convolutions.**
     - The Fourier upper bound dim conv(Πₕ U) ≤ Σ_z dim tuned(z)(U).
     - The triangular lower bound res(T)·dim f_j(U) ≤ res(N)·avg_z dim tuned(z)(U) for a unique
       zero delay.
     - The lost-lanes comparison (c).
     - Lean: `bound_dim`, `leading`, `Clock.lost`.
4. **Contracts: definitions without proof here.**
   - Port(c, V) (§6(c)).
   - Menu.Solves (§5).
   - Sampling(c, V) (§7(a)): the hypotheses and quantifier order are exactly those of the Lean's
     `SAM/Spec.lean`, `Sampling`. The menu is chosen from (I, D, P, ε, a) before k, X, Z, the rig,
     p, h, f and b. It is proved in the second part.
   - Synchrony(c, C) (§7(c)).
   - Supply(c, V) (§18(e)).
5. **Generality.** The filed statements already hold for every scale, signature, length category,
   clock and object, and no case is excluded. Two general forms are final targets beside the
   filed ones, which stay final targets as filed:
   - §§11, 16, 17 at every error scale e ∈ G.R (C4);
   - the classical statements A1 and A2 behind §§19–20, as additions to
     SamplingAndDiscreteFourierAnalysis (Suppliers). They are stated for abelian groups with an
     endomorphism killed by Φ_N, and for modules of finite length over a commutative ring. §§19–20
     are the collection's forms of them, re-proved for objects of a length category with legal
     families; they are not instances of A1 and A2.

**Acceptance test (`Suggested.lean`).**
- State §18(e) and §21. Add §16(d), §17(b), §18(d), §19(c) and §20(a)–(b) if elaboration allows.
- Use only the definitions these need: clock, fast, beat, locking, stability, net, variance, edge,
  Expands, Port, Site, Supply, echo, Synchrony.
- Import the `Suggested` modules of HLC Parts I–IV and VI for the universe, scales, R_G, length
  categories and flags. Roadmaps on main import another roadmap's `Suggested` module this way
  (HyperfiniteLengthCategoriesPartIII triage, C6).
- The rigs, lasers and menus of §§3–5 and Sampling of §7(a) are definitions for Part II. State them
  in `Suggested.lean` only if Part II's acceptance test needs them from here.

## Suppliers

All are earlier in the merge order. None of the board designs below is in
`merge-order/ORDER.txt` yet. The roadmaps on main are earlier by definition.

- **HyperfiniteLengthCategories** (Part I, design #42849):
  - internal types and maps, predicates, ★, [n], |A|ₕ, ℕˢ, ℤˢ, ℝˢ (§§4–7);
  - the horizon and testable types (§8);
  - legality (§§9–12).
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - ≼_g, ≺_g, ≤ₐ_g (§1);
  - scales and moderate elements, with testability as |I|ₕ ≼_H 1 (§2(e));
  - R_G and res (§6);
  - small types (§§7(d), 12(a));
  - extrema (§8);
  - residue sums and averages, with the product rule (§12(d));
  - the exact ascent and descent over a moderate range (§13(e));
  - internal permutations HPerm (§14(f)).
- **HyperfiniteLengthCategoriesPartIII** (design #42875):
  - subobjects and dim, with equality from ≤ and equal dimensions (§9(c));
  - maps, images and kernels (§12);
  - Πₕ, single, eval, copi, sums and joins (§§15–16);
  - dim Π = Σ dim (§17(d));
  - sums of 2^b copies keep the kernel (§18(e));
  - peeling (§19(b)) and triangular rank (§19(c)).
- **HyperfiniteLengthCategoriesPartIV** (design #42876):
  - flags and "within" (§2);
  - span and the cut criterion of + (§4(a), (d));
  - layer lifts (§6);
  - frames and codes (§8(c));
  - the joint frame (§9);
  - moment and pair (§10);
  - feed (§11(d)).
- **HyperfiniteLengthCategoriesPartVI** (target #41557, claimed, no board file yet). Checked in its
  issue text:
  - d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) (§10(b));
  - d² in a frame (§12(d));
  - d a pseudometric with the triangle inequality (§13(a));
  - mid and the CN inequality (§13(b)).
- **MetricPoincareInequalities** (design #42700), compared only (C3): §§1(a), 3(a), 4 with its
  Conventions, 5(a)–(c), 6(b)–(c), 6(f), 7(b)–(d), 8(c)–(d), 9(c)(iii), 11 (with 11(c)) and 12,
  all checked in its filed text. Its triage lists this roadmap as a consumer and binds its numbering.
- **SamplingAndDiscreteFourierAnalysis** (main; no open pull request changes it):
  - Conventions, §§1.1–1.2 and 2.1, compared;
  - **addition A1, at Layer 1: the transform with values in an abelian group.** Let N ≥ 1, A an
    abelian group and ζ an endomorphism of A with Φ_N(ζ) = 0. Then:
    - ζ^N = 1; for N = 2^b, b ≥ 1, the condition reads ζ^(N/2) = −1.
    - (i) Σ_(z∈ℤ/N) ζ^(z·a) = 0 for every a ∈ ℤ not divisible by N.
    - (ii) 𝓕_ζ(x)(z) = Σ_t ζ^(z·t)(x(t)) on A^(ℤ/N) satisfies 𝓕_(ζ⁻¹)∘𝓕_ζ = N = 𝓕_ζ∘𝓕_(ζ⁻¹).
      It is injective iff N·x = 0 implies x = 0 in A, and bijective iff N is bijective on A.
    - The same holds for a finite abelian group Γ of exponent dividing N, with Γ* = Hom(Γ, ℤ/N).
    - The R-linear case.
    - The identification with `ZMod.dft` for a complex vector space and ζ multiplication by
      exp(−2πi/N), whose inversion is `ZMod.dft_dft`.
    - The N = 6 example showing that ζ^(N/2) = −1 does not suffice.

    *Already stated:* only special cases and other generalities:
    - Mathlib `ZMod.dft` and `ZMod.dft_dft`, for complex vector spaces;
    - `IsPrimitiveRoot.geom_sum_eq_zero`, in a domain;
    - `AddChar.sum_eq_ite`, characters into a domain;
    - `AddChar.sum_apply_eq_zero_iff_ne_zero`, complex characters;
    - Tau Ceti `AddChar.fourierTransform` and `AddChar.fourierTransformEquiv`
      (`TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual`): functions on a finite module with
      values in a commutative semiring, through a character, inverted over a finite field when
      Σφ = 0.

    None has an endomorphism of an abelian group in place of a root of unity. *Record A1 whole as
    the addition.* Its route uses Mathlib `Polynomial.prod_cyclotomic_eq_X_pow_sub_one` and
    `Polynomial.cyclotomic.dvd_X_pow_sub_one`, both found.
  - **addition A2, at Layer 2: convolutions with operator coefficients.** K is a field, X, Z are
    finite-dimensional, f_i : X → Z are linear with delays δ_i, and N ≥ T + max δ_i. C : X^T → Z^N
    is multiplication by A = Σ_i f_i·s^(δ_i) on polynomials of degree < T, and
    A(λ) = Σ_i λ^(δ_i)·f_i.
    - (i) T·dim A(λ)(U) ≤ dim C(U^T) for every subspace U and every λ ∈ K. Hence:
      - the bounds at λ = 1 and, for a unique zero delay, at λ = 0;
      - T·ρ ≤ dim C(U^T), where ρ is the rank over K(s); ρ ≥ dim A(λ)(U), with equality for
        some λ when K is infinite.
    - (ii) Let N be invertible, v an endomorphism with Φ_N(v) = 0 and f_i∘u = v∘f_i. Then
      dim C(U^T) ≤ Σ_z dim R(z)(U) for u-stable U, where R(z) = Σ_i v^(z·δ_i)∘f_i. This holds
      also for cyclic times, where (i) can fail.
    - The extension of the bound at λ and of (ii) to modules of finite length over a commutative
      ring.
    - The bound by N distinct values.
    - The comparisons with ConvolutionLayersAdjointsAndSpectra §2.1 and with
      SamplingAndDiscreteFourierAnalysis §2.1.

    *Already stated:* nothing in this generality.
    - Mathlib has no rank bound for multiplication by an operator-valued polynomial.
    - ConvolutionLayersAdjointsAndSpectra §2.1 is the real cyclic case with T = N and U = X,
      where (ii) is an equality. Cite it for that case.
    - ToeplitzOperators (main) treats block Toeplitz operators on Hardy spaces: a different
      setting, not a source of A2.

    *Record A2 whole as the addition.* Its route uses A1(ii) and Mathlib `Matrix.det_vandermonde`
    or `Polynomial.card_roots'` for the bound by values.
  - The filed Checks of A2 are numerical: 2,893, 5,000 and 591 random cases. Keep them as Checks,
    with the two exact counterexamples. Triage recomputed both:
    - cyclic times for (i): A = 1 − s, N = T = 2, dim C = 1 < 2;
    - N = 6 for (ii): v = −1, A = 1 − s², every R(z) = 0, dim C = 4.
- **ConvolutionLayersAdjointsAndSpectra** (main) §2.1, compared in §20 (case n′ = 1). The open
  pull request #7134 changes this roadmap and keeps §2.1.
- **ExpanderConstructions** (main) §§2.2, 3.1, 3.2 and 4.1, compared in §§16 and 18. The open pull
  request #5447 (a pin bump) keeps these sections.
- **Mathlib** (found at the pin):
  - `Fintype.equivOfCardEq` (§2(a));
  - `Nat.card` (§2(c));
  - `ZMod.dft` and `ZMod.dft_dft` (A1);
  - `Polynomial.prod_cyclotomic_eq_X_pow_sub_one` and `Polynomial.cyclotomic.dvd_X_pow_sub_one`
    (A1);
  - `Matrix.det_vandermonde` and `Polynomial.card_roots'` (A2).
- **Tau Ceti:** no declaration is used. `AddChar.fourierTransform` is named in A1's Classification
  as another generality.

## Consumers

Board targets that cite this part by section, read from their issue texts (data):

- **SamplingFromExpandingNetsPartII** (#41559). It cites §§1–6, 8, 8(b), 8(d), 9, 10(b), 11(a),
  14, 14(b), 15(a)–(d), 18(e), 19, 20, 20(a), 20(c) and 21, and the λ = 1 clause of A2(i)
  through its §5.
- **ObstructionToMixingPartIII** (#41708). It cites §§1, 1(a), 3–7 and 21: synchrony for the
  slices, rigs and lasers for its rotor. It also cites Part II §19(b).
- **ExtractionOfGaussianFlags** (#42163): §§1 and 6. Its extraction theorem starts from the
  failure of a port.
- **ExtractionOfGaussianFlagsPartIII** (#42165): §§1, 1(a), 2, 2(a), 2(b), 6, 6(c), 8, 8(a), 8(c)
  and 8(d), and §9(b)(i)–(ii) as comparison.
  - It carries the arguments of §§8–9 over to flags with midpoint errors, which is its own
    statement and not an overlap.
  - Its design should cite §§8–9 for the exact case and not restate them.
- **ExtractionOfGaussianFlagsPartIV** (#42166): §2.
- **VerticalFluxReductionPartII** (#42192): §6.
- Through these: the family's top-level statements TateShafarevichFiniteness,
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open roadmap pull requests). None cites
  this part directly.

Merge order: after HyperfiniteLengthCategories Parts I–IV and VI and after
MetricPoincareInequalities. Before Part II and every consumer above.

## Sources

All were read legally. Nothing is missing, so there is no needs-references request. Both entries
are recorded in `packages/SamplingFromExpandingNets/sources.toml`, with the keys the family's
other manifests use.

- **OAI26TSF**: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint, December 19, 2026 edition (M2).
  - Read from the authors' repository openai/math at commit 25d68c0, `paper.pdf`: Apache-2.0,
    author page, certified. Machine-written and not refereed.
  - Checked: §11.1 and §11.1.1 p. 294 (the constants a, A, K ≥ 10, R, C, B, the integer d, the
    sizes e_j and e_3.2 ≤ N ≤ e_3.3); Definitions 11.3 and 11.4 and (11.1) p. 295; Theorem 11.6
    p. 296 (the expected-rank bound p|X| − E rank M/N ≤ h + d^(−a), |X| ≤ 10); Definition 11.11
    p. 301; Theorem 12.9 p. 338; §12.4.2 p. 341; the paragraph "One matrix for all occurrences of
    a bit" p. 346.
  - The filed Difference lines agree with these pages. Cited in Difference lines only (C2).
- **OAI26lib**: OpenAI, the formal library of openai/math, folder `lean/OAI`, at commit 25d68c0.
  - Apache-2.0, author page, certified; consulted as text, nothing built.
  - Keyed by `EllipticRank/SAM/Supply.lean`. All 31 files of `EllipticRank/SAM` that the filing
    names were read at the same commit, with `XTR/Metric`, `RankCircuits/SQ/RawPts` and
    `RankCircuits/NSA/Step`.
  - Every filed file:line range agrees with the files. The headline declarations are in the
    manifest's version note.
- No book or paper is cited, as filed. The routes of §§1–21 and of A1 and A2 are written in the
  filing. A1 and A2 are classical facts; the design may cite a standard algebra text for A1 if it
  wishes, but need not.

## Risks

- **Foundations on the board, not on main.** Every object rests on HyperfiniteLengthCategories
  Parts I–IV and VI. These are designs, and Part VI is still in triage. Mathlib and Tau Ceti have
  none of them (ℝˢ, scales, R_G, legality, length categories, flags).
  - This roadmap can merge only after them.
  - Its `Suggested.lean` can state its headlines only by importing their `Suggested` modules.
  - If a supplier design renumbers, the Needs lines break. Each of their triages binds the
    filed numbering (their C1).
  - Elaboration time of the imported `Suggested` modules must be watched.
- **HLC-VI has no board file yet.** The four ids taken from it (§§10(b), 12(d), 13(a), 13(b))
  were checked only in its issue text. The design should confirm them against its triage once
  it is written.
- **Additions to a roadmap on main.** A1 and A2 must be accepted into
  SamplingAndDiscreteFourierAnalysis.
  - Until they are delivered as units, cite them by layer and title (C5).
  - If the owner of that roadmap declines them, §§19–20 keep their complete routes and the
    comparisons become prose.
  - A2 is long. The package lane may split it into (i), (ii) and the bound by values.
- **Length of Layers 2–3.** §§8–18 restate a long chain of the Lean (Gossip to Supply, about
  twenty files), with constants up to 32,000,000.
  - Triage recomputed the constants of §16(a)–(d), §17(a), §18(c) and the bit count of §18(e)
    (report).
  - A slip in a constant would make a final target false. The design must keep the filed
    constants.
- **Machine-written, unrefereed sources.** The closed terms of the Lean are claims of the
  collection, not checked here beyond reading the statements against the filing. Triage checked:
  - the routes of §§19(b)–(c), 20(b)–(c) and 21 (the identity
    (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)²);
  - A1 and A2 with their counterexamples.
- **Notation load.** The letter clashes of C7 and the homonyms of C6 are traps for the design and
  for Part II's citations.
