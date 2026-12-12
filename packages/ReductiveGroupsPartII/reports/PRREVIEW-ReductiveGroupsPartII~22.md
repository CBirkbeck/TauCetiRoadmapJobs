# Review of ReductiveGroupsPartII (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 115 changed lines since `8703658`. Checked: the new section RG2.3.5a (statement, route, Checks, source parenthesis, every citation), the scope clause and the reference it adds, and the four restated Lean statements. There is no finding: the mathematics of RG2.3.5a holds on the instances computed, every cited section and library declaration exists at this head and at the pins, and the Lean file elaborates with `sorry` as its only warning. Two small corrections and two format notes, none blocking: the Mathlib name given for a spanning lattice is, at the pin, the name of the non-spanning notion, and the README still describes ReductiveGroups §9D.1 with a characteristic hypothesis that section no longer has. One point is left to a human: Tits's Corvallis article could not be read from a legal copy.

## C01 — At the pinned Mathlib, `Submodule.IsLattice` is not the spanning notion that RG2.3.5a defines

RG2.3.5a defines an `O′`-lattice as "a finitely generated `O′`-submodule spanning `V`, Mathlib `Submodule.IsLattice`" (line 4420), and its *Needs* line repeats the name (line 4479). At the pin, `Submodule.IsLattice` (Mathlib/Algebra/Module/Lattice/Basic.lean) asks only for finite generation and that `R`-independent families stay `A`-independent; its module docstring says a lattice need not be full. The spanning condition is `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean), which adds `span_eq_top`. An implementer who takes the name given would admit `Λ = 0`, for which the generic fibre of `Res_{O′/O} GL_{O′}(Λ)` is not `Res_{K′/K} GL_{K′}(V)`. The prose is right, so no statement is affected; the rest of the README, and `ihara` in `Suggested.lean`, already use `Submodule.IsFullLattice`.

Write `Submodule.IsFullLattice` at lines 4420 and 4479.

## C02 — ReductiveGroups §9D.1 now holds in every characteristic, and RG2.3.5a still cites it as a characteristic-not-two statement

The route says the generic fibre is "connected reductive by ReductiveGroups §9D.1 as `char K ≠ 2`" (line 4466) and treats `char κ = 2` separately (line 4470); the scope clause describes §9D.1 as "in characteristic other than two" (line 7291). At this head §9D.1 opens "Let `k` be a field, `K/k` a separable quadratic field extension" with no hypothesis on the characteristic, and its route (base change along `K ⊗_k K ≅ K × K`) is the very argument RG2.3.5a repeats for `char κ = 2`. So the reason given for the hypothesis `char K ≠ 2` of RG2.3.5a (line 4410) is out of date, and a reader is told that the supplier states less than it does.

Nothing stated is false: the route remains valid as written. The smallest change is in the two descriptions: drop "as `char K ≠ 2`" and "in characteristic other than two". The author may then also wish to drop the hypothesis on `char K` and cite §9D.1 for both fibres at once; the statement holds without it on the instance `K = 𝔽_2((t))`, `K′ = 𝔽_4((t))`, `Λ = O′`, where `𝒢_Λ` is the norm-one torus of `𝔽_4[[t]]/𝔽_2[[t]]` (the differential of the norm is `X ↦ Tr(x̄X)`, onto because `Tr : 𝔽_4 → 𝔽_2` is onto).

## N01 — A proposed name in the split-case route of RG2.3.5a is in code font

Line 4457 writes `SmoothModel.generalLinear_isReductive` in code font, but neither `Suggested.lean` nor the pinned libraries declare it. Italicise it, as the README does for *SmoothModel.IsReductive.hasConnectedFibres*, or write "the reductivity of the standard `GL_n` model (RG2.3.1)". (Untouched text: line 3490 of RG2.3.1 has the same name in the same font.)

## N02 — Other open pull requests add a ReductiveGroups §9D.1 as well

Three open revisions of ReductiveGroups add a section under the id 9D.1 that RG2.3.5a and the scope clause cite: the second to merge renumbers its addition and its citations.

## Questions for the author

- Does the description say that four statements of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` are restated (`lang_surjective` and `lang_proAlgebraic_surjective` over `[Finite F]` with `Nat.card F`; `modularCharacter_eq_adjointModulus` and `modularCharacter_eq_one` with `[MeasurableSpace _] [BorelSpace _]` binders in place of a `letI`)? The part I could read names only §RG2.3.5a (b) for this roadmap, and the copy I had is cut off. If it does not, one sentence would do: "ReductiveGroupsPartII: Lang's theorem is stated over `[Finite F]`, and the two Haar statements take the Borel σ-algebra as instance binders; no statement changes its meaning."
- Are the vertex labels `v_m`, `v_0` and the absence of a residue-characteristic hypothesis in the source parenthesis of RG2.3.5a as printed in Tits 1.15 and 3.11? I could not open the article from a legal copy.

