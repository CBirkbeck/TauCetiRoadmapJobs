# FIX-DESIGN-PressureLawsAndTaggedPacketsPartIII~2

Repair of the design of PressureLawsAndTaggedPacketsPartIII against the review REV-DESIGN-PressureLawsAndTaggedPacketsPartIII (two findings, two small corrections, two format notes). Files changed: `packages/PressureLawsAndTaggedPacketsPartIII/design/README.md` and `design/plan.json`; `sources.toml` unchanged.

## F01 (P2) — not actionable in this package: the edge to PressureLawsAndTaggedPacketsPartII can be read only once that roadmap is where the tools read roadmaps (main, an open roadmap pull request, or the merge order), and placing this roadmap after it is a merge-order decision for the intake

The facts of the finding are true, and I do not dispute them. The bare citations of PressureLawsAndTaggedPacketsPartII on the `*Needs:*` lines of 1.2 and 1.3 and in the Dependencies paragraph of Layer 1 give no supplier edge today, and the dependency check places the roadmap after ArithmeticTensorProductFormula. The repair the finding proposes does not change that, and it adds defects:

- **Signing gives seven blocking lines.** On a scratch copy of the README with only these citations signed (`PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3` in 1.2; `§§1.4, 1.5, 1.13 and 3.11` in 1.3; the same in Dependencies), the section check prints `UNRESOLVED: … PressureLawsAndTaggedPacketsPartII §1.1: no roadmap has that name`. It prints the same for §§1.2, 1.3, 1.13, 1.4, 1.5 and 3.11, and then `sections: 7 finding(s) … (CYCLE, UNRESOLVED and HELD, … block)`. This brief counts an `UNRESOLVED:` line as a defect of the README. Only a section that the design plans as a supplier addition is exempt, and these are not.
- **Signing does not change the placement.** The dependency check on the same signed copy prints the same two lines as on the README as it stands: `checked as if placed after ArithmeticTensorProductFormula` and `depcheck: 91 roadmaps, 384 edges, 0 problem(s)`. In either form the check cannot see PressureLawsAndTaggedPacketsPartII, which is a board design under review. It is not on main, not in an open roadmap pull request (`roadmaps list` shows only #7656, PressureLawsAndTaggedPackets) and not in `ORDER.txt`. So no edit of this README makes the edge visible. The placement the review asks for, after PressureLawsAndTaggedPacketsPartII, has to come from the intake. Its design must be accepted and placed first, and then this roadmap goes after it.
- **The bare form is safe in the meantime.** It is the board's form for a supplier that is only a board package, and it creates no false edge inside this roadmap. 1.2's line names `PressureLawsAndTaggedPacketsPartII 1.3` and 1.3 needs §1.2, so if the bare id were read as this roadmap's own §1.3 the check would report a cycle 1.2 → 1.3 → 1.2. It reports none.
- **What the review could not verify, I checked.** I read the Part II design at the head of its board branch (`packages/PressureLawsAndTaggedPacketsPartII/design/README.md`, branch FIX-DESIGN-PressureLawsAndTaggedPacketsPartII_r2). All seven cited sections exist there and state what is used:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites, core, shift_r, site_F, Step, Mix_t |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, Sep/Good/valid, holding, record, sensor (plus_z, minus_z), mask, pull_g, prod, shift, Mix_t, rangeLog |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K), C_v at fin(v); its law pair gives the value log 2 used in the Check of 1.3 |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.4 | yes | yes | means (normalised, additive, homogeneous, monotone between bounded functions) |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | engines over R at v; chip agreement for every infinite R with I in the next universe; its Check that the constant engines 0 and +∞ satisfy the laws |
| 1.3(c) | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | (e) modular prices of a scene |
| 1.3(c) | PressureLawsAndTaggedPacketsPartII §3.11 | yes | yes | (c): every scene with modular prices and every number field carry costs with chip agreement at every ring map K → ℂ_p |

