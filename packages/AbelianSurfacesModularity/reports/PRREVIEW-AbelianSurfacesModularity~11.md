# Review of AbelianSurfacesModularity (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. Checked: the three supplier sections the change now names (LocalGaloisDeformationRings §2.31, ArithmeticGaloisRepresentations §7.13, PotentialAutomorphyInfrastructurePartII §5.10, at this head) against their uses in §§2.3, 3.2, 4.5, 6.1 and 6.6; the sampled locators of §§3.2 and 6.6 against BCGP25 and ZARHIN00; the supply order; the elaboration. Accepted, with no finding. There are three small corrections: the integral-enormity contract is now left asking only for an alternative that no section uses; two passages still treat the symplectic-matrix test as contracted, though §5.10 now states it; and the paraphrase of §2.31 leaves out its case i = j. There is one format note on untouched text. Nothing is left for a human to decide.

## C01 — Every use of integral enormousness here is the Sp₄-closure case that ArithmeticGaloisRepresentations §7.13 now states, so the integral-enormity contract is left asking for an alternative no section uses

The sentence appended to the contract (line 1112) keeps the contract declared "for the rest", chiefly the induced SL₂ × SL₂ alternative of BCGP25 Corollary 7.1.4. A supplier would be asked for work that nothing here consumes. Integral enormousness is used in only two places:

- §3.2, at p = 2: the Sp₄ Zariski closure plus the order-five element, whose characteristic polynomial X⁴+X³+X²+X+1 has four distinct roots in 𝔽₁₆.
- §6.1, at p > 2: hypotheses (4) and (7).

Both are §7.13(a) combined with (c), taking Γ = G_ℚ and Δ = G_ℚ(ζ_p∞). This is also the route of BCGP25's proof of Theorem 8.3.2(c) (p. 186), which uses only the first alternative of Corollary 7.1.4. Even so, the Needs lines of §3.2 (line 370) and §6.1 (line 743) still read "ArithmeticGaloisRepresentations §7.11 (integral-enormity contract)" and do not cite §7.13. A reader who follows them reaches §7.11, which defines only residual enormousness for p ≥ 3.

The fix would be to cite §7.13(a) and (c) in those two Needs lines. Then either close the contract, as the change does for the unramified-lift contract, or name the section that needs the induced alternative.

## C02 — Two passages still treat the symplectic-matrix test as contracted, although PotentialAutomorphyInfrastructurePartII §5.10 now states it

Line 1146 ends: "the translation to the symplectic matrix and its class count are the further contract below". Two lines later, the appended sentence says that §5.10 gives that translation and that the contract is only for the count.

§5.10(2)–(3) state exactly the test used in §2.3. For the antidiagonal J we have J⁻¹ = J, the i-th diagonal entry of gJ is g_{i,5−i}, and I + E₁₄ gives (1,0,0,0). Even so, the Needs line of §2.3 (line 279) cites only PL.4.

The fix would be to end line 1146 with "§5.10 translates it to the symplectic matrix; the class count is the further contract below", and to add §5.10 to the Needs line of §2.3.

## C03 — The paraphrase of LocalGaloisDeformationRings §2.31 does not say that the ratio of an eigenvalue to itself counts

Line 1134 assumes "no ratio of Frobenius eigenvalues equal to the residue cardinality". If this is read as ratios of two different eigenvalues, the hypothesis is empty in rank one, and the sentence is false when q ≡ 1 mod p. Example: p = 3, ℓ = 7, trivial residual character. Over 𝔽₃[ε], the lift with inertia generator 1 + ε and Frobenius 1 satisfies (1+ε)⁷ = 1+ε, so it is a ramified lift (it is the Check of §2.2 there).

§2.31 itself says "the case i=j included", and that case forces q ≢ 1 mod p. Both uses here have ℓ = 2 and p = 3, so q = 2 ≢ 1 mod 3 and §§4.5 and 6.6 are unaffected. The fix would be to add "the ratio of an eigenvalue to itself included, so that q ≢ 1 mod p".

