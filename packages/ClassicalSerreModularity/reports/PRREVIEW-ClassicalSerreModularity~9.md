# Review of ClassicalSerreModularity (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `66d1f26`. Accepted: the seven new headings cut R27.1 and R33.1 at their existing targets without moving or rewording any text, every supplier citation in the seven new sections resolves on `main` and at this head to a section that states what is used, and the three citations retargeted to §R27.1.3 name Lemma 8.2 as intended. One small correction, on untouched text (where [SW01] states the bound behind its Lemma 2.2), carries over from the review of the roadmap's addition; nothing blocks, and one licence question about two source hosts is left for the human reviewers.

## C01 — Untouched text: README, I.1 (`I.1/residually-irreducible-ordinary-lifting`), line 337: [SW01]'s Lemma 2.2 has no printed proof; the bound the sentence attributes to that proof is stated just before the lemma

A reader who opens [SW01] at Lemma 2.2 (p. 191) to see the estimate that fails over CM fields looks for a proof that is not printed. The source states, citing Waldschmidt, that the `ℤ_p`-rank of the part on which `Gal(F′/F)` acts by `−1` is at most `d/2` in the paragraph before the lemma, and gives the lemma as a simple consequence of that bound and the preceding description of dihedral deformations (`SW01` lines 241–246). The README says "Lemma 2.2, whose printed proof bounds, through Waldschmidt's theorem, the `ℤ_p`-rank". Would read exactly: "Lemma 2.2, which rests on the bound, stated just before it through Waldschmidt's theorem, of the `ℤ_p`-rank …". The change does not touch this line, so the repair belongs to a separate pull request.

## Previous review