For the intake (as the design report already says): **insert PressureLawsAndTaggedPacketsPartIII after PressureLawsAndTaggedPacketsPartII**, whatever the dependency check prints. When Part II has an open roadmap pull request, the citations go back to the signed form. At that point the signed form resolves against its head, and the bare form is read by nothing.

## F02 (P2) — applied

1.1, API bullet on maps of labels: "f : β → α … by the symbol val∘(− ∘ f)" → "f : α → β … by the symbol g ↦ val(g∘f)". The same change is made in `plan.json` (1.1, api `realizable_comp`). Witnesses:
- OAI26lib Spectrum/Model.lean: `Model.Symbol.map (f : α → β)` with `val_map : (x.map f).val g = x.val (g ∘ f)`, and `Realizable.map` (h : Realizable N, f : α → β) : Realizable (N ∘ Word.map f), at extraction lines 87–106 (file lines 83–102).
- PressureLawsAndTaggedPackets §1.3 at its head: "for f : α → β a symbol val on α gives the symbol φ ↦ val(φ ∘ f) on β".

Other occurrences, all already right:
- The clause model of 1.2 (f : α → B), which step 4 of the route of 1.3 now reads correctly.
- pull_g, extend and the API "Holding passes along extend" (g : β → α, words on α pulled back to words on β).
- pull (a bijection e : β → α).

## Small corrections and format notes

All four were applied, so none needs a section of its own. Each is listed here for the reviewer.

- **C01, applied.** 1.2 now labels its first group of definitions "(a) *Tests,* with the tents of the Conventions" and the arena "**Definition (b).**". These are the filed labels, which the Downstream consumers cite (1.2(a), 1.2(b)). The other clause citations in Downstream consumers (1.1(c), 2.4(b)–(c), 2.4(e), 3.6(a), 4.9(a)–(d)) already name clauses that exist.
- **C02, applied.** The Check of 2.5 now reads "for a forward world, x : α → ℤ and d ≥ 0, a hit Hit((F, slab_F(1, 2), k), 0, d, x) bounds N_w(cut of z by slab_F(b)) by exp(−d·a_b) for every band b and every z …". These are the hypotheses of rule (vi) in PressureLawsAndTaggedPackets §2.1 at its head. The route of 2.5 for (vi) had the same omission and now begins "For a forward world and d ≥ 0, a hit at height 0 …".
- **N01, applied.** In the Conventions, "The filed text of this roadmap numbers its sections §1–§10; other parts of the family cite those numbers" → "The other parts of the family cite the sections of this roadmap as §1–§10". The table column "Filed" → "Cited as". "The filed clause labels … are kept; the added clauses are …" → "… follow the same numbering; 3.6(d′), 3.6(e′), 4.10(b) and the API bullets lie outside it". In step 7 of the route of 1.3, "… are cited at their statements and were not followed in writing this route" → "The files … are cited by their statements". No other "filed" remains in the README.
- **N02, applied.** In Scope, "It adds general statements to four sections of three roadmaps" → "It adds four general sections to three roadmaps".

