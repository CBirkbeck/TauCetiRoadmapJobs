# Report: DESIGN-SimultaneousFeasibilityOfPrices

Deliverables: `packages/SimultaneousFeasibilityOfPrices/design/README.md` (the design in README form),
`packages/SimultaneousFeasibilityOfPrices/design/plan.json` (36 targets in 5 layers, 3 suppliers,
8 consumers, 1 gap), `packages/SimultaneousFeasibilityOfPrices/sources.toml` (3 certified entries).

## What the design covers

Part I of the four-part family. It states, in five layers whose minor ids are the filed section
numbers (1.1–1.7, 2.8–2.10, 3.11–3.13, 4.14–4.17, 5.18–5.20) plus one new section 1.21:

- Layer 1: grids and shapes over ℤ/m with the counting of slots by colour (1.1(b)) and its
  generalisation to a finite alphabet per colour (new 1.1(f)); slot lists, contexts over arbitrary
  alphabets, clocks, queries, tables; catalogs; tokens and forks (1.2); the stitching of tests
  (1.21, moved down, see below); Invariant, LocalCore, Local (1.3); blocks, bundles and prices
  (1.4); the tower of scales (1.5); rolls, coupons, palettes (1.6); the inventory contract (1.7).
- Layer 2: slot lists, bags and sums (2.8); reindexings, Same blocks, piles, taps, rewiring (2.9);
  tapes, scenes, stitching facts, unmixing, data processing, clamps (2.10).
- Layer 3: stamps, ports, wallets, availability, moves (3.11); production, execution, the twelve
  wallet laws, wallet banks (3.12); the inventory theorem recalled without a status, with the
  comparison to OAI26TSF Theorem 9.9 (3.13).
- Layer 4: cabinets, books and the reduction to books (4.14); probes and atoms (4.15); separation
  from the open negative orthant (4.16, a citation of the addition to ConvexAnalysisAndDuality);
  excess, blending, baskets, plays and the threat of an unsolved book (4.17).
- Layer 5: subadditivity, starts, rates, marginal bounds (5.18); exchange, contamination, fog, asks
  (5.19); discrepancy, risk and the execution bound (5.20), with the Shannon comparison.

