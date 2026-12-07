# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1119 changed lines since `c5393aa`. The new mathematics was recomputed and holds: the quotient measures and the cutoff formula of 1.1, the Hecke algebra of a Hecke pair with its presentation in the group algebra in 1.4, and the restatements of 7.1, 7.2, 7.7, 7.10–7.13 and 8.8 on them; every library name and supplier section the change cites resolves. One finding: 8.4 no longer has the lettered statements (a)–(c) that it has on `main`, and 7.1 no longer defines the level algebras, so the record of `main` loses items. Two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P1) — Section 8.4 loses its statements (a)–(c) of `main`, and 7.1 the definition of the level algebras

On `main`, 8.4 states three results under letters: (a) `a ∈ 𝔄(K)` exactly when `a ⋆ 1_K` is left `K`-invariant, with `π(a)v = π(a ⋆ 1_K)v` and the description of the elements acting by `0`; (b) `a ↦ a ⋆ 1_K` is a surjective homomorphism of `𝔄(K)` onto `ℋ(G, K)`, with the convolution operator and the double-coset ring; (c) the endomorphisms "acting as `a ∈ 𝔄(K)`" of 7.7, 7.10, 7.12, 7.13 are the operators of `a ⋆ 1_K ∈ ℋ(G_f, K)`. At this head 8.4 is one paragraph that ends "This section states nothing further" (line 2277), and the bullet of 7.1 that defined the *level algebra* of a representation and the *universal level algebra* `𝔄(K)` is gone, although the `[ShortProof]` line of 7.1 still names `New.levelAlgebra`, `New.levelAction` and `New.universalLevelAlgebra` (lines 1683–1684). The mathematics is not lost: it stands, more generally, in 1.4 (a), (b), and the description says so. But a roadmap on `main` is also the record that the status pages read section by section and item by item, and an item of `main` keeps its place, its id and its statement when its content is also stated elsewhere; 8.1 at this head does exactly that, keeping (a) and (b) as one-sentence statements with "1.1 (g)" after them.

The smallest change: give 8.4 its three letters back in the manner of 8.1, each a sentence that states the result on the objects of this head and names where it is proved: (a) the three equivalent conditions defining `𝔄(G, K)` and `π(a)v = π(a ⋆ 1_K)v` (1.4 (b)); (b) `𝔄(G, K)/𝔍_K ≅ ℋ(G, K; ℂ)`, the convolution operator for `vol(K) = 1` and the double-coset ring (1.4 (a), (b), In standard terms); (c) the operators of the formal proof in 7.7, 7.10, 7.12, 7.13 are the `π(h)`, `h = a ⋆ 1_K` (the closing remarks of those sections). In 7.1, one sentence restoring the two terms: the level algebra of `ρ` for `K` is the subalgebra of the `a ∈ ℂ[G]` with `ρ(a)` preserving the `K`-fixed vectors, and the universal level algebra is `𝔄(G_f, K)` of 1.4 (b). No statement of Layers 1–7 changes.

## C01 — 1.4 uses AutomorphicFormsOnReductiveGroups §0.6 in its definition and its (a), and its *Needs* line does not list it

The definition of the action of `ℋ(Δ, K; A)` on `W^K` in 1.4 (line 436) is given as "the Hecke operator on invariants of AutomorphicFormsOnReductiveGroups §0.6", and the clause of 1.4 (a) "so `W^K` is a left module over `ℋ(Δ, K; A)`" is the composition law `H(D₁D₂) = H(D₁)∘H(D₂)` that §0.6 states for `invariantsHecke` on Mathlib's `IsHeckeTriple`, with the multiplicities of `HeckeCosetModule.mul`. The *Needs* line of 1.4 (line 476) names only Mathlib and Tau Ceti, so an implementer does not see that the module structure has an owner. Add "AutomorphicFormsOnReductiveGroups §0.6 (Hecke operators on invariants)" to the line; the route of (a) could then take the module clause from §0.6 and keep its own argument for what §0.6 does not state (the action `m ∗ h` on the coset module, `π(m)1_K = m`, and the product written as `∗`).

## C02 — The description's table of new supplier citations omits AdelicAlgebraicGroups §2.3 in 1.1 and 8.2