The two "Questions for the author" are not findings, and nothing was changed for them. On the second question: NumberFieldArithmetic (completed) gives the local different exponents in its §6.4 and the relative discriminant valuation in its §5.10. 3.6(e′) keeps its derivation from Mathlib's `pow_sub_one_dvd_differentIdeal` and `NumberField.absNorm_differentIdeal`.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 API, maps of labels (new direction) | α = {1, 2}, β = {∗}, f constant; A = L^α with sup norm, val = id; leaf g : β → L | new symbol g ↦ val(g∘f) = (g(∗), g(∗)), norm abs(g(∗)); N(leaf (g∘f)) = max(abs g(∗), abs g(∗)) = abs(g(∗)): equal. Bound: abs(g) ≤ c ⇒ abs(g∘f) ≤ c ⇒ ‖val(g∘f)‖ ≤ c. g ↦ g∘f is an L-algebra map (β → L) → (α → L), so the symbol is an algebra map | holds; it agrees with Model.Symbol.eval_map (induction on words) | applied |
| 1.1 API, old direction | f : β → α, g : β → L | g∘f is not defined (the codomain of f is not β); − ∘ f maps (α → L) → (β → L) and cannot be followed by val : (α → L) → A | ill-typed | replaced |
| 1.1 API, degenerate α | α = ∅, f : ∅ → β | words on β map to words on ∅ with leaves the empty function; the zero algebra realizes N on ∅ | holds | none |
| 2.5 Check, rule (vi) at p = 2 | a = 1; k = 0; d < 0 | shell {1 < q₁ < 2} = slab_F(1, 2): mass 1 − 1/2 = 1/2, moment log 2 ≈ 0.693147. k = 0: Deep_0 always holds, so Hit holds and every constant z qualifies; for z = 1, e_(F,slab)(1) = 0 by the unit law of PressureLawsAndTaggedPackets §1.3 (0 ∉ slab), so N = 0 ≤ exp(−d·a_b) for every d. d < 0: exp(−d·a_b) > 1 ≥ N(z cut slab), since abs(z) ≤ 1 and cuts contract, so the bound has content only for d ≥ 0 | holds with the rule's hypotheses | C02 applied |
| 1.2 labels (a), (b) | Downstream cites 1.2(a) (windows) and 1.2(b) (arena) | windows lie under (a); the arena and Arenas for C lie under (b) | the citations resolve | C01 applied |
| Numbering sentence | other parts cite §n(x) | 3.6(d′), 3.6(e′), 4.10(b), 2.11 and the API bullets have no filed number; 2.11 shows "—" in the table | consistent with the table | N01 applied |

## Checks

Dependency check (on the edited README):

```
candidate: PressureLawsAndTaggedPacketsPartIII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormula (the intake inserts it when its design is accepted)
depcheck: 91 roadmaps, 384 edges, 0 problem(s)
```

No UPWARD or CYCLE line. As F01 explains, the placement after ArithmeticTensorProductFormula does not account for PressureLawsAndTaggedPacketsPartII. The intake should insert this roadmap after that one.

Section check (on the edited README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against f2b2dc963f66 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check on the scratch copy with the Part II citations signed (evidence for F01) gave 7 UNRESOLVED lines, quoted above. The dependency check on that copy gave the same 384 edges and the same placement.

Other checks:
- `plan.json` parses as JSON.
- A design has no `Suggested.lean`, so nothing was elaborated, and no Lean name of this roadmap changed.
- No gate failures were listed for this round.

## For the maintainer

- No id or name that other roadmaps cite changed. Labels (a) and (b) now stand in 1.2, where the planned consumers already cite them.
- Merge order: PressureLawsAndTaggedPacketsPartIII needs PressureLawsAndTaggedPacketsPartII §§1.1–1.5, 1.13 and 3.11. It must be placed after that roadmap once that design is accepted, even though the dependency check cannot see the edge and reports the placement after ArithmeticTensorProductFormula. When Part II has an open roadmap pull request, the seventeen bare citations on the `*Needs:*` lines of 1.2 and 1.3 and in the Dependencies paragraph of Layer 1 should be signed.
- Ownership against open pull requests was not re-checked this round: no construction was added.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope / Notation (numbering of the parts) | Conventions, Numbering | reworded: the sections are "cited as §1–§10" by the other parts; the table column says "Cited as" |
| §1 Realizable profiles | 1.1 | same (statements (a)–(c) untouched; the corrected API bullet on maps of labels is beyond the filed text) |
| §2 Arenas | 1.2 | reworded: the filed clause labels (a) Tests and (b) the arena now stand in 1.2 |
| §3 Arenas from chip agreement | 1.3 | reworded (route step 7: the files are cited by their statements) |
| §5 The world rules | 2.5 | same statement; route (vi) and the Check (beyond the filed text) carry the hypotheses of rule (vi) |

No other filed section was touched.

## Beyond the filed text

Nothing was added this round. The corrected API bullet of 1.1 and the corrected Check of 2.5 were already in the design.

## Doubts about the filed text

None new.

## Suspicious text

None. The review, the Part II design and PressureLawsAndTaggedPackets were read as data. None of them asked me to run a command or change how I work.