## N01 — Untouched text: README, throughout (for example the locators of §4.5, line 486, and §6.6, line 811)

Source locators end with line numbers of a text extraction ("line 8943", "line 9671"), which a reader holding BCGP25 cannot resolve. The theorem numbers and printed pages already given are enough; dropping the line numbers belongs to a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.5(b) with the new citation of §2.31 | ℓ=2, p=3, q=2; class 4C/12C, char. poly (X²+X+2)² | α=1+i∈𝔽₉: α²=2i, α⁴=2; roots α, α³=1+2i; ratios 1, ±i (orders 1, 4) ≠ q=−1 (order 2) | every lift unramified, then NOS gives good reduction; as in BCGP25 Lemma 9.2.7 proof, p. 195 | none |
| §6.6 with the new citation of §2.31 | (X²−X+2)²: roots −α, −α³ | same ratio set {1, ±i}; q=2≢1 mod 3, so the case i=j holds | matches BCGP25 Remark 9.5.6, p. 209 | none |
| §6.6 hypotheses (sample) | BCGP25 Thm 9.5.5 (1)–(4), pp. 208–209 | 15 images + End=ℤ; unramified at 2; good ordinary at 3, no repeated roots; bad at 2 | hypotheses and locators agree | none |
| §2.31 paraphrase (line 1134) | d=1, p=3, ℓ=7 | Σ=1+ε, Φ=1: Σ⁷=1+7ε=1+ε, ramified; inclusive reading excludes it (7≡1), exclusive reading admits it | readings differ when q≡1 mod p; agree here (q=2, p=3) | C03 |
| Integral-enormity sentence: (b) "no instance at p = 2" | h=[[0,B],[C,0]] | char poly det(X²−BC)=f(X²)=(X²+√a·X+√b)² in char 2 | never four distinct eigenvalues: true | none |
| §3.2 integral enormousness (sample) | order-5 element of A₅(b), p=2 | X⁴+X³+X²+X+1 irreducible over 𝔽₂ (ord₅2=4), 4 distinct roots in 𝔽₁₆; ℤ₂^× is pro-2 | §7.13(a)+(c) suffice; BCGP25 Thm 8.3.2(c) uses Cor 7.1.4 (A) only | C01 |
| §3.2 locators (sample) | Thm 8.3.2 pp. 185–186; §8 intro pp. 179–180; ZARHIN00 Thm 4.1 p. 5, Lemma 3.1 p. 3 | hypotheses (1)–(3) match; Zarhin 4.1 is the 5-point module, 2.1 Jacobians only | verified | none |
| §6.1 integral enormousness | p=3, X⁴+1 in GSp₄(𝔽₃) | 4 distinct primitive 8th roots in 𝔽₉; Gal(ℚ(ζ_3∞)/ℚ(ζ₃)) pro-3 | §7.13(a)+(c) with hypotheses (4), (7) | C01 |
| Strong-odd sentence (§5.10) | antidiagonal J, n=4 | J²=I; (gJ)_ii=g_{i,5−i}; I+E₁₄→(1,0,0,0); I+E₁₃+E₂₄→0 | agrees with §2.3 Checks and §5.10 Checks | C02 |
| Remaining count n+1+⌊n/2⌋ | n=1,2,3 | 2 (SL₂(2^f)); 4 = S₆ classes {1, 15, 45, 15}; 5 (Sp₆(2): four involution classes + 1) | true; BCGP25 Remark 5.2.8, p. 119 | none |
| Headline theorems (Suggested.lean) | unchanged; no declarations | docstring lists eight non-statable groups; nothing to `#check` | elaborates, no warnings | none |

