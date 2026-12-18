# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #7211 at 30b2650)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f50dae0`. The change moves two citations, and both new ones hold. 1.3 now takes the descent to `ℤ/ℓ` from NormResidueIsomorphism §7.3, which covers every residue field Kerz–Saito's divisibility condition needs. 1.6(b) now takes the reduced norm criterion from SeveriBrauerVarietiesAndMerkurjevSuslin §3.4, which is stated for every central simple algebra of prime degree `ℓ` invertible in the field, so it covers the division algebras of 1.6. Accepted, with two small corrections and one format note, none blocking. The first correction: Layer 1's lists of suppliers still describe the old split. The second, on untouched text: one of the three supplier gaps inherited from `main` is now stated on `main`. Nothing is left for a human to decide.

## C01 — Layer 1's lists of suppliers still give the norm residue theorem to KTheoryFiniteLocalFields §3.0a and do not name the two new suppliers

A reader who looks at Layer 1's dependencies, or at what the roadmap takes from each supplier, gets the wrong picture. They are told that KTheoryFiniteLocalFields §3.0a is an input of Layer 1, and they do not find SeveriBrauerVarietiesAndMerkurjevSuslin at all. At this head, §3.0a of KTheoryFiniteLocalFields contains Bloch's cycle complexes, the motivic-to-K tower and the étale cycle class map. At the merge base it also contained the norm-residue comparison. 1.3 no longer cites it, and 1.6 uses none of what it now states: the symbols, the cyclic algebras and the reduced norm criterion all come from SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4. Four passages still reflect the old split:

- The *Needs:* of 1.6 (line 549) keeps "KTheoryFiniteLocalFields §§3.0–3.0a".
- The Layer 1 Dependencies paragraph (line 559) lists "KTheoryFiniteLocalFields §§3.0–3.0a". It names neither NormResidueIsomorphism §7.3 nor SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4.
- The bullet of Scope and ownership (line 1459) gives KTheoryFiniteLocalFields §§3.0–3.0a as inputs of Layer 1's local–global principles.
- Under `## Exact supplier contracts`, SeveriBrauerVarietiesAndMerkurjevSuslin has no entry, and NormResidueIsomorphism §7.3 sits under the heading "From TauCetiRoadmap.DeligneWeightsAndPurity and TauCetiRoadmap.KTheoryFiniteLocalFields" (lines 1556–1558).

The smallest repair has three parts:

1. Write "KTheoryFiniteLocalFields §3.0" in place of §§3.0–3.0a in lines 549, 559 and 1459, unless 1.6 does take something from §3.0a; if it does, say what in the *Needs:* line.
2. Add "NormResidueIsomorphism §7.3; SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5, 3.4" to lines 559 and 1459.
3. Add a subsection `### From TauCetiRoadmap.SeveriBrauerVarietiesAndMerkurjevSuslin` saying that §1.5 (the class of the cyclic algebra as a symbol, and the norm criterion for its splitting) and §3.4 (the reduced norm criterion in prime degree) are used in 1.6(a)–(b). Then either name NormResidueIsomorphism in the heading at line 1556 or give it a subsection of its own.

## C02 — Untouched text: README, three supplier gaps inherited from `main`, one of which `main` now supplies

The README still asks three suppliers for statements. One of them is already stated on `main`, so a reader is sent to a request instead of a theorem. LefschetzPencilsAndVanishingCycles §3.10, "Fibrations of a surface over a finite field", is on `main` and at the merge base. It states that for a smooth projective geometrically integral surface `X` over a finite field `k` and an integral curve `C ⊂ X`, there exist:

- a smooth projective `X′` with a birational `k`-morphism `X′ → X`;
- a dominant morphism `X′ → ℙ¹_k` whose generic fibre is smooth and geometrically integral, and onto which the strict transform of `C` maps;

all over `k` itself. With `B = ℙ¹_k`, this is every clause of the contract at line 1530. That roadmap's list of consumers already names this roadmap's 5.4. The repair is to cite LefschetzPencilsAndVanishingCycles §3.10 in the *Needs:* of 5.4 (line 1021) and in line 1458, and to replace the contract at line 1530 by that citation.

The other two gaps, gap:snc-bertini-over-base (lines 442, 453, 491, 506, 559, 1458, 1528) and gap:embedded-resolution-dimension-two (lines 491, 506, 559, 1514), are not stated on `main`. Each is repaired by stating it as a new section and citing that section: Kerz–Saito's Bertini theorem over the base at the end of Layer 3 of LefschetzPencilsAndVanishingCycles, and Cossart–Jannsen–Saito's Corollary 0.4 at the end of Layer PA.0 of AdicCoefficientsAndComparisonsPartII. Either may instead be stated here if it is special to this roadmap. Line 453 is rewritten by this change but its gap token is not new; none of this blocks.

