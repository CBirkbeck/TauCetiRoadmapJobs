# Review of PrimesAndPowersOfTwo (pull request #10539 at 19923d9)
**Verdict:** accepted

**Summary.** Accepted: the repairs introduce no blocking finding. The five earlier small corrections and the format note are addressed; there are no new small corrections or format notes. Source-access limits and the earlier licence question remain for human review.

## Previous findings

The previous review had no P1 or P2 findings; its six remarks are accounted for here.

- C01 — repaired: README lines 741–746 names the pinned divisor bound and prime-sum API; Suggested.lean lines 6 and 40 imports and opens the native prime sum, replacing the identical local definition.
- C02 — repaired: README lines 389–395 and 555–569 supplies the positive divisor-bound exponents and names the pinned declaration in both needs clauses.
- C03 — repaired: README lines 514–526 and 567–569 uses the general Tau Ceti arc declarations; line 514 chooses θ₀ < 1/3. The supplier contract includes both minor-arc hypotheses.
- C04 — repaired: README lines 441–443 specifies the largest exceptional zero and the uniqueness range; Suggested.lean lines 351–355 uses the supremum. Three scratch proofs verify its principal, empty and singleton cases.
- C05 — repaired: README lines 413–416 compares the cutoff with AnalyticNumberTheoryPartI §0.1 and its comparison with ZerosOfLFunctions §6.3. Nonprincipal primitive characters have conductor greater than one, so both logarithms are positive.
- N01 — repaired: the Lean comments now say “order”; the divisibility statement is labelled a sanity check; README lines 228–230 supplies an Erdős theorem/page locator and separates it from the OEIS numerical attribution. That new locator remains unverified.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 divisibility sanity check | a=2, d=3, k=2; k=1 | 3 divides 3 and 2 divides 2; 3 does not divide 1 and 2 does not divide 1 | agrees | labelled sanity check |
| 0.1 order lower bound | a=2, d=7; d=1 | e=3: 7<8; e=1: 1<2 | agrees | terminology |
| 0.1 residue count | a=2, d=7, b=1, K=7 | count=2; K/e+1=10/3 | agrees | terminology |
| 0.2 squarefree order sum | a=2, x=2 | q=1,3; sum=1+3/4=7/4; RHS=C log 2 | requires C≥2.525, consistent | terminology |
| 0.2 Romanov summand | a=2, s=1, q=1,3,2 | summands=1,3/8,0; even q excluded | agrees | terminology |
| 2.3 progression | all 24 exponent residues | 24/24 covered; residues 1,1,2,8,11,121; zero equality pairs among 144 tests modulo 5592405 | agrees | attribution only |
| 3.2 rational exponential sum | q=3, L=6, b=1 | G=-3; bound=6(1-c/2), compatible for c≤1 | agrees | terminology |
| 3.6 divisor exponent in truncation | k=2, L=12, R=64 | (k·2^L)^(1/4)/R=0.148651; general ratio=k^(1/(2k))2^(-L/(2k))→0 | sufficient saving | explicit exponent |
| 4.1 comparison of windows | q=3, P=9, κ=.1, c=.2 | supplier cutoff=.817952; local cutoff=.954488; lower-bound inclusion is strict | agrees | new comparison |
| 4.2 mainCoeff | principal; empty set; conditional singleton β=3/4, n=16 | 1; 0; -16^(-1/4)=-1/2, respectively | three Lean probes pass | choice replaced by supremum |
| 4.2 short-interval expression | N=P=1, y=h=1 | unique primitive character; Λ(1)-m(1)=-1; LHS=1/2, RHS=C | compatible with C≥1/2 | uses revised coefficient |
| Imported prime sum | N=0,1,4, α=0 | S=0,0,log12; removed and imported bodies agree termwise | agrees | native definition |
| Imported Parseval identity | N=4 | integral=2(log2)²+(log3)²=2.167855; coefficient-square sum same | agrees | native supplier |
| Divisor bound | n=0,1; ε>0 | τ(0)=0=C·0^ε; τ(1)=1≤C | covers stated domain | native supplier |
| 4.4 major-arc disjointness | N=4096, θ=1/4, P=8 | 2P³=1024<4096; θ=1/3 would give 2N<N, false | strict threshold correct | θ₀<1/3 |
| Minor-arc approximation hypotheses | N=4096, P=8 | P≥1; 2P²=128≤4096; denominator range 8<q≤512 | matches pin | contract repaired |
| 5.1 first mean square | N=2, L=1 | integral=(log2)²=.480453; RHS=2C | compatible with C≥.240227 | native prime sum |
| 5.1 higher mean square and divisor error | k fixed, θ>0, ε=θ/2; N=1 | error factor ≤Cε k^(θ/2) logN/N^(θ/2)→0; N=1 gives 0 on both integral-bound sides | sufficient saving | explicit exponent |

The rows for untouched statements stand as in the previous review of 519ce94.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | AnalyticNumberTheoryPartI §0.1 | yes | yes | strict conductor cutoff and small-width comparison; README line 56 |
| 4.1 | AnalyticNumberTheoryPartI §0.17 | yes | yes | two-real-zero inequality; README line 455 |
| 4.1 | ZerosOfLFunctions §§6.3, 6.4 | yes | yes | uniqueness and reality in the zero-free region; README lines 1302, 1324 |
| 4.2 | RieszSumsOverPrimesAndExceptionalZeros §1.4g | yes | yes | uniform explicit formula, part (a); nested README line 177 |
| 4.2 | AnalyticNumberTheoryPartI §§1.4d, 1.7 | yes | yes | zero weights and log-free density; README lines 939, 991 |
| 4.2 | ZerosOfLFunctions §§6.3, 6.4, 8.3 | yes | yes | zero-free region; principal-character formula at K=ℚ; line 1913 |
| 4.4 | ExplicitZetaBounds §6.3 | yes | yes | Gallagher's inequality, π²T² normalisation; README line 2243 |
| 5.1 | CircleMethodThreePrimes §2.1 | yes | yes | Λ-weighted Vinogradov bound; README line 211 |

