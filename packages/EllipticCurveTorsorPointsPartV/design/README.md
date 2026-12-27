# Roadmap: elliptic curve torsor points, part V: one Galois field for all requests, and the reduction of finite Tate–Shafarevich groups over ℚ to seeds

**Summary.** The end goal this part serves is the finiteness of the Tate–Shafarevich group of every abelian variety over a number field, the statement that TateShafarevichFiniteness formulates and reduces to a period bound. This part reaches its case of elliptic curves over ℚ given one named hypothesis, (H2) below: composed with the approximation theorem of EllipticCurveTorsorPointsPartIV and with the reduction to unbounded periods of EllipticCurveTorsorPoints, its headline derives the finiteness of Ш(W/ℚ) for every elliptic curve W over ℚ from (H2), and nothing here proves (H2).

The objects live on a metrized theta model E of an elliptic curve over ℚ, a large parameter u with scales P = X^100, D, d, W and the group Γ = (ℤ/D)², and number fields K inside ℂ, Galois over ℚ. An *arena* over K fixes a working prime p of good reduction, unramified in K, a unit θ of K, an exceptional set of primes of small total ramification, the inclusion E[D] ⊆ E(K) with Γ ≅ E[D], and an action of Gal(K/ℚ) on Γ constant along inertia. A *switch* attaches to each σ ∈ Gal(K/ℚ) points of E(K) of small height, with a torsion pole. *SeedOutput(E, u)* says that some K carries an arena and offsets at p for which every request is realised by a switch on a large share of the embeddings of K into ℂ_p and of the σ.

Headline theorems:

- *One field for all requests.* Let S be a finite set of primes containing 5, outside which E has good reduction and ℚ(E[15], i) is unramified. For all large u, every prime p ∉ S with P ≤ log p ≤ 2P, every nonempty finite family of number fields that contain E[D], are unramified at p and have bounded degree, discriminant and local differents over S, and every finite set Z of algebraic points, some Galois number field K containing the family carries an arena with prime p and the canonical action on Γ, a torsion point b ∈ E(K) such that b and every b + z (z ∈ Z) stay off the reduction kernels at p and at the ramified primes outside S, and, at every prime q ∉ S where a field of the family ramifies, a unit opening K and diffLog(K, q) ≤ 2·(log q + P^110).
- *The reduction to seeds.* If SeedOutput(E, u) fails for all large u, then for some N no twist of E of period m ≥ N is killed by m; hence E has finitely many classes of twists, and Ш_loc(W/ℚ), the classes of H¹(ℚ, W) trivial at ℝ and at every ℚ_p, is finite for every elliptic curve W over ℚ framed on E. If this hypothesis (H2) holds for every E, then Ш_loc(W/ℚ) and Tau Ceti's Ш(W/ℚ) are finite for every elliptic curve W over ℚ.

EllipticCurveTorsorPoints gives parameters, heights, twists, division fields, the approximation property and the passage from twists to Ш; EllipticCurveTorsorPointsPartIV proves the approximation property; LocalDifferentsThroughEmbeddings with its Parts II and III gives the arithmetic of number fields read inside ℂ and ℂ_p; EllipticCurveEnvironments with its Parts II and III gives theta models, their local metrics and good primes; AbelianTorsorPoints Parts V and VI give edges, tags and requests.

## How to read the build

Below, Layer 1 defines arenas, switches, realisation, prepared offsets and seed outputs. Layer 2 fixes a starter field and a suitable set of primes, the requests of the cube of multiples, the timing of the period, and binary encodings. Layer 3 builds one Galois field for all request fields: a unit from a trinomial, the normal closure with its ramification budget, fresh primes, the reduction subgroup at a pad, a torsion pole from two fresh primes, the Galois action on Γ, and the stage Wide (3.15). Layer 4 attaches to each request its terms, with their payments, lightness and interpolation, tables and stamps, the catalog of requests and the events at the working prime. Layer 5 realises seed outputs and deduces the finiteness of Ш_loc(W/ℚ). A closing section compares with the manuscript. Inside the roadmap, 1.2 uses 1.1 and 1.3 uses both; Layer 2 uses 1.1 only through the scales; 3.13 uses 3.11 and 3.12, 3.14 uses 1.1, and 3.15 uses 2.4 and 3.9–3.14; Layer 4 uses Layers 1–3; 5.20 uses everything before it.

## Conventions

- **Numbering.** The family cites this part by its filed section numbers §1–§20 with clause letters. Section §n is the section k.n of Layer k:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | scales and arenas; switches; vertical places, realisation, prepared offsets and seed outputs |
  | §§4–7 | 2.4–2.7 | the starter field; requests; timing; encodings and keys |
  | §§8–15 | 3.8–3.15 | the unit trinomial; unramified enlargements; the batch; fresh primes; the reduction subgroup; the torsion pole; lifts and the action; one field |
  | §§16–19 | 4.16–4.19 | terms; tables and stamps; the catalog; events |
  | §20 | 5.20 | realisation and the reduction to seeds |
  | §21 | Relation to the manuscript | the comparison with the manuscript, after Layer 5 |

  "§n(x)" is clause (x) of the section whose minor id is n. The clauses 5.20(c) and 5.20(d) are added here. The names arena, switch, hit, shift, realise, prepared, SeedOutput, starter, suitable, job, request, scale, timing, encoding, key, root, calm, opens, batch, fee, near, red, pole, source field, centered, ready, Wide, term, table, stamp, catalog, rated, Supplied, success and flash are the collection's, kept so that its formal library can be read against this text.
- **Citations of other roadmaps.** The roadmaps of this family keep their filed section numbers as minor ids, and are cited at those ids with their clause letters:

  | Roadmap | Sections used here |
  | --- | --- |
  | EllipticCurveTorsorPoints (Part I) | 1.1 parameters; 2.2 points over subfields; 2.3(e) transport of ρ; 2.4 the canonical height; 3.6 twists; 3.7 fields of definition and orbits; 3.9 division fields; 3.10 inertia at good primes; 3.11 ramification of division fields; 3.13 Input, Fine and the approximation property; 4.14 classes and periods; 4.15 frames; 4.16 Ш_loc and (LE), with 4.16(g) for Tau Ceti's Ш; 4.17 bounded periods |
  | EllipticCurveTorsorPointsPartIII | 3.11(e) transport of ρ between pads with one absolute value |
  | EllipticCurveTorsorPointsPartIV | 5.21 the approximation property holds |
  | LocalDifferentsThroughEmbeddings | 1.1–1.2 fields inside ℂ, restriction, normal closure; 2.3 pads and transport; 2.4 local differents, ur, inertia; 3.8 inertial elements, cofiniteness of Unram, R_K as a sum of diffLog, the class of place data |
  | LocalDifferentsThroughEmbeddingsPartII | 1.1 the laws of local differents and their consequences (c); 1.2 inertia orbits ((a), (b), (f), (i), (k)); 1.3 the laws hold |
  | LocalDifferentsThroughEmbeddingsPartIII | 2.8 fractions of embeddings; 2.9 places above p, covering, lifts from inertia, branches; 3.10 the unit trinomial and the simultaneous uniformiser; 3.11 unramified enlargements and opening units; 3.12 the batch |
  | AbelianTorsorPointsPartV | 1.1 the base parameter; horizontal sums, edges and tags |
  | AbelianTorsorPointsPartVI | 3.7 jobs, requests and their scales |
  | EllipticCurveEnvironments | §1.1 grids; §4.11 worlds, good primes, metrized theta models |
  | EllipticCurveEnvironmentsPartII | 2.7 the disc function ρ; 4.14 δ = ρ at good primes |
  | EllipticCurveEnvironmentsPartIII | 1.1(e) ρ = 1 on torsion of order prime to p |
  | PressureLawsAndTaggedPackets | Conventions (R_K, Arch K, finite places); §§5.4 and 5.8 in the remark on (H2) |
  | PressureLawsAndTaggedPacketsPartIII | Conventions (Unram, diffLog); §3.6 |

  On the lines of needs and in the Dependencies, the roadmaps EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, EllipticCurveTorsorPointsPartIV, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII, LocalDifferentsThroughEmbeddingsPartIII, AbelianTorsorPointsPartV, AbelianTorsorPointsPartVI, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII are written without the section sign, with the roadmap's full name before each id (EllipticCurveTorsorPoints 4.17); elsewhere they are written with it (EllipticCurveTorsorPoints §4.17(d)). The other roadmaps are written with the sign everywhere.
- **Parameters.** u is a parameter (EllipticCurveTorsorPoints §1.1): a base parameter of AbelianTorsorPointsPartV §1.1(a), a natural number t = t(u) ≥ exp(10^100), with r = 2^t, X = r as a real number, L = 100·log X, A = 2000 and B = 2·10^8; a property holds *for all large u* if it holds for every u with t(u) beyond some bound. Derived: P = X^100, so log P = L; D = 2^(100Bt) = X^(2·10^10) = P^B; d = 2^(10000t) = X^10000 = P^100; W = 2^(6000100t) = X^6000100; Γ = (ℤ/D)²; Box is the set of maps {0, …, d − 1} → {0, …, W − 1}. For o : {0, …, d − 1} → Γ, x ∈ Box, y ∈ Γ and b ∈ {0, …, r − 1}: horiz(o, x) = Σ_i x_i·o_i and tag(o, ε, x, y, b) = Σ_i (x_i + b·ε_i)·o_i + y; an *edge* is a map ε : {0, …, d − 1} → ℤ, not zero, with values in {−1, 0, 1} (AbelianTorsorPointsPartV §1.1(b)). Witness: P^101 = 2^(10100t) and P^103 = 2^(10300t), so the window P^101 ≤ log m ≤ P^103 of 2.6 holds for log m = 2^(10200t).
- **Curves and points.** E is a metrized theta model (EllipticCurveEnvironments §4.11(c)) of y² = x³ + ax + b, with a, b integers; its points form the torus T², written additively. g·P is the action of g ∈ AutC, which applies g to the coordinates x(P), y(P). E(K) is the subgroup of the points fixed by every g fixing K ∈ Amb, and the *algebraic* points are those of E(alg) (EllipticCurveTorsorPoints §2.2). E[n] is the grid G_n, the kernel of multiplication by n (EllipticCurveEnvironments §1.1(b)). A prime p is *good* for E if p ≥ 5 and p ∤ 4a³ + 27b² (EllipticCurveEnvironments §4.11(b)). height(P) is the canonical height (EllipticCurveTorsorPoints §2.4). A *twist* T of E (EllipticCurveTorsorPoints §3.6) has a cocycle c_T, the twisted action g∗P = g·P + c_T(g), centres ctr_T(e) at the pads e, and the points T(K) defined over K for ∗; it is *killed* by m if m·c_T(g) = 0 for every g, and *r-hard* as there. n·T is its scaling, with cocycle n·c_T and centres n·ctr_T, and period(T) the additive order of its class (EllipticCurveTorsorPoints §4.14).
- **The marking of Γ.** mark : Γ → E[D] sends (i, j) to the image of (i/D, j/D) under ℝ² → T²; it is an isomorphism of groups onto E[D] (EllipticCurveEnvironments §1.1(b)). Witness: mark((1, 0)) has order exactly D (EllipticCurveEnvironments §1.1(c)) and mark((D − 1, 0)) = −mark((1, 0)).
- **Fields and pads.** Amb, AutC, alg, "g fixes K", Aut(ℂ/K), the restriction g|_K and the normal closure hull K are those of LocalDifferentsThroughEmbeddings §§1.1–1.2. A *pad* e at p is a field isomorphism ℂ → ℂ_p, with e|_K its restriction to K and padQ e the copy of ℚ_p (LocalDifferentsThroughEmbeddings §2.3); localDiff(K, e), ur e and inertia e are those of LocalDifferentsThroughEmbeddings §2.4; loc(K, e) = K ⊔ ur e and rad(K, e) are those of LocalDifferentsThroughEmbeddingsPartII §1.2(i) and §1.2. At a pad e, ρ_e and δ_e are the disc function and the metric function of E at the world of e (EllipticCurveEnvironmentsPartII §2.7, EllipticCurveEnvironments §4.11(c)). For a number field K, Arch K is the set of ring maps K → ℂ and FinEmb(K, q) that of ring maps K → ℂ_q (PressureLawsAndTaggedPackets, Conventions); R_K = log|disc K|/[K : ℚ]; Unram(K, q) means q ∤ disc K and diffLog(K, q) = −log|disc K|_q/[K : ℚ] (PressureLawsAndTaggedPacketsPartIII, Conventions). Gal(K/ℚ) is the group of field automorphisms of K; for K Galois over ℚ its elements are also called *branches*. σ is *inertial* at v ∈ FinEmb(K, q) if |v(σx) − v(x)| < 1 for every x ∈ K with |v(x)| ≤ 1 (LocalDifferentsThroughEmbeddings §3.8(b), statement 2). For a real a and a property f of pads at p, Often(K, a, f) means that some set s of ring maps K → ℂ_p with a·[K : ℚ] ≤ #s has f(e) at every pad e with e|_K ∈ s (LocalDifferentsThroughEmbeddingsPartIII §2.8). VPlace(K, p), mk and the weights are those of LocalDifferentsThroughEmbeddingsPartIII §2.9(a), and g ∈ AutC *covers* σ ∈ Gal(K/ℚ) if g|_K = σ (§2.9(b) there).
- **Lifts.** For each number field K, above(σ) ∈ AutC is a lift of σ ∈ Gal(K/ℚ) fixed once (LocalDifferentsThroughEmbeddingsPartIII §2.9(b)). The action of 3.14(b), centered arenas (3.15(b)), the branch points of terms (4.16), the transport of stamps (4.17) and the events (4.19) are defined with this family; every theorem here holds for each such family, since the routes use of above(σ) only that it covers σ, and SeedOutput (1.3(d)) does not involve it. Witness for the order of composition: e∘above(σ) applies above(σ) first, and (e∘above(σ))|_K = e|_K∘σ; for K = ℚ(i), p = 5 and σ the conjugation, if e(i) is the root of X² + 1 in ℂ_5 congruent to 2 modulo the maximal ideal, then (e∘above(σ))(i) = e(−i) is the root congruent to 3.
- **Junk values and brackets.** ord(z) is the additive order of z in its group and is 0 when z has infinite order (Mathlib `addOrderOf`). [ℓ] is 1 for ℓ = true and 0 for ℓ = false. log 0 = 0 (Mathlib `Real.log`).
- **Letters.** Edges are written ε (pads are e), arenas 𝒜, switches 𝒮, offsets o, the Γ-valued markers y, the element of Γ of a job γ, the fields of requests F_i; exp(1) is Euler's number. L is the scale 100·log X wherever it appears in a bound (L², L·√L); a field is called L only in 1.1(c) and 3.13. P is the scale X^100, and points are written P_i or with other letters.
- **Statuses.** *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections, every inequality written out. *Definitions*: the section defines and proves nothing beyond what it marks T1. *Cited*: the statement is the cited roadmap's at the section named, applied with this roadmap's data. A theorem marked T1 restates a declaration of the collection's formal library proved there, at the locators given.
- **Sources.** OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness and Sp = SF/Spec; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript, cited by printed number and page in the closing section only. Both texts are machine-written and unrefereed. Backticked names are Mathlib or Tau Ceti declarations.
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | an arena (1.1(b)) | the arenas of ActivationOfProjectedProductsPartIV and the tests and arenas of PressureLawsAndTaggedPacketsPartIII §1.2 |
  | a switch (1.2) | the switches of ObstructionToMixingPartII |
  | a seed output (1.3(d)) | the seed points of EllipticCurveEnvironments and the seed gates of PressureLawsAndTaggedPackets |
  | a job (2.5) | the jobs of EllipticCurveEnvironments §4.13 |
  | a request (2.5) | the rebate of a request of PressureLawsAndTaggedPackets |
  | the batch (3.10) | the batches of PressureLawsAndTaggedPackets |
  | a pole (3.13, 3.15(b)), a torsion point | the pole of a zeta function |
  | the catalog (4.18) | the catalogues of SimultaneousFeasibilityOfPrices |
  | the coarse term ∗ (1.1(a)) | the collection's name for it, the Fekete term |

