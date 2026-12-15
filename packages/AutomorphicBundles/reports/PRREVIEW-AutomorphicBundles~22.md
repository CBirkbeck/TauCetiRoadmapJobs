# Review of AutomorphicBundles (pull request #6376 at 503f28b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `b7dda71`. I checked the added §0.11 (change of structure group and exactness of associated coefficients, the end of Layer 0) by computation: its isomorphism and inverse, its three API statements and its Checks, with its supplier citations, numbering and duplication. There is no finding, so the folder is accepted; two small corrections are needed in §0.11's Checks, one that cites the wrong SchemeAndStackFoundations lemma and one that needs a base on which 6 is invertible. Two format notes on untouched text are carried over from the previous review, none blocking, and nothing is left for the human reviewers.

## C01 — The degenerate Check of 0.11 cites `contractedProduct_trivial` for `P ≅ P ×^G G`, which that lemma does not state

In the first Check of 0.11 (lines 581–583), the identification of `P` with `P ×^G G` through `ι` is credited to SchemeAndStackFoundations §1.16, `contractedProduct_trivial`. That lemma is `G ×^G X ≅ X`: the trivial torsor contracted with an arbitrary `G`-space. The Check needs the other slot, an arbitrary torsor `P` contracted with `G` acting on itself. The two statements agree only when `P = G`, so a reader who follows the pointer finds a statement that does not apply. The fact itself is true. `ι` is a `G`-equivariant map of right `G`-torsors, hence an isomorphism. Cite SchemeAndStackFoundations §1.15 (*Torsor.hom_isIso*: an equivariant map of torsors is an isomorphism) instead. On the sheaf side, the same fact is Tau Ceti's `CategoryTheory.Sheaf.Torsor.isIso_toMap`, or `Torsor.mapIdIso`.

## C02 — The non-example Check of 0.11 needs a base on which 6 is invertible, and it names none

The third Check of 0.11 (lines 588–590) compares the representatives `(t, g′)` and `(t·2, g′/2)` and gets `[t, g′⁻¹v]` and `[t, 4g′⁻¹v]`. Layer 0 works over an arbitrary scheme `S₀`, and on two kinds of base the witness fails:
- in characteristic 2, `2` is not a point of `𝔾_m`, so `(t·2, g′/2)` does not exist;
- in characteristic 3, `4 = 1`, so the two values are equal and nothing is shown.

The conclusion is still true over every base: the formula is not well defined. Only the witness is incomplete. Writing "over `ℚ`" after "the trivial torsor" would make it a valid witness. So would replacing `2` by a unit `λ` with `λ² ≠ 1`, which gives `[t, λ²g′⁻¹v]`.

## N01 — Untouched text: the page range of the Diamond locator in 12.20 runs one page long

In 12.20, line 5201 gives "pp.27–29". Proposition 6.5.1 and equation (6.1) are on p.27, and Remark 6.5.2 ends on p.28; p.29 opens §6.6, which 12.20 does not use. The range is pp.27–28.

## N02 — Untouched text: AlgebraicModularFormsAndSerreWeights is cited in two forms

The `*Needs:*` lines of 5.7, 11.10, 12.14 and 12.20 say "Layer 1" and "Layer 2" of that roadmap. Eleven other lines, among them the prose of 11.10 and 12.14, the scope paragraphs and the supplier table, say "R15.1" and "R15.2". Both forms resolve, but using one throughout would serve the reader better.

## What was checked

All automatic checks passed on this head. My own run of the dependency check printed `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` is unchanged from `main` and elaborates with one warning, `sorry` at line 79. Against the merge base the folder change is 52 inserted lines in `README.md` and no deletions. All 13 layers keep their ids and titles, and 0.1–0.10 are untouched. 0.11 is the next free id of Layer 0: the only earlier `§0.11` mentions, at lines 4510 and 6080, follow the name ShimuraCompactifications. The pull request changes no file outside this folder and its own new folder HigherTeichmullerTheoryDictionary.

The previous review was of another pull request that changes this folder. It raised no finding. Its N01 concerns §5.3a, which belongs to that other pull request and is not in this head. Its N02 and N03 stand in untouched text and are carried above as N02 and N01. Its deferred items concerned that pull request's description.

