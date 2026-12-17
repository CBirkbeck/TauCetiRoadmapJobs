# Review of WachLatticesOverTheCyclotomicTower (pull request #6704 at e6904e6)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2eed295`. Accepted: the previous review's finding (Berger's comparison and Wach's criterion stated here without citing PhiGammaModulesAndIwasawaCohomology §§6.4 and 6.6) and its two small corrections are repaired, and every changed citation was resolved against that roadmap at this head and against the sources, with the twist in the route of 6.4 (8) and the case `s = 1` of 6.5 (1) recomputed on examples. No finding and no small correction; two format notes, neither blocking. The scope facts of earlier reviews are left for the humans as before.

## N01 — The supplier contracts and the layer's Dependencies name PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4a and 6.6, but not §6.4b and §6.5, which the text also cites

The route of 6.4 (6) (line 141) identifies `N(V) ⊗ B^+_{rig,F}` with the module of §6.2 "by PhiGammaModulesAndIwasawaCohomology §6.4b", and the sources of 6.5 (line 260) and the ownership paragraph name its §6.5. Neither is an input of a proof here (6.5 (1) is derived from 6.4 (6)), so nothing is unsupported; a reader of the contracts alone would not learn that the two sections are referred to. A clause in the contract paragraph would do, for example "§6.4b: for `F = ℚ_p`, the identification with the positive analytic Wach module of §6.2 (a remark in the route of 6.4 (6)); §6.5: the unlabelled case `s = 1` of 6.5 (1) for positive `V`".

## N02 — PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4b and 6.5 are added by this pull request and by #3027

The second to merge renumbers its addition and its citations. The description already settles which: #3027 is the parent of this part and drops these files once `main` is merged into it, so the citations made here keep their numbers. Nothing to change in this folder.

## Previous review

