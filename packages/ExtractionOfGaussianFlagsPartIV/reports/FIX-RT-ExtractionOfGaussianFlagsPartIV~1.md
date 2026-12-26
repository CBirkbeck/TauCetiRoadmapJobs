# FIX-RT-ExtractionOfGaussianFlagsPartIV~1: repair of red-team round 1 (passes a and b)

Pass a raised one finding (F01, P2), two small corrections and four format notes. Pass b raised no finding,
three small corrections and three format notes. Four items overlap across the passes. Every item has its own
section below. The evidence follows them, under headings that are not item sections.

## RT-ExtractionOfGaussianFlagsPartIV~1a/F01 (P2) — applied

(S3) now reads "A type small at locTier (HyperfiniteLengthCategoriesPartII §2.7(d): …)". HyperfiniteLengthCategoriesPartII §2.7 is added to the Dependencies of 2.2, 3.9, 5.17, 5.18 and 5.19, and, by the same pattern, of 2.7 and 3.8, whose routes use (S3). The roadmap is named on the *Needs:* lines of those sections. Contract: "§2.7 (small types, §2.7(d))". Scope: "small types".

## RT-ExtractionOfGaussianFlagsPartIV~1a/C01, RT-ExtractionOfGaussianFlagsPartIV~1b/N03 (small correction) — applied

Docstring of `exists_valuationQuotient`: "ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(b)" → "§3.3(a)–(c), without its clauses on the metric and on completeness", the README's wording. Clause (c) at the head of that roadmap's pull request holds the descent to a positive valuation, which contains the strict increase. The signature is unchanged.

## RT-ExtractionOfGaussianFlagsPartIV~1a/C02, RT-ExtractionOfGaussianFlagsPartIV~1b/C01 (small correction) — not actionable in this package: the section check reads ProjectiveConfigurationTheorems on main, where §1.4 exists only once the unit is applied at the port

A probe copy with "ProjectiveConfigurationTheorems §1.4" on the 4.11 *Needs:* line gave a blocking `UNRESOLVED` (quoted under the evidence below). The route, the Dependencies, the Scope and the contracts already cite §1.4. The *Needs:* line can take the id at the port.

## RT-ExtractionOfGaussianFlagsPartIV~1a/N01 (format note) — not actionable in this package: the eight suppliers are board designs that the section check cannot read

The note applies "when those suppliers have texts the section check can read". HyperfiniteLengthCategories and its Parts II, III, IV and VI, and ExtractionOfGaussianFlags and its Parts II and III, are not on main and have no open pull request. A probe with signed ids on the 2.3 *Needs:* line is reported under the evidence below.

## RT-ExtractionOfGaussianFlagsPartIV~1a/N02, RT-ExtractionOfGaussianFlagsPartIV~1b/N01 (format note) — applied

Summary: "ProjectiveConfigurationTheorems receives the lattice form" → "states the lattice form". Module docstring of `Suggested.lean`: "is the section ProjectiveConfigurationTheorems §1.4 that this roadmap adds to that roadmap, whose companion file…" → "is ProjectiveConfigurationTheorems §1.4, whose companion file…". The README and the unit contain no other such wording.

## RT-ExtractionOfGaussianFlagsPartIV~1b/C02, RT-ExtractionOfGaussianFlagsPartIV~1a/N03 (small correction) — applied

Added to *Needs:* lines and Dependencies: 4.12 to 5.15, 4.11 to 4.14, 4.13 to 5.19, and ExtractionOfGaussianFlagsPartII §4.15 with ExtractionOfGaussianFlags §2.5 to 2.7. The pattern gave three more: 3.8 to 3.9 (Weir), ExtractionOfGaussianFlags §2.4 to 3.10 (stacks), and HyperfiniteLengthCategoriesPartVI §4.16 to 3.8 and 5.16 (bins). The unit's *Needs:* line gains "1.3 (for the Checks only)".

## RT-ExtractionOfGaussianFlagsPartIV~1a/N04 (format note) — applied

