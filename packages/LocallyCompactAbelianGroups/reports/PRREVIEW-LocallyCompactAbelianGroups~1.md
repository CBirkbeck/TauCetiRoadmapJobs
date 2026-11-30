# Review of LocallyCompactAbelianGroups (pull request #3280 at 7432f87)

**Verdict:** needs changes

**Summary.** I checked every theorem, Check and worked example of the README, and found no false statement. Changes are needed for four findings. First, the README relies on nine Tau Ceti declarations that do not exist in the pinned Tau Ceti: the no-small-subgroups notion and its API, two Lie-group results, a torus-character comparison and a uniform-lattice predicate. As written, §0.4, the Lie clauses of §§2.1 and 2.5, and comparisons in §§1.1 and 4.5 rest on suppliers that do not exist. The other three findings are in `Suggested.lean`: it has a `set_option`, it has `sorry` in the proof fields of three definitions, and it leaves out or narrows several summary headlines that can be stated at the pins (approximation by elementary groups, compatibility of dual measures, the covolume form of Poisson summation, and the general splitting statements). There are also eight small corrections and four format notes. The human reviewers need to decide on the sources that could not be read, which include Hewitt–Ross, the source with the most locators.

## R01 (P1) — Nine Tau Ceti declarations that the README cites as existing are absent from the pinned Tau Ceti

Because of this, §0.4 builds on a supplier that does not exist. Its "Prove in addition" leaves the definition of no small subgroups, and its permanence under subgroups, products, discrete groups and normed groups, owned by nobody. The step (5 ⇒ 1) of §2.5 and the compact-Lie remark of §2.1 rest on two absent theorems, and §1.1 (line 464) and §4.5 (line 1387) compare with absent declarations. The Conventions sentence "Declarations cited as Tau Ceti's exist in the Tau Ceti library" (line 173) and the scope sentence at lines 1459–1461 are false at the pin.

None of these names occurs anywhere in the pinned Tau Ceti (rev 2fd255d): `TauCeti.HasNoSmallSubgroups`, `HasNoSmallSubgroups.subgroup`, `hasNoSmallSubgroups_prod_iff`, `hasNoSmallSubgroups_of_discreteTopology`, `hasNoSmallAddSubgroups_of_normedAddCommGroup`, `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`, `TauCeti.Lie.tfae_hasNoSmallSubgroups_compact`, `TauCeti.finiteProductCircleCharacters` and `Subgroup.IsUniformLattice`. The five files the contracts name for them (lines 1515–1523) do not exist: `Topology/Algebra/Group/NoSmallSubgroups.lean`, `Geometry/Lie/NoSmallSubgroups.lean`, `Geometry/Lie/CompactUnitary.lean`, `Analysis/Fourier/Pontryagin/Torus.lean` and `MeasureTheory/Group/Lattice.lean`. `Suggested.lean` itself says the notion "is not in the Tau Ceti revision this repository pins". No roadmap on main or in an open pull request owns these results.

The smallest repair is to own them here. In §0.4, state the definition (which `Suggested.lean` already declares) and the four basic facts as targets. Add "a finite-dimensional real Lie group has no small subgroups" as a target of §2.5, or else drop clause (5) and §2.1's Lie remark. In §4.5, use the prose definition of a uniform lattice that the section already gives, and drop the comparison with the absent predicate. Drop the comparison with `finiteProductCircleCharacters`, or state it. Then remove these names from the Tau Ceti contract and correct lines 173 and 1459–1461.

## R02 (P2) — `Suggested.lean` contains `set_option autoImplicit false` (line 52)

The acceptance test must elaborate under the default options, and no `set_option` of any kind is allowed. The line is not needed: with it deleted, and the repairs of R03 and N01 applied, the file elaborates with only `sorry` warnings (65 of them). The fix is to delete the line.

## R03 (P2) — Three definitions of `Suggested.lean` have `sorry` in their proof fields

`compactElements` (line 177), `annihilator` (lines 209–210) and `coannihilator` (lines 216–217) depend on `sorryAx`, so every statement about annihilators or compact elements depends on an unproved definition. A definition's body must be complete. All five fields have short proofs, which I checked at the pins:

```lean
-- annihilator
  mul_mem' := fun {a b} ha hb x hx => by
    rw [show (a * b) x = a x * b x from rfl, ha x hx, hb x hx, one_mul]
  inv_mem' := fun {a} ha x hx => by
    rw [show a⁻¹ x = (a x)⁻¹ from rfl, ha x hx, inv_one]
-- coannihilator
  mul_mem' := fun ha hb χ hχ => by rw [map_mul, ha χ hχ, hb χ hχ, one_mul]
  inv_mem' := fun ha χ hχ => by rw [map_inv, ha χ hχ, inv_one]
-- compactElements
  mul_mem' := fun ⟨K₁, h₁, hx⟩ ⟨K₂, h₂, hy⟩ => ⟨K₁ ⊔ K₂,
    by rw [Subgroup.normal_mul]; exact h₁.mul h₂,
    Subgroup.mul_mem _ (Subgroup.mem_sup_left hx) (Subgroup.mem_sup_right hy)⟩
```

## R04 (P2) — Headlines of the summary that are statable at the pins are absent from `Suggested.lean` or stated only in a special case

The acceptance test leaves out results that the summary presents as the roadmap's theorems. The module docstring (lines 48–49) lists the omissions without naming a missing carrier, and in fact none is missing:

- **Approximation by elementary groups (§2.7, summary lines 36–38).** It is absent, although `IsElementary` and `IsCompactlyGeneratedGroup` are declared. The following elaborates at the pins:

  ```lean
  theorem exists_isElementary_quotient [LocallyCompactSpace G] [T2Space G]
      (hG : IsCompactlyGeneratedGroup G) {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
      ∃ N : Subgroup G, IsCompact (N : Set G) ∧ (N : Set G) ⊆ U ∧ IsElementary (G ⧸ N)
  ```

- **Compatibility of the dual measures (§4.4, summary lines 45–47).** It is absent. A form elaborates at the pins with these hypotheses: `IsDualHaar μG νG`, `IsDualHaar μH νH` and `IsDualHaar μQ νQ`; a measure on `annihilator (H : Set G)` whose image under `Subtype.val` is the image of `νQ` under `PontryaginDual.map (quotientMap H)`; and a measure on `PontryaginDual G ⧸ annihilator (H : Set G)` whose image under the `QuotientGroup.lift` of `PontryaginDual.map (inclusion H)` is `νH`. Its conclusion is `IsWeilCompatible (annihilator (H : Set G)) νG _ _`.
- **The lattice form with the covolume factor (§4.5, summary lines 50–51).** It is absent. With `[DiscreteTopology H] [CompactSpace (G ⧸ H)]`, `IsWeilCompatible H μG Measure.count μQ`, summability of the transform on the dual of `G ⧸ H`, absolute convergence and continuity of the left side, the identity of line 1380 elaborates with `tsum` and the total mass of `μQ`.
- **Splittings (§2.3, summary lines 38–41).** These are stated only in special cases. `exists_complement_of_real` covers `V ≃ₜ* ℝ^n`, where the summary and §2.3 claim `ℝ^n × 𝕋^I`. `exists_section_real` covers open surjections onto `ℝ`, where the summary claims `ℝ^n × ℤ^k`. Both general forms are statable with `Multiplicative (Fin n → ℝ) × (I → Circle)` and `Multiplicative (Fin n → ℝ) × Multiplicative (Fin k → ℤ)`.

The repair is to state these, or say in the docstring exactly what each lacks. The docstring's "§1.7 (restricted products and projective limits)" should also say that the projective-limit embedding is stated (`isClosedEmbedding_pi_mk_of_directed`).

## C01 — `IsMonothetic` (line 85) is declared, but no statement uses it

§3.3 is not stated, so the definition does no work in the acceptance test. You could either state a §3.3 headline with it (for example, that a compact connected metrizable LCA group is monothetic) or remove it.

## C02 — Four declarations of `Suggested.lean` hold by unfolding the definitions

So they ask an implementer for nothing. On a copy of the file:

