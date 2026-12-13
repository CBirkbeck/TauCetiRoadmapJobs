# Review of HodgeClassesForJacquetLanglands (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `1d53fcf`. The previous report's one small correction is repaired: §1.3 keeps its statement and names the Tau Ceti declarations that realise it, and `Suggested.lean` no longer restates the existence-and-uniqueness theorem or its own predicate, stating §§1.4 and 1.7 on `LinearMap.IsExteriorStar`. The remaining changes come from `main` (two `*Needs:*` lines now cite ClassFieldTheory §W.4, which exists and states the quadratic norm criterion). No finding; one small correction (the six supplier gaps the roadmap already has on `main`) and two format notes, none blocking. One fact is left for the human reviewers.

## C01 — Six supplier statements are still declared as gaps, as on `main`

A reader of §§0.2–0.3, 6.2–6.4, 8.x, 9.4 and 10.x meets six statements that no roadmap states yet: `gap:shimura-matsushima-comparison` (ArithmeticLocallySymmetricSpaces), `gap:vhs-hodge-decomposition` (ComplexKahlerGeometry), `gap:norm-subgroup-restriction` (GL2AutomorphicRepresentationsAndTransfer), `gap:quaternionic-doubling-residue` and `gap:quaternionic-shimizu-lift` (MetaplecticAutomorphicForms) and `gap:derham-local-system-cohomology` (PadicHodgeTheory). All six are in the README on `main`; this pull request introduces none and has already closed two others (§R17.3.13, §3.45).

The repair is the same as for those two: state each in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it in this roadmap if it is special to it. It can be done in this pull request or a later one.

## N01 — ClassFieldTheory's quadratic norm criterion is cited under two ids

