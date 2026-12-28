# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9780 at 9bc9937)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `bdc3f50`. The three added supplier sections, §1.12 (base change of the Néron model along regular maps of discrete valuation rings), §1.13 (the Lie bundle of a smooth group scheme) and §2.10 (finite index of the sections of the identity component), were checked on computed instances, against every supplier section they cite and against every library declaration they name at the pins; each is true, follows from what its *Needs:* line cites, and is placed and numbered at the end of its layer. Accepted, with two small corrections and no format notes: the README's lists do not yet record the new sections' suppliers and consumer, and the description does not name the sections. Nothing is left for a human to decide.

## C01 — The README's lists do not record what §§1.12–1.13 take from other roadmaps, nor the roadmap that uses the three sections

A reader who works from Layer 1's Dependencies or from the supplier contracts does not learn that Layer 1 now rests on more of its suppliers. §1.12 uses SchemeAndStackFoundations §§0.9 and 0.15 and §1.13 uses SchemeAndStackFoundations §§0.8, 2.5 and 2.6 and StableReduction §0.1 (the base change of `Ω¹`). Layer 1's Dependencies paragraph (lines 668–674) names only §§0.16, 0.20–0.21 and 4.11–4.13 of SchemeAndStackFoundations; the paragraph under `### From SchemeAndStackFoundations` (lines 4820–4830) names none of the five sections; the StableReduction contract (lines 4779–4789) does not mention §0.1; `### From Tau Ceti` does not name `TauCeti.Excellence.RegularAlgebraMap` or `Derivation.cotangentDualBaseChangeEquiv`. `## Downstream consumers` has no entry for NeronModelsAndHeights, which cites the sections of Layer 1 and §§2.1, 2.2 and 2.10.

Each can be said by a sentence appended at the end of the list concerned, leaving the old lines as they are; for instance, at the end of Layer 1's Dependencies, "Sections 1.12 and 1.13 also use SchemeAndStackFoundations §§0.8, 0.9, 0.15, 2.5 and 2.6 and StableReduction §0.1.", and one consumer entry naming NeronModelsAndHeights with the sections it uses.

## C02 — The description does not say which sections it adds to this roadmap

The description's sentence on this folder reads "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". That is true, but a maintainer approving a revision of a roadmap on `main` cannot tell from it what is added or where; only §1.13 is named, in passing, in the paragraph before. The sentence would be complete as: "§§1.12 and 1.13 at the end of Layer 1 and §2.10 at the end of Layer 2, cited from this roadmap; nothing else in that folder changes".

## Questions for the author