- `subset_coannihilator_iff` closes with `exact ⟨fun h _ hχ _ hx => h hx _ hχ, fun h _ hx _ hχ => h hχ _ hx⟩`.
- `isCompactlyGeneratedGroup_iff_fg` closes with one `simp [IsCompactlyGeneratedGroup, Group.fg_iff, isCompact_iff_finite, and_comm]`.
- `ker_map_subtype` and `ker_map_eq_annihilator_range` each close with `ext χ` and one `exact` term built from `DFunLike.congr_fun` and `PontryaginDual.ext`.

Mark them as sanity checks, or leave them to the README as targets.

## C03 — Several items of §0.1 are already in Mathlib and are restated as targets

- "an injective `f` is strict iff it is an embedding": Mathlib's `Topology.isEmbedding_iff_isStrictMap_injective`.
- "a surjective `f` is strict iff …": `Topology.isQuotientMap_iff_isStrictMap_surjective`, together with `MonoidHom.isStrictMap_iff_isOpenQuotientMap_rangeRestrict` for "strict iff open onto the range".
- "compact `G` ⇒ strict": `IsClosedMap.isStrictMap`.
- "`G → G ⧸ H` is a closed map for compact `H`": `QuotientGroup.isClosedMap_coe` (`Mathlib/Topology/Algebra/Group/Quotient.lean:156`).

Cite these, and keep only properness and the locally compact statements as targets.

## C04 — `isClosedEmbedding_pi_mk_of_directed` is narrower than its README statement

§1.7 (lines 683–688) states it for a Hausdorff group "not necessarily commutative", with compact normal subgroups. The Lean statement sits in `section Commutative`. You could move it to the noncommutative section with `[∀ i, (K i).Normal]`, or narrow the README.

## C05 — The §4.5 Check on `ℤ/2` (lines 1407–1409) points at a different group in HilbertModules/HeisenbergImprimitivity

That roadmap's §2.3 Check is for `M = ℤ/2` and phase space `G = M × M̂` of order 4, with each point of mass 1/2, which is not "`G = ℤ/2` … of total mass 1". The Check also says "with counting measures" and then uses the measure of mass 1. Suggested wording: "`H = G` with counting measure on `H`: `c = 1/2` when `G` carries the measure of total mass 1 (each point of mass 1/2, as for the phase measure in HeisenbergImprimitivity §2.3's Check), and `c = 1` for counting measure on `G`."

## C06 — The Bruhat locator of §2.7 (line 1045) misses the section that states the elementary pairs

Bruhat's §§1–2 treat compact normal subgroups with Lie quotient in an arbitrary locally compact group. The pairs `(k, Γ)` with `Γ` open and generated by a compact neighbourhood and `Γ/k` of the form `ℝ^a × 𝕋^b × ℤ^c × F` are in §9, pp. 60–61 (bruhat1961 lines 766–781). This is also the locator for the Downstream consumers sentence at line 1427. Add "§9".

## C07 — §§0.4, 0.6, 4.2 and 4.5 carry no source locator

Their targets cannot be checked against any text. For example, the double-dual statement of §4.2 and the "groups locally isomorphic to a vector group" of §0.6 have none. Add one per section.

## C08 — The description's sentence "`Suggested.lean` states the definitions and headline theorems against the pinned Mathlib and builds" overstates the head

The head omits the headlines listed in R04 and carries a `set_option` and `sorry` proof fields. After the repairs it would read correctly. Until then: "`Suggested.lean` states the definitions and the headline theorems other than §§2.7, 4.4 and 4.5, against the pinned Mathlib, and builds."

## N01 — The thirteen `public import Mathlib.<submodule>` lines (3–15) should be the single line `public import Mathlib`

With that line the file elaborates unchanged.

## N02 — 59 of the 79 declarations of `Suggested.lean` are named nowhere in the README

For example, `isStrictMap_map_iff`, `hasNoSmallSubgroups_iff_real_torus_discrete` and `existsUnique_isDualHaar` are not named. The docstrings give the README section, but a reader of the README cannot find the formal statement by name. Name each declaration at its item.

## N03 — The Lean name `IsCompactElement` (line 81) is Mathlib's root-level name for compact elements of a lattice

The README avoids the same clash for compactly generated groups (lines 238–239). A Tau Ceti declaration under this name would collide, so a distinct name such as `IsCompactGroupElement` would avoid it.

