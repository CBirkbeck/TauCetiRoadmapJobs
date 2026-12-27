# FIX-DESIGN-LocalDifferentsThroughEmbeddingsPartII~2

This repairs the review REV-DESIGN-LocalDifferentsThroughEmbeddingsPartII of 48046b7. The review raised two findings
(F01 and F02, both P2), two small corrections (C01 and C02) and one format note (N01). All five are applied.

Files changed:
- `packages/LocalDifferentsThroughEmbeddingsPartII/design/README.md`;
- `packages/LocalDifferentsThroughEmbeddingsPartII/design/plan.json`.

`sources.toml` is unchanged: no source was added or dropped. No layer, section number or clause letter changed, and
there is still no Lean file at this stage. The plan gains one target, `1.2.b_prime_ii`, for the clause (b′)(ii) that
the README already states (C01).

## F01 (P2) — applied

Old → new. On the *Needs:* lines of 1.1–1.3 and in Dependencies,
`LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2; …` became signed lists:
`LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4`, `… §§1.1, 1.2, 2.3, 2.4, 3.6, 3.8 and 3.9`,
`… §§1.1, 1.2, 2.3, 2.4 and 3.8`, and single `§3.6`, `§3.8`, `§3.9`. The Conventions sentence announcing unsigned
citations is gone.

## F02 (P2) — applied

Old → new. The Conventions bullet *Radius*: "1/4, a value |e(·)| does not take on ℚ(i)" → "1/4, which |e(·)| takes on
ℚ(i) (at 4 = −(1 + i)⁴) but which is not its largest value below 1, since |e(1 + i)| = 2^(−1/2) lies strictly between
1/4 and 1". The plan's matching test entry now says the same.

## C01 (small correction) — applied

Old → new. In the plan, `1.2.b_prime` now carries (b′)(i) only, without `target:1.2.g` and without
`LocalDifferentsThroughEmbeddings §3.6`. A new target `1.2.b_prime_ii` carries (b′)(ii) and needs `1.2.b_prime`,
`1.2.g` and §3.6. In the README Dependencies, "(g) uses (b′)" became "(g) uses (b′)(i); (b′)(ii) uses (g)". By the same
pattern, (c) and (h) now say they use (b′)(i).

## C02 (small correction) — applied

Old → new. The route of (A2)(iv) gains one sentence: at a prime of a Galois extension of number fields, the formula
multiplied by #G_0 is Tau Ceti's `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`.
The Scope bullet "Already in the libraries" now names that declaration and the proof of PadicExtensionFamilies §2.3,
and says what (A2)(iv) adds. The plan gap's detail notes the comparison too.

## N01 (format note) — applied

Old → new. I removed "The cases used by LocalDifferentsThroughEmbeddingsPartII are …" from the planned section. Its
introducing paragraph now names those cases and says that the supplier's Downstream consumers gains an entry for
this roadmap. The planned section gains a needs line in its supplier's form: `*Needs:* 3a.1 (…); Mathlib …; Tau Ceti …`.

## Evidence

**F01.**
- The house style asks for the full name and a sign on *Needs:* lines and in Dependencies paragraphs.
- The filed §1 Needs line itself cites "Part I §§2–4, 8" with the sign.
- The worker's sign check (`depgraph.sign_problems`, run on the README and against the original for changed lines)
  reports no problem in either form.
- The section check reads the signed citations. All 16 are UNRESOLVED "no roadmap has that name": 4 on the needs line
  of 1.1, 7 on that of 1.2, 5 on that of 1.3. This is because LocalDifferentsThroughEmbeddings is a board package at
  the triage stage: it has `filed.md`, `target.md` and a TARGET report, but no design, no open roadmap pull request and
  no line in `ORDER.txt`.
- These lines are the residue of the base's admission, as the review says. No edit of this package can clear them.
- The ids follow the base's triage: Layer 1 holds 1.1–1.2, Layer 2 holds 2.3–2.4, Layer 3 holds 3.5–3.9. Its filed
  §§1, 2, 3, 4, 6, 8 and 9 exist in the board copy of its filed text.

**F02.** (1 + i)² = 2i, so (1 + i)⁴ = −4 and 4 = −(1 + i)⁴. Hence |e(4)| = |4|_2 = 1/4, and the old sentence was
false. The value group of ℚ_2(i) is 2^((1/2)ℤ), and 1/4 < 2^(−1/2) ≈ 0.7071 < 1. I checked the pattern too:
- The Check of 1.2 says 5^(−1/2) is not attained on ℚ(i) at the split prime 5. That is true: K_e = ℚ_5, whose values
  lie in 5^ℤ.
- Its plan test says the same, and so is correct.

**C01.** A DFS over the plan's `target:` prerequisites found the cycle `1.2.b_prime → 1.2.g → 1.2.b_prime` in the
original plan. In the repaired plan it finds no cycle and no dangling target reference.
- The route of (b′)(i) uses (a), Serre's Eisenstein generator, the monogenic different and (A2)(i)–(ii), but not (g).
- The route of (g) uses (b′)(i) and (A1).
- (b′)(ii) is (g) divided by [K : ℚ].