- §1.7 takes the compatibility of the Néron model with `R → R̂` for every discrete valuation ring, a map that is regular only when `R` is excellent, so §1.12's hypothesis does not cover it. Does the theorem §1.7 cites (Bosch–Lütkebohmert–Raynaud, §7.2, Theorem 1) hold under ramification index one with separable residue extension alone? If so, §1.12 could later state that weaker hypothesis, with regular maps as the case its route proves. I could not read the book (Springer, paywalled), so nothing is asked on this ground.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 1.12, statement | `R = O_(S,s)`, identity map | regular; claim is compatibility with localisation at `s` | route's last step (spreading `T_i` over a neighbourhood of `s`, then 1.1) proves exactly this | holds; first Check true |
| 1.12, `m_s R = m_R`, `F = R ⊗ K` | `R/m_s R = R/m_R^e` | regular, Artinian local ⇒ field ⇒ `e = 1`; `R[1/π_s] = R[1/π_R] = F` | flat local map is injective, so `π_s ↦` nonzero non-unit and the fibre is Artinian | holds |
| 1.12, regularity needed | `e = 2`, split Tate curve, `ord_K(q) = n` | fibre `R/m_R²` has nilpotents: not regular | base change of `M`: `Φ = ℤ/n`; Néron model over `R`: `ℤ/2n` (3.4, `ℤ/en`); orders `n ≠ 2n` | second Check true |
| 1.12, inseparable residue extension | `κ(s) = 𝔽_p(t) → 𝔽_p(t^(1/p))`, `e = 1` | closed fibre not geometrically reduced: excluded | `κ ⊗ κ^(1/p)` contains `(t^(1/p)⊗1 − 1⊗t^(1/p))`, of `p`-th power 0 | hypothesis excludes it |
| 1.12, uniqueness step | `T` smooth over `R`, target `M ×_S Spec R` | flat source, separated target, `R → F` injective | `TauCeti.ext_of_genericFiberι_eq`: `[Flat toBase]`, `[IsSeparated s]`, injective `algebraMap R K` | hypotheses met |
| 1.12, existence step | `T` affine smooth, `R = colim B_i` | `T`, then `g` (target `A` of finite presentation over `K`), descend to a stage; `F = colim B_i ⊗ K` | SchemeAndStackFoundations §0.9 `finite_presentation_limits` (schemes, morphisms, smoothness); §0.15 needs Noetherian rings and a regular map: both hold | holds |
| 1.12, not in Tau Ceti | `O → Ô` (excellent `O`), `O → O^sh` | regular, not of finite type | `NeronModel.baseChange` has `[Smooth g]` | no duplicate |
| 1.13, rank | `𝔾_m`; finite étale group; `μ_p` over `𝔽_p` | ranks 1, 0; `μ_p`: `e^*Ω¹` rank 1, dimension 0 | `Ω¹(𝔽_p[u]/(u^p − 1)) = A·du` since `d(u^p − 1) = 0` | holds; smoothness needed |
| 1.13, dual and `χ` | `G = Spec Sym(L^∨)`, `L = O(1)` on `ℙ¹_k` | `ω = O(−1)`, `Lie = O(1)`, `χ = 2`; undualised `0` | `h⁰(O(1)) = 2`, `h¹ = 0`; `h⁰(O(−1)) = h¹(O(−1)) = 0` | Check true |
| 1.13, cohomology | `S` proper curve; `S = Spec k`, `G` abelian of dimension `g` | `Hⁱ = 0` for `i ≥ 2`; `χ = g` | §2.5 `noetherianSpace_vanishing` (`H^p = 0`, `p >` Krull dimension); §2.6 finiteness, proper over a Noetherian ring | holds |
| 1.13, affine base change in Tau Ceti | `G = Spec H`, cotangent space finite projective | `S ⊗ Lie(H) ≅ Lie(S ⊗ H)` | `Derivation.cotangentDualBaseChangeEquiv`: `S ⊗[R] Dual R (CotangentSpace R H) ≃ₗ[S] Dual S (CotangentSpace S (S ⊗[R] H))`, `Finite`, `Projective` | sentence true |
| 1.13 and 1.11 | Néron model `M` of 1.9 | `ω_M` of 1.11 is `e^*Ω¹_(M/S)`, rank `g` | 1.11 defines `ω_M := e^*Ω¹_{M/S}`, locally free of rank `g` | agree |
| 2.10, split case | Tate curve, complete `R`, `ord(q) = n` | `K^×/(R^× q^ℤ) ≅ ℤ/n` by `ord mod n` | 3.4: identity-model sections are classes of units; `Φ = ℤ/n` constant | injective and onto; Check true |
| 2.10, non-split | non-split multiplicative, `n` even / odd | index 2 / 1 | `Φ(κ) = (ℤ/n)^(x ↦ −x)`: order 2 / 1 | consistent with injectivity |
| 2.10, `T` finite and kernel | good reduction everywhere; `σ` with all `σ(t) ∈ M_t⁰` | `T = ∅`, `M⁰ = M`; `σ` factors through the open `M⁰` | 1.8, 1.10, 1.4: `M` abelian over `U`; generic fibre `A` connected; 2.2: kernel of `G → π₀` is `G⁰` | kernel is `M⁰(S)` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.12 | SchemeAndStackFoundations §0.9 | yes, on `main` | yes: `finite_presentation_limits`, descent of schemes, morphisms and smoothness to a finite stage | used twice |
| 1.12 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization`, regular map of Noetherian rings | |
| 1.12 | SchemeAndStackFoundations §0.21 | yes, on `main` | yes: regular maps, flat with geometrically regular fibres | |
| 1.13 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes: `etale_coordinates` at a smooth point of relative dimension `d` | |
| 1.13 | SchemeAndStackFoundations §2.5 | yes, on `main` | yes: `noetherianSpace_vanishing` | |
| 1.13 | SchemeAndStackFoundations §2.6 | yes, on `main` | yes: `H^q(X, F)` finite over the base ring for `X` proper over a Noetherian ring | |
| 1.13 | SchemeAndStackFoundations §3.8 | yes, on `main` | yes: `invariant_differentials`, `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` for a group scheme | |
| 1.13 | StableReduction §0.1 | yes, on `main` | yes: `Ω_(X/S)` over any base with `g′^*Ω_(X/S) ≅ Ω_(X′/S′)` | |
| 1.13 | AbelianSchemesAndArithmeticModuli §A1.3 | yes, on `main` | yes: `Lie(A/S) = ω_A^∨`, rank `g`, arbitrary base change | route's comparison only |

- Previous review (same head): it had no findings. Its correction on the lists stands (C01) and so does the one on the description's sentence (C02). Its correction that `Derivation.cotangentDualBaseChangeEquiv` does not exist is withdrawn: the declaration is in `TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean` at the pin, in the namespace `Derivation`, for any commutative bialgebra with finite projective cotangent space. Its correction on #6719 is not repeated: the description's shared-folders paragraph lists #6719 and says the second of the two to merge is rebased on the first.
- Downstream use: NeronModelsAndHeights, points over ramification index one, 4 clauses: curve as Dedekind base → 1.12; Néron model → 1.9; regular map → SchemeAndStackFoundations §0.21; bijection `N(R) → A(F)` → 1.12 with `T = Spec R`.
- Downstream use: NeronModelsAndHeights, finite index of identity-model sections, 3 clauses: `M(S) = A(K)` → 1.1; `M⁰` → 2.1; finite index → 2.10 with 2.2.
- Downstream use: NeronModelsAndHeights, Euler characteristic of the Lie bundle, 3 clauses: `Lie` finite locally free → 1.13; finite `Hⁱ`, zero above `dim S` → 1.13; `ω_M` of 1.11 → 1.13.
- Source locators: the changed passages carry none; of the seeded sample only 1.12 lies in changed text, and it was checked against its suppliers above.
- Library declarations opened at the pin: 6: `TauCeti.ext_of_genericFiberι_eq` (`TauCeti/AlgebraicGeometry/Fibers/SchematicDensity.lean`), `TauCeti.Excellence.RegularAlgebraMap` (`TauCeti/RingTheory/RegularLocalRing/RegularAlgebraMap/Basic.lean`), `TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange` (`TauCeti/AlgebraicGeometry/Neron/BaseChange.lean`), `Derivation.cotangentDualBaseChangeEquiv`, `Derivation.tangentScalarExtensionEquiv` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean`), Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` (`Mathlib/RingTheory/Etale/Kaehler.lean`).
- Cross-roadmap citations resolved: 9 (table above), all on `main`.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 158 roadmaps, 1043 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against bdc3f5060f12 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only. No change outside the pull request's two folders.
- Placement and record: §§1.12–1.13 follow 1.11 before Layer 1's Examples and §2.10 follows 2.9 before Layer 2's Examples, with the next free ids; 104 insertions, 0 deletions; 6 layers before and after; no fingerprint changes; no record line, gap wording or hidden text in the added lines. The old mentions of `2.10` (lines 3647, 3702, 4498) stand in `§§` lists after SchemeAndStackFoundations and the section check still resolves them.
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations, and also GroupSchemesOverABase and ArakelovGeometryAndAbelianHeights. `Lie(A/S)` of an abelian scheme is owned by AbelianSchemesAndArithmeticModuli §A1.3, which §1.13 names as its special case. ArakelovGeometryAndAbelianHeights uses `ω_G = Lie(G/S)^∨` of a smooth commutative group scheme only in its imported Hodge-line interface, as identifications taken from suppliers and not a unit of its own; GroupSchemesOverABase leaves `Lie(G)` to ReductiveGroups Layer 2 (affine groups). The Lie bundle of an arbitrary smooth group scheme with its cohomology therefore has §1.13 as its one owner. Nothing shared for §§1.12 and 2.10; §6.4b's embedding over number-field bases is this roadmap's own and §2.10 says so.

Source independence: changed passages only; 6 passages (the statements and routes of §§1.12, 1.13 and 2.10) compared with 5 texts (SchemeAndStackFoundations §§0.9, 0.15, 3.8, StableReduction §0.1, AbelianSchemesAndArithmeticModuli §A1.3), none shared; the changed passages carry no source locator; no layer added, removed or reordered, so contents were not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972), used by Mazur (1977) in 6.4a–6.4c; the added §§1.12, 1.13 and 2.10 supply the Néron models, Lie-bundle Euler characteristic and component bound in the function-field Birch–Swinnerton-Dyer leading term. Rests on the README and the consumer's README.

Scope: mainstream mathematics — Néron models and their base change: Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (Springer LNM 288, 1972); Milne, Arithmetic Duality Theorems (Academic Press, 1986), for the component sequence. Venues as the README's references give them; not re-read at the publishers. No cited author is the pull request's author.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §7.2, Theorem 1: Springer, paywalled, not held locally. It bears only on the question for the author.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
