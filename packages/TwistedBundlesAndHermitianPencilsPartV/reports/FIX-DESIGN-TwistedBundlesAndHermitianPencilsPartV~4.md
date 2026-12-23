# FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartV~4

This round repairs the review REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV~3 of the design at
head f9f7c39. Three files changed: `packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md`,
`design/plan.json` and `sources.toml`. The one finding is applied. All four small corrections are
applied. The format note asks for no change to the text; it is recorded for the maintainer below.

## F01 (P2) — applied

The review names this finding F01 in its list and R01 in its body.

- **11.2(b).** It now asserts Comp(k) and its geometric form for every algebraically closed k.
- **Route.** Extract(k) (Part IV Conventions (v)) holds: clauses (i)–(iv) are
  RankTestsAndBlockApproximationPartII §§4.1–4.4, and clause (v) is §6.4, since k is infinite. Part IV
  §12.1 derives Comp(k) from the three endpoint statements and Extract(k), and the geometric form from
  Comp(k).
- **Needs, Dependencies and contracts** now cite these.

**What I checked.**

- Part IV's design at board commit 506968a, which is the latest head on the board:
  - §12.1 proves "if Avail(k), PushGood(k), DilateVanish(k) and Extract(k) hold, then Comp(k)", and
    separately "Comp(k) implies its geometric form".
  - Conventions (v) defines Extract(k) as clauses (i)–(v), which are RankTestsAndBlockApproximationPartII
    §§4.1, 4.2, 4.3, 4.4 and 6.4 read over k.
- RankTestsAndBlockApproximationPartII's design at its latest board head 9e41f61 (round 15). The ids are
  the same as at the 585946f the review read.
  - §§4.1–4.4 hold "over every field".
  - §6.4 gives an extractor "if #k ≥ 2d, in particular if k is infinite".
- In the formal library, Carrier.Compression.functionBSD takes Coding.Extraction.functionBSD, the three
  endpoint terms and Gabber.functionBSD (Assembly/TateSurface.lean, lines 156–163 of the worker's
  extraction, `OAI26lib` text of that file). Gabber is Part IV's common rank (§7.2), which Part IV proves
  itself, so it is no hypothesis of §12.1.

**Pattern: other places that said compression rests on three statements.**

- The Summary: the endpoint sentence, and the paragraph placing the roadmap, which now names
  RankTestsAndBlockApproximationPartII.
- The Layer 3 opening.
- 11.2(a): "three named statements" becomes "three endpoint statements", since Part IV now has four
  named statements.
- Scope and ownership: the Part IV bullet, a new RankTestsAndBlockApproximationPartII bullet, and "What
  this roadmap does not assert".
- The Part IV contract: Conventions (v) and §12.1.
- A new contract, `### From TauCetiRoadmap.RankTestsAndBlockApproximationPartII`.
- 12.2: "as compression asks" now says that it is the geometric form that asks for U.X smooth.
- plan.json: the summary, the Part IV supplier entry, a new supplier entry, and the 11.2 statement,
  locator and prerequisites.
- 12.2–12.4 keep "given the compression statement" as filed. 11.2(b) now discharges that input in the
  form they use.

**Rule against suppliers not on main.** The review's second option was to state 11.2(b) "given
Extract(k)". I did not take it: it would make a headline of the Summary conditional, and the extraction
statement is proved at the cited sections. RankTestsAndBlockApproximationPartII is a supplier of Part IV
(see Part IV Conventions (v)). So the new edge follows the existing direction of supply, and it closes
no cycle: RankTestsAndBlockApproximationPartII cites only RankTestsAndBlockApproximation,
DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals.

## Small corrections and format notes

