# Review of ArithmeticKTheoryPartII (pull request #5277 at 4d3c1d3)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `329dc8e`, and of the pull request's title and description against this head. The one changed sentence, in the scope paragraph, names IntegralIwasawaTheory §12.7 as owner of the Bernoulli-numerator criterion and states it with the hypotheses §12.7 has; it repairs the earlier correction about that paragraph. There are no findings. Two small corrections and one format note remain, all in untouched text and none blocking: the Artin formula of §5.1 and of its supplier contract is the inverse of the true one, and eleven supplier gaps are inherited from `main`. The title and description hold at this head for this roadmap. Nothing is left for a human to decide.

## C01 — Untouched text: the reciprocity formula of §5.1, repeated in the contract on ComplexMultiplicationAndExplicitReciprocity, gives the inverse of the Artin class of the translating line

An implementer of §5.1, and a supplier answering the contract, would be asked to prove an identity that fails whenever the class group has an element of order at least 3; the sign of §6.2's "identity" statement is taken from it.

Take E = ℚ(√−23), class number 3, 𝔭 a prime above 2 (its class has order 3), Φ the identity type, and σ ∈ Aut(ℂ) fixing E with σ = Frob_𝔭 on H. The abelian variety ℂ/O_E has first homology O_E, and its conjugate by σ is ℂ/𝔭⁻¹, so X ≅ 𝔭⁻¹ and, with the arithmetic Artin map the Conventions fix, Art[X] = Frob_𝔭⁻¹. Line 528 gives "the product over τ ∈ Φ of w_(στ)⁻¹ σ w_τ", which here is w⁻¹σw = Frob_𝔭 ≠ Frob_𝔭⁻¹. The contract on line 1026 has the same formula. Both follow FGV, Theorem 6.6(i), equation (6.3), p. 36 (Source issues). The description of the pull request flags the same point and leaves it unchanged.

For a separate pull request: on lines 528 and 1026 read "sends [X] to the inverse of the product over τ ∈ Φ of w_(στ)⁻¹σw_τ"; add the ℚ(√−23) instance as a Check of §5.1; recheck the sign in §6.2.

## C02 — Untouched text: eleven supplier contracts are still declared as gaps

Lines 972, 982, 988, 1026, 1036, 1042, 1056, 1058, 1064, 1078 and 1088 of `## Exact supplier contracts` each say what another roadmap "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are stated nowhere yet. All eleven are on `main`; this pull request adds none and closes the twelfth. The same repair applies to the rest, in a separate pull request: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap; correct the CM contract as in C01 first.

## N01 — The Check of §3.5 (line 392) keeps the locator "FGV lines 80–85"

A reader holding FGV cannot resolve it, and "§1.1.1, p. 2" already gives the place. Would drop it; the same form ("FGV line N") recurs in untouched locators.

## Previous findings

- The previous review, of `329dc8e`, had no findings (no R-numbered point). Its small corrections and format note:
- C01 (Artin formula of §5.1 inverted) — not repaired: lines 528 and 1026 still read "sends [X] to the product over τ ∈ Φ of w_(στ)⁻¹ σ w_τ". Raised again as C01.
- C02 (scope paragraph did not name §12.7) — repaired: line 942 now reads "Its §12.7 owns the Bernoulli-numerator criterion: for an odd prime p and odd 1≤m<p, H²_et(ℤ[1/p],ℤ_p(m+1)) is nonzero exactly when p divides the numerator of B_(m+1)."
- C03 (eleven inherited gaps) — not repaired: the eleven "must provide" paragraphs stand. Raised again as C02.
- N01 (locator "FGV lines 80–85") — not repaired: line 392 unchanged. Raised again as N01.
- Seeded sample: none of the fifteen sampled targets (§§0.4, 0.5, 2.1, 3.3, 3.5, 4.4, 4.5, 5.2–5.4, 6.1, 6.3, 7.3, 7.6, 8.4) lies in the changed passage; §3.5 cites §12.7 and its citation was resolved again.

## Verified sound

| Statement | Instances | This roadmap's side | Supplier side | Result |
|---|---|---|---|---|
| Scope sentence on IntegralIwasawaTheory §12.7 (line 942, changed) | p=3,m=1; p=5,m=3; p=691,m=11; p=5,m=9 (excluded) | "odd p, odd 1≤m<p": m≤p−2, n=m+1 even, 2≤n≤p−1 | §12.7: p=3,n=2: v₃(−1/12)+1=0, num B₂=1. p=5,n=4: v₅(1/120)+1=0, num B₄=−1. p=691,n=12: v=1, 691∣num B₁₂. n=10>p−1: outside both ranges | same hypotheses, same conclusion |
| §3.5 Check and §8.6 route (cite the changed owner) | q=p=691,k=6; n_i=p−2 | need odd m<p only | `bernoulliNumerator_iff_H2_ne_zero`, even 2≤n≤p−1; n=p−1: v_p(B_(p−1))+1=0, H²=0, p∤numerator | covered |
| §5.1 CM reciprocity (C01) | E=ℚ(√−23), Φ identity, σ∣_H=Frob_𝔭, 𝔭∣2 | line 528: Art[X]=w⁻¹σw=Frob_𝔭 | σ(ℂ/O)=ℂ/𝔭⁻¹, X≅𝔭⁻¹, Art[X]=Frob_𝔭⁻¹; order 3 so they differ | inverted (untouched text) |

The rows for untouched statements stand as in the previous review, of `329dc8e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (line 942) | IntegralIwasawaTheory §12.7 | yes, at this head, last unit of Layer 12, "12.7 The rational field and Bernoulli numerators" | yes: the criterion for even 2≤n≤p−1, i.e. odd 1≤m<p | supplier on main, earlier in the merge order; §12.7's statement unchanged since `329dc8e` (a locator to Kolster 2009 was added) |
| Scope and ownership (line 942) | IntegralIwasawaTheory §§2.3, 7.4, 12.3 | yes, on main | sentence unchanged | |

- Source locators checked against the text: none new; the changed sentence carries no source locator.
- Supplier text opened: IntegralIwasawaTheory §12.7 at this head (statement, route, three Checks, recomputed above) and its consumer line naming §§3.5 and 8.6 of this roadmap; its `Suggested.lean` change since `329dc8e` alters no statement of §12.7.
- Cross-roadmap citations of the changed line resolved: 2 rows above, none missing.
- Automatic checks: every check passed; none set aside. Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged by this pull request.
- Record: against the merge base, 18 changed lines in the README, no heading, layer or Lean declaration removed, added or retitled. Nothing changes outside the pull request's own roadmap folders.
- The pull request's text against this head, for this roadmap: "IntegralIwasawaTheory | §4.6, §12.7 | … ArithmeticKTheoryPartII (§12.7)" holds (§§3.5, 8.6, the two Dependencies, the scope paragraph and the contract cite §12.7); the row keeping `cm-arbitrary-automorphism` declared holds (line 1026); "Nothing is changed in that roadmap for this point" holds (lines 528, 1026 as on main). Counts recomputed: 24 units in 11 suppliers, 8 consumer folders, 19 READMEs. No sentence contradicted, no change to this folder left unstated.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheoryPartII (on main; the third list is empty); the Bernoulli-numerator criterion is owned by IntegralIwasawaTheory §12.7 and cited here; nothing else shared. The open pull requests that also change this folder merge cleanly with this head.

Source independence: changed passages only; 1 changed passage compared with IntegralIwasawaTheory §12.7 and with no outside source (it cites none), none shared; largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Milne's statement of the main theorem of complex multiplication, which FGV cites for (6.3), was not opened; C01 rests on the classical elliptic case.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