- C01 (the README did not say that GL2ModularityLifting §1.7 is `I.0/soluble-totally-real-base-change`): repaired. Line 717 reads "GL2ModularityLifting §1.7 (Clozel–Harris–Taylor's Lemma 4.1.2 for a number field, with prescriptions at the archimedean places) is `I.0/soluble-totally-real-base-change` in its general form … This target is owned here."
- N01 (the bound stands before Lemma 2.2 of [SW01], not in its proof): not repaired. Line 337 still reads "Lemma 2.2, whose printed proof bounds". The line is untouched by this change, so it is C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Lemma 8.2 (§R27.1.3), the target the three changed lines cite | [KW-I] Lemma 8.2 (`KW-I` lines 619–644); [DP] Lemma 1.15, p. 9; `p = 5, q = 409`; `p = 13, q = 406561` | 409 ≡ 1, 1, 4 mod 8, 3, 5; 406561 prime, ≡ 1 mod 8, 3, 5, 7, 11, ≡ 12 mod 13; −1 = 2² mod 5, = 5² mod 13 | hypotheses and three conditions agree with both sources; worked example and Checks true |
| Lemma 8.2, consequences at `q` | `c` of order 2 with `det ρ̄(c) = −1`, `p` odd | eigenvalues of `ρ̄(c)`: 1, −1, so `ρ̄(Frob_q)` has α, −α, trace 0; `χ̄_p(Frob_q) = q = −1` in `𝔽_p` | true over `𝔽̄_p` (α may lie in `𝔽_{p²}`) |
| `lemma_8_2` (Lean, unchanged) | elaborated type; one-tactic probe with `simp`, `rfl`, `infer_instance`, `aesop`, `trivial` | binders: prime `p`, `p % 4 = 1`, open kernel, non-solvable range, `IsConj φ c`, `det ρ(c) = −1`; every tactic fails | equals README §R27.1.3; not padding |
| Good-dihedral primes (§R27.1.1) | `p = 7, q = 241, N = 9·241²`; `p = 2, q = 41, N = 41², t = 7` | 241 ≡ 1, 1, 1, 3 mod 8, 3, 5, 7: fails at `s = 7`; 7 ∣ 42, 7 ∤ 40, 7 > max(1, 5, 2), 41 ≡ 1 mod 8 | Checks true |
| Lemma 6.3 (§R27.1.2) | [KW-I] Lemma 6.3 and proof (`KW-I` lines 391–417); `t = 7` | `A₅` has element orders 1, 2, 3, 5, so `t = 7` excludes it; `t ∤ q − 1` makes `ρ̄|D_q` irreducible | (i) and (ii) agree with the source |
| Dickson collection (§R27.1.4) | [KW-I] §6 (lines 350–386); `𝔽₄`; `p = 5, 7` | `g` of 2-power order: `(g−1)² = 0`, so `g² = 1`; `|PGL₂(𝔽₄)| = 60`, Borel 12; weights 3, 4 and 4, 5 | agrees; Lemma 6.2(i) stated for dihedral image, source for solvable: weaker, true |
| Rank-two irreducibility (§R33.1.1) | [BLGGT] §2.1, p. 32 (lines 1473–1475); Theorem 5.5.2, p. 81; `ψ₁ ⊞ ψ₂` | source: density-one set of `ℓ`, any rank, extreme regularity; README: every `ℓ`, rank 2, via §3.13 and AL.3.7.2; isobaric sum: reducible, not cuspidal | locators exact; route sound; Check true |
| Twist-two vanishing (§R33.1.3) | [Pan] proof of Lemma 7.4.15, pp. 119–120 (lines 5337–5351); `L = ℚ, p = 3, S = {3, 7, ∞}` | Pan: totally real `F′`, Lichtenbaum 9.6, places above `p`; residue `H¹(𝔽₇, ℤ₃(1)) = ℤ₃/6 = ℤ/3`; divisible `H²` = 0 | true; Check true |
| `soluble_prescribed_completions` (headline, unchanged) | `K = D = ℚ, S = {∞}, L = ℂ`; `S = ∅`; one-tactic probe | `E = ℚ(i)`: `ℝ ⊗ ℚ(i) ≅ ℂ`, `n = 1`, Galois group `ℤ/2`; `S = ∅`: `E = ℚ`; every tactic fails | equals README I.0 |
| Residually irreducible ordinary lifting, line 337 (C01) | [SW01] p. 191 (lines 241–246); `F = ℚ`, `F′` imaginary quadratic | source: bound `δ ≤ d/2` stated before the lemma; `ℤ_p`-rank 2 = cyclotomic 1 + anticyclotomic 1, minus part 1 > 1/2 | README right that the bound fails; locator wording C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R27.1.1 | ArithmeticGaloisRepresentations Layer 2 | main, its README line 1104 | yes | decomposition and inertia groups, inertia characters (§2.3) |
| §R27.1.1 | ArithmeticGaloisRepresentations Layer 3 | main, line 2155 | yes | the Artin conductor `N(ρ̄)` |
| §R27.1.1 | ArithmeticGaloisRepresentations Layer 4 | main, line 2747 | yes | residual images |
| §R27.1.1 | AlgebraicModularFormsAndSerreWeights R15.4 | main, Layer 4 (line 930) by its identifier sentence (line 1693) | yes | local Serre weight; the definition itself makes no visible use of it |
| §R27.1.2 | ArithmeticGaloisRepresentations Layer 2 | main | yes | inertia and decomposition groups at `q` |
| §R27.1.2 | ArithmeticGaloisRepresentations Layer 3 | main | yes | conductor, for `Q(N/q²)` |
| §R27.1.2 | ArithmeticGaloisRepresentations Layer 4 | main | yes | Dickson's classification (§4.4) |
| §R27.1.3 | ArithmeticGaloisRepresentations Layer 3 | main | yes | unramifiedness |
| §R27.1.3 | ArithmeticGaloisRepresentations Layer 4 | main | yes | §4.1 oddness, §4.4 Dickson |
| §R27.1.3 | Chebotarev Layer 10 | Completed, its README line 410 | yes | Dirichlet-density Chebotarev |
| §R27.1.4 | ArithmeticGaloisRepresentations Layer 4 | main | yes | §4.4 and the characteristic-two statement (line 3053) |
| §R27.1.4 | GL2AutomorphicRepresentationsAndTransfer R17.5 | main, line 2539 | yes | solvable Artin representations |
| §R27.1.4 | GL2AutomorphicRepresentationsAndTransfer R17.6 | main, line 2810 | yes | characteristic two and residual modularity |
| §R27.1.4 | SerreWeightAndLevelOptimisation Layer 5 | main, line 1131 | yes | exact weight and level |
| §R27.1.4 | AlgebraicModularFormsAndSerreWeights R15.4 | main, Layer 4 | yes | weight recipe for Lemma 6.2(ii) |
| §R33.1.1 | AutomorphicGaloisRepresentationsPartII AG2.0 | main, line 330 | yes | §AG2.0.8 good-place attachment |
| §R33.1.1 | AutomorphicGaloisRepresentationsPartII AG2.3 | main, line 1365 | yes | §AG2.3.1 conjugate-self-dual existence |
| §R33.1.1 | AutomorphicGaloisRepresentationsPartII AG2.6 | main, line 2164 | yes | §AG2.6.3 de Rham at `ℓ`; §AG2.6.6 the hypothesis proved here in rank two |
| §R33.1.1 | AutomorphicGaloisRepresentations §3.13 | head and main, line 1849 | yes | de Rham characters come from algebraic Hecke characters |
| §R33.1.1 | AutomorphicLFunctionsAndLocalFactors AL.3 | main, line 1227 | yes | §AL.3.7.2 strong multiplicity one for isobaric sums |
| §R33.1.1 | ArithmeticGaloisRepresentations Layer 5 | main, line 3076 | yes | recognition by Frobenius polynomials |
| §R33.1.2 | AutomorphicFormsOnReductiveGroups §§7.4–7.6 | head and main, lines 1248–1300 | yes | algebraic modular forms |
| §R33.1.2 | HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5, H6.9 | main, lines 1351–1506 | yes | torsion moduli, local input export |
| §R33.1.2 | HilbertModularVarietiesAndShimuraCurves R18.3 | main, lines 2770, 4313 | yes | quaternionic Hecke modules |
| §R33.1.2 | AutomorphicGaloisRepresentations §§6.8–6.12 | head and main, lines 2843–2944 | yes | dyadic quaternionic tower |
| §R33.1.2 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6 | main | yes | as for §R33.1.1 |
| §R33.1.2 | EndoscopicTransferAndUnitaryTraceComparison §§13.1, 13.4 | main, lines 4936, 4996 | yes | weak unitary base change |
| §R33.1.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | main, lines 156, 1396 | yes | determinant laws, reconstruction |
| §R33.1.2 | AutomorphicGaloisRepresentations §6.9 | head and main, line 2876 | yes | reconstruction with absolutely irreducible residual |
| §R33.1.2 | GlobalGaloisDeformations R04.5–R04.6 | main, lines 770, 1301 | yes | Taylor–Wiles data, finite-level data |
| §R33.1.2 | GlobalGaloisDeformations Layer G7 | main, line 1760 | yes | polarized problems |
| §R33.1.2 | LocalGaloisDeformationRings §§3.1–3.10 | main, lines 2347–2502 | yes | potentially semistable rings |
| §R33.1.3 | AnabelianGeometryAndNonabelianChabauty §7.0 | main, line 8379 | yes | rational degree-two vanishing for `k ≥ 2`; inflation for finite `T ⊇ T₀` |
| §R33.1.3 | ArithmeticGaloisDuality §R02.1.2 | main, line 164 | yes | Tate's inverse-limit theorem (line 173) |
| §R33.1.3 | ArithmeticGaloisDuality §R02.4.4 | main, line 3136 | yes | finiteness and cohomological dimension |

