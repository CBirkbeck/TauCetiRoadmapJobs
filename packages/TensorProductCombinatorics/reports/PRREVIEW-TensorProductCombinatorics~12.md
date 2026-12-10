# Review of TensorProductCombinatorics (pull request #5317 at 5c0b808)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 136 changed lines since `32c9f79`. Every gap token the change replaces now cites a section that exists and states what is used: SchurWeyl §§7.1–7.2, 7.5 and the new §§7.10–7.11, ClassicalGroups Layer 6A, and Tau Ceti `TauCeti.isEmpty_lrTableau_of_card_ne`. Also checked: the sampled §2.3 against its two sources, the record of layers and items, the dependency check, the elaboration and the pull request's text, and none of these gives a finding. There are five small corrections and no format notes. Two corrections are on the change: the `Suggested.lean` docstring still calls the §2.7 carriers a declared gap, and §8.2 does not name SchurWeyl's semistandard evacuation. Three are on untouched text: the pinned Tau Ceti already proves §2.3's statements, but the README does not name the declarations; a factor in a §7.2 Check is wrong; and §2.3 cites RootSystems Layer 5 for a type-A model that RootSystems does not state. Nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still says the §2.7 carriers are "a declared ClassicalGroups gap", but the change replaced that gap with a citation

Because of this, the Lean file gives a reason for leaving §2.7 unstated that no longer holds. At this head, §2.7 and its *Needs:* line cite ClassicalGroups Layer 6A, and the README has no gap token. ClassicalGroups' own `Suggested.lean` declares the carriers, as `DiagonalOvergroups.scalarDiagonal`, `DiagonalOvergroups.determinantEqual` and `DiagonalOvergroups.external`. The clause to change is in `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`, line 40. It could read: "(2.7: the overgroup carriers and the external representation are ClassicalGroups Layer 6A's, declared in that roadmap's file, which this file does not import)".

## C02 — In §8.2, the rewritten sentence describes only SchurWeyl's standard-tableau evacuation, but the cited SchurWeyl §7.2 also provides the semistandard evacuation that §8.2 compares with

The sentence "SchurWeyl's standard-tableau evacuation (SchurWeyl §§7.2, 7.11) is a comparison, not the definition of the semistandard operation" is on lines 1937–1939. It leaves the "evacuation/rectification" of line 1935, which the Bender–Knuth composition must equal, without a named provider. An implementer would therefore build semistandard evacuation a second time.

SchurWeyl §7.2 is unchanged and on `main`. For words on `Fin d` it defines semistandard evacuation as a 180° rotation, the complement `i ↦ d−1−i`, then rectification. It proves that this is a shape-preserving involution that reverses the content, and that `P(reverseComplement w) = evac_d(P(w))`. Item 3 of the new §7.11 identifies standard evacuation on tableaux with n cells with `evac_n`. On B_λ this is the same map as ξ_λ: for n = 2 and shape (1), `evac_2` exchanges the two tableaux and reverses the weight (1,0) ↔ (0,1), as §8.2's second Check requires.

One possible repair: "prove its equality with the semistandard evacuation `evac_n` of SchurWeyl §7.2". The involutivity that §8.2 claims would then follow from SchurWeyl's. The standard-tableau sentence would stay as the comparison for content (1ⁿ) through §7.11. The §§7.2, 7.11 entry of the supplier contracts (line 2573) would also name `evac_d`.

## C03 — Untouched text: the pinned Tau Ceti proves §2.3's four statements and §2.2's equivalence, but the README names none of the declarations and `Suggested.lean` restates the four with `sorry`

A reader cannot tell from the roadmap that its hive model of the Littlewood–Richardson rule is already in the library. At the pin, Tau Ceti has the following (files under `TauCeti/Combinatorics/Hive/`):

