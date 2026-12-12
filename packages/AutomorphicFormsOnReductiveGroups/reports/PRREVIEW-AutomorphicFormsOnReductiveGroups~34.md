# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 2 changed lines since `1aad0c0`, one sentence pair in the downstream-consumers paragraph on AutomorphicSpectralTheory, together with the pull request's title and description read against this head. The change is correct: at this head AutomorphicSpectralTheory states the finite-place unitary classification in §7.0b and the cyclic lifting, globalization and normalized-operator and Shintani comparisons (including `ℂ/ℝ`) in §7.3, and both sections take the real and complex unitary blocks from §2.6 here. There is no finding and no small correction; two format notes carried from the previous review, none blocking. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## N02 — Two supplier contracts that the README already has on `main` remain declared

The Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. They are unchanged by this pull request and do not block; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it, or state it here if it is special to this roadmap.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again above as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Downstream consumers (line 1553): "AutomorphicSpectralTheory §§7.0b and 7.3 import §2.6's `archimedeanUnitaryDual`" | AutomorphicSpectralTheory at this head, §7.0b "Unitary induction classification" and §7.3 | §7.0b: "At real and complex places use the Speh and complementary blocks … supplied by AutomorphicFormsOnReductiveGroups §2.6", needs line §§2.6–2.7; §7.3: "§2.6 at real and complex places", needs line names §2.6 as sole owner | both sections cite §2.6; true |
| same: "additional targets … nonarchimedean unitary classification (§7.0b)" | §7.0b | finite places, blocks `u(δ,k)` and complementary blocks `0<α<1/2`, exhaustion; "The finite-place classification … are targets here" | true |
| same: "cyclic lifting, prescribed globalization and the normalized-operator and Shintani comparisons, including `ℂ/ℝ` (§7.3)" | §7.3 | Speh lifting formula; globalization and prescribed cyclic extension "are targets of this theorem"; "or `ℂ/ℝ`"; archimedean Shintani and normalized-operator comparisons "targets here" | true; none of these is in §7.0b's unitary paragraph |
| §2.6 defines the cited object | §2.6 here (line 454) | "For `L=ℝ` or `ℂ`, construct `archimedeanUnitaryDual` for all `GL_m(L)`": Speh modules `u(δ,r)`, complementary pairs | the object the sentence names exists under that id |
| Ownership consistency, `k=1` | `u(δ,1)=δ` at a real place | §2.6 owns it (archimedean); §7.0b's own classification is finite-place only; §7.3 owns only the Shintani identity | one owner per object |
| Description: "85 new units in 26 supplier roadmaps", "README files (51) and seven Lean files", "111" | diff against `main` | 58 files: 51 `README.md`, 7 `Suggested.lean`, none outside `TauCetiRoadmap/`; `95+16=111`; this folder: 14 headings added, 0 removed | agree |

Rows for untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | AutomorphicSpectralTheory §7.0b | yes | yes | "Local matching and twisted character transfer", with the finite-place unitary induction classification; a consumer, not a supplier |
| Downstream consumers | AutomorphicSpectralTheory §7.3 | yes | yes | "Unitary and residual-Speh Shintani lift"; present on `main` and at this head; a consumer, not a supplier |

- Source locators checked against the text: 0; the changed sentence cites no source, and the README flags no locator as unverified.
- Seeded sample: none of the fifteen sampled targets lies in the changed passage.
- Library declarations opened at the pin: none needed; `Suggested.lean` is unchanged and its one elaborated signature keeps all its binders.
- Cross-roadmap citations resolved: 2 (AutomorphicSpectralTheory §§7.0b and 7.3 at this head, and their headings on `main`), with their citations of §§2.6–2.7 back to this roadmap.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47).
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 0 headings and 0 Lean declarations removed. Nothing changes outside `TauCetiRoadmap/`, and the other folders changed are the pull request's own.
- Title and description against the head: the sentences on this roadmap (§§6.9 and 7.8 for LevelOneAutomorphicFormsForClassicalGroups; §§2.11, 2.23, 2.24, 2.26, 2.27 for GanGrossPrasadUnitaryGroups; §6.6 for PadicFamiliesPartII) agree with the head; the changed sentence is an entry of the roadmap's own consumer list, which the description covers in general terms. The description was read as far as the copy supplied goes.

Overlap check: read AutomorphicSpectralTheory (at this head and on `main`), and AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII as in the previous review; the real and complex unitary block classification is owned by §2.6 here and the finite-place classification and the Shintani lift by AutomorphicSpectralTheory §§7.0b and 7.3; no id cited here is dropped by an open pull request and none is dropped here; nothing else shared.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none; it was compared with AutomorphicSpectralTheory §§7.0b and 7.3, which it summarises in its own words), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- The description's count of 27 consumer roadmaps and its 85 new units were not recounted row by row; the file counts and `95+16=111` were.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
