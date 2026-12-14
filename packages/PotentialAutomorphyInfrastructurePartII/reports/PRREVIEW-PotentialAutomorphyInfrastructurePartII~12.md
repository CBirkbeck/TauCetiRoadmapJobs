# Review of PotentialAutomorphyInfrastructurePartII (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `66d1f26`. The change re-points 33 citations of AutomorphicGaloisRepresentationsPartII from layer ids to section ids on 26 lines; I read each one beside the section it now names and beside the statement, route or Check that uses it, and checked the source locators of the four seeded sections the change touches (0.2, 0.3, 3.5, 10.3). Every cited id exists and no stated result loses its support, so there is no finding and the verdict is accepted. Five small corrections and one format note do not block: three on the changed text (the citation of §0.5 covers only CM fields, two route sentences credit to §§AG2.6.3 and AG2.6.10 what other sections state, and the description's sentence on single-section citations does not hold for six citations here) and three on untouched text. Nothing is left for a human to decide.

## C01 — §0.5 allows totally real fields, but its re-pointed *Needs:* citation covers only CM fields

§0.5 is stated for `F` CM or totally real, and its route takes a soluble `M/F`, "CM or totally real", and uses that `r|G_{M_w}` is crystalline where `π_M` is unramified. The *Needs:* line (line 162) now cites only §AG2.6.3 for this, and §AG2.6.3 opens "Let `F` be CM". The supplier states the totally real case separately, in §AG2.6.27 (crystalline at spherical coefficient-prime places for an essentially self-dual cuspidal `π` over a totally real field). The layer citation it replaces reached §AG2.6.27.

An implementer who takes `M` totally real finds no supplier for the crystalline step in the section's own list. Write `§§AG2.6.3, AG2.6.27` in that item, or have the route choose `M` imaginary CM.

## C02 — Two route sentences now credit to §§AG2.6.3 and AG2.6.10 facts that those sections do not state

In the route of §0.3 (line 121), "its totally odd polarization by `ε_l^{1−n}r_{l,ι}(χ)`, its Hodge–Tate weights and local–global compatibility" are attributed to §§AG2.6.3, AG2.6.10 and AG2.5. §AG2.6.3 gives de Rhamness, the Hodge–Tate multiset and crystallinity or semistability; §AG2.6.10 gives the Weil–Deligne comparison at `ℓ`. Neither states `r^c ≅ r^∨ ⊗ ε_l^{1−n}r_{l,ι}(χ)` or its sign: that is §AG2.3.13 (the polarization sign of the constructed system), restated with purity in §AG2.6.34. In the route of §3.6 (line 560), "local–global compatibility away from `l`" is likewise attributed to §AG2.6.3 and §AG2.6.10, both of which concern places above `ℓ`; the away-prime comparison is in AG2.5.

Nothing is left unsupported: the *Needs:* line of §0.3 still cites AG2.2–AG2.3 and AG2.6 as layers, and that of §3.6 cites AG2.5–AG2.6. Name §AG2.3.13 for the polarization in line 121, and AG2.5 for the places away from `l` in line 560.

## C03 — The description says citations of a single section now name it, but six in this README still cite the layer

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". It has no entry for this roadmap, and six citations here name one section's title and still cite its layer:

- line 117: "AG2.7, residual representation of `π`" (§AG2.7.2);
- line 121: "AG2.3 (arbitrary regular conjugate-self-dual existence, …)" (§AG2.3.1); lines 560, 562, 641 and 757 re-point the same phrase;
- lines 249 and 251: "AG2.7, finite `p`-adic realization" and "AG2.7 (finite realization)" (§AG2.7.1);
- lines 1829 and 2171: "AG2.6 (generic monodromy orbits and local genericity)" (§AG2.6.24), which lines 332, 375 and 1693 already cite by section.

A layer citation reaches every section of the layer, so nothing breaks. Either re-point these six, or add an entry for this roadmap to the description saying which citations stay layer citations.

## C04 — Untouched text: §§0.4 and 4.8 use the full comparison at `l` without its irreducibility premise or the section that proves it

§AG2.6.10 assumes `ExtremelyRegularIrreducibility n` for `n ≥ 2`, and §AG2.6.6 calls that proposition a hypothesis of these targets, "not a target of this roadmap". The route of §0.4 (line 146) uses §AG2.6.10 for arbitrary `π_v`, and the route of §4.8 uses local–global compatibility at `l` to read the inertial type at `v ∈ S_l`. Neither statement carries the premise, and neither *Needs:* line cites ModularityAndLanglandsExtensions §2.43 (BLGGT14, Theorem 5.5.2), which proves it. The premise is not avoidable there: for `n = 2` and `π_v` the generic constituent of `n-Ind(χ₁ ⊗ χ₂)` with `χ₁` ramified on `O_{F_v}^×`, `π_v` can be `ι`-ordinary by §0.2 but has no Iwahori-fixed vector, so the Iwahori comparison of §AG2.6.3 does not apply.