## N01 — The reference entry merkurjev_suslin is now cited nowhere in the README

1.6(b) was the only place that cited Merkurjev–Suslin's Theorem 12.2 (line 1629). There are two ways to fix this. One is to keep the attribution at the claim, for example "(Merkurjev–Suslin, Theorem 12.2, in prime degree; SeveriBrauerVarietiesAndMerkurjevSuslin §3.4)". The other is to drop the entry.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.3, *Needs:* NormResidueIsomorphism §7.3 for the descent to `ℤ/ℓ` | Kerz–Saito's `(D)_q` at residue fields; `𝔽₉` with `ℓ = 2`; a characteristic-zero fraction field over a mixed-characteristic `R` | `𝔽₉ˣ/2 = ℤ/2 = H¹(𝔽₉, μ₂)`; `H¹(𝔽₉, ℚ₂/ℤ₂(1)) = (ℚ₂/ℤ₂)/8 = 0 = 𝔽₉ˣ ⊗ ℚ₂/ℤ₂`; §7.3 holds for every field with `m` invertible | supplied: `ℓ` is invertible on `R`, so on every residue field | none |
| 1.6(b) against SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 | `ℝ`, `n = 2`, `A = ℍ`, `c = −1` and `c = 2`; `ℚ₇`, `n = 3` | `−1` is not a sum of four squares and `(−1)∪(−1)∪(−1) ≠ 0` in `H³(ℝ, ℤ/2) = ℤ/2`; `2 = 1² + 1²` and `(2) = 0`; `H³(ℚ₇, ℤ/3) = 0` and Nrd is onto | both directions agree; §3.4 needs only prime degree `ℓ` invertible, with no division hypothesis | none |
| 1.6(a) against SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | `a = cⁿ`; `ℝ` with `a = b = −1` | `a = cⁿ`: `L_a = L`, every `b` is a norm, `(a) = 0`; `ℝ`: `−1 ∉ N(ℂˣ) = ℝ_{>0}` and `(−1)∪(−1) = [ℍ] ≠ 0` | both sides agree; §1.5's second clause is (a) | none |
| 1.6(c)–(d), which rest on (b) | `a ∪ b ≠ 0` in prime degree; a split algebra over a completion | a non-split algebra of prime degree is a division algebra, so (b) applies; a split algebra has every `c` as a reduced norm, and `[A] = 0` | the route of (d) holds, and §3.4 covers the split case as well | none |
| 1.6 *Needs:* keeps KTheoryFiniteLocalFields §3.0a | §3.0a at the merge base and at this head | base: norm-residue comparison with its Merkurjev–Suslin diagonal; head: cycle complexes, motivic-to-K tower, cycle class map | 1.6 uses nothing §3.0a now states | C01 |
| Contract paragraph, line 1558 | QuadraticFormInvariantsPartII §6.3 at this head | its *Needs:* cites `NormResidueIsomorphism` §7.3 | "used exactly as §6.3 uses them" holds | heading: C01 |
| Inherited gap of 5.4 against LefschetzPencilsAndVanishingCycles §3.10 | clauses of the contract at line 1530 | `B = ℙ¹_k`; `X′ → X` birational; generic fibre smooth and geometrically integral; strict transform of `C` maps onto `B`; all over `k` | every clause is supplied on `main` | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | NormResidueIsomorphism §7.3 | yes, "7.3 The norm residue isomorphism" (added by this pull request) | yes: every field, every `m` invertible, with the `ℚ_ℓ/ℤ_ℓ` form | covers Kerz–Saito Lemma 7.3's surjectivity of the Galois symbol; its consumers paragraph names this roadmap |
| 1.6 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | yes, "1.5 Degree two: cyclic algebras and the Brauer group" | yes: `β_ζ{a, b} = [A_ζ(a,b)]`; `h²{a, b} = 0` ⟺ split ⟺ `b` a norm from `k(a^{1/m})` | gives the class of `A_{a,b}` and (a) |
| 1.6 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 | yes, "3.4 Reduced norms and the degree-three symbol" | yes, more generally: every central simple algebra of prime degree `ℓ` invertible in `k` | with `ζ ∈ k`, the criterion reads `h³{a, b, c} = 0` |
| 1.6 | KTheoryFiniteLocalFields §§3.0–3.0a | yes | §3.0 (residues) yes; §3.0a no longer states anything 1.6 uses | C01 |
| 1.6 | ClassFieldTheory Layer 10; ArithmeticGaloisDuality §R02.3.2 | yes (unchanged items) | yes, the Brauer sequences used in (d) | unchanged since `main` |
| 1.3 | AdicCoefficientsAndComparisonsPartII §6.8; DeligneWeightsAndPurity §§7.12, 7.15; LefschetzPencilsAndVanishingCycles §3.5; SchemeAndStackFoundations §2.15 | yes (unchanged items; headings present at this head) | as accepted on `main` | the gap on this line: C02 |
| Contract paragraph | NormResidueIsomorphism §7.3 | yes | yes | placed under a heading naming two other roadmaps: C01 |

