# Review of ReductiveGroupsPartII (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 113 changed lines since `2eed295`. I checked the new section RG2.3.5a (statement, route, both Checks, its supplier and Mathlib citations, the Bruhat–Tits 1987 locators), the four restated statements of `Suggested.lean` and the description. The mathematics of RG2.3.5a holds in every case I computed, residue characteristic 2 included. The one finding is about ownership: RG2.3.5a restates HermitianFormsAndLattices §4.6, which is already on `main` (same integral model, same two clauses, same two Checks). If this part merges ahead of #3027, the pull request that re-points §4.6, the object has two owners. There are four small corrections (an unused hypothesis, two points in the description, an id that another open pull request also adds) and one format note, none blocking. One thing is left for a human: Tits's Corvallis article carries five of the new section's seven locators, and I found no legal copy of it.

## R01 (P2) — RG2.3.5a restates what HermitianFormsAndLattices §4.6 on `main` already owns, so the integral models of Hermitian lattice stabilizers have two owners

**Why it matters.** If this part merges alone, `main` has two independent targets for the same theorem: RG2.3.5a in the supplier, and §4.6 in its consumer, whose route still cites only RG2.3.1. An implementer cannot tell which one to discharge.

**How I know.** HermitianFormsAndLattices on `main` (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md`):
- §4.6 (line 1349) defines `𝒰_{L_v}` as the schematic closure of `U(V)` in `Res_{O_{E_v}/O_v} GL(L_v)`.
- It proves `𝒰_{L_v}(O_v) = U(L_v)`, and that the model is reductive in every residue characteristic when `E_v/F_v` is unramified or split and `L_v` is unimodular.
- Its two Checks are the two Checks of RG2.3.5a: `ℚ(i)` at 5 and at 3, with 4 points over `𝔽_3`; and `ℚ_3(√−3)` with special fibre `μ₂ × 𝔾_a`.
- Its scope section (line 3398) lists "the integral models of lattice stabilizers (4.6)" under **Owned here**.

RG2.3.5a (a) and (b), lines 4410–4433, are the same two clauses, stated over any nonarchimedean local field of characteristic ≠ 2. The definition of `U(V)` that opens the section is §0.1's almost word for word.

The description says this part "can merge before the rest of #3027". At #3027's head, §4.6 reads "The first two statements are ReductiveGroupsPartII §RG2.3.5a", and that change is what would make RG2.3.5a the single owner. This part leaves §4.6 as it is on `main`. RG2.3.5a cannot cite §4.6 instead: HermitianFormsAndLattices consumes this roadmap (§0.1 needs RG2.0a, §4.6 needs RG2.3.1), so the supply would run both ways.

**Smallest change.** Either of these would do:
- Carry #3027's change to HermitianFormsAndLattices §4.6 into this part. §4.6 keeps its id and its statement, and its route cites RG2.3.5a (a) and (b). The description then names HermitianFormsAndLattices among the roadmaps it changes.
- Leave RG2.3.5a to #3027, where the two changes move together. Its clause in the layer introduction, the §9D.10 sentence of the supplier contracts and the [Bruhat–Tits 1987] entry go with it.

## C01 — The hypothesis "characteristic different from 2" in RG2.3.5a is used nowhere, so the statement is narrower than its own argument

The hypothesis is in the statement at line 4411. Every input of the route holds in characteristic 2:
- For an unramified quadratic `O′/O`, the trace is onto in every characteristic. In the Artin–Schreier case, a root of `x² + x + c` has trace `−1`.
- ReductiveGroups §9D.10 at this head assumes only a field and a separable quadratic field extension, and the route already applies it to residue fields of characteristic 2.
- *schematic-closure* holds over any discrete valuation ring.

An instance: `K = 𝔽_2((t))`, `K′ = 𝔽_4((t))`, `V = K′`, `h = x̄y` and `Λ = O′`. Then `𝒢_Λ` is `a² + ab + b² = 1` over `𝔽_2[[t]]`. It is smooth, because the partial derivatives `b` and `a` do not both vanish on it, and its special fibre is a torus with 3 points over `𝔽_2`; so (b) holds. Would drop the hypothesis (the roadmap's standing field is any henselian discretely valued field), or say what it is needed for.

## C02 — The description says every added section states a published theorem, while RG2.3.5a (b) says it is derived here

The description says: "Each section states a published theorem, or a definition the theorems need, and names its source." The section itself says, at line 4450, that "(b) for the full unitary group `U(V)` of any rank is proved here by the argument below; the cited locators print the cases named, and none states it in this form." Would add: "except ReductiveGroupsPartII §RG2.3.5a (b), which derives the case of the full unitary group from the published cases (Tits 1979; Bruhat–Tits 1987) and ReductiveGroups §9D.10."

## C03 — The description does not say that four statements of this roadmap's `Suggested.lean` are restated

The description's line on this roadmap names only the new section. The pull request also restates four statements:
- `lang_surjective` and `lang_proAlgebraic_surjective` move from `[Fintype F]` to `[Finite F]` and use `Nat.card F` (lines 212 and 225).
- `modularCharacter_eq_adjointModulus` and `modularCharacter_eq_one` take `[MeasurableSpace …] [BorelSpace …]` binders in place of `letI … := borel _` (lines 314 and 330).

None of them changes its meaning (see the table below). One sentence would do: "In ReductiveGroupsPartII's `Suggested.lean`, the two forms of Lang's theorem are stated over `[Finite F]` with `Nat.card F`, and the two Haar statements take the Borel σ-algebra as instance binders; no statement changes its meaning."

## C04 — ReductiveGroups §9D.10, which RG2.3.5a cites, is also added under another subject by #6318

At #6318's head, ReductiveGroups §9D.10 is "Inner twists over an arbitrary field". Here it is "Unitary groups of Hermitian spaces" (#3027 adds the same section as this part). Whichever of the two merges second renumbers its addition and its citations. For this part, the citations are at lines 4467, 4471 and 4478 and in the supplier contracts at line 7291.

## N01 — A proposed name in the split-case route of RG2.3.5a is in code font

`SmoothModel.generalLinear_isReductive` (line 4458) is declared neither in `Suggested.lean` nor in the pinned libraries. It is the proposed name of a target of *reductive-model* (line 3491). Would italicise it, as the README does for *SmoothModel.IsReductive.hasConnectedFibres*, or write "the reductivity of the standard `GL_n` model (*reductive-model*)".

## Questions for the author

- Are the following as printed in Tits's Corvallis article (1.15, 3.8.1, 3.10, 3.11)?
  - the vertex labels `v_m` (the standard lattice) and `v_0`;
  - the statement that 1.15 and 3.11 make no hypothesis on the residue characteristic;
  - the statement that 3.8.1 makes the special fibre connected.

  I could not open the article from a legal copy.

## Previous findings

The previous review read a head of #4856. Its remarks concern text this head does not contain:

- **D01** (RG2.0a.4 against HermitianFormsAndLattices): not applicable. RG2.0a ends with RG2.0a.3 (line 1066) at this head, and no section RG2.0a.4 is present. The same kind of overlap arises here for RG2.3.5a: R01.
- **C01** (#4856's count of changed Lean files): not applicable to this pull request.
- **N01** (the RG2.0a Dependencies sentence on RG2.0a.4's sources): not applicable. The RG2.0a Dependencies at line 1129 read "RG2.0 for the point topology and `Ĕ`; ModularCurves layer 0F; ReductiveGroups layers 0, 4, 6 and 7", with no sentence on RG2.0a.4.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.5a (a) | `ℚ_3(i)/ℚ_3`, `n = 1`, `Λ = ℤ_3[i]` | `𝒳(O) = ℤ_3[i]^×`; points of the closure over the flat domain `O` are `U(V)(K) ∩ 𝒳(O)` = norm-one units | agrees | none |
| (b), split | `ℚ_5 × ℚ_5`, `n = 1`; hyperbolic `n = 2` | `U(V) = {(a, a⁻¹)} ≅ 𝔾_m`; unimodular iff `e₂Λ = (e₁Λ)^∨`; model `GL(e₁Λ)` | agrees | none |
| (b), unramified, odd residue | `ℚ_3(i)`, `n = 1` | `a² + b² = 1`, gradient `(2a, 2b) ≠ 0` mod 3 on it; `U_1(𝔽_3)` has `q + 1 = 4` points | agrees | none |
| (b), unramified, residue char 2 | `ℚ_2(ζ_3)`, `n = 1` | `N = a² − ab + b²`; mod 2 `a² + ab + b² = 1`, smooth, 3 points over `𝔽_2` | agrees | none |
| Route: differential onto | `Herm_n` has `n²` coordinates over `O` | `Z + Z* = Y` solvable iff `Tr` onto: `Tr ζ_3 = −1` unit; ramified `ℚ_2(i)`: `Tr = 2a`, image `2ℤ_2` | agrees; ramified excluded | none |
| Route: dimensions | `g ↦ g*Hg` | source `2n²`, target `n²`, fibre `n² = dim U_n` | agrees | none |
| Check *gaussian* | `p = 5`, `p = 3` | `5 = (2+i)(2−i)`: `𝔾_m`; `|U_1(𝔽_3)| = (9−1)/(3−1) = 4` | agrees | none |
| Check *ramified* | `ℚ_3(√−3)`, `Λ = O′` | `N = a² + 3b² ≡ a²`; `ℤ_3[a,b]/(a²+3b²−1)` flat; fibre `≅ μ₂ × 𝔾_a` by `(a, b/a)` | agrees | none |
| Degenerate `n = 0` | `V = 0` | `U(V)` trivial, `𝒢_Λ = Spec O`, reductive (§9D.10 assumes `n ≥ 1`; trivial here) | true | none |
| Hypothesis `char K ≠ 2` | `𝔽_4((t))/𝔽_2((t))`, `n = 1` | `a² + ab + b² = 1` smooth over `𝔽_2[[t]]`, torus, 3 points | holds without it | C01 |
| Hypothesis "unramified or split" | `ℚ_3(√−3)`; `ℚ_2(i)` | fibre `μ₂ × 𝔾_a`; trace not onto | needed | none |
| Against HermitianFormsAndLattices §4.6 | clause by clause | same closure, (a), (b) and both Checks; §4.6 at completions of number fields | two owners | R01 |
| `lang_surjective` | `𝔾_m` over `𝔽_2`, `𝔽_3`; `μ₂` over `𝔽_3` | `g ↦ g^{q−1}` onto; `μ₂` disconnected, excluded; `Nat.card 𝔽_2 = 2 = Fintype.card` | same statement | none |
| `lang_proAlgebraic_surjective` | binders | only `Finite`/`Nat.card` changed; equal for finite `F` | same statement | none |
| `modularCharacter_eq_adjointModulus` | any `H` | `BorelSpace` forces the σ-algebra to be `borel _`, as the old `letI` did | same statement | none |
| `modularCharacter_eq_one` | `𝔾_m`; Borel of `GL_2` | abelian: right invariant; Borel modulus `≠ 1`, not reductive, excluded | same statement | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.5a | ReductiveGroups layer 6 | yes, §§6.1–6.3 at this head | yes: "connected reductive" | |
| RG2.3.5a | ReductiveGroups §9D.10 | yes, at this head (added by this pull request) | yes: `U(V)` connected reductive, any characteristic, separable quadratic field extension | `n ≥ 1` there; id also used by #6318 (C04) |
| RG2.3.5a (prose, outside *Needs*) | AdelicAlgebraicGroups §1.1 | yes, on `main` and at this head, both named items | yes | pointer only |
| Supplier contracts, ReductiveGroups | ReductiveGroups §9D.10 | yes | yes | |

- **Internal citations of RG2.3.5a, all found:**
  - RG2.0a *weil-restriction-group-scheme*, *integral-weil-restriction* and *weil-restriction-base-change*. *integral-weil-restriction* is stated for discrete valuation rings, so the generic fibre in the split case `O′ = O × O` goes through *weil-restriction-base-change*, which is also cited.
  - RG2.3.1 *smooth-affine-model*, *reductive-model* and *schematic-closure*.
- **Source locators:** 2 of the 7 in the changed text checked against the text, Bruhat–Tits 1987 3.9 (pp. 180–181, BruhatTits1987 lines 1413–1430) and §5 Théorème (p. 194, lines 1890–1894; `G` is `SU` of a Hermitian form, 1.1, lines 94–109). The 5 Tits locators were not readable. No target of the seeded sample lies in a changed passage.
- **Library declarations opened at the pin:**
  - `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean:39)
  - `Algebra.SubmersivePresentation` (Mathlib/RingTheory/Extension/Presentation/Submersive.lean:509)
  - `Algebra.IsStandardSmooth` (Mathlib/RingTheory/Smooth/StandardSmooth.lean:72), with its instance to `Algebra.Smooth` (StandardSmoothCotangent.lean:342)
  - `RingHom.Smooth.ofLocalizationSpanTarget` (Mathlib/RingTheory/RingHom/Smooth.lean:134)
  - `Algebra.Smooth.flat` (Mathlib/RingTheory/Smooth/Flat.lean:58)
  - `SmoothModel.generalLinear_isReductive` is found nowhere (N01).
