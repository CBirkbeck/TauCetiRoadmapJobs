<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7858274030 -->
Red team round 1 pass a (claude) of 07cb61c

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (verified from the files), which maintainers' decision 1 covers for what it carries: the definition, cocycle, finiteness, both separation theorems and existence (seen in its files). Two listed headline results, the line estimate 2.3 and convexity 7.3, and the every-alphabet and every-ring forms are stated as the roadmap's own; no refereed source found. Author names do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 1 source (a Lean development with no prose), none shared; largest share AAC26, all locators; contents compared with AAC26's two folders (the layers draw on both in an order of their own): independent.

**Research link:** The roadmap restates and extends the Arakelov-degree part (definition, defect calculus, separation, existence) of the Alpöge–Anonymous–Claude Lean proofs, project 11 on abc, Roth, the subspace theorem and class groups (2026, readable edition by Sutherland). Rests on the README's source lines and on thirteen source files read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline results 2.3 (lines) and 7.3 (convexity) and the every-alphabet generality are the roadmap's own, carried by neither covered development nor a refereed source. Apart from that flag, which a maintainer decides, the package is accepted: I recomputed every statement, route and Check of the 24 targets and found no false statement, no missing hypothesis and no unsupported supplier citation. There are five small corrections and one format note, none blocking.

No finding (P1 or P2) survived verification.

## C01 — Under three "From …" headings, the line "Sections this roadmap adds for it" uses bare numbers that mean this roadmap's sections, where every other number in the list means the supplier's

