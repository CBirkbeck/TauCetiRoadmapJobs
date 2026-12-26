# Review of DefectOfValuedFields (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `8afd7be`. I checked §4.2's three conclusions, proof route and examples, its supplier and consumer, source support, overlap, and Lean elaboration. Accepted with no findings or small corrections and four nonblocking format notes, two concerning untouched text for a separate pull request. The previous merge-order correction is repaired; no question remains for human reviewers.

## N01 — The root-continuity pointer in §4.2 could name its supplier directly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 842–843, “continuity of roots, §4.1” points to a route that itself cites LocalFieldsRamificationPartII §4.1. Writing “continuity of roots, LocalFieldsRamificationPartII §4.1” would reach the statement directly; the Needs line already names it.

## N02 — The first Check uses a bar for two different closures

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 851–852, `ℚ̄` denotes an algebraic closure while `K̄` denotes a topological closure. Using the Conventions' `ℚᵃ`, or just “the algebraic elements of ℚ_p”, would distinguish them.

## N03 — Untouched text: README §5.6 has indirect pointers within its Checks

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1088–1100, “the second assertion of the second bullet” would be clearer as “the second assertion of §3.3's second bullet”; “§5.6, Checks” could identify this section's second Check. These unchanged pointers are for a separate pull request.

## N04 — Untouched text: README §1.5 could test a nontrivial residual defect

Both Checks in `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, have residual defect `1`, so both also pass for the wrong formula `d = d′`. A Check with residual defect greater than `1` would distinguish the product formula. This is a suggestion for a separate pull request.

## Verified sound

The earlier review read this same head and had no findings. Its C01 is repaired: the description's `merge-order` block now says “`DefectOfValuedFields`: **this pull request** → #9170 → #9143” and requires each later pull request to be rebased on the earlier ones. Its N01–N04 are unchanged: “continuity of roots, §4.1”, the two closure bars, “the second assertion of the second bullet”, and `d = d·1` remain at the places noted above. They remain format notes only.

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.2: relative separable closedness | Trivial valuations, K = 𝔽_p(t), M = K(t^(1/p)), p = 2, 3 | Every separable algebraic element of M is in K | [M:K] = p; minimal polynomial X^p−t has derivative 0; the separable part is K | Holds; algebraic closedness is stronger | None |
| §4.2: K henselian | Simple residue root a₀ of monic f over O_K | A lift lies in O_K | Hensel in M gives f(a)=0, f′(a) a unit; a separable over K; a∈K∩O_M=O_K | Holds | None |
| §4.2: identity and trivial valuation | K = M; trivial W | K and its closure henselian; closure relatively separably closed | K̄=K=M; with trivial W, O_K=K and maximal ideal=0, so a₀ is already a root | Holds | None |
| §4.2: closure henselian | f=(X−a)h with simple residue root, g over O_K approximating f | Roots b_g in K approach a | h(b_g) is a unit; v(b_g−a)=v(f(b_g)−g(b_g))≥v(f−g) | Holds at arbitrary height | None |
| §4.2: nondense subfield | M=ℚ_p((t)) with composite valuation; K=ℚ_p constants | K̄ henselian and relatively separably closed | Topology is t-adic; K̄=K; algebraic Laurent series over constants are constants; restricted valuation is p-adic | Holds; no density in M needed | None |
| §4.2: closure relatively separably closed | x separable over K̄, degree n; approximant g of degree n | x∈K̄ | Krasner gives K̄(x)⊆K̄(β); n≤[K̄(β):K̄]≤n; hence β∈M, β∈K, x∈K̄ | Holds | None |
| §4.2: separability of approximant | Separable f, ε>kras(f), ε≤ε_f,g | g separable; β close enough for Krasner | Root matching is bijective; v(β−x)≥ε>v(x−x′) for every other conjugate x′ | Supplier covers use | N01 |
| §4.2: degree-one case | x∈K̄, f=X−x | Closure contains x | n=1; approximation g=X−b, b∈K; no conjugate separation condition or division by zero | Holds | None |
| §4.2: converse of §4.1 | K=ℚ at 3 versus its henselization H₃ | Relative separable closedness in completion implies henselianity | √10∈ℚ₃∖ℚ; H₃ contains the algebraic elements of ℚ₃ and is henselian | Both directions consistent | None |
| §4.2: first Check | K=ℚ_p∩ℚᵃ | K henselian; K̄=ℚ_p | Algebraic over K implies algebraic over ℚ; ℚ⊆K is dense, hence K̄=ℚ_p | Holds | N02 |
| §4.2: second Check | p=3, 5; excluded p=2 | 1+p² square p-adically, nonsquare rationally | 9<10<16; 25<26<36; f′(1)=2 is a unit; at p=2, 5≢1 mod 8 | Holds | None |
| §4.2: third Check | M=ℚ((t)), composite t-adic and 3-adic valuation | Complete but not henselian | Same topology as t-adic; X²−10 has simple residue root 1, derivative 2, but no root in M | Henselian hypothesis necessary | None |
| Untouched §1.5 Checks | K=ℚ_p((t)), L=K(√t); trivial residual valuation | d=d′·d̄ | First: 1=1·1; second: d=d·1; replacing d′·d̄ by d′ changes neither | Tests leave residual factor untested | N04 |
| Untouched §5.6 pointers | p=2, ℓ=3; y²−y=1/t, z=y+t^(1/3) | y∼_K z; K(z)/K not immediate | v(y−z)=1/3>0⁻; six conjugates; 1/3∉ℤ[1/2], so value group grows | Mathematics holds; pointer only | N03 |
| Consumer §5.4, step 2 | Complete height-one M; K relative algebraic closure of H | Every element of M separable over K̄ lies in K̄ | M henselian; algebraic closedness implies separable closedness; §4.2 supplies exactly the conclusion | Covered | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalFieldsRamificationPartII §4.1 | Yes, on main, README line 1074 | Yes: arbitrary-height root continuity; uniqueness and separability above the Krasner bound | Height-one restriction applies to the separate normed-field assertions, not this continuity statement |

Downstream use: ResolutionInPositiveCharacteristicPartVI §5.4, step 2, four clauses: henselian M → LocalFieldsRamificationPartII §4.1 (complete height one); relatively separably closed K → relative algebraic closure in the consumer's step 1; topological closure → Mathlib `Subfield.topologicalClosure`; separable algebraic elements of M over K̄ lie in K̄ → DefectOfValuedFields §4.2.

- Change audit: 29 insertions, no deletions, no changed old lines or list entries; all 11 layer ids and all old units preserved; §4.2 ends Layer 4; zero fingerprint transitions; `core = true` present; zero changes outside the seven authorized folders.
- Sources: two supporting passages opened, K10a proof of Lemma 4.13, arXiv p. 38 (lines 1498–1514), and KN Lemma 2.4, p. 7 (lines 240–243); the new section derives its claims from its cited inputs and adds no external locator.
- Seeded sample: §4.1's fourth bullet was read as the comparison expressly named by §4.2; the other sampled units are untouched and unaffected, and were not reviewed anew; no unverified locator is introduced.
- Pinned declarations opened: Mathlib `HenselianLocalRing` (Mathlib/RingTheory/Henselian.lean:94), `Subfield.topologicalClosure` (Mathlib/Topology/Algebra/Field.lean:62), `Valued.mk'` (Mathlib/Topology/Algebra/Valued/ValuationTopology.lean:133); Tau Ceti's henselian integral-closure and unique-prolongation results have different conclusions.
- Citations: one external Needs citation resolved on main, one consumer contract checked at this head; the citation lead `IsDefectlessField.isAlgebraicallyMaximal` is this roadmap's own theorem at Suggested.lean:216, not a missing library declaration.
- Lean: unchanged Suggested.lean elaborated successfully, 15 `sorry` warnings only; a fresh statement of all three §4.2 conclusions elaborated and `#check @henselianRestrictionAndClosure` retained henselianity and relative separable closedness; no Layer 4 signature existed to extend.
- Automatic checks: all passed in the supplied run, including targeted build and supplier-gap check; fresh dependency and section outputs are reproduced below; no failed check was set aside.
- Filed text: none found.