The re-pointing does not create this: the layer citation AG2.6 it replaces carried the same premise. Add ModularityAndLanglandsExtensions §2.43 to both *Needs:* lines and to the AutomorphicGaloisRepresentationsPartII contract; that roadmap does not cite this one, so no cycle arises.

## C05 — Untouched text: twelve supplier gaps inherited from `main` remain in the supplier contracts

The supplier contracts (lines 2105–2183) still list twelve statements that suppliers "must provide": equal-characteristic-projective-image, completed-product-components, semistable-stable-category, nonsplit-minimally-ramified, generic-tame-pcris-domain, two-adic-polarized-presentation, nonsplit-polarized-problems, square-zero-determinant-cotangent, group-equivariant-patching, bounded-denominator-determinant-lifts, unitary-shimura-integral-cohomology and unitary-dual-conjugate-self-duality. Each is closed by stating it as a new section at the end of the named layer of its supplier, or in this roadmap when it is special to it, and citing that section.

## N01 — Untouched text: nine library citations in the Mathlib and Tau Ceti supplier contracts carry a file line number

For example `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:42`. The number drifts with the next library commit; the declaration's name and file suffice.

## Previous findings

The previous review of this folder (at 233ef48) had no finding. The folder is unchanged since the head it read, so its five small corrections and one format note stand as written and are repeated above under the same numbers.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §0.2 (lines 90–99) against Tho15, Lemma 2.3, p. 9 (seeded) | `n = 1`; `λ = 0`, `St_n ⊗ ψ` | `n = 1`: `val = e_v^{−1}Σλ_τ`; Steinberg: `e_v^{−1}[F_v:ℚ_l](i−1−(n−1)/2) = f_v(i−1−(n−1)/2)`; source formula identical (Tho15 lines 415–424) | agree |
| §0.2: NT26, Definition 2.5(1), p. 11 | characters valued in `ℂ^×` | source writes `v_p(ιχ_i(ϖ_v))` for `χ_i : F_v^× → ℂ^×`; valuation needs `ι^{−1}` (NT26 lines 505–512) | README's remark correct |
| §0.3 Check (line 140) against §§AG2.0.3(v), AG2.0.5 (seeded) | `n = 1, w = 1` | printed `χ_v(−1) = (−1)^1 = −1`: `µ(c_v) = (−1)^{1}(−1) = +1`; corrected `χ_v(−1) = (−1)^2 = +1`: `µ(c_v) = −1` | true |
| §0.3 definitions against BLGGT14 §2.1, pp. 32, 35 (seeded) | level prime to `l`; independence of `ι` | p. 32: unramified, resp. after finite base change (line 1460); p. 35: four notions, Clozel 3.13 (lines 1585–1590) | agree |
| §0.3 route (line 121): source of the polarization | §§AG2.6.3, AG2.6.10, AG2.3.13, AG2.6.34 | AG2.6.3: de Rham, HT, crystalline; AG2.6.10: WD at `ℓ`; AG2.3.13, AG2.6.34: `r^c ≅ r^∨⊗µ` | C02 |
| §0.4 (line 146) against §AG2.6.10 | `n = 1`; `n = 2`, `χ₁` ramified | rank one: no premise; rank two: no Iwahori vector, §AG2.6.3 inapplicable, §AG2.6.10 assumes `ExtremelyRegularIrreducibility 2` | C04, predates change |
| §0.5 *Needs:* (line 162) against §§AG2.6.3, AG2.6.27 | `M` totally real; `M` imaginary CM | §AG2.6.3 hypothesis "`F` CM" fails for totally real `M`, holds for CM `M`; §AG2.6.27 covers totally real | C01 |
| §§1.3(1), 9.1 against §AG2.6.24 | `r = 1` rank one; trivial rep of `GL_2`; Steinberg | `Hom(1, ‖·‖) = 0`; `{a, a‖·‖}` vs `{a‖·‖, a‖·‖²}`, `N = 0`: dim `1`, not generic; `N ≠ 0`: `f(Ne_a) = Nf(e_a) = 0` forces `f = 0`, generic | agree |
| §3.5 (line 548) against §AG2.0.3(i); Ger19, Prop. 2.2.7, p. 9; CT14, Prop. 2.9, p. 8 (seeded) | `n = 1`, `‖·‖_{𝔸_L}` | `‖·‖^c = ‖·‖ ≠ ‖·‖^{−1}`: not conjugate self-dual; Ger19 items 1–3 match (1) (lines 392–399); CT14 2.9(1) matches (2) | agree |
| §3.5(3) against Tho15, Prop. 4.4, p. 37 | items 1(c), 2(c) | source prints `σ_w ≅ π_w∘ι_w^{−1}` (lines 1817, 1823); `σ_v` on `G(L⁺_v)` needs `π_w∘ι_w` as Ger19 2.2.7(2) | README's correction right |
| §3.7 (line 576) against §§AG2.7.2–AG2.7.3 | `r(t) = (1 5t; 0 1)` over `ℤ_5` | basis `(5e₁, e₂)`: `r e₂ = t(5e₁) + e₂`, matrix `(1 t; 0 1)`; both reductions semisimplify to `1 ⊕ 1`; ideal independent of lattice | agree |
| §10.3 (line 1890) against LTXZZ, Cor. 4.1.2, Prop. 4.2.3, Thm 4.2.6 (seeded) | printed pages; multiplier at `c` | pp. 36, 37, 39 (lines 1761, 1789, 1880); `η^Nε^{1−N}(c) = (−1)^N(−1)^{1−N} = −1`; §AG2.7.2 extends to `𝒢_N` for odd `ℓ` | agree |
| §10.3 negative control | `X² − X + 5` mod `7`, `N = 3` | roots `2, 6` (`4−2+5 = 7`, `36−6+5 = 35`); `α/β = 2·6^{−1} = 5 = q`; exponents `2, 0, −2` give `4, 1, 2` | true; source test misses `5` |
| §10.2 (line 1871) against §AG2.3.1 | CM `F`, conjugate self-dual cuspidal | §AG2.3.1 has no slight-regularity or rank-parity hypothesis; essentially polarized by twist | covers use |

