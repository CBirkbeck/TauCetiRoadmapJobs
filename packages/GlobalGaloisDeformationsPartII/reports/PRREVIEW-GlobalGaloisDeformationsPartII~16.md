# Review of GlobalGaloisDeformationsPartII (pull request #7222 at 032c14c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f50dae0`. Accepted. The two changed lines now name the ClassicalSerreModularity target `I.1/residually-reducible-ordinary-lifting` as the Skinner–Wiles theorem over ℚ, the unlabelled Theorem of the introduction of SW99 (printed p. 6), not Theorem A. That agrees with the source and with the target as the pull request leaves it. The sections that rely on it, §8.5 (route) and §8.7 (Check on F=ℚ), still hold. There are no findings, one small correction (the description of the ClassicalSerreModularity part does not match the head) and one format note, plus two remarks on untouched text for a separate pull request. Nothing is left for a human to decide.

## C01 — The description's bullet on ClassicalSerreModularity describes text the head does not contain

A reader who approves on the strength of the description expects additions that are not there. The description says the target "states Waldschmidt's bound, which the good-pair inequalities use (4.20)", that it cites IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3, and that "IntegralIwasawaTheory is added to Layer I's dependencies and to the table of suppliers, and Waldschmidt's paper to the references". At this head:
- `TauCetiRoadmap/ClassicalSerreModularity/README.md` names Waldschmidt's bound only in passing (line 334) and never states it.
- That README never mentions IntegralIwasawaTheory, neither in Layer I's Dependencies (line 484) nor anywhere else.
- Its references gain no entry for Waldschmidt.

The description also gives part (b) of the construction "when the splitting field of the residual character χ is abelian over ℚ", but the head (line 334) reads "If moreover `F` is abelian over `ℚ`".

The smallest repair is to rewrite that bullet so that it describes the head, or to push the commit it describes. The reviewers of that folder may want to know the following. SW99, (4.13), p. 76, applies Washington's theorem to class groups of the fields `E_n(χ)`. So the source supports the description's wording of (b), not the head's.

## N01 — The changed lines cite "Skinner–Wiles (1999)" and "their 1999 paper", but the References have no entry for it

The scope bullet (line 1402) and the ClassicalSerreModularity contract (line 1587) now point at the Theorem of the introduction of the 1999 paper, without a page. The reference list (lines 1637–1654) has no Skinner–Wiles entry. Line 1595's "Skinner–Wiles Theorem B" has no entry either. Adding one line would fix both: "SW99: C. M. Skinner and A. J. Wiles, *Residually reducible representations and modular forms*, Publ. Math. IHÉS 89 (1999), 5–126; Introduction, Theorem, p. 6; §4.5, Theorem B, p. 75". The page could also go into line 1587.

## C02 — Untouched text: Exact supplier contracts, lines 1437–1617, keep 26 "What … must provide" contracts

These were on `main` before this pull request, and the change neither adds nor alters one. They are listed once for a separate pull request and do not block. Each is a prerequisite that no supplier section states yet, for example the unconditional Pan–Fontaine–Mazur contract at line 1601, which line 1402 points to as "specified below". The repair, contract by contract, is one of two:
- state it in the named supplier as a new section at the end of the layer the contract names (GlobalGaloisDeformations, ArithmeticGaloisDuality, ReductiveGroupsPartII, ArithmeticGaloisRepresentations, LocalGaloisDeformationRings, GL2ModularityLifting, AutomorphicLFunctionsAndLocalFactors, ModularityAndLanglandsExtensions), and cite that section;
- or, where the statement is special to this roadmap, state it here.

## N02 — Untouched text: Scope and ownership, second bullet (line 1396), "results below" points upward

"The Sha and relative-annihilation results below differ from its R02.6.2 Taylor–Wiles calculation" refers to §§2.2–2.3 and §5.4, which come before this section. "above" would be right.

## Verified sound

