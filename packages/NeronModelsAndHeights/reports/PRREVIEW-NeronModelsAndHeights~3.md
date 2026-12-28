# Review of NeronModelsAndHeights (pull request #9780 at 2acd001)
**Verdict:** accepted

**Summary.** Accepted with no finding. The twelve lines changed since `9bc9937` make `χ(G)` of §3.4(c) the Euler characteristic of NeronModelsAndSemistableAbelianVarieties §1.13 and take it out of what this roadmap owns; the two definitions agree on every instance computed, and the description's unfinished sentence is now complete. Two small corrections, neither blocking: three places of the README still name a Tau Ceti declaration that the pin does not have (the supplier's §1.13 was corrected, this folder was not), and the description's validation paragraph says the diff has no path outside the roadmap folder. The earlier question to the author and the licence note to the human reviewers stand.

## C01 — Three places name a Tau Ceti declaration the pin does not have

The affine-chart bullet of §3.4(b) (line 762), the `*Needs:*` line of §3.4 (line 831) and the Tau Ceti list of the supplier contracts (line 1024) cite `Derivation.cotangentDualBaseChangeEquiv`. No declaration of that name exists in the pinned Tau Ceti (`f98bd9c`): a search of the whole library for `cotangentDualBaseChange` returns nothing. The declaration meant is `Derivation.tangentScalarExtensionEquiv`, in `TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean`: for a bialgebra `A` over `R` whose cotangent space `I/I²` at the counit is finite projective and an `R`-algebra `B`, a `B`-linear equivalence from `B ⊗_R Hom_R(I/I², R)` to the `B`-valued derivations of `A` at the counit. This pull request already made that replacement in NeronModelsAndSemistableAbelianVarieties §1.13, which §3.4 cites for the same base change, so the two texts now name it differently and an implementer who searches for this README's name finds nothing.

Write `Derivation.tangentScalarExtensionEquiv` in the three places. The sentence around the first stays true as it is.

## C02 — The description's validation paragraph says the diff has no path outside the roadmap folder

The Validation paragraph ends by saying that the diff outside the folder has 0 paths. Against main the pull request changes two files outside `TauCetiRoadmap/NeronModelsAndHeights/`: `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md` (131 lines added, none removed), which the "Supplier additions" paragraph of the same description sets out correctly, and `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-9923a2f8.toml`, which the description does not mention.

A clause that would be right: "outside the roadmap's folder the diff changes only the supplier addition named above and its fingerprint-change record `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-9923a2f8.toml`, which classifies as editorial the thirteen Layer 1 units of that roadmap whose fingerprint moved with the Layer 1 Dependencies paragraph".

## Questions for the author

- (Carried from the review of `9bc9937`, untouched since.) Is (R₀)_k needed in §2.2(b)(2)? As I recall Bosch–Lütkebohmert–Raynaud, §6.4, Theorem 1, a smooth group scheme of finite type with connected fibres over a normal Noetherian base is quasi-projective, which would give the identity model H-quasi-projective over `X` with no hypothesis. I could not check the locator or its hypotheses: the book is behind a paywall.

## Deferred findings