A reader of `## Exact supplier contracts` takes a bare number under `### From TauCetiRoadmap.ArithmeticGaussianGeometriesPartII` to be a section of that roadmap, and the list itself does so two bullets earlier ("1.1: systems over an A-algebra read over A" is the supplier's §1.1, base changes). The last bullet of the same list, "Sections this roadmap adds for it: 1.1–1.3" (line 948), means this roadmap's 1.1–1.3. The same happens with "3.3" under EntropyProfilesAndGaussianModels (line 978; that roadmap has its own §3.3, change of support) and "4.1" under ContinuousRankLatticesAndFiltrations (line 969; it has its own §4.1, bivariate survival functions). The supplier's sections of those numbers state nothing of what the bullets describe.

The smallest change is three words in each bullet: "this roadmap's 1.1–1.3", "this roadmap's 3.3", "this roadmap's 4.1". The paragraph "Placed here, with their natural home elsewhere" of the scope section already says the same thing unambiguously.

## C02 — `Alphabet.binary` is restated in `Suggested.lean` but no statement of the file uses it

The module docstring says that only the supplier definitions the statements use are restated. The binary alphabet (line 541) is used by none of them: 7.2 is stated on `Alphabet.mixed`, and no other declaration mentions `binary`. In the supplier's companion file it serves the theorem on binary seed models, which is not restated here. Delete the definition from `Suggested.lean`; the README needs no change.

## C03 — The first conjunct of the Lean statement of 7.3 is 7.1 again, and the other two do not use the hypothesis

`Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` (line 1198) concludes nonemptiness, convexity and closedness. Nonemptiness of the set of degrees is word for word the conclusion of `Alphabet.IsArithmeticGaussianGeometry.exists_isArakelovDegree` (line 1122), and the docstring itself says that convexity and closedness hold "for the predicate on any data", so the hypothesis `h` serves only the repeated conjunct. As an acceptance test the theorem therefore asks for nothing beyond 7.1 except an elementary remark about linear inequalities.

Either of two changes would make it say what is new: state convexity and closedness alone, without `h` (the README keeps the sentence "nonempty by 7.1"), or delete the declaration from `Suggested.lean` and keep 7.3 as a README target.

## C04 — The manifest says the separation theorem "for every abelian group" is the roadmap's own, but the source already proves it in that generality

The `version_note` of `sources.toml` says that the source works for the realisations of an arithmetic Gaussian geometry and that the statements for "every abelian group" are the roadmap's own; the Sources bullet of the Conventions (line 69) says of the source as a whole that it "works on the mixed alphabet and for the realisations of an arithmetic Gaussian geometry". For Layer 5 this is not so: the last theorem of LSD/AddSubmonoidMaximal.lean is stated for an arbitrary additive commutative group (AAC26, that file, lines 13 and 87–88), and the last theorem of LSD/GramEqDet.lean for an arbitrary group in which every finite subset generates a finite subgroup, acting on arbitrary sets (lines 157–163). The README's own source lines at 5.1 and 5.2 are accurate.

Drop "and every abelian group" from the note, and add "except the two separation theorems of Layer 5, which the source states in the generality given here" to the Sources bullet.

## C05 — Two results that six sections depend on are proved inside the Conventions and have no number

The stability of the step family under 𝒢 on every coordinate alphabet, and the fact that W and 0 are step subspaces on every coordinate alphabet, are statements with their own routes (lines 44–48). Sections 2.1, 2.2, 4.1, 4.2, 6.1 and 6.3 use them, and their `*Needs:*` lines can only say "the Conventions on the step family". The scope section records that the first belongs with EntropyProfilesAndGaussianModelsPartII Layer 5, exactly as 3.3 and 4.1 belong elsewhere, yet 3.3 and 4.1 are sections that can be cited and tracked and this one is not.

It would help an implementer if the two statements stood in a numbered section (for instance at the head of Layer 2, before the definition that uses them), with the Conventions pointing to it. The mathematics is correct as it stands: I checked the derivation against ContinuousRankLatticesAndFiltrations §§9.3, 9.4, 12.1 and EntropyProfilesAndGaussianModels §§4.4, 8.5, 10.3.

## N01 — Five of the roadmaps named under "Downstream consumers" exist nowhere a reader can look

RankDimensionComparisonAndPrimeVanishingPartIII, PrimePowerFiltrationSystemsPartII, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry, HeightsOfFilteredBinaryForms and its Part II are neither on main, nor open pull requests, nor packages on the board. Say once that these are names of planned roadmaps.

## Verified sound

Counts: 74 Lean declarations read (the restated supplier definitions with their one instance, and 3 definitions and 8 theorems of this roadmap); 24 README targets read; 13 source files opened for the locators of 15 sections; 62 Checks recomputed; the supplier citations of all 20 sections that cite another roadmap checked in 8 roadmaps (43 rows below); 20 library names checked at the pins.

**Dependency check.** Output: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. No UPWARD or CYCLE line. No roadmap of the never-cite list is cited. The pull request changes only the package folder (README, Suggested.lean, additions.json, metadata.toml, sources.toml and three reports). The five records of `additions.json` are sections of this roadmap itself (1.1, 1.2, 1.3, 3.3, 4.1); each carries the sentence naming the roadmap and layer it belongs with, and none states a gap.

**Lean.** I ran no Lean. I compared the elaborated types of the 74 declarations supplied with this pass against the README statements; no declaration lost a binder, and nothing changed. The restated supplier definitions (64 compared, the instance included) agree token for token, docstrings aside, with the companion file of ArithmeticGaussianGeometriesPartII at its open head. No `set_option`, no `lemma`, no sorry'd data, no `#eval` or `#check`; `sorry` occurs only as the body of the eight theorems (and once as a word in the module docstring).

### Adversarial table: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) restriction | S ⊆ ker(t − t′) | tS = t′S; kernel law gives r(S) ⊆ ker(t − t′), so t·r(S) = t′·r(S) | holds | none |
| 1.1(b) cocycle | s = 0; t = diag(1, ℓ), s = (1 0), S = W²; s = (q), t = (q′); mass 0 | both sides ldef(t, S); 0 + 1 = 0 + 1; (v(q) + v(q′))·rank S on both sides; 0 + 0 = 0 + 0. Route: ldef(st) = ldef(s, tS) + rel(sY, sX), rel(Y, X) = rel(sY, sX) + rel(Y ∩ ker s, X ∩ ker s), kernel term = ldef(t, S ∩ ker st) | holds; agrees with the source's identity (AAC26, RedBound.lean lines 117–119) | none |
| 1.2(a) split maps | F = (ℓ) with left inverse over ℚ only; transposition | ldef(ℓ, S) = rank S ≠ 0 = ldef(1, S); ldef(diag(ℓ, 1), W²) = ldef(diag(1, ℓ), W²) = 1. Route: ES ∩ ker(tE′) = E(S ∩ ker t), ldef(E′, ES″) = 0 | holds; the hypothesis "over A" is needed and stated | none |
| 1.2(b) joins | S = W ⊕ 0, S′ = (1, ℓ)·W; S ⊆ S′ | r(S) + r(S′) = o ⊕ ℓ·o, jdef = 1; 0 | holds | none |
| 1.3 elimination maps | κ = ∅; ι = {1, 2}, u = (q), S = W ⊕ 0 | 0 = 0; left rel(o², o ⊕ q·o) = v(q), right rel(o, q·o) = v(q). Both identities in T and the transport of rel rechecked (M_u R = 1, ker M_u ∩ o^ι = e(u)·o) | holds; (b) needs no inclusion Y ⊆ Y′ | none |
| 1.4 global defects | W ⊕ 0 and (1, ℓ)·W; v = (q, 1)ᵀ with pr | jdef = Σ_p v_p(ℓ)·log p = log ℓ; log abs(q) + 0 = gdef(pr, v·W) + 0 | holds | none |
| 2.1 definition | zero family at (5, 1)·W; zero family at (1, q)·W with g = [[q, −1], [0, q]], q ≥ 7; deg = c·rank; g = (q) on W; W ⊕ W | (D8) would read 0 ≥ log(5/4); gdef(g, S) = 2·log q, (D7) would read 0 ≥ log(q/6); c ≤ 0 and c ≥ 0; (D7) reads deg W ≥ deg W − log 2; (D8) reads 2·deg W ≥ 2·deg W − 2·log 2 | the clauses exclude the zero family and every multiple of the rank; (D1)–(D8) agree with the source's eight fields (AAC26, ArakelovDegree.lean lines 49–62), signs and constants included | none |
| 2.2 first consequences | ι = ∅; U of rank 1/2; J = ∅ | 2·deg S = deg S; deg U ∈ [−log 2, 0]; 0 = empty sum | holds | none |
| 2.3 lines | v = (q, 1); v = e₁ ∈ ℤ^n; v = (0, 1); v and d′·v; (1, q) with q ≥ 7 | lower: log d − log m − z·log 2 from (D7); upper: gdef(pr, u·W) = log m − log d, so deg ≤ −log(m/d) + n·log 2; −log 2 ≤ 0 ≤ n·log 2; same m/d and z; right side of (D7) ≤ log(2/3) | holds | none |
| 3.1 chains | one coordinate; W ⊕ U with v = (q) | (X, y) = (0, a_k·rank U − log(1 + c_k)); X = (1 − u)·log abs(q), y = a₁·u + a₂ − log 2. Laws: log(1 + m + n) ≤ log(1 + m) + log(1 + n); shifts telescope to α·rank S | holds; the relation is the source's (AAC26, Count.lean lines 25–33) | none |
| 3.2 unfolding | one coordinate; the two-coordinate chain | y = a_k − a_k·(1 − rank U) − log(1 + c_k); v = [[1, 0], [q, 1]], X = (1 − u)·log abs(q), y = a₁ + a₂ − a₁(1 − u) − log 2. Induction step: λ₀ = a_k cancels a_k, n_k = 1, c′_j + n_j(v′) = c_j + n_j(v) | holds | none |
| 3.3 entropy estimate | ρ = κ = 1, v = (q); v = (1 1), u = 0; a row with n_j(v) = 0 | h(u) + (1 − u)·log abs(q) on both sides; E = log 2 = right side, 0 without the support term; u_j = 1 and c_j ≥ 1 | holds; sharp | none |
| 3.4 chain bound | one coordinate; two coordinates | −log(1 + c) ≤ h(u); (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u) | holds; X + y ≤ E follows by adding 3.2 and 3.3, the λ and counter terms cancel | none |
| 3.5 joining | S = S₁ ⊕ S₂; g = (q) on W | gdef(pr, S) = 0; X′ ≥ log abs(q), y′ ≥ −log 2. Cut: gdef(pr, S) + gdef(M_v, flat S) = gdef(pr′, M̃_v S) + gdef(M̃_v, S); image: rank drops 0, counters n_k(g) | holds, in [0, ∞] without subtraction | none |
| 4.1 induction principle | P = "relabelled product of members of 𝒰"; W = 0 | fails at the diagonal (1, 1)·W when W ≠ 0; holds for all when W = 0. Closure: tS = pr([t; 1]S), S ∩ t⁻¹S′ = flat(G(S ⊕ S′)) with G(x, z) = (tx − z, x), S + S′ = [1 ǀ 1](S ⊕ S′) | holds; (iv) cannot be dropped | none |
| 4.2 domination | U with weight 0; g = (q) on W | least constant h(rank U) (one chain when μ = ∅); constant log abs(q) + log 2. (d): d = −cost − r(rank S + rank V) + E(U, a⁰) − B + r(Σ rank U_i + rank V) = E(U″, a″) − (B + r·rank S + cost) | holds | none |
| 4.3 finiteness | columns; S = U | gdef(v, W) = log d; bound is 3.4. Route: gdef(t, S) ≤ gdef(pr, [t; 1]S) | holds; as in the source (AAC26, Bound.lean lines 97 and 120–121) | none |
| 5.1 separation | V = ℤ, M₀ = ℕ(1, 0) + ℕ(−1, −1); V = ℤ/2; M₀ = ℕ(0, 1); the (H2) example | solutions c ∈ [0, 1]; f = 0 works since 2t ≤ 0; no f; no f. Route: x ∈ N or −x ∈ N, f(−v) = −f(v), superadditive both ways | holds; both hypotheses needed | none |
| 5.2 invariant separation | trivial group; one basis element; ℤ/2 swapping two | reduces to 5.1; f(b) ∈ [x, −y] iff x + y ≤ 0; solutions [0, 1]², invariant ones the diagonal. Trace over the finite subgroup kills H_s; card(H)·t ≤ 0 | holds | none |
| 6.1 classes and dictionary | [W ⊕ 0], [(1, 1)·W]; step + neg | distinct classes of equal rank; (0, 0) | holds | none |
| 6.2 composites | line g = (q, 1)ᵀ; (g, R) against (2g, 2R); g = 1 | −log abs(q) − 2·log 2; equal values; −card(ι)·log 2 | holds | none |
| 6.3 amplification | scalar on a step; line; S = (1, q)·W with g = [[q, −1], [0, q]] as a possible counterexample | −log 2; −2·log 2; left side log(q/6) > 0 but the relabelling hypothesis fails (a line is not a product of coordinate subspaces), so no contradiction. Step A total: (α − r)N·rank S + q(s − NH) + (q + 1)NG; Step B: A_(k+1) = L^(k+1) + (L − 1)A_k, surplus L^k·H; Step C: (1 − 1/L)^j ≥ 1/2 for j < k, L = 2k | holds | none |
| 6.4 consistency | step + neg; cut + add on W ⊕ W; image + cut + neg on L_q | −h(rank U); −2·log 2; −4·log 2. k(b + u) + e = k(a + t) + e by induction; kv + w ≤ kh for all k gives v ≤ h | holds | none |
| 7.1 existence | (Sp) for each kind of generator | e_[U] from (step); e_[S ⊕ S′] from (add); e_[gS] from (image); e_[flat S] from (cut) and (neg) | holds | none |
| 7.2 unconditional existence | clause comparison of the two definitions of a binary model | same data, clauses (move), (normal), (add), (prod), (prime defect) on both sides; universes of the supplier's Lean statements (all `Type`) match | holds | none |
| 7.3 convexity | midpoint; scaling to 0 | equalities kept, slacks averaged; deg(L₅) ≤ log(4/5) < 0 | holds | C03 |

### Adversarial table: Suggested.lean

| declaration | context | compared with | values on each side | result |
|---|---|---|---|---|
| the restated supplier definitions (`relRank` … `Alphabet.IsArithmeticGaussianGeometry`) | no `variable`; explicit binders | companion file of ArithmeticGaussianGeometriesPartII | 64 of 64 compared declarations identical after removing docstrings | same; `Alphabet.binary` unused (C02) |
| `imageDefect` | R, K, `[Algebra R K]`, `[Fintype ι]` | Layer 1 header | rel κ (r κ (tS)) (t·r ι S), t through R → K | agrees |
| `IsSaturatedRealisation.imageDefect_cocycle` | `hM`, `hT`, `hr`, `[Fintype ι] [Fintype κ] [Finite μ]`, `hS` | 1.1(b) | ldef(st, S) + ldef(t, S ⊓ ker(st)) = ldef(s, tS) + ldef(t, S) in ℝ≥0∞; no mass hypothesis, as the README | agrees |
| `totalImageDefect` | ℚ and ℤ, `[Fintype ι]` | 1.4 | Σ over `Nat.Primes` of `ofReal (log ℓ)` · ldef_ℓ; no 0·∞ since log ℓ > 0 | agrees |
| `…IsArakelovDegree` | data of 𝔄 only | 2.1 | (D4): `comap (funLeft σ)` = {y : y ∘ σ ∈ S} = e·S; (D7): `Injective g.mulVec`, sup of `natAbs` (0 on an empty matrix, multiplied by rank 0), Σ_k log(1 + n_k); (D8): `fromCols 1 0` and `fromRows 0 1`, card(ι ⊕ κ)·log 2 | agrees |
| `…deg_columnImage_mem_Icc` | `h`, `hdeg`, `[Fintype ι]`, `v ≠ 0` | 2.3 | m = sup `natAbs`, d = `Finset.univ.gcd v` ≥ 1, z = card of the nonzero filter, n = card ι; ι empty excluded by v ≠ 0 | agrees |
| `…totalImageDefect_ne_top` | `h`, `[Fintype ι] [Finite κ]`, `hS` | 4.3 | gdef(t, S) ≠ ⊤ on the generated family of finitely supported steps | agrees |
| `exists_addMonoidHom_le_of_addSubmonoid` | `[AddCommGroup G]` | 5.1 | (H1), (H2), conclusion p.2 ≤ f p.1 | agrees |
| `exists_invariant_le_of_locallyFinite` | `[Group G]`, two `MulAction`s | 5.2 | `mapDomain (g • ·)` is (g·x)(b) = x(g⁻¹b); (K), (Sp) with both signs | agrees |
| `…exists_isArakelovDegree` | `h` | 7.1 | ∃ deg on all types ι | agrees |
| `exists_isArithmeticGaussianGeometry_isArakelovDegree` | none | 7.2 | all carriers in `Type`, as the suppliers' existence statements produce them | agrees |
| `…convex_setOf_isArakelovDegree` | `h` | 7.3 | Nonempty ∧ Convex ℝ ∧ IsClosed in the Pi type | agrees; C03 |

Headline theorems of the README (cocycle 1.1(b), lines 2.3, finiteness 4.3, separation 5.1 and 5.2, existence 7.1, 7.2, convexity 7.3): all eight are stated; none is declared not statable, and I found none that is statable and absent.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations §§3.2, 9.2, 9.3, 9.4, 10.1, 10.2, 12.1 | open head | yes | const_c, generated families, rank–nullity, rank-preserving actions |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2 | open head | yes | closed systems, purity, scalar conditions |
| Conventions | ArithmeticGaussianGeometries §2.1 | board design text only | yes | (R1)–(R4); see Not verifiable |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1 and Conventions | open head | yes | reading on every coordinate alphabet |
| Conventions | EntropyProfilesAndGaussianModels §§1.1, 4.4, 8.2, 8.5, 10.3 | open head | yes | zero is a filtration; F(zero) = const_0 under the chain law |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | open head | yes | mixed alphabet, as the README says |
| Conventions | ArakelovGeometryAndAbelianHeights §1.3 | main | yes | degree of a hermitian bundle |
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1, Layer 3 | open head | yes | restriction of scalars; ldef and subadditivity |
| 1.1 | ArithmeticGaussianGeometries §2.1 | board design text only | yes | kernel law (a), (d), (e), no mass hypothesis in (a) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3, 7.2 | open head | yes | 3.3(a) holds for distinguished D ⊆ Y and every matrix |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | open head | yes | axiom (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2 | open head | yes | 3.1(b), 3.2(a), (e) at mass 1 |
| 1.2 | ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §7.2 | design text; open head | yes | |
| 1.3 | ArithmeticGaussianGeometries §2.1 | board design text only | yes | (d) at mass 1 |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, 7.2 | open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2 | open head | yes | |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | open head | yes | (A13), 3.2(c), (d), product formula 5.3(a) |
| 2.1 | ArithmeticGaussianGeometriesPartII §§5.1, 5.3 and Conventions | open head | yes | |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | open head | yes | |
| 2.1 | EntropyProfilesAndGaussianModels §4.4 | open head | yes | 𝒢 preserves finite support |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | open head | yes | |
| 2.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | open heads | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | open heads | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | |
| 3.1 | ArithmeticGaussianGeometries §1.2 | board design text only | yes | (c), for pure S ⊆ S′ and φ ≥ 0; used with φ = v_ℓ(q) ≥ 0 |
| 3.1 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A5) |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | open head | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | open head | yes | row allocations and E |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A14) with ρ = ι, n = card ι |
| 3.4 | EntropyProfilesAndGaussianModels §8.2; EntropyProfilesAndGaussianModelsPartII §5.3 | open heads | yes | |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | open head | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4 | open head | yes | least family, as used in the route |
| 4.1 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3 | open heads | yes | |
| 4.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | open heads | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations §9.4 | open head | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | open heads | yes | |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §10.2 | open heads | yes | |
| 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | open heads | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | open head | yes | (c): 𝒢 is locally finite |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | open head | yes | clauses, binary models, existence |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | open head | yes | seed models with the same five clauses |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | open head | yes | (c): from a binary seed model, on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | open head | yes | independence used by (prod) in both definitions |