## N04 — §2.2 (lines 808–809) says "This is the order of Rudin, Ch. 2 and of Deitmar–Echterhoff, Ch. 3–4"

That presents the plan as a source's order, although the paragraph already justifies it by dependencies. Suggested wording: "Rudin, Ch. 2, and Deitmar–Echterhoff, Ch. 3–4, take the same route."

## Questions for the author

- Were the locators into Rudin (Thms 2.1.2, 2.1.4 and 2.4.1), Deitmar–Echterhoff (Prop. 3.6.1, Thm 3.6.3 and Cor. 4.2.5–4.2.6), Hewitt–Ross, Morris and Armacost checked against the books after they were written from memory, as the description says? No legal copy of any of them was available to me.

## Verified sound

| Target | Instance | Side A (computed) | Side B (computed) | Result |
|---|---|---|---|---|
| 0.2 `isCompactlyGeneratedGroup_iff_fg` | discrete `ℚ`; `ℤ^n` | compact = finite, none generates `ℚ`; `{e_i}` generates `ℤ^n` | `ℚ` not f.g.; `ℤ^n` f.g. | true; one `simp` closes it (C02) |
| 0.2 `exists_openSubgroup_…` | `ℚ_p`, `C = p^(-3)ℤ_p` | `U = p^(-3)ℤ_p` open, compact, self-generating | `C ⊆ U` | true |
| 0.3 Weil's lemma | `a = 1 ∈ ℝ`; `a ∈ 𝕋` | `ℤ ↪ ℝ` closed embedding | closure in `𝕋` compact | disjunction holds both ways |
| 0.4 quotient by discrete `D` | `ℝ/ℤ`; `(ℤ_p × ℝ)/(0 × ℤ)` | `ℝ`, `𝕋` both NSS | `ℤ_p × ℝ`, `ℤ_p × 𝕋` both have small subgroups | iff holds; T2 not even needed |
| 0.5 closed subgroups of `ℝ²` | `ℤ×ℝ`, `ℤ²`, diagonal, `ℤ×0` | `(a,b)=(1,1),(0,2),(1,0),(0,1)` | quotients `𝕋, 𝕋², ℝ, 𝕋×ℝ`; `a+b+c=2` each | true |
| 0.6 local iso to vector group | `L=ℝ×ℤ`, `D=⟨(1,1)⟩` | `L/D≅ℝ`: `p=1,q=0` | `a=1,b=0,Δ≅ℤ`, `a+b=1` | true |
| 0.7 discrete free cocompact `N` | `ℝ×ℤ×𝕋`; `𝕋` | `N=ℤ×ℤ×1`, `n=2`; `N=1` | `G/N≅𝕋×1×𝕋`, `𝕋`: compact | true |
| 1.2 bi-annihilator | `ℚ ≤ ℝ` | `ℚ^⊥ = 1`, `(ℚ^⊥)_⊥ = ℝ` | closure of `ℚ` = `ℝ` | true; closure needed |
| 1.2 intersections | `ℤ, √2ℤ ≤ ℝ` | `(ℤ∩√2ℤ)^⊥ = ℝ` | `2πℤ + √2πℤ` dense, closure `ℝ` | true |
| 1.3 dual of quotient | `ℝ/ℤ`; `ℝ/ℚ` | `{x↦e^(2πikx)}`; trivial | `2πℤ = ℤ^⊥`; `ℚ^⊥ = 1` | true without closedness, as Lean states |
| 1.4 extension | `H=2ℤ/4 ≤ ℤ/4`, `χ(2)=−1` | extensions `χ(1)=±i`: 2 | `|H^⊥| = 2` | coset of `H^⊥`: true |
| 1.4 restriction open onto | `ℤ ≤ ℝ` | `γ_y ↦ e^(iy)`, open surjection | kernel `2πℤ = ℤ^⊥` | true |
| 1.5 compact/open | `ℤ ≤ ℝ`; `ℚ_p ⊇ p^aℤ_p` | `ℤ` neither; `p^aℤ_p` both | `2πℤ` neither; `p^(−a)ℤ_p` both | true; closedness needed (`ℚ ≤ ℝ`) |
| 1.6 `isStrictMap_map_iff` | `n↦e^(in)`; `Circle.exp` | not strict; strict | dual `k↦e^(ik)` not strict; `k↦k` strict | iff holds |
| 1.6 `isSES_map` | `ℤ→ℝ→𝕋`, `2πn`, exp | IsSES | dual `ℤ→ℝ→𝕋`, `k↦k`, `y↦e^(2πiy)`: IsSES | true |
| 1.6 strictness of `g` needed | `A=1`, `B=ℝ_d`, `C=ℝ`, `g=id` | `MulExact f g` holds | dual `ℝ→(ℝ_d)^` not onto, exactness fails | Check true |
| 1.7 projective limit | `ℤ_p`, `K_n=p^nℤ_p`; `ι=∅` | closed embedding into `∏ℤ/p^n`; `⨅∅=⊤=⊥` forces `G=1` | range = compatible families; point | true |
| 1.7 directed union | `ℚ_p = ⋃ p^(−n)ℤ_p` | `Ĝ≅ℚ_p` | closed in `∏ ℚ_p/p^nℤ_p` | true |
| 1.8 metrizable ↔ σ-compact dual | `ℝ_d` | metrizable: yes; σ-compact: no | dual compact: σ-compact yes; metrizable no | both iffs hold |
| 2.1 NSS ↔ f.g. dual | `ℤ_p`; `𝕋×ℤ/2` | small subgroups; NSS | `ℤ[1/p]/ℤ` not f.g.; `ℤ×ℤ/2` f.g. | true |
| 2.2 principal structure | `ℝ^×`; `ℚ_p` | `a=1,b=0,K={±1}` | `ℚ_p` not compactly generated: compact elements all, not compact | true |
| 2.3 `ker_eq_compactElements_of_isProperMap` | `ℝ×𝕋→ℝ` | `ker = 0×𝕋` | compact elements `0×𝕋` | true |
| 2.4 `ℝ^a × G₁` | `ℂ^×`; `ℝ`; `ℚ_p` | `a=1,G₁=𝕋`; `a=1,G₁=1`; `a=0,K=ℤ_p` | `ℝ` has no compact open subgroup, so `a=0` impossible | true, contentful |
| 2.5 NSS classification | `ℝ_d`; `ℝ×ℤ` | `m=n=0, D=ℝ_d`; `m=1,n=0,D≅ℤ` | duals compact; `ℝ×𝕋` gen. by `[−1,1]×𝕋` | true |
| 2.6 classification | `ℤ/4` vs `(ℤ/2)²`; `ℝ×𝕋` vs `ℝ²` | `F≄F'`; `(1,1)` | not isomorphic; `(2,0)` | true |
| 2.6 subgroup/quotient ranks | `ℤ×ℝ ≤ ℝ²`; `⟨(1,1)⟩ ≤ ℝ×ℤ` | `a'=b'=1`, `G/H≅𝕋`; `G/H≅ℝ` | `(a'',b'')=(0,0)`; `(1,0)`, `b''<b` | bounds hold |
| 2.7 approximation (not in Lean) | `Γ=ℤ_p`; `Γ=ℚ̂` | `𝒩={p^nℤ_p}`, quotients `ℤ/p^n` | `((1/n)ℤ)_⊥` gives `𝕋`; `⊥ ∉ 𝒩` | true; statable (R04) |
| 3.1 `annihilator_connectedComponentOfOne` | `𝕋×ℤ/2`; `ℝ` | `G₀=𝕋×0`, `^⊥ = 0×ℤ/2`; `ℝ^⊥=0` | torsion of `ℤ×ℤ/2` order 2; compact elems of `ℝ`: `0` | true |
| 3.2 `annihilator_torsion_pow` | `n=0` | `G[0]=G`, `G^⊥=1` | `closure{χ^0}={1}` | true at junk index |
| 3.3 monothetic (not in Lean) | `(ℤ/2)²`; `ℤ_p` | dual: 3 elements of order 2 | `Circle` has 1; `ℤ[1/p]/ℤ ⊆ ℝ/ℤ` | not / is monothetic: true |
| 4.1 `exists_unique_quotientHaar` | `ℤ≤ℝ` counting ×1, ×2; `H=G` | `μQ[0,1)=1`, `1/2` | point mass `1` | true |
| 4.1 non-σ-compact Check | `ℝ_d×ℝ`, `H=ℝ_d×0` | `∫f = Σ_y∫f(y,x)dx` | Lebesgue on `G/H≅ℝ` | true |
| 4.2 `existsUnique_isDualHaar` | `ℤ/n` count; `ℝ` Lebesgue | `f=δ₀`: `∫|f̂|²dν = n·(1/n) = 1`; `1_[0,1]` | `∫|f|²=1`; `∫(sin(y/2)/(y/2))²dy/2π = 1` | `ν=(1/n)count`, `dy/2π` |
| 4.2 compact/discrete normalisation | `G` compact, `μ(G)=c`, `f=1` | `∫|f̂|²dμ̂ = c²·c⁻¹ = c` | `∫|f|²dμ = c` | true |
| 4.3 `poisson_summation` | `ℝ,ℤ`, `e^(−πx²)` | `Σ e^(−π(x+n)²)` | `Σ e^(−πk²)e^(−2πikx)` | true (theta) |
| 4.3 continuity needed | `1_[0,1]` vs `1_[0,1)` | LHS 2 at `x∈ℤ`, else 1; `1_[0,1)`: 1 | RHS 1 everywhere | Check true |
| 4.3 a.e. coset vs a.e. `x` | `ℝ×ℝ_d`, `H=0×ℝ_d`, modify `f(0,0)` | coset `x=0` null in `G/H` | as subset of `G`: outer measure ∞ | Check true |
| 4.4 dual compatibility | `ℤ≤ℝ`, `dy/2π`, `2πℤ` count | `ℝ/2πℤ` mass `2π·(1/2π)=1` | dual of counting on `ℤ`: mass 1 | true; statable (R04) |
| 4.5 lattice form (not in Lean) | `aℤ ≤ ℝ`; `nℤ ≤ ℤ` | `Σe^(−πa²n²)`; `c=n` | `a⁻¹Σe^(−πk²/a²)`; `n⁻¹Σ_ζ f̂(ζ)ζ^(−x)` | true; statable (R04) |
| R01 Tau Ceti suppliers | 9 names, 5 files | grep of pinned Tau Ceti 2fd255d | no occurrence; files absent | finding |
| R03 def fields | annihilator, coannihilator, compactElements | proofs above | file elaborates, 65 `sorry` warnings, no error | repair verified |

