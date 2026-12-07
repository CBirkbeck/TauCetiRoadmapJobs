# Review of GeneralAlgebraicKTheory (pull request #4172 at 1218a13)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `f141f54`. Splitting §1.8 into a general comparison of sequential level pairings with the derived smash, plus a new §7.9 for its K-theory application, removes the cycle between §1.8 and Layer 7 without dropping a statement; the new and generalised statements and the three moved Checks are correct, so there is no finding and the roadmap is accepted. Eight small corrections and one format note do not block: five corrections concern the split (a Check that makes Layers 7 and 9 need each other, a K3BlochGroups citation still on §1.8, the Layer 13 application left without a section, two ambiguous references) and three concern untouched text. The human reviewers have the licence of the linked third-party copies and the untested Weibel arrangement to decide.

## C01 — The Laurent-boundary Check of §7.9 makes Layers 7 and 9 need each other, and §9.17 already has that Check

A reader or a tool that orders by layer now finds a loop. Layer 7's Dependencies (line 1539) add "§7.9 also uses §9.17", and Layer 9's Dependencies (line 2062) read "Layers 1–8". The section-level needs are acyclic: §7.9 → §9.17 → §7.4. But Layer 7 no longer precedes Layer 9, which is the kind of cycle this change sets out to remove. The Check itself (line 1529: ∂{[t],[R]} = +[R], and −[R] after t ↦ t⁻¹) restates §9.17's first and third Checks (lines 2050, 2052) "through the comparison".

Either of two moves would remove the edge. One is to move this Check to §9.17's Checks, saying it holds through §7.9's comparison; §9.17 may cite §7.9, since Layer 9 comes after Layer 7. The other is to keep it in §7.9 and drop it from Layer 7's Dependencies line, leaving the Check-only mark in §7.9's *Needs:*. With either, the sentence added to line 1539 goes.

## C02 — K3BlochGroups still cites §7.4 "with §1.8" for the K-theory pairing through the derived smash, which is now §7.9

K3BlochGroups §1.5, in `sphereUnit_eta_minusOne`, cites "GeneralAlgebraicKTheory §7.4, with §1.8" for the external pairing and the unit square `K(A)∧𝕊→K(A)∧K(ℤ)→K(A⊗ℤ)`. Its Layer 1 Dependencies repeat "7.4 (with §1.8)". Both are on main, and this pull request does not touch K3BlochGroups. A map of K-theory spectra out of the smash is exactly what §7.9 now states. The citation still resolves, because §1.8 applied to §7.4 is §7.9, but an order computed from K3BlochGroups' stated needs no longer waits for §7.9. The pull request already makes this repair in K2SymbolsBrauerPartII §5.4, whose *Needs:* gains "7.9". The same addition to K3BlochGroups §1.5 and its Layer 1 Dependencies, here or in a separate pull request, would keep them exact.

## C03 — The Layer 13 half of the old §1.8 now has no section

On main, §1.8 compared the K-theory pairings "constructed in Layer 7 and extended in Layer 13" with the derived smash. At this head §7.9 takes the Layer 7 pairings. For Layer 13, §1.8 says only "their extension in Layer 13 has the same form" (line 182). §13.7 extends the pairing through the Λ tower and induces integer-graded products (line 2930), but it names neither §1.8 nor a comparison, and its *Needs:* reach §1.8 only through §7.4's "Layer 1". Nothing becomes false, since the general §1.8 covers this instance. But an implementer of §13.7 is not told to apply it. A clause in §13.7 ("compare the extended level pairings with the derived smash by §1.8") and "§1.8" in its *Needs:* would give that application a home, as §7.9 does for Layer 7.

## C04 — "Its §7.9" in the Downstream consumers table now reads as this roadmap's new §7.9

The last row of the Downstream consumers table (line 3081) says "Its §7.9's `abelianTower.difference`, …". "Its" refers to StableHomotopyKTheory, whose §7.9 holds the countable abelian towers. Now that this roadmap has its own §7.9, about K-theory pairings, the phrase points a reader at the wrong section. "StableHomotopyKTheory §7.9's …" fixes the referent.

## C05 — "Levelwise pairings of §1.7's sequential diagrams" can be read as the K-theory diagrams built in Layers 5, 10 and 11

§1.7 is titled "Sequential K-theory diagrams". It says the diagrams `E_r` "in this roadmap" are its sequential representatives, and it transports the iterated-S, Bass and Frobenius diagrams. So the new opening of §1.8 (line 182) can be read as taking those diagrams as input. That would put §1.8 back on later layers, against its own "No K-theory pairing is an input". Saying "for levelwise pairings `E_r∧F_s→G_{r+s}` of sequential diagrams in the supplied stable category (§1.7)" makes the intended general reading the only one.

