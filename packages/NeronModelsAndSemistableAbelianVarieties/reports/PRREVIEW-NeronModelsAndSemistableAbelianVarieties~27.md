# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4811 at 07b791c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `5255483`. It checks the supplier addition §4.15 (perfectness of Grothendieck's pairing on geometric component groups over a finite residue field), its two Checks, the added downstream-consumer line and the added reference against Lorenzini (2011, p. 2032) and Werner (1997), against the consumer LogicAndDefinabilityInNumberTheory §2.10, and against the untouched text it affects. No finding: the statement, its Galois-module and cardinality consequences and both Checks are correct, the locator says what is claimed, the numbering and placement follow the rule, and no other roadmap, Mathlib or Tau Ceti states the result. Accepted with three small corrections and no format notes, none blocking; nothing is left for a human to decide.

## C01 — Two untouched sentences of Layer 4 still describe its pairing statements as semistable only

A reader of Layer 4 will conclude that the roadmap does not claim perfectness outside the semistable case, although §4.15 now claims it over every finite residue field. The Layer 4 introduction (lines 1685–1686) says "The pairing statements are for any semistable abelian variety over a henselian `R`", and §4.6 (line 2153) says "Perfectness beyond the semistable case is not asserted." §4.15 (lines 2512–2516) is a pairing statement for every abelian variety over a complete `R` with finite residue field, "with no semistability hypothesis". The consumer's contract repeats the older reading ("§4.6 proves perfectness only for semistable ones", LogicAndDefinabilityInNumberTheory, line 1913).

Both are old lines, and a supplier addition leaves those as they are. A later revision of this roadmap could append to each sentence, for example "…; over a finite residue field §4.15 states it for every abelian variety".

## C02 — Untouched text: §4.6, lines 2153–2168: the lattice-level discriminant pairing is in the pinned Tau Ceti, but the item does not name it

§4.6 calls the lattice construction a README target ("This construction and its comparison are README targets") and gives it proposed names. Among them are `LatticePairing.exists_discriminantPairing` and `LatticePairing.discriminantPairing_perfect`, which the pin does not declare. The pinned Tau Ceti file `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean` declares `TauCeti.LatticePairing.discriminantPairing`, `discriminantPairing_mk`, `bijective_discriminantPairing`, `bijective_discriminantPairing_flip` and `discriminantPairing_rankOne`. Its module docstring fixes the same positive normalisation (`1/5` and `2/5` at `n = 5`, citing Werner §4). As the record of this roadmap, the item would keep its statement and gain an `*In Tau Ceti:*` line naming these declarations; the comparison with the biextension obstruction stays a target. This is for a separate pull request.

## C03 — The title and the description give different counts of closed gaps

The title says "Close 64 declared supplier gaps", and the description's first paragraph says "This pull request closes 70 of them". The description's own breakdown gives 70: 56 citations, eight in AutomorphicPadicLFunctionsPartII, four in HabiroNahmSeries and two stated in consumers. One number in both places would be correct. This folder's part of the description is accurate: it describes §4.15 and its Lorenzini locator as the head has them.

## Questions for the author

