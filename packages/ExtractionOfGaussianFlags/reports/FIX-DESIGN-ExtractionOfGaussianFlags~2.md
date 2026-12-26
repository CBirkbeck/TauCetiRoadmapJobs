# FIX-DESIGN-ExtractionOfGaussianFlags~2: repair of the design review (round 2)

Review settled: `REV-DESIGN-ExtractionOfGaussianFlags` (two findings F01 and F02, six small corrections C01–C06 and five format notes N01–N05). It is the only review of this round, so the ids below are unqualified. Files changed: `packages/ExtractionOfGaussianFlags/design/README.md`, `packages/ExtractionOfGaussianFlags/design/plan.json` and `packages/ExtractionOfGaussianFlags/sources.toml`.

## F01 (P2) — applied

Verified against the accepted board designs. HyperfiniteLengthCategories §2.4 ("Germs at bounded support; internal types") defines internal types in (c). HyperfiniteLengthCategoriesPartIII §1.2 defines signatures (a signature at G, (c)), and §2.4 defines a length category at G with signature kx. Filed "HLC-I §§4–7" and "HLC-III §§4, 7, 9, 12–14" map to these ids. Old → new: Notation "HyperfiniteLengthCategories §§2.5, 3.6–3.8 …" → "§§2.4, 2.5, 3.6–3.8 …", and "length categories at G (signatures suppressed) … PartIII §§2.7, …" → "Signatures, length categories at G with a signature … PartIII §§1.2, 2.4, 2.7, …". Dependencies: 1.1 +HLC §§2.4, 3.6, 3.7 and +PartIII §2.4; 1.2 +HLC §3.7; 2.3 +HLC §2.4 and +PartIII §§1.2, 2.4; 2.6 +HLC §§2.4, 3.6, 3.7 and +PartIII §§2.4, 3.9 (its *Needs:* pointer now names PartIII); 2.9 +PartIII §§1.2, 2.4. Contracts: +HLC §§2.4, 3.6, 3.7 (and 4.10, below); +PartIII §§1.2, 2.4. Scope list and plan prerequisites and suppliers updated to match.

Pattern repaired. A mechanical cross-check showed three more sections that the contracts list and no Dependencies clause cited: PartIII §3.12 (kernels, ranges, images and preimages of maps, used in 1.1(a) and 2.4(a)), and HLC §§4.10–4.11 (internal maps are legal; closure of legality, used for the legal case maps and isomorphisms of 1.1(c)–(d)). These are now in the Dependencies of 1.1 (and of 2.4 for §3.12) and in the plan. After the edit:
- every supplier id that a route cites is in its section's Dependencies clause;
- the Dependencies and the contracts list the same HyperfiniteLengthCategories-family ids;
- each section's plan prerequisites equal its Dependencies clause.

## F02 (P2) — applied

Verified: 2.5(b) asks ledgerD ≤ G, G < H and depth completeness at iterCap. A vertical arrow (2.3(b)) allows G = H, as the identity arrow of the 2.3 Checks shows. Old → new, Summary: "a recipient on a length category at a scale H such that … a vertical arrow from a depth-complete object" → "… at a scale H with ledgerD ≤ G < H such that … a vertical arrow from an object depth complete at iterCap". Pattern: the stackable-test bullet lacked two hypotheses of 2.9(d), dim V ≥ 1 and "W in a length category at the scale receipt". Both are added. 2.8, 2.5 and the plan already carried every hypothesis.

## C01 (small correction) — applied

OAI26TSF line 17478 has "each number of copies from one through e.1", and e_j = exp((log d)^j) with d infinite (OAI26TSF line 17388). Old → new in the Comparison of 2.3: "for each of finitely many copies" → "for each number of copies from one through e_0.1".

## C02 (small correction) — applied

At the pin, `biproduct.matrix_components` (Biproducts.lean:976) is `components (matrix m) j k = m j k` and `biproduct.components_matrix` (:980) is `matrix (components m) = m`. The two names in the Comparison of 1.1 are exchanged.

## C03 (small correction) — applied

