# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 5eb64da)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 198 changed lines since `9c39f15`. I checked the nine added sections (§§0.16–0.19, 1.15, F.7–F.10) and the eight added list lines against their sources, the cited roadmaps and the pinned libraries. The mathematics of the two new units, §§F.9 and F.10, computes correctly on every instance I tried, but four findings block. The three findings of the previous review are not repaired: the text of §§F.7, F.8 and 0.19 is unchanged. The fourth is new: §F.10 states the weight-one Eisenstein series that OrdinaryAutomorphicFormsAndModularityLifting §2.14(a) now states on `main`. Five small corrections and two format notes do not block; nothing is left for a human to decide.

## R01 (P2) — §F.7 is a second owner of the parallel-weight-one Hilbert spaces and their products (not repaired; `main` now has a third statement)

Not repaired since the previous review: lines 2588–2599 are unchanged. The weight-one form spaces now have three specifications with no comparison that the other two accept, so an implementer cannot tell which carrier the consumers mean.

- HilbertModularForms §2.3, on `main`, opens "For nonparallel k, and for the parallel weights below two, extend the supplied form spaces as follows", and defines the spaces and their multiplication for `[F:ℚ] ≥ 2`. Its Scope takes this roadmap's carriers only "on the common domain k≥2".
- OrdinaryAutomorphicFormsAndModularityLifting §2.13 reached `main` after this head was pushed. It defines `M_k(𝔫)`, `M_k(𝔫, ψ)`, the cusp forms, the normalized coefficients and standard constants and the operators `T_𝔮`, `U_𝔮` for every `k ≥ 1`, and says "This unit states them in weight one, which NoncommutativeAndEquivariantIwasawa §F.5 does not treat".
- §F.7 (line 2588) constructs the same spaces at `k=1` for every totally real `F`, and line 2599 says the overlapping case "uses the present carriers". Neither of the other two roadmaps takes them from here.

Two repairs are possible:

- **Narrow §F.7** to what the other two lack: the rational structure and the two integral lattices at `k=1`, and the products with their expansions. IntegralIwasawaTheoryPartII comes after both roadmaps in the merge order, so it can cite OrdinaryAutomorphicFormsAndModularityLifting §2.13 for the analytic spaces and operators.
- **Keep §F.7 as the owner.** This roadmap comes first, so that is allowed. Then, in this pull request, OrdinaryAutomorphicFormsAndModularityLifting §2.13 takes weight one from §F.7 as it takes `k ≥ 2` from §F.5. HilbertModularForms §2.3 is outside this pull request, so the sentence at line 2599 must then say only what that roadmap does.

## R02 (P2) — Items 1 and 4 of §F.8 state Eisenstein series that OrdinaryAutomorphicFormsAndModularityLifting owns (not repaired)

Not repaired since the previous review: lines 2613–2618 are unchanged. The classical series `E_k(χ, ω^(1−k))` has two owners citing the same source, and that roadmap's supplier paragraph on `main` still says "Neither roadmap states a two-character series `E_n(φ₁, φ₂)` with `φ₁ ≠ 1`", which this change makes false.

OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) states the two-character series for parallel weight `n ≥ 2` with the coefficients and constants of item 1 and the same locator (Dasgupta–Darmon–Pollack, Proposition 2.1, (48)–(49), p. 459). Its §2.14, now on `main`, states the series for every `k ≥ 1`, with the Hecke eigenvalues in (b) and the weight-one constants in (a). Item 4's form `E_1(1, χ_S)` is a case of §2.14(a). This roadmap comes earlier in the merge order, so §F.8 cannot cite either section.

Two repairs are possible:

- **Move the reversed family** to IntegralIwasawaTheoryPartII, its only consumer. That roadmap comes after OrdinaryAutomorphicFormsAndModularityLifting and can cite §§2.12(a) and 2.14 for the classical members at every weight. Item 2 of §F.9 moves with it.
- **Own the series here**, in a unit of its own in §2.14's generality, and in this pull request change §§2.12(a) and 2.14 and the supplier paragraph so that they take the series from here.

