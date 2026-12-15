# Review of FactorRigidity (pull request #6303 at 6be1d50)

**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `98088af`, with the pull request's title and description read against this head. It is accepted with no finding: the two remarks of the previous review that concerned the change are repaired (the five layer Dependencies blocks now name ClassicalErgodicTheory §0.9, and 6.2 now says on which σ-algebra its relations are Borel), and the repairs are correct. Six small corrections and one format note remain, none blocking: one new, on the description, which does not mention the rewording of 6.2 or the five Dependencies blocks, and five corrections and the format note on untouched text, carried from the previous review. Nothing is left for a human to decide.

## C01 — The description does not state the rewording of 6.2 or the five Dependencies blocks

The description's sentence on this roadmap reads: "its Convention now refers to ClassicalErgodicTheory §0.9, the six sections whose statements use the term need it, and a Scope item and a contract row are added." Its notes on changes to existing text end with "Everything else is new text." At this head two further changes to existing text of this roadmap are made. The opening sentence of 6.2 (lines 578–580) no longer says "countable p.m.p. Borel equivalence relations on standard probability spaces"; it says the relations are "Borel on a standard Borel model of the space (ClassicalErgodicTheory §0.9) after discarding a null set", which changes the class of relations the section's statements quantify over (the two classes agree modulo null sets). And the Dependencies blocks of Layers 3, 6, 7, 8 and 9 (lines 395, 616, 702, 836 and 905) now name ClassicalErgodicTheory §0.9.

A sentence that would be right: "its Convention now refers to ClassicalErgodicTheory §0.9; the six sections whose statements use the term need it, and the Dependencies of their five layers name it; §6.2 takes its relations Borel on a standard Borel model of the space after discarding a null set, since §0.9 admits completed spaces; a Scope item and a contract row are added."

## C02 — Untouched text: Subfactors has no sections §S1 and §S2

A reader who looks up these labels finds nothing. The README cites Subfactors as §S1 and §S2 in 1.1 (line 91), 2.1 (line 182), the Dependencies of Layers 1, 2 and 5 (lines 173, 253 and 553), the scope (line 996) and the contract row (line 1022). Subfactors on main numbers its sections 1.1–6.4: correspondences, bounded vectors and Connes fusion are its Layer 1 (§§1.1–1.2), and the basic construction and Pimsner–Popa bases are its Layer 2 (§§2.1–2.2). The repair is to write Layer 1 (§§1.1–1.2) for §S1 and Layer 2 (§§2.1–2.2) for §S2; the *Needs:* line of 1.1 (line 103) already writes "Subfactors Layer 1".

## C03 — Untouched text: six locators point to a statement other than the one the text uses, or are missing

- **2.2, the bullet on `L(Λ) ⊆ L(Γ)`.** It has no locator. Co-amenability and its invariant-mean form are in Anantharaman–Popa §13.4.3, p. 233, with Exercise 13.12, and Theorem 13.4.4 turns them into relative amenability.
- **3.4, the definition of spectral gap.** The README defines it on the orthogonal complement of the invariant vectors and cites Definition 15.1.1, which is stated on the whole space (pp. 257–258). The complement form is Remark 15.1.2, p. 258. The second Check of 3.4 holds for the README's form and fails for Definition 15.1.1.
- **3.4, the fullness equivalences (line 365).** The README cites Theorem 15.3.2 for four equivalent conditions. Theorem 15.3.2 states only full ⇔ spectral gap. The equivalences with property Γ and with central sequences are Theorems 15.2.4 and 15.2.3.
- **7.1, the hyperfinite cost formula (line 634).** The README cites Gaboriau, Proposition II.6 and Lemma II.8. These are the induction formula and the decomposition lemma that the formula's proof uses. The formula itself is Proposition III.3, p. 58.
- **7.1, the compression formula (line 641).** The README cites Anantharaman–Popa Theorem 18.2.3, whose proof gives only one inequality, for `t > 1`. Gaboriau, Proposition II.6 (2), p. 54, states the full formula.
- **8.1 (line 712).** The README cites "ICM 2006, §5" for s-malleable deformations. Section 5 of the survey is on techniques for intertwining subalgebras; malleable and s-malleable deformations are in §6 (6.2–6.4).

## C04 — Untouched text: the s-malleable deformation of 8.1 is weaker than the definition it cites, and the text does not say so

In 8.1 (lines 708–712), an s-malleable deformation needs only a one-parameter automorphism group, a trace-preserving involution `β` fixing `M`, and the law `βα_tβ = α_(−t)`. Popa, Strong rigidity I, §1.4 also requires, in (1.4.3), that `M` and `α₁(M)` generate `M̃` and that `τ̃(y₁α₁(x)y₂) = τ̃(x)τ̃(y₁y₂)` for `x, y₁, y₂ ∈ M`.

