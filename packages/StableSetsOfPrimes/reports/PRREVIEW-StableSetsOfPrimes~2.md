# Review of StableSetsOfPrimes (pull request #7247 at 9bb12c3)
**Verdict:** needs changes

**Summary.** Changes are needed: nine findings. Four statements are false or unsupported as written (Lemma 4.2 with the decomposition groups of the Conventions, Lemma 4.3 in degrees `i ≥ 2`, the exact sequence of §3.2 at real places, and §4.3 (ii), whose route needs a hypothesis the statement lacks); two headline theorems are statable at the pins and absent from `Suggested.lean`, whose docstring says their carriers are missing; three sentences in Checks and sketches are false in instances; one `*Needs:*` citation is in a form the tools misread. There are five small corrections and one format note. One point is left for a human: the `Scope:` evidence below rests on the arXiv versions.

## R01 (P2) — The cohomological-dimension theorem and the full-local-group theorem are statable at the pins, and the docstring's reason for omitting them is false

`TauCetiRoadmap/StableSetsOfPrimes/Suggested.lean`, lines 27–30, says that Layers 2–4 rest on `RestrictedRamification.maxUnramifiedOutside` and on the decomposition groups of ArithmeticGaloisRepresentations §2.1, "neither declared at the Tau Ceti pin". Both are declared at the pin: `TauCeti.RestrictedRamification.maxUnramifiedOutside` and `galoisGroupS` in `TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean` (for a set of finite places, archimedean places imposing nothing, which is exactly this roadmap's convention), and `TauCeti.GaloisRep.decompositionGroup`, `inertiaGroup` in `TauCeti/NumberTheory/NumberField/AbsoluteGaloisGroup/Decomposition.lean`; `TauCeti.cohomologicalDimensionAt` and `strictCohomologicalDimensionAt` are in `TauCeti/RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/Basic.lean`. So an implementer is told that two of the five headlines cannot be written when they can.

I elaborated both against the pins, appended to a copy of the file (only `sorry` warnings):

    theorem probe_cd (p : ℕ) [Fact p.Prime] (S : Set (HeightOneSpectrum (𝓞 K)))
        (hp : p ≠ 2 ∨ NumberField.IsTotallyComplex K)
        (hS : IsSharplyStable (maxUnramifiedOutside K (AlgebraicClosure K) S) S p) :
        cohomologicalDimensionAt.{0} p (galoisGroupS K (AlgebraicClosure K) S) = 2 ∧
          strictCohomologicalDimensionAt.{0} p (galoisGroupS K (AlgebraicClosure K) S) = 2
    theorem probe_full (M : IntermediateField K (AlgebraicClosure K)) [FiniteDimensional K M]
        [IsGalois K M] (S) (hS : AlmostSubset (Chebotarev.frobeniusPrimeSet K M 1) S)
        (Q : Ideal (integralClosure (𝓞 K) (AlgebraicClosure K))) [Q.IsMaximal]
        (v : HeightOneSpectrum (𝓞 K)) (hv : v ∈ S) (hQ : Q.under (𝓞 K) = v.asIdeal) :
        GaloisRep.decompositionGroup K Q ⊓
          (maxUnramifiedOutside K (AlgebraicClosure K) S).fixingSubgroup = ⊥

These are Thm. 5.1(C) (§4.2) and §3.8, both for `R = ∅`. The smallest repair: state them (for general finite `R`, with `K_S^R` as a short definition, the compositum of the finite subextensions unramified outside `S` in which the primes of `R` split completely), import the three modules, and correct the docstring to name what is in fact missing (the local restriction maps for Layers 2–3 and the free products of Layer 4).

## R02 (P2) — Lemma 4.2 is false with the decomposition groups the Conventions define

In §2.1 (line 342) the hypothesis is "`A^{Gal(𝓛/L)} = A^{D_𝔓}` for every `𝔓` above `T`", and the Conventions (line 94) define `D_𝔓 ⊆ Gal(𝓛/K)`. The source's hypothesis uses the decomposition group in `Gal(𝓛/L)` (Ivanov 2016 line 481). With the group in `Gal(𝓛/K)` the sequence is not exact: take `Gal(𝓛/K) = ⟨s⟩ × ⟨t⟩` of type `(2, 2)`, for instance `ℚ(i, √2)/ℚ`, `L` the fixed field of `s`, `A = ℤ/4` with `s` acting by `−1` and `t` trivially, and `T` the primes with Frobenius `st`. Then `A^{Gal(𝓛/L)} = {0, 2} = A^{⟨st⟩}`, so the hypothesis as written holds. The homomorphism `x` with `x(s) = 0`, `x(t) = 2` is a cocycle, not a coboundary (`(t − 1)a = 0 ≠ 2`), trivial on `⟨st⟩` (`x(st) = 2 = (st − 1)·1`) and trivial on `Gal(𝓛/L)`; so `x` is a nonzero element of the kernel of the third map. Its only preimage in `H¹(L/K, {0, 2})` is `t ↦ 2`, which is nonzero on the decomposition group `⟨t⟩` of `L/K`, so it is not in `Ш¹(L/K, T; A^{Gal(𝓛/L)})`. Write the hypothesis with `D_𝔓 ∩ Gal(𝓛/L)`.

## R03 (P2) — Lemma 4.3 fails for `i ≥ 2`

§2.2 (lines 354–355) states `Шⁱ(L/K, T; A) ⊆ Hⁱ_*(Gal(L/K), A)` for every `i > 0`, with `Шⁱ` defined in the Conventions through the absolute local groups `Hⁱ(G_{L_𝔓}, A)`. For `i = 2`: `K = ℚ`, `L = ℚ(√5)`, `T` all primes (density one, so `2`-stable with stabilizing field `ℚ`), `A = ℤ/2`. The generator of `H²(ℤ/2, ℤ/2)` inflates to the class of the Hilbert symbol `(5, 5) = (5, −1)`, which is `1` at every prime (at `5` because `−1` is a square mod `5`; at `2` because `5 ≡ 1 mod 4`), so `Ш²(L/K, T; A) = ℤ/2`, while `H²_*(ℤ/2, ℤ/2) = 0` because the group is itself cyclic. The reason is general: inflation from the decomposition group to `G_{K_𝔭}` is injective on `H¹` only. Only `i = 1` is used (in §2.3); restrict the statement to `i = 1`. The source has the same statement (Source issues).

## R04 (P2) — The exact sequence of §3.2 fails at real places for `2`-primary modules

§3.2 (line 458) gives `0 → Ш¹(K_S/L; A') → Ш¹(K_S/L, S ∖ T; A') → coker¹(K_S/L, T; A)^∨ → 0`. By the Conventions the first group is also trivial at the archimedean places, and the second, a `Ш¹(𝓛/L, T; A)`, is trivial at finite primes only. ArithmeticGaloisDuality §R02.4.5c, which is cited for it, takes `S ∖ T` to contain the archimedean places. The two differ: `K = ℚ(√21)`, `S = cs(K(√−7)/K)` (it contains the prime `2`, which is inert in `K` and splits in `K(√−7)`), `A = ℤ/2`, `T = ∅`. `K(√−7)/K` is unramified at all finite primes (the discriminant of `ℚ(√21, √−7)` is `21·7·3 = 21²`), so the class of `−7` lies in `H¹(G_{K,S}, μ_2)`, is trivial at every prime of `S` and nontrivial at both real places. It is in the middle group and not in the first, while the cokernel is `0`. Say that the middle group is also trivial at the archimedean places (or define `Ш¹(K_S/L, S ∖ T; −)` so).

## R05 (P2) — §4.3 (ii) is proved only when `S` is also sharply `p`-stable for `K_S/K`

The statement (lines 658–660) assumes `S` sharply `p`-stable for a normal `𝓛 ⊆ K_S`. Its route uses Thm. 5.1(A) for `K_S` ("`K_{S,𝔭} ⊇ K_𝔭^{nr}(p)` by Thm. 5.1(A)"), §4.1 for `K_S`, and "`G_{L,S}`, whose `cd_p` is `2` by §4.2"; each needs sharp `p`-stability for `K_S/K`, which the hypothesis does not give. Instance: `μ_p ⊆ K`, `M/K` cyclic of prime degree `ℓ ≠ p`, `σ ≠ 1`, `S = P_{M/K}(σ) ∪ Ram(M/K)`, `𝓛 = K_S(p)`. Every finite `L ⊆ 𝓛` has `L ∩ M = K`, so `δ_L(S) = 1/ℓ` and `S` is persistent, hence sharply `p`-stable, for `𝓛/K`; `p^∞ | [𝓛 : K]` by §3.6; but `M ⊆ K_S` and `δ_M(S) = 0`, so `S` is not stable for `K_S/K` (§1.4). The source's proof has the same gap (Ivanov 2016 lines 984–996, Source issues). Add to (ii) the hypothesis that `S` is sharply `p`-stable for `K_S/K` (automatic for `𝓛 = K_S`), or give a route that does not pass through §§3.7, 4.1 and 4.2 for `K_S`.

## R06 (P2) — The first Check of §1.6 gives the density `1/d`; it is `#C(σ)/d`

Line 326: "`S` is persistent with `δ_L(S) = 1/d` for every finite `L ⊆ K_S`". By §0.4 with `L ∩ M = K` the density is `#C(σ)/d`, which is `1/d` only for central `σ`. Instance: `K = ℚ(√−2)`, `M = K(ζ_3, ∛3)` with group `S_3`, totally ramified at a prime above `3`, `d = 6 > 3`, `σ` a `3`-cycle: the density is `2/6 = 1/3`. The slip is the source's (Ex. 3.10, Ivanov 2016 line 407). Write `#C(σ)/d`.

## R07 (P2) — In the Rem. 5.4 example, "`T` is persistent" fails when `C(σ̃)` is the whole preimage of `C(σ)`

§3.3 (lines 477–480) allows any `N ⊇ M`. For `N = M`, `T ≃~ ∅`, which is never stable (§1.1, second Check); the same happens for `N/K` of group `Q_8`, `M` the fixed field of the centre and `σ ≠ 1`, where the preimage of `σ` is one conjugacy class. Add "when `C(σ̃)` is not the whole preimage of `C(σ)`".

## R08 (P2) — In the sketch of §3.6, `(𝓞/𝔮)^×` need not have order divisible by `p` for `𝔮 | p`

Line 535–536: "each `(𝓞/𝔮)^×` has order divisible by `p`" for `𝔮 ∈ S ∩ cs(K(μ_p)/K)`. With `K = ℚ`, `p = 2`, `cs(ℚ(μ_2)/ℚ)` is all primes and `(ℤ/2)^×` is trivial; more generally a prime above `p` can split completely in `K(μ_p)`. Take `S'` disjoint from `R` and from `S_p`; the count is then right, since `N𝔮 ≡ 1 mod p`.

## R09 (P2) — The `*Needs:*` line of §4.3 cites `ProfiniteCohomology Layer 7 and §14.2`

Lines 676–677. A section sign after a list that opened with a layer, with no roadmap name of its own, is read as possibly this roadmap's section, so the edge to ProfiniteCohomology §14.2 can be lost when the merge order is built. Write `ProfiniteCohomology Layer 7 and ProfiniteCohomology §14.2`.

## C01 — `almostSubset_refl` and `AlmostSubset.trans` ask an implementer for nothing

`almostSubset_refl` closes with `Set.sdiff_self` and Mathlib's `NumberField.Set.hasDirichletDensity_empty` (I ran it); both are the preorder statement of §0.1, not headlines. Mark them as sanity checks of the definition, or leave them to the README.

## C02 — `metadata.toml` has no `core = true`

The roadmap is number theory; ArithmeticGaloisDuality and ClassFieldTheory carry the key.

## C03 — The description and the supplier contracts name suppliers no section needs, and omit one that two sections need

The description lists InverseGaloisAndArithmeticFundamentalGroups §IG.4.3 and ClassFieldTheory Layer 11 as consumed, and the contracts list Layer 11 and ArithmeticGaloisDuality §R02.2.2; no `*Needs:*` line cites them. NumberFieldArithmetic Layers 1 and 2 are needed by §§0.2 and 0.4 and appear in neither. In §3.4 the embedding problem is for `G_{K,S}`; InverseGaloisAndArithmeticFundamentalGroups §IG.4.1 defines proper solutions for the absolute group of a global field, and the notion for a profinite group is ProfiniteProPGroups Layer 5: cite that for the notion.

## C04 — The sketch of §4.1 uses `T ⊇ S_p` without saying so

"finite `T₁ ⊆ T ∖ S` containing `S_p ∖ S`" (line 615) presupposes `S_p ⊆ T`; the source first reduces to that case (Ivanov 2016 line 859). One clause would do.

## C05 — The sketch of Lemma 4.4 does not cover the trivial subgroup

For `H = 1` there is no subgroup of index `p`. The case holds because `δ_L(T₀) = [L : K] δ_K(T₀ ∩ cs(L/K)) ≥ a > 0`; say so, or start the sketch with `H ≠ 1`.

## N01 — "not consulted" in the entry for Ivanov's thesis (References) is a remark about how the text was written; "the statements used are proved in §4.3" says what a reader needs.

## Questions for the author

- Does `S` in "the special case `(L, n, S)`" of §2.5 include the archimedean places? The Conventions say both that every set of places contains `S_∞` and that sets of primes are sets of finite primes, and for a real `L` the class of `H¹(L(μ_{2ʳ})/L, μ_{2ʳ})` can be nonzero at a real place, so the value `ℤ/2` of `Ш²(K_S/L; ℤ/n)` may depend on the reading. I could not read [NSW, Defs. 9.1.5, 9.1.7, Thm. 9.1.9] to settle what "decomposes" requires there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 almost inclusion | `S = T`; finite `S` | `S ∖ S = ∅`, density `0` by Mathlib `hasDirichletDensity_empty` | holds | C01 |
| 0.2 transfer formula | `ℚ(√2)/ℚ`, primes `≡ 3 mod 4` | `p ≡ 7 mod 8`: `m = 2`, density `1/4`; `p ≡ 3 mod 8`: `m = 0`; sum `2·1/4 = 1/2` | agrees with Lemma 2.3 (line 182) | none |
| 0.3 Galois case, Checks | `ℚ(i)`, primes `≡ 1 mod 4`; `Σ ∖ cs` | `2·(1/2) = 1`; `n·0 = 0` against `1 − 1/n` over `K` | Checks true; Shimizu Lemma 4.1 (line 894) covers the `cs` case | none |
| 0.4 Prop. 3.3 (Lean and README) | `M = ℚ(i)`, `L = ℚ(√2)`, `ℚ(i)`; `σ = 1` | `1/2`; `0`; `1/#Gal(M/L₀) > 0` | agrees with line 310; Lean set `{τ fixing L ∩ M}` is `Gal(M/L₀)` | none |
| 0.5 almost Chebotarev | `cs(ℚ(i)/ℚ)` in `ℚ(ζ₈)` | classes `1, 5 mod 8`, two Chebotarev sets | Def. 3.1, Rem. 3.2 (lines 302–309) | none |
| 1.1 definitions (Lean) | `𝓛 = K`; `S = ∅`; `r ≤ 1`; `p = 2` | `λ = 1 + 1/a` gives `b = 1 < λa`; `∅` has no lower bound `> 0`; `r ≤ 1` forces `b < a ≤ b` | determines Def. 2.4 (line 197); wrong model "`δ > 0` at each `L`" excluded by Check of 1.4 | none |
| 1.2 strong ⇒ sharp | `μ_p ⊆ K_S` and not | `K_S(μ_p) ⊆ K_{S∪S_p}`, field `L₀ ⊆ K_S` | holds (line 223) | none |
| 1.3 Lemma 2.7 | both cases of `μ_p` | `L₀(μ_p)`; `N ⊆ 𝓛` cannot contain `μ_p` | holds | none |
| 1.4 Prop. 2.8 (Lean) | (i)⇒(iii) with `L₀ ≠ K` | `liminf_{LL₀} ≤ [L₀ : K]·liminf_L`, so bound `a/[L₀ : K]` | holds with bounds; Lean iff both directions | none |
| 1.5 Cor. 3.4, Checks | `P_{ℚ(μ_p)/ℚ}(σ)`, `σ ≠ 1`, `p` odd | `ℚ_S ∩ ℚ(μ_p) = ℚ`, density `1/(p−1)`; `0` over `ℚ(μ_p)` | persistent, not sharply `p`-stable; lines 341–397 | none |
| 1.6 Prop. 3.8, Checks | `S_3` extension over `ℚ(√−2)`, 3-cycle | `#C(σ)/d = 2/6`, README says `1/6` | Check false in general | R06 |
| 2.1 Lemma 4.2 | `(2,2)`, `A = ℤ/4` | hypothesis holds with `D ⊆ Gal(𝓛/K)`; kernel class not in image | false as written | R02 |
| 2.2 Lemma 4.4 (Lean), 4.3 | `H = 1`; `i = 2`, `ℚ(√5)` | `δ_L(T₀) ≥ a` gives split primes; `Ш² = ℤ/2`, `H²_* = 0` | 4.4 holds; 4.3 false for `i = 2` | R03, C05 |
| 2.3 Thm. 4.1 | trivial `A`, `M/L` of degree `≥ p` | lower bound `p·a` over `M` against upper `b < pa` | holds with bounds (line 475) | none |
| 2.6 Props. 4.9, 4.11, Cor. 4.12 | degree `≥ pᵐ` split extension; non-strict `ε` | `pᵐa > b`; with `≥ ε` use `ε/2` | hold; statements match lines 582–630 | none |
| 3.1 `K_S^R` | `𝔭 ∈ R`; `𝔭 ∉ S` | completion `K_𝔭`; unramified | consistent | R01 (definable) |
| 3.2 sequence | `ℚ(√21)`, `−7`, `T = ∅` | middle group contains `[−7]`, first does not, cokernel `0` | false at real places | R04 |
| 3.3 Thm. 5.3, Rem. 5.4, Ex. 5.6 | `N = M`; `ℚ(μ_p)`, `M = ℚ(μ_{p²})` | `T ≃~ ∅`; `φ_M` ramified at `T`, so cokernel `≠ 0` | Thm. matches line 698; one clause false | R07 |
| 3.5 Lemma 5.10, Thm. 5.9, Prop. 5.11 | `μ_p ⊆ 𝓛` and not | bound from 4.12(ii) needs stability for `𝓛(μ_p)`: given by sharpness | match lines 788–841 | none |
| 3.6 Lemma 5.12 | `K = ℚ`, `p = 2`, `𝔮 = 2` | `#(ℤ/2)^× = 1`; rank `≥ #S' − (r₁+r₂) − #R` off `S_p` | statement holds (line 843); sketch slip | R08 |
| 3.7 Thm. 5.1(A), Checks | `P_{ℚ(μ_p)/ℚ}(σ)` | no `q ≡ 1 mod p` in `S`, so `ℚ_S(p) = ℚ` | matches lines 648–657; Ivanov 2019 line 106–110 | none |
| 3.8 full local groups | `cs(ℚ(i)/ℚ)`, primes `5`, `3` | `S_L ⊃~ cs(ML/L)`; prosolvable with no `ℤ/p` quotient is trivial | follows from (A); Ivanov 2017 Rem. 3.11(iii) (line 340) | R01 |
| 4.1 Thm. 5.1(B) | density one | reduces to the density-one statement | matches lines 658–672 | C04 |
| 4.2 Thm. 5.1(C) | `P_{ℚ(μ_p)/ℚ}(σ)` | `G_{ℚ,S}(p) = 1`, `cd = 0 ≠ 2` | matches lines 673–677; sharpness needed | R01 |
| 4.3 Prop. 5.13 | `𝓛 = K_S(p)`, `S ≃~ P_{M/K}(σ)`, `M ⊆ K_S` | sharp for `𝓛`, `δ_M(S) = 0` | route of (ii) unsupported | R05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 1.1 | ArithmeticDirichletSeries Layer 7 | yes (Dirichlet density) | yes | realised at the pin |
| 0.2 | Chebotarev Layer 10; NumberFieldArithmetic Layer 1 | yes | yes | |
| 0.4 | Chebotarev Layers 2 and 10; NumberFieldArithmetic Layer 2 | yes | yes | |
| 0.5 | Chebotarev Layer 2 | yes | yes | |
| 1.2, 1.6, 3.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | declared at the pin |
| 2.1, 3.1, 3.8 | ArithmeticGaloisRepresentations §2.1 | yes | yes | declared at the pin |
| 2.1 | ArithmeticGaloisDuality §R02.4.2; ProfiniteCohomology Layers 5 and 6 | yes | yes | |
| 2.4 | ArithmeticGaloisDuality §R02.3.4 | yes | yes | `H¹(Gal(F(μ_{pʳ})/F), μ_{pʳ})` |
| 2.5, 3.5 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | possibly infinite `S` |
| 3.1 | ProfiniteProPGroups Layer 3 | yes | yes | |
| 3.2 | ArithmeticGaloisDuality §R02.4.5c | yes (this pull request) | yes, with archimedean conditions | R04 |
| 3.3 | ArithmeticGaloisDuality §R02.4.6 | yes | yes (used in a Check) | |
| 3.4 | InverseGaloisAndArithmeticFundamentalGroups §IG.4.1; ProfiniteCohomology Layer 7 | yes | partly | C03 |
| 3.5 | ProfiniteCohomology Layers 6 and 9 | yes | yes | |
| 3.6 | ClassFieldTheory §13.1; ProfiniteProPGroups Layer 1 | yes | yes | |
| 4.1 | ArithmeticGaloisDuality §R02.3.1a; ProfiniteCohomology §§14.1–14.3; ClassFieldTheory Layer 5 | yes (first two in this pull request) | yes | |
| 4.2 | ArithmeticGaloisDuality §§R02.2.1, R02.4.3–R02.4.4, R02.4.4a; ProfiniteCohomology Layers 7 and 11; ProfiniteProPGroups Layer 6 | yes | yes | |
| 4.3 | ArithmeticGaloisDuality §§R02.2.1, R02.4.4a; ClassFieldTheory Layer 5; ProfiniteCohomology Layer 7 and §14.2 | yes | yes | R09 (form of the citation) |

- Source locators checked against the text: 41 of Ivanov 2016 (arXiv:1309.2800v2, all of §§2–5), Ivanov 2017 Rem. 3.11 (arXiv:1309.3046v1), Ivanov 2019 §1 (arXiv:1309.7853v2), Shimizu 2022 Lemma 4.1 (arXiv:2009.10431v4).
- Library declarations opened at the pin: 19 (the density bounds, `primesAbove`, `under_under`, `under_surjective`, `frobeniusPrimeSet`, the four density theorems, the two contraction lemmas, `maxUnramifiedOutside`, `galoisGroupS`, `decompositionGroup`, `inertiaGroup`, the two dimensions, `isSolvable_algEquiv`, `isPrincipal_map_hilbertClassField`).
- Cross-roadmap citations resolved: 31, on main or at this head; table above.
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: the file's 14 declarations elaborate with `sorry` as the only warning; each elaborated type was compared with its README statement, none lost a binder.
- One-tactic probe: `almostSubset_refl` closes from one Mathlib lemma (C01); the other five theorems do not.
- Downstream use: Thm. 5.1(C), 6 clauses: number field → Mathlib; `S` → `HeightOneSpectrum`; `K_S` → pinned `maxUnramifiedOutside`; sharply `p`-stable → §1.1 `IsSharplyStable`; `p` odd or totally imaginary → Mathlib `IsTotallyComplex`; `cd_p`, `scd_p` → pinned declarations; `K_S^R` for `R ≠ ∅` → §3.1, no Lean definition (R01).
- Downstream use: full local groups (§3.8, from Thm. 5.1(A)), 4 clauses: `cs(M/K) ⊂~ S` → `AlmostSubset`, pinned `frobeniusPrimeSet`; `Q` above `𝔭` → pinned integral closure; `D_Q` → pinned `decompositionGroup`; `Gal(Ω/K_S)` → `fixingSubgroup` of pinned `maxUnramifiedOutside` (R01). Hasse principle (§2.3), 4 clauses: `Ш¹(𝓛/L, T; A)`, `H¹_*`, `L(A)` → §2.1 (README only); `p`-stabilizing → `IsStabilizing`.

Overlap check: read DecompositionGroupsOfNumberFields, NeukirchUchida, ArithmeticGaloisDuality, IdelicReciprocityCountsAndCyclotomicClassGroups, ArithmeticGaloisRepresentations; nothing shared (decomposition groups as such: ArithmeticGaloisRepresentations §2.1; classical Grunwald–Wang: ArithmeticGaloisDuality §R02.4.6; stable sets, `K_S^R` and the stable-set theorems are stated nowhere else).

Source independence: 24 passages compared with 4 sources, none shared beyond formulas and standard names; largest share Ivanov 2016, 59 of about 96 locators; contents compared with Ivanov 2016 (§§2–6): independent — Layers 0 and 1 each draw on its §2 and §3, its §5 is split between Layers 3 and 4, §6 is left out, and the order is forced by the needs of §1.5 (§0.4), §2.2 (§§0.2, 1.1), §3.3 (§2.4) and §4.1 (§§3.5, 3.7). NSW could not be read.

Research link: the headline theorems are those of Ivanov (2016), stated there to extend the density-one theorems of Neukirch–Schmidt–Wingberg; Ivanov (2017) and Shimizu (2022) use them for Neukirch–Uchida theorems for `G_{K,S}` with stable `S`. Rests on the README and on the three texts read.

Scope: mainstream mathematics — Ivanov, Algebra Number Theory 10 (2016) carries every headline (its DOI resolves to the paper read); Shimizu, J. reine angew. Math. 785 (2022) and Neukirch–Schmidt–Wingberg, Springer 2008, as the README gives them; no cited author matches the pull request's author; Layer 0 is stated in Lean on the pinned Chebotarev theorem.

## Not verifiable

- Every [NSW] locator (Prop. 1.6.15, §4.3, Defs. 9.1.2–9.1.7, Props. 9.1.6, 9.1.9, Lemma 9.2.2, Thms. 9.2.3–9.2.8, 9.4.3, §10.1, §10.4, Thms. 10.5.8, 10.5.10, Cor. 10.7.7): the book is paywalled and the author's page did not return the text; Ivanov's citations of the same numbers were read instead.
- Ivanov's thesis (2013), Wingberg (2006), Serre (1964), Jannsen (1982): not fetched; the README uses none of them for a statement it does not derive.
- The numbering of the published versions of Ivanov 2016, Ivanov 2017 and Shimizu 2022 against the arXiv versions read.

Automatic checks set aside as false positives: the four instance bindings inside theorem statements install `NumberField` on an intermediate field, which is a proposition, so no data depends on the choice and the statements are unaffected.

## Source issues

- **Error** in Ivanov 2016 at Lemma 4.3, printed page not read (arXiv v2 p. 10): the source says the inclusion of the Shafarevich–Tate group in the starred group holds for all `i > 0`; it should be for `i = 1` only, since inflation to the local group is not injective in higher degrees; affects nothing.
- **Gap** in Ivanov 2016 at Prop. 5.13 (ii) (arXiv v2 pp. 19–20): the source says sharp `p`-stability for a normal subextension suffices, but its proof applies Thm. 5.1 (A), (B), (C) to `K_S`; it should assume sharp `p`-stability for `K_S/K` as well; affects a stated result.
- **Misprint** in Ivanov 2016 at Ex. 3.10 (arXiv v2 p. 9): the source says the density over every finite subextension is the inverse of the degree; it should be the size of the conjugacy class divided by the degree; affects nothing.
- **Error** in Ivanov 2016 at Rem. 5.4 (ii) (arXiv v2 p. 15): the source says the set `T` of the example is persistent; it should require that the chosen class is not the whole preimage of the class of `σ`; affects nothing.

## For the human reviewers

- Scope evidence rests on arXiv versions and on a DOI lookup for Ivanov 2016; the venues of Shimizu 2022 and Ivanov 2017 are as the README gives them, not opened at the publishers.
- Not tested: [NSW], the second most cited source (27 locators), could not be read, so its wording and contents were not compared.
