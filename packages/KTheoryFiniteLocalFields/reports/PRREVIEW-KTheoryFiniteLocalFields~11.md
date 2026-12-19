# Review of KTheoryFiniteLocalFields (pull request #7211 at 13af304)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `f50dae0`. Accepted: no finding remains. The previous review's finding (the Needs line of §6.10) and its five corrections in changed text and its format note are repaired at this head; the repaired mathematics (exactness of the coniveau E₁ rows on semilocal schemes, the proof of homotopy invariance of étale cohomology in §3.0a, the range of the comparison in §3.0b and its Checks) was recomputed and holds, and every supplier section the changed text cites exists and states what is used. There is one small correction, in untouched text, and no format note. Two questions go to the human reviewers: this roadmap and MotivesAndAlgebraicCycles cite each other (the section graph stays acyclic), and the licence of archived links.

## C01 — Untouched text: README §3.2, Needs line: the bare §3.0 after ClassicalArithmeticCompletion's name reads as a section of that roadmap

The Needs line of §3.2 (line 570) reads "ClassicalArithmeticCompletion §1.14, §3.0 and AlgebraicKTheory A5". The §3.0 meant is this roadmap's own, but standing after the other roadmap's name it continues that roadmap's list, so the edge from §3.2 to this roadmap's §3.0 is lost when the order of work is computed. Would read: "ClassicalArithmeticCompletion §1.14; §3.0; AlgebraicKTheory A5". The pull request did not write this line; the fix belongs in a separate one.

## Previous findings

