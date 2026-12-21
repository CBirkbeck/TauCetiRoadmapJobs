# Repair report: FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartIII~2

Review answered: REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIII (five findings, F01–F05; no
small corrections or format notes). Files changed: `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`
and `packages/TwistedBundlesAndHermitianPencilsPartIII/design/plan.json`. `sources.toml` is
unchanged: no new source is cited. There is no `Suggested.lean` at the design stage, so there was no
`#check` pass and no Lean was run.

## F01 (P2) — applied

Changed: n > 1 added to the negative controls of 17.4 (elliptic curve, still with n invertible), 17.5
(nodal loop) and 22.1 (two points), each with the n = 1 behaviour stated. The plan tests now say the
same. The pattern was also fixed in the Conventions (i) sign Check (the signs differ only for n ≥ 3)
and in the proper-excision unit's Check (K = ℤ/n, n > 1).

## F02 (P1) — not actionable in this package: the cited sections are to be written by the design of TwistedBundlesAndHermitianPencilsPartII, which is another package, and whether this design waits for it is a board decision

Changed: nothing.

Evidence:
- `packages/TwistedBundlesAndHermitianPencilsPartII/` holds only `filed.md`, `target.md`, `sources.toml` and the TARGET report. It has no `design/`.
- That roadmap is not in `merge-order/ORDER.txt`, has no open pull request, and is not on main.
- `roadmaps resolve` gives "no roadmap TwistedBundlesAndHermitianPencilsPartII on main or in an open pull request".
- The ids cited here are the ones its triage froze, in the alias table D2 of its `target.md`: §7 → §1.1, §8 → §1.2, §10 → §2.2, §11 → §2.3, §12 → §3.1, §13 → §3.2, §16 → §4.3.

No edit here can create those sections. The finding forbids restating Part II's theory here, and so do the principles: an earlier Part is imported, never re-planned.

The board decides one of two things: hold this design until Part II's design is accepted, or accept it against the frozen ids. The signed citations stay, so the 18 UNRESOLVED lines keep the dependency visible.

## F03 (P2) — applied differently

Changed:
- SchemeAndStackFoundations unit id 5.15 → 5.14.
- Prose and contracts cite the units by id: EtaleCohomologyFoundations §F.2.8, SchemeAndStackFoundations §5.14, AdicEtaleGeometry §A1.17.
- Needs lines and Dependencies read "<Supplier> Layer N (its section on …)".
- "Planned" and "the package adds" are gone.
- The 21.1 Dependencies paragraph gained its SchemeAndStackFoundations edge.

Disputed in part: the units are not written to `additions/`, and the plan keeps its `gap:` prerequisites.

Evidence:
1. This lane may edit only `design/README.md`, `design/plan.json` and `sources.toml`; `additions/` is not among them.
2. This job's brief lists the three plan gap entries as "the statements the design planned for suppliers". That is the design-stage record from which the package lane writes `additions/<slug>.md`. The full unit texts are in `gaps[].detail`, and 71 board plans use `gap:` prerequisites in the same way.
3. The filed text files all three as additions to those suppliers ("ECF §F.2.1, with the addition"; "SSF §5.5 with the addition"; "AEG §A1.0.4 … with the addition there"). Stating them here would depart from the filed text.
4. All three suppliers are active roadmaps on main, so the rule makes them additions.

On Needs lines, a §-id that main lacks gives a blocking `UNRESOLVED … not in the README`.

Id against main: SchemeAndStackFoundations Layer 5 ends at §5.13. "5.15.15" occurs only as a Stacks lemma number. Open pull request #6898 (DonaldsonThomasTheoryDictionary, Segre classes) also takes §5.14; the second to merge renumbers its unit and its citations.

## F04 (P2) — applied

Changed:
- 17.5 status: "…; proved in the collection's Lean development" → "the formal library proves the case of positive characteristic, with resolution as a class; the statement here goes beyond it".
- Same pattern in 17.4: "the formal library proves the case of k algebraically closed and the lifting condition of (d)".
- The plan locators of 17.4 and 17.5 say the same.

