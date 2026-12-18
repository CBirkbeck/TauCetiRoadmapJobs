# Review of GarsideTheory (pull request #7219 at df0b47e)
**Verdict:** needs changes

**Summary.** Changes are needed for three findings: `Suggested.lean` leaves out headline theorems that can be stated at the pins (the centre of a connected spherical Artin group, gcds and the parabolic common-multiple criterion in every Artin monoid, Crisp's theorem, the simply laced folding) without saying why; §1.1 asserts `‖1‖ = 0` for monoids where it fails, such as the bicyclic monoid; and the torsion Check of §2.3 misdescribes Mathlib's `IsMulTorsionFree` at the pin. There are four small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — `Suggested.lean` omits headline theorems that can be stated at the pins, and its docstring does not name them as unstatable

An implementer is not tested against most of the results the roadmap exists for. The Summary's headlines for spherical type and for Artin monoids are only partly in the file. The Layers 1–3 headlines (Ore's theorem, torsion freeness and the unique left normal form of a Garside group) are absent. The docstring says only that these "appear here only through the statements about Artin monoids", which is a choice and not a statement that they cannot be written.

How I know: I elaborated statements against the pinned libraries, importing `TauCeti.GroupTheory.Coxeter.Graph` and `TauCeti.GroupTheory.Coxeter.Matrix` alongside the file's own imports, each with `sorry`. Every one of them elaborated:

- the centre for a connected Coxeter graph, using Tau Ceti's `CoxeterMatrix.graph`;
- left gcds of any two elements of `ArtinMonoid M`;
- the parabolic criterion;
- Crisp's theorem, with "respects lcms" written as hypotheses;
- the simply laced folding of §6.4, which LinearityOfBraidAndArtinGroups consumes: an injective `TauCeti.ArtinGroup M →* TauCeti.ArtinGroup M'` with `M'` simply laced and spherical, sending each generator to a list product of generators;
- torsion freeness of a group containing a submonoid that has `IsGarsideElement` and right lcms.

Two of them:

```lean
example {B : Type*} (M : CoxeterMatrix B) [Finite M.Group] (h : M.graph.Connected) :
    ∃ z : TauCeti.ArtinGroup M, Subgroup.center (TauCeti.ArtinGroup M) = Subgroup.zpowers z ∧
      ¬ IsOfFinOrder z := by sorry
example {B : Type*} (M : CoxeterMatrix B) (T : Set B) :
    (∃ x : ArtinMonoid M, ∀ t ∈ T, ArtinMonoid.gen M t ∣ x) ↔ Finite (M.restrict T).Group := by
  sorry
```

`ArtinMonoid.exists_isGarsideElement` also states only the Garside element. It omits the lattice half of "a Garside monoid" in §6.1: any two elements have a right lcm and a left gcd.

The smallest repair is to add these statements, with the Tau Ceti imports they need. For the abstract layers, either add a Garside-monoid predicate built on `IsGarsideElement` and state Ore's theorem and torsion freeness, or name each omitted headline in the module docstring with the carrier it lacks.

## R02 (P2) — The norm bullet of §1.1 states `‖1‖ = 0` for monoids in which it is false

A formaliser cannot prove the bullet "`‖1‖ = 0`, `‖x‖ ≥ 1` for `x ≠ 1` when `M` has no unit other than `1`" (§1.1, lines 119–120) under either reading. Without the qualifier, it fails in `ℤ`: `0 = 1 + (−1)`, so `‖0‖ = ⊤`. With the qualifier, it fails in the bicyclic monoid `⟨p, q | p * q = 1⟩`. Its only unit is `1`, since `q * p ≠ 1`, yet `1 = p ^ k * q ^ k` is a product of `2k` elements other than `1` for every `k`, so `‖1‖ = ⊤`. Meanwhile `‖x‖ ≥ 1` for `x ≠ 1` needs no hypothesis, because `x` is a product of one such element.

The repair is to state `‖1‖ = 0` exactly when `x * y = 1` forces `x = y = 1`. This holds, for instance, when `M` is left cancellative with `1` its only unit. The hypothesis should then be dropped from `‖x‖ ≥ 1`.