- R01 (the Needs line of §6.10 omitted §3.0b): repaired. Line 1505 now reads "§§3.0–3.0a for Milnor residues, arbitrary finite-extension norms and filtered colimits; §3.0b for the norm-residue comparison".
- C01 (scope paragraph credited the comparison to §3.0a): repaired. Line 1757 now reads "followed by the additional motivic-to-K tower and the étale cycle class map; §3.0b owns the norm-residue comparison on these complexes, derived from NormResidueIsomorphism §7.3".
- C02 (degeneration at E₂ does not give the Gersten resolution): repaired. Line 500 now reads "the complexes E₁^(•,t) are exact in degrees s≥1, that is E₂^(s,t)=0 for s≥1, so that H^t of that scheme is the kernel of the first differential on E₁^(0,t)".
- C03 (homotopy invariance of étale cohomology unowned): repaired. §3.0a now proves it ("Prove that invariance here: for smooth X, pullback H^q(X,μ_m^⊗i)→H^q(X×𝔸¹,μ_m^⊗i) is an isomorphism for all q and i"), from the localization sequence of the section at infinity of ℙ¹_X, the Gysin map and the projective bundle formula, and the Needs line adds EtaleCohomologyFoundations §0.7 and names the projective bundle formula of §0.9.
- C04 (contract omitted two cited supplier sections): repaired. The contract (line 1807) now names SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 and MotivesAndAlgebraicCycles §§0.5a–0.5b with what each supplies.
- C05 (description silent on MotivesAndAlgebraicCycles as a supplier): repaired. The description now says §3.0b uses "`MotivesAndAlgebraicCycles` §§0.5a–0.5b for the Gersten resolution of étale cohomology" and that "`MotivesAndAlgebraicCycles` already consumed §3.0a and now also supplies §3.0b; no cycle arises among the sections".
- C06 (untouched Needs line of §3.2): not repaired, in untouched text; it is C01 above.
- N01 (GeisserSurvey reference incomplete): repaired. The entry now gives Vol. 1, Springer, Berlin, 2005, pp. 193–234 and the DOI; the publisher's record for that DOI gives the same title, author, pages and year.

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §3.0a coniveau E₁^(s,t) | X = Spec F; smooth curve C, i=1, A=ℤ | Spec F: only s=0, E₁^(0,t)=H^t(F,A(i)). Curve: E₁^(0,1)=K×, E₁^(1,1)=⊕ℤ | H¹(C,ℤ(1))=ker(div)=O(C)×; H²(C,ℤ(1))=coker(div)=Pic(C) | Holds; agrees with GeisserSurvey (1.3); none |
| §3.0a exactness of E₁ rows ⇒ Gersten (repaired) | semilocal S, row t | E₂^(s,t)=0 for s≥1 gives H^t(S)=E₂^(0,t)=ker d₁ on E₁^(0,t) | stalks of the sheaf complex at each point are exact: resolution of ℋ^t | Holds; the repair of the earlier correction; none |
| §3.0a: H^p(L,A(i))=0 for p>i | i=1,p=2; i=2,p=3; p=i | Δ⁰ has dimension 0<1; Δ¹ has dimension 1<2: no cycles | p=i: Δ^i has closed points of codimension i, nonzero (Kᵢᴹ) | Holds; none |
| §3.0a homotopy invariance (new) | X=Spec F̄: q=1,2, i=1; m=p in characteristic p | Gysin s_*a=s_*(s^*p^*a)=s_*(1)∪p^*a=c₁(O(1))∪p^*a: injective onto second summand; sequence splits | H²(ℙ¹,μ_m)=ℤ/m·c₁ so H²(𝔸¹)=0; H¹(𝔸¹)=0. m=p: H¹(𝔸¹,ℤ/p)≠0, excluded since m invertible | Holds; none |
| §3.0a factorization of cl through τ≤i | C in D^(≤i) | Hom(C,τ≤i D)=Hom(C,D) by adjunction | ℋ^t(ℤ/m(i))=0 for t>i by the Gersten resolution and field vanishing | Holds; none |
| §3.0a Check: weight one | F, m invertible | H¹(F,ℤ/m(1))=F×/F×ᵐ | H¹(F,μ_m)=F×/F×ᵐ by Hilbert 90 | Holds; none |
| §3.0b range | triangle τ≤i → Rε_* → τ≥i+1 | H^p(τ≥i+1)=0 for p≤i | iso for p≤i, injective for p=i+1 | Holds; none |
| §3.0b Checks over ℝ, m=2 | n=3; i=1,p=3; X=Spec ℝ, i=1,p=2 | K₃ᴹ(ℝ)/2=ℤ/2·{−1,−1,−1}; H³(ℝ,ℤ/2(1))=0; Pic(ℝ)/2=0 | H³(ℤ/2,𝔽₂)=𝔽₂; H³_ét(ℝ,μ₂)=ℤ/2; H²_ét(ℝ,μ₂)=Br(ℝ)[2]=ℤ/2 | Holds: injective, not onto, at p=i+1; none |
| §3.4 Merkurjev–Suslin input | E=ℚ₂, m=2 | K₂(ℚ₂)/2=ℤ/2, generated by {−1,−1} (Hilbert symbol (−1,−1)₂=−1) | H²(ℚ₂,μ₂^⊗2)=Br(ℚ₂)[2]=ℤ/2 | Holds; none |
| Headline `localMilnor_uniqueDivisible` (§6.10) | E=ℚₚ, n=3, m=ℓ | K₃ᴹ(E)/ℓ ≃ H³(E,μ_ℓ^⊗3) by §3.0b | =0 since cd(E)=2: divisible; Needs line now lists §3.0b | Holds; repaired; none |
| Contract on EtaleCohomologyFoundations (line 1823) | sections F.0.3, F.0.4, F.2.2, 0.7, 0.9, 0.10, F.6 | contract: twists, topological invariance, smooth base change, supports, classes with projective bundle formula, purity, Gysin | headings and statements on main say the same, F.6 with projection formula i_*(a∪i^*b)=i_*a∪b | Agrees; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0a | SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 | yes | yes: Kummer map and Galois symbol in every degree, m invertible | |
| 3.0a | SchemeAndStackFoundations §2.11 | yes | yes: Hilbert 90 and the Kummer sequence | |
| 3.0a | EtaleCohomologyFoundations §F.0.3 | yes | yes: finite Tate twists | |
| 3.0a | EtaleCohomologyFoundations §F.0.4 | yes | yes: étale topological invariance | perfect closure |
| 3.0a | EtaleCohomologyFoundations §F.2.2 | yes | yes: smooth base change | |
| 3.0a | EtaleCohomologyFoundations §0.7 | yes | yes: triangle i_*i^!K→K→Rj_*j^*K for every closed subscheme, any coefficient ring | new citation |
| 3.0a | EtaleCohomologyFoundations §0.9 | yes | yes: localized classes for regular immersions of smooth schemes, Cartier-divisor agreement, projective bundle formula | |
| 3.0a | EtaleCohomologyFoundations §0.10 | yes | yes: i^!Λ≅Λ(−c)[−2c] for smooth pairs over a field, n invertible | |
| 3.0a | EtaleCohomologyFoundations §F.6 | yes | yes: Gysin map of a smooth pair with projection formula | gives s_*a=c₁(O(1))∪p^*a |
| 3.0b | NormResidueIsomorphism §7.3 | yes | yes: every field, m≥1 invertible, n≥0 | |
| 3.0b | NormResidueIsomorphism §7.4 | yes | yes: iso for p≤q, injective for p=q+1 over every field; quasi-isomorphism with transfers over perfect fields | |
| 3.0b | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes: every field, m invertible | |
| 3.0b | MotivesAndAlgebraicCycles §§0.5a–0.5b | yes | yes: étale supports over a perfect field, prime-to-characteristic; flasque Gersten resolution for smooth X | MotivesAndAlgebraicCycles consumes §3.0a (humans) |
| 3.0b | MotivesAndAlgebraicCycles §4.17 | yes | yes: map to Bloch's complex, sheaf quasi-isomorphism, perfect field | |
| 3.0b | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 3.4; Layer 3 Dependencies | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; NormResidueIsomorphism §§7.3–7.4 | yes | yes | |
| 6.10 | SchemeKTheoryOperations §7.3a (T1–T3, T5–T6) | yes, at this head | yes: classes for any theory with the projective bundle and divisor conditions, the Gysin criterion, uniqueness and naturality (T1), classes on K-groups of commutative rings (T3), c_(1,1)=c₁∘det (T5), product formula (T6) | the two conditions for the motivic complexes are proved in §6.10 from §3.0a, as §7.3a requires of an instance |
| 6.12a | HermitianKTheoryOfPoincareCategories Layers 0–1 | yes, on main | yes: shifted structures and the shift equivalences (§0.5), Karoubi periodicity with no hypothesis on 2 (§1.4), periodicity of L and Tate K on the genuine family (§1.6) | 2 is invertible in L, so the flavours agree |

