# Review of ArithmeticKTheory (pull request #7211 at 8eef106)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `f50dae0`. Checked: the norm-residue citations that §5.2, the overview, the ownership paragraphs and the two supplier contracts now make, against KTheoryFiniteLocalFields §§3.0a–3.0b and NormResidueIsomorphism §§7.3–7.4 as this pull request writes them, and the K-book and Feng–Galatius–Venkatesh locators of §5.2. Accepted, with no finding: every cited section exists and states what §5.2 uses. There is one small correction (the new contract credits NormResidueIsomorphism §7.4 with the sheaf comparison over every field, but §7.4 states it only over perfect fields) and two format notes, none blocking; all three were raised at the previous head and the folder has not changed since. One fact about the order of supply between roadmaps is left for the human reviewers.

## C01 — The new contract credits NormResidueIsomorphism §7.4 with the sheaf comparison over every field containing 1/m, but §7.4 states it only over perfect fields

A reader who trusts the contract would cite §7.4 for the quasi-isomorphism `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` over an imperfect field such as 𝔽_p(t) with p ∤ m. There, §7.4 gives only the maps on cohomology groups: an isomorphism for p ≤ i and an injection at p = i + 1. In NormResidueIsomorphism §7.4 the bullet with the quasi-isomorphism of complexes opens "If `k` is perfect". Over every field containing 1/m, the sheaf statement is KTheoryFiniteLocalFields §3.0b, on Bloch's complexes (its route is GL01 Theorem 1.1). The contract's next sentence already names §3.0b as the form §5.2 uses, so no statement of §5.2 is affected. The fields §5.2 needs §7.4 for are number fields and finite residue fields, which are perfect. Its "In particular" sentence about every field needs only §7.3.

The smallest repair is in the contract `### From TauCetiRoadmap.NormResidueIsomorphism` (lines 4968–4969): "and §7.4 the comparison `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on smooth schemes over a perfect field containing 1/m, with the isomorphism on cohomology in degrees p ≤ i over every such field."

## N01 — Six supplier names in code font are declared nowhere

`motivicCycles` and `motivicToK` (§5.2, line 1447, a line the diff touches only in its punctuation), and `periodicEtaleK`, `etaleKComparison`, `etaleDescentFiltration` and `quillenLichtenbaumField` (lines 1520–1521 and 4956–4957), occur nowhere in KTheoryFiniteLocalFields' README or `Suggested.lean`. Its §§3.0a and 6.5a give their constructions no such names. A reader who searches the supplier for them finds nothing. One option is to say that they are labels for the constructions of §§3.0a and 6.5a; another is to drop the code font. The text is inherited from `main`, where five other roadmaps use the same labels.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

§7.5 (lines 3645–3646), Layer 7's Dependencies (line 3891) and the GeneralizedCohomology contract (line 5001) say "G3 item 9". §7.5's *Needs:* line (line 3757) says "G3.9", which is how GeneralizedCohomology numbers that section (its §3.9). Using one form throughout would make it easier to search. This is untouched text of `main`, for a separate pull request.

## Previous findings

