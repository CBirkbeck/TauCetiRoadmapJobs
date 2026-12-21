# Review of AdicCoefficientsAndComparisonsPartII (pull request #7211 at 9c3f422)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `18206f1`. They add §0.13, the embedded resolution of nowhere dense closed subschemes of dimension at most two in a regular excellent scheme; I read it against Cossart–Jannsen–Saito Corollary 0.4 and its proof (arXiv v2, p. 5), resolved its five citations, checked the consumer's use, and computed both Checks. The statement is correct under the roadmap's convention that schemes in desingularization statements are noetherian, and the nowhere-dense hypothesis it adds to the printed corollary is necessary. Accepted with no finding; three small corrections (two of them on untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The route of §0.13 names its main step only as "embedded resolution with empty boundary", and no section of the repository states that step

An implementer reading the route (line 341) does not learn what the first step delivers, or that it is nearly all of the work: it is Cossart–Jannsen–Saito Theorem 0.3 with B = ∅ (cjs lines 77–106, pp. 3–4), the main theorem of the source. No roadmap on `main` or at an open head states Theorem 0.3 (searched by the authors' names and by "embedded resolution"; LocalUniformization mentions embedded resolution only as an input it does not own). The locator "Corollary 0.4 and its proof using Theorem 0.3" makes that theorem part of what §0.13 asks for, so ownership is settled and only the wording is short.

The smallest repair is in the first sentence of the route, for instance: "One proof route proves Cossart–Jannsen–Saito's embedded resolution with boundary (Theorem 0.3) for B = ∅, as part of this section: a projective surjective π₁ : Z₁ → Z, an isomorphism over Z ∖ X_sing, with Z₁ and the strict transform X₁ regular, the exceptional locus B₁ a strict normal crossings divisor, π₁⁻¹(X) = X₁ ∪ B₁, and X₁ transversal to B₁. It then blows up X₁, …".

## C02 — Untouched text: the routes of §§0.11 and 0.12 apply Corollary 0.4 without citing §0.13, which now states it

The routes of §0.11 (line 304) and §0.12 (line 324) each use Cossart–Jannsen–Saito Corollary 0.4 as a step, and their *Needs:* lines (316, 335) name §0.8 and the suppliers but not §0.13, so a reader does not see that the step is now a section of this roadmap. The ownership paragraph (line 1646) lists what the layers own without embedded resolution. The pull request did not write these lines and, as a supplier addition, may not alter them. In a separate pull request both *Needs:* lines would gain §0.13 (no cycle: §0.13 needs only §0.8 and suppliers) and the ownership list would name it.

## C03 — Untouched text: on the *Needs:* line at line 1588, the SchemeAndStackFoundations section 2.6 is read as this roadmap's own and lost

The line writes "TauCetiRoadmap.SchemeAndStackFoundations §4.9 (Stein factorization), §§0.9, 0.16–0.21 (…), §§2.4, 2.6, 2.11, §§3.3–3.4 …": a list that opens with a singular sign. Run through the repository's citation reader, every id of the list is kept except 2.6, which is dropped because this roadmap has a section of that number. The supplier edge to SchemeAndStackFoundations survives through the other ids, so nothing is misordered today; the cited section is simply not recorded. For a separate pull request: write the list under one sign, "TauCetiRoadmap.SchemeAndStackFoundations §§4.9, 0.9, 0.16–0.21, 2.4, 2.6, 2.11, 3.3–3.4, 3.6 and 5.9", keeping the parenthetical glosses. The three citations of LefschetzPencilsAndVanishingCycles §0.13 (lines 906, 921, 1041) are not affected by the new §0.13 of this roadmap: the reader keeps all three.

## N01 — The second Check of §0.13 reads "a surjective inverse image is all of Z′"

Line 348 means: for surjective π and X = Z, the inverse image of X is all of Z′, nonempty and of codimension zero. Saying so would make the Check read as intended.

## N02 — Untouched text: the Dependencies paragraph of Layer PA.0 lists SchemeAndStackFoundations §0.9 twice

Line 358 has "TauCetiRoadmap.SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent" as an item beside the range §§0.9, 0.16–0.21 of the same paragraph. For a separate pull request.

## Previous review

The previous review read this same head and had no finding. Its C01 (the route's wording), C02 (§§0.11–0.12), N01 (the second Check) and N02 (line 358) are not repaired, since the head has not moved; they are written again above under the same numbers, and C03 is new.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.13 against cjs Corollary 0.4 | Hypotheses and conclusion, clause by clause | Source: Z regular excellent, X reduced closed, dim ≤ 2; π projective surjective, iso over Z − X, π⁻¹(X)_red simple n.c. README adds nowhere dense and "Z′ regular" | Supported; the two additions come from the proof (Z₁, X₁ regular) | None |
| §0.13, noetherian standing hypothesis | Z = ⊔_{n∈ℕ} A²_k, X the origins | Z′ not quasi-compact, infinitely many components; §0.8 and SchemeAndStackFoundations §4.17 need noetherian X, finite family | Excluded by the Conventions (line 25): desingularization schemes are noetherian, as in cjs §0 | None |
| §0.13, X = ∅; dim Z = 0 | Any Z; Z = Spec k | π = id, preimage ∅, the empty divisor (§0.8); in dimension 0 nowhere dense forces X = ∅ | Holds | None |
| §0.13 Check 1: Z = A²_k, X the origin | Charts k[x,t], y = xt; k[s,y], x = sy | (x,y) becomes (x), resp. (y); E glued by t = 1/s is P¹_k, codimension 1; identity gives codimension 2 | Check true | None |
| §0.13 Check 2: X = Z = Spec k | Any surjective π | π⁻¹(X) = Z′ ≠ ∅, codimension 0; an snc support has components of codimension 1 | Printed corollary fails; README's hypothesis needed | None (source issue) |
| §0.13, dim Z = 1, X closed points | Z a regular curve | X regular Cartier: π₁ = id, blow-up of a Cartier divisor is id; preimage X, snc | Holds with π = id | None |
| §0.13, X nodal cubic in A²_k, char ≠ 2 | Blow-up of the node | Strict transform regular, meets E transversally in 2 points; second blow-up is id; C̃ + E snc | Holds | None |
| §0.13, X a line in A³_k | X regular, codimension 2 | π₁ = id; blow-up gives E, a P¹-bundle over the line, regular of codimension 1 | Holds; ambient dimension free | None |
| Route: final blow-up surjective | X₁ ⊂ Z₁ | X₁ nowhere dense, so Bl is proper and iso over a dense open: surjective; a component as centre gives an empty piece | True; needs nowhere dense | None |
| "strict" against the source's "simple" n.c. | cjs Definition 3.1, Lemma 3.2; SchemeAndStackFoundations §4.17 | Both: locally a product of part of a regular system of parameters, components regular | Same notion | None |
| Consumer: LogicAndDefinabilityInNumberTheoryPartII §1.4, condition (G) | X′ regular projective irreducible over 𝔽₂, W proper closed, dim W ≤ 2 | X′ noetherian excellent; W nowhere dense; π birational (degree 1, odd); Z′ regular, projective, irreducible | §0.13 covers the use | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.13 | §0.8 (this roadmap) | yes, line 219 | yes: snc supports on regular noetherian schemes, the empty support allowed | the conclusion's convention |
| §0.13 | SchemeAndStackFoundations §0.21 | yes, on main | yes: `IsExcellentScheme`, with `.locallyNoetherian` | the hypothesis "excellent" |
| §0.13 | SchemeAndStackFoundations §4.13 | yes, on main | yes: `TauCeti.AlgebraicGeometry.IsRegular` | "regular" for Z and Z′ |
| §0.13 | SchemeAndStackFoundations §4.17 | yes, on main | yes: `IsStrictNormalCrossings` on a noetherian scheme | the conclusion |
| §0.13 | StableReduction §4.1 | yes, on main | yes: the blow-up of a finite-type quasi-coherent ideal is projective, an isomorphism off the centre | the blow-ups of the route |

Downstream use: condition (G) of LogicAndDefinabilityInNumberTheoryPartII §1.4, 5 clauses: regular excellent noetherian ambient → §0.13 hypothesis (finite type over 𝔽₂, SchemeAndStackFoundations §0.21); W nowhere dense → X′ irreducible, W proper closed; surjective generically finite of odd degree → π projective surjective, isomorphism over X′ ∖ W; regular projective irreducible source → Z′ regular, projective over 𝔽₂, irreducible since no component lies over W; reduced preimage snc → conclusion of §0.13.

- Source locators checked against the text: 3 (cjs Corollary 0.4 with its proof, cjs lines 131–142, printed p. 5; Theorem 0.3, lines 77–106, pp. 3–4; Definition 3.1 and Lemma 3.2, lines 1475–1490), and the source's noetherian convention (lines 40–42, 406–412). Of the seeded sample only §0.13 lies in the changed text.
- Supplier sections opened on main: SchemeAndStackFoundations §§0.21, 4.13, 4.17; StableReduction §4.1. The generic-étaleness predicate on alterations that the README's supplier contract names is declared in SchemeAndStackFoundations' `Suggested.lean`.
- Cross-roadmap citations resolved: the 4 of the table, and the consumer's 3 citations of §0.13 (LogicAndDefinabilityInNumberTheoryPartII lines 491, 506, 559 and its contract at 1451). Citation reader on this README: 365 citations read, 364 kept; the one dropped is that of C03.
- Numbering and placement: §0.13 follows §0.12 at the end of Layer PA.0, before its Examples; every earlier "0.13" in the README cites LefschetzPencilsAndVanishingCycles; 15 insertions, 0 deletions, no list line added.
- Duplication: no roadmap on main or at an open head states Corollary 0.4 or Theorem 0.3 of Cossart–Jannsen–Saito; outside this folder only LogicAndDefinabilityInNumberTheoryPartII names the authors, and it cites §0.13.
- Automatic checks: all passed. Dependency check: `depcheck: 63 roadmaps, 231 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18206f1ca23f`.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0, the two `sorry` warnings (lines 127, 137) only. The Lean file is unchanged; §0.13 is no headline and adds no declaration.
- Pull request text against this head: the description's sentence that LogicAndDefinabilityInNumberTheoryPartII §1.4 uses the new §0.13, "embedded resolution of nowhere dense closed subschemes of dimension at most two in a regular excellent ambient scheme of arbitrary dimension", appended to its layer, is true. Nothing of this folder is removed or renumbered. Outside the roadmap folders the pull request changes only its own fingerprint-change record.

Overlap check: read LocalUniformization, ToroidalSemistableReduction and EtaleDualityAndPerverseSheavesPartII (main), SchemeAndStackFoundations and NormalizedLinksAndModelFunctions (open); embedded resolution of closed subschemes of dimension at most two has one owner, this roadmap's §0.13; nothing else shared. No other open pull request changes this folder.

Source independence: changed passages only: 3 passages of §0.13 (statement, route, Checks) compared with 1 source (cjs Corollary 0.4 and its proof, cjs lines 131–142); longest shared run 7 words, the hypothesis "Let Z be a regular excellent scheme", which the mathematics forces; the route and Checks are the roadmap's own. Largest share ilo14, 69 of 201 source-key mentions (temkin17 61). No layer added, removed or reordered: contents not compared.

Research link: the layers lead to Temkin's desingularization by p-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023). §0.13 is the embedded resolution of Cossart–Jannsen–Saito that Kerz–Saito's condition (G) uses. Rests on the README's summary and the texts read.

Scope: mainstream mathematics — §0.13 is Cossart–Jannsen–Saito Corollary 0.4, published by Springer in Lecture Notes in Mathematics (2020; Crossref record of the book), arXiv v2 numbering read. The headline sources are Temkin, Annals of Mathematics 186 (2017), read on the cached text, and Illusie–Laszlo–Orgogozo, Astérisque, SMF (Crossref DOI 10.24033/ast.935).

## Not verifiable

- The published Lecture Notes version of cjs is behind the publisher's paywall: whether its Corollary 0.4 adds the missing hypothesis or keeps the arXiv numbering was not checked. The README cites arXiv v2, which I read.

## Source issues

- **Error** in cjs at Corollary 0.4, printed p. 5 (arXiv v2): the source says the corollary holds for every reduced closed X ⊂ Z of dimension at most two; it should be required that X contain no irreducible component of Z, since for X = Z = Spec k no surjective π makes the preimage a divisor; affects a stated result.

## For the human reviewers

- none