The `*Needs:*` lines of §§7.6 and 10.2 (lines 1840, 2358) cite ClassFieldTheory §W.4, while the Dependencies of Layers 7 and 10 (lines 1940, 2541) and the supplier contract (line 3043) still say §5.4. Both resolve (ClassFieldTheory's numbering table maps §5.4 to W.4), but one id throughout would save the reader the lookup.

## N02 — The two Lean theorems sit in a namespace `IsExteriorStar` that no longer has a predicate

With the predicate now `LinearMap.IsExteriorStar`, the names `IsExteriorStar.comp_self` and `IsExteriorStar.map_similitude` resolve to `TauCetiRoadmap.HodgeClassesForJacquetLanglands.IsExteriorStar.*`, so `hL.comp_self` does not work as dot notation. The statements are unaffected; a name under `LinearMap.IsExteriorStar` would be the option if dot notation is wanted.

## Previous findings

- The previous report had no finding. Its one small correction (C01, §1.3's theorem proved at the pin yet restated with `sorry`) is repaired: "*In Tau Ceti:* `LinearMap.IsExteriorStar`, `LinearMap.exteriorStar`, `LinearMap.existsUnique_isExteriorStar`, …" (lines 758–760); `Suggested.lean` drops the restatement and its own predicate.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / library side | Result |
| --- | --- | --- | --- | --- |
| §1.3 *In Tau Ceti:* line (added) | each of the six names at the pin | six declarations realise the predicate, the operator, existence and uniqueness, rescaling, the `σ = id` comparison and the orthogonal-basis bullet | all six declared in `TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.lean`; predicate body equals the README identity at `k = l = 2` | agrees |
| §1.3 orthogonal-basis bullet against `LinearMap.IsOrthoᵢ.smul_exteriorStar_exteriorPower` | `vol(e₁₂₃₄) = −1`, all six `t` | `−a₁a₂e₃₄, a₁a₃e₂₄, −a₁a₄e₂₃, −a₂a₃e₁₄, a₂a₄e₁₃, −a₃a₄e₁₂` | shuffle signs of `(s,t)`: `+,−,+,+,−,+`; dividing by `−1` gives the same six images; IP23 p. 29 lists the same | agrees |
| §1.3 rescaling bullet against `LinearMap.smul_exteriorStar_of_apply_eq_mul` | `α = −1` | `d_U ↦ αd_U` gives `α⁻¹L`; `−d_U` negates `L` | `α • L_{α·vol} = L_{vol}`, so `L_{−vol} = −L_{vol}` | agrees |
| §1.4 `IsExteriorStar.comp_self` (hypothesis restated on the library predicate) | diagonal `H`, `c = vol(e₁₂₃₄) = −1`; `diag(1,−J₁,1,−J₂)`; degenerate `a₄ = 0` | `L(Le₁₂) = σ(−a₁a₂)(−a₃a₄)e₁₂ = a₁a₂a₃a₄e₁₂`; `J₁J₂`; `0` | `det/(σ(c)c) = a₁a₂a₃a₄/1`; `J₁J₂`; `0` | agrees; not closed by `simp`, `rfl` or `exact?` |
| §1.7 `IsExteriorStar.map_similitude` (hypothesis restated) | scalar `g = t ∈ E^×`: `ν = σ(t)t`, `det g = t⁴`, `⋀²g = t²`; `g = −1` | `L(t²x) = σ(t)²Lx` | `(σ(t)²t²/t⁴)·t²·Lx = σ(t)²Lx`; for `g = −1` both sides `Lx` | agrees; not closed by `simp`, `rfl` or `exact?` |
| §7.6 `*Needs:*` (id changed to §W.4) | `E_{v₀}/F_{v₀}` ramified quadratic, a unit that is not a norm | a non-norm unit exchanges the two norm cosets (IP23, Lemma 10.4) | W.4: `localArtinMap(a) = τ` iff `a` is not a norm from `L` | agrees |

The rows for untouched statements stand as in the previous review, of `1d53fcf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.6 | ClassFieldTheory §W.4 | yes, "W.4 Quadratic extensions" | yes: the norm criterion for a quadratic local extension | Layer 8 citation unchanged |
| §10.2 | ClassFieldTheory §W.4 | yes | yes, the quadratic norm criterion; the written route itself rests on Layers 5 and 10 | same citation as §5.4 on `main`, renamed |
| §10.2 | EndoscopicTransferAndUnitaryTraceComparison §8.3 | yes, "8.3 Finite-field Tate full faithfulness and Honda classification", unchanged from `main` | yes: a field `E/K` embeds in a central simple `A` exactly when `[E:K]·ind(A⊗_K E)` divides `deg(A)`; for a quaternion algebra and quadratic `E`, exactly when `E` splits it | citation untouched by the diff; hypotheses (any field `K`) cover `F` totally real |
| §10.2 | GlobalNumberFields Layer 1 | yes, "Layer 1: weak approximation and multiplicative congruences" (completed roadmap) | yes: `weakApproximation_denseRange` for mixed finite and real sets of places, which gives `δ` with the prescribed signs and valuations | citation untouched by the diff |

- Source locators checked against the text (2): IP23 §5.2 with Definition 5.2 and Proposition 5.3, printed pp. 28–29 (`IP23` lines 1175–1213), supporting the reworded §§1.3–1.4; IP23 Lemma 10.4 (`IP23` line 3361) for §7.6. The seeded sample falls in the changed passages only at §7.6.
- Library declarations opened at the pin (11): the six of the *In Tau Ceti:* line, `LinearMap.isExteriorStar_def`, `LinearMap.isExteriorStar_iff_eq` (same file); Mathlib `exteriorPower.wedgePairing`, `exteriorPower.instIsPerfPairWedgePairing` (`Mathlib/LinearAlgebra/ExteriorPower/WedgePairing.lean`), `exteriorPower.pairingDual` (`.../Pairing.lean`). No `comp_self` or similitude statement for the exterior operator exists under `TauCeti/LinearAlgebra` at the pin.
- Cross-roadmap citations resolved at this head (6): ClassFieldTheory §W.4 (and its table mapping §5.4 to W.4); EndoscopicTransferAndUnitaryTraceComparison §8.3 and GlobalNumberFields Layer 1, both cited by §10.2; GL2AutomorphicRepresentationsAndTransfer §R17.3.13, identical to the previous head; MetaplecticAutomorphicForms §3.45, statement identical, its `*Needs:*` line gained "3.18 (Check only)".
- Record: against the merge base the folder changes `README.md` (no heading or layer removed, retitled or added) and `Suggested.lean` (the predicate `IsExteriorStar` and `existsUnique_isExteriorStar` removed, both realised by the pinned library and named in §1.3; the item and its statement stay).
- Dependency check: `depcheck: 35 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed (one note on `import Mathlib`, not a remark).
- Elaboration: two `sorry` warnings (lines 67, 81), nothing else; no `set_option`, no definition. The two elaborated signatures carry every binder of their README statements (`FiniteDimensional`, `hkl`, `hL`, `hH`/`hg`). One-tactic probe on a copy of the file: neither theorem closes.
- Changes outside the folder against `main`: only the 50 other roadmap folders this pull request names as its own. The title and description agree with this folder's change: the description's paragraph on this roadmap states the *In Tau Ceti:* line, the two declarations dropped and the two theorems restated on the library predicate.
- Other open pull requests: the one other pull request touching this roadmap merges cleanly with this one; no cited id is dropped; the three ids two pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read MetaplecticAutomorphicForms, AutomorphicLFunctionsAndLocalFactorsPartII, EndoscopicTransferAndUnitaryTraceComparison (the results list is empty); nothing shared by the changed passages; the exterior operator occurs in no other roadmap and is realised by the pinned Tau Ceti, which §1.3 names.

Source independence: changed passages only; 3 passages compared with 1 source (IP23 §5.2 and Proposition 5.3: the reworded sentences of §§1.3 and 1.4 and the new module docstring paragraph); none shared; largest share IP23, about 127 of 147 locators; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties; the changed passages concern the exterior operator of its §5.2 and Proposition 5.3. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- This acceptance relies on GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45 as they stand at this head (the latter's `*Needs:*` line changed since the previous review, its statement did not); both are assessed in those folders' own reviews.