## Layer 1: arenas, switches and prepared offsets

This layer defines the data that the reduction to seeds produces: the scales of the terms of a switch, an arena over a Galois number field with its working prime, unit, exceptional set, D-torsion and action on Γ, the gauge, the hot primes, avoidance of the pole places, following and lightness; switches with hitting and shifting; the vertical places at the working prime, realisation, prepared offsets and the predicate SeedOutput.

### 1.1 Scales of terms and arenas

(a) *Scales.* cap = 2^(100A·t) = X^(100A) = X^200000. The index set of terms is Ind = {∗} ⊔ {0, …, cap − 1}, ∗ being the *coarse term*. d_F = r^5. The *level* of ∗ is d_F and that of every other index is D; the *allowance* of ∗ is X^22 and that of every other index is X^(−50B).

(b) *Arenas.* Let K ∈ Amb be a number field, Galois over ℚ. An *arena* 𝒜 for E, u and K consists of:
- a prime p, good for E, with P ≤ log p ≤ 2P and Unram(K, p);
- an element of K whose square is −1;
- an element θ ∈ K with |v(θ)| = 1 for every prime q and every v ∈ FinEmb(K, q), and |v(θ)| ≤ exp(1) for every v ∈ Arch K;
- a finite set exc of primes, every prime outside it good for E, with Σ_(q ∈ exc) diffLog(K, q) ≤ L²;
- the inclusion E[D] ⊆ E(K), and an isomorphism of groups ι : Γ → E[D];
- a point b₁₅ ∈ E(K) of order 15;
- a map action from Gal(K/ℚ) to the group of additive automorphisms of Γ such that action(σ) = action(τ) whenever q ∉ exc, v ∈ FinEmb(K, q) and στ⁻¹ is inertial at v.

(c) *Gauge, hot primes, avoidance, following and lightness.* For an arena 𝒜 over K:
- the *gauge* of σ ∈ Gal(K/ℚ) is h(σ) = σ⁻¹(θ) ∈ K;
- a prime q is *hot* if q ∉ exc and Unram(K, q) fails;
- a point z ∈ T² *avoids the pole places* if δ_e(2^k·z) = 1 for every prime q that is p or hot, every pad e at q and every k ∈ ℕ;
- for v ∈ FinEmb(K, q), τ ∈ Gal(K/ℚ) and z : Gal(K/ℚ) → T², z *follows* at (v, τ) if there are a pad e at q with e|_K = v∘τ, a field L ∈ Amb containing K, a point A ∈ E(L) and a family g : Gal(K/ℚ) → AutC such that g(τ) fixes L; z(σ) − z(τ) = g(σ)·A − A for every σ with στ⁻¹ inertial at v; and for every x ∈ L with |e(x)| ≤ 1 some f ∈ ℂ[X] whose coefficients c all satisfy |e(c)| ≤ 1 has f(h(σ)) = g(σ)(x) for every σ with στ⁻¹ inertial at v;
- a family of maps z_i : Gal(K/ℚ) → T² (i ∈ Ind) is *light* if Σ_(q ∈ s) diffLog(K, q)·μ_q ≤ P^A for every finite set s of hot primes, where μ_q is the fraction of the v ∈ FinEmb(K, q) for which some i, σ and τ have στ⁻¹ inertial at v and z_i(σ) ≠ z_i(τ).

Locators: OAI26lib SF/Jets/Arena.lean (Param.cap, Param.Index, Param.dF, Param.lvl, Param.allowance; Arena; Arena.h, Arena.Hot, Arena.Avoid, Arena.Follows, Arena.Light), where the index ∗ is the empty option and is called the Fekete term.

*Needs:* EllipticCurveTorsorPoints 1.1 and EllipticCurveTorsorPoints 2.2; AbelianTorsorPointsPartV 1.1; EllipticCurveEnvironments §§1.1 and 4.11; LocalDifferentsThroughEmbeddings 1.1, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.3 and LocalDifferentsThroughEmbeddings 3.8; PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions); Mathlib `IsGalois`, `NumberField`, `Polynomial`, `Nat.Primes`.

*Status:* definitions.

**Checks.**

- *No arena over a small field.* An arena over K has a square root of −1 in K and E[D] ⊆ E(K), so ℚ(i) ⊆ K and ℚ(E[D]) ⊆ K (EllipticCurveTorsorPoints §3.9(a)); in particular there is no arena over ℚ.
- *Avoidance is asked at every power of 2.* If 2^k·z = 0 for some k, then δ_e(2^k·z) = δ_e(0) = 0 ≠ 1 (EllipticCurveEnvironments §4.11(d)), so no point killed by a power of 2, 0 included, avoids the pole places; a point of order 6 is killed by no power of 2, its multiples 2^k·z having order 6 or 3. A variant asking δ_e(z) = 1 alone would accept a point of order 2 off the reduction kernel.
- *The arena does not ask θ to open.* θ = 1 satisfies the two conditions on θ in (b); that θ opens K at a prime is asked by readiness (3.15(b)), not by the arena.
- *Lightness without hot primes.* If Unram(K, q) holds for every q ∉ exc, the only s is the empty set, every family is light, and the clause of 1.2 on hot primes is empty.

### 1.2 Switches

Let 𝒜 be an arena over K with prime p, and M a type, the *markers*. A *switch* 𝒮 with markers M consists of:
- integers β_i(m) with |β_i(m)| ≤ r, for i ∈ Ind and m ∈ M;
- points z_i(σ) ∈ E(K), for i ∈ Ind and σ ∈ Gal(K/ℚ), with height(z_i(σ)) at most the allowance of i;
- a point b ∈ E(K) of finite order such that b and b + level(i)·z_i(σ), for every i and σ, avoid the pole places;
- lightness of the family (z_i);
- for every hot prime q, every v ∈ FinEmb(K, q), every τ and every i: either z_i(σ) = z_i(τ) for every σ with στ⁻¹ inertial at v, or z_i follows at (v, τ).

For v ∈ FinEmb(K, p), a branch σ and t : Ind → Γ, 𝒮 *hits* t at (v, σ) if some pad e at p with e|_K = v∘σ has δ_e(z_i(σ) − ι(t_i)) < 1 for every i ∈ Ind. For a set Y, tags a : M → Y and targets sh : M → Γ, 𝒮 *can shift* at (v, σ) with tags a and targets sh if it hits some t at (v, σ) and some map χ : Y → Γ has sh(m) = action(σ)(−Σ_i β_i(m)·t_i) + χ(a(m)) for every m ∈ M.

Locators: OAI26lib SF/Jets/Arena.lean (Switch, Switch.Hit, Switch.CanShift).

*Needs:* 1.1; EllipticCurveTorsorPoints 2.2 and EllipticCurveTorsorPoints 2.4; EllipticCurveEnvironments §4.11; LocalDifferentsThroughEmbeddings 2.3.

*Status:* definitions.

**Checks.**

- *One marker.* If M has one element, 𝒮 can shift at (v, σ) exactly when it hits some t there: χ may be the constant map with the required value. A variant asking χ to be additive, with Y = Γ, fails here when the only marker has tag 0 and sh(m) + action(σ)(Σ_i β_i(m)·t_i) ≠ 0.
- *Equal tags force equal shifts.* If a(m) = a(m′), shifting asks sh(m) + action(σ)(Σ_i β_i(m)·t_i) = sh(m′) + action(σ)(Σ_i β_i(m′)·t_i); with injective tags it asks nothing beyond hitting.

### 1.3 Vertical places, realisation, prepared offsets and seed outputs

Let 𝒜 be an arena over K with prime p.

(a) *Vertical places* (cited). By LocalDifferentsThroughEmbeddingsPartIII §2.9(a), for the field K and the prime p, the set VPlace(K, p) of places of K above p is finite and nonempty; it is the set of classes of ring maps v : K → ℂ_p under equality of absolute values, mk(v) is the class of v, and the weights weight(c) = [K_c : ℚ_p]/[K : ℚ] are positive with sum 1, so that Σ_c weight(c)·f(c) is the mean of f(mk(v)) over v ∈ FinEmb(K, p).

(b) *Realisation.* Let M be a type, Y a set, ev ⊆ FinEmb(K, p) finite, sh : FinEmb(K, p) → (M → Γ) targets and a : VPlace(K, p) → (M → Y) tags. A switch 𝒮 with markers M *realises* ev with targets sh and tags a if [K : ℚ] ≤ #ev·2X^40, and for every v ∈ ev some set A ⊆ Gal(K/ℚ) with #A ≥ (1 − 1/X)·#Gal(K/ℚ) has: 𝒮 can shift at (v, σ) with tags a(mk(v∘σ)) and targets sh(v), for every σ ∈ A. *Passage to finer tags:* if 𝒮 realises ev with targets sh and tags a, and tags a′ : VPlace(K, p) → (M → Y′) and maps f_c : Y′ → Y have a(c)(m) = f_c(a′(c)(m)) for all c and m, then 𝒮 realises ev with targets sh and tags a′.

(c) *Prepared offsets.* An *offset* is a map o : VPlace(K, p) → ({0, …, d − 1} → Γ). For o, x : M → Box, b : M → {0, …, r − 1}, γ ∈ Γ and ℓ ∈ {true, false}, the *target* is v ↦ (m ↦ horiz(o(mk v), x(m)) + [ℓ]·b(m)·γ). Offsets o are *prepared* if for every edge ε, every γ ∈ Γ, every type M and all maps x : M → Box, y : M → Γ and b : M → {0, …, r − 1}, there is a switch 𝒮 with markers M such that, for each ℓ ∈ {true, false}, 𝒮 realises some ev with that target and the tags c ↦ (m ↦ tag(o(c), ε, x(m), y(m), b(m))).

(d) *Seed outputs.* SeedOutput(E, u) holds if there are a number field K ∈ Amb Galois over ℚ, an arena for E, u and K, and prepared offsets for it.

Route. (a) is cited. (b) The passage (T1): keep the same set A and the same t for each σ ∈ A, and replace χ by χ∘f_c with c = mk(v∘σ); the equations hold because a(c)(m) = f_c(a′(c)(m)).

Locators: OAI26lib SF/Op/VPlace.lean (VPlace, VPlace.mk, VPlace.weight, VPlace.weight_pos, VPlace.sum_weight_mul, VPlace.sum_weight), located only, for (a); SF/Switches.lean (Switch.Realizes, Switch.Realizes.mono, Arena.Offsets, Arena.target, Arena.Prepared, SeedOutput) for (b)–(d).

*Needs:* 1.1, 1.2; LocalDifferentsThroughEmbeddingsPartIII 2.9; AbelianTorsorPointsPartV 1.1; PressureLawsAndTaggedPackets (Conventions).

*Status:* (a) cited; (b) definition, its passage to finer tags T1; (c), (d) definitions.

**Checks.**

- *Mass.* The empty set never realises: [K : ℚ] ≥ 1 > 0 = #∅·2X^40.
- *The passage goes one way.* The tags a′(c)(m) = m, with Y′ = M and f_c = a(c), are finer than every a; with them shifting is hitting, since χ(m) may be chosen as sh(m) − action(σ)(−Σ_i β_i(m)·t_i). So realisation with any tags gives realisation with these, and not conversely.
- *Vertical places of ℚ(i).* At 5, which splits, VPlace has two places of weight 1/2; at 2, which ramifies, and at 3, which is inert, one place of weight 1.
- *No markers.* For M empty, targets and tags are empty maps, and shifting at (v, σ) is hitting some t there.

### Examples