The description's one sentence on this folder says it gains new sections at the end of a layer, cited from the new roadmap, with nothing else changing. That matches the head: one section, at the end of Layer 0, in `README.md` only, cited from 7.1, 7.2 and 8.1 of HigherTeichmullerTheoryDictionary.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §1.1 | yes (main) | yes | `qcoh_fpqc_descent`: descent data effective, morphisms descend. With `π` flat, the pullback is exact and faithful, so exactness descends. Locally: Mathlib `Module.FaithfullyFlat.lTensor_exact_iff_exact` |
| 0.11 | SchemeAndStackFoundations §1.1a | yes (main) | yes | the "Affine morphisms" bullet: affine `X → S′` descends along a surjective, flat, quasi-compact `p`. `π` is affine, so the hypotheses hold |
| 0.11 | SchemeAndStackFoundations §1.16 | yes (main) | yes | `pushforwardTorsor φ P := P ×^G H` |
| 0.11, first Check | SchemeAndStackFoundations §1.16 `contractedProduct_trivial` | yes (main) | no | states `G ×^G X ≅ X`, not `P ×^G G ≅ P`: C01 |
| 0.11 | 0.4 `associatedCoefficient_pullback`, `_map`, `_baseChange` | yes | yes | API bullets of 0.4 |

Downstream (data, reviewed with that roadmap): HigherTeichmullerTheoryDictionary uses 0.11 in three places, and each use is covered by 0.11 as stated:
- 7.1: functoriality of pairs, `E ×^H V′ ≅ (E ×^H H′) ×^{H′} V′`;
- 7.2: `E_σ ×^P k_χ` as the line bundle of `pushforwardTorsor χ E_σ`;
- 8.1: the subbundle `E_σ ×^{P(λ)} V(λ) ⊆ E ×^H V`. Over a field `V/V(λ)` is free, so 0.11's exactness applies.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.11 `c_f` and its inverse | general representatives | inverse on `([t,g′h′], ρ′(h′)⁻¹v)` and on `(tg, f(g)⁻¹g′)`: both give `[t, ρ′(g′)v]`; composite gives `[t,v]` | well defined, mutually inverse |
| 0.11 `ι(tg) = ι(t)·f(g)` | relation `(t,g′) ∼ (tg, f(g)⁻¹g′)` | `[tg,1] = [t,f(g)] = [t,1]·f(g)` | holds |
| 0.11 `c_f`, non-injective `f` | `f` squaring on `𝔾_m`, `P` frame torsor of `𝓛`, `V′` weight one | source: weight two, `𝓛^⊗2`; `P′` frame torsor of `𝓛^⊗2`, target `𝓛^⊗2` | holds; injectivity not needed |
| 0.11 `c_f`, trivial `f` | `f ≡ 1` | `P′ = S × G′` trivial; both sides `O_S ⊗ V′` | holds |
| 0.11 exactness, non-split | `𝔾_a` unipotent on `k²`, torsor of class `c ∈ H¹(S,O)` | `0 → O → E_c → O → 0`, exact, non-split for `c ≠ 0` | holds |
| 0.11 exactness, the locally free hypothesis | `G = 1`, `0 → ℤ →(2) ℤ → ℤ/2 → 0`, `S = Spec 𝔽₂` | after pullback, `𝔽₂ →(0) 𝔽₂` is not injective | hypothesis needed; 0.11 has it |
| 0.11 naturality and base change | `u` = scalar 2 on weight one; `S′ → S` | both sides multiply by 2 on `O_P ⊗ V′`; `P′_{S′} = P_{S′} ×^G G′` | holds |
| 0.11 first Check | `f = id`, `P` frame torsor of `O(1)` on `ℙ¹` | `ι` is an iso, by equivariance; `contractedProduct_trivial` covers only `P = G` | true; citation wrong: C01 |
| 0.11 second Check | `GL_n` frame torsor, `χ = det` | `(ηg, det(g)⁻¹c) ↦ det(g)⁻¹c·det(g)·∧η(e_i)`, the same; equals 0.4's line-frame map after `c_χ` | holds |
| 0.11 third Check | bases `ℚ`, `𝔽₃`, `𝔽₂` | `ℚ`: `g′⁻¹v ≠ 4g′⁻¹v`; `𝔽₃`: equal (`4 = 1`); `𝔽₂`: `2 ∉ 𝔾_m` | needs a base: C02 |
| 12.20 Diamond locator (sample; untouched) | Diamond22 Proposition 6.5.1 (1)–(2), (6.1), Remark 6.5.2 | formula matches, `v ∤ np`, second term dropped for `U₁(n)`, `v ∣ n`; pp.27–28 | holds; range N01 |