The validator `design.validate_plan` returns `[]`.

**C02.** The declaration is at the pin: `TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Permutation.lean`,
namespace `IsDedekindDomain.HeightOneSpectrum`. For a Galois extension L/K of number fields, a prime w of L and a
subgroup H, it states that the ramification index of w over L^H, times the exponent at the prime below w of the
different of L^H over K, equals Σ_i(#G_i − #(G_i ∩ H)).
- That is (iv) multiplied by #G_0 = e(N/F)·e_F.
- PadicExtensionFamilies §2.3 (main) derives `e(M/E)·d(E/K) = Σ_{t≥0}(#G_t − #(G_t ∩ H_E))` inside its proof, as the
  filed text says.
- To keep the unit free of a citation of a roadmap that consumes its supplier, the unit names only the Tau Ceti
  declaration, and the Scope bullet names both.

**N01.** The supplier writes its *Needs:* line after the proof and before the Checks (RamificationOfCompleteDiscretelyValuedFields
§4a.3), citing its own ids bare (`3a.1; 3a.2; 4a.1; Mathlib …`). The planned line follows that form. It names only
what the routes of (i)–(vi) use, each already cited in them or in the From Tau Ceti contract:
- §3a.1;
- Mathlib `differentIdeal_eq_differentIdeal_mul_differentIdeal`, `conductor_mul_differentIdeal` and
  `conductor_eq_top_of_adjoin_eq_top`;
- Tau Ceti `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`, `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`
  and `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`.

Probes on scratch copies showed that the section check does not read this line, which stands under a contract heading
and not in a unit:
- without the line: 16 findings;
- with the bare `3a.1` form: 16 findings;
- with `RamificationOfCompleteDiscretelyValuedFields §3a.1`: 16 findings.

All three sets are the same 16 base citations. The sign check reports nothing for either form.

## Also changed (a question for the author)

The review asked whether the Conventions mean to attribute R_K ≥ 0 to PressureLawsAndTaggedPackets. They now read
"R_K = log|disc K|/n_K (PressureLawsAndTaggedPackets, Conventions), which is ≥ 0 as disc K is a nonzero integer
(Mathlib `NumberField.discr_ne_zero`)". This is the reason the filed text gives. `NumberField.discr_ne_zero` is at
`Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`.

## Checks

**Dependency check** (`gate --candidate`) on the repaired README:

```
candidate: LocalDifferentsThroughEmbeddingsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. An earlier run on the same README printed 166 roadmaps and 941 edges, and a run
on the unedited README printed 168 and 947 just before the line above, against 169 and 954 at the start of the round.
The totals drift with the shared board state. The placement and the 0 problems were the same in every run.

**Section check** (`gate --sections`) on the repaired README:

```
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.9: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §3.8: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 16 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the round the unedited README gave 0 findings, read against #8415 at 2c122f3. The 16 UNRESOLVED lines are the
signed citations of LocalDifferentsThroughEmbeddings that F01 asked for (Evidence above). They name a roadmap that
has no README yet, and they clear when its design or roadmap pull request exists. No other line is new.

**Plan.** `design.validate_plan` returns `[]`. The DFS over `target:` prerequisites finds no cycle. The file
round-trips as `json.dumps(indent=1, ensure_ascii=False)` plus a newline, as before.

**Lean.** A design has no `Suggested.lean`, so there was no elaboration and no `#check` pass.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4 | no README: board package at triage; ids from its triage | its filed §§1–4 state fixing, number fields in ℂ, pads and padAlg, contacts, local differents, ur and inertia | sign only; unchanged content |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.6, 3.8 and 3.9 | no README (as above) | filed §§1–4, §6 (count of embeddings asked of GlobalFields §0.4), §8 (statement 7, (c)), §9 (centre of an embedding) | sign only |
| 1.3 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8 | no README (as above) | as for 1.1, with filed §8(c) | sign only |
| planned §4a.4 (A2) | RamificationOfCompleteDiscretelyValuedFields §3a.1 (own id in the unit) | yes, main | yes: lower groups of a subgroup, unramified criterion, monogenicity, lower index, Hilbert's formula | new needs line (N01) |
| Scope | PadicExtensionFamilies §2.3 | yes, main | yes: its proof has the local subgroup formula | comparison, not a need |

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Radius witness (Conventions) | ℚ(i) at 2: x = 4, 1 + i, 2 | abs e(4) = 1/4; abs e(1 + i) = 2^(−1/2) ≈ 0.7071; abs e(2) = 1/2; values in 2^((1/2)ℤ) | 1/4 is attained but is not the largest value below 1 | F02 |
| 1.2 Check, split prime | ℚ(i) at 5 | K_e = ℚ_5, values in 5^ℤ; 5^(−1/2) ∉ 5^ℤ | correct as written | none |
| R_K ≥ 0 (Conventions) | K = ℚ; ℚ(i); the cubic of disc −23 | disc 1: R = 0; abs disc 4: R = (log 4)/2 ≈ 0.6931; abs disc 23: R = (log 23)/3 ≈ 1.0452 | holds; equality at ℚ | attribution |
| (A2)(iv) comparison sentence | ℚ(ζ_8)/ℚ at 2; U = {1, 7}; U = {1, 5}; U = 1; U = G | #G_0 = #G_1 = 4, #G_2 = #G_3 = 2, G_4 = 1. U = {1,7}: e(N/F)·δ_F = 2·3 = 6 = 2 + 2 + 1 + 1. U = {1,5}: 2·2 = 4 = 2 + 2 + 0 + 0. U = 1: 1·8 = 3 + 3 + 1 + 1 (Hilbert). U = G: e_N·0 = 0 | holds in each case | C02 |
| (b′)(ii) as its own plan target | cubic of disc −23 at 23; ℚ(√2) at 2 | (1/3)·0 + (2/3)·(1/2)·log 23 = (log 23)/3 = diffLog; (2·1/2)·(3/2)·log 2 = (3/2)·log 2 = v_2(8)·log 2/2 | agrees with (g) divided by [K : ℚ] | C01 |
| (b′)(i) without (g) | route of (b′)(i) | inputs: (a), Serre I §6 Prop. 18, `conductor_mul_differentIdeal`, (A2)(i)–(ii), the two completion lemmas; (g) is not among them | no cycle | C01 |
| Needs line of planned §4a.4 | routes (i)–(vi) | (i) Mathlib transitivity; (ii), (iv), (v) §3a.1; (iii) Eisenstein generator with the monogenic different; (vi) §3a.1 and two Tau Ceti lemmas | every input named; none is a consumer | N01 |

## Ownership against open work

No construction was added. The comparison (C02) names Tau Ceti and PadicExtensionFamilies (main), and neither owns
(A2) in its generality. The review checked the ownership of (A2) by RamificationOfCompleteDiscretelyValuedFields
Layer 4a, and nothing here changes it. The worker's overlap list reports no open pull request that changes or drops
what this README cites. The open #6810, which touches PadicExtensionFamilies and
RamificationOfCompleteDiscretelyValuedFields, keeps `### 2.3` and `### 3a.1` at its head and adds no `4a.4`.

## For the maintainer

- **Admission of the base.** LocalDifferentsThroughEmbeddings is still a board package at the triage stage. The 16
  signed citations stay UNRESOLVED until it has a design or a roadmap pull request, and this design can be placed only
  after it.
- **Numbering of the base.** The base's triage gives the ids 1.1–1.2, 2.3–2.4, 3.5–3.9 and 4.10–4.12. If a check
  refuses non-contiguous ids, it falls back to 1.1–1.2, 2.1–2.2, 3.1–3.5 and 4.1–4.3. If the base's design takes the
  fallback, every citation here, and the Conventions table, must follow it.
- **The review's first question (local different).** The board copy of the base's filed text
  (`packages/LocalDifferentsThroughEmbeddings/filed.md`, its §4(a)) still defines localDiffAt(v) as the contact sum
  Σ_w contact(v, w). This design follows the issue text, where it is d(K_v)·log p. 1.2(b′)(i) proves the two equal,
  so 1.1–1.3 hold under either definition. But the citation of §2.4(a) in the Conventions, as the definition
  d(K_v)·log p, presumes the issue's text. The base's design should be made from the issue as it stands.
- **Names.** No id, clause letter or name that another roadmap cites changed. The plan target `1.2.b_prime` keeps its
  name and now covers (b′)(i). The new `1.2.b_prime_ii` has the proposed name `diffLog_eq_sum_primes`.
- **Planned id.** The planned supplier id is still RamificationOfCompleteDiscretelyValuedFields §4a.4. The resolver
  reports that main and #6810 have no 4a.4, so the id is free.

## Beyond the filed text

- The plan target `1.2.b_prime_ii`. It is the plan's record of the README's existing clause (b′)(ii), and no new
  statement.
- The needs line of the planned §4a.4.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, Owned elsewhere (R_K ≥ 0) | Conventions, Discriminants | reworded: now gives the filed reason, disc K a nonzero integer |
| Statement, Notation and conventions | Conventions, Citations of other roadmaps | reworded: the sentence announcing unsigned citations is gone; the radius witness (not filed) corrected (F02) |
| §1, Needs with the addition (A2) | 1.1 and 1.3 *Needs:*; planned §4a.4 under Exact supplier contracts | reworded: signed lists (the filed line is signed); the consumer sentence of (A2) moved to its introducing paragraph; a needs line added; route (iv) names the library's counterpart, as the filed "Already in the library and the tree" does |
| §1, Needs ("Already in the library and the tree") | Scope and ownership, Already in the libraries | reworded: now names the declaration and PadicExtensionFamilies §2.3 (C02) |
| §2, Needs | 1.2 *Needs:*; Dependencies | reworded: signed list; the Dependencies paragraph splits (b′)(i) from (b′)(ii) |