## R03 (P2) — The torsion Check of §2.3 is false about Mathlib's `IsMulTorsionFree` at the pin

The Check (lines 344–346) claims that in `x * y * x = y * x * y` "Mathlib's `IsMulTorsionFree`, injectivity of every power map, fails". A reader is steered away from the library predicate that expresses exactly the torsion freeness §2.3 proves.

At the pin, `IsMulTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`) has the single field `eq_of_pow_eq_pow_of_commute`. That field asks for `a ^ n = b ^ n → a = b` only when `Commute a b`. The old `pow_left_injective` survives only as a deprecated alias. So for a group, having no nontrivial element of finite order implies `IsMulTorsionFree`, because `(a * b⁻¹) ^ n = 1` for commuting `a`, `b`. I proved this implication at the pin in six lines. Hence `B₃` satisfies `IsMulTorsionFree`.

The pair in the Check does not even meet the hypothesis. Under the standard map to `SL(2, ℤ)`, `(x * y) * (y * x)` goes to `[[−1, 0], [−2, −1]]` and `(y * x) * (x * y)` goes to `[[−1, 2], [0, −1]]`, so `x * y` and `y * x` do not commute.

The Check should say instead that, for a group, `IsMulTorsionFree` at the pin is equivalent to the torsion freeness stated here, so §2.3 can be stated with it. The pair `x * y`, `y * x`, which do not commute, shows only that roots of noncommuting elements need not be unique.

## C01 — §1.3 points to a section §2.4 that does not exist

Line 218 says "Prove the converse direction used in §2.4". The converse is used in the last paragraph of §2.3, the only place that passes from a Garside structure to `EnvelopingGroup P`. Read "§2.3".

## C02 — The recognition headline in the Summary leaves out that the finite set is the closure of the generators

Lines 31–34 ask for the cube condition "on a finite set of words closed under reversing". Read literally, `{ε}` qualifies. Then `⟨a, b | a * b = b ^ 2 * a⟩` would be a Garside monoid, which the second Check of §4.2 shows it is not. §4.2 states the result correctly. A Summary wording that matches it would read: "on the closure of the generators under reversing, which is finite".

## C03 — §6.3 identifies `W` with `Equiv.Perm (Fin n)` through `TauCeti.BraidGroup.permHom`, but the identification comes from other Tau Ceti declarations, which are not cited

`permHom` is a homomorphism out of the braid group. The Coxeter system on `Equiv.Perm (Fin n)` is a separate declaration, and so are the identification of length with inversions and the descents, all in `TauCeti/GroupTheory/Perm/Coxeter.lean`. These are `TauCeti.permCoxeterSystem`, `TauCeti.BraidGroup.permHom_eq_toCoxeterGroup`, `TauCeti.permCoxeterSystem_length_eq_card_inversion` and `TauCeti.isLeftDescent_permCoxeterSystem_iff`. The count `n !`, the description of `w₀` and the starting and finishing sets of §6.3 rest on them. Add them to the *Needs:* line of §6.3 (lines 900–902) and to `### From Tau Ceti`.

## C04 — Two locators name a statement that differs from the README's

§5.5 (line 767) attributes the folding criterion to Godelle, Définition 0.1. The infinite-entry clause there, (L3), is stronger than the README's: every `u ∈ p(s)` must make `{u} ∪ p(t)` non-spherical, and symmetrically. The README's weaker clause, that `W′_(p i ∪ p j)` is infinite, is what "respects lcms" needs. It suffices through Godelle, Définition 1.4 and Proposition 1.5, so say that the criterion is Définition 0.1 with (L3) weakened.

§2.1 (lines 253–254) cites Dehornoy, Lemme 2.2 for "the divisors of `Δ ^ k` are `S ^ k`". Lemme 2.2(i) gives only the inclusions. That left divisors, right divisors and `S ^ k` all coincide is Lemme 2.4(i).

## N01 — Names in code font are declared nowhere, and the declarations of `Suggested.lean` are not named in the README