- Source locators checked against the text: 12. BCGP25: Theorem 9.5.5 and Remark 9.5.6 (lines 9671, 9700); Lemmas 9.2.6–9.2.7 (lines 8943, 8983); Theorem 8.3.2 (line 8546); §8 introduction (line 8249); Definition 7.1.1, Lemma 7.1.2 and Corollary 7.1.4 (lines 6927–6982); Lemma 5.2.7 and Remark 5.2.8 (lines 5348, 5357). ZARHIN00: Theorem 2.1, Lemma 3.1 and Theorem 4.1 (lines 54, 113, 186).
- Cross-roadmap citations resolved at this head: LocalGaloisDeformationRings §§2.2 and 2.31, plus its back-reference to §§4.5 and 6.6; ArithmeticGaloisRepresentations §§7.11 and 7.13; PotentialAutomorphyInfrastructurePartII §5.10 and PL.4 (= §5.2); on main, GSp4NonregularModularityLifting §10.1.
- Merge order: ArithmeticGaloisRepresentations (63), LocalGaloisDeformationRings (94) and PotentialAutomorphyInfrastructurePartII (306) all come before this roadmap (437). Dependency check output: `depcheck: 48 roadmaps, 207 edges, 0 problem(s)`.
- Record: every layer of the README at the merge base is kept under its id. The change removes only the unramified-lift contract, now cited as §2.31, and one sentence pointing to it.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII. The objects the change touches have these owners, none of which is one of those three or this roadmap:
  - integral enormousness: ArithmeticGaloisRepresentations §7.13 (GSp4NonregularModularityLifting only consumes it);
  - unramified lifts without eigenvalue ratio q: LocalGaloisDeformationRings §2.31;
  - the symplectic strong-oddness test: PotentialAutomorphyInfrastructurePartII §5.10.
- Open pull requests: #4856 changes §0.3 and other supplier paragraphs of this README on other lines, with no conflict in this file. #4629 uses none of the ids §2.31, §7.13 or §5.10.
- Automatic checks: all passed, the only note being the bare `import Mathlib`. `lake env lean` on Suggested.lean exits 0 with no output. Library declarations opened: none, since the changed text names none. Downstream use: not run (review of a change).
- Source independence: changed passages only. 3 prose passages (the new LocalGaloisDeformationRings paragraph and the two appended contract sentences) were compared with 1 source (BCGP25 Lemma 9.2.7 proof, Remark 9.5.6, Definition 7.1.1, Lemma 7.1.2, Corollary 7.1.4, Lemma 5.2.7, Remark 5.2.8); nothing is shared beyond forced terms. Largest share: BCGP25, 171 of 200 source citations. Contents not compared, since no layer is added, removed or reordered.
- Research link: the endpoints are Boxer–Calegari–Gee–Pilloni 2025's modularity theorems for abelian surfaces over ℚ (Theorems A and B, the bad-reduction-at-2 theorem, 32 of 34 Galois types), extending their 2021 potential modularity. The changed contracts feed the 2-adic and 3-adic lifting steps (BCGP25 Theorems 7.5.11, 8.3.2, 9.5.1). This rests on the README summary and BCGP25.

## Not verifiable

- none

## Source issues

- **Gap** in BCGP25 at the proof of Theorem 8.3.2, p. 186: the source derives End = ℤ over ℚ̄ from Zarhin's Theorem 2.1, which covers only hyperelliptic Jacobians y² = f(x) whose f has Galois group S_n or A_n. It should cite Zarhin's Theorem 4.1 (the five-point module) with the endomorphism-algebra argument of his §3, which works for any such abelian surface. Affects the proof.
- **Misprint** in BCGP25 at the proof of Lemma 9.2.7, p. 195: the source says that H²(G_ℚ₂, ρ̄_{A,3}) vanishes. It should be H²(G_ℚ₂, ad ρ̄_{A,3}), the dual of H⁰(G_ℚ₂, ad ρ̄_{A,3}(1)), which is what the eigenvalue-ratio condition controls. Affects nothing.

## For the human reviewers

- none
