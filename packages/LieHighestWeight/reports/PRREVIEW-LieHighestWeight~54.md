# Review of LieHighestWeight (pull request #5317 at 5c0b808)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 68 changed lines since `32c9f79`. The new §9.4 (the action of `Z(U(L))` on highest weight vectors of a reductive `L`, and the ordinary orbit theorem `χ_λ = χ_μ ⟺ μ ∈ Wλ` in the ρ-translated labelling) and the added downstream-consumer line are correct. Every Tau Ceti declaration they name exists at the pin with the stated meaning, all three Checks compute correctly, and the orbit theorem as written closes in four tactic lines from the pinned library. Accepted; two small corrections (the symbol `χ_λ` means the untranslated character in §7.1 and the translated one in §9.4, and the highest-weight item assumes algebraic closure it does not need) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — In §9.4 `χ_λ` is the ρ-translated character, while §7.1 and the worked examples use `χ_λ` for the untranslated Verma character, so the same formula reads differently in the two sections

A reader who combines §7.1 and §9.4 gets two opposite claims about one pair of weights. Take `L = sl₂` (reductive with `z(L) = 0`), `λ = 0` and `μ = −2`. §7.1, line 1210, has "`χ_λ = χ_μ ⟺ μ ∈ W·λ` (dot action)", so `χ_0 = χ_{−2}`. §9.4, lines 2232–2237, puts `χ_λ = χ_(λ_z, λ_s − ρ)` and proves "`χ_λ = χ_μ` if and only if `μ ∈ Wλ`", so `χ_0 ≠ χ_{−2}`. The Casimir values confirm that §9.4's reading gives different characters: −1 against 3. Within §9.4 itself, `χ_(λ_z, λ_s)` (the pair-indexed character of the first paragraph) and `χ_λ` for `λ = (λ_z, λ_s)` are also different characters. Each sentence is true under its own definition, so nothing stated is false.

The smallest repair is a distinct symbol for the translated labelling in the orbit item and the Checks, for example `χ^lin_λ` to match `HC_lin`. Alternatively the section could keep `χ_λ`, which is the consumer's notation, and add one clause saying that in §9.4 `χ_λ` denotes §7.1's character at `λ − ρ`.

## C02 — The highest-weight item of §9.4 is stated over an algebraically closed field, but neither its statement nor its route uses algebraic closure

The section opens with "Let `K` be algebraically closed of characteristic zero" (line 2204) for both items. The Layer 9 conventions bullet (lines 147–150) says that `IsAlgClosed` appears per theorem exactly where a Schur-type argument needs it, and §9.2 likewise works first over any characteristic-zero field. The first item needs only characteristic zero and a splitting Cartan subalgebra `H_s` of `[L,L]`. Every input of its route was elaborated at the pin without `IsAlgClosed`: `TauCeti.reductiveCentralCharacter`, `TauCeti.reductiveCentralCharacter_reductiveCenterEquiv_symm_tmul`, `TauCeti.UniversalEnvelopingAlgebra.reductiveCenterEquiv` and its `_symm_tmul`, and `TauCeti.IsHighestWeightVector.representation_eq_vermaCentralCharacter_smul`.

One possible repair: state the first item for `K` of characteristic zero with `H_s` splitting, and put "algebraically closed" in the orbit item. The orbit item does need it, because `TauCeti.reductiveCentralCharacter_eq_iff` and `TauCeti.exists_eq_reductiveCentralCharacter` carry `[IsAlgClosed K]`.

## N01 — §9.4 cites no source; the README's own locator Etingof, *Representations of Lie Groups*, Theorem 14.1, pp. 70–71 (already cited in §§7.1 and 9.2) gives the semisimple case of both items and could be added at the claims.

