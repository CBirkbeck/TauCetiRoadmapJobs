# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at ce4dbea)
**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `f5d3c16`, together with the title and description as they now stand: accepted, with no findings. The change does what the previous report's two small corrections asked: 1.1, 1.2 and the degree-six rows of 1.3 name the declarations of the pinned Tau Ceti that realise them, every statement kept, and the class count is stated on the library's `TauCeti.TransitiveSubgroupClass (Fin n)` in place of a local copy; each of the 25 names was opened at the pin and states what its item says. The description agrees with the head sentence by sentence. No small correction; two format notes carried from the previous report, not blocking. The questions left to the human reviewers are unchanged.

## N01 — Besides its targets, the added part of `Suggested.lean` has seventeen proved API statements

As in the previous report (for example `lagrangeResolvent_apply`, which unfolds the definition). They are true and came over unchanged with the carried sections; the README describes them as API.

## N02 — Some locators name lines of a text extraction or of a library file, which a reader cannot resolve

As in the previous report: the Tau Ceti contract gives "`Primitive.lean`, line 114", "`Solvable.lean`, line 142" and "`Parity.lean`, line 37" (README lines 1602–1605), and the count of 1.4, whose line this change edits, still cites "`conway-hulpke-mckay` lines 282–285" beside Table 2, p. 7 (line 338). The declaration's name and file, and the table and printed page, suffice.

## Previous findings

