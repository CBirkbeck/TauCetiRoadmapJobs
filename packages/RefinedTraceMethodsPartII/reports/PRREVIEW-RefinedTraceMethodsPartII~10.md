# Review of RefinedTraceMethodsPartII (pull request #10918 at a309255)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `56b665d`. The new cover in §8.1 excludes the nonprincipal-ideal counterexample, and the δ-product rule gives the claimed independence of the generator on every principal open. I checked both claims against akn-delta Definition 2.2 and followed the corrected hypothesis through the agreement theorem in §8.3. Accepted with no findings, four small corrections to untouched text for a separate pull request, no format notes and no outstanding questions for human reviewers.

## C01 — Untouched text: README §§6.2 and 7.2 still request a decomposition that QWittVectors §1.10 supplies

The summary at line 15 and the contract “What QWittVectors must provide” at line 893 leave the impression that the splitting is missing. In `TauCetiRoadmap/QWittVectors/README.md`, lines 226–234, §1.10 gives the splitting over every ℤ_(p)-algebra with restriction, the factor n for V_n, reindexing for F_n and both p-typical operators. Its consumer list names these two sections at line 1385. Cite §1.10 in the summary, contract and six gap references at lines 510, 512, 526, 546, 550 and 564.

## C02 — Untouched text: README §8.1 and the references use extraction line numbers that readers cannot locate

The 73 numbered line references depend on a particular extraction. For instance, “line 296” at line 574 and “line 1974” at line 575 correspond to akn-delta Definition 2.1 and Proposition 9.14. Keep the source numbering, supply a section or printed page where needed, and update the locator convention at line 942.

## C03 — Untouched text: Suggested.lean lines 63–83 restate three theorems proved at the pin

The file presents completed counts as open targets. In `TauCeti/NumberTheory/CuspTruncationSet/Basic.lean`, lines 403–409 and 467–477 identify the two carriers by membership. Lines 587 and 599 prove `TauCeti.ncard_cuspTruncationSet` and `TauCeti.ncard_cuspCoprimeSet` for coprime positive inputs, which covers a,b ≥ 2. In `TauCeti/Combinatorics/Words/NoCyclicRepetition.lean`, line 70, `TauCeti.card_noCyclicRepetition` has the same signature, including d = 0.

Keep the mathematical statements at README lines 51–58 and 101. Add the corresponding `*In Tau Ceti:*` lines, including `TauCeti.cuspCount`, `TauCeti.cuspTruncationSet` and `TauCeti.cuspCoprimeSet`, and retire the redundant Lean declarations and their local definitions.

## C04 — Untouched text: README line 851 and Suggested.lean lines 18–39 understate the pinned library

An implementer could rebuild existing carriers. At `cfcbe3f`, the following files under `TauCeti/` define `TauCeti.DeltaRing` in `RingTheory/DeltaRing/Basic.lean` line 406, `TauCeti.Prism` in `RingTheory/Prismatic/Prism.lean` line 76, `TauCeti.BigWittVector` in `RingTheory/WittVector/Big/Basic.lean` line 84, `TauCeti.MixedComplex` in `Algebra/Homology/MixedComplex/Basic.lean` line 55 and `TauCeti.AlgebraicK2` in `LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/K2.lean` line 66. Cite those carriers and narrow the explanation to the missing general relative K-groups, relative δ-pair cohomology and other structures the headlines still need.

## Verified sound

