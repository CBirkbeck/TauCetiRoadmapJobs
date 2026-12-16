# Review of StableHomotopyKTheory (pull request #6704 at 8118a5d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `2eed295`. It checked the new §4.24a (Arlettaz's bound on the kernel of the Hurewicz map of K-theory), its sentences in the Layer 4 Dependencies, the scope section and the AlgebraicKTheory contract, and the two new references. The integers Lₖ and Rⱼ, the three clauses and route steps (i)–(iv) were recomputed and hold, and step (i) was checked against Cartan's Théorème 2. The one finding is about ownership, not mathematics: BernoulliBoundsForClassGroupEigenspaces 9.8 (a) on `main` already states and claims this bound, and only #3027 hands it over to §4.24a. So once this part merges alone, `main` has two owners of the bound. There is also one format note. For the human reviewers: Arlettaz's survey still could not be read, and the order in which the two pull requests merge settles R01.

## R01 (P2) — Once this pull request merges, `main` has two owners of the bound on the kernel of the Hurewicz map Kₘ(R) → Hₘ(GL(R);ℤ)

Until #3027 merges, an implementer would find this theorem planned twice on `main`. Each copy has its own route, and one of them says no supplier states the result. §4.24a (README line 1731) and the new clause in the scope section (line 2819) claim the bound for this roadmap.

BernoulliBoundsForClassGroupEigenspaces (under `RiemannHypothesisForDirichletLFunctions`) already states it on `main`. Its 9.8 (a) (that README, lines 445–447) gives, for every m ≥ 1 and every ring, a degree-only integer Rₘ that kills the kernel. Its route (lines 457–463) proves this through the stable homology of Eilenberg–MacLane spectra and calls it "a step of this route, stated in no supplier". Its ownership paragraph (line 936) claims the "explicit torsion bounds … for K-groups (Layer 9)". The first clause of §4.24a is that statement with Rₘ made explicit. Once §4.24a lands, that sentence is false.

The handover exists only at the head of #3027. There, 9.8 (a) cites "the positive integer `R_m` of StableHomotopyKTheory §4.24a" and its route reads "(a) is StableHomotopyKTheory §4.24a". Its `*Needs:*` line and its contract for StableHomotopyKTheory name §4.24a. The description says this part merges first and mentions the analogous overlap of LengthBoundsInPadicFamilies, but not this one.

The owner should be this roadmap: BernoulliBoundsForClassGroupEigenspaces already cites StableHomotopyKTheory as a supplier, so the citation has to come from it. The smallest repair is to carry #3027's change to that README's 9.8 (the statement of (a), its route, its `*Needs:*` line, its Layer 9 Dependencies and its contract for StableHomotopyKTheory) into this pull request, as the pull request already does for the repointed citations in WachLatticesOverTheCyclotomicTower, and to name the handover in the description. Another way would be to leave §4.24a to #3027, where it travels with that change. #6707 also changes that folder and keeps 9.8 (a) as its own.

## N01 — The Séminaire Cartan exposé cited in step (i) of §4.24a is missing from the References

Step (i) of the route (line 1743) cites "Séminaire H. Cartan 1954/55, exposé 11, Théorème 2", but the References (lines 2887–2924) gained only the two Arlettaz entries. An entry would help a reader: H. Cartan, Détermination des algèbres H*(Π,n;ℤ), Séminaire Henri Cartan 7 (1954/55), exposé 11.

## Previous findings

