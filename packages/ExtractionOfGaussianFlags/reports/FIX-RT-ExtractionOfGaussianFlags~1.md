# FIX-RT-ExtractionOfGaussianFlags~1

Both red-team passes (RT-ExtractionOfGaussianFlags~1a and ~1b, of head a4185b1) accepted the package and raised no finding (no F, P1 or P2). They raised small corrections and format notes, merged below: a/C02 = b/C02 (the third Check of 2.3) and a/C04 = b/C01 (missing Dependencies entries) are the same item each, settled once; a/N01 = b/N01 likewise. Every item has a section, although only the disputed note strictly needs one.

Files changed: `packages/ExtractionOfGaussianFlags/README.md` and `packages/ExtractionOfGaussianFlags/Suggested.lean` (docstrings only). `metadata.toml`, `sources.toml`, `additions.json`, the units under `additions/` and `design/plan.json` are unchanged.

## RT-ExtractionOfGaussianFlags~1a/C01 (small correction) — applied

The reviewer offered two settlements; the second is applied. The docstrings of `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous` and `gaussTail_le_exp` now say that each is StandardDistributions §1.13 for the standard Gaussian (`h_1 = owe`, `h_2 = tail`). The docstring of `gaussTail_neg_le` now says that it follows from `gaussHinge_homogeneous` and `gaussTail_le_exp`. No statement, name or binder changed.

Why not delete them. §1.13 is a supplier addition that is not applied yet, and StandardDistributions' `Suggested.lean` has no Layer 1 signatures. So none of the four follows "in one tactic from the library" at the pins. The README names 1.2 as a headline, and 1.2(d) and the Conventions already say that these are the Gaussian case of §1.13 (README "Formal statements"; route of 1.2(d)). Each docstring claim was checked against the unit: h_p ≥ 0; h_1 ≤ h_2 ≤ |σ| + |a|; both 1-Lipschitz; homogeneity for t ≥ 0; h_2 ≤ e^(a+σ²).

## RT-ExtractionOfGaussianFlags~1a/C02, RT-ExtractionOfGaussianFlags~1b/C02 (small correction) — applied

2.3, third Check: "submodularity fails at (a, b) alone" → "submodularity fails, for instance at (a, b)". Witness that it also fails elsewhere: c = (⊥, ⊤) and d = (U, P) give c ⊓ d = (⊥, P) and c ⊔ d = (U, ⊤), so the inequality reads 1 + 0 ≤ 0 + 0. The rest of the Check (a and b tight, a ⊔ b not) is unchanged and was recomputed. The other "alone" in the README (3.12, "the law trials using the identity alone") is true: permitted(off, g, ·, ·) holds only for g = 1.

## RT-ExtractionOfGaussianFlags~1a/C03 (small correction) — applied

2.5, Check "The size of the clock". The old witness was q = v(ledgerD)², which is not shown to be the q of a clock. A clock's q is a power of 2 with 2^(q^10) ≤ horizonN (SamplingFromExpandingNets §1.1). New witness: L = ⌊57·Qbits_K/1100000⌋ and q = 2^L, with the computations listed in the adversarial pass below. A clock at G with this L exists once 2^(L·g³) is moderate at G for some infinite g ≤ L. The negative example q = Q_509999999 is kept.

