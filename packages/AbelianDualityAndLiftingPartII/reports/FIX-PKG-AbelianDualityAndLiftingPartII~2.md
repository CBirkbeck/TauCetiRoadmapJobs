# FIX-PKG-AbelianDualityAndLiftingPartII~2

Repair of the package after REV-PKG-AbelianDualityAndLiftingPartII. That review has one finding (F01, P1),
one small correction (C01) and one format note (N01). Files changed: `README.md` only, on five *Needs:* lines,
three Dependencies paragraphs and one Conventions bullet. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P1) — not actionable in this package: AbelianDualityAndLifting (Part I) becomes an eligible supplier only when its package is accepted and it reaches content main or a roadmap pull request. That is the board's sequencing, not an edit of this folder; its design is accepted and the board merge order already lists it directly before this roadmap

What changed (old → new). On the *Needs:* lines of 1.1, 1.2, 2.3, 2.4 and 3.5, the clause "the sections of
AbelianDualityAndLifting that the Dependencies of this layer list for this section" is replaced by the sections
themselves in the bare form (`AbelianDualityAndLifting 1.1; AbelianDualityAndLifting 1.2`). The three
Dependencies paragraphs use the same form. The Conventions bullet now describes that form.

**Why no edit here settles the finding.** The finding asks for three things. First, that Part I be made "available
as an eligible supplier before accepting this package". Second, that it be put before Part II. Third, that the
citations be resolved against its actual README, with no duplication of Part I here. The state of each, checked
this round:

- *Placement.* On the board's main branch Part I's design is accepted ("Board: REV-DESIGN-AbelianDualityAndLifting~2
  (accepted)"). The intake then inserted it into `merge-order/ORDER.txt` ("Merge order: insert AbelianDualityAndLifting
  after its last supplier"). There it is line 552, `AbelianDualityAndLifting`, directly before line 553,
  `AbelianDualityAndLiftingPartII`. The worker's local copy of `ORDER.txt`, which this job and the review read, is
  older: it has this roadmap at 552 and no Part I line. So the second request is already met, by the intake, outside
  this folder.
- *Availability.* Part I's package is the open board pull request "[Package] AbelianDualityAndLifting: submission"
  (#48261, branch head 738bf9c86). It is not yet on content main and has no content pull request. Only the board can
  accept that package and open the roadmap pull request. No file this job may edit can do it.
- *No duplication.* The finding itself says "do not silently redirect its citations to a similar roadmap or duplicate
  Part I here". The filed text puts the same material in Part I ("Owned elsewhere: … Part I §1 …"). So stating Part I's
  objects here (the brief's route for a supplier that is a completed roadmap or still in a pull request) is excluded
  twice over, and Part I is neither of those anyway.

**What this package could do, and did.**

(1) *Resolved every Part I citation against Part I's package README* (board branch head 738bf9c86). Each id and
clause matches:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting 1.1 | yes, §1.1 (a) and Part I's Conventions (groups over a base) | yes | commutative groups over `Spec k`, `Spec l` and their points, used in 1.1(c) |
| 1.2 | AbelianDualityAndLifting 1.1 | yes, §1.1 (a), (a3) | yes | abelian schemes; the projective ones are the formal library's |
| 1.2 | AbelianDualityAndLifting 1.2 | yes, §1.2 (b) | yes | the lower bound `rdim_x(A) ≤ h¹(A, O_A)`; `h¹ = dim A` on fibres in the route of (e) |
| 2.3 | AbelianDualityAndLifting 1.1 | yes, Part I's Conventions (Cartesian arrow) and §1.1 | yes | Cartesian arrows along `Spec q` |
| 2.4 | AbelianDualityAndLifting 1.1 | yes, §1.1 (b), (f) | yes | dual pairs; "duality by `P` is faithful"; relative dimension `dim G` of a good group over a field |
| 2.4 | AbelianDualityAndLifting 1.2 | yes, §1.2 | yes | `h¹(A, O_A) = dim A` in (a) step 2 and (d2) |
| 2.4 | AbelianDualityAndLifting 2.4 | yes, §2.4 | yes | the labels (existence), (pair), (swap) and (polar), with the statements used in (c1) and (c2) |
| 3.5 | AbelianDualityAndLifting 1.1 | yes, §1.1 (b) | yes | dual pairs; "a dual pair of projective abelian schemes is a dual pair in the formal library's sense" |
| 3.5 | AbelianDualityAndLifting 2.4 | yes, §2.4 | yes | (existence) and (pair) in (Mod)(field) |
| Conventions | AbelianDualityAndLifting, Conventions, (Rig) | yes, its bullet on instance arguments | yes | `Γ(S, O_S) → Γ(A, O_A)` bijective for every abelian scheme over a locally Noetherian `S`, as this README words it |

Part I's `## Downstream consumers` names this roadmap with exactly these sections: "§§1.1 (a), (b) and (f),
1.2 and 2.4 (existence, pair, polar, swap), and the instance arguments". So no citation needed to change.

(2) *Made those citations readable as section needs.* The finding names the dependency paragraphs at lines 372–376,
573–576 and 816 as relying on Part I. Checking them showed that the content repository's reader did not read them at
all. With the old README in a scratch clone of content main (eb0509922), Part I's package README added as
`TauCetiRoadmap/AbelianDualityAndLifting/`, the two DivisorClasses suppliers at their pull-request heads, and this
README, the content repository's own `check_sections.py --roadmap AbelianDualityAndLiftingPartII` gave 0 findings.
It still gave 0 findings with the bogus id `AbelianDualityAndLifting §§1.1 and 2.97` written into 3.5's
Dependencies. The stated graph (`gen_goals.Closure(...).stated_edges`) had **0** edges from this roadmap to Part I.
The *Needs:* lines only pointed into the Dependencies, and the reader does not follow such a pointer. The signed form
is no fix: the section check at the pins refuses it ("no roadmap has that name") while Part I is only a board
package, as the design repair's eight UNRESOLVED lines showed. The board's form for a supplier that is still a board
package is the bare form, the full name before each id. With it, in the same clone:

| test (scratch clone with Part I's package README) | old README | new README |
|---|---|---|
| stated edges from this roadmap into Part I | 0 | 9: 1.1 → 1.1; 1.2 → 1.1, 1.2; 2.3 → 1.1; 2.4 → 1.1, 1.2, 2.4; 3.5 → 1.1, 2.4 |
| edges from this roadmap to its own sections (Part I's ids 1.1, 1.2, 2.4 are also ids here) | 11 | 11 (the bare Part I ids are not read as own ids) |
| `check_sections.py`, as written | 0 findings | 0 findings |
| `check_sections.py`, with a bogus Part I id in 3.5 | 0 findings (`§2.97` in Dependencies not read) | `UNRESOLVED: …README.md:671: AbelianDualityAndLifting §2.97: not in the README` |
| worker `depgraph.sign_problems` | `[]` | `[]` |
| worker `depgraph.supplier_edges`, Part I lines | 9 lines | 9 lines |

The finding's own recheck is that "each of the missing rows in the supplier table below resolves to the stated
interface and the two order checks still pass". The table above gives those rows, and the checks below give the two
order checks. Part I's ids are now cited so that the section check resolves them against Part I's text as soon as it
can read that text. That last step is the board's to take.

Other places with the same construction: none. The pointer clause occurred only on these five *Needs:* lines, and
the signed Part I ids in statements of dependency only in these three Dependencies paragraphs. Prose citations of
Part I (Conventions, the routes of 1.1, 1.2, 2.4 and 3.5, Scope and ownership, the supplier contract) keep `§`.

## N01 (note) — disputed: the entry the note corrects is not in this package

The package's `sources.toml` at the head the review read (7e5f4c2) and in this round has three entries: OAI26lib,
OAI26TCD and Stacks. It is 56 lines long and has no line 63 and no entry for Maculan (or for BC22). The review says
its sources service "appended two sources", Maculan and BC22, while it checked the native routes. That happened in
the reviewer's working copy, not in this package. The README cites neither work: `grep -i "maculan\|bouthier"`
finds nothing in `README.md`, `Suggested.lean` or `additions/`. So no entry is to be added either, since the rules
on sources take out an entry for a work the roadmap does not cite. Nothing to correct.

C01 (two adders of SchemeAndStackFoundations §§4.26, 4.27, 5.14) was checked and needs no edit. The ids are still
free on content main (eb0509922): its last units there are §1.34, §4.25 and §5.13, and AbelianSchemesAndArithmeticModuli
§A1.9, AdicSpacesPartIV §F1.18 and PadicDifferentialEquationsAndRigidCohomology §RD.3.55 are the last units of the
other layers. The worker's check requires the id that main takes now. As the correction itself says, the second to
merge renumbers its addition and its citations.

## Adversarial pass

No mathematical statement, definition, Check or Lean declaration changed this round. The changed text is the form of
nine supplier citations and one Conventions sentence about that form. Its pass is computed on the dependency graph:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| bare Part I ids on *Needs:*/Dependencies resolve to Part I, not to this roadmap's own 1.1, 1.2, 2.4 | clone with Part I's package README; old vs new README | Part I edges 0 → 9 (targets Part I lines 140, 305, 472 = its §§1.1, 1.2, 2.4); own edges 11 → 11 | resolve to Part I | applied |
| a wrong Part I id is caught | `AbelianDualityAndLifting 2.97` on 3.5's *Needs:* | 1 UNRESOLVED ("not in the README"); with the old form the same bogus id gave 0 | caught | none |
| the bare form is silent while Part I is a board package | the brief's section check at content main | 0 findings | silent | none |
| roadmap-level placement after Part I | depcheck with the board's main `ORDER.txt` vs the worker's copy | 1074 edges (Part I listed, edge counted) vs 1073 (Part I absent); 0 problems both | placed after Part I | none |
| Conventions sentence on the citation form | lines 92–94 against the eight changed statements of dependency | every Part I citation there is `AbelianDualityAndLifting <id>`, every other roadmap's carries `§`/`§§`/`Layer` | sentence true | applied |

## Checks

Elaboration, `lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean` from the content checkout (file
unchanged this round), exit 0:

```text
Suggested.lean:106:8: warning: declaration uses `sorry`
Suggested.lean:120:8: warning: declaration uses `sorry`
Suggested.lean:140:8: warning: declaration uses `sorry`
```

No `TauCeti.*` object file was missing. Binder check: `Suggested.lean` is unchanged, so no new `#check @name` run was
needed. The worker's elaborated signatures list 0 declarations that lost a section binder, and every one of the seven
names still occurs in the README (`readme_identifiers_missing`: `[]`).

Dependency check (the brief's command, after the edits):

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The same check with a scratch copy of the board's main `merge-order/ORDER.txt` (Part I at
552, this roadmap at 553) gives `depcheck: 179 roadmaps, 1074 edges, 0 problem(s)`. The extra edge is this roadmap's
edge to Part I, which the worker's older order file leaves out.

Section check (the brief's command, after the edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The same check before the edits also gave 0 findings, because it never read the Part I citations (F01 above). The
gate's text scans on the new README: `scan_process_residue` `[]`, `scan_private_paths` `[]`.

## Gate failures

None were listed for this round.

## For the maintainer

- **Sign the Part I citations when Part I becomes readable.** Once AbelianDualityAndLifting is in a roadmap pull
  request or on content main, its ids should be signed again on the *Needs:* lines and in the Dependencies
  (`AbelianDualityAndLifting §1.1`, `§§1.1 and 1.2`, `§§1.1, 1.2 and 2.4`, `§§1.1 and 2.4`), and re-tested with a bogus
  id. The section check reads signed citations against an open head. The cited ids are Part I's package ids
  (§§1.1, 1.2, 2.4), the same as its accepted design's.
- **Two adders of AbelianSchemesAndArithmeticModuli §A1.10.** Part I's package (#48261) adds its own §A1.10 ("The
  isomorphism locus of a homomorphism") at the end of the same Layer A1 as this package's §A1.10 ("Rigidity along the
  Jacobson radical and lifting of group laws"). Both carry the id main takes now. The second to merge renumbers its
  addition and its citations. Part I comes first in the merge order, so this package's unit is the likelier to become
  §A1.11 at its port. Its citations in 2.4, its Dependencies, the scope and the supplier contract follow.
- The SchemeAndStackFoundations id collisions of C01 are of the same kind. The overlap report lists the other adders.
- The worker's local `merge-order/ORDER.txt` lags the board's main branch, which has AbelianDualityAndLifting
  directly before this roadmap.
- No name that other roadmaps cite changed. No Lean name changed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (Needs: Part I §1) | 1.1, its *Needs:* line and Layer 1 Dependencies | same; the Part I citation is written `AbelianDualityAndLifting 1.1` (Part I's design and package number filed "Part I §1" as §1.1) |
| §2 (Needs: Part I §§1, 2) | 1.2, its *Needs:* line and Layer 1 Dependencies | same; `AbelianDualityAndLifting 1.1; AbelianDualityAndLifting 1.2` |
| §3 (Part I §1 (Cartesian arrows), through §1) | 2.3, its *Needs:* line and Layer 2 Dependencies | same; `AbelianDualityAndLifting 1.1` |
| §4 (Needs: Part I §§1, 2, 4) | 2.4, its *Needs:* line and Layer 2 Dependencies | same; `AbelianDualityAndLifting 1.1; AbelianDualityAndLifting 1.2; AbelianDualityAndLifting 2.4` (filed Part I §4, the class of the dual, is Part I's §2.4) |
| §5 (Needs: Part I §§1, 4) | 3.5, its *Needs:* line and Layer 3 Dependencies | same; `AbelianDualityAndLifting 1.1; AbelianDualityAndLifting 2.4` |

No statement, status or end goal changed. The filed citations of Part I stay with Part I, under the numbers its
accepted design and its package give them.

## Beyond the filed text

One Conventions sentence (lines 92–94) saying how the Part I sections are cited on the *Needs:* lines and in the
Dependencies. Nothing else.

## Doubts about the filed text

None new.
