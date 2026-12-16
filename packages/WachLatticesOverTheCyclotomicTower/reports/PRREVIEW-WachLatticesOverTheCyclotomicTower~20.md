# Review of WachLatticesOverTheCyclotomicTower (pull request #6704 at 8118a5d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 16 changed lines since `2eed295`. The eight citations moved from PhiGammaModulesAndIwasawaCohomology §6.0 to §6.4a land correctly: §6.4a states the filtered comparison with the filtration used in 6.4 and 6.5, under hypotheses that cover finite unramified `F` and `E`-coefficients. One finding (R01) blocks. The same pull request adds PhiGammaModulesAndIwasawaCohomology §6.4 (Berger's comparison) and §6.6 (Wach's crystallinity criterion), but this roadmap still states both as its own, in 6.4 (6), 6.4 (8) and its ownership paragraph, without citing those sections. That leaves two owners for one object. There are also two small corrections (three passages still pointing at §6.0 or leaving out §6.4a; a count in the description) and one format note. Nothing new is left for the humans; the scope facts of earlier reviews still stand.

## R01 (P2) — Berger's comparison and Wach's criterion now have two owners: this roadmap states them in 6.4 (6), 6.4 (8) and its ownership paragraph, PhiGammaModulesAndIwasawaCohomology §§6.4 and 6.6 (added by this pull request) state them too, and nothing here cites those sections

An implementer of 6.4 (6) is asked to prove Berger's comparison a second time. Yet the changed line 85 of the same item cites §6.4a, which that roadmap deduces from its §6.4 (1)–(2). Meanwhile, two roadmaps each claim the crystallinity criterion.

How I know:
- **6.4 (6).** Line 81 asks for a proof of `N(V) ⊗_{E⊗B_F^+} (E ⊗ B^+_{rig,F}[1/t]) = (E ⊗ B^+_{rig,F}[1/t]) ⊗_{E⊗F} D_cris(V)`, labelled "(Berger's comparison; …)". At this head, PhiGammaModulesAndIwasawaCohomology §6.4 (line 2710 of its README) states `B_rig,F^+[1/t] ⊗_{B_F^+} N(V) = B_rig,F^+[1/t] ⊗_F D_cris(V)` "compatibly with `φ`, `Γ_F` and `E`" for every crystalline `V` over `F = W(k)[1/p]` with `k` perfect.
  - Written over `E⊗B_rig,F^+`, the two sides are the same module.
  - Finite unramified `F` is a case of `W(k)[1/p]`.
  - The `Γ_F`-invariant basis with a constant matrix of `φ` is a basis of `D_cris(V)`.
  - The sources are the same: Berger-Wach-2004 Propositions II.2.1, II.3.1 and III.2.1.
- **6.4 (8).** The scope paragraph (line 842) says this roadmap owns "the crystallinity criterion by heights and the `Γ` condition". Route (8) (line 151) takes "Wach's criterion" from Wach-1996 alone. PhiGammaModulesAndIwasawaCohomology §6.6 (line 2800) is that criterion with one height bound, and 6.4 (8) with `a_i = 0`, `b_i = h` for all `i` is exactly §6.6.
- **Not cited.** The ownership paragraph (line 844) and the supplier contracts (line 850) name none of §§6.4–6.6. The description discloses a temporary double claim for LengthBoundsInPadicFamilies, but not this one.

The smallest change keeps both items, which are this roadmap's record, and cites the general theorems:
- in 6.4 (6), "(Berger's comparison, PhiGammaModulesAndIwasawaCohomology §6.4; …)";
- in route (8), "(Wach's criterion, PhiGammaModulesAndIwasawaCohomology §6.6; …)";
- §6.4 and §6.6 added to the *Needs:* line of 6.4 and to the supplier contracts;
- in the ownership paragraph, a clause saying that the comparison in 6.4 (6) is PhiGammaModulesAndIwasawaCohomology §6.4 and that 6.4 (8) is this roadmap's labelled refinement of its §6.6.

The case `s = 1` of 6.5 (1) after inverting `p` is likewise PhiGammaModulesAndIwasawaCohomology §6.5, and 6.5's source line could say so. The other open pull request on this roadmap (#3027) already has exactly this: two `*Corollary of:*` lines (for 6.4 and 6.5), the paragraph that introduces that label, the ownership clause, and contract entries for §§6.4–6.6. Carrying them over would settle this finding and C01 together.

## C01 — Three passages still place the filtered reduction in PhiGammaModulesAndIwasawaCohomology §6.0 or leave out §6.4a, and the ownership sentence now contradicts the supplier contract below it

- **The *Needs:* line of 6.4 (line 172)** lists "PhiGammaModulesAndIwasawaCohomology §§6.0–6.1; …" without §6.4a. Yet after the change, statement (6), routes (4), (6) and (8), and two Checks of 6.4 all cite §6.4a.
- **The layer's Dependencies (line 832)** stop at "6.0 and 6.1".
- **The ownership sentence (line 844)** still says that the "filtered reduction modulo `π`" is PhiGammaModulesAndIwasawaCohomology §6.0. At this head that §6.0 says the filtered comparison "is stated in §6.4a", and the supplier contract at line 850 says the same.

