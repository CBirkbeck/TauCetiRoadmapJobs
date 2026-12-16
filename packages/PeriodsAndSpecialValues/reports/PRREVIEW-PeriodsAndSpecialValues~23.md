# Review of PeriodsAndSpecialValues (pull request #4856 at 1b22acf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `bdfdddf` (one sentence added to PS.8.4), together with the pull request's title and description read against this head. The previous review had no finding; the new sentence, which names the two inputs of Nikulin's uniqueness theorem and says they are proved in PS.8.4, was read against Nikulin's Proposition 1.14.1 and Theorem 1.14.2 and is correct. Accepted with no finding; three small corrections (one on PS.8.4, two on the description) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — PS.8.4 now names the two inputs it proves, but not the theorem their proof rests on

The added sentence of PS.8.4 (line 1389) says that Theorem 1.14.2 "proves both" properties of the complement K, and that they "are proved here with it". An implementer who opens Nikulin's proof of Theorem 1.14.2 finds that for rank K ≥ 3 it is a reduction, through Nikulin's Theorem 1.9.4, to a theorem of Kneser on strong approximation in the orthogonal group (Nikulin's reference (13), Theorem 1.2′; Nikulin lines 1069–1077), and only the rank-2 cases K ≅ U, U(2) are done by hand. PS.8.4 and its *Needs:* line name no section for that input. Strong approximation for Spin in rank ≥ 3 and its Eichler applications are stated in OrthogonalTamagawaAndLatticeMass §0.3 (from AdelicAlgebraicGroups §4.2), on `main`. The smallest change would be a clause after "Theorem 1.14.2 (pp. 134–135)", for example "whose proof for rank K ≥ 3 rests on Kneser's strong-approximation theorem (OrthogonalTamagawaAndLatticeMass §0.3 for the approximation input)", with that section on the *Needs:* line; or a clause saying that the approximation step is proved in PS.8.4 too.

## C02 — The description's sentence on PS.8.4 understates the change at this head

The description says "PeriodsAndSpecialValues §PS.8.4 states the case of Nikulin's uniqueness theorem it uses, absent from IntegralLattices", and lists among the other changes only "reference-list entries for sources the new units cite". At this head PS.8.4 states and proves that case together with its two inputs (uniqueness of the complement in its genus and surjectivity of `O(K) → O(q_K)`, Nikulin's Proposition 1.14.1 and Theorem 1.14.2); the citations of an IntegralLattices milestone 5H, which that roadmap does not have, are replaced in PS.8.4, the Layer PS.8 dependencies, the scope list, two supplier contracts and the Hartmann correction; and the Nikulin reference is added for PS.8.4, an existing section, not for a new unit. Text that would be right: "PeriodsAndSpecialValues §PS.8.4 states and proves the case of Nikulin's uniqueness theorem it uses (Theorem 1.14.4, with its inputs Proposition 1.14.1 and Theorem 1.14.2), which IntegralLattices leaves to a Part II; its citations of a milestone 5H that IntegralLattices lacks are removed, and its references gain Nikulin."

## C03 — The description does not say that the open revision "Cohomology theories and cycle class maps" conflicts with this one in this README, or how the line is to be merged

The description lists that pull request (#6510) under "Also changed by" for PeriodsAndSpecialValues with the general rule that the second to merge is rebased on the first, and describes other conflicts line by line, but not this one. The two heads conflict on one line, the Layer PS.8 dependencies (line 1825): this head has "MotivesAndAlgebraicCycles MC.2 … IntegralLattices Layer 5 milestone 5G and Layer 6 milestone 6A", the other "MotivesAndAlgebraicCycles §§2.1–2.8 … IntegralLattices Layer 5 milestones 5G–5H and Layer 6 milestone 6A". Taking the other side whole would bring back the citation of 5H, which IntegralLattices does not have. One sentence would settle it: "the two heads conflict on the Layer PS.8 dependencies line of PeriodsAndSpecialValues; the second to merge keeps §§2.1–2.8 from that revision and 'milestone 5G' from this one."

## N01 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only. Carried; the line is unchanged.

## N02 — Untouched text: PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

Carried; for a separate pull request.

## N03 — The *Needs:* line of PS.8.4 (line 1407) does not name what the uniqueness statement is stated with

The discriminant group, its length and the overlattice gluing are the completed IntegralLattices Layers 3–5, which the supplier contract names and the *Needs:* line does not. Carried; the line is unchanged.

## Previous findings

The previous review (of `bdfdddf`) had no finding. Its small correction and format notes at this head:

- C01 — partly repaired: PS.8.4 now reads "The two inputs of that derivation are proved here with it: … K is the only lattice in its genus and O(K) → O(q_K) is surjective (Proposition 1.14.1, p. 134)"; Kneser's input is not named (C01 above).
- N01 — not repaired: the *Needs:* line of PS.9.24 still omits PS.9.9; N01 above.
- N02 — not repaired (untouched text): N02 above.
- N03 — not repaired: the *Needs:* line of PS.8.4 is unchanged; N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.8.4, added sentence: the two inputs are conditions 1) and 3) of Nikulin Proposition 1.14.1 | README "only lattice in its genus", "O(K) → O(q_K) surjective" against Nikulin lines 1037–1053 | 1) lattice with invariants (l₊−s₊, l₋−s₋, −q_S) unique; 3) O(K) → O(q_K) onto; invariants = genus by Nikulin's Corollary 1.9.4; strong form needs 1), 3) | agrees | none |
| Same: "Theorem 1.14.2 proves both for every indefinite even K with rank K ≥ l(A_K) + 2" | Nikulin's conditions a), b), lines 1056–1061 | a) rank ≥ l(A_(K,p)) + 2 for p ≠ 2: holds since l(A_K) ≥ l(A_(K,p)); b) premise rank = l(A_(K,2)) impossible when rank ≥ l(A_K) + 2 | sufficient special case | none |
| Same: "which such a K is" | general S, L of PS.8.4; K3 instance; rank-2 boundary | signature (l₊−s₊, l₋−s₋) with both > 0: indefinite; rank K = rank L − rank S ≥ l(A_S) + 2 = l(A_K) + 2 as q_K = −q_S. K3: (1, 18), rank 19, A = ℤ/4, l = 1, 19 ≥ 3. Rank 2: l = 0, K = U, O(q) trivial | holds | none |
| Same, the page locators | page markers 24, 25 of the extraction | running heads print 134 and 135; 1.14.1 on p. 134; 1.14.2 stated p. 134, proof ends p. 135; 1.14.4 on p. 135 | locators right | none |
| PS.8.4, period line (cited by the changed paragraph) | v = p·h − e + 2p²·f, G₀ = ⟨4⟩ ⊕ U | v² = 4p² + 2·(−1)·(2p²) = 0 | isotropic | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.8.4 | IntegralLattices Layer 5 milestone 5G | yes, "5G. Primitive embeddings into an even unimodular lattice" | yes: existence criterion (Nikulin Theorem 1.12.2) | unchanged words of the changed line |
| PS.8.4 | IntegralLattices Layer 6 milestone 6A | yes, "6A. Indefinite classification" | yes: even indefinite unimodular lattices determined by signature | unchanged words |
| PS.8.4 | K3Surfaces Layer 2 (K2) | yes, "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes: the integral cup lattice | unchanged words, neighbouring paragraph |
| PS.8.4 | K3SurfacesAndSymplecticBoundedness §3.1 | yes, "3.1 Integral geometric étale invariants" | yes | unchanged words, neighbouring paragraph |

