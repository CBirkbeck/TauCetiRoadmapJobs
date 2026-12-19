# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #7211 at 1580e81)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f50dae0`. The folder and the three supplier folders its changed lines cite are the same at this head as at the head the previous review read, and both moved citations were checked again and hold: 1.3 takes the descent to `ℤ/ℓ` from NormResidueIsomorphism §7.3, and 1.6(b) takes the reduced norm criterion from SeveriBrauerVarietiesAndMerkurjevSuslin §3.4, which is stated for every central simple algebra of prime degree invertible in the field. Accepted, with two small corrections and one format note, none blocking; all three were raised before and are not yet repaired. Nothing is left for a human to decide.

## C01 — Layer 1's lists of suppliers still give the norm residue theorem to KTheoryFiniteLocalFields §3.0a and do not name the two new suppliers

A reader of Layer 1's dependencies, or of what the roadmap takes from each supplier, is told that KTheoryFiniteLocalFields §3.0a is an input of Layer 1 and does not find SeveriBrauerVarietiesAndMerkurjevSuslin at all. At this head §3.0a holds Bloch's cycle complexes, the motivic-to-K tower and the étale cycle class map; the norm-residue comparison it held at the merge base is now §3.0b and NormResidueIsomorphism §7.3. 1.3 no longer cites §3.0a, and 1.6 uses nothing it now states: the symbols, the cyclic algebras and the reduced norm criterion come from SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4. Four passages still show the old split:

- the *Needs:* of 1.6 (line 549) keeps "KTheoryFiniteLocalFields §§3.0–3.0a";
- the Layer 1 Dependencies paragraph (line 559) lists "KTheoryFiniteLocalFields §§3.0–3.0a" and names neither NormResidueIsomorphism §7.3 nor SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4;
- the bullet of Scope and ownership (line 1459) gives KTheoryFiniteLocalFields §§3.0–3.0a as inputs of Layer 1 and names neither new supplier;
- under `## Exact supplier contracts`, SeveriBrauerVarietiesAndMerkurjevSuslin has no entry, and NormResidueIsomorphism §7.3 stands under the heading "From TauCetiRoadmap.DeligneWeightsAndPurity and TauCetiRoadmap.KTheoryFiniteLocalFields" (lines 1556–1558).

The smallest repair: write "KTheoryFiniteLocalFields §3.0" for §§3.0–3.0a in lines 549, 559 and 1459 (or say in the *Needs:* of 1.6 what it takes from §3.0a, if anything); add "NormResidueIsomorphism §7.3; SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5, 3.4" to lines 559 and 1459; add a subsection `### From TauCetiRoadmap.SeveriBrauerVarietiesAndMerkurjevSuslin` saying that §1.5 (the class of the cyclic algebra as a symbol, and the norm criterion for its splitting) and §3.4 (the reduced norm criterion in prime degree) are used in 1.6(a)–(b); and name NormResidueIsomorphism in the heading at line 1556 or give it a subsection of its own.

## C02 — Untouched text: README, three supplier gaps inherited from `main`, one of which `main` now supplies

The README still asks three suppliers for statements, and one of them is already stated on `main`, so a reader is sent to a request instead of a theorem. LefschetzPencilsAndVanishingCycles §3.10, "Fibrations of a surface over a finite field", states that for a smooth projective geometrically integral surface `X` over a finite field `k` and an integral curve `C ⊂ X` there are a smooth projective `X′` with a birational `k`-morphism `X′ → X` and a dominant morphism to `ℙ¹_k` with smooth, geometrically integral generic fibre onto which the strict transform of `C` maps, all over `k` itself. With `B = ℙ¹_k` that is every clause of the contract at line 1530. The repair is to cite LefschetzPencilsAndVanishingCycles §3.10 in the *Needs:* of 5.4 (line 1021) and in lines 1100 and 1458, and to replace the contract at line 1530 by that citation.