Earlier review (at the head of the pull request that added the roadmap): no findings. Its C01 (the ANT lifting theorem attributed to PotentialAutomorphyInfrastructurePartII §8.17) is repaired at lines 1349, 1621 and 1631, which cite ModularityAndLanglandsExtensions §4.2 for the theorem and PotentialAutomorphyInfrastructurePartII §§7.3, 7.4, 7.14 for primitivity. Its N01 is not repaired; it lies in untouched text and is N02 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Line 1587: the Skinner–Wiles theorem over ℚ as consumed (SW99 Introduction, Theorem, p. 6, line 93–98) | E/ℚ with a rational 5-torsion point, good ordinary at 5 | ρ̄^ss=1⊕κ̄₅, κ̄₅ ramified at 5 so ≠1 on D₅; det=κ, r=2, ψ=1; κ̄₅(c)=−1 | hypotheses met; conclusion weight 2, as det fixes the weight | none |
| Same, boundary cases | p=3, χ̄ of ℚ(√−2); r=1 | −2≡1 mod 3, so χ̄\|D₃=1 and (i) fails, §8.5 uses Pan; r=1 gives det=ψ, excluded by k≥2 in the source | statement keeps both exclusions | none |
| Label: introduction Theorem versus Theorem A (SW99 p. 74, line 2468–2479) | F=ℚ in Theorem A | ℚ abelian; ℚ(χ) abelian; ratio odd and ≠1 on D_p; shape and det as (i)–(iii) | introduction Theorem is the ℚ case; new label exact, old one imprecise | none |
| Line 1402: OrdinaryAutomorphicFormsAndModularityLifting §5.3 owns conditional Theorem B (SW99 p. 75, line 2495–2505) | §5.3 at this head, line 646 | H for all solvable totally real extensions; odd ratio; even order on D_v; shape; det ψε^{k−1}, k≥2 | five hypotheses equal the source and line 1595 | none |
| Line 1587: "the same subsection owns the totally real route" | ClassicalSerreModularity line 322 | Main Theorem over F of any degree, given soluble even permissible L/F with (L,𝒟_L) good | the route exists at the cited target | none |
| §8.5 route (affected; line 1126) | det from §8.3: μω₀, μ=κ^{r−1}[χ̄κ̄^{1−r}] | ψ=[χ̄κ̄^{1−r}]ω₀, Teichmüller times p-power order, so finite; det=ψκ^{r−1} | hypothesis (iii) holds; branch χ̄\|Γ_Qp≠1 matches (i) | none |
| §8.7 Check on F=ℚ (affected; line 1155) | F=ℚ, any odd χ̄ | [ℚ:ℚ]=1; Gal(ℚ(χ̄)/ℚ) is a quotient of the abelian image of χ̄ | both abelian conditions of Theorem A hold; agrees with the new label | none |
| Description (C01) against the head | ClassicalSerreModularity README lines 334, 484, references | no Waldschmidt bound statement, no IntegralIwasawaTheory, no Waldschmidt entry; (b) assumes F abelian | description does not match the head | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, line 1402 | ClassicalSerreModularity §I.1, `I.1/residually-reducible-ordinary-lifting` | yes: head lines 302, 333; main line 333 | yes: the ℚ theorem; its source line now reads Introduction, Theorem, p. 6 | statement unchanged by this pull request |
| Scope and ownership, line 1402 | OrdinaryAutomorphicFormsAndModularityLifting §5.3 | yes: head line 646, main line 662 | yes: Theorem B under Hypothesis H | only its route changes here |
| Scope and ownership, line 1402 | SerreModularityByCompatibleSystems Layer S6 | yes: main line 315 | yes: strong form of Serre's conjecture | unchanged clause |
| Scope and ownership, line 1402 | GL2ModularityLifting §10.15 | yes: main line 2526 | yes: Pan's theorem | unconditional export is the inherited contract of C02 |
| Scope and ownership, line 1402 | AlgebraicModularFormsAndSerreWeights Layers 4–7 | yes: main lines 930, 1178, 1353, 1489 | yes | unchanged clause |
| Scope and ownership, line 1402 | AutomorphicGaloisRepresentations | yes: on main, Layer 3 at line 1541 | yes: Hilbert attachments | unchanged clause |
| From ClassicalSerreModularity, line 1587 | ClassicalSerreModularity §I.1 “Ordinary lifting over ℚ”, `I.1/residually-reducible-ordinary-lifting` | yes | yes: p odd; odd, irreducible, finitely ramified; 1⊕χ after twist; χ\|D_p≠1; (∗ ∗; 0 1); det ψχ_p^{k−1}, k≥2 | weight r follows from det |