- Source locators checked against the text: 3, in Nikulin (Proposition 1.14.1, Theorem 1.14.2, Theorem 1.14.4; printed pp. 134–135, Nikulin lines 1029–1099). The README flags no locator as unverified. The seeded sample (the fixed-fibre projective map; residue coordinates and the small prime) lies in untouched text, lines 1755 and 1768, and stands as in the earlier reviews.
- Cross-roadmap citations resolved: 4 (the table), on `main`; this pull request changes none of IntegralLattices, K3Surfaces, K3SurfacesAndSymplecticBoundedness. IntegralLattices has milestones 5A–5G, 5I, 5J and no 5H; its overview leaves Nikulin's uniqueness and surjectivity theorems to a Part II, which no folder on `main` provides. OrthogonalTamagawaAndLatticeMass §0.3 opened for C01.
- Record: 10 layers at the merge base, all at the head with their titles; no heading removed, one added (PS.9.24); no Lean declaration removed, added or restated.
- Automatic checks at this head: every check passed. The pull request changes 51 README files and 12 Lean files, all under `TauCetiRoadmap/`, as the description says.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is unchanged since `bdfdddf`, so no probe was rerun.
- Dependency check, in full: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`.
- Pull-request text against this head: the title names no count for this folder; the sentences on PS.9.24 (neutral Tannakian `MT(F)` with group `𝔾_m ⋉ U_F`, `Ext¹ ≅ K_(2n−1)(F) ⊗ ℚ` for n ≥ 1, `Ext²` = 0; Deligne–Goncharov at §1.1, (1.6.11)–(1.6.12), (2.1.2), already listed) and on the clause of the Layer PS.9 introduction agree with the head; the sentence on PS.8.4 is C02; the conflict with the open revision is C03. The count of 164 in the title was not recomputed: it is of the whole pull request.

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa, KatoEulerSystems (the list by results and headings is empty); nothing shared. The uniqueness of primitive embeddings is owned by PS.8.4 alone; MT(F) by PS.9.24 alone, as before. The open revision that divides large layers into sections conflicts with this pull request in other folders, not in this one; the revision that marks the core roadmaps merges cleanly; the revision "Cohomology theories and cycle class maps" conflicts on one line of this README (C03).

Source independence: changed passages only; 1 passage (the added sentence of PS.8.4) compared with 1 source (Nikulin §1, 14°, in Russian), none shared; largest shares Deligne and BF, about 28 and 25 locators by a pattern count; the diff adds, removes or reorders no layer, so contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Deligne–Goncharov (2005, §§1–2), whose Ext¹ = K_(2n−1)(F)⊗ℚ ZagierConjecturePolylogarithms §3.8 uses for the motivic correlators of Goncharov–Rudenko toward Zagier's conjecture; rests on DG §§1.6 and 2.1, read, and on the consumer's README.

## Not verifiable

- Kneser's theorem (Nikulin's reference (13), Theorem 1.2′), on which Nikulin's proof of Theorem 1.14.2 rests, was not read; C01 describes Nikulin's use of it only.
- BG, BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets was not audited again.
- The description beyond this folder (the counts of gaps, units and roadmaps) was not recomputed here.

## Source issues

- none

## For the human reviewers

- none