```text
depcheck: 151 roadmaps, 785 edges, 0 problem(s)
sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)
```

The probe used `ValuationSubring M`, its comaps along the two subfield inclusions, and `Subfield.topologicalClosure` for the topology supplied by `Valued.mk' W.valuation`. It imposed no height, completeness, characteristic or density hypothesis. No new Lean declaration or headline theorem is part of this diff; the unchanged headline inventory and declarations were not subjected to a fresh full-roadmap padding review.

Overlap check: read LocalFieldsRamificationPartII on main and in #7662, #1813, #6810, #9170 and #9181; LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields and AxKochenErshov on main; and PadicallyClosedFields §1.3. LocalFieldsRamificationPartII owns root continuity, henselization and rank-one Krasner; DefectOfValuedFields owns arbitrary-height completions and the new relative-closure statement. LocalUniformization consumes defectlessness and inertial generation; AxKochenErshov owns maximality and pseudo-Cauchy sequences; the p-adic roadmaps' relative-closure statements have additional p-valued or p-henselian hypotheses. Searches of open roadmaps, main, board packages and pinned libraries found no other owner of the added general statement. #9143's new §4.3 concerns closed subfields of normed fields, with no henselian hypothesis, and its insertion is ordered after this one in the description. The remaining reported same-id collisions concern other folders and belong to their reviews.

Source independence: changed passages only; two source-backed passages compared with two sources (K10a proof of Lemma 4.13 and KN Lemma 2.4), and the three-step route and all three Checks compared with the cited roadmap inputs. No borrowed expression or reused source material found. Largest source-key share in the README: K10a, 75 of 328 mentions. No layer was added, removed or reordered, so arrangement was outside this change review.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization; Knaf–Kuhlmann (2005), abstract, states its defectless-base hypothesis. Kuhlmann–Rzepka (2023), abstract, connects prime-degree defect classification with deeply ramified fields. The new section's henselianity descent is used in K10a's proof of Lemma 4.13.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.2's first assertion is used in K10a (proof of Lemma 4.13), and its route derives the rest from §4.1.

The Scope line is carried unchanged from the preceding review: this head adds no section, target or source relative to that review.

## Filed text

Filed text: none found.

## Not verifiable

- Warner89 Theorem 32.19 is settled as uncertified; its completion claim is also stated in the available KN Lemma 2.4. No new citation depends on obtaining Warner89.
- The other six roadmap folders and the description's claims about their mathematics are outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
