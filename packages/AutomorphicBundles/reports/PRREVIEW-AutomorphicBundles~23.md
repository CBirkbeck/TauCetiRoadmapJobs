# Review of AutomorphicBundles (pull request #6376 at 503f28b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `b7dda71`. I recomputed the added §0.11 (change of structure group and exactness of associated coefficients, the end of Layer 0): the isomorphism `c_f` and its inverse on representatives, the three API statements, the three Checks, each supplier citation, the numbering and placement, and the duplication by object. No finding, so the folder is accepted. Two small corrections remain in the Checks of §0.11 (a wrong lemma pointer, and a witness that needs a base where 2 is a unit and 4 ≠ 1), with three format notes, two of them on untouched text; none blocks, and nothing is left for the human reviewers.

## C01 — The degenerate Check of 0.11 cites `contractedProduct_trivial` for `P ≅ P ×^G G`, which that lemma does not state

In the first Check of 0.11 (lines 581–583) the identification of `P` with `P ×^G G` through `ι` is credited to SchemeAndStackFoundations §1.16, `contractedProduct_trivial`. §1.16 states that lemma as `G ×^G X ≅ X`: the trivial torsor in the first slot and an arbitrary `G`-space in the second. The Check needs an arbitrary torsor `P` in the first slot and `G` acting on itself in the second, so a reader who follows the pointer finds a statement that covers only `P = G`. The fact is true for another reason: `ι : P → P ×^G G` is an equivariant map of right `G`-torsors, hence an isomorphism. Cite SchemeAndStackFoundations §1.15 (*Torsor.hom_isIso*) instead.

## C02 — The non-example Check of 0.11 uses the point 2 of `𝔾_m` without naming a base on which it is a unit with square different from 1

The third Check of 0.11 (lines 588–590) compares the representatives `(t, g′)` and `(t·2, g′/2)` and obtains `[t, g′⁻¹v]` and `[t, 4g′⁻¹v]`. Layer 0 works over an arbitrary scheme `S₀`. In characteristic 2 the element 2 is not a point of `𝔾_m`, so the second representative does not exist; in characteristic 3, `4 = 1` and the two values coincide, so nothing is shown. The claim itself (the formula is not well defined) holds over every nonzero base, for instance with the coordinate `x` of `𝔾_m` in place of 2, since `x² ≠ 1`. Either write "over `ℚ`" after "the trivial torsor", or replace 2 by a unit `λ` with `λ² ≠ 1`, which gives `[t, λ²g′⁻¹v]`.

## N01 — The supplier-contract row for SchemeAndStackFoundations does not name §1.1a, which 0.11 uses

The `*Needs:*` line of 0.11 cites SchemeAndStackFoundations §§1.1, 1.1a and 1.16; the row of that roadmap in `## Exact supplier contracts` (line 6038) lists §§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9. A sentence at the end of that row naming §1.1a (effective descent of affine morphisms, used by 0.11) would complete it.

## N02 — Untouched text: the page range of the Diamond locator in 12.20 runs one page long

In 12.20, line 5201 gives "pp.27–29" for Proposition 6.5.1, equation (6.1) and Remark 6.5.2 of [Diamond22]. The proposition is on p.27 and the remark ends on p.28; p.29 opens §6.6, which 12.20 does not use. The range is pp.27–28.

## N03 — Untouched text: AlgebraicModularFormsAndSerreWeights is cited in two forms

The `*Needs:*` lines at lines 1764, 3908, 4947–4948 and 5209 say "Layer 1" and "Layer 2" of that roadmap; lines 3637, 4389, 4934, 5763, 5912, 6045 and 6073 say "R15.1" and "R15.2". One form throughout would serve the reader better.

## What was checked

The automatic checks all passed on this head. My run of the dependency check printed `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` is unchanged from `main` and elaborates with one warning, `sorry` at line 79. Against the merge base the folder change is 52 inserted lines in `README.md` and no deletion: all 13 layers keep their ids and titles, 0.1–0.10 are untouched, and 0.11 stands after the last Check of 0.10 and before `### Examples`, as a `###` heading like 0.10. It is the next free id of Layer 0: the only other `§0.11` in the README (lines 4510 and 6080) follows the name ShimuraCompactifications. The section carries a `*Needs:*` line, no record line, no source of its own, and no gap. The change adds no line to the roadmap's lists.