Rows for untouched statements stand as in the earlier reviews of this folder.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 (lines 90, 99) | AutomorphicGaloisRepresentationsPartII §AG2.0.2 | yes | yes | regular algebraicity and weight; no cuspidality in the definition |
| 0.2 | PotentialAutomorphyInfrastructure §§3.44, 3.46; SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2.3, SR.5.2 | yes | unchanged items, not re-read | |
| 0.3 (line 123) | AutomorphicGaloisRepresentationsPartII §§AG2.0.3–AG2.0.5 | yes | yes | polarized pairs, `r_{l,ι}(χ)`, multiplier parity |
| 0.3 | AutomorphicGaloisRepresentationsPartII AG2.2–AG2.3, AG2.5, AG2.6, AG2.7 | yes | yes | layers; reach §§AG2.3.13, AG2.6.34 |
| 0.3 route (line 121) | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.10 | yes | partly | polarization is §AG2.3.13 (C02) |
| 0.3 Check (line 140) | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | yes | condition (v), `(−1)^{n+w}` |
| 0.3 | ArithmeticGaloisRepresentations §7.4; PotentialAutomorphyInfrastructure §§3.44–3.45 | yes | unchanged items, not re-read | |
| 0.4 (lines 146, 148) | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.10 | yes | under a premise | `ExtremelyRegularIrreducibility` (C04) |
| 0.4 | PotentialAutomorphyInfrastructure §3.44; PadicHodgeTheory §§3.4–3.5, 5.3 and the other unchanged items | yes | unchanged items, not re-read | |
| 0.4 (line 148) | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | yes | unchanged item of the changed line; all-place compatibility of prime-degree cyclic base change, which covers the quadratic step to the CM field |
| 0.5 (line 162) | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | for CM `M` only | totally real `M`: §AG2.6.27 (C01) |
| 0.5 | PotentialAutomorphyInfrastructure §§2.3, 2.5, 3.44, 3.47 | yes | unchanged items, not re-read | |
| 0.7 (line 190) | AutomorphicGaloisRepresentationsPartII §AG2.0.2 | yes | yes | |
| 0.7 | PotentialAutomorphyInfrastructure §3.44 | yes | unchanged item, not re-read | |
| 0.8 (line 204) | AutomorphicGaloisRepresentationsPartII §§AG2.0.3, AG2.0.4 | yes | yes | polarized pairs; Galois character and its value at `c_v` |
| 0.8 | PotentialAutomorphyInfrastructure §3.44 | yes | unchanged item, not re-read | |
| 0.11 (line 251) | AutomorphicGaloisRepresentationsPartII §AG2.0.4, AG2.7 | yes | yes | `r_{l,ι}(‖·‖) = ε_l`; AG2.7 item is §AG2.7.1 (C03) |
| 0.11 | ClassFieldTheory Layer 12; PotentialModularityAndCompatibleSystems §2.15; PadicHodgeTheory §3.6 | yes | unchanged items, not re-read | |
| 1.3 (lines 330, 332) | AutomorphicGaloisRepresentationsPartII §AG2.6.24 | yes | yes | predicate and generic local Langlands criterion |
| 1.3 | LocalGaloisDeformationRings §§1.1, 1.18, 1.22, 2.4; ArithmeticGaloisDuality §D7.4; ArithmeticGaloisRepresentations §2.4 | yes | unchanged items, not re-read | |
| Layer 1 Dependencies (line 375) | AutomorphicGaloisRepresentationsPartII §AG2.6.24 | yes | yes | other items unchanged, not re-read |
| 3.5 (line 548) | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | yes | conjugate self-duality, item (i) |
| 3.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.29, 4.7a | yes | unchanged items, not re-read | |
| 3.6 (lines 560, 562) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes | cuspidal factors; sums by AG2.2 |
| 3.6 | AutomorphicGaloisRepresentationsPartII §§AG2.6.3, AG2.6.10 | yes | yes, at `l` | away from `l` is AG2.5 (C02) |
| 3.6 | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5–AG2.6, AG2.7; EndoscopicTransferAndUnitaryTraceComparison §§6.29, 4.7a | yes | unchanged items, not re-read | |
| 3.7 (line 576) | AutomorphicGaloisRepresentationsPartII §AG2.7.3 | yes | yes | Galois type, lattice independence |
| 3.7 | LocalGaloisDeformationRings §F.2.7; ArithmeticGaloisRepresentations §7.4; IntegralHeckeAndGaloisDeterminants §§0.2, 1.1–1.3, 3b.1 | yes | unchanged items, not re-read | |
| 3.10 (line 641) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes | |
| 3.10 | LocalGaloisDeformationRings §§2.5, 2.24, 2.26; SmoothRepresentationsOfLocalGroups §SR.5.2; GlobalGaloisDeformations §§4.1, 8.1; AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5–AG2.6, AG2.7 | yes | unchanged items, not re-read | |
| Layer 3 Dependencies (line 757) | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.6.3, AG2.6.10 | yes | yes | as in 3.6 and 3.10; other items unchanged |
| 4.8 (line 894) | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | under a premise | as C04 |
| 4.8 | AutomorphicFormsOnReductiveGroups §7.4; SmoothRepresentationsOfLocalGroups §SR.5.2; LocalGaloisDeformationRings §§2.5, 2.15, 3.4, 3.9; DeformationAndDerivedPatchingAlgebra §§5.4–5.6, 6.1, 6.4–6.5, 6.7 | yes | unchanged items, not re-read | |
| 5.2 (line 937) | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | yes | polarized pairs |
| 5.2 | ArithmeticGaloisRepresentations §7.4 | yes | unchanged item, not re-read | |
| 9.1 (lines 1689, 1693) | AutomorphicGaloisRepresentationsPartII §§AG2.6.24, AG2.7.5 | yes | yes | characteristic-zero predicate; residual unramified notion |
| 9.1 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes | unchanged item, not re-read | |
| 10.2 (line 1871) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes | |
| 10.2 | LocalGaloisDeformationRings §§1.6, 1.13, 2.3, 2.12, 2.20; GlobalGaloisDeformations §§8.1–8.4; ArithmeticGaloisRepresentations §§7.4, 7.9; AutomorphicGaloisRepresentationsPartII AG2.1a, AG2.2, AG2.6; DeformationAndDerivedPatchingAlgebra §§5.4–5.6, 6.4–6.5 | yes | unchanged items, not re-read | inherited gaps (C05) |
| 10.3 (line 1890) | AutomorphicGaloisRepresentationsPartII §AG2.7.2 | yes | yes | residual representation; `𝒢_N` extension for odd `ℓ` |
| 10.3 | LocalGaloisDeformationRings §§1.6, 2.3, 2.20–2.21; AutomorphicGaloisRepresentationsPartII AG2.0, AG2.6; EndoscopicTransferAndUnitaryTraceComparison §§10.23, 10.30 | yes | unchanged items, not re-read | |

