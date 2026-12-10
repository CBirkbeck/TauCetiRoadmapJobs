# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4811 at 858b07d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `5255483`. It checks the supplier addition §4.15 (perfectness of Grothendieck's pairing on geometric component groups over a finite residue field), its two Checks, the added downstream-consumer line and the added reference, against Lorenzini (2011, p. 2032), Werner (1997), the consumer LogicAndDefinabilityInNumberTheory §2.10 and the untouched text the addition affects. No finding: the statement, its Galois-module and cardinality consequences and both Checks are correct, the locator says what is claimed, the section is placed and numbered by the rule, and no other roadmap, Mathlib or Tau Ceti states the result. Accepted with two small corrections and no format notes, none blocking; nothing is left for a human to decide. The previous review had no finding; its remark on the title's count of closed gaps is repaired (title and description both say 77).

## C01 — Two untouched sentences of Layer 4 still describe its pairing statements as semistable only

A reader of Layer 4 will conclude that the roadmap claims no perfectness outside the semistable case, although §4.15 now claims it over every finite residue field. The Layer 4 introduction (lines 1684–1685) says "The pairing statements are for any semistable abelian variety over a henselian `R`", and §4.6 (line 2153) says "Perfectness beyond the semistable case is not asserted." §4.15 (lines 2512–2516) is a pairing statement for every abelian variety over a complete `R` with finite residue field, "with no semistability hypothesis".

Both are old lines, which a supplier addition leaves as they are. A later revision of this roadmap could end each sentence with, for example, "…; over a finite residue field §4.15 states it for every abelian variety".

## C02 — Untouched text: `README.md`, §4.6, lines 2153–2168: the lattice-level discriminant pairing is in the pinned Tau Ceti, but the item does not name it

§4.6 calls the lattice construction a README target and gives it proposed names, among them `LatticePairing.exists_discriminantPairing` and `LatticePairing.discriminantPairing_perfect`, which the pin does not declare. The pinned Tau Ceti file `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean` declares `TauCeti.LatticePairing.discriminantPairing`, `discriminantPairing_mk`, `bijective_discriminantPairing`, `bijective_discriminantPairing_flip` and `discriminantPairing_rankOne`. As the record of this roadmap, the item would keep its statement and gain an `*In Tau Ceti:*` line naming these declarations; the comparison with the biextension obstruction stays a target. This is for a separate pull request.

## Questions for the author