- Source locators checked against the text: 10 in 5 sources ([KW-I] Definition 2.1, Lemmas 6.1, 6.2, 6.3, 8.2; [DP] Lemma 1.15, p. 9; [BLGGT] §2.1, p. 32 and Theorem 5.5.2, p. 81; [Pan] proof of Lemma 7.4.15, pp. 119–120; [SW01] Lemma 2.2, p. 191). The other ten sampled targets lie in Layer I, untouched by the change.
- Library declarations opened at the pin: `NumberField.Chebotarev.frobeniusPrimeSet` (`TauCeti/NumberTheory/Chebotarev/FrobeniusPrimeSet.lean` 91), `hasDirichletDensity_frobeniusPrimeSet` and `infinite_frobeniusPrimeSet` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean` 51, 71), `HasDirichletDensity` (`Mathlib/NumberTheory/NumberField/DirichletDensity.lean` 81).
- Cross-roadmap citations resolved: 35 in the seven new sections (table above), on `main` at 5058b52 and at this head; the consumer citations of the new ids in SerreModularityByCompatibleSystems (its README lines 75, 174, 181, 380, 399) name the matching sections and labels.
- Record: the README at `66d1f26` against this head: no layer or item removed, retitled or renumbered; seven headings added; no text moved; `main` has not changed the folder since the merge base. No id this change adds was used before anywhere on `main`.
- Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed in the worker's run; rerun by hand, every check passed except the folder-boundary count set aside below. Nothing changes outside the 87 folders the pull request names.
- Elaboration: `Suggested.lean` (unchanged) gives two `sorry` warnings (lines 81 and 120) and nothing else; its elaborated types match README I.0 and §R27.1.3.
- Pull-request text: title and description agree with this head for this folder ("ClassicalSerreModularity: R27.1 → 4, R33.1 → 3"; text not moved; citations of a single section retargeted).

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting, PotentialModularityAndCompatibleSystems and OrdinaryAutomorphicFormsAndModularityLifting; nothing shared in the sections this change touches: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by the first three. The other open change to this README (#5417) differs from the merge base only at lines 293 and 343 and merges cleanly with this head.

Source independence: changed passages only; the change adds seven headings and retargets three citations, with no new prose. The five sampled sections under the new headings and line 337 were read beside their sources: 10 passages, 5 sources ([KW-I], [DP], [BLGGT], [Pan], [SW01]), none shared beyond forced lists of groups and congruences. Largest share of the README's locators: [KW-II], 19 of 94. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and in Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung (2018, 2019). Rests on the README's summary and the sources read.

## Not verifiable

- [KW-I] page locators: the README cites the authors' later preprint, which the sources service cannot place on an author's page. The HAL copy read here (hal-00138160) is an earlier version. It has the same lemma numbers, but its §6 pages run one lower and its Lemma 8.2 two lower. Its Lemma 8.2 allows any finite field of characteristic `p` and has no remark after it.
- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The downstream-use check is not run in a review of a change.

Automatic checks set aside as false positives: the folder-boundary check, run by hand on this head, counts the 86 other roadmap folders this pull request revises as changes outside the folder, although they are the pull request's own and nothing else changes; the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483), since that roadmap's identifier sentence maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2, printed p. 191: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the maximal abelian pro-`p` Galois group of `F′` unramified outside `Σ` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a UCLA mathematics web page and [Ri] to the publisher's site `msp.org` (References, lines 779 and 783); the sources service could classify neither host. [KW-I] was read here from HAL instead; [Ri] was not read.
