# FIX-RT-LatticeSystemsWithRealScalingAndPlaces~1

Repair of red-team round 1 (passes a and b) on `packages/LatticeSystemsWithRealScalingAndPlaces`. Pass a raised two findings (F01, F02), five small corrections and one format note. Pass b raised no finding, five small corrections and four format notes. Every item is settled below. Overlapping items are settled once and name both ids.

Files changed: `README.md`, `Suggested.lean`, `sources.toml`. Unchanged: `metadata.toml`, `design/plan.json` (`gaps` stays `[]`) and `additions.json` (`{"additions": []}`).

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/F01 (P2) — applied

The finding holds. Take the review's witness, 2.4 Checks "Non-L² elements": 𝔏 = [0, 1] with density abs(a)^(−3) on abs(a) ≥ 1. For r ≥ 1 it gives rel(y, shift_r const_0) = ∫_(a>r) 1/(2a²) da = 1/(2r). Then ∫_1^∞ (1/(2r))² dr = 1/4 < ∞, but ∫_1^∞ 1/(2r) dr = ∞. So y is square-integrable in the Summary's sense, but it is not an L² point by 1.2.

Old → new (Summary, first paragraph): "whose relative ranks to the shifted base are square-integrable in the shift parameter" → "and with rel(F, shift_r o) and rel(o, shift_r F) integrable in r > 0".

Pattern: no other place uses this wording.
- 1.2, 3.4, `IsSquareIntegrablePoint` and `IsSquareIntegrableLattice` already say "integrable".
- "square-integrable filtration" (Summary bullets, 3.4 Checks) names ContinuousRankLatticesAndFiltrations 3.1 correctly. Its conditions (5), (6), a·val(x_a) integrable, are the second-moment conditions.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/F02 (P2) — applied

The finding holds. For E = 0, W = 0 and every Sub(ι) = {0}, so (L6) gives 0 = rel(shift_1 o, o) = 1, which is false (3.1, Checks). The relative size of 6.1 also divides by len E = 0. Layer 6 and the Lean statement (`[Nontrivial E]`) carry the hypothesis; the Summary bullet dropped it.

Old → new (Summary, fourth bullet): "*The real filtrations of a module of finite length*" → "*… of finite positive length*".

Pattern: the same phrase stands alone in six more places, and each now says "finite positive length":
- the Check "A lattice system" of 3.1;
- the Check "The finite-length system" of 4.1;
- the Examples of Layers 3 and 4;
- the "Formal statements" bullet of the Conventions;
- the module docstring of `Suggested.lean`.

The layer and section titles of Layer 6 keep "finite length", since the layer's standing hypothesis follows directly.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/C01, RT-LatticeSystemsWithRealScalingAndPlaces~1b/C03 (small correction) — applied

Verified. LSD/LatticeSystem.lean defines the structure only. Chain and tails are the two fields of a predicate on a lattice system in TFR/ShiftPreorder.lean (AAC26 lines 45–48 of that file). Its tails reads rel(A, shift_φ o^ι) + rel(shift_(−φ) o^ι, A) → 0, as in 3.1.

Old → new (3.1 source line): "(AAC26, LSD/LatticeSystem.lean.)" → "(AAC26, LSD/LatticeSystem.lean for the axioms; TFR/ShiftPreorder.lean for chain and tails, as conditions on a lattice system.)".

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/C02, RT-LatticeSystemsWithRealScalingAndPlaces~1b/C02 (small correction) — applied

The two parentheticals ("The consumers' §9(a) names these closed subspaces X and Y" in 7.1, "The consumers' §7(d) calls the self-map γ" in 12.4) are deleted.

The sentence above the table now says what the left column is: "the numbering §§1–12 of the original statement of this roadmap's results … it numbers no section of any roadmap". It adds that the planned roadmaps' descriptions use this numbering and that a citing roadmap cites the right column. The RealisationOfMatrixRankFunctionalsPartII bullet now reads "Its description refers to this roadmap by the numbering in the left column".

The table is kept unchanged. It still translates the citations in the planned roadmaps' filed descriptions.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/C03, RT-LatticeSystemsWithRealScalingAndPlaces~1b/N02 (small correction) — applied

Verified. SS/MeasuredSystems/MatrixActionAndDirectSum.lean, AAC26 lines 23–24 of that file, is our `coordSum` binder line and body, token for token. The note was also not exact about field names: `strict` and `val_bot` occur as fields in the source.

`sources.toml` `version_note`, old → new:
- "the other 40 files the filed target names … No identifier or line of it is reused … the plan's locators …" →
- "the other 42 files of the README locators … No declaration name of it is reused; plain-word field names (strict, val_bot, Mathlib's carrier) coincide …; the only lines reused are the two of its direct sum, forced by defining A ⊕ B through LinearMap.funLeft".

The note is 936 characters, within the manifest's limit. The README locators name 43 files, and all 43 are in the sources cache at commit 91ea0fd.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/C04, RT-LatticeSystemsWithRealScalingAndPlaces~1b/C05 (small correction) — applied

