<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27457#issuecomment-7506291535 -->
Review (claude) of dbe230f

Verdict: needs_changes

**Source independence:** 16 passages compared with 7 sources, none shared beyond what the mathematics forces; largest share abramovich-temkin-wlodarczyk2024, 34 of about 132 locators; contents compared with abramovich-temkin-wlodarczyk2024 (and with abramovich-quek2024 for Layer 7): independent.

**Research link:** Layers 3–6 are the Rees algebras, centres and weighted blow-ups in which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) state their resolution theorems; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 0 is Brenner–Schröer (2003). Rests on the README's summary and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 7.3 the weak and proper transforms of a principal ideal agree over a field, but not over the "nonzero ring `A`" of 7.1

   7.1 sets Layer 7 over an arbitrary nonzero ring `A`, and 7.3 asks for "equality for principal `I`" (README line 1184), citing Abramovich–Quek, Remark 2.19. The source works over a field (abramovich-quek2024 line 299, `𝔸ⁿ = Spec k[x₁, …, x_n]`), where the equality holds because each `x′_ρ` is a prime element not dividing the transformed generator. Over a ring with zero divisors it fails, so an implementer would be asked to prove a false statement.

   Instance: `A = k[a, c]/(ac)`, `n = 2`, `𝔞 = (x, y)`, `b = 1`, so there is one exceptional ray `u = (1, 1)`, `x = x′u`, `y = y′u`, and the rays with `N_ρ(𝔞) > 0` are `{u}`. Take `I = (f)`, `f = a + c·x`. Its monomials are `1` and `x`, so `N_u(I) = min(0, 1) = 0`, `π⁻¹f = a + c·x′u`, and the weak transform is `(a + c·x′u)`. But `c·(a + c·x′u) = c²x′·u` (as `ac = 0`), so `c²x′` lies in the proper transform `((a + c·x′u) : u^∞)`. It does not lie in `(a + c·x′u)`, even on the chart `x′ ≠ 0`: from `(a + c·x′u)·h = c²x′`, putting `u = 0` gives `a·h(0) = c²x′`, impossible since `c²x′ ≠ 0` modulo `a`. The ring `A` is reduced, so reducedness does not suffice.

   Smallest change: state the equality for a nonzero principal ideal when `A` is a domain (then `x′_ρ` is prime in `A[x′]` and does not divide the generator after removing `x′_ρ^{b_ρ N_ρ(I)}`, and the instance above is excluded), keep the inclusion for every `A`, and add the instance as a negative-control Check.

2. **F02** (P2) In 7.3 the weak transform is written without the set of rays the product runs over, and over all rays the stated inclusion in the proper transform is false

   The proper transform is written with the product over the rays with `N_ρ(𝔞) > 0`; the weak transform is `π⁻¹I·𝒪·∏ x′_ρ^{−b_ρ N_ρ(I)}` with no index (line 1182), while the preceding item on total transforms uses all of `Σ_𝔞(1)`. The two readings give different ideals, and the next sentence ("the weak transform is contained in the proper transform") is true for one only.

   Instance: `𝔞 = (y, z) ⊆ k[x, y, z]`, with one exceptional ray `u = (0, 1, 1)` and `N_{e_x}(𝔞) = 0`; `I = (x)`, with `N_{e_x}(I) = 1`, `N_u(I) = 0`, `π⁻¹I·𝒪 = (x′)`. Over all rays the weak transform is `(x′)·x′⁻¹ = (1)`; over the rays with `N_ρ(𝔞) > 0` it is `(x′)`. The proper transform is `((x′) : u^∞) = (x′)`, which does not contain `(1)`. The source's Definition 2.18 takes the product over the rays with `N_ρ(𝔞) > 0` (abramovich-quek2024 line 648).

   Smallest change: write the product as `∏_{ρ : N_ρ(𝔞) > 0}`, as in the proper transform.