`GarsideMonoid M` (line 246), `EnvelopingGroup M` (lines 195–199) and `normalForm` (line 411) read as declarations but are proposals; write them in prose or declare them. Conversely, apart from `IsGarsideElement` and `ArtinMonoid`, the README never names the Lean theorems, such as `ArtinMonoid.isCancelMul`. Naming them in their sections would let a reader match each statement to its formal version.

## N02 — Mortada is published

The reference (lines 1117–1120) gives only arXiv:1008.0124. Its arXiv record gives *Geometriae Dedicata* (2011). Cite the published version, checking that the numbering agrees.

## Questions for the author

- §3.3 (lines 449–452) bounds the number of cyclings needed to raise `inf` by `‖Δ‖` for every Garside group, citing Dehornoy, Digne, Godelle, Krammer and Michel, Proposition VIII.2.5 and Corollary VIII.2.10. Franco and González-Meneses (§3.2, p. 6 of the arXiv version) say such a bound was known only for homogeneous monoids. Does the book state `k = ‖Δ‖`, the height of `Δ`, for every Garside monoid? I could not read the book (below).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 `‖1‖ = 0` | bicyclic `⟨p,q⟩`; `ℤ` | units {1} but `1 = pᵏqᵏ`, ‖1‖=⊤; `0 = 1+(−1)`, ‖0‖=⊤ | false | R02 |
| §1.1 criterion `ν` | `aba = b²`, ν(a)=1, ν(b)=2 | both sides 4; ν≥1 off 1 so atomic, ‖x‖≤ν x | holds | none |
| §1.2 Lemme 1.7 calculus | ℕ²; `aba=b²` | a=(1,0),b=(0,1): a\b=(0,1), a∨b=(1,1); a·ba=b·b=b², a\b=ba, b\a=b | holds | none |
| §1.3 Malcev check | 8-generator monoid | group: d⁻¹c=b′a′⁻¹=b⁻¹a=d′c′⁻¹ so cc′=dd′; monoid: no relation applies to cc′ | holds | none |
| §1.3 converse | Garside structure (P,Δ) | P\[1,Δ]⊆[1,Δ] and mirror ⇒ ⟨[1,Δ]⟩ closed under divisors ⇒ atoms simple | holds | C01 (pointer) |
| §2.1 Garside element | `aba=b²`; ℕⁿ | b²: ab left divisor, not right; b³=abab=baba; (2,…,2) has 3ⁿ divisors | holds | C04 (locator) |
| §2.2 τ, ∂, e | B₃⁺; `aba=b²` | x·xyx=xyx·y so τ(x)=y, e=2; ab³=b³a so τ=id | holds | none |
| §2.3 torsion Check | B₃ in SL₂(ℤ) | (xy)(yx)↦[[−1,0],[−2,−1]] ≠ (yx)(xy)↦[[−1,2],[0,−1]]; field needs Commute | false at pin | R03 |
| §3.1 greedy form | B₃⁺, x²y, yxyx | ∂x∧xy = yx∧xy = 1 so x·(xy); yxyx = Δx | holds | none |
| §3.2 inverse, NF | x, xy⁻¹ in B₃ | x⁻¹=Δ⁻¹τ(yx)=Δ⁻¹(xy); xy⁻¹=Δ⁻¹·y·(yx), inf −1, sup 1 | holds | none |
| §3.3 SSS, cycling | x in B₃; general g | SSS x={x,y}, (yx)⁻¹x(yx)=y; ι(g⁻¹)=∂x_r; least ℓ_c ⇔ inf=inf_s, sup=sup_s | holds | question |
| §4.1 reversing | `aba=b²`; `ab=b²a` | a⁻¹ba² → babbab⁻¹a⁻¹b⁻¹ in 4 steps; a⁻¹ba ↦ t+1/2, monoid ↦ 2ⁿt+k | holds | none |
| §4.2 recognition | `aba=b²`; `{ε}` | closure {ε,a,b,ab,ba,bab}, Ω=abab; Summary wording admits X={ε} | §4.2 holds; Summary loose | C02 |
| §5.2 reduction lemma | m=3, m=2, m=0 | σiσjσi=σjσiσj gives z=1; m=2 x=σjz; m=0 free monoid | holds | none |
| §5.3 head, normal form | m=3, x=σiσjσiσi; m=0, x=ijji | L=sisjsi, κ(w₀)κ(si); L=sisj, κ(sisj)κ(sjsi) | holds | none |
| §5.4 `Δ_T` | A₃, T={0,2}; T=∅ | Δ=σ0σ2σ1σ0σ2σ1, length 6; Δ_∅=1 | holds | none |
| §5.5 folding criterion | B₂→A₃; M01=3 | products of 4 factors equal Δ; lengths 5 ≠ 4; infinite clause weaker than Godelle (L3) | holds | C04 (locator) |
| §6.1 Garside structure | I₂(m); B=∅ | 2m simples, π swaps iff m odd; Δ=1, card 1 = card W | holds | none |
| §6.2 centre | A₂, B₂, A₁×A₁ | Δ²=(σ0σ1)³; Δ=(σ0σ1)² central; centre ℤ², ⟨Δ⟩ proper | holds | R01 (Lean) |
| §6.3 type A | n=3,4; strandIncl | Δ₄=(σ0σ1σ2)Δ₃, 3+3=6; strandIncl σi=σ(castSucc i); τσi=σ(n−2−i) | holds | C03 |
| §6.4 foldings | F₄→E₆, H₃→D₆, H₄→E₈, Bₙ, I₂(m) | pairs carry 2×A₂ / A₃ / A₄ chains as stated; Mathlib H₃ has 5 on (1,2) | holds | none |
| Lean `exists_isGarsideElement` | B=∅; I₂(m) | Δ=1, divisors {1}, card 1; 2m=2m | true, lattice part absent | R01 |
| Lean `exists_gen_dvd_and_gen_dvd_iff` | m=0; m≥2 | free monoid no common multiple; prod(σi,σj;m) | true | none |
| Lean torsion theorems | n≤1; probe | trivial group; braid version needs `Finite (A k).Group`, no instance at pin | true, not padding | none |
| Lean `existsUnique_lift` | one-tactic probe | `simp` made no progress | not padding | none |
| Summary centre headline | trial statement | elaborates with `CoxeterMatrix.graph`, `Subgroup.center` | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | RootSystems §3.4 | yes, on main | yes: product of parabolic subgroups when entries across are 2 | |
| 6.4 | RootSystems §3.5 | yes, on main | yes: `finite_iff_forall_connectedComponent` with the valid types | its D n is Tau Ceti's, edges match the D₆ tree used |