- Locators against the text: 2 (Bruhat 1961 §§1–2 and §9, lines 88–119, 250–268, 766–781); 15 seeded targets otherwise point to texts I could not legally read.
- Mathlib declarations opened at the pin: 52 cited names elaborated with `#check` (all exist); read `Topology/Algebra/Group/Extension.lean:29`, `Topology/Maps/Strict/Group.lean:76`, `Topology/Maps/Strict/Basic.lean:89–168`, `Topology/Algebra/Group/Quotient.lean:156`, `Topology/Algebra/PontryaginDual.lean:44–115`.
- Tau Ceti at the pin: `circleEquivPontryaginDualInt`, `fourierPontryaginDualEquiv` and `SchwartzMap.tsum_eq_tsum_dual_fourier` (`Analysis/Fourier/PoissonSummation.lean:309`, sign agrees with §4.5) exist; the nine names of R01 do not.
- Cross-roadmap citations resolved on main: VonNeumannAlgebras Layer 11 (V11.DoubleDualEmbedding, inversion, Plancherel, duality, naturality), BanachAlgebras §7.5 (A7.CharactersAndUniqueness, A7.StandardDuals), AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3k, HeisenbergImprimitivity §§2.1, 2.3, ArithmeticStatisticsPartVII, ArithmeticGaloisDuality, OperatorKTheory, RepresentationTheory/CompactGroups Layer 5: all present and saying what is cited.
- Dependency check: `depcheck: 47 roadmaps, 419 edges, 0 problem(s)`; all suppliers are on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives 70 `sorry` warnings and nothing else. Elaborated types were compared with the README for all 79 declarations; the nine section binders that the defs drop (topological-group and Borel instances on `annihilator`, `fibreIntegral`, `IsWeilCompatible` and others) are unused, and every theorem keeps `[BorelSpace G]` and its separation hypotheses.
- Padding probe: 5 declarations tried, 4 close by unfolding (C02); the drafts of the absent §§2.7, 4.4 and 4.5 statements elaborate.

