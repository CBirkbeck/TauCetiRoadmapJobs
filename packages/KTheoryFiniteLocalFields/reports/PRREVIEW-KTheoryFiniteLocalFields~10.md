# Review of KTheoryFiniteLocalFields (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 58 changed lines since `f50dae0`. Changes are needed for one finding: the Needs line of §6.10 still credits the norm-residue comparison to §3.0a and omits the new §3.0b, so the headline unique divisibility of Kₙᴹ(E) for n ≥ 3 is scheduled without the theorem its proof uses. The new mathematics of §§3.0a–3.0b was recomputed and holds (the coniveau indexing, the vanishing above the diagonal, the factorization of the cycle class map, the range of the comparison, every Check), and every supplier section it cites exists and states what is used; GL01 itself has no legal copy. There are six small corrections (one in untouched text) and one format note. Two questions go to the human reviewers: this roadmap and MotivesAndAlgebraicCycles now cite each other (the section graph stays acyclic), and the licence of the GL01 link.

## R01 (P2) — The Needs line of §6.10 still credits the norm-residue comparison to §3.0a and omits §3.0b, so the headline unique divisibility of Kₙᴹ(E), n ≥ 3, is ordered without the theorem its proof uses

The order of work is computed from Needs lines. As written, §6.10 (which carries `localMilnor_uniqueDivisible` and `localMilnor_uncountable`) becomes ready as soon as §3.0a is done: before §3.0b and before NormResidueIsomorphism. The line is also now false, because after the change §3.0a "constructs the map and proves no bijectivity" (line 518).

In the last paragraph of §6.10 (line 1505), the changed sentence reads "uniquely divisible for n ≥ 3 using §3.0b's norm-residue comparison". The Needs line on the same line still reads "§§3.0–3.0a for Milnor residues, arbitrary finite-extension norms, filtered colimits and norm residue" and names neither §3.0b nor §6.5a. The proof the section cites, K-book Proposition VI.7.1 with its sequence (7.1.1), identifies H^(n−1)(E,ℤ/m(n)) with étale cohomology and embeds H^n(E,ℤ/m(n)) into H^n_ét(E,μ_m^⊗n), which is 0 for n ≥ 3. That is §3.0b. Every other section that uses the comparison lists §3.0b, either directly (§§6.5a, 6.12) or through §6.5a (§6.6).

The smallest change is to the Needs line: "§§3.0–3.0a for Milnor residues, arbitrary finite-extension norms and filtered colimits; §3.0b for the norm-residue comparison; the diagonal Milnor-valued Chern map, …". It also makes the description's "Sections that used bijectivity now need §3.0b" true.

## C01 — The scope paragraph still says §3.0a owns the norm-residue comparisons, which the change has moved to §3.0b

A reader of *Scope and ownership* is sent to the wrong section. Line 1757 (untouched, but contradicted by the change) reads "Section 3.0a owns the shared integral Bloch cycle complexes … followed by the additional motivic-to-K tower and norm-residue comparisons". At this head §3.0a constructs only the cycle class map, and §3.0b proves the comparison from NormResidueIsomorphism §7.3. Would read: "… followed by the motivic-to-K tower and the étale cycle class map; §3.0b proves the norm-residue comparison on these complexes from NormResidueIsomorphism §7.3."

## C02 — Degeneration at E₂ for semilocal rings does not give the Gersten resolution that the new paragraph of §3.0a deduces from it