The other two, gap:snc-bertini-over-base (lines 442, 453, 491, 506, 559, 1458, 1528) and gap:embedded-resolution-dimension-two (lines 491, 506, 559, 1514), are not stated on `main`. Each is repaired by stating it as a new section and citing it: Kerz–Saito's Bertini theorem over the base at the end of Layer 3 of LefschetzPencilsAndVanishingCycles, and Cossart–Jannsen–Saito's Corollary 0.4 at the end of Layer PA.0 of AdicCoefficientsAndComparisonsPartII; or here, if either is special to this roadmap. Line 453 is rewritten by this change, but its gap token is not new. None of this blocks.

## N01 — The reference entry merkurjev_suslin is now cited nowhere in the README

1.6(b) was the only place that cited Merkurjev–Suslin's Theorem 12.2 (the entry is at line 1629). Either keep the attribution at the claim, for example "(Merkurjev–Suslin, Theorem 12.2, in prime degree; SeveriBrauerVarietiesAndMerkurjevSuslin §3.4)", or drop the entry.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.3, *Needs:* NormResidueIsomorphism §7.3 for the descent to `ℤ/ℓ` | residue field `𝔽₉`, `ℓ = 2`; `𝔽₂`, `ℓ = 3`, `n = 1` | `𝔽₉ˣ/2 = ℤ/2 = H¹(𝔽₉, μ₂)`; `𝔽₂ˣ/3 = 0 = H¹(𝔽₂, μ₃)` (`μ₃(𝔽₂) = 1`); §7.3: every field, every `m` invertible | supplied: `ℓ` invertible on `R`, so on every residue field | none |
| 1.6(b) against SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 | `ℝ`, `n = 2`, `A = ℍ`, `c = −1`, `c = 2`; split `A` | `−1 ∉ Nrd(ℍˣ) = ℝ_{>0}`, `(−1)³ ≠ 0` in `H³(ℝ, ℤ/2) = ℤ/2`; `2 = 1² + 1²`, `(2) = 0`; split: Nrd onto, `[A] = 0` | both directions agree; §3.4 needs prime degree only, no division hypothesis | none |
| 1.6(a) against SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | `a = cⁿ`; `ℝ`, `a = b = −1` | `L_a = L`, every `b` a norm, `(a) = 0`; `−1 ∉ N(ℂˣ) = ℝ_{>0}`, `(−1) ∪ (−1) = [ℍ] ≠ 0` | agree; §1.5 gives `β_ζ{a, b} = [A_ζ(a,b)]` and the norm criterion | none |
| 1.6 *Needs:* keeps KTheoryFiniteLocalFields §3.0a | §3.0a at this head against the merge base | head: cycle complexes, tower, cycle class map; base: also the norm-residue comparison | 1.6 uses nothing §3.0a now states | C01 |
| Contract paragraph, line 1558 | QuadraticFormInvariantsPartII §6.3 at this head | its *Needs:* cites `NormResidueIsomorphism` §7.3 | "used exactly as §6.3 uses them" holds | heading: C01 |
| Inherited gap of 5.4 against LefschetzPencilsAndVanishingCycles §3.10 | clauses of the contract at line 1530 | `B = ℙ¹_k`; `X′ → X` birational; generic fibre smooth, geometrically integral; strict transform of `C` dominates; all over `k` | every clause is on `main` | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | NormResidueIsomorphism §7.3 | yes, "7.3 The norm residue isomorphism" (added by this pull request) | yes: every field, every `m` invertible, all degrees, compatible with residues | its consumers paragraph names this roadmap |
| 1.6 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | yes, "1.5 Degree two: cyclic algebras and the Brauer group" | yes: the class of `A_ζ(a,b)` as the symbol; splitting ⟺ `b` a norm | gives (a) |
| 1.6 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 | yes, "3.4 Reduced norms and the degree-three symbol" | yes, more generally: every central simple algebra of prime degree `ℓ` invertible in `k` | with `ζ ∈ k` the criterion reads `h³{a, b, c} = 0` |
| 1.6 | KTheoryFiniteLocalFields §§3.0–3.0a | yes | §3.0 yes; §3.0a states nothing 1.6 uses | C01 |
| 1.6 | ClassFieldTheory Layer 10; ArithmeticGaloisDuality §R02.3.2 | yes (unchanged items) | yes, the Brauer sequences of (d) | unchanged since `main` |
| 1.3 | AdicCoefficientsAndComparisonsPartII §6.8; DeligneWeightsAndPurity §§7.12, 7.15; LefschetzPencilsAndVanishingCycles §3.5; SchemeAndStackFoundations §2.15 | yes (unchanged items) | as accepted on `main` | the gap on this line: C02 |
| Contract paragraph | NormResidueIsomorphism §7.3 | yes | yes | under a heading naming two other roadmaps: C01 |

