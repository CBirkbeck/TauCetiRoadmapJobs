# Review of ArithmeticGaloisRepresentations (pull request #6292 at 00ef3d5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 360 changed lines since `c5d46a6`. I checked the six new sections (1.18, 1.19, 2.8, 2.9, 2.10, 5.13a), the new comparison in §7.4, the pointer sentences, and the scope and supplier-contract additions. I recomputed every new statement and Check, and all of them hold. I resolved each supplier citation against `main` and ran the dependency check and the elaboration, both clean. One finding blocks: §§2.10 and 5.13a make PadicHodgeTheory a supplier of this roadmap, but PadicHodgeTheory already consumes it (§§2.4, 2.6, 6.3), so the two roadmaps now supply each other. There are three small corrections (no source locators in the new sections; the description does not name the new suppliers; §1.19's virtual classes over `ℂ` are ArtinRepresentations §1.6's `VirtualArtinRep`) and three format notes, none blocking. One question goes to the human reviewers: whether two roadmaps on `main` may supply each other when no cycle between sections arises.

## R01 (P2) — Sections 2.10 and 5.13a make PadicHodgeTheory a supplier of this roadmap, but PadicHodgeTheory already consumes it, so the two now supply each other

The binding principles give every roadmap a single direction of supply. That fails here: this roadmap now needs PadicHodgeTheory, and PadicHodgeTheory needs this roadmap.

- **The new edges.** The *Needs:* lines of §2.10 (line 2320) and §5.13a (line 3825) cite "PadicHodgeTheory §3.1" and "PadicHodgeTheory §§3.1 and 3.3". The new contract subsection "From `PadicPeriodRings`, `PadicHodgeTheory` and `NoncommutativeAndEquivariantIwasawa`" lists them as supplied.
- **The reverse edges.** On `main`, PadicHodgeTheory has a contract subsection "From ArithmeticGaloisRepresentations" (its §2.4). Its §5.4 imports §2.6's monodromy filtration and `WeilDeligneRep.IsPure`, and its §9.2 uses §6.3's Tate-curve sequence.
- **The merge order** places PadicHodgeTheory well after this roadmap, so the new edges run against it.

No section-level cycle results: PadicHodgeTheory §§3.1 and 3.3 rest on PadicPeriodRings, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NoncommutativeAndEquivariantIwasawa and PadicLocalLanglandsForGL2Qp. Of these, only FiniteFlatGroupsAndIntegralPadicHodgeTheory cites this roadmap, and only §§1.1–1.5, 2.3, 6.1 and 7.6, none of which needs §2.10 or §5.13a. The dependency check passes because it accepts any roadmap on `main` as a supplier. Before this change, this README named no roadmap later in the order as a supplier, only as a consumer.

What the two sections take from PadicHodgeTheory:
- the closure of the semistable and de Rham conditions under direct sums, tensor products, duals and subquotients (§3.1);
- the behaviour of the de Rham condition under finite extensions (§3.3);
- in the Checks: finite inertia image implies de Rham, and `⟨χ_ℓ⟩^s` has no Hodge–Tate periods (§3.3).

Two repairs would work:
- **Take the facts from suppliers earlier in the order, or state them here.** NoncommutativeAndEquivariantIwasawa §F.6.3 (de Rham ⇔ potentially semistable) already gives restriction and detection of the de Rham condition along finite extensions, since potential semistability is visibly unchanged by them. The closure of the semistable condition under the tensor operations follows from PadicPeriodRings §7.2's injective comparison maps and dimension bounds, by the dimension argument §2.10 already uses for restriction.
- **Move ownership.** Move the clauses that need PadicHodgeTheory (§2.10's tensor-category clause at `v | ℓ`, §5.13a's stability and detection clauses, and the Checks resting on its §3.3) into a section of PadicHodgeTheory, which already consumes this roadmap.

## C01 — The six new sections cite no source for their definitions or their theorems

