# FIX-RT-FunctionFieldLeadingTermsPartIV~2 — report

Both passes of red-team round 2 on head 6be0509 accepted the roadmap and raised no finding (no R or F).
Pass a listed one small correction (C01) and two format notes (N01, N02). Pass b listed one small
correction (C01) and five format notes (N01–N05). Pass a's N01 and pass b's N05 are the same note, and so
are pass a's N02 and pass b's N01. I checked each one. Both corrections are right and are applied. The
sections below cover the two corrections and the one note I could not apply in this package. The notes
applied, and the two that ask for no change, are listed after them.

## RT-FunctionFieldLeadingTermsPartIV~2a/C01 (small correction) — applied

Change (Scope and ownership, the bullet on coherent and étale cohomology): "SchemeAndStackFoundations
Layer 2, its section on them;" → "SchemeAndStackFoundations Layer 2, its section on them, which
RankGapsOnThickCrosses contributes to that layer;". The supplier contract and the Needs line of 5.12
are unchanged.

Evidence. The correction is right. Layer 2 of SchemeAndStackFoundations on main ends at §2.26. The head
of RankGapsOnThickCrosses (#7685, 73c59de) adds `### 2.28 Godement cochains on the small étale site` to
SchemeAndStackFoundations in its commit "RankGapsOnThickCrosses: supplier additions". Its own supplier
list cites that section ("§2.28: Godement cochains on the small étale site …; used in 2.1–2.3, 2.7 and
2.10"). The filed §12 names that roadmap as the one that brings the section ("RankGapsOnThickCrosses §2,
Needs, adds the acyclic Godement resolution along geometric points on the small étale site").
RankGapsOnThickCrosses is earlier in the merge order. So the section has an owner, and the clause just
says who it is.

Where: Scope and ownership only. The brief makes that section the only place that says which roadmap
states what. Round 1 had taken the same name out of the supplier contract (as "adds to" wording), so I
did not put it back there. "Contributes to that layer" stays true after the merge. The id is not written
because the ids are contested. At #7685 the section is §2.28, and that head also uses §2.27 for another
subject. The design had expected §2.27. So the title is the citation that survives the merge, as the
note itself says ("cite its id once it is on main").

Pattern: the section is also named by title at 5.12 (c), on the Needs line of 5.12, in Layer 5's
Dependencies, in the SchemeAndStackFoundations contract and in the unit
`additions/godement-sheafh-naturality.md`. Those places name the section, not who brings it, so none
of them changes. The unit is written in SchemeAndStackFoundations' own voice ("the section of this layer
on …"), and naming another roadmap there would read wrongly once applied.

## RT-FunctionFieldLeadingTermsPartIV~2b/C01 (small correction) — applied

Change (Downstream consumers, the FunctionFieldLeadingTermsPartIII entry): after "from twelve classes
(its §3.10);" I added "4.16 and 4.17 state `KT(f)`, the torus class and the transfer class for the whole
family."

Evidence. The correction is right, and the overlap is real at the current head. FunctionFieldLeadingTermsPartIII's package
(board pull request #48656, head 3d10023) states `KT(f)` and the torus class again, for the window of the
line, in its 3.10 (b), (c). It says that the statement over any window, its class and the transfer are
"outside this roadmap: TransferToTheTorus plans them". I compared its 3.10 (b), (c) with 4.16 (b) and
4.17 (a). The hypotheses are the same (finite `Ш[ℓ^∞]` for one `ℓ`, `ℓ = p` allowed, finitely generated
`A_η(K)` and `D_η(K)`, a height, a positive regulator `d`). The conclusion is the same (finite `Ш`, and an
L-fraction with lead `(rank, d·#Ш·volume(N, {0, ∞})/(#tor·#tor))`). This roadmap is in the merge order at
line 565. Part III and TransferToTheTorus are not in it. So 4.16 and 4.17 are the earlier statements, and
the owner under the ownership rule. Scope and ownership already lists `KT(f)`, the torus class and the
transfer class among this part's own (Layer 4).

The wording is an ownership statement about this part, "state … for the whole family". It makes no claim
that no other text states them, because Part III's package does. "Where the family states them" would
have been false at that head. The citation "(its §3.10)" stays valid: that head has
`### 3.10 The input over the torus` and "Assume the following twelve classes". What Part III's package
should change is a maintainer note below.

## RT-FunctionFieldLeadingTermsPartIV~2a/N02, RT-FunctionFieldLeadingTermsPartIV~2b/N01 (format note) — not actionable in this package: the signed ids resolve only once the port has applied the two units to their suppliers

No change. Both notes put the change after the port ("after the port", "once the units are in their
suppliers"). I re-tested now, on a scratch copy of the README. There the Needs items of 3.8 and 5.12 read
`DeligneWeightsAndPurity §§4.3 and 4.8` and `SchemeAndStackFoundations Layer 2 (its section on Godement
cochains on the small étale site); SchemeAndStackFoundations §2.27`. The section check answered:

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:758: DeligneWeightsAndPurity §4.8: not in the README
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1217: SchemeAndStackFoundations §2.27: not in the README
sections: 2 finding(s) against f0d457536f50 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Those are two blocking lines. The layer form keeps the edge, and the Dependencies paragraphs of Layers 3
and 5 and the supplier contracts already carry the signed ids. The worker's port applies the units and
makes the citations follow the ids they take. For §2.27 that id may change, because #7685 also adds
§§2.27–2.30 to that layer.

## Small corrections and format notes

Applied:

- 2b/N02: `Suggested.lean` had 25 lines over 100 characters. Every docstring paragraph that held one was
  re-wrapped at 100, with no break inside a code span. The code line of `two_main_terms` was broken
  after `+`. The file now has no line over 100 characters. Its whitespace-separated tokens are
  unchanged (3272 before and after), so no statement, binder or docstring word changed.
- 2b/N03: the module-docstring line beginning "theorem unstated for the same reason)." is gone. The
  re-wrap puts "(NeronModelsAndHeightsPartII leaves its local factors theorem unstated for the same
  reason)." on one line. No line of a docstring now begins with a Lean keyword (checked by grep).
- 2b/N04: 5.14 "*Needs:* nothing beyond the libraries; this section states no result." → "*Needs:*
  nothing beyond the libraries.". The paragraph before it already says "This section is provenance:
  none of the roadmaps it names is a prerequisite through it." It is the only Needs paragraph that held
  a remark; I checked all 17.

No change asked:

- 2a/N01, 2b/N05: several open pull requests and board packages add a §2.27 to SchemeAndStackFoundations
  (the overlap report lists #7685, #8268, #8864 and eight packages, this one among them). The second to
  merge renumbers its addition and its citations. That is decided at merge, not here.

## Checks

- **Elaboration**: `lake env lean packages/FunctionFieldLeadingTermsPartIV/Suggested.lean` (run from the
  content checkout) gave six `declaration uses 'sorry'` warnings (lines 182, 206, 220, 230, 253, 272) and
  no error, in 13 s.
- **Signatures**: `#check @name` for all 19 declarations, in one scratch copy of the file, elaborated
  once. Each elaborated type is identical to the one in the brief's `signatures.md` and to the README
  statement. No binder was lost or changed, since only whitespace moved.
- **Dependency check**: `depcheck: 166 roadmaps, 1141 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:`
  line.
- **Section check**:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at ec8eeec); FunctionFieldLeadingTerms (#9842 at 2bc5d87); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against f0d457536f50 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- No gate failure was listed in the brief. `additions.json`, the two units, `sources.toml`,
  `metadata.toml` and `design/plan.json` are unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope: the Godement section of SchemeAndStackFoundations Layer 2 is contributed by RankGapsOnThickCrosses | main, and the head of #7685 | main: last unit of Layer 2 is `### 2.26`, no Godement-on-étale section; #7685: `### 2.28 Godement cochains on the small étale site`, added by its commit "RankGapsOnThickCrosses: supplier additions", cited in its own list as used in its 2.1–2.3, 2.7, 2.10; filed §12 names RankGapsOnThickCrosses for it | true | clause added |
| Downstream consumers: 4.16 and 4.17 state `KT(f)`, the torus class and the transfer class | 4.16 (b), 4.17 (a), (b); Part III package 3.10 (b), (c) at 3d10023; merge order | 4.16 (b) is `KT(f)` over any window of any base; 4.17 (a) is the torus class, 4.17 (b) the transfer class; Part III's 3.10 (b), (c) are the same statements for the window of the line; ORDER.txt: FFLT IV at 565, Part III and TransferToTheTorus absent | true as an ownership statement; "where the family states them" would be false at Part III's head, so not used | sentence added |
| 5.14 Needs line | the paragraph before it | "This section is provenance: none of the roadmaps it names is a prerequisite through it" carries the remark; the Needs line now holds only the need | form only | reworded |
| `Suggested.lean` re-wrap | token stream; 19 `#check @name`; line lengths; line-initial keywords | 3272 tokens before = 3272 after, sequence equal; 19 types identical; 0 lines > 100 (was 25); 0 docstring lines starting with `theorem`/`def`/… (was 1) | no statement changed | whitespace only |

## Supplier citations of the changed sections

No Needs line that cites another roadmap was changed. The changed sentences cite these:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | at the head of RankGapsOnThickCrosses (#7685) as §2.28; not on main | yes | resolution along geometric points, acyclicity, δ-functor isomorphism with `Sheaf.H` (*etaleGodement_cohomology*, *etaleGodement_pointSystem*) |
| Scope and ownership | RankGapsOnThickCrosses (named as the contributor, no section cited) | yes, head of #7685 | n/a | its commit adds SchemeAndStackFoundations §§2.27–2.30 |
| Downstream consumers | FunctionFieldLeadingTermsPartIII §3.10 | board package, pull request #48656 at 3d10023 | yes | `### 3.10 The input over the torus`, "Assume the following twelve classes" |
| 5.14 | none (nothing beyond the libraries) | — | — | — |

## Maintainer notes

- **Ownership against open work** was checked against the sibling checkouts the brief gives (RankGapsOnThickCrosses
  at #7685) and the board package of FunctionFieldLeadingTermsPartIII (#48656, read at its head through
  the API).
- **FunctionFieldLeadingTermsPartIII** (board package #48656 at 3d10023) states `KT(f)` and the torus class
  again, for the window of the line, in its 3.10 (b), (c). It also hands the general statement to
  TransferToTheTorus. Under the ownership rule it should cite FunctionFieldLeadingTermsPartIV 4.16 (b)
  and 4.17 (a), which are earlier in the merge order and state the same thing for every window. It also
  says that this part "deduces over every base from this input". That is the formal library's route, not
  a needs edge: no Needs line here cites Part III (5.14 names its §3.10 as provenance, with Needs
  nothing beyond the libraries).
- **Only an open revision defines**: the Godement section on the small étale site, cited by title in 5.12
  (c), on the Needs line of 5.12 and in the unit `additions/godement-sheafh-naturality.md`, exists only at
  the head of RankGapsOnThickCrosses (#7685), as SchemeAndStackFoundations §2.28. That pull request has
  to merge before this roadmap's port applies the unit. When it does, its §§2.27–2.30 take the ids this
  unit and the other §2.27 adders expect, and the unit is renumbered at the port. The overlap report
  lists #7685, #8268 and #8864 for "SchemeAndStackFoundations §2.27". The match comes from this
  package's own unit id, which those heads use for other subjects.
- No name another roadmap cites has changed. No Lean name changed.

## Beyond the filed text

Two sentences: the clause naming RankGapsOnThickCrosses as the contributor of the Godement section
restores what the filed §12 says. The sentence that 4.16 and 4.17 state `KT(f)` and the two classes for
the family is new, a consumer pointer.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §12, Needs of Addition 2 ("RankGapsOnThickCrosses §2, Needs, adds the acyclic Godement resolution along geometric points on the small étale site") | Scope and ownership, bullet on coherent and étale cohomology | reworded: the filed naming of RankGapsOnThickCrosses as the roadmap that brings the section is carried again, as "which RankGapsOnThickCrosses contributes to that layer"; the statements of §12 are unchanged |
| §14 | 5.14 | reworded: Needs line form only ("nothing beyond the libraries"); the statement and its correspondences are unchanged |
