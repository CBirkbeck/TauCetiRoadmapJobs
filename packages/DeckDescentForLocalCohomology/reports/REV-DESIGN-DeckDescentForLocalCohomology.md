<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50427#issuecomment-8310321497 -->
Review (claude) of c52945b

Verdict: needs_changes

**Source independence:** 7 passages compared with 5 sources (the structure of source conditions, the lift structure and `compare` in OAI26lib; Theorem 22.1, Definition 22.3 and Lemma 22.4 of OAI26SAC2; Fust2022 Lemmas 2.1 and 2.3; Stacks Tags 0133 and 0BUB), none shared beyond formulas; largest share OAI26lib, 30 of 43 locators; contents compared with OAI26lib's files (Defs, Source, Target, Group, Datum, Compare, SourceImpl, API): independent, the layers split Defs across Layers 2 and 4, put descent data before lifts and add Layers 1, 7.1, 8.1, 8.2.

**Research link:** the deck comparison is the descent step of the local comparison, Theorem 22.1 of OpenAI, *Synthetic arithmetic cohomology II* (2026 preprint), formalised as `compare` in the accompanying Lean library; it rests on continuous cohomology of profinite groups (Fust 2022) and tame inertia (Stacks 0BUB). Based on sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the deck comparison and both source-condition theorems are `compare`, `sourceGood_disc`, `sourceGood_laur` of github.com/openai/math, read at the cited commit; this meets the published, personal and fit tests. Field: mathematics (Galois cohomology). No cited author matches the Git user.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The finiteness of `J_F` is asserted in §5.1 where it can fail and is not assumed in §5.4, which needs it

   An implementer of §5.4 is asked to prove that descent data for `J_F` are good, but goodness (§3.2) is defined through a cut, a sum over `J`, and §3.1 says "From here on `J` is finite". §5.4 (line 649) assumes only "a lift at `F` (§4.2) and the choices of §5.1" in the setting of §2.3, where `D` and `G` are topological groups with no compactness; its route then writes "`J = ker(deg)/K_F ≅ J_F` is finite" (line 652) with nothing to support it. Instance: `D = G = ℤ × Ẑ` with `ℤ` discrete, `ι = id`, `deg` the second projection (continuous, surjective), `F = 0 × Ẑ` (open, normal), `W = ℤ × ℤ`. Then `ker(deg) = ℤ × 0`, `K_F = 0` and `J_F ≅ ℤ` is infinite, so "good" is undefined and the statement of §5.4 has no content. The filed text (its section 5, board issue 50363) has the hypothesis: "Finiteness of `J_F` is required in (c) and (d); it holds there if the topological group `G` is compact". §5.3 is unaffected in substance, since `D` compact gives it (the compact image of `ker(deg)` in the discrete `G/F` is finite), but it does not say so either.

   The sentence that is meant to supply finiteness, in §5.1 (line 593), reads "If `G` is compact, `J_F` is finite, since `G/F` is", while the opening of Layer 5 (line 582) says that in §§5.1 and 5.2 "`D` and `G` need only be groups with topologies". In that generality it is false. Take `G₀ = ℤ` with the topology whose open sets are the sets not containing `1` and the cofinite sets: it is compact (an open set containing `1` is cofinite) and `{0}` is an open normal subgroup of infinite index. With `D = G = G₀ × Ẑ`, `ι = id`, `deg` the projection and `F = {0} × Ẑ`, `G` is compact, `deg` is continuous and surjective, and `J_F ≅ ℤ`. The Mathlib lemma cited there, `Subgroup.quotient_finite_of_isOpen` (Mathlib/Topology/Algebra/OpenSubgroup.lean), assumes `[SeparatelyContinuousMul G] [CompactSpace G]`, which this `G` does not satisfy.

   Smallest change: in §5.1 write "If `G` is a compact topological group, `J_F` is finite" (the filed wording; separately continuous multiplication suffices for the cited lemma); in §5.4 add the hypothesis "`J_F` finite (it is when `G` is a compact topological group, §5.1)", and in §5.3 one clause saying that `J_F` is finite because `D` is compact and `G/F` is discrete. Both instances above are then excluded (the first has `G` not compact, the second is not a topological group), and §6.3, where `D` and `G` are compact topological groups, is unchanged.