The paragraph at line 500 says "Prove that it degenerates at E₂ for the semilocal ring of finitely many points of X, and deduce the Gersten resolution". Degeneration only says that d_r = 0 for r ≥ 2. Exactness of the resolution needs the stronger fact that, on such a semilocal scheme, E₂^(s,t) = 0 for s ≥ 1 (the E₁ rows are exact in positive degrees: Bloch's Theorem 10.1, as the survey cites it). That fact also gives degeneration. The wording follows GeisserSurvey p. 199 (see Source issues). Would read: "Prove that for the semilocal ring of finitely many points of X the E₁ rows are exact in positive degrees, so that E₂^(s,t) = 0 for s ≥ 1, and deduce the Gersten resolution …".

## C03 — The cycle-class construction uses homotopy invariance of étale cohomology, and no section on its Needs line states it

Line 518 builds cl from purity "applied on X×Δ^* and combined with homotopy invariance of étale cohomology". The Needs line (line 525) cites EtaleCohomologyFoundations §§F.0.3, F.0.4, F.2.2, 0.9, 0.10 and F.6. Of these, §F.2.2 is smooth base change, and none of them states that H^*(X×𝔸ⁿ, μ_m^⊗i) equals H^*(X, μ_m^⊗i). The step follows from §F.2.2 together with the vanishing of H^q(𝔸¹ over a separably closed field, ℤ/m) for q > 0 and m invertible. Would name that input on the Needs line, from the section that supplies the cohomology of the affine line, or make it part of §3.0a's own target.

## C04 — The new supplier-contract subsection omits two of the supplier sections the change cites

The subsection "From TauCetiRoadmap.NormResidueIsomorphism and TauCetiRoadmap.SeveriBrauerVarietiesAndMerkurjevSuslin" (line 1807) names SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 and MotivesAndAlgebraicCycles §4.17. It omits SeveriBrauerVarietiesAndMerkurjevSuslin §1.2, which §3.0a uses for the Galois symbol (line 525). It also omits MotivesAndAlgebraicCycles §§0.5a–0.5b, which §3.0b uses for the Gersten resolution of étale cohomology (line 544). Would add: "SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 defines the Galois symbol used in §3.0a, and MotivesAndAlgebraicCycles §§0.5a–0.5b supply the Gersten resolution of étale cohomology over a perfect field used in §3.0b."

## C05 — The description does not say that this roadmap now takes MotivesAndAlgebraicCycles, one of its own consumers, as a supplier

The description's bullet for this roadmap says §3.0b "derives it from `NormResidueIsomorphism` §§7.3–7.4 and `SeveriBrauerVarietiesAndMerkurjevSuslin` §3.2". At this head the Needs line of §3.0b also cites MotivesAndAlgebraicCycles §§0.5a–0.5b and §4.17. The Needs line of §3.0a also cites EtaleCohomologyFoundations §§F.0.3, F.0.4, F.2.2, 0.9, 0.10, F.6 and SchemeAndStackFoundations §2.11. Would read: "A new §3.0b proves the comparison on those complexes from `NormResidueIsomorphism` §7.3 by Geisser–Levine's theorem, using `MotivesAndAlgebraicCycles` §§0.5a–0.5b for the Gersten resolution of étale cohomology, and identifies it with `NormResidueIsomorphism` §7.4 over perfect fields through `MotivesAndAlgebraicCycles` §4.17."

## C06 — Untouched text: README §3.2, Needs line (line 570): the bare §3.0 after ClassicalArithmeticCompletion's name is read as a section of that roadmap

The line reads "ClassicalArithmeticCompletion §1.14, §3.0 and AlgebraicKTheory A5". By the repository's rule, a § alone continues the other roadmap's list, so the edge to this roadmap's own §3.0 is lost; the repository's section-dependency reader cannot resolve "ClassicalArithmeticCompletion §3.0". Would read: "ClassicalArithmeticCompletion §1.14; §3.0; AlgebraicKTheory A5". This text predates the pull request; the fix belongs in a separate one.

## N01 — The GeisserSurvey reference (line 1860) gives no volume, publisher, year or pages

Would add: *Handbook of K-theory*, Vol. 1, Springer, 2005, pp. 193–234 (as on Geisser's publication page).

## Previous findings

- C01 of the previous review (the consumer line for §1.11): repaired. Line 1742 now reads "SymplecticReidemeisterTorsionModSquares §§8.1–8.2 use §1.11 at ℓ = 2 over ℝ in weight two".

## Verified sound

Scope: mainstream mathematics — the change adds §3.0b, Geisser–Levine's theorem (J. reine angew. Math. 530, 2001, pp. 55–103; venue read on both authors' publication pages and in GeisserSurvey's bibliography, Handbook of K-theory, Springer, 2005) combined with the Rost–Voevodsky theorem; otherwise it repairs ownership.

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §3.0a coniveau E₁^(s,t) | X smooth, x of codimension s, weight i | H^(s+t)(X,A(i)) = CH^i(X,2i−s−t); cycles over the closure of x give CH^(i−s)(κ(x),2i−s−t) | = H^(t−s)(κ(x),A(i−s)), as stated; agrees with GeisserSurvey (1.3) | Holds; none |
| §3.0a: H^p(L,A(i)) = 0 for p > i | i=1, p=2; i=2, p=3 | CH¹(L,0) = Pic(Spec L) = 0; CH²(L,1) needs codim-2 cycles on Δ¹_L | Δ¹_L has dimension 1 < 2: no such cycle | Holds; none |
| §3.0a Check on a curve | C an elliptic curve over ℂ | stalk at a closed point: K× → ℤ is the valuation, onto; ℋ²(ℤ(1)) = 0 since 2 > 1 | H²(C,ℤ(1)) = CH¹(C) = Pic(C) ⊇ Pic⁰(C) ≠ 0 | Holds; none |
| §3.0a: degeneration ⇒ Gersten resolution | semilocal essentially smooth S | degeneration gives only d_r = 0 for r ≥ 2 | resolution needs E₂^(s,t) = 0 for s ≥ 1 | Imprecise route; C02 |
| §3.0a tower | X = Spec F, (a,b) = (0,−1); m = 4 and m = 2 | E₂ = H¹(F,ℤ/4(1)) = F×/F×⁴ ⇒ K₁(F;ℤ/4) | K-book VI.4.2: E₂^(p,q) = H^(p−q)(X,A(−q)) ⇒ K_(−p−q); product for m=4, not m=2 (VI.4.2.1) | Holds; none |
| §3.0a factorization of cl | C in D^(≤i), D = Rε_*μ_m^⊗i | Hom(C, τ≤i D) → Hom(C, D) bijective: τ≤i is right adjoint to the inclusion of D^(≤i) | ℤ/m(i) lies in D^(≤i) because ℋ^t = 0 for t > i | Holds; none |
| §3.0a Check: cl in weight one | ℤ/m(1) = cone of m on 𝔾_m[−1] | H¹(F,ℤ/m(1)) = F×/F×ᵐ, H⁰ = μ_m(F) | Kummer: H¹(F,μ_m) = F×/F×ᵐ (Hilbert 90) | Holds; none |
| §3.0b range | triangle τ≤i → Rε_* → τ≥i+1 | H^p(τ≥i+1) = 0 for p ≤ i; H^(i+1)(τ≥i+1) = H⁰(R^(i+1)ε_*) | isomorphism for p ≤ i, injective for p = i+1 | Holds; none |
| §3.0b Check: Pic and Br | X = Spec ℝ, i=1, p=2, m=2 | H²(ℝ,ℤ/2(1)) = Pic/2 = 0 | H²_ét(ℝ,μ₂) = ℤ/2 = Br(ℝ)[2]: injective, not onto | Holds; none |
| §3.0b Check over ℝ | m=2; n = 0, 1, 3 | K₀ᴹ/2 = ℤ/2; ℝ×/ℝ×² = ℤ/2; K₃ᴹ(ℝ)/2 = ℤ/2·{−1,−1,−1} | Hⁿ(ℤ/2,𝔽₂) = 𝔽₂·tⁿ, t = κ(−1) | Holds; none |
| §3.0b Check: truncation | ℝ, i=1, p=3 | H³(ℝ,ℤ/2(1)) = 0 since p > i | H³_ét(ℝ,μ₂) = H³(ℤ/2,ℤ/2) = ℤ/2 | Holds; none |
| §3.0b Check: separably closed | F = ℂ | E₂ only at a = b = −i: K_(2i)(ℂ;ℤ/m) = μ_m^⊗i | universal coefficients: K₂(ℂ;ℤ/m) = 0 ⊕ μ_m; K₁(ℂ;ℤ/m) = ℂ×/m = 0 | Holds; none |
| §3.0b agreement over perfect fields | m=5, i=2 | End(μ₅^⊗2) = ℤ/5; the two maps differ by c | weight-one agreement plus multiplicativity on ζ·ζ, a generator of H⁰(F̄,ℤ/5(2)), gives c = 1 | Holds; none |
| §3.0b input NormResidueIsomorphism §7.3 | n = 0; F = 𝔽ₚ(t), m = p | n = 0: identity of ℤ/m | m = p not invertible: excluded, as §3.0b's Check says | Holds; none |
| §3.4 Merkurjev–Suslin input | E = ℚ₂, m = 2 | K₂(ℚ₂)/2 = ℤ/2, generated by {−1,−1} | H²(ℚ₂,μ₂^⊗2) = Br(ℚ₂)[2] = ℤ/2; SBMS §3.2 covers every field, m invertible | Holds; none |
| Headline `localMilnor_uniqueDivisible` (§6.10) | E = ℚₚ, n = 3, m = ℓ | (7.1.1) needs H²(E,ℤ/m(3)) = H²_ét and H³(E,ℤ/m(3)) ↪ H³_ét = 0: §3.0b | Needs line names §§3.0–3.0a only; §3.0a proves no bijectivity | Missing dependency; R01 |
| Contract on NormResidueIsomorphism §7.4 (line 1807) | k imperfect, X smooth | contract: isomorphism for p ≤ i, injective for p = i+1, every field containing 1/m | NormResidueIsomorphism §7.4, first item: every field k, m invertible | Agrees; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0a (cycle class map) | SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 | yes | yes: {a₁,…,aₙ} ↦ κ(a₁)∪⋯∪κ(aₙ), every field, m invertible | absent from contracts (C04) |
| 3.0a | SchemeAndStackFoundations §2.11 | yes | yes: Hilbert 90 and the Kummer sequence | |
| 3.0a | EtaleCohomologyFoundations §F.0.3 | yes | yes: finite Tate twists | |
| 3.0a | EtaleCohomologyFoundations §F.0.4 | yes | yes: étale equivalence for every universal homeomorphism | used for the perfect closure |
| 3.0a | EtaleCohomologyFoundations §F.2.2 | yes | yes: smooth base change | homotopy invariance not stated (C03) |
| 3.0a | EtaleCohomologyFoundations §0.9 | yes | yes: localized classes in H_Z^(2c) for regular immersions | |
| 3.0a | EtaleCohomologyFoundations §0.10 | yes | yes: smooth-pair purity over a field | |
| 3.0a | EtaleCohomologyFoundations §F.6 | yes | yes: smooth purity, Gysin maps | |
| 3.0b | NormResidueIsomorphism §7.3 | yes | yes: every field, every m ≥ 1 invertible, every n ≥ 0 | |
| 3.0b | NormResidueIsomorphism §7.4 | yes | yes: transfer complexes; quasi-isomorphism over perfect fields | |
| 3.0b | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes | |
| 3.0b | MotivesAndAlgebraicCycles §§0.5a–0.5b | yes | yes: étale Gersten resolution over a perfect field; imperfect fields via §F.0.4 | MotivesAndAlgebraicCycles consumes §3.0a (humans) |
| 3.0b | MotivesAndAlgebraicCycles §4.17 | yes | yes: comparison with Bloch's complex, sheaf quasi-isomorphism, perfect field | |
| 3.0b | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 3.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes: every field, m invertible | |
| Layer 3 Dependencies | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; NormResidueIsomorphism §§7.3–7.4 | yes | yes | |
| 6.10 (diagonal Milnor-valued Chern map) | SchemeKTheoryOperations §7.3a (T1–T3, T5–T6) | yes, on main and at this head | yes: 𝒱 may be the smooth finite-type schemes over Spec F; T3 for affine X; T5 gives c_(1,1)=c₁(det); T6 gives (−1)^(n−1)(n−1)! | citation unchanged by the diff; §6.10 proves the two conditions for ℤ(i) |
| 6.12a | HermitianKTheoryOfPoincareCategories Layers 0–1 | yes, on main; folder unchanged by the pull request | yes: §1.2 Bott–Genauer sequence for every Poincaré category; §§0.3, 1.4 give (Q^s_M)[2] ≃ Q^s_(−M) with 2 invertible; §1.6 induced hyperbolization on K | citation unchanged by the diff |

- Source locators checked: GeisserSurvey §1.2.5 (1.3)–(1.4) p. 199, §1.2.8 (1.8)–(1.9) pp. 201–202, §1.2.9 (1.11) p. 202, §1.2.10 (1.12) pp. 202–203, and bibliography items [5], [7], [34]. K-book Theorem V.11.11, Lemma V.11.13, Theorem VI.4.1, Theorem VI.4.2, Addendum VI.4.2.1, Remark VI.4.2.2, Edge map VI.4.3 and Proposition VI.7.1: theorem numbers and statements match.
- Cross-roadmap citations resolved at this head: the 18 rows above. MotivesAndAlgebraicCycles §§4.7, 4.8 and the Needs of §4.15 also read, citing §3.0a. ArithmeticKTheory, EllipticKTheory and K3BlochGroups cite §3.0b and own no copy of it.
- Library declarations opened at the pin: Tau Ceti `kummerMapCanonical` (FieldTheory/GaloisCohomology/Kummer/Basic.lean) and `normResidueHom` (NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.lean). Neither is a general Galois symbol Kₙᴹ → Hⁿ, so SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 is its owner.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 43 roadmaps, 160 edges, 0 problem(s)`. The repository's section-dependency check reports 0 cycles for this roadmap and nothing new against `f50dae0`; its one pre-existing unresolved reference is C06.
- Elaboration: `lake env lean` on Suggested.lean, which the pull request does not change, gives 5 `sorry` warnings and nothing else. Signatures (8) as in the previous review.
- Record: 0 headings removed and 2 added (§3.0b and one contract subsection); no layer removed or retitled; no Lean declaration changed. No hidden or bidirectional characters and no machine paths in the README.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, RefinedTraceMethods (the closest lists), and MotivesAndAlgebraicCycles, NormResidueIsomorphism, MotivicEtaleKTheory, EllipticKTheory and K3BlochGroups for the changed objects. The Gersten resolution of Bloch's complexes, the étale cycle class map and the comparison on Bloch's complexes are owned here (§§3.0a–3.0b). The étale Gersten resolution belongs to MotivesAndAlgebraicCycles §0.5b, the comparison on transfer complexes to NormResidueIsomorphism §7.4, and Merkurjev–Suslin to SeveriBrauerVarietiesAndMerkurjevSuslin §3.2. Nothing is owned twice. Open pull requests #2772 and #5417 also change this roadmap; both merge cleanly with this head.

Source independence: changed passages only. Seven passages were compared with two sources: the Gersten paragraph, the citation of the motivic comparison, the tower paragraph, the cycle-class paragraph, §3.0b, and the GL01 and GeisserSurvey entries, against GeisserSurvey §§1.2.5–1.2.10 and K-book V.11 and VI §§4, 7. No 8-word run is shared beyond the GL01 title and a URL. GL01 could not be read. The largest share of locators is the K-book's, with 81 mentions. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.0b is the Beilinson–Lichtenbaum comparison on Bloch's complexes that Geisser–Levine (2001) derive from the Bloch–Kato conjecture, now the Rost–Voevodsky theorem. The K-book (Theorem VI.4.1, Proposition VI.7.1) uses it for the K-groups of local fields, as §6.10 does. This rests on the README and on GeisserSurvey §1.2.9 and K-book VI as read.

## Not verifiable

- GL01 (Theorem 1.1 p. 1; §3 pp. 6–13 with (3.3) in §3.9 and the end of §3.7; §§4–5 pp. 13–22): no legal copy. Geisser's own link (`BlochKato.pdf` on his publication page) returns 404. The README's web.archive.org copy and the de Gruyter landing page are in no licence class. Levine's page links only to de Gruyter. The venue is verified; the statement attributed to Theorem 1.1 agrees with GeisserSurvey §1.2.9 and K-book VI.4.1.1.
- K-book printed pages (pp. 457, 458, 480, 481): the author's PDF prints no page numbers. The PDF pages are the README's pages plus 8 for V.11.11, V.11.13, VI.4.2 and VI.4.3. Addendum VI.4.2.1 opens the next PDF page, which the printed layout cannot confirm.
- The seeded sample of fifteen targets lies in untouched text that the change does not affect. It was not re-read against its sources in this review of the change; only the Needs line of §3.2 was read, for C06.

## Source issues

- **Misprint** in GeisserSurvey at §1.2.9, p. 202: the survey says Bloch–Kato implies (1.11) with mod m coefficients, but (1.11) truncates at n+1. It should be ℤ/m(n) ≃ τ≤n Rε_*μ_m^⊗n, truncated at n. Affects nothing.
- **Misprint** in GeisserSurvey at §1.2.7, formula (1.6), p. 201: the blow-up summands carry the twist i−j; it should be n−j, the weight of the left side. Affects nothing.
- **Gap** in GeisserSurvey at §1.2.5, p. 199: the survey infers the Gersten resolution from degeneration at E₂ for semilocal rings. It should infer it from the vanishing of E₂^(s,t) for s ≥ 1 there (Bloch's Theorem 10.1). Affects nothing.

## For the human reviewers

- Supply direction: §3.0b's Needs (line 544) cite MotivesAndAlgebraicCycles §§0.5a–0.5b, 4.17 and NormResidueIsomorphism §§7.3–7.4, which needs MotivesAndAlgebraicCycles Layer 4. MotivesAndAlgebraicCycles §§4.7–4.8 and 4.15 take §3.0a. The merge order lists this roadmap (101) before MotivesAndAlgebraicCycles (102). Sections stay acyclic.
- On main, 5 pairs of roadmaps cite each other on Needs lines; this head has 7, one new pair being this roadmap and MotivesAndAlgebraicCycles. No roadmap earlier in the merge order owns the étale Gersten resolution.
- Licence: the GL01 entry (line 1859) links a web.archive.org copy of the K-theory Preprint Archive. As before, the K-book and Levine entries (lines 1844, 1846) use web.archive.org, and the DFM and DM entries (lines 1855–1856) use ResearchGate uploads.
