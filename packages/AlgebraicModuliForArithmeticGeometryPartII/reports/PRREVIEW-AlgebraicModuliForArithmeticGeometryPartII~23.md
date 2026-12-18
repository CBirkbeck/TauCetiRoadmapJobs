# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #6706 at e8bfcaf)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f51d636`, whose review accepted it, so this round read the pull request's title and description against the head. They now describe this folder's change correctly, and the correction the previous review asked of the description is made; no finding. One small correction and one format note are carried from the previous review, both in text the pull request does not touch and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCeti.biadditiveToIntBilinear`, consumed under From Tau Ceti, is not at the pin

The last paragraph under `### From Tau Ceti` (line 1168) consumes `TauCeti.biadditiveToIntBilinear` from `TauCeti/LinearAlgebra/SesquilinearForm/NumericalQuotient/Basic.lean`. A reader who searches the pinned Tau Ceti for it finds nothing; the other names of that list are there. The pin has `AddMonoidHom.toIntLinearMap₂` in `TauCeti/LinearAlgebra/BilinearMap/IntLinear.lean` for the same purpose, and naming it instead would fix the sentence. The pull request does not touch this paragraph, so this can go in a separate one.

## N01 — Untouched text: line numbers of text extractions as locators

Many locators in sections the change does not touch (for example "AHK07 line 135" in §5.9) are line numbers of text extractions, which a reader of the published texts cannot find. The theorem numbers, tags and printed pages beside them serve on their own.

## Questions for the author

- The module docstring of `Suggested.lean` says that geometric exceptional negativity, Zariski's lemma, negative-curve descent and intersection-label descent "lack the geometric intersection pairing". With `numericalIntersection` in the file (r = 2 on a surface), are §§4.5–4.7 and 4.10 statable? What stopped me: I did not check whether the pins give the invertible sheaf O_S(C) of an integral curve on a smooth surface, which those statements need.

## Previous findings

The review of `f51d636` had no finding (R); its other remarks:

