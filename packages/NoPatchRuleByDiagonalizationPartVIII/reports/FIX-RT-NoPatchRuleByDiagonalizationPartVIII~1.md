# FIX-RT-NoPatchRuleByDiagonalizationPartVIII~1

Repair after red-team round 1 on head 87e56e4. Two passes, `RT-NoPatchRuleByDiagonalizationPartVIII~1a` and `~1b`, both with the verdict "accepted".

**Findings.** Neither review raises a finding (no R or F item). Neither re-raises the Part VII sequencing that the last repair marked not actionable. Both list it, with the licence question, for the human reviewers only, and nothing was changed for that section.

**Corrections and notes.** The reviews raise eight small corrections (a/C01–C05, b/C01–C03) and eight format notes (a/N01–N02, b/N01–N06). Merging the overlaps leaves twelve distinct items:
- a/C01 = b/C01;
- a/C04 = b/C02;
- a/C03 = b/N05.

All twelve were checked against the README, the filed text, the suppliers and the elaborated file:
- ten are applied as asked;
- one is applied in part (b/N04), with the reason given below;
- one asked for no change (b/N02).

**Files changed.**
- `packages/NoPatchRuleByDiagonalizationPartVIII/README.md`: the sentences named in the sections below, and one new Check.
- `packages/NoPatchRuleByDiagonalizationPartVIII/Suggested.lean`: two declarations and one docstring bullet deleted.
- Unchanged: `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json`.

## Findings

None raised by either review.

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/C01, RT-NoPatchRuleByDiagonalizationPartVIII~1b/C01 (small correction) — applied

`envSocket` and `realises_envSocket_iff` are deleted from `Suggested.lean`, along with their bullet in the module docstring. 0.1 stays in the README as a target, with its statement, route, both Checks and its Locator line.

The claim is right, and both reviews describe the proof the same way:
- one direction is the first component of the socket equation at each dart;
- the other is the same equation read at the partner, through the involution.

0.1 is not among the Summary's headlines either. The brief keeps such a statement as a README target only.

README changes:
- the sentence "Lean: `envSocket` and `realises_envSocket_iff`." of 0.1 is removed;
- in the "Formal statements" convention, "… 12.1 (the threshold that 13.1 consumes) and environment sockets 0.1, each section …" becomes "… and the plan at large scales 12.1 (the threshold that 13.1 consumes), each section …".

`PortMap.env`, `PortMap.Passes` and `PortMap.Realises` stay: `PanelCertificate`, `SeparatorScheme` and `Assembles` use them. No roadmap on main, at an open head, or in a board package names either deleted declaration (`roadmaps grep envSocket`: no match).

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/C02 (small correction) — applied

"Not in this part", last sentence. Old: "No statement here is unconditional in the classes, and no explicit value of T₀ is stated."

New: "No statement here discharges a class: 13.1, 13.2 and the sections that say "given (PC)", "given (OL)" or "given (SR)" (Layer 2 says it in its setting) take the classes as hypotheses. No explicit value of T₀ is stated."

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/C03, RT-NoPatchRuleByDiagonalizationPartVIII~1b/N05 (small correction) — applied

The Check "Where the classes enter" of 13.1 now lists every section that takes each class:
- (PC): Layer 2 (2.1–2.3), 11.3 and 11.5;
- (OL): 7.1, 7.4, 9.2–9.4, 11.3 and 11.5;
- (SR): 9.1–9.4, 11.3 and 11.5;
- (CS): 13.1 and 13.2, which take all four.

The new text also says "and no others". The lists were read mechanically: every mention of a class inside each numbered section, giving exactly those twelve sections. The old text had "(CS) in 13.1 only" and named 11.3 for (PC) alone.

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/C04, RT-NoPatchRuleByDiagonalizationPartVIII~1b/C02 (small correction) — applied

Summary, first sentence. Old: "the two statements that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make". New: "the two statements of DivisorClassesOnSurfacesOverFiniteFields".

