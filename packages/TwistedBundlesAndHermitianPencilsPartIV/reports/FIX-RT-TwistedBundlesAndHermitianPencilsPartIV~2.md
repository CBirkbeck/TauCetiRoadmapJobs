# FIX-RT-TwistedBundlesAndHermitianPencilsPartIV~2

This is the repair after red-team round 2 on the board's pull request. There were two passes:

- RT-TwistedBundlesAndHermitianPencilsPartIV~2a (needs_changes): one finding, F01 (P1, re-raised);
  one small correction, C01; one format note, N01.
- RT-TwistedBundlesAndHermitianPencilsPartIV~2b (accepted): no finding; format notes N01–N03.

~2a/N01 and ~2b/N01 (the shared addition ids) are the same point, settled once below.

## RT-TwistedBundlesAndHermitianPencilsPartIV~2a/F01 (P1) — not actionable in this package: the supplier is a board package outside this branch's merge order; holding for it is a staging decision, and restating it would plan a filed supplier twice

The finding re-raises ~1a/F01, which FIX-RT~1 marked not actionable. By the brief, a re-raised finding
is for a human to decide, not another round. The facts are brought up to date here.

**On this branch (as ~2a says).**
- `merge-order/ORDER.txt` has no line for RankTestsAndBlockApproximationPartII. RankTestsAndBlockApproximation
  is at line 526 and this roadmap at line 533.
- `packages/RankTestsAndBlockApproximationPartII/` holds a target, `sources.toml` and reports.
- `roadmaps resolve` finds that roadmap neither on main nor in an open pull request.

**On the board (as ~2b says, and ~2a missed).**
- The supplier now has a package on its own board branch, `PKG-RankTestsAndBlockApproximationPartII`
  (head 68c7fc7, after its FIX-PKG~2).
- At that head, its `ORDER.txt` lists it at line 527, before this roadmap (line 534).
- Its README has every id cited here: 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5.
- Its Downstream consumers name this roadmap: "It uses 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5".
- The sentence at README Conventions (v) that ~2a calls unwitnessed is borne out there:
  - "that roadmap proves (i)–(iv) over every field": its Layer 4 opens with "Every statement holds
    over every field".
  - "(v) over every field with at least 2d elements": its §6.4 proves `exists_extractor` for #k ≥ 2d.
- Its §3.1 setups have P = b², m = hP, B = LP, s = (h + 6)P, as Conventions (v) here says. Its §3.5
  extractor has the five properties used here.

**Signed citations.** I re-measured on a scratch copy with the 60 citations of that roadmap signed.
The section check gives 30 findings, each of the form `UNRESOLVED: … RankTestsAndBlockApproximationPartII
§3.1: no roadmap has that name`. The README as it stands gives 0. So the signs stay off until that
roadmap is on main or in a content pull request, as ~2b/N02 says. They go on at the port at the
latest; its package keeps the cited numbers.

**Why no edit settles it.** The two repairs available are the same as in round 1:
- **Holding the package.** This is a merge-order and staging decision outside this folder. ~2a itself
  says "Smallest repair: none inside this folder".
- **Restating corners, codes, goodness and extractors here.** This would give objects two owners.
  The filed text names RankTestsAndBlockApproximationPartII as their owner ("Owned elsewhere …
  RankTestsAndBlockApproximationPartII (RT II)"), and citations as filed are carried as filed.

The mathematics of this roadmap needs no change, as ~2a also says.

## Small corrections and format notes

None is disputed. They are applied as follows.

- **~2a/C01 (12.2 route).** Old: "(which RankTestsAndBlockApproximationPartII §6.4 proves for every
  infinite field)". New: "… proves for every field with at least 2d elements, in particular for k,
  which is infinite)". This matches that package's §6.4 (#k ≥ 2d). Conventions (v) and the contract
  for §6.4 already said "at least 2d elements"; the three places now agree. No other place states
  what §6.4 needs. Line 1899's "over an infinite field" is about RankGapsOnThickCrossesPartII §2.6d
  and is right, as ~2a notes.
- **~2a/N01 = ~2b/N01 (shared ids).** No edit. SchemeAndStackFoundations §2.26 and
  HeightsRationalPointsAndObstructions §2.30 are the next free ids on main, as the unit rule
  requires. Whichever adder merges second renumbers its addition and its citations.
- **~2b/N02 (unsigned citations of RankTestsAndBlockApproximationPartII).** No edit now. The note
  itself places the repair at the port. The measurement under F01 shows why the signs cannot go on
  yet.