## Previous findings

- The previous review (of `e47c8ec`) raised no finding. Its remaining remark:
- N01 (proposed name in code font) — not repaired: line 4457 still reads "(*reductive-model*, `SmoothModel.generalLinear_isReductive`)"; written again as N01.
- Since that head the text of RG2.3.5a is unchanged line for line; the other differences in the folder are `main`'s (the pin bump and its renamings), merged in.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.5a (a) | `Λ = O′`, `n = 1`; closure formula with `O' = O` | `Ȳ(O) = Y(K) ∩ 𝒳(O)` = `{x ∈ O′ˣ : x̄x = 1}` = stabilizer of `Λ` | agrees | none |
| RG2.3.5a (b), split | `K′ = K × K`, `n = 1` | `Λ = e₁Λ ⊕ e₂Λ`, isometry `(z, z⁻¹)`: model `𝔾_m = GL_1`; Check at `p = 5` says `𝔾_m` | agrees | none |
| (b), unramified: differential onto | `ℚ_3(i)/ℚ_3`; `ℚ_2(ζ_3)/ℚ_2`; `𝔽_4((t))/𝔽_2((t))` | `Tr(1) = 2` unit in `ℤ_3`; `Tr(ζ_3) = −1`; `Tr : 𝔽_4 → 𝔽_2`, `x + x²`, onto: diagonal entries reached | agrees | none |
| (b): special fibre | `κ = 𝔽_3`; `κ = 𝔽_2` | `U_1(𝔽_3)`: `(9 − 1)/(3 − 1) = 4` points, Check says 4; `𝔽_4 ⊗ 𝔽_4 ≅ 𝔽_4 × 𝔽_4`, fibre becomes `GL_1`, 3 points | agrees | none |
| Check, ramified non-example | `ℚ_3(√−3)`, `x = a + bΠ` | `N(x) = a² + 3b² ≡ a²`; `Tr(x) = 2a` onto `ℤ_3`, so fibre smooth; special fibre `{a = ±1} × {b}`, two components, unipotent radical `𝔾_a` | agrees: smooth, not reductive | none |
| Lattice gloss | `Λ = 0` | prose: not a lattice (does not span); `Submodule.IsLattice` at the pin: holds for `0` | differs | C01 |
| Route's use of §9D.1 | §9D.1 at this head against lines 4466, 4470 | §9D.1: any field, separable quadratic; README: "as `char K ≠ 2`" | route valid, description stale | C02 |
| `lang_surjective` (restated) | `𝔾_m` over `𝔽_2`, `𝔽_3`; `μ₂` over `𝔽_3` | `z ↦ z^{q−1}`: `z`, `z²`, onto `F̄ˣ`; `μ₂`: constant `1`, excluded by connectedness; `Nat.card 𝔽_2 = Fintype.card 𝔽_2 = 2` | same statement | none |
| `lang_proAlgebraic_surjective` (restated) | same binders | only `[Fintype F]` → `[Finite F]`, `Fintype.card` → `Nat.card` | same statement | none |
| `modularCharacter_eq_adjointModulus` (restated) | `𝔾_m`; `ax + b`, `g = (c, 0)` | `𝔾_m`: both sides `μ`; `ax + b`, left Haar `da db/|a|²`: `μ.map (· * g) = |c| μ`, `|det Ad(g)| = |c|` | agrees | none |
| `modularCharacter_eq_one` (restated) | `𝔾_m`; Borel of `GL_2` as control | abelian: right invariant; Borel: modulus `|c| ≠ 1`, not reductive, excluded | agrees | none |
| Borel binders against the former `letI` | any `H` | `BorelSpace` forces the σ-algebra to be `borel _`: the same measures | same statement | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.5a | ReductiveGroups layer 6 | yes, "Layer 6: reductive and semisimple groups" | yes: connected reductive over a field | none |
| RG2.3.5a | ReductiveGroups §9D.1 | yes, "9D.1 Unitary groups of Hermitian spaces", added by this pull request | yes: `U(V)` connected reductive, `U(V)_K ≅ GL_K(V)`, any characteristic | C02 |
| RG2.3.5a | AdelicAlgebraicGroups AA.1.1, *Reductive models outside finitely many places* | yes | yes: a connected reductive group has a reductive model for some finite `S` | pointer only, not in the *Needs* line |
| RG2.3.5a | AdelicAlgebraicGroups AA.1.1, *Uniqueness of integral models up to enlarging `S`* | yes | yes: two models agree after enlarging `S` | pointer only |
| scope clause on ReductiveGroups | ReductiveGroups §9D.1 | yes | yes | C02 |

- Seeded sample: all 15 sampled targets lie in text the change neither touches nor affects; none was re-read.
- Source locators checked against the text: 2 of the changed passage, both in BruhatTits1987: 3.9 at printed pp. 180–181 (line 1420: schematic closure; lines 1427–1430: integral points are the stabilizer) and the Théorème of §5 at p. 194 (lines 1890–1894: smooth and equal to the Bruhat–Tits scheme for henselian `K`, quasi-split over the strict henselization, one orthogonal exception in characteristic 2).
- Library declarations opened at the pin: `Submodule.IsLattice` (Mathlib/Algebra/Module/Lattice/Basic.lean), `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean), `Algebra.SubmersivePresentation` (Mathlib/RingTheory/Extension/Presentation/Submersive.lean), `Algebra.IsStandardSmooth` (Mathlib/RingTheory/Smooth/StandardSmooth.lean) with its instance to `Algebra.Smooth` (Mathlib/RingTheory/Smooth/StandardSmoothCotangent.lean), `RingHom.Smooth.ofLocalizationSpanTarget` (used in Mathlib/RingTheory/RingHom/LocallyStandardSmooth.lean), `Algebra.Smooth.flat` (Mathlib/RingTheory/Smooth/Flat.lean).
- Internal anchors resolved: *weil-restriction-group-scheme*, *integral-weil-restriction*, *weil-restriction-base-change*, *smooth-affine-model*, *reductive-model*, *schematic-closure*, each defined once in the README. One consumer read: HermitianFormsAndLattices 4.6 cites RG2.3.5a (a) and (b), which state what it uses.
- The record: against the README at the merge base, no layer, heading or item is removed or renumbered; one heading added (RG2.3.5a); no Lean declaration removed or added, four restated with the same meaning.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` with `lake env lean`: 11 `sorry` warnings and nothing else. The elaborated types of the four restated theorems keep their binders. No one-tactic probe: the four are Lang's theorem and Haar-measure identities, none true by unfolding.
- Changes outside the folder: every path the pull request changes lies in a roadmap folder that is the pull request's own. Ownership against open pull requests: a search by object (schematic closures and reductive models of Hermitian lattice stabilizers) over the open heads and main found no other owner.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups and ReductiveGroupsPartIII (main and open heads); one object shared, the unitary group `U(V)` over a field, owned by ReductiveGroups §9D.1 and cited; the reductive models at almost all places stay with AdelicAlgebraicGroups AA.1.1, cited.

Source independence: changed passages only; 5 passages (the statement of (a) and (b), the Bruhat–Tits sentence of the source parenthesis, the Jacobian sentence, the special-fibre sentence, the ramified Check) compared with 1 source (BruhatTits1987, in French), none shared; largest share of the locators of RG2.3.5a [Tits], 5 of 7, which could not be read; contents not compared, since the change adds, removes and reorders no layer.

Research link: RG2.3.5a gives the reductive models at unimodular Hermitian lattices, the unitary case of the lattice schemes of Bruhat–Tits (1987); the layer's models at points of the building are those Kisin–Pappas (2018) use for integral models of Shimura varieties with parahoric level. Rests on README RG2.3 and its references, and on Bruhat–Tits 1987 §§3 and 5, read.

## Not verifiable

- [Tits] 1.15 (pp. 40–42), 3.8.1 (p. 55), 3.9 (p. 55), 3.10 (p. 56), 3.11 (pp. 56–58): no legal copy was found by the earlier reviews; the passage citing them is unchanged and I looked nowhere else.
- The end of the pull request's description: the copy I was given is cut off (first question above).

## Source issues

- none

## For the human reviewers

- Not tested: [Tits] (Corvallis 1979), the source of 5 of the 7 locators of §RG2.3.5a (README, source parenthesis of RG2.3.5a), could not be read legally; wording and locators were compared with Bruhat–Tits 1987 only.
- The two recorded decisions concern other folders and were not needed here: this folder loses no section, and RG2.3.5a states in full the clauses (a) and (b) that HermitianFormsAndLattices 4.6 cites.