- §4.15 gives no route for general `A`: "the statement is taken from the literature and is not derived in this section". The paragraph it cites (Lorenzini, p. 2032) proves nothing. It attributes the result to McCallum's 4.8 (Lorenzini's reference [48], *Duality theorems for Néron models*, Duke Math. J. 53, 1986). Would you name McCallum's result in the section, and which section or supplier should provide the duality for flat cohomology over `R` that, as far as I recall, McCallum's argument uses? The README cites McCallum by name only, and I did not read his paper, so I cannot confirm what the argument uses.
- Is completeness of `R` needed? Lorenzini (p. 2032) and Werner (§1, p. 205) report McCallum's case for any discrete valuation ring with finite residue field, and §4.6 records that completion and strict henselisation preserve the pairing. Without McCallum's text I cannot tell whether "complete" is his hypothesis or a choice made here. The consumer, over a local field, needs only the complete case.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or consumer | Result |
|---|---|---|---|---|
| §4.15, perfectness (lines 2512–2516) | split `I₅`; good reduction; type IV, `p = 5` | `I₅`: `a ↦ (b ↦ ab/5)` bijective `ℤ/5 → Hom(ℤ/5, ℚ/ℤ)`; good: `0 × 0`; IV: `c·ab/3`, `c = ±1` | 4.6: `rs/n`; Werner Prop. 5.1, p. 213 (semistable); Lorenzini p. 2032: McCallum for finite `k` | Agree |
| §4.15, Galois-module clause `(σf)(x) = f(σ⁻¹x)` | nonsplit `I₄`, `σ = −1` | `φ(σa)(x) = ⟨σa,x⟩ = ⟨a,σ⁻¹x⟩`; at `σ = −1`: `−ax/4` both sides | Lorenzini p. 2032 gives the same action | Agree |
| §4.15, `#Φ_A(k̄) = #Φ_{A^∨}(k̄)` | `ℤ/3`, `ℤ/4` | `#Hom(G, ℚ/ℤ) = #G`: `3 = 3`, `4 = 4` | Lorenzini p. 2032 states it as a consequence | Agree |
| §4.15 Check 1: `y² = x³ + p²` | `p = 5`, `p = 7` | `Δ = −432p⁴`: `v₅ = 4`, `v₇ = 4`; `c₄ = 0`; type IV; `ℤ/3` | Tate's table for `p ≥ 5`: `v(Δ) = 4` gives type IV | True |
| §4.15 Check 1: "nothing in 4.6 rules out" zero | zero pairing on additive curves | satisfies 4.6's bilinear, galois, dual, zero_left/right, functorial, good; isogenies preserve additivity (2.5) | — | True |
| §4.15 Check 2: nonsplit `I₄` | Frobenius `a ↦ −a` on `ℤ/4` | `Φ(k) = {0,2}`; `⟨2,2⟩ = 4/4 ≡ 0`; restriction zero on `ℤ/2` | 2.2 Check: order 2 for even `n` | True |
| §4.6 (sampled; affected) | Werner's sign route | README: Prop. 5.1, pp. 213–214; `−τ` from §4, pp. 212–213 | Werner p. 213: Prop. 5.1 gives perfectness; (*) uses `−τ` | Agree |
| Layer 4 intro and 4.6 scope sentences | §4.15, general `A`, finite `k` | "semistable … henselian `R`"; "not asserted" | §4.15 asserts general `A` | C01 |
| Lorenzini locator (line 2521) | paragraph before Prop. 4.3 | p. 2032; "credited to McCallum" | lorenzini-torsion-tamagawa lines 1537–1554, printed p. 2032; cites [48], 4.8 | Agree |
| Reference entry (lines 4905–4907) | volume and pages | AIF 61 (2011), 1995–2037 | front page: Tome 61, no 5, p. 1995–2037 | Agree |
| Consumer line (lines 4146–4148) | LogicAndDefinability §2.10 | 2.5, 4.6, 4.15 | §2.10 *Needs:* cites §§2.5, 4.6, 4.15 (line 499) | Agree |
| §2.2 (cited by 4.15) | five Stacks tags | 33.7.4/0385, 33.7.6/0363, 33.7.18/038D, 33.7.19/038E, 33.25.6/056U | stacks-varieties lines 372, 387, 596, 621, 2097: matching statements | Agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (lines 4146–4148) | LogicAndDefinabilityInNumberTheory §2.10 | yes, at this head (line 470) | yes: §2.10(c) uses 4.15's perfect equivariant pairing; (a) uses 2.5; its *Needs:* lists 2.5, 4.6, 4.15 | consumer, earlier supplier is this roadmap (order 74 < 354) |
| §4.15 *Needs:* | 2.2, 4.6 (this roadmap) | yes | yes | no cross-roadmap citation |

