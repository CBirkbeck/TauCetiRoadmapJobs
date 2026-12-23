# Repair report: FIX-PKG-TwistedBundlesAndHermitianPencilsPartIII~3

Review settled: REV-PKG-TwistedBundlesAndHermitianPencilsPartIII~2. It has one finding (F01, P2,
re-raising F01 of the previous repair), one small correction (C01) and no format notes. Its tables
call the finding R01.

Files changed: `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md` (*Needs:* lines and
Dependencies paragraphs only). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`,
`design/plan.json` and the three addition units are unchanged.

## F01 (P2) — applied

The previous repair left the citations bare because the section check could not read
TwistedBundlesAndHermitianPencilsPartII. That roadmap now has an open pull request adding its folder
(#7915, head ebd44f1). The section check reads it there, so the reason no longer holds.

Old → new: `TwistedBundlesAndHermitianPencilsPartII 1.2; TwistedBundlesAndHermitianPencilsPartII 3.1`
→ `TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1`. A single id became `§3.1`. The seven ids of
25.1 became one `§§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3` list. No prerequisite was dropped.

Every occurrence was changed, 34 in all:

- **18 on *Needs:* lines.** They sit in 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1.
- **16 in Dependencies paragraphs.** They sit in the Layer 2 and Layer 3 paragraphs.
- **One shorthand.** In the Layer 2 Dependencies, 21.4 said "the same TwistedBundlesAndHermitianPencilsPartII
  and AlgebraicModuliForArithmeticGeometryPartII sections". It now names them:
  `TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, AlgebraicModuliForArithmeticGeometryPartII §0.1`.

`grep "PartII [0-9]"` now finds no bare Part II id in the README. The prose citations in the
Conventions, the routes and `## Exact supplier contracts` already had `§`, and are unchanged.

I checked each cited id at the head of #7915. Each section exists and states what the citing
section uses:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 head, `### 1.2 Sheets and the flag of a cover` | Yes | Clause (a) works over every scheme S. For a cover of ℙ²_S of degree d ≥ 2, the flag lies over π∘p in degree d, D_X → S × ℙ¹ is a cover of degree d, and the corner fibres are covers. |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 head, `### 3.1 Gauges, families and contained sheets` | Yes | Gauges are pairs (L_g, t_g) with a good locus (a). Families have ink and marks (c), and attached sheets are defined in (d). Panel flags and base changes over the good locus are (e)(i)–(iii). |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | same | Yes | Gauge (a): a line bundle with a section, trivialised on the good locus. |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | same | Yes | Families over a base curve (c), base curves (b), and flags over the base (1.2(a)). |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | same | Yes | As for 21.3. |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | same | Yes | Base curves (b) and gauges (a). |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | same | Yes | Families, attachment and (e)(iii), and flags over the base. |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | same | Yes | Families and the good locus of the ink. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | #7915 head, `### 1.1 Covers, books and spectral covers` | Yes | Covers, books and spectral covers over any base. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | #7915 head, `### 2.2 The projection and the positioning` | Yes | Clause (d) holds for every integer p ≥ 2. It gives some e > 0, a sheet of degree p^e + 1, and X_U and D_U smooth with a birational f. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | #7915 head, `### 2.3 The projected sheet` | Yes | The projected spectral sheet A, with ν an isomorphism over a neighbourhood of each corner. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | #7915 head, `### 3.2 The pencil` | Yes | Clause (d) joins two spectral sheets of degree d by a family over ℙ¹_k, at φ = (1 : 0) and ψ = (0 : 1). |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | #7915 head, `### 4.3 The digit lemma, the lattice and the endpoint specification` | Yes | The lattice (b) and the endpoint specification (d)–(e) in degree p^e + 1, with X_S and D_S smooth and the lattice at every ℓ ≠ p. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | as above | Yes | Sheets, flags, and families with panel flags (e)(i)–(ii). |

The `## Downstream consumers` of #7915 lists exactly these uses by TwistedBundlesAndHermitianPencilsPartIII.

The text of #7915 differs from the board design the review read, but only in wording. The section ids
and the clauses cited here are the same.

## Adversarial pass on the changed text

