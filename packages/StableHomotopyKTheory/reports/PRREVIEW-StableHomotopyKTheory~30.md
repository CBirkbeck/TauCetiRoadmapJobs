# Review of StableHomotopyKTheory (pull request #6704 at ecc8e16)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `2eed295`. It checked the new §4.24a (Arlettaz's bound on the kernel of the Hurewicz map of K-theory), its sentences in the Layer 4 Dependencies, the scope section and the AlgebraicKTheory contract, and the three new references. Accepted: no finding, no small correction and no format note. The integers Lₖ and Rⱼ were recomputed and agree with the text, and the one line added since the previous review, the reference to Cartan's exposé, matches the Numdam text. The earlier ownership finding is deferred to a change outside this folder. For the human reviewers: Arlettaz's survey still could not be read.

## Previous findings

- R01 — not repaired: deferred (D01)
- N01 — repaired. The References now end with "H. Cartan, Détermination des algèbres H_*(Π,n;ℤ) … Séminaire Henri Cartan 7, no. 1 (1954–1955), exposé 11, pp. 1–24, §6, Théorème 2" (README line 2925). The title, the page range, §6 and Théorème 2 agree with the Numdam copy (CartanSHC7Exp11 lines 7–8, 373 and 395).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §4.24a, Lₖ | k = 1,…,20, all primes p ≤ k+2, by enumeration of the sequences (aᵢ) | 1, 2, 2, 6, 6, 2, 2, 30, 30, 2, 2, 42, 42, 2, 2, 30, 30, 2, 2, 66 | L₂…L₈ = 2, 2, 6, 6, 2, 2, 30, as stated |
| §4.24a, Rⱼ and the prime criterion | j = 2,…,20 | R₂…R₈ = 2, 4, 24, 144, 288, 576, 17280; primes dividing Rⱼ are exactly those ≤ j/2+1 for every j ≤ 20 | agrees |
| Clause 1, m = 1 | any ring; the zero ring | K₁ = GL/E = GL/[GL,GL] = H₁(GL); both sides 0 for R = 0 | isomorphism, as stated |
| Clause 1, m = 2 | R₂ = 2 against the route | BGL⁺ = Ω^rY, Y r-connected: the k-invariant bound is L₂ = 2 | consistent with the route |
| Clauses 2 and 3, lowest degrees | m = 3 for E(R); m = 4 for St(R) | bounds R₂ = 2 and R₂ = 2; one degree lower (m = 2, resp. m = 3) the bound is R₁ = 1 and Hurewicz is an isomorphism (Weibel IV Ex. 1.9: K₃ ≅ H₃(St)) | agrees |
| Step (i) against Cartan | exposé 11, §6, Théorème 2 (CartanSHC7Exp11 line 395) | stable A₁ = 0; for q ≥ 2 the p-part is a sum of Π/pΠ and ₚΠ over admissible p-words with a₁ ≡ 0 mod (2p−2) | exponent p; supports (i) and the definition of Lₖ |
| Sample 3.33 (cited by §4.24a) | Weibel IV Exercise 1.9, p. IV.15 | WeibelKbookIV line 660, page headed "IV. DEFINITIONS OF HIGHER K-THEORY 15": homotopy fibration BA → BS⁺ → BP⁺ for a universal central extension; Kₙ(R) ≅ πₙ(BSt(R)⁺) for n ≥ 3 | locator and statement correct |
| "Prove first" comparison | W IV Thm. 4.4.3 (line 1866), Remark 4.11.2 (line 2118) | both present at the cited numbers; 4.4.3 needs π₀ countable or a countable cofinal sequence, supplied by the classes of Rⁿ | holds |
| References, Cartan entry | Numdam header of the exposé | "tome 7, n° 1 (1954-1955), exp. n° 11, p. 1-24"; §6 heading at line 373; Théorème 2 at line 395 | entry correct |
| D01: ownership of the bound | BernoulliBoundsForClassGroupEigenspaces on `main` and at this head | 9.8 (a) states the bound; 0 mentions of §4.24a in that README at either | unchanged; deferred |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a | GeneralizedCohomology G2.8 | yes, `### 2.8 … (G2.8)`, README line 842 | yes | group completion for Γ-spaces |
| §4.24a | AlgebraicTopology 8.3 | yes, `### 8.3 Absolute Hurewicz`, line 3086 | yes | the Hurewicz map |
| §4.24a | DGFloer Layer 1 item 2 | yes, `### 1.2`, line 326 | yes | Serre fibrations and their spectral sequences |
| §4.24a | DGFloer Layer 1 item 4 | yes, `### 1.4`, line 466 | yes | Eilenberg–MacLane spaces |
| §4.24a | AlgebraicKTheory 5.1 | yes, `### 5.1 Steinberg groups and the universal central extension`, line 487 | yes | St(R) → E(R), every ring |
| Layer 4 Dependencies | the same five | yes | yes | names exactly the cross-roadmap items of the `*Needs:*` line |
| AlgebraicKTheory contract | AlgebraicKTheory 5.1 | yes | yes | as above |

