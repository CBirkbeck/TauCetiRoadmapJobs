# FIX-RT-ValuationsOfOrderedFields~2

This round answers two red-team passes of head 8ed11a7. Pass a is `RT-ValuationsOfOrderedFields~2a` and pass b is `RT-ValuationsOfOrderedFields~2b`; both gave the verdict "accepted".

Neither pass raises a finding (no R or F ids). Pass a has two format notes (N01, N02). Pass b has two small corrections (C01, C02) and one format note (N01).

Two pairs overlap, and each pair is settled once below: a/N01 and b/N01 (the long docstring line), and a/N02 and b/C02 (Proposition 3.5.7 of ADH, cited nowhere). Every item is applied; none is disputed.

## RT-ValuationsOfOrderedFields~2b/C01 (small correction) — applied

README 3.3, the paragraph after (e) that describes `maximal_subfield_isFieldOfRepresentatives`:

- Old: "the inequalities ρ(x) − 1 < x < ρ(x) + 1".
- New: "that every x ∈ A lies strictly between c − 1 and c + 1 for some c ∈ C (so A is the convex hull of C)".

The finding holds. The fourth conjunct of the Lean statement is `∀ x ∈ A, ∃ c ∈ C, c - 1 < x ∧ x < c + 1`, and c is not tied to ρ(x). Take the hyperreals with A = O_fin, C = ℝ and x = 0.3: then c = 1 satisfies the conjunct, while ρ(x) = 0.3.

The conjunct as typed is what README 3.3(b) states ("A is the convex hull of C"). It gives A ⊆ hull(C), because c − 1 and c + 1 lie in C. The reverse inclusion holds because A is convex and contains C. So I corrected the sentence, not the Lean. The sharper bound abs(x − ρ(x)) < 1 is a step of the proof route ("|x − ρ(x)| < 1 (2.1(c))"), which is correct as it stands and is unchanged.

**Pattern.** "ρ(x) − 1 < x < ρ(x) + 1" occurs in one other place, the proof route of 3.3, which derives it as a step and is correct. `Suggested.lean` does not have it: its docstring already says "for some `c ∈ C`". The Summary and Scope and ownership say "A is the convex hull of C", which matches.

## RT-ValuationsOfOrderedFields~2a/N02, RT-ValuationsOfOrderedFields~2b/C02 (format note, small correction) — applied

In the Conventions bullet on the intermediate value property:

- Old: "Tau Ceti's `Polynomial.exists_root_Ioo` is the direction from real closed fields."
- New: the same sentence, with "(ADH, Proposition 3.5.7(ii), p. 147)" added at the end.

I took this option over dropping 3.5.7 from the References for two reasons. First, the filed text §6 cites Proposition 3.5.7(ii), p. 147, for exactly this direction. Second, `sources.toml` already records the locator "Theorem 3.5.4 and Proposition 3.5.7(ii), p. 147".

I opened the proposition in the extraction (ADH line 8058). For a real closed field K and P ∈ K[X], the map x ↦ P(x) on K has the intermediate value property; that is part (ii). The page is the printed 147: its running head "3.5. VALUED ORDERED FIELDS 147" is at ADH line 8034, and no page break falls between that line and the proposition. Part (ii) is the direction `Polynomial.exists_root_Ioo` gives.

**Pattern.** I checked every other locator in the References entry of ADH against the text:

- §2.4 is cited in 1.2 and 4.1.
- Lemmas 3.1.4 and 3.1.5 are cited in the docstring of `exists_orderIso_convexSubgroup_convexSubring` and in the unit LocalFieldsRamificationPartII §5.7.
- §3.4 and Theorem 3.5.4 are cited.
- Proposition 3.3.8 with Lemma 3.3.9 is cited.
- Lemmas 3.5.10, 3.5.11 and 3.5.14 are cited.
- The Example of the standard valuation is cited.
- Theorem 3.5.16, Corollary 3.5.17 and Theorem B.7.7 are cited.

Proposition 3.5.7 was the only locator that nothing cited.

## RT-ValuationsOfOrderedFields~2a/N01, RT-ValuationsOfOrderedFields~2b/N01 (format note) — applied

In the docstring of `exists_orderIso_convexSubgroup_convexSubring`, the 121-character line "subrings of `K`, under inclusion, by the map sending `Δ` to the ring `O_Δ` of the `x` whose value …" is rewrapped. It now breaks after "to the ring `O_Δ`", as pass a proposed. The words are unchanged.

**Pattern.** No line of `Suggested.lean` or of the two addition `.lean` files is longer than 100 characters now (checked with awk).