- R01 (Berger's comparison and Wach's criterion had two owners, with no citation of PhiGammaModulesAndIwasawaCohomology §§6.4 and 6.6): repaired. 6.4 (6) now reads "(Berger's comparison, PhiGammaModulesAndIwasawaCohomology §6.4; …)"; the route of (8) reads "(Wach's criterion, PhiGammaModulesAndIwasawaCohomology §6.6, with `h = max_i(a_i + b_i)`; …)"; the *Needs:* line of 6.4, the Dependencies and the supplier contracts name §6.4 and §6.6; the ownership paragraph assigns §§6.4–6.6 to that roadmap and keeps here "the crystallinity criterion by heights labelled by the embeddings of `F`". The sources of 6.5 name its §6.5 for the unlabelled case `s = 1`.
- C01 (three passages still placed the filtered reduction in §6.0 or left out §6.4a): repaired. The *Needs:* line of 6.4 has "§6.4a (the filtered reduction, in (4), (6) and (8))"; the Dependencies read "6.0, 6.1, 6.4, 6.4a and 6.6"; the ownership paragraph reads "their filtered reduction modulo `π` is PhiGammaModulesAndIwasawaCohomology §6.4a".
- C02 (the description's count left this roadmap out): repaired. The description says "changes citations in three more (AutomorphicGaloisRepresentations, PadicHodgeTheory and the family roadmap WachLatticesOverTheCyclotomicTower)".
- N01 (shared section numbers): taken up. The Conventions now end with a sentence saying that 6.4–6.11 are this roadmap's own and that the other roadmap's sections are always cited by its name.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Route of 6.4 (8) through PhiGammaModulesAndIwasawaCohomology §6.6 after a twist, `h = max_i(a_i + b_i)` | `F = ℚ_p`, `T = ℤ_p(1)`, `N = π^{−1}e_1ℤ_p[[π]]`, `a = 1`, `b = 0`; `ψ = ℚ_p(−1)`, `N(ψ) = πe_{−1}` | `φ(π^{−1}e_1) = q^{−1}π^{−1}e_1`: `qφ(N) ⊆ N`, `N ⊆ φ^*N = q^{−1}N`; twist `= ℤ_p[[π]]`, `φ`-stable, `h = 1`; §6.6: weight `0 ∈ [0,1]`; untwist `−1 ∈ [−1, 0]` | holds |
| Same route, general labels | `φ(e_{i−1}e) = u_iq^{a_i}e_ie` on `N(ψ)` | `φ(e_{i−1}(n⊗e)) ∈ q^{−a_i}e_iN ⊗ q^{a_i}e = e_iN⊗e`; `φ^*(N⊗N(ψ))_i = q^{a_i}φ^*N_i ⊇ q^{a_i+b_i}e_iN`; so `q^h` works for `h = max_i(a_i+b_i)` | hypotheses of §6.6 met |
| 6.4 (8) with one bound against §6.6 | `a_i = 0`, `b_i = h`; `T = O_E`, `N = πO_E[[π]]` | both texts: heights hold with `h = 1`; `(γ − 1)π = pπ + ⋯ ∉ π²O_E[[π]]`; `N ≠ N(O_E)` | same control on both sides |
| 6.4 (6) against §6.4 | `V = ℚ_p(−1)`, `d = te_{−1}` | `πe_{−1} = (π/t)·d`, `t/π = ∏_{s≥1}φ^{s−1}(q)/p`: equal after inverting `t`, not before; §6.4 states the equality for every crystalline `V`, `F = W(k)[1/p]` | covered |
| Sources of 6.5: case `s = 1` of 6.5 (1) is §6.5 with `s = 1` for positive `V` | `V = ℚ_p(−1)`, `u = 1`, `χ(γ) = 1 + p` | §6.5: `γ` acts on `N(V)/q` by `χ(γ)^{−1}`; here `ν ≡ −(γ − 1)/p`, value `(1 − (1+p)^{−1})/p = c(−1) = 1/(1+p) ≡ 1 = ū` | agree |
| Filtration of §6.4a as cited in routes (4), (6), (8) and the Checks | `n = πe_{−1}`; `n = 2`, `(k_0, k_1) = (5, 0)` | `φ(n) = qn`: jump `1`; `φ(f e_0e) = φ(f)u_1q^{0}e_1e`: jump on component 0 is `k_1 = 0`, on 1 is `k_0 = 5` | holds |
| Route of 6.4 (6): identification by §6.4b | `F = ℚ_p`, `p` odd | §6.4b: `(E⊗B_rig,F^+) ⊗ N(V) = N_Wach,rig^+(V)` of §6.2 for `F = ℚ_p`, `p` odd; here `p` is odd throughout | covered |
| Headlines (1)–(4), `Suggested.lean` | unchanged by the diff | no declaration; the docstring names all four as not statable; `D_cris`, `A_F`, Wach modules absent at the pins | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 15) | PhiGammaModulesAndIwasawaCohomology §§6.4–6.6 | yes | yes | the numbers exist there: 6.4, 6.4a, 6.4b, 6.5, 6.6 |
| 6.4 (6) statement (line 81) | PhiGammaModulesAndIwasawaCohomology §6.4 | yes | yes | the equality after inverting `t`, every crystalline `V`, compatible with `φ`, `Γ_F`, `E` |
| 6.4 (6) statement (line 85) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | `D_cris(V) ≅ N(V)/πN(V)` |
| 6.4 route (4) (line 115) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a | yes | yes | rank-one Wach module; the filtration formula |
| 6.4 route (6) (lines 136, 141) | PhiGammaModulesAndIwasawaCohomology §6.4a, §6.2, §6.4b | yes | yes | §6.4b makes the identification with §6.2 for `F = ℚ_p`, `p` odd |
| 6.4 route (8) (lines 151, 154) | PhiGammaModulesAndIwasawaCohomology §6.6, §6.4a, §6.0 | yes | yes | one-bound criterion with `N = N(T)`; filtration; uniqueness |
| 6.4 *Needs:* (lines 172–173) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1, 1.0, 3.4, 6.4, 6.6, 6.4a; PadicHodgeTheory §1.5; PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | covers the statement and routes |
| 6.4 Checks (lines 190, 194) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtration formula; its Check `n = πe_{−1}`, `φ(n) = qn` |
| 6.5 sources (line 260) | PhiGammaModulesAndIwasawaCohomology §6.5 | yes | yes | positive `V`, `Γ_s` diagonal by `χ(γ)^{−r_j}`; `γ` with `χ(γ) = 1+p` fixes `F_1` |
| 6.5 *Needs:* (line 265) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtered reduction |
| Dependencies (line 833) | PhiGammaModulesAndIwasawaCohomology §§6.4, 6.4a, 6.6 (added) | yes | yes | |
| Ownership (line 845) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a, §§6.4–6.6 | yes | yes | §6.0 at this head sends the filtered comparison to §6.4a |
| Supplier contracts (line 851) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a, §6.4, §6.6 | yes | yes | each sentence matches the section's statement |

