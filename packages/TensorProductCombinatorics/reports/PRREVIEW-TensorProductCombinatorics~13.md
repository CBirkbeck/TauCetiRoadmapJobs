# Review of TensorProductCombinatorics (pull request #5317 at 5c5a00d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 136 changed lines since `32c9f79`. The folder is the same as at the head the previous review read, and that review had no findings; this round checked the change again from the suppliers' text. Every gap token the change replaces cites a section that exists and states what is used (SchurWeyl §§7.1–7.2, 7.5, 7.10, 7.11, ClassicalGroups Layer 6A, Tau Ceti `TauCeti.isEmpty_lrTableau_of_card_ne`), the sampled §6.5 agrees with Buch §3, and the record of layers, the dependency check, the elaboration and the pull request's text give no finding. Accepted, with five small corrections and no format notes, none blocking: two on the change (a stale clause of the `Suggested.lean` docstring; §8.2 does not name SchurWeyl's semistandard evacuation) and three on untouched text. Nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still says the §2.7 carriers are "a declared ClassicalGroups gap", but the change replaced that gap with a citation

The Lean file therefore gives a reason for leaving §2.7 unstated that the README no longer supports. At this head §2.7 and its *Needs:* line cite ClassicalGroups Layer 6A, the README has no gap token, and ClassicalGroups' own `Suggested.lean` declares the carriers (`DiagonalOvergroups.scalarDiagonal`, `DiagonalOvergroups.determinantEqual`, `DiagonalOvergroups.external`). The clause is in `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`, line 40. It could read: "(2.7: the overgroup carriers and the external representation are ClassicalGroups Layer 6A's, declared in that roadmap's file, which this file does not import)".

## C02 — In §8.2 the rewritten sentence names only SchurWeyl's standard-tableau evacuation, although the cited SchurWeyl §7.2 also defines the semistandard evacuation that §8.2 compares with

The sentence "SchurWeyl's standard-tableau evacuation (SchurWeyl §§7.2, 7.11) is a comparison, not the definition of the semistandard operation" (lines 1937–1939) leaves the "evacuation/rectification" of line 1935, which the Bender–Knuth composition must equal, without a named provider, so an implementer would build semistandard evacuation a second time.

SchurWeyl §7.2 defines semistandard evacuation on `Fin d` (rotate by 180°, complement by `i ↦ d−1−i`, rectify), proves it a shape-preserving involution reversing the content, and proves `P(reverseComplement w) = evac_d(P(w))`; item 3 of §7.11 identifies standard evacuation on n cells with `evac_n`. On B_λ this is ξ_λ: for n = 2, `evac_2` exchanges the two tableaux of shape (1), reversing (1,0) ↔ (0,1), and on shape (2) sends 11 ↦ 22, 12 ↦ 12, as the second and third Checks of §8.2 require. One possible wording: "prove its equality with the semistandard evacuation `evac_n` of SchurWeyl §7.2"; the standard-tableau sentence would stay as the comparison in content (1ⁿ) through §7.11, and the §§7.2, 7.11 entry of the supplier contracts would also name `evac_d`.

## C03 — Untouched text: the pinned Tau Ceti proves §2.3's four statements and §2.2's equivalence, but the README names none of the declarations and `Suggested.lean` restates the four with `sorry`

A reader cannot tell from the roadmap that its hive model of the Littlewood–Richardson rule is already in the library. At the pin, `TauCeti/Combinatorics/Hive/Multiplicity.lean` proves `TauCeti.Hive.schur_mul_eq_finsum_hiveCount` (over every commutative semiring), `TauCeti.Hive.finrank_hom_eq_hiveCount`, `TauCeti.Hive.hiveCount_comm` and `TauCeti.Hive.finrank_invariants_eq_hiveCount`, the statements of §2.3's bullets (README lines 791–800). The change does not affect these items. A separate change would give each completed item an *In Tau Ceti:* line naming its declarations and, following the roadmap's practice, take the restatements the pin proves out of `Suggested.lean`.

## C04 — Untouched text: the last clause of the first Check of §7.2 gives the factor for the generator convention iH as 2π, but it is 1/(2π)