## R03 (P2) — §0.19 states its criterion for the first congruence kernel, a group the lemma it cites excludes (not repaired)

Not repaired since the previous review: lines 650–654 are unchanged. §0.19 says the criterion "rests on that source and is not derived here", but Lemma 10.13 does not cover the group in the statement, so the theorem as written has no support.

Ardakov–Wadsley, §10.12 (p. 77 of the author preprint), sets the standing assumptions of Lemma 10.13: `p^(m+1)𝔤 = R ⊗ L_G` "for some integer m > 0", the algebraic group semisimple, and `p` very good. So the lemma is for the `(m+1)`-st congruence kernel with `m+1 ≥ 2`. For `G = ∏ ker(SL₂(ℤ_p) → SL₂(𝔽_p))` the Lie lattice is `p·sl₂(ℤ_p)^m`, which is the excluded case. Ardakov–Wadsley reach other groups only in the proof of Theorem A (p. 78), by restricting to an open subgroup that meets §10.12.

The smallest change adds that step:

- restrict to `H = ∏ ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`, which meets §10.12, since an odd `p` is very good for `SL₂`;
- restriction to an open subgroup changes neither the grade (the finite-index comparison of §F.1) nor the dimension `3m`, so `δ` is unchanged, and neither is finite-dimensionality.

§F.1 is already on the Needs line. With that step the criterion holds for every compact `p`-adic analytic group whose Lie algebra is split semisimple and for which `p` is very good; would you state it that way, with the consumer's group as one case?

## R04 (P2) — §F.10 states the weight-one series that OrdinaryAutomorphicFormsAndModularityLifting §2.14(a) states on `main`

The same form now has two statements, and the one on `main` takes precedence over one that a pull request adds. §2.14(a) reached `main` after this head was pushed, so the duplication is no fault of the writing, but it has to be settled before the merge.

§2.14(a) gives, for every totally real `F` and `k ≥ 1`, a form `E_k(φ₁, φ₂) ∈ M_k(𝔞𝔟)` with coefficients `Σ_{𝔯|𝔪} φ₁(𝔪𝔯⁻¹)φ₂(𝔯)N𝔯^{k−1}`. For `k = 1` and `φ₁ = 1` it gives the constants `2^{−d}L(F, 0, φ₂)` when `𝔟 ≠ 𝒪_F` and `2^{−d}(L(F, 0, φ₂) + φ₂(t_λ)⁻¹L(F, 0, φ₂⁻¹))` when `𝔟 = 𝒪_F`. These are the coefficients and the two constant formulas of §F.10 (line 2649). §2.14 asks that the part of the modulus outside the conductor be squarefree and prime to the conductor. That loses nothing: every imprimitive character is, as a function on ideals, one with such a modulus, and the consumer's moduli `𝔫·lcm(𝔣_p, ∏_{𝔮∈J}𝔮)` have that shape.

The smallest repair is to drop §F.10 with its two list lines (the sentence on §F.10 at line 4602 and the LFunctions entry at line 4655) and let IntegralIwasawaTheoryPartII §§2.2, 2.2b and 2.5a cite OrdinaryAutomorphicFormsAndModularityLifting §2.14(a), which that roadmap may do. The comparison with Tau Ceti's weight-one series over `ℚ` can go with the citation. If R02 is repaired by owning the Eisenstein series here, §F.10 stays and §2.14(a) takes its weight-one case from it.

## C01 — The source cited for §0.17 only uses the theorem, and a locator this README already gives proves it

Unchanged since the previous review (line 612). BHHMS23, proof of Theorem 5.3.4, p. 54, gets the Auslander regularity of an enveloping algebra in one line by citing Li–van Oystaeyen, so "rest on that source" points at a citation of a citation.

