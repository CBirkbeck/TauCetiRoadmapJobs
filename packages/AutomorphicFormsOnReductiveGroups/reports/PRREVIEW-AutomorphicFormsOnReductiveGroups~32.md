# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 4 changed lines since `e19a7c0`, both in §7.8, together with the pull request's title and description read against this head. The two small corrections of the previous review are repaired and the repairs are correct: the locator of §7.8 now says exactly what Chenevier–Taïbi §5.2 states (the level-one multiplicity statement) and that the rest is derived in the section, and the Check on `−1∈Γ` now carries its premise with a true counterexample at level 3. The title and description agree with the head for this folder. There is no finding and no small correction; two format notes carried from the previous review, none blocking. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## N02 — Two supplier contracts that the README already has on `main` remain declared

The Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. They are unchanged by this pull request and do not block; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it, or state it here if it is special to this roadmap.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "(Chenevier–Taïbi, §5.2, … for the level-one case `K_f=Sp₂g(Ẑ)` only: … The lift `φ_F` and its characterization, arbitrary `K_f`, the Petersson comparison and the Hecke relation are derived here …)" (line 1528).
- C02 — repaired: "When `−1∈Γ`, for instance at `K_f=Sp₂g(Ẑ)`, … At principal level `3`, `−1∉Γ`, and for `g=1` the space `M₁(Γ(3))` is nonzero" (line 1536).
- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again above as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §7.8 locator sentence: `dim L²_k(Γ)`, `dim S_k(Γ)` at level one as multiplicities of `ρ_k` | Chenevier–Taïbi §5.1–§5.2 (lines 1599–1603, 1711–1719) | §5.1 defines the discrete set by nonzero `Sp₂g(ℤ_p)`-invariants at all `p`; §5.2 counts those with `π_∞≃ρ_k`, discrete resp. cuspidal multiplicity, for `Γ_g` only | the README sentence is what the source states; nothing more is attributed to it |
| same, `g=1` | `k=12`; `k=4`; `k=0` | `k=12`: `L²=S=ℂΔ`, one representation; `k=4`: `L²₄=S₄=0`, none with `D₄⁺`; `k=0`: constants, trivial representation, discrete multiplicity 1, cuspidal 0 | agree on both sides |
| §7.8 Check 3, premise | `−1_{2g}` at `K_f=Sp₂g(Ẑ)` | `−1∈Sp₂g(ℤ)`; `J(−1,Z)=−1_g`, `ρ(−1_g)=(−1)^{k₁+⋯+k_g}`; `F=(−1)^{Σk_i}F` | `M_k=0` for odd `Σk_i`; true |
| §7.8 Check 3, negative control | `g=1`, principal level 3 | `−1≢1 mod 3`, so `−1∉Γ(3)`; `Γ(3)` has 4 cusps, all regular, `dim M₁(Γ(3))=4/2=2`, spanned by weight-one Eisenstein series | nonzero; true |
| §7.8 Check 3 against §7.8's definition of `M_k(Γ)` | weight-one Eisenstein series on `Γ(3)` | holomorphic at every cusp, so the support condition on `F|_kδ` (nonnegative exponents) holds for all `δ∈SL₂(ℚ)` | lies in `M₁(Γ)` as defined |
| Description: "82 new units in 23 supplier roadmaps"; this roadmap's row | the table of new units | `3+2+3+14+11+1+5+1+1+8+7+2+1+2+4+1+1+1+1+7+2+2+2=82`, 23 rows; this folder: `5+6+1+1+1=14` headings added, none removed | agree |
| Description: "94", "88 … 80 … and 8", "6 declarations closed by statements of the consumer" | arithmetic | `80+8=88`, `88+6=94` | consistent with the title |
| Description: "README files (48) and six Lean files" | diff against `main` | 54 files: 48 `README.md`, 6 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | agree |

Rows for untouched statements stand as in the previous review, of `e19a7c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.8 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | heading "Automorphic forms, constant terms and cusp forms" at this head |
| §7.8 | AdelicAlgebraicGroups §4.2 | yes | yes | "Strong approximation and arithmetic closures"; `Sp₂g`, `S={∞}` is an instance |
| §7.8 | ClassicalGroups §3.3 (RepresentationTheory) | yes | yes | "Highest weight and the classification" |
| LevelOneAutomorphicFormsForClassicalGroups §§6.x, 7.x (its needs lines and its sentence on `dim L²_k(Γ_g)`, `dim S_k(Γ_g)`) | AutomorphicFormsOnReductiveGroups §7.8 | yes | yes | the level-one statement it uses is the one the new locator sentence spells out |

- Source locators checked against the text: 1 (Chenevier–Taïbi §5.2 with the definition in §5.1, `chenevier-taibi-discrete-series` lines 1599–1603 and 1701–1719). The README flags no locator as unverified.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; §7.8, which holds both changed passages, was checked as above.
- Library declarations opened at the pin: `TauCeti.SiegelUpperHalfSpace` and the Siegel action and factor in `TauCeti/Analysis/Complex/SiegelUpperHalfSpace.lean`, present as §7.8's needs line names them.
- Cross-roadmap citations resolved: 3 from §7.8, and the citations of §7.8 from LevelOneAutomorphicFormsForClassicalGroups at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the file is unchanged and the elaborated type of `compactFinite_dense_locallyConvex` keeps all its binders.
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 0 headings and 0 Lean declarations removed. Changes outside the folder lie within the folders the pull request owns.
- Title and description against the head: the sentences on this roadmap (§§6.9 and 7.8 for LevelOneAutomorphicFormsForClassicalGroups; §§6.5–6.6 kept for PadicFamiliesPartII; the row of 14 new units; the sources of §§2.18 and 2.21; the roadmap-level loop through SmoothRepresentationsOfLocalGroupsPartII; the order with the other revision that adds §6.8a) each agree with the head; the 4 changed lines alter nothing the text describes.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII as in the previous review, and LevelOneAutomorphicFormsForClassicalGroups at this head; the Siegel adelization is owned here alone; the other open revision's §6.8a and this head's §6.9 have their order stated in the description; no id cited here is dropped by an open pull request and none is dropped here; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the locator sentence and Check 3 of §7.8 with Chenevier–Taïbi §§5.1–5.2), none shared, longest common run 3 words in a forced statement; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- The description's count of 26 consumer roadmaps was not recounted; the other counts were.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