**Summary.** The design is sound in its mathematics and faithful to the filed text almost everywhere: every Check and route I recomputed holds, every library name resolves at the pins, and the supplier order is clean. One finding blocks: the finiteness of the inertia quotient `J_F`, which the filed text attaches to the source and target sections under the hypothesis "the topological group `G` is compact", is stated in §5.1 in a generality where it fails and is missing from §5.4, whose statement is not meaningful without it. There are four small corrections and three format notes, none blocking.

## C01 — Four needs lines omit a section the text of the section uses

§5.4 takes "the choices of §5.1" (line 649) but lists §5.2; §6.2 uses "`Y⁻¹ = 0` by §4.1" (line 694); §6.3 states its hypotheses (3) and (4) with the definitions of §§2.5 and 4.3 and its route cites §4.1 (lines 718–727); §7.2 states, as a consequence it draws, that (S3) is an instance of §7.1 (line 808). Each is reachable through a listed section, so no order changes, but an implementer who schedules from the lines alone does not see them. Add §5.1 to §5.4, §4.1 to §6.2, §§2.5, 4.1 and 4.3 to §6.3, and either add §7.1 to §7.2 or move that sentence out of the statement as a remark.

## C02 — The route of §8.1 rests on a fact about procyclic groups that no listed input provides

The route (line 884) says "the product is procyclic, so its subgroup of index `n` is `n` times the product", and the needs line has only `PadicInt.ideal_eq_span_pow_p` and `Subgroup.quotient_finite_of_isOpen`. Neither gives procyclicity of `∏_(ℓ∈S) ℤ_ℓ` or uniqueness of the open subgroup of a given index. Either name what provides it (for instance the quotient of `TauCeti.zHat` through `TauCeti.zHat.ringEquivPiPadicInt`, which §8.2 already uses), or replace the step by the direct one: an open subgroup `U` of index `n` contains `nG`, and `G/nG ≅ ∏_(ℓ∈S, ℓ|n) ℤ/ℓ^(v_ℓ(n))` is cyclic by the Chinese remainder theorem, so `U/nG` is determined by its index.

## C03 — The downstream consumers are named as if they existed, and "the manuscript S2" is not defined

The Summary and the section on downstream consumers say that LeadingTermsOfLFunctionsOfAbelianVarieties "states" the end goal and that LocalComparisonAndStableLengths, LocalComparisonAndStableLengthsPartVII and CohomologyOfDiagramsAndExactnessInALength "build" and "use" results of this roadmap. None of the four is on main, in an open roadmap pull request, among the board's packages or in the merge order. The filed text names them, so they stay; say that they are planned. In the first consumer bullet (line 1013) "the manuscript S2" is the filed text's abbreviation, which this README never introduces: write OAI26SAC2 as elsewhere.

## C04 — The manifest records Fust2022 with year 2021 and venue year 2022

In `sources.toml` the entry Fust2022 has `year = 2021` and the venue "Muenster J. Math. 15 (2022)"; the README's reference gives 2022. One of the two years should be chosen for the `year` field (the arXiv version read is of January 2022).

## N01 — "Filed form", "the filed text" and "the filed forms" appear in the statements

§§1.2, 6.4, 7.2, 7.3(b), 8.4(b) and the opening of Layer 7 speak of "the filed form" and "the filed text". A reader of the roadmap does not know what was filed. "The form for `ℚ_p` and second countable `G`, which the formal source states" says the same without the process word.

## N02 — `K` is both the local field of Layer 8 and the acting group of Layer 1, beside `K_F`

In §8.3, "`K_F = I ∩ ι⁻¹(F)`" stands a few lines under "Let `K` be a nonarchimedean local field". Another letter for the field would avoid the collision.

## N03 — A suggested Check for §5.4

The instance `D = G = ℤ × Ẑ` of R01 would make a good negative control for the finiteness hypothesis once it is stated.

## Questions for the author