There is no arena over ℚ(i) unless ℚ(E[D]) ⊆ ℚ(i). For the vertical places of ℚ(i) at 2, 3 and 5 the weights are 1, 1 and 1/2, 1/2. A point z of order 3 avoids the pole places as soon as δ_e(z) = 1 at the pads concerned, since 2^k·z = ±z and δ_e is even (EllipticCurveEnvironmentsPartII §4.14(a)).

### Dependencies

1.1 needs EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 2.2, AbelianTorsorPointsPartV 1.1, EllipticCurveEnvironments §§1.1 and 4.11, LocalDifferentsThroughEmbeddings 1.1, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.3, LocalDifferentsThroughEmbeddings 3.8, and the Conventions of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII. 1.2 needs 1.1, EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 2.4, EllipticCurveEnvironments §4.11 and LocalDifferentsThroughEmbeddings 2.3. 1.3 needs 1.1, 1.2, LocalDifferentsThroughEmbeddingsPartIII 2.9 and AbelianTorsorPointsPartV 1.1.

## Layer 2: the starter field, requests, timing and encodings

This layer fixes the data that every request shares: a starter field over which the 15-torsion is rational and a suitable finite set of primes; the requests of the cube of multiples with their scales; the timing that ties a parameter u and a working prime to the period of a twist; and binary encodings of the horizontal sums with the keys that write every tag as an integral combination.

### 2.4 The starter field and suitable sets

starter(E) = ℚ(E[15]) ⊔ ℚ(i), the compositum in Amb of the division field of EllipticCurveTorsorPoints §3.9 and ℚ(i); it is a number field containing i, with E[15] ⊆ E(starter(E)). A finite set S of primes is *suitable* for E if 5 ∈ S, and every prime q ∉ S is good for E and has Unram(starter(E), q). Statement: some finite set of primes is suitable for E.

Route (T1). All but finitely many primes are good (EllipticCurveTorsorPoints §2.4(a)), and Unram(starter(E), q) holds for all but finitely many q (LocalDifferentsThroughEmbeddings §3.8(c)); the two finite exceptional sets together with 5 form a suitable set. E[15] ⊆ E(starter(E)) because ℚ(E[15]) ⊆ starter(E) (EllipticCurveTorsorPoints §3.9(a)).

Locators: OAI26lib Sp/Starter.lean (starter, starter_grid, starter_I, Suitable, exists_suitable).

*Needs:* EllipticCurveTorsorPoints 2.4 and EllipticCurveTorsorPoints 3.9; LocalDifferentsThroughEmbeddings 1.2 and LocalDifferentsThroughEmbeddings 3.8; EllipticCurveEnvironments §4.11.

*Status:* T1.

**Checks.**

- *A curve with complex multiplication.* For a metrized theta model of y² = x³ − x (a = −1, b = 0, 4a³ + 27b² = −4) the good primes are the primes p ≥ 5. For p ≥ 7, ℚ(E[15]) is unramified at p (EllipticCurveTorsorPoints §3.10(c)) and so is ℚ(i); so {2, 3, 5} is suitable, and every suitable set contains 2 and 3, which are not good, and 5.

### 2.5 Requests and their scales

For the d and the finite group Γ of u, the jobs and requests are those of AbelianTorsorPointsPartVI §3.7: a *job* is j = (ε, γ) with ε an edge and γ ∈ Γ; the *requests* are the ordinary requests i ∈ {0, …, d − 1}, with scale(i) = 2^i, and the jobs, with scale(ε, γ) = Σ_i ε_i·2^i. They are finitely many, and every request ρ has scale(ρ) ≠ 0 and |scale(ρ)| < 2^d (AbelianTorsorPointsPartVI §3.7, for this d and Γ).

Locators: OAI26lib Sp/Cube.lean (Job, Requests, bitWeight, Job.weight, scale, scale_bounds), located only.

*Needs:* AbelianTorsorPointsPartVI 3.7; EllipticCurveTorsorPoints 1.1.

*Status:* cited.

**Checks.**

- *The bound is attained up to one.* The edge with every ε_i = 1 has scale 2^d − 1. For d = 3 the 26 edges have scales ±1, …, ±7, each nonzero.
- *Why edges are nonzero.* The zero map has scale 0; a request of scale 0 would concern 0·T, whose period is 1, and 2.6(b) would fail for it.

### 2.6 Timing

(a) For a finite set S of primes, a parameter u, a prime p and m ∈ ℕ, *timing*(S, u, p, m) means: p ∉ S; P ≤ log p ≤ 2P; p ≤ m; P^101 ≤ log m ≤ P^103.

(b) If timing(S, u, p, m) holds, T is a twist of E with period(T) = m that is killed by m, and ρ is a request, then Input(E, S, u, p, m, scale(ρ)·T) holds (EllipticCurveTorsorPoints §3.13(a)).

(c) For every finite set S of primes and every property Q of parameters that holds for all large u: for all large m ∈ ℕ there are a parameter u with Q(u) and a prime p with timing(S, u, p, m).

Route (T1).
- (b) The clauses on p and log m are those of timing. scale(ρ)·T is killed by m because T is (EllipticCurveTorsorPoints §4.14(e)). Hardness: by EllipticCurveTorsorPoints §4.14(b) it suffices that P^(10B) ≤ period(scale(ρ)·T). By EllipticCurveTorsorPoints §4.14(e), m ≤ |scale(ρ)|·period(scale(ρ)·T) < 2^d·period(scale(ρ)·T) (2.5). And 2^d·P^(10B) ≤ m, since log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 = P^101 ≤ log m.
- (c) Put t(m) = ⌊log log m/(10200·log 2)⌋. For large m, t(m) ≥ exp(10^100), the parameter u with t(u) = t(m) satisfies Q and log q < P for every q ∈ S (P tends to infinity along large u, EllipticCurveTorsorPoints §1.1(b)). Then log m ≥ 2^(10200t) ≥ 2^(10100t) = P^101, and log m < 2^(10200(t+1)) ≤ 2^(10300t) = P^103, as t ≥ 102. Bertrand's postulate at n = ⌈e^P⌉ ≥ 512 (P ≥ 7) gives a prime p with n < p ≤ 2n: P ≤ log p, and log p ≤ log(2e^P + 2) ≤ 2P since e^P ≥ 3. So p ∉ S, and p ≤ m because log p ≤ 2P ≤ P^101 ≤ log m.

Locators: OAI26lib Sp/Timing.lean (Timing, Timing.input, timing; the private dyadic and pick_prime).

*Needs:* 2.5; EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.13 and EllipticCurveTorsorPoints 4.14; Mathlib `Nat.exists_prime_lt_and_le_two_mul_eventually`, `Nat.floor`, `Filter.atTop`.

*Status:* T1.

**Checks.**

- *Why t ≥ 102.* The upper bound of (c) uses 10200·(t + 1) ≤ 10300·t, which holds at t = 102 and fails at t = 101; parameters have t ≥ exp(10^100).
- *Bertrand's range.* ⌈e^7⌉ = 1097 ≥ 512, and P = X^100 ≥ 7 for every parameter.
- *The exponent of (b).* log(2^d·P^(10B)) has the leading term X^10000·log 2, while P^101 = X^10100; a request scale up to 2^d costs a factor 2^d in the period, which the window absorbs.

### 2.7 Encodings and keys

(a) *Rows and encodings.* For natural numbers d, W and r and a finite abelian group Γ, a *row* is (i, c, t) with i ∈ {0, …, d − 1}, c ∈ ℤ, |c| ≤ W and t ∈ Γ. A finite family of rows (i_k, c_k, t_k) *encodes* if for every x ∈ Box and y ∈ Γ there are integers β_k with |β_k| ≤ r, Σ_k β_k·c_k·o(i_k) = horiz(o, x) for every o : {0, …, d − 1} → Γ, and Σ_k β_k·t_k = y. An *encoding* for u is a family of rows for the d, W, r and Γ of u, indexed by {0, …, cap − 1}, that encodes. Statement: an encoding for u exists.

(b) *Keys.* For an encoding R and a job j = (ε, γ), put, for o : {0, …, d − 1} → Γ and ℓ ∈ {true, false}: hor_j(o, ℓ)(∗) = [ℓ]·γ and hor_j(o, ℓ)(k) = c_k·o(i_k); ver_j(o)(∗) = Σ_i ε_i·o_i and ver_j(o)(k) = c_k·o(i_k) + t_k. For every type M and all maps x : M → Box, y : M → Γ and b : M → {0, …, r − 1} there are integers β_i(m) (i ∈ Ind, m ∈ M) with |β_i(m)| ≤ r such that, for all o, ℓ and m, horiz(o, x(m)) + [ℓ]·b(m)·γ = Σ_i β_i(m)·hor_j(o, ℓ)(i) and tag(o, ε, x(m), y(m), b(m)) = Σ_i β_i(m)·ver_j(o)(i).

Route (T1).
- (a) Take the rows (i, 2^s, 0) for i < d and s < n = 6000100·t, and the rows (0, 0, 2^s·(1, 0)) and (0, 0, 2^s·(0, 1)) for s < 100·B·t; then pad with rows (0, 0, 0). The count is d·n + 200·B·t ≤ X^10000·6000100·X + 4·10^10·X ≤ X^200000 = cap, as t ≤ X. Every |2^s| ≤ W = 2^n. Binary digits, in {0, 1} and so of absolute value at most r, of each x_i < W = 2^n and of the two coordinates of y, each less than D = 2^(100Bt), give the β_k, with β = 0 on the padding.
- (b) β_∗(m) = b(m) < r, and β_k(m) the coefficients of (a) for x(m) and y(m); then expand tag(o, ε, x, y, b) = horiz(o, x) + b·Σ_i ε_i·o_i + y.

Locators: OAI26lib Sp/Encoding.lean (Row, Encodes, Encoding, encoding; the private pad_encoding and binary); Sp/Keys.lean (Job.shift, Encoding.hor, Encoding.ver, Encoding.keys).

*Needs:* 1.1; 2.5; AbelianTorsorPointsPartV 1.1; EllipticCurveTorsorPoints 1.1.

*Status:* T1.

**Checks.**

- *The count.* For every parameter, d·n + 200·B·t ≤ X^10001·6000100 + 4·10^10·X, far below cap = X^200000; the exponent 200000 = 100A is the one of 1.1(a).
- *Zero markers.* For x = 0 and y = 0, the coefficients β_k = 0 work in (a), and in (b) only β_∗(m) = b(m) survives.
- *Compare.* AbelianTorsorPointsPartVI §3.8 states encodings and keys of the same shape for the parameters of the abelian case.

### Examples

For the curve y² = x³ − x the set {2, 3, 5} is suitable. For d = 3 the scales of the 26 edges are ±1, …, ±7. A parameter with t = t(m) meets the window of 2.6 for log m = 2^(10200t).

### Dependencies

2.4 needs EllipticCurveTorsorPoints 2.4, EllipticCurveTorsorPoints 3.9, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 3.8 and EllipticCurveEnvironments §4.11. 2.5 needs AbelianTorsorPointsPartVI 3.7 and EllipticCurveTorsorPoints 1.1. 2.6 needs 2.5, EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.13, EllipticCurveTorsorPoints 4.14 and Bertrand's postulate in Mathlib. 2.7 needs 1.1, 2.5, AbelianTorsorPointsPartV 1.1 and EllipticCurveTorsorPoints 1.1.

## Layer 3: one Galois field for all requests

This layer builds, for finitely many request fields at once, one Galois number field with a centered arena: the unit trinomial and the simultaneous uniformiser behind the unit θ, unramified enlargements with an opening unit, the normal closure of the request fields with its ramification budget, fresh primes whose division fields are cheap at a given finite set, the reduction subgroup at a pad and the avoidance it gives, a torsion pole from two fresh primes, lifts from inertia and the Galois action on Γ, and the stage Wide (3.15(d)), the headline of the layer.

### 3.8 The unit trinomial and the simultaneous uniformiser

A complex or p-adic number x is a *root* for (n, w) if x^n = w·x + 1. The laws of roots, namely (a) ring maps carry roots to roots, (b) for w ∈ alg and n > 1 a root in alg exists, (c) a root in ℂ has |x| ≤ exp(1) when n > 1 and |w| + 1 ≤ exp(n − 1), (d) in ℂ_p the roots are units when |w| ≤ 1 and n > 1, and two roots x, y with |x − y| < 1 are equal when moreover |w| < 1 and p ∤ n, and (e) the simultaneous uniformiser, an element w of a Galois number field K with |e(w)| ≤ 1 at every pad e, |e(w)| = ρ_p = rad(K, e) at every pad e at every prime p of a given finite set and |g(w)| bounded over g ∈ AutC, are LocalDifferentsThroughEmbeddingsPartIII §3.10(a)–(e), with the hypotheses stated there. This part uses them only through 3.9(b).

Locators: OAI26lib Sp/Trinomial.lean (Root, Root.map, exists_root, Root.arch, Root.unit, Root.unique) and Sp/Uniform.lean (rad_eq, simultaneous), located only.

*Needs:* LocalDifferentsThroughEmbeddingsPartIII 3.10.

*Status:* (a)–(e) cited; the route there of (e) passes through the instance of the class of place data (LocalDifferentsThroughEmbeddings §3.8(b)), which LocalDifferentsThroughEmbeddings §3.8(g) proves.

### 3.9 Calm extensions and the unit

For number fields K ⊆ L in Amb and a prime p, L is *calm* over K at p (unramified over K at p) if every g ∈ inertia e that fixes K fixes L, for every pad e at p; an element θ ∈ ℂ *opens* K at p if some n ∈ ℕ makes g(θ)^n − 1, for every pad e at p and every g ∈ AutC, an element of loc(K, e) with |e(g(θ)^n − 1)| = rad(K, e) (LocalDifferentsThroughEmbeddingsPartIII §3.11).