- The change: 26 lines, 33 citations re-pointed from AutomorphicGaloisRepresentationsPartII layer ids to section ids. No heading, statement, Check or Lean declaration of this folder changed; no layer is removed or retitled. The supplier's README is identical on `main` and at this head.
- Supplier sections read at this head: §§AG2.0.2–AG2.0.5, AG2.3.1, AG2.3.13, AG2.6.3, AG2.6.6, AG2.6.10, AG2.6.24, AG2.6.27, AG2.6.34, AG2.7.1–AG2.7.5; ModularityAndLanglandsExtensions §2.43.
- Source locators checked against the text, 14: Tho15 Lemma 2.3 (pp. 9–10) and Proposition 4.4 (p. 37); CT14 Definition 2.4, Lemma 2.5 (p. 5), Proposition 2.9 (p. 8); Ger19 Lemmas 5.1.1, 5.1.3 (pp. 59–60), Proposition 2.2.7 (p. 9); NT26 Definition 2.5(1) (p. 11); BLGGT14 §2.1 (pp. 32, 35); LTXZZ Corollary 4.1.2, Proposition 4.2.3, Theorem 4.2.6 (pp. 36–39). Of the 15 seeded targets, 0.2, 0.3, 3.5 and 10.3 lie in changed text.
- Library declarations opened: none; the change touches no Lean statement. `Suggested.lean` is unchanged and declares no theorem (its docstring names every headline as not statable), so the one-tactic probe and the `#check @name` comparison have nothing to run on.
- Automatic checks: all pass for this folder. Dependency check: `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. `lake env lean` on `Suggested.lean` exits 0 with no message.
- Files: the pull request changes 87 files, all `README.md` files in roadmap folders it names as its own.
- Overlaps: #4856 changes lines 232, 267 and 2183 of this README, disjoint from the 26 lines changed here; #5417 merges cleanly. No open pull request drops an id this README cites, and this change drops none.
- Pull request text: the one sentence the head does not bear out is C03. The change removes, renumbers or drops nothing here.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII and PotentialAutomorphyInfrastructure (scope and ownership); the change adds no object, and nothing is shared. `ExtremelyRegularIrreducibility` is a hypothesis of AutomorphicGaloisRepresentationsPartII §AG2.6.6, proved in ModularityAndLanglandsExtensions §2.43.

Source independence: changed passages only. The 26 changed lines are citation pointers; 5 passages around them (the statement of 0.2, the definitions of 0.3, items (1)–(3) of 3.5, items (1)–(3) of 10.3, the route sentence of 0.4) compared with 6 sources (Tho15, CT14, Ger19, BLGGT14, LTXZZ, NT26): none shared beyond formulas the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are the automorphy lifting theorems of Thorne (2012, 2015, 2017) and Allen–Newton–Thorne (2020), the adjoint Selmer vanishing of Newton–Thorne (2023) and the rigid `R = T` theorem of Liu–Tian–Xiao–Zhang–Zhu (2021), used by Newton–Thorne's symmetric power functoriality; this rests on the README's Summary and References.

## Not verifiable

- Labesse's Théorème 5.4 and Corollaire 5.3, cited in 3.5, are not in the sources cache; they were read in the forms of Ger19 Proposition 2.2.7 and CT14 Proposition 2.9 that the README names.
- The eleven seeded targets outside the changed text (3.1, 4.6, 5.5, 5.9, 7.19, 8.1, 8.2, 8.8, 8.16, 9.7, 9.8) were not reopened: none lies in changed or affected text.

## Source issues

- **Error** in BLGGT14 at §2.1, definition of polarized automorphic representations, p. 32: for imaginary `F` the source requires the multiplier's sign at every infinite place to be `(−1)^n`; it should be `(−1)^{n+w}` for weight in `(ℤⁿ)_w`, since odd `w` otherwise gives an even Galois multiplier; affects a stated result.
- **Misprint** in BLGGT14 at §2.1, p. 32: the sign condition names the multiplier `µ`, though the pair is written `(π, χ)`; it should name `χ`; affects nothing.
- **Misprint** in NT26 at Definition 2.5(1), p. 11: the valuation condition applies `ι` to characters valued in `ℂ^×`; it should apply `ι^{−1}`; affects nothing.
- **Misprint** in Tho15 at Proposition 4.4, items 1(c) and 2(c), p. 37: the source writes the split-place matching as `σ_w ≅ π_w ∘ ι_w^{−1}`; it should be `σ_v ≅ π_w ∘ ι_w`, as in Geraghty's Proposition 2.2.7; affects nothing.
- **Error** in LTXZZ at the proof of Proposition 4.1.1, p. 36: at good places the source tests only the ratios `(α/β)^{N−1−2i}` against `q`; it should test every `(α/β)^j` with `|j| ≤ N − 1`, since `α/β ≡ q` gives a ramified lift; affects the proof.

## For the human reviewers

- none
