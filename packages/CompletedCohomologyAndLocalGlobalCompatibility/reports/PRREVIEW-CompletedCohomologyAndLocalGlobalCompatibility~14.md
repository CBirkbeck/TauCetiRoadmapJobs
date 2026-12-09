# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `a0d9a08`. I checked the four new sections §§5.9–5.12, the new needs entry of §5.3, the new supplier contract for ReductiveGroups, the sentences added to the Layer 5 dependencies and the downstream consumers, the new Nakamura reference and the fifteen lines that only gained code spans, against EP, CEGGPS, BHS (author version) and Nakamura at their locators. The previous review's finding (§5.11 at p = 2) and its two small corrections are repaired, and no finding remains. There is one small correction, on the route to reducedness in §5.10(1) for tests whose representations have nonzero monodromy, and no format note; it does not block. One licence question about a linked journal PDF is left to the human reviewers.

## C01 — §5.10(1) is stated for every smooth test, but the two sources it rests on prove reducedness only where the generic fibre is regular

An implementer who follows the cited proofs is stuck for a test such as the Steinberg test of the third Check. §5.10 says the statement "rests on CEGGPS Lemmas 4.17(1) and 4.18 and on the proof of EP Theorem 5.3". CEGGPS proves reducedness of the faithful quotient, in the proof of Lemma 4.17(1) (p. 63–64; CEGGPS line 2608), from the regularity of the potentially crystalline generic fibre. EP's proof of Theorem 5.3 (EP line 1149) treats only its principal-series and minimal-stratum supercuspidal tests, for which every point is potentially crystalline. For a test V with some π, `Hom_H(V, π) ≠ 0`, of nonzero monodromy, the relevant potentially semistable generic fibre is not regular where crystalline and non-crystalline components meet, so that step does not transfer.

The statement itself holds, by a different last step. As in CEGGPS's proof, the finite-level Hecke algebras are reduced and O-torsion free with potentially semistable points of finitely many inertial types, so the action factors through a reduced, O-flat, equidimensional potentially semistable quotient of `R_∞`. The module `M_{∞,H}(ξ°⊗Θ)` is finite free over `S_∞` (CEGGPS Lemma 4.18, first paragraph of the proof, which uses only projectivity over `S_∞[[K]]`), hence maximal Cohen–Macaulay over that quotient, so its annihilator has only minimal associated primes, and at a minimal prime a reduced ring is a field: the faithful quotient is reduced. One sentence in §5.10 saying that reducedness for tests with `N ≠ 0` is obtained this way (with the equidimensionality of potentially semistable rings from LocalGaloisDeformationRings §3.4, already on the needs line) would give the route. I did not open Kisin's paper for the equidimensionality statement.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.9 capture ⇔ zero common kernel | M = O/ϖ trivial action; M = O, K = 1 | O/ϖ: common kernel = O/ϖ ≠ 0, not captured; O → E injective, kernel 0, captured | agrees with EP Definition 2.1, Lemmas 2.2, 2.4 (EP lines 228–253) | none |
| 5.9 theorem | 𝐆 trivial; 𝔾_m at p = 2; Res GL_n | trivial group: split reductive of rank 0; 𝔾_m: kernel ∋ [3]−[1] ≠ 0 for trivial character; r+1 group elements into E^r have a relation | EP Proposition 3.1 (line 571) has the same hypotheses | none |
| 5.9 Check, finite sets of characters | r characters z^m | Hom to each contragredient is one E-line; O^(r+1) → E^r has nonzero kernel; O[[ℤ_p^×]] has infinite rank | true | none |
| 5.10(1) | V = 0; pcris type; Steinberg test | zero ring reduced; pcris: regular fibre (CEGGPS p. 64); N ≠ 0: fibre not regular, MCM over reduced equidimensional ring gives reduced | true; cited proofs cover pcris and EP's tests only | C01 |
| 5.10(2)–(3) | H = K, V = σ(τ); n = 2 Steinberg | CEGGPS Theorem 3.7: contains σ(τ) ⇔ type τ and N = 0; St_G^{K(1)} = functions on ℙ¹(k_F)/constants, dimension q, N ≠ 0 | Checks true | none |
| 5.10 normalisation | r_p | CEGGPS §1.8, p. 13: r_p(π) = rec_p(π ⊗ \|det\|^((1−n)/2)) | as cited, pp. 12–14 | none |
| 5.11 prime range | p = 2; p odd dividing n | author version Notations (p. 5, BHS line 175): p > 2; README: p odd, p may divide n | repaired (previous R01) | none |
| 5.11 dimensions | n = 1; n = 2, d = 1; n = 3, d = 1 | 1+d and relative 0; 7 and 7−4 = 3 = 4+1−2; 15 and 15−6 = 9 = 9+3−3 | n²+dn(n+1)/2 − n(d+1) = n²+dn(n−1)/2 − n | none |
| 5.11 regular locus | δ₁ = δ₂; BHS §2.2 p. 7 | ratio 1 = x⁰ excluded; BHS excludes x^(−i) and x^(1+i)\|x\|_K, i ≥ 0 componentwise | agrees with README's two forms | none |
| 5.11 conclusions | BHS Théorème 2.6 (p. 8) | (i) equidimensional, n²+[K:ℚ_p]n(n+1)/2; (ii) open and dense; (iii) smooth, ω′ smooth | as stated | none |
| 5.12 | n = 1; ε ⊕ 1 at F = ℚ_p; End(r̄) ≠ k | no pairs: benign; ratio p^(±1), f = 1: excluded; proof of Lemma 4.2 uses framed rings only (NAK14 lines 1288–1345) | true; repaired (previous C01) | none |
| 5.12 benign = NAK14 Definition 2.8 | three conditions | α_i ≠ α_j, p^(±f)α_j; strict weights; W_{τ,i} has weights k_1..k_i for all τ | agree | none |
| 5.3 needs line | proof step 1 | step uses EP Proposition 3.1 = §5.9; line now lists §5.9; §5.9 needs only ReductiveGroups §10B: no cycle | repaired (previous C02) | none |
| Supplier contract 9 | ReductiveGroups §10B on main | §10B: simples classified by X⁺, absolute simplicity, End = k for split G | matches | none |
| Downstream consumers sentence | consumers at this head | Part II: §5.9 in §3.1; §5.10 in §§3.2, 5.3, 5.4, 6.5; §5.12 in §6.1; Trianguline: §5.11 in §§7.1, 7.4, 8.2–8.4, 8.6 | correct | none |
| 4.4 (sampled; code spans only) | proof step 3 | EM11 Proposition 6.5.2 (line 4661): ρ(𝔭)° ⊗ π(𝔭)° ≅ F_{Σ₀}(M(𝔭)_O); Theorem 6.4.20 (line 4645) | unchanged in meaning | none |
| Fifteen code-span lines | §§1.0, 2.1, 2.5, 4.1, 4.3, 4.4, 4.7, 6.3 | 15 lines; each differs from the merge base only by backticks | form only | none |
| Headline theorems (unchanged) | `Suggested.lean` | declares nothing; elaborates with no output | unchanged | none |