3. **F03** (P2) 7.4 fails for `n = 1`: the Newton polyhedron of `(x)` has no exceptional facet, so the multi-weighted blow-up is `𝔸¹` while `B_{(d)}` is the root stack `[𝔸¹/μ_d]`

   7.4 is stated "for `w ∈ ℤ_{>0}^n`" (line 1196) and its argument begins "`P_𝔞` has one exceptional facet". For `n = 1`, `w = (d)`: `ℓ = d`, `𝔞 = (x^{ℓ/d}) = (x)`, `P_𝔞 = [1, ∞)`, whose normal fan is the single standard ray; `E(𝔞) = ∅`, the group `D(ℤ^{E(𝔞)})` is trivial, `J_Σ = (1)`, and by 7.1 `Bl^{mw}_{𝔞,b}𝔸¹_A = 𝔸¹_A`, with `b = gcd(w) = d` having no ray to sit on. By 6.1 (Checks, `k = 1`) `B_{(d)} = [𝔸¹_u/μ_d]`, which is not `𝔸¹` for `d ≥ 2`. For `n ≥ 2` the facet `Σ a_i w_i = ℓ` is never a coordinate facet (every `w_i > 0`), and the statement holds; I recomputed `w = (2, 4)` (normal `(1, 2)`, `b = 2`) and `w = (3, 2, 2)`.

   Smallest change: assume `n ≥ 2` in 7.4, and say that for `n = 1` the root stack `B_{(d)}` is the generalized multi-weighted blow-up of 7.1 with `b̃ = d` on the standard ray; this agrees with 7.5, whose formula gives `b̃ = d/gcd(d, 1) = d` there. The source's Example 2.10 has the same slip (see Source issues).

4. **F04** (P2) The "unit centre `0` (`k = 0`)" of 6.5 is not what the definitions give for `k = 0`, and the uniqueness of `ℓ` fails there

   The last item of 6.5 says "the unit centre `0` (`k = 0`) has blow-up the identity" (line 1087). With the roadmap's own definitions, `k = 0` gives something else. In 5.1 the valuative ideal of an empty family is a minimum over the empty set, not `0`. In 6.1, which allows `k ≥ 0`, the only monomial is `1`, of weighted degree `0`, so `I_{w,m} = 0` for `m ≥ 1`: the weighted monomial filtration is the zero Rees algebra, whose blow-up is empty by 4.1 ("the zero Rees algebra gives the empty stack"). So "`Bl_Y(J̄)` is `Bl_{x,w}U_i` over each `U_i`" gives `∅` for `k = 0`, not `Y`. The first item's claims also break at `k = 0`: "a unique `ℓ ∈ ℚ_{>0}`" and "`ℓ` is the least positive rational with every `ℓ/a_j` integral" (lines 1070–1075) have no value when there is no `a_j`.

   Smallest change: require `k ≥ 1` in the definition of a centre (the uniqueness of `J̄` and `ℓ` then holds as stated; I rechecked `(x², y³) = (x^{1/3}, y^{1/2})⁶` and `(x^{1/2}, y^{1/2}) = (x, y)^{1/2}`), and state separately that the unit valuative ideal `0 = v(𝒪_Y)` has `R₀ = 𝒪_Y[t]` and blow-up `Y`, as 5.4 already does, without calling it the case `k = 0`. If the resolution roadmap needs the unit ideal to count as a centre, say so as a convention with its own `J̄` and no `ℓ`.

**Summary.** The design is sound in its organisation, its suppliers and its sources: every sampled locator was read in the text and supports the statement, every cited supplier section and library declaration resolves, and no other roadmap owns these objects. Four statements are false in a boundary case or as generalised beyond the source, all in Layers 6 and 7: the equality of weak and proper transforms of a principal ideal over an arbitrary ring (7.3), the weak transform's unstated index set (7.3), the identification of weighted with multi-weighted blow-ups for `n = 1` (7.4), and the "unit centre (`k = 0`)" of 6.5. Each has a one-line repair. There are three small corrections and two format notes, none blocking.

## C01 — `SetLike.GradeZero.instAlgebra` is not the instance that makes `A` an algebra over `A₀`

The Conventions say `A₀ = 𝒜 0` is "an algebra over which `A` is one through `SetLike.GradeZero.instAlgebra`" (line 63; the name recurs in the Needs line of 0.1 and under "From Mathlib"). At the pin that declaration is `Algebra S (A 0)` for `A : ι → Submodule S R` (Mathlib, `Mathlib/Algebra/DirectSum/Internal.lean`): it makes `A₀` an algebra over the base ring. The structure of `R` as an `A 0`-algebra is the unnamed instance `Algebra (A 0) R` in the same file, a few declarations earlier, and it is the one Tau Ceti's `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` uses in `Algebra.FiniteType (𝒜 0) A`. Describe the instance by its type instead of the wrong name.

## C02 — "Tame" in 0.3 and 1.2 is asserted for stacks outside the domain of the supplier's `IsTame`

