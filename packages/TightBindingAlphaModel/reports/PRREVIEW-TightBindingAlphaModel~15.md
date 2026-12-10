# Review of TightBindingAlphaModel (pull request #4632 at 258a051)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review, and this round read the pull request's title and description against the head: every layer bullet, the list of suppliers with their sections, and "changes only `TightBindingAlphaModel`" agree with it, and the one omission the previous review raised (`QuantumFoundations` §4.2) is now in the description. There are no small corrections and no format notes; scope and the reuse of the author's public formalisations remain for the human reviewers.

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — repaired: the description's supplier line now ends "and `QuantumFoundations` (on main; §4.2, the general Robertson inequality, cited in 5.2)", matching the `*Needs:*` line of 5.2.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 `CM_mem_Ico`, as the description quotes it (`(94 − 42√5)/5 ≤ CM d < π²/3 − 3`, `d ≥ 4`) | d = 2, 3, 4, 5, 6, 10, 100, 10⁴, 10⁶; all d in 4…4999 | floor 0.0170290, ceiling 0.2898681; CM = 0, 0, 0.0170290, 0.0370370, 0.0562226, 0.1147271, 0.2651420, 0.2896103, 0.2898656; min over 4…4999 is the floor | true; Lean has `4 ≤ d` and the same two bounds | none |
| 3.3, as the description quotes it (`α_G = G m*² / maxCurrent = (m*/m_P)²`, soft coupling in (0, 1)) | G = 0.37, t = 0.7, a = 1.3, N = 2 | α_G = 0.0726325 on both sides (with m_P² = c/G, ħ = 1); `softCoupling` = 0.9322858 | true | none |
| 4.3 common scale, as the description quotes it (`2π a² = 8π ℓ² log 2` restates `a² = 4 ℓ² log 2`) | ℓ = 0.9 | both sides 14.1107579; `2π a² / log 2` = 20.3575204 = `8π ℓ²` | true; the description's "the scale is assumed" is what 4.3 says | none |
| 4.3 conjunct count in the description | the ten items it lists against the ten bullets of 4.3 | 10 against 10, same order | agrees | none |

The rows for the untouched statements stand as in the previous review, of `258a051`.

Citations of other roadmaps named in the description, resolved at the heads of the suppliers' open pull requests (`QuantumFoundations` on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| description, Layer 1 bullet; 1.1 | TightBindingCoherenceConstant §2.2 | yes | yes | "2.2 The mass constant" with `massConstantSq_two`, `_three`, `_pos` |
| description, Layer 4 bullet; 4.2 | TightBindingCoherenceConstant §2.3 | yes | yes | "2.3 The unified lattice gap" |
| description, suppliers; 4.1, 5.x | TightBindingCoherenceConstant §§1.1–1.2, §2.1 | yes | yes | saturation, monotonicity and bounds, path gap |
| description, suppliers | OpenTightBindingChain Layers 1–3 | yes | yes | README uses Conventions, Layers 1–2, §1.3, §2.3, §3.1 |
| description, suppliers; 4.3 | StaggeredMassBipartiteLattices §1.2 | yes | yes | "1.2 The gap bound" |
| description, suppliers; 4.2 | LatticeTransferMatrixZ2Gauge §2.1, §2.3 | yes | yes | `stringTension_pos`; transfer-matrix eigenvalues |
| description, suppliers | HorizonThermodynamicsAndUnruh Conventions, 1.3, 3.1, 3.3, Layer 4 | yes | yes | Unruh temperature, one-bit entropy, bit energy, Clausius and `8π` coupling (4.3) |
| description, suppliers; 5.2 | QuantumFoundations §4.2 | yes, on main | yes | "4.2 Variance and uncertainty relations" |

- Title and description read against the head: the title equals the README's heading; five layer bullets, the "Roadmaps touched" paragraph and the supplier line checked sentence by sentence; nothing contradicted, no change of the pull request left unstated (it adds a new roadmap; no section or declaration is removed).
- Pull-request numbers in the description against the open pull requests: 4384, 5258, 5259, 5260, 5261 each carry the roadmap the description names; the roadmap of 4861 is no longer among the open ones, as the description says.
- Cross-roadmap citations resolved: 8 rows above, 26 section headings opened at five open heads and one on main; none missing.
- Lean statements opened for the rows: `CM_mem_Ico`, `maxCurrent`, `effMass`, `gravitationalCoupling`, `bitsAvailable`, `latticeTotalGap`, `darkRingTransfer` in `TauCetiRoadmap/TightBindingAlphaModel/Suggested.lean`; each agrees with the README and with the description.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no error, no other warning. No `set_option`, no `lemma`. No signature changed, so no `#check` comparison changed.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Outside the folder: the three-dot diff against main shows no file outside `TauCetiRoadmap/TightBindingAlphaModel/`.
- Overlap facts: no other open pull request changes this roadmap, drops an id it cites, or adds one it adds; no roadmap on main is close.

Overlap check: read OpenTightBindingChain, TightBindingCoherenceConstant, HorizonThermodynamicsAndUnruh, StaggeredMassBipartiteLattices, LatticeTransferMatrixZ2Gauge (no roadmap on main is close); the chain operators, the constant, the gaps, the staggered Hamiltonian, the string tension and the horizon definitions are owned by those five and cited here; the Dirac form and the velocity band are owned here. Nothing moved between owners.

Source independence: changed passages only: 0 passages, since the folder did not change; largest share physlib, as in the previous review; the arrangement was not compared again, since no layer was added, removed or reordered.

Research link: 5.2 is the finite-chain form of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), eqs. (2.13) and (3.11), read in the article. For Layers 1–4 none found: the README says the framework is proposed by this roadmap, and its other sources are the author's own formalisations.

## Not verifiable

- The description's sentence that Layer 5 holds four nodes of the earlier supplier roadmap (its 3.1, 3.4, 3.5 and 8.3): that roadmap's pull request is no longer open, so its numbering could not be read. The head does not contradict it (Layer 5 has four sections).
- The published version of the 2009 article (Annals of Physics) was not read; the previous review checked the equations in arXiv:0907.5178v1, the version the References name.
- The de Sitter horizon area `12π/Λ` was checked by computation, not against a text; the README cites none.

## Source issues

- **Misprint** in AlHashimiWiese2009 at eq. (3.11), §3.2 (arXiv:0907.5178v1): the source says the lattice position–velocity product is at most `(a²/2)|⟨E⟩|`; it should be at least that, as eq. (2.13) with `∂²_p E = −a² E` gives; affects nothing.
- **Misprint** in AlHashimiWiese2009 at the sentence after eq. (2.13), §2 (arXiv:0907.5178v1): the source says the general uncertainty product of two observables is at most half the modulus of the mean commutator; it should be at least that; affects nothing.

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; 4.3) says Layers 1–4 are definitions and a combination "proposed by this roadmap"; no refereed statement of them was found. Only 5.2 cites a published article.
- **Scope.** The headline 4.3 is a conjunction of ten facts: five are supplier theorems, one restates its own hypothesis (the README says so); all five open suppliers are pull requests by the same author.
- **Licence.** Layer 5's `minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand` follow physlib `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` and `Width.lean` (Apache 2.0, copyright Eduardo Nava-Hernandez) in name and statement; the References name the files.
- **Licence.** `effMass`, `gravitationalCoupling`, `gravitationalCoupling_pos` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (header: Apache 2.0, unpublished); one docstring is nearly the same.
