# FIX-PKG-RankGapsOnThickCrosses~5

Repair of the review REV-PKG-RankGapsOnThickCrosses~4 (one finding, two small corrections).
Only `packages/RankGapsOnThickCrosses/README.md` changed. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `design/plan.json`, `additions.json` and the units under `additions/` are unchanged.

The review's source table and adversarial table call the finding "R01". Its numbered list calls it
F01. Both mean the same §2.4 Check, and it is settled once below.

## F01 (P2) — applied

Verified. OAI26lib `Gerbes/Classes.lean` (cache of commit `25d68c0`) gives the relation on
representatives as isomorphism of the bundles **and** equal cardinality of the index
(`TC.Rep` setoid, OAI26lib line 41; `TB.cls_eq_iff`, lines 55–56). On `X = ∅`, `C⁰(X)` is the zero
ring. So any two twisted bundles are isomorphic there, and the classes of indices `{0}` and `{1}`
are equal. The old Check said they were always distinct.

Old → new (§2.4 Check): "Their classes are distinct because the index sizes are kept" → "Their
classes are equal exactly when `#I = #J`: indices of sizes 1 and 2 give distinct classes, two
indices of size 1 give the same class." The first clause now says "any two twisted bundles". The
definition and the rank statement are unchanged.

Pattern search: no other passage says that classes differ on the empty scheme. The README and the
units were searched for `∅`, "empty", "index size" and "isomorphic". The §2.4 definition says the
size is kept "so that rank is kept on the empty scheme", which is true. §2.3's Check ("a twisted
bundle of empty index has every charge and rank 0") is true. §2.5 asks `Y` nonempty, and there
isomorphic bundles have equal index sizes (OAI26lib `TB.Isomorphic.cls_eq`, which assumes
`[Nonempty X]`, line 62). So the direct image class is unique as stated.

## Small corrections

- **C01: no edit; the reviewer agrees none is needed.** Main (`c1c913c`) still ends SSF Layer 0
  at `### 0.31` (line 2629). §§0.32–0.34 are therefore the next free ids, and the worker's check
  accepts no others. PR #4629 adds its own §§0.32–0.34. The second to merge renumbers its additions
  and their citations.
- **C02: applied.** The Summary now opens with the filed end goals, stated given named inputs in
  DivisorClassesOnSurfacesOverFiniteFields:
  - for a smooth projective `S` of dimension ≤ 2 over a finite field, the classes of line bundles
    span the Frobenius-fixed part of `H²(S_k̄, ℚ_ℓ(1))`;
  - for abelian varieties over global function fields, Ш is finite and the rank and
    leading-coefficient formula holds.

  The route is through RankGapsOnThickCrossesPartII, whose subject is the gap. The source
  collection's formal development takes a form of that gap as one of seven inputs of the surface
  statement. This was checked in OAI26lib `Assembly/TateSurface.lean`: `SurfaceTate.Exclusion` is
  built from seven instances, one of them `Board.MasterGap` (OAI26lib lines 214–223). The Summary
  keeps the qualification that this part proves neither end goal, nor the gap, nor any other of
  those inputs. That agrees with Scope ("This roadmap proves no statement of the manuscript";
  DivisorClasses' joint input "neither uses it nor supplies it"). The old last sentence ("The gap
  itself is the subject of …PartII") is folded into the new route sentence. The rest of the first
  paragraph is only reflowed.

## Checks run

- `lake env lean packages/RankGapsOnThickCrosses/Suggested.lean`, run from the pinned content
  checkout: exit 0, no output.
  - `Suggested.lean` is unchanged and declares nothing. Its docstring names the three headlines
    that are not statable at the pins, and what each lacks.
  - The `#check @name` comparison therefore has no declaration to compare.
  - The worker's signature extraction error ("Unknown identifier `sheaf`") does not come from this
    file, which elaborates cleanly.
- Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. There is no UPWARD or CYCLE
  line. Naming DivisorClassesOnSurfacesOverFiniteFields in the Summary adds no edge.
- Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- No `*Needs:*` line changed, so there is no new supplier citation to tabulate. Ownership against
  open pull requests is unchanged from the previous round: no object was added.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.4 Check, equal sizes | `X = ∅`, `I = {0}`, `J = {1}` | `C⁰ = 0`; the `1×1` matrices `(0)` are mutually inverse (`0 = 1`); sizes `1 = 1` | classes equal | Check now says so |
| §2.4 Check, unequal sizes | `X = ∅`, `#I = 1`, `#J = 2` | bundles isomorphic (`1×2` and `2×1` zero matrices are inverse, both products being identities over the zero ring); sizes `1 ≠ 2` | classes distinct; ranks 1 and 2 | Check now says so |
| §2.4 rank on ∅ | `#I = 0, 1, 2` | rank = `#I` = 0, 1, 2; for `#I = 0` the class is of the empty bundle, distinct from the unit class (size 1) | the rank map is well defined | none |
| §2.4 vs §2.5 uniqueness | `Y = Spec k`, `B` of index sizes 1 and 2 | over `k ≠ 0` isomorphic matrices have equal size; the zero-ring collapse needs `Y = ∅`, which §2.5 excludes | direct image class unique | none |
| Summary end goal vs Scope | the Summary's "proves neither end goal, nor the gap" vs Scope's "proves no statement of the manuscript" and "neither uses it nor supplies it" | both deny any discharge | consistent | none |
| Summary "seven inputs" | OAI26lib `SurfaceTate.Exclusion` | 7 instance arguments: ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Carrier.Compression, GeometricDeformation | 7, one of which is the board gap | stated |
| Summary Frobenius-fixed part | `H²(S_k̄, ℚ_ℓ(1))`, arithmetic `σ` vs geometric `F = σ⁻¹` | `σv = v ⇔ σ⁻¹v = v` | the fixed part does not depend on the convention | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 (classes) | §2.4 | same: the definition is unchanged. Only an added Check was corrected (F01); it is not a filed statement. |
| "Why it matters for the library" (end goal, not a numbered section) | Summary, first paragraph | reworded: the filed end goals and the route through Part II, in the README's words (C02) |

## Beyond the filed text

- The corrected §2.4 Check, with an equal-size and an unequal-size instance.

## Doubts about the filed text

None.

## For the maintainer

- No name that another roadmap cites changed. The additions and their ids are untouched.
- C01 stands: #4629 adds its own SSF §§0.32–0.34. The second to merge renumbers.
- No untrusted text asked for any action.