- §4.15 gives no route for general `A` ("taken from the literature and is not derived in this section"), and the paragraph it cites (Lorenzini, p. 2032) proves nothing: it refers to result 4.8 of McCallum, *Duality theorems for Néron models*, Duke Math. J. 53 (1986). Which section or supplier should provide the duality McCallum's argument rests on? I did not read McCallum's paper (it is not among the roadmap's readable sources), so I cannot say what it uses.
- Is completeness of `R` wanted? Lorenzini (p. 2032) and Werner (§1, p. 205) report McCallum's case for any discrete valuation ring with finite residue field, and §4.6 (line 2177) records that completion preserves the comparison in the semistable case. The consumer, over a local field, needs only the complete case, so nothing depends on the answer.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or consumer | Result |
|---|---|---|---|---|
| §4.15, perfectness (lines 2512–2516) | split `I₅`; good reduction; type IV at `p = 5` | `I₅`: `a ↦ (b ↦ ab/5)`, kernel `0`, so bijective on `ℤ/5`; good: `0 × 0 → ℚ/ℤ` perfect; IV: `c·ab/3`, `c ∈ {1, 2}` | 4.6: `rs/n`; Werner Prop. 5.1 (semistable); Lorenzini p. 2032: perfect for finite `k`, citing McCallum 4.8 | Agree |
| §4.15, Galois clause `(σf)(x) = f(σ⁻¹x)` | non-split `I₄`, `σ = −1`, `a = 1`, `x = 1` | `φ(σa)(x) = ⟨−1, 1⟩ = −1/4`; `(σφ(a))(x) = ⟨1, σ⁻¹·1⟩ = −1/4` | Lorenzini p. 2032 gives the same action | Agree |
| §4.15, `#Φ_A(k̄) = #Φ_{A^∨}(k̄)` | `ℤ/3`, `ℤ/4`, `(ℤ/2)²` | `#Hom(G, ℚ/ℤ) = #G`: 3, 4, 4 | Lorenzini p. 2032 states it as a consequence | Agree |
| §4.15 Check 1: `y² = x³ + p²` | `p = 5`, `p = 7` | `Δ = −432p⁴ = −2⁴3³p⁴`: `v₅ = 4`, `v₇ = 4`; `c₄ = 0`; minimal (`4 < 12`); type IV; `Φ(k̄) = ℤ/3` | Tate's algorithm, residue characteristic `≥ 5`: `v(Δ) = 4`, `v(c₄) > 0` gives IV | True |
| §4.15 Check 1: perfect pairings on `ℤ/3 × ℤ/3` | `c = 0, 1, 2` in `c·ab/3` | `c = 0`: adjoint zero, fails; `c = 1, 2 ≡ −1`: bijective | — | True: `±ab/3` |
| §4.15 Check 1: zero pairing not excluded by 4.6 | zero pairing on an additive curve | bilinear, equivariant, transposes to zero, zero on zero classes, functorial; `perfect_semistable` and `discriminant` need semistable `A` | 4.6 lines 2146–2153 | True |
| §4.15 Check 2: non-split `I₄` | Frobenius `a ↦ −a` on `ℤ/4` | fixed points `{0, 2}`; `⟨2,2⟩ = 4/4 ≡ 0`, `⟨0,·⟩ = 0`: restriction zero on a group of order 2; equivariance `(−a)(−b)/4 = ab/4` | 4.6 rank-one value `rs/n` | True |
| §4.6 (sampled; cited by 4.15) | Werner's locators | §§3–5, pp. 209–214; Prop. 5.1, pp. 213–214; `−τ` at §4, pp. 212–213 | werner line 184 (§3, p. 209), lines 307–325 (p. 213: `−τ`, Prop. 5.1, perfectness), line 339 (proof runs to p. 214) | Agree |
| Layer 4 intro and 4.6 scope sentences | §4.15, general `A`, finite `k` | "semistable … henselian `R`"; "not asserted" | §4.15 asserts general `A` | C01 |
| Lorenzini locator (lines 2521–2522) | paragraph before Prop. 4.3 | p. 2032; "credited to McCallum" | lorenzini lines 1537–1554; next page head reads 2033 (line 1562); cites [48], 4.8 | Agree |
| Reference entry (lines 4905–4907) | volume, pages | AIF 61 (2011), 1995–2037 | lorenzini line 11: Tome 61, no 5 (2011), p. 1995–2037 | Agree |
| Consumer line (lines 4146–4148) | LogicAndDefinabilityInNumberTheory §2.10 | uses 2.5, 4.6, 4.15 | §2.10 *Needs:* (its line 499) cites §2.5, §4.6, §4.15; its contract (line 1915) uses 4.15 for local fields | Agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (lines 4146–4148) | LogicAndDefinabilityInNumberTheory §2.10 | yes, at this head (line 470) | yes: §2.10(c) uses the perfect equivariant pairing of 4.15, (a) uses 2.5 | a consumer, later in the merge order (354 after 74) |
| §4.15 *Needs:* | 2.2, 4.6 (this roadmap) | yes (lines 663, 2140) | yes: component groups; the pairing with `galois`, `perfect_semistable` | no cross-roadmap citation |

Downstream use: LogicAndDefinabilityInNumberTheory §2.10(c), `#Φ_A(k) = #Φ_{A^∨}(k)` over a local field, 5 clauses: local field with finite `k` → §4.15's complete `R` with finite `k`; component groups → 2.2; the equivariant pairing → 4.6; perfectness on geometric groups → §4.15; the cyclic-Galois count → the consumer's own §2.10 (Lorenzini, Prop. 4.3).

- Source locators checked against the text: 5 (Lorenzini p. 2032 and its bibliographic data; Werner §3 p. 209, §4 p. 213, Prop. 5.1 pp. 213–214). Of the seeded sample only 4.6 falls in changed or affected text; the other fourteen targets lie in untouched, unaffected text.
- Library declarations opened at the pin: 5, in `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean` (namespace `TauCeti.LatticePairing`), for C02. Neither library has a Néron-model, component-group or Grothendieck-pairing carrier, so §4.15 has no signature to add.
- Cross-roadmap citations resolved: LogicAndDefinabilityInNumberTheory §2.10, its *Needs:* line and its contract; its link anchor matches the new heading. The Lorenzini locator of §4.15 is the one the consumer's README gave on main (its contract, line 1890 at the merge base). The older bare "§4.15" citations (lines 1660, 2556, 4340, 4661) each follow SchemeAndStackFoundations' name, so 4.15 is the right id.
- Duplication: no README on main or at the 32 open heads read states perfectness of Grothendieck's pairing or cites McCallum's duality (the one other "McCallum" on main is McCallum–Poonen in EffectiveDiophantineMethods).
- The record: 6 layers at the merge base and at the head; 0 headings removed, 1 added (§4.15, after §4.14's last paragraph and before Examples); 0 old lines changed; no Lean declaration added, removed or restated.
- Automatic checks: all passed; the one note (the bare `import Mathlib`) is not raised.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged) exits 0 with `sorry` warnings at lines 68, 83, 112, 124 only.
- Merge: main changed 25 lines of this folder since the merge base; the head merges with main without conflict.

Dependency check output:

```text
depcheck: 30 roadmaps, 152 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels; nothing shared with §4.15 (none states a pairing on component groups). The open pull requests that also change files of this pull request conflict in other folders only, not in this one; no open pull request drops an id this roadmap cites or adds a second §4.15 here.

Source independence: changed passages only; 4 passages (the §4.15 statement, its two Checks, the reference entry) compared with 2 sources (Lorenzini 2011, Werner 1997), none shared beyond the forced formula `(σf)(x) = f(σ⁻¹x)`; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: §4.15 is the finite-residue-field case of Grothendieck's conjecture on the component pairing (SGA 7 IX, 1972), attributed to McCallum (1986) by Lorenzini (2011, p. 2032) and Werner (1997, p. 205); it gives `c(A) = c(A^∨)` (Lorenzini, Prop. 4.3), used by LogicAndDefinabilityInNumberTheory §2.10 after Groechenig–Wyss–Ziegler. Rests on the sources read.

## Not verifiable

- SGA 7 I, Exposé IX, §§1.2–1.3 (the definition of the pairing that §4.15 inherits from §4.6): recorded as uncertified; not read.
- McCallum, *Duality theorems for Néron models*, 4.8: named in the README without a locator and not among its readable sources; not read (see the questions).

## Source issues

- none

## For the human reviewers

- none
