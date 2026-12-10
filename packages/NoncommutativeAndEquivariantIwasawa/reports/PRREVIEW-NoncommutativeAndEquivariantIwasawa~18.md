# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 83ee72f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 124 lines changed since `5eb64da`. The four findings of the previous review are settled: §§F.7, F.8 and F.10 are dropped in favour of OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14, §0.19 is restated for every compact `p`-adic analytic group with split semisimple Lie algebra at a very good prime with the passage to an open subgroup written out, and §0.17 is now derived from Venjakob's Theorem 3.21(i). I checked the new proofs against the sources at their locators and computed the instances below; nothing false was found. No finding, no small correction, one format note; nothing is left for a human to decide in this folder.

## N01 — In §0.19 the letter `L` is both the coefficient field and the Lie-algebra functor (lines 657–669)

`dim_L M`, `L(G)`, `L_H` and `L_G` stand within a few lines of one another. A different letter for one of them (say `Lie(G)`) would remove the clash.

## Questions for the author

- §F.9 still asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2` by the route of §F.5, whose upper bound rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Both are behind paywalls and I could not read them.

## Deferred findings

- D01 — resolved: §F.7 is dropped at this head; IntegralIwasawaTheoryPartII still cites it (its §2.2b and supplier contracts), which is for that folder's review.
- D02 — resolved: §F.8 is dropped at this head; IntegralIwasawaTheoryPartII still cites it, which is for that folder's review.
- D03 — resolved: §F.10 and its two list lines are dropped at this head; IntegralIwasawaTheoryPartII still cites it, which is for that folder's review.
- D04 — stands

## Previous findings

- R01 — repaired: §F.7 is removed, with its consumer sentence; the README has no other mention of it (D01).
- R02 — repaired: §F.8 is removed; §F.9 no longer states the reversed family and its Needs line no longer lists §F.8 (D02).
- R03 — repaired: "Let `G` be compact `p`-adic analytic of dimension `d` whose Lie algebra `L(G)` … is split semisimple over `ℚ_p`, and let `p` be very good for its root system", with a five-step proof. See the note below the table: the earlier reading of §10.12 was mistaken.
- R04 — repaired: §F.10 is removed, with the consumer sentence and the LFunctions Layer 5 entry (D03).
- C01 — repaired: "Source: Venjakob 2002, Remark 3.4, p. 10, and §3.3, Definition 3.19 and Theorem 3.21(i), p. 16", with a four-step proof.
- C02 — not repaired: deferred (D04).
- C03 — repaired: the Tau Ceti paragraph now names the three PBW declarations and `UniversalEnvelopingAlgebra.antipodeEquiv` with their files; the declarations of §§F.7 and F.10 went with those sections.
- C04 — repaired: the description's table gives "§§0.16–0.19, §1.15, §F.9", counts 24 units in 11 suppliers, and says that §§F.7, F.8 and F.10 are not added and why.
- C05 — repaired: "PadicFamilies §5.15 takes its data `u`, `ω`, `ε`, `𝔠_p` and `χ` and the families … from §F.9".
- N01 — repaired: §F.7 is removed.
- N02 — repaired: `continuous_subtypeVal` at line 131; the file elaborates with `sorry` warnings only.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §0.17, proof steps 1–3 (sampled) | `𝔤=0`; `𝔤=k`; 2-dim `[x,y]=y` in characteristic `p` | `U=k`, Krull dim `0`; `U=k[x]`, `Ext¹(k[x]/(x),U)=k`, grade `1`; `gr=k[x,y]` in every characteristic; `Σ_(−1)=0` gives discrete topology | Holds; Venjakob Def. 3.19, Thm 3.21(i) apply |
| §0.17, step 4 (antipode) | `φ(x)=−x` as anti-homomorphism; characteristic `2` | `φ(xy−yx)=yx−xy=−[x,y]=φ([x,y])`; in characteristic `2`, `−x=x` and `yx−xy=[x,y]` | Holds; `U≅U^op` |
| §0.19 theorem | `d=0` (finite `G`); named case; `SL₂(ℤ_3)` | `L[G]` semisimple: `j=0`, `δ=0`, all modules finite-dimensional; `L_G=p·sl₂(ℤ_p)^m`, `n=0`; `3∤2` so `3` very good for `A₁` | Holds |
| §0.19 step 1 | `L/ℚ_p` finite, `M` over `A_G` | Ardakov–Wadsley §2.6 Lemma, last clause: `d_A(N)=d_(A′)(N)` by restriction; inj. dim `=` gl. dim `=d` for both | Holds |
| §0.19 Check, torsion in `SL₂(ℤ_3)` | `g=((0,−1),(1,−1))` | trace `−1`, det `1`; `g²=((−1,1),(−1,0))`, `g³=I`; `|SL₂(𝔽₃)|=24` | Holds |
| §0.19 Check, range of `n` | `p·sl₂=p^(n+1)sl₂` | true for `n=0`, false for `n≥1`; `2` not very good for `A₁` (`2∣1+1`) | Holds |
| §0.19 very good primes | `A_n`, `B`–`D`, `E₆`–`G₂`, `E₈` | `p∤n+1`; `p≠2`; `p∉{2,3}`; `p∉{2,3,5}`: good and no component `A_(mp−1)` (Ardakov–Wadsley §6.8) | Matches |
| §F.9 after the cut | constants `2^(−d)L_p(χω,1−k)` | `χ`, `ω∘N` totally odd, so `χω` even: a branch of IntegralIwasawaTheory §6.3; no remaining use of §F.8 | Needs line correct |
| §1.15 | `rk_R` in place of the code-font name | statement and Checks unchanged: `2=1+1`, `1=1+0` | No mathematical change |

The rows for untouched statements stand as in the previous review, of `5eb64da`.

Note on R03. The earlier finding read Ardakov–Wadsley §10.12 as requiring `m > 0`, which would exclude first congruence kernels. The extraction read then prints every `⩾` as `>` (it has no `⩾` at all; `ardakov-wadsley` line 3647 has `d > 1` deduced from "`d = 0` iff finite-dimensional", and line 3637 prints the main bound as `d(M)>r`). §10.12 therefore allows `m ≥ 0`, as step 5 and the last Check of §0.19 say, and the named case meets it with `H=G`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §F.9 | IntegralIwasawaTheory §6.3 | yes, at this head | yes: Deligne–Ribet function of an even branch | branch `χω` |
| §F.9 | IntegralIwasawaTheory §9.3 | yes, at this head | yes: Hasse lift of even weight divisible by `(p−1)p^N` | unchanged |

- Source locators checked against the text: 8. Venjakob 2002: Remark 3.4 (p. 10), §3.3, Definition 3.19 and Theorem 3.21(i) (p. 16). Ardakov–Wadsley: §2.5 Definition (p. 9), §2.6 Lemma (p. 10), §10.12 and Lemma 10.13 (p. 77), proof of Theorem A (p. 78), §6.8 (very good primes); Theorem A's statement in §1.2.
- Library declarations opened at the pin: `UniversalEnvelopingAlgebra.antipodeEquiv` (Tau Ceti, Algebra/Lie/UniversalEnveloping/Antipode, root namespace as cited), `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv` (Algebra/Lie/UniversalEnveloping/PBW/Injective).
- Cross-roadmap citations resolved: IntegralIwasawaTheory §§6.3, 9.3; consumers PadicFamilies §5.15 (Needs line cites §F.9) and IntegralIwasawaTheoryPartII §§2.2, 2.2b, 2.3 (cite §F.9); ModpRepresentationsOfGL2OverLocalFields §§4.2, 4.4 and ArithmeticLocallySymmetricSpacesPartII §§1.3, 2.7 cite §§0.16, 0.17, 0.19, 1.15, all present.
- Record against the merge base: no heading removed or retitled against `main`; six added (§§0.16–0.19, 1.15, F.9); the three dropped sections were never on `main`. No file outside the pull request's own roadmap folders is changed.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` warnings only. No statement changed, so the elaborated signatures stand as in the previous review.
- Pull request text against this head: the table of units, the counts, the notes on sourced statements and on hypotheses, and the sentence on `continuous_subtypeVal` agree with the head.

Overlap check: read IntegralIwasawaTheoryPartII and PadicFamilies §5.15 (consumers of §F.9), IntegralIwasawaTheory §§6.3, 9.3 (owner of the Deligne–Ribet function and the Hasse lift), and searched SelmerIwasawaCohomology and every roadmap on `main` and at the open heads for Auslander regularity of enveloping algebras, canonical dimension and skew rank: this roadmap is the only owner of §§0.17 and 0.19; the Ore-domain rank on `O[[U]]` is shared with CompletedCohomologyPartII §F.5 (D04). With §§F.7, F.8 and F.10 gone, the weight-one spaces and Eisenstein series have their owners on `main` only.

Source independence: changed passages only. 5 passages compared with 2 sources (Venjakob 2002; Ardakov–Wadsley); none shares wording beyond what the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §F.9 is the Hilbert Hida families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- The existence of the open uniform subgroup of step 2 of §0.19 is asserted, not proved, in the proof of Theorem A; the README says it rests on that source.

## Source issues

- none

## For the human reviewers

- none