- **C01 (applied).**
  - DivisorClassesOnSurfacesOverFiniteFields is now an open roadmap, #8015 at head c50e9ee. These
    places change from "planned … is to state/record":
    - the Summary;
    - the Downstream consumers, now citing its §§9.1, 10.3, 10.5, 10.7 and 10.8;
    - the formal-route paragraph.
  - That paragraph now gives the seven-input route to the formal library (Assembly/TateSurface.lean). It
    names DivisorClassesOnSurfacesOverFiniteFields §9.1, which derives the surface statement from the
    planar input and the joints of §§7.3, 8.4 and 8.5.
  - "Not discharged here" now names those three joints.
  - In plan.json, the summary and the consumer entry change in the same way.
  - I confirmed that DivisorClassesOnSurfacesOverFiniteFields is not read as a supplier: the
    `depgraph.supplier_edges` of the edited README have no edge to it.
- **C02 (applied).** In OAI26TCD, display (12.1) sits at line 2823 of the worker's extraction. The
  heading of 12.1 comes at line 2831, and page 57 starts at line 2834, so the display is on p. 56. The
  text now reads "The scales of display (12.1), in the opening of §12 (p. 56)", in the README and in the
  `sources.toml` locator.
- **C03 (applied).** SchemeAndStackFoundations §0.26 on main (`frobenius_factors_through_universalHomeomorphism`)
  makes some power of F_X factor through a finite universal homeomorphism g : Y → X of 𝔽_p-schemes of
  finite type.
  - Scope and ownership now says how the planned section on Frobenius through a thickening differs: it
    holds on every scheme, gives the exact exponent a, and has an affine factor with ρ∘i = F_a^Z.
    1.1(ii) and 1.2 need this for j ≤ p^a.
  - The same clause is in the SchemeAndStackFoundations additions bullet and in the plan's
    `frobenius-through-a-thickening` detail, from which the package writes the unit.
  - The sentence I changed made a sweeping claim, "No roadmap on the main branch, in an open roadmap pull
    request or among the board's packages states …". Following the rule for sentences a repair changes,
    it now lists the general sections the roadmap adds and no longer claims anything about the rest of
    the project.
- **C04 (applied).** Conventions (viii) now says that the acceptance test states no theorem. Every
  headline of the Summary is stated on panels, paths, dilated families, Gerb(X) or boards, and none of
  these is at the pins: there is no `Panel` or `Gerb` in the pinned Tau Ceti. The docstring names what
  each headline lacks.
  - The reviewer asked about 0.1: it is not a headline of the Summary, so the acceptance test does not
    state it, and the README keeps it as a target.
- **N01 (no change).** The SchemeAndStackFoundations additions here are cited by title ("Layer N (its
  section on …)"), never by id. So whichever addition merges second renumbers its own id, and the
  citations here still hold.

## Checks

**Dependency check** (`gate --candidate … --only TwistedBundlesAndHermitianPencilsPartV`):

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 85 roadmaps, 346 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The README at f9f7c39 gives the same counts in the same run.

**Section check** (`gate --sections … --name TwistedBundlesAndHermitianPencilsPartV`): 37 findings,
every one `UNRESOLVED: … no roadmap has that name`.

- 23 are for TwistedBundlesAndHermitianPencilsPartIV, a board design only. Round 1 settled these as not
  actionable here.
- 11 are for TwistedBundlesAndHermitianPencilsPartIII, a board package only.
- 3 are new, for RankTestsAndBlockApproximationPartII, a board design only. They are on README line 1069
  (§4.1, §4.4, §6.4); the range 4.1–4.4 is read by its two ends.

Grouped by README line ("PartIII", "PartIV" and "RTBA-II" abbreviate the three names):

