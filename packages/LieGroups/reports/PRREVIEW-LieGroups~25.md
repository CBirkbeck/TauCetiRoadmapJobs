# Review of LieGroups (pull request #5317 at 56ea216)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 157 changed lines since `32c9f79`. I checked the two new units, §5.5 (the fundamental groups of `SU(r)`, `U(r)` and `Sp_{2r}(ℝ)`, the double cover `G̃/⟨z²⟩` and its uniqueness) and §6.10 (the bracket constant equals the longest root length and is attained on a longest-root `𝔰𝔲(2)`), by recomputing their statements, routes and Checks on `r = 0, 1, 2`, `SU(2)` and `SO(5)`, elaborating every library declaration they cite at the pins, and reading the sections and the two consumers they name. There is no finding: both units are true as stated, and each step of their routes is a cited section or a pinned declaration with the hypotheses used. Accepted with two small corrections and two format notes, none blocking; one correction is the §5.5 id that eight other open pull requests also add, the other concerns untouched text. The folder is unchanged since the previous review, which raised no finding; nothing is left for the human reviewers.

## C01 — Eight other open pull requests add a different §5.5 to this README, and the description orders this one against only two of them

#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each add `### 5.5 Integration on connected sources` to this README, while this pull request adds `### 5.5 The fundamental group and double cover of the real symplectic group`; every one of those heads conflicts with this one in the file. The description's merge-order paragraph places this pull request before #4172 and #4355 and does not mention the other six, and nowhere says that the id is shared.

The second to merge renumbers its addition and its citations. If that is this pull request, §5.5 becomes §5.6 in the heading, in the Downstream consumers sentence (line 2354) and in the scope list (line 2365). A sentence in the description naming the eight and saying which side renumbers would settle it.

## C02 — Untouched text: `Suggested.lean`, `simplyConnectedSpace_SU2` (lines 120–124), and README §2.4 (line 490): the pinned Tau Ceti already proves this theorem

`Matrix.instSimplyConnectedSpaceSpecialUnitaryGroupFinTwoComplex` in `TauCeti/Topology/Algebra/Quaternion/Unitary.lean` is an instance of exactly `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin 2) ℂ)`, the Lean statement. An item the pinned library proves keeps its statement in the README and names the declaration on an *In Tau Ceti:* line, and is not restated with `sorry`. This is for a separate pull request.

## N01 — Seven names in code font in §§5.5 and 6.10 are declared nowhere

`simplyConnectedSpace_specialUnitaryGroup`, `fundamentalGroup_unitaryGroup`, `maslovIndex_fundamentalGroup`, `universalCover_symplecticGroup`, `symplecticDoubleCover_unique`, `lieBracketNorm_eq_max_norm_root` and `lieBracketNorm_rankOne_of_longest` occur neither in `Suggested.lean` nor at the pins, while the other target names in code font in this README are declarations of `Suggested.lean`. A reader who searches for them finds nothing. Say that they are proposed names, or declare the ones that are statable (items 1 and 3 of §5.5 are, on `Matrix.specialUnitaryGroup (Fin r) ℂ` and `TauCeti.GLSymplectic.maslovIndex`).

## N02 — The Dependencies paragraphs of Layers 5 and 6 do not list what the new units use

