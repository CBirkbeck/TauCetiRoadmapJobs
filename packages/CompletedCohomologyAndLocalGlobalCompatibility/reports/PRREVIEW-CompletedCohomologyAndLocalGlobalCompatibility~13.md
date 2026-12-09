# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #4867 at bc16063)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 70 changed lines since `a0d9a08`. I checked the four new sections §§5.9–5.12, the sentences added to the Layer 5 dependencies and to the downstream consumers, and the new Nakamura reference against EP, CEGGPS, BHS and Nakamura at their locators. One finding: §5.11 states Breuil–Hellmann–Schraen's theorem on the framed trianguline variety for every prime, p = 2 included, but BHS prove it only for p > 2, and TriangulineVarietyAndItsLocalModel relies on the p = 2 case. There are also two small corrections, two format notes and one question for the author. One licence question about a linked journal PDF is left to the human reviewers.

## R01 (P2) — §5.11 states the framed trianguline variety theorem at p = 2, but BHS prove Definition 2.4 and Théorème 2.6 only for p > 2

TriangulineVarietyAndItsLocalModel uses §5.11 as its supplier for every finite K/ℚ_p, and its Conventions include p = 2. Its Layer 7–8 targets at p = 2 therefore depend on a case that no source cited here proves.

§5.11 (line 2406) says that "none of the hypotheses of §5.1 is imposed (p may divide 2n, and no globalisation is chosen)" and that "here only F, n and r̄ enter". Since 2 always divides 2n, this covers p = 2. The only source given is BHS, Definition 2.4 and Théorème 2.6. In the author version the README links, the Notations paragraph (p. 5, BHS line 175) fixes a prime p > 2 for the whole article, so §2.2 (Définition 2.4, p. 7; Théorème 2.6, p. 8) is stated under that assumption. The proof of Théorème 2.6 relies on Kedlaya–Pottharst–Xiao and on Hellmann's representability theorem, and the section does not say whether these hold at p = 2. The later local-model paper (arXiv:1702.02192v1, §3.7) recalls Th. 2.6 for an arbitrary prime but does not prove it.

The smallest repair is to write "p odd (p may divide n)" in §5.11's hypotheses and in its reference line, which matches BHS. Alternatively, keep every p and cite, with locators, a source that proves equidimensionality, Zariski-open density and smoothness of the regular locus, and smoothness of the full-character projection, at p = 2. The Checks of §5.11 (n = 1; n = 2 with F = ℚ_p) are not affected either way.

## C01 — §5.12 drops Nakamura's standing hypothesis End(r̄) = k without saying so

In §3.2 (arXiv v4, p. 15; NAK14 line 606) Nakamura assumes "for simplicity" that End_{F[G_K]}(V) = F, and this assumption holds for the rest of the paper, Lemma 4.2 included. §5.12 imposes nothing on r̄ and says only that the proof "imposes no condition on p". A reader who checks the locator will find this hypothesis and cannot tell whether the wider statement is supported.

It is supported. The proof of Lemma 4.2 (arXiv pp. 33–34) works on the framed crystalline space, using Kisin's framed local rings, Berger–Colmez families and the Henselian property of rigid local rings, and never uses End = F. One clause would settle it: "…and imposes no condition on p, nor uses the paper's standing assumption that End(r̄) = k".

## C02 — §5.3 does not list §5.9, which now supplies its capture step

§5.9 says it is "the capture of projective objects by algebraic representations of K used in §5.3, proof step 1". However, the *Needs:* line of §5.3 (line 2175) lists §§5.1, 5.2, 5.2a and other roadmaps, but not §5.9. A reader working back from §5.3 will not find the target that supplies its first step. Add §5.9 to that line. The forward reference creates no cycle, because §5.9 needs only ReductiveGroups §10B.

## N01 — ReductiveGroups is a new supplier but is missing from the supplier contracts

ReductiveGroups §10B appears in the *Needs:* line of §5.9 and in the Layer 5 dependencies, but not under `## Exact supplier contracts`. A line under "Further comparison inputs" would record it.

## N02 — Untouched text: TeX-style braces outside code spans in README.md

Untouched text, for a separate pull request. README.md has TeX-style superscript and subscript braces outside code spans in 19 places, for example `K₁^{pt}(N)` (lines 348, 795, 923), `π^{m,Em}_Σ` and `Π_{Σ_0}` (line 1494), `G_{ℚ_p}` (line 1601) and `π_p^{gen,Em}` (line 2533). Put them in code spans or write them in Unicode.

