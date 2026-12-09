# Review of AbelianSurfacesModularity (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. Checked: the three supplier sections the change names (LocalGaloisDeformationRings §2.31, ArithmeticGaloisRepresentations §7.13, PotentialAutomorphyInfrastructurePartII §5.10, as they are at this head) against their uses in §§2.3, 3.2, 4.5, 6.1 and 6.6; the sampled locators of §§4.5 and 6.6, and those of §3.2, against BCGP25 and ZARHIN00; the supply order; the elaboration. The head is the one the earlier review read: that review had no finding, and its three small corrections and one format note are not repaired and are restated here. Accepted, with no finding; three small corrections (the integral-enormity contract now asks only for an alternative that no section uses, two passages still treat the symplectic-matrix test as contracted, and the paraphrase of §2.31 leaves out its case i = j) and one format note on untouched text. Nothing is left for a human to decide.

## C01 — Both uses of integral enormousness are the Sp₄-closure case that ArithmeticGaloisRepresentations §7.13 now states, so the contract that stays declared asks for an alternative no section uses, and the two Needs lines still point at §7.11

The sentence appended to the contract (in the supplier paragraph for ArithmeticGaloisRepresentations, line 1112) keeps it declared "for the rest", chiefly the induced SL₂ × SL₂ alternative of BCGP25 Corollary 7.1.4. A supplier is thereby asked for a statement nothing here consumes, and a reader following the Needs lines does not reach the section that does supply what is used. Integral enormousness is used twice: in §3.2 at p = 2 (Sp₄ Zariski closure and the order-five element, whose characteristic polynomial X⁴+X³+X²+X+1 is irreducible over 𝔽₂ and has four distinct roots in 𝔽₁₆), and in §6.1 at p > 2 (hypotheses (4) and (7)). Both are §7.13(a) with (c), for Γ = G_ℚ and Δ = G_ℚ(ζ_p^∞); BCGP25's proof of Theorem 8.3.2(c), p. 186, likewise uses only alternative (A) of Corollary 7.1.4. Yet the Needs lines of §3.2 (line 370) and §6.1 (line 743) read "ArithmeticGaloisRepresentations §7.11 (integral-enormity contract)", and §7.11 defines only the residual enormous, tidy and vast conditions for p ≥ 3.

The smallest change: cite §7.13(a) and (c) in those two Needs lines; then either close the contract, as the change does for the unramified-lift contract, or name the section that needs the induced alternative.

## C02 — Two passages still treat the symplectic-matrix test as contracted, although PotentialAutomorphyInfrastructurePartII §5.10 now states it

The supplier paragraph for PotentialAutomorphyInfrastructurePartII ends (line 1146) "the translation to the symplectic matrix and its class count are the further contract below", and the sentence the change appends two lines later says that §5.10 gives that translation and that the contract is for the count alone. §5.10(2)–(3) is exactly the test of §2.3: for the antidiagonal J one has J⁻¹ = J, the i-th diagonal entry of gJ is g_(i,5−i), and I + E₁₄ gives (1,0,0,0) while I + E₁₃ + E₂₄ gives 0, as in the Checks of §2.3. The Needs line of §2.3 (line 279) nevertheless cites only PL.4.

The smallest change: end line 1146 with "§5.10 translates it to the symplectic matrix; the class count is the further contract below", and add §5.10 to the Needs line of §2.3.

## C03 — The paraphrase of LocalGaloisDeformationRings §2.31 does not say that the ratio of an eigenvalue to itself counts

The new supplier sentence (line 1134) assumes "no ratio of Frobenius eigenvalues equal to the residue cardinality". Read as ratios of two different eigenvalues, the hypothesis is empty in rank one and the sentence is false when q ≡ 1 mod p: for p = 3, ℓ = 7 and the trivial residual character, the lift over 𝔽₃[ε] with Frobenius 1 and inertia generator 1 + ε satisfies (1+ε)⁷ = 1 + 7ε = 1 + ε and is ramified. §2.31 itself says "the case i=j included", which forces q ≢ 1 mod p. Both uses here have ℓ = 2 and p = 3, so q = 2 ≢ 1 mod 3 and §§4.5 and 6.6 are unaffected. The smallest change: add "the ratio of an eigenvalue to itself included, so that q ≢ 1 mod p".