**Library names at the pins.** `Real.binEntropy`, `Real.binEntropy_nonneg`, `Real.binEntropy_le_log_two`, `Real.negMulLog`, `Real.concaveOn_negMulLog`, `ConcaveOn.le_map_sum`, `zorn_le_nonempty₀`, `Algebra.GrothendieckAddGroup` and `AddSubmonoid.LocalizationMap.eq_iff_exists` (both by `to_additive`), `Finset.gcd_eq_sum_mul`, `one_add_mul_le_pow`, `tsum_add` and `tsum_eq_iSup_sum` (the complete-lattice versions), `Fintype.induction_empty_option`, `Matrix.fromRows`, `Matrix.fromCols`, `riesz_extension`, `exists_extension_of_le_sublinear`, `Finsupp.linearCombination`, `TauCeti.labelEntropy`: all exist in the files the contracts name. Neither pinned library has a separation theorem for submonoids of V × ℝ over an abelian group.

**Ownership.** No roadmap on main or at an open head states image or join defects beyond ArithmeticGaussianGeometriesPartII Layer 3 (which this roadmap cites and extends), elimination chains, Arakelov degrees in this sense, or the two separation theorems. The nearest statement, the sandwich theorem of GaussianModelsFromPlanarPricesPartII §3.2, has different hypotheses (subadditive doubling majorants on a monoid), as the boundary paragraph says. `imageDefect` and `totalImageDefect` are declared in no other companion file.