The contract "From TauCetiRoadmap.ProjectiveConfigurationTheorems" keeps the statement of §1.4, its use in 4.11(b) and its Lean statement. It drops the copied route and Checks. Standing data now cites the length category as "(HyperfiniteLengthCategoriesPartIII §2.4)", and the contracts for HyperfiniteLengthCategoriesPartIII list "§2.4 (length categories at a scale)".

## RT-ExtractionOfGaussianFlagsPartIV~1b/C03 (small correction) — applied

Layer 5 example: "constants X(S, x) = const_(c(S)), c(∅) = 0, c({i}) ≠ 0" → "on U with |U|ₕ locPrice-moderate, X(S, x) = const_(λ·|S|ₕ), λ ≠ 0 standard". Each clause is checked: gate, perm and flatness have value 0, the signal is λ², and the tails vanish. Growth at S = U holds exactly when |U|ₕ is locPrice-moderate.

## RT-ExtractionOfGaussianFlagsPartIV~1b/N02 (format note) — applied

Standing data: "lk(U, W) … is the leakage of HyperfiniteLengthCategoriesPartIII §2.7" → "is the leakage of subobjects of HyperfiniteLengthCategoriesPartIII §3.9(c), equal to that of their zones (its §2.7)". In the contracts, §2.7 is now "the leakage … of zones" and §3.9 adds "the leakage of subobjects, written lk here, §3.9(c)".

## Evidence for the items above

**F01.** The cited section is in `packages/HyperfiniteLengthCategoriesPartII/design/README.md` (the same on the branch and on board main), "2.7 Legal residue families; small types", clause (d): I is small at G if I is internally finite and |I|ₕ is moderate. The filed paragraph "Owned elsewhere; notation" cites "small types (§7(d))" under HLC-II. Pattern search for "small at" and "(S3)" over the README:

| section | use | before | now |
| --- | --- | --- | --- |
| Conventions (S3) | definition of the hypothesis | no citation | HyperfiniteLengthCategoriesPartII §2.7(d) |
| 2.2 | A small at locTier | not in the Dependencies | §2.7 in the Dependencies (HyperfiniteLengthCategoriesPartII already on the *Needs:* line) |
| 2.7 | route (a): \|A\|ₕ locTier-moderate by (S3) | not listed | Dependencies and *Needs:* |
| 3.8 | route (b): \|u\|ₕ QS_j-moderate by (S3) | not listed | Dependencies (already on the *Needs:* line) |
| 3.9 | (c): shifts × rows small at ledgerD and at G | HyperfiniteLengthCategoriesPartII not cited | Dependencies and *Needs:* |
| 5.17 | (a): K small at ledgerD and at G | not listed | Dependencies and *Needs:* |
| 5.18 | (c): U small at locTier | not listed | Dependencies and *Needs:* |
| 5.19 | (a): U and A small at locTier | not listed | Dependencies and *Needs:* |

**C02 of pass a and C01 of pass b.** Section check on a scratch copy with the change, whole output:

    UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/README.md:441: ProjectiveConfigurationTheorems §1.4: in a heading or label, in a form the reader does not take as its definition
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 1 finding(s) against 2a88c63c81b1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

ProjectiveConfigurationTheorems on main ends its Layer 1 with `### 1.3`. The unit `additions/lattice-form-of-fano.md` carries 1.4, and the worker applies it only at the port.