- Layer 1 (relative homogeneous cochains) is described in the filed text both as a "general result stated here, nearest roadmap ProfiniteCohomology §3.2" and, in its paragraph on why the roadmap matters, as an addition "for ProfiniteCohomology". The design owns it as §§1.1–1.5 and, unlike §§7.1, 8.1 and 8.2, does not say where it belongs. I read the first wording as deciding and raise nothing; would one sentence in the scope section, as for §7.1, be right?

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 sign, degree 0, equivariance | `n = 0`; `S = ∅`; `S₃`, `H = {e,(12)}` | `δf(x₀,x₁) = f(x₁) − f(x₀)`; empty `S`: `H⁰ = 0 ≠ ℤ`; `(13)H = {(13),(123)}`, `H(13) = {(13),(132)}`, indicator is 1 at `(13)` and 0 at `(132)` | holds | none |
| §1.2 prism | degree 1; `S′ = pt`, `K = ℤ/2`, `𝔽₂` | `δhf + hδf = f(bx₀,bx₁) − f(ax₀,ax₁)` after three cancelling pairs; complex `𝔽₂ →0 𝔽₂ →1 𝔽₂`, `H¹ = 0 ≠ 𝔽₂` | holds | none |
| §1.3 retraction for closed `K` | `r(g) = w(g⁻¹)⁻¹` with `w(hg) = h w(g)`, `w(1) = 1` | `r(gk) = (k⁻¹w(g⁻¹))⁻¹ = r(g)k`, `r(k) = k`; inversion gives `F(kx) = ρ(k)F(x)` | holds | none |
| §1.4 crossed homomorphisms | cocycle at `(1, k⁻¹, l⁻¹k⁻¹)`; `ℤ/3`, `f = x₁ − x₀`; inverse formula | `c_f(kl) = c_f(k) + ρ(k)c_f(l)`; `f(0,1) = 1`, `c_f(1) = f(0,−1) = 2`; `f = ρ(x₀)⁻¹c(x₀x₁⁻¹)` is an equivariant cocycle with `c_f = c`; `g(x) = f(1,x)` is equivariant when `c_f = 0` | holds; agrees with ProfiniteCohomology §3.2 (`c(g) = F(1,g)`, `F(x) = f(x⁻¹)`) | none |
| §1.5 normalizer action | `d ∈ K`; `S₃ ⊃ A₃`, `𝔽₃` | `(d·f)(xk) = ρ(k)⁻¹(d·f)(x)`; `d ∈ K` gives the identity; transposition acts by `χ ↦ χ(d⁻¹·d) = −χ` | holds; matches the Examples of CohomologyOfGroups Layer 1 | none |
| §2.1–2.4 | `C₂`, sign `ℤ`; `S₃`, `d = (12)`, `e = (23)` | `F = C₂`: not factoring, `H⁰ = 0`; `de = (123)`, `d·(e·δ₁) = δ_((de)⁻¹)`; the variant gives `δ_(ed)` | holds | none |
| §2.5 source conditions | `M = 0`; `G_(ℚ_p)`, `ℤ/ℓ` | all hold with zeros; `H¹(Cov_F) ≅ ℤ/ℓ`, so integral (S1) fails at `n = 1` | holds; matches the structure of source conditions in OAI26lib, P3/Deck/Defs.lean | none |
| §3.1 cuts and stages | `C₂` swap on `B ⊕ B`; trivial `C₂` | `t² = t` from the trace identity times `t`; `apf = f`, `pa = 1`; trivial action: `2t = 1`, `t² = 0`, so `1 = 0` | holds | none |
| §3.2 criterion | `J = 1`, shift on `∏_ℤ B`; cyclic shift on `∏_(ℤ/n) B` | `(pφa − 1)(pi) = 0`; kernel by factoring; `(pφa − 1)(pg) = pa = 1`; section `σ` checked for `n ≥ 0` and `n < 0`; cyclic image is the sum-zero tuples | holds | none |
| §3.3 descent in a range, with the added comparison of totals | `ℤ` in bidegree `(N+1, 0)`; five lemma on `0 → A → X^J → X^J → 0` | row truncation: total of the quotient vanishes in degrees `≤ N`; the Check gives `H^(N+1)(Tot) = ℤ ≠ 0`; five lemma needs degrees `n − 1`, `n` only | holds | none |
| §4.1 coordinates | `W = ℤ`, `H = 0`; `H = W` | `c_(kx) = c_x`, `c_x ρ(y) = c_(xy)`, `c_x u = 1`; `H = W`: `p` monic and split epi, `u` iso | holds | none |
| §4.2 (L5) length form | `ℤ/ℓ → (ℤ/ℓ)²` | lengths 1 and 2, not an isomorphism | holds | none |
| §4.3 | against `HasLifts` and `HasRefinements` of OAI26lib | same data, same two equations, no condition on `u` | holds | none |
| §5.1 choices and finiteness | `Ẑ × ℤ/3`; `G₀ × Ẑ` with the topology of R01 | `K_F = 0`, `J_F ≅ ℤ/3`; compact `G` with `J_F ≅ ℤ` | finiteness sentence false in the stated generality | R01 |
| §5.2 induced data | kernel of `x ↦ (s(x), ι(w(x))F)` | `s(x) = 0` iff `deg w(x) = 0`; kernel `w⁻¹(K_F)`; `φ⁻¹r_jφ` has degree 0 | holds | none |
| §5.3 source | `J_F` trivial; `D = G = Ẑ` | stabilizer closed, contains `ker(deg)` and an element of degree 1, so is `D`; `J_F` finite from `D` compact | holds | one clause (R01) |
| §5.4 target | `D = G = ℤ × Ẑ`, `F = 0 × Ẑ` | `J_F ≅ ℤ`, goodness undefined | hypothesis missing | R01 |
| added CohomologyOfGroups §§1.6, 1.7 | `C₂` swap; `Q ⊃ J` with representatives `R` | fixed part = diagonal = image of the norm; `Σ_j ρ(j)tρ(j)⁻¹ f_x = f_x` (one `j` with `xj ∈ R`), `tρ(j)t = 0` for `j ≠ 1`; `ρ(φ) − 1` split with constant kernel | holds | none |
| §6.1 detection | apply `ρ′(x)` to `c′Φ(y)g − v = qb` | `qg = 0`, `q` monic, `g = 0` | holds | none |
| §6.3 and its Check | `D = G = Ẑ`, `X = (M →0 M)`, `W = ℤ` | `eval` is a chain map (degree-0 cochains are constants); `H⁰ = M`, `H¹ ≅ M`, `H² = 0`; (L1)–(L4) hold for `∏_ℤ Xⁿ`; hypotheses match `theorem compare` (compact `D`, `G`, Hausdorff `M`, surjectivity, range, vanishing) | holds | none |
| §6.4 | `ι` injective, `D` compact, `G` profinite | `ι` is a closed embedding, §1.3 applies for `0 ≤ i ≤ N` | holds | none |
| §7.1 | `U = pt`, `D = Ẑ`, `ℤ/2` | map well defined on `dK`, equivariant for right translation; `y(v) = v mod 2` gives `(γ − 1)y = 1` | holds | none |
| §7.2 Frobenius differences | `M = ℤ/2`; `M = ℤ` | `φ·f_(j+1) = f_j + x`, `f_(j+km) = f_j + m f_k = f_j`, `φ·y = y + x`; for `ℤ` no bounded solution | holds | none |
| §7.3 integral mode | contraction in degree 1 | five terms sum to `f(x₀,x₁)` | holds; matches `sourceGood_disc` with second countability dropped | none |
| §8.1 | `S = {2,3}`; infinite `S`; `S = ∅` | index 6 is `2ℤ₂ × 3ℤ₃`; `∏ ℓℤ_ℓ` of infinite index | holds | C02 |
| §8.2 | `H = I`, `H = P`; equal characteristic | `cd_ℓ ≤ 0 + 1`; `H¹(I, ℤ/ℓ) = ℤ/ℓ`; `p` bijective on `M` and on the torsion `Hⁱ` | holds | none |
| §8.3 | `m = 1`; `M = 𝔽_p`; general | `h(gι(k)) = h(g) + χ(k)`; `z(a)(1, ι(τ)) = a`; `τ·y(a) − y(a) = a`; `χ` vanishes on `K_(F′)`, so `y(a) ∈ Cov_(F′)⁰` | holds | none |
| §8.4 Laurent mode | `ℚ_p`, `ℤ/ℓ`; `𝔽_p` | (S1) from §8.2 at `H = K_F`, (S2) §8.3, (S3) §7.2; matches `sourceGood_laur` for `ℚ_p` | holds | none |

