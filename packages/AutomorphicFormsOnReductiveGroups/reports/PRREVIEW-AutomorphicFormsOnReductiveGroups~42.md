# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `53c2e8d`. The one change, in the Dependencies of Layer 5, replaces the former label "ModularForms Layer 8G" by "ModularForms §8.2", which exists on `main` and states what Layer 5 uses. No finding; three format notes, none blocking (two carried from the previous report), and the two points for the human reviewers stand.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars, so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here if it is special to this roadmap.

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

The Dependencies of Layer 5 now cite ModularForms §8.2, while the supplier contract (line 1601) keeps the former label for the same section. ModularForms maps "Layer 8G" to §8.2 in its table of earlier labels, so the citation resolves; writing "§8.2" there too would make the two agree.

## Previous findings

- N01 — not repaired: "Arthur's truncation estimate bounds `sup_{g∈𝔖}‖g‖^N|φ(g)|` on a Siegel set `𝔖` of `G(𝔸)^1` … (Arthur, §13, Proposition 13.2(b), p.71)", with no mention of `Res_{F/ℚ}G`; written again as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Layer 5 Dependencies, "ModularForms §8.2 for the arithmetic Hecke-field comparison" (used by §5.7) | Δ; a weight-2 newform with `K_f=ℚ(√5)`; a zero newspace | §8.2 orbit sizes `[K_f:ℚ]` = 1 and 2; §5.7 rationality field in the cohomological normalization = `K_f`: ℚ and `ℚ(√5)`; empty product 1 | agree; §8.2 states Galois conjugates and coefficient-field orbits |
| Same, normalization control | weight 2, unitary normalization `a_p/p^{1/2}` of §7 | `a_p/√p` generates a field containing `√p` for varying `p`, not `K_f`; §5.7 says "in the cohomological normalization" | the comparison is stated in the normalization where it holds |
| Former label | ModularForms table of earlier labels | "Layer 8G, Galois stability, character field, rationality" → "§8.2; the character field is Tau Ceti's" | the new citation is the old one under its heading's id |

Rows for untouched statements stand as in the previous review, of `53c2e8d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | ModularForms §8.2 | yes, on `main` (`TauCetiRoadmap/ModularForms/README.md`, "8.2 Galois stability and rational Hecke algebras") | yes | unique Galois conjugate newform, coefficient-field orbits, rational Hecke algebra |

- Source locators checked against the text: 0 new (the change cites no source). Seeded sample: none of the fifteen targets lies in the changed passage.
- Cross-roadmap citations resolved: 1 (the row above); the tools' list of citations found nowhere is empty.
- Library declarations: none in the changed passage; the three README names the tools could not find are in untouched text passed by earlier reviews.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the file is unchanged, its one signature keeps all its binders.
- Record check: against `main` the folder still has 0 headings removed and 15 added, 0 Lean declarations changed; all 8 layers keep id and title.
- Changes outside `TauCetiRoadmap/` against `main`: none; the files listed as changed since `53c2e8d` come from the merge of `main`.
- Title and description: the changed line is already `main`'s wording, so the folder's change against `main` is as the description's row for this roadmap gives it (§§2.10–2.14, 2.17, 2.18, 2.21, 2.23, 2.24, 2.26, §4.7, §4.8, §6.9, §7.8).

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. Another open pull request (RiemannHypothesisForDirichletLFunctions' publication of theory to the general roadmaps) conflicts with this one in this README; whichever merges second is rebased on the other. Three ids added to suppliers by this pull request are also added by other open pull requests (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors AL.3.9.7, SmoothRepresentationsOfLocalGroups SR.5.4): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 1 passage compared (the Layer 5 Dependencies clause, which cites no source), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- The description's totals were not recounted; only the entries on this roadmap were compared with the head.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