## N02 — The thirteen Tau Ceti declarations that §9.4's *Needs:* line names (the reductive central character and its evaluations, `reductiveCenterEquiv`, and the reductive Verma module with its generator lemmas) are not listed under `### From Tau Ceti` in the supplier contracts, which lists Layer 9's other native inputs.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §9.4 highest-weight item | `gl₂`, `M = K²`, `v = e₁` | `ζ(I)=1`, `η(h)=1`; `C·e₁ = (1+2+0)e₁`; `χ_(1,1)(C) = 1+2 = 3`; on `e₂`: `1−2+4 = 3` | holds, also on the generated submodule | none |
| same, scope "generated submodule" | `L = K`, `M = K²` Jordan block at `c`, `v = e₁` | `t` acts on `Ke₁` by `c = ζ(1)`; on `M`, `t − c ≠ 0` (nilpotent) | correctly limited to the submodule | none |
| same, positive-root hypothesis | `gl₂`, `v = e₂`, `e·e₂ = e₁ ≠ 0` | would give `χ_(1,−1)(C) = −1`; actual `C·e₂ = 3e₂` | hypothesis needed and present | none |
| same, `v = 0` | any `u` | `u·0 = 0 = χ(u)·0` | holds; route treats it | none |
| same, algebraic closure | elaborated types of the five route inputs | no `IsAlgClosed` in any | holds over char 0 with splitting `H_s` | C02 |
| `χ_λ(u) = ev_λ(HC_lin u)` | `gl₂`, `u = C` | `HC_dot(C) = h²+2h`; `ev_(a−1)(h²+2h) = a²−1 = ev_a(h²−1)`; library: `lam − ρ` on left, `lift lam` on right | agrees | none |
| ordinary orbit theorem | `gl₂`: `(c,1)` vs `(c,−1)`; `(c,1)` vs `(c′,1)` | `a²−1`: 0 = 0, `t`: c = c; then `t`: c ≠ c′ | iff holds both ways | none |
| same, Lean probe | `reductiveCentralCharacter_eq_iff`, `dotAction_def` | `w·(λ_s−ρ) = w(λ_s)−ρ` closes the probe | statement true as written | none |
| same, wrong model: untranslated labels | `sl₂` weights 1, −1 | `C`: 3 vs −1 although `−1 ∈ W·1` | fails, as Check 3 says | none |
| same, wrong model: `W` moving `z(L)` | `L = K` | `χ_λ(t) = λ(1)`; `λ ≠ μ` gives distinct characters | `W` must fix `z(L)` | none |
| same, `L = 0` | `Z(U) = K`, `H* = 0` | one character, one orbit | both sides true | none |
| every character is some `χ_λ` | `L = K` | character `t ↦ c` is `χ_λ` with `λ(1) = c` | holds | none |
| Check 1 | `L = K` | `ρ = 0`, `W = 1`, `χ_λ(t) = λ(1)` | true | none |
| Check 2 | `gl₂`, `a = ±1`, `c = 0` | `(a−1)²+2(a−1) = a²−1 = 0`; trivial module: `λ−ρ = (0,0)` | true | none |
| Check 3 | `sl₂` weights 1, −1 | `1+2 = 3`, `1−2 = −1` | true | none |
| notation `χ_λ` (§7.1 vs §9.4) | `sl₂`, `λ = 0`, `μ = −2` | §7.1: equal (dot orbit `{0,−2}`); §9.4: `C`-values −1 vs 3 | two readings differ | C01 |
| downstream line 2597 | AutomorphicFormsOnReductiveGroups §2.2 | main lines 325–329 and 1391, and heads #3027 and #4856: uses the centre and HC isomorphisms, and `χ_λ = χ_μ ⟺ μ ∈ Wλ` | true | none |
| Etingof Thm 13.5, p. 69 (§9.2) | EtingofRepresentationsLieGroups lines 2987–3003 | Kostant theorem on printed p. 69 | as cited | none |
| Etingof Thm 14.1, pp. 70–71 (§§7.1, 9.2) | lines 3041–3083 | starts p. 70, parts (ii)–(v) p. 71 | as cited | none |

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.4 | LieHighestWeight §7.1 | yes, lines 992–1060 | yes: `vermaCentralCharacter` as `χ′_η`, dot action `w(λ+ρ)−ρ` | own section |
| §9.4 | LieHighestWeight §9.2 | yes, lines 2060–2130 | yes: centre equivalence with pure-tensor formula; translated/ordinary HC isomorphism | own section |
| downstream line 2597 | AutomorphicFormsOnReductiveGroups §2.2 | yes, on main | yes, see table | consumer, not a supplier |

### Downstream use

Downstream use: AutomorphicFormsOnReductiveGroups §2.2, "characters of `Z(U(𝔤))` are the `χ_λ`, and `χ_λ = χ_μ` exactly when `μ ∈ Wλ`", 5 clauses. Each clause and its provider:
- `𝔤` reductive finite-dimensional over ℂ → Mathlib `HasCentralRadical`, `FiniteDimensional`.
- `𝔥 = 𝔷 ⊕ 𝔥'` with a base → §9.2 and §9.4 set-up.
- `χ_λ` → §9.4, through `TauCeti.reductiveCentralCharacter` at `λ − ρ`.
- every character is some `χ_λ` → `TauCeti.exists_eq_reductiveCentralCharacter`.
- the orbit equivalence → §9.4 orbit item, proved in four tactic lines against the pin.

