# Repair report: FIX-DESIGN-BandsAndRealizationOfWideSystems~2

Files changed: `packages/BandsAndRealizationOfWideSystems/design/README.md`, `packages/BandsAndRealizationOfWideSystems/design/plan.json`, `packages/BandsAndRealizationOfWideSystems/sources.toml`. The review `REV-DESIGN-BandsAndRealizationOfWideSystems` has two findings (F01, F02), four small corrections (C01–C04) and two format notes (N01, N02). All are settled below; the small corrections and notes were applied and are listed in one section.

## F01 (P2) — applied differently

What changed: the GrowthBoundsAndRankEstimatesForDepthMatrices citations on the *Needs:* lines of 4.9 and 4.10, in the Layer 4 `### Dependencies`, and in the last paragraph of its supplier contract, `GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3` → `GrowthBoundsAndRankEstimatesForDepthMatrices (§§1.1 and 1.3)`. The Conventions, the Scope bullet and the plan's supplier note now describe this signed form.

Why not the plain signed form. The finding's repair, `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and 1.3`, gives four `UNRESOLVED: … no roadmap has that name` lines. The review's own test and the design report's probe both show this, and this brief calls such a line a defect of the README. No form can be checked against the supplier today, because it has no README anywhere: on the board it has only `filed.md` and a triage. The form written:
- carries the section sign, as the house style asks;
- is one of the start forms that the content repository's citation reader (`content/.github/scripts/gen_umbrella.py`) reads for a roadmap it knows, the `paren` form `Name (§§1.9, 2.49)`. So once that roadmap has a README, on main or in an open pull request, the ids are looked up there and a wrong id is refused;
- is not caught now by the unknown-name test. `UNKNOWN_CITATION` needs a sign directly after the name, and `Name (§§` does not have one. So the section check does not block the design, and the human reviewers keep the acceptance-order question the review leaves to them.

Point (4) of the finding is not borne out by the reader's code, though the new form removes even its appearance. The reader did not take `Name 1.1` as this roadmap's own 1.1:
- `clause_ids` stops reading own ids, for the rest of the clause, at a capitalised word followed by an id (`REFERENCE_AFTER`);
- `drop_ambiguous` drops only *implicit* list members that follow a singular or bare opener (`Name 1.4, 4.4`), never the first id after the name.

In the new form, `_prepared` unwraps the id-only parenthesis (`ID_PAREN`), and the name followed by `§` again stops the reading of own ids.

Points (2) and (3) cannot be settled in this package:
- The supplier is in no merge order, so the dependency check sees no edge to it. Whether this design waits for that roadmap's design is a merge-order and acceptance decision, which the review itself puts to the human reviewers.
- The ids 1.1 and 1.3 are the L.k reading of the supplier's triage: "Keep ids equal to the filed §n", with its Layer 1 holding §§1–6. This is the same reading this roadmap uses for its own numbering. The Conventions state it as a reading.

The mathematics of the citation is unchanged (the review confirms §1(a), §1(b)(i)–(v) and §3(a) of the filed supplier text cover (G1)–(G4)).

The section check could not be run after the edit in this checkout (see Checks). The behaviour above is read from the reader's code.

## F02 (P2) — applied

What changed: the planned GeneralAlgebraicKTheory §5.15 (README contract entry, plan gap) is now stated for a conflation class E (`TauCeti.ConflationClass`), with the filed form as its case E = all kernel–cokernel pairs. The API adds E ⊆ E′ and functors carrying E to E′. The Checks add ℤ →(·2) ℤ → ℤ/2 and the empty class. 2.15, the Summary and Scope name that case.

Evidence that the finding is right:
- GeneralAlgebraicKTheory works relative to a class of conflations throughout: §4.1 (the 3×3 lemma "for E-conflations"), §4.2 (whose Check separates a kernel–cokernel pair of short complexes from a conflation), §5.1 (an exact category as a Waldhausen category) and §5.2 (S-diagrams, *Needs:* `ExactStructure.ConflationCategory`).
- The pinned Tau Ceti has the carrier: `TauCeti.ConflationClass` (TauCeti/CategoryTheory/Exact/ExactStructure.lean, structure at line 75), an isomorphism-closed class of short complexes, each a kernel–cokernel pair. It has `TauCeti.ConflationClass.split` (Split.lean:107), and `TauCeti.ExactStructure` extends it.
- The class of all kernel–cokernel pairs is a conflation class by `TauCeti.IsKernelCokernelPair.of_iso` (KernelCokernelPair.lean:233). Tau Ceti has no public name for it (`ConflationClass.abelian` in Abelian.lean is private), so the entry names it by that lemma.
- The instance: in abelian groups, A(0, 1) = ℤ →(·2) A(0, 2) = ℤ → A(1, 2) = ℤ/2 over {0 < 1 < 2} is a kernel–cokernel pair with no splitting, because a retraction r of ·2 would need 2·r(1) = 1 in ℤ. So it is a diagram for all pairs and not for the split class. For an exact structure and P = [n], the unit is now the S_n-diagrams of §5.2 for (C, E) through §5.1.

