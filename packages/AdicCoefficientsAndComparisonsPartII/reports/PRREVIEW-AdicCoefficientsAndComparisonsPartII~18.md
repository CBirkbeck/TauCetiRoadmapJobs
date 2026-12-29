# Review of AdicCoefficientsAndComparisonsPartII (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `9c3f422`: one sentence of the pull request's own text, the proof route of §0.13, was rewritten, and a merge of `main` brought in generated progress and status text. The new route now names its main step, Cossart–Jannsen–Saito's Theorem 0.3 with empty boundary, and states what that step delivers; I read each clause against the theorem and the proof of Corollary 0.4 (arXiv v2, pp. 3–5) and it is correct, so the previous small correction on the route is repaired. Accepted with no finding; two small corrections, both on untouched text and for a separate pull request, and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the routes of §§0.11 and 0.12 apply Corollary 0.4 without citing §0.13, which now states it

The routes of §0.11 (line 304) and §0.12 (line 324) each use Cossart–Jannsen–Saito Corollary 0.4 as a step, and their *Needs:* lines (316, 335) name §0.8 and the suppliers but not §0.13, so a reader does not see that the step is now a section of this roadmap. The ownership paragraph (line 1646) lists what the layers own without embedded resolution. The pull request did not write these lines and, as a supplier addition, may not alter them. In a separate pull request both *Needs:* lines would gain §0.13 (no cycle: §0.13 needs only §0.8 and suppliers) and the ownership list would name it.

## C02 — Untouched text: on the *Needs:* line at line 1588, the SchemeAndStackFoundations section 2.6 is read as this roadmap's own and lost

The line writes "TauCetiRoadmap.SchemeAndStackFoundations §4.9 (Stein factorization), §§0.9, 0.16–0.21 (…), §§2.4, 2.6, 2.11, §§3.3–3.4 …": a list that opens with a singular sign, in which the id 2.6 is taken for this roadmap's own §2.6 and the cited supplier section goes unrecorded. The supplier edge to SchemeAndStackFoundations survives through the other ids, so nothing is misordered today. For a separate pull request: write the list under one sign, "TauCetiRoadmap.SchemeAndStackFoundations §§4.9, 0.9, 0.16–0.21, 2.4, 2.6, 2.11, 3.3–3.4, 3.6 and 5.9", keeping the parenthetical glosses.

## N01 — The second Check of §0.13 reads "a surjective inverse image is all of Z′"

Line 348 means: for surjective π and X = Z, the inverse image of X is all of Z′, nonempty and of codimension zero. Saying so would make the Check read as intended.

## N02 — Untouched text: the Dependencies paragraph of Layer PA.0 lists SchemeAndStackFoundations §0.9 twice

Line 358 has "TauCetiRoadmap.SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent" as an item beside the range §§0.9, 0.16–0.21 of the same paragraph. For a separate pull request.

## Previous findings

The previous report had no finding (R-numbered); its small corrections and format notes are accounted for here.

- C01 (route of §0.13) — repaired: "One proof route proves, as part of this section and as its main work, Cossart–Jannsen–Saito's canonical embedded resolution with boundary (Theorem 0.3) for the empty boundary", followed by what π₁ delivers. No new problem introduced.
- C02 (§§0.11–0.12 and the ownership paragraph) — not repaired, untouched text: written again as C01.
- C03 (line 1588) — not repaired, untouched text: written again as C02.
- N01 (second Check of §0.13) — not repaired: line 348 is unchanged; written again as N01.
- N02 (line 358) — not repaired, untouched text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Route of §0.13, first step, against cjs Theorem 0.3 with B = ∅ | Each clause of the new sentence | Source: π_Z projective surjective, iso outside X_sing ∪ (X ∩ B) = X_sing; X′, Z′ regular; B′ = π⁻¹(∅) ∪ E = E snc; X′ transversal to B′. README: the same six clauses | Supported | None |
| Route: "reduced inverse image of X equal to X₁ ∪ B₁" | Set computation | π₁(E) ⊂ X_sing ⊂ X gives E ⊂ π₁⁻¹(X); off E, π₁⁻¹(X) = X ∖ X_sing ⊂ X₁; source proof states π₁⁻¹(X) = X₁ ∪ B₁ | True | None |
| Route: B₁ a divisor | X a nodal cubic in A²_k; X regular | Centres lie in (X_i)_sing, nowhere dense in X_i nowhere dense in Z_i: codimension ≥ 2, so E is a divisor; X regular: π₁ = id, B₁ = ∅, the empty divisor | Holds | None |
| Route: final blow-up along X₁ | X₁ of codimension 1; of codimension ≥ 2; cjs Lemma 3.2 | Codim 1: blow-up is id, X₁ ∪ B₁ snc by transversality. Codim ≥ 2: complete transform of B₁ = strict transform ∪ exceptional divisor, snc by Lemma 3.2 | True; "X₁ regular and transversal to B₁" is the lemma's hypothesis | None |
| Route: surjectivity of the final blow-up | X₁ a component of Z₁ | Blow-up along a component deletes it; nowhere dense X gives X₁ nowhere dense, blow-up iso over a dense open and proper: surjective | True, needs the stated hypothesis | None |
| §0.13 statement against the route | Z′ regular; iso over Z ∖ X | Blow-up of regular Z₁ in regular X₁ is regular; π₁ iso over Z ∖ X_sing, π₂ iso off X₁ ⊂ π₁⁻¹(X): composite iso over Z ∖ X | Statement follows from the route | None |

