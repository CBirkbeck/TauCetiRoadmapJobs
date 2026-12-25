# FIX-RT-SimultaneousArithmeticRealizationPartII~1

Repair of red-team round 1 (passes a and b) of `packages/SimultaneousArithmeticRealizationPartII`. Both passes raise one finding, the same one, settled once below. The small correction of pass b and the format note of pass a are applied; the format note of pass b asks for no change now (see the notes at the end).

## RT-SimultaneousArithmeticRealizationPartII~1a/F01, RT-SimultaneousArithmeticRealizationPartII~1b/F01 (P2) — applied

Old → new (comparison item 6, `packages/SimultaneousArithmeticRealizationPartII/README.md`): "not coefficients whose signed representatives have at most e^22 bits" → "not coefficients whose signed representatives have at most e_22 bits, where e_j = exp((log d)^j) for the manuscript's integer d of Theorem 9.27 (p. 260)".

Evidence, read in the worker's extraction of OAI26TSF. Definition 9.29 (p. 262; OAI26TSF lines 13043–13045) bounds the nonzero terms of a wire occurrence by exp(e 22) and the bits of the signed representatives by "e22"; the extraction prints subscripts on the line. The manuscript defines the scales e_j = exp((log d)^j) in Theorem 9.27 under "Geometric and arithmetic data" (p. 260; OAI26TSF lines 12968–12969), and again in Section 8 (OAI26TSF line 8253) and Example 8.54 (p. 220; OAI26TSF line 10977), where (L, B, U, G) = (e_14, e_15, e_16, e_18). So the bound is the scale e_22, growing with d, not the constant e^22. At d = 10^6: log d ≈ 13.82, (log d)^22 ≈ 1.2·10^25, e_22 ≈ exp(1.2·10^25), while e^22 ≈ 3.6·10^9; and e_1 = d, which no power of e is. The filed wording ("not e_22-bit coefficients", filed §23 (6)) was right; an earlier format note had changed it to e^22 on the strength of the same extracted line. The definition of e_j is added so that a reader of the comparison is not misled again; it names d as the manuscript's, since this README uses d for depths.

Pattern. Searched the README, `Suggested.lean`, `sources.toml` and the plan for other exponents read from the extraction (`e^`, `exp(`, `e_`, `9.29`): the only other one is item 1's "ε·e^B", which is right (Definition 8.56, p. 220, OAI26TSF line 10987: the shift is ε·exp(B)·H; and v = ε^(3/2) there is a true exponent). The locator line of 5.14 ("Definitions 9.29–9.30 (p. 262), with entries in {−1, 0, 1}") names no bound and stays. `design/plan.json` still reads e^22 in its copy of the comparison; the brief allows no change to the plan other than the removal of a gaps entry, so it stays as the accepted design has it.

## RT-SimultaneousArithmeticRealizationPartII~1b/C01 (small correction) — applied

Old → new (comparison item 2): "the rule (4) of Section 8.7.2 (p. 220)" → "the rule (4) of Section 8.7.2 (p. 221)".

Evidence: Section 8.7.2 opens on p. 220 (OAI26TSF line 10997) with rule (1) only; the page printed 221 begins at OAI26TSF line 11008 (its running head "Finiteness of Tate–Shafarevich groups 221" at line 11009), and rule (4), the free read at depths up to (1 − w)t_x + w·t_z, is at line 11017. Pattern: the References entry and `sources.toml` give p. 220 for Section 8.7.2 itself, which is where the section begins; both stay.

## RT-SimultaneousArithmeticRealizationPartII~1a/N01 (format note) — applied

Old → new (the remark closing 4.13): "the forward fee (|t| + |b|)·s^8·vol a at |t|, |b| ≤ 1" → "the forward fee (|d| + |b|)·s^8·vol a at |d|, |b| ≤ 1". The letter t is the theater in machine(t, r) in the same paragraph; 4.11(c), whose fee this is, writes d. Nothing else of the remark depends on the letter: SimultaneousFeasibilityOfPricesPartIII §4.13(f) uses Forward at (t, b) = (±1, ±b) with abs(b) ≤ 1, which in this README's letters is abs(d), abs(b) ≤ 1, and gives φ = s^8·vol a as before. Pattern: grepped for "(|t|" and "|t|," in the README: no other occurrence.

## Checks

**Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartII/Suggested.lean`, run from the content checkout: exit 0, no output (3.7 s). `Suggested.lean` is unchanged by this round; it declares nothing, so the `#check @` comparison has no declaration to compare and nothing changed.

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 128 roadmaps, 601 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