The previous review read the same text at the head of #3027 (`9b33c79`). It had no finding, no small correction and no format note, so there is nothing to account for. §4.24a here is word for word the section at #3027's head, which is still open.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §4.24a, Lₖ | k = 1,…,20, all primes p ≤ k+2 | 1,2,2,6,6,2,2,30,30,2,2,42,42,2,2,30,30,2,2,66; 3∣Lₖ for k = 4,5,8,9,12,13,16,17,20; 5∣Lₖ for 8,9,16,17 | agrees with L₂…L₈ as stated |
| Lₖ against H_*(Hℤ;ℤ) | Sq¹-pairs mod 2; A/Aβ mod 3 | 2-torsion in H₂, H₄, H₆; 3-torsion in H₄, H₈, H₁₂; Tor term adds degree k+1 | same primes as the definition |
| §4.24a, Rⱼ and prime criterion | j = 2,…,20 | 2, 4, 24, 144, 288, 576, 17280; p first divides L_{2p−2}, so p∣Rⱼ ⟺ p ≤ j/2+1, checked for j ≤ 20 | agrees |
| Clause 1, m = 1 | any ring; zero ring | K₁ = GL/E = GL/[GL,GL] = H₁(GL); both sides 0 for R = 0 | isomorphism, as stated |
| Clause 1, m ≥ 2 | Y with Ω^rY ≃ BGL⁺, b = r+1, t = m+r−1 | Hom part on H_{m+r+1}: L_m⋯L₂ = Rₘ; Ext part on H_{m+r}: R_{m−1}; split sum, killed by Rₘ | holds |
| Clause 1 against quotations | Banaszak arXiv:1208.2137 line 947; Soulé math/9812171 line 347; BFEH arXiv:1406.5953 line 145 | Cor. 7.19 as quoted: h₂ₙ injective mod ℓ > n+1, the primes of R₂ₙ; Soulé and BFEH quote 1991 Thm 1.5 with primes ≤ (m+1)/2 | clause 1 matches Cor. 7.19; never stronger than the 1991 quotation |
| Clause 2 (E(R)) | BE⁺ 1-connected, b = r+2; m = 2, 3 | bound R_{m−1}; m = 2: R₁ = 1, Hurewicz iso; m = 3: R₂ = 2 | holds |
| Clause 3 (St(R)) | b = r+3; §3.33 fibre BK₂ → BSt⁺ → BE⁺ | πₘ(BK₂) = 0 for m ≥ 2, so πₘ(BSt⁺) = Kₘ for m ≥ 3; bound R_{m−2}, m = 3: iso | holds |
| Step (i) | n = 3, i = 5; n = 2, i = 4; i = n+1 | H₅(K(A,3)) = A/2A, killed by L₂ = 2; H₄(K(ℤ/2,2)) = ℤ/4 lies outside i < 2n; H_{n+1} = 0, L₁ = 1 | holds; range needed |
| Step (i) against Cartan | exposé 11, Théorème 2 (Cartan line 395) | stable A_q(Π), n > q: A₁ = 0; for q ≥ 2, the p-part is a sum of Π/pΠ and ₚΠ over admissible words with a₁ ≡ 0 mod 2p−2 | exponent p; supports (i) |
| Step (ii) | induction on t through K(πₜ,t) → Y[t] → Y[t−1] | Serre sequence exact below b+t ≥ 2b > i; product grows by L_{i−t} | holds |
| Step (iv) | K(π,m) → X[m] → X[m−1] | transgression τ(ι) = k; ρk = 0 ⟺ ρι lifts to H^m(X;π) ⟺ θ∘h = ρ; Ext(H_{m−1}K(π,m), π) = 0 | iff holds |
| "Prove first" comparison | π₀ uncountable (Pic of an affine elliptic curve over ℂ) | classes [Rⁿ] form a countable cofinal submonoid by §4.15; W IV Thm. 4.4.3 hypothesis met | holds |
| R01: ownership of the bound | main vs #3027 head | main: 9.8 (a) states the bound with its own route ("stated in no supplier"); #3027: 9.8 (a) cites §4.24a | two owners between the merges |
| Sample §4.15 (cited by §4.24a) | W IV Example 4.1.1(c), p. IV.36 | based free F(R) = ∐GLₙ(R) (WeibelKbookIV line 1722, page marked 36); `Module.Finite.exists_comp_eq_id_of_projective` in Mathlib/RingTheory/Finiteness/Projective.lean | locator and declaration correct |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a | GeneralizedCohomology G2.8 | yes, README line 842 | yes | group completion of special Γ-spaces (McDuff–Segal) |
| §4.24a | AlgebraicTopology 8.3 | yes, README line 3086 | yes | the absolute Hurewicz map, Tau Ceti `HomotopyGroup.hurewicz` |
| §4.24a | DGFloer Layer 1 item 2 | yes, §1.2, README line 326 | yes | homological Serre spectral sequence, arbitrary base, no finite-type bound |
| §4.24a | DGFloer Layer 1 item 4 | yes, §1.4, README line 490 | yes | functorial K(A,n), the realisation of Γ(A[n]) for n ≥ 2 |
| §4.24a | AlgebraicKTheory 5.1 | yes, README line 487 | yes | St∞(R) → E∞(R) universal central extension, every ring |
| Layer 4 Dependencies, line 1867 | the same five | yes | yes | names exactly the cross-roadmap items of the `*Needs:*` line |
| AlgebraicKTheory contract, line 2841 | AlgebraicKTheory 5.1 | yes | yes | AlgebraicKTheory's own scope says this roadmap consumes the three defining conditions of 5.1 |

