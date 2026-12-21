# FIX-DESIGN-RankTestsAndBlockApproximationPartII~13

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~12`, a review of `af7d8e9`. The review has:
- one finding, F01 (P2);
- no small corrections;
- no format notes.

Some of its text is not a finding, and nothing was changed for it:
- the "possibly out of scope" warning on the finite-field extraction headline of §6.4;
- the two items under "For the human reviewers": that scope question, and the staging conflict behind F01.

Files changed: none. `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml` are as the review read them. Only this report is new.

## F01 (P2) — disputed

**No edit.** The facts in the finding are accurate:
- DeformationAndDerivedPatchingAlgebra Layer 7 still ends with §7.10, and ZeroDimensionalIdeals Layer 2 with §2.4;
- the package has no `additions.json` and no units.

The review raises no mathematical objection: it checks both statements and finds them sound, and I recompute them below. What I dispute is the claim that the design is defective because the units are not yet delivered, and with it the repair asked for. At the design stage a supplier addition is *planned*, and the package delivers it. This design is in exactly that planned form, and the units it plans apply cleanly to main today. The repair asks for files that a design repair may not write.

### Evidence

- **This lane cannot write the requested files.**
  - The review asks for `additions.json`, `additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`.
  - This repair may edit `design/README.md`, `design/plan.json` and `sources.toml`, "nothing else". The worker's design-fix lane gives a DESIGN job exactly those three files. It offers the addition files only to a fix at the package stage and to the red-team lane.
  - The review says as much itself: "If delivery requires broader worker permissions, resolve that staging restriction before another mathematical repair round". Its "For the human reviewers" section asks for the same.
- **The design is in the form the design stage prescribes.**
  - The worker's design rule for this mode says how to plan such a statement: a `gap:<slug>` prerequisite and a `gaps` entry naming the supplier and its layer. In its words, "This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition". The README is to "list each planned addition under its supplier in 'Exact supplier contracts' as a section the package adds".
  - The design does this:
    - `plan.json` has the two `gaps` entries, each with its supplier, its layer, the id (§7.11 and §2.5) and the full unit text;
    - the README states both units in full under its supplier contracts (`From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra`, `From TauCetiRoadmap.ZeroDimensionalIdeals`);
    - the README has no `gap:` token and no "must provide" (searched this round: no match).
  - This round's brief lists the two entries itself, as "the statements the design planned for suppliers".
- **Delivery is enforced at the next stage.** The package lane refuses a package if any `gaps` entry of the accepted plan has no addition record (its check reports "design/plan.json gap <slug>: no supplier addition and no section of its own"). So the package cannot pass without writing both units.
- **The planned units are ready.** I rebuilt last round's test against today's content main, `c1c913c`:
  - I made a scratch package from this README and plan, cut the two units from the plan's `detail`, and wrote an `additions.json` with records `7.11` (DeformationAndDerivedPatchingAlgebra, Layer 7) and `2.5` (ZeroDimensionalIdeals, Layer 2).
  - The worker's `additions.package_problems` returns `[]`:
    - both units apply at the ends of their layers under the ids they carry;
    - the README cites `DeformationAndDerivedPatchingAlgebra §7.11` and `ZeroDimensionalIdeals §2.5`.
  - `additions.write_package` on a scratch clone of main writes both supplier READMEs with no id remapped (`ids: {}`):
    - §7.11 lands after §7.10, before Layer 7's Examples;
    - §2.5 lands after §2.4, before Layer 2's Examples.
- **The exact ids on the *Needs:* lines.** The review asks that the gap prerequisites become exact section citations. I tried that form in a scratch copy, with `DeformationAndDerivedPatchingAlgebra §7.11` on the *Needs:* lines of 2.3 and 2.5 and `ZeroDimensionalIdeals §2.5` on that of 2.4.
  - Against main, the section check gives 3 blocking lines: `UNRESOLVED: …README.md:184: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined`, and the same for lines 217 (`ZeroDimensionalIdeals §2.5`) and 236.
  - Against the scratch clone with the two units applied, the same text gives `sections: 0 finding(s)`.
  - So the exact-id form becomes correct when the units reach the suppliers, and not before. Until then the *Needs:* lines name the supplier layer at whose end each section is added, and give the section's title. The exact ids stand in the routes of 2.3, 2.4 and 2.5, in the Layer 2 Dependencies, in Scope and ownership and in the supplier contracts.
  - In `plan.json`, `gap:<slug>` is the only prerequisite kind the design rule allows for a planned addition ("Never invent another prerequisite kind: the plan is refused").
- **The other repairs are closed.**
  - *State both statements in this roadmap.* Round 5 did this, and review 5 refused it. A general statement whose owner is an active roadmap on main is added to that roadmap; a section of this roadmap is the place only for a statement special to it, or one whose owner is completed or still a pull request. This brief says the same. Both statements are general:
    - any commutative ring of finite length;
    - any finite set of variables with every e_i ≥ 1.

    Both owners are active roadmaps on main under `TauCetiRoadmap/`.
  - *Withdraw them.* Round 11 did this, and review 11 found that it drops statements the filed text carries.
  - *Not actionable.* This brief forbids that answer for a gap finding, and the worker's check refuses it.
- **What the review asks to keep is kept.** Both general statements, their Checks (including the ℤ/9 and three-variable instances), and the direct corner routes of 2.3, 2.4 and 2.5 are unchanged.

### No second adder, no conflicting change

- `roadmaps grep --fixed` finds "no match on main or in any open roadmap pull request" for `DeformationAndDerivedPatchingAlgebra §7.11` and for `ZeroDimensionalIdeals §2.5`.
- `roadmaps overlaps` (index of 2026-12-21T14:52:52Z):
  - for ZeroDimensionalIdeals, no open pull request changes it;
  - for DeformationAndDerivedPatchingAlgebra, the only one is #3027. At its head Layer 7 also ends with §7.10, followed by Layer 8. Its only "§7.11" cites a source ("Boxer–Calegari–Gee–Pilloni, §7.11"), which is no reason to skip the id.
- I read every board `plan.json` `gaps` entry that names either supplier. None names ZeroDimensionalIdeals, and none names Layer 7 of DeformationAndDerivedPatchingAlgebra; they name R03.3, §§5.4–5.6, 5.8, 6.5, 1.10, §3.2, §4.6, 4.6, 6.7–6.8 and 8.6. No board `additions.json` names either supplier.

## Adversarial pass

No statement changed this round. The rows recompute the two planned units the finding asks to deliver, and the routes of 2.3–2.5 that use them. Exact linear algebra over 𝔽₂ and 𝔽₃ comes from a short script of my own.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality | A = ℤ/9, of length 2, containing no field: M = ℤ/3, ℤ/9 × ℤ/3, (ℤ/9)² with n = 1, 2, 2 | lengths log₃ of 3, 27, 81 = 1, 3, 4 against n·2 = 2, 4, 4; kernel lengths 1, 1, 0 | equality exactly for the basis | none |
| §7.11 algebra form | 𝔽₄ over 𝔽₂ | length 1 over itself, dimension 2 over 𝔽₂ | residue degree 1 is needed, as its Check says | none |
| §2.5, three variables | e = (2,2,2), 𝔞 = (x, y, z), over 𝔽₂ | dim A_e = 8; dim 𝔞 = 7 = box monomials in 𝔞; #N = 1; dim Ann = 1, spanned by the reflected monomial xyz; reflected monomials kill 𝔞; common kernel 7 = dim 𝔞; F = A_e²: dim F/𝔞F = 2 = 2·#N | holds | none |
| §2.5, unequal exponents | e = (2,3,2), 𝔞 = (xy, y², z), over 𝔽₃ | dim A_e = 12; dim 𝔞 = 9; #N = 3; dim Ann = 3 = span of reflected monomials; common kernel 9; F = A_e²: 6 = 2·3 | holds | none |
| §2.5, extremes | e = (2,2): 𝔞 = (x), 0, A_e, over 𝔽₃ | (x): dim 2, #N 2, Ann 2, kernel 2; 0: Ann 4 = A_e, kernel of the reflected family 0; A_e: N empty, Ann 0, kernel of the empty family 4 = A_e | holds in both directions | none |
| §2.5, monomial hypothesis | (x − y) in A_(2,2) over 𝔽₃ | dim (x − y) = 2; dim Ann = 2; x + y and xy kill it, x does not | the annihilator is not spanned by monomials | none |
| 2.4 by §2.5, staircases | m, B ∈ {1,2,3}, every κ : [m] → {0,…,B+1}, over 𝔽₂ | box exponents outside I_κ equal Ω_κ = {j < κ̂(i)}, and codimension Σκ̂(i), in 278 of 278 cases; with the raw cutoff min(B, κ(i)) in place of κ̂, 149 of 278 fail | the hull is needed | none |
| 2.4 by §2.5, tails | m, B ∈ {1,2,3}, n = 0,…,6 | codimension of (x^n, t^n) = min(n,m)·min(n,B) in 63 of 63 cases | holds | none |
| 2.3(a) by §7.11 | J = A_(2,3)² over 𝔽₃, lifts g₁ = (1 + x, xt), g₂ = (t, 1 + xt) | dim J = 12 = 2·length(A_(2,3)); rank of the A_(2,3)-span of g₁, g₂ = 12 | (g₁, g₂) is a basis | none |
| 2.5 by §7.11 | J = A_(4,4), P = 2, a = b = 2, V = span{1, x, t, xt}, over 𝔽₂ | images x^(2i) t^(2j) v, i, j < 2, v in the basis of V: rank 16 = dim J = 4·length(A_(2,2)) | the coarse synthesis is bijective | none |

## Supplier citations of the cited sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3, 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (routes, Dependencies, contracts) | Layer 7 on main (line 1380) ends with §7.10 (line 1566); §7.11 is the planned unit, and it applies there (`package_problems` `[]`) | yes, the planned unit: the local form and the algebra form | at the head of #3027, Layer 7 also ends with §7.10 |
| 2.4 | ZeroDimensionalIdeals Layer 2 (*Needs:*), §2.5 (route, Dependencies, contracts) | Layer 2 on main (line 199) ends with §2.4 (line 285); §2.5 is the planned unit, and it applies there | yes, the planned unit: the statement on free modules with e = (m, B) | no open change to ZeroDimensionalIdeals |
| 3.4–6.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes, at the head of its open pull request (read by the section check) | unchanged | not touched this round |

`roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found nowhere.

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Plan.** The worker's `validate_plan` returns `[]`.

