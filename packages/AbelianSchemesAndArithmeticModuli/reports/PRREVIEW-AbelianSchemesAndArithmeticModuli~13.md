# Review of AbelianSchemesAndArithmeticModuli (pull request #3463 at 4a734a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `9421bbc`, all in one paragraph of §A1.2 of the README. The rewrite takes up both format notes of the previous review: (2) "is registered as" the instance, and the four declarations are cited at a fixed Tau Ceti commit instead of relative to the pin. Accepted with no finding; one small correction (the sentence introducing the four declarations does not say what they are examples of) and no format note; nothing is left for a human to decide.

## C01 — "Examples are the base-change declarations …" does not say what they exemplify, and at the linked commit they show the opposite of the preceding clause

The sentence before it (§A1.2, lines 331–333) says that statements "derive commutativity from this instance rather than take `[IsCommMonObj A.toOver]` as an explicit hypothesis", and the next begins "Examples are the base-change declarations" (line 333). A reader who follows the link expects four declarations that derive commutativity from the instance. At commit `0c703d5` all four take the explicit hypothesis: `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` lines 64, 71, 81 and 88 each have the binder `[IsCommMonObj A.toOver]`. They are examples of statements the rule applies to, in the form the rule replaces, and the fixed commit freezes that form.

One clause settles it, for instance: "Examples of statements this rule applies to are the base-change declarations …, which carry the explicit hypothesis in [the file at Tau Ceti commit 0c703d5]".

## Previous findings

The previous report had no finding (no R-numbered remark). Its two format notes:

- N01 — repaired: "Examples are the base-change declarations … in `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` at Tau Ceti commit 0c703d5"; the clause "on Tau Ceti's main branch, later than the revision pinned here" is gone. The repair leaves this report's C01.
- N02 — repaired: "(2) is registered as the canonical commutativity instance for abelian schemes".

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| §A1.2(2), registered as the instance `IsCommMonObj A.toOver` for every abelian scheme `A/S` (the statement the changed text cites) | `A = S` (relative dimension 0); `S = ∅`; `S = Spec K`, `A` elliptic; non-examples constant `S₃` over `Spec K`, `GL₂` | `A = S`, `S = ∅`: `μ` is the unique map to a terminal/empty object, commutative. Field: commutative by rigidity. `S₃`: fibres disconnected, not an abelian scheme; `GL₂`: not proper | True on every admitted case; both non-commutative groups are excluded by a structure field | none |
| "Examples are the base-change declarations" (four names, namespace, file at commit `0c703d5`) | Each name opened in the file at that commit | Lines 64 (`instance`), 71, 81, 88; all inside `TauCeti.AlgebraicGeometry.AbelianScheme` (namespaces opened at lines 53–57); each has `[IsCommMonObj A.toOver]`; the fifth declaration (line 99) is not listed | Names, namespace, file and commit exact; all four take the hypothesis explicitly | C01 |
| The instance removes the hypothesis without changing a statement | `isCommMonObj_baseChange`: `IsCommMonObj (A.baseChange f).toOver` | Obtained by pullback of the instance for `A`, or as the instance for the abelian scheme `A.baseChange f`: two proofs of one `Prop`, equal by proof irrelevance | No diamond; `endBaseChange` keeps source and target `End (CommGrp.mk _)` | none |

The rows for every other statement stand as in the previous review, of `9421bbc`: the diff changes no statement and no Lean declaration.

- Source locators checked against the text: 0. The changed passage has no source locator, and none of the thirteen seeded-sample targets lies in it or cites it.
- Library declarations opened: 4, in `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` at Tau Ceti commit `0c703d5` (lines 64, 71, 81, 88); the commit object exists in the Tau Ceti repository; the directory is absent at the pin `2fd255d`, which the text no longer makes a claim about.
- Record: 7 layers at the merge base, 7 at the head; no heading, item or Lean declaration removed, added or restated; no file changed outside the folder.
- Cross-roadmap: no roadmap on main names any of the four declarations; no overlap with an open pull request is listed for this roadmap.
- Dependency check output: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean`: 21 `declaration uses sorry` warnings and nothing else. The file is unchanged since the previous review (`AbelianScheme.isCommMonObj` is still the `theorem` at line 103), so the signature comparison and the one-tactic probe were not repeated.
- Pull request text: the title and the description agree with the head (README only; (2) specified as the canonical instance with the lasting rule; four declarations as examples, linked at a fixed commit; no target or Lean declaration added). The description shares the wording of C01 ("as examples") but asserts nothing the head contradicts.
- Automatic checks: one form check hit, set aside below; all others passed.

Overlap check: read JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties (main) and PELModuli (open) as in the previous review; nothing shared by the changed passage: automatic commutativity of abelian schemes over an arbitrary base is owned here (§A1.2).

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none), none shared; no layer added, removed or reordered, so shares and arrangement were not reassessed.

Research link: The roadmap builds the general theory of abelian schemes (rigidity, duality, deformation theory, endomorphisms) as in Faltings–Chai, *Degeneration of Abelian Varieties*, and Katz, *Serre–Tate local moduli*, the foundations used for arithmetic moduli of abelian varieties; this rests on the README's statement of purpose and references.

## Not verifiable

- Whether commit `0c703d5` lies on Tau Ceti's main branch: the commit and the file were read, but no branch containing it was available offline. The README no longer claims a branch, so nothing depends on it.
- The source-access limits recorded by the earlier reviews of this folder (Faltings–Chai, Bosch–Lütkebohmert–Raynaud, Messing, Berthelot–Breen–Messing, Chai–Conrad–Oort) concern untouched text.

Automatic checks set aside as false positives: the rule that a backticked name of the roadmap's own must be declared in the Lean file flagged `isCommMonObj_baseChange`; the sentence presents it, with its namespace and a commit, as a Tau Ceti declaration later than the pin, not as one of this roadmap's, and the scanner cannot resolve it because it looks only at the pinned library.

## Source issues

- none

## For the human reviewers

- none
