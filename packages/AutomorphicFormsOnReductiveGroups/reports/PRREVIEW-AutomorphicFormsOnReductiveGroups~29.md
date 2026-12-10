# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 41 changed lines since `146eab3`. The folder's `README.md` and `Suggested.lean` are unchanged; the 41 lines are the generated `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which are identical to `main`'s. The new units of AutomorphicSpectralTheory that now cite this roadmap (§§0.52, 2.26, 2.27) cite sections that exist and state what is used, and the description agrees with the head for this roadmap. There is no finding and no small correction; one format note is carried over. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.24 `iwasawa_integral` and `cartan_integral`, newly cited by AutomorphicSpectralTheory §2.26 for Cartan integration at infinite places | `SL₂(ℝ)`, `a=diag(y^{1/2},y^{−1/2})`, `Y=diag(s,−s)` | `2ρ₀(log a)=log y`, so `e^{−2ρ₀}da dn=dx dy/y²`; Cartan density `sinh(2s)≤e^{2s}/2=e^{2ρ₀(Y)}/2` | both Checks true; density `≪δ⁻¹` on the chamber, as §2.26 uses |
| §2.4 `IsTempered` (`L^{2+ε}` coefficients on `G/A_G`), cited by AutomorphicSpectralTheory §§2.26–2.27 at infinite places | trivial representation of `SL₂(ℝ)`; compact `G` | constant `1` is in no `L^{2+ε}` of a group of infinite volume: not tempered; compact `G`: every coefficient bounded, tempered | agrees with the Checks of §2.26 (`1` is not `≪Ξ`; `Ξ=1` for compact `G`) |
| §0.3 Schwartz algebra, cited by AutomorphicSpectralTheory §0.52 as the archimedean Schwartz algebra | trivial finite support and level | the stage is the smooth `f` on `G∞` with `sup H^r|L(u)R(v)f|<∞`; §0.3 says it is not Harish-Chandra's `𝒞(G)` | no second owner: §2.27 there defines `𝒞(G)` by `Ξ⁻¹ℓ^d`, a different space |
| Description: "61 new units in 13 supplier roadmaps"; this roadmap's row | the table of new units | `3+3+13+11+1+5+8+7+2+4+1+1+2=61`, 13 rows; this folder adds 13 headings: 2.10–2.14, 2.17, 2.18, 2.21, 2.23, 2.24, 2.26, 4.7, 6.9 | agree |
| Description: "README files (38) and four Lean files" | the difference from `main` | 42 files: 38 `README.md`, 4 `Suggested.lean`; of this folder only `README.md` | agree |

Rows for untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed in this folder) | — | — | — | no section of this README changed since `146eab3`; the citations below are of this roadmap by the pull request's other folders |
| AutomorphicSpectralTheory §0.52 | AutomorphicFormsOnReductiveGroups §0.3, §2.2 | yes | yes | §0.3: the rapidly decreasing Schwartz algebra and its convolution; §2.2: admissibility of the compact-finite vectors of irreducible unitary representations |
| AutomorphicSpectralTheory §2.26 | AutomorphicFormsOnReductiveGroups §2.4, §2.24 | yes | yes | §2.4: `IsTempered`; §2.24: `cartan_integral` |
| AutomorphicSpectralTheory §2.27 | AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | tempered and square-integrable modules, discrete series |

- Changed passages: `STATUS.md` (34 lines) and `PROGRESS.md` (7 lines), both generated and both identical to `main`'s; against `main` the folder differs in `README.md` only (207 insertions, 6 deletions, as at `146eab3`). `README.md` and `Suggested.lean` are byte-identical to `146eab3`.
- Cross-roadmap citations of this roadmap in lines the pull request's other folders gained since `146eab3`: §§0.1a, 0.2, 0.3, 2.2, 2.4, 2.6, 2.7, 2.11, 2.23, 2.24, 3.4, 4.1; all twelve headings are present at this head. The three units of AutomorphicSpectralTheory that are new since then were read against the cited sections (table above).
- Description against the head, for this roadmap: the row of new units; the sources of §§2.18, 2.21 and 2.24; the first citations of SmoothRepresentationsOfLocalGroupsPartII, NoncommutativeGeometry and ClassicalGroups; the order with #3027 (§6.8a before §6.9); the new sentence that GanGrossPrasadUnitaryGroups' contract real-plancherel-decomposition, declared on this roadmap on `main` (its lines 530 and 618 there), is closed by AutomorphicSpectralTheory §2.27, which this README neither states nor owns. No sentence contradicts the head; 0 headings and 0 Lean declarations removed.
- Changes outside the folder: all within the folders the pull request owns; nothing outside `TauCetiRoadmap/`.
- Seeded sample: none of the 15 targets lies in a changed passage; no source locator changed; the README flags no locator as unverified.
- Dependency check: `depcheck: 33 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the elaborated type of `compactFinite_dense_locallyConvex` keeps all its binders. The two supplier gaps the README has on `main` (the Banach density of compact-finite vectors, on CompactGroups, and the reductive enveloping centres, on LieHighestWeight) are unchanged and were raised in earlier rounds.
- Record check: 8 layers at the merge base and at the head, none removed or retitled.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`, and the first two at this head), and this roadmap at #3027's head; #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules, this roadmap owns both and the description gives the order (#3027 is rebased on this pull request, and §6.9 then cites §6.8a); AutomorphicSpectralTheory's new §§2.26–2.27 own `Ξ`, `𝒞(G)` and the Plancherel formula, which this roadmap does not state; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage of the README or the Lean file changed); largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

Automatic checks set aside as false positives: run without the list of the pull request's own folders, the check that a change touches only this roadmap's folder and supplier additions reports the other 37 roadmap folders; they are this pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