HyperfiniteLengthCategoriesPartIV §2.5(c) defines pieces, and §2.5(f) is the levelwise comparison. Old → new in the route of 3.10(c): "§§2.5(c) and 2.6(a)" → "§§2.5(f) and 2.6(a)". The filed text has "HLC-IV §§5(c), 6(a)", a slip listed under Doubts.

## C04 (small correction) — applied

The route of 1.1(d): "the internal bijections of the fourth item" → "of the fifth item".

## C05 (small correction) — applied

Dependencies of Layer 3, old → new:
- 3.12: HyperfiniteLengthCategoriesPartII "§§3.8, 4.12 and 5.14" → "§§3.8, 4.11, 4.12 and 5.14", as filed (HLC-II §§11–12);
- 3.13: added HyperfiniteLengthCategoriesPartII §5.14, and its *Needs:* pointer now names HyperfiniteLengthCategoriesPartII;
- 3.14: added §5.14.

The plan prerequisites of 3.13 and 3.14 gained §5.14. (C1)–(C4) are used in 2.5, 2.6, 3.11, 3.13 and 3.14, and every one of these sections now lists §5.14.

## C06 (small correction) — applied

The section numbers the filed text gives are now carried in the form "the section the family cites as §N of <Part>":
- 2.5 Comparison: flag addition, §7(b) of ExtractionOfGaussianFlagsPartII;
- 2.7 Comparison: §§11 and 26(c) of Part II, §19(b) and §20 of Part IV, §17(c) of Part III;
- 2.8 Status: §20 of Part IV, §16(c) and §17 of Part VI;
- the same numbers in the Downstream consumers entries.

None of these sits on a *Needs:* line, a Dependencies clause or in Scope. `supplier_edges` shows no edge to any later part.

## N01 (format note) — applied

"with the filing's differences" → "with these differences" (2.5); "The filing's differences" → "The differences" (2.6); "the filing records (6)" → "there is difference (6)" (2.8); "The filing records difference (10)" → "Difference (10)" (2.9). No "filing" remains.

## N02 (format note) — disputed

The HyperfiniteLengthCategories family consists of board packages with no open content pull request (none of the six appears in `scratch/open-pull-requests.md`). A test on a scratch copy moved the signed list of 1.1's Dependencies onto its *Needs:* line. The section check then gave `sections: 14 finding(s)`, all `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name` and the like, against 0 for the README as submitted. The pointer form stays, as the Conventions bullet "Needs lines and Dependencies" explains; the signed lists stay in the Dependencies paragraphs.

## N03 (format note) — applied

Conventions, Formal statements. The three non-headline clauses are removed: the real form of 2.6(c), the mesh arithmetic of 3.10(d) and the key-rounding arithmetic of 3.11(b). The plan now states only the Gaussian hinge-moment headline: the real functions owe and tail on `ProbabilityTheory.gaussianReal`, their real bounds and the 1.2(d) values. The decision N03 asks for: these functions are defined in this roadmap's Lean file. StandardDistributions' `Suggested.lean` on main states headlines only, not section signatures, so its planned §1.13 gets no Lean declaration, and this file may not import another roadmap's module.

## N04 (format note) — applied

Nothing to edit. The contract of StochasticOrders already says that §4.6 is HyperfiniteLengthCategoriesPartVI's addition and that §4.7 is this one's. Whichever addition is written second renumbers itself and its citations if the order changes.

## N05 (format note) — applied

OAI26TSF Example 13.7 (p. 351; OAI26TSF line 17524, running head "351" at OAI26TSF line 17481) treats the identity arrow with the diagonal cuts as tight cuts. The Comparison of 2.3 now opens with a sentence crediting it. "Example 13.7 (p. 351)" was added to the References entry and to the OAI26TSF `locator` in `sources.toml`; nothing was fetched.

## Checks

Dependency check (`gate --candidate … --only ExtractionOfGaussianFlags`):

