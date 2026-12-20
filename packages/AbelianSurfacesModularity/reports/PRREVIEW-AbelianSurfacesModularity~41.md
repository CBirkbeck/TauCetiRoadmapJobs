# Review of AbelianSurfacesModularity (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `7bd4391`. The six changed lines replace whole-layer citations of AutomorphicLFunctionsAndLocalFactors by §§AL.2.4.1, AL.3.7.2, AL.4.2.1 and AL.4.2.3; each cited section exists at this head and on main and states what §§0.1, 0.3 and 7.3 use, so the roadmap is accepted. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The Needs line of §0.3 gives §AL.2.4.1 the title of the group AL.2.4

In the Needs line of §0.3 (line 103) the citation reads "AutomorphicLFunctionsAndLocalFactors AL.2.4.1, Global Godement–Jacquet theory". In the supplier, "Global Godement–Jacquet theory" is the heading of the group AL.2.4, and AL.2.4.1 is "The global standard L-function"; a reader who looks for the cited title lands on the group, which also holds the function-field unit AL.2.4.2 that §0.3 does not use. It is also the one changed citation without a section sign, where the other five have one.

The section meant is the right one: AL.2.4.1 gives the completed function `Λ(s,π)=ε(s,π)Λ(1−s,π∨)`, entire for `n≥2`, which is what conclusion (3) of §0.3 uses. Writing "AutomorphicLFunctionsAndLocalFactors §AL.2.4.1, The global standard L-function" would make the line match its target.

## C02 — The supplier contract and the route of §0.3 still cite the layer AL.2

The changed paragraph under "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1195) narrows AL.3 and AL.4 to sections but still begins "Consume AL.2 Global Godement–Jacquet theory", and the route of §0.3 (line 93, unchanged) still says "AL.2 gives the analytic conclusion". The Needs line of §0.3 now cites §AL.2.4.1 alone, so the contract and the route name more than the section needs, and the contract pairs the layer id AL.2 (whose title is "Godement–Jacquet standard functions") with the title of AL.2.4.

"Consume §AL.2.4.1 The global standard L-function, …" in the contract, and "§AL.2.4.1" in the route, would bring the three places into agreement. The description's first bullet (whole-layer citations replaced by the specific results) would then hold for this folder without exception.

## N01 — Untouched text: `README.md`, References, the BCGP21 and THORNE17 entries

