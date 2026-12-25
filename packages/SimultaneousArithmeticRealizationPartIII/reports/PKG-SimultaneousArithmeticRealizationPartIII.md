# PKG-SimultaneousArithmeticRealizationPartIII

This package expands the accepted design (REV-DESIGN-SimultaneousArithmeticRealizationPartIII~2, accepted, no finding) into the roadmap folder. It writes `packages/SimultaneousArithmeticRealizationPartIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`) and `additions.json`.

Two input files are unchanged. `design/plan.json` is unchanged because no `gaps` entry turned out to be stated elsewhere. `sources.toml` is unchanged because both works are still cited with the recorded keys and locators.

The README keeps every layer, section, clause, Check and worked example of the design, with the same ids: 0.18–0.19, 1.1–1.4, 2.5–2.12, 2.20 and 3.13–3.17. It has 20 sections and 18 Checks blocks.

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| Realization of a live signal: if X is a foot of τ and f is live at X and onto, then eventually along charts some station realizes f at X (rate H_τ(X, f), cold tariffs ≤ test values, also beside spectators, height clause) and descends coldly from the chart | 1.4(b) | **Not statable.** Lacks reels, stations and prices (PressureLawsAndTaggedPacketsPartIV §2.2), configurations and costs (PressureLawsAndTaggedPacketsPartII §§1.1–1.3), and charts, traces, test values, feet, liveness and entropy at a foot (ActivationOfProjectedProducts §§1.2, 3.6–3.8, 4.11). Named in the module docstring. |
| The dye theorem / dye property | 2.11(c), (d) | **Not statable.** Besides the above, lacks worlds, Witt projections and tags, WAPI, PrismAPI, estates, sectors, studios, typed signals, the angular projection, dials and SKUs. Named in the docstring. |
| The initial stock | 3.16(b), (c) | **Not statable.** Besides the above, lacks theaters, items, houses, far targets, activation problems, the activation inequality, lifts of shards and piles. Named in the docstring. |
| The credit floor | 1.2(f) | **Stated:** `TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII.credit_floor` |

On the credit floor: it is a statement on an arbitrary additive commutative monoid with two real functions. The brief's rule on statements about free variables therefore applies to it, and the SimultaneousArithmeticRealizationPartIV red team raised that rule against a lemma of the same kind.

It is kept because the accepted design lists it among the four headline theorems of the Summary, and the first design review (its C03) recommended exactly this statement for the Lean file. The docstring says what it is: the general form of the step by which a ready reel with a one-point alphabet has height 0 (1.2(a), (b)).

As a check on its truth, it is proved in a scratch file, together with a negative control that drops tightness (see the adversarial table). A review that prefers an empty file can delete the one declaration. The README is unaffected, since 1.2(f) stays a target there.

## What the README could not support

Nothing was dropped. The three headlines above are README targets only, as the design planned. The clock identities of 1.1(a), the cone lemma of 2.6(a) and the real inequalities of 2.6(d), 2.8(e), 2.10(a) and 3.13(b) stay README-only, as the design's Conventions say.

## Notions moved down from later roadmaps

None. SimultaneousArithmeticRealizationPartIV and SimultaneousArithmeticRealizationPartV are consumers only. `depgraph.supplier_edges` on the final README finds these nine suppliers and no consumer:

- ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII;
- ConvexAnalysisAndDuality;
- PressureLawsAndTaggedPackets and its Parts II, III and IV;
- SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII.

## Duplication sweep

**Removals: none.** Each object was checked against main, the open roadmap heads, the board packages and designs of the family, and the pins:

- **Search of main and the open heads** (`roadmaps grep --readme-only`): grafted clocks and graft_n, grazing, "hazy on", washed letters, costumes, pallets, the credit floor, multi-scale attachments, the cash-out script, the dye theorem or property, subcells, "scripted over" and "promotion of a reel/stock". The only hits are this roadmap and SimultaneousArithmeticRealizationPartIV #8832, which cites 2.7(c). A hard-sphere README matched on an unrelated word.
- **Lean-side search** (`--lean-only`) for `credit_floor`, tight credit and `Credit.floor`: no match.
- **PressureLawsAndTaggedPacketsPartIV at #8422.** Its §2.2 defines tight credits and their existence (clause (o)), residuals, flights and traffic. It does not define scripts, scripted reels, extensions, promotion, upgrades, inlets of products or a credit floor; §§2.3 and 5.11 only use "promoted to a ready reel". Its DT/Graft.lean (route of 3.6) is a different file from the clock grafts of 1.1.
- **PressureLawsAndTaggedPacketsPartIII at #8415 and PressureLawsAndTaggedPackets at #7656.** Neither states that a tag on a cell passes to its subcells.
- **SimultaneousArithmeticRealizationPartII.** Its package §2.24 (fresh desks of every kit) gives, for every kit, one desk on α with e = log #α and height 0. Its route uses the library's promotion (Stock.promote, promote_e) as a step, not as a statement. It differs from 1.2(b), which says every ready reel on a one-point alphabet has height 0, and from 0.19(c). Its §2.4(c), the flight case of the cold bound, was already cited in the design's Scope.
- **The pins.** Mathlib and Tau Ceti have no reels or tags. The Mathlib and Tau Ceti facts the routes use are cited by exact name (contracts).

## Supplier additions and the plan's gaps

Both `gaps` entries of the plan name this roadmap as their supplier, so `additions.json` has three own-section records and there are no unit files:

| slug | id | title | where it belongs (sentence kept in the README) |
| --- | --- | --- | --- |
| calculus-of-reels | 0.18 | Scripts, plays and extensions | with the kits of PressureLawsAndTaggedPacketsPartIV Layer 2 (Layer 0 opening, Scope) |
| calculus-of-reels | 0.19 | Attaching, rebasing, promotion and upgrades; inlets of products; the worlds of an estate | the same |
| tags-on-subcells | 2.20 | Tags on subcells | with the branch kernels of PressureLawsAndTaggedPacketsPartIII Layer 4 (2.20 opening, Scope) |