## Duplication and ownership

By object, at the pins: nothing in Mathlib or Tau Ceti states relative equivariant cochains on a `K`-space, cuts for a finite group action in an abelian category, a comparison of totals bounded in degree, or a bound on `cd_ℓ` of subgroups of inertia. In the roadmaps: SpectralSequencesAndConvergence §4.4 is convergence in a range of degrees, not a comparison of totals; IntegralIwasawaTheory §0.2a classifies closed and open subgroups of products of copies of one `ℤ_p`, not of `∏_(ℓ∈S) ℤ_ℓ` over distinct primes; DiamondEtaleCohomology C8.39, EtaleDualityAndPerverseSheavesPartII §5.9 and ArithmeticGaloisDuality R02.2.4 use the cohomological dimension of tame inertia inside their own statements and routes and none states §8.2; IntegralIwasawaTheory §2.4a constructs the relative complex for quotient `ℤ_p` and discrete `p`-primary coefficients, as §1.3 says. No open pull request changes this roadmap or drops an id it cites. The expected ids CohomologyOfGroups §§1.6, 1.7 and SpectralSequencesAndConvergencePartII §1.6 are free on main and mentioned nowhere in those READMEs.

The planned additions: both suppliers are on main; their Layer 1 headings are as the plan names them; the statements are in an abelian category, more general than this roadmap's use; each is listed under its supplier as a section the package adds. §§8.1 and 8.2 name their homes, the completed ProfiniteProPGroups and LocalGaloisGroups; §7.1 names ProfiniteCohomology Layer 7 and the reason it is stated here.