| Statement | Instances tried | Roadmap value | Independent value | Result / change |
|---|---|---|---|---|
| §8.1 cover, line 572 | p=3, A′=ℤ[t]/(t²+5), φ=id, J=(2,1+t), I=9J, R=A′/9 | J²=(2), index 2, no solution to a²+5b²=2. Old D(1) test had 0 generators. | t³=−5t≡t. Every kernel element 9x has δ(9x)=3x−243x³, square zero in R. | Every cover meets V(3). New test and Definition 2.2 both reject every possible witness. |
| §8.1 locally principal, globally nonprincipal | Same A′, I=3J, R=A′/3, cover D(2), D(3) | Generators 6 and 3(1+t), since (1+t)(1−t)=6. δ(6)=−70≡2. | R₂=𝔽₃×𝔽₃, giving (2,2). R₃=0, where 0=1. | Both accept. No global generator required. |
| §8.1 every generator, line 572 | x,d∈I generate on D(gh). Clear denominators to get sx=cd with s a power of gh. | Modulo p in R, δ(sx)=sᵖδ(x) and δ(cd)=cᵖδ(d). | c/s is a unit by invertibility of I. Thus δ(x)=(c/s)ᵖδ(d) in R_gh/p. | Units descend over D(h) modulo p and lift through all pⁿ. No δ on the localization is required. |
| §8.1 change of open | A′=ℤ[t], φ(t)=t³, p=3, I=(3), R=𝔽₃[t], h=t | δ(3)=−8≡1, δ(3t)=−8t³≡t³. | t³ has inverse t⁻³ on D(t) and value 0 at t=0. | The localized unit condition is essential. |
| §8.1 factorization and prism replacement | A=A′=ℤ_p, R=𝔽_p, I=(p), p=2,3 | δ(2)=−1, δ(3)=−8. Both reduce to 1. | Inverting δ(p) and completing returns ℤ_p. L=𝔽_p[1] has amplitude [1,1]. | Identity factorization works. |
| §8.1 negative Check, line 586 | A′=ℤ_p, R=ℤ/p², p=2,3 | δ(4)=−6≡2 mod 4, δ(9)=−240≡3 mod 9. | For every m≥2 and unit u, δ(pᵐu)≡0 mod p. A cover contains an open through (p). | No witness. |
| §8.1 basis, line 575 | Root cover in akn-delta Lemma 9.13, φ(z)=zᵖ, z↦p | z−p maps to 0, δ(z−p) maps to pᵖ⁻¹−1. | For p=2,3 the values are 1,8, both −1 modulo p. | The cover has a distinguished generator. |
| §8.3 agreement, line 621 | (ℤ_p,𝔽_p), prism (ℤ_p,(p)) | Absolute comparison gives W(𝔽_p)=ℤ_p. | Relative comparison on the prism reduction gives ℤ_p in degree 0. | Same value. |
| §§6.2, 7.2 splitting | p=2, S={1,3}, R=ℤ_(2), V₃(1) | Big Witt coordinates (0,1) give ghosts (0,3). | Two length-one factors give (0,3·1)=(0,3). | C01 |
| §1.1 cusp truncation | a=2, b=3, r=1 | S={1,…,10,12}, so 2·11+2=24. | 3·4+2·1·2·3=24. | C03 |
| §1.1 coprime part | Same inputs | T={1,5,7}, so 2·3=6. | (2·1+1)·1·2=6. | C03 |
| §1.4 cyclic words | (d,m)=(0,1),(1,1),(3,4) | Enumeration gives 0,0,18. | −1+1=0, 0+0=0, 2⁴+2=18. | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.1 | PrismaticCohomology §§0.55–0.56 | yes | yes | Free δ-rings on arbitrary sets, limits and colimits. §0.56 is a bold label. |
| 8.1 | PrismaticCohomology §§0.73–0.76 | yes | yes | Prism maps, crystalline examples and the Breuil–Kisin prism for perfect residue field. §0.75 is in the imported interfaces. |
| 8.1 | DerivedDeRhamCohomology Layer 5 | yes | yes | §§5.1 and 5.16 give sites and amplitude conventions. The relative δ-pair basis is proved here in §8.1. |