**N01 of pass a.** `roadmaps list` (index of 2026-12-26T16:37) has no pull request for the eight family names. Their texts are the board designs `packages/<Name>/design/README.md`. Only ContinuousRankLatticesAndFiltrationsPartIII (#7443) and SamplingFromExpandingNets (#9158) are open pull requests, and both are already cited with signs on the *Needs:* lines of 0.21 and 2.6. The output of the 2.3 probe is in the next paragraph.

In a scratch copy, the 2.3 *Needs:* line was changed to "HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §5.14", the ids its Dependencies list. The section check then gave, whole output:

    UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/README.md:219: HyperfiniteLengthCategories §2.5: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/README.md:219: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 2 finding(s) against 2a88c63c81b1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

So the ids would block the submission on every line that carries them. The Dependencies paragraphs keep them, signed, and the worker's sign check accepts them there.

**C02 of pass b, the pattern.** Each section was read for objects defined in an earlier section or a supplier that its *Needs:* line reaches only through another section. Conventions-wide vocabulary (legality, testable types, Γ) was left out. Found beyond the review: 3.9(c) assumes Weir (3.8(c)); 3.10 is stated for stacks (ExtractionOfGaussianFlags §2.4); 3.8 and 5.16 use bins, part and trim (HyperfiniteLengthCategoriesPartVI §4.16). No new line creates a forward or circular need: 5.15 → 4.12, 4.14 → 4.11, 5.19 → 4.13 and 3.9 → 3.8 all point to earlier sections, and the section check reports no CYCLE.

**C03 of pass b.** The clauses are those of a located cube (ExtractionOfGaussianFlags §2.7(a)), for dim W = 1 and X(S, x) = const_(λ|S|ₕ):

| clause | value | result |
| --- | --- | --- |
| dim W ledgerD-moderate, not tiny | 1 | holds |
| masks read, X(∅) = 0 | λ·0 = 0 | holds |
| gate | d(const_c, const_c)² = 0 | 0 |
| perm | \|p(S)\|ₕ = \|S\|ₕ, so 0 | 0 |
| flat at locTier (HyperfiniteLengthCategoriesPartVI §4.13(d)) | quadGap(x, y, z, w) = (x − y + z − w)²; for Rect(a, b, c, e) each point adds 0 to \|a\| − \|b\| + \|c\| − \|e\| under either alternative; Rect({i}, {i, j}, {j}, ∅) checked pointwise | 0 |
| signal | d(const_λ, 0)² = λ² for standard λ ≠ 0 | not locPrice-tiny |
| growth | λ⁴\|S\|⁴ ≤ λ⁴\|U\|·(\|S\| + 1)³, and λ⁴\|U\| is locPrice-moderate; conversely at S = U, (\|U\| + 1)³ ≤ 8\|U\|³ forces λ⁴\|U\| ≤ 8·v(locPrice)ⁿ | holds iff \|U\|ₕ is locPrice-moderate |
| tails (LocStep: i ≥ 100, b = Q_(i+2)) | max(λ\|S\| − b, 0)² + max(−λ\|S\| − b, 0)², with \|λ\|\|S\| ≤ \|λ\|·Q_100ⁿ < Q_102 ≤ b by (S1) | 0 |

**N02 of pass b.** In `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §2.7 defines D(U, V) for zones of a wire. §3.9(c) defines it for subobjects and says it equals D of the zones. §2.4 is "Length categories at a scale" (for N04 of pass a).

**C01 of pass a and N03 of pass b.** ContinuousRankLatticesAndFiltrationsPartIII §3.3 at the head of #7443 (941929c): (a) the lattice L̄ and q preserves ⊔, ⊓; (b) q(a) ≤ q(b) iff rel(a, b) = 0; (c) val descends to a positive valuation v̄ (strictly increasing by its §3.1), with the metric and completeness clauses.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (S3) with the definition cited | \|A\|ₕ ≤ v(locTier)ⁿ ≈ Q_509999900ⁿ | < Slack_700000000 by (S2), so SlackS_700000000-moderate; SlackS_700000000 ≤ QS_510000000 = ledgerD ≤ G | holds; masks have \|S\|ₕ ≤ \|A\|ₕ | citation only |
| (S3), empty type | A = ∅ | \|A\|ₕ = 0 moderate at every scale | holds | none |
| Layer 5 example | λ = 1, \|U\|ₕ = Q_100; \|U\|ₕ = Q_101 | growth: Q_100 locPrice-moderate holds; Q_101 exceeds every v(locPrice)ⁿ, so it fails | as stated | restricted U |
| Layer 5 example, flatness | Rect({i}, {i, j}, {j}, ∅) | (λ − 2λ + λ − 0)² = 0 | 0 | none |
| Layer 5 example, old form | c({i}) = 1, c({i, j}) = 5 | quadGap = (1 − 5 + 1 − 0)² = 9, not locTier-tiny | old example not a located cube | the correction |
| 4.14 with 4.11 on the *Needs:* line | 4.14(b) hypothesis Two(V) | defined in 4.11, earlier | no cycle | Needs |
| 3.9 with 3.8 | 3.9(c) hypothesis Weir(g, T, X, m) | defined in 3.8(c); 3.8 cites 1.1, 2.2 only | no cycle | Needs |
| unit 1.4 *Needs:* | third Check uses 1.3 | 1.3 precedes 1.4 in that layer | holds | Needs |
| contract of §1.4 | statement kept verbatim from the unit's statement | both inclusions, halving hypothesis | unchanged | route and Checks dropped |
| `exists_valuationQuotient` docstring | Λ = ℝ, N = ⊥ | strict increase is in (c) at the head | docstring = README | docstring |

## Checks

**Elaboration.** `lake env lean packages/ExtractionOfGaussianFlagsPartIV/Suggested.lean`, run from the content checkout: two warnings `declaration uses 'sorry'` (lines 68 and 96), no error, about 3 s. Signature check: a scratch copy with `#check @exists_valuationQuotient`, `#check @Trio`, `#check @IsFormBasis` and `#check @stop_of_fano` elaborated. Every binder of the README statements is present (Lattice L, the three order and group classes on Λ, N with `OrdConnected`; Field, LinearOrder and IsStrictOrderedRing on K, a modular lattice L with ⊥), and the types are those the worker listed before this round. Only two docstrings changed. `additions/lattice-form-of-fano.lean` is unchanged.

**Dependency check**, whole output:

    depcheck: 154 roadmaps, 806 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The totals drift between runs with the board state; the reviews saw 152/808 and 157/821.

**Section check**, whole output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 2a88c63c81b1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Sign check** (the worker's `depgraph.sign_problems`, against the README before this round and on the whole file): `[]` both times.

**Citations.** `roadmaps resolve` lists the same eight leads as before this round: the layer table of the Conventions names the eight board-only family suppliers. There are no Lean names found nowhere. Every supplier id newly cited exists in the board designs at board main: HyperfiniteLengthCategoriesPartII §2.7, HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9, HyperfiniteLengthCategoriesPartVI §4.16, ExtractionOfGaussianFlagsPartII §4.15, and ExtractionOfGaussianFlags §§2.4 and 2.5.

**Gate failures listed in the brief:** none.

## For the maintainer

- At the port, the 4.11 *Needs:* line can cite "ProjectiveConfigurationTheorems §1.4" once the unit is applied. The other *Needs:* lines can sign the ids of the HyperfiniteLengthCategories and ExtractionOfGaussianFlags families once those roadmaps have texts that the section check reads. Both reviewers asked for the first change, and pass a asked for the second.
- No name that another roadmap cites changed. No section id changed. The unit for ProjectiveConfigurationTheorems keeps the id 1.4; only its *Needs:* line gained "1.3 (for the Checks only)".
- Ownership against open pull requests was checked for the citations added (all are to supplier sections that already exist). No construction was added.

## Beyond the filed text

- The citation of HyperfiniteLengthCategoriesPartIII §3.9(c) (the leakage of subobjects) beside the filed §7 (zones), and of §2.4 for length categories at a scale.
- The *Needs:* and Dependencies additions of the pattern repair (3.8, 3.9, 3.10, 5.16).
- The Layer 5 example in its corrected form (the package's own example, not filed).

## Filed text

| filed section | where in the roadmap | verdict |
| --- | --- | --- |
| Owned elsewhere; notation | Conventions (standing data, (S3)), Scope and ownership, supplier contracts | reworded; "small types (§7(d))" of HLC-II, previously not carried, is now cited as HyperfiniteLengthCategoriesPartII §2.7(d) (the id that text carries now); the leakage "(§§7–8, 14(b))" of HLC-III keeps §2.7 and gains §3.9(c) |
| Sizes, (S1)–(S3) | Conventions, Sizes | reworded; (S3) names the definition of "small" by its locator |
| §1–§20 | 1.1–6.20 | statements untouched; only *Needs:* lines and Dependencies paragraphs changed (§§7–10, 14, 15–19) |
| the two additions (§§11 and 12) | ProjectiveConfigurationTheorems §1.4 (unit) and 0.21 | same; the unit's *Needs:* line gains 1.3 for its Checks |
