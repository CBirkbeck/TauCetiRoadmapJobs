# Review of PeriodsAndSpecialValues (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `a3c0f35`. The previous review had no finding; its one small correction is repaired: PS.8.4 no longer cites the IntegralLattices milestone 5H, which does not exist, and instead states the case of Nikulin's uniqueness theorem it uses, with a locator that was read and agrees. The hypotheses stated are sufficient for Nikulin's Theorem 1.14.4 and the K3 instance was recomputed. Accepted with no finding; one small correction and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — PS.8.4 says it "states and proves" the uniqueness case, but the size of what is to be proved is not visible

The new sentence of PS.8.4 (line 1389) gives the statement and the locator "Nikulin, Theorem 1.14.4, p. 135, derived there from Proposition 1.14.1 and Theorem 1.14.2". An implementer reads this as a short deduction. At the locator, Proposition 1.14.1 reduces uniqueness to two properties of the orthogonal complement K (it is the only lattice with its signature and discriminant form, and `O(K) → O(q_K)` is surjective), and Theorem 1.14.2 proves both for an indefinite even lattice of rank at least `l(A_K) + 2` from a strong-approximation theorem of Kneser (Nikulin's reference (13), Theorem 1.2′; Nikulin lines 1056–1077). IntegralLattices assigns those two properties to a Part II that no roadmap on `main` or open pull request provides, so they are part of the work of PS.8.4. The smallest change: one clause after the locator saying so, for example "the two inputs, uniqueness of the complement in its genus and surjectivity of `O(K) → O(q_K)` (Theorem 1.14.2, which uses Kneser's strong approximation), are proved here with it".

## N01 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only. Carried from the previous two reviews; the line is unchanged.

## N02 — Untouched text: PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

Its *Needs:* line (line 714), the BorelRegulators item of the prerequisites sentence and the contract heading for BorelRegulators do not list §1.1. For a separate pull request.

## N03 — The *Needs:* line of PS.8.4 (line 1407) does not name what the new uniqueness statement is stated with

The statement uses the discriminant group `A_S = S^∨/S` and its length, and its route the overlattice gluing; these are the completed IntegralLattices Layers 1–5, which the supplier contract names and the *Needs:* line does not. Adding "the completed IntegralLattices Layers 3–5 (discriminant forms, gluing)" would make the line complete.

## Previous findings

The previous review (of `a3c0f35`) had no finding. Its small correction and format notes at this head:

- C01 — repaired: PS.8.4 now reads "Apply IntegralLattices Layer 5 milestone 5G, the uniqueness statement below and Layer 6 milestone 6A"; its *Needs:* line, the Layer PS.8 dependencies, the scope list, the contract and the Hartmann correction cite 5G and 6A only.
- N01 — not repaired: the *Needs:* line of PS.9.24 still omits PS.9.9; N01 above.
- N02 — not repaired (untouched text): N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.8.4 uniqueness statement against Nikulin Theorem 1.14.4 | README hypothesis `rank L − rank S ≥ l(A_S) + 2` against Nikulin's conditions 2) and 3) | `l(A_S) ≥ l(A_(S,p))` for every p, so 2) holds; rank difference > `l(A_(S,2))`, so 3) is vacuous; 1) is `l₊ > s₊`, `l₋ > s₋` verbatim | README case is a sufficient special case | none |
| Same, the K3 instance | S = T₀ = ⟨4⟩ ⊕ U, L of signature (3, 19) | sign T₀ = (2, 1); 3 > 2, 19 > 1; A = ℤ/4, l = 1; 22 − 3 = 19 ≥ 3; complement signature (1, 18), rank 19 | hypotheses met | none |
| Same, degenerate and control instances | S = 0; S = ⟨2⟩ in U; S = ⟨2⟩ in U ⊕ U; S = E₈(−1) in U ⊕ E₈(−1); Hartmann's U ⊕ U ⊕ ⟨−6⟩ | S = 0: trivially true; ⟨2⟩ ⊂ U: l₊ = 1 > 1 fails, excluded; ⟨2⟩ ⊂ U²: 2 > 1, 2 > 0, 3 ≥ 3, one orbit of primitive norm-2 vectors; E₈(−1): 1 > 0, 9 > 8, 2 ≥ 2, complement U; ⟨−6⟩ sum: det −6, not unimodular, excluded | no instance contradicts the statement | none |
| "Isomorphic embeddings" as `α ∘ i = j` | Nikulin §1, 14° and 5° | the strong form of the Witt analogue is "all primitive embeddings isomorphic", an automorphism of L compatible with the identity of S; 1.14.4 gives the strong form (conditions 1), 3) of 1.14.1) | as stated | none |
| Period line of PS.8.4 (cited by the changed text) | v = p·h − e + 2p²·f in G₀ | v² = 4p² + 2·(−1)(2p²)·1 = 0 | isotropic, as required | none |
| Hartmann correction, changed last sentence | against PS.8.4 | PS.8.4 states the unimodular case and cites 5G, 6A | sentence true | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.8.4 | IntegralLattices Layer 5 milestone 5G | yes, "5G. Primitive embeddings into an even unimodular lattice" | yes: existence criterion (Nikulin Theorem 1.12.2) | changed |
| PS.8.4 | IntegralLattices Layer 6 milestone 6A | yes, "6A. Indefinite classification" | yes: even indefinite unimodular lattices determined by signature | unchanged words of a changed line |
| PS.8.4 | K3Surfaces Layer 2 | yes, "Layer 2: Ricci-flat metrics, topology and twistor ingredients", §2.1 | yes: the integral cup lattice | unchanged words |
| PS.8.4 | K3SurfacesAndSymplecticBoundedness §3.1 | yes, "3.1 Integral geometric étale invariants" | yes | unchanged words |
| Layer PS.8 Dependencies | IntegralLattices Layer 5 milestone 5G and Layer 6 milestone 6A | yes | yes, as above | changed; the other citations of the line are unchanged and stand as before |

