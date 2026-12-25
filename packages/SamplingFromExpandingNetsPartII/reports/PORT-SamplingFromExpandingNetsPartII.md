# PORT-SamplingFromExpandingNetsPartII: port report

Branch `roadmap/sampling-from-expanding-nets-part-ii`, head commit
`f33b41bd14f8805aa323dd0820e7bfc80d0f4205`. It is one commit on main `dde383d`, with the message
`SamplingFromExpandingNetsPartII: roadmap (README, Suggested.lean, metadata)`. It adds
`TauCetiRoadmap/SamplingFromExpandingNetsPartII/{README.md,Suggested.lean,metadata.toml}` and
changes nothing outside that folder. There is no supplier addition: `additions.json` is
`{"additions": []}`.

## Build

`lake build TauCetiRoadmap.SamplingFromExpandingNetsPartII.Suggested`:

```
Build completed successfully (4504 jobs).
```

Warnings: 0. Errors: 0. The file declares nothing, so there is no `sorry` warning either.

## Gate

```
gate SamplingFromExpandingNetsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`check_fingerprint_changes.py --base origin/main`: 0 sections of 0 roadmaps change fingerprint. That
is expected for a new folder.

## Draft pull request body

The results this roadmap ultimately serves are arithmetic, and each is stated given named inputs.
For elliptic curves over ℚ, every zero of the completed L-function lies on Re s = 1
(ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at s = 1
(RankAndOrderOfVanishing). Abelian varieties over number fields have finite Tate–Shafarevich groups
(TateShafarevichFiniteness). All three are reached through the veto of ObstructionToMixingPartIII,
whose one hypothesis is the sampling property of SamplingFromExpandingNets, and this second part
proves that property.

It works in a length category at a scale (HyperfiniteLengthCategories and its Parts II, III, IV and
VI) and builds the collection's sampling theorem for linear maps assembled from labelled records.
Suppose an object V carries one expanding permutation net with a short seed on its flags. Then one
testable menu of matrices of phase-shifted maps serves every rig with a laser whose k-fold input
embeds in V: some seed gives a matrix whose kernel has dimension at most res(q^a)·h + b·dim X + ε.

The route has four layers:
- painted flags, returns along opposite pairs, fills, tolls and the twist inequality (Layer 1);
- the one-row theorem, through rays, phase twists, gates that keep a walk vertex and a gossip
  transfer (Layer 2);
- many rows, through tremolos, a heat inequality, marches along lazy walks and a decrement chain
  (Layer 3);
- the induction on rows and the cash-in of the cue (Layer 4).

Every statement restates a declaration with a closed term in the collection's Lean development
(openai/math, lean/OAI/NumberTheory/EllipticRank/SAM, commit 25d68c0). `Suggested.lean` declares
nothing, because none of the framework's carriers (internal types, scales, residue fields at a
scale, length categories, flags) exists in the pinned Mathlib or Tau Ceti. Its docstring names each
headline and what it lacks.

## Roadmaps this one depends on that are still pull requests

None. Its six suppliers are SamplingFromExpandingNets, HyperfiniteLengthCategories,
HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII,
HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI. They come earlier in the
merge order (lines 526–532 and 618, with this roadmap at line 629) but are neither on main nor in
an open pull request. On the board they exist as accepted designs only (`packages/<Name>/design/`),
and I checked every citation against those designs (below). They must reach at least an open pull
request before this one can merge.

Several roadmaps in open pull requests are named here but are not dependencies:
- MetricPoincareInequalities and ContinuousRankLatticesAndFiltrationsPartII are named in
  Comparison paragraphs and in "Compared, not used".
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are named in the Summary as end goals.

None of them is on a *Needs:* line.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfied the Lean form: one module docstring, an
empty namespace and no declaration, because no headline is statable at the pins. I kept it
byte-for-byte. I tried removing its only import (`Mathlib.Analysis.Real.Hyperreal`, which the file
does not need), but the gate refuses a file with no import line (`no-imports: line 1: no import
line`), so I restored it.

The `#check @name` comparison has nothing to act on, since there is no declaration. I confirmed
the statability claim at the pin: the pinned Tau Ceti's only "hyperfinite" hit is
`TauCeti/RingTheory/TraceFunctional/CommutingSquare.lean`, the operator-algebra homonym. Neither
pinned library has a length category, internal type, scale, clock or expanding net.