- **The roadmap as a record:** the merge base and this head have the same 7 layers and every heading and item anchor of the merge base. The change adds one heading (RG2.3.5a) and one anchor (*hermitian-lattice-stabilizer-models*).
- **Dependency check:** `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` gives 11 `sorry` warnings and no error. `#check @` of the four restated declarations shows every binder (`[Finite F]`, `Nat.card F`, and the `MeasurableSpace`/`BorelSpace` binders).
- **Automatic checks:** all passed. My own run finds nothing in this folder; its lines about changes outside the folder name only the ten other folders this pull request owns. The note on the bare `import Mathlib` is no remark.
- **Downstream use** (RG2.3.5a (b)), 5 clauses:
  - quadratic étale `K′` and `O′` → the statement;
  - `U(V)` → RG2.0a *weil-restriction-group-scheme*;
  - `𝒢_Λ` → RG2.3.1 *schematic-closure* and RG2.0a *integral-weil-restriction*;
  - smoothness → Mathlib `Algebra.SubmersivePresentation` and `RingHom.Smooth.ofLocalizationSpanTarget`;
  - reductive fibres → ReductiveGroups §9D.10 and *reductive-model*.

Overlap check: I read AdelicAlgebraicGroups, ReductiveGroups and ReductiveGroupsPartIII (on `main` and at the open heads listed), and HermitianFormsAndLattices (on `main`, and §4.6 at #3027's head). One object is shared: the integral model of a Hermitian lattice stabilizer, with its reductivity at unramified and split unimodular places. Its owner on `main` is HermitianFormsAndLattices §4.6 (R01). AdelicAlgebraicGroups §1.5a (lattice stabilizers are compact open) and §1.1 (reductive models at almost all places) are cited or disjoint. Of the ids two open pull requests both add, this roadmap cites only ReductiveGroups §9D.10 (C04).

Source independence: changed passages only. I compared 7 passages (the statement, the source parenthesis, the route, the Checks, the layer-introduction clause, the supplier-contract sentence and the reference entry) with 1 source read (Bruhat–Tits 1987), and none shares wording with it. The paraphrase of the French text is a summary, not a translation. The Checks and the definition of `U(V)` repeat HermitianFormsAndLattices §§4.6 and 0.1, which is a roadmap of this project and not a source. The largest share of the change's locators is Tits 1979, 5 of 7, and it was not readable. The contents were not compared, since no layer is added, removed or reordered.

Research link: RG2.3.5a gives the hyperspecial integral models of unitary groups at unimodular Hermitian lattices described by Bruhat–Tits (1987, §5) and Tits (1979, 3.8–3.11), which HermitianFormsAndLattices on `main` uses for its lattice theory (§4.6). This rests on the README's references and on Bruhat–Tits 1987, which I read.

## Not verifiable

- [Tits], *Reductive groups over local fields* (Corvallis 1979): 3.9 p. 55, 3.8.1 p. 55, 3.10 p. 56, 1.15 pp. 40–42 and 3.11 pp. 56–58, all cited in RG2.3.5a. The sources service found no legal copy: the publisher's DOI page and its PDF both returned HTTP 403.

## Source issues

- none

## For the human reviewers

- Not tested: Tits, *Reductive groups over local fields* (Corvallis 1979), carries 5 of the 7 locators of the new section RG2.3.5a. I found no legal copy (the publisher returned HTTP 403), so neither the wording nor the paraphrase in that section was compared with it.