- Source locators checked against the text: 5. Berger-Wach-2004 Proposition II.2.1, p. 14 (line 477); Proposition II.3.1, p. 15 (line 528); Proposition III.2.1, p. 17 (line 608); Proposition III.2.2, p. 18 (line 628, diagonal action by `χ(γ)^{−β}`); Wach-1996 Théorème, p. 380, with Remarque a), p. 381 (lines 229, 246). The seeded sample (6.4–6.11) meets the changed passages in 6.4 and 6.5 only.
- Cross-roadmap sections resolved at this head: PhiGammaModulesAndIwasawaCohomology §§6.0, 6.2, 6.4, 6.4a, 6.4b, 6.5, 6.6. That roadmap does not cite this one.
- Record: no heading, layer, item or Check of the README at `2eed295` is removed or renamed; the diff changes 17 lines in place and adds one sentence to the Conventions.
- Dependency check: `depcheck: 40 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: no output, exit 0. The file declares nothing, so there were no signatures to compare and no one-tactic probe to run.
- The pull request's text: the paragraph on this roadmap matches the head item by item (the six places of §6.4a, §6.4 and §6.6 in 6.4, §6.4b in the route of (6), §6.5 in the sources of 6.5, the ownership clause, the Conventions sentence); the *Needs:* line of 6.4 is word for word that of #3027, as it says.
- Other open pull request on this roadmap (#3027): its head conflicts with this one; the description puts this part first and has #3027 take `main` afterwards. No id this README cites is dropped by an open pull request. Files changed outside the folders the pull request owns: none.

Overlap check: read SelmerLengthBoundsAndLocalLifting, LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts (their scope on `main`) and PhiGammaModulesAndIwasawaCohomology at this head. Berger's comparison, the action of `Γ_F` modulo `φ^{s−1}(q)` and Wach's criterion with one height bound: PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, cited here. The filtered reduction: its §6.4a, cited. The criterion with heights labelled by the embeddings, 6.4 (8), and the Sen operator 6.5: this roadmap. The first and third of the roadmaps read are consumers; LengthBoundsInPadicFamilies shares nothing.

Source independence: changed passages only. Compared 18 changed lines with 2 sources (Berger-Wach-2004 Propositions II.2.1, II.3.1, III.2.1, III.2.2; Wach-1996 Théorème and Remarque a)); the added text is citations and ownership clauses, and nothing is shared beyond the formulas. Largest share: [FormalProof], 48 of the README's lines naming a source, text not read. Contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to reduced Wach lattices with weights far above `p`. They supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). This rests on the README and the sources read.

## Not verifiable

- The [FormalProof] locators (Lean files and declarations of the riemann-hypothesis repository) are not in the sources cache; none is in a changed line.

## Source issues

- none

## For the human reviewers

- Scope: the counting theorem 6.8 and the residual bound 6.9 have [FormalProof] as their only source. It is a Lean repository announced on 20 November 2026 ([Announcement]) and not refereed.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read, so wording was not compared against it.