**Section check** (`gate --sections`; the pull-request numbers are left out of the quotation):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); PressureLawsAndTaggedPacketsPartV (at aa68aba); SimultaneousFeasibilityOfPricesPartII (at 2c424ca); PressureLawsAndTaggedPacketsPartII (at b8bf580); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2)
    sections: 0 finding(s) against 8bb911b43976 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Worker checks run locally:** sign problems of the README 0; `additions.package_problems` 0 (the one record, 2.24, unchanged).

## Supplier citations of the changed sections

Only 4.13 among the sections with a needs line changed (one letter in its closing remark); the comparison has no needs line. Its citations, opened at the heads the section check reads:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | (a) defines dust = 1/H and fee(v) = dust + v/G^64, the fees of 4.13(b)–(c); (b) gives fee(v) ≥ 0 |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, at its open head | yes | machines, clauses (1)–(11) of working, Forward(α, c) at fee (abs(t) + abs(b))·c for all reals t, b, and Active(α, c), as 4.13(a)–(d) use them |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair round; unchanged |

The closing remark also names SimultaneousFeasibilityOfPricesPartIII §§1.3 and 4.13(f) in prose: §1.3 (trampolines and the bounce) and §4.13(f) (the reverse estimate ψ + 6φ for a working machine with Forward(α, φ), φ ≥ 0, Active(α, ψ), abs(b) ≤ 1) exist at that head and state what the remark says.

## The adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Comparison item 6: the manuscript's bit bound is e_22 with e_j = exp((log d)^j) | d = 10^6; j = 1; Definition 9.29 against Theorem 9.27 | log d ≈ 13.82, (log d)^22 ≈ 1.2·10^25, e_22 ≈ exp(1.2·10^25); e^22 ≈ 3.6·10^9; e_1 = exp(log d) = d | the new wording matches the manuscript; the two agree only where (log d)^22 = 22, d ≈ 3.16, no integer; from d = 4 on e_22 is the larger | item 6 reworded |
| Comparison item 6: the roadmap's entries | SimultaneousArithmeticRealization §1.2(a) as the README cites it | entries in {−1, 0, 1}: signed representatives of 1 bit, against e_22 bits | the contrast the item draws stands | none |
| Comparison item 2: page of rule (4) | Section 8.7.2 against the running heads | rule (1) on p. 220; rules (2)–(4) on p. 221 | p. 221 is right; p. 220 stays for the section's start in the References | page changed |
| Remark closing 4.13, fee with the letter d | d = 1, b = 0; d = b = 0; abs(d), abs(b) ≤ 1 | fee s^8·vol a = φ; fee 0; fee (abs(d) + abs(b))·s^8·vol a ≤ 2φ, the bound SimultaneousFeasibilityOfPricesPartIII §4.13(f)(i) uses | agrees with 4.11(c) and 4.13(d); ψ + 6φ = 2·vol(a)/N + 6·s^8·vol a unchanged | letter t → d |

## Notes for the maintainer

- RT-SimultaneousArithmeticRealizationPartII~1b/N01 (the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding Layer 1, which is §1.4 at that pull request's head): the note itself says the description is true and may stay until the id is on main. It is kept: citing §1.4 now would cite an id only an open pull request defines. When PressureLawsAndTaggedPacketsPartV merges, the four descriptions (the remark closing 1.1, the remark of 6.18, "Compared only" in Scope and in the contracts) can become "EntropyAndSourceCoding §1.4".
- The question for the author in pass a (whether 6.19(a) and 4.12(a) should take the type of the fresh sector station from a separate section of ActivationOfProjectedProductsPartII) is a question, not a finding, and that supplier has no text in the repository to check against; nothing was changed for it.
- The human reviewers' sections of both passes were read and nothing was changed for them.
- No name other roadmaps cite changed; no Lean name changed; no supplier addition changed.

## Beyond the filed text

- Comparison item 6 now says what e_j is (e_j = exp((log d)^j), for the manuscript's integer d of Theorem 9.27, p. 260), read in OAI26TSF at Theorem 9.27 (lines 12968–12969).

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | how carried |
| --- | --- | --- |
| §13 (the translation machine) | 4.13 | reworded, as before; only the closing remark, which is beyond the filed text, changed a letter (t → d) |
| §23 (what the manuscript states), items (2) and (6) | Comparison with the manuscript, items 2 and 6 | reworded: item 6 carries e_22 as filed (the earlier e^22 undone), with e_j defined; item 2's page of rule (4) corrected to p. 221 |
