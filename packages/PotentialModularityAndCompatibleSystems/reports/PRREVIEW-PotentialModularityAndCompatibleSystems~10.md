# Review of PotentialModularityAndCompatibleSystems (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The revised title and description accurately cover its citation-only changes against main. One previous small correction, one format note and one unanswered question remain, none blocking; no new question requires a human decision.

## C01 — Untouched text: supplier lists in README §§2.2, 3.3, 3.5, 3.6, 4.2 and 4.12a omit section signs

The nine lists on lines 531, 922, 946, 958, 974, 1004 and 1187 of `TauCetiRoadmap/PotentialModularityAndCompatibleSystems/README.md` retain the previous report's ambiguous supplier edges. For example, “HilbertModularVarietiesAndShimuraCurves H1.1, H1.8, H2.6, H6.4” does not explicitly attach every id to that supplier. These lines are identical at the merge base and on main: in a separate pull request, use `HilbertModularVarietiesAndShimuraCurves §§H1.1, H1.8, H2.6, H6.4` and the corresponding full-name, section-sign forms for the other lists.

## N01 — The §1.3 prerequisite list retains a full stop between its final suppliers

In `TauCetiRoadmap/PotentialModularityAndCompatibleSystems/README.md`, line 104, a semicolon after “PadicHodgeTheory Layer 3” would match the other separators.

## Questions for the author

- The previous question on §8.4 remains: which clause needs AutomorphicGaloisRepresentationsPartII §AG2.6.10's full coefficient-prime comparison, including its `ExtremelyRegularIrreducibility` hypothesis? Section AG2.6.3 supplies the stated de Rham/crystalline conclusions; the ordinary flag cites Geraghty, Corollary 3.1.4. That source was unavailable in the previous review, so the possible redundancy remains unverified.

## Previous findings

The review of `ff00df2` had no R findings. Its nonblocking remarks remain:

- C01 — not repaired: the same nine supplier lists occur at lines 531, 922, 946, 958, 974, 1004 and 1187; they remain outside this pull request's changes.
- N01 — not repaired: line 104 still separates the last two suppliers with a full stop.
- Question on §8.4 — unanswered: line 1427 still cites both §AG2.6.3 and §AG2.6.10; their relevant statements are unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3 determinant-Hodge condition, whose supplier citation the description covers | Rank two, H={0,2}, H′={1,1} | ΣH=2=ΣH′; H has distinct entries, H′ does not. Supplier §AG2.6.1 retains the sum, not the multiset. | Matches the cited predicate | None |
| §2.5a additive strong approximation | K=ℚ; w=2; S={3}; U₃=1+3ℤ₃; V∞=(1/5,1/3); x=1/4 | x−1=−3/4∈3ℤ₃; 1/5<1/4<1/3; odd-prime norms=1; 2-adic norm=4. No integer lies in V∞. | Witness satisfies all clauses; omission of w matters | None |

The other adversarial rows stand as in the previous review, of `ff00df2`.

- Change and record: 0 changed lines since `ff00df2`; against the merge base, 15 README line replacements, all supplier citations; 13 layers preserved; no target, source, Lean declaration or supplier added or removed.
- Source locators: 0 newly checked; none of the 15 seeded targets lies in a changed passage. No source wording or locator changed.
- Supplier context: reopened AutomorphicGaloisRepresentationsPartII §§AG2.P.4, AG2.0.4, AG2.6.1, AG2.6.3 and AG2.6.10. Its README is unchanged since `ff00df2`; changes to AutomorphicGaloisRepresentations prerequisites preserve the supplied statements.
- Library and elaboration: opened `TauCeti.GlobalNumberFields.Place`, `TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`, line 89. Direct elaboration and a separate `#check @additiveStrongApproximationAwayFromPlace` probe passed with only `sorry`; both field instances and every local-open/integrality hypothesis remain present. No declaration changed, so padding probes were not repeated.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks. Independent dependency rerun: `depcheck: 168 roadmaps, 1179 edges, 0 problem(s)`. Independent section rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text: “In the other changed READMEs only citations change, or names and numbers that belong to one” matches all 15 replacements here; the title describes the broader sectioning change. No folder-specific omission or contradiction was found.
- Outside scope and metadata: every changed file belongs to a folder explicitly assigned its own review or the declared fingerprint record; `core = true` is present. The overlap report lists no dropped cited id; #6810's shared-folder changes are reported to merge cleanly.
- Filed text: none found.

Overlap check: the scope audit of `ff00df2` stands for ClassicalSerreModularity, GL2ModularityLifting, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and LocalGaloisDeformationRings. No new object is introduced. Weak/Strict and algebraic-character weights retain their owners, AutomorphicGaloisRepresentationsPartII §§AG2.P.4 and AG2.0.4.

Source independence: changed passages only; 0 roadmap passages changed and 0 source passages newly compared. No layer was added, removed or reordered; the earlier wording, reuse and arrangement review stands, with no new locator-share count.

Research link: Layers 2–7 develop Moret-Bailly's integral-point theorem (1989) and the field selection behind the potential modularity theorems of Taylor (2002, 2006), Snowden (2009) and Khare–Wintenberger (2009); Layer 1 builds the compatible systems of BLGGT (2014) and ACC+ (2023). This rests on the README's summary and References.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines rest on Moret-Bailly (Ann. Sci. ENS 22, 1989), Taylor (J. Inst. Math. Jussieu 2002; Doc. Math. 2006), Khare–Wintenberger (Invent. Math. 178, 2009), BLGGT and ACC+ (Annals); venues as the README's References give them, not fetched again.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made because this head conflicts with the branch it merges into; the record's classifications were not judged.
- Geraghty, *Modularity lifting theorems for ordinary Galois representations*, Corollary 3.1.4: the previous review could not read the source; this unchanged question was carried forward without a new source search.

## Source issues

- none

## For the human reviewers

- none