The previous review read this folder at 30b2650 and raised no finding. Between that head and this one the folder, KTheoryFiniteLocalFields and NormResidueIsomorphism are unchanged (the two commits since touch only EllipticKTheory and MotivicEtaleKTheory). Its C01 (the contract's "and §7.4 the comparison `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on smooth schemes over a field containing 1/m", lines 4968–4969) is not repaired and is C01 again. Its N01 (six supplier labels in code font) and N02 (untouched text, "G3 item 9") are not repaired and are carried under the same numbers.

## Verified sound

| Statement | Instance | Values computed (one side / other side) | Result |
| --- | --- | --- | --- |
| Contract: §7.3 for every field F, m invertible in F, every n | n = 0; n = 1 | `ℤ/m` / `H⁰(F,ℤ/m) = ℤ/m`; `F×/F×ᵐ` / `H¹(F,μ_m)` by Kummer and Hilbert 90 | holds; matches §7.3 (m ≥ 1, n ≥ 0) |
| same | F = ℝ, m = 2, n = 3 | `K₃ᴹ(ℝ)/2 = ℤ/2` on `{−1,−1,−1}` / `H³(ℤ/2,ℤ/2) = ℤ/2` | holds |
| same | F = 𝔽₅, m = 4, n = 1 | `𝔽₅×/𝔽₅×⁴ = ℤ/4`, `𝔽₅×` cyclic of order 4 / `μ₄ ⊂ 𝔽₅`, `H¹(Ẑ,ℤ/4) = ℤ/4` | holds |
| same, hypothesis "m invertible" | F = 𝔽_p(t), m = p | class of t nonzero in `K₁ᴹ/p` / `μ_p(F^sep) = 1`, so `H¹ = 0` | excluded by the hypothesis, as it must be |
| Contract: §7.4 "over a field containing 1/m" | k = 𝔽_p(t), p ∤ m | §7.4: complexes only "if k is perfect", groups p ≤ q for every k / KTFLF §3.0b: complexes over every field | contract overstates §7.4: C01 |
| §7.4 range, as §3.0b and the contract state it | X smooth, i = 1, p = 2; F = ℝ, i = 1, p = 3 | `Pic(X)/m ↪ H²_ét(X,μ_m)`, cokernel `Br(X)[m]` / `H³(ℝ,ℤ/2(1)) = 0`, `H³_ét(ℝ,μ₂) = ℤ/2` | injective at i+1, no isomorphism above i: truncation needed |
| §5.2 "In particular" (K-book Cor. VI.4.1.1) | k = 𝔽₅, a = 1, ℓ^r = 2 | `𝔽₅×/𝔽₅×²` of order 2, 2 a nonsquare (squares 1, 4) / `H¹(𝔽₅,μ₂) = Hom(Ẑ,ℤ/2) = ℤ/2` | holds; §5.2's first Check agrees |
| same | k = ℂ, a = 2; a = 0 | `K₂ᴹ(ℂ)/ℓ = 0`, divisible / `H²(ℂ,−) = 0`; `ℤ/ℓ^r` / `H⁰ = ℤ/ℓ^r` | holds |
| §5.2 Check, sign adapter β = (−1)^(n−1)∂ | ℤ_(5), {2,5} and {5,2} | `∂{2,5} = 2`, `β{2,5} = 2⁻¹ = 3` mod 5 / `∂{5,2} = 3`, `β{5,2} = 3⁻¹ = 2` | holds |
| §5.2 arithmeticEtaleComparison: field input from §§3.0b, 7.3–7.4 | F = ℚ(√−7), ℓ = 2; F = ℚ, ℓ = 2 | cd₂ = 2: motivic equals étale for p ≤ q, étale zero above 2 / real place: `Hᵖ(ℝ,ℤ/2) = ℤ/2` for every p | isomorphism on the imaginary field; real case sent to §5.4, as stated |
| Overview and ownership sentences (lines 65–67, 4578–4581, 4649–4651) | KTFLF §3.0a's last paragraph; NRI scope | §3.0a "constructs the map and proves no bijectivity" / §3.0b proves the quasi-isomorphism; NRI owns Layer 7 | agree |
| Sampled target 5.2: locators of the changed units | K-book VI.4.1–4.2, VI.4.2.1; FGV Prop. 2.9 | §VI.4 opens p. 479; Thm 4.1, Cor. 4.1.1, Thm 4.2 on p. 480; 4.2.1 p. 481 / FGV 2.9 p. 12, proof to p. 13 | as cited |
| same | K-book VI.8.2–8.3, VI.9.1–9.4 | Thm 8.2 p. 513, Cor. 8.3 p. 514 / Thm 9.1 p. 517, Lemma 9.3 p. 518, Thm 9.4 p. 519 | as cited |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.2, opening unit | KTheoryFiniteLocalFields §3.0a | yes, at this head | yes | Bloch complexes, `Hⁿ(F,ℤ(n)) ≅ Kₙᴹ(F)`, tower `H^(a−b)(X,ℤ/m(−b)) ⇒ K_(−a−b)` over every field, m ≥ 2 |
| §5.2, opening unit | KTheoryFiniteLocalFields §3.0b | yes, added by this pull request | yes | cl a quasi-isomorphism over every field with 1/m; field diagonal is the Galois symbol |
| §5.2, opening unit | NormResidueIsomorphism §§7.3–7.4 | yes, added by this pull request | yes | §7.3 every field; §7.4 groups over every k, complexes over perfect k |
| §5.2, arithmeticMotivicDescent *Needs:* (line unchanged) | SchemeKTheoryOperations §§3.6–3.7 | yes, on main (this pull request changes only its §6.9) | yes | unit loop and DVR boundary; Dedekind localization sequence with divisor boundary, integral; mod m through §2.1's coefficients, cited beside it |
| §5.2, arithmeticMotivicDescent *Needs:* (line unchanged) | EtaleCohomologyFoundations §§F.0.3/F.4 | yes, on main, unchanged | yes | F.0.3: twists Λ(m) on every scheme, invertible rank one when 1/m on X; F.4 is the group F.4.0–F.4.6, as F.0.3 itself names it |
| §5.2, arithmeticEtaleComparison *Needs:* | KTheoryFiniteLocalFields §§3.0a, 3.0b | yes | yes | used on number fields and finite residue fields |
| §5.2, arithmeticEtaleComparison *Needs:* | NormResidueIsomorphism §§7.3–7.4 | yes | yes | the fields used are perfect |
| contract, KTheoryFiniteLocalFields paragraph | KTheoryFiniteLocalFields §3.0b | yes | yes | — |
| contract, new subsection | NormResidueIsomorphism §7.3 | yes | yes | m ≥ 1 invertible, n ≥ 0 |
| contract, new subsection | NormResidueIsomorphism §7.4 | yes | partly: complexes over perfect fields only | C01 |
| overview; ownership paragraphs | KTheoryFiniteLocalFields §§3.0a, 3.0b; NormResidueIsomorphism §§7.3–7.4 | yes | yes | ownership as those READMEs state it |

- Source locators checked against the text: the nine K-book and FGV locators of §5.2's units, with printed pages read from the running feet (kbook lines 29032–29109, where the foot before Theorem VI.4.1 reads 479 and the one after Theorem VI.4.2 reads 480, and 31296–31720; fgv lines 510–554). All are as cited. The diff adds no locator.
- Cross-roadmap citations resolved at this head: KTheoryFiniteLocalFields §§3.0a and 3.0b; NormResidueIsomorphism §§7.3, 7.4 and 7.5, with its scope and consumers (it lists ArithmeticKTheory as a user of §§7.3–7.4). Every ArithmeticKTheory citation of §3.0a was read (lines 1447, 1498, 1515, 1549, 4578, 4650, 4951): none relies on §3.0a for bijectivity.
- Record: the head keeps Layers 1–8 with their titles, adds one heading (the contract subsection), and changes no Lean declaration.
- Dependency check: `depcheck: 50 roadmaps, 188 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)` against the merge base. NormResidueIsomorphism is added by this pull request and is not yet in the merge order.
- Supply order beyond the check: §5.2 → NormResidueIsomorphism §7.3 → SeveriBrauerVarietiesAndMerkurjevSuslin §1.1 → K2SymbolsBrauerPartII §§1.2–1.3. Those two sections need nothing of this roadmap, so the chain is acyclic by section (the rule of the repository's README). By roadmap it closes a cycle with K2SymbolsBrauerPartII's *Needs:* on ArithmeticKTheory §§5.2, 6.1, 6.3 (its §§5.0c and 5.0e). K2SymbolsBrauerPartII §§1.2, 1.3, 2.1 and 2.2, the sections SeveriBrauerVarietiesAndMerkurjevSuslin cites, were reread at this head: their *Needs:* lines name EtaleCohomologyFoundations, Mathlib, Tau Ceti, K2SymbolsBrauer and QuadraticFormInvariants only. NormResidueIsomorphism's suppliers also reach EtaleHomotopyTypes (via MotivicSteenrodOperations) and WeakFactorizationOfBirationalMaps (via NormVarietiesAndRostVarieties and AlgebraicCobordismAndDegreeFormulas §4.3), both later in the merge order than this roadmap.
- Automatic checks: all passed. `Suggested.lean` is unchanged. `lake env lean` gives `declaration uses sorry` at lines 67, 73, 98 and 115 and nothing else, and no docstring refers to the changed sections. Nothing changed outside the fourteen folders this pull request owns.
- Downstream use: §5.2's field input to arithmeticEtaleComparison, 4 clauses: tower on the cycle complexes → KTheoryFiniteLocalFields §3.0a; comparison `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` for fields with 1/m → KTheoryFiniteLocalFields §3.0b; Galois-symbol bijectivity → NormResidueIsomorphism §7.3; cd_ℓ ≤ 2 for totally imaginary F → ArithmeticGaloisDuality (unchanged citation).

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII and K2SymbolsBrauerPartII (the list by results is empty). The shared object the change touches is the norm-residue theorem. Its owner is NormResidueIsomorphism §§7.3–7.4, with KTheoryFiniteLocalFields §3.0b for its form on Bloch's complexes, and this roadmap cites both. No roadmap on `main` and none of the 52 open roadmap pull requests whose files were given (MotivicHomotopyAndCobordismDictionary included) states it. Nothing else is shared.

Source independence: changed passages only. 7 passages compared (the overview sentence, §5.2's opening unit, the *Needs:* of arithmeticEtaleComparison, two ownership paragraphs, two supplier contracts) with 2 sources (`kbook` VI.4, pp. 479–480; `fgv` §2.6, pp. 12–13): none shared beyond the forced formula `Kₙᴹ(F)/m ≃ Hⁿ(F,μ_m^⊗n)`. The diff adds no locator, and adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 5–6 compute the K-groups of S-integer rings through the motivic-to-K spectral sequence and the norm residue theorem of Rost and Voevodsky, as Rognes–Weibel (2000) do for the two-primary part and Weibel's K-book (2013, VI.4 and VI.8–9) for odd primes. This rests on the README's overview and §5.2, and on kbook VI.4.1.1 and VI.8.2.

Scope: mainstream mathematics — the change adds no section, target or source; it re-points §5.2's norm-residue citations to NormResidueIsomorphism §§7.3–7.4. Headline sources, with venues read from their first pages: Borel, Ann. Sci. ÉNS (4) 7 (1974), 235–272 (Numdam); Rognes–Weibel, J. Amer. Math. Soc. 13 (2000), 1–54.

## Not verifiable

- The fourteen sampled targets other than §5.2 (1.1, 1.2, 2.1, 3.5, 5.4, 5.5, 6.8, 7.1, 7.2, 7.4, 7.5, 8.2, 8.4, 8.6) lie in untouched text that the change does not affect, so a review of the change does not check them.
- Haesemeyer–Weibel, which NormResidueIsomorphism §§7.3–7.4 cite, is not in the sources cache. The change cites no locator of it, and those sections were read as that roadmap states them.

## Source issues

- none

## For the human reviewers

- Supply order: §5.2 needs NormResidueIsomorphism, which needs SeveriBrauerVarietiesAndMerkurjevSuslin, which needs K2SymbolsBrauerPartII (merge order 218), itself a consumer of ArithmeticKTheory (153). Acyclic by section, cyclic by roadmap; the dependency check cannot see this yet.