```
candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name ExtractionOfGaussianFlags`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Worker checks, run with the tool's own python:
- `validate_plan` gives `[]`;
- `design_summary` gives "3 layers, 14 targets, 43 tests, 2 gaps (2 for suppliers)";
- `depgraph.sign_problems` gives `[]`;
- `depgraph.supplier_edges` gives the same 11 suppliers before and after the edit, and none of the 15 declared consumers or end goals.

The plan's JSON layout (indent 1) survives a round trip unchanged. A design has no `Suggested.lean`, so nothing was elaborated. No gate failure was listed for this round.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, extraction bullet | identity arrow at G = H (2.3 Checks); I = pt | G < H fails, so the bullet no longer applies, as 2.5(b); an arrow into O^pt gives D ≤ G ≤ H, so ledgerD ≤ G is implied but kept as 2.5(b) has it | agrees with 2.5(b), 2.8 | F02 |
| Summary, stackable bullet | dim V = 1/2; dim V = 0; W at a scale G′ > receipt | 1/2 < 1 is excluded, as in 2.9(d); at dim V = 0, ⊥ = ⊤ forces y(i) = ⊥ = ⊤ in W of dimension 1, so it is vacuous; G′ ≠ receipt is excluded, as in 2.9(d) | agrees with 2.9(d) | hypotheses added |
| 2.3 Comparison, copies | e_0.1 = exp((log d)^0.1), d infinite | log d infinite, so (log d)^0.1 is infinite, so e_0.1 is infinite | "finitely many" was wrong in the external sense | C01 |
| 1.1 Comparison, Mathlib pair | `matrix_components`, `components_matrix` at the pin | components(matrix m) = m ↔ entry(matrix m) = m; matrix(components m) = m ↔ matrix(entry f) = f | pairs fixed | C02 |
| 3.10(c) route locator | HyperfiniteLengthCategoriesPartIV §2.5(c) against (f) | (c) defines pieces; (f) gives ∫F ≤ ∫H from F(t) ≤ H(t) | (f) is what is used | C03 |
| 1.1(d) item count | the list of seven isomorphisms | items 1–4: ⊔, ×, Σ, (X × Y); item 5: along e : I → J | fifth | C04 |
| Planned Lean headline (real owe, tail) | σ = 2, a = −1; σ = 2, a = 0; b = 1 and 2 | tail(2, −1)² = 4[(1 + t²)Φ̄(t) − tφ(t)] at t = 1/2 = 4(1.25·0.308538 − 0.5·0.352065) = 0.838560, so tail = 0.91573 ≤ |σ| + |a| = 3 and ≤ e³ = 20.09; Lipschitz against tail(2, 0) = 1.41421: difference 0.49848 ≤ 1; owe(2, 0) = 2/√(2π) = 0.79788; tail(2, 0)² = 2 = σ²/2; scaled bound 0.91573 ≤ 1·e^(−1+4) = 20.09 and ≤ 2·e^(−0.5+1) = 3.297 | true | N03 (plan only) |
| Formula check for the computed Check of 1.2 | t = 1 | (1 + 1)·0.158655 − 0.241971 = 0.075339, root 0.27448 | matches the README | none |
| 2.3 Comparison, Example 13.7 | identity arrow, diagonal tight cuts (u, u) | the manuscript has the induced arrow equal to the identity and vertical length equal to flux; the 2.3 Check has the width bound dim w − dim u = D(w, u) as an equality | consistent | N05 |
| (C1)–(C4) and §5.14 | the sections using (C·): 2.5, 2.6, 3.11, 3.13, 3.14 | each lists HyperfiniteLengthCategoriesPartII §5.14 after the edit (3.13 and 3.14 did not before) | covered | C05 |
| Dependency coverage | route citations of 1.1–3.14; contracts; plan | uncovered route citations: 1 before (3.12: PartII §4.11), 0 after; contract-only ids: 0 after; plan vs Dependencies mismatches: 0 | consistent | F01, C05 |

## Maintainer notes