The generality also forced one correction to the unit's old Check. "The pairs with repeated indices are kernel–cokernel pairs automatically" holds for E only when E contains 0 → X → X and X → X → 0. Exact structures, the split class and all pairs do. The empty class has no diagram over a nonempty P. The Check now says so.

Pattern repaired in the other places that named the unit's form: the Summary (line 14), 2.15 (the statement, formerly in 2.3(b) and 2.14), the Scope bullet, the contract's closing line ("uses it in 2.15 … for the class of all kernel–cokernel pairs") and the plan's supplier note.

## Small corrections and format notes (all applied)

- **C01.** The comparison of indexing and the recovery (formerly a bullet of 2.3(b)) and the Γ comparison (formerly inside 2.14) now form the new section **2.15** at the end of Layer 2. It alone needs GeneralAlgebraicKTheory Layer 5. 3.7(e), a design addition not in the filed §7, is now **3.16** at the end of Layer 3. 2.3 and 2.14 no longer need the supplier, and 3.7 no longer needs 2.14. 2.3(b) and 3.7 keep one pointer sentence each. Updated to match: the Layer 2 and Layer 3 `### Dependencies`, the Conventions table and *Statuses* sentences, and `plan.json` (new target 2.15; 3.7_e is now 3.16; the gap's `neededBy` is `2.15`).
- **C02.** Last Scope bullet: "are the subjects of BandsAndRealizationOfWideSystemsPartII to PartVII" → "are outside this roadmap; they are planned as BandsAndRealizationOfWideSystemsPartII to BandsAndRealizationOfWideSystemsPartVII". None of the six is on main, in an open pull request, in the merge order or among the board's packages.
- **C03.** "matrix sizes bounded exponentially in a parameter" → "bounded by the exponential of a polynomial in a parameter". Checked: OAI26SAC3 §40, p. 276, allows sizes exp(poly(u)) (OAI26SAC3 line 13482).
- **C04.** Both runs of Definition 40.1 (OAI26SAC3 lines 13502 and 13508) are reworded in the README's own words. The first is now "A wide system there (the manuscript's second name for it is wide bundle) has a single threshold A, a positive integer bounded polynomially in the parameter". The second is "(1) for k ≤ l ≤ m the bands over [l, m), [k, m) and [k, l) form a split short exact sequence, the first included in the second and the third its quotient, and a band over an empty interval vanishes".
- **N01.** The Summary now glosses "the family", and the first Conventions bullet defines the *collection* (the OpenAI Math Release: manuscripts and formal library) and the *family* (the roadmaps that restate it).
- **N02.** Checked in OAI26lib, P4/WideBasic.lean:
  - `raise`, `lower`, `exists_high_ge`, `raise_away` and `short_read` are in `namespace Data`, inside `Wide` (OAI26lib lines 213–244).
  - The structure `Wide` is declared after `end Wide`, so it is `BSD.P4.Wide` (line 165).
  - `band` is in that namespace (line 172).

  2.4's locator now reads `Data.raise`, `Data.lower`, `Data.exists_high_ge`, `Data.raise_away` and `Data.short_read`, and names the structure BSD.P4.Wide. The same repair was made in 3.13 ("Wide.band" → "band"), in the plan locators of 2.4_c, 2.4_e, 2.4_f and 3.13, and in the `sources.toml` locator.

## Checks

Dependency check (after the edits):

```
candidate: BandsAndRealizationOfWideSystems is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

No UPWARD or CYCLE line. As before, the depcheck cannot see GrowthBoundsAndRankEstimatesForDepthMatrices (F01).

Section check: it failed in this checkout, both before and after the edits, with the same output:

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'TauCetiRoadmap/AlgebraicTopology/Suggested.lean'
error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'T); nothing was checked, and this is not a finding against the roadmap
```