Venjakob 2002, Theorem 3.21(i), pp. 16–17, which §0.5 already cites, is stated for ℤ-indexed filtrations with the closure condition of Definition 3.19. The PBW filtration is discrete, so the closure condition holds, and its graded ring `Sym_k(𝔤)` is commutative regular noetherian. Would you give that route and add Venjakob 2002 to the Source line, keeping BHHMS23 as the place where the statement is used?

## C02 — CompletedCohomologyPartII §F.5 already defines the rank of §1.15 on the Iwasawa algebra of a torsion-free uniform group

Unchanged since the previous review. CompletedCohomologyPartII §F.5, on `main`, defines the rank of a finitely generated `Λ_U`-module as the dimension of its localization over the Ore division ring of `O[[U]]`. That is the skew rank of §1.15 for `R = O[[U]]`. This roadmap comes first and states the rank for every left noetherian domain, so it is the natural owner; would a follow-up let that section take the definition from §1.15?

## C03 — "From Tau Ceti at the pin" names none of the declarations the new sections use

The paragraph at line 4661 lists what the roadmap takes from Tau Ceti, but not the PBW declarations of §0.17, the `TauCeti.HilbertModularForm` declarations of §F.7, or `TauCeti.EisensteinSeries.normalizedCharE1MF` and `TauCeti.EisensteinSeries.qExpansion_normalizedCharE1MF_coeff` of §F.10. The last two are also missing from the Needs line of §F.10 (line 2653), although its statement compares with them. One sentence in the paragraph, and the two names on the Needs line, would close this.

## C04 — The description was written for the earlier head and does not mention §§F.9 and F.10

A reader of the description does not learn that this folder gained two more units, and is told the opposite of what the head does. Three places:

- The table of new units gives this roadmap "§§0.16–0.19, §1.15, §F.7, §F.8". The head also adds §§F.9 and F.10, so the title's "19" and the count "23 new units in 9 supplier roadmaps" are out of date as well.
- "§F.8 is for odd `p`, … IntegralIwasawaTheoryPartII … keeps its two coefficient-family gaps for `p = 2` and for characters ramified above `p`", and, in the table of declarations not closed, "NoncommutativeAndEquivariantIwasawa §F.5 defines the families only for odd `p` and conductor prime to `p`; these two wait". At this head §F.9 states those families and IntegralIwasawaTheoryPartII cites it.
- The note on statements resting on a source names only §F.8's weight-one member for this folder. The same holds for the reverse inequality of §0.16, all of §0.17, the residual case of §0.18, the criterion of §0.19, item 1 of §F.8, the families of §F.9 and the series of §F.10.

## C05 — The consumer list does not name PadicFamilies §5.15, which uses §F.9

PadicFamilies §5.15, added by this pull request, takes its data and its families `M(𝔫, χ)`, `M′(𝔫, χ)` and `S(𝔫, χ)` "as in NoncommutativeAndEquivariantIwasawa §F.9". The list of downstream consumers (lines 4598–4604) names only IntegralIwasawaTheoryPartII for §F.9. A sentence for PadicFamilies §5.15 would complete it.

## N01 — §F.7 writes `hilbertForms`, `hilbertCuspForms`, `hilbertQExpansion` and `hilbertForms.mul` in code font (lines 2588, 2590)

§F.5 writes the first three as prose and `Suggested.lean` declares none of the four. Written as prose they read as proposed names. Unchanged since the previous review.

## N02 — Untouched text: `Suggested.lean`, line 131, uses the deprecated `continuous_subtype_val`

The file elaborates, with a deprecation warning beside the `sorry` warnings. `continuous_subtypeVal` replaces it.

## Questions for the author

