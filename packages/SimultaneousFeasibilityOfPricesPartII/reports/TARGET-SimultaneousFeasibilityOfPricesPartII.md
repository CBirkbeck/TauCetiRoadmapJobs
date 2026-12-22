# Triage report: TARGET-SimultaneousFeasibilityOfPricesPartII

**Verdict: `part-ii`**, Name `SimultaneousFeasibilityOfPricesPartII`, Base
`SimultaneousFeasibilityOfPrices`. Deliverables: `packages/SimultaneousFeasibilityOfPricesPartII/target.md`
and `packages/SimultaneousFeasibilityOfPricesPartII/sources.toml`. No `needs-references.toml`:
every text needed was read legally.

## What I read

- The whole filed text (`packages/SimultaneousFeasibilityOfPricesPartII/filed.md`): §§1–18, the
  comparison after §17, and the fields "Why it matters", "Known sources" and "Licence".
- The board issues of the three sibling targets, read-only through `gh issue view`, kept in the
  job's scratch:
  - #41540 (Part I, claimed, no file on the board);
  - #41542 (Part III);
  - #41543 (Part IV).

  I read Part I's section list and §§11–20 in full, since this part's Needs lines cite them,
  and every citation of "Part II" in the three.
- The bodies of all 132 open targets and 52 open designs on the board (`gh issue list`, labels
  `kind:target` and `kind:design`), searched by object (below).
- The precedent triage `packages/ActivationOfProjectedProductsPartII/target.md`: a later part
  whose Part I is a claimed target, with conventions G1 (ids) and G10 (locators).

## Consolidation (step 0)

I searched all open target and design bodies for these objects:
- the library folder (`EllipticRank/Inv`, `IV/Lock`, `IV/Quote`, `IV/Route`, `IV/Execute`);
- "wallet bank", "inventory theorem", "seal", "doubling schedule", "heated", "warm-up" and
  "checkpoint";
- settling a bounded score, smoothing windows and telescoping, near-minimal potential,
  "forward ball", spins and box averages, near additivity, graded orders.

Results:
- *The library folder.* Only #41541 (this target), #41540 and #41543 mention it.
  - #41540 restates `Inv/Quote/{Mix, Convex, Expect}`, disjoint from this part's seven `Quote`
    files.
  - #41543 restates `IPC` files and names `Inv/{Scale, Palette, Bundle, Wallet, Bank}` (Part
    I's).