## Questions for the author

- In §5.10(1), how is the faithful test quotient shown to be reduced when some π with Hom_H(V, π) ≠ 0 has N ≠ 0, as for the Steinberg test in the third Check? CEGGPS Lemma 4.17(1) proves reducedness from the regularity of the potentially crystalline generic fibre (Kisin's Theorem 3.3.8). A potentially semistable generic fibre is not regular where its crystalline and non-crystalline loci meet (for example at ε ⊕ 1 in weight (0, 1)). I believe (1) still holds: M∞(ξ°⊗Θ) is maximal Cohen–Macaulay over a reduced equidimensional ring, so it has no embedded associated primes. If that is the intended route, would you say so? What stopped me: EP's proof of Theorem 5.3 treats only its principal-series and supercuspidal tests, and I did not have Kisin's paper at hand to confirm the potentially semistable ring properties needed.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.9 capture ⇔ zero common kernel | M = O/ϖ, trivial action | common kernel N = O/ϖ ≠ 0; taking N′ = N, every φ factors: both characterisations say "not captured" | agrees with EP Lemma 2.2 | none |
| 5.9, trivial 𝐆 | K = 1, M = O, family {E} | ker(O → E) = 0, so captured; O projective | Check true | none |
| 5.9, 𝐆 = 𝔾_m at p = 2 | trivial character; finitely many z^m; all z^m | kernel ⊇ augmentation ideal ∋ [3]−[1] ≠ 0; r+1 elements into E^r give nonzero kernel; all z^m: polynomials dense, kernel 0 | Checks true, consistent with theorem | none |
| 5.9 for Res GL_n | 𝐆 = Res_{O_F/ℤ_p} GL_n, E ⊇ embeddings | 𝐆(ℤ_p) = GL_n(O_F) = K; 𝐆_E ≅ ∏_τ GL_n split | matches EP Proposition 3.1 (arXiv p. 12) | none |
| 5.10, V = 0 | Θ = 0 | module 0; faithful quotient is the zero ring: reduced, torsion free, empty spectrum | Check true | none |
| 5.10, H = K, V = σ(τ) | CEGGPS Theorem 3.7 | contains σ(τ) ⇔ rec_p(π)\|I_F ≅ τ and N = 0; r_p is an unramified twist: same I_F, same N | Check true | none |
| 5.10, n = 2 Steinberg test | V = inflated St(k_F) | St_G^{K(1)} ≅ St(k_F), dimension q; r_p(St_G) has N ≠ 0, so (3) does not apply | Check true | none |
| 5.10(1) at the README's generality | pcris versus pst tests | CEGGPS uses a regular pcris fibre; pst fibre singular at ε⊕1; reducedness follows from no embedded primes | true; route unstated | Q1 |
| 5.11 dimensions, n = 1 | any F, d = [F:ℚ_p] | dim X^□ = 1+d = n²+dn(n+1)/2; dim T̂ = n(d+1) = 1+d; relative dimension 0 | Check true | none |
| 5.11, n = 2 and n = 3, d = 1 | formula | 4+3 = 7, 7−4 = 3 = 4+1−2; 9+6 = 15, 15−6 = 9 = 9+3−3 | n²+dn(n+1)/2 − n(d+1) = n²+dn(n−1)/2 − n | none |
| 5.11 regular locus | δ₁ = δ₂; BHS §2.2, p. 7 | ratio 1 = x⁰ excluded; BHS excludes x^(−i), x^(1+i)\|x\|_K for i ≥ 0, the README's two forms | agrees | none |
| 5.11 prime range | p = 2 | README: "p may divide 2n", so p = 2 included; BHS Notations, p. 5: p > 2 fixed | unsupported at p = 2 | R01 |
| 5.12, n = 1 | rank one | no eigenvalue pairs; the single refinement is noncritical, so every point is benign | Check true | none |
| 5.12, F = ℚ_p, n = 2, ε⊕1 | covariant D_cris | φ = p⁻¹ on D_cris(ε), 1 on trivial; ratio p^(±1), f = 1: excluded; at p = 2, r̄ = 1⊕1 | Check true | none |
| 5.12 hypotheses | NAK14 Notation; §3.2 | any prime p; standing End(V) = F, unused in the framed proof of Lemma 4.2 | holds; hypothesis unmentioned | C01 |
| 5.2a benign = NAK14 Definition 2.8 | three conditions | α_i ≠ α_j, p^(±f)α_j; strict weights; every refinement has weights {k₁,…,k_i}, i.e. noncritical | agree | none |
| Downstream consumers sentence | PartII and Trianguline at this head | §5.9 in PartII §3.1; §5.10 in §§3.2, 5.3, 5.4, 6.5; §5.12 in §6.1; §5.11 in §§7.1, 7.4, 8.2–8.4, 8.6 | correct | none |
| 5.3 proof step 1 | *Needs:* line 2175 | the step uses EP Proposition 3.1, now §5.9; the line lists §§5.1, 5.2, 5.2a only | dependency unlisted | C02 |
| Headline theorems (unchanged) | `Suggested.lean` | no declarations; elaborates with exit 0 and no warnings | unchanged | none |

- Source locators checked against the text: 26 (EP Definition 2.1, Lemmas 2.2 and 2.4, Proposition 3.1, Definition 3.17, Proposition 3.19, proof of Theorem 5.1, Theorem 5.3 and its proof; CEGGPS §1.8, Theorem 3.7, Lemmas 4.14, 4.17 and 4.18 with proofs; BHS Notations, §2.2, Définition 2.4, Remarque 2.5, Théorème 2.6 and diagram (2.1); NAK14 Notation, §3.2, Definition 2.8, Lemmas 4.1–4.2 with proof; the local-model paper of BHS, §3.7).
- Library declarations opened: none needed (`Suggested.lean` is unchanged and declares nothing; the `#check @name` comparison is vacuous).
- Cross-roadmap citations resolved: 22 (on main: ReductiveGroups §10B; LocalGaloisDeformationRings §§1.1, 3.4; PhiGammaModulesAndIwasawaCohomology §§1.1, 1.2, 7.1, 7.5; SmoothRepresentationsOfLocalGroups §§SR.5.1–SR.5.3; the gap contracts of CompletedCohomologyAndLocalGlobalCompatibilityPartII and TriangulineVarietyAndItsLocalModel; at this head: their citing sections listed in the table).
- Dependency check: `depcheck: 48 roadmaps, 203 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: TeX-style syntax in 19 untouched lines (N02); changes outside the folder are the pull request's other roadmap folders. Elaboration of `Suggested.lean`: exit 0, no output.
- Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII. The capture theorem, the smooth-test quotients, the local framed trianguline variety and local benign density are owned here; the two consumers asked this roadmap for them by name. PadicLocalLanglandsForGL2Qp's benign density (n = 2, F = ℚ_p, full framed space) is a different statement.

Downstream use: TriangulineVarietyAndItsLocalModel's local X_tri, 6 clauses: every finite K → §5.11; every n ≥ 1 → §5.11; every r̄ → §5.11; every p → no provider at p = 2 (R01); X^□ → LocalGaloisDeformationRings §1.1; saturated triangulations → PhiGammaModulesAndIwasawaCohomology §7.5.

Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §6.1 local benign density, 5 clauses: every F and p → §5.12 (NAK14 Notation); every r̄ → §5.12 (C01); regular Hodge type → §5.12; framed crystalline ring → LocalGaloisDeformationRings §3.4; benign → §5.2a.

Source independence: changed passages only: 11 passages compared with 4 sources (EP, CEGGPS, BHS, NAK14); no wording shared beyond forced hypothesis phrases ("affine group scheme of finite type over ℤ_p", "split connected reductive group"); largest share of the new locators CEGGPS, 6 of 19; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016), Emerton–Paškūnas (2020), Tung (2021) and Pan (2022); the new §§5.9–5.12 are inputs of Emerton–Paškūnas's density theorems and of Breuil–Hellmann–Schraen's trianguline variety (2017). This rests on the README's summary and EP §5.

## Not verifiable

- NAK14's printed pages 120–122 for Lemma 4.2: I read arXiv:1104.1760v4, where Lemma 4.2 and its proof are on pp. 33–34. The sources service could not classify the host of the journal PDF the README links.
- Kisin's properties of potentially semistable deformation rings (regularity of the generic fibre), which Question 1 concerns: the text was not in the sources cache, and the review did not cite it as a required change.

Automatic checks set aside as false positives: the files changed outside this folder, which are the pull request's other roadmap folders, each reviewed on its own; and the signature-extraction probe, which failed on a `#check` line it built from a word of the module docstring (the file declares nothing and elaborates cleanly).

## Source issues

- none

## For the human reviewers

- Licence: the References entry for NAK14 (README.md, last entry) links the journal's PDF on www.ms.u-tokyo.ac.jp, a host the sources service could not classify. The arXiv version 1104.1760v4 was read instead.