Layer 5's paragraph (line 1069) lists its Tau Ceti inputs but not those of §5.5: the real symplectic group and its Maslov index, the circle degree, the special-unitary sphere fibration, the polar deformation, and §2.3. Layer 6's paragraph (line 1483) lacks `QuadraticMap.lieBracketNorm` and §1.3.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §5.5.1 `SU(r)` simply connected | `r = 0, 1, 2, 3` | `SU(0) = SU(1) = {1}`; `SU(1+r) → S^(2r+1)`, fibre `SU(r)`; sphere lemma needs `1 ≤ r`: `S³`, `S⁵`; Kirillov table p. 18: `{1}` | holds |
| §5.5.2 `π₁(U(r), 1) ≅ ℤ` by `deg det` | `r = 1`; `r = 2`: `δ(e^{2πit})`, scalar loop | `det(u δ(det u)⁻¹) = 1`; `(v, c) ↦ vδ(c)` inverse, `1 ↦ (1, 1)`; degrees `1` and `2`; Kirillov: `ℤ` | holds |
| §5.5.3 Maslov index iso | `r = 1` rotation loop; `r = 2` scalar loop; index-0 loop | index `1` (onto); index `2 = card`; polar homotopy fixes `1`, ends in realified `U(r)`, degree `0` ⇒ null | holds |
| §5.5.4 `G̃₂ = G̃/⟨z²⟩` | `r = 1` in Layer 5's Examples | `Z(U) = ℤ`, `ker p = 2ℤ`, `⟨z²⟩ = 4ℤ`, kernel `2ℤ/4ℤ` of order `2`; `⟨z²⟩` discrete central, quotient Hausdorff | holds |
| §5.5.5 uniqueness | `E = Sp × {±1}`; `E = G̃/⟨z⁴⟩`; automorphism `φ` over `Sp` | `f(ker p) = ker q`, index `2` in `ℤ` ⇒ `ker f = ⟨z²⟩`, `f(z) = ε`; `φ(x)x⁻¹ ∈ ker q` constant `1`; first `E` disconnected, second kernel `4` | holds; both hypotheses needed |
| §5.5.5 connectedness sentence | `Sp × {±1}`; `G̃₂` | `ε ∉ E⁰`: `q|E⁰` bijective open, section exists; `G̃₂`: connected, no section | holds |
| §5.5 Checks | `r = 0`; scalar loop, `r = 2` | `Sp₀ = {1}`, `π₁ = 1 ≠ ℤ`; `det = e^{4πit}`, degree `2 ≠ 1` | true, discriminating |
| §6.10.1 `γ₀ = max ‖α‖` | `SU(2)`, `B = −tr` | `B|𝔱 = 2θθ′`, `α = 2θ`, `α♯ = diag(i, −i)`, `‖α‖² = 2`; direct: `[X, Y] = [[0, 2i], [2i, 0]]`, `√8/(√2·√2) = √2` | `√2 = √2` |
| §6.10 route, upper bound | general `X`, `Y` | `|[X,Y]|² = Σ α(H)²|Z_α|² ≤ max‖α‖²|H|²Σ|Z_α|²`, by `α(H) = B(α♯, H) ≤ ‖α‖|H|` and orthogonality | holds |
| §6.10.2 and the `B₂` Check | `SO(5)` | `‖e₁ ± e₂‖² : ‖e₁‖² = 2 : 1`; long `𝔰_α` attains `γ₀`, short pair `α♯/‖α‖`, `Z` gives `γ₀/√2` | true; "maximal norm" needed |
| §6.10 scaling Check | `cB` | `α♯/c`, `‖α‖²/c` ⇒ `c^(−1/2)γ₀`; `lieBracketNorm_smul`: `(√c)⁻¹ · γ₀` | agree |
| §6.10 commutative case | torus | no roots; `γ₀ = 0`; statement excludes it | hypothesis present |
| §6.10 against YangMills §7.7 (this head) | `SU(2)`, `−tr` | `16π²/γ₀² = 16π²/2 = 8π²`; its `γ₀(𝔰) = γ₀(𝔤)` is §6.10.2 with §6.6 | supplies the use |
| `simplyConnectedSpace_SU2` (C02) | pinned instance | instance type equals the Lean statement | restates the library |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (line 2354) | YangMillsConnectionsAndCaloricGauge §7.7 | yes, at this head (line 1328) | yes: its *Needs:* names LieGroups §6.6 and §6.10 and it uses an `𝔰𝔲(2)` subalgebra with `γ₀(𝔰) = γ₀(𝔤)` | consumer sentence, true |
| Downstream consumers (line 2354) | SymplecticReidemeisterTorsionModSquares §8.1 | yes, on `main` (line 1100) | yes for what §5.5 states: covering kernel `ℤ` and the quotient double cover; it cites Layer 5 | the identification with the metaplectic cover stays with the consumer, as the description says |

