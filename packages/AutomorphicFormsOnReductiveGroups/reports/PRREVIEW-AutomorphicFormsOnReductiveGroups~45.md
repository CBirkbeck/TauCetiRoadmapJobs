# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `a3c0f35`, in which the pull request's title and description were read against this head. Every sentence of the description that concerns this roadmap agrees with the folder; no finding and no small correction. Three format notes are carried from the previous report, none blocking, and the two points for the human reviewers stand.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars, so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here if it is special to this roadmap.

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

Carried. The Dependencies of Layer 5 cite ModularForms §8.2, while the supplier contract (line 1601) keeps the former label for the same section. ModularForms maps "Layer 8G" to §8.2, so the citation resolves; writing "§8.2" there too would make the two agree.

## Previous findings

- N01 — not repaired: "(Arthur, §13, Proposition 13.2(b), p.71); this is the general bound", with no mention of `Res_{F/ℚ}G` in §4.8; written again as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared (ten occurrences of the two labels); written again as N02.
- N03 — not repaired: "ModularForms Layers 4 and 5, and coefficient fields Layer 8G" at line 1601; written again as N03.

## Verified sound

The folder is unchanged since `a3c0f35`; the rows are for statements the description describes.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §7.8, covariance of `φ_F` (description: "adelization of vector-valued Siegel modular forms") | `g=1`, `κ_θ=(cos θ, sin θ; −sin θ, cos θ)` | `J(κ_θ,i)=−i sin θ+cos θ=e^{−iθ}`; `φ_F(xκ_θ)=e^{ikθ}φ_F(x)`, the type `det^k` | agrees with the Check and §6.8 |
| §7.8, normalisation | `F=Δ`, `g_∞=diag(y^{1/2},y^{−1/2})` | `J=y^{−1/2}`, `J^{−12}Δ(iy)=y⁶Δ(iy)` | equals §7.2's value |
| §7.8, "square-integrable and cusp forms" identified with homomorphisms from `ρ_k` | `E₄` at level one | `|E₄|²y⁴∼y⁴`, `∫^∞y⁴·y^{−2}dy` diverges; `S₄(SL₂(ℤ))=0` | `L²₄=S₄=0`; head adds "when `L_k` is unitarizable", which the description's clause does not contradict |
| §6.9, unitarity criterion (description: "sp2g-lowest-weight-modules") | `g=2`: `k=(1,0)`, `k=(1,1)`; `g=4`: `k=(2,2,1,1)` | `0≥2−1−1/2=1/2` false; `1≥2−2−0=0` true; `1≥4−2−1=1` true, `1≥2` without `v/2` | the three Checks agree with the criterion |
| §2.12, translated characters (description: "kostant-centralizer") | `𝔰𝔩₂`, standard `τ`, `V` trivial, `α=1` | Casimir of `τ`: `((1+1)²−1)/4=3/4`; other root `((1−1)²−1)/4=−1/4` | `3/4` is a root; rank 2 |

Rows for untouched statements stand as in the previous review, of `a3c0f35`. No section changed, so there is no new cross-roadmap citation to tabulate.

- Description against the head, sentences on this roadmap (6 checked): new §6.9 and §7.8 cited by LevelOneAutomorphicFormsForClassicalGroups (its §§ at lines 928–938 and 1905); §§2.10, 2.12–2.14 cited by AutomorphicSpectralTheoryPartII (*Needs:* of its §§1.4–1.6 and line 950); PadicFamiliesPartII keeps §§6.5–6.6 (line 341); GanGrossPrasadUnitaryGroups cites AutomorphicSpectralTheory §2.27 (line 550) and §§2.11, 2.23, 2.24, 4.8 here. All agree.
- Folder change against `main`: 241 insertions, 7 deletions; 15 headings added, 0 removed; the 7 modified old lines are 3 layer Dependencies, 2 supplier-contract paragraphs and 2 reference entries (Langlands Lemmas 3.11–3.14 for the new §2.17, Knapp for §§2.21 and 2.24), each a sentence or locator for a new unit, as the description says of supplier lists. All 8 layers keep id and title; 0 Lean declarations changed.
- Source locators checked against the text: 0 new (no changed passage). Seeded sample: none of the fifteen targets lies in a changed passage.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the one signature keeps all its binders.
- Changes outside `TauCetiRoadmap/` against `main`: none.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. RiemannHypothesisForDirichletLFunctions' open publication of theory to the general roadmaps conflicts with this pull request in this README; whichever merges second is rebased on the other. Three ids this pull request adds to suppliers are added by other open pull requests too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors AL.3.9.7, SmoothRepresentationsOfLocalGroups SR.5.4): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (the folder did not change), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- The description as given for this review is cut after its account of ArithmeticLocallySymmetricSpaces; the table of new units and the totals (149, 106, 27, 28) lie beyond the cut or were not recounted. Only the sentences on this roadmap before the cut were compared with the head.
- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