The row for this roadmap reads "1.1, 4.3: AnalyticNumberTheoryPartII; 3.3, 4.3, 4.4, 7.9: HermitianFormsAndLattices; 4.3, 4.4: AdelicAlgebraicGroups". At this head 1.1 also rests on AdelicAlgebraicGroups §2.3 (fundamental domains, and finite covolume forces unimodularity: the definition of the quotient measure of a discrete subgroup and the last sentence of 1.1 (d)), and 8.2 cites the same section for the measure on the automorphic quotient; neither did on `main`. The row would read "…; 1.1, 4.3, 4.4, 8.2: AdelicAlgebraicGroups". The rest of the description agrees with the head: the paragraphs "Hecke algebras" and "Quotient integration", the statement that 8.4 (a)–(c) no longer have letters, the citation of IntegralRepresentationsOfGeneralLinearGroups §2.1 (f) in 8.6, and the paragraph on the Lean headline.

## N01 — The last conjunct of `FramedSpace.landherr` follows from the third for every `γ ∈ GL_n(E)`

With `x′ = a⁻¹xg`, `x⁻¹(aγa⁻¹)x = g(x′⁻¹γx′)g⁻¹` is group algebra, so the hypothesis `γ*J′γ = J′` is not used. It is the README's sentence and may stay; a word in the docstring that it is a consequence of the third clause would say so. Carried over from the two previous reviews.

## N02 — 7.1 (line 1670): "forms of level `gKg⁻¹`"