### Counts

- **Source locators.** 4 checked against the text: Etingof Theorem 13.5, Theorem 14.1, Remark 14.2 and §14.2 (EtingofRepresentationsLieGroups lines 2987–3093). §9.4 itself cites no source.
- **Library declarations.** 17 opened at the pin, each elaborated with `#check` in a probe file:
  - `CentralCharacter/Reductive/Basic.lean`: 100, 108, 246, 259.
  - `CentralCharacter/Reductive/Points.lean`: 71.
  - `CentralCharacter/Basic.lean`: 191.
  - `Reductive/Enveloping/Center.lean`: 164.
  - `Verma/Reductive.lean`: 92, 96, 100, 106, 112, 128.
  - `RootSystem/Weyl/DotAction.lean`: 116.
  - `RootSystem/Weyl/Vector.lean`: 311.
  - plus `reductiveCenterEquiv_symm_tmul` and `positiveNilradical`.
- **Cross-roadmap citations.** 1 resolved: AutomorphicFormsOnReductiveGroups §2.2, on main and at the heads of #3027 and #4856.
- **Ownership.** No other roadmap, on main or at an open head, names `reductiveCentralCharacter`, `ReductiveVermaModule` or a reductive orbit theorem. Tau Ceti has the dot-orbit form (`reductiveCentralCharacter_eq_iff`) but not the highest-weight-vector statement; §9.4 cites the former and states the latter.
- **Automatic checks.** The worker's gate passed every rule. My standalone rerun gives 0 on every rule for this folder; it also reports `outside-folder` for four folders that the brief names as the pull request's own.
- **Dependency check.** Output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `Suggested.lean` is unchanged (its diff is empty). `lake env lean` gives 15 `sorry` warnings and nothing else. The two §9.4 statements, written as theorems against the pinned carriers in a probe file, elaborate.
- **Overlaps and earlier findings.** Section §9.4 is added by no other open pull request. #4355 and #4629 also change this folder but add no §9.4, and the description orders them after this one. The previous review left no open finding.

Overlap check: read LieHighestWeightPartII, AdoIwasawa and ClassicalGroups (main); nothing shared with §9.4. AutomorphicFormsOnReductiveGroups is its consumer, not a second owner.

Source independence: changed passages only; 6 passages compared (the §9.4 set-up, its two items, its three Checks) and the consumer line, with 1 source (EtingofRepresentationsLieGroups, Theorem 14.1, Remark 14.2 and §14.2, pp. 70–72). No wording is shared beyond the formula `w(λ+ρ)−ρ`. The largest share is EtingofRepresentationsLieGroups, about 13 of about 45 locators by a pattern count. Contents were not compared, because no layer is added, removed or reordered.

Research link: §9.4 gives the Harish-Chandra parametrization of infinitesimal characters of a reductive Lie algebra. AutomorphicFormsOnReductiveGroups §2.2 uses it for Harish-Chandra modules of real reductive groups (Borel–Jacquet 1979, §1.1, as cited there). This rests on the README's consumer line, that consumer's README, and EtingofRepresentationsLieGroups Theorem 14.1 and Remark 14.2.

## Not verifiable

- None for the changed passages: §9.4 cites no source.
- HumphreysIntroLieAlgebras, BourbakiLie78, GoodmanWallachSymmetry and Dixmier §1.6 are cited only in untouched text. The first three are settled as uncertified; Dixmier is not in the sources cache.

Automatic checks set aside as false positives:
- The elaborated-signature report says that `[IsTriangularizable K H L]` looks dropped from `invariantForm_isSymm_iff_tits_sign` and `serreLift_injective_of_base`. Both elaborated types contain it as `LieModule.IsTriangularizable K ↥H L`.
- Run on this folder alone, the check that a pull request changes nothing outside the roadmap's folder flags the LieGroups, SchurWeyl, TensorProductCombinatorics and YangMillsConnectionsAndCaloricGauge folders. That rule keeps edits to other roadmaps from passing unreviewed; these four are folders of this pull request, each with a review of its own, so nothing here escapes review.

## Source issues

- none

## For the human reviewers

- none
