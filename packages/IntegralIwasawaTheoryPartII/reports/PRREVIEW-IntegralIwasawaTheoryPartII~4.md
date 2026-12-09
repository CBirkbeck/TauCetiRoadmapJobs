# Review of IntegralIwasawaTheoryPartII (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `a0d9a08`. The one sentence appended to the contract `gap:hida-family-representations-all-degrees` was checked against OrdinaryAutomorphicFormsAndModularityLifting §6.15 at this head, PadicFamilies §§5.10–5.13 on `main` and Dasgupta–Kakde–Ventullo Theorem 4.1: it describes §6.15 correctly, and the division of cases (odd `p` with `χ` of conductor prime to `p` in §6.15; `p = 2` and `χ` ramified above `p` in the contract) is exact, with the same Frobenius and reciprocity normalizations on both sides. There is no finding, one small correction (three places still name §2.12(b) for the family representation; it was raised in the previous review and the folder has not changed since) and no format note; nothing is left for a human to decide.

## C01 — The *Needs:* line of 4.1 still sends the reader to §2.12(b) for the eigenfamily representations, which the contract now places in §6.15

A reader who follows the *Needs:* line of 4.1 (line 598) to OrdinaryAutomorphicFormsAndModularityLifting §2.12(b) finds no `ρ_H : G_F → GL₂(L_H)` there: §2.12 is about the Eisenstein congruence inputs and the Hilbert specialization. The sentence this change appends to the contract (line 924) names §6.15 as the section that states the representation for odd `p` and tame `χ`, and the supplier's own consumer paragraph says "§6.15 states, for odd `p` and a tame character `χ`, the eigenfamily representations that IntegralIwasawaTheoryPartII §4.1 needs". The Dependencies of Layer 4 (line 678) and the Scope and ownership bullet "The Galois representation of a Hilbert Hida family … §2.12(b), through the gap" (line 835) carry the same pointer.

In each of the three places the citation could read "OrdinaryAutomorphicFormsAndModularityLifting §6.15 (odd `p`, `χ` of conductor prime to `p`), and gap:hida-family-representations-all-degrees for `p = 2` and `χ` ramified above `p`". Keeping §2.12(b) beside it is also an option, if the contract's place in the supplier's plan is to stay visible.

## Verified sound