- **§2.3.** `Multiplicity.lean` proves `TauCeti.Hive.schur_mul_eq_finsum_hiveCount` (over every commutative semiring), `TauCeti.Hive.finrank_hom_eq_hiveCount`, `TauCeti.Hive.finrank_invariants_eq_hiveCount` and `TauCeti.Hive.hiveCount_comm`. They have the same statements as §2.3's bullets, on Tau Ceti's own `TauCeti.Hive.hiveCount` and `productBoundary`, with the dual given by `TauCeti.DominantWeight.dual`.
- **§2.2.** `LittlewoodRichardson.lean` builds `TauCeti.Hive.fixedIntegerHiveEquivLRTableau` onto `TauCeti.LRTableau`, and its signed form `TauCeti.Hive.fixedIntegerHiveDetShiftEquivLRTableau`.
- **§§1.1–1.2.** `Fibre.lean` and `Boundary.lean` have `TauCeti.Hive.finite_fixedIntegerHive`, `TauCeti.Hive.hiveCount` and `TauCeti.Hive.boundary_antitone`.
- **§§2.1, 2.4 and Layer 3, in part.** `GelfandTsetlin.lean`, `Pieri.lean` and `Octahedron/` cover parts of these.

This pull request did not write these items, and the change does not affect them. A separate change would give each completed item an *In Tau Ceti:* line naming its declarations. Following the roadmap's practice, it would also remove from `Suggested.lean` the four §2.3 declarations, together with `finite_fixedIntegerHive` and `boundary_antitone`, since the pin proves them.

## C04 — Untouched text: the last clause of the first Check of §7.2 gives the factor for the generator convention iH as 2π, but it is 1/(2π)

This clause (line 1738) is unchanged from the earlier review of this folder, which raised the same point. With the Fubini–Study form of area 1, the generator −2πiH for H = diag(1,0) rotates ℂP¹ with period 1, so its Hamiltonian has a range of length 1, as the Check says. Since iH = −(1/(2π))·(−2πiH), the Hamiltonian of iH is −1/(2π) times that one: the image is flipped and has length 1/(2π). A separate change would read "would scale the image by 1/(2π) and flip it".

## C05 — Untouched text: §2.3 cites RootSystems Layer 5 for a type-A model in the sum-zero hyperplane of ℚ^(r+1), but RootSystems states no such model

An implementer of §2.3's root-coordinate map would look in RootSystems Layer 5 for the model to compare with, and would not find it there. The same citation appears in §2.3's sentence on lines 777–779 and its *Needs:* line (line 786), in §2.6 (line 931), in Layer 2's Dependencies (line 996), in Scope and ownership (line 2433) and in the RootSystems supplier contract (line 2615). None of these was written by this change: line 996 was only reflowed.

RootSystems Layer 5 (§§5.1–5.3) covers the base stabilizer, diagram automorphisms with isogeny lattices, and full integral data. Type A appears only in §3.2: there the Weyl group is the symmetric group on n + 1 letters and acts on the roots eᵢ − eⱼ. The native rational model that RootSystems cites, `TauCeti.DynkinType.rationalRootSystem` (Tau Ceti `LinearAlgebra/RootSystem/SimplyConnectedRootDatum/Rational.lean`), is a root pairing on `Fin t.rank → ℚ`. So the clause "its `A r` convention uses ℚ^(r+1)" does not describe it. At the pin, Tau Ceti has `RootPairing.typeABase` (`LinearAlgebra/RootSystem/TypeAPairing.lean`), the base of consecutive differences of any root pairing whose roots are the eᵢ − eⱼ, but no root pairing on the sum-zero hyperplane.

