# Review of HomogeneousBorelWeilBott (pull request #8424 at 0f7e617)
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 134 lines changed since `ff027a9`, and the changes are correct. The previous review had no findings; its four small corrections and two of its three format notes are repaired, and the repairs introduce no new problem (the new sign statement of §1.2 is sound, the added needs create no cycle, and the new list of Tau Ceti names later than the pinned commit agrees exactly with the pin). One format note remains, not blocking. The two facts left for the human reviewers stand.

## N01 — Two theorem statements still open with `letI`

`nonempty_tensor_derivedInduction_iso` (lines 500–502) and `nonempty_derivedInduction_top_iso_dual` (line 1722) install comodule structures by `letI` inside the statement, so a user of the theorem must reproduce the same terms. A named instance, or `ComoduleCat.of` with the structure as an explicit argument, would state the same thing.

## Previous findings

The previous review, of `ff027a9`, had no finding (no R01). Its small corrections and format notes at this head:

- C01 — repaired: a paragraph *Versions* under `### From Tau Ceti` lists the 39 names that are later than the pinned commit; four docstrings now say "later versions of Tau Ceti than the pinned one".
- C02 — repaired: the module docstring now says which theorems are open targets, that the others are proved, and what the closing examples test. The proved statements stay, as the author's choice.
- C03 — repaired: §1.2 now states that there is `ε ∈ {1, −1}`, the same for every `R`, with `tr_p = ε τ_R`, and how `ε` is computed over `ℤ`.
- C04 — repaired: the `*Needs:*` line of §4.5 now lists §§0.8 and 0.9, that of §5.2 lists §§0.9 and 3.1.
- N01 — not repaired: written again above as N01.
- N02 — repaired: the four names in §§1.1 and 1.2 carry their namespaces, which I confirmed in Tau Ceti's sources.
- N03 — repaired: the commentary of §0.9 is a paragraph of its own before the *Source* line; the `*Needs:*` paragraph holds prerequisites only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.2, `tr_p = ε τ_R` with one sign for all `R` | `R = ℤ`, `𝔽₂`, `ℤ × ℤ`, zero ring; `z ↦ 1/z` | `τ_ℤ(c) = 1` for the class `c` of `dz/z`, so `c` generates `H¹ ≅ ℤ`; `tr(c)` is a unit of `ℤ`, so `±1`; base change gives the same value on both factors of `ℤ × ℤ`; over `𝔽₂`, `1 = −1` | holds | none |
| §1.2, `τ_R` is `1` on the class of `dz/z`, `z = X₁/X₀` | Tau Ceti at the pin | `cohomologyOneDifferentialsLinearEquiv_logDifferential`: value `1` on the Mayer–Vietoris class of `dt/t`, `t = X₁/X₀`, charts `D(X₀)`, `D(X₁)` | agrees | none |
| §4.5 needs §§0.8, 0.9 | needs of §§0.8 and 0.9 | both in Layer 0 (§0.9 needs §0.8); no path back to Layer 4; section check: 0 findings | no cycle | none |
| §5.2 needs §§0.9, 3.1 | needs of §3.1 | Layers 0 and 3 only; no path back to Layer 5 | no cycle | none |
| *Versions* list under From Tau Ceti | all Tau Ceti names of the README against the pin `f98bd9c` | 39 names absent at the pin, 39 listed, the two sets equal; no listed name occurs at the pin | holds | none |
| "`Suggested.lean` compiles at the pin and uses none of them" | elaboration; search of the file for the 39 names | 57 `sorry` warnings, no error; `latticeDotAction` and `two_smul_latticeDotAction_add` occur as the file's own declarations, the others in docstrings only | holds | none |
| Lean: `IsProjectiveLineFibration`, `ProjectiveLineTrivialization` (renamed) | old names in README and file | no occurrence of `IsP1Fibration` or `P1Trivialization` left in either file; statements unchanged | consistent | none |

The rows for the statements the change does not touch stand as in the previous review, of `ff027a9`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.8 | ReductiveGroups §1.1 | yes | yes | citation unchanged; §1.1 on main gives induction along a map of flat coordinate coalgebras as the left exact right adjoint of corestriction, and enough injectives; only a Tau Ceti name changed on the needs line |
| 0.9 | SchubertGeometry §1.0; ReductiveGroups §§7.3, 9D.4 and 9D.5 | yes | yes | citations unchanged; only commentary moved |
| 1.1 | SchemeKTheoryOperations §5.3; StableReduction §0.1; SchemeAndStackFoundations §§0.11, 1.1 and 2.6 | yes | yes | citations unchanged; Tau Ceti names given their namespace |
| 4.5 | SchubertGeometry §§5.5–5.6; ReductiveGroups §§1.1 and 10B | yes | yes | unchanged; the added needs are this roadmap's §§0.8 and 0.9 |
| 5.2 | ReductiveGroups §§6.2 and 10B | yes | yes | unchanged; the added needs are this roadmap's §§0.9 and 3.1 |