- Changed seeded targets examined: §§0.1, 0.2, 3.2, 3.6, 4.2 and 5.1; other seeded targets remain covered by 519ce94. No scholarly locator was certified anew; retrieval limits are below.
- Pinned declarations opened: Mathlib/GroupTheory/OrderOfElement.lean:279; TauCeti/NumberTheory/CircleMethod/PrimeExpSum.lean:50,112; CircleMethod/Arcs.lean:180,209; ArithmeticFunction/DivisorBounds.lean:190.
- Supplier citations: eight rows resolved against main; the additional §0.1 comparison and changed library ownership agree with the available statements.
- Automatic checks: every worker check passed, including targeted build, dependency, section and supplier-gap checks. Independent dependency output: `depcheck: 160 roadmaps, 1113 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 541c6216a626 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: the actual Suggested.lean passes with 48 sorry warnings only; a copy prints all 61 declarations with `#check @`. Changed signatures retain their binders and native prime-sum references; three coefficient probes close by simp.
- PR title and description agree with this head; no file outside the folder changes; metadata has `core = true`; no existing-section fingerprint classification is required.
- Filed text: none found.

Overlap check: read CircleMethodThreePrimes, SchnirelmannDensityAndAdditiveBases, RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, DigitalFunctionsAndPrimes and AnalyticNumberTheoryPartI, with the relevant open CircleMethodThreePrimes, DigitalFunctionsAndPrimes and RieszSums heads also inspected. Changed objects have single suppliers: Tau Ceti owns the prime sum, Parseval, arcs and divisor bound; CircleMethodThreePrimes §2.1 supplies Vinogradov's bound; AnalyticNumberTheoryPartI §0.1 owns the conductor-window predicate. This roadmap's P-window predicate is now explicitly compared with it. The object search found no additional owner of mainCoeff.

Source independence: changed passages only. Seven changed passages were compared with four pinned-library or supplier texts; their shared mathematics consists of formulas and standard terms. Zero passages were compared anew with scholarly source text, which the service did not retrieve. Gallagher 1975 remains the largest source (the previous full review counted 26 of 42 locators; this diff adds the Erdős theorem locator). No layer was added, removed or reordered, so the previous independent-arrangement comparison stands; the new scholarly wording comparison is unverified.

The following research and scope assessments are carried from the previous review of 519ce94; the diff consists of repairs and adds no mathematical target.

Research link: Layers 3 to 5 are Gallagher's 1975 proof of Linnik's theorem on two primes and boundedly many powers of two; Layer 4 uses the enlarged major arcs of Montgomery and Vaughan (1975), which rest on Gallagher's 1970 density estimate. This rests on the introductions of the two 1975 papers, which I read.

Scope: mainstream mathematics — Gallagher, Inventiones Mathematicae 29 (1975), 125–142, and 11 (1970), 329–339, and Montgomery–Vaughan, Acta Arithmetica 27 (1975), 353–370, read in the Göttingen and Warsaw library scans; Romanov's and Erdős's theorems in Math. Ann. (1934) and Summa Brasil. Math. 2 (1950), as Gallagher's references give them. Nathanson (Springer) not read.

## Not verifiable

- Erdős 1950, Theorem 3, p. 113 and its proof, p. 119: the new locator and the assertion about the omitted residue modulo 3 could not be checked; the sources service found no legal text.
- OEIS A080340: the sources service declined the unclassified host; the progression numbers were checked arithmetically, not against that entry.
- Gallagher 1975, Lemma 6, Theorem 3 and Lemmas 12–13; Gallagher 1970, Theorem 7 (29): this round's service returned only paywalled, uncertified citations. The earlier source checks stand; changed proof prose was checked mathematically and against suppliers.
- Montgomery–Vaughan 1975, Lemma 4.3 and §§6–7: the service found no legal text in this round; the previous locator checks stand.
- Nathanson's book and the extent of reuse from goldbach-lean remain unverified as recorded in 519ce94; unchanged material was not reopened.

## Source issues

Previously recorded in 519ce94; no new source issue was established:

- **Misprint** in Gallagher 1975 at References, item 10, printed page 141: the source says the paper of Montgomery and Vaughan is titled “On the exceptional set in Goldbach's problem”; it should be “The exceptional set in Goldbach's problem”, as printed at Acta Arithmetica 27, p. 353; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: the README credits `github.com/sthubbar/goldbach-lean` (Apache-2.0, owned by the pull request's author). Its `entries/gallagher1975/ChallengeGallagher1975.lean` defines `tuples` and `pow2sum` with the bodies of `powTuples` and `powTwoSum` here; no other file was compared.
- Not tested: Nathanson's book (8 of 42 locators, Layers 1 and 2) could not be read, so the wording of those layers and their arrangement against its Sections 7.6 and 7.7 were not compared.
- Not tested this round: Gallagher 1975, the largest source, and Gallagher 1970 and Montgomery–Vaughan were not retrieved. The earlier comparisons stand; the changed proof prose was not compared anew with their wording.
- The added Erdős locator in README lines 228–230 and its statement about the unprinted residue modulo 3 remain uncertified, as does OEIS A080340.