The description says these three are left to the other pull request. If this one merges first, `main` carries the contradiction until then.

The fix: add §6.4a to the 6.4 *Needs:* line and to the Dependencies, and in line 844 move "filtered reduction modulo `π`" into a clause of its own: "their filtered reduction modulo `π` is PhiGammaModulesAndIwasawaCohomology §6.4a". These are the sentences R01's repair edits as well.

## C02 — The description's count of roadmaps whose citations change leaves out this one

The description says "This part adds 19 sections to twelve general roadmaps and changes citations in two more". The two named later are AutomorphicGaloisRepresentations and PadicHodgeTheory. This folder is a third: its eight changed lines all move citations from §6.0 to §6.4a. Only the "What it leaves" paragraph mentions it. "and changes citations in three more (AutomorphicGaloisRepresentations, PadicHodgeTheory and the family roadmap WachLatticesOverTheCyclotomicTower)" would be accurate.

## N01 — This roadmap's sections 6.4–6.6 now share their numbers with PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, on overlapping subjects

Every citation carries the roadmap's name, so none is misdirected. Still, "6.4 (6)" here and "PhiGammaModulesAndIwasawaCohomology §6.4" state the same comparison. The opening (line 9) presents this layer's numbering as continuing PhiGammaModulesAndIwasawaCohomology's Layer 6. One sentence in the Conventions would help a reader: the numbers 6.4–6.11 are this roadmap's own, and that roadmap's sections are always cited with its name.

## Previous review

The previous review (of the other pull request on this roadmap, at `ff48142`) had no finding.
- C01 (the Check on `ℤ_p(−1)` sent the reader to §6.0 for `n = πe_{−1}`): repaired. Line 194 now reads "`n = πe_{−1}` (PhiGammaModulesAndIwasawaCohomology §6.4a)", and §6.4a's Checks contain that vector with `φ(n) = qn`.
- N01 (reference entries for Caruso–Liu and Gee–Liu–Savitt): does not apply. Those entries came with the other pull request, and this head has neither.
- N02 (the Dependencies paragraph does not name §6.4a): not repaired. Line 832 is unchanged; now part of C01.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Filtration of PhiGammaModulesAndIwasawaCohomology §6.4a, as cited in 6.4 (4), (6), (8) and the Checks | `F = ℚ_p`, `V = ℚ_p(−1)`, `n = πe_{−1}`, `φ(e_{−1}) = e_{−1}` | `φ(n) = qn`: `n ∈ Fil¹`, `n ∉ Fil²`; jump `1` = weight of `ℤ_p(−1)` here; `φ^*N̄ = X¹N̄` | holds |
| 6.4 (4) via §6.4a, rank one, `n = 2` (labelling Check, line 190) | `φ(e_{i−1}e) = u_iq^{k_i}e_ie`, `(k_0, k_1) = (5, 0)` | `φ(f e_0e) = φ(f)u_1q^{0}e_1e`, `q ∤ φ(f)`: jump on component 0 is `k_1 = 0`, on 1 is `k_0 = 5`; HT_1 = {0}, HT_0 = {5} | holds; the other labelling swaps 5 and 0 |
| §6.4a's hypotheses against the use in 6.4, 6.5 | finite unramified `F`, `E`-coefficients | §6.4a: `F`, `V`, `N(V)` as in §6.0, i.e. `F = W(k)[1/p]`, `k` perfect, crystalline `E`-representation; `k_F` finite hence perfect | covered |
| 6.4 (6) against PhiGammaModulesAndIwasawaCohomology §6.4 (R01) | `V = ℚ_p(−1)` | here: `πe_{−1} = (π/t)·te_{−1}` spans both after inverting `t`; §6.4: same equality; `t/π = ∏φ^{s−1}(q)/p` | same statement: R01 |
| 6.4 (8) against PhiGammaModulesAndIwasawaCohomology §6.6 (R01) | `a_i = 0`, `b_i = h`; `T = ℤ_p(−1)`, `N = πe_{−1}ℤ_p[[π]]`, `h = 1` | both: `φ(N) ⊆ N`, `φ^*N = qN`, `Γ_F` trivial mod `π`; conclude crystalline, weight `1 ∈ [0,1]`, `N = N(T)` | 6.4 (8) specialises to §6.6: R01 |
| Ownership sentence (line 844) against PhiGammaModulesAndIwasawaCohomology §6.0 at this head (C01) | §6.0 text, lines 2503–2505 of that README | line 844: filtered reduction in §6.0; §6.0: "stated in §6.4a"; contract line 850: §6.4a | contradicts: C01 |
| Supplier contract §6.0 (line 850) | §6.0 at this head | existence, uniqueness, tensor, dual, interval twist, `N(T)[1/p] = N(V)`, trivial `Γ` mod `π`, `q`-height: all stated | holds |
| Headlines (1)–(4), `Suggested.lean` | unchanged by the diff | no declaration; docstring names all four as not statable; carriers (`D_cris`, `A_F`, Wach modules) absent at the pins | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 (6) statement (line 85) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | `D_cris(V) ≅ N(V)/πN(V)` |
| 6.4 route (4) (line 115) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a | yes | yes | rank-one Wach module; the filtration formula |
| 6.4 route (6) (line 136) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtration recovered at the zeros of `q` |
| 6.4 route (8) (line 154) | PhiGammaModulesAndIwasawaCohomology §6.4a, §6.0 | yes | yes | weights as jumps; uniqueness stays in §6.0 |
| 6.4 route (6) (lines 137–141) | PadicHodgeTheory §1.5, §5.2; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6; PhiGammaModulesAndIwasawaCohomology §6.2 | yes | yes | headings present at this head; the PadicHodgeTheory change touches neither section |
| 6.4 Checks (line 190) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtration formula |
| 6.4 Checks (line 194) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | its Check `n = πe_{−1}`, `φ(n) = qn` |
| 6.5 *Needs:* (line 264) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes | filtered reduction |
| Supplier contracts (line 850) | PhiGammaModulesAndIwasawaCohomology §6.0, §6.4a | yes | yes | the split matches the two sections |
| 6.4 *Needs:* (line 172), affected | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1, 1.0, 3.4 | yes | partly | lacks §6.4a (C01) and §§6.4, 6.6 (R01) |
| 6.4 *Needs:* (line 173), affected | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | `B_dR` with its filtration (§§3.1–3.3), `B_cris` (§5.1), `D_cris`, `D_dR` (§6.1), crystallinity of `V` and of a stable lattice (§7.3); folder unchanged by this pull request |