**Source locators.** Opened and matched: LSD/ArakelovDegree.lean (2.1), LSD/NonemptyArakelovDegree.lean (7.1), LSD/AddSubmonoidMaximal.lean (5.1), LSD/GramEqDet.lean (5.2), LSD/SubHI.lean (4.1, step family closure), MDD/RedBound.lean (1.1(b), 1.2), MDD/LogSum.lean (1.1(a), 1.4), MDD/AddBound.lean (2.2), MDD/Count.lean (3.1, 3.4), MDD/RelBound.lean (3.3), MDD/Bound.lean (4.2, 4.3), MDD/MvPolynomial.lean (6.3), MDD/WordOneLe.lean (6.2).

## Not verifiable

- ArithmeticGaussianGeometries has no README on main, in an open pull request or in its board package at this head; only its design text is on the board. I checked §2.1 ((R1)–(R4), (a), (d), (e)) and §1.2(c) against that design text, where they state what is used. Whether the package keeps these numbers and items is not checkable today.
- Eighteen of the 31 source files the README names were not opened (among them MDD/KerCongr.lean, MDD/Index.lean, MDD/ArithmeticCondition.lean, MDD/Matrix2.lean, MDD/ToFunElim2.lean, MDD/Reindex.lean, MDD/IdealInclusion.lean, MDD/GrothendieckAddGroupSuccNsmul.lean, LSD/FinsuppLinearCombinationsInCompletion.lean, LSD/SubTopSumPermData.lean). Their locators are file names only, and the statements they locate were checked mathematically here.
- The sentence at 2.3 that the cited files state no bound for deg(v·W): I read MDD/AddBound.lean's declaration list and found none, but did not read the other files for it.
- Elaboration: not run in this pass.

