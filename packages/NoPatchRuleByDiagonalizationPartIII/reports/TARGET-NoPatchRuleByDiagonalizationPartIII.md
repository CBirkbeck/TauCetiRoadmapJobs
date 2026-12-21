# Triage report: TARGET-NoPatchRuleByDiagonalizationPartIII (board issue #40844)

**Verdict:** `part-ii`. Name NoPatchRuleByDiagonalizationPartIII, base NoPatchRuleByDiagonalization.

**Deliverables:**
- packages/NoPatchRuleByDiagonalizationPartIII/target.md
- packages/NoPatchRuleByDiagonalizationPartIII/sources.toml: one entry, OAI26lib, certified; `sources check` reports 0 problems
- no `needs-references.toml`

## What was read

- **The whole filed text** (packages/NoPatchRuleByDiagonalizationPartIII/filed.md), §§1–10, with Scope, Notions, Conventions, Why it matters, Known sources and Licence.
- **Part I.**
  - Its triage (packages/NoPatchRuleByDiagonalization/target.md).
  - Its design README, taken from the board branch of its round-3 repair (commit 8ac6d3f).
  - Relevant to this target:
    - Layer 2 opening and Conventions (maps from ArithmeticTensorPricesPartII §8.1; environments, tests, partitions, arcs, sparseness, the crossing number and cuts from PlanarPricesInPositiveCharacteristic §2.2);
    - 2.1 (panels for every b);
    - 2.2(b) (minors, 100(#s + k) edges);
    - 4.1, which identifies (NS), (PC) and (CS) with PP §2.2(c), (d), (e) and names "Part III" for each route.
- **Part II's triage** (packages/NoPatchRuleByDiagonalizationPartII/target.md).
  - Verdict `part-ii` on Part I.
  - Target 4 is the run structures and the criterion by labels, which this target reads at radius one.
  - It says that the radius-one panel certificate is Part III's.
- **Parts IV–VII triages:** all `part-ii`, base Part I (the family convention).
- **PlanarPricesInPositiveCharacteristic**, read with `roadmaps show` at #7654.
  - §2.2 defines environments and tests, sparse up to k (200(#s + k) ordered arcs), the crossing number, panels with b ≥ 1 and cuts.
  - It states (c) names and sums, (d) panel certificates and (e) bounded-scale separators with K = 1025^(32768a)·(8a + 1).
  - Its route is marked "Route detail: an outline of the library's steps"; steps 3–5 are these three classes.
  - `roadmaps overlaps PlanarPricesInPositiveCharacteristic` reports no other open pull request that changes it and no dropped ids.
- **EdgeSeparatorsOfMinorSparseGraphs:** its triage, and its design README (packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md).
  - The design was accepted at review round 5 (board commit e1da992). Its package is under review with changes requested (board commit 8b59276). It stands at merge order position 544.
  - Layer 8:
    - 8.1, labelled partitions with empty parts, loads, rounds;
    - 8.2, (b) connectivity if p is connected, and (c) the load bound with no connectivity hypothesis;
    - 8.3, progress under (c, k)-sparsity of the labelled partition.
  - Layer 9: 9.1, the iteration from the singleton labelling, K = (C + 1)^R(QΔ + 1), and the Check λ^4096 = 0.03995 < 1/16 at C = 1024, c = 100.
  - Its triage D5(a) generalised filed ES §7 to every partition expressly because this target's filed §6(b) had to repeat a route.
- **LocalCertificationOfGraphProperties.**
  - Its filed text was read from board issue #40836 (read-only `gh issue view`).
  - Its triage target.md was read at board pull request #42024, head cd89b03 (read-only `gh api`).
  - Filed LC §§6, 10–13 state, for k ports and any commutative monoid:
    - rooted forests with subtree totals and interval numbers (§6);
    - triangular systems (§10(a)) and composition (§10(b));
    - parent labels with the least port (§11(a)–(e));
    - sum and name schemes with counts and a Comparison with the Lean's bounds (§12);
    - masked environments, block sums and systems in block totals compiled to a test of radius one (§13).
  - LC's triage has verdict `design`. It lists this target as a consumer, asks to be placed before position 519, and leaves the four-port classes (panel certificates, separators) to the NoPatchRuleByDiagonalization parts.
- **Consumers.** The filed texts of Parts VIII (#40846), IX (#40917) and X (#40922) were read from their board issues, read-only:
  - Part VIII cites Part III §§3(c), 5, 10 (§10 at shrink 12a);
  - Part IX cites §§1(b), 3(a), 7(a), 8, 9(a), 9(c), 10, with §10 at Q° = B(10^902), b° = 10^905·T, hence G2;
  - Part X cites §§3(c), 5, 10 as the closing terms.

## Searches (ownership and duplication)

- **`roadmaps grep -i`** on main and the 421 open roadmap heads. The terms: "separator scheme", "name scheme", "sum scheme", "panel certificate", "merging round", "local certif", "proof.label", "locally checkable", "masked environment", "interval number", "subtree total", "parent label", "radius one", "1024 quantile", "quantile".
  - Only PP §2.2 matches the subject: its statement (d), its route outline steps 3 and 5, and its ownership lines 613 and 631.
  - "local certif" also hits ArithmeticDynamics on main, an unrelated use.
  - "radius one" hits only geometric uses (balls), and "quantile" hits only InventoryTheory, which means distribution quantiles.
  - No other owner exists.
- **Open targets and designs on the board,** compared by object. Only LC, ES, Part II and the consumers VIII–X touch this material; the verdicts are in target.md under "No merge".
  - None of the dictionary, pressure-law, arithmetic-tensor or ObstructionToMixing targets states port maps or labelling schemes.
  - DESIGN-NoPatchRuleByDiagonalizationPartVII (grammars) and PartV (host diagonal) do not either.
- **Pinned libraries.**
  - Tau Ceti has no port maps or labelling schemes. A grep for "port map" finds only unrelated words in algebraic-topology files.
  - Mathlib has the generic tools only: `Finite.wellFounded_of_trans_of_irrefl` at Mathlib/Data/Fintype/Card.lean:436 and `Finset.card_eq_sum_card_fiberwise` at Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean:1023.
- **`roadmaps resolve` on target.md:** no cross-roadmap citation or Lean name found nowhere.

## Why `part-ii`, not another verdict

- **Not a duplicate.**
  - PP §2.2 states the classes with an outline only. This target writes their complete routes. This is the same situation as Part II's correction C3 for (OL) and (SR).
  - LC and ES own the general theory beneath Layer 1, filed §8 and filed §6. They do not own the four-port certificates, the panel layer, the deterministic rule, the certified round or the certified separator.
- **Not a merge.**
  - LC was filed first, and it is broader in Layer 1. But its triage excludes panel certificates and separators and lists this target as a consumer.
  - ES's design likewise lists this target as a consumer.
  - The overlap is the supplier relation the filing declares. Correction C5 and decision G3 keep it from becoming two plans.
- **Part II of Part I.** The target writes the routes that Part I 4.1 assigns to "Part III". It uses Part I's vocabulary and plans nothing Part I plans.

## Checks of the filed text

**Lean locators.** All twelve files were fetched through the sources service at openai/math commit 25d68c0.
- SeparatorTree.lean is recorded as OAI26lib. The other eleven were fetched into a scratch manifest only, under the same commit.
- The worker's extraction puts file line N at extraction line N + 4, since the extraction has a header of four lines.
- Every filed declaration locator agrees with the file line named. Witnesses, as file:line at the commit:

  | File | Declarations and lines |
  | --- | --- |
  | SeparatorTree | triangular :23, Label :44, Valid.root_iff :63, Valid.path :70, Valid.preconn :88, Valid.depth_le :95, Valid.unique :115, exists_valid :118, Valid.child_lt :187, Valid.topDown :192, Totals :208, totals :213, Totals.root_val :230, Totals.bound :262, Prefix :273, prefix_exists :277, Prefix.unique :296, Prefix.window :317, Prefix.numbering :339, row_card :369, read :382, Check :385, count :410, HasNames.assemblyStep :495 |
  | DiskPanel | mark :22, mark_eq :53, criterion :65 (with `[NeZero b]`), generate_iff :141, gen_unique :149, verify :152, variables N, S :180, root :205, fill_unique :236, fill_sound :258, cert :277, HasPanelCert.assemblyStep :301 (taking `[HasNames]`) |
  | DiskEuler | Runs :449, criterion_runs :742 |
  | Disk | Panel :75 |
  | Map | env :63, Preconn :77 |
  | SeparatorProgress | Led :38, vol :63, Step.light :96, Step.led :105, hist :138, load_singleton :190, degree_coarsen :200, load_coarsen_le :218, Step.load_le :231, layer :252, Step.cross_le :308, decay :359 |
  | SeparatorDecision | Trial = Fin 1024 :25, below :36, hit :65, quantile :85, hit_iff :87, heavy_quantile :92, Pick :115, Before :131, targets :142, rule :151, targeted :175, Rule.step :210 |
  | SeparatorBlock | mask :33, fiberRoot :50, Checks :61, chk :76, total :98, System :110, Valid.agree :141, compile :184 |
  | SeparatorRound | Header :22, DartStat :31, census :78, solution_iff :118, solved :140, sums = sumScheme M 4 :158, valid :172, step :176, stat_card = 3074 :181 |
  | SeparatorConstruction | Label :11, certificate :30, scheme :69, card :83, HasSeparator.assemblyStep :93 |
  | SeparatorSpec | Sparse :42 (200(s.card + k) ordered arcs), cross :46–47, Cut :70, Cut.bound :74, HasSeparator :93, NameScheme :98, HasNames :137 |
  | DiskSpec | PanelCert :33, HasPanelCert :53 |

**Constants, recomputed with exact integers and floating checks** (helper run in the scratch directory; nothing from the sources was executed):
- 93249·32768 = 3,055,583,232, so e = 3,055,583,232·a + 1.
- 1028 + 30·3074 = 93248, and 2 + 3·1024 = 3074 statistics.
- (2^20 − 824)/2/128 = 130969/32, 100/128 = 25/32 and 100/824 = 25/206.
- λ^4096 ≈ 0.0399544 for λ = 1 − 824/2^20, so 16·λ^4096 ≈ 0.639 < 1.
- Over finite ranges of M and b:
  - M + 6 ≤ (M + 2)^3 and 4M + 1 ≤ (M + 2)^2 for M < 1000;
  - 8M ≤ (M + b + 2)^4 and M + 7 ≤ (M + b + 2)^4 for M < 200, 1 ≤ b < 50;
  - 4M(4M + 1)^2 ≤ (M + 6)^10 for M < 2000;
  - 4M(MB + 1)^2 ≤ (M + B + 2)^7 for M, B < 100;
  - 4M^2(M + 1) ≤ (M + 2)^5 for M < 2000.

  These are consistent with the filed counts of §§3, 5 and 9, whose general proofs are the filed one-line comparisons.
- **The rule for any C (G1).** The quantile step was checked by hand. For heavy x, d < C·w(x) forces d > 0. With t = below(x) + w(x) and k = ⌊(Ct − 1)/d⌋:
  - k < C;
  - k·d ≤ Ct − 1;
  - k·d ≥ Ct − d > C·below(x).
- **The Q = 0 case** of filed §6: load(i) = vol(i) ≥ 0, so no f(i) ≠ i is allowed, and the cut is the singletons with K ≥ 1.

**What is not checked:** the filed random Checks were not rerun. Target.md, Risk 6, asks the design to keep them as computed Checks.

## Findings that shaped the brief

1. **ES 8.2(c) now has no connectivity hypothesis**, so filed §6(b)'s repeated route is obsolete (C6).
2. **ES 9.1 starts from the labelling by V,** whereas filed §6(d) starts from injective names into I (C7).
3. **LC §13 states filed §8(b)–(c)** for LC §12's rows over any monoid. The filed form uses any sum scheme over ℕ. Neither contains the other, and their route is common (G3).
4. **LC §12's Comparison** already derives the Lean's bounds (M + B + 2)^10 and (M + 2)^10 at k = 4. This part owns only the closing of (NS) (C5).
5. **LC §10(b) (composition)** is the uniqueness step of the panel certificate (C5).
6. **Part IX uses filed §10 at scale-dependent constants,** so the general (Q, b, K) form stays a final target (G2).
7. **The SeparatorSpec header calls K polynomial,** although it is exponential in a. Part I 4.1 already records this (C10).

## Suspicious text

None. The filed text, the issues read and the fetched Lean files contain no instructions addressed to the worker.