The rows of the previous review for the untouched statements (the statement of §0.13 against Corollary 0.4, its degenerate cases, its two Checks, the consumer's use) stand as in the previous review, of `9c3f422`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.13 | §0.8 (this roadmap) | yes, line 219 | yes: snc supports on regular noetherian schemes, the empty support allowed | unchanged since the previous review |
| §0.13 | TauCetiRoadmap.SchemeAndStackFoundations §§0.21, 4.13, 4.17 | yes, on main | yes: excellent schemes, regular schemes, strict normal crossings divisors | unchanged |
| §0.13 | TauCetiRoadmap.StableReduction §4.1 | yes, on main | yes: the blow-up is projective and an isomorphism off the centre | both blow-ups of the rewritten route |

- Source locators checked against the text: 3 (cjs Theorem 0.3, cjs lines 77–106, printed pp. 3–4; the proof of Corollary 0.4, cjs lines 135–142, p. 5; Definition 3.1 and Lemma 3.2, cjs lines 1475–1490). Of the seeded sample nothing lies in the changed text; §0.13 is the only passage the change touches.
- The change since `9c3f422`: one line of README.md (the route, line 341); PROGRESS.md and STATUS.md changed by a merge of `main` and are generated progress text, not the pull request's. Suggested.lean and the *Needs:* line of §0.13 are unchanged. Against the merge base the folder still changes by 15 inserted lines, the new §0.13, and removes nothing: 7 layers at the base, 7 at the head, no id dropped or retitled.
- Cross-roadmap citations resolved: the consumer LogicAndDefinabilityInNumberTheoryPartII cites §0.13 on its line 559 and in the route of its §1.4; the three citations of LefschetzPencilsAndVanishingCycles §0.13 in this README (lines 906, 921, 1041) remain that roadmap's.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 0e80dd520642`.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0, the two `sorry` warnings (lines 127, 137) only. The change adds no declaration and §0.13 is no headline.
- Fingerprints: no unit of this folder that the base has changes fingerprint; there is no record kind to read.
- Pull request text against this head: the description's sentence that §1.4 of LogicAndDefinabilityInNumberTheoryPartII "uses the new `AdicCoefficientsAndComparisonsPartII` §0.13, embedded resolution of nowhere dense closed subschemes of dimension at most two in a regular excellent ambient scheme of arbitrary dimension", appended to its layer, is true at this head. Nothing of this folder is removed or renumbered.
- Filed text: none found.

Overlap check: read LocalUniformization, ToroidalSemistableReduction and LogicAndDefinabilityInNumberTheoryPartII; embedded resolution of closed subschemes of dimension at most two has one owner, this roadmap's §0.13, which LogicAndDefinabilityInNumberTheoryPartII cites; nothing else shared. One other open pull request changes this folder and the two heads merge cleanly.

Source independence: changed passages only: 1 passage (the rewritten route of §0.13) compared with 1 source (cjs Theorem 0.3 and the proof of Corollary 0.4); longest shared run 5 words, the theorem's title "canonical embedded resolution with boundary", a name; the clauses are reordered and reworded. Largest share ilo14, as in the previous review. No layer added, removed or reordered: contents not compared.

Research link: the layers lead to Temkin's desingularization by p-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023). §0.13 is the embedded resolution of Cossart–Jannsen–Saito that Kerz–Saito's condition (G) uses. Rests on the README's summary and the texts read.

Scope: mainstream mathematics — §0.13 is Cossart–Jannsen–Saito Corollary 0.4, published by Springer in Lecture Notes in Mathematics (2020; Crossref record of the book), arXiv v2 numbering read. The headline sources are Temkin, Annals of Mathematics 186 (2017), read on the cached text, and Illusie–Laszlo–Orgogozo, Astérisque, SMF (Crossref DOI 10.24033/ast.935).

## Filed text

Filed text: none found.

## Not verifiable

- The published Lecture Notes version of cjs is behind the publisher's paywall: whether its Corollary 0.4 adds the missing hypothesis or keeps the arXiv numbering was not checked. The README cites arXiv v2, which I read.

## Source issues

- **Error** in cjs at Corollary 0.4, printed p. 5 (arXiv v2): the source says the corollary holds for every reduced closed X ⊂ Z of dimension at most two; it should be required that X contain no irreducible component of Z, since for X = Z = Spec k no surjective π makes the preimage a divisor; affects a stated result.

## For the human reviewers

- none