- Source locators checked against the text: Diamond22, Proposition 6.5.1, equation (6.1), Remark 6.5.2, and the opening of §6.6 (Diamond22 lines 1249, 1286–1295, 1366–1375). Milne90 III Lemma 3.1 to Proposition 3.5, p.58 (Milne90 lines 2833–2872), read for the wording comparison. 0.11 itself cites no source.
- Library declarations opened at the pins:
  - Tau Ceti, `TauCeti/CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`: `Torsor.map` at line 602, `toMap` at 606, `isIso_toMap` at 618, `mapIdIso` at 797;
  - Tau Ceti, `TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean`: `pushforwardTorsor` and its representability;
  - Mathlib: `Module.FaithfullyFlat.lTensor_exact_iff_exact` (`Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean:374`) and `Module.projective_lifting_property` (`Mathlib/Algebra/Module/Projective.lean:86`).
  None of them states `c_f` or the exactness for associated modules.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.1, 1.1a, 1.15 and 1.16 on `main`, and five citations of §0.11 in HigherTeichmullerTheoryDictionary (7.1, 7.2, 8.1, Layer 8 Dependencies, supplier list).
- Duplication searched, by object:
  - TannakianCategories §1.3 states exactness and change-of-group compatibility only as part of the torsor/exact-tensor-functor equivalence, over an affine base with a Noetherian `R₀` that has the resolution property. That is a special case of 0.11.
  - RelativeFarguesFontaine §7.0 names "change of structure group" as API over `O_E`, without a statement.
  - QuasicoherentSheavesOnPrestacks 7.4, at its open head, has a change of group for classifying stacks, a different object.
  - PerfectoidShimuraVarieties §6.7 and HodgeTateAndCanonicalSubgroups §7.34 apply contracted products in adic settings only.
- Automatic checks: all passed on this head; a gate run on this folder alone flags only the outside-folder check, set aside below. Dependency check: 0 problems.
- Elaboration: `Suggested.lean` gives one warning, `sorry` at line 79. `#check @` of the three declarations shows every binder present (`CharZero`, reductivity, `FiniteDimensional`, the comodule, faithfulness). The file is unchanged, so the one-tactic probe was not repeated.
- Downstream use: HigherTeichmullerTheoryDictionary 8.1's test-pair subbundle, 4 clauses:
  - `E_σ`, a `P(λ)`-torsor → SchemeAndStackFoundations §1.15;
  - `σ : E_σ ×^{P(λ)} H ≅ E` → SchemeAndStackFoundations §1.16 `pushforwardTorsor`;
  - `E_σ ×^{P(λ)} V ≅ E ×^H V` → 0.11 `c_f` for `P(λ) → H`;
  - `E_σ ×^{P(λ)} V(λ) ⊆ E_σ ×^{P(λ)} V` is a subbundle → 0.11 exactness.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups and PerfectoidShimuraVarieties (main), and also TannakianCategories, RelativeFarguesFontaine and QuasicoherentSheavesOnPrestacks. Nothing is shared: associated quasi-coherent modules and their change of group stay with AutomorphicBundles §§0.4 and 0.11, and contracted products and `pushforwardTorsor` stay with SchemeAndStackFoundations §1.16. Of the two other open pull requests that change this folder, both merge cleanly with this one, and neither adds an id to Layer 0.

Source independence: changed passages only. 0.11 cites no source. Its prose and Checks were compared with Milne90 III, pp.57–58 (Lemma 3.1 to Proposition 3.5), with SchemeAndStackFoundations §1.16 and with the docstrings of Tau Ceti's contracted-product modules: 3 passages with 1 source and 2 library or roadmap texts, nothing shared beyond the formulas. Largest share of the locators: Milne90, 39 of 205 bracketed citations. Arrangement not compared, since no layer is added, removed or reordered.

Research link: 0.11 supports the associated-bundle constructions behind Milne's automorphic vector bundles (Milne 1990, III), used for Mumford's proportionality (1977), Diamond's Hilbert q-expansion (2022) and the Hodge–Tate decompositions of Boxer–Calegari–Gee–Pilloni (2025). HigherTeichmullerTheoryDictionary uses it for degrees and stability of Higgs pairs. Rests on the README's summary and References, and on Milne90 and Diamond22 as read.

## Not verifiable

- Fourteen targets of the seeded sample (0.5, 3.5, 3.9, 5.3, 6.1, 6.3, 7.5, 7.6, 10.8, 11.4, 11.9, 11.13, 11.15, 12.17) are untouched and unaffected by the change, so they were not read at their locators in this review of the change. Of the fifteenth, 12.20, the Diamond22 locator was read.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (it keeps a review of one roadmap from passing edits to other roadmaps unread) flags the three files of HigherTeichmullerTheoryDictionary when the checks are run on this folder alone. That is the new roadmap folder this pull request adds as its own, and it is not a change to another roadmap.

## Source issues

- none

## For the human reviewers

- none
