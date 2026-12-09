# Review of ReductiveGroupsPartIII (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `1d53fcf`. The change is the merge of `main` into the branch: it brings the generated `STATUS.md` and `PROGRESS.md` of the folder, byte for byte as on `main`, and touches neither `README.md` nor `Suggested.lean`; the pins are unchanged. The previous review had no finding and none arises; the folder is accepted. There are two small corrections, both on text the change did not touch (the pinned Tau Ceti already proves one statement that `Suggested.lean` carries with `sorry`, and already has five of its definitions), and two format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — The rational descent statement of §1.2(a) is already a theorem of the pinned Tau Ceti, so its `sorry` in `Suggested.lean` asks an implementer for nothing

`finrank_eq_one_of_embeddings_padic` (`Suggested.lean`, line 130) is closed by one term, `exact TauCeti.finrank_eq_one_of_embeddings_padic hK`: I elaborated a copy of the file with that body and the declaration compiles. The pinned theorem (`TauCeti/NumberTheory/Chebotarev/PadicEmbedding.lean`) is slightly more general: `[Algebra ℚ K] [FiniteDimensional ℚ K]` in place of `[NumberField K]`, the same hypothesis and conclusion. Jordan's covering lemma of §1.1 is likewise at the pin as `Subgroup.conjugatesOfSet_eq_univ_iff` (`TauCeti/GroupTheory/Subgroup/ConjugatesOfSet.lean`).

Since §1.2(a) is this roadmap's own item, it stays in the README with its statement. The smallest change: add a line `` *In Tau Ceti:* `TauCeti.finrank_eq_one_of_embeddings_padic` `` after §1.2(a) (and the corresponding line after §1.1), and take the `sorry` restatement and its bullet in the module docstring out of `Suggested.lean`.

## C02 — Five definitions of `Suggested.lean` now have counterparts in the pinned Tau Ceti that the README does not name

A reader cannot tell from §§0.1 and 3.2–3.5 that the library already has these objects, and the two headlines of Layer 3 are stated on local copies of them. At the pin: `TauCeti.HopfAlgebra.classFunctions` (`TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/Basic.lean`, the same equalizer of `conjugationAlgHom` and `includeRight`), `TauCeti.HopfAlgebra.IsPrimeUnit` (`…/AlgebraicGroup/PrimeUnit.lean`, compact closure of the powers in the `ℚ_v`-points for every prime `v ≠ l`), `TauCeti.IsPrimeWeilNumber` (`TauCeti/NumberTheory/WeilNumber/Prime.lean`, over any field of characteristic zero), `TauCeti.HopfAlgebra.IsPrimeWeilPoint` (`…/Representation/PrimeWeilPoint.lean`) and `TauCeti.HopfAlgebra.IsNeatPoint` (`…/Representation/NeatPoint.lean`). `IsSerreTorus` has no counterpart at the pin.

The items stay as they are; the repair is an `*In Tau Ceti:*` line naming the declaration after each of §§0.1, 3.2, 3.3, 3.4 and 3.5. Stating `isPrimeWeilPoint_iff_isPrimeUnit` and `exists_pow_isNeatPoint_dense` on the library's predicates rather than on the local copies would then remove the duplicated definitions; that is offered, not required.

## N01 — The Downstream consumers section does not say what uses §3.9

One clause there (lines 1571–1579), such as "ShimuraVarietiesPartII §4.9 uses §§3.5 and 3.9 for the stable centralizers of Frobenius powers", would tell a reader why a general centralizer theorem stands in the layer on Serre tori and Weil points.

## N02 — Untouched text: about 60 source locators give line numbers of a text extraction

Locators such as "KZ25 lines 2091–2096" name places in a file a reader does not hold; the section and printed page beside each already suffice, so the line ranges can be dropped. This text is on `main` and is not part of this change.

## Previous findings

The previous review, of `1d53fcf`, had no finding (no R-numbered remark). Its format notes at this head:

- N01 — not repaired: the Downstream consumers section is unchanged; written again above.
- N02 — not repaired (untouched text on `main`); written again above.

## Verified sound