Verified against SamplingFromExpandingNets §1.1 at its open head and HyperfiniteLengthCategoriesPartII §5.14(b)–(d) in its accepted design. (The numbers 57/1100000 are the reviewer's c/11, written out because the letter c names the clock in 2.5.)

## RT-ExtractionOfGaussianFlags~1a/C04, RT-ExtractionOfGaussianFlags~1b/C01 (small correction) — applied

Dependencies of Layer 2 gain these entries:
- 2.5: 1.1, HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13, and HyperfiniteLengthCategoriesPartIII §2.22 for a Check only;
- 2.6: HyperfiniteLengthCategoriesPartIV §1.2, and HyperfiniteLengthCategoriesPartVI §1.2 for a Check only;
- 2.7: HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4.

Dependencies of Layer 1 gain, for 1.1: HyperfiniteLengthCategoriesPartIII §1.1, and HyperfiniteLengthCategoriesPartIII §2.22 for a Check only.

The *Needs:* lines of 2.5 (now "§§1.1 and 2.3", with HyperfiniteLengthCategoriesPartIII in the closing clause), 2.6 and 2.7 (HyperfiniteLengthCategoriesPartIV in the closing clause) follow these entries. Scope and the contracts of HyperfiniteLengthCategoriesPartIII now list §1.1, §2.22 (Checks only) and the abelian group of maps of §3.12(a).

Pattern repaired elsewhere. A scratch scan compared every supplier section cited in a section's body with its Dependencies entry. It also checked by hand the sections whose statements use flags (cuts, boxes, the zero flag, + and shift) without listing their owner. Added as a result:
- 2.9: HyperfiniteLengthCategoriesPartIV §1.2 (the cut F(v, l)_a of 2.9(d)), with its *Needs:* closing clause;
- 3.12: HyperfiniteLengthCategoriesPartIV §1.2;
- 3.13: HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4 (the box and the shifts of flags in 3.13(b)), with its *Needs:* closing clause;
- 3.14: HyperfiniteLengthCategoriesPartIV §1.2.

After the edit the only cited-but-unlisted sections are comparisons: 1.2 compares HyperfiniteLengthCategoriesPartVI §2.7 and StochasticOrders §4.5 (Checks), and 2.5 compares MetricPoincareInequalities §1.1. Each was confirmed in its supplier: HyperfiniteLengthCategoriesPartIII §1.1 (precisions), §2.22 (algebraic length categories, (c) vector spaces), §3.12(a) (maps form an abelian group) and §3.13(a); HyperfiniteLengthCategoriesPartIV §1.2 (flags, box, 0) and §1.4(d) (+, shift); HyperfiniteLengthCategoriesPartVI §1.2(b). No cycle: every one is earlier in the merge order.

## RT-ExtractionOfGaussianFlags~1a/C05 (small correction) — not actionable in this package: the renumbering is decided by which addition reaches StochasticOrders first

This is confirmed. The accepted design of HyperfiniteLengthCategoriesPartVI ("From TauCetiRoadmap.StochasticOrders") plans a section at the end of StochasticOrders Layer 4, "Stop-loss comparison on a half-line or a window". It is a different statement from this package's §4.6. That design has no unit yet, and the overlap report lists no second adder of 4.6 today. The worker applies each unit under the id its check accepts on main and makes the citations follow. Nothing in this folder can fix the order of the two merges, so nothing is edited.

## RT-ExtractionOfGaussianFlags~1a/N01, RT-ExtractionOfGaussianFlags~1b/N01 (format note) — disputed

Both notes ask that the *Needs:* lines of 1.2 and 2.6 cite `StandardDistributions §1.13` and `StochasticOrders §4.6` by id, and note a also asks this for the family's signed ids. Both notes put it as "when the units are applied". At this stage the change would break the worker's section check. On a scratch copy of the README with exactly that change, the check printed:

```text
UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlags/README.md:107: StandardDistributions §1.13: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlags/README.md:226: StochasticOrders §4.6: not in the README
sections: 2 finding(s) against 8adc4cb04764 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are blocking lines. The ids stay in the Dependencies paragraphs, the routes and the contracts, as the Conventions ("Needs lines and Dependencies") explain. The HyperfiniteLengthCategories family has no folder on main yet, so its signed ids stay in the Dependencies for the same reason. The conversion belongs to the round after the units are applied and the family has folders.

## RT-ExtractionOfGaussianFlags~1a/N02 (format note) — applied

Conventions, witness of the order of the scales: "as Slack_0 = Q_510000000 exceeds …" → "as Slack_0 = Q_510000000 (clause (d) of HyperfiniteLengthCategoriesPartII §5.14) exceeds …". Checked: §5.14(d) of that design states Slack_0 = Q_K with K = 510000000.

## RT-ExtractionOfGaussianFlags~1b/N02 (format note) — applied

2.3(a) now reads "slack is submodular on the bounded lattice of sectors, slack(a ⊓ b) + slack(a ⊔ b) ≤ slack(a) + slack(b) for all sectors a, b (the inequality of Tau Ceti's `TauCeti.IsSubmodular`)".

Checked at the pin. `TauCeti/Order/Lattice/Submodular.lean` line 56 defines `IsSubmodular [Add K] [LE K] [Lattice L] (f : L → K)` as `∀ a b, f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`. HyperfiniteLengthCategoriesPartVI §4.14 says that sectors form a bounded lattice under the componentwise order.

`## Exact supplier contracts`, "From Tau Ceti", lists the declaration as named and not applied. It is on no *Needs:* line: the README states the inequality in full and applies nothing from the library declaration.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.3 third Check | (a, b) = ((⊥, U), (⊥, W)); (c, d) = ((⊥, ⊤), (U, P)); (⊥, U′), (⊥, W) for a third line U′ of P | meets (⊥, ⊥), (⊥, P), (⊥, ⊥); joins (⊥, P), (U, ⊤), (⊥, P); inequalities 0 + 1 ≤ 0, 1 + 0 ≤ 0, 0 + 1 ≤ 0 | all false: submodularity fails at several pairs; a, b tight (slack 0, south ≤ a, b ≤ north), a ⊔ b not (slack 1) | "alone" → "for instance" |
| 2.3(a) with `TauCeti.IsSubmodular` | slack = dim hi − dim lo of the identity arrow (first Check) | equality slack(a ⊓ b) + slack(a ⊔ b) = slack(a) + slack(b) by modularity of dim | the library's inequality holds with equality; the Check's slack of 1 at (⊥, P) fails it, as in the third Check | comparison named |
| 2.5 Check, clock size | L = ⌊57·Qbits_K/1100000⌋, q = 2^L | Q_K^(57/1100000)/2 ≤ q ≤ Q_K^(57/1100000); q^10·log 2 ≤ Q_K^(57/110000) ≤ Q_K^(57/100000), so 2^(q^10) ≤ exp(Q_K^(57/100000)) ≤ horizonN; q ≤ Q_K ≤ v(ledgerD)^n; q^20000 ≥ Q_K^(1140/1100)/2^20000 ≥ Q_K because Q_K^(40/1100) ≥ 2^20000 for Qbits_K ≥ 550000; then v(ledgerD) ≤ Q_K^m ≤ q^(20000m) | all clauses of the size condition and the clock's horizon condition hold | new witness |
| 2.5 Check, old witness | q = v(ledgerD)² with v(ledgerD) = max(2, \|r\|), r any representative of the class of Q_K | for r = Q_K: q^10 = Q_K^20, and Q_K^20·log 2 > Q_K^(57/100000), so 2^(q^10) > horizonN | not the q of a clock in general | replaced |
| 2.5 Check, negative example | q = Q_509999999 | v(ledgerD) equivalent to Q_510000000, which exceeds every standard power of Q_509999999 by (C1) | v(ledgerD) ≼_q 1 fails, as stated | none |
| 2.5 Check, the clock's other clauses | g = L | 1 ≺ L since Qbits_K is infinite; g ≤ L; 2^(L·g³) = 2^(L⁴), and L⁴·log 2 ≤ Qbits_K⁴, far below Q_K^(57/100000) = 2^(57·Qbits_K/100000), so 2^(L⁴) is below the horizon | a clock exists at every G at which 2^(L⁴) is moderate, as the Check's last sentence says | none |
| Conventions witness (C3) at i = 0 | Slack_0, Slack_600000000 | Slack_0 = Q_510000000 by §5.14(d); (C3) gives Slack_0 ≻ every power of Slack_600000000 | receipt < ledgerD | locator added |
| Docstring claims of C01 | the four theorems at (σ, a) = (1, 0), (0, 2) | h_1(1, 0) = 0.39894 ≤ h_2(1, 0) = 0.70711 ≤ 1 = \|σ\| + \|a\|; h_2(0, 2) = 2 ≤ e² = 7.389; h_2(1, 0) = 0.70711 ≤ e = 2.71828 | each statement is the Gaussian clause of §1.13 (Gaussian paragraph and the homogeneity bullet) | docstrings |
| `gaussTail_neg_le` derivation | b = 2, σ = 0, a = −2 | homogeneity at t = 1/b: tail(0, 1) = tail(0, 2)/2 = 1; exponential bound tail(0, 1) ≤ e¹; so tail(0, 2) = 2 ≤ 2e = 5.437 | the docstring's derivation holds | docstring |

The Dependencies and *Needs:* additions state nothing new; each was checked against the cited section, as in the C04 section above.

## Checks

**Elaboration.** `lake env lean packages/ExtractionOfGaussianFlags/Suggested.lean`, run from the content checkout, exits 0. It prints six warnings `declaration uses 'sorry'` (lines 68, 75, 83, 91, 95, 103, one per theorem) and no other message. No `TauCeti.*` module is imported. The import line is unchanged.

**Signatures.** A scratch copy with `#check @name` for all eight declarations was elaborated once. The elaborated types are identical to those the worker listed before this round, since only docstrings changed. They agree with 1.2(d): `0 ≤ t` in `gaussHinge_homogeneous` and `0 < b` in `gaussTail_neg_le` are explicit binders, and there is no `variable`.

**Dependency check.**

```text
depcheck: 156 roadmaps, 817 edges, 0 problem(s)
```

Both reviews' runs on the committed README reported 816 edges. The added edge comes from the new citations, all of roadmaps already cited elsewhere in the README. No UPWARD or CYCLE line.

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 8adc4cb04764 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` lists the same six leads as before the edit. Five are the HyperfiniteLengthCategories family, board designs with no folder; the sixth is StochasticOrders §4.6, this package's unit. It finds no Lean name missing. It did not check `TauCeti.IsSubmodular`, which was confirmed at the pin by hand (above).

**Gate failures.** None were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §1.1 | yes (accepted design on the board) | yes | precisions s with s.q; elements at a precision, used by 1.1(b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.22 | yes (accepted design on the board) | yes | (c) vector spaces over a field with their dimension; Check only |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (accepted design on the board) | yes | (c) dim of an object |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted design on the board) | yes | (a) maps X → Y form an abelian group: id + id |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (accepted design on the board) | yes | (a) injective maps |
| 2.5 | HyperfiniteLengthCategoriesPartIII §2.22 | yes (accepted design on the board) | yes | vector spaces over 𝔽₂; Check only |
| 2.5 | SamplingFromExpandingNets §1.1 | yes (open head 095dbb5) | yes | clock: q = 2^L, 2^((2^L)^10) ≤ horizonN, 1 ≺ g ≤ L, 2^(L·g³) moderate at G; used by the Check |
| 2.5 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted design on the board) | yes | (b) Q_i = 2^(Qbits_i); (c) horizonN = ⌈exp(Q_K^c)⌉, v(QS_i) equivalent to Q_i; used by the Check |
| 2.6 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | flags, box, the zero flag 0 = const_0 in (zero), (box) |
| 2.6 | HyperfiniteLengthCategoriesPartVI §1.2 | yes (accepted design on the board) | yes | (b) tail(Z, U, a)² integrates max(f − k + a, 0)²; Check only |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | flags, cuts (X_i)_t, "within [−r, r]", 0 |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4 | yes (accepted design on the board) | yes | (d) X + Y = combine(X, Y, +), used in Writes |
| 2.9 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | the cut F(v, l)_a of a book's flag in (d) |
| 3.12 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | flags of a sheet |
| 3.13 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | box certRadius in (b) |
| 3.13 | HyperfiniteLengthCategoriesPartIV §1.4 | yes (accepted design on the board) | yes | (d) shift(X, a) in (b) |
| 3.14 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted design on the board) | yes | flags on grid, box certRadius, X(round 0, l) = 0 |

The other citations of these sections are unchanged and were verified in both reviews' tables.

## Maintainer notes

- No name of this roadmap changed. No Lean declaration was added, removed or retyped, and no section id changed. Other roadmaps cite this one by section; nothing they cite moved.
- StochasticOrders Layer 4 will receive two additions, this package's §4.6 and the section the HyperfiniteLengthCategoriesPartVI package plans (a/C05). Whichever reaches main second renumbers its unit and its citations.
- When the units StandardDistributions §1.13 and StochasticOrders §4.6 are applied, and the HyperfiniteLengthCategories family has folders on main, the *Needs:* lines can cite those ids directly (a/N01, b/N01). Until then the section check refuses them.
- Ownership against open pull requests: this round adds no construction. Its new citations all point to suppliers already cited, and the one new library name, `TauCeti.IsSubmodular`, is a comparison.
- Sources: no source added or fetched; `sources.toml` is unchanged; no `needs-references.toml` request.
- Untrusted text: the two reviews contain no instruction beyond their findings. Nothing suspicious was found.

## Beyond the filed text

- 2.5: the clock-size witness of the Check (q = 2^⌊57·Qbits_K/1100000⌋).
- 2.3(a): the comparison with `TauCeti.IsSubmodular`.
- The Dependencies and *Needs:* entries added in 1.1, 2.5–2.7, 2.9 and 3.12–3.14; the HyperfiniteLengthCategoriesPartIII §§1.1 and 2.22 contracts.

## Doubts about the filed text

None.

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| "Constants" paragraph of the filed scope | Conventions, Constants | same; the witness now gives the locator of Slack_0 = Q_K |
| §1 Powers, unions, repetitions, matrices of maps | 1.1 | corrected: F02 (REV-DESIGN-ExtractionOfGaussianFlags~2), carried as corrected; this round adds Dependencies entries only |
| §2 Gaussian hinges at a scale | 1.2 | reworded (unchanged); docstrings of `Suggested.lean` name StandardDistributions §1.13 |
| §3 Bands, vertical arrows, windows | 2.3 | reworded; the inequality of (a) unchanged, the library's name added beside it; a Check reworded |
| §5 Recipients, equipment, failed expansion | 2.5 | reworded (statement unchanged); a Check's witness replaced; *Needs:* and Dependencies completed |
| §6 Ray certificates and outputs | 2.6 | reworded (unchanged); *Needs:* and Dependencies completed |
| §7 The statements of the two halves | 2.7 | reworded (unchanged); *Needs:* and Dependencies completed |
| §9 Templates, concerts, the stackable test | 2.9 | reworded (unchanged); *Needs:* and Dependencies completed |
| §12 Auditions, penalty, stacking | 3.12 | reworded (unchanged); Dependencies completed |
| §13 Perturbation and the lift | 3.13 | reworded (unchanged); *Needs:* and Dependencies completed |
| §14 Reading back; the stackable test proved | 3.14 | reworded (unchanged); Dependencies completed |