## Supplier replacements and duplication removals

None. I swept main, the open roadmap heads (`roadmaps grep`) and the board packages by object:

| Searched for | Result |
|---|---|
| "twist inequality", "decrement chain", "tremolo", "one-row theorem", "fill of a map", "heat inequality", "seed ray", "hinge move", "marches along" | No match outside this roadmap |
| "painted flag" | One unrelated use, in TwistedBundlesAndHermitianPencilsPartIII (Hermitian geometry) |
| "opposite pair" | Homonyms: CAT(0) cones (ContinuousRankLatticesAndFiltrationsPartII §4.5, already compared in 1.2), Gaussian geometries (EntropyProfilesAndGaussianModelsPartII §5.3), many unrelated uses on main |
| "length categor" | "Finite length categories" of abelian categories, a homonym |
| "expanding net" | Only MetricPoincareInequalities, which names this roadmap as a consumer |
| "the sampling theorem" | Only the supplier designs, which leave the theorem to this part (SamplingFromExpandingNets, Downstream consumers and Scope) |

Nothing is stated in the pinned Mathlib or Tau Ceti. The Mathlib declarations the README uses all
exist at the pin, and `finProdFinEquiv` gives the row order the Conventions state:

| Declaration | File | Note |
|---|---|---|
| `finProdFinEquiv` | `Mathlib/Logic/Equiv/Fin/Basic.lean:330` | `(i, j) ↦ j + n·i`, so (j, t) ↦ t + m·j |
| `Equiv.addLeft`, `Equiv.addRight` | `Mathlib/Algebra/Group/Units/Equiv.lean:102, 125` | Additive forms of `Equiv.mulLeft`, `Equiv.mulRight` via `to_additive` |
| `Fintype.equivFin` | `Mathlib/Data/Fintype/EquivFin.lean:79` | |

## The accepted review's remarks: what I applied

These are the non-blocking remarks of REV-PKG on 78b75b0.

| Remark | What I did |
|---|---|
| C01 ([m] G-small left implicit) | Applied where it was still missing: 3.14(c) and 3.14(d) now say "a choir Γ of m rows with [m] G-small", and 3.16 opens "In this section [m] is G-small and q is …". 3.15 and 4.19(a) already stated it. |
| C02 | The 3.15 Check "One row, one step" now reads "For m = 1 and 0 ≤ p ≤ 1". |
| C03 | The 3.13 Check "(c) at the edge" now says "at most of the order of the square root of m". |
| C04 | I kept the zero-ray Check, relabelled "The zero ray, a degenerate case", and added that every candidate definition passes it. I added the Check "A ray with constant meters", described below. |
| N02 | In the route of 3.14(d), "k = S" became "(κ = S and κ = −S)", so k keeps its meaning (the number of columns). |
| N01 (section signs on *Needs:* lines) | Not applied, as the review itself prescribed ("add the signs when the six suppliers have folders the checks can open"). See below. |

The new Check in 2.9 works as follows. Take the ray with w₁ = 2n and w₂ = n, where 2n ≤ M² and
2n ≤ B·M.
- It has Pose(c, P, B): the law holds with difference 0.
- Its warm and cold flags are const_(2n·unit) and const_(−2n·unit), so spin_w is the identity.
- The phase law gives eval(reverb(a, w, z)) = v(z·n)∘eval(a), so (b) holds with equality.
- The identity pins w₂ in the definition. With w₁ in its place, take n = 1 and z = N/4: the two
  beat values are v(N/4) and v(N/2) = −id. If v(N/4) = −id, then v(N/2) = v(N/4)² = id, which is
  impossible on Z ≠ 0 since ker(id + id) = ⊥.

I tested N01 directly. With the signs written (`SamplingFromExpandingNets §1.3; … §§4.12 and
4.13`), the gate failed with `section-needs=149`, every line reading `UNRESOLVED: … no roadmap has
that name`. The section check of `.github/scripts/gen_umbrella.py` reads an id after `Name §` as
that roadmap's in any case, while it reads a bare id after a name it does not know as a source's
(`net_attributed`). So for now the unsigned form passes and the sign form is refused. Once the
suppliers exist on main or at an open head, the signs can be added: the review found that the
section check handles both forms the same way for an existing roadmap.