- Source locators checked against the text: GeisserSurvey §1.2.5 with (1.3)–(1.4) on printed p. 199 (GeisserSurvey lines 222–247), §1.2.8 with (1.8)–(1.9) pp. 201–202 (lines 351–363), (1.10) and §1.2.9 with (1.11) p. 202 (lines 368–389), §1.2.10 with (1.12) pp. 202–203 (lines 391–402); the chapter's first page is 193 and it has 42 pages, so pp. 193–234.
- Cross-roadmap citations resolved: the 18 rows above, against main for roadmaps on main and against this head for the roadmaps the pull request adds. No other roadmap states homotopy invariance of étale cohomology with finite coefficients, so §3.0a's proof of it duplicates nothing.
- Library declarations: none new; the change adds no backticked library name and no Lean declaration.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 50 roadmaps, 187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/KTheoryFiniteLocalFields/Suggested.lean, which the pull request does not change, gives 5 `sorry` warnings and nothing else; the 8 elaborated signatures are as in the previous review, none lost a binder.
- Record: 0 headings removed, 2 added (§3.0b and one contract subsection); no layer removed, retitled or added; no Lean declaration changed.
- Seeded sample: of the fifteen sampled targets only §3.0a lies in changed text; its changed paragraphs were checked as above. The other fourteen are untouched and unaffected.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, K2SymbolsBrauer (the closest lists), and MotivesAndAlgebraicCycles, NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin and EtaleCohomologyFoundations for the changed objects. The Gersten resolution of Bloch's complexes, the étale cycle class map and the comparison on Bloch's complexes are owned here (§§3.0a–3.0b); the étale Gersten resolution by MotivesAndAlgebraicCycles §0.5b; the comparison on transfer complexes by NormResidueIsomorphism §7.4; Merkurjev–Suslin by SeveriBrauerVarietiesAndMerkurjevSuslin §3.2. Nothing is owned twice. One other open pull request (#2772) changes this roadmap and merges cleanly with this head.

Source independence: changed passages only. Six passages compared with one readable source (the Gersten paragraph, the homotopy-invariance sentences, the cycle-class paragraph, §3.0b's statement, the contract sentences and the GeisserSurvey entry against GeisserSurvey §§1.2.5–1.2.10): none shared beyond the title of the survey. GL01 could not be read. The largest share of locators is the K-book's; no layer was added, removed or reordered, so the contents were not compared.

Research link: §3.0b is the Beilinson–Lichtenbaum comparison on Bloch's complexes that Geisser–Levine (2001) derive from the Bloch–Kato conjecture, now the Rost–Voevodsky theorem; the K-book (Proposition VI.7.1) uses it for the K-groups of local fields, as §6.10 does. This rests on the README and on GeisserSurvey §1.2.9 as read.

Scope: mainstream mathematics — the change adds §3.0b, Geisser–Levine's theorem (J. reine angew. Math. 530, 2001, pp. 55–103; venue read on both authors' publication pages and in GeisserSurvey's bibliography, Handbook of K-theory, Springer, 2005) combined with the Rost–Voevodsky theorem; otherwise it repairs ownership.

## Not verifiable

- GL01 (Theorem 1.1; §3 with the map (3.3) in §3.9 and the end of §3.7; §§4–5): no legal copy was readable. The statement attributed to Theorem 1.1 agrees with GeisserSurvey §1.2.9 (GeisserSurvey lines 386–389).
- K-book and MVW printed pages cited in the changed paragraphs of §3.0a (K-book pp. 457, 458, 480, 481; MVW pp. 29–34, 159, 162): not re-read in this round; the theorem numbers were checked in the previous review, and the repairs since then change none of them.

## Source issues

- **Misprint** in GeisserSurvey at §1.2.9, p. 202: the survey says the Bloch–Kato conjecture implies (1.11) with mod m coefficients, but (1.11) truncates at n+1; it should be the mod m form ℤ/m(n) ≃ τ≤n Rε_*μ_m^⊗n, truncated at n; affects nothing.
- **Gap** in GeisserSurvey at §1.2.5, p. 199: the survey infers the Gersten resolution from degeneration at E₂ for semilocal rings; it should be inferred from the vanishing of E₂^(s,t) for s ≥ 1 there (Bloch's Theorem 10.1); affects nothing.

## For the human reviewers

- Supply direction: §3.0b's Needs line cites MotivesAndAlgebraicCycles §§0.5a–0.5b and 4.17, while MotivesAndAlgebraicCycles §§4.7–4.8 take this roadmap's §3.0a. The two roadmaps cite each other; the sections stay acyclic and both automatic checks pass.
- Licence: the GL01 entry (README line 1859) links a web.archive.org copy of the K-theory Preprint Archive, a host in no licence class; the roadmap's numbering of GL01 is that preprint's.