- Previous findings: none. C01 “What QWittVectors must provide” and C02 “line 296” remain unchanged at this same head.
- Sample: §8.1 alone intersects the edit among 15 targets. Checked akn-delta v2 §1.1, Definitions 2.1–2.2 and 9.1–9.2, Remarks 2.3 and 2.14, Lemma 9.13, Proposition 9.14 and akn24 §2.3 before Construction 2.21.
- Affected §8.3: akn-delta Theorem 1.2, axiom ($) and Proposition 9.15, pp. 4 and 49. Counting comparisons used hesselholt-cusp-polytopes Corollaries 1.6–1.7 and speirs-axes Lemma 33.
- Libraries: 6 counting declarations and 5 carriers in C03–C04, plus Mathlib/Data/Set/Card.lean lines 646 and 687 and Mathlib/Logic/Equiv/Fin/Rotate.lean lines 28 and 69. All 3 supplier citations resolved on main.
- Automatic checks passed, including text, supplier gaps and targeted build. `depcheck: 160 roadmaps, 1132 edges, 0 problem(s)` and `sections: 0 finding(s) against 56b665dd031e (CYCLE, UNRESOLVED and HELD block)`.
- Lean elaborated with only 3 sorry warnings. All 6 `#check @` types match §§1.1 and 1.4. None of rfl, infer_instance or simp closed a target with the file's imports.
- PR title, description and diff agree. All 9 layers and 40 numbered headings remain. Only §8.1 changed fingerprint, correctly read as strengthened. Only the fingerprint record changed outside the folder. Core flag present.
- Filed text: none found.

Downstream use: §8.3 agreement for relatively quasiregular semiperfectoid pairs, 4 clauses: bounded pair and p-complete R → §8.1, pre-prismatic factorization and prism replacement → §8.1, derived relative complex → PrismaticCohomology §2.1, natural comparison for compatible choices → §8.3.

Overlap check: read RefinedTraceMethods (trace and excision), PrismaticCohomology (δ-rings, prisms and cohomology over prisms) and PrismaticCohomologyPartIII (absolute syntomic complexes) on main and at the listed heads of #4629 and #6810. RefinedTraceMethodsPartII owns pre-prismatic δ-pairs. The §8.1 text in #6810 matches main at line 572 and merges cleanly.

Source independence: changed passages only. Two sentences compared with one source, akn-delta Definition 2.2, the sole changed-passage locator. Only standard terminology and notation coincide. Across the README body akn24 has the largest share, 50 of 218 source-key mentions. No layer was added, removed or reordered, so no contents comparison was required.

Research link: The README summary and akn24 §2.3 connect the relative prismatic theory of Antieau, Krause and Nikolaus (akn-delta, 2023, §§2 and 9) to their 2024 computation of K-groups of finite chain rings by descent from Breuil–Kisin bases.

Scope: mainstream mathematics — the headline targets rest on hn-cusp (Contemp. Math. 749, AMS, 2020), hesselholt-axes (Nagoya Math. J. 185, 2007) and speirs-trunc (Adv. Math., per its arXiv listing). Venues checked on publisher, author and arXiv pages. The change is a correction adding no target; no cited author is the pull request's author.

## Not verifiable

- The description gives no name or revision for the newer library declaration. Neither pinned library contains a pre-prismatic δ-pair definition under that terminology.

## Source issues

- **Misprint** in akn-delta at Lemma 9.13, p. 48: the source says the constructed pre-prismatic pair ends in R; it should be R′, the cover receiving the roots; affects nothing.
- **Error** in akn-delta at diagram (3) before Proposition 9.15, p. 49: the source says the left arrow retains only R and the top arrow includes into δ-pairs fully faithfully; it should be the forgetful map to (A,R) on the left and the map to ((A′,I),R) above; affects nothing.
- **Misprint** in akn24 at §2.3 before Construction 2.21, p. 11: the source says setting the variables to zero gives the constant diagram ℤ_p; it should be W(k), since reduction for k=𝔽_{p²} would otherwise require a unital map to 𝔽_p; affects nothing.
- **Error** in hesselholt-cusp-polytopes at Corollary 1.7, pp. 8–9: the source says Witt module length equals the truncation cardinality for arbitrary commutative k; it should be restricted to fields, since k=𝔽_p×𝔽_p and T={1} give length two instead of one; affects nothing.

## For the human reviewers

- none