`gKg⁻¹` need not lie in `K₀`, so it is not a level in the sense of 3.1; "forms right invariant under `gKg⁻¹` (5.1)" would avoid the double use. The bullet was rewritten in this change and the clause was carried over.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 1.1, quotient measure of a discrete `Γ` (image of `μ` on a fundamental domain) | left action, `μ` left Haar; `ℤ ⊂ ℝ`, `D = [0,1)` | `μ` is invariant under left translation, so Mathlib's class applies to the orbit quotient; mass `1 = ∫β` for `β = 1_D` | defined, independent of `D` | none |
| 1.1 (d), finite covolume forces unimodularity | `ax+b` group, `Λ = ⟨(2,0)⟩` | strip `[1,2)×ℝ` has mass `∞`, `Δ(2,0) = 2`: hypothesis fails, no contradiction; `μ(Dt) = Δ(t)⁻¹μ(D)` forces `Δ = 1` when `0 < μ(D) < ∞` | true | none |
| 1.1 (e), last sentence | `β(x)` and `β(s)` as cutoffs on `R × G` | `∑_λ β(λx) = 1`; `∫_R F(s, λx)dν = ∫_R F(λ⁻¹s, x)dν = ∫_R F(s, x)dν`; same with `μ` | both sides equal `∫_{Λ\(R×G)} F` | none |
| 1.1 (g) (ii) | `f = (F̄∘q)·β`, both cases | inner integral `F̄(Hg)·∫_H β(hg)dν = F̄(Hg)`; inner sum `F̄(Γg)·∑β(γg) = F̄(Γg)` | `μ̄ = q_*(βμ)` | none |
| 1.1 (g) (iv) | `G` Polish, `H` closed | `A` and its complement are images of Borel sets under `q`, analytic, hence Borel; Mathlib `Quotient.borelSpace` needs Polish, T2 and second countable quotient | true | none |
| 1.1, non-Hausdorff groups | `N` the closure of `1`, `Γ` discrete | `Γ ∩ N` indiscrete and discrete, so trivial; `U` open with `U ∩ Γ = 1` is `N`-saturated, so its image isolates `1` | true | none |
| 1.4, product `∗` on `ℋ(Δ, K; A)` | `K = 1`; `K = Δ = G`; `G = S₃`, `K = ⟨(12)⟩`, `D = G ∖ K` | group algebra product; `A·1_G`; `(1_D ∗ 1_D)(1) = 2`, `(1_D ∗ 1_D)((123)) = 1`, so `D·D = 2K + D`, degrees `2·2 = 2 + 2` | agrees with Shimura's multiplicity `#{(i,j) : a_ib_jK = dK}` | none |
| 1.4 (a), `π(m ∗ h) = π(m)π(h)` | substitution `y = zg` | `∑_{zK}∑_{gK} m(z)h(g)π(zg)v = ∑_{yK}(∑_{zK} m(z)h(z⁻¹y))π(y)v`; `π(m)1_K = m` on functions on `G/K` | true, action faithful | none |
| 1.4 (b), three conditions and `𝔄/𝔍_K ≅ ℋ` | `S₃`, `K = ⟨(12)⟩`: `a = (123)`; `a = (123) + (132)` | `1_{(123)K}` is not left `K`-invariant, `a ∉ 𝔄`; `a ⋆ 1_K = 1_D`, `a ∈ 𝔄`; `((k−1)a) ⋆ 1_K` is the difference of translates | true | R01 (the statement of 8.4 on `main`) |
| 1.4, In standard terms, right action of SmoothRepresentationsOfLocalGroups §SR.1.2 | `h = [KgK]` | `v ∗ h = ∑_{Kx ⊂ KgK} ρ(x)⁻¹v = ∑_{yK ⊂ Kg⁻¹K} ρ(y)v = π(1_{Kg⁻¹K})v` | as stated | none |
| 7.1, `φ^♭` and `e_K∘π(φ) = π(φ^♭)` | `φ` right `K`-invariant | mean over `k` of `∑_{gK} φ(g)π(kg)F = ∑_{g′K} φ(k⁻¹g′)π(g′)F`; `φ(k⁻¹gk) = φ(k⁻¹g)` | true; `φ^♭` is a mean of `K`-conjugates | N02 |
| 7.2, `ε_c` | `ẽ_c = ∑ c_x s(x)` | `(ẽ_c ⋆ 1_{K(⊥)})(k) = c_{red(k)}`; products with `ψ` right invariant under `ι_{w_x}(GL_n(𝒪))`: sum is `ψ(g)·0` | true | none |
| 7.7 (b), general `φ` | reduction to the formal proof's case | `e_Kπ(φ) = π(φ^♭)`, right translation by `∑ φ^♭(g_i)g_i ∈ 𝔄`; `J^V(e, φ^♭) = J^V(e, φ)` by 7.6 (b) and linearity | follows | none |
| 7.7 (d), cutoffs on `G_f` | `u = gu′` | `∑_z β((g⁻¹zg)_f u′_f) = 1`; `z_f = 1` forces `z = 1`; `(zv)⁻¹y(zv) = v⁻¹yv` | true | none |
| 7.11 (c), 7.12 (b), (c) | `h = 1_{GL_n(𝒪_v)} ⊗ h^{(v)}` | `h′ = 1_J ⊗ h^{(v)} = a′ ⋆ 1_{K′}`; support of a power of an indicator is the product set; `Σ·J·J = Σ·J`; `t ∗ (h′)^r` is a combination of left translates of `h′` | equivalent to the statements on `main` | none |
| 8.8, `tr Π_f(φ) = tr Π_f(φ^♭)` | `vol(K) = 1` | `Π(φ) = Π(φ)Π(1_K)`, `tr = tr Π(1_K ∗ φ)`, `(1_K ∗ φ)(y) = ∫_K φ(z⁻¹y)dz = φ^♭(y)` | true | none |
| `FramedSpace.landherr` (3.3 (a)) | as in the previous review; code unchanged | `g = x⁻¹ax′`, `g*Dg = D`; `E = ℚ(i)`, `n = 1`: holds; one-tactic probes did not close it | not padding | N01 |