Overlap check: read ProfiniteCohomology, CohomologyOfGroups, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower (main and open heads), ArithmeticGaloisDuality, ProfiniteArithmetic; nothing shared.

## Supplier order

Dependency check: `candidate: DeckDescentForLocalCohomology is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)`; `depcheck: 159 roadmaps, 1122 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Citations resolved on main: ProfiniteCohomology §3.2 (degree-one comparison, discrete coefficients, any topological group), §7.4 (`H¹` of coinduction from the trivial subgroup vanishes), §10.4, Layer 11; PadicPeriodRings §0.1 (`H¹(Γ, C) ≅ C/(σ − 1)C` for `Γ ≅ Ẑ`, discrete torsion `C`); CohomologyOfGroups §§1.4, 2.1 and the `S₃`, `A₃` example; SpectralSequencesAndConvergencePartII §1.4 (finite antidiagonals, column and row forms); IntegralIwasawaTheory §2.4a. No upward or cyclic edge.

## Copyright, licences and scope

Source independence: 7 passages compared with 5 sources (the structure of source conditions, the lift structure and `compare` in OAI26lib; Theorem 22.1, Definition 22.3 and Lemma 22.4 of OAI26SAC2; Fust2022 Lemmas 2.1 and 2.3; Stacks Tags 0133 and 0BUB), none shared beyond formulas; largest share OAI26lib, 30 of 43 locators; contents compared with OAI26lib's files (Defs, Source, Target, Group, Datum, Compare, SourceImpl, API): independent, the layers split Defs across Layers 2 and 4, put descent data before lifts and add Layers 1, 7.1, 8.1, 8.2.

Research link: the deck comparison is the descent step of the local comparison, Theorem 22.1 of OpenAI, *Synthetic arithmetic cohomology II* (2026 preprint), formalised as `compare` in the accompanying Lean library; it rests on continuous cohomology of profinite groups (Fust 2022) and tame inertia (Stacks 0BUB). Based on sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the deck comparison and both source-condition theorems are `compare`, `sourceGood_disc`, `sourceGood_laur` of github.com/openai/math, read at the cited commit; this meets the published, personal and fit tests. Field: mathematics (Galois cohomology). No cited author matches the Git user.

## Verified sound

- Seeded sample, all 15 targets: §§1.4, 1.5 (recomputed; general statements, no source); §§2.2, 2.5, 4.1, 4.2, 4.3 against OAI26lib P3/Deck/Defs.lean (`Cover`, `inc`, `res`, `SourceGood`, `IsCoinduced`, `LiftAt`, `HasLifts`); §§3.1, 3.2 against P3/Deck/Datum.lean (`Datum`, `IsCut`, `Stage`, `Good`, `good_hom`, `good_mod`, `good_zero`, `Good.map`); §§5.1, 5.2 against P3/Deck/Group.lean (`J`, `Choices`, `choices`, `datum`) and OAI26SAC2 Definition 22.3 (p. 152); §§6.1, 6.3 against P3/Deck/Compare.lean (`detect`, `iso_one`, `iso`, `compare`); §§8.2, 8.3 recomputed against the Tau Ceti declarations named. None of the five Lean files read has a `sorry` or an axiom.
- Locators: OAI26SAC2 Theorem 22.1 and Lemma 22.2 (p. 151), Definition 22.3 and Lemma 22.4 (p. 152), Lemma 22.5 (p. 154), end of proof (p. 155), Corollary 22.6 (p. 156), `n ≥ 8` axes; Fust2022 Lemmas 2.1 and 2.3 (arXiv v2); Stacks Tag 0133 = Lemma 12.25.4, Tag 0BUB = Lemma 58.13.6.
- Library names: all 92 backticked Mathlib and Tau Ceti names of the README exist at the pins. Opened for their hypotheses: `Subgroup.quotient_finite_of_isOpen` (Mathlib/Topology/Algebra/OpenSubgroup.lean), `TauCeti.exists_continuous_rightCosetFactorization` (compact, totally disconnected, closed `H`; no second countability), `TauCeti.nonempty_continuousMulEquiv_piPadicInt`, `TauCeti.cohomologicalDimensionAt_le_add_quotient`, `TauCeti.cohomologicalDimensionAt_le_iff_torsion`, `TauCeti.cohomologicalDimensionAt_le_of_isClosed`, `TauCeti.zHat.cohomologicalDimensionAt_eq_one`, `TopRep.homogeneousCochainsLinearEquiv` and `TopRep.continuousInhomogeneousCochainsHomologyIso` (joint continuity as a hypothesis), `TauCeti.AlexanderSpanier.prism` (the formula of §1.2), `TauCeti.unramifiedZHatHom_eq_gen_iff` (arithmetic normalisation), `ContinuousCohomology.cochainsResMap` (with `cochainsMap` deprecated).
- Plan: 8 layers, 31 targets, 5 `gaps` entries, each reviewed as the statement it plans; no entry without an owner.
- Downstream use: deck comparison (§§6.3, 6.4), 12 clauses: compact groups → Mathlib; `deg` → `TauCeti.zHat`; Hausdorff continuous representation → `TopRep` with joint continuity (Conventions); `C(G; D, M)` → §1.1; `W`, `w` → §5.1; exact `Φ` → Mathlib `PreservesFiniteLimits`, `PreservesFiniteColimits`; `X`, `eval` → Mathlib complexes; mode → Conventions; source conditions → §2.5; system of lifts → §4.3; conclusion → §6.3; continuous cohomology → §1.3, Mathlib `continuousCohomology`.
- Downstream use: integral mode (§7.3), 4 clauses: `Ẑ` → `TauCeti.zHat`; injective `ι` into profinite `G` → Mathlib; finite discrete `M` → `TopRep`; source conditions → §2.5.
- Downstream use: Laurent mode (§8.4), 5 clauses: local field → Mathlib `IsNonarchimedeanLocalField`; `D` → `Field.absoluteGaloisGroup`; `deg` → `TauCeti.unramifiedZHatHom`; order prime to `p` → statement; source conditions → §2.5.
- Filed text: 10 sections compared (board issue 50363); departures: R01.

## Not verifiable

- OAI26lib files other than Compare.lean, Defs.lean, Datum.lean, Group.lean and API.lean (Source, Target, Datum/Nerve, Datum/Descent, Total, Pair, SourceImpl, LocalDegree, TameRoot, Slice): not read in this review; the T1 attributions of §§2.3, 2.4, 3.3, 5.3, 5.4, 6.2, 7.2, 8.3 to them rest on the author's reading. Nothing was built.
- The journal reference of Fust2022 (Münster J. Math. 15 (2022), 279–304): only the arXiv version was read.
- The library past the pin: the listings of three likely directories on the library's main branch (homological complexes, quasi-isomorphisms, profinite groups) were read by file name only; no file there was opened.
- Elaboration: not available in this lane, and a design has no Lean file.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1. The general local-field form of §8.4(a) and §§7.1, 8.1, 8.2 are not in the OpenAI development (it has `ℚ_p` only) and cite no refereed source; they are derived in the README from pinned Tau Ceti declarations.
- Licence: OAI26lib and OAI26SAC2 are recorded as `author-page`, fetched from the raw file host of the authors' repository (Apache-2.0 per the manifest's note); the class was vouched by the design's author.
- The four consumer roadmaps the Summary names exist nowhere yet (main, open pull requests, board packages, merge order); the end goal is as the filed text gives it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c52945b3be4435b9f868dcacbd547681b6528959", "job": "REV-DESIGN-DeckDescentForLocalCohomology", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