- §F.9 asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2`, by "the route of §§F.5 and F.8". The upper bound in §F.5 rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Dasgupta–Kakde–Ventullo, §3.1, only recall the families, and I could not read Hida or Wiles (both behind paywalls).

## Previous findings

- R01 of the previous review (§F.7 and HilbertModularForms §2.3): not repaired; raised again as R01, with the section `main` has gained.
- R02 (item 1 of §F.8 and OrdinaryAutomorphicFormsAndModularityLifting §2.12(a)): not repaired; raised again as R02.
- R03 (§0.19 and Ardakov–Wadsley §10.12): not repaired; raised again as R03.
- C01, C02 and N01 are unchanged and repeated. C03 is kept for the Tau Ceti paragraph only: its claim that the supplier contracts name no IntegralIwasawaTheory section was wrong, since the entry at line 4641 names §§6.0–6.3 and 9.3. C04 is folded into the new C04.
- The previous question, whether Dasgupta–Darmon–Pollack allow an imprimitive modulus, is settled: their §2.2, p. 458, takes both characters "possibly imprimitive", and reads `L` with the Euler factors at the modulus removed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.9 level at `p=2` | `F=ℚ`, `χ=χ₋₇`, `k=2` | `χ₋₇(2)=1`; `χω=χ₋₇χ₋₄=χ₂₈`, conductor `28=7·4`; not defined mod `14` | Holds; level `𝔫·4`, not `𝔫·2` |
| §F.9 item 1, `T₃`-eigenvalue | same, `𝔩=3` | `⟨3⟩=3/ω(3)=−3`; `1+χ₋₇(3)⟨3⟩=1+3=4`; classical `1+χ₂₈(3)·3=4`; with trivial `ω`: `−2` | Holds |
| §F.9 item 1, ramified `χ` | `F=ℚ`, `p=3`, `χ=ω⁻¹`, `k=2` | `(3E₂(3z)−E₂(z))/24`: constant `2/24=1/12`; `2⁻¹(1−3)ζ(−1)=1/12`; `c(n)=σ(n)−3σ(n/3)=Σ_(3∤d)d` | Holds |
| §F.9 item 1, `U_𝔮` for `𝔮|𝔫𝔣_p` | `χ(𝔮)=0` | divisors `𝔯` of `𝔮𝔞` with `χ(𝔯)≠0` are those of `𝔞`: `c(𝔮𝔞)=c(𝔞)` | Eigenvalue `1` holds |
| §F.9 item 2, reversed family at `p=2` | `F=ℚ`, `χ=χ₋₇`, `k=2`, `n=2,3` | family `c(3)=χ₋₇(3)+⟨3⟩=−4`; `E₂(χ₋₇,χ₋₄)`: `−1+(−1)·3=−4`; `c(2)=χ₋₇(2)=1` | Holds |
| §F.9 parity and Hasse lift | `χ` odd, `ω∘N` odd; `w=(p−1)p^N`, `p=2` | `χω^(1−k)` has sign `(−1)^k`; `w=2^N` even, `ω^w=1` | Weight-compatible; IntegralIwasawaTheory §9.3 gives even `w` |
| §F.9 `ℒ` against IntegralIwasawaTheory §6.3 | `ψ=χ⁻¹ω`, `r=k` | `G(u^k−1)=H·L_S(1−k,χ⁻¹ω^(1−k))`; `T↦u(1+T)−1` sends `ν_k` to `u^k−1` | Holds; §6.3 is not restricted to odd `p` |
| §F.10 against Dasgupta–Darmon–Pollack (50) | `η_DDP=1` (`𝔞=1`), `ψ` of modulus `𝔟` | `𝔟≠1`: `2^(−n)L(ψ,0)`; `𝔟=1`: `2^(−n)(L(ψ,0)+ψ⁻¹(t_λ)L(ψ⁻¹,0))` | Both cases of §F.10 match |
| §F.10 Check, `χ₄` | moduli `4` and `12` | `θ²/4`: `1,1,0,1,2`, constant `1/4`; modulus `12`: `a(n)+a(n/3)`, `c(3)=1`, constant `1/4+1/4=1/2=2⁻¹·½·(1−χ₄(3))` | Holds |
| §F.10 Check, modulus one | `F=ℚ(√3)`, `η` of `F(i)/F` | `disc ℚ(ζ₁₂)=144=12²`; `L(η,0)=½·⅓=1/6`; constants `¼·⅙·(1+η(𝔱_λ))=1/12, 0`; one-term `1/24` | Holds |
| §F.10 against item 4 of §F.8 | `η=χ_S`, `χ(𝔮)=1` | `L_𝔟(χ,0)=L(χ,0)∏(1−χ(𝔮))=0` | Zero constants agree |
| §F.10 against Tau Ceti over `ℚ` | `ψ=1` mod `1`, `φ=η` primitive mod `N` | coefficient `twistedDivisorSum 0 1 η n=Σ_(d|n)η(d)`; constant `−B_(1,η)/2=L(η,0)/2` | Agrees |
| §F.10 against OrdinaryAutomorphicFormsAndModularityLifting §2.14(a) | `k=1`, `φ₁=1` | same coefficients; same constants for `𝔟≠1` and `𝔟=1` | Duplicate: R04 |
| §0.19 (finding R03) | `G=∏ker` mod `p`; `H=∏ker` mod `p²` | `L_G=p·sl₂(ℤ_p)^m`: `m_AW=0`, excluded; `H`: `m_AW=1`, allowed | Not repaired |
| §0.18 (sampled) | Emerton–Paškūnas §2.5, p. 349; Ardakov–Brown §4.3 (arXiv v1) | torsion-free `K` is pro-`p`, `k[[K]]` and `O[[K]]` domains; domain iff torsion-free | Locators correct |
| §§0.16, 0.17, 1.15, F.7, F.8 | text unchanged since the previous review | rows of that review stand: grades `1,1,2`; `k[x]`; ranks `2=1+1`; `θ²`, `θ⁴`; `c(3)=80` | No change |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §F.9 | IntegralIwasawaTheory §6.3 | yes, `deligneRibet_characterNumerator` | yes: even `ψ`, every `p` | branch `χ⁻¹ω` is even |
| §F.9 | IntegralIwasawaTheory §9.3 | yes, `hilbertHasseLift` | yes: every prime, even `w` divisible by `(p−1)p^N₀` | `N₀≥1` at `2` |
| §F.10 | LFunctions Layer 5 | yes, on `main` | yes: `heckeLFunctionC` continued to the plane, Euler corrections for a larger modulus | |
| §F.8 | IntegralIwasawaTheory §6.3 | yes | yes | unchanged |
| §F.8 (remark) | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | owns the series itself | R02 |
| §F.7 (remark) | HilbertModularForms §2.3 | yes | owns weight below two itself | R01 |

- Downstream use: IntegralIwasawaTheoryPartII §2.2b product `E_1(1, χ_J)·ℋ^♭`, 4 clauses: weight-one form `E_1(1, χ_J)` → §F.10 (also OrdinaryAutomorphicFormsAndModularityLifting §2.14(a): R04); its space → §F.7 (R01); product and constants → §F.7; family `ℋ` of character `ω⁻¹`, including `p=2` → §F.9.
- Downstream use: PadicFamilies §5.15 Hida families at `p=2` and ramified `χ`, 3 clauses: data `u`, `ω`, `𝔠_p`, `χ` → §F.9; families `M`, `M′`, `S` and Hecke images → §F.9; statements of its §§5.10–5.13 → its own.
- Source locators checked against the text this round: 9. Dasgupta–Darmon–Pollack §2.1 (47), p. 458; §2.2, p. 458; Proposition 2.1, (48)–(51), p. 459. Dasgupta–Kakde–Ventullo §3.1, (25)–(27), pp. 846–847, and footnote 6; (28)–(30), pp. 848–849 (published version). Ardakov–Wadsley §§10.12–10.13, p. 77; Theorem A proof, p. 78. Emerton–Paškūnas §2.5, p. 349. Ardakov–Brown §4.3.
- Library declarations opened at the pin: `TauCeti.EisensteinSeries.normalizedCharE1MF`, `qExpansion_normalizedCharE1MF_coeff` and `qExpansion_normalizedCharE1MF_coeff_zero` (NumberTheory/ModularForms/EisensteinSeries/WeightOne), `DirichletCharacter.twistedDivisorSum` (NumberTheory/ArithmeticFunction/TwistedDivisorSum). They need `φ` primitive and `u·v ∣ N`, which §F.10 states.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §§6.3, 9.3 (at this head); LFunctions Layer 5; OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14 and its supplier paragraph (on `main`); HilbertModularForms §2.3 and Scope (on `main`); CompletedCohomologyPartII §F.5. Consumer uses matching the added sentence at line 4602: IntegralIwasawaTheoryPartII §§2.2, 2.2b, 2.3 cite §F.9 and §§2.2, 2.2b, 2.5a cite §F.10.
- Record against the merge base: no layer or heading removed or retitled; nine headings added; numbering of existing units untouched; `Suggested.lean` unchanged. No file outside the pull request's own roadmap folders is changed.
- Automatic checks: one failure, the deprecation warning in untouched text (N02). Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` warnings and the one deprecation warning (line 131); no error.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and IntegralIwasawaTheoryPartII (the closest lists), and, for the new sections, OrdinaryAutomorphicFormsAndModularityLifting, HilbertModularForms, PadicFamilies and CompletedCohomologyPartII.
- SelmerIwasawaCohomology shares nothing with the new sections.
- IntegralIwasawaTheory owns the Deligne–Ribet function and the Hasse lift that §§F.8 and F.9 cite.
- IntegralIwasawaTheoryPartII and PadicFamilies §5.15 consume §F.9; no other roadmap states Hilbert coefficient families at `p=2` or for characters ramified above `p`, so §F.9 is the owner.
- Parallel-weight-one spaces: HilbertModularForms §2.3 and OrdinaryAutomorphicFormsAndModularityLifting §2.13 (R01).
- Two-character and weight-one Eisenstein series: OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.14 (R02, R04).
- The Ore-domain rank on `O[[U]]`: CompletedCohomologyPartII §F.5; the general owner is §1.15 here (C02).
- No open pull request drops an id this README cites; the seven that also change this roadmap conflict only in other folders, and the description's shared-folder order covers them.

Source independence: changed passages only. I compared 7 passages with 5 sources (Dasgupta–Darmon–Pollack, Dasgupta–Kakde–Ventullo, Ardakov–Wadsley, Emerton–Paškūnas, Ardakov–Brown); none shares wording beyond formulas the mathematics forces. The largest share of the added locators is Dasgupta–Darmon–Pollack, 5 of about 18, now read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §§F.7–F.10 are the weight-one forms and Eisenstein families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018), after Dasgupta–Darmon–Pollack (2011). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- Deligne–Ribet, §5, (5.1)–(5.7), pp. 259–262: Inventiones, paywalled.
- Ardakov–Brown, the printed page number 10 of §4.3: I checked the section and its theorem in arXiv v1, not the page number.

## Source issues

- **Misprint** in Dasgupta–Kakde–Ventullo at §3.1, footnote 6, p. 847: the source says the modulus-one constants of the weight-one series in terms of a character written `χ`; it should be the character `η` of the series; affects nothing.
- **Error** in Dasgupta–Kakde–Ventullo at §3.1, p. 847: the source says the weight-`k` specializations have level `𝔫p` for every prime `p`; it should be a level divisible by `4` when `p = 2`, since `ω` then has conductor `4`; affects nothing.

## For the human reviewers

- none