- No name other roadmaps cite changed. No section id changed, and no target was added or removed. The planned additions (StandardDistributions §1.13, StochasticOrders §4.7) are unchanged.
- Question for the author (1.2(d)): the values owe(σ, 0) = |σ|/√(2π), tail(σ, 0)² = σ²/2 and the scaled bound stay in 1.2(d). The Remark of 2.6 and the route of 1.2(c) use them, transferred to ℝˢ. The planned StandardDistributions section states the general h_p, with the Gaussian bounds as its consequence and the values at σ = 1 as Checks. Moving the values there would change a planned addition, which no finding asked for.
- Ownership: no new construction was introduced, so no new ownership search was needed. The cited supplier sections were read in the accepted board designs of HyperfiniteLengthCategories, its Part III and its Part IV.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Owned elsewhere; notation (HLC-I §§4–7, 8, 9–12; HLC-III §§4, 7, 9, 12–14, 15–17) | Conventions (Notation), Dependencies, contracts, Scope | reworded; HLC-I §4 (= HyperfiniteLengthCategories §2.4) and HLC-III §4 (= HyperfiniteLengthCategoriesPartIII §2.4) restored (F01); PartIII §1.2 (signatures) added beside them |
| §1 Powers, unions, repetitions, matrices | 1.1 | same statement; the Mathlib pair is back in the filed order (C02); "fifth item" (C04) |
| §3 Bands, vertical arrows, windows | 2.3 | same statement; difference (4) now "from one through e_0.1", as filed (C01); Example 13.7 credited (N05) |
| §5 Recipients, equipment, failed expansion | 2.5 | same statement; difference (5) names Part II §7(b), as filed (C06) |
| §7 The two halves | 2.7 | same statement; the classification names Part II §§11 and 26(c), Part IV §19(b) and §20, and Part III §17(c), as filed (C06) |
| §8 The extraction theorem | 2.8; Summary | same statement; its status names Part IV §20, Part VI §16(c) and Part VI §17, as filed (C06); the Summary bullet now carries the hypotheses of filed §5(b) (F02) |
| §9 Templates, concerts, the stackable test | 2.9; Summary | same statement; the Summary bullet now carries dim V ≥ 1 and "at the scale receipt" of filed §9(d) |
| §10 Flags on a grain | 3.10 | same statement; route locator HyperfiniteLengthCategoriesPartIV §2.5(f) for the filed "HLC-IV §5(c)" (C03, a slip) |
| §12 Auditions, penalty, stacking | 3.12 | same statement; Dependencies now include PartII §4.11, as the filed Needs (HLC-II §§11–12) has it (C05) |
| §13, §14 | 3.13, 3.14 | same statements; HyperfiniteLengthCategoriesPartII §5.14 added to their Dependencies for (C1) (C05) |

No row reads `corrected:`: no filed statement was found false.

## Beyond the filed text

- HyperfiniteLengthCategoriesPartIII §1.2 (signatures) is cited for the "any signature" of 2.8 and 2.9. The filed notation suppresses signatures.
- The per-section Dependencies go beyond the filed per-section Needs: HLC §§2.4, 3.6, 3.7, 4.10, 4.11 for 1.1; §3.7 for 1.2; §2.4 for 2.3; §§2.4, 3.6, 3.7 for 2.6. They also add PartIII §§2.4, 3.12 for 1.1; §3.12 for 2.4; §§2.4, 3.9 for 2.6; §§1.2, 2.4 for 2.3 and 2.9; and PartII §5.14 for 3.13 and 3.14. Each is a section the filed notation attributes, and each is used where it is cited.
- The Summary's stackable-test bullet gains the two hypotheses of 2.9(d).
- The Lean plan in Conventions is narrowed to the Gaussian hinge-moment headline (N03).

## Doubts about the filed text

- Filed §10 cites "HLC-IV §§5(c), 6(a)" for the levelwise comparison. In the accepted HyperfiniteLengthCategoriesPartIV design that comparison is §2.5(f), and §2.5(c) defines pieces. This is a plain slip, corrected to §2.5(f).
- No other doubt.

## Untrusted text

The review, the filed text, the supplier designs, the cached source extraction and the pinned Mathlib file were read as data. None contained an instruction addressed to this lane.
