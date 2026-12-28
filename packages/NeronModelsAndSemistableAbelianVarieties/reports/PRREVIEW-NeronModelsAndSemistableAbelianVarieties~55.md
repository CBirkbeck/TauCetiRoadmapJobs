# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9780 at 2acd001)
**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `9bc9937`, and of the pull request's title and description against this head. The previous review had no findings; both of its small corrections are repaired: the README's lists now record what §§1.12–1.13 take from SchemeAndStackFoundations, StableReduction and Tau Ceti and name NeronModelsAndHeights as a consumer, and the description names the three added sections. Accepted, with one small correction and no format notes: the Tau Ceti declaration now named in §1.13 states one step less than the sentence that cites it. Nothing is left for a human to decide.

## C01 — The declaration now named in §1.13 is the scalar extension of tangent vectors; the base change of the dual that the sentence describes is `Derivation.cotangentDualBaseChangeEquiv`

In the route of §1.13 (line 640) the sentence reads "Tau Ceti has this base change for the dual of the cotangent space of `H` at the unit when that space is finite projective (`Derivation.tangentScalarExtensionEquiv`)". An implementer who opens that declaration finds `B ⊗[R] Module.Dual R (Bialgebra.CotangentSpace R A) ≃ₗ[B] Derivation R A (Bialgebra.CounitAlgebra R A B)` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean`): its target is the `B`-valued tangent vectors of `H`, not the dual of the cotangent space of `B ⊗ H`. The statement the sentence describes is `Derivation.cotangentDualBaseChangeEquiv`, in `TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean` at the pin: `S ⊗[R] Module.Dual R (Bialgebra.CotangentSpace R H) ≃ₗ[S] Module.Dual S (Bialgebra.CotangentSpace S (S ⊗[R] H))`, under the same finite projective hypothesis, defined as `tangentScalarExtensionEquiv` followed by the comparison with the tangent vectors of `S ⊗ H`. Both declarations exist at the pin, so the name the repair replaced was not missing. The contract paragraph under `### From Tau Ceti` describes `tangentScalarExtensionEquiv` correctly as it stands.

The smallest change: in the route and on the *Needs:* line of §1.13 name `Derivation.cotangentDualBaseChangeEquiv` (again, or beside the present name), and add its file and statement to the contract paragraph; or keep the present name and let the route's sentence say what it gives: "Tau Ceti identifies `B ⊗_R Hom_R(I/I², R)` with the `B`-valued tangent vectors of `H`".

## Previous findings

- The previous report (of `9bc9937`) had no findings (no R-numbered remark).
- Its C01 — repaired: Layer 1's Dependencies end "Section 1.12 uses SchemeAndStackFoundations §§0.9, 0.15 and 0.21 … Section 1.13 uses … §§0.8, 2.5, 2.6 and 3.8 … and StableReduction §0.1"; the three supplier contracts and the consumer entry are added.
- Its C02 — repaired: the description says "§§1.12 and 1.13 at the end of Layer 1 and §2.10 at the end of Layer 2", and lists the added list sentences and the fingerprint record.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 1.13 route and contract: `Derivation.tangentScalarExtensionEquiv` | `H = R[t, t⁻¹]` (`𝔾_m`), any `B` | `I/I² = R·(t − 1)`, free of rank 1; left side `B ⊗ R = B` | derivations at the counit: `d(t) = b` free, `d(tⁿ) = n b`; so `B` | both sides `B`; contract paragraph true |
| same, finite projective hypothesis | `H = ℤ[t]/(t² − 1)` (`μ₂` over `ℤ`), `B = 𝔽₂` | `(t − 1)² = −2(t − 1)`, `I/I² = ℤ/2`, not projective; `B ⊗ Hom(ℤ/2, ℤ) = 0` | `𝔽₂`-valued tangent vectors `Hom(ℤ/2, 𝔽₂) = 𝔽₂ ≠ 0` | hypothesis needed, and stated in both passages |
| same, as "base change of the dual" | `S ⊗ Lie(H)` against `Lie(S ⊗ H)` | sentence names `tangentScalarExtensionEquiv` | target is `Derivation R A (CounitAlgebra R A B)`; `cotangentDualBaseChangeEquiv` has target `Dual S (CotangentSpace S (S ⊗[R] H))` | C01 |
| contract: `TauCeti.Excellence.RegularAlgebraMap` | `R → R` identity; `e = 2` extension | flat with geometrically regular fibres; 1.12 takes its map in this class | class fields `flat`, `geometricallyRegular_fiber (p)` over `p.ResidueField`; `R/m_R²` not reduced, excluded | description true |
| Layer 1 Dependencies and `### From SchemeAndStackFoundations`, sentences on 1.12 and 1.13 | each cited id against its heading on `main` | §§0.9, 0.15, 0.21; §§0.8, 2.5, 2.6, 3.8 | 0.9 limits of schemes; 0.15 Néron–Popescu; 0.21 regular maps; 0.8 étale coordinates; 2.5 Grothendieck vanishing; 2.6 quasi-coherent cohomology; 3.8 invariant differentials | all match the *Needs:* lines of 1.12 and 1.13 |
| StableReduction contract sentence | `g : S′ → S`, `X′ = X ×_S S′` | `g′^*Ω_(X/S) ≅ Ω_(X′/S′)` over an arbitrary base | §0.1 on `main`: `Ω_{X/S}` over a non-affine base with that base-change isomorphism | true |
| Consumer entry for NeronModelsAndHeights | sections the consumer's README cites at this head | 1.1–1.5, 1.8–1.10, 1.11, 1.12, 1.13, 2.1, 2.2, 2.10 | cited there: §§1.1–1.5, 1.8–1.10, 1.12; §1.11; §1.13; §§2.1, 2.2, 2.10 | every named section is cited there |