Following the brief, I wrote no check of my own and changed nothing for the failure. The worker should run it on a sound checkout. Expected from the reader's code:
- no UNRESOLVED for the paren form (F01);
- the new 2.15 *Needs:* cites GeneralAlgebraicKTheory in the same layer-and-description form that gave 0 findings in the review's run.

`roadmaps resolve` gave two leads, both expected and unchanged from the design:
- "GrowthBoundsAndRankEstimatesForDepthMatrices §1: no roadmap …" (Conventions; the supplier has no text);
- "GeneralAlgebraicKTheory §5.15: … has no 5.15" (the planned addition).

Lean names found nowhere: none. The new Tau Ceti names in the README are `TauCeti.ConflationClass`, `TauCeti.ConflationClass.isKernelCokernelPair`, `TauCeti.ConflationClass.split`, `TauCeti.ExactStructure` and `TauCeti.IsKernelCokernelPair.of_iso`. I checked each by hand at the pinned Tau Ceti (files and lines above).

The design stage has no `Suggested.lean`, so nothing was elaborated and there was no `#check` comparison to make.

Ownership: `roadmaps grep` over main and the open heads found no other statement of exact interval diagrams or of S-diagrams over a linearly ordered set, whether for a class of conflations or for kernel–cokernel pairs. The only hits are ImplicitAtlases §0.11 (Pardon's interval diagrams, a different object). The pinned Tau Ceti has no Waldhausen S-construction.

The library past the pin: none of the ten directories in the job's list (XPow, Hamming schemes, kinetic PDE, Bernstein operators, Young tableaux, statistics shapes, descent, finitely representable modules) concerns this roadmap's objects, so I did not open them.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15 definition for a class E | E = all pairs, E = split class, E = ∅, E an exact structure; P = ∅, {0 < 1}, {0 < 1 < 2} | P = ∅: the empty functor, a diagram for every E. P = {0 < 1}: the triples (0,0,1) and (0,1,1) ask for 0 → X → X and X → X → 0 in E, and (0,0,0) asks for 0 → 0 → 0. E = ∅: no diagram. | holds; the hypothesis on E belongs in the Check | Check added |
| §5.15, E = all pairs against split | ℤ →(·2) ℤ → ℤ/2 in Ab | a kernel–cokernel pair; a retraction r would need 2·r(1) = 1, impossible | diagram for all pairs, not for split | Check added |
| §5.15 API, E ⊆ E′ | split ⊆ all pairs | `of_splitting` gives the inclusion; the instance above shows it is strict | holds | API added |
| §5.15 API, monic and epic maps | E = split; i : ℚ → 0 (the five-clause Check of 2.3) | a conflation is a pair (`ConflationClass.isKernelCokernelPair`), so it gives `mono_f` and `epi_g`; ℚ → 0 is not monic, so it lies in no E | holds | none |
| §5.15 API, additive functors | F = − ⊗ ℤ/2 on Ab with E = E′ = all pairs; F = − ⊗ ℤ/2 with E = E′ = split | ℤ →(·2) ℤ → ℤ/2 becomes ℤ/2 →(0) ℤ/2 →(id) ℤ/2, not a pair (first map not monic); split sequences stay split | the hypothesis "carries E into E′" is needed | stated |
| §5.15 comparison, P = [n], E exact | n = 2, (Ab, split) | the S₂ entries A₀₁ ↣ A₀₂ ↠ A₁₂ are split conflations, and the chosen pushout of A₀₂ ← A₀₁ → 0 is the cokernel; ℤ →(·2) ℤ → ℤ/2 is not in S₂ | holds | none |
| §5.15 Check in vector spaces | dims for A(0,1) = k, A(0,2) = k² | 2 = 1 + 1; A(1,2) is a cokernel of the mono, unique up to isomorphism | holds for all pairs (= split in Vect) | scoped to all pairs |
| 2.15(a) indexing | the filtration band at 0 ≤ 1 ≤ 2; the wrong indexing B[i, j) | dims 1, 2, 1 (⌈0⌉ − ⌈−1⌉ = 1, ⌈0⌉ − ⌈−2⌉ = 2, ⌈−1⌉ − ⌈−2⌉ = 1); pair at −2 ≤ −1 ≤ 0; B[i, j) needs B[0,1) → B[0,2), which no transition gives | holds; wrong variant excluded | Check added |
| 2.15(a) degenerate triples | i = j, j = k, i = j = k | A(i,i) = B[−i,−i) = 0; 0 → A(i,k) → A(i,k) is the pair at −k ≤ −i ≤ −i | pairs, as 2.3(b) gives | none |
| 2.15(a) recovery | C with a zero object (B[k,k) is one) | on k ≤ l the identity; on l < k the unique isomorphism between zero objects | natural isomorphism | none (moved) |
| 2.15(b) over Γ | Γ = ℤ; Γ = ℤ² with the product order (excluded) | ℤ: the same indexing with integral depths; ℤ² is not linear, so P = ℤ² is no linearly ordered set, and 2.14's Check shows 2.3(c) fails there | holds for linear Γ | none |
| 3.16 frames over Γ | Γ = ℤ, the integral projective-line system; (d) at k = 1, l = 0 | the source B[1, 0) is zero, so its retraction is 0; the splittings are the complementary partial identities | holds | route names 2.4(d) through `of_splitting` |
| Comparison rule (1), reworded | k ≤ l ≤ m against OAI26SAC3 line 13508 | suffix [l, m) is the subobject and prefix [k, l) the quotient, in both texts | same content | C04 |
| Comparison size bound | OAI26SAC3 line 13482 | sizes exp(poly(u)), the moderate size of this roadmap | corrected | C03 |

## Beyond the filed text

- 2.15: the filed comparison of §3(b), moved, plus its Γ form 2.15(b) and the indexing Check with the wrong variant.
- 3.16: the design's frames over Γ, formerly 3.7(e).
- The planned GeneralAlgebraicKTheory §5.15 is stated for a class of conflations, with the filed form as its case. New API: inclusion of classes, functors between classes. New Checks: ℤ/2, the empty class, the hypothesis on E for P = {0 < 1}.

## Anything the maintainer should know

- New section ids: 2.15 and 3.16. 3.7(e) no longer exists; it was the design's own and no filed text cites it. The family's citations of filed §3(b) for the comparison find 2.3(b)'s pointer to 2.15(a). The numbering table in the Conventions records both.
- `plan.json` now has 50 targets: 2.15 is added, and 3.7_e is renamed 3.16. The gap `exact-interval-diagrams-linear-order` is unchanged in slug, supplier and placement (GeneralAlgebraicKTheory Layer 5, after 5.14; main has no 5.15 and does not mention one). Its `neededBy` is now 2.15 only. The package writes the unit in the general form.
- GrowthBoundsAndRankEstimatesForDepthMatrices has only a triage on the board. This roadmap must come after it in the merge order once its design is accepted, and the ids §1.1 and §1.3 should be re-read against that design. Both are for the intake or the human reviewers.
- The section check failed in this worker's content checkout (a git object error) and should be run on a sound checkout.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Growth notation (opening paragraphs) | Conventions, *Growth notation* | reworded: the citation form on needs and dependency lines is GrowthBoundsAndRankEstimatesForDepthMatrices (§§1.1 and 1.3) (F01); the filed §1(a), §1(b), §3(a) are still named |
| What the statuses mean | Conventions, *Statuses* | reworded: the deductions of the comparison and the recovery now point to 2.15(a) (C01) |
| Scope (the seven parts) | Scope and ownership, last bullet | reworded: "outside this roadmap; planned as PartII–PartVII" (C02) |
| §3(b), comparison of indexing and recovery | 2.15(a) | moved (C01); 2.3(b) keeps the definition, the five-clause deduction and a pointer |
| §3, the ADDITION to GeneralAlgebraicKTheory | GeneralAlgebraicKTheory §5.15 (planned: contract entry and `gaps` entry) | same, as the case E = all kernel–cokernel pairs of the general unit; the general form for a class of conflations is added beside it (F02) |
| §4 | 2.4 | same; locator names only (N02) |
| §9, §10 (Needs: (G1)–(G4)) | 4.9, 4.10 | reworded: the citation form (F01) |
| §12 Comparison with the manuscript | Comparison with the manuscript | reworded (C03: the exp(poly) bound the manuscript states where the filing says "bounded"; C04: the README's own words for Definition 40.1) |
| §13 | 3.13 | same; locator name "Wide.band" → "band" (N02) |