Evidence:
- `vanish` binds `(pos : 0 < ringChar k)` and `[Resolution.Available]` (OAI26lib, `SurfaceTate/TransportDescent.lean`, extraction line 204). For k = ℂ this asks for 0 < 0.
- `step` binds `[IsAlgClosed k]`, `Over f U` and `[EtExcision]` (extraction lines 112 and 170–173).
- The other "proved" statuses match their declarations: `descend`, `sprout_exists`, `hull_exists`, `eventually_deep` and `travel`.

## F05 (P2) — applied

Changed:
- Conventions (iv) and Scope and ownership now name the filed citation: the resolution statement (R₀), DivisorClassesOnSurfacesOverFiniteFields §5(b), as the formal class.
- They say that the formal library applies it here only in dimension ≤ 1, where it is SchemeAndStackFoundations §4.13, which 17.5 and 19.2 cite.
- They say that (R₀) is otherwise unused and that DivisorClassesOnSurfacesOverFiniteFields is not a supplier.
- The Needs lines are unchanged.

Evidence: the dependency check gives 70 roadmaps and 261 edges, the same as the README before this round against the same main, so no new edge was created.

## Other repair: citations of RankGapsOnThickCrosses §0.2

This was not a finding. The review set these lines aside as false positives because it read RankGapsOnThickCrosses' board design. At the head of that roadmap's open pull request (#7685 at 2ce376f) there is no §0.2, and the section check reported `UNRESOLVED … RankGapsOnThickCrosses §0.2: not in the README` (three lines). At that head, (EB) is its Convention (iii): "stated in SchemeAndStackFoundations §§2.11 and 2.26 and EtaleCohomologyFoundations §F.0.4". Its README says that its conventions keep their numbering so that other roadmaps can cite them.

The facts of (EB) used here (19.2, 22.2) are exactness of finite pushforward and base change of integral pushforward. They are `finite_pushforward_exact` of SchemeAndStackFoundations §2.11 on main.

Changes:
- Every "RankGapsOnThickCrosses §0.2" (Conventions (iv), the Needs of 19.2, 22.2 and 22.4, the Dependencies of Layers 1 and 2, the 22.2 route, the contract) is now "RankGapsOnThickCrosses Conventions (iii)", which is the filed citation.
- SchemeAndStackFoundations §2.11 is added on the Needs and Dependencies of 19.2 and 22.2, and as a new contract bullet.
- In the plan, the 19.2, 22.2 and 22.4 prerequisites are changed to match, and `§0.2` is dropped from the RankGapsOnThickCrosses supplier record.

## Checks

Dependency check (`gate --candidate …/design/README.md --only TwistedBundlesAndHermitianPencilsPartIII --order merge-order/ORDER.txt --content <content>`):

```text
candidate: TwistedBundlesAndHermitianPencilsPartIII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 261 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The README as it was before this round gives the same line against the same main (18fd259); the review's 69/258 was against an older main.

Section check (`gate --sections …/design/README.md --name TwistedBundlesAndHermitianPencilsPartIII --content <content>`), exit status 1:

```text
UNRESOLVED: …/README.md:649: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: …/README.md:649: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:679: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:733: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: …/README.md:733: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:767: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: …/README.md:767: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:841: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:1003: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: …/README.md:1003: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:1040: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:1261: TwistedBundlesAndHermitianPencilsPartII §1.1: no roadmap has that name
UNRESOLVED: …/README.md:1261: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: …/README.md:1261: TwistedBundlesAndHermitianPencilsPartII §2.2: no roadmap has that name
UNRESOLVED: …/README.md:1262: TwistedBundlesAndHermitianPencilsPartII §2.3: no roadmap has that name
UNRESOLVED: …/README.md:1262: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:1262: TwistedBundlesAndHermitianPencilsPartII §3.2: no roadmap has that name
UNRESOLVED: …/README.md:1262: TwistedBundlesAndHermitianPencilsPartII §4.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 18 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(`…` is `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII`.)

All 18 lines are the TwistedBundlesAndHermitianPencilsPartII citations of F02, which remain a defect until that design exists. The three RankGapsOnThickCrosses §0.2 lines are gone, and there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

`signs`: 0 problems.

`roadmaps resolve` leads, each expected:
- TwistedBundlesAndHermitianPencilsPartII §3.1 (F02);
- EtaleCohomologyFoundations §F.2.8 and AdicEtaleGeometry §A1.17: the planned units, not yet on main;
- DivisorClassesOnSurfacesOverFiniteFields §5: the filed citation carried for F05.

No Lean name was flagged.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i) sign Check | n = 1, 2, 3 | −1 ≡ 0, 1, 2 against +1 ≡ 0, 1, 1 | equal for n ≤ 2, differ at n = 3 | "n ≥ 3" added |
| 17.4 elliptic Check | n = 1; n = 2 invertible; n = p, E supersingular | (ℤ/1)² = 0 is hit by 0; (ℤ/2)² has 4 elements, image {0}; H¹(E; ℤ/p) = 0 is hit | needs n > 1 and n invertible | "n > 1 invertible" |
| 17.4 status | k = separable closure of 𝔽_p(t); g = Spec k(t^{1/p}) → Spec k(t) | `step` binds `[IsAlgClosed k]`; g is a universal homeomorphism but the k(t)-point does not lift, so `Over` fails | the README is wider than the declaration | status distinguishes |
| 17.5 nodal Check | n = 1, 2 | H¹(P; ℤ/1) = 0; H¹(P; ℤ/2) = coker((a, b) ↦ (a − b, a − b)) = ℤ/2, pulled back to ℙ¹ it is 0 | the loop is nonzero only for n > 1 | "n > 1" |
| 17.5 status | k = ℂ | binder `0 < ringChar k` becomes 0 < 0, false | the declaration does not apply in characteristic 0 | status distinguishes |
| 22.1 two-point Check | n = 1, 2 | 0 → 0 bijective; ℤ/2 → (ℤ/2)², a ↦ (a, a), image of size 2 < 4 | fails to echo only for n > 1 | "n > 1" |
| proper-excision Check (plan) | K = ℤ/1, ℤ/2; X = 𝔸¹, X′ = Z = {0} | at x̄ = 1: K_x̄ = ℤ/n against (Rg_*g^*K)_x̄ = 0; the cartesian square needs ℤ/n ≅ 0 | refutes only for n > 1 | "K = ℤ/n, n > 1" |
| (EB) via SchemeAndStackFoundations §2.11 | 0 → j_!ℤ/n → ℤ/n → i_*ℤ/n → 0 at x̄ ∈ Z and at x̄ ∉ Z | stalks 0 → 0 → ℤ/n → ℤ/n → 0 and 0 → ℤ/n → ℤ/n → 0 → 0; i finite, so i_* exact with R^q i_* = 0 | the facts used are in §2.11 | Needs and contract cite §2.11 |
| (R₀) in dimension ≤ 1 = SchemeAndStackFoundations §4.13 | nodal cubic; Y = Spec k | normalisation ℙ¹ → Y, regular and an isomorphism off the node; dimension 0: C = Y | §4.13 states regularity, finiteness and the modification; over perfect k, regular = smooth (its regularLocus_eq_smoothLocus) | Scope paragraph |
| SchemeAndStackFoundations id 5.14 | headings of Layer 5 on main; mentions of 5.14 and 5.15 | headings 5.1–5.13; "5.15.15" only as a Stacks lemma number; #6898 also adds 5.14 | next free id is 5.14; second to merge renumbers | 5.15 → 5.14 |
| 17.5 plan test (curves factor) | constant h; nonconstant h : C → nodal P | constant: H¹(point) = 0; nonconstant: C normal and dominant, so h factors through ℙ¹ | loop class vanishes on every curve | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (iv) | RankGapsOnThickCrosses Conventions (iii) | yes (#7685 head) | yes | (EB) package, citable by number |
| Conventions (iv), 19.2, 22.2 | SchemeAndStackFoundations §2.11 | yes (main) | yes | `finite_pushforward_exact` |
| 17.4, 18.2 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8) | layer yes; unit planned | the plan's unit states it | delivered by the package lane |
| 21.1, 21.2, 22.4 | SchemeAndStackFoundations Layer 5 (§5.14) | layer yes; unit planned | the plan's unit states it | id against main |
| 22.4 | AdicEtaleGeometry Layer A1 (§A1.17) | layer yes; unit planned | the plan's unit states it | refines §A1.0.4 |
| 17.5, 19.2, Scope | SchemeAndStackFoundations §4.13 | yes (main) | yes | normalisation of curves |
| Conventions (iv), Scope | DivisorClassesOnSurfacesOverFiniteFields §5(b) | no (board target only) | not a supplier | provenance of the class (R₀) only, prose |
| 19.2, 22.2, 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes (#7685 head) | yes | replaces the absent §0.2 |

## For the maintainer

- F02 is an ordering question, and a re-raise goes to a human. Hold this design for TwistedBundlesAndHermitianPencilsPartII's design (and its place in the merge order), or accept it against Part II's frozen triage ids.
- F03 is the known design-lane staging loop: a design fix cannot write `additions/`. Either accept the design with its three planned units (the text is in `plan.json` `gaps[].detail`, ids §F.2.8, §5.14 and §A1.17), or let this lane write `additions/`.
- Changed id that other texts may cite: the planned SchemeAndStackFoundations dilatation unit is now §5.14, not §5.15. Its collision with #6898's §5.14 is settled by the second-to-merge rule.
- Every RankGapsOnThickCrosses §0.2 citation is gone. Other designs of the series that cite RankGapsOnThickCrosses §0.2 will break the same way.

## Beyond the filed text

- SchemeAndStackFoundations §2.11 as the cited home of the (EB) facts used, beside the filed RankGapsOnThickCrosses Conventions (iii).
- The n ≥ 3 and n > 1 qualifications of Checks.
- The status sentences of 17.4 and 17.5 naming the case that the formal library proves.

## Doubts about the filed text

- DivisorClassesOnSurfacesOverFiniteFields §5(b) is carried as filed, but no readable text of that roadmap has such a section. Its triage (`packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, the "R. Records" item and its alias table) maps filed §5 to its records of (R) and (R) ⇒ (R₀). Its design is not readable from this checkout, so the citation could not be followed to a newer name.

## Filed text

| filed section | where in the roadmap | verdict |
|---|---|---|
| Owned elsewhere: DivisorClassesOnSurfacesOverFiniteFields §5(b) (R₀) | Conventions (iv); Scope and ownership; SchemeAndStackFoundations contract | cited: as the home of the class (R₀); the case used, dimension ≤ 1, is SchemeAndStackFoundations §4.13 on the Needs lines. Previously NOT CARRIED (F05) |
| Conventions (iv), "(R₀) of DCS §5(b), used here only on schemes of dimension ≤ 1" | Conventions (iv) | reworded; the citation carried (F05) |
| Owned elsewhere and Conventions (iv): RankGapsOnThickCrosses Conventions (iii), the class (EB) | Conventions (iv); contracts | same: carried as filed. It had been read as "§0.2 and Conventions (iii)", and §0.2 does not exist at that roadmap's head |
| §18 Needs, the addition (proper excision) | EtaleCohomologyFoundations §F.2.8 (plan unit), cited from 17.4 and 18.2 | same statement; cited by id in prose and by "Layer EC.4 (its section on proper excision)" on Needs lines |
| §18 route, Steps A and B | 17.4 and 17.5 | moved as before; statements unchanged. Their statuses now name the case that the formal library proves (F04); the filed §18 status stays on 18.1 |
| §19 Needs: DCS §5(b) and RGTC Conventions (iii) | 19.2 Needs, Conventions (iv), Scope | cited: DCS §5(b) in prose as the home of (R₀); RankGapsOnThickCrosses Conventions (iii) same as filed; SchemeAndStackFoundations §2.11 added |
| §21 Needs, SSF §5.5 with the addition | SchemeAndStackFoundations §5.14 (plan unit), cited from 21.1, 21.2 and 22.4 | same statement; id 5.15 → 5.14 against main (F03) |
| §22 Needs: RGTC Conventions (iii); the AEG addition | 22.2 and 22.4 Needs; AdicEtaleGeometry §A1.17 (plan unit) | same as filed; cited by id in prose |