- D01 — stands (the branch's merge base with main is still `bdc3f50`, where StableReduction §2.9 and ResolutionInPositiveCharacteristic §§8.1 and 9.2 are absent).

## Previous findings

The review of `9bc9937` raised no finding (no R-numbered point). Its small corrections and format note, for the record:

- C01 — repaired: the description's sentence now runs "…the roadmap builds the projective line over `𝔽_p` with its torus and its two ends, and over-covers of covers of bases; …".
- C02 — repaired: §3.4(c) reads "`χ(G)` is the Euler characteristic `χ(X, Lie(G/X)) = …` of NeronModelsAndSemistableAbelianVarieties §1.13", and Scope and ownership claims only "the volumes over a base (§3.4)".
- C03 — not repaired: deferred (D01).
- N01 — repaired: the supplier's Layer 1 Dependencies, its contracts for SchemeAndStackFoundations, StableReduction and Tau Ceti, and its downstream consumers now carry the lines for §§1.12, 1.13 and 2.10.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 3.4(c) `χ(G)` = `χ(X, Lie(G/X))` of the supplier's §1.13 | `V(O(1))` on `ℙ¹`; `𝔾_m` on genus `g`; trivial group; `G` not smooth | `h⁰−h¹ = 2−0 = 2` both sides; `1−g` both; `Lie = 0`, `0` both; undefined on both (§1.13 asks smoothness, §3.4(c) says "for `G` smooth") | agree | none |
| 3.4(c) `Σᶠ` against the plain sum of §1.13 | `X` a base: proper over `k`, dimension one | `Hⁱ` finite-dimensional, `0` for `i ≥ 2` (bullet after the definitions): finite support, no junk value; `Σᶠ = Σ_(i≤1)` | agree; "neither occurs (below)" true | none |
| 3.4(c) hypothesis of §1.13 covers the use | `S = X`, `G` smooth commutative | §1.13 needs `S` proper over a field and `G` smooth, commutative or not: both hold | covered | none |
| Scope and ownership, `χ` | owned list against left-to list | owned: volumes only; left to §1.13: rank, base change, Euler characteristic | one owner | none |
| 3.4(b) affine charts, Tau Ceti name | search of the pinned library; `Tangent/Cotangent.lean` | `cotangentDualBaseChangeEquiv`: 0 hits; `tangentScalarExtensionEquiv : B ⊗[R] Dual(I/I²) ≃ₗ[B] Derivation R A (CounitAlgebra R A B)` under `Module.Finite`, `Module.Projective` | name absent, statement present | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `9bc9937`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §§1.11 and 1.13 | yes (§1.13 added by this pull request; §1.11 on main) | yes: §1.13 defines `Lie(G/S)`, its rank and base change, and `χ(S, Lie(G/S))` for `S` proper over a field | re-read at this head |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (open heads) | yes | line unchanged; resolved again by the section check |
| 3.4 | StableReduction §0.1 | yes (main) | yes: `Ω` and its base change | line unchanged |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8 | yes (main) | yes | line unchanged |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes | line unchanged |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4; AbelianSchemesAndArithmeticModuli §A1.3 | yes | yes | comparisons only |

- Changed passages read: the three hunks of the README (the definition of `χ(G)`, Scope and ownership, the contract for §1.13), with the Summary, the bullets of §3.4(c) and the "leaves to" list that cite them.
- Library declarations opened at the pin: `Derivation.tangentScalarExtensionEquiv` (TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent.lean), `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean).
- Dependency check: `depcheck: 161 roadmaps, 1075 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bdc3f5060f12`, the three DivisorClassesOnSurfacesOverFiniteFields roadmaps read at their open heads. Every automatic check of the worker passed at this head.
- Elaboration: `Suggested.lean` is unchanged since `9bc9937`; it gives 7 `sorry` warnings and nothing else.
- Fingerprints: no unit of this folder changes fingerprint; the pull request's record file concerns the supplier's Layer 1 only.
- Outside the folder: the supplier addition and its record file, nothing else.
- Title and description read against the head: the summary block names the end goal and the chain as the README's Summary does; the "Supplier additions" paragraph matches the diff (131 added lines, no line removed); one clause is wrong (C02).
- Filed text: one paragraph compared (§3(c) of board issue 45398, with addition (A3)); departures: none. The filed formula for `χ(G)` is carried as the citation of its owner, §1.13, which is (A3); the Tau Ceti name of C01 is the one the filed text gives, and it follows the declaration to the name it has at the pin.

Overlap check: read NeronModelsAndSemistableAbelianVarieties (the changed passages concern it alone; the lists otherwise as in the review of `9bc9937`); the Euler characteristic of the Lie bundle is owned by its §1.13 and cited here.

Source independence: changed passages only: 3 passages compared with 2 sources (OAI26TCD §1.2, OAI26lib's volume specification), nothing shared beyond the formula; largest share OAI26lib, 37 of about 59 locators, as before; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 2–3 supply the Néron model, its identity component, the Tamagawa numbers `c_v` and `q^χ(B, Lie 𝒜)` of the leading coefficient in the function-field Birch–Swinnerton-Dyer formula (OAI26TCD, Theorem 1.2 and (1.1), p. 2); Néron models as in Bosch–Lütkebohmert–Raynaud 1990. Rests on the README and OAI26TCD p. 2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test: OAI26lib's classes `BaseTools`, `Neron` and `NeronIdentity`, not refereed, carry the headline targets (files opened). Field: arithmetic geometry. Néron models: Bosch–Lütkebohmert–Raynaud, Springer, Ergebnisse (3) 21, 1990 (not opened). No cited author matches CBirkbeck. Fit: function-field BSD; the lowest rung is Tau Ceti's Néron models.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §1.2, Definition 1, p. 12: paywalled and settled as cited by locator alone.
- The description's sentence on the review rounds that preceded the port: no file of the pull request records them.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/NeronModelsAndHeights/Suggested.lean`, `neronModel_existsUnique_extend_dvr` and `neronModel_exists_open_abelian` follow the fields `dvr` and `ab_var` of the class `Neron` in OAI26lib, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/NeronModels/Spec.lean: the binders `R`, `F`, `φ` and the maximal-ideal hypothesis agree; names and carriers differ. That repository is under Apache-2.0.