- C01 (the description announced Kodaira's lemma, asymptotic Riemann–Roch and a layer on pairs for this folder) — repaired: the description now reads "AlgebraicModuliForArithmeticGeometryPartII gains no section", then lists §§1.3, 1.6, 5.9, the citations of §§7.10.6 and 8.4, the six removed contracts, the new supplier and the three declarations; the title counts 45 sections in eight roadmaps.
- C02 (`TauCeti.biadditiveToIntBilinear`) — not repaired: untouched text, line 1168 as before (C01 above).
- N01 (extraction line numbers) — not repaired: untouched text (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.7 (i) with `numericalIntersection`, which the description cites ("states with it the Nakai–Moishezon criterion") | P², a = O(1), V = P² and V a line; P¹×P¹, a = O(1,−1) | P²: χ(O(n)) = (n+1)(n+2)/2, so 1 − 2·3 + 6 = 1 > 0; line: χ(O(1)) − χ(O) = 2 − 1 = 1 > 0; O(1,−1): 1 − 2·0 + 3·(−1) = −2, not ample | holds on both sides | none |

The rows for the other statements stand as in the previous review, of `f51d636`: the folder is unchanged since.

No section of the folder changed, so no changed section cites another roadmap. The citations the description names were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.6, 1.7 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main | yes: the numerical intersection as the coefficient of n₁⋯n_d, polynomiality for every coherent sheaf, symmetry | earlier in the merge order |
| §§2.1, 2.5 | AlgebraicModuliForArithmeticGeometry §7.10.6 | yes, added by this pull request | yes: relative representability of Picard sheaves along surjective proper morphisms | |
| §4.7 | AlgebraicModuliForArithmeticGeometry §8.4 | yes, added by this pull request | yes: Hilbert spaces of proper subschemes and their tangent spaces | #3027 adds the same id; the second to merge renumbers its addition and its citations |

- Title and description against the head, sentence by sentence for this folder: "gains no section" (one heading added, the supplier subsection); the four contracts taken over by §§1.3, 1.6 (two) and 5.9, and the two answered by §§7.10.6 and 8.4, match the six "must provide" paragraphs of the README at the merge base, none of which is at the head; §1.7 at the merge base took degrees of c₁ ∩ ⋯ ∩ [V] from SchemeAndStackFoundations §§5.2–5.3 and now takes §4.3; three declarations added, none removed; no §1.6a, §1.7a, Layer 6 or point-separation declaration in either file. PR-wide: 18 files changed, 6 of them `Suggested.lean`, as stated; the per-roadmap counts sum to 45 in eight roadmaps. The section counts of the other folders are for their own reviews.
- ArakelovGeometryAndAbelianHeightsPartII §0.3a cites §§1.7 (ii), 3.8 (i) and 4.6 here; all three are at the head with those clauses.
- Library declarations opened at the pin: `AddMonoidHom.toIntLinearMap₂` (present), `biadditiveToIntBilinear` (absent anywhere in the pinned Tau Ceti). `Num.free_finiteRank` in §1.2 is a name of SchemeAndStackFoundations §5.10 on main, not a library name.
- Folder against the merge base: 0 layers removed or retitled, 0 headings removed, 0 declarations removed. Nothing changes outside the folders the pull request owns.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else.
- Seeded sample: none of its sections lies in a changed passage (there is none); not rechecked in an incremental re-review.
- Overlap leads: no id cited here is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read DynamicalDegreesOfRationalMaps, SchemeAndStackFoundations and LogCalabiYauPairs (main), MinimalModelProgramDictionary and AbundanceStatement (open, scope only). The numerical intersection: owner CyclotomicClassGroupsAndStickelberger §4.3, cited here. Nakai–Moishezon, Kleiman nonnegativity, the nef-and-big criterion and the negativity lemma: owner this roadmap. Pairs and multiplier ideals: MultiplierIdealsOfPairsAndPointSeparation alone. #3027 conflicts with this pull request in this folder; the description says that #3027 drops these files once `main` is merged there.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared with 0 sources this round. Largest share SCH23, as in the previous review. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layers 2–4 give Schröer's descent of contractions and fibre graphs under constant Num (SCH23, 2023); Layers 1 and 5 state the numerical criteria (Kleiman 1966; Keel 1999) and DVR transfers used in the mixed-characteristic minimal model program (BMP23, HW23, 2023; AHK07). Rests on the README's overview and references.

Scope: mainstream mathematics — Schröer, Ann. of Math. 197 (2023), verified from the arXiv record's journal reference; Keel, Ann. of Math. 149 (1999), and Lipman, Publ. Math. IHÉS 36 (1969), from the papers' headers; Kleiman, Ann. of Math. 84 (1966), and Lazarsfeld, Springer 2004, as the README gives them.

Scope tests in full (the previous report had no line): the field is algebraic geometry (Picard schemes, numerical classes, ampleness criteria, contractions). The headline targets are Schröer's Theorems 1.3 and 2.1, Nakai–Moishezon and Kleiman's criteria, and Keel-type semiampleness, all in refereed sources. The cited authors (Schröer, Kleiman, Keel, Lipman, Bhatt et al., Hacon–Witaszek, Witaszek, Das–Waldron, Cascini–Tanaka, Alexeev–Hacon–Kawamata, Lazarsfeld, Hartshorne) do not include the pull request's author. The targets serve the minimal model program in mixed characteristic and Schröer's non-existence theorem; the lowest rung rests on Tau Ceti's `LineBundleClass`, its ampleness, curve intersection numbers and Euler characteristics, which `Suggested.lean` uses directly.

## Not verifiable

- KLE66 Theorem III.1 and LAZ04 Theorem 1.4.9 (§1.7): not among the texts held; cited by locator only, as before.
- The venues of KLE66, LAZ04, BMP23, HW23, WIT22, DW22, CT20 and AHK07 were taken from the README's references, not from the publishers' pages.

## Source issues

- none

## For the human reviewers

- none