End goal (Summary): the three results of the filed "why" (zeros of elliptic L-functions on the
central line, rank equal to order of vanishing, finite Ш), reached through the realization theorem
of SimultaneousArithmeticRealizationPartV, the inventory theorem of
SimultaneousFeasibilityOfPricesPartII and the bank of a ready expedition of
SimultaneousFeasibilityOfPricesPartIV (named from the filed text and the consumers' triages).

## Suppliers, as resolved

| Supplier | State | Cited | Form on Needs lines |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets | open PR #7656 (ORDER line 62) | §1.6 (read at head 4300cfd) | signed |
| PressureLawsAndTaggedPacketsPartIV | open PR #8422 (ORDER line 537), board package | §1.1, clause (o) (read at head 3406cbf; identical to the board README) | signed (the section check resolves it against #8422; a scratch probe with `§1.99` came back UNRESOLVED, so the citations are read) |
| ConvexAnalysisAndDuality | main 5006ff2 | the addition §1.5 (planned gap) | layer form "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)" |
| EntropyAndSourceCoding, DiscreteTimeFinance | main | §1.1, §1.4 | compared only (no Needs line) |

`additions.accepted_ids` on ConvexAnalysisAndDuality Layer 1 returns ['1.5', '1.6', '1.7', '1.8',
'1.9']; 1.5 is the next free id and no roadmap (main or open heads) cites ConvexAnalysisAndDuality
§1.5.

## Notions moved down from later roadmaps

- **Stitching of tests (1.21).** The filed §§3 and 10 cite "ActivationOfProjectedProducts Part I
  §3(d)" for stitching. ActivationOfProjectedProducts is not in the merge order, has no design on
  the board (only `target.md`) and no roadmap pull request, so it cannot be a supplier. Stitching is
  stated here as 1.21, at the generality of tests on any type (OAI26lib ER/LEX/Stitch.lean), with
  the closure facts the roadmap uses (larger tests, pull-backs, shifts, the tap generator, sums,
  the left rule). ActivationOfProjectedProducts' §3(d) uses it for the contexts of the flow of a
  kit; its design should cite SimultaneousFeasibilityOfPrices 1.21 (Scope and ownership says so).
  The section is placed between 1.2 and 1.3, where it is first used; the gates accept it there.

## Proposed Part IIs

None.

## Gaps

- `convex-set-alternatives` → ConvexAnalysisAndDuality, Layer 1: convex sets and cones, new §1.5
  "Alternatives for convex sets": statements (1) (convex set, open negative orthant, ⟨p, x⟩ ≥ 0)
  and (2) (compact convex set, closed orthant, ⟨p, x⟩ > 0), routes from Mathlib
  `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`, the filed Check and
  classification. It is the filed addition (filed §16, Needs). Needed by 4.16 and 4.17(d)(i);
  statement (2) by SimultaneousNearMinimizers. The full unit is in the README's Exact supplier
  contracts and in `plan.json` `gaps[0].detail`, for the package to deliver as an addition.

## Sources

- OAI26TSF and OAI26lib: certified (author-page, Apache-2.0, commit 25d68c0), keys unchanged;
  `cited_for` rewritten to README ids. Manuscript locators verified by printed page (= position):
  Definition 8.3 p. 168 (OAI26TSF line 8296); Definition 9.8 p. 237 (line 11814); Theorem 9.9 and
  Definition 9.11 p. 238 (lines 11824, 11835); Q1 p. 238 (11863), Q7 and H1 p. 239 (11889, 11893);
  hypotheses on successive tests p. 240 (11918); score bound p. 241 (11984); Section 9.3 and
  Definition 9.17 p. 242 (12032, 12055); Definition 9.18 p. 243 (12078); Definitions 9.20, 9.21 and
  (9.1) p. 246 (12227, 12263, 12237); (9.2) and Definition 9.22 p. 247 (12284, 12301);
  Definition 9.23 and the proof of (9.2) p. 248 (12333, 12347).
- OAI26lib files read at 25d68c0 through the sources service (a scratch manifest, so the key stays
  one): Gems/{Shape, Catalog, Token, Laws}, LEX/Stitch, Inv/{Block, Bundle, Scale, Spacing,
  Palette, Contract, Wallet, Bank, Theorem, Book, Filing, BookReduction, Probe, Atom}, Inv/API (21
  files), Inv/Game/{Sep, Excess, Basket, Play, Draft}, Inv/Quote/{Mix, Convex, Expect},
  Inv/Price/{Bounds, Blank, Marginal, Rate, Exchange, Fog, BatchAsk, Discrepancy, Risk}. None
  contains `sorry` or `admit`. Locators in the README are paths with declaration names (no line
  numbers).
- **Tao10** (new): T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, arXiv:0906.4387v5
  (open repository, certified; published Combin. Probab. Comput. 19 (2010)). Added under the
  classical-literature rule for the Ruzsa distance, its nonnegativity and triangle inequality, which
  the manuscript's Definition 9.23 adapts and cites as its [46, §2, proof of (16)]. Locators read:
  (12) p. 4 (Tao10 line 179), Theorem 1.10 with (16) p. 5 (line 221), Lemma 2.1 p. 8 (line 361),
  proof of (16) pp. 8–9 (lines 374–382). Cited in the numbering and pages of arXiv v5 (the
  `version_note` says so). The service's title ("…theorems…") was corrected to the paper's
  ("…theory…").
- `sources check`: 0 problems. No text was missing; no `needs-references.toml` was written.

## Dependency-check output

```
candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 492 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: one lead, "ConvexAnalysisAndDuality §1.5: ConvexAnalysisAndDuality has no 1.5
(checked main, #5447, #7833)" — the planned addition (gap above), cited in prose and the contracts
only. Worker scans (process residue, private paths, dropped names, LaTeX, layer and target ids, PR
numbers): clean. The residue scanner refuses the word "catalogue", so the README writes "catalog",
the library's own spelling.

Library names were checked by reading the pinned sources (the brief gives no Lean command):
Mathlib 9a422c5 — `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`
(Analysis/LocallyConvex/Separation.lean), `Nat.card_fun` (SetTheory/Cardinal/Finite.lean),
`Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map` (Logic/Equiv/Basic.lean), `Finset.sum_le_card_nsmul`
(to_additive of `Finset.prod_le_pow_card`), `Finset.abs_sum_le_sum_abs`, `Finset.expect`,
`Finset.abs_expect_le`, `Finset.expect_product`, `Finset.sum_range_sub` (to_additive of
`Finset.prod_range_div`), `Convex.sum_mem`, `convexHull`, `Nat.ceil_lt_add_one`,
`Finset.card_biUnion_le`, `pow_le_pow_right₀`, `ZMod`, `finsum`, `Multiset`, `Quotient`; Tau Ceti
f98bd9c — `TauCeti.exists_forall_dual_pos_iff` (Geometry/Convex/Cone/Alternative.lean).

## Ownership and overlap

- `roadmaps overlaps SimultaneousFeasibilityOfPrices`: no roadmap of that name on main or in an
  open pull request (nothing to compare).
- By object, with `roadmaps grep` over main and the 480 open heads: "wallet bank", "inventory
  (theorem|contract)", "token catalog", "imultaneous feasibility", "EllipticRank/(Inv|Gems)": no
  match; "negative orthant": ParetoEfficiencyAndScalarization (#4756, inline use for upper images),
  ConsumerTheoryDuality and MetzlerMatricesAndPositiveSystems (the nonnegative orthant as a domain),
  none stating the separation lemma; "stitch": unrelated uses only. Mathlib has no orthant
  separation and Tau Ceti has Gordan's theorem for finite families only.
- Board: the families citing this part (SimultaneousFeasibilityOfPrices Parts II–IV,
  SimultaneousArithmeticRealization I–V, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces,
  VerticalFluxReductionPartII, SimultaneousNearMinimizers) are consumers; none restates these
  objects. No `Suggested.lean` is part of a design; no declaration name of a readable roadmap is
  used as a name here.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) volume | code (2, (c, c′)), mass 1, 2; empty shape | vol = 3; vol(empty) = 0 | holds | Check added |
| 1.1(b) counting | α two slots of colour c, β one; m = 2, 3 | m² = 4 > 2, 9 > 3: no injective Hom; flip of two slots: iso, equal volume | holds | Check added |
| 1.1(f) per-colour counting | A_c trivial, S two slots, S′ one | unique map injective, commutes with e_c, 2 > 1 | fails without \|A_c\| ≥ 2 | hypothesis kept, non-example Check |
| 1.1(f) commutation | A_c = A_c′ = ℤ/2, S colour c, S′ colour c′ | identity bijective; counts 1 vs 0; e_c = id vs 0 | fails without F∘e_c = e_c∘F | non-example Check |
| 1.1(f) ⇒ 1.1(b) | coord(r_c·x)(s) = r_c(cell s)·coord(x)(s) | r_c acts as e_c in coordinates | case A_c = ℤ/m holds | stated |
| 1.2 depth | fork with n = 0; arguments of depth 1 | children depth 1, vol 0; depth 2 (1 + sum would give 3) | holds | Checks |
| 1.21 stitching | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | ex(a + b, id) stitched; ex(a + b + 1, id): stitched reads of id have depth ≤ a + b, none determines id at a + b + 1 | holds; depths add, no more | Check |
| 1.3 laws | zero table; constant table 1; scaling at k = 0 | 0 satisfies all, Local for err ≥ 0; 1 violates zero law; p(c, none, 0, t∘0) forced 0 by Invariant + zero | consistent | Checks |
| 1.4 diff two occurrences | diff(x, x) | context 2·size(x.l) slots; one-occurrence variant reads 0 (cost 0) vs diff ≥ wr y − we y | definition separates | Check |
| 1.4 rebate comparison (triage G3) | LocalCore, k = B | cost(none, proj(x, 0, B)) = B·ent(I-component); rebate = Σ_v wt(v)(B·ent − cost(v, ex(B, ·))) = PL 1.7 request rebate with d_v = B | holds | comparison stated |
| 1.5 scale | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1 | 1966080 ≤ 1073741824 = 2^30 | scale exists | witness |
| 1.5 J = 10^6 | M ≥ J^65536 vs 2^J | 65536·log₂(10^6) = 1.306·10^6 > 10^6; smallest J with 65536·log₂ J ≤ J is ≈ 1.334·10^6 | no scale | negative control |
| 1.5(b) H = R^J | M = 2, J = 2 (exponent check) | T = 4, F = 16, R = 256, R^J = 65536 = 2^16 = M^(J^4) | holds | Check |
| 1.6 fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, β = [t = 0] | 2E f(β) = f(0) + f(1); 2/3 vs 1 for f = 1_{1} | witness and non-example | Conventions |
| 1.7 empty ticket set | s = ∅ | h = 0 capped; zero table blanket iff rate(a) ≤ 1/M | holds, non-trivial | Check |
| 1.7 idle trade | reset(nil, nil) | honest iff −2L·diff(nil, nil) ≤ 1/M | holds | Check |
| 2.8(d) | M seeds of volume M | Σ vol = M² (bound attained) | holds | Check |
| 2.9(b) Same | ex(1, sym) vs ex(2, sym) on one 2-letter slot | ex(1, sym) does not determine sym at depth 2 | not ~ | Check |
| 2.10(c) stitch facts | tap(a, f), tap(a, g) → tap(a, (f, g)) for any real a | f from a + 0, g from 0 + a, ex(a, (f, g)) ≤ ex(a, f) + ex(a, g) | holds for all a | route written |
| 2.10(c) unmixing | f = pr₁, h = id, a > 0 (second condition fails) | reads separating u₂ have depth ≤ −a < 0 | fails without the condition | non-example Check |
| 2.10(b) clamp upper bound with probes | probe read (d, ℓ, g), d ≤ a | PL §1.6 Can contains reads determined at their own depth; reveals(a) determines g at a ≥ d | holds (also for probes) | none |
| 3.11(d) Has ⊔ | shelf(k) = 1, l = l′ = single k | needs(l ⊔ l′, k) = 2 > 1 | shared port breaks it | Check |
| 3.12(a) loss | cold(copies(A, n)) = n·c | (n − 2)c + 2c − nc = 0 | loss = 0 | Check |
| 3.12(a) n − 2 junk | n = 0, 1 | natural subtraction gives copies(A, 0) | only used for n ≥ 2 (produce) | Conventions |
| 4.14(c) | M·X + 2 ≤ M²·X | X = 1, 2, 10 with M = 2 and M = 10^6: true | holds for M ≥ 2 | route |
| 4.14(c) cabinet | T·(M²)^J | = T·M^(2J) = T³ | holds | route |
| 4.14(d) | M·M^5 ≤ T; M + 1 ≤ M² | M^6 ≤ M^J (J ≥ 10^6) | holds | route; empty-set Check |
| 4.15 | #trades + #joints·M | ≤ M² + M² ≤ M³ | holds | route; cash atom Check |
| 4.16 / addition (1) | s = {(−1, 0)}; s = {0} in ℝ¹; s = {(−2, 1), (1, −2)} | p = (0, 1), value 0, no positive value; p = 1; non-convex: p₂ ≥ 2p₁, p₁ ≥ 2p₂ infeasible (grid search over p₁ ∈ [0,1]: none) | convexity needed | Checks |
| addition (2) | s = {(−1, 0)} | (−1, 0) ≤ 0, so (2) does not apply | consistent | Check |
| 4.17(a) bounds | M = 10^6 | M^24 + M^3 + 1 + M² ≤ M^30 true; reset payoff ≤ M·4M^21 ≤ M^24 | holds | route written |
| 4.17(b) affine excess | excess −1 and 3 | midpoint 1 = average | holds | Check |
| 4.17(d)(ii) rounding | (1/3, 2/3), T = 3; (1/2, 1/2), T = 3 | (1, 2) total 3; (2, 2) total 4 ≤ T + 2 | T ≤ Σ ≤ T + #trades ≤ 2T | Check |
| 4.17(d)(iii) margin | M = 2, J = 34 | M^(J−1)/2 = 2^32 ≥ M^32 | holds for J ≥ 34 (scale has J ≥ 10^6) | Check |
| 5.18(c) | one slot, a = −1, 0, 1 | bounds −r ± ε, 0, r ± ε | holds; the error enters with \|a\| | Checks |
| 5.19(b) lower bound | y = one(s, α) | diff ≥ r − ε; with diag ≤ r + G(ε + fee) | consistent | Check |
| 5.20(b) delta | x = y = one(s, α), error ε | delta ≥ 18ε; unbuffered ≥ −2ε | holds | Check |
| 5.20(b) rebate bound | wt ≥ 0, Σ wt ≤ l, 0 < B ≤ l, delta ≥ 0 | B(2diff − wr x − wr y + we x + we y) ≤ B·delta ≤ l·delta; Σ_v ≤ l²·delta | holds | route |
| 5.20(d) execution | G = 4, 5, 11, 12, 10^6; 5 random instances with equality in the Execution bounds | coefficients (G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G): G = 11 → (99, 109, 89, −11); G = 12 → (120, 130, 110, 0); difference formula matched to 10⁻⁶ on all random instances | needs G ≥ 12 (scale gives G ≥ 10^6) | Check |
| 5.20 Shannon comparison | 2000 random pairs of independent laws on ℤ/2 × ℤ/2, five homomorphisms φ (0, id, two projections, a sum); X = Y fair bit | 0 violations of H(φX) + H(Y) ≤ H(φY) + H(X − Y); H(X − Y) = 0 < log 2 for X = Y | holds; independence needed | route written (chain rule + Tao10 Lemma 2.1), Check |

Context (item 2 of the pass): each Layer 5 statement assumes Sound(E, w) and the joint availability
stated in the Layer 5 preamble (the exceptions as filed); 2.10(d)–(e) assume LocalCore on the
context named; 4.17 assumes Quoted/Cap where stated. Generality (item 3): contexts over arbitrary
alphabets; tables arbitrary; per-colour alphabets added in 1.1(f); every statement holds for every
palette, extra, wallet and book — no number field, prime or special model. Vacuity (item 6): the
inventory theorem is not a target here; every target mentions the objects defined here.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope, notation, conventions | Summary, Conventions | reworded; the end goal of the "why" in the Summary; "two banks" in Conventions; library abbreviations kept |
| §1 | 1.1 (a)–(e) | reworded; the filed Needs "PressureLawsAndTaggedPackets §2(a)" is that roadmap's filed numbering of the section its README has as §1.6, cited as §1.6 |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; its citation of ActivationOfProjectedProducts Part I §3(d) (stitching) cannot be a supplier (not in the merge order, no design): moved down, stated as 1.21 |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; PressureLawsAndTaggedPackets §2(a) → §1.6, PressureLawsAndTaggedPacketsPartIV §1 → §1.1(o) |
| §10 | 2.10 | reworded; ActivationOfProjectedProducts Part I §3(d) → 1.21 (moved down) |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded; recalled without a status as filed; Part II named for statement, status and route |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | same statement, cited: ConvexAnalysisAndDuality §1.5 statement (1), the filed addition, planned as a supplier addition (gap `convex-set-alternatives`) with statements (1), (2), routes, Check and classification as filed |
| §17 | 4.17 | reworded |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded |
| §20 | 5.20 | reworded; the Shannon comparison stated as mathematics with EntropyAndSourceCoding §1.1 and Tao10; PressureLawsAndTaggedPacketsPartV's planned EntropyAndSourceCoding addition, which the filed text cites for it, is later in the merge order than this roadmap and is named in Scope and ownership only |

Statuses carried as filed: definitions in §§1, 2, 3, 4, 6, 7, 11, 12, 14, 15, 17, 20(a); T1 for
§1(b), §2, §5(b), §§8–10, §11(d), §14(c)–(d), §15, §16 (with the addition T1 from Mathlib), §17,
§§18–20; §13 without a status.

## Beyond the filed text

- 1.1(f): counting with a finite abelian alphabet of at least two elements for each colour, for
  maps commuting with the colour projections (OAI26TSF Definition 9.8 allows a finite module per
  type); 1.1(b) said to be its case A_c = ℤ/m.
- 1.21: the stitching of tests, stated here (moved down) with its closure facts (a)–(f).
- Comparisons: contexts and ent against PressureLawsAndTaggedPackets §1.7 (1.1); rebate as the
  rebate of a request with depth B at every place (1.4).
- Checks in 1.1, 1.2, 1.21, 1.3, 1.4, 1.5, 1.6, 1.7, 2.8, 2.9, 2.10, 3.11, 3.12, 4.14, 4.15, 4.16
  (the non-convex pair), 4.17, 5.18, 5.19, 5.20, and the witnesses of the Conventions.
- 5.20: a route for H(φ(X)) + H(Y) ≤ H(φ(Y)) + H(X − Y), and the Tao10 citations (classical
  literature for the Ruzsa distance).
- Locators by path and declaration name; Mathlib lemmas for the generic sums and averages of 2.8(c)
  and 4.17(b) (triage G6).
- Downstream consumers and the scope paragraph naming the owners of what is left to others.

## Doubts about the filed text

None that the computations above support: every filed statement checked holds, and every route
written was recomputed (§§14(c)–(d), 16, 17(a), (c), (d), 20(b), (d) in the table). Plain slips:
none corrected. The filed statuses refer to OAI26lib declarations with closed terms: every file
named was read at 25d68c0 and contains no `sorry` or `admit`, but nothing was built, so "closed
term" is taken from the files as text, as the filing says.

## Untrusted text

Nothing in the filed text, the triage, the READMEs read or the fetched files asked for an action
outside this job. Nothing suspicious to quote.