```
277: PartIII §20.1 (1.1)                316: PartIII §20.1 (1.2)
382: PartIV §1.1, §1.2, §3.1 (3.1)      383: PartIII §20.1 (3.1)
458: PartIV §3.2 (4.1)                  459: PartIII §20.2 (4.1)
649: PartIV §2.2 (7.3)                  726: PartIII §20.1 (8.3)
778: PartIV §2.1, §2.2, §2.3 (8.4)      980: PartIV §1.1, §2.1 (10.3)
1020: PartIV §2.4 (11.1)
1066: PartIV §0.3, §12.1, §2.4, §3.1, §3.2 (11.2)    1067: PartIII §24.1, §24.2 (11.2)
1069: RTBA-II §4.1, §4.4, §6.4 (11.2)
1131: PartIV §0.3, §0.4, §0.7 (12.1)
1171: PartIII §24.1, §24.2 and PartIV §0.3, §12.1 (12.2)
1205: PartIII §25.1 and PartIV §12.1 (12.3)
1236: PartIII §25.1 and PartIV §12.1 (12.4)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankGapsOnThickCrossesPartII (#7710 at 8de18a3); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 37 finding(s) against 48ef728b06c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

At first the new citation produced no line. My first Summary wording, "…RankTestsAndBlockApproximationPartII,
Part IV derives …", made the content repository's reader take that name for a source key: it reads "Part"
as a locator (`unknown_names` in gen_umbrella.py). That would have dropped the edge without a trace. I
reworded the Summary, and the three lines then appeared as they should.

**Further checks.**

- `roadmaps resolve` gives three leads: line 80 (Part IV §1.1), line 277 (Part III §20.1) and line 1059
  (RankTestsAndBlockApproximationPartII §§4.1). All three are the board-only suppliers above.
  DivisorClassesOnSurfacesOverFiniteFields §§7.3–10.8 resolve at #8015, and SchemeAndStackFoundations
  §0.26 resolves on main.
- `depgraph.supplier_edges` of the edited README gives an edge to RankTestsAndBlockApproximationPartII
  (lines 1065, 1086, 1478) and none to DivisorClassesOnSurfacesOverFiniteFields.
- Plan: `validate_plan` gives `[]`. `design_summary` gives "5 layers, 26 targets, 29 tests, 6 gaps (6 for
  suppliers)".
- There is no Suggested.lean at the design stage, so no elaboration, `#check @name` comparison or import
  check was run.
- The brief listed no gate failures.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 11.2(b), Extract(k) for k algebraically closed | k = 𝔽̄_p, d = 1, 2, 10⁶; k = 𝔽₂, d = 2 | §6.4 asks #k ≥ 2d: ∞ ≥ 2, 4, 2·10⁶; for 𝔽₂, 2 < 4, so no extractor is claimed. §§4.1–4.4 hold over every field; the rank-0 code is good of rank 0 (§4.1 Check) | holds for algebraically closed k; the hypothesis is used by clause (v) | route written |
| 11.2(b), Comp(k) | the hypotheses of Part IV §12.1 | Avail(k): 11.1, k algebraically closed. PushGood(k): 3.1, as k is perfect. DilateVanish(k): 4.1, perfect. Extract(k): above | all four supplied | F01 |
| 11.2(b), geometric form | n = 1; U.X not smooth | n = 1: one calm twisted bundle of charge 1, and A does not depend on n. U.X not smooth: only Comp(k) is claimed, not the geometric form | holds as stated; U.X smooth only in the geometric form | statement split |
| 11.2 Locator, compression term | TateSurface.lean, lines 156–163 | 5 arguments: Extraction, PushGood, DilateVanish, Available, Gabber (= Part IV §7.2 common rank) | "the four before it and … the common rank" is right | Locator |
| 12.2 remark | the board's panel | the Layer 4 opening has X and D smooth over k, so U.X is smooth and the geometric form applies | holds | wording |
| Scope, §0.26 versus the added section | Y = Spec 𝔽₂[τ]/(τ³), Z = Spec 𝔽₂; a = 0; Y = Spec 𝔽₂(t)[τ]/(τ²) | (gτ)^(2^a) = g^(2^a)τ^(2^a): zero for a ≥ 2, but τ² ≠ 0 for a = 1, so a = 2 is exact (§0.26 gives only "some power"). a = 0 forces I = 0 and ρ = id. 𝔽₂(t) is not of finite type over 𝔽₂, so §0.26 does not apply, while the added section does with a = 1 | differs as stated | C03 |
| Conventions (viii) | each Summary headline | carriers: panels (RankGapsOnThickCrosses §1.2), paths and dilated families (Part III §§20.1–20.2), Gerb(X) (RankGapsOnThickCrosses §2.2), boards (§1.3), compressed families (RankGapsOnThickCrossesPartII §15.2); grep of the pinned Tau Ceti for `structure Panel` and `def Gerb` returns nothing | none statable | C04 |
| Comparison, display (12.1) | OAI26TCD lines 2823–2834 | J = Q, (Pd)² ≤ Q < q(Pd)², Q ≤ m < ℓQ, L = Q², m a power of ℓ with m ∣ n for large t; the display precedes the 12.1 heading; p. 56 | the bullet's content is right; the locator is corrected | C02 |
| Downstream consumers | DivisorClassesOnSurfacesOverFiniteFields at c50e9ee | §9.1 given (P′)_p and J6–J8; §§10.3 and 10.5 given SurfaceTate(p) for every p; §10.8 given (P_L), (R), §10.7(a)–(b) | "given named inputs" holds for each | C01 |
| Formal route | TateSurface.lean, lines 214–243 | the Exclusion term has 7 arguments; Mu.SurfaceStrong takes the Exclusion term among its 11 arguments | the attribution to the formal library is right | C01 |