The description says each section states "the definition in the generality those papers use". However, no locator in §§1.18, 1.19, 2.8, 2.9, 2.10 or 5.13a ties a definition to a paper, so a reader cannot check, for instance, that §5.13a's "geometric" is the literature's notion. Three locators I checked would serve, all from works the README already lists:
- **§5.13a:** Khare–Wintenberger 2009 (I), §5.1 (p. 7 of the preprint). It defines a geometric representation as unramified outside a finite set and potentially semistable above `ℓ`, the equivalent form that §5.13a proves at its end.
- **§1.19:** Deligne 1973, §1.1, p. 507. It defines `R_K(G)` as the free ℤ-module on the irreducible classes, a commutative ring under tensor product, with homomorphisms defined by additivity on exact sequences.
- **§2.8:** Deligne 1973, 2.3, p. 523. It defines unramified and tamely ramified representations of the Weil group by triviality on `I` and on `P`.

Alternatively, a section could say that it derives its statements from the sections it cites.

## C02 — The description does not say that this roadmap gains three supplier roadmaps

Before this change the README named PadicHodgeTheory and NoncommutativeAndEquivariantIwasawa nowhere, and PadicPeriodRings only in a scope table. The head cites all three in *Needs:* lines (§§2.10, 5.13a) and adds the contract subsection "From `PadicPeriodRings`, `PadicHodgeTheory` and `NoncommutativeAndEquivariantIwasawa`". The description says only "two contracts and four References entries are added". In the bullet on this roadmap under "Notes for review", the following would be accurate: "§§2.10 and 5.13a add PadicPeriodRings §§7.2–7.3, PadicHodgeTheory §§3.1 and 3.3 and NoncommutativeAndEquivariantIwasawa §F.6.3 as suppliers, with a new supplier-contract subsection."

## C03 — For `k = ℂ` and `Γ = G_F`, §1.19's `R_k(Γ)` is ArtinRepresentations §1.6's `VirtualArtinRep F`

A continuous finite-dimensional complex representation of the profinite `G_F` has finite image. So §1.19's free abelian group on irreducible classes, with `[V][W] = [V ⊗ W]`, is in that case the Grothendieck group with ring structure from `tprod` that ArtinRepresentations §1.6 defines on `main`. Without a word saying so, the two may be built as separate carriers. ArtinRepresentations is downstream of this roadmap, so a pointer sentence in §1.19 is enough: the case `k = ℂ`, `Γ = G_F` is ArtinRepresentations §1.6's `VirtualArtinRep F`. That lets ArtinRepresentations consume the general notion later.

## N01 — `deRham_iff_potentiallySemistable` is set in code font in §5.13a, in its Dependencies and in the supplier contracts, but is declared nowhere

The name is not in the pinned Mathlib or Tau Ceti, nor in any roadmap's `Suggested.lean`. NoncommutativeAndEquivariantIwasawa writes it in plain text, as a proposed name. Writing it in italics, or as "the de Rham ⇔ potentially semistable theorem of §F.6.3", would avoid suggesting a declaration.

## N02 — §1.18 ("the Lean carries ψ with the hypothesis …") and §2.8 ("the Lean reads them as …") describe Lean forms that `Suggested.lean` does not contain

"A formal statement would carry …" would say what is meant.

## N03 — Untouched text: the References entry for Neukirch (`README.md`, line 6504) lists only Ch. VII, §§7–8

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9. Carried over from the previous review; not repaired.

## Questions for the author

