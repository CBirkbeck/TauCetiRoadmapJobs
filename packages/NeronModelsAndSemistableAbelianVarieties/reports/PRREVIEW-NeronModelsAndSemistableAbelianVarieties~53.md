# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9780 at 9bc9937)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `bdc3f50`. All three supplier sections, §1.12 (base change along regular maps of discrete valuation rings), §1.13 (the Lie bundle of a smooth group scheme) and §2.10 (finite index of the sections of the identity component), are true and stated in this roadmap's generality. I checked them on computed instances and against every supplier section and pinned declaration they cite. They are placed and numbered as the rule asks, and no other roadmap, Mathlib or Tau Ceti states them. The review is accepted with four small corrections and no format notes: three lists of the README do not yet name the new suppliers and the new consumer; one Tau Ceti name in §1.13 does not exist at the pin; the description names neither the sections nor an order with #6719. Nothing is left for a human to decide.

## C01 — The lists of the README do not yet name the suppliers §§1.12–1.13 use or the roadmap that consumes the three sections

A reader who schedules from the lists, or looks for who uses Layer 1, gets an incomplete picture. §§1.12 and 1.13 rest on SchemeAndStackFoundations §§0.8, 0.9, 0.15, 2.5 and 2.6 and StableReduction §0.1. Layer 1's Dependencies (lines 668–674) names only §§0.16, 0.20–0.21 and 4.11–4.13 of SchemeAndStackFoundations. The SchemeAndStackFoundations contract paragraph (lines 4818–4830) names none of the five, and the StableReduction contract (lines 4777–4789) names Layers 0, 1 and 3–8 but not §0.1's base change of `Ω¹`. In the same way, Tau Ceti `TauCeti.Excellence.RegularAlgebraMap` is missing from `### From Tau Ceti`. `## Downstream consumers` (lines 4261–4310) has no entry for NeronModelsAndHeights, which cites §§1.1–1.13, 2.1, 2.2 and 2.10.

The supplier-addition form allows each repair: a sentence appended at the end of the Dependencies paragraph, of each contract paragraph, and a consumer entry. For example, "Sections 1.12 and 1.13 also use SchemeAndStackFoundations §§0.8, 0.9, 0.15, 2.5 and 2.6 and StableReduction §0.1." for the Dependencies paragraph, and "- **NeronModelsAndHeights** (Néron models over a curve over a finite field and the volumes of the Birch–Swinnerton-Dyer coefficient): §§1.1–1.13, 2.1, 2.2 and 2.10." for the consumers.

## C02 — `Derivation.cotangentDualBaseChangeEquiv`, cited in the route and on the *Needs:* line of §1.13, does not exist at the pinned Tau Ceti

An implementer who searches for it either finds nothing or finds a `GLₙ`-only statement. That statement does not give the base change the route claims for a general `G = Spec H`. At the pin, the only declaration with that short name is `TauCeti.GeneralLinear.cotangentDualBaseChangeEquiv` (`TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Tangent.lean`), stated for the coordinate Hopf algebra of `GLₙ`. The general statement is `Derivation.tangentScalarExtensionEquiv` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean`). For a bialgebra `A` over `R` whose cotangent space `I/I²` is finite and projective, it identifies `B ⊗_R Hom_R(I/I², R)` with the counit-valued `B`-derivations of `A`, linearly over `B`.

Writing that name at lines 642 and 647 would make the sentence true as it stands. NeronModelsAndHeights 3.4(b) carries the same name.

## C03 — The description names neither the three added sections nor the two layers they end

The description says "Supplier additions: `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". A maintainer who approves this revision of a roadmap on `main` cannot tell from it what is added. The right text would be: "… (§§1.12 and 1.13 at the end of Layer 1 and §2.10 at the end of Layer 2, cited from this roadmap; nothing else in that folder changes)".

## C04 — #6719 also changes this README, and its head conflicts with this one, with no order stated

The copy of this README at the head of #6719 predates `main`. It lacks §6.15, Layer 6's Dependencies sentence for §6.15, its consumer entry, the Kisin reference, the current library pins and the later wording of the contract lines. None of the lines this pull request adds is among them, so #6719 is the one to rebase on `main` whichever merges first. The description's merge-order paragraph could say so.

## Questions for the author