Downstream use: LogicAndDefinabilityInNumberTheory §2.10(c), `#Φ_A(k) = #Φ_{A^∨}(k)` over a local field. It has 5 clauses: local field with finite `k` → §4.15's complete `R`, finite `k`; component groups → 2.2; Grothendieck's equivariant pairing → 4.6; perfectness on geometric groups → §4.15; cyclic-Galois counting → the consumer's §2.10 (Lorenzini Prop. 4.3).

- Source locators checked against the text: 4. These are Lorenzini p. 2032 and the bibliographic data on p. 1995; Werner Prop. 5.1, p. 213, and the sign remark of §4, p. 213; Werner §1, p. 205, for McCallum's case; and five Stacks tags of 2.2.
- Library declarations opened at the pin: 5, in `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean` (for C02). Mathlib and Tau Ceti have no Néron-model or Grothendieck-pairing carrier.
- Cross-roadmap citations resolved: LogicAndDefinabilityInNumberTheory §2.10 and its contracts (lines 1876, 1913–1915); its anchor `#415-perfectness-of-grothendiecks-pairing-over-a-finite-residue-field` matches the new heading. The earlier bare "§4.15" citations (lines 1660, 4340, 4661) each follow SchemeAndStackFoundations' name or heading, so the new id needs no skip.
- Duplication: no README on main or at the open heads states perfectness of Grothendieck's pairing, cites McCallum's Néron duality, or owns flat duality over `R`.
- The record: 6 layers at the merge base and at the head; 0 headings removed, 1 added (§4.15, after §4.14 and before Examples); no Lean declaration added, removed or restated.
- Automatic checks: all passed; the only note is the form note on `import Mathlib`, not raised.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged) exits 0 with `sorry` warnings at lines 68, 83, 112, 124 only.
- Merge: main changed 5.3 in this folder since the merge base; the branch merges with main without conflict. The previous review's only finding (R01, on 5.3) is repaired on main.

Dependency check output:

```text
depcheck: 33 roadmaps, 162 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels. They share nothing with §4.15: RelativeJacobiansAndIntegralCurveModels treats component groups of Jacobians but states no pairing, and the other two mention neither. Ownership against the open pull requests was checked by searching their heads. No open pull request changes or drops an id this roadmap cites, and none adds a second §4.15 here.

Source independence: changed passages only. 4 passages (the §4.15 statement, its two Checks, the reference entry) were compared with 2 sources (Lorenzini 2011, Werner 1997); they share nothing beyond the forced formula `(σf)(x) = f(σ⁻¹x)`. The largest share of locators was not recounted, and the contents were not compared because no layer was added, removed or reordered.

Research link: §4.15 is the finite-residue case of Grothendieck's pairing conjecture (SGA 7 IX, 1972), proved by McCallum (1986) as Lorenzini (2011, p. 2032) and Werner (1997, p. 205) report. It yields `c(A) = c(A^∨)` (Lorenzini, Prop. 4.3), which LogicAndDefinabilityInNumberTheory §2.10 uses in Groechenig–Wyss–Ziegler's p-adic integration argument (2018). This rests on the sources read.

## Not verifiable

- SGA 7 I, Exposé IX, §§1.2–1.3 (the definition of the pairing that §4.15 inherits from §4.6): recorded as uncertified; not read.
- McCallum, *Duality theorems for Néron models*, 4.8: not cited by locator in the README; not read (see the questions).

## Source issues

- **Misprint** in lorenzini-torsion-tamagawa at Remark 3.20 (3), p. 2031: the source says Tamagawa numbers "can only divisible" by 2 and 3; it should be "can only be divisible"; affects nothing.
- **Misprint** in lorenzini-torsion-tamagawa at Remark 3.20 (3), p. 2031: the source says "choose and elliptic curve"; it should be "choose an elliptic curve"; affects nothing.

## For the human reviewers

- none