(a) If L is calm over K at p, then rad(L, e) = rad(K, e) at every pad e at p, θ opens L at p whenever it opens K at p, Unram(L, p) holds whenever Unram(K, p) does, and diffLog(L, p) ≤ diffLog(K, p) (LocalDifferentsThroughEmbeddingsPartIII §3.11(a)).

(b) For every number field K₀ ∈ Amb Galois over ℚ and every finite set T of primes there are a number field K₁ ⊇ K₀ in Amb, Galois over ℚ, calm over K₀ at every q ∈ T, and θ ∈ K₁ opening K₁ at every q ∈ T, with |e(θ)| = 1 at every pad e at every prime and |g(θ)| ≤ exp(1) for every g ∈ AutC (LocalDifferentsThroughEmbeddingsPartIII §3.11(b)). 3.15 applies it to the batch K₀ of the request fields and the set T of its route.

Locators: OAI26lib Sp/Theta.lean (Calm, Opens, Calm.rad_eq, Calm.opens, Calm.unram, Calm.cost, theta), located only.

*Needs:* LocalDifferentsThroughEmbeddingsPartIII 3.11.

*Status:* (a), (b) cited; the route there of (b) passes through the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves.

### 3.10 The batch and its budget

For F = starter(E) (2.4) and a finite family of number fields F_i in Amb, batch(F, (F_i)) = hull(F ⊔ ⨆_i F_i) is the normal closure in ℂ of their compositum (LocalDifferentsThroughEmbeddings §1.2(e)), a number field Galois over ℚ containing F and every F_i (LocalDifferentsThroughEmbeddingsPartIII §3.12).

(a) If a real c bounds localDiff(F, e) and every localDiff(F_i, e) at every pad e at a prime q, then diffLog(batch(F, (F_i)), q) ≤ 2c (LocalDifferentsThroughEmbeddingsPartIII §3.12(a)).

(b) If Unram(F, q) and every Unram(F_i, q) hold, so does Unram(batch(F, (F_i)), q) (LocalDifferentsThroughEmbeddingsPartIII §3.12(b)).

Locators: OAI26lib Sp/Closure.lean (batch, base_le, batch_le, batch_bound, batch_unram), located only.

*Needs:* 2.4; LocalDifferentsThroughEmbeddingsPartIII 3.12; LocalDifferentsThroughEmbeddings 1.2.

*Status:* (a), (b) cited.

### 3.11 Fresh primes

For a finite set S of primes put b_S = Π_(q ∈ S) q (so b_∅ = 1), a_S = b_S·(b_S + 2) and, for a prime q, fee(S, q) = log q + log(a_S²). Statement: for finite sets S ⊆ T of primes there is a prime l ∉ T with l > 2 such that diffLog(ℚ(E[l^k]), q) ≤ fee(S, q) for every k ∈ ℕ and every q ∈ S.

Route (T1). Write b = b_S and a = a_S. b + 1 is prime to a² (it is prime to b and to b + 2). Dirichlet's theorem gives a prime l > max T + b + 2 with l ≡ b + 1 modulo a², so l ∉ T, l > 2 and v = l − 1 = b + a²·s for some s ∈ ℕ. Then #GL₂(ℤ/l) = (l² − 1)(l² − l) = v²·(v + 2)·l divides (v(v + 2))²·l, and v(v + 2) = a·δ with δ = 1 + a·s·(v + b + 2), which is ≡ 1 modulo every q dividing b. Let q ∈ S; then q ≠ l, as l ∉ T ⊇ S. By EllipticCurveTorsorPoints §3.11(b), diffLog(ℚ(E[l^k]), q) ≤ log q − log‖[ℚ(E[l]) : ℚ]‖_q, and [ℚ(E[l]) : ℚ] divides #GL₂(ℤ/l) (EllipticCurveTorsorPoints §3.9(b)), so ‖[ℚ(E[l]) : ℚ]‖_q ≥ ‖a²·δ²·l‖_q = ‖a²‖_q ≥ 1/a²; hence the bound log q + log(a²) = fee(S, q).

Locators: OAI26lib Sp/Fresh.lean (prime_not_dvd, fee, fresh; the private gl₂ and cost); SF/Twist/GridBounds.lean (diffLog_gridField_pow), for the bound of EllipticCurveTorsorPoints §3.11(b).

*Needs:* EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.11; Mathlib `Nat.forall_exists_prime_gt_and_modEq`, `Matrix.card_GL_field`, `ZMod`.

*Status:* T1.

**Checks.**

- *S = {2, 3}.* b = 6, a = 48, a² = 2304, and the residue is 7. The first prime of the progression is l = 7 + 2304 = 2311, with s = 1, v = 2310, v(v + 2) = 5340720 = 48·111265 and δ = 111265, prime to 6. #GL₂(ℤ/2311) = 28510953055200 divides (v(v + 2))²·2311 with quotient v + 2 = 2312. At q = 2, −log‖a²‖_2 = 8·log 2 ≈ 5.545 ≤ log 2304 ≈ 7.742, and fee(S, 2) ≈ 8.436.
- *S empty.* b = 1, a = 3 and the residue 2 modulo 9; the statement only asks l ∉ T and l > 2.
- *k = 0.* ℚ(E[1]) = ℚ has diffLog 0 ≤ fee(S, q).

### 3.12 The reduction subgroup and avoidance

For a pad e at p, near(e) = {P ∈ T² : ρ_e(P) < 1}. It is a subgroup of T², since ρ_e(0) = 0 and ρ_e is even and ultrametric (EllipticCurveEnvironmentsPartII §2.7(a)–(b)); red_e : T² → T²/near(e) is the quotient map. By EllipticCurveEnvironmentsPartII §2.7(a), near(e) consists of 0 and the points P ≠ 0 with |e(x(P))| > 1.

(a) red_e(x) = red_e(y) if and only if ρ_e(x − y) < 1.

(b) If p ∤ n and x ∈ E[n], then ord(red_e(x)) = ord(x).

(c) For a finite set Z of algebraic points and a finite set S of primes there is n₀ ∈ ℕ with ord(red_e(z)) ≤ n₀ for every z ∈ Z and every pad e at every prime of S.

(d) Let l ≠ l′ be primes greater than 2, n₀ ∈ ℕ, x and y points of orders l^(n₀) and l′^(n₀), q a prime, e a pad at q and z a point with ord(red_e(z)) ≤ n₀. Then ρ_e(2^k·(x + y + z)) = 1 for every k ∈ ℕ.

Route (T1).
- (a) red_e(x) − red_e(y) = red_e(x − y), which is 0 exactly when x − y ∈ near(e).
- (b) For k ∈ ℕ, k·red_e(x) = red_e(k·x), and k·x ∈ E[n]; by EllipticCurveEnvironmentsPartIII §1.1(e), as |n|_e = 1, a nonzero point of E[n] has ρ_e = 1, so it is not in near(e). Hence k·red_e(x) = 0 if and only if k·x = 0.
- (c) Each z ∈ Z lies in E(K) for a number field K (EllipticCurveTorsorPoints §2.2(a)). For k ∈ ℕ, whether ρ_e(k·z) < 1 depends on e only through e|_K (EllipticCurveTorsorPoints §2.3(e)), and there are finitely many restrictions e|_K for e a pad at a prime of S (LocalDifferentsThroughEmbeddings §1.2(b)); so finitely many orders occur, and n₀ is their maximum.
- (d) Suppose q ≠ l (otherwise exchange x and y, l and l′). By (b), red_e(x) has order l^(n₀), which is prime to l′^(n₀)·2^k; and l′^(n₀) kills red_e(y). If 2^k·red_e(x + y + z) = 0, then (l′^(n₀)·2^k)·red_e(x) = −(l′^(n₀)·2^k)·red_e(z); the left side has order l^(n₀), so red_e(z) has finite positive order, and l^(n₀) = ord((l′^(n₀)·2^k)·red_e(z)) ≤ ord(red_e(z)) ≤ n₀ < 2^(n₀) ≤ l^(n₀), a contradiction. So 2^k·(x + y + z) ∉ near(e), and ρ_e(2^k·(x + y + z)) = 1, as ρ_e ≤ 1.

Compare: near(e) is the set of points whose reduction modulo the maximal ideal of ℂ_p, along e, of the integral equation y² = x³ + ax + b is the point at infinity, the kernel of reduction on the points with nonsingular reduction: this is the reduction of Tau Ceti's `WeierstrassCurve.Affine.Point.reduction`, which sends exactly the point at infinity and the affine points with a pole of x to (0 : 1 : 0). (b) is the metric form, at every pad and for every integral short model, of the classical fact that the kernel of reduction contains no nonzero torsion of order prime to p; HeightsRationalPointsAndObstructions §1.18 states the injectivity of reduction on such torsion at good reduction, EllipticCurves §4.2 the reduction filtration, and EllipticCurveTorsorPoints §3.10 compares the classical form at good primes. The quotient map may send a point to an element of infinite order; ord is then 0, and (c) does not assert finiteness.

Locators: OAI26lib Sp/Reduction.lean (near, red, red_eq_zero, red_eq, red_order, red_bound, red_all); Sp/Avoid.lean (grid_of_order, avoid_pair; the private obstruction and avoid_single).

*Needs:* EllipticCurveEnvironmentsPartII 2.7; EllipticCurveEnvironmentsPartIII 1.1; EllipticCurveTorsorPoints 2.2 and EllipticCurveTorsorPoints 2.3; LocalDifferentsThroughEmbeddings 1.2; Mathlib `AddSubgroup`, `QuotientAddGroup.mk'`, `addOrderOf`.

*Status:* T1.

**Checks.**

- *(b) needs p ∤ n.* For a theta model of y² = x³ + x and p = 3, the 3-division polynomial 3x⁴ + 6x² − 1 has roots with x² = −1 ± (2/3)·√3, of absolute value 3^(1/2) at 3, so |x|_3 = 3^(1/4) > 1. A point P of order 3 with such an x has ρ_e(P) = 3^(−1/8) < 1, so red_e(P) = 0 has order 1 ≠ 3.
- *(d) needs l′ > 2.* With l′ = 2 the conclusion fails: in the setting of the previous Check take q = l = 3, n₀ = 1, x = P of order 3 in near(e), y of order 2 and z = 0 (ord(red_e(0)) = 1 ≤ n₀); then 2·(x + y + z) = 2·P ∈ near(e), so ρ_e(2·(x + y + z)) < 1.
- *The degenerate bound.* n₀ = 0 forces x = y = 0 and ord(red_e(z)) = 0, that is red_e(z) of infinite order; then 2^k·red_e(z) ≠ 0 for every k, as (d) says.

### 3.13 The torsion pole

Let L ∈ Amb be a number field Galois over ℚ, S and T finite sets of primes with every prime q ∉ S good for E, and Z a finite set of algebraic points. Then there are a number field K ⊇ L in Amb, Galois over ℚ, and a point b ∈ E(K) of finite order such that:
- K is calm over L at every q ∈ T with q ∉ S;
- diffLog(K, q) ≤ diffLog(L, q) + 2·fee(S, q) for every q ∈ S;
- for every z ∈ Z, every prime q ∉ S with q ∈ T or with Unram(K, q) failing, every pad e at q and every k ∈ ℕ: δ_e(2^k·(b + z)) = 1.