## Source issues

- none

Source independence: 10 passages compared with 1 source (a Lean development with no prose), none shared; largest share AAC26, all locators; contents compared with AAC26's two folders (the layers draw on both in an order of their own): independent.

Research link: The roadmap restates and extends the Arakelov-degree part (definition, defect calculus, separation, existence) of the Alpöge–Anonymous–Claude Lean proofs, project 11 on abc, Roth, the subspace theorem and class groups (2026, readable edition by Sutherland). Rests on the README's source lines and on thirteen source files read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (verified from the files), which maintainers' decision 1 covers for what it carries: the definition, cocycle, finiteness, both separation theorems and existence (seen in its files). Two listed headline results, the line estimate 2.3 and convexity 7.3, and the every-alphabet and every-ring forms are stated as the roadmap's own; no refereed source found. Author names do not match the pull request's author.

## For the human reviewers

- Scope: headline results 2.3 and 7.3 and the generalisations beyond the source are the roadmap's own (README lines 67, 286, 850); decision 1 covers the rest. Its seven supplier roadmaps are all unmerged.
- Licence: the Lean fields of (D7), (D8) and the statement of 5.2 share expressions and binder names with AAC26 (ArakelovDegree.lean lines 17–18, 27–28, 58–62; GramEqDet.lean lines 157–163). The manifest records Apache-2.0; licence file not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "07cb61c8bef9485cb6aa2b08990f19cea44a48f2", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
