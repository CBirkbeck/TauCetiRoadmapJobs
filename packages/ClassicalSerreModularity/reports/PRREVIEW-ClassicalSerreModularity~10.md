# Review of ClassicalSerreModularity (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `66d1f26`. Accepted: the folder is identical to the head the previous review read, and the seven headings that cut R27.1 and R33.1 at their existing targets, with the three citations retargeted to §R27.1.3, were checked again against the sources, against the suppliers as they are on `main` now, and by the build. The sampled locators of the five targets under the new headings are exact in the texts the README cites, and every supplier citation of the seven sections resolves to a section that states what is used. One small correction, on untouched text ([SW01], Lemma 2.2), carries over; nothing blocks, and one licence question is left for the human reviewers.

## C01 — Untouched text: README, I.1 (`I.1/residually-irreducible-ordinary-lifting`), line 337: [SW01]'s Lemma 2.2 has no printed proof; the bound the sentence attributes to that proof is stated just before the lemma

A reader who opens [SW01] at Lemma 2.2 to see the estimate that fails over CM fields looks for a proof that is not printed. The source states the bound `≤ d/2` on the `ℤ_p`-rank of the part where `Gal(F′/F)` acts non-trivially, citing Waldschmidt, in the paragraph before the lemma, and calls the lemma a simple consequence of it and of the preceding description of dihedral deformations (`SW01` lines 241–246). The README says "Lemma 2.2, whose printed proof bounds, through Waldschmidt's theorem, the `ℤ_p`-rank". Would read exactly: "Lemma 2.2, which rests on the bound, stated just before it through Waldschmidt's theorem, of the `ℤ_p`-rank …". The change does not touch this line, so the repair belongs to a separate pull request.

## Previous review