- Source locators read at their text: 3 (kirillov2008 Thm. 2.5, line 216, for §5.1 of the seeded sample, on which §5.5 item 4 rests; its table after Thm. 2.29, lines 568–572, and Exercise text at lines 613–614 for the values of `π₁`; OhTataru-TopClass Lemma 6.4, lines 2381–2401, for the comparison with §6.10). The new units carry no source line; their routes rest on §§1.3, 2.3, 5.1, 5A.1, 6.3, 6.5–6.7, which I read and which state what is used (§6.7 states that every element of `𝔤` is conjugate into `𝔱`).
- Library declarations elaborated at the pins: all 31 that §§5.5 and 6.10 name (27 Tau Ceti, 4 Mathlib), with one `#check` each; none missing. `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin r) ℂ)` is not an instance at the pin, so §5.5 item 1 is not already proved; the bracket constant's definition is the supremum over `Q X ≤ 1`, `Q Y ≤ 1`, as §6.10 says.
- Cross-roadmap: no roadmap on `main` cites LieGroups §5.5 or §6.10; the bracket constant occurs on `main` only in YangMillsConnectionsAndCaloricGauge; MetaplecticAutomorphicForms owns the oscillator construction of the metaplectic cover, not `π₁(Sp)`.
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added, at the ends of Layers 5 and 6; the two edited scope lines keep every old entry; no record line, gap wording or hidden text in the added lines.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`. Nothing changes outside the pull request's own folders.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 26 warnings, each `declaration uses sorry`, nothing else; no `set_option`.
- Downstream use: YangMills §7.7, 2 clauses: `γ₀(𝔤) = max ‖α‖` → §6.10 first statement; an `𝔰𝔲(2)` subalgebra with `γ₀(𝔰) = γ₀(𝔤)` → §6.10 second statement with §6.6.
- Downstream use: SymplecticReidemeisterTorsionModSquares §8.1, 3 clauses: `π₁(Sp_{2r}(ℝ)) ≅ ℤ` → §5.5 item 3; the quotient double cover and its uniqueness → §5.5 items 4–5; its identification with the metaplectic cover → MetaplecticAutomorphicForms §2.4b and the consumer.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and CompactGroupsPartII (main), and MetaplecticAutomorphicForms and YangMillsConnectionsAndCaloricGauge; nothing shared: none owns the fundamental groups of `SU(r)`, `U(r)`, `Sp_{2r}(ℝ)`, the connected double cover, or the bracket constant.

Source independence: 5 passages compared (changed passages only) with 2 sources, none shared: §5.5 items 1–2 and item 4 with kirillov2008 (Thm. 2.5 and the table and exercise text after Thm. 2.29), the statement, route and `SU(2)` Check of §6.10 with OhTataru-TopClass Lemma 6.4, whose proof bounds the eigenvalues of `ad(A)` where §6.10 conjugates into `𝔱`; largest shares kirillov2008 and knapp2002, the pull request adds no locator; no layer added, removed or reordered, so contents not compared.

Research link: §6.10 is the identity `γ₀ = |α|` for a highest root that Oh–Tataru (Lemma 6.4) use for the Yang–Mills ground-state energy (YangMills §7.7); §5.5 serves the symplectic torsion of SymplecticReidemeisterTorsionModSquares §8.1. Rests on those READMEs and on OhTataru-TopClass, which I read.

## Not verifiable

- Seeded sample outside the change: §§0.2, 0.4, 4.1, 4.4, 6.9, 7.2, 7.7–7.9, 7.11, 7.12, 8.4, 9.3 and 9.5 lie in untouched text the change does not affect; their locators were not rechecked in this review of the change.
- §§6.3 and 6.5–6.7, which §6.10 cites, give Bröcker–tom Dieck as their source; it is recorded as uncertified, with no legal text to read.

## Source issues

- none

## For the human reviewers

- none