- Downstream use: 7.13 (trace comparison for `h ∈ ℋ(G_f, K)` cuspidal at `w`), 5 clauses: spaces with frames → 3.1; `𝒜(V, l, K)` → 5.1; `ℋ(G_f, K)` and `π(h)` → 1.4, 7.1; cuspidality → 7.1; gaps and 5040 condition → Conventions, 5.2. Not statable at the pins, as the module docstring says.
- Previous findings: none blocking at `2580282`; N01 and N02 not repaired, carried.
- Library declarations opened at the pin (15): `IsHeckeTriple`, `HeckeRing` (Mathlib, `NumberTheory/HeckeRing/Defs.lean`); `HeckeCosetModule.mul`, `HeckeCosetModule.instRingHeckeRing`, `DoubleCoset.multiplicity_def`, `LeftCosetModule`, `LeftCosetModule.instModuleMulOpposite`, `LeftCosetModule.instFaithfulSMul`, `HeckeCoset.heckeSum` (Tau Ceti, `NumberTheory/HeckeRing/`); `MeasureTheory.IsFundamentalDomain.quotientMeasure_eq`, `MeasureTheory.QuotientMeasureEqMeasurePreimage`, `MeasureTheory.covolume`, `lintegral_eq_tsum''`, `integral_eq_tsum''`, `Quotient.borelSpace`, `QuotientGroup.integral_eq_integral_automorphize` (Mathlib); `MeasureTheory.Measure.exists_isFundamentalDomain_of_properlyDiscontinuousSMul` (Tau Ceti). All exist with the stated content; `heckeSum` is a sum over right cosets toward coinvariants, so "the action on invariants is not in the library" stands.
- Cross-roadmap citations resolved (7): AnalyticNumberTheoryPartII §5.3k (modular condition, Borel and integrable forms, stages, unfolding for unimodular `G`); AdelicAlgebraicGroups §2.3 (fundamental domains; finite covolume forces unimodularity; compact implies finite); AutomorphicFormsOnReductiveGroups §0.6; SmoothRepresentationsOfLocalGroups §SR.1.2; IntegralRepresentationsOfGeneralLinearGroups §2.1 (f) (this pull request); SecondMomentsOfPoincareSeries §§4.2, 4.9 (b) (this pull request); the family index, which cites §§8.1, 8.4 by section.
- Seeded sample: of its targets only 1.4, 3.1 and 7.7 have changed lines; they carry no page or theorem locator except "Shimura (1971), ch. 3" in the Origin of 1.4 (below). The README flags no locator as unverified.
- Record against the merge base: 8 layers and all section numbers kept; 1.1 and 8.4 retitled under their numbers; 8.1 keeps (a), (b); 8.4 loses (a)–(c) and 7.1 one definition (R01). No other roadmap cites 8.4 by letter.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 95). The Lean code is that of `2580282`; only the module docstring changed. One `import Mathlib`, one Tau Ceti module, no `set_option`, no sorried data; the four elaborated signatures agree with 3.1 and 3.3 (a).
- Automatic checks: all pass. Dependency check: `depcheck: 50 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file is changed outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, GaloisRepresentationsOfUnitaryEigenforms. Quotient measures of unimodular pairs: AnalyticNumberTheoryPartII §5.3k, cited; the Hecke ring of a Hecke pair: Mathlib and Tau Ceti, cited; its action on invariants: AutomorphicFormsOnReductiveGroups §0.6, cited in the definition (C01); the presentation `𝔄/𝔍_K` and the cutoff formula: this roadmap. Nothing has two owners.

Source independence: changed passages only. 6 passages compared (the two definitions and (g) of 1.1, the definition and (a), (b) of 1.4, the module docstring) with 0 published sources, whose texts are not held, and with AnalyticNumberTheoryPartII §5.3k, AdelicAlgebraicGroups §2.3, AutomorphicFormsOnReductiveGroups §0.6 and the docstrings of Mathlib's `NumberTheory/HeckeRing/Defs.lean`: nothing shared beyond formulas and standard names. Largest share of locators: `[ShortProof]`, as before. Arrangement not compared: no layer is added, removed or reordered.

Research link: 1.4 is the Hecke ring of a pair (Shimura 1971, ch. 3); 3.3 (a), stated in Lean, is Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969) for locally standard spaces; 4.3 and 4.4 rest on reduction theory of adele groups (Borel 1963) and Weil's convergence criterion (Weil 1965). Rests on the README's Origin lines.

## Not verifiable

- "Shimura (1971), ch. 3" in the Origin of 1.4: no legal copy of the book is held; the correspondence of the product with Shimura's multiplicity was checked against Tau Ceti's `DoubleCoset.multiplicity_def`, whose docstring cites Proposition 3.2 there.
- The other published locators of the seeded sample stand in text the change does not touch and were not read.
- The `[ShortProof]` declarations (`New.…`) are not in the pinned libraries and were not opened.

## Source issues

- none

## For the human reviewers

- none