- Source locators checked against the text: 5 (Weibel IV Exercise 1.9, Thm. 4.4.3, Remark 4.11.2; Cartan exposé 11, §6 and Théorème 2).
- Internal citations of §4.24a resolved to headings of this README: §§3.31, 3.33, 4.24 opened; the rest as in the previous review, whose text is unchanged.
- Cross-roadmap citations resolved on `main`: the five rows above.
- Change since the previous review: one line, the Cartan entry of the References. Against #3027's head the folder differs by that line alone.
- Record: against the merge base no layer or item is removed, renumbered or retitled; the only new id is 4.24a.
- Automatic checks: all passed. Dependency check output: `depcheck: 40 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged by the pull request; `lake env lean` gives 11 `sorry` warnings and nothing else. §4.24a is not among the overview's headline theorems, so no declaration is owed.
- Pull request text: the bullet for §4.24a, the sentence on the Cartan entry and the paragraph on BernoulliBoundsForClassGroupEigenspaces 9.8 (a) agree with this head; the description states the order against #3027, whose head conflicts with this one in this README.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology, and, for the new object, BernoulliBoundsForClassGroupEigenspaces. The Γ-space group completion is owned by GeneralizedCohomology G2.8 and the Hurewicz map by AlgebraicTopology 8.3; both are cited. GeneralAlgebraicKTheory states no Hurewicz bound. The Hurewicz-kernel bound is shared with BernoulliBoundsForClassGroupEigenspaces 9.8 (a) on `main`; its owner should be §4.24a here (D01, deferred).

Source independence: changed passages only; 5 passages compared with 2 sources (WeibelKbookIV, CartanSHC7Exp11), none shared beyond standard terms. Arlettaz 2000, the source of §4.24a's statements and route, could not be read. The largest share of the README's locators is W IV; contents not compared, since the diff adds, removes or reorders no layer.

Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ), which Soulé (1999) and Bayer-Fluckiger–Emery–Houriet (2014) use to bound torsion in K-groups of rings of integers, as the previous review read in those texts; the README's own sources give Arlettaz.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), Lemmas 7.4 and 7.12, Prop. 7.10, Definitions 7.11 and 7.14, Corollaries 7.13, 7.16 and 7.19, Theorems 7.15 and 7.17, pp. 52–55: the sources service finds only the journal's own landing page through the DOI, a host it classifies in no licence class. The integers and the route were checked by computation and against Cartan instead.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- Sample targets 1.26, 2.3, 2.13, 2.23, 3.11, 3.17, 3.18, 4.18, 4.24, 5.4, 6.1, 7.10, 7.13 and 7.23 lie in text the change neither touches nor affects; their locators were not checked.

Automatic checks set aside as false positives: the elaborated-signature scan reports a section binder lost from four declarations of the unchanged `Suggested.lean`; the previous review found the instances present in the elaborated types under renamed universe variables, and the file has not changed since.

## Source issues

- none

## For the human reviewers

- Merge order: BernoulliBoundsForClassGroupEigenspaces 9.8 (a) on `main` states the Hurewicz-kernel bound that §4.24a now owns; only #3027 makes it cite §4.24a (D01). The description says so.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal's host is in no licence class of the sources service). Its wording and item numbers were not compared.
