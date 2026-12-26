# FIX-RT-ExtractionOfGaussianFlagsPartVI~2

This repairs the package head 84988c2 after red-team round 2, passes a and b. The rounds raised:
- one finding, `~2a/F01` (P2);
- three small corrections: `~2a/C01`, `~2b/C01` and `~2b/C03`. A fourth, `~2b/C02`, overlaps `~2a/C01`;
- two format notes, `~2b/N01` and `~2b/N02`. `~2b/N01` overlaps `~2a/F01`.

Only `packages/ExtractionOfGaussianFlagsPartVI/README.md` changed. These files are unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json`, and both files of the addition. Neither review's "For the human reviewers" section led to a change.

## RT-ExtractionOfGaussianFlagsPartVI~2a/F01, RT-ExtractionOfGaussianFlagsPartVI~2b/N01 (P2; format note) — applied differently

Old → new: the needs lines and Dependencies now carry a section sign on all 34 citations of the two suppliers that have folders (`ExtractionOfGaussianFlags 2.6` → `ExtractionOfGaussianFlags §2.6`, `ExtractionOfGaussianFlagsPartIV 6.20` → `ExtractionOfGaussianFlagsPartIV §6.20`). The "Citation form" bullet now says these two roadmaps are cited with a sign, and the HyperfiniteLengthCategories family and ExtractionOfGaussianFlagsPartV by the bare id after the name.

**Evidence.** The finding is right about the section check. On the old README, a bogus unsigned id (`ExtractionOfGaussianFlags 2.97` on the 5.15 needs line) still gave "0 finding(s)", so the check does not read that form. On the new README the check prints that it reads ExtractionOfGaussianFlags at the open head 3e066a8 and ExtractionOfGaussianFlagsPartIV at 82f4fb3, and gives 0 findings. With `§2.97` in place of `§2.6` on the same line, it gives `UNRESOLVED: … ExtractionOfGaussianFlags §2.97: not in the README` (1 finding).

On the dependency check, pass b's N01 is right and pass a's witness does not reproduce at this base. Each of these gives "164 roadmaps, 891 edges, 0 problem(s)":
- the old README;
- a copy with only the signs added;
- the new README.

So the depcheck already read the unsigned form, and only the section check gained the edges.

**What differs from the repair as asked:** the bullet gives the two forms as a convention, without the clause "until those roadmaps have folders". The README must be timeless, and that clause is a fact about the repository's current state. The other suppliers stay unsigned. Signing them gives "no roadmap has that name" UNRESOLVED lines, since they have no folder in the content repository. That was round 1's reason for not applying the note; pass a's F01 agrees.

**Pattern.** All 34 unsigned ids of the two roadmaps were on needs lines and in Dependencies: 20 lines, 17 needs items and 17 Dependencies items. A line-by-line comparison with the head shows exactly 34 signs added and no other change on those lines. Every other mention already carried the sign and is unchanged:
- the prose of the Conventions, for example `ExtractionOfGaussianFlags §§2.5–2.7` in the Formal statements bullet;
- the routes and Checks;
- Scope and ownership (`§§1.2, 2.4–2.8` and `§§1.1 and 6.20`);
- the contracts.

## RT-ExtractionOfGaussianFlagsPartVI~2a/C01, RT-ExtractionOfGaussianFlagsPartVI~2b/C02 (small correction) — applied

Old → new: the needs lines and Dependencies entries now also name these sections:
- 4.13: 1.1 and 2.7 (peel_clip, burn, valid weights, the active bank);
- 4.14: 1.1 and 3.10 (Safe, shelf);
- 5.15: 1.2, 2.6, 3.10 and 3.11 (seating, fuel, deck, free, Box, Safe, late);
- 2.7: 1.1 (Bank G-small by 1.1(b); Pairing, live).

**Pattern.** I scanned every section, statement and route, for notions defined in an earlier section of this roadmap that its needs line lacks. The scan script is in the job scratch. It found seven more, all applied:
- 2.4 + 1.1 (Reads, read sets in (b));
- 2.5 + 1.3 (Ξ_z(full) in (e), thinness in the route of (a));
- 3.8 + 1.3 (Dot in (b));
- 3.9 + 1.1 (spare and spread in vr);
- 3.11 + 1.1 and 1.2 (fuel, live, spare, read sets; its Check cites 1.2(d));
- 4.12 + 1.1 (Bank in (c), live in (d));
- 5.16 + 2.6 (deck, Box, even in (a), (b) and (d)).

Each added id is an earlier section that the section already reached through another needs item, so no order changes and no cycle can arise; the section check reports none. What remains unlisted is forward pointers in Checks (1.2 → 4.14(c), 1.3 → 2.4(b), 3.10 → 5.16(b), 4.13 → 4.14(a)) and the route comparisons of 5.17. Neither is a need.

## RT-ExtractionOfGaussianFlagsPartVI~2b/C01 (small correction) — applied

Old → new: in the route of 5.16(c), "… (V, X) a located cube, so dim V > 0;" → "… (V, X) a located cube, whose first clause makes val dim V ledgerD-moderate and not ledgerD-tiny (ExtractionOfGaussianFlags §2.7(a)), so dim V > 0 and (O, V) is solid, as (b) asks;".

**Evidence.** ExtractionOfGaussianFlags §2.7(a), read at the open head 3e066a8, opens the list of clauses of a located cube with "val dim W is D-moderate and not D-tiny", where D = ledgerD for Produces (§2.7(b)). In OAI26lib, Second.lean, `Fields.output` passes `⟨stack, located.large⟩` as the solidity of (O, V) to `finale` (worker extraction of that file, line 36). "Solid" in 3.10 asks Stack(O, V) and dim V not ledgerD-tiny. dim V > 0 alone is weaker: a nonzero ledgerD-tiny dimension satisfies it and is not solid.

## RT-ExtractionOfGaussianFlagsPartVI~2b/C03 (small correction) — applied

Old → new: 2.6 Comparison, "makes labels commuting families of idempotents" → "takes as labels complete systems of mutually orthogonal idempotents, with sum the identity, indexed by a moderate set of outcomes".

**Evidence.** OAI26TSF Definition 13.14 (p. 367; OAI26TSF lines 18321–18324) defines a label as a legal family of pairwise orthogonal idempotents over a moderate set of outcomes whose sum is the identity. It defines commuting separately, as a relation between two labels. The new wording paraphrases this and shares no run of words beyond "orthogonal idempotents".

**Pattern.** 5.17's Comparison read "the manuscript's labels are idempotents"; it now reads "are complete systems of orthogonal idempotents". No other sentence describes the manuscript's labels: 4.14's Comparison speaks of "prefix sums of labels" and needs no change.

## RT-ExtractionOfGaussianFlagsPartVI~2b/N02 (format note) — applied

Old → new: the Downstream consumers bullet "**PolyaUrnsAndExchangeableSequences** receives from this roadmap its §1.6, …" is removed, because that roadmap uses nothing of this one. The addition is still stated in the Summary (its last sentence before the guide to the build), in Scope and ownership (second paragraph) and in the contract under `### From TauCetiRoadmap.PolyaUrnsAndExchangeableSequences`. No statement is lost.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.16(c) route, solidity of (O, V) | a located cube with val dim V = 1; a dimension with val dim V = 1/v(ledgerD); dim V = 0 | val 1 is ledgerD-moderate and not ledgerD-tiny, so (O, V) is solid and dim V > 0. 1/v(ledgerD) is positive but ledgerD-tiny: it passes "dim V > 0" and fails solid, and it is excluded by the first clause of §2.7(a). 0 is tiny and excluded. | the old route skipped solid; the new route gives it from the clause the library uses (`located.large`) | route completed |
| 2.6 Comparison (and 5.17's) | in 2×2 real matrices: {diag(1,0), diag(0,1)}; {I, I}; {diag(1,0), [[1,1],[0,0]]} | the first is orthogonal with sum I: a label. The second commutes, but I·I = I ≠ 0 and the sum is 2I: no label, yet a "commuting family of idempotents". The third is two idempotents whose products are [[1,1],[0,0]] and diag(1,0), so they do not commute: no label. | the old wording admitted {I, I}; the new one matches Definition 13.14 | reworded |
| needs additions (16 items over 11 sections) | each added id against the notion used | 2.4: Reads (1.1). 2.5: Ξ_z(full) (1.3). 2.7: Bank, Pairing, live (1.1). 3.8: Dot (1.3). 3.9: spare, spread (1.1). 3.11: fuel (1.2), live, spare (1.1). 4.12: Bank (1.1). 4.13: valid (1.1), peel_clip, burn (2.7). 4.14: shelf (1.1), Safe (3.10). 5.15: seating, fuel (1.2), deck, free, Box (2.6), Safe (3.10), late (3.11). 5.16: deck, Box, even (2.6). Every added id is lower than its section, and was reached before through a listed section (for example 4.13 → 3.11 → 2.7; 5.15 → 4.14 → 3.11 → 3.10). | no new order, no cycle; section check 0 | added on needs lines and Dependencies |
| signed citations | the 34 ids at the open heads | ExtractionOfGaussianFlags §§1.2, 2.4, 2.5, 2.6, 2.7 and 2.8 and ExtractionOfGaussianFlagsPartIV §§1.1 and 6.20 exist at 3e066a8 and 82f4fb3. Section check 0. Negative control: signed §2.97 gives 1 UNRESOLVED; unsigned 2.97 on the old README gives 0. | the citations resolve and are read | signed |
| Citation form bullet | the README's needs lines and Dependencies after the change | 34 signed ids of the two roadmaps; the HyperfiniteLengthCategories family and ExtractionOfGaussianFlagsPartV remain unsigned; own ids bare | the bullet describes what the lines do | rewritten |
| Downstream consumers | the needs lines of this README; the unit's needs line | no needs line here cites PolyaUrnsAndExchangeableSequences §1.6, and the unit cites only that roadmap's own sections | PolyaUrnsAndExchangeableSequences is no consumer | bullet removed |

No Check or worked example uses an object that changed. The changes are needs lines, a route, two Comparison sentences, a convention bullet and a consumer bullet. Every Check, the statements and `Suggested.lean` are unchanged.

## Supplier citations of the changed sections

The tables of both reviews cover the HyperfiniteLengthCategories and ExtractionOfGaussianFlagsPartV items of the changed needs lines. This round did not change them. ExtractionOfGaussianFlags was read at the head 3e066a8 of the open pull request that adds its folder, and ExtractionOfGaussianFlagsPartIV at 82f4fb3.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: σ(v, w), in its opening paragraph, used in 1.2(d) | sign added |
| 1.3 | ExtractionOfGaussianFlags §2.7 | yes, at 3e066a8 | yes: located cubes, (a), used in 1.3(c) | sign added |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1 | yes, at 82f4fb3 | yes: bill_g, (b); loss_g ≥ 0, the bound 16r·bill_g/ht plus the two excess terms for r ≥ 0 and ht > 0, and the edge bound, (c) | sign added; 1.1 added |
| 3.8 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: lanes of lanes slots are testable, (d) | sign added; 1.3 added |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes, at 3e066a8 | yes: stacks closed under sectors and powers, (b) | sign added |
| 3.10 | ExtractionOfGaussianFlags §2.5 | yes, at 3e066a8 | yes: recipients, (a) | sign added |
| 3.10 | ExtractionOfGaussianFlags §2.7 | yes, at 3e066a8 | yes: Writes, (c); flag transfer, (d); Carries, (e) | sign added |
| 4.13 | ExtractionOfGaussianFlags §1.2 | yes, at 3e066a8 | yes: bounds and the Lipschitz law of howe and htail, (a) | sign added; 1.1, 2.7 added |
| 4.14 | ExtractionOfGaussianFlags §1.2 | yes, at 3e066a8 | yes: htail 1-Lipschitz, (a); tail(σ, 0)² = σ²/2, (d) | sign added; 1.1, 3.10 added |
| 4.14 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: σ and its comparison, (c) | sign added |
| 5.15 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: the clauses of a ray certificate, (a); Output, (b) | sign added; 1.2, 2.6, 3.10, 3.11 added |
| 5.16 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: Output, (b) | sign added; 2.6 added |
| 5.16 | ExtractionOfGaussianFlags §2.7 | yes, at 3e066a8 | yes: located cubes with first clause val dim W D-moderate and not D-tiny, (a); Produces, (b); Fields, (f) | sign added; route (c) names the first clause |
| 5.17 | ExtractionOfGaussianFlags §2.5 | yes, at 3e066a8 | yes: equipment, (b); no port, (c) | sign added |
| 5.17 | ExtractionOfGaussianFlags §2.6 | yes, at 3e066a8 | yes: Output, (b) | sign added |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes, at 3e066a8 | yes: the statement of the extraction theorem | sign added |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes, at 82f4fb3 | yes: equipped and no port give Fields(O, P) | sign added |

## Checks run

- **Elaboration.** `lake env lean packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`, run from the content checkout, gives one line, `Suggested.lean:66:8: warning: declaration uses `sorry`` (exit 0, 2.8 s). The file is byte-identical to the head's.
- **Signatures.** I elaborated once a scratch copy with `#check @ramp` and `#check @mean_sq_floor_sub_ramp_le` inside the namespace.
  - `ramp : ℕ → ℝ → ℝ`.
  - `mean_sq_floor_sub_ramp_le : ∀ (S : ℕ), 1 ≤ S → ∀ (c : ℝ → ℝ), Monotone c → (∀ (x y : ℝ), x ≤ y → c y - c x ≤ y - x) → ∀ (a : ℝ), (↑S)⁻¹ * ∑ k ∈ Finset.range S, (c ↑⌊a + ↑k / ↑S⌋ - c (ramp S (a + ↑k / ↑S))) ^ 2 ≤ (c (↑⌊a⌋ + 1) - c ↑⌊a⌋) / ↑S`.
  - Both are identical to the worker's record apart from the namespace prefix, and both agree with README 2.5. No section binder is involved.
- **Dependency check** (command of the brief):

```text
depcheck: 164 roadmaps, 891 edges, 0 problem(s)
```

- **Section check** (command of the brief):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 3e066a8); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3)
sections: 0 finding(s) against 720ba63bbee5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Worker checks, run locally.** `depgraph.sign_problems` on the README gives 0; `additions.package_problems` gives 0.
- **Full gate on a scratch copy of the three files.** Every count is 0 except `git=1`, which is expected because the scratch copy is not a repository. The gate skipped its section check there for lack of the script; the brief's section check above ran.