SchemeAndStackFoundations §1.23 defines `IsTame X` "for an algebraic stack `X` locally of finite presentation over `S` with finite inertia". 0.3 calls `[Spec A/D(M)]` tame for every `M`-graded ring `A` with `M` finite, and 1.2 calls `𝒫roj_X(R)` tame for every graded quasi-coherent algebra `R`; neither is locally of finite presentation in general (take `A` not of finite type over `A₀`). What is proved in both places is true and does not need the hypothesis: the coarse map is cohomologically affine (0.3, first item) and the geometric stabilisers are linearly reductive. Either add "when `A` is of finite presentation over `A₀`" (and the analogue for `R`) to the two sentences that use `IsTame`, or state the conclusion as exactness of the pushforward to the coarse space. 2.3 is unaffected: cyclotomic stacks are locally of finite presentation and separated with finite stabilisers.

## C03 — The four roadmaps named under "Downstream consumers" exist nowhere yet

WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, WeightedBlowUpsPartII and ToroidalEmbeddings are named as roadmaps (lines 1243–1251); none is on main, in the merge order, in an open pull request or among the board's packages. "Scope and ownership" words the same material correctly ("a Part II of this roadmap", "a later logarithmic part", "a future roadmap"). Say in the consumers list that these are planned roadmaps. Two existing neighbours are worth naming for the reader: ResolutionOfSingularitiesCharacteristicZero (on main; marked ideals and ordinary blow-ups, no weighted blow-ups) and ToricWeakFactorization (in the merge order).

## N01 — The fourth headline of the Summary omits the convention for `R = A`

The Summary defines `γ_{R,v}` as "the least `v(g)/m` over the nonzero `g tᵐ ∈ R` with `m ≥ 1`" for every finitely generated graded `R` with `R₀ = A`; for `R = A` there is no such `g`. 5.3 has the convention (`+∞`, forcing `f_n = 0` for `n ≥ 1`); a clause "(`+∞` when there is none)" in the Summary makes the two agree.

## N02 — The plan lists 6.5 among the targets needing the gap on graded algebras over stacks; the README lists 1.5, 3.5 and 4.7

6.5 uses that gap only through 4.7, which its Needs line names. Either list is defensible; make the plan's `neededBy` and the README's "Needed by" say the same.

## Questions for the author

- 6.2 says the slices of 1.2 "need not be regular when some `w_i` is divisible by a residue characteristic". I found a witness away from the exceptional divisor (`Y = 𝔸¹_{𝔽_p}`, `p` odd, `x = a + a^p + a^{p+1}`, `w = (p)`: the slice `𝔽_p[a, u]/(u^p − x)` is singular at `(a, u) = (−1, −1)`, where `x = −1 ≠ 0` and `dx = (1 + a)^p da = 0`), while along `u = 0` the slices I computed were regular. Is this the phenomenon meant? A Check with such an instance would pin the sentence.
- 7.2's Check attributes "stabilisers need not be finite" to Abramovich–Quek, Example 2.11. The computation is correct (the weights `(3, 1)` of `x′` give `{s³t = 1} ≅ 𝔾_m`), but I did not find the statement in the Example itself, which gives the weights only. Is another locator intended, or is the conclusion the roadmap's own?

## Verified sound

**Principles.** No route-specific shortcut (the model of 6.1 is over any base, mixed and positive characteristic are kept and tested), no re-planned roadmap, no algorithm, no copied passage. The layers are named by their mathematics and ordered by their dependency lines (0 → 1 → 2; 3; 1, 3 → 4; 3, 4 → 5; 2–5 → 6; 0, 3, 4, 6 → 7).

**Sources: the seeded sample, all 15 targets read at their locators.**