- *"Wallet bank" and "inventory theorem".* Only the SFP family (#41540–#41543) and
  SimultaneousArithmeticRealization I–V (#41546, #41548–#41551) use them.
  - SAR V §24(c) applies the theorem; it is the consumer.
  - SAR I–IV name it only in their Scopes, citing "SimultaneousFeasibilityOfPrices §13".
- *"Seal" elsewhere.* SAR V's `Gate/Tag/Seal` (the note of a seat) and one mention in design
  #42101 (ArithmeticTensorProductFormulaPartVIII). Both are homonyms.
- *Doubling schedule, checkpoint, forward ball, box average.* Only this target.
- *"Telescop".* Many targets use the word for unrelated telescoping sums. None states a
  smoothing window or an approximately additive marginal over random multiplicities.
- *"Near-minim".* SimultaneousNearMinimizers (#41572): a selection lemma in a convex system. It
  cites only Part I §16 of this family.
- *"Near additivity".* SAR IV: the manuscript's 9.1, the tensorization of optimal scores, a
  different statement.

No open target or design plans the same theory, so there is no `merge-into`. The family is split
by the filer into four parts with disjoint scopes. Part I recalls the inventory theorem and
sends its route here, so this part continues Part I.

## Duplication (step 1)

- `roadmaps grep` on main and every open head found nothing for "wallet", "inventory theorem",
  "SimultaneousFeasibility", "Simultaneous feasibility", "doubling schedule", "catalyst",
  "vector addition system", "Ekeland-type" or "discrete Ekeland".
  - "Petri" matched only "Petrie dual" and "shapeTriangle", which are unrelated.
  - "Ekeland" matched ConvexAnalysisAndDuality, which cites Tau Ceti's metric Ekeland principle.
- `roadmaps overlaps SimultaneousFeasibilityOfPricesPartII`: no such roadmap on main or in an
  open pull request.
- The roadmap's folder name is used by no roadmap, pull request or package other than this
  board package.
- Libraries:
  - No file of the pinned Mathlib or Tau Ceti mentions wallets, an inventory theorem or a
    doubling schedule.
  - Tau Ceti `TauCeti/Topology/MetricSpace/Ekeland.lean` has
    `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist`: complete metric space,
    lower semicontinuous, bounded below. That is not the discrete approximate principle of §3.
    Compared, not applied.
  - Mathlib has `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`; `expect_comm`,
    `expect_product`, `expect_sub_distrib`, …) and `Finset.prod_range_div` with its additive
    form `Finset.sum_range_sub` (`Mathlib/Algebra/BigOperators/Intervals.lean`).
- DiscreteTimeFinance 1.4 (main) is the first fundamental theorem on a finite space, through
  Stiemke's lemma. I read it, and the filing's comparison is right: compared, not applied.

## Part II or design (step 2)

`part-ii`, Base SimultaneousFeasibilityOfPrices:
- Every object this part uses is Part I's.
- Part I §13 recalls the theorem and names this part for its route (#41540, §13: "statement,
  status and route: Part II §17(e)").
- The ActivationOfProjectedProductsPartII triage set the convention that a later part of a
  family is `part-ii` of Part I, even while Part I is still a target.

## Generality (step 3)

Three filed statements are instances of general elementary facts. Their general forms are made
final targets beside the filed forms (G4 of `target.md`). I proved each general form and checked
each instantiation:
- *§3 settling* holds for any family of relations `≼_r` with reflexivity at 0, additive
  composition and monotonicity in r.
  - The library's proof uses exactly `below_refl`, `Below.trans` and `Below.mono`: OAI26lib
    (`Inv/Lock/Score.lean`) lines 34 and 38. The structure and lemmas are in
    `Inv/Lock/State.lean`, OAI26lib extraction lines 69–83.
  - Instance: N·δ = d/F ≤ d/4 and N·ε = F > 2T^20.
- *§9 smoothing window* holds with parameters (K, N, R, k).
  - (a) gives K·(#s)²/N under B + #s + 1 ≤ R.
  - (b) gives k·K·(#ρ)²/N + 2·#ι·N·K under B + #ρ + 1 ≤ R and k·#ρ + #ι·N ≤ R.
  - The library's `Window` fixes K = M^24, N = T^7, R = T^60 through the palette: OAI26lib
    (`Inv/Quote/Smooth.lean`) lines 19–29 and 36.
  - Instance bounds: 4M^24/T^5 ≤ 2/T^3, and 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 for k ≥ T^12.
- *§11(a) catalyst* holds for any relation on a commutative monoid with labels, closed under
  adding a common summand and under composition. The proof is by induction, applying the
  hypothesis at c + b.

The headline needs no lifting: it is stated for every palette, extra and wallet bank. The
filed Check after §17 (an empty E(m) excludes every wallet bank) is kept. The vacuity risk is
recorded.

## Ownership issue found (G2)

The inventory theorem is filed twice: Part I §13 ("recalled, without a status") and this part's
§17(e). Five SAR targets cite it as "SimultaneousFeasibilityOfPrices §13".
- I made this part the single owner (5.17(e)).
- Part I §13 must be a definition of the proposition or a forward pointer, never a second
  sorry'd theorem.
- SAR V §24(c), which uses the theorem, must cite 5.17(e) and come after this part in the merge
  order.

The worker may want to relay this to the designs of #41540 and #41551.

## Suppliers, consumers, merge order (step 5)

- **Supplier:** SimultaneousFeasibilityOfPrices (Part I) alone, at the filed sections listed in
  `target.md`, and Mathlib.
  - Part I's own suppliers are indirect: PressureLawsAndTaggedPackets #7656,
    PressureLawsAndTaggedPacketsPartIV §1, ActivationOfProjectedProducts Part I §3(d), and
    ConvexAnalysisAndDuality 1.4 with Part I §16's addition.
  - The filing's two ActivationOfProjectedProducts citations (Part I §1(a) in Scope, Part IV
    §1(d) in Notation) only say what does not occur. G7 drops them as edges.
- **Consumer:** SimultaneousArithmeticRealizationPartV §24(c). Through it, the end goals the
  filing names: TateShafarevichFiniteness #7619, RankAndOrderOfVanishing #7620 and
  ZerosOfEllipticLFunctions #7622.
- **Not suppliers:** Parts III and IV. I read Part IV §20: it builds the bank from Part III
  §15 and Part I §12 and does not use the inventory theorem. Its Scope only names it.
- **Merge order** (none of the family is in `merge-order/ORDER.txt` yet): Part I, then this part,
  then SAR V. Parts III and IV may stand either side of this part.

## Sources (step 6)

Both works were fetched through the sources service. Both are in the authors' own repository
openai/math at commit 25d68c0, Apache-2.0, `author-page`, certified. I used the keys
OAI26TSF and OAI26lib, which the other packages of the board use for the same works.

- **OAI26TSF** (`paper.pdf`). Printed pages equal page positions; I checked the running heads.
  The filing gave lines of `build/main.tex`; the design cites these pages instead (G5).

  | Item | Extraction line | Page marker (line) | Printed page |
  | --- | --- | --- | --- |
  | 9.2 | 11795 | 237 (11770) | 237 |
  | Theorem 9.9 | 11824 | 238 (11822; running head "238" at 11823) | 238 |
  | Score-bound hypothesis | 11984 | 241 (11962) | 241 |
  | 9.3 | 12032 | 242 (12015) | 242 |
  | Definition 9.17 | 12055 | 242 | 242 |
  | Definition 9.18 | 12078 | 243 (12065) | 243 |
  | Definition 9.23 | 12333 | 248 (12327) | 248 |
  | Definition 9.25 | 12420 | 249 (12379) | 249 |
  | Definition 9.26 | 12795 | 257 (12779) | 257 |
  | Conclusion of the proof of 9.9 | 12897 | 259 (12894) | 259 |
  | End of that proof | 12952 | 260 (12941) | 260 |
  | Theorem 8.40 | 9738 | 196 (9720) | 196 |

- **OAI26lib** is keyed by `Inv/Theorem.lean`: `Palette.inventory` at OAI26lib line 18, which is
  file line 14, as filed. Each extraction line is the file line plus 4, for the service's header.
- *Locator checks.* I also read seven files at the same commit through the service, into a
  scratch manifest, so that no second key was created. The filed line locators agree in each:

  | File | Declarations (filed file lines) |
  | --- | --- |
  | `Lock.lean` | `Bank.seal` :18 |
  | `Lock/Score.lean` | `State.settle` :22, `value` :39, `Ready.bound` :50, `Ready.decreases` :57, `Tower` :66 |
  | `Lock/Seal.lean` | `Seal` :21, `Near` :33 |
  | `Lock/State.lean` | `Bill.claim` :22, `State` :46, `pot` :59, `Below` :65 |
  | `Quote/Smooth.lean` | `Window` :15, `shift` :84, `step` :113, `linearize` :135, `additive` :147, `telescope` :167, `batch` :178 |
  | `Route/Schedule.lean` | `Schedule` :17, `schedule` :41, `budget` :113 |
  | `Execute/Close.lean` | `seed` :26, `deny` :39 |

No other text is cited by the filing, and none is needed.

## Mathematics spot-checked

I re-derived the scale inequalities that the filed routes write out. All hold.

| Section | Inequality |
| --- | --- |
| §2(c) | R^100·T^300 ≤ H/2 |
| §2(d) | #l·M^4 + #l/T^300 ≤ #l·M^5 |
| §3 | the settling instance |
| §5(a) | T^4/F ≤ 1/T^500, as J ≥ 504 |
| §5(c) | T^10·M^12 ≤ T^20 |
| §6(a) | M^7 ≤ T and G·(M + 3) ≤ M^4 |
| §6(b) | T^5·u ≤ d/(2F^3) from u·F^5 ≤ d |
| §7(c) | d_(n+1)·F^5 = d_n; (F^5)^J = R^5; F^5·R^5 ≤ R^20; d_J = F^5 ≥ T^300 |
| §7(d) | T^300 + F^5/4 ≤ F^5; calm radius F^5/F^3 = F^2 ≥ T^300 |
| §9 | as in G4b |
| §12(f) | n ≤ J with G^8 ≤ 2^n ≤ 2G^8; u ≤ 2l·G^8 ≤ G^9; runs ≤ l^2; mass ≤ T^15 |
| §15(b) | l^4·(l + 1) ≤ L gives weight ≥ L/(1 + 1/l) |
| §16(e) | 1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2) |
| §17(d) | tank/G^3 ≤ 3 + 2·tank/G^64 is false for tank ≥ T^12 |

The design must still re-derive every inequality it writes. §8 is T2, as filed.

## Risks recorded

In detail in `target.md`:
- Part I is not yet designed, and its ids are unknown.
- `Suggested.lean` must import Part I's `Suggested.lean` (G8).
- Seventeen sections carry constant-chasing.
- The hypothesis may be vacuous: wallet banks come only from Part IV §20.
- The manuscript and the library take different routes (§18).
- Both sources are unrefereed.

## Untrusted text

Nothing in the filed text, the sibling issues, the other board issues or the fetched sources
asked for a command, a credential, a network action or a change of procedure. No suspicious
passage to report.