- **~2b/N03 (needs of 0.1; contract user lists).** Applied, and the same omission repaired wherever
  it occurs:
  - 0.1's `*Needs:*` line and its Dependencies sentence gain RankGapsOnThickCrosses §2.7. 0.1's
    statement fixes its sign "in the conventions of RankGapsOnThickCrosses §§2.2 and 2.7", and its
    third Check takes [g] = −1 mod n from the Checks of §2.7. The RankGapsOnThickCrosses contract for
    §2.7 now lists 0.1.
  - SchemeAndStackFoundations contract:
    - §0.29 gains 7.1 (on 7.1's needs line);
    - §3.3 gains 3.2 and 5.2 (on their needs lines);
    - the Frobenius section of Layer 0 gains 3.2 (on 3.2's needs line), which the note did not list.
  - **The same pattern elsewhere.** I swept every section mechanically for a supplier section cited
    in its statement or route but missing from its needs line, and compared every contract user list
    with the needs lines.
    - 0.4: its statement cites RankGapsOnThickCrosses §2.2 (generic lines). The section is added to
      its needs and to its Dependencies sentence.
    - 12.2: its statement uses "compressed of degree A (RankGapsOnThickCrossesPartII §15.2)" and
      "deformation data D". Its route uses that D gives R_S smooth of relative dimension 2, S.X and
      D_S smooth, and the L_j trivial along D_S. That is TwistedBundlesAndHermitianPencilsPartIII
      §24.1. Both sections are added to its needs and its Dependencies sentence. The contracts
      already listed 12.2 as a user of both.
    - TwistedBundlesAndHermitianPencilsPartIII contract: 7.4 is added to the users of §§20.2, 20.4
      and 24.1 (7.4's needs line cites all three).
    - RankGapsOnThickCrosses contract, §§2.1–2.3: "(Layers 0 and 3)" → "(Layers 0, 1, 3 and 4)".
      Sections 2.2 and 2.3 (Layer 1) and 10.3–10.5 (Layer 4) cite §2.2 or §2.3.
    - Left as they are:
      - supplier sections named only in a Check (0.3 and RankGapsOnThickCrosses §1.1; 7.5 and §2.7(iii));
      - a terminological remark (2.1 and RankTestsAndBlockApproximation §1.1);
      - the formal library's own route (0.4 and TwistedBundlesAndHermitianPencils §3.1).
      None is a prerequisite of a statement or a route.

## Suggested.lean

No declaration was added or changed. One docstring line is rewrapped: "… exactly when its / class is
the Kummer class …" → "… exactly when / its class is the Kummer class …".

The reason is a tooling problem. A docstring line that began with the word `class` was read by the
worker's signature extractor as a declaration `class is`. It then appended `#check @is`, and the
elaboration failed with "Unknown identifier `is`" (scratch `signatures.md`). No line of the file now
begins with a declaration keyword.

## The adversarial pass on what changed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.2, clause (v) of Extract(k) | k algebraically closed of characteristic p; d = 2; finite k as the wrong variant | an algebraically closed k is infinite (for k = {a₁, …, a_N}, ∏(X − a_i) + 1 has no root), so #k = ∞ ≥ 2d for every d ≥ 2 (panels: d ≥ 2, RankGapsOnThickCrosses §1.2). Over 𝔽₂ with d = 2, 2 < 4 and §6.4 gives nothing, but 12.2 excludes it | holds; Conventions (v), the §6.4 contract and 12.2 now state the same hypothesis | wording |
| 0.1 needs §2.7 | ℙ¹, n = 2 and n = 3 | RankGapsOnThickCrosses §2.7 "Class sign": [curv S] = −1 mod n for n > 1. n = 2: −1 ≡ 1, so the sign is not seen; n = 3: −1 ≡ 2 ≢ 1, so ζ(c) = g⁻¹ is pinned. 0.1's Check asks n ≥ 3, consistently | citation resolves; no cycle (section check: 0) | needs, Dependencies, contract |
| 0.4 needs §2.2 | X = Spec ℝ, n = 2 (outside 0.4: ℝ is not algebraically closed); X = 𝔸¹ over k̄ | "has a generic line" is defined at RankGapsOnThickCrosses §2.2 for X irreducible with generic point η; 𝔸¹ is integral, so the hypothesis of 0.4 has a meaning | citation resolves; 0.7 already needs §2.2, so there is no new supplier edge | needs, Dependencies |
| 12.2 needs Part III §24.1, Part II §15.2 | data of 24.1's Check: A = S = U, ν = id, product path, m = 0 | Part III §24.1 at its open head: S.X and D_S smooth, R_S of relative dimension 2, L_i with L_i ⊗ O_(D_S) ≅ O_(D_S). With m = 0 there are no L_j, as availability in 12.2's route allows. RankGapsOnThickCrossesPartII §15.2 defines "compressed of degree c" | citations resolve; no cycle | needs, Dependencies |
| contract user lists | needs lines of all 46 sections | §0.29: Conventions (iii), 2.3, 3.1, 7.1, 9.3. §3.3: Conventions (ii), 3.2, 5.2, 8.4. Frobenius section: Conventions (iii), 2.3, 3.1, 3.2, 7.1, 8.1, 10.3. §2.7: 0.1, 0.2, 0.5, 0.6, 0.7. Part III §20.2: 3.2, 7.3, 7.4, 8.1, 8.2; §20.4: 7.3, 7.4, 8.2, 8.4; §24.1: 7.3, 7.4, 9.3, 12.1, 12.2 | every user on a needs line is now listed | lists |

No definition, statement, Check or worked example changed meaning, so nothing needed recomputing. The
12.2 Check "Uses of the extraction statement" still lists clause (v) in 12.2 and agrees with the
amended route.

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §2.7 | open head 0eaa575 | yes: the gerbe 𝒢_g, its class and the "Class sign" Check, [g] = −1 mod n on ℙ¹ | added |
| 0.4 | RankGapsOnThickCrosses §2.2 | open head 0eaa575 | yes: "g has a generic line" for X irreducible | added |
| 12.2 | RankGapsOnThickCrossesPartII §15.2 | open head ba2c7a7 | yes: families compressed of degree c | added |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | open head 0f6964b | yes: deformation data with S.X and D_S smooth, R_S smooth of relative dimension 2, L_i trivial on D_S | added |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | board package branch, head 68c7fc7 | yes: an extractor exists for #k ≥ 2d | wording of the route only; unsigned, as under F01 |

## Checks

**Elaboration.** `lake env lean packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` was
run from the content checkout. It exits 0 with no message. No Tau Ceti module needed building. The
file declares nothing, so the `#check @name` comparison had no declaration to compare, and nothing
changed for it.

**Dependency check:**

    depcheck: 89 roadmaps, 379 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The totals differ from round 2's "91 roadmaps, 383
edges", but the README before this round's edits gives the same 89/379 against today's content
checkout (45ea228). So the difference comes from the tool's data, not from these edits.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
    sections: 0 finding(s) against 45ea228d0393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round.

## Sources

No source was added and none was read anew. `sources.toml` is unchanged, and no
`needs-references.toml` was written.

## Ownership

No construction was added. The edits are needs lines, contract user lists, one route sentence and
one docstring rewrap. Ownership against the open pull requests listed in the brief is unchanged from
round 2.

## For the maintainer

- **F01 is for a person.** RankTestsAndBlockApproximationPartII has a package on its own board
  branch, with a merge-order line above this roadmap at that head. Whether this package waits for it
  is a staging decision. When that roadmap reaches a content pull request (at the port at the
  latest), sign its 60 citations here (`RankTestsAndBlockApproximationPartII §3.1`, `§§…` for lists)
  and rerun the section check.
- **Shared ids.** SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30
  are also added by other open pull requests and board packages. Whichever merges second renumbers
  its addition and its citations.
- **No name that other roadmaps cite changed.** Section ids and headings are unchanged. The needs of
  0.1, 0.4 and 12.2 gained supplier sections that their statements already cited.

## Beyond the filed text

- Needs-line entries: RankGapsOnThickCrosses §2.7 in 0.1, RankGapsOnThickCrosses §2.2 in 0.4,
  RankGapsOnThickCrossesPartII §15.2 and TwistedBundlesAndHermitianPencilsPartIII §24.1 in 12.2.
- Completed user lists in the supplier contracts.
- The hypothesis "#k ≥ 2d" named in the route of 12.2.

## Filed text

| filed section | in the roadmap | result |
|---|---|---|
| §12 | 12.2 (route, `*Needs:*`, Dependencies) | same statement; the route names §6.4's hypothesis #k ≥ 2d; needs gain RankGapsOnThickCrossesPartII §15.2 and TwistedBundlesAndHermitianPencilsPartIII §24.1, both of which the filed "Owned elsewhere" names |
| Part I §6, carried as Layer 0 | 0.1 and 0.4 (`*Needs:*`, Dependencies) | same statements; needs gain RankGapsOnThickCrosses §§2.7 and 2.2, already cited in their statements |
| "Owned elsewhere" (scope paragraph) | `## Exact supplier contracts` | same suppliers and sections; user lists completed |
