# Review of IntegralIwasawaTheoryPartII (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `a0d9a08`. The one sentence appended to the contract `gap:hida-family-representations-all-degrees` describes OrdinaryAutomorphicFormsAndModularityLifting §6.15 at this head correctly. It also divides the cases correctly: §6.15 covers odd `p` with `χ` of conductor prime to `p`, and the contract keeps `p = 2` and `χ` ramified above `p`. The Frobenius and reciprocity normalizations of §6.15 agree with the contract and with 4.1 and 4.6. There is no finding, one small correction (the `*Needs:*` line of 4.1 and two other places still name §2.12(b) for the family representation) and no format note, and nothing is left for a human to decide.

## C01 — The *Needs:* line of 4.1 still sends the reader to §2.12(b) for the eigenfamily representations, which the contract now places in §6.15

A reader who follows the *Needs:* line of 4.1 (line 598) to OrdinaryAutomorphicFormsAndModularityLifting §2.12(b) finds the Hida family and its specializations for the Newton–Thorne weight change. There is no `ρ_H : G_F → GL₂(L_H)` there. The sentence this change adds to the contract (line 924) names §6.15 as the section that states it for odd `p` and tame `χ`, and the supplier's own downstream paragraph says the same. The Dependencies of Layer 4 (line 678) carry the same pointer, and so does the Scope and ownership bullet "The Galois representation of a Hilbert Hida family … §2.12(b), through the gap" (line 835).

In each of the three places, the citation could read "OrdinaryAutomorphicFormsAndModularityLifting §6.15 (odd `p`, `χ` of conductor prime to `p`), and gap:hida-family-representations-all-degrees for `p = 2` and `χ` ramified above `p`". Keeping §2.12(b) beside it is also an option, if the contract's place in the plan is to stay visible.

## Verified sound

Previous findings: the previous review raised none, so there was nothing to re-check. The head adds one sentence to the end of the contract; the rest of line 924 is unchanged.

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| Added sentence: the cases §6.15 covers and the rest | `ℚ`, `p = 5`, `χ_{−4}`; `ℚ`, `p = 2`, `χ_{−7}`; real quadratic `F`, `p = 𝔮₁𝔮₂`, `χ` ramified at `𝔮₁`, `χ(𝔮₂) = 1` | tame, `r = 1` → §6.15; `p = 2`, `r = 1` → contract; `𝔣_p ≠ 1`, `r = 1` → contract / §5.13 needs §5.12 | partition covers every `(p, χ)`; agrees | none |
| §6.15 versus contract at `𝔮 \| p` | `rec(x) = Art(x⁻¹)` with `Art(ϖ)` arithmetic Frobenius; `ℚ_5`, `x = 2` | `rec(ϖ⁻¹) = Frob_𝔮`, so `η(rec(ϖ⁻¹)) = η(Frob_𝔮) = c(𝔮,H)` both sides; `rec(2): ζ₅ ↦ ζ₅²`, `Art(2): ζ₅ ↦ ζ₅³` | agrees | none |
| Determinant `χε(𝔩)` at weight 2 | `ℚ`, `p = 5`, `χ_{−4}`, `𝔩 = 3`, `k = 2` | `ν₂(χε(3)) = χ(3)⟨3⟩ = −3/ω(3)` / `ψ(3)·3` with `ψ = χω⁻¹`: `−3/ω(3)` | agrees | none |
| 4.1 residual characteristic polynomial | `χ(3) = −1` | `X² − (1 + χ(3))X + χ(3) = X² − 1` / DKV16 (55): `(X − 1)(X + 1)` | agrees | none |
| 4.6 off-diagonal entries against §6.15's shape | sub-line `(A, C)` with character `χεη⁻¹` | `b = (A/C)(χεη⁻¹ − a)`, `c = (C/A)(χεη⁻¹ − d)` / with `η` on the sub-line both would carry `η` | agrees with §6.15 (sub `χεη⁻¹`) | none |
| 4.1 *Needs:* pointer | §2.12(b) and §6.15 at this head | §2.12(b): no `L_H`, no `ρ_H`; §6.15: `ρ_H : G_F → GL₂(L_H)` with (52)–(53) | pointer out of date | C01 |
| Headline §0.7 (Suggested.lean) | `S = G`; `S = 1` | `H_n(G,A) = 0 = H_n(1, A_G)` for `n > 0`, `A_G` at `n = 0`; identity map | isomorphism in both | none |
| Headline §5.6 (worked case) | `ℚ(i)`, `p = 5` | `r = 1`, `D_χ = 1/2`, `R_p = −log₅((2+i)/(2−i))` / Summary formula | agrees | none |
| Locators of the changed line and of 4.1 | DKV16 Theorem 4.1; §4; (63); (64) | pp. 857–858 (lines 949, 981–1000); p. 856 (line 940); p. 860 (line 1127); p. 861 (lines 1130–1138) | exact | none |

