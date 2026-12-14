# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 6355df4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `0c812c7`, together with the pull request's title and description. The one changed paragraph, the supplier contract for AutomorphicGaloisRepresentationsPartII, now cites §AG2.0.4 in all three places where it wrote "AG2.0"; that section exists on `main` and states the character, the geometric normalization and the explicit formula the paragraph uses (recomputed: its inverse gives the §8.3 value 7⁻⁴ = 1/2401). The title and description agree with this folder's change at this head. There is no finding; one small correction (an inherited supplier gap in untouched text) and two format notes are carried, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §5.9 still rests on the declared gap `gap:hecke-motive-periods`

Inherited from `main`: the hypothesis sentence of §5.9 (line 854), its *Needs:* (line 866), the Layer 5 Dependencies (line 874) and the PeriodsAndSpecialValues contract (line 1389, "What PeriodsAndSpecialValues must provide"). The rank-one Hecke motives, with their realizations, norm pullback, restriction of scalars and finite-order and Tate-twist comparisons, therefore have no owner, and the conditional period comparison of §5.9 has no stated supplier.

It does not block. The repair is to state these in PeriodsAndSpecialValues as a new section PS.0.6 at the end of Layer PS.0 (after PS.0.5 "The Tate and elliptic normalizations") and cite it, or to state them here if they are special to this roadmap.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 (line 884) cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6, pp. 57–58" would be exact.

## Previous findings

The previous review (this pull request at `0c812c7`) had no finding. Its remarks against this head:

- C01 (contract cites AG2.0 for §AG2.0.4) — repaired: line 1331 reads "Consume §AG2.0.4, …", "§AG2.0.4 normalizes local Artin maps geometrically", "the explicit formula of §AG2.0.4 at p". No bare "AG2.0" remains in the README.
- C02 (`gap:hecke-motive-periods`) — not repaired: lines 854, 866, 874 and 1389 are unchanged. Carried as C01.
- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Contract (line 1331): the character of §§8.3–8.5 is r_(p,ι)(χ)⁻¹ of §AG2.0.4, with χ(q_f(u))=χ_fin(u)u^(β−α) | L=ℚ(i), p=5, f=(3), χ((λ))=λ⁻⁴, u=7 at p | χ_∞(z)=z⁴, a_id=−4, a_c=0; §AG2.0.4 formula: r(Art^geom(7_p))·7^(−4)=χ(7_p)=1, so r=2401; inverse 1/2401; u^(β−α)=7^(0−4)=1/2401 | Both sides 1/2401, equal to the §8.3 Check; none |
| "takes χ(v) at arithmetic Frobenius, so the inverse" (same paragraph) | F=ℚ, χ=‖·‖, l=5, v=2 | §AG2.0.4: r=ε₅ (stated there), ε₅(Frob₂^arith)=2; ideal value ‖2‖₂=1/2=ε₅⁻¹(Frob₂^arith) | Inversion is right (without it: 2 against 1/2); none |

The rows for the statements this change does not touch stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, From AutomorphicGaloisRepresentationsPartII | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` (the folder is not changed by this pull request) | yes | any number field, any l, unique r_{l,ι}(χ), explicit formula, Art sending uniformisers to geometric Frobenius; used inverted at l=p |

- Change since `0c812c7`: one README line (the contract paragraph), three replacements of "AG2.0" by "§AG2.0.4"; no heading, layer, item or Lean declaration changed. Against the base: 8 lines, four citation phrases, no layer removed, retitled or added.
- The four citations of the section (lines 1202, 1262, 1285, 1331) now agree with one another and with the heading of §AG2.0.4 on `main`.
- Seeded sample: none of the fifteen targets lies in the changed passage (a supplier citation with no source locator); no source locator was added or changed.
- Library declarations opened at the pin: none touched by the change.
- Cross-roadmap citations resolved: 1 (the row above); the worker's citation resolver lists none as unresolved.
- Dependency check output: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed; one inherited gap (C01).
- Title and description against this head: the description has no entry for this folder, and its general sentence ("Citations elsewhere that name a single section's title or object now name that section") now holds for all four citations here; "against `main` it changes 87 READMEs" recounted as 87; no section, headline or declaration of this folder is removed and no supplier added or dropped, so nothing is left unstated.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; the p-adic character of an algebraic Hecke character is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here. The one other open pull request that changes this README merges cleanly with this one.

Source independence: changed passages only; the changed passage is a supplier citation with no source wording, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in the previous review.

## Not verifiable

- The description's counts for the whole pull request (layers sectioned, unresolved-citation totals) and its entries for other folders were not recounted; the part of the description beyond the quoted cut was not read.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is); affects the proof.

## For the human reviewers

- none