Overlap check: read AmenableGroups, HilbertModules/HeisenbergImprimitivity, OperatorAlgebraDynamics, and the scopes of AnalyticNumberTheoryPartII, ArithmeticStatisticsPartVII and ArithmeticGaloisDuality. The quotient measure is owned by AnalyticNumberTheoryPartII §5.3k for second-countable, possibly noncommutative groups and here for commutative groups without countability; the two statements are incomparable and §4.1 states their agreement. Character and annihilator duality relative to a polar pairing, for groups with a compact open subgroup, belongs to ArithmeticStatisticsPartVII; the general evaluation-pairing theorems of §§1.2–1.5 belong here. Poisson summation for lattices in elementary groups belongs to HeisenbergImprimitivity §2.3 and is only compared in §4.5. Nothing else is shared. Ownership was also searched by object across all open roadmap heads (no small subgroups, compactly generated groups, monothetic groups, annihilators of Pontryagin duals): no other owner.

Source independence: 5 passages compared with 1 source (bruhat1961: §2.7's statement and route, the Downstream sentence on Bruhat, §1.7's projective-limit bullet, the no-small-subgroups remark of §2.5), no wording shared and no translation. The largest share is Hewitt–Ross, 21 of 70 locators. Contents were compared with Hewitt–Ross by section numbers only, since its text and table of contents were not read. The layers use §§5, 9 (Layer 0), §§23–24 (Layer 1), §§9, 24–25 (Layer 2) and II §31 (Layer 4), not a run in order; the order Layer 0 → 1 → 2 → 3 is forced by the *Needs* lines of §§2.2 and 3.1.