- Source locators checked against the text: none new; the changed passages carry no source locator. The seeded sample falls in changed text at §§0.9, 1.2 and 5.2, where only commentary, the comparison with a library declaration and a needs line changed.
- Library declarations opened: at the pin, `TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv` and `cohomologyOneDifferentialsLinearEquiv_logDifferential` (`TauCeti/AlgebraicGeometry/Cohomology/ProjectiveLine/Differentials.lean`). At Tau Ceti commit `c7483bb`, which the README names: `CategoryTheory.Adjunction.rightDerivedTensorIdentityIso` (`TauCeti/CategoryTheory/Abelian/RightDerived/TensorIdentity.lean`), `cohomologyOneDifferentialsLinearEquiv_eq_relativeDifferentialsResidueTrace`, `symmetricPowerIsoPushforwardTwistingSheaf`, `twistingSheafTensorProductIso`, `isZero_higherDirectImage_projection_of_rank_le`, each in the namespace the README gives.
- Cross-roadmap citations resolved: the 13 section citations of the five changed sections, all found at this head.
- Dependency check: `depcheck: 158 roadmaps, 822 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: 57 `sorry` warnings, no other warning or error. No change outside the folder other than the pull request's own two supplier folders and its two fingerprint records. `metadata.toml`: `math.AG`, `core = true`.
- Pull request text: read against this head; "only names and docstrings have changed since" the first commit agrees with the diff of `Suggested.lean`, and the count of 57 `sorry` agrees with the elaboration. Nothing to correct.
- Filed text: none found.

Overlap check: read Resultants (open), ReductiveGroups, GroupSchemesOverABase and QuantumGroupsAtRootsOfUnity (main), as in the previous review; the change adds no object. Shared objects and owners unchanged: induction in degree zero, `∇(λ)`, `Δ(λ)` — ReductiveGroups §§1.1, 10B, cited; `𝓛(λ)` on `G/B⁻` over a base — GroupSchemesOverABase §6.1, cited; simplicity on the closed lowest alcove — QuantumGroupsAtRootsOfUnity §7.3, with this roadmap owning the statement for all admissible weights over a base; nothing shared with Resultants.

Source independence: changed passages only — 5 passages compared (the sign item of §1.2, the commentary of §0.9, the *Versions* paragraph, the module docstring, four declaration docstrings); none restates a source, they concern library declarations; 0 sources involved. The arrangement was not compared again: no layer was added, removed or reordered.

Research link: §§7.2–7.3 are the decomposition and lattice statements Snowden–Wiles (arXiv:0908.1991, §§3.1–3.3, Proposition 3.5) use for bigness in compatible systems, and §§4.2–4.5 the integral form of Andersen (1979, 1983) and Andersen–Kulkarni (2008). Rests on the README's consumers section and on those texts, which I read.

Scope: mainstream mathematics — Demazure, Invent. Math. 5 (1968), and Andersen, Ann. Sci. École Norm. Sup. 12 (1979) and 16 (1983), state the headline theorems; venues read from the GDZ and Numdam copies. Bott, Ann. of Math. 66 (1957), as the README gives it. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Of the 39 names the README lists as later than the pinned Tau Ceti, five were opened at commit `c7483bb`; the other 34 were not.
- Conrad, *Reductive group schemes*, Theorem 4.1.7 and Propositions 5.2.3 and 5.4.5 (§0.9), and Weyman, Theorem 4.1.8 (§5.2): not read; the change touches neither statement nor locator.
- As in the previous review: Andersen (1979a) and Weyman could not be read from a legal copy.

Automatic checks set aside as false positives: the rule that a backticked name of the roadmap's own must be declared in `Suggested.lean` was applied to `latticeDotAction_ofIdx_eq_self_iff` in the *Versions* list, which is a Tau Ceti declaration written there under its namespace `RootPairing`, not a name this roadmap claims to declare.

## Source issues

- none

## For the human reviewers

- The README names 39 Tau Ceti declarations that are in Tau Ceti at `c7483bb` but not at the commit pinned in `lake-manifest.json` (`f98bd9c`); `TauCetiRoadmap/HomogeneousBorelWeilBott/README.md`, paragraph *Versions*, now lists them. Whether this merges before the pin moves is yours to decide.
- PotentialAutomorphyInfrastructure §§0.4 and 0.6, on main, become consumers of this new roadmap in the same pull request, and QuantumGroupsAtRootsOfUnity §7.3 states the closed-alcove case; the README's `## Scope and ownership` describes the division.