## C06 — Untouched text: README §1.7 has the shape of the §1.8 cycle this change repairs

§1.7 "transports the iterated-S, Bass and Frobenius diagrams" (line 160). Its Checks use §§2.4, 3.1, 5.11 and 8.12 (from line 170), none of them in its *Needs:*. Its *Needs:* paragraph ends with the consumer note "The adapter applies to the K-theory structure maps constructed in Layers 5 and 10–11" (line 178). Meanwhile §5.11 compares "§1.7's sequential representative" with the supplied spectrum, and every Layer 5 section needs Layer 1. Read as stated needs, that is the cycle that §1.8's identical sentence formed. The repair this change applies to §1.8 would fit here too: move the transport of the Bass and Frobenius diagrams, and the K-theory Checks, to sections in Layers 5, 10 and 11, and move the consumer note out of the *Needs:* paragraph.

## C07 — Untouched text: the three `abelianTower` names in the Downstream consumers table exist nowhere

In the same row (line 3081), `abelianTower.difference`, `abelianTower.limitKernel` and `abelianTower.limOneCokernel` occur only in this README. They are absent from the pinned Tau Ceti, and from StableHomotopyKTheory on main and at this head. StableHomotopyKTheory §7.9 now names `TauCeti.ModuleTower.shift`, `TauCeti.ModuleTower.lim`, `TauCeti.ModuleTower.limOne` and `TauCeti.ModuleTower.connecting`, the first two in `TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`. Naming those would let a reader find the declarations.

## C08 — Untouched text: the GeneralizedCohomology link under Exact supplier contracts points to a heading that no longer exists

Line 3139 links `GeneralizedCohomology/README.md#g2-a-concrete-spectral-model-and-represented-theories`. On main, already at the merge base, that heading reads "Layer 2: A concrete spectral model and represented theories", and no old anchor is kept, so the link lands at the top of the file. The identifiers G2.3–G2.10 that this README cites survive as "### 2.4 … (G2.4)" and so on. The fragment `#layer-2-a-concrete-spectral-model-and-represented-theories` repairs it.

## N01 — §1.8's *Needs:* line now ends with a negation ("No K-theory pairing is an input."), the kind of sentence this change moves out of *Needs:* paragraphs elsewhere

Moving it into the body of §1.8 would keep the *Needs:* line a list of inputs.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.8, general comparison of level pairings (changed) | E=F=G the sphere prespectrum, canonical Sᵐ∧Sⁿ≅Sᵐ⁺ⁿ; G=0 | Swap on S¹∧S¹ has degree −1 = (−1)^(1·1); on S¹∧S² degree +1 = (−1)^2; G=0 gives the zero product | Pass; C05 wording only |
| §1.8, integer-degree sign (Use bullet) | (i,j)=(0,j), (1,1), (−1,1); additivity in i | (−1)^0=+1; (−1)^1=−1; (−1)^(−1)=−1, not the truncated ℕ value; (−1)^((i+i′)j)=(−1)^(ij)(−1)^(i′j) | Pass; none |
| §7.9, identification with §7.4's product (added) | A=B=C finite-dimensional k-spaces, i=j=0; the zero category | π₀K(k)=ℤ, [kᵃ]·[kᵇ]=[kᵃᵇ], matching §7.4's [F(a,b)]; zero category: all groups 0, both sides 0 | Pass; none |
| §7.9 Check, ranks 2 and 3 (moved) | k²⊗k³ | dim 6, so 6 in K₀(k)=ℤ; direct sum would give 5, a sign-twisted comparison −6 | Pass; none |
| §7.9 Check, unit [R] (moved) | x=[P]∈K₀(R); x=[u]∈K₁(R); R=0 | [R]·[P]=[R⊗_R P]=[P]; [R]·[u]=[u]; R=0: all groups 0 | Pass; none |
| §7.9 Check, Laurent boundary (moved) | x=[R]; t versus t⁻¹; R=0 | ∂{t,[R]}=[R] by ∂[t]=+[R[t]/t]; [t⁻¹]=−[t] in K₁(ℤ[t,t⁻¹]) gives −[R]; R=0 gives 0 | Pass; C01 |
| §7.9 *Needs:* and Layer 7 Dependencies (changed) | Graph of the *Needs:* ids of all 173 sections | No strongly connected component; §7.9→§9.17→§7.4; by layer, Layer 7→§9.17 and Layer 9→"Layers 1–8" | Sections pass; C01 |
| §1.8 *Needs:* (changed) | Its section ids | §1.8→§1.7→§1.1–1.2; no Layer 7 edge remains | Pass; N01 |
| §13.7 (affected) | Its *Needs:* | §7.4, §7.5, §10.10, §9.17, §7.7, §8.1; §1.8 only through §7.4's "Layer 1" | C03 |
| May, Concise Course, Ch. 25 §2, pp. 221–223 (locator of §§1.8, 7.9) | Printed pages of the revised author PDF | §2 runs pp. 220–223; ring-prespectrum definition p. 222; graded-ring lemma p. 223; §3 starts later on p. 223 | Pass; none |