## Filed text

| filed section | where | status |
|---|---|---|
| §12(b) | 12.2 | same: the filed statement is unchanged; only the README's remark after it now says that the geometric form asks for U.X smooth (F01 pattern) |
| §13(a) | Scope and ownership, the formal route | corrected: C01. Filed: "DivisorClassesOnSurfacesOverFiniteFields §11 records the formal route …; Not discharged: DCS §§6–8 as written". Now the seven-input route is the formal library's, and DivisorClassesOnSurfacesOverFiniteFields is cited at the ids its text has: §9.1 and the joints §§7.3, 8.4, 8.5 |
| §13(b)(i) | Comparison with the manuscript, first bullet | same as filed ("Scales (12.1)"); the README's slip "§12.1, display (12.1)" is corrected to the opening of §12 (C02) |
| Why it matters (end goal) | Summary | reworded: the end goals are stated, given named inputs, by DivisorClassesOnSurfacesOverFiniteFields, an open roadmap (C01) |

## Beyond the filed text

- 11.2(b) now states Comp(k) of Part IV §12.1 together with its geometric form. 11.2 as a whole was
  already an addition.
- RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 are a new supplier of 11.2, with a contract and
  a Scope bullet.
- Scope and ownership now has the clause comparing the added section with SchemeAndStackFoundations
  §0.26.

## Doubts about the filed text

- Filed §13(a) cites DivisorClassesOnSurfacesOverFiniteFields §§6–8 and 11. At its open head that roadmap
  has no §11, and no section of it speaks of a strong form, an exclusion statement or seven inputs. The
  filed ids belonged to an earlier plan of it. Its joints are now §§7.3, 8.4 and 8.5, used by §9.1.
  Corrected under C01 as above.

## For the maintainer

- **New supplier.** RankTestsAndBlockApproximationPartII is a board design only: it is not in the merge
  order and has no content pull request.
  - It adds 3 UNRESOLVED lines to the section check, as the review foresaw.
  - It already supplies TwistedBundlesAndHermitianPencilsPartIV, so whatever places Part IV places this
    roadmap after it.
  - Its design is still under review (round 15 at 9e41f61). The ids cited (§§4.1–4.4, 6.4) are the same
    at 585946f and at 9e41f61.
- **Part IV.** Its design was read at 506968a (round 3), the latest head on any board clone.
  - Its §12.1 now carries Extract(k), and this design follows that.
  - If Part IV renames Conventions (v) or §12.1, the citations here follow.
- **No new construction.** This round adds none: Extract(k) is defined by Part IV and proved by
  RankTestsAndBlockApproximationPartII, and both are cited. So no new ownership question arises.
- **Names other roadmaps cite.** No id of this roadmap changed.