The clause is on line 1738. A Hamiltonian is linear in its generator and iH = −(1/(2π))·(−2πiH), so if −2πiH for H = diag(1,0) has a Hamiltonian of range 1 (the Fubini–Study area, as the Check says), that of iH has range 1/(2π), with the sign reversed. A separate change would read "would scale the image by 1/(2π) and flip it".

## C05 — Untouched text: §2.3 cites RootSystems Layer 5 for a type-A model in the sum-zero hyperplane of ℚ^(r+1), but RootSystems states no such model

An implementer of §2.3's root-coordinate map would look in RootSystems Layer 5 for the model to compare with and not find it. The sentence is on lines 777–779 ("its `A r` convention uses ℚ^(r+1)"); the change wrote none of it. RootSystems Layer 5 (§§5.1–5.3) is the base stabilizer, oriented diagrams with isogeny lattices, and full integral data; type A appears only in its §3.2 (the symmetric group acting on the roots eᵢ − eⱼ), and its README has no sum-zero hyperplane. A separate change could cite RootSystems §3.2 for type A and state GLₙ's sum-zero root model in §2.3 itself.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, ClassicalGroups 6A: for n ≥ 2 the connected complex overgroups of Δ are exactly four | n = 1, n = 2 | n = 2: complex dimensions 4, 5, 7, 8, distinct; n = 1: H_sc = P, H_det = Δ, as 6A and §2.7's Check say | holds | none |
| Contract: H ↦ goursatFst H is an order isomorphism for every H ⊇ Δ | Δ, H_sc, H_det, P; general normal N | N = {I}, ℂˣI, SLₙ, GLₙ; inverse N ↦ {(g,h) : gh⁻¹ ∈ N}, closed under product since g(g′h′⁻¹)g⁻¹·gh⁻¹ ∈ N | holds | none |
| §2.7: restriction to H_sc is ⊕ c^γ V_γ⊠χ, χ(c) = c^\|λ\| | rank 1, a = −1, b = 2, (g,c) = (3,2); n = 2, λ = μ = (1,0) | (6,3) acts by 6⁻¹·3² = 3/2 = 2⁻¹·3¹; n = 2: c acts by c on V⊗V | holds; agrees with 6A's Check | none |
| §2.7 Check: {(rI,I) : r > 0}·Δ is real, not complex | n = 1 | real dimension 3, strictly between 2 (Δ) and 4 (P); odd, so not complex | holds | none |
| Contract: c^κ_(μ,ν) = 0 unless μ ≤ κ (§7.2) and \|κ\| = \|μ\|+\|ν\| (Tau Ceti) | μ = ν = (1); κ = (1), (2), (1,1) | κ = (1): μ ≤ κ but 1 ≠ 2, no tableau; (2), (1,1): 1 each | both needed, both cited | none |
| §2.2 onto `LRTableau λ γ μ` | n = 2, λ = μ = (1,0); γ = (2,0), (1,1) | one tableau each (the letter 0 in row 0, resp. row 1): a_(1,1) = 1, resp. a_(1,2) = 1 | counts 1, 1 | none |
| §6.5 through SchurWeyl §§7.5, 7.10 | Gr₁(ℂ²), Gr₂(ℂ⁴) | s₁² = s₂ + s₁₁: both outside 1×1, σ₁² = 0; inside 2×2, σ₁² = σ₂ + σ₁₁; s₁s₂ = s₃ + s₂₁ ↦ σ₂₁ | holds; matches Buch, Example 3.11 | none |
| Contract §§7.2, 7.11: RSK takes the reverse complement to evacuation | σ = 1 0 2 | σ♯ = 0 2 1; P(σ♯) = Q(σ♯) = 0 1/2; evac(0 2/1) = 0 1/2 by two slides | holds | none |
| §8.2: ξ_λ against SchurWeyl's `evac_n` | n = 2, shapes (1), (2) | `evac_2`: 0 ↔ 1; 00 ↦ 11, 01 ↦ 01 | same map | C02 |
| `Suggested.lean` docstring on §2.7 | README gap tokens; ClassicalGroups `Suggested.lean` | 0 tokens; three carriers declared there | stale | C01 |
| Headline `finrank_hom_eq_hiveCount` (§2.3) | n = 2, λ = μ = (1,0) | γ = (2,0), (1,1): 1 each; dimensions 3 + 1 = 4 = 2·2 | holds; proved at the pin | C03 |
| §7.2, first Check (untouched) | generator −2πiH against iH | iH = −(1/2π)(−2πiH): range 1/(2π), flipped; text says 2π | factor inverted | C04 |
| §2.3 root model against RootSystems (untouched) | Layer 5 headings; search for the sum-zero model | §§5.1–5.3 are automorphisms and integral data; no hyperplane model in the README | supplier does not state it | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | SchurWeyl §7.2 | yes | yes | `LRTableau inner outer content`, ballot word read rows top to bottom, right to left |
| §2.2 | SchurWeyl §7.1 | yes | yes | skew semistandard carrier, bounded versions, straight-shape conversions |
| §2.3 | SchurWeyl §7.2 | yes | yes | the rule in every finite alphabet over every commutative semiring |
| §2.3 | ClassicalGroups Layer 4 | yes | yes | unchanged citation; §4.1: Schur product coefficients in n variables are the intertwiner dimensions; §§4.2–4.3: characters are Schur polynomials, rational characters Laurent |
| §2.3 | ClassicalGroups Layer 3 | yes | yes | unchanged citation; §§3.1–3.2: torus characters against `TauCeti.integralWeightLattice` of 𝔰𝔩ₙ for n ≥ 2, dominant weights |
| §2.3 | ReductiveGroups Layer 6 | yes | yes | unchanged citation; a reductive group in characteristic 0 is linearly reductive, so every finite-dimensional representation is completely reducible |
| §2.3 | RootSystems Layer 5 | yes | no | unchanged citation in untouched text; Layer 5 is automorphisms and integral data, type A is in §3.2, no sum-zero model (C05) |
| §2.4 | SchurWeyl Layer 7 | yes | yes | the rule in §7.2, ω in §7.5 |
| §2.7 | ClassicalGroups Layer 6A | yes | yes | H_sc, H_det = ker r; `(g,λ₀) ↦ λ₀^(Σλᵢ)(ρ(g)⊗σ(g))` for n > 0; H_det irreducible; Hom transport |
| Layer 2 Dependencies | ClassicalGroups Layers 3–6 and 6A; SchurWeyl Layer 7 | yes | yes | — |
| §6.5 | SchurWeyl §7.5 | yes | yes | Λ_R for every commutative ring, Schur basis, specialisations, stable e and h |
| §6.5 | SchurWeyl §7.10 | yes | yes | the rule in Λ_R, derived from §§7.2, 7.5 |
| Layer 6 Dependencies | SchurWeyl §§7.5, 7.10 | yes | yes | — |
| §8.2 | SchurWeyl §7.1 | yes | yes | skew carrier, slides |
| §8.2 | SchurWeyl §7.2 | yes | yes | standard evacuation; also semistandard `evac_d`, which §8.2 does not name (C02) |
| §8.2 | SchurWeyl §7.11 | yes | yes | RSK of the reverse complement; standard evacuation equals `evac_n` |
| §8.2 | ClassicalGroups Layer 6 | yes | yes | unchanged citation; Gelfand–Tsetlin basis |
| Layer 8 Dependencies | SchurWeyl §§7.1–7.2, 7.11 | yes | yes | — |
| §9.2 and Layer 9 Dependencies | SchurWeyl §7.1 | yes | yes | inward and reverse slides, rectification |
| Supplier contracts | Tau Ceti `TauCeti.isEmpty_lrTableau_of_card_ne` | yes | yes | `TauCeti/Combinatorics/Young/LittlewoodRichardson/Basic.lean`, hypothesis `outer.card ≠ inner.card + μ.card` |