The previous review read this same head and raised no finding. Its two small corrections lie in the added text and are not repaired, the head being unchanged: they are C01 and C02 above, which I recomputed. Its two format notes on untouched text are N02 and N03 above, rechecked against the text.

The description's sentence on this folder ("new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes") and its validation line ("adds §0.11") agree with the head: one section, at the end of Layer 0, in `README.md` only, cited from 7.1, 7.2 and 8.1 of HigherTeichmullerTheoryDictionary. Outside this folder the pull request changes only its own new folder HigherTeichmullerTheoryDictionary.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §1.1 | yes (main) | yes | `qcoh_fpqc_descent`: fpqc descent data for quasi-coherent modules are effective and morphisms descend; `π` flat and surjective makes pullback exact and faithful, so exactness and equality descend |
| 0.11 | SchemeAndStackFoundations §1.1a | yes (main) | yes | "Affine morphisms": a datum on a scheme affine over `S′` is effective along a surjective flat quasi-compact `p`, with affine model; `π` is affine, flat, surjective |
| 0.11 | SchemeAndStackFoundations §1.16 | yes (main) | yes | `pushforwardTorsor φ P := P ×^G H` along a homomorphism |
| 0.11, first Check | SchemeAndStackFoundations §1.16 `contractedProduct_trivial` | yes (main) | no | states `G ×^G X ≅ X`, not `P ×^G G ≅ P`: C01 |
| 0.11 | 0.4 (`associatedCoefficient`, `_pullback`, `_map`, `_baseChange`) | yes (this README) | yes | API bullets of 0.4, same standing hypotheses (flat affine `G`, fpqc torsor, finite locally free `V`) |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.11 `c_f` well defined | `(tg, ρ′(f(g))⁻¹v)` against `(t, v)` | `[[tg,1], ρ′(f(g))⁻¹v] = [[t,1]·f(g), ρ′(f(g))⁻¹v] = [[t,1], v]` | holds |
| 0.11 inverse | `(t,g′) ∼ (tg, f(g)⁻¹g′)`; `([t,g′]h′, ρ′(h′)⁻¹v)` | `[tg, ρ′(f(g)⁻¹g′)v] = [t, ρ′(g′)v]`; `[t, ρ′(g′h′)ρ′(h′)⁻¹v] = [t, ρ′(g′)v]`; composites identity | well defined, inverse |
| 0.11 `ι(tg) = ι(t)·f(g)` | relation of `P ×^G G′` | `[tg,1] = [t, f(g)] = [t,1]·f(g)` | holds |
| 0.11 `c_f`, `f` not injective | squaring on `𝔾_m`, frame torsor of `𝓛`, weight one | source `𝓛^⊗2` (weight two); `P′` frame torsor of `𝓛^⊗2`, target `𝓛^⊗2` | holds |
| 0.11 `c_f`, `f` trivial | `f ≡ 1` | `P′` has section `[t,1]` (independent of `t`), trivial; both sides `O_S ⊗ V′` | holds |
| 0.11 exactness | `𝔾_a` on `k²` unipotent, torsor class `c ∈ H¹(S,O)` | `0 → O → E_c → O → 0` exact, non-split for `c ≠ 0` | holds; splitting not claimed |
| 0.11 exactness, locally free hypothesis | `G = 1`, `0 → ℤ →(2) ℤ → ℤ/2 → 0`, `S = Spec 𝔽₂` | pullback `𝔽₂ →(0) 𝔽₂`, not injective | hypothesis needed and present |
| 0.11 subbundle clause | cokernel of a comodule map | quotient comodule exists for any `H`; cokernel locally free assumed | follows from exactness |
| 0.11 second Check | `GL_n` frame torsor, `χ = det` | `(ηg, det(g)⁻¹c) ↦ det(g)⁻¹c·det(g)·η(e₁)∧⋯∧η(e_n)`, equal to image of `(η,c)` | holds |
| 0.11 first Check | `f = id`, `P` arbitrary | `ι` equivariant map of torsors, an isomorphism; cited lemma covers `P = G` only | true; pointer wrong: C01 |
| 0.11 third Check | bases `ℚ`, `𝔽₃`, `𝔽₂` | `ℚ`: `1 ≠ 4`; `𝔽₃`: `4 = 1`, values equal; `𝔽₂`: `2 ∉ 𝔾_m`; `λ = x`: `x² ≠ 1` everywhere | claim true; witness needs a base: C02 |
| 12.20 Diamond locator (untouched) | Proposition 6.5.1, Remark 6.5.2, start of §6.6 | p.27, p.28, p.29 (Diamond22 lines 1286, 1366, 1375) | range pp.27–28: N02 |