Both homes are roadmaps still in pull requests (#8422, #8415), so the statements stay here. No entry was found stated elsewhere, so no entry was removed. `additions.package_problems(pkg, name, plan, content/TauCetiRoadmap)` returns `[]`. The README has no `gap:` token and no "must provide" line (full gate `gaps=0`).

## Corrections applied

The accepting review left two small corrections and one format note. All three are applied.

- **C01 (3.14 Check).** The last clause now says that with u = 1 the same estimates give only 2·#Axis·log #Ω ≤ 2s^(−4)·#I, which exceeds s^10·base·#I. This holds because base = n·#𝔇/ρ ≤ n/s (ρ ∈ [1, G], #𝔇 ≤ 1/s by SimultaneousArithmeticRealization §2.8) and n ≤ s^(−1/10000), so s^10·base < 1 < 2s^(−4). The clause adds the instance #I = 1, #Ω = 2: 2·#Axis·log 2 ≈ 1.39·10^6.
- **C02 (flank-fee witness).** The Conventions now give the fee "of the unit vector at ∗" (1) and "of its negative" (0). The witness no longer writes e₁, which 2.6 uses for an axis of ι.
- **N01 (status lines).** The status lines of 3.15 and 3.16 now name the product laws as "PressureLawsAndTaggedPacketsPartIV §2.2, API; DT/Family.lean, H_tuple, ht_pi", the wording their routes use.

The package stage made these changes of its own:

- **Formal statements.** The Conventions bullet is now in the present tense and names `credit_floor`. Clause 1.2(f) carries the name.
- **Universes.** The Universes bullet adds that the monoid of 1.2(a), (f) may lie in any universe, as in the Lean statement.
- **Filed citation of ActivationOfProjectedProducts §5.14.** The filed Scope cites "ActivationOfProjectedProducts §14", which records the realization as not stated in that roadmap's Part I. This citation was absent from the design. The Layer 1 opening now carries it: ActivationOfProjectedProducts §5.14, items 8 and 10, at board head 103f10e.
- **Citation form of the family suppliers** (next section).

## Departure: the four family suppliers are off the Needs lines

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII have no content pull request. Their state on the board:

- ActivationOfProjectedProducts: design #44388 at 103f10e.
- ActivationOfProjectedProductsPartII: design #44391 at d5ed447.
- SimultaneousArithmeticRealization: three competing designs, #45053 at 0a2018a, #45010 at 0ddc6b2 and #45034 at d96a925.
- SimultaneousArithmeticRealizationPartII: accepted design, package #44996 at 619ecda. It is in ORDER.txt, just before this roadmap.

With the design's signed citations on the Needs lines, the section check on the design README gives 99 `UNRESOLVED … no roadmap has that name` lines. All of them are on the 14 Needs lines that name the family; the design's lines 198, 229, 263, 332, 361, 396, 421, 457, 485, 512, 561, 586, 620 and 646 were flagged. None is on a Dependencies paragraph, although those paragraphs carry the same citations signed. The package gate refuses any nonzero count (`section-needs`).

What the package does:

- The family items are dropped from the 14 Needs lines (script `dropfamily.py`).
- They stay signed in each layer's Dependencies paragraph, section by section. A check script (`depsync.py`) confirms that every dropped item is in its section's Dependencies entry: 0 problems.
- They also stay signed at the claims of the statements and routes, in Scope and in the contracts.
- A Conventions bullet, "Needs lines and Dependencies", says where these prerequisites are listed.

Result: section check 0 findings, dependency check 0 problems, and `supplier_edges` keeps all nine suppliers.

This is the form of the accepted SimultaneousFeasibilityOfPricesPartIV package. It keeps the section signs that the first design review's F01 asked for. The alternative is the bare form of SimultaneousArithmeticRealizationPartII and Part IV, which the reviews of those packages raised (as P2 and as C01).

**For the maintainer:** once these four roadmaps are on main or in content pull requests, their signed citations can move back onto the Needs lines unchanged.

## Supplier citations re-read at the current heads

The design review read the family at older heads. I re-read each supplier and compared the cited sections, as follows.

- **ActivationOfProjectedProductsPartII**, from e5e36a7 to d5ed447. 45 changed lines, none in a cited section's statement. The changes are its ConvexAnalysisAndDuality addition wording, chunks moved to ActivationOfProjectedProductsPartIII §2.18, and §5.11(b) in a comment.
- **SimultaneousArithmeticRealization**, from 85e0b3d to the three open heads. The x64 and x65 heads change only the Summary, Conventions, a 4.16 needs line and the consumer list. The x63 head renames SimultaneousFeasibilityOfPrices §1.5 to SimultaneousFeasibilityOfPricesPartII §0.5 in 2.7–2.10, adds wires W(a) and air to 2.10(c), and gives 2.8 a sentence on positivity. The dial inequalities, stages (ρ ∈ [1, G], #𝔇 ≤ 1/s), theaters, items (A.e ∈ [0, G^4]), houses, §5.18 and §5.19 are unchanged.
- **SimultaneousArithmeticRealizationPartII**, from design 36317db to package 619ecda. Only needs lines change, plus 2.24's ownership sentence. §§2.3(a), 2.4(c), 2.5(a) and 3.7(c) are unchanged.

Every family id the README cites is a heading at those heads: ActivationOfProjectedProducts 1.1–5.13 as listed; ActivationOfProjectedProductsPartII 1.1–4.16; SimultaneousArithmeticRealization 2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19; SimultaneousArithmeticRealizationPartII 2.3, 2.4, 2.5, 3.7. The sections of PressureLawsAndTaggedPackets and its Parts II–IV are read by the section check at #7656, #8410, #8415 and #8422, and resolve.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.14 | SimultaneousArithmeticRealization §2.8 | yes (x63/x64/x65) | yes | ratio ρ ∈ [1, G], #D ≤ 1/s: used in the reworded Check (C01) |
| 3.14 | SimultaneousArithmeticRealization §3.12 | yes | yes | (b): base = n·#D/ρ |
| 1.4 (Layer 1 opening, prose) | ActivationOfProjectedProducts §5.14 | yes (103f10e) | yes | items 8 and 10: the savings bound of Theorem 8.40 (2) and "Realization" not stated there |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes (619ecda) | yes | (c) unchanged since the design head |
| 2.7–2.12 | ActivationOfProjectedProductsPartII §§2.6, 3.12, 4.15, 4.16 | yes (d5ed447) | yes | unchanged in substance since e5e36a7 |

## Adversarial pass

The table covers the statements written or changed here, plus the headline arithmetic, recomputed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `credit_floor` (1.2(f)) | R = ℕ, B = 0, μ = −1, r = 0; the trivial monoid with μ = B = 0; additive B | Negative control: μ ≤ B and r + B(z) ≤ B(x + z) hold, but r = 0 > −1 = μ(x). Tightness fails, since n(−1 + ε) − 1 < 0 for ε < 1. Proved in Lean as an `example` (`¬ ∀ μ B …` without tightness). Trivial monoid: r + 0 ≤ 0 gives r ≤ 0 = μ(0). Additive B: μ = B and r = B(x) give equality. Full statement proved in a scratch file: induction n·r + μ(z) ≤ B(n•x + z), then n·r < n·(μ(x) + ε) | true; tightness needed | none |
| `credit_floor`, the Lean context | `#check @credit_floor` | `∀ {R : Type u_1} [AddCommMonoid R] (μ B : R → ℝ), (∀ z, μ z ≤ B z) → (∀ x ε, 0 < ε → ∃ n, 0 < n ∧ ∃ y, B (n • x + y) < ↑n * (μ x + ε) + μ y) → ∀ x r, (∀ z, r + B z ≤ B (x + z)) → r ≤ μ x`. Every binder is in the signature and there are no section variables | agrees with 1.2(f) | none |
| Flank-fee witness (C02) | n = e_∗, n = −e_∗; the face e₁ − e_∗ at u = 1 | (1 + 1)/2 = 1; (1 − 1)/2 = 0; Riesz vector with ∗-coordinate −1 and norm √2, fee (1 − 1/√2)/2 = 0.146447 | true | reworded |
| 3.14 Check (C01) | u = s^(−20); u = 1 with #I = 1, #Ω = 2; #Ω = 1 | 2·s^(−1)·s^20·#I·s^(−3) = 2s^16·#I ≤ s^10 ≤ s^10·base (base ≥ 1). At u = 1: 2s^(−4)·#I against s^10·base ≤ s^(9 − 1/10000) < 1, and 2·(10^6 + 6)·0.693147 = 1386302 > 1. At #Ω = 1 the fee bound is 0, so the old wording "not below" was false there | true as reworded | reworded |
| 2.6(d) | u = 1, 0.1, every u > 0; ι = ∅ | (1 − 1/√2)/2 = 0.146447 ≤ 1/4; (1 − 0.1/1.004988)/2 = 0.450248 ≤ 2.5 = 1/(4·0.1); 2√(u² + 1)(√(u² + 1) + u) ≥ 2(u² + 1) ≥ 4u. ι = ∅: no faces, the cut-out set is Mom, not a cone | true; ι nonempty needed | none |
| 2.8(e) | δ = 0, 0.5, 0.79, 0.8, 0.9, 1 | (1 − δ)e^(2δ) = 1, 1.359141, 1.0195, 0.9906, 0.604965, 0; (1 − δ)(1 + 2δ) = 1 + δ(1 − 2δ) ≥ 1 on [0, 1/2] | true with δ ≤ 1/2 (the shim exists up to δ ≈ 0.797; the bound stated is the one proved) | none |
| 2.11(c) constants | d = 10^6; M = max(d, log(1/ε)) | 2#Axis = 2000012 ≤ 3d = 3000000; log((η³)^(2#Axis)) = 2#Axis·300300·log(1/ε) ≤ 900900·d·log(1/ε) ≤ 10^6·M² ≤ M^10000/2 ≤ N/2; 4/ε + 8 ≤ ε^(−2) for ε ≤ 3/4; 3d·ε^(−1)·ε^100098 ≤ ε^100096 ≤ ε^100000; 1/ε + N/2 ≤ 3/(2ε) ≤ 2/ε = Λ, as N ≤ 1/s ≤ 1/ε | holds | none |
| 3.13(b) | N = 10^6, i = 2N − 1, b = 1; b = N^10 | room(1, 2N − 1) ≈ 0.25·10^60 + 2·10^54 + 1 < 10^60; room(N^10, 0) = 1.25·N^10 > N^10; trim(2N − 1) ≤ s^5/4 + 2N·s^6 ≤ s^5 (2Ns ≤ 3/4); N^8 − N^6 ≥ 16·N^(1/10000) ≥ 16·log(1/ε) | holds; b ≤ 1 needed | none |
| 3.13(c) | k = 2, z = −2; the bound | valMinAbs of the class of −2 in ℤ/4 is 2 ≠ −2 (excluded by 2|z| < 2^k); log 2 + N^10 < n·N^(−100), as n ≥ N^10000 | holds | none |
| 3.15(b) | k ≤ s^(−2) | (b₀ − a₀)·2k = 4s^20·ε^6·k ≤ 4s^18·ε^6 ≤ s^10; g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9 | holds | none |
| 3.16(a) units | one colour, one slot, #𝔇 = 1; general #𝔇 | Σ_p unit = (n/ρ)·#r·2N·ω(c) = n·#r·2N·W; in general (n·#𝔇/ρ)·#r·Σ_l 2N·ω(l) = n·#r·2N·W, as W = (#𝔇/ρ)·Σ_l ω(l) | holds | none |
| Needs lines without the family | the 14 lines; the Dependencies paragraphs | every dropped family item is in its section's Dependencies entry (script, 0 missing); no section's Needs line is empty (1.2, 2.9, 3.13, 3.15 keep own or PressureLawsAndTaggedPackets items) | consistent | Conventions bullet |

## Elaboration

`lake env lean packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout, finished in about 3 s. Output, verbatim:

    Suggested.lean:56:8: warning: declaration uses `sorry`

That is exactly one `sorry` warning and no other message. The first run, with `import Mathlib.Data.Real.Basic`, also printed a deprecation warning naming `Mathlib.Basic.Real.Basic`; the import was replaced by that module. With `#min_imports` appended the file printed "Imports are minimal." There is no `set_option`, no sorry'd data and one declaration.

Mechanical binder check: `#check @…credit_floor` in a scratch copy gives the type quoted in the adversarial table. It agrees with 1.2(f); nothing changed.

## Dependency check

    depcheck: 128 roadmaps, 601 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. An earlier run, before the Layer 1 sentence was added, gave `127 roadmaps, 594 edges, 0 problem(s)`; the totals move with the index.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 7d764fec28ab (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Full gate (scratch clone of content at 7d764fe, `--supplier-gaps add`)

    gate SimultaneousArithmeticRealizationPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The content checkout was unchanged afterwards (`git status` empty).

## Ownership against open pull requests

Checked by object over main and the 500 open heads with `roadmaps grep`, and by reading these texts:

- PressureLawsAndTaggedPackets and its Parts II–IV at their heads;
- the four family texts at their board heads;
- the sibling packages SimultaneousArithmeticRealizationPartIV and SimultaneousFeasibilityOfPricesPartIV.

Layer 0 and 2.20 are owned here because their homes (PressureLawsAndTaggedPacketsPartIV Layer 2 and PressureLawsAndTaggedPacketsPartIII Layer 4) are roadmaps still in pull requests; the sentences saying where they belong stay.

The roadmap's own name `credit_floor` is used by no other roadmap's Lean file.

SimultaneousArithmeticRealizationPartIV (#8832) cites 1.4(a), (b), (d), 2.7(c), 2.12(a), 3.13(a), (b) and 3.16(b), and the filed text of SimultaneousArithmeticRealizationPartV cites 2.7(b), (c), 2.9(a), (b), 2.11(b), 2.12(c), (d), 3.13(b), (c) and 3.16(b). All of these ids are kept.

## Sources

The two entries of References are the same collection: OAI26TSF, the manuscript, and OAI26lib, its formal library. Statements I take to be new with that collection are every object and theorem of Layers 0–3:

- the calculus of reels;
- grafted clocks and multi-scale attachments;
- screens, blanks, echoes and mirrors, and the credit floor;
- the cash-out script, realizations and cold descent;
- haze, crispness and cut induction;
- walls and broadening;
- lit and washed letters and costumes;
- grazing, shims and inked letters;
- shades;
- short representatives, tilts, the spill fee, peeling and dressing;
- the dye theorem and minting;
- starters, room and trim; pallets and sources; flights; pools and the initial stock.

The classical facts the routes use are cited to the pinned libraries by exact name:

- strict separation: `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point`;
- `IsClosed.add_left_of_isCompact`;
- `ZMod.valMinAbs_spec`;
- `Real.add_one_le_exp` and `Real.log_le_sub_one_of_pos`;
- Farkas' lemma through ConvexAnalysisAndDuality §1.4, which cites Borwein–Lewis Lemma 2.2.7, and Tau Ceti `Matrix.exists_nonneg_mulVec_eq_iff`.

No other text was fetched. `needs-references.toml` was not written, and `sources.toml` is unchanged.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (paragraph) | Summary; Conventions "Numbering"; Downstream consumers | reworded. The citation "ActivationOfProjectedProducts §14" follows that text to its §5.14, carried in the Layer 1 opening |
| Deep terms (paragraph) | Conventions "The field and the hypotheses" | reworded. "PL §4" is PressureLawsAndTaggedPackets §2.1, "PL-III §7/§8/§9(c)" are §§3.7, 3.8, 4.9 (numbering table), and "Part II §4(b)" for traffic follows to PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3(a) |
| Statuses (paragraph) | Conventions "Sources and status" | same |
| Owned elsewhere (paragraph) | Scope and ownership; Exact supplier contracts | reworded |
| Notation (paragraph) | Conventions "The letter supply", "Words with other meanings", "Letters" | reworded (letters renamed: K → F for the field, Z → J, H → η, m → θ, s → V) |
| Reel vocabulary (paragraph) | 0.18, 0.19 | moved and made precise (Layer 0) |
| §1 | 1.1 | reworded; (a) for every horizon |
| §2 | 1.2 (a)–(e) | same; (f) added beside it |
| §3 | 1.3 | reworded (wt_K → wt_F, s → V) |
| §4 | 1.4 | same |
| §5 | 2.5 (a)–(d), with (e) in 2.20 | moved: (e) unchanged in its own section, 2.5(e) points to it |
| §6 | 2.6 | same; route of (d) shows 1/(4u) ≤ 1/u |
| §7 | 2.7 | reworded (side w, costume ℓ) |
| §8 | 2.8 | reworded (Z → J) |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded (H → η) |
| §11 | 2.11 | (a) stated for any nonempty ι; (b), (c) same; (d) added |
| §12 | 2.12 | reworded; (a) says what the image of a station is |
| §13 | 3.13 | same |
| §14 | 3.14 | same; its Check reworded (C01) |
| §15 | 3.15 | reworded (Z → J, a, b → a₀, b₀, σ → χ); status line names PressureLawsAndTaggedPacketsPartIV §2.2 (N01) |
| §16 | 3.16 | same; (c) added |
| §17 | 3.17 | reworded (item 1 as a formula) |
| Why it matters (end goal) | Summary, first two sentences | reworded |

No filed statement was changed in substance. No row reads `corrected:`, because no repair has corrected a filed statement. No filed statement is `NOT CARRIED`.

## Beyond the filed text

- Layer 0 stated precisely: 0.18 and 0.19, with their Checks.
- 1.1(a) for every horizon; 1.2(f), the credit floor in general, stated in Lean.
- 2.6(d) with 1/(4u).
- 2.11(a) for any nonempty ι, and 2.11(d) and 3.16(c) without the hypotheses WAPI and PrismAPI.
- 2.20 as a section of its own.
- The Checks and worked examples, the Conventions witnesses, and the Conventions bullet on Needs lines and Dependencies.
- The Layer 1 sentence citing ActivationOfProjectedProducts §5.14.

## Doubts about the filed text

None. I did not build the collection's Lean development, so its statuses are carried as filed: "proved in the collection's Lean development" means a declaration with a closed term stands in the named file at commit 25d68c0, as the Conventions say.