## N01 — Untouched text: README, throughout (for example the locators of §4.5, line 486, and of §6.6, line 811)

88 source locators end with a line number of a text extraction ("line 8943", "line 9671"), which a reader holding BCGP25 cannot resolve; the change adds none. The theorem numbers and printed pages already given suffice; dropping the line numbers belongs to a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.5(b) with the new citation of §2.31 (sample) | ℓ=2, p=3, q=2; classes 4C/12C, (X²+X+2)² | α²=2α+1, α⁴=2=−1, order 8; roots α, α³; ratios 1, α^(±2) of orders 1, 4; q=−1 of order 2 | hypothesis of §2.31 holds, lifts unramified; BCGP25 Lemma 9.2.7, pp. 194–195 | none |
| §4.5 locators (sample) | BCGP25 Lemmas 9.2.6, 9.2.7, 9.2.11, 9.2.12, 9.2.19 | printed pages 193–195, 196, 199; hypotheses of (a), (b), (c), (e) match | verified; (d) deliberately refines Lemma 9.2.12 by polarization | none |
| §6.6 with the new citation of §2.31 (sample) | (X²−X+2)²: roots −α, −α³ | same ratio set {1, α^(±2)}; q=2≢1 mod 3, so the case i=j holds | matches BCGP25 Remark 9.5.6, p. 209 | none |
| §6.6 hypotheses (sample) | BCGP25 Theorem 9.5.5 (1)–(4), pp. 208–209 | 15 images and End=ℤ; unramified at 2; good ordinary at 3 without repeated roots; bad at 2 | hypotheses and pages agree | none |
| §2.31 as paraphrased at line 1134 | d=1, p=3, ℓ=7 | Σ=1+ε, Φ=1: Σ⁷=1+7ε=1+ε, ramified; inclusive reading excludes it (7≡1 mod 3), exclusive admits it | readings differ when q≡1 mod p; agree here | C03 |
| §2.31 proof step | Σ=1+X, X in 𝔪ⁿ | ΦXΦ⁻¹≡qX mod 𝔪ⁿ⁺¹; conjugation eigenvalues α_i/α_j; q not among them iff α_i≠qα_j for all i, j | X≡0; induction and separatedness give Σ=1 | none |
| Contract sentence: criterion (b) "no instance at p = 2" | h=[[0,B],[C,0]] | det(X−h)=det(X²−BC)=f(X²); mod 2 this is (X²+√a·X+√b)² | never four distinct eigenvalues: true | none |
| §3.2 integral enormousness | order-5 element of A₅(b), p=2 | X⁴+X³+X²+X+1 irreducible over 𝔽₂ (2 has order 4 mod 5), 4 distinct roots in 𝔽₁₆; order prime to 2 | §7.13(a)+(c) suffice; BCGP25 Theorem 8.3.2(c), p. 186, uses Corollary 7.1.4(A) | C01 |
| §6.1 integral enormousness | hypotheses (4), (7), p>2 | (A1) = (4), (A2) = (7) of BCGP25 Corollary 7.1.4, p. 154; §7.13(a)+(c) with Γ=G_ℚ | covered by §7.13; §7.11 is residual, p≥3 | C01 |
| Strong-odd sentence (§5.10) | antidiagonal J, n=4 | J²=I; (gJ)_ii=g_(i,5−i); I+E₁₄→(1,0,0,0); I+E₁₄+E₂₃→(1,1,0,0); I+E₁₃+E₂₄→0; ᵗgJg=J+2E₄₄=J | agrees with §2.3 Checks and BCGP25 Lemma 5.2.7, pp. 118–119 | C02 |
| Remaining count n+1+⌊n/2⌋ | n=1, 2 | n odd classes + (1+⌊n/2⌋) others: 2 for n=1; 4 for n=2 (two odd, two not, §2.3) | BCGP25 Remark 5.2.8, p. 119 | none |
| Headline theorems (Suggested.lean) | unchanged; no declaration | docstring names eight non-statable groups; nothing to `#check` | elaborates, no output | none |