Both passes offer the same two options: state 10.1 and 13.5 in Lean, or say that they are not headlines. I took the second option and kept the four headlines of the Summary.
- 10.1 serves the planned consumers.
- 13.5 serves the later roadmaps of the family (Downstream consumers).
- Nothing in this roadmap uses either of them.
- 13.5's route has an outlined step that carries the difficulty (the local identity).

Old → new:
- Summary layer guide: one sentence added, "Layers 8–10 (actions, the reduction to mass 1, the closed system around a lattice system) and the local heights of Layer 13 serve later roadmaps and carry no headline."
- Conventions, "Formal statements": the targets not restated "include the closed system around a lattice system (10.1) and the computation of the pairing by local heights (13.5), which serve later roadmaps and are not headlines".
- Module docstring of `Suggested.lean`: the same sentence.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/C05 (small correction) — applied

Verified. The layer's standing hypothesis makes S pure. 5.3(c) makes 0 pure in κ coordinates. 5.3(d), with g = t and B = 0, then gives S ∩ t⁻¹(0) = S ∩ ker t pure.

Old → new (13.3(b)): "with S and S ∩ ker t pure, S′ pure in κ coordinates, tS ⊆ S′ …" → "and S′ pure in κ coordinates, with tS ⊆ S′ … Then S ∩ ker t is pure (5.3(c), (d), with the pure subspace 0 in κ coordinates), and …". 13.3 already needs 5.3.

## RT-LatticeSystemsWithRealScalingAndPlaces~1a/N01, RT-LatticeSystemsWithRealScalingAndPlaces~1b/N03 (format note) — applied

Each use was confirmed in its route:
- 4.4 uses (L5) and (L7);
- 7.1 uses (C1);
- 8.1 uses the closure laws of C(ι) (C1);
- 11.3 uses that r is increasing (11.1);
- 11.4 uses r(⊤) = o (11.1);
- 13.5 translates by 11.3(b) and uses purity (5.3).

Needs lines, old → new:
- 4.4: "3.2, 4.1, 4.3" → "3.1, 3.2, 4.1, 4.3".
- 7.1: "4.2, 4.4; …" → "4.1, 4.2, 4.4; …".
- 8.1: "4.2, 4.3, 4.4, 5.4" → "4.1–4.4, 5.4".
- 11.3: "4.4, 11.2" → "4.4, 11.1, 11.2".
- 11.4: "…, 11.2, 11.3; …" → "…, 11.1–11.3; …".
- 13.5: "1.2, 11.2, …" → "1.2, 5.3, 11.2, 11.3, …".

The Dependencies paragraphs of Layers 4, 7, 8, 11 and 13 were changed to match.

In 6.2's route, the forward aside ", and (a) also follows from 13.4(a)" is deleted.

## RT-LatticeSystemsWithRealScalingAndPlaces~1b/C01, RT-LatticeSystemsWithRealScalingAndPlaces~1b/N01 (small correction) — applied

Verified at the open head of ContinuousRankLatticesAndFiltrationsPartII:
- its Summary states that 𝔉(L) is a Hadamard space;
- its 3.1 states the squared Busemann limits: (a) and (b) in a pseudometric space, (c) in a CAT(0) space.

This roadmap is the earlier one, so it owns both statements.

Old → new (Boundaries with neighbours): "Two of its statements are also made here: … That roadmap is not earlier in the merge order, so nothing here depends on it" → "Two statements it also makes are owned here, and this roadmap is the one to cite for them: … (its 3.1 has the convergence, the Lipschitz bound and the scaling for rays in any pseudometric space as well). Nothing here depends on that roadmap".

The README no longer mentions the merge order.

## RT-LatticeSystemsWithRealScalingAndPlaces~1b/C04 (small correction) — applied

Verified. In GBE/RelEqPadicValInt.lean every statement is about `(A.pl ℓ).T`, the closed system at a prime ℓ of an arithmetic Gaussian geometry (AAC26 lines 17–35 and 69–70 of that file). The proof uses the induction principle of GBE/HdiagDiagonal.lean (lines 23–28 there), which runs over diagonal updates, transvections and products.

Old → new:
- 7.1 source line: "(AAC26, GBE/RelEqPadicValInt.lean. The consumers' §9(a) …)" → "(AAC26, GBE/RelEqPadicValInt.lean, which has the statement for the closed system at a prime ℓ of an arithmetic Gaussian geometry. The statement for every closed system with the v-scalar condition, and its route, are this roadmap's.)".
- 7.2 source line: likewise, "by an induction over products of elementary matrices"; the route through Smith normal form is this roadmap's.

## RT-LatticeSystemsWithRealScalingAndPlaces~1b/N04 (format note) — applied

