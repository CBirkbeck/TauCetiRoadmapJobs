# Review of InductionRestriction (pull request #6769 at 068e2f6)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `379b3f9`: the `*Needs:*` line of §5.4, the `### Dependencies` paragraph of Layer 5, and the module docstring and one comment of `Suggested.lean`. The previous review had no finding; its three small corrections and two of its three format notes are repaired, and the repairs are correct: §5.4 rests on the pinned library theorems alone, and the docstring's list of four headlines now matches the README's overview. No finding; no small correction; one format note (an offer carried over), not blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The target of §5.4 still has no literature locator

Carried from the previous review as an offer, not a request: a reference for the paragraph "Normalized averaging on intertwining maps" (README line 876) would let a reader find the classical statement. The pinned library file `TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean` names Gaschütz (1952) and Higman (1954); neither was opened here, and the description says the author has not checked them either, so leaving the paragraph without one is defensible.

## Previous findings

The previous report (of `379b3f9`) had no finding; its small corrections and format notes, one by one:

- C01 — repaired: the docstring reads "The four headline theorems are those of the README's overview", with four bullets, and the §5.4 library inputs follow the list as a separate paragraph (`Suggested.lean` lines 19–35).
- C02 — repaired: the `*Needs:*` line of §5.4 begins "Tau Ceti `Representation.isSemisimpleRepresentation_of_comp_subtype`, …" (README line 901); §5.2 is no longer listed.
- C03 — repaired: the description opens "Add §5.4 to Layer 5: the finite-index semisimplicity criterion as a consequence of the pinned library's relative Maschke theorem and normal-core restriction, and one target, …".
- N01 — repaired: line 156 of `Suggested.lean` is an ordinary comment, "Library inputs of README §5.4: finite-index semisimplicity and relative norm."
- N02 — repaired: the Dependencies paragraph ends "Section §5.4 uses only Tau Ceti's relative Maschke theorem, normal restriction and relative norm, with their Mathlib inputs listed there."
- N03 — not repaired: no locator was added; written again as N01 above, an offer.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.4 characteristic-zero equivalence, as cited by the changed `*Needs:*` line (no §5.2) | `G = S₃`, `H = C₂`, `k = ℚ`; elaborated types of the two library theorems | `[G:H] = 3`, core trivial, `[H:core] = 2`, both nonzero in `ℚ`; hypotheses are `NeZero ↑H.index`, resp. `N.Normal`, `N ≤ H`, `NeZero ↑(N.subgroupOf H).index`, `FiniteDimensional` | follows from the two library theorems; no statement of §5.2 enters | none |
| §5.4 averaging map, as cited by the changed Dependencies sentence | `H = G`; elaborated types of `relNorm`, `relNorm_linHom_apply_comm`, `relNorm_apply_of_forall_apply_eq` | `d = 1`, `Av(p) = p`; `relNorm` needs `Fintype (G ⧸ H)` only; on a `G`-fixed vector `relNorm = H.index • x`, so `d⁻¹·d·p = p` | uses the relative norm and Mathlib's `linHom` only, as the sentence says | none |

The rows of the previous review for untouched statements stand as in the previous review, of `379b3f9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 (changed `*Needs:*` line) | no other roadmap | n/a | n/a | library names only; the nine Tau Ceti and Mathlib names on the line resolve at the pin (the `#check` lines print their types) |

- Changed passages read: 4 (the `*Needs:*` line of §5.4, the Dependencies sentence of Layer 5, the docstring list and its new paragraph, the comment above the `#check` lines). No statement, hypothesis, declaration or import changed: the diff of `Suggested.lean` since `379b3f9` is 13 lines of docstring and comment.
- README overview against the docstring: four headline theorems in the overview (Clifford's theorem, the Clifford correspondence, the universal central extension, Clifford obstructions), four bullets in the docstring.
- Library declarations opened at the pin: the nine `#check`ed ones, by their elaborated types.
- Source locators: the change adds none; the seeded sample does not fall in the changed passages.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 140 roadmaps, 692 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d778605f0cc2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, nine `#check` outputs, no error, no other warning.
- Fingerprint record: four units (`Layer5`, `5.1`, `5.2`, `5.3`), all `editorial`, read at the merge base and at this head: `Layer5` and `5.1` differ only by the added Dependencies sentence; `5.2` and `5.3` by that sentence and by library name prefixes, with "package … as an action" replaced by the existing `Representation.conjSubrepHom`. No hypothesis or conclusion changes; `editorial` is right. Record of layers: 12 layer ids at the merge base, all at the head with their titles; §5.4 is a new id at the end of Layer 5. No file changed outside the folder besides the record.
- Pull request text: title and description read against this head; the first paragraph states the change against `main` (§5.4, nine `#check` lines, three imports, ten name corrections: counted three added imports), and the second the two repairs of this head; no sentence is contradicted.
- Filed text: none found.

Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, FiniteGroupInvariants; nothing shared (the change adds no object; the relative Maschke theorem and the relative norm are owned by the pinned Tau Ceti). The other open pull request that changes this README conflicts with this one in Layer 6, and the description states the order rule for it.

Source independence: changed passages only; 4 passages compared with the docstrings of the 3 pinned Tau Ceti files §5.4 cites (the change adds no literature source), none shared; the change adds no source locator, so no largest share; contents not compared (the change adds, removes and reorders no layer).

Research link: from the README's summary and sources: the classical induction–restriction theory of finite groups (Mackey, Clifford, Artin and Brauer induction, Schur multipliers; universal central extensions after Weibel 2013, Ch. III), feeding CharacterTheory, FiniteGroupInvariants and StableHomotopyKTheory; §5.4 is the Gaschütz–Higman relative Maschke criterion, by the library file's references (not opened).

Scope: mainstream mathematics — the change adds one section, asked for by the previous review, whose statements the pinned Tau Ceti proves; that library file attributes them to Gaschütz (Math. Z. 56, 1952) and Higman (Duke Math. J. 21, 1954), venues read from the file, not verified at the publishers; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Gaschütz (1952) and Higman (1954), named in N01 from the library file's references: not opened.

## Source issues

- none

## For the human reviewers

- none