A separate change could cite RootSystems §3.2 for type A and state GLₙ's sum-zero root model in §2.3 itself, using `RootPairing.typeABase` for its base. The clause about ℚ^(r+1) and the Layer 5 entries would then go.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, ClassicalGroups 6A: for n ≥ 2, the connected complex overgroups of Δ are exactly four | n = 1, n = 2, real subgroup ℝ₊I·Δ | n = 2: complex dims 4, 5, 7, 8, all distinct; n = 1: H_sc = P, H_det = Δ; ℝ₊I·Δ has real dim 5, not complex | holds as stated | none |
| Contract: H ↦ goursatFst H is an order isomorphism for H ⊇ Δ | Δ, H_sc, H_det, P at n = 2; N = μ₂ at n = 1 | N = {I}, ℂˣI, SL₂, GL₂; inverse N ↦ {(g,h) : gh⁻¹ ∈ N}; μ₂ gives the disconnected {(±h,h)} | holds for every H ⊇ Δ | none |
| §2.7 and contract: twist c ↦ c^\|λ\| on H_sc | rank 1, a = −1, b = 2, (g,c) = (3,2); n = 2, λ = μ = (1,0) | (6,3) acts by 6⁻¹·3² = 3/2 = c^a·g^(a+b); n = 2: c acts by c on V⊗V | holds; "first factor" and "second factor" agree | none |
| Contract: the restriction to H_det is irreducible | n = 1; n = 2, λ = μ = (1,0) | n = 1: H_det = Δ, a one-dimensional character; n = 2: V⊗V irreducible under SL₂×SL₂, splits 3+1 on Δ | holds | none |
| Contract: c^κ_(μ,ν) = 0 unless μ ≤ κ (§7.2) and \|κ\| = \|μ\|+\|ν\| (Tau Ceti) | μ = ν = (1); κ = (1), (2), (1,1), (2,1) | κ = (1): μ ≤ κ but 1 ≠ 2, no tableau; (2), (1,1): 1 each; (2,1): 0 | both conditions needed; both cited | none |
| §6.5 through SchurWeyl §§7.5, 7.10 | Gr₁(ℂ²), Gr₂(ℂ⁴) | s₁² = s₂ + s₁₁: both outside 1×1, so σ₁² = 0 on ℙ¹; both inside 2×2, so σ₁² = σ₂ + σ₁₁ | holds | none |
| Contract §§7.2, 7.11: RSK takes reverse complement to evacuation | σ = 1 0 2; σ = 1 0 2 3 | σ♯ = 0 2 1, P = Q = 0 1/2 = evac(0 2/1); σ♯ = 0 1 3 2, P = 0 1 2/3 = evac(0 2 3/1) | holds | none |
| §8.2: ξ_λ against SchurWeyl's `evac_n` | n = 2, shape (1); n = 3, shape (2,1) | `evac_2` swaps 0 ↔ 1, weight (1,0) ↔ (0,1), as §8.2's Check; `evac_3`(0 2/1) = 0 1/2 | same map | C02 |
| Headline `finrank_hom_eq_hiveCount` (§2.3) | n = 2, λ = μ = (1,0) | γ = (2,0), (1,1): 1 each, others 0; dims 3 + 1 = 4 = 2·2; KTW, Theorem 1, for signed weights | holds | C03 |
| Headline saturation (§4.6) | λ = μ = (1,0), γ = (1,1), N = 2 | c = 1; s₂² = s₄ + s₃₁ + s₂₂, so c^(2,2)_((2,0),(2,0)) = 1 | holds | none |
| Headline Hermitian (§7.4) | n = 1; n = 2, A = diag(1,0), B = diag(0,1), C = −I | n = 1: α+β+γ = 0 on both sides; n = 2: spectra (1,0), (1,0), (−1,−1), sum 0, one hive | holds | none |
| Headline multiplicity-one stretching (§6.8) | λ = μ = (1,0), γ = (2,0), d = 2 | count 1; s₄ occurs once in s₂², so the stretched count is 1 | holds | none |
| `Suggested.lean` docstring on §2.7 | README gap tokens; ClassicalGroups `Suggested.lean` | 0 tokens; `scalarDiagonal`, `determinantEqual`, `external` declared there | stale | C01 |
| §7.2, first Check (untouched) | H = diag(1,0); generator −2πiH against iH | period 1: range 1 = area; iH = −(1/2π)(−2πiH): range 1/(2π), flipped; text says 2π | factor inverted | C04 |
| §2.3 root map ζ = Σ_(k<n)(Σ_(i≤k)ζᵢ)(e_k − e_(k+1)) against RootSystems' model | n = 2, ζ = (1,−1); n = 3, ζ = (1,0,−1) | partial sums 1 → e₀−e₁ = ζ; 1,1 → e₀−e₂ = ζ; native A₁ ambient `Fin 1 → ℚ`, dimension 1, against the sum-zero line in ℚ² | map correct; supplier wrong | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | SchurWeyl §7.2 | yes | yes | `LRTableau inner outer content`, ballot reading word read right to left, top to bottom |
| §2.2 | SchurWeyl §7.1 | yes | yes | skew semistandard carrier, bounded versions, straight-shape conversions |
| §2.3 | SchurWeyl §7.2 | yes | yes | LR rule in every finite alphabet over every commutative semiring |
| §2.3 | ClassicalGroups Layers 3–4 | yes | yes | §4.1 Hom dimension = Schur coefficient (polynomial shapes), moved to rational weights by §3.3's determinant twist; GLₙ characters §§4.2–4.3; weights and slₙ comparison §§3.1–3.2, 3.4 |
| §2.3 | ReductiveGroups Layer 6 | yes | yes | char-0 complete reducibility of rational representations, comodule level; FDRep form is ClassicalGroups §0.4; Schur's lemma is Mathlib `FDRep.finrank_hom_simple_simple` |
| §2.3 | RootSystems Layer 5 | yes | no | Layer 5 is root automorphisms; type A is §3.2; native rational `A r` lies in `Fin r → ℚ`, not sum-zero ℚ^(r+1); citation unchanged by this change (C05) |
| §2.4 | SchurWeyl Layer 7 | yes | yes | ω in §7.5; LR in §7.2 |
| §2.7 | ClassicalGroups Layer 6A | yes | yes | H_sc = {(λg,g)}, H_det = ker r; `(g,λ₀) ↦ λ₀^(Σλᵢ)ρ(g)⊗σ(g)`; H_det irreducible; Hom transport |
| Layer 2 Dependencies | ClassicalGroups Layers 3–6 and 6A | yes | yes | — |
| §6.5 | SchurWeyl §7.5 | yes | yes | Λ_R for every commutative ring, Schur basis, specialisations |
| §6.5 | SchurWeyl §7.10 (new) | yes | yes | LR rule in Λ_R, derived from §§7.2 and 7.5 |
| Layer 6 Dependencies | SchurWeyl §§7.5, 7.10 | yes | yes | — |
| §8.2 | SchurWeyl §7.1 | yes | yes | skew carrier |
| §8.2 | SchurWeyl §7.2 | yes | yes | also defines semistandard `evac_d`, which the text does not name (C02) |
| §8.2 | SchurWeyl §7.11 (new) | yes | yes | RSK and reverse complement; standard evacuation equals `evac_n` |
| §8.2 | ClassicalGroups Layer 6 | yes | yes | §6.3 consumes `TauCeti.gtPatternEquivSSYT` and gives the content/weight comparison by row-size differences that §8.2's transport uses |
| Layer 8 Dependencies | SchurWeyl §§7.1–7.2, 7.11 | yes | yes | — |
| §9.2 and Layer 9 Dependencies | SchurWeyl §7.1 | yes | yes | inward and reverse slides, rectification |
| Supplier contracts | Tau Ceti `TauCeti.isEmpty_lrTableau_of_card_ne` | yes, `Young/LittlewoodRichardson/Basic.lean` | yes | hypothesis `outer.card ≠ inner.card + μ.card` |