Checked:
- that roadmap is an open roadmap pull request (#8015);
- it stands at line 522 of the merge order, before this roadmap (line 551);
- the filed end goal names it without "planned".

The other roadmaps called "planned" (Parts III, VII, IX and X) are still board texts, not roadmap pull requests (`roadmaps list`), so those words stay.

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/C05 (small correction) — applied

The "Numbering" convention is now a dictionary for the texts that use lettered citations, and its process sentence is gone. New text: "The planned NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite this part by paragraph and lettered clause. In such a citation, §N means Layer N and §N(x) its section N.m, x being the m-th letter: …"

- Those parts' filed targets on the board cite "Part VIII §2(b)(i)" (Part IX) and "Part VIII §12", "§13" (Part X).
- "Layer 0 and 13.2 are added to the cited sections" becomes "Layer 0 and 13.2 have no lettered form."
- The § ids stand in a sentence of their own, so that no tool reads them as ids of Parts IX or X.

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/N01 (format note) — applied

2.1 has a Check now, titled *The message bounds*. It says:
- the step 2^((K+1)w + 4) ≤ 2^((K+1)·2w) needs (K + 1)w ≥ 4;
- at K = 1, w = 1 a well kit may have 4 records of heat 1, and 16·4 = 2^6 > 2^4;
- at K = 0, w = 4 the step is the equality 2^8 = 2^8;
- the heat-0 step 2^(w+3) ≤ 2^(2w) holds from w = 3, with equality there.

The review's own wording, "w ≥ 4 cannot be lowered there (K = 0)", is not used. At K = 0 every record has heat 0, so the heat-0 bound alone already gives 2^(2w) = 2^((K+1)·2w) at w = 3. The Check witnesses the general step at K = 1 instead, where the route really fails.

## RT-NoPatchRuleByDiagonalizationPartVIII~1a/N02 (format note) — applied

`NoPatchRuleByDiagonalization §3.2` is added to:
- the Needs line of 6.1;
- 6.1's sentence in the Dependencies of Layer 6;
- the 6.1 entry of the "From TauCetiRoadmap.NoPatchRuleByDiagonalization" contract (with 1.2 and 13.2, which cite §3.2 on their Needs lines too).

Base §3.2 (open head 665c444) defines "small at width w": at most 2^w states, message numbers below 2^w, weights in {−1, 0, 1}. That definition is monotone in w.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/C03 (small correction) — applied

`PlanarPricesInPositiveCharacteristic §2.2` is added to:
- the Needs line of 12.1;
- 12.1's sentence in the Dependencies of Layer 12, as "PlanarPricesInPositiveCharacteristic §2.2 (the separator constant of its Check)".

The note in parentheses is kept off the Needs line, which holds prerequisites only. The filed Needs of §12 carries this need ("the constant, for the remark").

At head 031ad26, §2.2(e) gives K = 1025^(4096b)·(4Q + 1) with Q = 2a and b = 8a, that is 1025^(32768a)·(8a + 1). The 12.1 contract under PlanarPricesInPositiveCharacteristic already listed 12.1.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/N01 (format note) — applied

The Summary now states 12.1, so every theorem in `Suggested.lean` is named there. A sentence after the guide to the layers reads: "The plan at large scales is the threshold of the compression input: for a = 2^(p+1), if the expansion clause of the patch rule holds at all large widths, then for all z, t and σ the eleven conditions of the plan hold at every scale with T large."

`plan_eventually` and its definitions stay in the Lean file:
- 12.1 is the filed §12;
- it is the deep quantitative input of 13.1;
- its statement is sure at the pins, and `#check @plan_eventually` gives exactly that statement.

The four bullets of headlines are unchanged.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/N02 (format note) — no change needed

The note itself says both declarations are kept without harm: 13.1 is the filed headline and 13.2 is its stronger form.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/N03 (format note) — applied

1.5(iii): "for kits with heat U_i and U′_i" becomes "for kits with heat or decks U_i and U′_i".

The wider statement holds for these reasons:
- the route of 9.3 applies (iii) to the projection of the full kits of the 𝒪_i onto the decks 𝒪_i;
- 1.5(iv)'s route uses (iii) in the same way;
- 1.4 defines volume, bill and budget for kits with heat or decks;
- NoPatchRuleByDiagonalizationPartVII §§1.1 and 2.1 (design 795e3b0) define projections between the unweighted kits of either.

The filed §1(d)–(e) says "kits (or decks)", so the change brings the text back to the filed wording.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/N04 (format note) — applied differently

**Changed.** The API bullet of 1.2 now states a fact first: "Every rule of a ready deck is small at width 1000(K + 1)·2w, as (K + 1)·2w ≤ 1000(K + 1)·2w; when K is the cap of parameters (5.1), this width is bits(w), the width of the bounded alternatives of 6.1." The pointer to 6.3 follows in a sentence of its own.

**Not changed.**
- 1.1's bullet "A well kit has at most 2^((K+1)w) records (1.5(i))" is a fact with the place of its proof.
- 1.3's opening already marks its remark ("In 2.2(v), …").

"Will use" was not written: the README is kept in the present tense.

## RT-NoPatchRuleByDiagonalizationPartVIII~1b/N06 (format note) — applied

The opening of Layer 6 is rewritten to start from what the layer proves. New text: "This layer bounds the alternatives of a round: when the expansion clause of the patch rule holds at the patch width, every descriptor of a ready cut deck gets at most 2^(4w) alternatives whose values expand its value, each bounded in exponent, size, heat, width and mass." The two cases follow in other words:
- "keeps its window and every positive heat drops by one";
- "a piece whose exponent e has low_w(e) = 1 or high_w(e) = 1 (5.1) taking the heat K and every other piece the heat 0".

The cases were checked against 6.3(i)–(ii).

## Checks

**Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout, gives six warnings `declaration uses 'sorry'` and no other message. They are at lines 662 (`reset`), 683 (`clip_dyadic`), 697 (`clip_expands`), 819 (`plan_eventually`), 829 (`compression_input`) and 837 (`compression_every_t`). There were seven before; the seventh was `realises_envSocket_iff`.

**Signatures.** `#check @name` was run in one scratch copy of the file, for:
- the six theorems;
- `PortMap.env`, `PortMap.Passes`, `PortMap.Realises` and `Assembles`.

Every elaborated type agrees with its README statement:
- `reset` carries (PC), `U.Assembles`, 1 ≤ b, `[Fintype Δ]`, well, 4 ≤ w, b ≤ A, the scheme and the overhead bound;
- `plan_eventually` carries a = 2^(p+1) and E for all large W, then ∀ z t σ ∃ T₀;
- `compression_input` and `compression_every_t` carry the four classes and PR_φ.

No binder was lost. No other declaration changed.

**Dependency check.**

    depcheck: 84 roadmaps, 332 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations** (`roadmaps resolve`). It reports the same two prose leads as before, both planned board texts named in prose only:
- NoPatchRuleByDiagonalizationPartVII §§1.1 (Conventions);
- NoPatchRuleByDiagonalizationPartIII §7.4 (Check of 12.1).

It reports no Lean name found nowhere.

**Gate failures listed by the brief.** None.

## Citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | "small at width w" (≤ 2^w states, message numbers < 2^w, weights in {−1, 0, 1}), monotone in w |
| 12.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | (e) with K = 1025^(4096b)·(4Q + 1), Q = 2a, b = 8a; read in the Check of 12.1 |
| 1.5(iii) | NoPatchRuleByDiagonalizationPartVII §2.1 (unchanged citation, wider use) | board design 795e3b0 | yes | projections between unweighted kits; §1.1 there: a deck is an unweighted kit whose configurations are the structural ones |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.5(iii) for kits with heat or decks | full kit 𝒪⁺ → deck 𝒪 (forget the state); I empty; deck → deck | mass of (r, y) = q^heat(r) = mass of r; cost of (r, y) = charges of r; accepted tuple ↦ accepted tuple with the same bill and exponent; I empty: volume 0 = 0, bill 0 = 0 | holds; the budget transfers | widened as noted |
| 1.2 API bullet | K = 0, w = 1; parameters (2, 1, 0), w = 1 | (0+1)·2 = 2 ≤ 2000; bits(1) = F·2 = 2000·2 = 4000 = 1000·(1+1)·2 | true; monotone by base §3.2 | none |
| 2.1 Check | K = 1, w = 1; K = 0, w = 4; K = 0, w = 3; heat 0 at w = 3, 4 | 2^(2+4) = 64 > 16 = 2^4; 2^8 = 2^8; 2^7 > 2^6 but all heat 0 and 2^6 ≤ 2^6; 2^6 = 2^6, 2^7 ≤ 2^8 | true; tells (K+1)w ≥ 4 from w ≥ 3 | Check added |
| 6.1 needs base §3.2 | rule with 2 states, messages (1, 1), weights ±1 | small at 1 (2 ≤ 2, 1 < 2), not at 0 (2 > 1), small at 5 | monotone | need added |
| 12.1 needs PP §2.2 | shrink 12a, a = 2 | 1025^(393216a)·(96a + 1) at a = 2: log₂ = 786432·log₂1025 + log₂193 = 7865427.45 + 7.59 = 7865435.04 | agrees with the Check | need added |
| Check "Where the classes enter" | each numbered section's text | sections naming a class: 2.1, 2.3 (and 2.2 by the layer's setting) (PC); 7.1, 7.4 (OL); 9.1 (SR); 9.2–9.4 (OL, SR); 11.3, 11.5 (PC, OL, SR); 13.1, 13.2 (all four) | list complete and exact | reworded |
| Scope: no class discharged | the same list; 12.1, Layers 1, 3–6, 8, 10 | no class in their statements | true | reworded |
| Summary sentence on 12.1 | against 12.1 and `#check @plan_eventually` | hypotheses a = 2^(p+1) and E for all large W; ∀ z t σ ∃ T₀, plan at T ≥ T₀ | same statement | added |
| Layer 6 opening | 6.3(i) heat 0 stays 0; 6.3(ii) low + high = 0 | cooled heats max(h − 1, 0); fresh heat K iff low_w(e) = 1 or high_w(e) = 1 | agrees with 6.3 | reworded |
| Numbering | Part IX §2(b)(i); Part X §12, §13 | 2.2(i) is the tile realisation; 12.1 the plan at large scales; 13.1 the compression input | agrees with the consumers' uses (Downstream consumers) | reworded |

