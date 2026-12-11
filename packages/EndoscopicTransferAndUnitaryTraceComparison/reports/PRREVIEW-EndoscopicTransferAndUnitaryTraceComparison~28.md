# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 6370523)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `146eab3`, and of the pull request's title and description against this head. The change applies the two small corrections the previous review carried: §6.3 now takes the extension of `ω_F₀/ℚ` from LocallyCompactAbelianGroups §1.4, and §§7.10a and 8.2 cite the cohomological correspondences of EtaleDualityAndPerverseSheaves by section in place of names that exist nowhere. Both repairs resolve against the suppliers on `main`, and the description now states them. No finding and no small correction; two format notes, neither blocking; one licence question is left for the human reviewers.

## N01 — Two dependencies of the new units are still missing from the dependency lists

The Needs line of §6.30 (line 2750) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses, and Layer 2's Dependencies do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs. (The third item of the earlier note, LocallyCompactAbelianGroups §1.4 in Layer 6's Dependencies, is now there.)

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which only §§2.2 and 2.4 are now cited

With the §6.3 Needs line repointed, no section of the README cites AdelicAlgebraicGroups §2.1 (nor §2.3), while the supplier contract (line 5677) keeps "§§2.1–2.4 and 4.1". Writing "§§2.2, 2.4 and 4.1" would match the parenthesis that follows it (quotient integration, Tamagawa normalization, local `H¹` vanishing, Hasse principle).

## Previous findings

- none: the previous report (of `146eab3`) had no finding. Its small corrections: C01 (description silent on the rewritten scope sentence) repaired, the description now has a paragraph on corrected owners and citations in this roadmap; C02 (§6.3 and the AdelicAlgebraicGroups contract) repaired; C03 (`TauCeti.EtaleDuality.CohCorr`) repaired, the name no longer occurs in the README; N01 partly applied, written again.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.3 route: extend `ω_F₀/ℚ` from `C_ℚ` to `C_F₀` by LocallyCompactAbelianGroups §1.4 | closedness of `C_ℚ` in `C_F₀`; `F₀` imaginary quadratic | `C_ℚ ≅ ℝ_{>0} × Ẑ^×`; idele norm of `C_F₀` restricts to `t ↦ t²` on `ℝ_{>0}`, proper; compact factor has compact image: image closed. §1.4 assumes `H` closed, gives surjective `Ĝ → Ĥ`, unitary characters | hypothesis covered; extension is continuous and unitary as §6.3 states |
| §6.3 infinity type after the repair | `ϖ∞(z) = (z/|z|)^m |z|^(it)` restricted to `ℝ^×` | at `x = −1`: `(−1)^m`, must be `ω_∞(−1) = −1`: `m` odd; at `x > 0`: `x^(it) = 1` for all `x`: `t = 0` | agrees with the unchanged statement |
| §6.3 non-uniqueness against the trivial character Check | two extensions `ϖ, ϖ′` | `ϖ′ϖ⁻¹` trivial on `C_ℚ`: a character of `C_F₀/C_ℚ`; trivial character restricts to 1 ≠ `ω_F₀/ℚ` (order 2) | consistent with §1.4's kernel `H^⊥` |
| §7.10a: maps taken from EtaleDualityAndPerverseSheaves §§6.2–6.4 | each named map against the supplier's section | §6.2: `RΓ_c(u)` for `c₁` proper, pushforward `[f]_!`, composition with `RΓ_c(v∘u) = RΓ_c(v)∘RΓ_c(u)`; §6.3: `Tr_c`, `LT_β`; §6.4: traceAdditivity; §6.5: fujiwaraVarshavskyTraceFormula | every map found where cited; `c₁` proper is the hypothesis §7.10a carries |
| §8.2: composition of cohomological correspondences agrees with Hecke convolution | orientation `r_(gh) = r_h∘r_g` against §6.2's composition | supplier composes `(c,u)` then `(d,v)` on `C ×_Y D` and gives `RΓ_c(v)∘RΓ_c(u)`; pullbacks `r_g* r_h* = r_(gh)*`: same order | wording change only; statement unchanged |

The rows for the untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 (route and Needs) | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | closed subgroup of an LCA group; every continuous character extends |
| Layer 6 Dependencies | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | as for §§6.3 and 6.30 |
| §7.10a | EtaleDualityAndPerverseSheaves §6.1 | yes, on main | yes | scheme correspondences and fixed schemes |
| §7.10a, §8.2 | EtaleDualityAndPerverseSheaves §6.2 | yes, on main | yes | cohomological correspondences, `RΓ_c(u)`, pushforward, composition |
| §7.10a | EtaleDualityAndPerverseSheaves §6.3 | yes, on main | yes | trace classes and local terms |
| §7.10a | EtaleDualityAndPerverseSheaves §6.4 | yes, on main | yes | additivity of trace maps, named traceAdditivity there |
| Supplier contracts | EtaleDualityAndPerverseSheaves §§6.1–6.5 | yes, on main | yes | §6.5 names fujiwaraVarshavskyTraceFormula |
| Supplier contracts | AdelicAlgebraicGroups §§2.1–2.4 and 4.1 | yes | yes | §§2.2, 2.4, 4.1 are the ones cited (N02) |
| Supplier contracts | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | now names §6.3 beside §6.30 |

- Source locators read in the text: 0 new; the change adds or alters no source locator. The seeded-sample targets do not fall in the changed passages.
- Supplier citations resolved: 9 (table above). `CohCorr` and `rgammac` occur neither in the pinned Tau Ceti and Mathlib nor in EtaleDualityAndPerverseSheaves on main, as the description says; the README at this head no longer contains either.
- Base against head: 213 insertions, 10 deletions; the ten deleted lines are the two scope sentences and the eight lines of this repair, each rewritten in place; no layer, section or item removed or retitled; 8 headings added. Nothing changes outside the pull request's roadmap folders; it does not touch EtaleDualityAndPerverseSheaves or LocallyCompactAbelianGroups.
- Dependency check: `depcheck: 28 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. LocallyCompactAbelianGroups is on main.
- Automatic checks: all passed. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable) and elaborates with no error or warning; there is no declaration for `#check` or the one-tactic probe.
- Pull request text: title and full description read against the head. For this folder they name the eight new sections, LocallyCompactAbelianGroups as a supplier cited for the first time, Kazhdan's theorem as a cited target in §2.20, the eight-way §2.17 numbering overlap and the merge order with the other pull requests that edit this README; the paragraph on corrected owners and citations describes each of the ten rewritten lines, and no sentence is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared. Several open revisions also add a §2.17 to this roadmap: the second to merge renumbers its addition and its citations, as the description says.

Source independence: 2 passages compared with 0 sources (changed passages only): the rewritten route sentence of §6.3 and the rewritten sentence of §7.10a cite supplier sections, not sources, and were compared with those sections (LocallyCompactAbelianGroups §1.4, EtaleDualityAndPerverseSheaves §6.2); none shared beyond standard terms. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.17–2.21 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets (§§1.2, 1.10, 4.5, 4.7, 4.10a, 5.1, 6.13, 6.17, 6.18, 6.19, 6.29, 7.10, 8.13, 12.14, 12.17) are untouched since the head the previous review read and were not re-verified in a review of the change.
- Textual conflicts of this README with the other open pull requests that edit it were not recomputed; the description's statement of them was read, not rerun.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