Research link: §2.7's pairs (Γ, N) with Γ/N elementary are those Bruhat (1961, §9) uses to define Schwartz–Bruhat functions for p-adic representation theory. §4.3's Poisson formula specialises to the adelic formula of AnalyticNumberTheoryPartII §5.3h and to HeisenbergImprimitivity's lattice formula. This rests on bruhat1961 (read) and the README.

## Not verifiable

- Hewitt–Ross, *Abstract Harmonic Analysis* I and II (§§5, 9, 23–25, 31): Springer, paywalled; no legal copy.
- Rudin, *Fourier Analysis on Groups* (Thms 2.1.2, 2.1.4, 2.4.1; §§2.1, 2.4, 2.5, 2.7): Interscience/Wiley; no legal copy.
- Deitmar–Echterhoff (§§1.5, 3.6, 4.2; Prop. 3.6.1, Thm 3.6.3, Cor. 4.2.5–4.2.6): Springer, paywalled.
- Morris, LMS Lecture Notes 29 (Ch. 2–6): Cambridge University Press, paywalled.
- Armacost (Ch. 1–6), Reiter–Stegeman (§§3.3–3.4, 5.5), Bourbaki (TG III, VII; Intégration VII), Folland, Pontryagin: publishers' editions only.
- Weil, *L'intégration* (§§9, 26, 33), Hermann 1953: no legal copy found.
- Weil 1964, Acta Math. 111 (DOI 10.1007/BF02391012): the sources service resolved only a paywalled page.
- Moskowitz 1967, Trans. AMS 127 (§§2, 3): the landing page on pubs.ams.org is on a host the sources service does not classify.
- van Kampen 1935, Ann. of Math. 36: JSTOR only.

Automatic checks set aside as false positives: none. The two Tau Ceti names the README check reported as undeclared are covered by R01.

## Source issues

- **Misprint** in bruhat1961 at the opening page of the article, p. 43: the printed header gives the page range as 43 to 70; it should be 43 to 75, where the article ends (as Numdam records); affects nothing.

## For the human reviewers

- Not tested: Hewitt–Ross I/II, the source with the largest share of the locators (21 of 70), could not be read: neither its text nor its table of contents, so wording and arrangement were not checked against it. The same applies to Rudin, Deitmar–Echterhoff and Morris. The description states the locators were written from memory.
- Licence: Moskowitz 1967 (Trans. AMS) is served from pubs.ams.org, a host the sources service does not classify. Whether that free backfile is a legal place to read it is undecided.