- No finding was open. C01 (untouched text, line 337, where [SW01] states the bound behind its Lemma 2.2): not repaired; the line is unchanged and outside this change, so it stays C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Good-dihedral primes (§R27.1.1) | [KW-I] Definition 2.1 (`KW-I` lines 171–184); `p = 7, q = 241, N = 9·241²`; `p = 2, q = 41, t = 7` | 241 ≡ 1, 1, 1, 3 mod 8, 3, 5, 7; `Q(9) = 3`, bound 7; 7 ∣ 42, 7 ∤ 40, 7 > max(1, 5, 2); `ψ^41 = ψ⁻¹` | conditions equal the source's; Checks true |
| Lemma 6.3 (§R27.1.2) | [KW-I] Lemma 6.3 and proof (lines 472–506); `t` odd | `t ∣ q+1` and `t ∣ q−1` give `t ∣ 2`: impossible; `A₅` element orders 1, 2, 3, 5 < `t` | (i), (ii) and the outline agree with the source |
| Lemma 8.2 (§R27.1.3), cited by the three changed lines | [KW-I] Lemma 8.2, remark, proof (lines 739–766); [DP] Lemma 1.15 (lines 418–428); `p = 5, q = 409` | 409 ≡ 1, 1, 4 mod 8, 3, 5; `−1 = 2²` mod 5; `ρ̄(c)` eigenvalues 1, −1, so `ρ̄(Frob_q)` has α, −α, trace 0 | hypotheses and (i)–(iii) agree with both sources |
| `lemma_8_2` (Lean, unchanged) | read against §R27.1.3 | `p % 4 = 1`, open kernel, non-solvable range, `IsConj φ c`, `det ρ(c) = −1`; conclusion `∃ δ > 0` with Dirichlet density | equals the README; an existential over a density, no one-tactic closure |
| Dickson collection (§R27.1.4) | [KW-I] §6, Lemmas 6.1, 6.2 (lines 431–470); `ρ̄|G_{ℚ(μ_p)}` reducible | scalar restriction gives cyclic projective image, so reducible; else stabiliser of index 2: induced from the quadratic subfield | four statements agree; 6.2(i) for dihedral image as in the source |
| Rank-two irreducibility (§R33.1.1) | [BLGGT] §2.1 (line 1473, printed p. 32); Theorem 5.5.2 (line 3787, printed p. 81); `ψ₁ ⊞ ψ₂` | source: every rank, density-one set of `l`, extreme regularity; README: rank 2, every `ℓ`, direct proof | locators exact; the README claims no more of the source than it states |
| Twist-two vanishing (§R33.1.3) | [Pan] proof of Lemma 7.4.15 (lines 5337–5351, printed pp. 119–120); `L = ℚ, p = 3, S = {3, 7, ∞}` | `lim¹` of finite groups 0 and `H³(𝒪/πⁿ(2)) = 0`, so `H³(𝒪(2)) = 0`; `ℤ₃/(7−1) = ℤ/3` | route sound; Check true; Pan quotes Lichtenbaum for places above `p`, as the README says |
| `soluble_prescribed_completions` (headline, unchanged) | `K = D = ℚ, S = {∞}, L = ℂ` | `E = ℚ(i)`: `ℝ ⊗ ℚ(i) ≅ ℂ`, `n = 1`, group `ℤ/2` soluble | equals README I.0 |
| Line 337 (C01) | [SW01] paragraph before Lemma 2.2 (lines 241–246) | bound `≤ d/2` printed before the lemma; no proof follows the lemma | README's "printed proof" is not there |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R27.1.1 | ArithmeticGaloisRepresentations Layers 2, 3, 4 | main and head, its README lines 1104, 2155, 2747 | yes | inertia, Artin conductor, residual images |
| §R27.1.1 | AlgebraicModularFormsAndSerreWeights R15.4 | main and head, Layer 4 (line 930) by its identifier sentence (line 1693) | yes | local Serre weight |
| §R27.1.2 | ArithmeticGaloisRepresentations Layers 2, 3, 4 | main and head | yes | decomposition groups, conductor for `Q(N/q²)`, Dickson |
| §R27.1.3 | ArithmeticGaloisRepresentations Layers 3, 4 | main and head | yes | unramifiedness, oddness, Dickson |
| §R27.1.3 | Chebotarev Layer 10 | `Completed/Chebotarev`, linked anchor | yes | Dirichlet-density Chebotarev |
| §R27.1.4 | ArithmeticGaloisRepresentations Layer 4 | main and head | yes | Dickson and the characteristic-two statement |
| §R27.1.4 | GL2AutomorphicRepresentationsAndTransfer R17.5, R17.6 | main and head, lines 2539, 2810 | yes | solvable Artin representations; characteristic two |
| §R27.1.4 | SerreWeightAndLevelOptimisation Layer 5 | main and head, line 1131 | yes | exact weight and level |
| §R27.1.4 | AlgebraicModularFormsAndSerreWeights R15.4 | main and head | yes | weight recipe for Lemma 6.2(ii) |
| §R33.1.1 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6 | main and head, lines 330, 1365, 2164 | yes | §AG2.0.8 good-place attachment; §AG2.3.1 existence; §AG2.6.3 de Rham at `ℓ`; §AG2.6.6 the hypothesis |
| §R33.1.1 | AutomorphicGaloisRepresentations §3.13 | main and head, line 1849 | yes | de Rham characters are algebraic Hecke characters |
| §R33.1.1 | AutomorphicLFunctionsAndLocalFactors AL.3 | main and head, line 1227; §AL.3.7.2 at 1595 | yes | strong multiplicity one for isobaric sums |
| §R33.1.1 | ArithmeticGaloisRepresentations Layer 5 | main and head, line 3076 | yes | recognition by Frobenius polynomials |
| §R33.1.2 | AutomorphicFormsOnReductiveGroups §§7.4–7.6 | main and head, lines 1248–1300 | yes | algebraic modular forms |
| §R33.1.2 | HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5, H6.9, R18.3 | main and head, lines 1351–1506, 2770 | yes | torsion moduli, input export, definite forms |
| §R33.1.2 | AutomorphicGaloisRepresentations §§6.8–6.12, §6.9 | main and head, lines 2843–2944 | yes | Hecke determinant, reconstruction, quaternionic tower |
| §R33.1.2 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6 | main and head | yes | as for §R33.1.1 |
| §R33.1.2 | EndoscopicTransferAndUnitaryTraceComparison §§13.1, 13.4 | main and head, lines 4936, 4996 | yes | weak unitary base change |
| §R33.1.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | main and head, lines 156, 1396 | yes | determinant laws, reconstruction |
| §R33.1.2 | GlobalGaloisDeformations R04.5–R04.6, Layer G7 | main and head, lines 770, 1301, 1760 | yes | Taylor–Wiles data, polarized problems |
| §R33.1.2 | LocalGaloisDeformationRings §§3.1–3.10 | main and head, lines 2347–2502 | yes | potentially semistable rings |
| §R33.1.3 | AnabelianGeometryAndNonabelianChabauty §7.0 | main and head, line 8379 | yes | rational degree two vanishes for `k ≥ 2`; inflation isomorphism for finite `T ⊇ T₀` |
| §R33.1.3 | ArithmeticGaloisDuality §R02.1.2 | main and head, line 164 | yes | Tate's inverse-limit theorem; long exact sequences |
| §R33.1.3 | ArithmeticGaloisDuality §R02.4.4 | main and head, line 3136 | yes | finiteness; `cd_ℓ(G_S) ≤ 2` for odd `ℓ` |