- Previous review (of another pull request, at `fdb3467`): it had no finding, and the small corrections of its predecessor were repaired then; nothing is outstanding.
- Seeded sample: none of the 15 targets lies in changed text or depends on a changed statement. The statements of 1.3 and 1.6 are unchanged; only their citations change. No locator is flagged as unverified in the README.
- Sources read against the text: kerz_saito Lemma 7.3 and its proof (lines 1735–1744, pp. 34–35), the descent step in the proof of Theorem 8.3 (lines 1950–1962, pp. 38–39), and pop_eei2 §2C(1)–(3) (lines 269–299, pp. 2097–2098). The latter attributes the criterion of 1.6(b) to Merkurjev–Suslin 1982, consistent with 1.6.
- Cross-roadmap citations resolved at this head: NormResidueIsomorphism §7.3 (with §7.4 and its consumers list); SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4; KTheoryFiniteLocalFields §§3.0, 3.0a, at the head and at the merge base; QuadraticFormInvariantsPartII §6.3; the unchanged items above; LefschetzPencilsAndVanishingCycles §3.10 on `main` and at the merge base. No other roadmap on `main` states the reduced norm criterion: no other README cites Merkurjev–Suslin's Theorem 12.2.
- Automatic checks: all passed. Inherited gaps: C02. Dependency check: `depcheck: 43 roadmaps, 165 edges, 0 problem(s)`. The two new suppliers are added by this same pull request, so they reach `main` with it and the edges are not upward.
- Elaboration: `lake env lean` on `Suggested.lean` gives 9 `declaration uses sorry` warnings and nothing else. The file is unchanged by this pull request (11 declarations), so the padding probe and the binder comparison were not repeated.
- The folder changes only in README.md (8 lines). No heading, layer or Lean declaration is removed or added, and no file changes outside the folders this pull request owns.
- Pull request text: the sentence on this roadmap is accurate ("the sections that use the norm residue theorem … or the reduced norm criterion cite `NormResidueIsomorphism` §§7.3–7.5 and `SeveriBrauerVarietiesAndMerkurjevSuslin` §§1.5 and 3.4"). The order against the one other open pull request that changes this folder is stated, and the two merge cleanly.

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, LocalUniformization, RealSurfacePeriodIndex and LogicAndDefinabilityInNumberTheory. The norm residue isomorphism is owned by NormResidueIsomorphism §7.3, which QuadraticFormInvariantsPartII §6.3 also cites. The reduced norm criterion in prime degree is owned by SeveriBrauerVarietiesAndMerkurjevSuslin §3.4. RealSurfacePeriodIndex uses reduced norms of quaternion algebras (Albert's theorem) but not the criterion. Nothing else that the change touches is shared.

Source independence: changed passages only. 4 passages were compared (the *Needs:* of 1.3 and of 1.6, the citation in 1.6(b), the contract paragraph) with 2 sources (kerz_saito pp. 34–35, 38–39; pop_eei2 pp. 2097–2098). Nothing is shared beyond the five-word hypothesis of 1.6(b), which the change did not touch. The largest share is dittmann_pop, unchanged by this change. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 7–8 are Dittmann–Pop's single-sentence characterization of finitely generated fields (2023, Theorem 1.2), the strong form of Pop's elementary-equivalence problem (2002, 2017). The changed Layer 1 inputs are the norm residue theorem inside Kerz–Saito's Hasse principle (2012, Lemma 7.3) and Merkurjev–Suslin's reduced norm criterion, as Pop uses it (2017, §2C(2)). This rests on the README and on kerz_saito and pop_eei2.

Scope: mainstream mathematics — the change re-cites two inputs and adds no section, target or source, so it passes as a correction. Headline sources: Dittmann–Pop, Annals of Mathematics 198 (2023), verified on the journal's page; Pop, Algebra & Number Theory 11 (2017), verified from the msp.org copy.

## Not verifiable

- merkurjev_suslin, Theorem 12.2: settled as uncertified (paywalled). Its statement is now cited through SeveriBrauerVarietiesAndMerkurjevSuslin §3.4, and Pop 2017 §2C(2) attributes the same criterion to it.
- kato_hasse, moret_bailly, lenstra_cm: uncertified and untouched by this change.

## Source issues

- none

## For the human reviewers

- none