- Source locators checked against the text: 13. BCGP25: Lemmas 9.2.6, 9.2.7 (lines 8943, 8983), 9.2.11, 9.2.12 (lines 9051, 9057), 9.2.19 (line 9226); Theorem 9.5.5 and Remark 9.5.6 (lines 9671, 9700); Theorem 8.3.2 (line 8546); Definition 7.1.1, Lemma 7.1.2, Corollary 7.1.4 (lines 6927–6982); Lemma 5.2.7, Remark 5.2.8 (lines 5348, 5357). ZARHIN00: Theorems 2.1, 4.1 and Lemma 3.1 (lines 54, 186, 113).
- Cross-roadmap citations resolved at this head: LocalGaloisDeformationRings §§2.2 and 2.31 (and its back-reference to §§4.5 and 6.6 here); ArithmeticGaloisRepresentations §§7.11 and 7.13; PotentialAutomorphyInfrastructurePartII §§5.2 (= PL.4) and 5.10. No `gap:unramified-lift-rigidity` token remains in the README.
- Merge order: ArithmeticGaloisRepresentations (63), LocalGaloisDeformationRings (94), PotentialAutomorphyInfrastructurePartII (306) precede this roadmap (437); all three are on `main`, and the new sections are added by this pull request. Dependency check output: `depcheck: 47 roadmaps, 204 edges, 0 problem(s)`.
- Record: no heading, layer or Lean declaration removed or retitled; the change removes only the unramified-lift contract (now the citation of §2.31) and the sentence pointing to it. No file outside the pull request's own roadmap folders changes.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII; of the objects the change touches, integral enormousness is owned by ArithmeticGaloisRepresentations §7.13 (GSp4NonregularModularityLifting consumes it), strong residual oddness by PotentialAutomorphyInfrastructurePartII §§5.2 and 5.10 (OrdinaryAutomorphicFormsAndModularityLiftingPartII consumes it), unramified lifts without eigenvalue ratio q by LocalGaloisDeformationRings §2.31; none is stated a second time here.
- Open pull requests: the two others that touch folders of this pull request conflict with it only in other roadmaps' READMEs, and the description states the order of merging; none drops an id cited here.
- Automatic checks: all passed (one note, the bare `import Mathlib`). `lake env lean` on `TauCetiRoadmap/AbelianSurfacesModularity/Suggested.lean` exits 0 with no output. Library declarations opened: none (the changed text names none). Pull-request text: the two contracts it says stay declared and the one it says is closed agree with the head; 10 contracts listed, 31 READMEs. Downstream use: not run (review of a change).
- Source independence: changed passages only; 3 passages (the new LocalGaloisDeformationRings paragraph and the two appended contract sentences) compared with 1 source (BCGP25 at Lemma 9.2.7, Remark 9.5.6, Definition 7.1.1, Corollary 7.1.4, Lemma 5.2.7, Remark 5.2.8), none shared beyond forced terms; largest share BCGP25, 171 of 200 source citations; contents not compared (no layer added, removed or reordered).
- Research link: the endpoints are the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni 2025 (Theorems A and B, bad reduction at 2, 32 of 34 Galois types), extending their 2021 potential modularity; the changed contracts feed the 2-adic and 3-adic lifting steps (Theorems 7.5.11, 8.3.2, 9.5.1). Rests on the README summary and BCGP25.

## Not verifiable

- none

## Source issues

- **Gap** in BCGP25 at the proof of Theorem 8.3.2, p. 186: the source derives End = ℤ over ℚ̄ for an arbitrary abelian surface from Zarhin's Theorem 2.1, which treats only Jacobians of y² = f(x) with f irreducible of Galois group S_n or A_n; it should be Zarhin's Theorem 4.1 with the endomorphism-algebra argument of his §3 (Lemma 3.1), applied to the 2-torsion module; affects the proof.
- **Misprint** in BCGP25 at the proof of Lemma 9.2.7, p. 195: the source says the second cohomology of G_ℚ₂ with coefficients in the mod-3 representation vanishes; it should be coefficients in its adjoint, dual to H⁰ of the twisted adjoint, which the eigenvalue-ratio condition controls; affects nothing.

## For the human reviewers

- none