Downstream use: spherical Garside structure, 5 clauses: `M`, finite `W` → Mathlib `CoxeterMatrix`, `Finite M.Group`; `A⁺(M)` → 5.1; Garside element `κ w₀` and lattice → 5.3, 5.4, 6.1; injectivity and fractions → 2.3, 6.1; torsion → 2.3.

Downstream use: centre theorem, 4 clauses: connected graph → Tau Ceti `CoxeterMatrix.graph`; centre → Mathlib `Subgroup.center`; `Δ`, `π`, `e` → 6.1; quasi-central elements → 6.2.

Downstream use: simply laced folding, 6 clauses: components and products → 5.4 and RootSystems §3.4; types → RootSystems §3.5; per-type assignments → 6.4; Crisp's theorem → 5.5; group-level injectivity → 6.1, 2.3; relabelling → RootSystems §3.5.

- Source locators checked against the text: 59 (Dehornoy 2002, 30; Paris survey, 7; Paris 2002, 7; Franco–González-Meneses, 3; Gebhardt–González-Meneses, 5; Mortada, 4; Godelle, 3).
- Library declarations opened at the pin: Mathlib 20 (11 named Coxeter matrices, `IsMulTorsionFree`, 3 Ore-localization, 5 `PresentedMonoid`); Tau Ceti 37 (Artin, braid, `permCoxeterSystem`, longest element, parabolic, graph).
- Cross-roadmap citations resolved: RootSystems §§3.4, 3.5 (main); GeometricTopology §4.12 (main, this head); LinearityOfBraidAndArtinGroups' citations of §§3.2, 5.1–5.3, 6.1, 6.3, 6.4 all exist.
- Automatic checks: all passed; dependency check output `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`.
- Elaboration: seven `sorry` warnings only; `#check @` of all 11 declarations matches the README, no binder lost; 8 trial statements elaborated.