- none: the previous report (of `f5d3c16`) raised no finding.
- C01 of that report (the description's account of what is unchanged) — repaired: the description now lists "its citations of Escofier" among the differences and says what each is.
- C02 of that report (1.1, 1.2, 1.3 name no declaration; a second `TransitiveSubgroupClass`) — repaired: each item has an `*In Tau Ceti:*` line, statements kept; the local definition is gone and `card_transitiveSubgroupClass` is on `TauCeti.TransitiveSubgroupClass (Fin (k + 1))`.
- N01, N02 of that report — not repaired; written again above under the same numbers.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `card_transitiveSubgroupClass` (1.4), now on the library carrier | `n = 1..5` against `TauCeti.natCard_transitiveSubgroupClass_fin`; `n = 6`; index range; `n = 0` | library: `numTransitiveGroups n = 1, 1, 2, 5, 5`; list: `1, 1, 2, 5, 5`. `numTransitiveGroups_six = 16`; list: 16. `List.range 11`, `Fin (k + 1)`: degrees 1 to 11, so `n = 0` (one class, zero labels) is excluded | agrees; elaborated type has no lost binder | none |
| 1.1, the carrier `TauCeti.TransitiveSubgroupClass (Fin n)` | README definition against the structure at the pin; `n = 4`, `n = 2`, `n = 0` Checks | pin: a structure of an orbit of `ConjAct (Perm α)` on `Subgroup (Perm α)` with a transitive member, the same set; `n = 4`: 5 classes (9 subgroups); `n = 2`: 1; `n = 0`: library proves 1 | same object; Checks hold | none |
| 1.1, bijection along `α ≃ Fin n`, independent of the equivalence | `TransitiveSubgroupClass.congr`, `congr_eq_congr` at the pin | `congr e : TransitiveSubgroupClass α ≃ TransitiveSubgroupClass β`; `congr e = congr e'` for any two equivalences | the line's "(for any equivalence `α ≃ β`)" is right | none |
| 1.1, labels to classes for `1 ≤ n ≤ 5` | `reference_bijective` | hypotheses `1 ≤ n`, `n ≤ 5`; `Function.Bijective (reference n)` | as stated | none |
| 1.2, descent criterion | `TauCeti.exists_map_conj_mem_of_isPretransitive` | pin: `[Finite α]`, any `𝓡 : Set (Subgroup (Perm α))` with `⊤ ∈ 𝓡`, maximal as `M ⋖ R`; README: finite set of transitive subgroups containing `⊤` | library is more general, as the line says | none |
| 1.2, invariants of conjugate subgroups | parity, primitivity, cycle-type counts | `map_permCongrHom_le_alternatingGroup_iff`, `isPreprimitive_map_permCongrHom_iff` with `conj_eq_permCongrHom`; counts by `cycleType`, which omits fixed points: full type adds `n − sum` ones, so determined on fixed `α` | the parenthesis is true | none |
| 1.3, degree-six rows and columns | the sixteen row theorems and the three column theorems with label forms | `referenceSubgroup_six_zero` … `_six_fifteen` exist (`_six_five` is the `6T6` row, index 5); `numTransitiveGroups_eq_zero_of_six_lt` has `6 < n`; general column theorems restricted to `n ≤ 5` | names and restrictions as the README says | none |

The rows of the previous review, of `f5d3c16`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PolynomialGaloisGroups, Layer 6 (the native classification for `n ≤ 5`) | yes (`Completed/PolynomialGaloisGroups/README.md`, "Layer 6: transitive subgroups of `Sₙ` for `n ≤ 5`, and the label predicates") | yes | untouched citation in a changed bullet |
| 1.2, 1.3, 1.4 | no other roadmap (Mathlib, Tau Ceti, 1.1–1.3) | — | — | nothing to resolve |

- Library declarations opened at the pin: 25 named by the three new `*In Tau Ceti:*` lines and the contract entry (`GroupTheory/Perm/TransitiveGroupLabel/Classes.lean`, `Descent.lean`, `Basic.lean`, `Parity.lean`, `Primitive.lean`, `Solvable.lean`; `GroupTheory/Perm/PermCongr.lean`; `GroupTheory/AlmostConjugate.lean`); all exist under the namespaces written, none private.
- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean`: exit 0, 13 `declaration uses sorry` warnings, no error and no other warning; no `set_option`. The one changed signature was compared with 1.4 (table); the new import `TauCeti.GroupTheory.Perm.TransitiveGroupLabel.Classes` exists at the pin.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Seeded sample in the changed passages: 1.1 and 1.4. The counts `1, 1, 2, 5, 5, 16, 7, 50, 34, 45, 8` are unchanged by the diff (only the carrier's name changes on that line); the source locator was not read again.
- The record: the diff adds, removes and renumbers no layer, section or item; against the merge base the head keeps all four layers and adds three.
- Outside the folder since `f5d3c16`: nothing. Against the base, the three deleted files of SolvingPolynomialEquationsByRadicals, as the human reviewers decided.
- Pull request text against the head: 863 lines at the merge base, 30 of them changed (6 + 16 + 8), 833 kept; 23 sections; 13 warnings; base header had exactly three Tau Ceti imports, all gone; the old roadmap's name remains only in the top-level README and two issue templates, as the description says; PolynomialsOverFiniteFields cites 7.2 (its line 763). No sentence contradicts the head and no change of the folder is unstated.
- Overlaps: two other open pull requests change this README (a pin bump, a marking of core roadmaps); both merge cleanly with this head, and the description gives the order for the first and names the second.

Overlap check: read PolynomialGaloisGroups, NumberFieldArithmetic and SolvingPolynomialEquationsByRadicals (removed at this head by decision); the change adds no object and removes a duplicate of the library's carrier of classes; shared objects and owners as in the previous review (the general resolvent, ClassicalArithmeticCompletion 7.71; the level-one group `S_d`, ArithmeticDynamics 5.59; multiquadratic fields, Multiquadratic), each cited here.

Source independence: changed passages only; the changed passages are three record lines of library names, one contract entry, a docstring and the carrier's name in 1.1 and 1.4, compared with the docstrings of the pinned Tau Ceti module (1 source, a pinned library, whose definition 1.1 predates); no source text is involved; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- The items of the previous report stand (Escofier's exercise and page ranges; Stewart, Theorem 18.16; Stevenhagen–Lenstra §3; Lang; Pohst–Zassenhaus p. 130 and Prasolov p. 218): paywalled or not readable from a legal place. This change cites no source anew.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`); the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed (this change touches none of them), its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier could not be read, neither its text nor its contents page: the locators added at the previous head (Exercise 7.3(2), pp. 114, 116–117; "over `ℚ`" for §12.5.4) rest on the author's reading.