- Source locators checked against the text: 4. W IV Remark 4.11.2 (p. IV.45, line 2118), Thm. 4.4.3 (p. IV.39, line 1866), Example 4.1.1(c) (p. IV.36). Cartan, exposé 11, Théorème 2.
- Internal citations resolved: 12, namely §§1.32, 3.12, 3.20, 3.31, 3.33, 3.36, 4.9, 4.14, 4.15, 4.17, 4.21 and 4.24. §3.31 gives BE(R)⁺ as the universal cover. §3.33 gives BA → BE⁺ → BP⁺ for a universal central extension of a perfect group.
- Library declarations opened at the pin: 2 (`Module.Finite.exists_comp_eq_id_of_projective`, `HomotopyGroup.bijective_hurewicz`).
- Cross-roadmap citations resolved: the five rows above on `main`. BernoulliBoundsForClassGroupEigenspaces 9.8 was read on `main`, at #3027's head and at #6707's head.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged by the pull request. `lake env lean` gives 11 `sorry` warnings and nothing else. §4.24a is not among the overview's headline theorems, so no declaration is owed.
- Record: against the merge base, no layer or item is removed, renumbered or retitled; the only new id is 4.24a. §4.24a is word for word the section at #3027's head.
- Downstream use: BernoulliBoundsForClassGroupEigenspaces 9.8 (a) at #3027's head, 4 clauses: ring R → §4.14; Kₘ(R) = πₘ(BGL(R)⁺) → §4.14 with §4.24a's comparison; Hurewicz map → AlgebraicTopology 8.3 with §§3.12, 1.32; Rₘ → §4.24a.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology, and, for the new object, BernoulliBoundsForClassGroupEigenspaces and ArithmeticKTheoryPartII. The Γ-space group completion is owned by GeneralizedCohomology G2.8, and the Hurewicz map by AlgebraicTopology 8.3; both are cited. GeneralAlgebraicKTheory states no Segal-machine comparison and no Hurewicz bound. The Hurewicz-kernel bound is owned by §4.24a here and also, on `main`, by BernoulliBoundsForClassGroupEigenspaces 9.8 (a); its owner should be this roadmap (R01). ArithmeticKTheoryPartII 8.3 is a p-local comparison for rings with finitely generated K-groups. The other open pull requests that change this folder (#3027, #5417, #2772) merge cleanly with it, and none drops an id cited here.

Source independence: changed passages only; 4 passages compared with 2 sources (WeibelKbookIV, Cartan exposé 11). Nothing is shared beyond standard terms ("group completion", "countable cofinal submonoid", "infinite loop space"). Arlettaz 2000, the source of §4.24a's statements and route, could not be read. The largest share of the README's locators is W IV, with 115 mentions. Contents were not compared, since no layer is added, removed or reordered.

Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ). Soulé (1999, proof of Theorem 2) and Bayer-Fluckiger–Emery–Houriet (2014, §3.1) use it to bound torsion in Kₘ of rings of integers, and Banaszak (2012, proof of Theorem 4.8) uses it for wild kernels. This rests on the README and on those three texts, read.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), Definitions 7.11 and 7.14, Lemmas 7.4 and 7.12, Proposition 7.10, Corollaries 7.13, 7.16 and 7.19, Theorems 7.15 and 7.17, pp. 52–55. The sources service timed out on the journal's host (mat.uab.cat) through the DOI. The statements were checked by computation instead, and against Banaszak's quotation of Corollary 7.19.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- Sample targets 1.12, 1.22, 1.24, 2.8, 2.14, 2.17, 2.23, 2.33, 3.8, 4.5, 4.10, 4.16 and 4.29 lie in text the change neither touches nor affects; their locators were not checked.

Automatic checks set aside as false positives: the elaborated-signature scan reported category instances dropped from four declarations of the unchanged `Suggested.lean`. The instances are present in the elaborated types, under renamed universe variables.

## Source issues

- none

## For the human reviewers

- Merge order: #3027's change to BernoulliBoundsForClassGroupEigenspaces 9.8 (a) cites §4.24a (R01). If that change reaches `main` together with this part, R01 does not arise. #6707 also changes that folder and keeps 9.8 (a) as its own.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal host timed out). Its wording and the numbering of the items §4.24a cites were not compared.