- Previous review (same pull request, at `30b2650`): no finding. Its C01, C02 and N01 are not repaired (lines 549, 559, 1459, 1556, 1530 and 1629 read as before) and are raised again above. The folder, and the folders of NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin, KTheoryFiniteLocalFields and QuadraticFormInvariantsPartII, have no difference between `30b2650` and this head.
- Seeded sample: none of the 15 targets lies in changed text or depends on a changed statement; the statements of 1.3 and 1.6 are unchanged, only their citations move. No locator is flagged as unverified in the README.
- Sources: the previous round read kerz_saito Lemma 7.3 and the descent step of Theorem 8.3 (pp. 34–35, 38–39) and pop_eei2 §2C(1)–(3) (pp. 2097–2098) against the changed lines; the lines are unchanged, so the reading stands.
- Cross-roadmap citations resolved at this head: NormResidueIsomorphism §7.3 and its consumers paragraph; SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4; KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b; QuadraticFormInvariantsPartII §6.3; LefschetzPencilsAndVanishingCycles §§3.5 and 3.10 on `main`.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 192 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`. The two new suppliers are added by this same pull request, so they reach `main` with it.
- Elaboration: `lake env lean` on `Suggested.lean` gives 9 `declaration uses sorry` warnings and nothing else. The file is unchanged by this pull request (11 declarations, none losing a binder), so the padding probe was not repeated.
- The folder changes only in README.md (8 lines): no heading, layer or Lean declaration removed or added. No file changes outside the folders this pull request owns. No other open pull request changes this folder.
- Pull request text: the sentence on this roadmap matches the head ("§7.3 in `LogicAndDefinabilityInNumberTheoryPartII`", and §§1.5 and 3.4 of `SeveriBrauerVarietiesAndMerkurjevSuslin` for the reduced norm criterion).

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, LogicAndDefinabilityInNumberTheory; the norm residue isomorphism is owned by NormResidueIsomorphism §7.3 (QuadraticFormInvariantsPartII §6.3 cites it too) and the reduced norm criterion by SeveriBrauerVarietiesAndMerkurjevSuslin §3.4; nothing else the change touches is shared.

Source independence: changed passages only. 4 passages compared (the *Needs:* of 1.3 and of 1.6, the citation in 1.6(b), the contract paragraph) with 2 sources (kerz_saito, pop_eei2), none shared; largest share dittmann_pop, unchanged by this change; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 7–8 are Dittmann–Pop's single-sentence characterization of finitely generated fields (2023, Theorem 1.2), the strong form of Pop's elementary-equivalence problem (2002, 2017). The changed Layer 1 inputs are the norm residue theorem inside Kerz–Saito's Hasse principle (2012, Lemma 7.3) and Merkurjev–Suslin's reduced norm criterion as Pop uses it (2017, §2C(2)). Rests on the README and on kerz_saito and pop_eei2.

Scope: mainstream mathematics — the change re-cites two inputs and adds no section, target or source, so it passes as a correction. Headline sources: Dittmann–Pop, Annals of Mathematics 198 (2023), verified on the journal's page; Pop, Algebra & Number Theory 11 (2017), verified from the msp.org copy.

## Not verifiable

- merkurjev_suslin, Theorem 12.2: settled as uncertified (paywalled); its statement is now cited through SeveriBrauerVarietiesAndMerkurjevSuslin §3.4, and Pop 2017 §2C(2) attributes the same criterion to it.
- kato_hasse, moret_bailly, lenstra_cm: uncertified and untouched by this change.

## Source issues

- none

## For the human reviewers

- none
