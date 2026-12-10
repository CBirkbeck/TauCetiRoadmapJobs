# Review of TightBindingAlphaModel (pull request #4632 at 258a051)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The branch now carries main's pins, so `Suggested.lean` builds with `sorry` as its only warning, and the three small corrections and the format note of the previous review are repaired correctly (the new reference was checked against arXiv:0907.5178, and the `y`, `z` remark of 5.4 was recomputed). There is one small correction, to the pull request's description, and no format note; scope and the reuse of the author's public formalisations remain for the human reviewers.

## C01 — The description's list of suppliers does not name `QuantumFoundations` §4.2, which the `*Needs:*` line of 5.2 now cites

The line "Suppliers: `OpenTightBindingChain` … `HorizonThermodynamicsAndUnruh` (…; Conventions, 1.3, 3.1, 3.3, Layer 4)" lists five roadmaps, while 5.2 (line 130) now rests on a sixth for the general Robertson inequality. It is on main, so nothing is added to the list of open dependencies; the text that would be right adds "`QuantumFoundations` (on main; §4.2, the general Robertson inequality, cited in 5.2)" to that line.

## Previous findings

- R01 — repaired: `lake-manifest.json` equals main's (Tau Ceti at `f98bd9c`), where `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` exists; the file elaborates with 26 `sorry` warnings and nothing else.
- C01 — repaired: "[AW09] M. H. Al-Hashimi and U.-J. Wiese, *Minimal Position-Velocity Uncertainty Wave Packets …*, Ann. Physics 324 (2009), 2599–2621 … arXiv:0907.5178", with the physlib files and `Mass.lean`, in the References.
- C02 — repaired: "along the `x` axis … (`diracVariance_alongX_modeOne`); the `y` and `z` cases follow by permuting the three factors of `cubeModeOneVec N`, and are not stated separately."
- C03 — repaired: "its instance `d = 4` (sanity check: one application of `one_le_bitsAvailable_iff`)" in 1.2, and "(sanity check)" in the docstring.
- N01 — repaired: "*Needs:* `OpenTightBindingChain` Layers 1–2; `TightBindingCoherenceConstant` §1.1; `QuantumFoundations` §4.2 (the general Robertson inequality); Mathlib `Matrix.map`, `Complex.I`."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `one_le_bitsAvailable_four_iff` (docstring changed) | `d = 4` in `one_le_bitsAvailable_iff`; A = bitArea, A < bitArea | closed on a copy by `exact one_le_bitsAvailable_iff hG hhb hc le_rfl A`; floor(1) = 1, floor(<1) = 0 | true; a sanity check, now marked | none |
| 5.2 Robertson ratio and `[X, J] = −i a² H` (source and needs lines changed) | d = 2…6, t = 0.7, a = 1.3 | ratio 1.0000000, 1.0000000, 1.0170290, 1.0370370, 1.0562226 = `coherenceConstantSq d`; commutator entry error ≤ 1.2·10⁻¹⁵ | true | none |
| 5.2 added sentence on eq. (3.11) | eq. (2.13) with `∂²_p E = −a² E` | (2.13) gives Δx Δv ≥ (a²/2) abs⟨E⟩; arXiv v1 prints (3.11) with ≤ | the README's sentence is true | none |
| 5.4 `diracVariance_alongX_modeOne`, and the `y`, `z` cases (bullet changed) | product unit state `v⊗v⊗v`, operator on one factor | Var of `A⊗1⊗1`, `1⊗A⊗1`, `1⊗1⊗A` each equals Var of `A` in `v`; N = 4: 1.0170290 on each axis | true; the permutation remark is correct | none |

The rows for the untouched statements stand as in the previous review, of `91cad64`.

Citations of other roadmaps in the changed sections, resolved at the heads of the suppliers' open pull requests (`QuantumFoundations` on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | TightBindingCoherenceConstant §2.2 | yes | yes | `massConstantSq_pos` for `4 ≤ d` |
| 1.2 | HorizonThermodynamicsAndUnruh Layer 3 | yes | yes | `bitArea`, `planckLengthSq` in its Conventions, used in Layer 3 |
| 5.2 | OpenTightBindingChain Layers 1–2 | yes | yes | chain operators, standing waves, `maxCurrent`; §1.3 for the Check |
| 5.2 | TightBindingCoherenceConstant §1.1 | yes | yes | `coherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3` for `2 ≤ d` |
| 5.2 | QuantumFoundations §4.2 | yes, on main | yes | commutator form `Δ_ψA·Δ_ψB ≥ ½ abs⟪ψ,[A,B]ψ⟫` on `D(AB) ∩ D(BA)`; all of `ℂ^d` here |