- 0.1, 0.2, 0.5: Brenner–Schröer, §2 opening paragraph, Lemma 2.1, Definition 2.2 and the text after it, Lemma 2.4 with its proof, Proposition 2.5, Lemma 2.7, Example 2.8, the example before Proposition 3.1, Propositions 3.1, 3.2 (brenner-schroer2003 lines 232–466). All support the statements; the route of 0.1 is the source's, retold.
- 2.1, 2.3: Abramovich–Hassett, Definition 2.1.1 and the text after it, Definition 2.1.2, Lemma 2.1.3, §1.5, Definition 2.3.1, Lemma 2.3.6 (abramovich-hassett2011 lines 134–136, 222–270, 357–405). The roadmap's base `B` is any scheme where the source has finite type; a generalisation, proved here from 1.1.
- 1.2, 4.4, 5.2, 5.4, 6.2, 6.5: Abramovich–Temkin–Włodarczyk, opening of §2, §2.1, Definition 2.2.1 (1)–(3), §2.3, Definition 2.4.1 (1)–(3), Remark 2.4.2, Definition 2.4.3, Lemma 2.4.4, §§3.1–3.6, Definition 3.3.1, the note after it, Lemma 3.4.1 (abramovich-temkin-wlodarczyk2024 lines 373–565). The inverse `μ_{w₁}`-action recorded in the Conventions is as printed in §3.4.
- 1.2, 4.4, 5.4, 6.2: Quek, Definition 2.5, Definition 2.7, Lemma 2.8, Proposition 2.9, Corollary 2.11, Notation 2.12, §4.1 (a)–(e), §§4.2, 4.3, Lemma 4.6 (quek2022 lines 326–560, 785–811, 993). The generalisation from varieties to integral Noetherian (Nagata) schemes is declared in 5.3 and its route checked below.
- 7.2, 7.3, 7.4 (and 0.4, 7.1, 7.5): Abramovich–Quek, §2.1.1, Definition 2.5, Remarks 2.6, 2.9, 2.12, 2.19, 2.21, Examples 2.10, 2.11, 2.15, 2.20, §2.3.1, Definitions 2.13, 2.17, 2.18, Proposition 2.14, Definition 3.1, Lemma 3.2, Remark 3.3, §3.1.1, Remarks 3.9–3.11, Lemma A.1 (abramovich-quek2024 lines 295–336, 423–518, 537–673, 745–750, 902–960, 1174–1200, 2159–2172).
- Routes: Quek–Rydh, Proposition 1.5.1, Proposition 1.6.1 (i), (iii), (vi), Remark 3.2.4; Alper, Theorem 4.16 (i)–(iii) (alper2013 line 721).
- 3.2 has no source locator: it rests on `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, read at the pin (`TauCeti/RingTheory/GradedAlgebra/Veronese.lean`): `∃ e, 0 < e ∧ ∀ e', e ∣ e' → ∀ m ≠ 0, 𝒜 (m * e') = 𝒜 e' ^ m` under `Algebra.FiniteType (𝒜 0) A`, exactly the statement used.

**Adversarial pass (sampled targets, headlines, and every target a finding touches).**

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 submonoid Check | `N = {0} ∪ {a ≥ 1, b ≥ 0} ⊆ ℤ²` | `N` needs every `(1, b)` as generator; `A_N = k + x·k[x, y]`, `x·k[x,y]/x²k[x,y] ≅ x·k[y]` infinite-dimensional | true, tests finite generation | none |
| 0.3 base change of invariants | `ℤ/2` on `ℤ[i]`; `μ₂` on `ℤ[x]` | mod 2: `i ↦ −i = i`, invariants `𝔽₂[ε]/(ε²)` vs `ℤ ⊗ 𝔽₂ = 𝔽₂`; `(𝔽₂[x])₀ = 𝔽₂[x²]` | true | none |
| 0.4 change of group | `ℤ[x^{±1}]`, `deg x = d`; `M = ℤ/2`, `k[r^{±1}]` | `A/(x−1) = ℤ`, `Bμ_d ≅ [𝔾_m/𝔾_m]`; torsion case gives the point `r² = 1` of `𝔾_m` | true; infinite order needed | none |
| 0.5 relevant elements, `ℕ`-graded | degree-0 non-nilpotent `f`; nilpotent `f`; `deg f > 0` | a homogeneous unit of degree `d > 0` in an `ℕ`-graded ring has inverse in degree `−d`, so `1 = 0`; `A_f = 0` is periodic; `f` itself a unit of `A_f`, index `d` | true | none |
| 0.5 separation criterion | doubled origin | two origins lie in no common `D₊(f)`; with the hypothesis the `U × U` cover the product and the diagonal is closed on each | true | none |
| 1.2 stabiliser `μ_e` | degrees `(1, 2)` at `x₀ = 0`; `(2, 3)` generic | `e = 2`; `gcd(2, 3) = 1` | true | none |
| 1.2 finite diagonal | `R_f ⊗_B R_g → R_{fg}[s^{±1}]`, `a ⊗ b ↦ a·b·s^{deg b}` | `(1⊗f)/(f⊗1) ↦ s^d`, `(g⊗1)/(1⊗g) ↦ s^{−e}`; `s`, `s⁻¹` integral, `g⁻¹ = (1 ⊗ g⁻¹)·s^e` | finite | none |
| 1.2, 0.3 "tame" | `R` not of finite presentation | supplier's `IsTame` needs locally finite presentation | carrier mismatch | C02 |
| 1.4 finiteness of `𝒫roj(S) → 𝒫roj(R)` | `R = k[x]`, `S = k[x, y]/(y²)` | `S/R₊S` finite over `S₀`, graded Nakayama: `S` finite over `R` | true | none |
| 2.2 Veronese, gerbe | `(1,2)`, `(2,4)`, `(1,1,2)` | `P(1,2) = Proj k[x₀², x₁] = ℙ¹`; generic stabilisers `μ₂` vs `μ₁`; quadric cone | true | none |
| 2.3 cyclotomic | `Bμ_p/𝔽_p`, `B(ℤ/2)/𝔽₂`, `V(x₀) ⊆ 𝒫(1,2)` | `μ_p` infinitesimal, not étale; `ℤ/2 ≇ μ₂` over `𝔽₂`; `Bμ₂` | true | none |
| 3.1 finite generation Check | `I_n = (x^{⌈√n⌉})` | `⌈√m⌉ + ⌈√n⌉ ≥ ⌈√(m+n)⌉`; `⌈√(rd)⌉ = r⌈√d⌉` fails for large `r` | true | none |
| 3.2 Veronese | `I_n = (x^{⌈n/2⌉})` | `I_{2r} = (x^r) = I₂^r`; `I₂ = (x) ≠ (x²) = I₁²` | true | none |
| 3.3 extended Rees | same; zero and unit algebras | `x′^a u^b = x^a t^{2a−b}` gives all `x^a tⁿ`, `a ≥ ⌈n/2⌉`; `𝒪[u]`; `𝒪[t^{±1}]` | true | none |
| 3.4 finiteness | reduced Nagata `A`, `R ⊆ A[t]` | `A[t] = R[t]` is a reduced finite-type `R`-algebra, `R` Nagata | true; `k[ε]` control `εtⁿ` | none |
| 4.4 strict transform | line `y = 0` in `𝔸²`; `Z ⊆ V(I₁)` | total transform = strict ∪ `ℙ¹`; `I_•𝒪_Z` zero, blow-up `∅` = closure of `∅` | true | none |
| 4.5 coarse space | weights `(1, 2)` | `I_{2r} = (x², y)^r` (odd `a`: `a − 1 + 2b` even, `≥ 2r`); chart `x² = y s` is `A₁` | true | none |
| 4.6 Check | `(x², y³)`, `ℓ = 6` | `(1, 2)`: `1/2 + 2/3 ≥ 1`, and `3·1 + 2·2 = 7 ≥ 6` | agrees with 6.1 | none |
| 5.1 Checks | `(x^{1/2}, y^{1/3})` | `I_γ = (x, y)`; `I_{6γ}`: `a/3 + b/2 ≥ 1` gives `(x³, x²y, y²)`, `xy`: `5/6 < 1` | true; agrees with 6.2 Check | none |
| 5.2 preimage | `x ↦ x²` | `v(x²)/2 = v(x)` | true | none |
| 5.3 integral closure, ring form | `R = A`; `R` not a filtration; `n = 0` | `γ = +∞`, `f tⁿ` integral over a domain iff `f = 0`; `g^e ∈ I_{me} = I_e^m` gives `v(g)/m ≥ v(I_e)/e`; `v(f₀) ≥ 0` always | true as stated | N01 |
| 5.4 flat vs smooth | `k[X², Y²] ⊆ k[X, Y]`; normal `Y`, `I = (f)` | `(X², Y²)` is the maximal ideal below, not closed above (`XY`); `I_{m v(f)} = (f^m)` | true | none |
| 6.1 model | `k = 0`; `k = 1`; `(1, 2)/𝔽₂`; `cw` | zero Rees algebra, `B_w = ∅`; `[𝔸¹/μ_w]`; `μ₂` non-étale; `cw·b ≥ m ⇔ w·b ≥ ⌈m/c⌉` | true | none |
| 6.2 Tor vanishing | `x₂` a unit at `y` | Koszul complex acyclic when a member is a unit; prime filtration of `ℤ[X]/J` with quotients `ℤ[X]/(X_T)` | true | none |
| 6.2 perfectness Check | `𝔽_p(s)[a]`, `x = a^p − s`, `w = (p)` | all partials of `a^p − s − u^p x′` vanish at `u = 0`; mod `u`: `κ(s^{1/p})[x′^{±1}]` regular | true | none |
| 6.5 `J = J̄^ℓ` | `(x², y³)`; `(x^{1/2}, y^{1/2})`; `k = 0` | `ℓ = 6`, `w = (3, 2)`; `ℓ = 1/2`, `w = (1, 1)`; no `a_j`: `ℓ` undetermined, blow-up `∅` by 6.1 and 4.1 | false at `k = 0` | R04 |
| 6.5 non-centre Check | `v(y² − x³)` | order along the curve: `v(f) = 1`, `min a_i v(x_i) = 0` | true | none |
| 7.1 examples | `(x², y³, z³)`; `(x², y²z, z³)` | `u = (3, 2, 2)`, `N = 6`; `u₂ = (1, 0, 2)`: values `2, 2, 6`, `N = 2` | true | none |
| 7.2 infinite stabiliser | chart of vertex `(2, 0, 0)` | rays `e_y, e_z, u₁, u₂`; `x′` of weight `(3, 1)`: `{s³t = 1} ≅ 𝔾_m` | true | none |
| 7.2 degree-zero part | general `b` | monomials `β^∨(m)` with `b_ρ⟨m, u_ρ⟩ ≥ 0` on `σ(1)`: `σ^∨ ∩ ℤⁿ`, independent of `b` | true | none |
| 7.3 principal `I` | `A = k[a, c]/(ac)`, `f = a + cx` | `c²x′ ∈ (f′ : u^∞) ∖ (f′)` | false over non-domains | R01 |
| 7.3 weak ⊆ proper | `𝔞 = (y, z)`, `I = (x)` | all rays: `(1)`; exceptional-type rays: `(x′)`; proper `(x′)` | depends on the index set | R02 |
| 7.3 Check | `x² + z` | `u₁²u₂²(x′²u₁⁴ + z′)` | as in the source | none |
| 7.4 | `n = 1`, `w = (2)`; `w = (2, 4)` | `𝔸¹` vs `[𝔸¹/μ₂]`; normal `(1, 2)`, `b = 2` | false for `n = 1` | R03 |
| 7.5 Check | `(x², y³)^{1/6}` | `b̃_u = 6/gcd(6, 6) = 1`; standard rays `6/gcd(6, 0) = 1` | true | none |
| Conventions: twist | `𝒫(d)` | `x ∈ R(d)₀` trivialises `𝒪(d)`; matches EquivariantIntersectionTheory, Conventions 3 (`A(1)_n = A_{n+1}`) | consistent | none |
| Conventions: Rees variable | chart `x′₁ = 1` | `u` of weight `−1`: `ζ·u = ζ⁻¹u`; ATW print the inverse | consistent | none |

**Duplication audit.** Library names opened at the pins and found with the stated namespaces: Mathlib `MvPolynomial.weightedGradedAlgebra` (a `def`), `weightedHomogeneousSubmodule`, `HomogeneousLocalization.Away`, `AddSubgroup.FiniteIndex`, `DirectSum.Decomposition`, `reesAlgebra`, `IsLocalization.integralClosure`, `TensorProduct.toIntegralClosure_bijective_of_smooth`, `Polynomial.isIntegral_iff_isIntegral_coeff`, `AlgebraicGeometry.Scheme.Hom.normalization`, `AlgebraicGeometry.Flat`, `IsRegularLocalRing`; Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`, `GradedQuasicoherentAlgebra`, `TauCeti.AlgebraicGeometry.gradedRelativeSpec`, `CategoryTheory.CommMon.relativeSpec`, `relativeProj`, `relativeProjToBase`, `relativeProjTwistingSheaf`, `isProper_relativeProjToBase`, `AlgebraicGeometry.Proj.isPullback_baseChange`, `IdealSheafData.reesAlgebra`, `blowup`, `blowupToBase`, `isEffectiveCartier_comap_blowupToBase`, `TauCeti.coeffSubalgebra`, `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, `TauCeti.puncturedAffineSpace`, `TauCeti.Comodule.isInternal_weightSpace`, `TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`, `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.starSubdivisionAlong`. One wrong name: C01. Neither library has a stack-theoretic Proj, weighted projective stacks, Rees algebras of filtrations of ideal sheaves, valuative ideals or multi-weighted blow-ups; nothing is restated.

By object, across the roadmaps on main and the open roadmap pull requests whose files were available: no roadmap states weighted blow-ups, the stack-theoretic Proj, weighted projective stacks, cyclotomic stacks, idealistic exponents or multi-weighted blow-ups. ResolutionOfSingularitiesCharacteristicZero (main) works with marked ideals and ordinary blow-ups; HyperellipticCurves §0.2, NeronModelsAndSemistableAbelianVarieties §4.8 and HypergeometricMotives §6.3 build particular weighted projective schemes, which 2.2 records as Checks. No open pull request changes this roadmap, drops an id it cites, or defines one it cites by a revision's numbering only.

Overlap check: read EquivariantIntersectionTheory, SchemeAndStackFoundations, StackPointsAndResidualGerbes, ConeComplexesAndSubdivisions; shared objects and owners: degrees of homogeneous units and the grading/action convention (EquivariantIntersectionTheory §0.1, Conventions 2–3; cited, with a declared gap for general `M`), quotient and root stacks, coarse spaces, tame stacks, relative Proj (SchemeAndStackFoundations §§0.3, 1.21, 1.23; cited), star subdivisions, index formula and normal fans (ConeComplexesAndSubdivisions §§3.2, 3.3, 7.1, 7.2; cited); nothing owned twice.

**Supplier-order audit.** The dependency check reports:

    candidate: WeightedBlowUps is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 200 edges, 0 problem(s)

Resolved against the suppliers as they are now: SchemeAndStackFoundations §§0.3 (`relativeProj_veronese`; the Check on `𝒪_S[T]` in degree two), 0.20, 1.13, 1.15–1.23 (`StackInGroupoids.ofSheaf`, `UniversallyClosedStack`, `IsProperStack` with `.baseChange`, `SmoothLocal`, `stack_presentation`, `setoid_criterion`, `actionQuotient`, `quotientStack_algebraic`, `rootStack`, `QCoh.presentationEquiv`, `IsCoarseModuliSpace`, `IsTame.geometric_fibres`, `finite_quotient_coarse`, and the Checks on `ℤ[i]`, `[𝔸¹/𝔾_m]`, `μ_p`, the square root stack), 1.22a, 4.11; EquivariantIntersectionTheory Conventions 2–3, §§0.1, 0.3, 1.1, 1.4, 3.2; GroupSchemesOverABase §§1.1, 1.4, 1.6; AlgebraicVectorBundles §4.1; AlgebraicModuliForArithmeticGeometry §4.1 (`relativeGerbe`); FunctionFieldArithmeticPartII §2.1; GroebnerGeometry §4.2; DerivedDeRhamCohomology §1.16; WeilConjectures §6.2 (base change, the support criterion for properness); AdicCoefficientsAndComparisonsPartII §§PA.1.1–PA.1.5 (1.2–1.4 are numbered items under the heading of 1.1); IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4 (which includes finitely generated graded subalgebras of `R[t]`), 12.10; ConeComplexesAndSubdivisions §§1.4, 3.1–3.3, 7.1, 7.2 ("Ideals of the dual monoid"); LocalUniformization §§1.1, 1.2 (the truncation clause), at its accepted design. Every supplier is on main or earlier in the merge order; no upward edge, no cycle. The two names the automatic resolver could not find (`StackInGroupoids.ofSheaf`, `IsTame.geometric_fibres`) are proposed names of SchemeAndStackFoundations §§1.18 and 1.23, where I read them.

**Declared gaps.** All three are precise, minimal and declared in both files with the same slug. `ssf-finite-flat-quotient-coarse`: §1.23 states `finite_quotient_coarse` "for a finite group `G`" only; `μ_d` is not constant. `ssf-graded-algebras-on-stacks`: §1.22 has `Stacks.QCoh` without algebra objects. `eit-m-graded-unit-degrees`: §0.1 has `homogeneousUnitDegrees 𝒜 : AddSubgroup ℤ`.

**Completeness.** Every target has hypotheses, a locator or a library route, and a Needs line; the Needs lines list what the statements and routes use. Checks: all recomputed ones are true and discriminate (rows above); none found vacuous.

**Lean form.** A design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated. The README says the acceptance test will state the ring- and scheme-level headlines; of the four headlines, the first (Noetherian multigraded rings) and the ring form of the fourth are statable on Mathlib carriers alone, and the package stage should state them.

- Downstream use: the blow-up of a reduced centre on a smooth Deligne–Mumford stack (the definition the planned weighted-resolution roadmap needs; README "Downstream consumers"), 7 clauses: Deligne–Mumford stack → SchemeAndStackFoundations §1.19; centre on a stack → 6.5 (family on étale covers); regular parameters and weights → 6.2; Rees algebra of the centre, compatible under étale maps → 5.3, 5.4, 6.2; graded algebra on the stack → gap `ssf-graded-algebras-on-stacks`; `𝒫roj` and blow-up over the stack → 1.5, 4.7; smooth result, invertible exceptional ideal, coarse space → 6.2, 6.3. The clause "which `k`" is the subject of R04.
- Downstream use: the coarse space of `𝒫roj_X(I_•)` is `Bl_{I_d}X` for `e ∣ d` (Summary, headline 2), 5 clauses: Rees algebra → 3.1; `𝒫roj` → 1.1; coarse moduli space → SchemeAndStackFoundations §1.23 with gap `ssf-finite-flat-quotient-coarse`; `e` → 3.2 (Tau Ceti `exists_grade_mul_eq_pow`); blow-up → Tau Ceti `IdealSheafData.blowup`.
- Downstream use: integral closure by valuations, ring form (Summary, headline 4), 5 clauses: domain and fraction field → Mathlib; graded subalgebra of `A[t]` with `R₀ = A` → Mathlib `Polynomial`, Tau Ceti `coeffSubalgebra`; integrality → Mathlib `IsIntegral`; valuation rings `V ⊇ A` → Mathlib `ValuationSubring`; `v(f_n) ≥ n·γ_{R,v}` → statable without rational value groups as `m·v(f_n) ≥ n·v(g)` for all nonzero `g tᵐ ∈ R`, `m ≥ 1` (the empty case is N01).

**Copyright and arrangement.** Largest share of locators: Abramovich–Temkin–Włodarczyk (34 of about 132; Quek 31, Abramovich–Quek 30). Its contents (§2: Zariski–Riemann spaces, valuative ideals, idealistic exponents, centres; §3: graded algebras and Proj, Rees algebras, local equations, toric description) do not map onto the layers: the roadmap puts the Proj before the valuative material, splits §2 between Layers 5 and 6.5, and takes Layers 0–2 from other sources. Layer 7 draws on Abramovich–Quek §§2.1–2.3, 3.1 in a different order (7.4 is its §2.2, after 7.3) and with §2.1 split in two; the heading of 7.3 coincides with the title of the source's §2.3, four ordinary words. The closest wording is the definition of a centre in 6.5 beside Definition 2.4.1 (1) (abramovich-temkin-wlodarczyk2024 line 433): the same quantifier structure, which the definition forces, with about ten words in common. No table, figure or list is taken over.

Source independence: 16 passages compared with 7 sources, none shared beyond what the mathematics forces; largest share abramovich-temkin-wlodarczyk2024, 34 of about 132 locators; contents compared with abramovich-temkin-wlodarczyk2024 (and with abramovich-quek2024 for Layer 7): independent.

Research link: Layers 3–6 are the Rees algebras, centres and weighted blow-ups in which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) state their resolution theorems; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 0 is Brenner–Schröer (2003). Rests on the README's summary and on the sources read.

## Not verifiable

- Olsson, *Algebraic Spaces and Stacks*, §10.2.7; Mumford–Fogarty–Kirwan, Definition 0.6, Theorem 1.1, Amplification 1.3; Włodarczyk (2023): recorded as uncertified, cited for attribution only; not read. No target rests on them (Brenner–Schröer cite the GIT statements at the places the README names).
- Elaboration: not available in this lane, and a design has no Lean file.
- Ownership against open pull requests was checked for the roadmaps whose files were available and by search over all open heads; the search tool's output for multi-roadmap pull requests could not be attributed to single roadmaps, so those were checked on main instead.
- The published numbering of Brenner–Schröer was not compared with the arXiv numbering the README cites (the manifest says so).

## Source issues

- **Gap** in abramovich-quek2024 at Example 2.10, printed p. 10: the source says the weighted blow-up of affine `n`-space with any positive weights is the multi-weighted blow-up along `(x_i^{ℓ/w_i})` with `b = gcd(w)` on the one exceptional ray; it should be restricted to `n ≥ 2`, since for `n = 1` there is no exceptional ray and the root stack needs the generalized form of Remark 2.9; affects a stated result.

## For the human reviewers

- Scope: the routes of 1.1–1.4, 3.3 and 4.2 cite Quek–Rydh, "Weighted blow-ups", an unpublished manuscript (2022) on an author's page; the README writes the routes out and excludes the manuscript's §§4–5 from scope. All headline statements have refereed sources.
- Licence: every text read is recorded as operator-local in `packages/WeightedBlowUps/sources.toml`; three works are uncertified and cited by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dbe230ff3305e74be74838da5ff07eb4ac3621ef", "job": "REV-DESIGN-WeightedBlowUps", "model": "fable", "worker": "chris-x26"} -->