## Notes for the maintainer

- **Sequencing.** ExtractionOfGaussianFlagsPartV still has only a filed text and a triage, so this is unchanged from round 1. With the signs, the section check now reads this roadmap's citations of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV at their open heads. Both are open pull requests, so this package lands after them. The HyperfiniteLengthCategories family and ExtractionOfGaussianFlagsPartV are cited in the unsigned form, which the section check does not read. Once their folders exist, those citations should be signed in the same way.
- **Names other roadmaps cite.** No Lean name and no section id changed.
- **Ownership against open pull requests.** No new object was introduced, so nothing new was searched.
- **Sources.** None fetched or added. OAI26TSF and the OAI26lib file Second.lean were read from the worker's cache.
- **Suspicious passages.** None in the reviews.

## Beyond the filed text

- New needs items on 11 sections: 2.4, 2.5, 2.7, 3.8, 3.9, 3.11, 4.12, 4.13, 4.14, 5.15 and 5.16. Each names an earlier section of this roadmap whose notion the statement or route uses. Filed §16 already listed §§1–15, so the 2.6 added to 5.16 restores a filed item.
- The solidity step in the route of 5.16(c), taken from the formal development.
- The fuller description of the manuscript's labels in the Comparisons of 2.6 and 5.17.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §§2, 3 and 10 | 1.2, 1.3, 3.10 | same; supplier citations on the needs line signed |
| §4 | 2.4 | same; needs line signed and extended by 1.1 |
| §5 | 2.5 | same; needs line extended by 1.3 |
| §6 | 2.6 | same statement; Comparison reworded (not a filed clause) |
| §7 | 2.7 | same; needs line extended by 1.1 |
| §8 | 3.8 | same; needs line signed and extended by 1.3 |
| §9 | 3.9 | same; needs line extended by 1.1 |
| §11 | 3.11 | same; needs line extended by 1.1 and 1.2 |
| §12 | 4.12 | same; needs line extended by 1.1 |
| §13 | 4.13 | same; needs line signed and extended by 1.1 and 2.7 |
| §14 | 4.14 | same; needs line signed and extended by 1.1 and 3.10 |
| §15 | 5.15 | same; needs line signed and extended by 1.2, 2.6, 3.10 and 3.11 |
| §16 | 5.16 | same statement; route (c) names the solidity of (O, V); needs line signed and extended by 2.6 (filed: §§1–15) |
| §17 | 5.17 | same; needs line signed; Comparison reworded |