- Change: 136 lines (69 added, 67 removed), README only. The README has 9 layers at the merge base and 9 at this head; none is removed or retitled, and no item is removed. No Lean declaration is changed. The one removed bullet (Downstream consumers) is contradicted by ClassicalGroups Layer 6A ("No tensor-multiplicity computation is a prerequisite").
- Source locators checked: 2, those of the changed §2.3. Knutson–Tao–Woodward, *A positive proof*, Theorem 1 (p. 4) covers signed weights. Knutson–Tao I, Theorem 4 (Appendix 1, p. 32) with Appendix 2, Proposition 4 (p. 34). Both support the statements as written. The other sampled targets are in untouched text.
- Library declarations opened at the pins. Tau Ceti: `isEmpty_lrTableau_of_card_ne`, `LRTableau`, `natCard_lrTableau_bot_left`; `TauCeti.Hive.*` in `Multiplicity.lean`, `LittlewoodRichardson.lean`, `Fibre.lean` and `Boundary.lean`; `DominantWeight.dual`, `stableSchur`, `stableSymmetricProj_injective`, `SymmetricFunction.specialization`, `diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`. `TauCeti.DynkinType.rationalRootSystem` (`SimplyConnectedRootDatum/Rational.lean`), `RootPairing.typeABase` (`TypeAPairing.lean`). Mathlib: `Subgroup.goursatFst`, `mem_goursatFst`, `normal_goursatFst` (`GroupTheory/Goursat.lean`); `FDRep.finrank_hom_simple_simple` (`RepresentationTheory/FDRep.lean`). Tau Ceti has no stable LR rule and no evacuation, so SchurWeyl §§7.10–7.11 duplicate nothing at the pin.
- Cross-roadmap citations resolved: the 19 rows above, against SchurWeyl at this head and ClassicalGroups, ReductiveGroups and RootSystems at this head (unchanged from `main`). No id this roadmap cites is dropped by an open pull request, and this change drops no id.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 `sorry` warnings, no error and no other warning. The worker's automatic checks all passed.
- Earlier review of this folder (a different pull request's head): it had no findings, and its one small correction is unchanged here and carried as C04.
- Pull request text, read against the head: the title; "6 gap declarations become ordinary citations: 3 of the new units and 3 of material that main already had"; the removed Downstream-consumers bullet; and the Layer 6A entry stating the order isomorphism for every H ⊇ Δ. None is contradicted, and no change to this folder goes unstated.

Downstream use: §2.7, the comparison of hive counts with the overgroup restrictions, 6 clauses: G, P, Δ, H_sc, H_det → ClassicalGroups 6A (`DiagonalOvergroups.*`); V_λ, V_μ → Tau Ceti `TauCeti.rationalWeylFDRep`; external V_λ⊠V_μ → ClassicalGroups 6A `DiagonalOvergroups.external`; H_sc ≅ G×ℂˣ with the twist → ClassicalGroups 6A `DiagonalOvergroups.scalarRestriction_exists_orderIso`; c^γ_(λ,μ) = hiveCount → §2.3 (Tau Ceti `TauCeti.Hive.finrank_hom_eq_hiveCount`); H_det irreducibility → ClassicalGroups 6A `DiagonalOvergroups.external_determinantEqual_irreducible`.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody. The diagonal overgroups and their restrictions belong to ClassicalGroups Layer 6A, which §2.7 cites, so there is one owner. SchurWeyl §7.2 owns semistandard evacuation; §8.2 compares its crystal involution with it but names only the standard-tableau case (C02). SchubertGeometry and KacMoody share nothing the change touches.

Source independence: changed passages only; 6 passages (§§2.2, 2.3, 2.7, 6.5, 8.2 and the SchurWeyl and ClassicalGroups contract entries) compared with 2 sources (Knutson–Tao–Woodward, *A positive proof*, §§2–4; Knutson–Tao I, Appendices 1–2), none shared. The largest share of locators is Henriques–Kamnitzer, 23 of about 104 mentions. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Littlewood–Richardson cone and Fulton's multiplicity-one conjecture (Knutson–Tao–Woodward 2004), the octahedron-recurrence proof of the rule (Knutson–Tao–Woodward 2004) and the crystal commutor (Henriques–Kamnitzer 2006). This rests on the README's summary and references, and on KT I and KTW, *A positive proof*, as read.

## Not verifiable

- Fulton, *Young Tableaux*, chapters 1–3 and §§5.1–5.3, cited in the reworded References entry as the source of SchurWeyl §§7.1–7.2: there is no legal copy online. SchurWeyl's own locators (§§1.1–3.2, 5.1–5.2, App. A.1) fall inside the stated range.

Automatic checks set aside as false positives: the signature listing reports a declaration named `and` at line 28, which is the phrase "theorem and saturation" inside the module docstring. Its four dropped-binder leads are also set aside: `[Fintype ι]` on the column-basis, coordinate and wall-index definitions of §1.5, and `[Finite κ]` on the root-coordinate structure of §2.6, are binders those types do not use.

## Source issues

- **Misprint** in Knutson–Tao, honeycomb model I (arXiv math/9807160) at Appendix 2, after Proposition 4, p. 34: the source says the rhombus inequalities (obtuse sum minus acute sum nonnegative) make the piecewise-linear extension convex; it should say concave (−h convex), as −x² shows; affects nothing.

## For the human reviewers

- none