- Source locators checked against the text: 12 in 5 sources ([KW-I] Definition 2.1, pp. 4–5; §8.2 Remark 2, p. 15; Lemma 6.1, p. 10; Lemma 6.2, p. 11; Lemma 6.3, p. 11, proof of (i), p. 12; Lemma 8.2 with remark and proof, pp. 17–18; [DP] Lemma 1.15, p. 9; [BLGGT] §2.1, p. 32 and Theorem 5.5.2, p. 81; [Pan] proof of Lemma 7.4.15, pp. 119–120; [SW01] Lemma 2.2). [KW-I] was read in the authors' preprint the README links, whose printed pages are the README's. The other ten sampled targets lie in Layer I, which the change neither touches nor affects.
- Library declarations: none opened anew; the change adds no declaration name and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: every citation of the seven new sections (table above), on `main` at e744d6a and at this head; the consumer citations of the new ids in SerreModularityByCompatibleSystems (its README lines 174, 181, 399) pair each id with the matching label.
- Record: the README at `66d1f26` against this head: no layer or item removed, retitled or renumbered; seven headings added; no text moved; `main` has not changed the folder since the merge base.
- Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks, rerun on this head: all pass except the folder-boundary count set aside below. The 87 files the pull request changes are all READMEs of the folders it names.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else.
- Pull-request text: for this folder the description says "ClassicalSerreModularity: R27.1 → 4, R33.1 → 3", which is what the head shows (four and three sections, text not moved, single-section citations retargeted).

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared in the sections this change touches: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by them. The other open change to this folder (#5417) adds one line to `metadata.toml` and merges cleanly with this head.

Source independence: changed passages only; the change adds seven headings and retargets three citations, with no new prose. The five sampled sections under the new headings and line 337 were read beside their sources: 9 passages, 5 sources ([KW-I], [DP], [BLGGT], [Pan], [SW01]), none shared beyond forced lists of groups and congruences. Largest share of the README's locators: [KW-II], 12 of 56 keyed locators counted. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

## Not verifiable

- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The downstream-use check is not run in a review of a change, and the one-tactic probe was decided by reading the two unchanged statements.

Automatic checks set aside as false positives: the folder-boundary check counts the 86 other roadmap folders this pull request revises as changes outside the folder, although they are the pull request's own and nothing else changes; the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483), since that roadmap's identifier sentence maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the abelian pro-`p` Galois group attached to `F′` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References, lines 779 and 783). [KW-I] was read from the former; the sources service gives `msp.org` no licence class, so [Ri] was not read.