- Which source uses "geometric" for `ℓ`-adic representations of function fields in §5.13a's sense (unramified at almost all closed points, no condition on Frobenius eigenvalues, so the character with Frobenius value a transcendental `u ∈ ℤ_ℓ^×` is geometric)? Böckle–Harris–Khare–Thorne 2019, the function-field source the README cites, works with representations of `Γ_{K,S}` and does not use the term; I searched its text. The definition is consistent as stated; the question is only whether the term matches a published usage.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.18 canonical root, `ℓ = 3`, prime above 7 | `χ_3(Frob) = 7 ≡ 1 mod 3`; `4² = 16 ≡ 7 mod 9`, so root `≡ 4`; other root `≡ 5 ≡ 2 mod 3`, outside `1 + 3ℤ_3` | Holds |
| §1.18 Hensel step, `ℓ = 2`, `a = 3` | `|x − 1| ≤ 2⁻³ < |2|² = 2⁻²`; root `y` has `|y − 1| ≤ 2⁻²`, so `y ∈ 1 + 4ℤ_2`; `−1 ∉ 1 + 4ℤ_2` gives uniqueness | Holds |
| §1.18 Check 1, real place | `ψ(c)² = ψ(1) = 1`, `χ_ℓ(c) = −1`; contradiction iff `2 ≠ 0` in `A` | Holds |
| §1.18 Check 3, `F = 𝔽_q` | `ψ(Frob) = ±α`; geometric Frobenius acts by `α⁻¹`; DeligneWeightsAndPurity §0.15's half twist `V^{(q^{−1/2})}` with `q^{1/2} = α` gives `α⁻¹` | Holds |
| §1.19 `P_x ≡ 1` forces `x = 0` | `g = 1`: `(1 − X)^{dim V − dim W} = 1` gives equal dimensions; then equal characteristic polynomials, and Brauer–Nesbitt (§1.8) | Holds |
| §1.19 Checks 2–3 | Model `ℤ_ℓe₁ ⊕ ℓℤ_ℓe₂`: matrix `(1 ℓa; 0 1)`, trivial reduction; `ℤ_ℓ²`: `(1 ā; 0 1)`. Over `F_3`: traces `0 = 0`; `(1+X)³ = 1+X³ ≠ 1−X³` | Holds |
| §2.8 Check 4, discontinuous unramified map | `Ẑ = nẐ + ℤ` gives `Ẑ/ℤ` divisible; `nx ∈ ℤ` forces `x ∈ ℤ`; `f ≠ 0` ℚ-linear; composite vanishes at `Φ` (`Φ ↦ 1 ∈ ℤ`) | Holds |
| §2.8 tameness reflected | `P_K ⊆ G_L` gives `P_L = P_K ∩ G_L = P_K`; `ρ|_{G_L}` kills `P_L` | Holds |
| §2.9 conjugation and Check 1 | `(h,1)(φ̂(w),w̄)(h⁻¹,1) = (h φ̂(w) w̄(h)⁻¹, w̄)` (RG2.5.2's law); norm-one torus: `2·σ̄(2)⁻¹ = 2·2 = 4` | Holds |
| §2.9 Check 2 | `Ĝ(ℚ)^{I_K} = {±1}`, inversion fixes `±1`, so `h s Φ̄(h)⁻¹ = s`: two classes `s = ±1` | Holds |
| §2.10 local-at-`ℓ` route | Eigenvalue `α` a root of unity with `v_ℓ(α−1) ≥ 2`; `ζ ≠ 1` has `v_ℓ(ζ−1) ≤ 1` (max `ℓ = 2`, `ζ = −1`) | Holds |
| §2.10 Check 3, `ℓ = 2`, `ℚ(√−3)` | Exponent 1: `F_0 = ℚ`, `v_2(−1−1) = 1 < 2`, so the argument fails; exponent 2: `−1 ∉ 1+4ℤ_2`, `F_0 = ℚ(√−3)` | Holds |
| §2.10 Check 2, curve 11a1 | Root number `+1` (rank 0) equals `a_11` for prime conductor: `a_11 = 1`, split; §3.6 computes `−c₆ ≡ 1` square mod 11 | Holds |
| §2.10 Weil–Deligne criterion | `ρ(σ) = r(σ)exp(t(σ)N')` with `r(σ)` of finite order commuting with `N'`: Jordan decomposition, unipotent iff `r(σ) = 1` | Holds |
| §5.13a Checks 2–3 | `⟨χ⟩^s`, `s ∉ ℤ`: not Hodge–Tate; `det(⟨χ⟩^s ⊕ ⟨χ⟩^{−s}) = 1` is geometric, the sum is not | Holds |
| §5.13a one faithful `r` suffices | `G = G_m`, `r = id`: `χ^k` is `V^{⊗k}` or `(V^∨)^{⊗−k}`; generally `W ⊂ O(G)^{dim W}` is a subquotient of tensor sums | Holds |
| §7.4 trace form against balance | `n=4, ℓ=5`: `a−b ∈ {0,±4}` admitted, `±4` scalars; `n=3, ℓ=3`: `±3 ≡ 0` admitted; `n=4, ℓ=3`: `±2 ≡ ∓1` | Holds |
| §7.4 comparison with GlobalGaloisDeformationsPartII §0.2 | `a²+b²−1 = n(n−1)/2` gives `(a−b)² = 2−n`; complex place: `n²−1 = n(n−1)/2` gives `n = 1` | Holds |
| R01 two-way supply | Order: this roadmap 63, PadicHodgeTheory 133; PadicHodgeTheory §§5.4, 9.2 consume §§2.6, 6.3; new *Needs:* in §§2.10, 5.13a cite its §§3.1, 3.3 | Finding |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | EtaleCohomologyFoundations §F.4.0 | yes | yes: `TauCeti.ContinuousRep.baseChange` along a continuous coefficient map, for a finite module with its module topology; pure-tensor and identity/composition comparisons (`baseChangeSelfIso`, `baseChangeTransIso`) | citation in the untouched coefficient-extension paragraph; the change adds only the §1.18 pointer |
| §1.18 (Check) | DeligneWeightsAndPurity §0.15 | yes | yes: `V^{(q^{−1/2})}`, depends on the choice of `q^{1/2}` | a consumer; a comparison, not a *Needs:* entry |
| §2.8 | ClassFieldTheory Layer 9 | yes | yes: `inertiaToWeil` open embedding, `weilDegree` with kernel inertia | — |
| §2.8 | LocalFieldsRamification | yes (completed) | yes: unramified extensions, Frobenius | as cited elsewhere in Layer 2 |
| §2.9 | ReductiveGroupsPartII RG2.5.2 | yes | yes: three forms, multiplication law, direct product when the action is trivial, norm-one torus | — |
| §2.10 | PadicPeriodRings §7.2 | yes | yes: injective comparison maps for every linear `V`; dimension bounds | — |
| §2.10, §5.13a | PadicPeriodRings §7.3 | yes | yes: coefficient-independent semistable and de Rham predicates | — |
| §2.10, §5.13a | PadicHodgeTheory §3.1 | yes | yes: admissible representations closed under ⊗, duals, subobjects, quotients | R01 |
| §5.13a | PadicHodgeTheory §3.3 | yes | yes: de Rham commutes with finite extensions; finite inertia image implies de Rham | R01 |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes: de Rham ⇔ potentially semistable, every finite-dimensional continuous representation over every `p`-adic field | N01 |
| §2.10 (prose) | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes: `D_pst` of potentially semistable representations | pointer only |
| §5.13a | ReductiveGroups Layer 1 | yes | yes: regular representation; faithful representation ⇔ closed immersion | — |
| §7.4 | IntegralHeckeAndGaloisDeterminants Layer 1 (§§1.2, 1.3, 1.7) | yes | yes for the algebraic reconstruction: semisimple over algebraically closed `k`, `d ≥ 1` (§1.2); henselian local `A`, `D̄` split and absolutely irreducible (§1.3); GL pseudocharacters (§1.7) | untouched paragraph *Representations from determinants*; continuity of `ρ` and splitness of `D̄` over a finite residue field are §7.4's own clauses |
| §7.4 | GlobalGaloisDeformationsPartII §0.2 | yes | yes: fixed `Lie(G^der)` has dimension `dim Flag` at every infinite place, `p` odd | a consumer; comparison only |

- Previous review (of `340fcd3`, another pull request): no finding, no correction; its N01 (Neukirch entry) is not repaired, carried as N03.
- Changed passages: the six new sections, the §7.4 addition, pointer sentences in §§1.2, 1.9, 2.2 and the Layer 2 and 5 introductions, the build guide, scope and contracts. No layer or item is removed or renumbered; no other roadmap cites the new ids.
- Seeded sample: only §2.8 falls in the changed text; it has no source locator, and its Checks were computed above. §§3.2, 3.3, 3.7, 4.6, 4.7, 5.4, 5.12, 5.13, 6.1, 6.3, 6.6, 7.7, 7.8 and 7.9 are untouched and unaffected; §§3.0, 3.6, 5.13, 6.3 and 6.6 were read for what the new Checks take from them.
- Source locators checked: Khare–Wintenberger 2009 (I) §5.1, preprint p. 7 (`khare-wintenberger-2009-i` line 254); Deligne 1973 §1.1, p. 507 (`deligne-1973-constantes` line 137); Deligne 1973, 2.3, p. 523 (line 629).
- Library declarations opened at the pins (10): `continuousLocalCyclotomicCharacter` (TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Cyclotomic/Character.lean:71); `jordanHolderMultiplicity` (RingTheory/CompositionSeries/Multiplicity.lean:216); `jordanHolderMultiplicity_eq_add_of_exact` (Additivity.lean:152); `inertiaSubgroup` and `exists_isArithFrobeniusLift` (NumberTheory/LocalField/Unramified/Inertia/Basic.lean:122, 404); `wildInertiaSubgroup` (WildInertia/Basic.lean:161); `weilDegree` (NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean:237); Mathlib `hensels_lemma` (NumberTheory/Padics/Hensel.lean:460, over `ℤ_[p]`, which is enough for §1.18); `FreeAddCommGroup` (GroupTheory/FreeAbelianGroup.lean); `SemidirectProduct` (GroupTheory/SemidirectProduct.lean:50).
- Cross-roadmap citations resolved on `main`: 14, as in the table; no gap token or "must provide" in the folder; nothing changed outside the pull request's folders.
- Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. It does not see R01: it accepts any roadmap on `main` as a supplier.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 20 `declaration uses sorry` warnings, nothing else; automatic checks all passed. No declaration was added or restated, so no `#check` re-comparison or one-tactic probe was needed; the downstream-use check is for full reviews only.
- Ownership: searched `main` and the open heads for global semistable, geometric, unramified-L-parameter, half-twist and virtual-class owners. LanglandsParameterStacks uses "unramified parameter" only in Checks; FiniteFlatGroupsAndIntegralPadicHodgeTheory's `IsSemistable` is local. The one coincidence is C03.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties. Shared: virtual classes over `ℂ` (ArtinRepresentations §1.6 `VirtualArtinRep F` = §1.19's `R_ℂ(G_F)`; owner of the general notion: this roadmap, ArtinRepresentations being downstream; see C03). Nothing else shared: PotentialAutomorphyInfrastructurePartII uses local de Rham and semistable conditions only, and NeronModelsAndSemistableAbelianVarieties owns semistability of abelian varieties, not of Galois representations. Open pull request #5417 changes this folder and merges cleanly with this one; no open pull request drops an id this README cites.

Source independence: changed passages only; 3 passages compared with 2 sources (§1.19 with Deligne 1973 §1.1, French, no translated run beyond the forced dozen-word definition; §2.8 with Deligne 1973 2.3; §5.13a with Khare–Wintenberger 2009 (I) §5.1), none shared beyond forced terms. §§1.18, 2.9, 2.10 and the §7.4 addition cite no source text that could be read. Largest share among changed passages: Calegari–Geraghty 2018 §8.4, 1 of 1 locators. Arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; the new §5.13a is the "geometric" hypothesis of Khare–Wintenberger 2009 (I) §5.1. Rests on the README's summary and that source.

## Not verifiable

- Calegari–Geraghty 2018, §8.4 (the trace form of balance, cited again in the §7.4 addition): not in the sources cache; the locator was already on `main` and was not opened.
- Khare–Wintenberger 2009 (II): settled as uncertified; not needed by the changed text.

## Source issues

- none

## For the human reviewers

- R01 rests on the principle of one direction of supply between roadmaps. The dependency check passes it because both roadmaps are on `main`, and no cycle arises between sections: PadicHodgeTheory §§3.1 and 3.3 need no section of this roadmap.