The rows of the previous review, of `9bc9937`, stand for the untouched statements (§§1.12, 1.13 and 2.10 themselves).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.12 | SchemeAndStackFoundations §0.9 | yes, on `main` | yes: `finite_presentation_limits` | |
| 1.12 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization`, regular map of Noetherian rings | |
| 1.12 | SchemeAndStackFoundations §0.21 | yes, on `main` | yes: regular maps | |
| 1.13 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes: `etale_coordinates` | |
| 1.13 | SchemeAndStackFoundations §2.5 | yes, on `main` | yes: `noetherianSpace_vanishing` | |
| 1.13 | SchemeAndStackFoundations §2.6 | yes, on `main` | yes: quasi-coherent and coherent cohomology of a proper scheme | as the previous review read it |
| 1.13 | SchemeAndStackFoundations §3.8 | yes, on `main` | yes: `invariant_differentials` | |
| 1.13 | StableReduction §0.1 | yes, on `main` | yes: `Ω_{X/S}` with base change | |

- Library declarations opened at the pin: 3: `Derivation.tangentScalarExtensionEquiv` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean`), `Derivation.cotangentDualBaseChangeEquiv` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean`), `TauCeti.Excellence.RegularAlgebraMap` (`TauCeti/RingTheory/RegularLocalRing/RegularAlgebraMap/Basic.lean`).
- Cross-roadmap citations resolved: 8 (table above), all on `main`; the consumer entry checked against `TauCetiRoadmap/NeronModelsAndHeights/README.md` at this head.
- Record: against the merge base the folder has 131 insertions and 0 deletions; no layer or item removed or renumbered; the added list sentences carry no statement, gap wording or hidden text.
- Fingerprints: 13 units (Layer 1 and its sections 1.1–1.11) recorded `editorial`; their text is line for line that of the base, and only the Layer 1 Dependencies paragraph gained two sentences naming suppliers of the new sections. The kind is right for each.
- Pull request's text: the title and description agree with this head (the three sections, the list sentences, the consumer entry, the thirteen editorial units, no other change outside the two folders); no remark.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 164 roadmaps, 1101 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against bdc3f5060f12 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only. No change outside the pull request's two folders and its fingerprint record.
- Seeded sample: of its targets only 1.12 is touched, through list sentences; they carry no source locator.
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared by the changed passages, which add no object (ownership of §§1.12, 1.13 and 2.10 stands as in the review of `9bc9937`).

Source independence: changed passages only; 5 passages (the list sentences and the two Tau Ceti contract descriptions) compared with 4 texts (SchemeAndStackFoundations, StableReduction, two Tau Ceti docstrings), none shared; the changed passages carry no source locator; no layer added, removed or reordered, so contents were not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972), used by Mazur (1977) in 6.4a–6.4c; the added §§1.12, 1.13 and 2.10 supply the Néron models, Lie-bundle Euler characteristic and component bound in the function-field Birch–Swinnerton-Dyer leading term. Rests on the README and the consumer's README.

Scope: mainstream mathematics — Néron models and their base change: Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (Springer LNM 288, 1972); Milne, Arithmetic Duality Theorems (Academic Press, 1986), for the component sequence. Venues as the README's references give them; not re-read at the publishers. No cited author is the pull request's author.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