- Source locators checked against the text: 3 equations of the 2009 article in arXiv v1 (AlHashimiWiese2009 lines 211, 435, 438–439); the journal reference and DOI of the new References entry against the arXiv record (Annals of Physics 324 (2009) 2599–2621; 10.1016/j.aop.2009.09.001; one version only, so "numbering of arXiv v1" is the only numbering).
- Library at the pins: `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` present at the pinned Tau Ceti `f98bd9c`.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no error, no other warning. No `set_option`, no `lemma`, no sorry'd data. The diff changes one docstring and no signature, so no `#check` comparison changed.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Outside the folder: the three-dot diff against main shows no file outside `TauCetiRoadmap/TightBindingAlphaModel/`; the files that moved since the previous head are main's, brought in by the merge.
- Title and description read against the head: the layer bullets and "changes only `TightBindingAlphaModel`" agree with it; one omission (C01).
- No layer was added, removed or reordered; the overlap facts are unchanged (no other open pull request changes this roadmap, drops an id it cites, or adds one it adds).

Overlap check: read OpenTightBindingChain, TightBindingCoherenceConstant, HorizonThermodynamicsAndUnruh, StaggeredMassBipartiteLattices, LatticeTransferMatrixZ2Gauge (no roadmap on main is close); the chain operators, the constant, the gaps, the staggered Hamiltonian, the string tension and the horizon definitions are owned by those five and cited here; the Dirac form and the velocity band are owned here. The change moves no object between owners.

Source independence: changed passages only: 2 passages (the sentence added to the source line of 5.2, the new References entry) compared with 1 source, the 2009 article in arXiv v1; none shared beyond the article's title; largest share physlib, as in the previous review; the arrangement was not compared again, since the diff adds, removes and reorders no layer.

Research link: 5.2 is the finite-chain form of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), eqs. (2.13) and (3.11), read in the article. For Layers 1–4 none found: the README says the framework is proposed by this roadmap, and its other sources are the author's own formalisations.

## Not verifiable

- The published version of the 2009 article (Annals of Physics) was not read; the equation numbers and the `≤` of eq. (3.11) were checked in arXiv:0907.5178v1, the version the References name.
- The licence the References give for physlib and for `Proper-Time-General-Relativity` (Apache 2.0) was not read again at this head; it agrees with the file headers the previous review read.
- The de Sitter horizon area `12π/Λ` was checked by computation (radius `√(3/Λ)`), not against a text; the README cites none.

## Source issues

- **Misprint** in AlHashimiWiese2009 at eq. (3.11), §3.2 (arXiv:0907.5178v1): the source says the lattice position–velocity product is at most `(a²/2)|⟨E⟩|`; it should be at least that, as eq. (2.13) with `∂²_p E = −a² E` gives; affects nothing.
- **Misprint** in AlHashimiWiese2009 at the sentence after eq. (2.13), §2 (arXiv:0907.5178v1): the source says the general uncertainty product of two observables is at most half the modulus of the mean commutator; it should be at least that; affects nothing.

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; 4.3) says Layers 1–4 are definitions and a combination "proposed by this roadmap"; I found no refereed statement of them. Only 5.2 cites a published article.
- **Scope.** The headline 4.3 is a conjunction of ten facts: five are supplier theorems, one restates its own hypothesis (the README says so); all five open suppliers are pull requests by the same author.
- **Licence.** Layer 5's `minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand` follow physlib `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` and `Width.lean` (Apache 2.0, copyright Eduardo Nava-Hernandez) in name and statement; the References now name the files.
- **Licence.** `effMass`, `gravitationalCoupling`, `gravitationalCoupling_pos` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (header: Apache 2.0, unpublished); one docstring is nearly the same.