- Downstream use: the K-theory product through the derived smash, as K3BlochGroups §1.5 consumes it. Six clauses: level K-theory pairings → §§7.1–7.2; suspension squares with sphere interchange → §7.3 with §1.8; derived smash, unit and sphere symmetry → GeneralizedCohomology G2.4; comparison with the derived smash → §1.8 applied in §7.9; identification of the π-product with §7.4's → §7.9; unit square → §7.9's unit transport and §7.4's unit [R].
- Previous review: no finding to account for. Source locators: 1 checked (May Ch. 25 §2, `may-concise` lines 9430–9564); Waldhausen §1.5 not legally readable.
- Library: `Suggested.lean` unchanged; `TauCeti.ModuleTower.shift`, `lim` opened (`TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`); `abelianTower` found in no library or other roadmap.
- Citations resolved: 7 (GeneralizedCohomology G2.4–G2.7; StableHomotopyKTheory §§5.6, 5.11, 6.1–6.2, 7.9; K3BlochGroups §1.5; K2SymbolsBrauerPartII §5.4); none relies on the iterated-realisation bullet that moved from StableHomotopyKTheory §6.1.
- Open pull requests on this folder: 5 carry it byte-identical to this head; 1 changes only §12.10's *Needs:* and the References, merging cleanly.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's gate passed all; a manual rerun counts 41 outside-folder files, exactly the pull request's other folders (the diff excluding them is empty).
- Elaboration of `TauCetiRoadmap/GeneralAlgebraicKTheory/Suggested.lean`: exit 0, 5 `sorry` warnings (lines 51, 58, 65, 101, 117); all 6 types keep their instance binders.

Overlap check: read StableHomotopyKTheory, SchemeKTheoryOperations, GeometryOfNumbersAndQuadraticArithmetic (main), and GeneralizedCohomology for the derived smash. Nothing is shared with the changed text. StableHomotopyKTheory §§5.6 and 5.11 own the point-set and derived π-pairings of symmetric spectra; GeneralizedCohomology G2.4 owns the derived smash and sphere symmetry. The comparison of sequential level pairings with them (§1.8) and its K-theory application (§7.9) belong to this roadmap. SchemeKTheoryOperations and GeometryOfNumbersAndQuadraticArithmetic consume Layer 7 and §12.10.

Source independence: changed passages only; 2 passages (§1.8 and §7.9, with their Use bullets) compared with 1 source (May, Ch. 25 §2), none shared; Waldhausen §1.5 not read; largest share Weibel, 107 of 173 parenthesised locators; contents not compared (no layer added, removed or reordered).

Research link: Quillen's 1973 and Waldhausen's 1985 constructions give the K-theory pairings that §§1.8 and 7.9 compare with the stable smash. That multiplicative structure feeds the Fundamental Theorem's Laurent splitting (Weibel, K-book V.8), Thomason's 1997 classification and the K₄ example of Schlichting 2002 and Dugger–Shipley 2009. Rests on the README overview and References.

## Not verifiable

- Waldhausen, Algebraic K-theory of spaces, §1.5, p. 342 (cited in §§1.8 and 7.9): the only copy linked is a third party's (an Edinburgh page), and the publisher's copy is paywalled; not read.
- The four primary sources listed in the previous review (Quillen 1972, Evens–Friedlander, Aisbett–Lluis-Puebla–Snaith, Thomason–Trobaugh) lie outside the change and were not revisited.

Automatic checks set aside as false positives: the elaborated-signature heuristic reports section instance binders (`[Category T]`, `[Preadditive A]` and others) as dropped from five declarations, although each elaborated type contains them.

## Source issues

- none

## For the human reviewers

- **Licence.** The References of `TauCetiRoadmap/GeneralAlgebraicKTheory/README.md` link third-party copies of published texts: Quillen's LNM 341 paper on a Rochester page; Waldhausen, Thomason–Trobaugh, Schlichting and Carlsson–Pedersen on an Edinburgh page. Their hosting status was not classified.
- **Not tested.** Weibel's K-book has the largest share of locators (107 of 173). This review of the change did not compare the layer arrangement with its table of contents, since no layer was added, removed or reordered.