- Source locators checked against the text: 3, in Nikulin (Theorem 1.14.4, Proposition 1.14.1, Theorem 1.14.2; printed pp. 134–135, Nikulin lines 1037–1099; printed page = marker + 110). The README flags no locator as unverified. The seeded sample (the fixed-fibre projective map; residue coordinates and the small prime) lies in untouched text, lines 1755 and 1768, and stands as in the earlier reviews.
- Cross-roadmap citations resolved: 5 (the table), on `main`; this pull request changes none of IntegralLattices, K3Surfaces, K3SurfacesAndSymplecticBoundedness. No roadmap on `main` or open pull request states Nikulin's Theorem 1.14.4 (IntegralLattices names it as a Part II's, and no such folder exists), so PS.8.4 is its only owner.
- Record: 10 layers at the merge base, all at the head with their titles; against the merge base the folder's README has 34 insertions and 11 deletions. The changes to the generated status and progress files since `a3c0f35` arrive by the merge of `main`.
- Automatic checks at this head: every check passed. No file outside `TauCetiRoadmap/` is changed by the pull request.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is unchanged since `a3c0f35`, so no probe was rerun.
- Dependency check, in full: `depcheck: 24 roadmaps, 134 edges, 0 problem(s)`.
- Pull-request text against this head: "PeriodsAndSpecialValues §PS.8.4 states the case of Nikulin's uniqueness theorem it uses, absent from IntegralLattices" holds, and the Nikulin entry is one of the "reference-list entries for sources the new units cite"; the PS.9 sentences hold as before.

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa, KatoEulerSystems (the list by results and headings is empty); nothing shared. The uniqueness of primitive embeddings is owned by PS.8.4 alone; MT(F) by PS.9.24 alone, as before. The open revision that divides large layers into sections conflicts with this pull request in two other folders, not in this one; the revision that marks the core roadmaps merges cleanly.

Source independence: changed passages only; 3 passages (the uniqueness statement of PS.8.4, the contract sentence, the Hartmann correction sentence) compared with 1 source (Nikulin §1, 14°, in Russian), none shared; largest shares Deligne and BF, about 28 and 25 locators by a pattern count; the diff adds, removes or reorders no layer, so contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Deligne–Goncharov (2005, §§1–2), whose Ext¹ = K_(2n−1)(F)⊗ℚ ZagierConjecturePolylogarithms §3.8 uses for the motivic correlators of Goncharov–Rudenko toward Zagier's conjecture; rests on DG §§1.6 and 2.1, read, and on the consumer's README.

## Not verifiable

- Kneser's theorem (Nikulin's reference (13), Theorem 1.2′), on which Nikulin's proof of Theorem 1.14.2 rests, was not read; C01 describes Nikulin's use of it only.
- BG, BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets was not audited again.

## Source issues

- none

## For the human reviewers

- none