The first Check of 8.1 holds for the README's form but not for the source's. For the trivial deformation on `L(ℤ)` with `x = u`, `y₁ = u*`, `y₂ = 1`, the left side of the second condition is `1` and the right side is `0`. Popa's ICM survey (§6.2) admits such lax forms, so the variant is legitimate. A clause saying how it differs would repair this, for instance "without the two conditions of (1.4.3) of Popa, Strong rigidity I".

## C05 — Untouched text: `hasHaagerupProperty_freeGroup` does not need `[Countable ι]`

The theorem (`Suggested.lean` line 114; README 4.1, line 413) holds for every index type. Take a finite `F ⊆ FreeGroup ι`, `ε > 0`, and let `S` be the finite set of letters occurring in `F`. Extend `exp(−t|·|_S)` from `FreeGroup S` by zero. This function is positive definite (4.1's own bullet on zero extension) and equals `1` at the identity; the set where it is at least `δ` lies in a finite ball of `FreeGroup S`, and on `F` it is within `ε` of `1` for small `t`. The countable statement follows Anantharaman–Popa's `F_n`, `n ≤ ∞`, and is not wrong. Dropping the hypothesis, and the word "countable" in 4.1, would state the general theorem.

## C06 — Untouched text: the Downstream consumers paragraph says no roadmap uses this roadmap as a supplier, but three roadmaps on main do

Line 974 says that "No roadmap on main or among the open roadmap proposals takes a declaration of this roadmap as a supplier." This is out of date. On main:

- ExpanderGraphs needs FactorRigidity 3.1 and 3.2 (its README, lines 624 and 652).
- SecondOrderRandomFields uses §4.1.
- AmenableTracesOnCStarAlgebras lists §2.2 among its suppliers.

Naming these three roadmaps and the sections they use would make the paragraph true.

## N01 — Untouched text: 1.1 and 10.2 have no Checks

A Check would pin the normalisation of 1.1's coefficient map. For example, on `L²(M)` with `ξ = 1̂` the map `R_ξ` is the identity, so `φ_ξ = id_M`.

## Previous findings

The previous review (of `98088af`, accepted) had no finding; its seven small corrections and one format note are accounted for here.

- C01 — repaired: lines 395, 616, 702, 836 and 905 each end "; ClassicalErgodicTheory §0.9."
- C02 — repaired: line 579, "countable p.m.p. equivalence relations on standard probability spaces, Borel on a standard Borel model of the space (ClassicalErgodicTheory §0.9) after discarding a null set".
- C03 — not repaired, untouched: line 91, "Consume Subfactors §S1's normal correspondences". Here C02.
- C04 — not repaired, untouched: line 712, "Popa, ICM 2006, §5"; line 365, "(Theorem 15.3.2)". Here C03.
- C05 — not repaired, untouched: 8.1, lines 708–712. Here C04.
- C06 — not repaired, untouched: `Suggested.lean` line 114, `[Countable ι]`. Here C05.
- C07 — not repaired, untouched: line 974, "No roadmap on main or among the open roadmap proposals takes a declaration of this roadmap as a supplier." Here C06.
- N01 — not repaired, untouched: 1.1 and 10.2 have no Checks list. Here N01.

## Verified sound

**Supplier citations of the changed passages:**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ClassicalErgodicTheory §0.9 | head of this pull request: `### 0.9 Standard probability spaces`; the roadmap is on main | yes: the standard Borel space `Y` with `Mod0MeasureIso` of the completions, called the standard Borel model in its items 3 and 4; item 2 gives invariance under restriction to a full-measure set | the "after discarding a null set" clause rests on item 2 |
| 6.2 | VonNeumannAlgebras §V11, Layers 4, 8, 11 | main (the folder is identical on main and at this head): Lusin–Novikov at line 1356; measured relations on standard probability spaces at line 3951 | yes: Lusin–Novikov for Borel relations with countable sections, now applied on the standard Borel model | the mismatch the previous review raised is gone |
| Dependencies of Layers 3, 6, 7, 8, 9 | ClassicalErgodicTheory §0.9 | as above | yes: each layer has a section whose *Needs:* line cites §0.9 (3.4; 6.2; 7.1; 8.3 and 8.4; 9.1) | every section of these layers has its own *Needs:* line, so no section gains a need through the blocks |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 6.2: relations Borel on a standard Borel model after discarding a null set | `X = [0,1]` with completed Lebesgue σ-algebra; `C` the Cantor set, `φ` a fixed-point-free Borel involution of `C`, `N ⊆ C` non-Borel and `φ`-invariant; `R = Δ ∪ {(x, φx) : x ∈ N}` | on `[0,1]²`: `R` not Borel (its pullback under `x ↦ (x, φx)` is `N`), classes of size ≤ 2, measurable for the completion; off the null set `C`: `R = Δ`, Borel | old wording excluded `R`, new wording admits it; same relation modulo null sets |
| 6.2 generation by countably many partial isomorphisms, under the new wording | irrational rotation relation on completed `[0,1]` | model `Y = [0,1]` Borel, identity map, `Z = ∅`; `R` Borel with countable sections, so Lusin–Novikov applies and gives the powers of the rotation | holds; V4's hypothesis met |
| 6.2 against §0.9's first Check | completed Lebesgue interval | §0.9: standard, σ-algebra of `2^𝔠` sets, not mod-0 isomorphic to a standard Borel space with its own σ-algebra; 6.2 now passes to the model, of `𝔠` Borel sets | consistent |
| Dependencies of Layer 8 | sections 8.1–8.4 | *Needs:* lines name VonNeumannAlgebras Layers 2, 8 and ClassicalErgodicTheory §0.9 (8.3, 8.4); block: "§§V2, V8; ClassicalErgodicTheory §0.9" | equal sets |
| Dependencies of Layers 3, 6, 7, 9 | 3.4, 6.2, 7.1, 9.1 | each block now holds the §0.9 its section's *Needs:* line names | agree |
| Description: 17 existing sections that gain a need | the list in the description | `4 + 1 + 6 + 2 + 1 + 2 + 1 = 17`; the six of FactorRigidity are 3.4, 6.2, 7.1, 8.3, 8.4, 9.1, as the head's *Needs:* lines show | agrees |
| Title: 61 sections in eight roadmaps | the description's table | `6 + 10 + 14 + 10 + 2 + 7 + 1 + 11 = 61` over eight rows | agrees with the table |

The rows for untouched statements stand as in the previous review, of `98088af`.

- Source locators: none lies in the changed passages (the 13 changed lines carry no source citation); the seeded sample falls in untouched text and stands as in the previous review.
- Library at the pins: nothing new; `TauCeti.Mod0MeasureIso` and `MeasureTheory.Measure.exists_mpModNull_equiv_unitInterval`, which §0.9 names, were opened by the previous review.
- Cross-roadmap citations resolved: the three rows above. ClassicalErgodicTheory at this head never names FactorRigidity, so there is no cycle.
- Dependency check: `depcheck: 31 roadmaps, 124 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's checks on this head all pass; the one note, the bare `import Mathlib`, is not a remark. Outside the folder the pull request changes only folders that are its own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorRigidity/Suggested.lean` gives three `declaration uses 'sorry'` warnings (lines 83, 91, 114) and nothing else. The file is unchanged since the merge base: no declaration removed, added or restated.
- Pull request text: the title and the part of the description quoted to the review were read against this head; the description is longer than the quote, and what follows the cut (inside "How it was checked") was not read. One small correction (C01).
- Overlap check: read Subfactors, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; correspondences and the factor basic construction are owned by Subfactors (cited here); measured relations, crossed products and the finite-atomic Bernoulli shift by VonNeumannAlgebras (cited here); relative amenability by FactorRigidity (cited by AmenableTracesOnCStarAlgebras); standard probability spaces by ClassicalErgodicTheory §0.9 (cited here). The one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. 2 changed passages (the opening sentence of 6.2 and the five Dependencies lines) compared with 2 sources (Anantharaman–Popa §12.2, ClassicalErgodicTheory's source for §0.9 as that section cites it), none shared; largest share Anantharaman–Popa, 34 of 47 citation sites; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7 and 9 are Popa's trivial fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, Invent. Math. 2006), built on Gaboriau's cost theory (Invent. Math. 2000); Layer 10 is the deformation proof of solidity in Anantharaman–Popa, Chapter 19. Rests on the README's references and the texts read.

## Not verifiable

- The end of the pull request's description, past the point where the copy given to the review is cut: not read.

## Source issues

- **Gap** in anantharaman-popa-ii1 at Theorem 18.2.3, pp. 296–297: the proof establishes only `C(R^t) − 1 ≤ (C(R) − 1)/t`, for `t > 1`, and stops there; it should prove both inequalities for all `t > 0`, or cite Gaboriau's Proposition II.6 for them; affects the proof.
- **Misprint** in anantharaman-popa-ii1 at Theorem 18.2.3, p. 296: the theorem is stated for any countable p.m.p. relation, while `R^t` is defined in §18.2.1 only for ergodic relations, and the formula fails for the trivial relation on `[0,1]`; it should assume an ergodic relation on an atomless space; affects a stated result.

## For the human reviewers

- none