## Unresolved

- **Supplier edges are invisible to the checks.** Because the six suppliers have no folder, the
  dependency check and the section check see none of their edges. Every one of the 139 supplier
  ids on the *Needs:* lines and in the Dependencies paragraphs I checked by hand against the
  accepted designs (below). `roadmaps resolve` lists six leads, all of them ids of these designs
  in the Conventions (lines 20–21), not defects.
- **Section signs.** Add them to the *Needs:* lines and the Dependencies paragraphs once the
  suppliers have folders, and drop the Conventions sentence that describes the unsigned form.
- **Length of the overview.** The opening overview runs to 616 words, above the "about 500" the
  house shape suggests for a long roadmap. I kept it as the accepted package has it. It states
  three headlines with all their hypotheses, and trimming would drop a hypothesis or an object
  definition.
- **The topic.** `metadata.toml` keeps `topic = "math.NT"` with `core = true`. The roadmap builds
  linear algebra in length categories with expanding nets, which is core under any of math.NT,
  math.CO and math.PR. A reviewer may prefer math.CO; the key is right either way.

## Dependency check

```
depcheck: 138 roadmaps, 683 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations, checked against the accepted designs

Each supplier is checked in `packages/<Name>/design/README.md`. A script listed every
`Name §k.n(x)` citation of the README and confirmed that the section heading and the clause letter
exist in the design: there are no missing sections or clauses. I then read the cited clauses
themselves:

| supplier | sections read | what they state that is used | result |
|---|---|---|---|
| SamplingFromExpandingNets | §1.1, §1.2(a)–(c), §1.3(a)–(c), §1.4(a)–(b), §1.5(a)–(c), §1.6(a)–(c), §1.7(a), §2.8(a), (b), (d), §2.9, §2.10(b), §2.11(a)–(b), §2.12, §2.14(a)–(b), §2.15(a)–(d), §3.18(a), (b), (e), §4.19, §4.20(a), (c) | Clocks and growth facts; decks and refresh; slim and tiny types; beats, screens and readers; rigs (lock, plus, phase, momentum) and lasers (coverage, reads, loss); run_k for small [m]; menus and solving; nets, expansion with constant 100, Port with 2^50 ≤ h ≤ q and 2^40·s ≤ h; Sampling(c, V) with the menu chosen before k, X, Z, r, p, h, f, b; gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); the product inequality; d² ≤ dim V within [0, 1]; walk(p, x, s); res(a^L) ≺ 1 and d ≼_(1/res(a^L)) 1; embeddings; traces (≺_(res S) 1 for n = L) and casts; drivers, mild nets with 1,000,000 and the contraction, monotone costs, consensus with an ℓ ≼_d 1 Lipschitz score; sites and Supply from Port; Time = [N]; lanes T = N − M², conv, tuned(z), good data, the Fourier bound, the lost-lanes bound | yes |
| HyperfiniteLengthCategories | §§2.4, 2.5, 3.6(c), 4.10(c), 4.12(a) | Internal types, transfer, internal finiteness, legal maps on testable types being internal, packing | yes |
| HyperfiniteLengthCategoriesPartII | §1.1, §1.2(b), (d), §2.6(b), §2.7(d), §3.8(e), §4.10, §4.11(e), §4.12(b)–(d), §4.13(c)–(e) | Scales, moderate and tiny elements; res is 0 off the moderate elements; small types are testable; extrema attained; finite-support measures with Dirac and bind; the laws of residue integrals, including Cauchy–Schwarz; residue sums, reindexing, averages; telescoping | yes |
| HyperfiniteLengthCategoriesPartIII | §§1.2, 2.4, §3.9(c), §3.12(c), §4.15(c)–(d), §4.16(d), §4.17(d), §5.18(c) | Signatures, length categories; U ≤ V with dim V ≤ dim U gives U = V; rank–nullity on every subobject; Πf and ΠU; ΠU = ⋁ single_i(U_i); dim Π = Σ dim; telescoping maps | yes |
| HyperfiniteLengthCategoriesPartIV | §1.2(c), §1.4(d), §2.5(e)–(f), §2.6(b), §2.7, §3.9(b), §3.10(a)–(c), §3.11(a), (c), (d) | The cut criterion of +; pulses and stairs; the levelwise comparison; lift of const; tr, over, leak; X + 0 = X; trace laws; supermodular lifts; moment, pair and their laws (superadditivity, scaling, shifting, slope); cone identities; the bound |pair| ≤ res(c)²·dim V for boxed flags; filtered maps and the subadditivity of leak | yes |
| HyperfiniteLengthCategoriesPartVI | §2.5, §2.6(a), (c), §2.7, §3.10(b), §4.11, §4.13(a), (b), (e) | The norm of a sum; d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W); the Lipschitz and Cauchy–Schwarz bounds of the pairing; hinge functionals (a homonym note); d² = pair + pair − 2pair; pi of a legal family over a G-small I with pair and d² additive; pseudometric, mid, CN and the midpoint pairing; menus of permutations (a homonym note) | yes |

One point is worth recording. HyperfiniteLengthCategoriesPartVI §4.11 asks that I be G-small, and
1.5 step 1 uses it for I = [T] with T = N − M². N is moderate at G (SamplingFromExpandingNets
§1.1(a)), so [T] is G-small.

Comparison and homonym citations, checked:

| Citation | Where checked | Result |
|---|---|---|
| MetricPoincareInequalities §§2.5(c), 2.6(b), 2.6(f), 2.7(d), 3.8(b)–(d) | Open head | 3.8(d) states Var(F) ≤ (96K + 16)·E(M; F) with weights 1/2, 1/4, 1/4. It says "In (d) with K = 100 the constant is 9,616", which agrees with 2.10. |
| ContinuousRankLatticesAndFiltrationsPartII §4.5 | Open head | "Opposite pairs and their cancellation sets" |
| CATZeroSpaces §1.1 | Main | "Midpoints with the CN inequality" |
| MatroidOptimization §§4.2, 4.4 | Main | The Lovász extension and Lovász's theorem. Layer 4 ends at §4.6; HyperfiniteLengthCategoriesPartIV's design plans §4.7, which the README names only by description. |
| SamplingAndDiscreteFourierAnalysis §6.3 | Main | Whittaker–Shannon |
| ApproximateNashEquilibria §3.1 | Main | "The sampling theorem" |
| SamplingFromExpandingNets's addition to SamplingAndDiscreteFourierAnalysis Layer 2 | SamplingFromExpandingNets design, line 1332 | "convolutions with operator coefficients" |

The headline roadmaps named in the Summary state what the Summary says:
- ZerosOfEllipticLFunctions (open head): its Summary is about the completed L-function of an
  elliptic curve over ℚ.
- RankAndOrderOfVanishing (open head): the rank part of Birch and Swinnerton-Dyer.
- TateShafarevichFiniteness (main): finiteness of Ш for abelian varieties over number fields.

The consumers ObstructionToMixing, ObstructionToMixingPartII, ObstructionToMixingPartIII,
InterpolationAtRetainedPlacesPartV, RestrictionToSynchronizedIntervalsPartVIII and
ExistenceOfInitialSquares exist only as filed targets on the board, and so does the homonym
ExtractionOfGaussianFlagsPartV. They are named as consumers or homonyms, never on a *Needs:* line.

## Adversarial mathematics pass

The routes are the accepted package's, and REV-PKG recomputed 20 rows. I recomputed the rows
below myself, including every Check that changed in the port.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(d) walls, both signs | x ≡ 0; x ≡ n, u = 1 | x ≡ 0: X = 0 and every wall is ∅, so both sides are 0. x ≡ n: pair(F, const_n) = res(n)·tr F and every wall is full, so the sum is res(n)·tr F. Negative side with x ≡ n: pair(F, const_(−n)) = −res(n)·tr F, and the sum is n·(moment(F, ⊥) − tr F) = −res(n)·tr F. | holds | none |
| 1.1(a) cover | I = ∅ | The hypothesis forces p = ∅, so s(p) = ⊥ ≤ U | holds | none |
| 1.2(b)–(d), plane witness | dim V = 2; lines u, v, w meeting pairwise in ⊥; F = 1_w | P = 1_u (cuts ⊤, u, ⊥). M = shift(1_v, −1). 1_w + 1_u: ⊤ on (0, 1] (w ⊔ u), ⊥ on (1, 2] (w ⊓ u), so it is const_1. ret = 1_v. width = −0 − (0 − 1) = 1. energy = 1 + 1 − 0 = 2. ‖M‖² = 0 − (1 − 2) = 1 = ‖P‖². (d): 1 ≤ √2·(1 + 1). | holds, (c) and (d) with equality | none |
| 1.2(b) ret const_a | Opposite (p, m) | (const_a + p) + m = shift(p, a) + m = shift(p + m, a) = const_a | holds | none |
| 1.2(e) | Y = 0 | (0 + m) + p = 0, and pair(X, 0) = 0 = pair(ret X, 0) | holds | none |
| 1.3(b) constants | ‖1_U‖² = dim U | ‖1_U‖ ≤ ‖1_U‖² + 1/4 ≤ dim V + 1, so one moment difference costs d·(1 + dim V) and the fill (two of them) costs d·(2 + 2·dim V) | holds | none |
| 1.4(d) price of a toll | Plane witness, F = 1_w, x(a) = 2, x(b) = 0, n = 2, k = 1, u = 1, y the identity (the hypothesis is vacuous as \|2 − 0\| > 1) | toll = 1 − 0 − 0 = 1. pair(F, P) = moment(1_w, u)·2 = 0. pair(F, M) = 2·(moment(1_w, v) − 1) = −2. width = 2 ≥ 1. The route's sum of crossings over t = 1, 2, 3 is 1 + 1 + 0 = 2. | holds | none |
| 1.4(c) constant y | y ≡ i₀ on p | toll = mass(p) − mass(p) − Σ mass(∅) = 0 | holds | none |
| 1.5 twist inequality | One tap with delay δ ≠ 0, F = 1_U, zero pairs | tuned(z) = v(z·δ)∘f with v(z·δ) invertible, so dim tuned(z)(U) = dim f(U) and both sides are dim f(U) | holds | none |
| 2.6(d) seed ray | P = 2 | Readings ≤ 4M·6 = 24M ≤ 40M. Law: 4M·\|x − z − y\| ≤ 4, plus 2 for the floors, gives 6 ≤ 40. Resolution: 4M(x − y) < M + 1, so x − y < (M + 1)/(4M) ≤ 1/2 = 1/P. | holds | none |
| 2.8(c) fee cap | F within [0, 1], box B | fee ≤ 2‖F‖‖warm‖ ≤ 2·√(res P·res(B)²·res P) = 2·res(B)·res(P) | holds | none |
| 2.9(b), Check "constant meters" | w = (2n, n), n = 1; z = N/4 | Pose holds with difference 0. warm = const_(2·unit), cold = const_(−2·unit), spin = shift(shift(F, a), −a) = F. eval(reverb) = v(z)∘eval(a) by the phase law. With w₁ in its place, the phase is v(N/2) = −id against v(N/4); v(N/4) = −id would give v(N/2) = id, so 2·id = 0, contradicting ker(id + id) = ⊥. | holds, and separates w₂ from w₁ | Check added (review C04) |
| 2.9(c) effort | F within [0, 1] | work = d(F, spin F)² ≤ dim X by SamplingFromExpandingNets §2.8(d), with spin keeping "within [0, 1]" (1.2(b)) | holds | none |
| 2.10(a) constant | K = 100 | 200(6V₁ + 4D) + 2V₁ = 1202V₁ + 800D ≤ 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 2404·4·edge = 9616·edge. This matches MetricPoincareInequalities §3.8(d), (12K + 2)(2a + 2b) + 8K·D. | holds | none |
| 2.10(c) bisection | L = 2 with b = (1, 0) and b = (0, 1); L = 1 | (1, 0): target 2, pivots 1 < 2 and 2 ≮ 2. (0, 1): target 1, pivot(0) = 1 ≮ 1 and pivot(1) = 0 < 1. L = 1: pivot 0 and target b₀. | holds | none |
| 2.11 factor | ρ = 1 − 1/2,000,000 | 8K·res(ρ^L)·4 = 32·res(ρ^L)·K. ρ^(2·10⁶) ≤ e^(−1) ≈ 0.368 < 1/2. q < (2/ρ^L)^(2·10⁶) = (64/factor)^(2·10⁶) ≤ (1/factor)^(4·10⁶) since 64·factor ≤ 1. variance ≤ 4·avg d(o, F_z)². | holds | none |
| 2.12(c) | U = ⊥; p = 0 | 0 ≤ h + ε; −avg dim ≤ 0 | holds | none |
| 3.13(b) | n = 1, i = 1, p = 1/2; the step identity at y = 0, p = 1/2 | E j² = 1/2 ≤ 1/4 + 1. (1/2)(1/4) + (1/2)(1/4) = 1/4 = 0 + p(1 − p). The induction by the first step from i = 0 gives max(max(i − 1, 0) − pn, 0) = max(x − 1, 0). | holds | none |
| 3.13 Check "(c) at the edge" | p = 1, k = m | The chain reaches 0 surely, so E res j = 0 ≤ √(res m). The quantity is an upper bound, not an order. | the old wording read two-sided | reworded (review C03) |
| 3.13(c), Check "Why [m] G-small" | m not G-moderate, p = 1/m, k = 1, b = 0 | res(m) = 0 = b². P(no decrement) = (1 − 1/m)^m, whose residue is e^(−1) > 0 = b. | a negative control: the hypothesis is needed | none |
| 3.14(a) | k = 2; j = 0 | dim band(1, 2) = 2·dim X − dim X. dim band(0, k) = dim X^k. | holds | none |
| 3.14(c)–(d), 3.16, implicit [m] | m with [m] not G-small | run_k(Γ) : X^k → Z^m exists only for [m] small (SamplingFromExpandingNets §1.5(a)) | the statement was not defined without it | hypothesis made explicit (review C01) |
| 3.14(d) route, letter k | k columns against the parameter of 1.5 | Up is painted by S·note and down by −S·note, so the parameter of 1.5 is κ = ±S, not the number of columns | clash removed | reworded (review N02) |
| 3.15 Check "One row, one step" | p = 2, i = k = 1, U = ⊤; p ∈ [0, 1] | p = 2: left dim X, right 2·dim X. p ∈ [0, 1]: (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U) on both sides. | false without 0 ≤ p ≤ 1 | hypothesis added (review C02) |
| 3.16 | q = 0; (q, m) = (2, 3), index 4 | 0 ≤ₐ 0. `finProdFinEquiv` (1, 1) ↦ 1 + 3·1 = 4, which is row 1 of Λ₁. | holds | none |
| 3.17 | Row count | res(q)·res(m) = res(qm), with res multiplicative on moderate elements | holds | none |
| 4.18(b) | i = 0 | E dim(band(0, 0) ⊓ U) = 0 ≤ h + ε | holds | none |
| 4.19(a) cash | U = ⊤, i = k, p = 1, k = m | E dim band(j, k) = dim X^k − E res j·dim X ≥ dim X^k − b·dim X, so avg dim ker ≤ₐ h + b·dim X. With p = 1 the chain ends at 0 and the bound still forces b ≥ √(res m). | holds | none |
| 4.19(b) sampling | a = 0; k = 0; "not negligible" | a = 0: k ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b·dim X, and h ≥ 0 as \|D\|ₕ = 2^(e′) ≥ 1. k = 0: X⁰ = 0. For ε > 0, "not ε ≺_d 1" is "1 ≼_d ε". | holds | none |
| 4.19(b) against SamplingFromExpandingNets §1.5(c) and §1.7(a) | Clause by clause | The same quantifiers and the same order, with the menu chosen before k, X, Z, r, p, h, f, b. The bound is res(m)·h + b·dim X + ε at m = q^a. | agrees | none |
| Lean context | No declaration | Nothing to elaborate or compare | n/a | none |

## Filed text

The filed text is `packages/SamplingFromExpandingNetsPartII/filed.md`, board issue 41559. The
filed numbering §n is the README's section k.n with the same n (Conventions).

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, "Sources and statuses" | reworded; T1 carried for all 19 |
| Owned elsewhere; notation | Conventions ("The framework", "The clock", "Letters"); Exact supplier contracts | reworded; letters renamed as the Conventions list: δ (design) → e, d_i → δ_i, e (slack) → η, (q, s) → (p′, m′), M → Γ or ℳ, R → Λ, S, E_i, P_i → f, Φ_i, Ψ_i, c, d (nets) → α, γ, and the port's net p → π |
| Manuscript paragraph (i)–(vii), Counterparts | 4.19, Comparison | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; the addition to MatroidOptimization moved to the Comparison and to "Compared, not used" |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; the addition to SamplingAndDiscreteFourierAnalysis Layer 2 moved to the Comparison and to "Compared, not used" |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded (a Check was added; the statement is unchanged) |
| §10 | 2.10 | reworded; MPI §8, which is MetricPoincareInequalities §3.8 at its head, moved to the Comparison |
| §11 | 2.11 | reworded; MPI §§5–6, which are MetricPoincareInequalities §§2.5–2.6, moved to the Comparison |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded; "[m] G-small" made explicit in (c) and (d) (review C01), a hypothesis run_k needs in order to be defined |
| §15 | 3.15 | reworded ("[m] G-small" was already explicit in the package) |
| §16 | 3.16 | reworded; "[m] G-small" made explicit (review C01) |
| §17 | 3.17 | reworded; MPI §7, which is MetricPoincareInequalities §2.7, moved to the Comparison |
| §18 | 4.18 | reworded; (c) states "[m] and [qm] G-small" and "[q^a] G-small", as the package has it |
| §19 | 4.19 | reworded; (a) has "[m] G-small" explicit, as the package has it |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; Locator lines | reworded |

On the moved citations: the filed Classification lines of §§3, 5, 10, 11 and 17 say that the routes
do not use MetricPoincareInequalities or the two additions. Each is therefore carried as a
comparison by name and section, never on a *Needs:* line. This is the accepted package's choice,
which REV-PKG recorded as "carried, moved".

## Beyond the filed text

All of this was already in the accepted package, except the one item marked as new in the port:
- the Summary and "How to read the build";
- the Checks of every section, among them the plane witness, the walls with one step and the toll
  witness;
- the 2.9 Check "A ray with constant meters", which is new in the port;
- the Conventions with witnesses (the return adds p first; cuts with ≤; the chain stops at 0; the
  row order; the notes);
- the homonym notes (SamplingAndDiscreteFourierAnalysis §6.3, ApproximateNashEquilibria §3.1,
  ExtractionOfGaussianFlagsPartV, the gates, tickets, marks, menus and costs of the supplier);
- the comparisons with ContinuousRankLatticesAndFiltrationsPartII §4.5, CATZeroSpaces §1.1 and
  MatroidOptimization §§4.2 and 4.4 (the Lovász-extension argument for the overlap bound);
- the Downstream consumers list;
- the Mathlib declarations `finProdFinEquiv`, `Equiv.addLeft`, `Equiv.addRight` and
  `Fintype.equivFin`;
- the explicit "[m] G-small" hypotheses.

## Doubts about the filed text

- Filed §§14(c)–(d), 16 and 19(a) leave "[m] G-small" implicit. It is needed for run_k and Z^m to
  exist (SamplingFromExpandingNets §1.5(a)), and the formal library declares `Cue`, `Rig.tip`,
  `tally` and `Cue.cash` under it, according to REV-PKG. The roadmap states it; nothing else
  changes.
- On the status "proved in the collection's Lean development": I opened `SAM/Sampling.lean` at
  commit 25d68c0 of openai/math. It declares `theorem sampling (c : Clock G) (V : C.Obj) :
  Sampling c V`, together with the theorems `Cue.cash`, `Can.run`, `Can.step` and `Can.powers`.
  The words `sorry`, `admit` and `axiom` do not occur in that file. I did not reopen the other 37
  SAM files the Locator lines name; REV-PKG records that it read all 38 and found none of the three
  words in them. The status stays as filed.

## Untrusted text

Nothing in the package, the supplier designs, the open heads or the fetched file asked for an
action. There is nothing to quote.


Pull request: #9109 (roadmap/sampling-from-expanding-nets-part-ii at f33b41b)