Overlap check: read RightAngledArtinGroups, SoergelBimodules, RootSystems, SurfaceBundlesAndMappingClassGroupsOfSpheres. Finite Coxeter types and parabolic products: owner RootSystems, cited. Braid-group Garside statements of GeometricTopology §4.12 (main): owner GarsideTheory after this pull request, which edits §4.12 to cite §§3.2, 3.3, 6.1–6.3 (weighed in that folder's review). SoergelBimodules uses the Garside normal form without owning it; the rest share nothing.

Source independence: 65 passages compared with 7 sources (59 at verified locators, 6 further), none shared beyond forced formulas; largest share Dehornoy 2002, 33 of 81 locators; contents compared with Dehornoy 2002: independent (Layers 1–4 follow the dependency order 1 → 2 → {3, 4}; Layer 1 adds Ore's theorem, Layer 3 adds conjugacy from Franco–González-Meneses and Gebhardt–González-Meneses, Layer 4 merges its §§4–6). The book of Dehornoy, Digne, Godelle, Krammer and Michel (11 locators) and Michel (7) could not be read.

Research link: Layers 5–6 are the Brieskorn–Saito and Deligne Garside structure that Paris (2002, §5) combines with Crisp's lcm-respecting homomorphisms to prove Artin monoids inject in their groups; Layer 3 is the Elrifai–Morton and Gebhardt–González-Meneses conjugacy theory; LinearityOfBraidAndArtinGroups consumes Layers 3, 5, 6. Rests on the README and Paris 2002 §5 (read).

Scope: mainstream mathematics — Dehornoy (Ann. Sci. ÉNS 35, 2002), Paris (Comment. Math. Helv. 77, 2002), Brieskorn–Saito and Deligne (Invent. Math. 17, 1972), Michel (J. Algebra 215, 1999), Godelle (AGT 2, 2002); Godelle verified from its header, Michel by its Elsevier DOI, the EMS 2015 book by arXiv journal reference.

## Not verifiable

- Dehornoy, Digne, Godelle, Krammer and Michel, *Foundations of Garside Theory*: arXiv:1309.0796 holds only the introduction, contents and bibliography, and the full text is on a group page that names no author. Its 11 locators in §§2.1, 3.3, 5.2, 5.4, 6.1 and 6.2 are unchecked.
- Michel, J. Algebra 215 (1999): the DOI resolves to a paywalled Elsevier page; 7 locators in §§5.2, 5.3, 6.1 and 6.2 are unchecked.
- Dehornoy and Paris, Proc. London Math. Soc. 79 (1999): no legal copy found; 1 locator in §2.1.
- Brieskorn–Saito, Deligne, Crisp, Elrifai–Morton, Garside and Malcev are cited without locators and were not opened.

## Source issues

- **Misprint** in Dehornoy 2002 at Définition 4.5, p. 28 (arXiv version): the source defines u\_f v as the positive word whose inverse ends the reversed word; it should be the positive word that begins it, as Exemple 4.6, Lemme 4.7 and Proposition 4.8 use; affects nothing.
- **Misprint** in Dehornoy 2002 at the proof of Lemme 2.2, p. 14 (arXiv version): the source cites part (iii) of Lemme 1.9, which has only parts (i) and (ii); it should cite Lemme 1.9(ii); affects nothing.
- **Misprint** in Dehornoy 2002 at the proof of Lemme 1.9, p. 9 (arXiv version): the source handles the case p = 1 by closure of P under right lcm; it should invoke closure of P under the complement; affects the proof.
- **Error** in Paris 2002 at Proposition 2.1, pp. 2–3 (arXiv version): the source lets E be any finite set with the two closure properties, and the empty set qualifies; it should require E nonempty, equivalently 1 ∈ E; affects nothing.
- **Gap** in Mortada at Lemma 2.9, p. 7 (arXiv version 3): the source states the reduction lemma for all s, t with the exponent m_st − 1, which is meaningless when m_st = ∞; it should say that sX = tY is then impossible; affects nothing.

## For the human reviewers

- none