- Source locators checked against the text: 4. Berger-Wach-2004 Théorème III.4.4 and Corollaire III.4.5, printed p. 22 (Berger-Wach-2004 lines 764, 792), the sources of §6.4a; Proposition II.2.1, p. 14 (line 477); Wach-1996 Théorème, p. 380, with Remarque a), p. 381 (Wach-1996 lines 229, 246). All support the uses as written. The seeded sample (6.4–6.11) falls in the changed passages only at the citations of 6.4 and the *Needs:* line of 6.5, checked above.
- Cross-roadmap sections resolved at this head: PhiGammaModulesAndIwasawaCohomology §§6.0, 6.2, 6.4, 6.4a, 6.5, 6.6; PadicHodgeTheory §§1.5, 5.2; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.6, R07.P7.1–P7.2. On `main`, neither this folder nor PhiGammaModulesAndIwasawaCohomology has changed since `2eed295`.
- Record: the diff rewrites 8 lines in place; no heading, layer, item or Check of the README at `2eed295` is removed or renamed. Seven added lines are word for word the other open pull request's; the eighth (the contract) leaves out its sentences on §§6.4–6.6.
- Dependency check: `depcheck: 37 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: no output, exit 0. The file declares nothing, so there were no signatures to compare and no one-tactic probe to run.
- Other open pull request on this roadmap (#3027): it conflicts with this head; the description puts this one first and has the other rebased onto it. No id this README cites is dropped by an open pull request.

Overlap check: read SelmerLengthBoundsAndLocalLifting, LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts (on `main` and at their open heads) and PhiGammaModulesAndIwasawaCohomology at this head. Owners:
- Berger's comparison and Wach's criterion with one height bound: PhiGammaModulesAndIwasawaCohomology §§6.4, 6.6, earlier in the merge order; stated here as well and not cited (R01).
- The filtered reduction: PhiGammaModulesAndIwasawaCohomology §6.4a, cited.
- The labelled criterion 6.4 (8): this roadmap.
- SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts are consumers. LengthBoundsInPadicFamilies shares nothing.

Source independence: changed passages only. Compared 8 changed lines, each a repointed citation, with 2 sources (Berger-Wach-2004 Théorème III.4.4 and Corollaire III.4.5; Wach-1996 Théorème); nothing is shared beyond the formula of the filtration. Largest share: [FormalProof], about 51 of about 78 locators, text not read. Contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to reduced Wach lattices with weights far above `p`. They supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). This rests on the README and the sources read.

## Not verifiable

- The [FormalProof] locators (Lean files and declarations of the riemann-hypothesis repository) are not in the sources cache; none is in a changed line.

## Source issues

- none

## For the human reviewers

- Scope: the counting theorem 6.8 and the residual bound 6.9 have [FormalProof] as their only source (README lines 454–455, 578). It is a Lean repository announced on 20 November 2026 ([Announcement]) and not refereed.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read, so wording was not compared against it.