The change alters no statement; the rows are for statements the changed status text cites.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2(a), `finrank_eq_one_of_embeddings_padic`, cited by the status text as proved | `K=ℚ`; `K=ℚ(i)`; one-term probe against the pin | `ℚ`: degree 1. `ℚ(i)`: embeds in `ℚ_ℓ` iff `ℓ≡1 mod 4`, fails at `ℓ=3,7,11,…`, so no finite `S`; degree 2. Probe: `exact TauCeti.finrank_eq_one_of_embeddings_padic hK` compiles | true; proved at the pin | C01 |
| §1.1 Jordan's covering lemma, reworded in the status text ("a subgroup of a finite group") | `S₃`, `H=⟨(12)⟩`; `H=A₃`; `H=S₃` | conjugates of `⟨(12)⟩` cover `1+3=4<6`; of `A₃` cover `3<6`; of `S₃` cover 6 | consistent with README §1.1 and the pinned `[H.FiniteIndex]` form | none |
| §3.4 Checks the progress text reports as verified, against `IsPrimeWeilNumber` of `Suggested.lean` | `diag(ℓ,1)`; scalar prime `q≠ℓ` | `ℓ`: `|ℓ|=ℓ^{2/2}`, `ℓ·ℓ` and `ℓ·ℓ⁻¹` integral, weight 2; `1`: weight 0. `q`: `ℓ^w=q²` has no integer `w`; `ℓⁿq⁻¹` never integral | first is a Weil point, second is not, on both definitions | none |
| §3.5, "a neat point of finite order is the identity" (status text) | `γ=−1∈G_m(ℚ)`; `γ` of order `n` in a faithful representation | `−1`: eigenvalue group `{±1}` has torsion, not neat. Order `n`: eigenvalues roots of unity in a torsion-free group, all 1; unipotent of finite order in characteristic 0 is 1 | consistent with README §3.5 | none |
| `classFunctions` of `Suggested.lean` against the pinned `TauCeti.HopfAlgebra.classFunctions` | bodies read side by side; `H` commutative-group case | both `AlgHom.equalizer conjugationAlgHom includeRight`; for `G` commutative the conjugation map is `h↦1⊗h`, equalizer all of `H` | same object | C02 |

The rows for the untouched statements stand as in the previous review, of `1d53fcf`.

- Change since `1d53fcf`: `STATUS.md` (42 lines) and `PROGRESS.md` (9 lines), both generated and identical to those of `origin/main`; `README.md` and `Suggested.lean` unchanged; `lake-manifest.json` unchanged (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). Against `origin/main` the folder still differs by the 75 inserted README lines of §3.9 only: no heading, layer or Lean declaration removed.
- Library declarations opened at the pin: 8 (`TauCeti.finrank_eq_one_of_embeddings_padic`, `Subgroup.conjugatesOfSet_eq_univ_iff`, `TauCeti.HopfAlgebra.classFunctions`, `TauCeti.HopfAlgebra.IsPrimeUnit`, `TauCeti.IsPrimeWeilNumber`, `TauCeti.HopfAlgebra.IsPrimeWeilPoint`, `TauCeti.HopfAlgebra.IsNeatPoint`, `TauCeti.HopfAlgebra.isPrimeWeilPoint_iff_of_isFaithful`). `Neat.IsNeatAut` in §3.5 is attributed there to AdelicAlgebraicGroups §4.3, a roadmap's proposed name, not a library declaration.
- Source locators checked against the text: 0; the change adds or alters no locator, and no target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: ShimuraVarietiesPartII §4.9 (*Needs* line) still cites ReductiveGroupsPartIII §§3.5 and 3.9 at this head; no citation of this README is unresolved; no open pull request drops an id it cites or changes this roadmap.
- Pull request text: the row "ReductiveGroupsPartIII | §3.9", "No existing statement of a supplier is moved or renumbered" and "README files (37) and two Lean files" agree with this head (39 files changed against `main`, none outside the roadmap folders the pull request owns).
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartIII/Suggested.lean`: six `sorry` warnings (lines 96, 113, 130, 143, 225, 237), nothing else. The twelve elaborated signatures are those of the previous review; none lost a binder.
- Automatic checks: all passed on this head; one note on `import Mathlib`, not raised.

Overlap check: read ShimuraVarietiesPartII, BunGAndNewtonStrata, PadicHodgeTheoryPartII; the centralizers `Z_G(γⁿ)` for `e∣n` are owned here (§3.9) and consumed by ShimuraVarietiesPartII §4.9; BunGAndNewtonStrata §1.16 owns the twisted norm centralizer, a different object; PadicHodgeTheoryPartII shares nothing. The change adds no object.

Source independence: changed passages only; 0 passages compared with 0 sources, since the change alters no sentence of the README or docstring of `Suggested.lean`; the shares of the locators are those of the previous review; contents not compared, since no layer is added, removed or reordered.

Research link: §3.9 gives the connected stable centralizers of Frobenius powers that Kisin–Madapusi Pera–Shin (2022, §2.1.5) use to define isogeny groups; through ShimuraVarietiesPartII §4.9 it serves Kisin–Zhou's (2021) independence of ℓ, the goal the README's summary names. Rests on the README and KMPS22 §2.1.5.

## Not verifiable

- None in the changed passages. Noot09 and Kottwitz82 are waived and the changed text does not cite them.

## Source issues

- none

## For the human reviewers

- none