In `Suggested.lean`, three declarations moved whole to their layer's section comment. No line of them changed.
- `IsShiftLattice.exists_metricSpace` (1.4(b)) moved to Layer 1.
- `IsSquareIntegrableLattice` and `latticeDist` (3.4) moved to Layer 3.
- `IsScalarCondition` (4.2) moved to Layer 4.

`isRealisation_unitStep_and_unitBracket` stays at the end of Layer 12. It states 12.5 together with 6.2(b), and it needs `IsRealisation` (11.1), so it cannot stand in Layer 6. The same holds for `lengthRatio`, `unitStep` and `unitBracket`.

## Checks run

- **Elaboration.** `lake env lean packages/LatticeSystemsWithRealScalingAndPlaces/Suggested.lean`, run from the content checkout: exit 0, 0 errors, 15 warnings "declaration uses `sorry`" (one per theorem). Nothing needed building: the TauCeti object files were present.
- **`#check @` on every declaration.** A scratch copy with `#check @name` for all 54 declarations elaborated with 0 errors. I compared each elaborated type with the elaborated signatures of the file before this round. All 54 are identical, so the reordering lost no binder. No statement changed in this round, so the README statements still match the elaborated types.
- **Dependency check**, as prescribed:

      depcheck: 42 roadmaps, 150 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml):

      gate LatticeSystemsWithRealScalingAndPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  `git=1` only because the scratch copy is not a git repository.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.
- **Supplier additions:** none are needed or made. There is no gap.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.1 (needs line changed) | ContinuousRankLatticesAndFiltrations 10.1 | yes (open head) | yes | rel(tA, tB) ≤ rel(A, B), among its consequences |
| 7.2 (source line changed) | ClassicalArithmeticCompletion 3.3, 3.40 | yes (main) | yes | Smith decomposition, a comparison only, no edge |
| 11.4 (needs line changed) | ContinuousRankLatticesAndFiltrations 3.2, 4.3, 5.1, 6.4 | yes (open head) | yes | 6.4(a) density of finite-step filtrations |
| Boundaries with neighbours | ContinuousRankLatticesAndFiltrationsPartII 3.1, Summary | yes (open head) | yes | squared Busemann limits; 𝔉(L) Hadamard; not a supplier |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, L² points | ℝⁿ; flow in one direction; density abs(a)^(−3) | Σ max(F_i − r, 0) integrable; max(a − r, 0) + max(b, 0) and max(−a − r, 0) + max(−b, 0) both integrable iff b = 0; 1/(2r) not integrable, so not L² | agrees with 1.2 and 2.4 Checks | F01 |
| Summary, finite positive length | E = 0; E = K; E = ℤ/4 | (L6) 0 = 1 for E = 0; len K = 1 gives 6.1; len ℤ/4 = 2 | true with "positive" | F02 |
| 13.3(b), purity of S ∩ ker t | S = o², t the first projection; t = 0; E = F₂ with t = 2 | 0 ⊕ o pure; ker 0 everything, S ∩ ker t = S; o ∩ ker 2 = o pure | follows from 5.3(c), (d) | C05 |
| 13.3(b) inequality, its Check | S = o², t projection | 2·ind n ≤ ind n + ind n + 0 | unchanged, holds | none |
| Boundaries, ownership | CRL2 3.1 (a)–(c) against 12.1 (a)–(c) | 12.1: CAT(0) metric, any c ≥ 0; CRL2: (a), (b) pseudometric, (c) CAT(0) | 12.1 owns the CAT(0) form; generality stated | C01 |

The other changes add needs entries, locators and words of scope. None of them changes a statement.

## For the maintainer

- **No Lean name changed.** No README section id changed. Other roadmaps cite nothing whose content changed.
- **Ownership against ContinuousRankLatticesAndFiltrationsPartII.** That roadmap (open, later) still states the Hadamard property of L² filtrations and squared Busemann limits. Under the new boundary sentence, those parts of it would cite 2.2 with 2.4 and 12.1 here, keeping its pseudometric generalisation of 12.1(a), (b) as its own. That is a change to that roadmap, not to this package.
- **Pass b's three questions** are not findings; here is what the source shows:
  1. 10.1 over any ring. TFR/ShiftPreorder.lean states chain, tails and the comparison of lattice systems for a lattice system over any commutative ring. Only the existence theorem TFR/SubEqApp.lean is stated over ℤ.
  2. The comparison. The source's comparison structure (TFR/ShiftPreorder.lean lines 50–60) asks for the same operations as 10.1: rel, o^ι, shifts, images under matrices with a right inverse, A ∩ t⁻¹B and ⊕. Sums follow, because e is an order isomorphism of the lattices.
  3. Closed systems with v ≠ 0 are the places at primes of arithmetic Gaussian geometries. The introduction of Layer 7 assigns them to later roadmaps of the family, and Layer 7 is conditional, as it says.
- **Ownership against open pull requests** was checked for the one boundary changed (ContinuousRankLatticesAndFiltrationsPartII, at its checkout head). No other ownership changed.
