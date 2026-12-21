# Triage report: TARGET-NoPatchRuleByDiagonalizationPartVII (board issue #40785)

**Verdict: `part-ii`**, roadmap NoPatchRuleByDiagonalizationPartVII, base NoPatchRuleByDiagonalization. The brief is `packages/NoPatchRuleByDiagonalizationPartVII/target.md`.

## What was read

- The whole filed text: `packages/NoPatchRuleByDiagonalizationPartVII/filed.md`, §§1–13, with the conventions (M1)–(M5), "Not in this part", the sources and the licence note.
- The triage files of the siblings, as precedent for the family's conventions: `packages/NoPatchRuleByDiagonalization/target.md`, `packages/NoPatchRuleByDiagonalizationPartII/target.md` and `packages/NoPatchRuleByDiagonalizationPartIV/target.md`.
- Part I's design README at board pull request #41683, head 8ac6d3f (read-only through the API). I read Layer 2 (opening text, 2.1), Layer 3 (3.1–3.5) and Layer 4 (4.1–4.3) to map the filed Part I citations onto the design's ids (table in the brief).
- The filed texts of the sibling targets, from their board issues (read-only): Part III #40844, V #40750, VI #40782, VIII #40846, IX #40917 and X #40922. I extracted every citation of "Part VII".
- Part II's filed §4 (windows, substitution, glue), from `packages/NoPatchRuleByDiagonalizationPartII/filed.md`.
- AP2 (#6991) §8.1 and PP (#7654) §2.2 at their heads, through `roadmaps show`.

## Consolidation (step 0)

- **Part VIII (#40846).** Its filing has a paragraph "From Part VII", with the list (G1): §§1, 8(a); (G2): §§2(a), (b), (d), 3(a); (G3): §3(b); (G4): §3(c); (G5): §4; (G6): §9(a); (G7): §§9(b)–(c), 11(d); (G8): §§7(a), 11; (G9): §§12–13; (G10): §8(b)(iii). It then gives one-paragraph summaries (G1)–(G10) and says each is "stated there, with its route". It also cites §5(a)–(b) for its §3.
  - So Part VIII is a consumer that summarises its imports. Its subject is the reset deck, the catalogs from the patch rule, the gate and the schedule, which this target's "Not in this part" excludes.
  - No merge, since these are different theories. But ownership of the ten summarised statements is fixed here (brief C3).
- **Part IX (#40917).** It cites "Part VII §1 and its conventions (M1)–(M5)", §1(a), §1(c), (M3) and "conventions (M1)–(M3)". Consumer.
- **Part X (#40922).** It cites §1(a), (c), and records "Part VIII §13: T1 given Part VII". Consumer.
- **Parts III, V, VI.** No citation of Part VII.
- **Vocabulary homonyms.** I scanned the issue bodies of PressureLawsAndTaggedPacketsPartV (#40909), ArithmeticTensorProductFormulaPartVI–VIII (#40867, #40869, #40870), LocalCertificationOfGraphProperties (#40836) and ControlledPermutationNetworks (#41520) for socket, zipper, deck, kit, descriptor and partition function.
  - Hits only as homonyms: decks of entropy terms (#40909), a short deck of linear mixers (#40867), socket names of gates (#40869), compressor descriptors of another manuscript (#40869, #40870).
  - None shares an object with this target.
- The remaining board entries (dictionaries, the arithmetic-geometry families, the blocked effective-bounds families) have no combinatorics of records, sockets or port maps.

## Ownership (step 1)

`roadmaps grep -i --readme-only` on main and at all 419 open roadmap heads:

| Pattern | Result |
| --- | --- |
| `socket` | only ArithmeticTensorPricesPartII README line 695 (kits and cost gates of §8.1; definitions, no theory) |
| `zipper`, `unweighted kit`, `refine[sd]? .*kit`, `expanded deck`, `catalog of alternative…`, `boundary messages\|boundary of width`, `open partition function`, `Holant`, `gluing .*partition function` | no match |
| `descriptor` | ParametricApproximationAndModelReduction (descriptor systems in control theory; unrelated) |
| `deck` | deck transformations of covers (PlanarTopology, SurfaceTopology, BelyiMaps); unrelated |
| `matching pattern` | PositivityOfUniversalPairings (orientations of surfaces); unrelated |
| `flattening` | flattening stratifications in scheme theory; unrelated |
| `tensor network` | PositivityOfUniversalPairings (tensor networks on JSJ pieces of 3-manifolds); no gluing theorem for vertex rules |
| `vertex model`, `transfer matri`, `factor graph` | no theorem of this kind; MeanFieldAndBeliefPropagation (factor graphs, belief propagation on trees) is the filing's own comparison |

Comparisons named by the filing, all on main:
- TemperleyLiebOperatorAlgebras §1.6 ("Finite Potts models, planar loops and the ice-model comparison"; medial network, six-vertex model, cups and caps);
- LowRankRandomizedAndTensorApproximation §6.1 ("Tensor trains and cut ranks"; summing a train over all bonds but one factors the cut unfolding);
- MeanFieldAndBeliefPropagation §2.2 ("Belief propagation is exact on trees").

Each says what the filing says of it, and none is used by a route.

Pinned libraries:
- Tau Ceti has no sockets, port maps or vertex-rule partition functions. A grep for socket, partition function and port map hits only lozenge-tiling torus partition functions (Combinatorics/Tiling/Lozenge) and network flows (Combinatorics/Network); these are other objects.
- Mathlib has no partition functions of this kind. The Mathlib names the routes use exist at the pin:
  - `Equiv.ofFiberEquiv` (Mathlib/Logic/Equiv/Basic.lean line 195);
  - `Equiv.sigmaFiberEquiv` (Mathlib/Logic/Equiv/Sum.lean line 236);
  - `Fintype.prod_sigma` with its `to_additive` form `Fintype.sum_sigma` (Mathlib/Data/Fintype/BigOperators.lean line 151, in namespace Fintype);
  - `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean, namespace Fintype).

  These were checked by grep, not elaborated, since no Lean command is given to this job.

So nothing owns the target: no duplicate.

## Part II or design (step 2)

The target continues Part I in its own direction. Part I's design 3.3–3.4 defines the formats (sockets, kits with heat, decks, full kits, configurations, cost gates, κ_φ, bundle values) and proves only three facts about them: 3.3(a), 3.3(b), and the no-repetition and finiteness facts of 3.4. This target builds the calculus of those formats that the compression round needs, so it is `part-ii` with base Part I, the family's convention. Part II is a second supplier.

Overlap with Part I found and assigned (brief C2):
- Part I 3.4's "Prove" paragraph and its route already give that a configuration has no repeated record, and the bound 2^k on configurations at each x. These are the "f injective" and finiteness clauses of filed §1(a).
- Part I 3.3(b) is the full-kit assembly fact that filed §4 uses.
- "Unweighted kit" is Part I's deck data without rules (Part I 3.3 says a deck has the data of a kit with heat except the weights).

## Locators (C6)

Through the sources service I read GrammarProject (recorded in the manifest under OAI26lib), GrammarZipper, GrammarReplace, GrammarKnit, GrammarSocket, DiskWindow, GrammarStep and SeparatorSpec of lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, all at commit 25d68c0. The extra files went to a scratch manifest, so the package manifest keeps one key.

I checked the 37 declarations that the filed Source lines anchor to a line (`name :N`) with my own script. Each sits at exactly that file line. Some witnesses (extraction line = file line + 4):
- `roots_eq_of_panel` and `existsUnique_valid`: GrammarKnit lines 126 and 132 (OAI26lib-GrammarKnit extraction lines 130, 136);
- `equiv_fiber`, `bijective_cfg`, `Refines.value`, `Socket.recode`, `card_trim_key`, `weight_eq`, `CostGate.coeff` and `Deck.bundle_eq`: GrammarProject lines 93, 123, 156, 222, 272, 375, 432 and 436 (OAI26lib line 97, …, 440);
- the zipper and count lemmas: GrammarZipper lines 72, 134, 146, 186, 214, 272, 301, 310, 335, 386, 430, 452, 541, 552, 580, 632 and 652;
- `bal_flat`, `unique`, `Exhibit.panel`, `Exhibit.bound`, `data_card`, `Exhibit.weight`, `sound`, `equiv` and `weight`: GrammarReplace lines 278, 343, 390, 416, 432, 441, 559, 660 and 712;
- `inBal_tab`: GrammarSocket line 232.

Every declaration name the brief cites (targets 1–14) was also checked to exist in these files, in the namespaces used: `Exhibit.*` in namespace Exhibit, `Catalog.*` in namespace Catalog, `Knit.Valid.*` in namespace Knit.

Points of detail read in the files:
- `Socket.recode` (GrammarProject line 226 of the extraction) states the bounds 16·#X and 8·#{x // P x} as filed. Its private lemmas `code_one` and `code_two` take any finite index set, which is the basis of G2.
- `Boundary.card` gives 2^(2l·Σ k_i) as filed.
- `Alt` asks weights of absolute value at most 1 (the field `cheap`), so the expanded deck is a deck in Part I's sense (weights in {−1, 0, 1}).
- `CostGate.coeff` is real-valued.
- `card_lists` and `card_soups` bound `Nat.card Y`, which is 0 for an infinite Y. That is why finiteness is stated separately (C8), as the filing already notes.
- The library's `Cut` (SeparatorSpec, extraction lines 74–78) has no condition K ≥ 1, whereas PP §2.2's cuts ask K ≥ 1. With K = 0 a cut forces an empty vertex set, so a cut deck of cap 0 has no structural configuration. Hence C4.

## Generality (step 3)

- **G1 (coefficients).** The routes of §3(a) and §4(c) never use the form of κ_φ. So the identities hold for every coefficient function to a commutative ring; the readings are instances.
- **G2 (slots).** The recoding route works on any finite family of key pairs, and four ports only give the factor 8. The slot form has bounds 2·#D + 2·#D_P and 2·#D_P.
- **G3 (factorisation along any vertex partition).** The route of §7(b) uses only matching inside blocks plus fitting across them, and smallness only to make the boundary set finite. Connectivity of windows and terminals play no part.
  - I checked the general form in my own code (scratch, not submitted). For random port maps on at most four vertices, random involutions with fixed points, local rules with 1–7 states, messages in {0, 1}², weights in {−1, 0, 1} and random partitions into up to three blocks, I compared the closed partition function, enumerated directly, with the sum over boundaries on the crossing darts of the products of the blocks' open partition functions (crossing darts as legs).
  - Three runs: 400, 600 and 300 cases, 1,300 in all. 565 had crossing darts, and 12 of those had a nonzero value. Every case agreed.
  - The filed §7(b) is the instance of glued windows with M the pairs below 2^l.
- **G4 (classes discharged).** Part II writes the complete routes of (OL) and (SR), and this roadmap already needs Part II (§4). So the unconditional forms of §§10(a), 11(a), 11(c) join the filed conditional ones.
- **G5.** The filing's own remark that §§5–6 and §7(a)–(b) allow b = 0.

The filed checks I re-derived by hand:
- the boundary count 2^(l·s₁ + 2l·s₂) for s₁ fixed ports and s₂ two-element orbits (a fixed port needs a pair of equal entries; an orbit has one free pair);
- the list bound Σ_(j≤n) a^j ≤ (a + 1)^n, with equality exactly when n ≤ 1 or a = 0;
- the multiset bound C(a + n, n) ≤ (a + 1)^n;
- the §11 Check (two one-port descriptors wired together give 2a ≤ #c, the cut condition at k = 0).

## Suppliers, consumers, order

- Suppliers: Part I (board design), Part II (board design job, not yet written), AP2 §8.1 (#6991, merge order 517) and PP §2.2 (#7654, merge order 520).
- `roadmaps overlaps` on AP2 and on PP: no other open pull request changes either, and no cited id is dropped.
- None of the family is in the merge order yet. This roadmap must come after Part I and Part II and before Parts VIII–X.
- Consumers: Parts VIII, IX and X (table in the brief), and through Part VIII's input (I2_φ) the failure of the patch rule (Part I 5.2, Part X).

## Sources

One work, OAI26lib, at commit 25d68c0. It is the publisher's own repository (Apache-2.0), licence class `author-page`, certified, and the same key and commit as Part I, Parts II and IV and PP. Recorded in `packages/NoPatchRuleByDiagonalizationPartVII/sources.toml`, with authors, title and year added by hand (the service does not record them for this fetch). No book or paper is cited, and no text is missing, so no `needs-references.toml` request is made.

## Suspicious text

None. The filed text, the sibling issue bodies, the READMEs and the Lean files contain no instruction addressed to the reader.
