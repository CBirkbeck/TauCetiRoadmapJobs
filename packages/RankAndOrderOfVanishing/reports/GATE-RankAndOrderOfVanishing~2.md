# GATE-RankAndOrderOfVanishing~2: answers to human review

Pull request #7620, roadmap `TauCetiRoadmap/RankAndOrderOfVanishing/`, head before this round `56a4ac7`,
repair commit `12317da74`. One comment was answered: `comment-7960484111`. It makes one request (one
item in `## Downstream consumers` with three clauses), numbered H01.

## H01 (CBirkbeck) — applied differently

`TauCetiRoadmap/RankAndOrderOfVanishing/README.md` lines 903–908 add one new item to `## Downstream consumers`
(nothing was there → new item). It says that proofs of the joint statements of 5.3 and 5.4 give,
through Layer 6, the rank equality of 6.3 (b) (`RI`, `HM` and the weak predicate for every elliptic
curve over `ℚ`). It says that ArithmeticTensorProductFormula names that equality as one of the three
results its programme ends in, given the inputs that programme names, and that the prime count `P(σ)`
of 4.1 with its clause (b) is used by PressureLawsAndTaggedPackets. It ends by saying that this roadmap
relies on neither. The first and third clauses of the request are carried as asked. The clause "the
roadmaps of that family, among them the two named above, take that equality as an end goal" is
carried roadmap by roadmap, for these reasons:

- PressureLawsAndTaggedPackets, at its pull request's head (`4300cfd8`), does not take the rank
  equality as an end goal. Its `**Summary.**` (README lines 3–4) aims at the zeros of Dedekind zeta
  functions. Its README names neither the rank of an elliptic curve nor the conjecture of Birch and
  Swinnerton-Dyer (a case-insensitive search for "rank", "Birch" and "elliptic" finds only this
  roadmap's name, the folder `RankCircuits` and the title of OAI26RHE). What it takes from this
  roadmap is §4.1: its README line 73 (Conventions), the needs lines 658 and 986, line 1330 and the
  contract at lines 1440–1442 ("§4.1: the statement `P(σ)` and its clause (b)"). So the item says
  that it uses 4.1, which is what its text supports.
- ArithmeticTensorProductFormula, at its pull request's head (`d367250f`), README line 3, does name
  "the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing)" as
  one of the three results its programme ends in, "reached … from named inputs". The item says exactly
  that.
- "The roadmaps of that family" would be a claim about a set that the README does not name and that a
  reader cannot check. It would also stop being true as soon as a member that does not take the
  equality lands. So the item names the two roadmaps and says what each takes. Both name the formal
  library at commit `25d68c0` under `lean/OAI/NumberTheory`, which is this roadmap's OAI26lib:
  PressureLawsAndTaggedPackets at its README lines 78 and 1454, ArithmeticTensorProductFormula at its
  line 20. That is the basis for "both roadmaps restate parts of the formal library OAI26lib".

The constraint "name no roadmap that has neither an open pull request nor a folder on main" holds.
Both named roadmaps are folders that open pull requests add (PressureLawsAndTaggedPackets,
ArithmeticTensorProductFormula), and the item names no other roadmap. Each sentence gives this
roadmap's own ids (5.3, 5.4, 6.3 (b), 4.1) before the other roadmap's name, so the tools cannot read
them as that roadmap's sections; `tauceti-roadmap signs` reports 0 problems. No pull-request number
or process wording was added. `Suggested.lean` is unchanged.

## Adversarial pass on the added text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Proofs of 5.3 and 5.4 give, through Layer 6, `RI`, `HM` and the weak predicate for every `E` (6.3 (b)) | 6.3 (b) as stated at lines 847–852; the route 4.1 (c) → `P(1/2)`, 3.2, 5.3 → `RB`, `ZF`, `Rad` → 6.1 `Upper`, 5.4 → 6.2 `Lower`, 6.3 (a) → `RI`, 2.4 (b)–(d) → `HM`, weak predicate | each clause of the added sentence matches a conclusion of 6.3 (b); the weak assertion of EllipticCurvePeriodsAndModularParametrizations §3.7, also in 6.3 (b), is left out of the item, which then says less than 6.3 (b), not more | holds | none |
| "Given the joint statements" vs. 6.3 (c) | 6.3 (c) takes `P(1/2)` as a further hypothesis; 6.3 (b) discharges it by 4.1 (c) | the item cites (b), whose only hypotheses are the two joint statements | holds | none |
| ArithmeticTensorProductFormula names the equality as one of three end results | its README line 3 at `d367250f` | three results listed: zeros on `Re s = 1`, rank = order (RankAndOrderOfVanishing), finiteness of Ш | holds | none |
| PressureLawsAndTaggedPackets uses `P(σ)` of 4.1 with clause (b) | its lines 73, 658, 986, 1330, 1440–1442 at `4300cfd8` | the contract reads §4.1, `P(σ)` and clause (b) (`RiemannHypothesis` implies `P(1/2)`), used in its 2.11 and 3.8 | holds | none |
| This roadmap relies on neither | needs lines and `## Exact supplier contracts` of this README | neither name appears on any `*Needs:*` line, any Dependencies paragraph or any supplier contract; depcheck finds 0 problems | holds | none |

## Citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new item) | ArithmeticTensorProductFormula, `**Summary.**` | yes, at the head of its open pull request (`d367250f`), README line 3 | yes: it names this roadmap's rank equality as one of three end results | named as a consumer, not as a supplier |
| Downstream consumers (new item) | PressureLawsAndTaggedPackets, its use of 4.1 | yes, at the head of its open pull request (`4300cfd8`), README lines 73, 658, 986, 1330, 1440–1442 | yes: it cites §4.1 and its clause (b) | named as a consumer, not as a supplier |

Ownership: the item states nothing new and owns nothing. No other roadmap was edited. The roadmap is not on main
(`git ls-tree origin/main TauCetiRoadmap/` has no such folder), so no section fingerprint on main
changes and no `goals/fingerprint-changes` record is needed.

`Suggested.lean` is unchanged, so no `#check @name` comparison was rerun: the 24 elaborated
signatures given to this round stand as they are.

## Build

    lake build TauCetiRoadmap.RankAndOrderOfVanishing.Suggested
    ⚠ [13751/13752] Built TauCetiRoadmap.RankAndOrderOfVanishing.Suggested (4.1s)
    (seven "declaration uses `sorry`" warnings, lines 79, 86, 93, 135, 177, 191, 246)
    Build completed successfully (13752 jobs).

## Gate

After the commit:

    gate RankAndOrderOfVanishing: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Before the commit the same run reported only `dirty=1` (the uncommitted README).

Dependency check (`gate --depcheck … --movable --pr 7620`):

    depcheck: 79 roadmaps, 292 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (`gate --sections … --pr 7620 --base origin/main`):

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Signs check (`tauceti-roadmap signs TauCetiRoadmap/RankAndOrderOfVanishing/README.md`): `signs: 0 problem(s)`.

## Filed text

Filed text: none found.