- Source locators checked against the text: 6, all in SW99 (Numdam scan): Introduction, Theorem, p. 6 (line 93–98); the pointer to §4.5, p. 7 (line 101–102); Theorem A, p. 74; Theorem B, p. 75; proof of Theorem A, pp. 75–78, with (4.13) on p. 76 (line 2534–2540); proof of Theorem B, p. 78. The seeded sample lies outside the changed and affected text (none of its sections cites ClassicalSerreModularity or OrdinaryAutomorphicFormsAndModularityLifting), so it was not checked again; the README flags no locator as unverified.
- The README as a record: 11 layers at the merge base, none removed or retitled; no heading removed; no Lean declaration changed.
- Cross-roadmap citations resolved: the 7 rows above, on main (f08197e) and at this head; every supplier named is on main. GL2ModularityLifting line 1793 consumes the same ClassicalSerreModularity target, so ownership is consistent.
- Dependency check: `depcheck: 44 roadmaps, 168 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalGaloisDeformationsPartII/Suggested.lean` exits 0. The only messages are `declaration uses sorry` at 128:8 and 147:8. The file is unchanged since the merge base, so the earlier one-tactic probe and binder comparison stand.
- Automatic checks: all passed. Outside the three folders this pull request owns, its diff against main is empty. The head merges cleanly with main, and with #5417, which also changes this folder.
- The pull request's text for this folder agrees with the head. Two places that said "Theorem A over ℚ" now name the theorem of the introduction; no supplier is added or dropped. The other part of the description is C01.

Overlap check: read PotentialAutomorphyInfrastructurePartII, PotentialModularityAndCompatibleSystems and GL2ModularityLifting on main. The object the change touches, the Skinner–Wiles theorem over ℚ, is owned by ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` and consumed here and by GL2ModularityLifting. Theorem B is owned by OrdinaryAutomorphicFormsAndModularityLifting §5.3. Nothing else is shared.

Source independence: changed passages only. 2 passages (lines 1402 and 1587) were compared with 1 source, SW99, Introduction, Theorem, p. 6. No run is shared beyond the formulas and hypothesis names the mathematics forces. The change adds no locator, so the largest share is that of the earlier review, FKP22, 95 of 181. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are Theorems B, C and E and Proposition 9.1 of Fakhruddin–Khare–Patrikis (2022), built on their relative deformation theory (2021). §8.5 applies the Skinner–Wiles (1999) theorem over ℚ that the change now names, together with Pan (2022), as FKP22's abstract and introduction say. This rests on FKP22 as read and on the README's references.

Scope: mainstream mathematics — the change adds no target, only a corrected supplier label; the headline targets are FKP22 (Invent. Math. 228, 2022, from the README's DOI; arXiv v5 read) and FKP19 (Duke Math. J., as FKP22's bibliography records); the label's source SW99 is Publ. Math. IHÉS 89 (1999), verified on Numdam.

## Not verifiable

- FKP22's journal venue was taken from the README's DOI; the arXiv v5 text, which was read, does not state it.
- Gur99, NSW08 and BC14 are settled as uncertified; the change does not touch them.

## Source issues

- **Misprint** in SW99 at §4.6, proof of Theorem B, p. 78: the source labels the good-pair requirement on L as condition (vi); it should be (iv), matching the Main Theorem's list; affects nothing.

## For the human reviewers

- none