- Is §1.12 stated at the generality of Bosch–Lütkebohmert–Raynaud §7.2, Theorem 1? Section 1.7 cites that theorem for `R → R̂` over every discrete valuation ring, a map that is not regular when `R` is not excellent. If the theorem needs only ramification index one and a separable residue extension, §1.12 could state that hypothesis, with a regular map as a sufficient condition (the route above proves that case). I could not open the book: Springer, behind a paywall, and not in the sources cache.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 1.12, statement | `R = O_(S,s)`, the identity | identity is regular; claim: `M ×_S Spec O_(S,s)` is the local Néron model | 2.1: global `M⁰` localises to the local `M⁰`; localisation is the Néron model | holds; first Check true |
| 1.12, regularity needed | ramification `e = 2`, split Tate curve, `ord(q) = 1` | closed fibre `R/m_R²`, length 2, not reduced: excluded | base change has `Φ = ℤ/1`; Néron model over `R` has `Φ = ℤ/2` (3.4: `ℤ/en`) | second Check true |
| 1.12, inseparable residue field | `𝔽_p(t)[x]_(x) → 𝔽_p(t^(1/p))[x]_(x)`, `e = 1` | closed fibre `𝔽_p(t^(1/p))` not geometrically reduced over `𝔽_p(t)`: excluded | exclusion matches the separable-residue hypothesis of the descent theorem 1.7 cites (Question) | consistent |
| 1.12, step `m_s R = m_R` | `R/m_s R = R/m_R^e` | regular of dimension 0 ⇒ field ⇒ `e = 1`; `R ⊗ K = R[1/π] = F` | flat local ⇒ injective, so `m_s R ≠ 0` | holds |
| 1.12, uniqueness step | `T` smooth over `R` | flat source, separated target `M ×_S Spec R` | `ext_of_genericFiberι_eq`: `[Flat toBase]`, `[IsSeparated s]`, injective `R → F` | holds |
| 1.12, existence step | `T` affine, `R = colim B_i` (§0.15) | descend `T`, `g` to `B_i ⊗ K`; spread `T_i` over a neighbourhood of `s` | SSF §0.9: finite presentation schemes, morphisms, smoothness descend; `F = colim B_i ⊗ K` | holds |
| 1.12, new against Tau Ceti | `O → Ô` (excellent `O`), `O → O^sh` | regular, not smooth | `NeronModel.baseChange` requires `[Smooth g]` | not a duplicate |
| 1.13, rank | `𝔾_(m,S)`; finite étale `G`; `μ_p` over `𝔽_p` | rank 1 = dimension 1; rank 0 = dimension 0; `μ_p`: rank 1, dimension 0 | `Ω¹(𝔽_p[u]/u^p) = A·du`, `e^*Ω¹ = 𝔽_p` | holds; smoothness needed |
| 1.13, dual and `χ` | `G = V(L^∨)`, `L = O(1)` on `ℙ¹_k` | `ω = O(−1)`, `Lie = O(1)`, `χ = 2`; without dual `0` | `h⁰(O(1)) = 2, h¹ = 0`; `h⁰(O(−1)) = h¹(O(−1)) = 0` | Check true |
| 1.13, vanishing | `S` a proper curve; `S = Spec k`, `G = A` of dimension `g` | `Hⁱ = 0` for `i ≥ 2`; `χ = dim T₀A = g` | SSF §2.5 `noetherianSpace_vanishing`; §2.6 finiteness for proper over Noetherian base | holds |
| 1.13, base change | any `S′ → S` | `ω` commutes for every `G`; dual commutes for finite locally free | StableReduction §0.1 `g′^*Ω ≅ Ω′`; A1.3 the abelian-scheme case | holds |
| 2.10, split | split Tate curve over complete `R`, `ord(q) = n` | `M(S)/M⁰(S) = K^×/(R^× q^ℤ) ≅ ℤ/n` via `ord mod n` | 3.4: units give the identity model, `Φ(κ) = ℤ/n` | injective, here bijective; Check true |
| 2.10, non-split | non-split `Iₙ`, complete `R`, `n` even / odd | quotient of order 2 / 1 | `Φ(κ) = (ℤ/n)^{x↦−x}` of order 2 / 1 | consistent |
| 2.10, finiteness of `T` | `U` from 1.9; good reduction everywhere | `T ⊆ S ∖ U`, finite; `T = ∅`, `M⁰(S) = M(S)` | 1.8, 1.10, 1.4 make `M|_U` an abelian scheme | holds |
| 2.10, kernel | `σ` with `σ(t) ∈ M_t⁰`, `t ∈ T` | `σ(S) ⊆ M⁰` as sets, `M⁰` open | 2.1 open identity model; 2.2 kernel of `G → π₀(G/k)` is `G⁰` | kernel is `M⁰(S)` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.12 | SchemeAndStackFoundations §0.9 | yes, on `main` | yes: `finite_presentation_limits` (schemes, morphisms, smoothness from a finite stage) | used for `R = colim B_i` and for `O_(S,s)` |
| 1.12 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization` for a regular map of Noetherian rings | |
| 1.12 | SchemeAndStackFoundations §0.21 | yes, on `main` | yes: `TauCeti.Excellence.RegularAlgebraMap`, flat with geometrically regular fibres | |
| 1.13 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes: `etale_coordinates` (Tau Ceti `exists_etale_affineSpace`) | |
| 1.13 | SchemeAndStackFoundations §2.5 | yes, on `main` | yes: `noetherianSpace_vanishing`, `H^p = 0` for `p > d` | |
| 1.13 | SchemeAndStackFoundations §2.6 | yes, on `main` | yes: `H^q(X, F)` finite over the base ring, `X` proper over a Noetherian ring | coherent `F` |
| 1.13 | SchemeAndStackFoundations §3.8 | yes, on `main` | yes: `invariant_differentials`, `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` for every group scheme | |
| 1.13 | StableReduction §0.1 | yes, on `main` | yes: `Ω_(X/S)` over any base with `g′^*Ω_(X/S) ≅ Ω_(X′/S′)` | |
| 1.13 | AbelianSchemesAndArithmeticModuli §A1.3 | yes, on `main` | yes: `Lie(A/S) = ω_A^∨`, locally free of rank `g`, any base change | comparison in the route only |

- Downstream use: NeronModelsAndHeights, points over a regular map at a place `v` of a curve `X`, 5 clauses: `X` connected Dedekind → 1.12's base; Néron model `N` → 1.9; `O_v → R` regular → SchemeAndStackFoundations §0.21; `N ×_X Spec R` the Néron model of `A_F` → 1.12; `N(R) → A(F)` bijective → 1.12 (`T = Spec R`).
- Downstream use: NeronModelsAndHeights, finite cokernel of `G(X) → A(K)`, 4 clauses: `N(X) = A(K)` → 1.1; open identity model → 2.1; finite index → 2.10; `Φ_t(κ(t))` finite → 2.2.
- Downstream use: NeronModelsAndHeights, `χ(X, Lie N)`, 4 clauses: `Lie N` finite locally free → 1.13; `Hⁱ` finite, zero for `i ≥ 2` → 1.13 (SchemeAndStackFoundations §§2.5, 2.6); `ω_N` the lattice of 1.11 → 1.13's last sentence; rank `g` → 1.11.
- Source locators: the change cites no external source, so there were no locators to check. In the seeded sample only 1.13 falls in changed text, and it was checked against its suppliers above.
- Library declarations opened at the pin: 6. They are `TauCeti.ext_of_genericFiberι_eq` (`AlgebraicGeometry/Fibers/SchematicDensity.lean`), `TauCeti.Excellence.RegularAlgebraMap` (`RingTheory/RegularLocalRing/RegularAlgebraMap/Basic.lean`), `TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange` (`AlgebraicGeometry/Neron/BaseChange.lean`), Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` (`RingTheory/Etale/Kaehler.lean`), `TauCeti.GeneralLinear.cotangentDualBaseChangeEquiv` and `Derivation.tangentScalarExtensionEquiv` (C02).
- Cross-roadmap citations resolved: 9 (table above), all unchanged on `main` since the merge base. The repository's own parser reads them as written. It also still reads the old Needs lines of 6.4a and 6.4b, "SchemeAndStackFoundations §§2.1–2.4, 2.10", as SchemeAndStackFoundations §2.10 after this roadmap gains its own §2.10.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 155 roadmaps, 1021 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against bdc3f5060f12 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only. No change outside the pull request's own folders.
- Placement and record: §§1.12–1.13 follow 1.11 before Layer 1's Examples, and §2.10 follows 2.9 before Layer 2's Examples, with the next free ids. The old README's mentions of `2.10` all follow another roadmap's name. There are 6 layers at the merge base and 6 at the head, with 104 insertions and 0 deletions. No unit changes fingerprint. The added lines carry no hidden characters, links or HTML, and no record line.
- Previous review: it reviewed #8864's §6.16 and had no findings. Its corrections C01–C02 and notes N01–N02 concern §6.16 and that pull request's description, which this pull request does not carry, so nothing here repairs or keeps them.
- Pull request text: the description's supplier-addition sentence is true but names no section (C03), and the merge order omits #6719 (C04).
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations, with GroupSchemesOverABase and SchemeAndStackFoundations. One object is shared. `Lie(A/S)` of an abelian scheme belongs to AbelianSchemesAndArithmeticModuli §A1.3, which §1.13 cites as its special case. The Lie bundle of an arbitrary smooth group scheme has no other owner on `main` or in an open pull request. GroupSchemesOverABase Layer 0 stops at base change and the identity component, SchemeAndStackFoundations §3.8 at invariant differentials, and ReductiveGroups Layer 2 at affine groups. Nothing else is shared for §§1.12 and 2.10.

Source independence: changed passages only. The 6 statement and route paragraphs of §§1.12, 1.13 and 2.10 were compared with the wording of SchemeAndStackFoundations §§0.9, 0.15 and 3.8, StableReduction §0.1 and AbelianSchemesAndArithmeticModuli §A1.3, with no run of words shared. The changed passages carry no source locator. No layer was added, removed or reordered, so contents were not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972), which Mazur (1977) uses in 6.4a–6.4c. The added §§1.13 and 2.10 give the Lie-bundle Euler characteristic and the component bound that enter the function-field Birch–Swinnerton-Dyer leading term. This rests on the README and the consumer README.

Scope: mainstream mathematics — Néron models and their base change: Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (LNM 288, Springer, 1972); §2.10's sequence: Milne, Arithmetic Duality Theorems (Academic Press, 1986). Venues are from the README's references and the pinned Tau Ceti docstrings. No cited author is the pull request's author.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §7.2, Theorem 1: Springer, behind a paywall, and not in the sources cache. Its exact hypotheses bear only on the question for the author.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