The BCGP21 entry gives "lines 12056–12072" and "lines 12966, 12991 and 13038", and the THORNE17 entry "line 8404": positions in a text extraction that a reader of the arXiv or published version cannot find. The theorem numbers and printed pages already given beside them suffice; the line numbers could go in a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 (sampled): `L(s,H¹(A)) = L(s, Π⊗|det|^(−3/2))`, `Λ(s)=±Λ(2−s)` via §AL.2.4.1 | central characters; centre of symmetry; Γ-factor | ω_π=|·|² gives ω_Π=|·|⁴, so Π⊗|det|⁻¹ has |·|^(4−4)=1; s−1/2=1/2 at s=1, so s↔2−s; h^(1,0)=h^(0,1)=2 gives Γ_ℂ(s)² | agrees with AL.2.4.1 (`Λ(s,π)=εΛ(1−s,π∨)`, entire for n≥2; here n=4) | none |
| §0.1 uniqueness of the isobaric sum via §AL.3.7.2 | cuspidal GL₄ witness against E₁×E₂ (r=2) | exponents (1−4)/2=−3/2 and (1−2)/2=−1/2; multisets of sizes 1 and 2 differ, AL.3.7.2 determines the multiset | r≥2 excluded, as stated | none |
| §0.1 exterior powers via §§AL.4.2.1, AL.4.2.3 | partitions 4, 2+2, 3+1, 2+1+1, 1⁴; i=0..4 | binom(4,i)=1,4,6,4,1; ∧² ranks: 6; 1+4+1; 3+3; 1+2+2+1; 6 pairs; AL.4.2.3 counts 2-subsets of 4 = 6 | consistent; shifts (1−n_i)/2 per constituent are in AL.4.2.3 | none |
| §7.3 agreement of two GL₄ representations via §AL.3.7.2 | Euler factors equal at almost every place | AL.3.7.2: equal unramified components a.e. ⇒ same cuspidal multiset ⇒ isomorphic; type count 34−2=32 | supports the step as written | none |
| Supplier contract paragraph (line 1195) | each id against its heading | AL.3.7.2, AL.4.2.1, AL.4.2.3 match; "AL.2" paired with AL.2.4's title | C02 | small correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes, head and main | yes: almost-everywhere equality determines the cuspidal multiset with twists | changed |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.3 | yes | yes: exterior-power factors after an established transfer, with the `(1−n_i)/2` shifts | changed |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied local parameter comparisons, Weil–Deligne normalization | changed |
| §0.1 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes | headings 5.0a, 5.6, 6.10 present (6.10: compatible system of an abelian variety) | unchanged |
| §0.1 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes (layer; units R28.4.1–) | isogeny theorem layer | unchanged |
| §0.1 | AbelianSchemesAndArithmeticModuli A5.7 | yes | degree-one realization conventions | unchanged |
| §0.1 | EllipticCurveModularity R29.6 | yes (Layer R29.6) | modularity and continuation | unchanged |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | rank-four transfers | unchanged |
| §0.1 | ModularityAndLanglandsExtensions §1.11 | yes | Ramakrishnan tensor product GL₂×GL₂→GL₄ | unchanged |
| §0.3 | AutomorphicLFunctionsAndLocalFactors AL.2.4.1 | yes, head and main | yes: completed standard function, functional equation, entire for n≥2 | changed; title is AL.2.4's (C01) |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | yes | ordinary weight-two representation, pure monodromy upgrade, compatibility at p | unchanged |
| §0.3 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | yes | GSp₄–GL₄ transfer for general type | unchanged |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 | yes | general type and transfer; Arthur classification; reducibility outside general type | unchanged |
| §0.3 | AutomorphicFormsOnReductiveGroups §§2.3–2.7 | yes | real induction through globalization | unchanged |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | yes | recognition on a dense subset | unchanged |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10; FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | as above | unchanged |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes: two isobaric representations with the same unramified components are isomorphic | changed |
| §7.3 | SatoTateGroups §§8.7, 9.7–9.8 and 9.10 | yes | Galois endomorphism type, dimension-2 dictionary, realizability, Banaszak–Kedlaya | unchanged |
| §7.3 | SerreModularityByCompatibleSystems `S7/regular-compatible-systems` | yes | regular compatible systems, Theorem 10.1(i) | unchanged |
| §7.3 | AutomorphicGaloisRepresentations §§3.7 and 3.11 | yes | Carayol's theorem; representation dictionary | unchanged |
| §7.3 | EllipticCurveModularityPartIIGL2TypeAbelianVarieties §3.6 | yes | modularity of GL₂-type abelian varieties | unchanged |
| §7.3 | ModularityAndLanglandsExtensions §§1.9 and 1.11 | yes | odd Artin; Ramakrishnan | unchanged |
| §7.3 | NeronModelsAndSemistableAbelianVarieties §6.10; EllipticCurveModularity R29.6; FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | as above | unchanged |

- Source locators checked against the text: 7 for the sampled §0.3, all in BCGP25 (Theorem A, pp. 2–3, line 100; Definition 1.8.16 and Theorem 1.8.17, p. 13, lines 636 and 641; Remark 1.8.20, p. 14, line 679; §1.8.22, p. 15, line 704; Definition 1.8.25 and Remark 1.8.26, §1.8.24, p. 16, lines 750 and 758); all hold. The other fourteen sampled targets lie outside the changed and affected passages.
- Library declarations opened: none; the change touches no library name and `Suggested.lean` has no declaration.
- Cross-roadmap citations resolved: 4 changed ids (AL.2.4.1, AL.3.7.2, AL.4.2.1, AL.4.2.3) read in full at this head and found under the same ids on main; 27 unchanged ids of the three touched Needs lines resolved to their headings.
- Record: no layer, heading or Lean declaration removed, renumbered or retitled; 6 insertions and 6 deletions, all in `README.md`.
- Dependency check: `depcheck: 52 roadmaps, 206 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed on this head, the targeted build included; `Suggested.lean` is unchanged and states no declaration, so the elaboration and the one-tactic probe had nothing new to test and were not repeated.
- Pull request text: the title and the first bullet describe this folder's change; the remaining bullets concern other folders. No file outside the pull request's own roadmap folders changes.
- Downstream use: not repeated (a review of a change; the change alters no statement).

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII; nothing shared (each names this roadmap as a consumer; isobaric strong multiplicity one and the exterior-power factors are owned by AutomorphicLFunctionsAndLocalFactors). The other open pull request that touches files of this pull request conflicts in other folders only, not in this one.

Source independence: changed passages only: 6 passages compared with 1 source (BCGP25 §§1.8.22–1.8.26), none shared (the changed text is citations); largest share BCGP25, 174 of 213 source mentions; contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni (2025), building on their potential modularity paper (2021) and on the genus-2 Sato–Tate classification of Fité–Kedlaya–Rotger–Sutherland (2012); README statement of purpose and BCGP25 §1.1.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources: BCGP25 (arXiv 2502.20645v1, read; preprint) with BCGP21 (arXiv 1812.09269v3, read; cited by the README as the 2021 potential-modularity paper); venues not re-verified at publishers in this review of a change. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