- Change: 136 lines (69 added, 67 removed), README only; 9 layers at the merge base and 9 at this head, no heading, item or Lean declaration removed. The one removed bullet (Downstream consumers) agrees with ClassicalGroups Layer 6A's Dependencies ("No tensor-multiplicity computation is a prerequisite"). No change outside the folders the pull request owns.
- Source locators checked: the sampled §6.5 against Buch, *Notes on Grassmannians*, §3 (author's page): Exercise 3.15 (presentation), Exercise 3.16 (the determinant `det(σ_(λ_i+j−i))`), Theorem 3.18 (Buch lines 535–579); and §2.2's "Buch, Theorem 3.18" (Buch line 578). Both support the text. The other sampled targets lie in untouched text.
- Library declarations opened at the pins: `TauCeti.isEmpty_lrTableau_of_card_ne`; `TauCeti.stableSchur`, `TauCeti.stableSymmetricProj_injective` (`Symmetric/Stable/Basic.lean`); `TauCeti.SymmetricFunction.specialization` (`Stable/Algebra.lean`); `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau` (`Schur/LittlewoodRichardson.lean`); the four `TauCeti.Hive.*` theorems of `Hive/Multiplicity.lean`. Tau Ceti has no stable Littlewood–Richardson rule and no evacuation.
- Cross-roadmap citations resolved: the 20 rows above, against SchurWeyl at this head and ClassicalGroups, ReductiveGroups and RootSystems (unchanged from `main`). No open pull request drops an id this roadmap cites; this change drops none.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 `sorry` warnings, no error, no other warning. The worker's automatic checks all passed.
- Previous review (same folder text): no findings; its five small corrections stand unrepaired and are carried as C01–C05, each checked again.
- Pull request text against the head: the title; "6 gap declarations become ordinary citations: 3 of the new units and 3 of material that `main` already had" (five tokens here, three on existing material); the removed Downstream-consumers bullet; the Layer 6A entry; the note that the generated `STATUS.md` still names the two ClassicalGroups declarations. None is contradicted and no change to this folder goes unstated.

Downstream use: §2.7, the comparison of hive counts with the overgroup restrictions, 6 clauses: G, P, Δ, H_sc, H_det → ClassicalGroups Layer 6A; V_λ, V_μ → Tau Ceti `TauCeti.rationalWeylFDRep`; external V_λ⊠V_μ → ClassicalGroups 6A `DiagonalOvergroups.external`; H_sc ≅ G×ℂˣ with the twist (n ≥ 1) → ClassicalGroups 6A `DiagonalOvergroups.scalarRestriction_exists_orderIso`; c^γ_(λ,μ) = hiveCount → §2.3; H_det irreducibility → ClassicalGroups 6A `DiagonalOvergroups.external_determinantEqual_irreducible`.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody. The diagonal overgroups and their restrictions belong to ClassicalGroups Layer 6A, which §2.7 cites: one owner. SchubertGeometry and KacMoody share nothing the change touches. The other open pull requests that conflict with this one do so in the LieGroups README and a generated status file, not in this folder, and the description states the order for LieGroups.

Source independence: changed passages only; 5 passages (§§2.2, 2.7, 6.5, 8.2 and the SchurWeyl contract entry) compared with 1 source (Buch, §3), none shared. Largest share of locators: Henriques–Kamnitzer, 23 of about 90 mentions. Contents not compared: the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Littlewood–Richardson cone and Fulton's conjecture (Knutson–Tao–Woodward 2004), the octahedron-recurrence proof of the rule (Knutson–Tao–Woodward 2004) and the crystal commutor (Henriques–Kamnitzer 2006). Rests on the README's summary and references.

## Not verifiable

- Fulton, *Young Tableaux*, §§9–10 (cited by §6.5) and chapters 1–3, §§5.1–5.3 (the reworded References entry): no legal copy online; the README says so itself.

Automatic checks set aside as false positives: the signature listing reports a declaration named `and` at line 28, which is the phrase "theorem and saturation" inside the module docstring; its four dropped-binder leads (`[Fintype ι]` on the column-basis, coordinate and wall-index definitions of §1.5, `[Finite κ]` on the root-coordinate structure of §2.6) concern binders those types do not use.

## Source issues

- none

## For the human reviewers

- none