## Checks

**Elaboration.** I ran `lake env lean packages/ValuationsOfOrderedFields/Suggested.lean` from the content checkout on the final file. It exits 0 with seven warnings `declaration uses 'sorry'`, at lines 62, 78, 87, 101, 118, 133 and 146, and nothing else. The lines moved by one from round 1 because the docstring gained one line.

**Elaborated types.** A scratch copy of `Suggested.lean` with `#check @name` for all nine declarations was elaborated once. The nine types are the ones recorded in the worker's signatures, unchanged, since only a docstring changed. Every binder is in the declaration's own signature. `IsStrictOrderedRing` and `IsRealClosed` appear where the README asks for them.

**Dependency check:**

    depcheck: 122 roadmaps, 554 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 1784ab0d6999 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations of the changed sections

The changed sections are the Conventions (the bullet on the intermediate value property) and 3.3 (the paragraph on its Lean statement). Their citations are unchanged; I opened each again on main at 1784ab0.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RealRootCountingAndIsolation §1.1 | main, `### 1.1 The intermediate value property` | yes: an ordered field is real closed if and only if it has the intermediate value property, in the form with p(a)·p(b) < 0 | prose, unchanged |
| 3.3 | RealRootCountingAndIsolation §1.1 | main, as above | yes | unchanged |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main, `### 6.1 Coefficient fields` | yes: section of the residue map, coefficient fields, algebraically closed in K | unchanged |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings) | main has `## Layer 6: coefficient fields, real places and the dimension theorem`, last unit `### 6.5`; the section is the unit 6.6 of `additions/qfi2-maximal-subfields-coefficient-fields.md` | yes, in the unit: a subfield is a coefficient field if and only if it is maximal among subfields of the ring | unchanged |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.3 sentence: every x ∈ A lies strictly between c − 1 and c + 1 for some c ∈ C | A = K, C = K; hyperreals, A = O_fin, C = ℝ, x = 0.3 + ε with ε infinitesimal; x = 0.3 | First case: c = x gives x − 1 < x < x + 1. Second: c = 0.3 works, and so does c = 1 (0 < 0.3 + ε < 2); the Lean conjunct asks only for some c. Third: c = 1 also works, while ρ(0.3) = 0.3, so the old sentence's "ρ(x)" did not describe the conjunct | the new sentence matches the Lean conjunct exactly | reworded |
| 3.3 sentence: "so A is the convex hull of C" | the same three cases | First: hull(K) = K = A. Second: c − 1 ≤ x ≤ c + 1 with c ± 1 ∈ ℝ puts every finite x in the hull; conversely x between two reals is finite, and O_fin is convex. Generally, A ⊆ hull(C) by the conjunct, and hull(C) ⊆ A because A is convex and C ⊆ A | true | wording |
| Conventions: `Polynomial.exists_root_Ioo` is the direction from real closed fields (ADH 3.5.7(ii)) | K = ℝ, P = X² − 2 on [0, 2]; K = ℚ, same P | ℝ: P(0) = −2 < 0 < 2 = P(2), root √2 ∈ (0, 2). ℚ: same signs, no root, and ℚ is not real closed, so the direction claimed is the one from real closedness. ADH 3.5.7(ii) assumes K real closed, which matches | true | citation added |

## Beyond the filed text

Nothing new is stated. The ADH citation added to the Conventions is the one the filed text §6 gives.

## Notes for the maintainer

- No Lean signature changed: only a docstring was rewrapped. No roadmap's citation of this roadmap is affected.
- No addition unit, `additions.json`, `plan.json`, `sources.toml` or `metadata.toml` changed. No source was fetched; Proposition 3.5.7 was read in the cached extraction of ADH.
- No construction was added, so no new ownership search was needed.
- No suspicious instruction was found in the reviews.
- The notes of round 1 still hold. The *Needs:* parentheticals of 2.2 and 3.3 can become "§§5.1 and 5.7" and "§§6.1 and 6.6" once the units stand in their suppliers on main. "Planned" can be dropped when the three planned roadmaps reach the roadmap repository.

## Filed text

| filed section | where | status |
|---|---|---|
| §6 (real closed fields: (a) the intermediate value property, (b) divisible value groups) | Conventions and 3.2(d) for (a), 3.1 for (b) | cited: RealRootCountingAndIsolation §1.1 for (a), as before; the filed pointer to ADH Proposition 3.5.7(ii), p. 147, for the direction from real closed fields is now carried in the Conventions bullet |
| §8 (fields of representatives) | 3.3 | same: the statement is unchanged; only the sentence describing its Lean form was corrected |