Previous findings: the previous review raised no finding. Its one small correction (C01, the §2.12(b) pointers) is not repaired: the folder is byte-identical to the head that review read (the three files changed since then are other roadmaps' READMEs), so C01 is raised again above, as a small correction.

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| Added sentence: cases §6.15 covers, and the rest | `ℚ`, `p = 5`, `χ_{−4}`; `ℚ`, `p = 2`, `χ_{−7}`; `χ = ω⁻¹`, tame level 1 | tame odd → §6.15 (PadicFamilies §5.10: `p` odd, conductor prime to `p`); `p = 2` → contract; `𝔣_p ≠ 1` → contract | every `(p, χ)` lands in exactly one | none |
| Added sentence: the five properties listed for §6.15 | §6.15 read item by item | continuity, irreducibility, unramified outside `𝔫p`, `X² − c(𝔩,H)X + χε(𝔩)`, shape `[[χεη⁻¹,∗],[0,η]]` / all five present in §6.15 | agrees | none |
| Normalization at `𝔮 \| p`: contract versus §6.15 | `rec(x) = Art(x⁻¹)`, `Art(ϖ)` arithmetic Frobenius; `ℚ_5`, unit `2` | `rec(ϖ⁻¹) = Art(ϖ) = Frob_𝔮`, so `η(rec(ϖ⁻¹)) = c(𝔮,H)` / §6.15: `η(Frob_𝔮) = c(𝔮,H)`; `rec(2): ζ₅ ↦ ζ₅²`, `2 = N(2)` | agrees | none |
| Determinant `χε(𝔩)` at weight `k` | `p = 5`, `χ_{−4}`, `𝔩 = 3`, `k = 2` | `ν₂(χε(3)) = χ(3)⟨3⟩ = −3/ω(3)` / `ψ(3)·3` with `ψ = χω⁻¹`: `−3/ω(3)` | agrees | none |
| 4.1 residual characteristic polynomial (cites the contract) | `χ(𝔩) = −1`; `ε ≡ 1` mod `(T)` | `X² − (1 + χ(𝔩))X + χ(𝔩) = X² − 1` / DKV16 (51)–(52): `(X − 1)(X + 1)` | agrees | none |
| 4.1 *Needs:* pointer | §2.12 and §6.15 at this head | §2.12: Eisenstein inputs, no `L_H`, no `ρ_H` / §6.15: `ρ_H : G_F → GL₂(L_H)` | pointer out of date | C01 |
| Contract locator, DKV16 Theorem 4.1 | cached published text | Theorem 4.1 begins on printed p. 857 (DKV16 line 981), items (3) and (53) on p. 858 (lines 991–1000); Λ-adic topology of `(π_E, T)` at line 985 | exact | none |
| Headline §0.7 (`Suggested.lean`, unchanged) | `S = G`; `S = 1` | `S = 1`: hypothesis vacuous in content (`H_q(1, A) = 0`, `q > 0`), map is identity; `S = G`: `H_n(G,A) = 0` for `n > 0`, `A_G` at `n = 0`, both sides | isomorphism in both | none |

- Downstream use: 4.1's `ρ : G_F → GL₂(K)`, 6 clauses: `A` reduced → PadicFamilies §5.12 (gaps dyadic and p-ramified localization otherwise); `Â` reduced → SchemeAndStackFoundations §0.21; `K` a product of fields over the `L_H` → PadicFamilies §5.13 (same gaps); each `ρ_H` with (52)–(53) → OrdinaryAutomorphicFormsAndModularityLifting §6.15 for odd `p` and tame `χ`, gap:hida-family-representations-all-degrees otherwise; extension to all `σ` → IntegralHeckeAndGaloisDeterminants §4.1; Frobenius density → Chebotarev Layer 10.
- Source locators checked against the text: 3 (DKV16 §4 opening, p. 856–857, lines 940–975; Theorem 4.1, pp. 857–858; (51)–(53)), all exact. Of the seeded sample only 4.1 lies in text the change affects; the other targets are untouched and unaffected and were not re-read.
- Library declarations opened at the pin: Mathlib `groupHomology.coinfNatTrans` (`Mathlib/RepresentationTheory/Homological/GroupHomology/Functoriality.lean`), the carrier of the one Lean statement.
- Cross-roadmap citations resolved: OrdinaryAutomorphicFormsAndModularityLifting §6.15, §2.12 and its consumer paragraph at this head; PadicFamilies §§5.10, 5.12, 5.13 on `main` (odd `p`, conductor prime to `p`, conductor equal to tame level). The one name the citation tool could not place, `Determinant.eq_of_charpoly_frobenius`, is declared in IntegralHeckeAndGaloisDeterminants' `Suggested.lean` and lies in untouched text.
- Duplication and record: 0 layers or items removed, retitled or added; 0 headings and 0 Lean declarations changed; no open pull request changes this roadmap or drops an id it cites.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. OrdinaryAutomorphicFormsAndModularityLifting (position 185) precedes this roadmap (340) and is on `main`; §6.15 is added to it by this same pull request.
- Automatic checks: every check passed. Elaboration of `Suggested.lean` gives only `declaration uses sorry` at 66:8; the elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis. No `set_option`, no sorry'd data.
- Pull request text: the bullet for this roadmap under "Gaps that stay declared" ("§6.15 is for odd `p` and characters of conductor prime to `p`"), "10 contracts stay declared", and "README files only (31); no Lean file changes" match this head (31 files changed, all README files, all in the roadmap folders the pull request names). The pull request's branch has moved past the head reviewed here; this report is of `7183661`.

Overlap check: read IntegralIwasawaTheory, PadicFamilies and NoncommutativeAndEquivariantIwasawa (the closest on `main`; the open ones on the closest list are revisions of IntegralIwasawaTheory, and none changes this roadmap). Shared objects and owners: the Hilbert Hida families, localized Hecke algebra and eigenfamilies belong to PadicFamilies §§5.10–5.13 over NoncommutativeAndEquivariantIwasawa §F.5; the Deligne–Ribet function belongs to IntegralIwasawaTheory §§6.0–6.3; the eigenfamily representation `ρ_H` belongs to OrdinaryAutomorphicFormsAndModularityLifting §6.15 (odd `p`, tame `χ`), with the declared gap for the rest. This roadmap cites each and owns none.

Source independence: changed passages only; 2 passages (the appended sentence and the contract statement on the changed line) compared with 1 source (DKV16 Theorem 4.1, lines 981–1000), none shared beyond the forced terms of the statement (the appended sentence is the roadmap's own description of a supplier section and has no counterpart in the source); largest share DKV16, 54 of 85 parenthesised locators by a count of the citations that open with an author name; contents not compared again, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans Dasgupta–Kakde–Ventullo's 2018 proof of the Gross–Stark conjecture, for every prime `p`; the changed contract is the Hida–Wiles representation of a Hilbert eigenfamily (their Theorem 4.1), from which their cohomology class is built. Rests on the README's Summary and DKV16 §4.

## Not verifiable

- Sc93, W86, Br82, AL13 locators: uncertified and cited by locator; none is in changed or affected text.
- The Hida and Wiles originals behind DKV16 Theorem 4.1 (for the claim at `p = 2` and `χ` ramified above `p`): not read; the contract is a declared gap and asserts no proof.

## Source issues

- none

## For the human reviewers

- none