- Source locators checked against the text: 0.11 cites none; Diamond22 Proposition 6.5.1, Remark 6.5.2 and §6.6 for N02 (Diamond22 lines 1286, 1366, 1375). The fifteen seeded targets (0.2, 0.3, 0.7, 1.10, 3.1, 3.6, 5.3, 5.5, 5.6, 5.9, 11.9, 11.15, 12.8, 12.11, 12.17) lie in untouched text the change does not affect.
- Library declarations opened at the pins: Tau Ceti `TauCeti.GroupScheme.pushforwardTorsor` (`TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean`) and `Torsor.mapIdIso` (`TauCeti/CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`); neither file states `c_f` or exactness of associated modules.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16 on `main`; the citations of §0.11 in HigherTeichmullerTheoryDictionary 7.1, 7.2, 8.1, its Layer 7 and 8 Dependencies and its supplier list.
- Duplication by object (roadmaps on `main` and open heads searched for change or extension of structure group and exact associated bundles): RelativeFarguesFontaine §§7.0 and 7.4 treat change of structure group over `O_E` or `E` inside the torsor–tensor dictionary; VStackSheavesAndLisseCategories, HeckeStacksAndLocalShtukas HS0.6 and GeometricSatakeAndFusion treat it for `Bun_G` and Grassmannians. None states `c_f` or the exactness for quasi-coherent associated modules over a general base.
- Automatic checks: all passed; dependency check 0 problems; elaboration of `Suggested.lean`: one `sorry` warning (line 79). The file is unchanged, the three elaborated signatures keep every binder (`CharZero`, reductivity, `FiniteDimensional`, the comodule, faithfulness), and the one-tactic probe was not repeated.
- Downstream use: HigherTeichmullerTheoryDictionary 8.1's subbundle of a reduction, 4 clauses: `E_σ` a `P(λ)`-torsor → SchemeAndStackFoundations §1.15; `E_σ ×^{P(λ)} H ≅ E` → SchemeAndStackFoundations §1.16 `pushforwardTorsor`; `E_σ ×^{P(λ)} V ≅ E ×^H V` → 0.11 `c_f`; `E_σ ×^{P(λ)} V(λ) ⊆ E_σ ×^{P(λ)} V` a subbundle → 0.11 exactness (over a field the cokernel is free).

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties (main), and RelativeFarguesFontaine; nothing shared: associated quasi-coherent modules and their change of group are AutomorphicBundles §§0.4 and 0.11, contracted products and `pushforwardTorsor` are SchemeAndStackFoundations §1.16. The two other open pull requests that change this folder merge cleanly with this one and add no id to Layer 0.

Source independence: changed passages only; 0.11 cites no source; its statement, route and three Checks (3 passages) were compared with Milne90 III Lemma 3.1 and Proposition 3.5, p.58 (1 source) and with SchemeAndStackFoundations §§1.15–1.16: nothing shared beyond the formulas. Largest share of the locators: Milne90. Arrangement not compared: no layer added, removed or reordered.

Research link: 0.11 extends the associated-bundle functor behind Milne's automorphic vector bundles (Milne 1990, III), which the README uses for Mumford's proportionality (1977) and Diamond's Hilbert Hecke formulas (2022); HigherTeichmullerTheoryDictionary uses it for degrees and stability of twisted pairs. Rests on the README's summary and references, and on Milne90 and Diamond22 as read.

## Not verifiable

- The fifteen targets of the seeded sample are untouched and unaffected by the change; they were not read at their locators in this review of the change.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, when the checks are run on this folder alone, flags the three files of HigherTeichmullerTheoryDictionary; that is the new roadmap folder this pull request adds as its own, not a change to another roadmap.

## Source issues

- none

## For the human reviewers

- none