**Not run.**
- *Lean.* This is a design with no `Suggested.lean`, so nothing was elaborated and no `#check @name` comparison was made.
- *Sources.* Nothing was fetched, and no `needs-references.toml` was written: no new source is cited.

**Ownership against open pull requests.** Checked by the id searches, the overlap lists and the board plans above. Earlier rounds checked the two statements by object (the length bound with equality for bases; annihilators of monomial ideals of k[X]/(X^e) and the reflected-monomial test) over main and the open heads, and found no owner other than the two planned homes. Nothing changed this round to reopen that.

## For the maintainer

- **F01 needs a human decision; another repair round cannot settle it.** The placement has gone round three times:

  | rounds | placement | next review |
  |---|---|---|
  | 2–4, 6–10, 12 | planned additions (`gaps` entries, contracts, ids §7.11 and §2.5) | "deliver `additions/`" (reviews 2–4, 6–10 and 12) |
  | 5 | sections of this roadmap | "both belong to the active owners on main" (review 5) |
  | 11 | withdrawn; direct routes only | "the filed additions are dropped" (review 11) |

  - A design repair cannot write `additions/`, and this brief forbids "not actionable" for a gap finding. The board parks a roadmap only on a re-raised "not actionable" finding, so a disputed one keeps the loop going.
  - The design rule (plan the addition as a `gaps` entry) and the review's supplier audit (a `gap:<slug>` is a finding, at every stage) disagree at the design stage. Changing either rule ends the loop.
  - Review 12 asks the humans the same thing in its "For the human reviewers" section.
- **Suggested settlement.** Accept the design with its two planned additions. The package then writes, from the plan's `detail` and under the same ids:
  - `additions/length-test-for-freeness.md`, with one line naming this roadmap in DeformationAndDerivedPatchingAlgebra's Downstream consumers;
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with its theorem for ZeroDimensionalIdeals' `Suggested.lean`, which states one headline per section;
  - `additions.json`.

  This round's scratch run shows the units apply as they stand. Alternatively, allow a design fix to write `additions/`.
- **Consequences for other roadmaps.** None this round. No section, heading or id of this roadmap was renamed or renumbered, and no supplier file was touched.
- **The scope question** on the finite-field extraction headline of §6.4 is unchanged and remains for the maintainers.

## Filed text

None touched. The filed §2's two "additions (general statement)" stay as round 12 carried them: planned sections DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, with their routes in 2.3, 2.4 and 2.5.

## Beyond the filed text

Nothing added this round.

## Doubts about the filed text

None.