Route (T1). Let U be the finite set of primes at which Unram(L, ·) fails (LocalDifferentsThroughEmbeddings §3.8(c)) and V = S ∪ T ∪ U. 3.11 gives a fresh prime l ∉ V, l > 2, for S ⊆ V, and then a fresh prime l′ ∉ V ∪ {l}, l′ > 2, for S ⊆ V ∪ {l}. 3.12(c) gives n₀ for Z and the primes of V ∪ {l, l′}. Choose x of order l^(n₀) and y of order l′^(n₀) (EllipticCurveEnvironments §1.1(c)), put K = L ⊔ ℚ(E[l^(n₀)]) ⊔ ℚ(E[l′^(n₀)]), Galois over ℚ as a compositum of Galois fields (EllipticCurveTorsorPoints §3.9(b)), and b = x + y ∈ E(K), of finite order.
- Calm: for a prime q ∉ S ∪ {l, l′}, q is good and both division fields satisfy Unram(·, q) (EllipticCurveTorsorPoints §3.10(c)), so every element of inertia e at a pad e at q fixes them (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and an element fixing L then fixes K. This covers every q ∈ T ∖ S, since l, l′ ∉ T.
- Cost: for q ∈ S, diffLog(K, q) ≤ diffLog(L, q) + diffLog(ℚ(E[l^(n₀)]), q) + diffLog(ℚ(E[l′^(n₀)]), q) (LocalDifferentsThroughEmbeddingsPartII §1.2(f), twice) ≤ diffLog(L, q) + 2·fee(S, q) (3.11).
- Avoidance: let q ∉ S with q ∈ T or Unram(K, q) failing. Then q ∈ V ∪ {l, l′}: otherwise q ∉ T and q ∉ U, and K is calm over L at q, so Unram(K, q) holds (3.9(a)), against the assumption. So ord(red_e(z)) ≤ n₀ for z ∈ Z, and 3.12(d) gives ρ_e(2^k·(b + z)) = 1; δ_e = ρ_e at the good prime q (EllipticCurveEnvironmentsPartII §4.14(c)).

Locators: OAI26lib Sp/Pole.lean (calm_sup, normal_sup, pole).

*Needs:* 3.9, 3.11, 3.12; EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.10; LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 and LocalDifferentsThroughEmbeddingsPartII 1.3; EllipticCurveEnvironmentsPartII 4.14; EllipticCurveEnvironments §1.1; Mathlib `IsGalois`.

*Status:* T1.

**Checks.**

- *Why two fresh primes.* One point x of order l^(n₀) does not suffice at the pads at l, where red_e(x) may vanish (as in the first Check of 3.12, at l = 3); the second point y of order l′^(n₀) covers the pads at l, and x covers those at every other prime.
- *Empty data.* For Z and T empty the avoidance clause still concerns the primes q ∉ S at which K ramifies.

### 3.14 Lifts and the action on offsets

(a) *Lifts* (cited). By LocalDifferentsThroughEmbeddingsPartIII §2.9(c), for the field K of an arena and a pad e: if σ is inertial at e|_K, some g ∈ inertia e covers σ; and if e|_K = v∘τ, there is a family g(σ) ∈ inertia e, for the σ with στ⁻¹ inertial at v, with g(σ) covering σ⁻¹τ and g(τ) fixing loc(K, e).

(b) *The action.* Let K be a number field Galois over ℚ with E[D] ⊆ E(K), and ι : Γ → E[D] an isomorphism of groups. Put action(σ) = ι⁻¹∘(P ↦ above(σ)·P)∘ι, an additive automorphism of Γ. Then ι(action(σ)(t)) = above(σ)·ι(t) for every t ∈ Γ; and if q is good for E and στ⁻¹ is inertial at some v ∈ FinEmb(K, q), then action(σ) = action(τ).

Route (T1) for (b). P ↦ above(σ)·P maps E[D] onto itself, so action(σ) is defined, and the first identity is its definition. Let q be good, so q ≥ 5 and q ∤ D = 2^(100Bt). Choose a pad e at q with e|_K = v (LocalDifferentsThroughEmbeddings §1.2(b)) and, by (a), g ∈ inertia e covering στ⁻¹. ℚ(E[D]) satisfies Unram(·, q) (EllipticCurveTorsorPoints §3.10(c)), so g fixes it (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there) and fixes E[D] pointwise (EllipticCurveTorsorPoints §3.9(a)). g·above(τ) and above(σ) both cover σ, and K ⊇ ℚ(E[D]), so they move the points of E[D] alike (EllipticCurveTorsorPoints §2.2(a)); hence above(σ)·P = g·(above(τ)·P) = above(τ)·P for P ∈ E[D].

Locators: OAI26lib Sp/Lifts.lean (above, covers_above, lift_inertia, lifts_vertical), located only, for (a); Sp/Action.lean (gridAuto, action, action_def, action_eq) for (b).

*Needs:* LocalDifferentsThroughEmbeddingsPartIII 2.9; LocalDifferentsThroughEmbeddingsPartII 1.1 and LocalDifferentsThroughEmbeddingsPartII 1.3; LocalDifferentsThroughEmbeddings 1.2; EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.10; EllipticCurveEnvironments §4.11.

*Status:* (a) cited; (b) T1.

**Checks.**

- *A homomorphism.* With E[D] ⊆ E(K), action(στ) = action(σ)∘action(τ) and action(1) is the identity: above(στ) and above(σ)·above(τ) both cover στ, above(1) covers 1, and two automorphisms agreeing on K move the points of E(K) alike.
- *Independence of the lifts.* Another family of lifts gives the same action, for the same reason; the action depends only on σ and ι.

### 3.15 One field for all requests

(a) A *source field* for (E, S, u, p) is a number field F ∈ Amb with E[D] ⊆ E(F), Unram(F, p), log[F : ℚ] ≤ P^110, R_F ≤ P^900 and localDiff(F, e) ≤ L·√L at every pad e at every prime of S: the fields of Fine (EllipticCurveTorsorPoints §3.13(b)) without the point.

(b) Let 𝒜 be an arena over K. It is *centered* if ι = mark and mark(action(σ)(t)) = above(σ)·mark(t) for every σ and t. A number field F ∈ Amb is *ready* in 𝒜 if F ⊆ K, R_F ≤ P^900, and for every hot prime q at which Unram(F, q) fails, θ opens K at q and diffLog(K, q) ≤ 2·(log q + P^110). A *pole* for a set Z of points is a point b ∈ E(K) of finite order such that b and every b + z (z ∈ Z) avoid the pole places.

(c) Wide(E, S, u) means: for every prime p ∉ S with P ≤ log p ≤ 2P, every nonempty finite family (F_i) of source fields for (E, S, u, p) and every finite set Z of algebraic points, there are a number field K ∈ Amb Galois over ℚ, a centered arena over K with prime p, a pole for Z, and every F_i ready in that arena.

(d) (Headline of the layer.) If S is suitable for E, then Wide(E, S, u) holds for all large u.

Route (T1) for (d). For all large u, localDiff(starter(E), e) ≤ log q + log[starter(E) : ℚ] ≤ L·√L at every pad e at every q ∈ S (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and Σ_(q ∈ S) (2·L·√L + 2·fee(S, q)) ≤ L²: once L ≥ (#S)⁴ and L ≥ Σ_(q ∈ S) 2·fee(S, q), the sum is at most 2·L^(7/4) + L ≤ L². Fix such u, p, (F_i) and Z, and write F = starter(E).
- K₀ = batch(F, (F_i)) (3.10); U is the finite set of primes at which Unram(K₀, ·) fails; T = {p} ∪ S ∪ U.
- 3.9(b) for K₀ and T gives K₁ ⊇ K₀ and θ ∈ K₁.
- 3.13 for L = K₁, S, T and Z ∪ {0} gives K ⊇ K₁ and b ∈ E(K).
- The arena: the prime p, good since p ∉ S; Unram(K, p), since K is calm over K₁ and K₁ over K₀ at p ∈ T ∖ S (3.13, 3.9(b), 3.9(a)) and Unram(K₀, p) holds by 3.10(b), F and every F_i satisfying Unram(·, p) (S suitable, source fields); the square root of −1 in F ⊆ K; θ, with |v(θ)| = 1 at every v ∈ FinEmb(K, q) and |v(θ)| ≤ exp(1) at every v ∈ Arch K, every ring map from K being the restriction of a pad or of an element of AutC (LocalDifferentsThroughEmbeddings §1.2(b)); exc = S, every prime outside it good, with Σ_(q ∈ S) diffLog(K, q) ≤ Σ_(q ∈ S) (diffLog(K₁, q) + 2·fee(S, q)) ≤ Σ_(q ∈ S) (2·L·√L + 2·fee(S, q)) ≤ L² by 3.13, 3.9(a) and 3.10(a) with c = L·√L; E[D] ⊆ E(F_i) ⊆ E(K) for any i, the family being nonempty; b₁₅ a point of order 15 of E[15] ⊆ E(F) ⊆ E(K) (EllipticCurveEnvironments §1.1(c)); ι = mark and the action of 3.14(b), so that the inertia law of 1.1(b) holds outside exc and the arena is centered.
- The pole: 3.13 gives avoidance at p ∈ T ∖ S and at every hot q, for b = b + 0 and every b + z.
- Readiness of F_i: F_i ⊆ K₀ ⊆ K and R_(F_i) ≤ P^900. Let q be hot with Unram(F_i, q) failing. Then Unram(K₀, q) fails (Unram passes to subfields, LocalDifferentsThroughEmbeddingsPartII §1.1(c)), so q ∈ U ⊆ T, and q ∉ S. θ opens K₁ at q (3.9(b)), hence K (3.9(a), K calm over K₁ at q by 3.13). And diffLog(K, q) ≤ diffLog(K₁, q) ≤ diffLog(K₀, q) ≤ 2·(log q + P^110) by 3.9(a) and 3.10(a) with c = log q + P^110: localDiff(F, e) = 0 at the pads at q, as q ∉ S and Unram(F, q) holds (LocalDifferentsThroughEmbeddingsPartII §1.1(a), law 10), and localDiff(F_j, e) ≤ log q + log[F_j : ℚ] ≤ log q + P^110.

Locators: OAI26lib Sp/Stage.lean (Source, mark, Centered, Ready, Pole, Wide, wide; the private starter_exc and room).

*Needs:* 1.1; 2.4; 3.9, 3.10, 3.13, 3.14; EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.13; LocalDifferentsThroughEmbeddings 1.2 and LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1 and LocalDifferentsThroughEmbeddingsPartII 1.3; EllipticCurveEnvironments §1.1.

*Status:* (a)–(c) definitions; (d) T1 given the instance of the class of place data, on the route of 3.9(b); LocalDifferentsThroughEmbeddings §3.8(g) proves that instance.

**Checks.**

- *Room.* At L = 256, 2·L^(7/4) + L = 33024 ≤ L² = 65536; the scale L = 100·log X is far larger for every parameter.
- *The family is nonempty.* With no source field, nothing puts E[D] into E(K); the definition of Wide asks for a nonempty family.
- *Centering is a condition.* The trivial action, every action(σ) the identity, satisfies the inertia law of 1.1(b), but is centered with ι = mark only if every σ fixes E[D] pointwise, that is ℚ(E[D]) = ℚ (EllipticCurveTorsorPoints §3.9(a)).

### Examples

For S = {2, 3} the fresh prime 2311 and the fee log 2 + log 2304 at 2. For y² = x³ + x at 3, a point of order 3 in the reduction kernel. For K = ℚ(E[D]) ⊔ ℚ(i) the action of 3.14(b) is the Galois action on E[D] read through mark.

### Dependencies

3.8 needs LocalDifferentsThroughEmbeddingsPartIII 3.10. 3.9 needs LocalDifferentsThroughEmbeddingsPartIII 3.11. 3.10 needs 2.4, LocalDifferentsThroughEmbeddingsPartIII 3.12 and LocalDifferentsThroughEmbeddings 1.2. 3.11 needs EllipticCurveTorsorPoints 3.9, EllipticCurveTorsorPoints 3.11, and Dirichlet's theorem and the order of GL₂ over a finite field in Mathlib. 3.12 needs EllipticCurveEnvironmentsPartII 2.7, EllipticCurveEnvironmentsPartIII 1.1, EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 2.3 and LocalDifferentsThroughEmbeddings 1.2. 3.13 needs 3.9, 3.11, 3.12, EllipticCurveTorsorPoints 3.9, EllipticCurveTorsorPoints 3.10, LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2, LocalDifferentsThroughEmbeddingsPartII 1.3, EllipticCurveEnvironmentsPartII 4.14 and EllipticCurveEnvironments §1.1. 3.14 needs LocalDifferentsThroughEmbeddingsPartIII 2.9, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.3, LocalDifferentsThroughEmbeddings 1.2, EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 3.9, EllipticCurveTorsorPoints 3.10 and EllipticCurveEnvironments §4.11. 3.15 needs 1.1, 2.4, 3.9, 3.10, 3.13, 3.14, EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.9, EllipticCurveTorsorPoints 3.13, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.3 and EllipticCurveEnvironments §1.1.

## Layer 4: terms, tables, the catalog and events

This layer turns points on twists into the data of switches. A term is a twist with two points; its argument on each branch gives the points of a switch, and the layer proves that terms over ready fields pay for their variation under inertia, are light and follow at the hot primes. Tables make switches from terms, stamps record reductions at the working prime and move along branches, the catalog holds the points that the approximation property gives for every request, and the events at the working prime turn stamps into realisation.

### 4.16 Terms: payment, lightness and interpolation

A *term* t = (T, hor, ver) is a twist T of E with two points hor and ver. Its *argument* at g ∈ AutC is arg_t(g) = ver − g⁻¹∗hor, for the twisted action of T, and z_t(σ) = arg_t(above(σ)) for σ ∈ Gal(K/ℚ). The term *lies over* F ∈ Amb if hor ∈ T(F). For a set Z of points and i ∈ Ind, t is *proper* for (u, Z, K, i) if ver ∈ T(K), and height(arg_t(g)) is at most the allowance of i and level(i)·arg_t(g) ∈ Z for every g ∈ AutC. Let K be a number field Galois over ℚ and 𝒜 an arena over K.

(a) If t lies over K, then z_t(σ) = arg_t(g) for every g covering σ, and z_t(σ) ∈ E(K) when t is moreover proper for some (u, Z, K, i). If t lies over a number field F ⊆ K, e is a pad at a prime q, στ⁻¹ is inertial at e|_K and z_t(σ) ≠ z_t(τ), then some g ∈ inertia e does not fix F.

(b) (Payment.) If moreover F is ready in 𝒜 and q is hot, then diffLog(K, q) ≤ P^111·localDiff(F, e).

(c) (Lightness.) If t_i (i ∈ Ind) are terms, each lying over one of at most d + 1 number fields F_j, all ready in 𝒜, the family (z_(t_i)) is light.

(d) (Interpolation.) If t lies over K and θ opens K at q, then z_t follows at (v, τ) for every v ∈ FinEmb(K, q) and every τ. If t lies over a number field F ready in 𝒜 and q is hot, then for every v ∈ FinEmb(K, q) and every τ, either z_t(σ) = z_t(τ) for every σ with στ⁻¹ inertial at v, or z_t follows at (v, τ).

Route (T1).
- (a) For a point defined over K, the twisted action of g depends only on g|_K (EllipticCurveTorsorPoints §3.6(b)); so z_t(σ) = arg_t(g) for g covering σ, and z_t(σ) = ver − above(σ)⁻¹∗hor lies in E(K) as a difference of two points of T(K), K being Galois (EllipticCurveTorsorPoints §3.6(b)). For the second claim, 3.14(a) gives g ∈ inertia e covering στ⁻¹; g·above(τ) covers σ, so z_t(σ) = ver − above(τ)⁻¹∗(g⁻¹∗hor); if g fixed F, then g⁻¹∗hor = hor and z_t(σ) = z_t(τ).
- (b) By (a), some element of inertia e does not fix F, so Unram(F, q) fails (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and readiness gives diffLog(K, q) ≤ 2·(log q + P^110). The same element shows that the inertia orbit of F at e has more than one element, so localDiff(F, e) ≥ (log q)/2 (LocalDifferentsThroughEmbeddingsPartII §1.2(b)). Finally 2·(log q + P^110) ≤ P^111·(log q)/2, since P·log 2 ≥ 8.
- (c) Fix a finite set s of hot primes and q ∈ s. At a v ∈ FinEmb(K, q) where some term varies, (b) at a pad e with e|_K = v gives diffLog(K, q) ≤ P^111·Σ_j localDiff(F_j, e). The mean of localDiff(F_j, ·) over the restrictions of pads to K is diffLog(F_j, q) (LocalDifferentsThroughEmbeddingsPartII §1.2(f)); so diffLog(K, q)·μ_q ≤ P^111·Σ_j diffLog(F_j, q). Summing over q ∈ s, Σ_q diffLog(F_j, q) ≤ R_(F_j) ≤ P^900 (LocalDifferentsThroughEmbeddings §3.8(c), diffLog ≥ 0), and the total is at most P^111·(d + 1)·P^900 ≤ 2·P^1111 ≤ P^2000 = P^A, as d + 1 ≤ 2·P^100.
- (d) Take a pad e with e|_K = v∘τ (LocalDifferentsThroughEmbeddings §1.2(b)), the family g of 3.14(a), the field loc(K, e) and A = ctr_T(e) − above(τ)⁻¹∗hor, which lies in E(loc(K, e)): the centre is defined over padQ e ⊆ loc(K, e) (EllipticCurveTorsorPoints §3.6(b), LocalDifferentsThroughEmbeddings §2.4(b)). Each g(σ) fixes padQ e, so g(σ)∗ctr_T(e) = ctr_T(e), and z_t(σ) − z_t(τ) = g(σ)·A − A for every σ with στ⁻¹ inertial at v. For x ∈ loc(K, e) with |e(x)| ≤ 1, LocalDifferentsThroughEmbeddingsPartIII §3.11(c), applied to θ opening K at q, the pad e and z = above(τ)⁻¹, gives f ∈ ℂ[X] with integral coefficients at e and f(h′(above(τ)⁻¹θ)) = h′(x) for every h′ ∈ inertia e. With h′ = g(σ): g(σ)·above(τ)⁻¹ covers σ⁻¹, so g(σ)(above(τ)⁻¹θ) = σ⁻¹(θ) = h(σ), θ ∈ K. The second claim: if z_t varies, (a) gives an element of inertia e not fixing F, so Unram(F, q) fails, and readiness gives that θ opens K at q; apply the first claim to t, which lies over K ⊇ F.

Locators: OAI26lib Sp/Term.lean (Term, Term.arg, Term.z, Term.Proper, Term.Over, Over.mono, Over.alg, Over.twist, Over.mem, Over.lift, Over.movement); Sp/Light.lean (sum_diffLog_le, Term.Over.pay, light); Sp/Follow.lean (Term.Over.follows_open, Term.Over.follows; the private difference).

*Needs:* 1.1; 3.9, 3.14, 3.15; EllipticCurveTorsorPoints 3.6; LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.4 and LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 and LocalDifferentsThroughEmbeddingsPartII 1.3; LocalDifferentsThroughEmbeddingsPartIII 2.9 and LocalDifferentsThroughEmbeddingsPartIII 3.11.

*Status:* T1.

**Checks.**

- *A constant term.* For the trivial twist (c_T = 0) and hor = ver = P ∈ E(K), arg_t(g) = P − g⁻¹·P vanishes for every g fixing K, and z_t(σ) = P − σ⁻¹(P), with σ⁻¹ applied to the coordinates; it is 0 at σ = 1.
- *The payment inequality.* 2·(log q + P^110) ≤ P^111·(log q)/2 holds once P·log 2 ≥ 8, that is P ≥ 8/log 2 ≈ 11.54, so for every parameter. With P^110 in place of P^111 on the right it fails for every P ≥ 1 at q = 2: 2·log 2 + 2·P^110 > P^110·(log 2)/2.
- *The lightness exponent.* d + 1 ≤ 2·P^100, and 2·P^1111 ≤ P^2000 for P ≥ 2; A = 2000 is the exponent of 1.1(c).

### 4.17 Tables and stamps

(a) A switch 𝒮 has *table* (t, β), for terms t_i (i ∈ Ind) and integers β_i(m), if z_i = z_(t_i) for every i and its coefficients are β. Given a pole b for Z, a finite family of at most d + 1 number fields F_j ready in 𝒜, terms t_i proper for (u, Z, K, i), each lying over some F_j, and integers β_i(m) with |β_i(m)| ≤ r, some switch with markers M has table (t, β).

(b) A *stamp* of a twist T and a point P at a pad e with offset x ∈ Γ is the equation red_e(P − ctr_T(e)) = red_e(mark(x)). If 𝒜 is centered, e is a pad at the prime of 𝒜 and (T, P) has stamp x at e, then (T, above(σ)⁻¹∗P) has stamp action(σ)⁻¹(x) at e∘above(σ).

(c) (Shifting.) Let 𝒮 have table (t, β), 𝒜 be centered, e be a pad at the prime p of 𝒜, σ a branch, tag, sh : M → Γ, and μ, ν : Ind → Γ such that (T_i, ver_i) has stamp μ_i at e∘above(σ) and (T_i, hor_i) has stamp ν_i at e for every i, where t_i = (T_i, hor_i, ver_i), and tag(m) = Σ_i β_i(m)·μ_i and sh(m) = Σ_i β_i(m)·ν_i for every m. Then 𝒮 can shift at (e|_K, σ) with tags tag and targets sh.

Route (T1).
- (a) The fields of a switch (1.2) come from 4.16(a) (the points lie in E(K)), properness (heights, and level(i)·z_i(σ) ∈ Z, so the pole avoids with them), 4.16(c) (lightness) and 4.16(d) (the hot primes).
- (b) Put g = above(σ). ctr_T(e∘g) = g⁻¹∗ctr_T(e) (EllipticCurveTorsorPoints §3.6(b)) and ρ_(e∘g)(Q) = ρ_e(g·Q) (EllipticCurveTorsorPoints §2.3(e)). So g⁻¹∗P − ctr_T(e∘g) = g⁻¹·(P − ctr_T(e)), and mark(action(σ)⁻¹(x)) = g⁻¹·mark(x) by centering; red_(e∘g) of the difference of these two points is red_e of g applied to it, which is red_e(P − ctr_T(e)) − red_e(mark(x)) = 0, by 3.12(a).
- (c) Put t_i = μ_i − action(σ)⁻¹(ν_i) ∈ Γ and χ = action(σ). By (b), (T_i, above(σ)⁻¹∗hor_i) has stamp action(σ)⁻¹(ν_i) at e∘above(σ). Then z_i(σ) − ι(t_i) = (ver_i − ctr′) − (above(σ)⁻¹∗hor_i − ctr′) − mark(μ_i) + mark(action(σ)⁻¹(ν_i)), with ctr′ = ctr_(T_i)(e∘above(σ)), lies in near(e∘above(σ)) by the two stamps; δ = ρ at the good prime p (EllipticCurveEnvironmentsPartII §4.14(c)), so 𝒮 hits t at (e|_K, σ), the pad e∘above(σ) restricting to e|_K∘σ. And action(σ)(−Σ_i β_i(m)·t_i) + χ(tag(m)) = Σ_i β_i(m)·ν_i = sh(m).

Locators: OAI26lib Sp/Table.lean (Table, Pole.table, Stamp, Stamp.transfer, vertical_res, Table.shift).

*Needs:* 1.1, 1.2; 3.12, 3.15; 4.16; EllipticCurveTorsorPoints 2.3 and EllipticCurveTorsorPoints 3.6; EllipticCurveEnvironmentsPartII 4.14; LocalDifferentsThroughEmbeddingsPartIII 2.9.

*Status:* T1.

**Checks.**

- *Stamps have one offset at good primes.* If (T, P) has stamps x and x′ at e, then red_e(mark(x − x′)) = 0; at a good prime p, p ∤ D, so ord(mark(x − x′)) = ord(red_e(mark(x − x′))) = 1 by 3.12(b), and x = x′. At a prime dividing D this argument gives nothing.
- *The trivial branch.* For σ = 1, action(1) is the identity (3.14, first Check), and (b) moves a stamp from e to e∘above(1), a pad with the same restriction to K.

### 4.18 The catalog of requests

Put targetHeight(i) = P²/D² for an ordinary request i and targetHeight(j) = X^20·√X for a job j.

(a) A *catalog* C for (E, u) consists of: a twist T of E killed by period(T); for every request i a number field F_i ∈ Amb and a point P_i ∈ (scale(i)·T)(F_i) with height(P_i) ≤ targetHeight(i); and an encoding (2.7). It is *rated* at a prime p if, for every ordinary i, Often(F_i, 1 − P^(−200), e ↦ (scale(i)·T, P_i) has a stamp at e with some offset), and, for every job j = (ε, γ) and every ℓ, Often(F_j, X^(−40), e ↦ (scale(j)·T, P_j) has the stamp [ℓ]·γ at e). Supplied(E, S, u) means: for every prime p and every twist T with timing(S, u, p, period(T)) and T killed by period(T), some catalog, its twist not required to be T, is rated at p and has every F_i a source field for (E, S, u, p).

(b) If Approx (EllipticCurveTorsorPoints §3.13(d)) holds and S is suitable for E, then Supplied(E, S, u) holds for all large u. Approx holds by EllipticCurveTorsorPointsPartIV §5.21; so Supplied(E, S, u) holds for all large u whenever S is suitable for E.

(c) *The terms of a job.* For a catalog C with encoding rows (i_k, c_k, t_k) and a job j = (ε, γ): the coarse term t_∗ = (scale(j)·T, P_j, Σ_i ε_i·P_i), and, for each k, the ordinary term t_k = ((c_k·scale(i_k))·T, c_k·P_(i_k), c_k·P_(i_k) + mark(t_k)). All are killed by period(T). The set Z_C of the points level(k)·arg_(t_k)(g), over all jobs j, all k ∈ Ind and all g ∈ AutC, is finite and consists of algebraic points.

(d) If every F_i ⊆ K and E[D] ⊆ E(K), every term t_k of every job is proper for (u, Z_C, K, k).

Route (T1).
- (b) For every request i, 2.6(b) gives Input(E, S, u, p, m, scale(i)·T) with m = period(T), and Approx, applied at S and its good primes, gives a field and a point. For an ordinary i, the point Q has some τ ∈ E[D] with ρ_e(Q − ctr(e) − τ) < 1 on the required fraction; τ = mark(x) for some x (mark is onto E[D]), and 3.12(a) makes this a stamp with offset x. For a job (ε, γ), the switch output for τ = mark(γ) gives the two stamps, with offsets 0 and γ. Fine gives the source fields (EllipticCurveTorsorPoints §3.13(b)), and the catalog takes the twist T and an encoding (2.7(a)).
- (c) The scalings are killed by period(T) because T is (EllipticCurveTorsorPoints §4.14(e)). For fixed j and k, the points g⁻¹∗hor form the finite orbit of an algebraic point under the twisted action (EllipticCurveTorsorPoints §3.7), so level(k)·arg(g) takes finitely many values, all algebraic.
- (d) ver ∈ T′(K) for the twist T′ of the term, by P_i ∈ (scale(i)·T)(F_i), F_i ⊆ K and mark(t_k) ∈ E[D] ⊆ E(K); level(k)·arg ∈ Z_C by definition. Heights: the twisted action changes a point by its image under g and a torsion point, and height is invariant under both and quadratic (EllipticCurveTorsorPoints §2.4(b)), so height(arg) ≤ 2·(height(ver) + height(hor)). For an ordinary term, height(c_k·P_i) = c_k²·height(P_i) ≤ W²·P²/D² = X^(12000400 − 4·10^10) ≤ 1/D, and height(arg) ≤ 4/D = 4·X^(−2·10^10) ≤ X^(−50B). For the coarse term, height(Σ_i ε_i·P_i) ≤ d·Σ_i height(ε_i·P_i) ≤ d²/D ≤ 1, so height(arg) ≤ 2·(1 + X^20·√X) ≤ X^22.

Locators: OAI26lib Sp/Catalog.lean (targetHeight, Catalog, Rates, Catalog.Rated, Supplied, supplied); Sp/Terms.lean (Job.restrict, Catalog.twist, Catalog.ordinary, Catalog.fekete, Catalog.terms, ordinary_over, over_terms, killed_terms, Catalog.ver, alg_hor, alg_ver, allArgs, finite_allArgs, alg_allArgs); Sp/Heights.lean (Catalog.proper; the private arg_height, bits and vertical).

*Needs:* 2.5, 2.6, 2.7; 3.12, 3.15; 4.16, 4.17; EllipticCurveTorsorPoints 2.4, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.7, EllipticCurveTorsorPoints 3.13 and EllipticCurveTorsorPoints 4.14; EllipticCurveTorsorPointsPartIV 5.21; LocalDifferentsThroughEmbeddingsPartIII 2.8.

*Status:* (a), (c) definitions with their finiteness T1; (b) T1 given Approx, which EllipticCurveTorsorPointsPartIV §5.21 proves; (d) T1.

**Checks.**

- *Ordinary heights.* In exponents of X: 2·6000100 + 2·100 − 2·2·10^10 = −39987999600 ≤ −2·10^10, so W²·P²/D² ≤ 1/D; and 4/D ≤ X^(−10^10) = X^(−50B).
- *Coarse heights.* d²/D = X^(20000 − 2·10^10) ≤ 1, and 2·(1 + X^20·√X) ≤ X^22.
- *The two rates.* The ordinary rate 1 − P^(−200) is used d = P^100 times in 4.19(e), leaving 1 − P^(−100); the job rate X^(−40) = P^(−2/5) is used once per event.

### 4.19 Events

Let K be a number field Galois over ℚ and p a prime.

(a) (Cited.) By LocalDifferentsThroughEmbeddingsPartIII §2.8(c): Often(K, 1 − P^(−100), f) and Often(K, X^(−40), g) give Often(K, X^(−40) − P^(−100), f ∧ g); and Often(K, 1 − P^(−200), f_i) for every i < d gives Often(K, 1 − d·P^(−200), ∀i f_i), where 1 − d·P^(−200) = 1 − P^(−100).

(b) (Cited.) By LocalDifferentsThroughEmbeddingsPartIII §2.9(d): Often(K, a, f) and a pad e at p give at least a·#Gal(K/ℚ) branches σ with f(e∘above(σ)).

(c) Let 𝒮 be a switch over an arena with prime p, sh : FinEmb(K, p) → (M → Γ) targets and a : VPlace(K, p) → (M → Γ) tags, and f, g properties of pads at p with Often(K, 1 − P^(−100), f) and Often(K, X^(−40), g), such that f(e), g(e) and f(e∘above(σ)) imply that 𝒮 can shift at (e|_K, σ) with tags a(mk(e|_K∘σ)) and targets sh(e|_K), for every pad e at p and every branch σ. Then 𝒮 realises some ev with targets sh and tags a.

(d) (Scaling and shifting stamps.) If (T, P) has stamp x at e, then (n·T, n·P) has stamp n·x at e for every n ∈ ℤ, and (T, P + mark(y)) has stamp x + y. For a catalog C and o : {0, …, d − 1} → Γ: *success* of o at e means that (scale(i)·T, P_i) has stamp o_i at e for every ordinary i; a *flash* of (j, ℓ) at e, for a job j = (ε, γ), means that (scale(j)·T, P_j) has stamp [ℓ]·γ at e. Success of o at e gives, for every job j and every k ∈ Ind, a stamp of (T_k, ver_k) with offset ver_j(o)(k) at e (2.7(b)); success of o and a flash of (j, ℓ) at e give a stamp of (T_k, hor_k) with offset hor_j(o, ℓ)(k).

(e) If C is rated at p, every F_i ⊆ K and E[D] ⊆ E(K), there are offsets o : VPlace(K, p) → ({0, …, d − 1} → Γ) with Often(K, 1 − P^(−100), e ↦ success of o(mk(e|_K)) at e), and Often(K, X^(−40), flash of (j, ℓ)) for every job j and every ℓ.

Route (T1).
- (c) By (a), f ∧ g has frequency X^(−40) − P^(−100) ≥ 1/(2·X^40), as P^(−100) = X^(−10000); its set s of restrictions is ev, which gives the mass. For v ∈ ev, a pad e with e|_K = v has f(e) and g(e), and (b) with 1 − P^(−100) ≥ 1 − 1/X gives the set A of branches σ with f(e∘above(σ)); (e∘above(σ))|_K = v∘σ.
- (d) The centre of n·T is n·ctr_T (EllipticCurveTorsorPoints §4.14(e)), and red_e and mark are additive, which gives scaling and shifting. For a job j with edge ε, the stamp of each ordinary row follows from that of its ordinary request by scaling by c_k and shifting by t_k; that of the coarse vertical point follows from Σ_i ε_i·P_i − scale(j)·ctr_T = Σ_i ε_i·(P_i − 2^i·ctr_T), where P_i − 2^i·ctr_T has stamp o_i. The coarse horizontal point has the stamp of the flash, and the horizontal point of each row that of its ordinary request scaled by c_k.
- (e) Often passes from F_i to K ⊇ F_i (LocalDifferentsThroughEmbeddingsPartIII §2.8(a)). For each ordinary i and each place c ∈ VPlace(K, p), choose as o(c)_i an offset with which (scale(i)·T, P_i) has a stamp at some pad e with mk(e|_K) = c, if one exists. At another pad e′ with mk(e′|_K) = c, LocalDifferentsThroughEmbeddings §2.3(d) gives g fixing K with |e′(g(z))| = |e(z)| for every z ∈ ℂ; g fixes P_i for the scaled twist, as F_i ⊆ K, and fixes mark(x), as E[D] ⊆ E(K); so the stamp moves to e′ by EllipticCurveTorsorPoints §2.3(e), EllipticCurveTorsorPoints §3.6(b) and EllipticCurveTorsorPointsPartIII §3.11(e). Then (a) with d·P^(−200) = P^(−100) gives the frequency of success; the flashes are the job rates, moved from F_j to K.

Locators: OAI26lib Sp/Events.lean (both, every, branches, located only, for (a)–(b); event for (c)); Sp/Stamps.lean (Stamp.scale, Stamp.offset, Catalog.Success, Catalog.Flash, Success.ver, Success.hor, Rated.flash, Rated.success; the private Stamp.move and place_choice).

*Needs:* 1.3; 2.7; 3.12; 4.17, 4.18; LocalDifferentsThroughEmbeddingsPartIII 2.8 and LocalDifferentsThroughEmbeddingsPartIII 2.9; EllipticCurveTorsorPoints 2.3, EllipticCurveTorsorPoints 3.6 and EllipticCurveTorsorPoints 4.14; EllipticCurveTorsorPointsPartIII 3.11; LocalDifferentsThroughEmbeddings 2.3.

*Status:* (a), (b) cited; (c)–(e) T1.

**Checks.**

- *Frequencies.* X^(−40) − X^(−10000) ≥ X^(−40)/2 for every X ≥ 2, and 1 − P^(−100) ≥ 1 − 1/X.
- *Scaling by 0.* For n = 0 the conclusion is the stamp 0 of (0·T, 0): the centre of 0·T is 0 and red_e(0) = red_e(mark(0)). It holds and carries no information, which is one reason 2.5 excludes the scale 0.

### Examples

The trivial twist with hor = ver = P ∈ E(K) is a term whose branch points are P − σ⁻¹(P). The heights of the ordinary and coarse terms of a job are at most 4/D and X^22.

### Dependencies

4.16 needs 1.1, 3.9, 3.14, 3.15, EllipticCurveTorsorPoints 3.6, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.4, LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2, LocalDifferentsThroughEmbeddingsPartII 1.3, LocalDifferentsThroughEmbeddingsPartIII 2.9 and LocalDifferentsThroughEmbeddingsPartIII 3.11. 4.17 needs 1.1, 1.2, 3.12, 3.15, 4.16, EllipticCurveTorsorPoints 2.3, EllipticCurveTorsorPoints 3.6, EllipticCurveEnvironmentsPartII 4.14 and LocalDifferentsThroughEmbeddingsPartIII 2.9. 4.18 needs 2.5, 2.6, 2.7, 3.12, 3.15, 4.16, 4.17, EllipticCurveTorsorPoints 2.4, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.7, EllipticCurveTorsorPoints 3.13, EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPointsPartIV 5.21 and LocalDifferentsThroughEmbeddingsPartIII 2.8. 4.19 needs 1.3, 2.7, 3.12, 4.17, 4.18, LocalDifferentsThroughEmbeddingsPartIII 2.8, LocalDifferentsThroughEmbeddingsPartIII 2.9, EllipticCurveTorsorPoints 2.3, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPointsPartIII 3.11 and LocalDifferentsThroughEmbeddings 2.3.

## Layer 5: the reduction to seeds

This layer realises seed outputs from a centered arena, a rated catalog, a pole and ready fields, and deduces from the failure of seed outputs at large parameters that the periods of twists are bounded, hence the finiteness of Ш_loc(W/ℚ).

### 5.20 Realisation and the reduction to seeds

(a) (Realisation.) If 𝒜 is a centered arena over a number field K Galois over ℚ, C is a catalog rated at the prime of 𝒜, b is a pole for Z_C (4.18(c)) and every F_i of C is ready in 𝒜, then SeedOutput(E, u) holds.

(b) (Headline.) Assume (H1) Approx, the approximation property of EllipticCurveTorsorPoints §3.13(d), and (H2): for every metrized theta model E, SeedOutput(E, u) fails for all large u. Then (LE) of EllipticCurveTorsorPoints §4.16 holds: Ш_loc(W/ℚ) is finite for every Weierstrass curve W over ℚ with nonzero discriminant.

(c) (One curve.) Let E be a metrized theta model such that SeedOutput(E, u) fails for all large u. Then there is N such that for every m ≥ N no twist of E of period m is killed by m. Consequently E has finitely many classes of twists, and Ш_loc(W/ℚ) is finite for every Weierstrass curve W over ℚ with nonzero discriminant that has a frame on E (EllipticCurveTorsorPoints §4.15(a)).

(d) (Tau Ceti's Ш.) Assume (H2). Then (LE) holds, and Tau Ceti's `WeierstrassCurve.sha` of W over ℚ is finite for every Weierstrass curve W over ℚ with nonzero discriminant.

Route (T1).
- (a) 4.19(e) gives offsets o. Fix an edge ε, γ ∈ Γ, a type M and maps x, y, b; let j = (ε, γ). 2.7(b) gives β, and 4.17(a), applied to the terms of j (4.18(c)), the fields F_ρ of the d + 1 requests ρ the terms of j lie over (the ordinary requests 0, …, d − 1 and j itself), and 4.18(d), gives a switch 𝒮 with table (terms of j, β). For each ℓ apply 4.19(c) to 𝒮 with f = success of o and g = flash of (j, ℓ): at a pad e with f(e), g(e) and f(e∘above(σ)), the stamps of 4.19(d), of the vertical points at e∘above(σ) and of the horizontal points at e, satisfy the hypotheses of 4.17(c), with the identities of 2.7(b), so 𝒮 can shift there.
- (b) By EllipticCurveTorsorPoints §4.17(d), it suffices that for every E there is N such that for every m ≥ N no twist of E of period m is killed by m; this is the first assertion of (c), whose route uses (H1) only through 4.18(b) and uses (H2) for the curve E.
- (c) Fix S suitable for E (2.4). Apply 2.6(c) to the property "Supplied(E, S, u), Wide(E, S, u), and SeedOutput(E, u) fails", which holds for all large u by 4.18(b), 3.15(d) and the hypothesis: for all large m there are such a u and a prime p with timing(S, u, p, m). Suppose T is a twist of period m killed by m. 4.18(a) gives a catalog C rated at p with every F_i a source field for (E, S, u, p); 3.15(c), with the family (F_i) and Z = Z_C (finite and algebraic, 4.18(c)), gives K, a centered arena with prime p, a pole for Z_C and every F_i ready; then (a) gives SeedOutput(E, u), a contradiction. For the consequences: every twist T of E has period at least 1 (EllipticCurveTorsorPoints §4.14(b)); if period(T) = m ≥ N, EllipticCurveTorsorPoints §4.14(d) gives a twist with the class of T killed by m, of period m, which is excluded; so every period divides N!, every class x of a twist has N!·x = 0, and EllipticCurveTorsorPoints §4.17(c) with m = N! gives finitely many classes. Finally EllipticCurveTorsorPoints §4.16(d) maps Ш_loc(W/ℚ) injectively into the classes of twists of E for W with a frame on E.
- (d) (H1) holds by EllipticCurveTorsorPointsPartIV §5.21, so (b) gives (LE); EllipticCurveTorsorPoints §4.16(g) then gives the finiteness of `WeierstrassCurve.sha`.

Compare: TateShafarevichFiniteness §3.1(b) states the finiteness of `WeierstrassCurve.sha` over every number field K given the period bound of its §2.1(iii); (d) is the case K = ℚ given (H2) instead.

*The hypothesis (H2).* (H2) is a hypothesis of (b) and (d), and its form for one curve is that of (c); no statement here proves it. In the collection it is the theorem Assembly.impossible (SF/Assembly/Top.lean), which takes seven class arguments: the tape class, the flag class, the initial-model class, the operations class with its price class, the tensorization class, the edge-collision class and the access class (SF/Tape/Theory.lean, SF/Flags/Basic.lean, SF/Initial/Theory.lean, SF/Ops/Theory.lean, SF/Tensor/Interface.lean, SF/Edge/Interface.lean, SF/Assembly/Access.lean). Three of them are, in words:
- the flag class (SF/Flags/Basic.lean, FlagTheory) extends three classes of the collection's HeckeWeil folder (the cut calculus, the displacement laws and the joint scores, files CutLaw.lean, CallLaw.lean and Scores.lean of lean/OAI/NumberTheory/HeckeWeil/AR), each for every object of one universe, and asks that every rank lattice have a presentation by flags: a type with a cone structure, a cut map to the lattice from that type times ℝ and an index map back that reads the cuts; its instance (SF/Flags/Canonical.lean) takes no class argument;
- the initial-model class (SF/Initial/Theory.lean, InitialTheory), stated under the tape and flag classes, asks for a constant C ≥ 1 such that every script with an invitation and room has a model offering every slot whose fee satisfies the opening estimates for C; its instance (SF/Initial/Launch.lean) has six class arguments, two of them the tape and flag classes, and is obtained from the existence of plans, the second conjunct of the closing statement of ExistenceOfInitialSquares, its section 6.23;
- the edge-collision class (SF/Edge/Interface.lean, EdgeCollision), stated under the flag class, asks that for every tensor model, every family of offsets and every pair of registers carrying a marker and a coefficient, some edge have a digit of absolute value at most 1/P⁴, the digit being the pairing of the model's image of the tag readings against the full reading of the pair minus that against its reading without the extra digit, and that the digit not depend on the pair; the theorem of SF/Edge/Collision.lean proves it.

The tape, operations, tensorization and access classes are not described here; the theorems of SF/Tape/Proof.lean and SF/Ops/Proof.lean and the instances of SF/Tensor/Theorem.lean and SF/Assembly/Win.lean provide them, the operations theorem and the access instance under further classes. The collection's final theorem main (ShaFiniteness.lean) applies the reduction of (b) to the approximation theorem and to Assembly.impossible with all seven classes in place. Through the initial-model class, the only route to (H2) known here passes through the statement on zeros of zeta functions of PressureLawsAndTaggedPackets §5.4, used in its §5.8.

Locators: OAI26lib Sp/Main.lean (the private realize, and reduceToSeed); SF/Statement.lean (Sha, MainStatement), SF/Assembly/Top.lean (Assembly.impossible) and ShaFiniteness.lean beside the folder SF (main), located only.

*Needs:* 1.3; 2.4, 2.6, 2.7; 3.15; 4.17, 4.18, 4.19; EllipticCurveTorsorPoints 3.13, EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPoints 4.15, EllipticCurveTorsorPoints 4.16 and EllipticCurveTorsorPoints 4.17; EllipticCurveTorsorPointsPartIV 5.21; Tau Ceti `WeierstrassCurve.sha`.

*Status:* (a) T1. (b) T1 given (H1), (H2) and the instance of the class of place data; (H1) is the theorem of EllipticCurveTorsorPointsPartIV §5.21, and LocalDifferentsThroughEmbeddings §3.8(g) proves the instance. (c) T1 given the instance of the class of place data. (d) T1 given (H2) and the instance of the class of place data.

**Checks.**

- *The divisibility step of (c).* If every twist of E has period at most N − 1, every period divides N!, so N!·x = 0 for every class x of a twist; for N = 4 a class of period 3 has 24·x = 0, and the classes of order dividing 24 are finitely many by EllipticCurveTorsorPoints §4.17(c).
- *(b) from (c).* Every W with nonzero discriminant has a frame on some metrized theta model E (EllipticCurveTorsorPoints §4.15(b)), and (c) for that E gives the finiteness of Ш_loc(W/ℚ); so (b) is the conjunction of (c) over all E, with (H1) in place of EllipticCurveTorsorPointsPartIV §5.21.
- *The hypothesis does not contain the conclusion.* (H2) concerns arenas and switches over number fields, not classes of cocycles: the route reaches twists only through timing (2.6) and the catalog (4.18).

### Examples

For a metrized theta model E of y² = x³ − x and S = {2, 3, 5}, (c) turns the failure of SeedOutput(E, u) at large u into the finiteness of Ш_loc(W/ℚ) for W: y² = x³ − x.

### Dependencies

5.20 needs 1.3, 2.4, 2.6, 2.7, 3.15, 4.17, 4.18, 4.19, EllipticCurveTorsorPoints 3.13, EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPoints 4.15, EllipticCurveTorsorPoints 4.16, EllipticCurveTorsorPoints 4.17, EllipticCurveTorsorPointsPartIV 5.21 and Tau Ceti's `WeierstrassCurve.sha`.

## Relation to the manuscript

The manuscript states the step of this part in §2.9 (OAI26TSF, p. 37): Lemma 2.18 (p. 37), Definitions 2.19–2.23 (pp. 38–40) and Proposition 2.24 (p. 40), for a geometrically simple abelian variety X over a number field F with a principal polarisation (§2, p. 16). The differences, the collection's Lean first:

1. The pole is a torsion point of order l^(n₀)·l′^(n₀) from two fresh primes (3.12–3.13); the manuscript uses a root of unity of order a power of l₁l₂ and the hyperplane with coefficients its powers (Lemma 2.18; Definition 2.23).
2. The curve is E over ℚ on the torus and F = ℚ, so every branch is active; in the manuscript the active branches have proportion 1/[F : ℚ] (Definition 2.19).
3. The markers x, y, b are arbitrary maps on an arbitrary type (1.3(c)); Definition 2.21 draws them uniformly at random.
4. The terms are those of a padded binary encoding with cap = X^200000 rows (2.7), with arguments on every branch; the table of Definition 2.21 has O(m₀·log W + log|Γ|) ≤ P^(A∗) terms and arguments zero off the active branches.
5. The frequencies (4.19(c)) are events of mass at least 1/(2·X^40) with a branch fraction at least 1 − 1/X; Proposition 2.24(1) has f − O(P^(−100)) and [F : ℚ]^(−1)·(1 − O(P^(−100))).
6. The heights (4.18(d)) are at most X^(−50B) = P^(−B/2) for ordinary arguments, the form of Proposition 2.24(2) with B = 2·10^8 where the manuscript chooses B large (p. 38), and at most X^22 for the coarse argument, against O(1 + P^(0.6 − 0.4/g)).
7. The unit is a root of X^n − wX − 1 with |g(θ)| ≤ exp(1) that opens the field (3.8–3.9); Proposition 2.24(3) asks that the conjugates of θ generate the local integers over their maximal unramified subring, which the closing comparison of LocalDifferentsThroughEmbeddingsPartIII relates to opening.
8. The ramification over the exceptional set is at most L² = (log P)² (1.1(b)), and lightness is at most P^2000 (1.1(c)); the manuscript's (2.4) (p. 40) bounds the first sum by O(log P) and the weighted sum by P^(A∗).
9. Avoidance is asked at p and at the hot primes for all multiples by powers of 2 (1.1(c)); the manuscript asks the pole section not to vanish at the multiples by D and by d_F, on reduction above S, above p and above every prime ramified in K.
10. The requests are 2^i (i < d) and Σ_i ε_i·2^i (2.5) with P^101 ≤ log m ≤ P^103 (2.6); the manuscript represents 2^(i−1) times the class and the combinations Σ_i ε_i·2^(i−1), with D ≤ P^B, m₀ = ⌊P^100⌋ and W about P^30001 (p. 38), against D = X^(2·10^10), d = P^100 and W = X^6000100 here.
11. The arena adds to the field a square root of −1, a point of order 15, the inclusion E[D] ⊆ E(K) and the action on Γ with its inertia law.
12. The headline (5.20(b)) is stated given (H2); the manuscript concludes its argument in §30, "Proof of finiteness and applications" (p. 599).

## Downstream consumers

This is the last part of the family EllipticCurveTorsorPoints. Its headline 5.20 is the statement into which the family's two theorems, the reduction to unbounded periods (EllipticCurveTorsorPoints §4.17(d)) and the approximation property (EllipticCurveTorsorPointsPartIV §5.21), are composed. A roadmap stating the collection's proof of (H2) would apply 1.1–1.3 for SeedOutput and 5.20(c) for its form for one curve.

## Scope and ownership

This roadmap owns the scales of terms, arenas, switches, realisation, prepared offsets and SeedOutput (1.1, 1.2, 1.3(b)–(d)); the starter field, suitable sets, timing and encodings (2.4, 2.6, 2.7); fresh primes, the reduction subgroup at a pad with avoidance, the torsion pole, the action on Γ and the stage Wide (3.11–3.13, 3.14(b), 3.15); terms, tables, stamps, the catalog and the events at the working prime (4.16–4.18, 4.19(c)–(e)); and the reduction to seeds (5.20).

Stated by other roadmaps and cited:
- the places above a prime and their weights (1.3(a)), lifts from inertia (3.14(a)), the unit trinomial and the simultaneous uniformiser (3.8), unramified enlargements and opening units (3.9), the batch and its budget (3.10), and the fractions of embeddings with their intersections and branches (4.19(a)–(b)): LocalDifferentsThroughEmbeddingsPartIII §§2.8, 2.9 and 3.10–3.12;
- jobs, requests and the bounds on their scales (2.5): AbelianTorsorPointsPartVI §3.7; the base parameter, horizontal sums, edges and tags: AbelianTorsorPointsPartV §1.1;
- the parameter u, heights, twists with their centres, fields of definition, division fields with their degree, inertia and ramification, Input, Fine and the approximation property, classes and periods, frames, Ш_loc(W/ℚ), (LE), its comparison with Tau Ceti's Ш, and the finiteness of classes of bounded period with the reduction to unbounded periods: EllipticCurveTorsorPoints; transport between pads with one absolute value: EllipticCurveTorsorPointsPartIII §3.11(e); the theorem that the approximation property holds: EllipticCurveTorsorPointsPartIV §5.21;
- fields inside ℂ, pads, local differents, inertia and the class of place data: LocalDifferentsThroughEmbeddings; the laws of local differents and inertia orbits: LocalDifferentsThroughEmbeddingsPartII;
- theta models, grids, worlds, good primes, ρ and δ: EllipticCurveEnvironments with its Parts II and III;
- Unram, diffLog, R_K and the embeddings of a number field: PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII, Conventions.

Not treated here: the collection's proof of (H2) and its seven classes (5.20, the paragraph on (H2)); abelian varieties of higher dimension, whose arenas, catalog and stage AbelianTorsorPointsPartVI states for the collection's ambient abelian varieties; the manuscript's §2.9 in its own form (Relation to the manuscript, above).

## Exact supplier contracts

### From Mathlib

`Nat.exists_prime_lt_and_le_two_mul_eventually` (Bertrand's postulate for n ≥ 512, NumberTheory/Bertrand.lean), `Nat.forall_exists_prime_gt_and_modEq` (Dirichlet's theorem in the form: for q ≠ 0 and a prime to q there are primes p > n with p ≡ a modulo q, NumberTheory/LSeries/PrimesInAP.lean), `Matrix.card_GL_field` (the order of GL_n over a finite field, LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean), `addOrderOf` (0 at elements of infinite order), `AddSubgroup`, `QuotientAddGroup.mk'`, `IsGalois` (with its instance for the compositum of two Galois intermediate fields), `NumberField`, `Polynomial`, `ZMod`, `Nat.Primes`, `Nat.floor`, `Filter.atTop`, `Real.log`.

### From Tau Ceti

`WeierstrassCurve.sha` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), through EllipticCurveTorsorPoints §4.16(g), in 5.20(d). `WeierstrassCurve.Affine.Point.reduction` (AlgebraicGeometry/EllipticCurve/Affine/Point/Reduction.lean), for the comparison of 3.12 only.

### From TauCetiRoadmap.EllipticCurveTorsorPoints

§1.1 (the parameter u and its scales, with their limits along large u); §2.2 (E(K), algebraic points); §2.3(e) (transport of ρ along automorphisms of ℂ, and its dependence on restrictions); §2.4 (the canonical height: cofiniteness of good primes, quadraticity, invariance under AutC and torsion); §3.6 (twists, the twisted action, centres and their transport, T(K)); §3.7 (finite orbits of algebraic points under the twisted action); §3.9 (division fields: ℚ(E[m]) ⊆ K iff E[m] ⊆ E(K), Galois, degree dividing #GL₂(ℤ/m)); §3.10(c) (ℚ(E[m]) is unramified at good p ∤ m); §3.11(b) (diffLog(ℚ(E[m^k]), p) ≤ log p − log‖[ℚ(E[m]) : ℚ]‖_p for p ∤ m); §3.13 (Input, Fine and Approx); §4.14 (classes and periods, hardness from the period, killing by m in a class, scaling with period(T) ≤ |n|·period(n·T)); §4.15 (frames and their existence); §4.16(d) and (LE), and §4.16(g) (Tau Ceti's Ш is finite under (LE)); §4.17(c)–(d) (finitely many classes killed by m; the reduction to unbounded periods).

### From TauCetiRoadmap.EllipticCurveTorsorPointsPartIII

§3.11(e): transport of ρ under an isometry between pads with one absolute value.

### From TauCetiRoadmap.EllipticCurveTorsorPointsPartIV

§5.21: the approximation property of EllipticCurveTorsorPoints §3.13(d) holds.

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

§§1.1–1.2 (Amb, AutC, fixing, restrictions of AutC and of pads onto the embeddings of a number field, hull); §2.3 (pads, padQ, the isometry by an element fixing K between pads with one absolute value on K, (d)); §2.4 (localDiff, ur, inertia, and inertia fixing padQ); §3.8 (inertial elements; (c): diffLog ≥ 0, cofiniteness of Unram, R_K = Σ diffLog over a set outside which Unram holds; (g): the class of place data holds).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartII

§1.1 (the laws of local differents, law 10 among them, and the consequences (c): Unram iff inertia fixes, Unram passes to subfields and composita, localDiff ≤ log p + log[K : ℚ]); §1.2 ((b) localDiff ≥ (log p)/2 when the inertia orbit has two elements; (f) averages and diffLog of a compositum; (i) loc(K, e) and its representatives; rad); §1.3 (the class of laws holds).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartIII

§2.8 (Often, its monotonicity (a) and intersections (c)); §2.9 (VPlace with mk and weights (a), covering and above (b), lifts from inertia (c), branches (d)); §3.10 (the unit trinomial and the simultaneous uniformiser); §3.11 (calm extensions with (a), the unit (b), integral interpolation through an opening unit (c)); §3.12 (the batch with (a) and (b)).

### From TauCetiRoadmap.AbelianTorsorPointsPartV

§1.1(a)–(b): the base parameter with its constants and filter; horizontal sums, edges and tags for any finite abelian group.

### From TauCetiRoadmap.AbelianTorsorPointsPartVI

§3.7: jobs, requests and scales for any d and finite Γ, with scale ≠ 0 and |scale| < 2^d.

### From TauCetiRoadmap.EllipticCurveEnvironments

§1.1(b)–(c) (grids G_n ≅ (ℤ/n)², points of order n); §4.11(b)–(d) (good primes; metrized theta models with δ_w; δ_w(0) = 0).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

§2.7(a)–(b) (the disc function ρ_w at a place over a prime: ρ(0) = 0, evenness, the ultrametric law, ρ < 1 iff |x| > 1, 0 ≤ ρ ≤ 1); §4.14(c) (δ = ρ at good primes).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII

§1.1(e): if |n|_w = 1, ρ_w(P) = 1 for every nonzero P ∈ G_n.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII

The Conventions of both (R_K, Arch K and the ring maps K → ℂ_p; Unram and diffLog), and PressureLawsAndTaggedPacketsPartIII §3.6 behind them. PressureLawsAndTaggedPackets §§5.4 and 5.8 are named in the paragraph on (H2) only.

## References

- OAI26TSF: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed. §2 (p. 16), §2.9 with Lemma 2.18 (p. 37), Definitions 2.19–2.23 (pp. 38–40), Proposition 2.24 (p. 40), §30 (p. 599); the closing comparison only.
- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of the repository openai/math, commit 25d68c0; files of lean/OAI/NumberTheory/ShaFiniteness named at each section.
