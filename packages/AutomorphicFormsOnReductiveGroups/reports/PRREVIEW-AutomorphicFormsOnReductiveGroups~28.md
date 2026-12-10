# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `1d53fcf`, whose subject is the pull request's title and description as they now stand. Every sentence of the description about this roadmap agrees with the head: the thirteen new units, the sources named for §§2.18, 2.21 and 2.24, the three roadmaps cited for the first time, the file counts and the order with the open revision #3027. There is no finding and no small correction; one format note is carried over. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.18 Check (cited by the description's sentence on §2.18): `C_G=5` for types `C₃` and `G₂` | `C₃`, `ρ=(3,2,1)`; `G₂`, `(α,α)=2`, `(β,β)=6` | `C₃`: `⟨ρ,(e₁+e₂)∨⟩=5`, `⟨ρ,(2e₁)∨⟩=3`. `G₂`: coroots `α+β→4`, `2α+β→2+3=5`, `3α+β→2`, `3α+2β→3` | maximum 5 in both; Check true |
| §2.3a's citation "ALS.0.1, `IsCartanInvolution.conj`", after the supplier's file changed outside the folder | ArithmeticLocallySymmetricSpaces at this head | its `Suggested.lean` still declares `IsCartanInvolution.conj`, now on `TauCeti.IsCartanInvolution`; ALS.0.1 keeps the statement | citation resolves |
| Description: "55 new units in 12 supplier roadmaps"; this roadmap's row | the table of new units | `3+3+13+10+1+2+8+7+2+4+1+1=55`; this folder adds 13 headings: 2.10–2.14, 2.17, 2.18, 2.21, 2.23, 2.24, 2.26, 4.7, 6.9 | agree |
| Description: skipped identifiers occur in a source locator of the same README | 2.15, 2.16, 2.19, 2.20, 2.22, 2.25, 4.6 | Bernstein–Krötz Lemma 2.15, Corollary 2.16, Remark 2.19, Proposition 2.20; BPLZZ Lemmas 2.22, 2.25; Borel–Jacquet §4.6 | each occurs |
| Description: "README files (37) and four Lean files" | the difference from `main` | 37 `README.md`, 4 `Suggested.lean` (ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII); none of this folder | agree |

Rows for untouched statements stand as in the previous review, of `1d53fcf`.

- Changed passages: none in the folder; `README.md` and `Suggested.lean` are byte-identical to `1d53fcf`.
- Title and description against the head, sentence by sentence for this roadmap: the row of new units; the sources of §2.18 (Salamanca-Riba through Huang, Theorem 9.8), §2.21 (Salamanca-Riba–Vogan Lemma 8.2 and Theorem 8.5, Knapp Propositions 6.64 and 6.70, Kostant 6.7.2 through Nelson–Venkatesh §11.4.2, Taïbi §4.2.1) and §2.24 (Knapp Proposition 8.43), each found in the unit; the targets of §§2.11 and 2.13 by name; the first citations of SmoothRepresentationsOfLocalGroupsPartII (§2.21), NoncommutativeGeometry (§2.24) and ClassicalGroups (§6.9), none of which the README on `main` names; PadicFamiliesPartII still cites §§6.5–6.6. No sentence contradicts the head and no change of this folder is left unstated. The description says it revises supplier roadmaps on `main` and removes no section or declaration here: 0 headings and 0 Lean declarations removed.
- Changes outside the folder: 37 folders, all the pull request's own; nothing outside `TauCetiRoadmap/`.
- Cross-roadmap citations resolved again where the supplier changed since `1d53fcf`: ArithmeticLocallySymmetricSpaces ALS.0.1–ALS.0.3, ALS.F.1, ALS.F.5, ALS.F.6 (headings present; ALS.0.1 gained an *In Tau Ceti:* line and kept its statements). The pins did not change.
- Seeded sample: none of the 15 targets lies in a changed passage; no source locator changed; the README flags no locator as unverified.
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the elaborated type of `compactFinite_dense_locallyConvex` keeps all its binders. The automatic checks all passed; the two supplier gaps the README has on `main` (the Banach density of compact-finite vectors, on CompactGroups, and the reductive enveloping centres, on LieHighestWeight) are unchanged and were raised in earlier rounds.
- Record check: 8 layers at the merge base and at the head, none removed or retitled.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`), and this roadmap at #3027's head; #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules, this roadmap owns both and the description gives the order (#3027 is rebased on this pull request, and §6.9 then cites §6.8a); nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