- Previous review: R01 repaired (§5.11 "Let p be odd … the case p = 2 is not stated here"); C01 repaired ("does not use the paper's standing assumption that `End(r̄) = k`"); C02 repaired (§5.9 on the needs line of §5.3); N01 repaired (supplier contract 9); N02 repaired (no TeX-style brace remains outside a code span or fenced block); its question on §5.10(1) is C01 above.
- Source locators checked against the text: 19 (EP Definition 2.1, Lemmas 2.2 and 2.4, Proposition 3.1, Theorem 5.1 with proof, Theorem 5.3 with proof; CEGGPS §1.8, Theorem 3.7, Lemmas 4.14, 4.17, 4.18 with proofs; BHS author version Notations, §2.2, Définition 2.4, Remarque 2.5, Théorème 2.6; NAK14 Notation, Definition 2.8, §3.2, Lemmas 4.1–4.2 with proof; EM11 Proposition 6.5.2 and Theorem 6.4.20). The Notations paragraph of arXiv:1411.7260v2 fixes a prime without "p > 2" (its introduction has it); the README links the author version, where the locator is exact.
- Library declarations opened: none (the change adds no Lean; the `#check @name` comparison is vacuous for a file with no declarations).
- Cross-roadmap citations resolved: 14 on main (ReductiveGroups §10B; LocalGaloisDeformationRings §§1.1, 3.4; PhiGammaModulesAndIwasawaCohomology §§1.1, 1.2, 7.1, 7.5; SmoothRepresentationsOfLocalGroups §§SR.5.1–SR.5.3) and the consumers' citing sections at this head.
- Dependency check: `depcheck: 37 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: its sentences about this folder (four new units, the §5.3 needs line, fifteen code-span lines in the eight sections named, ReductiveGroups as a first-time supplier, §5.11 for odd p only, 31 README files) agree with the head. Two other open pull requests conflict with this one only in other folders' files.
- Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII; the capture theorem, the smooth-test quotients, the local framed trianguline variety and local benign density are owned here only (PadicLocalLanglandsForGL2Qp's benign density is the n = 2, F = ℚ_p statement on the full framed space, a different statement).

Downstream use: TriangulineVarietyAndItsLocalModel's local X_tri, 6 clauses: finite K → §5.11; n ≥ 1 → §5.11; every r̄ → §5.11; p odd → §5.11 (p = 2 declared unsupplied in the consumers sentence); X^□ → LocalGaloisDeformationRings §1.1; saturated triangulations → PhiGammaModulesAndIwasawaCohomology §7.5.

Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §6.1 local benign density, 5 clauses: every F and p → §5.12; every r̄ → §5.12; regular Hodge type → §5.12; framed crystalline ring → LocalGaloisDeformationRings §3.4; benign → §5.2a.

Source independence: changed passages only: 10 passages compared with 4 sources (EP, CEGGPS, BHS, NAK14); no wording shared beyond the forced hypothesis phrase of EP Proposition 3.1 (an affine group scheme of finite type whose generic fibre is split connected reductive); largest share of the new locators CEGGPS and BHS, 3 each of 9; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016), Emerton–Paškūnas (2020), Tung (2021) and Pan (2022); the new §§5.9–5.12 are inputs of Emerton–Paškūnas's density theorems and of Breuil–Hellmann–Schraen's trianguline variety (2017). This rests on the README's summary and on EP §5.

## Not verifiable

- NAK14's printed pages 120–122 for Lemma 4.2: read in arXiv:1104.1760v4, where the lemma and its proof are on pp. 33–34; the journal PDF the README links was not read.
- The equidimensionality of potentially semistable deformation rings (Kisin) used in C01's route: the text was not opened; the correction does not rest on its locator.

Automatic checks set aside as false positives: the signature-extraction probe, which failed on a line it built from a word of the module docstring (the file declares nothing and elaborates cleanly).

## Source issues

- none

## For the human reviewers

- Licence: the References entry for NAK14 (README.md, last entry) links the journal's PDF on www.ms.u-tokyo.ac.jp, a host not classified here; the arXiv version 1104.1760v4 was read instead.
