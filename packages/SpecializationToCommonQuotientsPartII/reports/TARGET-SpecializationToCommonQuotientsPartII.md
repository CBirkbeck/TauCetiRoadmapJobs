# Triage report — TARGET-SpecializationToCommonQuotientsPartII (board issue #45915)

Verdict: **part-ii**, name SpecializationToCommonQuotientsPartII, base SpecializationToCommonQuotients.
The brief is `packages/SpecializationToCommonQuotientsPartII/target.md`; it binds the design to
C1–C12 and the general target G1.

## 1. Consolidation with the open board

Compared by object (setups, global slot, remote primes, register, nodes, corrected slot bundle,
Passage, Soundness, Tight, depiction) with every open target and design of the brief's list.

- **SpecializationToCommonQuotients (#45914, claimed, no file).** Read its issue body (read-only).
  It holds §1 penalties and the mask lemma, §2 (a)–(h) correction data, ports and readings,
  corrected curves, carrying and credit, compatibility, the degree/volume/pole formula, wheels,
  nested minimisers, §3 (a)–(i) sampling rings, panels, walks and the window. None of the objects
  above. It is the base: this part specialises Part I's general corrections to one construction.
- **SpecializationToCommonQuotientsPartIII (#46087) and PartIV (#46088), available.** Read both
  bodies. Part III proves Soundness (with Passage) and states and proves passage-plus; Part IV proves
  Tight given Soundness. Both list "SpecializationToCommonQuotientsPartII (Part II), all of it" under
  owned elsewhere and cite it by filed ids. Consumers, not overlaps.
- **HorizontalLengthAndPrimeStencils I/II (DESIGN #47802, #47807).** Their briefs restate RC/Lens
  files (hits, feeds, horizontal length, lens crossings). HPS I's brief, C8 and its duplication
  list, assigns M1 Definition 7.3 and Proposition 7.7 to this part. No shared statement.
- **SlotBundlesOfStations, InternalWeakCurves I/II (blocked designs).** Raw slot bundles, weak
  curves; suppliers here.
- InterpolationByReferenceFlags, SimultaneousVerticalRestriction, PointInsertionForFlags,
  FrobeniusShearsOnGrids VI, CalibrationOfShiftedHeight II: they cite this part (section 4 below);
  none restates a clause of it.

No merge: nothing else on the board plans these objects.

## 2. Is it planned already?

Searches (all returned no owner):
- `roadmaps grep -i --fixed` over main and all open roadmap pull requests for "corrected slot",
  "global slot", "remote prime", "SpecializationToCommonQuotients", "corrected bundle",
  "RankCircuits/SQ" and "SQ/": no match for the first five. "Soundness" matched only unrelated
  uses (checker soundness, predicate logic). "RankCircuits/SQ" and "SQ/" matched only
  RestrictionToSynchronizedIntervalsPartIV (ER/Dense/Bench, unrelated) and RSI VI's citation of
  SQ/Units.lean (its 1.4, which this part cites for congruences modulo N·O_K).
- Board packages (`packages/*/{target.md,README.md,design/README.md,filed.md,*.lean}`) for
  "corrected slot|global slot|remote prime|RankCircuits/SQ|SQ/(Setup|Portal|Slot|Passage|Carrier|Tight)":
  hits only in HPS I's brief (the assignment above), HLC VI (restates SQ/RawPts.lean, not one of this
  part's files) and RSI VI (SQ/Units.lean, cited here).
- Board issues (read-only `gh issue list --search`) for the roadmap's name: 17 issues, all the
  STCQ family or consumers.
- Pinned Tau Ceti: no station, internal prime, scale or ultrapower machinery (grep for
  `structure Station`, `HPrime`, `Hyperfinite`, `Ultraproduct`: only unrelated model theory and
  forcing files).
- Pinned Mathlib: only the elementary facts the routes cite (section 6).

## 3. Part II, and its numbering

The filing is Part II of a four-part roadmap whose Part I is claimed. It starts where Part I stops
(Part I's general corrected bundles and degree formula, its §2(f)(vi), are applied to the setup's
correction) and supplies in the same direction. Hence `part-ii` on SpecializationToCommonQuotients,
as for HorizontalLengthAndPrimeStencilsPartII, whose base was claimed at the time of its triage too.

Ids (C2). Fifteen open filings cite this part by filed ids down to sub-items. Tallied from the
saved issue bodies: `SCQ II §1(a)` 20 times, `§5(a)(iii)` 16, `§1(f)` 11, `§5(a)(i)` 10, `§1(e)`
10, `§2(f)` 9, `§1(d)` 8, `§5(b)(iii)` 7, `§4(c)` 7, `§4(a)` 6, `§5(b)(iv)` 5, `§3` 5,
`§2(h)(vii)` 5, and others including `§2(i)(ii)`, `§2(i)(iv)`, `§3(i)`, `§3(iii)`, `§1(e)(iii)`,
`§4(d)(5)`; Part III also `Part II §2(f)(ii)–(iii)`, `§2(h)(v)`, `§2(g)(i)`, `§1(e)(v)`; Part IV
`§5(a)(i)–(iv)`, `§5(b)(i)`, `(ii)`. Filed §N(x) = N.m keeps every one of them valid. Five layers
(the filed Layer 3, §§3–4, split into Passage and Soundness/Tight) make the major id equal to the
layer, as in the family's other designs.

Supplier ids (C3) were read from their READMEs or briefs on the board: RSS I/II/III and RSI I/III/VI
and LDTE board package READMEs (item L.k = filed §k: RSS II 3.15 is the lens page with clauses
(1)–(12), 3.16 the factory with unit = 1; RSI I 3.7(a) compact = full stock, 4.12(c) stations; RSI
VI 1.4(b) lifts and congruence modulo N·O_K, 1.10(a)–(b) changeY, verY, brY laws; LDTE 3.8(b)
PlaceAPI); HLC I/II/III design READMEs (HLC I 4.9 locality; HLC II 1.1, 2.6, 4.12; HLC III 3.13,
4.15); IWC I brief C1 (2.10, 3.12–3.15, 4.19, 4.21), IWC II brief C1 (2.9, 2.12); SBS brief
(minor = filed); HPS I brief C2 (L.k), HPS II brief C1 (§2(k) = 2.11; its filed §2(k) contains
"for a live slot s, rad(s) is sized on s"). RankAndOrderOfVanishing at the head of PR #7620
(`roadmaps show --pr 7620`): Layer 4 "an effective count of primes", 4.1 the prime count with one
constant on [1, ∞); 5.1–5.4 are the radial bound and joint statements. So the filed "§5" for P is
stale (C1).

## 4. Consumers

Fifteen filings, listed with the ids they cite in the brief: STCQ III (#46087), STCQ IV (#46088),
IRF I, II, IV–VIII (#46008, #46158, #46374, #46375, #46420, #46490, #46622), SVR II–IV (#46287,
#46491, #46554), PIF I (#46092), FSG VI (#47367), CSH II (#47029). None asks this part for an
addition (searched every body for "addition" near `SCQ II`/`Part II §`: the only additions named are
to Part I §2's Needs line, ConvexAnalysisAndDuality §2.3, HLC III §8 and VerticalFluxReductionPartII
§12). SVR II relies on "§1(a), so P is never a separate hypothesis"; G1 keeps the filed setups, so
that remains true.

## 5. Checks of the filed mathematics

Against the Lean (OAI26lib at 25d68c0; witness `OAI26lib line N` of each file's extraction, which is
file line + 4):
- SQ/Setup.lean: `Fixture` (lines 22–41: three primes in the menu, distinct and ≠ q, num ≼ 1 for
  p₀, p₁, p₂, q, the Ram and diff clauses, `effective : PNT.Effective` at line 41 = file line 37) and
  `Setup` (lines 55–67: the seven scales with the gaps, logR, logn, logdg, cover). Matches 1.1 and
  the filed locators (:18, :37, :51).
- SQ/Read.lean lines 29–98: pixel, read, spin, cost, reading_slot, cost_slot, slot_mod_iff,
  slot_degree (line 89, file line 85), slot_volume. Matches the headline 2.6(i)–(iv) exactly,
  including "for all s, x, M" in (ii) and "live s, ready M" in (iii), (iv).
- SQ/Passage.lean lines 26–35: class Passage with forward (hypothesis f-moderate min(d, 0)) and
  strong (Stable at Ω, f-moderate raw degree). Matches 3.1.
- SQ/Carrier.lean lines 35–109: space, globalSec, sky, Fixed (scalar-stable at (B, J)), skin, Paid,
  scope, scan, Depicts (fixed, paid, f-tiny δ/len), command, Carrier with the ten fields (wheel,
  command_scalar, read_top, invariant, read_dim, cost_gap, scan_top, scan_dim, scan_spin, density),
  class Soundness extends Passage. Matches 4.1–4.2.
- SQ/Clean.lean lines 25–56 and SQ/Tight.lean lines 23–50: source, loss, debt, Regular, Clean, enter,
  enterY, loose; class Tight with loss_nonneg, loss_le, source_upper, source_lower, spec_enter, loose,
  loose_rebate (the refund sum over `k.roof.pays`). Matches 4.3–4.4; debt_nonneg and
  Depicts.ev_source match 5.3.
- Declaration names of the filed Source lines spot-checked present in Portal, Slot, Register, Rate,
  Geometry, Portrait and VerBill; Lens/Horizontal.lean line 122 (file line 118) is hl_slope_lower,
  the slope bound cited as HPS I §2(c)(3).

Arithmetic of the routes, rechecked:
- 1.2: b/a = 1 + 1/J; 1 − a/b = 1/(J + 1) ≥ 1/(2J) iff J ≥ 1, and b/a − 1 = 1/J. t = span/ℓ gives
  T·J ≤ t ≤ 2J(T + W). ν_Γ = t(1/R − 1/(R + R/J)) = span/(ℓ·R·(J + 1)) ≤ 2(T + W)/R. self_Γ ≤
  2J(T + W)·2(T + W)/R·log(4J), J-moderate over R, hence J-tiny.
- 1.3: R ≤ num(p)² with R infinite makes num(p) infinite, so p is none of p₀, p₁, p₂, q and not
  ramified; π(N) = count of primes below N + 1 ≤ N + 1 (Mathlib defines primeCounting through
  primeCounting' and Nat.count; Nat.count_le), so card ≤ R² + 1.
- 1.5: card(pool) ≤ cap + 1 by the same count (num ≤ cap as diff ≥ 0). (i): 2·diff + 3·log p ≤
  3(diff + num) ≤ 3·cap and t·ν ≤ 2·self give ≤ 6·cap·self ≤ 10·cap·self. (ii): the sum over the pool
  of card(pool) terms gives extra·self.
- 2.1: log N_i = n·fare(p, depth p) ≤ n·J + log p ≤ n·J + 2·log R; with n ≥ 1, J ≤ R, log R ≤ R:
  (R² + 1)(n·J + 2·log R) ≤ 2R²·3nR = 6nR³, and 6 ≤ R²·log 2 for R ≥ 3. A remote prime is ≥ √R, not
  g-moderate, so 16b + 4 ≤ num(p) for g-moderate b.
- 2.3: dim node = res(thick·ν_Γ·log p) from RSS II 3.15(3) at unit = 1; at a miss thick = 1/n and
  1/n is G-tiny (the filing's 1.4 already uses log p₀/n G-tiny), so the dimension is 0.
- 2.5: PlaceAPI enters exactly the four clauses of 2.5 and the two of 2.7(ii): six, as filed.
- 5.2(iv), the last bound: ν_s = (t/a)(1 − a/b) ≤ (t/a)·log(b/a) = μ_s/a_s and b_s ≤ 2a_s give
  b_s·ν_s ≤ 2μ_s; with D(U, V) ≤ b_s(hl(U ⊔ V) − hl(V)) and (hl(U ⊔ V) − hl(V))/ν_s ≤ₐ_f D(X, Y)/len,
  D(U, V)/μ_s ≤ₐ_f 2·D(X, Y)/len.
- 5.1(iii): res(W)/res(len) = 1/res(m) = c, so debt(Z) = c·dim Z − dim source(W, Z).

Generality (G1). The filing says no proof of this part uses P, and its Lean puts P in `Fixture` as
the field `effective : PNT.Effective`. P(1/2), |θ(y) − y| ≤ C·y^(1/2)(1 + log y)², is von Koch's
equivalent of the Riemann hypothesis; RankAndOrderOfVanishing 4.1(c) obtains it from the Riemann
hypothesis. So every theorem of Layers 1–2 and 5.1 is stated for bare setups (without P(1/2)); the
three statements keep the filed quantification (their proofs in the later parts use P). No other
filed statement is a special case: 2.9 is already stated for any compact cold category and graded
curve, and 2.6 is an instance of Part I §2(f)(vi) by design.

Placement notes (C10–C12). 1.6's res-of-sums clause is HyperfiniteLengthCategoriesPartII 4.12(a)–(b)
at a transferred standard finite type (4.12(a) lists "transfers of finite standard types" as small;
4.12(b) gives Σ_s(res ∘ g) = res hsum_s g for g moderate on s): a recall. 2.9(iv) is the case a = b
of InternalWeakCurves §21 as filed (searched IWC's filed text: "an inverse of f … have budget
c + vol_b − vol_a" and "d U ≤ₐ_σ d_b(f U) + c for injective f"): a corollary, kept with its id because
SVR II cites §2(i)(iv). Tight (5) is structural; SBS's filed §14(b) and §17(a) and 1.6 may prove it
here (C12, optional). No supplier is on main, so no addition is planned.

## 6. Libraries

Mathlib at the pin, each read where it stands: `Real.one_sub_inv_le_log_of_pos` and
`Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean, namespace Real);
`Nat.primeCounting` and `primeCounting'` (NumberTheory/PrimeCounting.lean; π n = π'(n + 1) =
count Prime (n + 1)); `Nat.count_le` (Data/Nat/Count.lean); `Finset.exists_max_image`
(Data/Finset/Max.lean); `padicNorm.nat_eq_one_iff` and `padicNorm.mul`
(NumberTheory/Padics/PadicNorm.lean); `Nat.le_ceil`, `Nat.ceil_lt_add_one`
(Algebra/Order/Floor/Semiring.lean). Tau Ceti: nothing on stations or internal objects (section 2).
So no headline is statable at the pins; C9 lists six real-number standard forms for
`Suggested.lean`, each checked by hand above (not elaborated: the triage brief gives no Lean
command).

## 7. Sources

- OAI26BSD (M1) fetched into `sources.toml` through the sources service (author-page, certified;
  the same file and key as HPS I's manifest). Locators checked in the extraction, printed pages read
  from the running heads: Definition 7.2 at OAI26BSD line 20790 (p. 417); Definitions 7.3 and 7.5 at
  lines 20804, 20838 (p. 418); Definition 7.6 at line 20852 (p. 419); the standing assumptions and
  f ≪ W ≪ T ≪ J ≪ R ≪ working scale ≪ Ω, B = R(1, e^δ), δ = 1/J, at lines 20902–20946 (p. 420);
  Proposition 7.7 with items (1)–(4) at lines 20953–20976 (p. 421); Definition 7.16 at line 21681
  (p. 435); §7.4.5 at line 22023 (p. 442); Definitions 7.22 and 7.23 at lines 22116 (p. 444) and
  22150 (p. 445); |n(U)| ≤ ανT + O(W^c) at line 24218 (§7.6.5, p. 486); inequality (7.13) at line
  24512 (p. 492). The filed "l.N" numbers are lines of another text extraction (offsets of about 840
  to 990 against this one); the roadmap cites printed numbers and pages only (C7).
- OAI26lib: SQ/Setup.lean fetched with the manifest; the other 27 SQ files and Lens/Horizontal.lean
  fetched at the same commit without the manifest (one 503, retried). All 29 read.
- `sources check` on the manifest: 0 problems. No text is missing; `needs-references.toml` was not
  written.

## 8. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for any action outside the
job. No suspicious passage to report.