- Downstream use: 4.1's `ρ : G_F → GL₂(K)`, 6 clauses: `A` reduced → PadicFamilies §5.12 (gaps dyadic/p-ramified otherwise); `Â` reduced → SchemeAndStackFoundations §0.21; `K = ∏ L_H` → PadicFamilies §5.13 (same gaps); each `ρ_H` with (52)–(53) → OrdinaryAutomorphicFormsAndModularityLifting §6.15 for odd `p`, tame `χ`, gap:hida-family-representations-all-degrees otherwise; extension to all `σ` → IntegralHeckeAndGaloisDeterminants §4.1; Frobenius density → Chebotarev Layer 10.
- Source locators checked: 7 (DKV16 Theorem 4.1, pp. 857–858; §4, p. 856; (63), §4.2, p. 860; (64), p. 861; §4.4 and (79), p. 863; Lemma 4.6, p. 864; §5.2, p. 867), all exact. Of the seeded sample, only 4.1 lies in affected text; 4.6 was checked as well. The others are untouched and unaffected.
- Library at the pins: Mathlib `groupHomology.coinfNatTrans` (`Mathlib/RepresentationTheory/Homological/GroupHomology/Functoriality.lean`) exists. Neither a Deligne–Ribet function nor an Iwasawa logarithm exists in the pinned Tau Ceti or Mathlib, so the docstring's list of headlines that cannot be stated still holds.
- Cross-roadmap citations resolved: OrdinaryAutomorphicFormsAndModularityLifting §6.15, §2.12(b) and its downstream paragraph at this head; PadicFamilies §§5.10–5.13 on `main`. In the merge order, OrdinaryAutomorphicFormsAndModularityLifting is at position 185, before this roadmap at 340. The citation tool's one lead, `Determinant.eq_of_charpoly_frobenius`, is a declaration of IntegralHeckeAndGaloisDeterminants' `Suggested.lean`, in untouched text.
- Duplication: 0 layers removed, retitled or added; 0 headings and 0 Lean declarations changed; no open pull request drops an id this roadmap cites.
- Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed. Elaboration of `Suggested.lean`, which is unchanged since `a0d9a08`, gives only `declaration uses sorry` at 66:8. The elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis.
- Pull request text: the title is consistent with this head. In the description, the bullet for this roadmap under "Gaps that stay declared", "10 contracts stay declared and gain one sentence", "README files only (31)" and "Every cited roadmap is on `main`" match this head, which changes 31 README files and no Lean file. No change to this folder goes unstated.

Overlap check: read PadicFamilies, IntegralIwasawaTheory and NoncommutativeAndEquivariantIwasawa on `main`, and PadicFamilies and IntegralIwasawaTheory at the heads of the five open pull requests on the closest lists. Those revisions keep §§5.10–5.13 and §§0.1, 4.2, 6.0, 6.3 and 9.3 unchanged, change only *Needs:* lines and add PadicFamilies §1.7a (congruence modules, not stated here). Shared objects and their owners: the Hilbert coefficient families belong to NoncommutativeAndEquivariantIwasawa §F.5, and the localized Hilbert Hida algebra and its eigenfamilies to PadicFamilies §§5.10–5.13, both consumed here through the declared gaps. The cyclotomic character, Baker–Brumer, the Deligne–Ribet function and the Hasse lift belong to IntegralIwasawaTheory §§0.1, 4.2, 6.0–6.3 and 9.3, which this roadmap cites. The single-form Hilbert representations belong to IntegralIwasawaTheory §9.5. The eigenfamily representation `ρ_H` belongs to OrdinaryAutomorphicFormsAndModularityLifting §6.15 (odd `p`, tame `χ`), with the gap for the rest; PadicFamilies §4.1 is over `ℚ` only. This roadmap owns none of these.

Source independence: changed passages only; 2 passages (the appended sentence and the contract statement on the changed line) compared with 1 source (DKV16 Theorem 4.1). None is shared beyond the forced terms of a theorem statement: the longest common run is about six words, mostly the formula for the maximal ideal. The largest share of locators is DKV16, about 60 of about 120. Contents were not compared again, since the diff adds, removes or reorders no layer.

Research link: the roadmap builds Dasgupta–Kakde–Ventullo's 2018 proof of the Gross–Stark conjecture for every prime `p`. The changed contract is the input of their Theorem 4.1, the Hida–Wiles Galois representations of Hilbert eigenfamilies on which their cohomology class rests. This line rests on the README's motivation and on DKV16 §4.

## Not verifiable

- Sc93 Theorem 4; AL13 Proposition 3.11 and Theorem 3.6; W86 Proposition 1.5; Br82 Chapters III §6, V §3, VII §6: uncertified and cited by locator; none is in changed or affected text.
- DKV16 preprint (arXiv v1), Theorem 3.2, p. 16: the cached text is the published article; not in changed or affected text.

## Source issues

- **Misprint** in DKV16 at (63), §4.2, p. 860: the displayed characteristic polynomial is written for `ρ_H(Frob_𝔩)`, with coefficient the Hecke image `T_𝔩`, while the sentence introducing it is about the product representation `ρ`; it should be `ρ(Frob_𝔩)`; affects nothing.

## For the human reviewers

- none