No mathematical statement, hypothesis, Check or example changed. The pass therefore covers the
dependency record that changed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Needs of 20.5, 21.3, 21.4, 23.1 (`§§1.2 and 3.1`) | the section check against #7915 at ebd44f1 | ids 1.2 and 3.1 found in Part II. This roadmap's own ids are 17.1–25.1, so neither can be read as one of them. | 0 UNRESOLVED; the previous round's probe had 18 when the head was unreadable | § restored |
| Needs of 21.1, 22.3, 23.2 (`§3.1`) | same | id 3.1 found | 0 UNRESOLVED | § restored |
| Needs of 25.1 (`§§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3`) | same; headings of #7915 | 7 ids, all are headings of Part II Layers 1–4. Clauses 2.2(d), 3.2(d) and 4.3(b), (d), (e) are present with the hypotheses used. | 0 UNRESOLVED | § restored; 7 items became one list |
| Layer 2 Dependencies, 21.4 | the shorthand "the same … sections" against the 21.4 Needs line | Needs: Part II §§1.2, 3.1 and AlgebraicModuliForArithmeticGeometryPartII §0.1. Dependencies now names the same three. | agree | shorthand spelled out |
| Layer 3 Dependencies, 23.1 / 23.2 / 25.1 | the same Needs lines | Dependencies 23.1 = {§20.5, Part II §§1.2, 3.1, RGTC §1.2}, which equals its Needs. 23.2 = {§§20.1, 20.5, 23.1, Part II §3.1, RGTC §1.2}, which equals its Needs. 25.1 lists 7 Part II ids, and so does its Needs. | agree | § restored |
| Dependency direction | merge order | Part II is earlier than Part III in `ORDER.txt` and is an open pull request that adds a new folder | allowed supplier | none |

## Checks

Elaboration, run from the content checkout:
`lake env lean packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` exited 0 with no
output. Both imports had their object files, so nothing was built. The file declares no named
declaration, so the `#check @name` comparison has nothing to compare. Nothing in it changed.

Dependency check on the final README:

```text
depcheck: 84 roadmaps, 339 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (#7915 at ebd44f1)
sections: 0 finding(s) against 88af0cff5a99 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failure was listed for this round.

## For the maintainer

- **The Part II dependency is now explicit.** It is an open new-roadmap pull request, earlier in the
  merge order, and Part III must merge after it. The Part II ids cited are 1.1, 1.2, 2.2, 2.3, 3.1,
  3.2 and 4.3.
- **C01: no edit; I agree with it.** Main still ends SchemeAndStackFoundations Layer 5 at §5.13, so
  §5.14 is this package's valid id. #6898 and the board package DonaldsonThomasTheoryDictionary also
  add a §5.14. The second to merge renumbers its addition and its citations. §F.2.8 and §A1.17 are
  also still free on main at 88af0cff5.
- **The 21.1 and 21.2 *Needs:* lines still read "SchemeAndStackFoundations Layer 5 (its section on
  dilatations)".** That is the form for an addition not yet applied to its supplier. Their
  Dependencies paragraphs already name §5.14. No finding concerns these lines, and I left them as
  they were.
- **No name that another roadmap cites has changed.** No section id, Lean name or supplier section
  changed.
- **Ownership against open pull requests:** I introduced no construction, so no new check was needed.

## Filed text

The filed text cites Part II by its filed section numbers (§§7, 8, 10–13, 16). The design mapped
these to Part II's ids 1.1–4.3, and earlier reports record that mapping. This round only adds the
section signs. Filed statements and their statuses are untouched.

| filed section | where in the roadmap | how |
|---|---|---|
| §20 | 20.5 *Needs:*; Layer 2 Dependencies | same; filed Part II §§8, 12 cited as TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, now with § signs |
| §21 | 21.1, 21.3, 21.4 *Needs:*; Layer 2 Dependencies | same; filed Part II §§8, 12 → §§1.2, 3.1, now with § signs |
| §22 | 22.3 *Needs:*; Layer 2 Dependencies | same; filed Part II §12 → §3.1, now with § sign |
| §23 | 23.1, 23.2 *Needs:*; Layer 3 Dependencies | same; filed Part II §§8, 12 → §§1.2, 3.1, now with § signs |
| §25 | 25.1 *Needs:*; Layer 3 Dependencies | same; filed Part II §§7, 8, 10(d), 11, 12(d)–(e), 13(d), 16(b), (d)–(e) → §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3, now with § signs |

## Beyond the filed text

None added this round.

## Doubts about the filed text

None new.