## For the maintainer

- **Deleted Lean names.** `envSocket` and `realises_envSocket_iff` are gone from `Suggested.lean`. No roadmap or board package names them. No README name of another roadmap changed, and no section id changed.
- **New supplier edges.** 6.1 → NoPatchRuleByDiagonalization §3.2 and 12.1 → PlanarPricesInPositiveCharacteristic §2.2. Both suppliers are earlier in the merge order, and both roadmaps were already suppliers.
- **Ownership.** No construction was added, so ownership against open pull requests needed no new search.
- **Sources.** None was fetched or added. No `needs-references.toml` was written.
- **Part VII signs.** The sequencing the human reviewers are asked about is unchanged: the bare Part VII citations wait for that design's acceptance. When it is accepted, restore the sign with the substitution `NoPatchRuleByDiagonalizationPartVII ([0-9])` → `NoPatchRuleByDiagonalizationPartVII §\1`.

## Beyond the filed text

- The Check *The message bounds* of 2.1.
- The Summary sentence stating 12.1.
- The needs of 6.1 on NoPatchRuleByDiagonalization §3.2.
- The needs of 12.1 on PlanarPricesInPositiveCharacteristic §2.2, the record of the constant that the filed need "Part III §10 (the constant, for the remark)" names. The Check's prose citation of the planned Part III §7.4 stays.
- The wording of the Numbering convention and of the opening of Layer 6.

## Doubts about the filed text

- none new.

## Suspicious passages

- none.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1(e)(iii) (projections keep volume and bill, for kits (or decks), §1(d)) | 1.5(iii) | reworded: "for kits with heat or decks", the filed scope |
| §12 (Needs "Part III §10 (the constant, for the remark)") | 12.1, Needs line, Dependencies and Check | same statement. The Check still cites the planned NoPatchRuleByDiagonalizationPartIII §7.4. The Needs line now names PlanarPricesInPositiveCharacteristic §2.2, which records that constant |
| §13 Check ("(CS) in §13", classes by section) | 13.1, Check "Where the classes enter" | reworded: (CS) in 13.1 and 13.2 (13.2 is beyond the filed text), and the lists now include 11.3 and 11.5 |
| Not in this part | Scope and ownership, "Not in this part" | same deferrals; the last sentence is reworded ("discharges a class") |
| Why it matters (end goal) | Summary, first sentence | reworded: DivisorClassesOnSurfacesOverFiniteFields without "planned", as filed |
