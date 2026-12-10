# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 329dc8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 166 changed lines since `9c39f15`. I checked the seven added sections (§§0.16–0.19, 1.15, F.7, F.8) and the seven added list lines against their sources, the cited roadmaps and the pinned libraries; every added statement computes correctly on the instances I tried, but three findings block. §F.7 and item 1 of §F.8 restate objects that HilbertModularForms §2.3 (parallel-weight-one spaces and their products) and OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) (the two-character Eisenstein series) already own, and the Ardakov–Wadsley lemma behind §0.19 excludes the group §0.19 states it for. Four small corrections and two format notes do not block; for the human reviewers, Dasgupta–Darmon–Pollack, the most-cited source in the added sections, could not be read.

## R01 (P2) — §F.7 creates a second owner of the parallel-weight-one Hilbert spaces and their products, and what it says about the overlap does not match HilbertModularForms

The weight-one form spaces and the multiplication of parallel-weight forms over a totally real field of degree at least two now have two specifications, with no comparison between them. An implementer can't tell which carrier the consumers mean.

HilbertModularForms is on `main` and assumes `[F:ℚ] ≥ 2` throughout. Its §2.3 opens: "For nonparallel k, and for the parallel weights below two, extend the supplied form spaces as follows". It then defines `M_k(Γ)` together with the multiplication `M_k(Γ) × M_{k'}(Γ) → M_{k+k'}(Γ)`, and its §2.4 gives normalized coefficients in every weight. Its Scope takes §F.5's carriers only "on the common domain k≥2". At line 2588, §F.7 constructs the same spaces at `k=1` for every totally real `F`, and at line 2590 it adds the product for all `k, k′ ≥ 1`. Line 2599 then says the overlapping case "uses the present carriers and pointwise multiplication", but HilbertModularForms does not take them from here.

There are two ways to repair this:

- **Keep §F.7 as the owner.** The merge order allows it, since this roadmap comes first. In this pull request, change HilbertModularForms §2.3 and its Scope so that they take parallel weight one, and the products of parallel-weight forms, from §F.7, just as they already take `k ≥ 2` from §F.5.
- **Narrow §F.7.** Keep only what HilbertModularForms lacks: the integral lattices, the standard constants and the ideal-coefficient dictionary at `k=1`, and the case `F=ℚ`. IntegralIwasawaTheoryPartII comes after HilbertModularForms, so it can cite §2.3 there for the analytic spaces and the product.

Either way, the sentence at line 2599 should then describe what HilbertModularForms actually does.

## R02 (P2) — Item 1 of §F.8 states the two-character Hilbert Eisenstein series that OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) owns, and makes that roadmap's supplier paragraph untrue

The classical series `E_k(χ, ω^(1−k))` now has two owners citing the same source. OrdinaryAutomorphicFormsAndModularityLifting is on `main`, and its section "From IntegralIwasawaTheory and NoncommutativeAndEquivariantIwasawa" still says "Neither roadmap states a two-character series `E_n(φ₁, φ₂)` with `φ₁ ≠ 1`". That sentence becomes false the moment this change merges.

That roadmap's §2.12(a) names the two-character series `E_n(φ₁, φ₂)` as one of three Eisenstein targets "which no earlier roadmap states". It covers parallel weight `n ≥ 2`, with coefficients `Σ_{𝔯|𝔪} φ₁(𝔪𝔯⁻¹)φ₂(𝔯)N𝔯^(n−1)` and constants `2^(−d)φ₁(t_i)⁻¹L(1−n, φ₁⁻¹φ₂)` or `0`, and cites Dasgupta–Darmon–Pollack, Proposition 2.1, (48)–(49), p. 459. Item 1 of §F.8 (line 2613) states this series for `(φ₁, φ₂) = (χ, ω^(1−k))` and every `k ≥ 2`, with the same coefficients, constants and locator, and the paragraph at line 2618 says so itself. This roadmap comes earlier in the merge order, so §F.8 cannot cite §2.12(a).

There are two ways to repair this:

- **Own the series here.** State the two-character series in a unit of its own, in §2.12(a)'s generality, and cite that unit from item 1. In this pull request, change §2.12(a) and the supplier paragraph above so that they take the series from here.
- **Move the family.** State the reversed family in IntegralIwasawaTheoryPartII, its only consumer. That roadmap comes after OrdinaryAutomorphicFormsAndModularityLifting, so it can cite §2.12(a) for the classical members.

Item 4's weight-one series `E_1(1, χ_S)` is a case of what IntegralIwasawaTheoryPartII still asks of OrdinaryAutomorphicFormsAndModularityLifting in weight one, so whichever roadmap owns the series should also take that case.

## R03 (P2) — §0.19 states its canonical-dimension criterion for the first congruence kernel, a group the lemma it rests on excludes

§0.19 says the criterion "rests on that source and is not derived here", but the cited lemma does not cover the group in the statement. As written, the theorem therefore has no support. Its group is also the consumer's rather than the source's.

Ardakov–Wadsley, §10.12 (p. 77 of the author preprint), sets the standing assumptions of Lemma 10.13:

- the uniform group satisfies `p^(m+1)𝔤 = R ⊗ L_G` "for some integer m > 0", so it is the `(m+1)`-st congruence kernel with `m+1 ≥ 2`;
- the algebraic group is semisimple;
- `p` is very good.

§10.13 also uses the fact that the associated graded ring is polynomial. For `G = ∏ ker(SL₂(ℤ_p) → SL₂(𝔽_p))` we have `L_G = p·sl₂(ℤ_p)^m`, so `m = 0`. This `G` is not extra-powerful: modulo `p³`, the commutator of `1+pX` and `1+pY` is `1+p²[X,Y]`. Ardakov–Wadsley reach other groups only in the proof of Theorem A (p. 78), by passing to an open subgroup that meets §10.12 and using the fact that canonical dimension is unchanged under restriction.

The smallest change is to add that step:

- restrict to `H = ∏ ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`, which meets §10.12 with `m = 1`, since an odd `p` is very good for `SL₂`;
- restriction to an open subgroup changes neither the grade (the finite-index comparison of §F.1, with §0.12, step 3) nor the dimension `3m`, so `δ` is unchanged, and neither is finite-dimensionality.

§F.1 is already on the Needs line. With that step the criterion holds in Ardakov–Wadsley's generality: for every compact `p`-adic analytic `G` whose Lie algebra is split semisimple and for which `p` is very good (Lemma 10.13 together with the proof of Theorem A). Would you state it that way, with the consumer's group as one case?

## C01 — The source cited for §0.17 only uses the theorem, and a locator this README already gives proves it

BHHMS23, proof of Theorem 5.3.4, p. 54, gets the Auslander regularity of the graded Iwahori algebra in one line, by citing Li–van Oystaeyen, *Zariskian Filtrations*, §III.2.4.4, on the grounds that the ring is an enveloping algebra. It proves nothing about `U_k(𝔤)` for a general field and Lie algebra, so "rest on that source" (line 612) sends the reader to a citation of a citation.

Venjakob 2002, Theorem 3.21(i), pp. 16–17, which §0.5 already cites, is stated for increasing ℤ-indexed filtrations that satisfy the closure condition of Definition 3.19. For the PBW filtration `Σ_(−1) = 0`, so the filtration topology is discrete and the closure condition holds trivially. Its graded ring `Sym_k(𝔤)` is a commutative regular noetherian ring of finite global dimension, hence Auslander regular. Would you give that route and add Venjakob 2002 to the Source line? You could keep BHHMS23 as the place where the statement is used. The sentence saying §0.5's transfer does not apply remains true of §0.5 as it is stated.

## C02 — CompletedCohomologyPartII §F.5 already defines the rank of §1.15 on the Iwasawa algebra of a torsion-free uniform group

CompletedCohomologyPartII §F.5, on `main`, defines the rank of a finitely generated `Λ_U`-module as the dimension of its localization over the Ore division ring of `Λ_U = O[[U]]`, and proves a rank-zero criterion for it. That is the skew rank of §1.15 for `R = O[[U]]`, so the object now has two definitions. This roadmap comes first and states the rank for every left noetherian domain, which makes it the natural owner. Would this pull request, or a follow-up, let CompletedCohomologyPartII §F.5 take the definition from §1.15 and keep only its grade criterion and its index formula?

## C03 — The supplier lists do not name what the new sections take from other roadmaps and libraries

- `## Exact supplier contracts` names no IntegralIwasawaTheory section, and the change adds none for §6.3, which §F.8 needs. The omission is older than this change, since §6.1 already uses §§6.0–6.3.
- The "From Tau Ceti at the pin" paragraph names neither the PBW declarations of §0.17 nor the `TauCeti.HilbertModularForm` slash and holomorphy declarations of §F.7.
- Layer 0's Dependencies do not name the PBW declarations.

One sentence in each list would close the gap.

## C04 — The description names only one statement of this folder that rests on a source without being derived

Under Notes for review, the description lists "NoncommutativeAndEquivariantIwasawa §F.8: the existence of the weight-one member of the reversed family". The following statements in this folder also rest on a cited source without being derived:

- the reverse inequality of §0.16 (Venjakob, Theorem 3.21);
- all of §0.17;
- the residual case of §0.18;
- the criterion of §0.19;
- the classical series of item 1 of §F.8.

Adding them to that note would show a reviewer what the new sections take on trust.

## N01 — §F.7 writes `hilbertForms`, `hilbertCuspForms`, `hilbertQExpansion` and `hilbertForms.mul` in code font (lines 2588, 2590)

§F.5 writes the first three as prose, and `Suggested.lean` declares none of the four. Write them as prose so that they read as proposed names.

## N02 — Untouched text: `Suggested.lean`, line 131, uses the deprecated `continuous_subtype_val`

The file elaborates, but with a deprecation warning beside the `sorry` warnings. Replace it with `continuous_subtypeVal`.

## Questions for the author

- Does Dasgupta–Darmon–Pollack, Proposition 2.1, state `E_k(η, ψ)` for a second character given with an imprimitive modulus? Items 1 and 4 of §F.8 use `ω^(1−k)` with modulus `∏_(𝔮|p)𝔮`, and `χ_S` with modulus `𝔫∏_(𝔮|p)𝔮`. Dasgupta–Kakde–Ventullo, §3.1 (arXiv v1, p. 14), allows an imprimitive modulus for `E_k(1, η)`, but I could not read Dasgupta–Darmon–Pollack, which is behind the Annals paywall.

## Previous findings

- The previous AI review of this folder, of another pull request, raised no finding, so there is no finding to account for. Its ten small corrections and two format notes concern §§F.6 and 7.15 and the supplier contracts. That pull request has since merged into `main`, and this change does not touch that text. I spot-checked four of them: the annihilator sentence of §F.6 still does not say "de Rham", the Kedlaya locator "§§6.1–6.5" is unchanged, "finite-coefficient local monodromy" remains in Ownership comparisons, and `blochKatoF` is still in code font. They are not repeated here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §0.16 `j_R(M)=j_(gr R)(gr M)` | `R=ℤ_p[[T]]`, `(p,T)`-adic; `M=R/(T)`, `R/(p)`, `R/(p,T)`, `0`, `R` | `gr M=𝔽_p[P]`, `𝔽_p[T]`, `𝔽_p`: graded grades `1,1,2`; Koszul over `R`: `1,1,2`; `0`: `∞=∞`; `R`: `0=0` | Holds; Venjakob Theorem 3.21(ii), p. 17, states the equality |
| §0.17 `U_k(𝔤)` Auslander regular | `𝔤=0`; `𝔤=kx`; `k=𝔽_p`, restricted quotient | `U=k`, gldim `0`; `U=k[x]`: `Hom(k,U)=0`, `Ext¹(k,U)=k`, `Hom(Ext¹,U)=0`; `k[x]/(x^p)` has infinite gldim (not `U`) | True; source only invokes it: C01 |
| §0.18 domain for torsion-free `H` | `H=ℤ_p`; `ℤ_p×ℤ/ℓ`; `C_p`; torsion-free ⇒ pro-`p` | `O[[T]]` domain; `e=ℓ⁻¹Σg`, `e(1−e)=0`; `(1−h)(1+…+h^(p−1))=0`; Sylow-`ℓ` of procyclic closure finite, so trivial | Holds; Ardakov–Brown §4.3, p. 10; Emerton–Paškūnas §2.5, p. 349 |
| §0.19 definition and criterion | `G=ℤ_p`, `M=A/(T)`; `G=∏ker` mod `p`, `m=1`: `M=ℚ_p`, `A`, `A/Af` | `ℤ_p`: `j=1`, `δ=0`, `dim=1`. `m=1`: `j(ℚ_p)=3`, `δ=0`; `δ(A)=3`; `δ(A/Af)=2`, infinite-dimensional | True, but Lemma 10.13 needs `m>0`, while this `G` has `m=0`: R03 |
| §1.15 skew rank | `R=ℚ_p[X,Y]`: `(X,Y)`, `ker=R(Y,−X)`, `R/(X,Y)`; `M₂(ℚ_p)` | ranks `1,1,0`: `2=1+1`, `1=1+0`; `E₁₁E₂₂=0` excludes `M₂` | Holds; Mathlib has rank–nullity only for commutative domains and division rings (TODO for Ore domains), so no duplicate |
| §F.7 weight one and products | `F=ℚ`: `θ²`, `T₅`; `θ⁴`; even `ψ` | `θ²`: `1,4,4,0,4,8`; `T₅` at `n=1`: `8=2·4`; at `n=5`: `12+4=16=2·8`; `θ⁴`: `c(1)=8` vs convolution `16`; `−I`: `f=−f`, so `0` | Mathematics holds; ownership: R01 |
| §F.8 item 1 | `F=ℚ`, `p=5`, `χ₄`, `k=5` | `c(1)=1`, `c(2)=16=⟨2⟩⁴`, `c(3)=−1+81=80`, `c(5)=1`; constants `0` (`𝔫=4`) | Holds; ownership: R02 |
| §F.8 item 3 (Hecke identities) | `h_n=Σa^(n−i)b^i`, `a=χ(𝔩)`, `b=ε(𝔩)`; `𝔩|𝔫`; `𝔮|p` | `h₂+ab·h₀=a²+2ab+b²=(a+b)h₁`; `c(𝔩𝔞)=ε(𝔩)c(𝔞)`; `c(𝔮𝔞)=χ(𝔮)c(𝔞)` | Holds |
| §F.8 item 4 (weight one) | `χ₄`, `p=5`, `n=1,2,3,5`; `𝔫=1` constants; `p=3` | Both sides `1,1,0,1`; `ν_1(ℒ)=L(χ⁻¹,0)∏(1−χ⁻¹(𝔮))=0`; `E_1(1,χ_S)` constant `∝∏(1−χ(𝔮))=0`; `p=3`: `c(3)=−1` vs `+1` | Holds under `χ(𝔮)=1` |
| §F.8 `ℒ` against IntegralIwasawaTheory §6.3 | `ψ=χ⁻¹ω`, `r=k`; type-W branch | `G(u^k−1)=H·L_S(1−k,χ⁻¹ω^(1−k))`; `T↦u(1+T)−1` sends `ν_k` to `u^k−1`; pole iff `ψ(γ)u^k=1`, i.e. `k=0`, `ψ=1` | Holds |
| Sample §0.5: Venjakob locator | Definition 3.19, Lemma 3.20, Theorem 3.21, pp. 16–17 (arXiv) | Closure condition; `M`-adic filtration closed; Björk's transfer and grade equality | Locator correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §F.8 | IntegralIwasawaTheory §6.3 | yes, `deligneRibet_characterNumerator` | yes: `G/H` with `G(u^r−1)=H(u^r−1)L_S(1−r,ψω^(−r))`, even `ψ` | §F.8 converts to the weight coordinate |
| §F.7 (remark, not Needs) | HilbertModularForms §2.3 | yes | owns weight `<2` spaces and products itself | R01 |
| §F.8 (remark, not Needs) | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | owns the two-character series; says this roadmap states none | R02 |

- Downstream use: ArithmeticLocallySymmetricSpacesPartII §3.4 rank-zero step, 4 clauses: noetherian domain `ℤ_p[[G]]` → §§0.5, 0.8, F.1; skew rank and its zero criterion → §1.15; exact Ore localization → §1.12; passage to `A` → `p` central regular, then §1.15 over `A`.
- Downstream use: IntegralIwasawaTheoryPartII §2.2b product `g·ℋ^♭`, 3 clauses: weight-one `g` → §F.7 (also HilbertModularForms §2.3: R01); product expansions and constants → §F.7; Λ-adic `ℋ` → §F.5.
- Source locators checked against the text: 12. Venjakob 2002, Definition 3.19, Lemma 3.20, Theorem 3.21. BHHMS23, proof of Theorem 5.3.4, p. 54. Ardakov–Brown, §4.3, Theorem, p. 10. Emerton–Paškūnas, §2.5, p. 349 (journal). Ardakov–Wadsley, §2.5, Definition, p. 9; §§10.12–10.13, p. 77; proof of Theorem A, p. 78. Fu, Definition 2.1; §6, pp. 21–23, (33)–(34). Dasgupta–Kakde–Ventullo, §§3.1–3.2 (arXiv v1).
- Library declarations opened at the pins:
  - Tau Ceti: `pbwAssociatedGradedEquiv` (PBW/Injective, needs `Module.Free`), `isNoetherianRing_universalEnvelopingAlgebra` (PBW/Noetherian/Basic), `instIsNoetherianRingMulOpposite` (PBW/Noetherian/Opposite), `completedGroupAlgebra`, `HilbertModularForm.slash_apply`, `mdifferentiable_slash`, `IsHolomorphic`, `IsHolomorphic.mul`.
  - Mathlib: `IsNoetherianRing.strongRankCondition`, `nonempty_oreSet_of_strongRankCondition` (`[IsDomain R]`), `OreLocalization.numeratorHom_inj`, and `HasRankNullity`, whose TODO excludes noncommutative domains.
  - No Auslander-regularity result in either library.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §6.3; HilbertModularForms §2.3, Conventions and Scope; OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) and its supplier paragraph; CompletedCohomologyPartII §§F.5, 5.5. Consumer uses matching the four added consumer lines: ModpRepresentationsOfGL2OverLocalFields §§4.2, 4.4; CompletedCohomologyAndLocalGlobalCompatibilityPartII §3.3; ArithmeticLocallySymmetricSpacesPartII §§1.3, 2.1, 2.7, 3.4; IntegralIwasawaTheoryPartII §§2.2, 2.2b, 2.3, 2.4, 2.5, 2.5a, 2.6, 3.7. The three added references match their sources: Annals 178 (2013) 453–557; JEP 7 (2020) 337–371; Invent. Math. 234 (2023).
- Record against the merge base: no layer or heading removed or retitled; seven headings added; numbering of existing units untouched; `Suggested.lean` unchanged.
- Automatic checks: one failure, the deprecation warning in untouched text (N02). Dependency check: `depcheck: 31 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: seven `sorry` warnings and one deprecation warning (line 131); no error.
- Pull request text read against this head: the table of new units, the consumers and the hypotheses notes all match the head; one omission (C04). No file outside the pull request's own roadmap folders is changed.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and IntegralIwasawaTheoryPartII (the closest lists), and, for the new sections, HilbertModularForms, OrdinaryAutomorphicFormsAndModularityLifting, CompletedCohomologyPartII and LocallyAnalyticDistributionsPartII.
- SelmerIwasawaCohomology shares nothing with the new sections.
- IntegralIwasawaTheory owns the Deligne–Ribet function cited by §F.8.
- IntegralIwasawaTheoryPartII consumes §§F.7–F.8.
- Parallel-weight-one spaces and products in degree at least two: owned by HilbertModularForms §2.3 (R01).
- The two-character Eisenstein series: owned by OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) (R02).
- The Ore-domain rank on `O[[U]]`: CompletedCohomologyPartII §F.5; the general owner is §1.15 here, which comes first (C02).
- No other roadmap owns the Auslander regularity of `U_k(𝔤)`, the domain property of §0.18 or the rational criterion of §0.19.
- The 33 open roadmap pull requests given are on unrelated subjects. No open pull request drops an id this README cites, and the seven that also change this roadmap conflict only in other folders.

Source independence: changed passages only. I compared 8 passages with 7 sources (Venjakob 2002, BHHMS23, Ardakov–Brown, Emerton–Paškūnas, Ardakov–Wadsley, Fu, Dasgupta–Kakde–Ventullo arXiv v1); none shares wording. The largest share of the added locators is Dasgupta–Darmon–Pollack, 4 of 16, which could not be read. No layer was added, removed or reordered, so I did not compare the arrangement.

Research link: §§0.16–0.19 and 1.15 are the Auslander-regular, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013), Fu (2024) and Breuil–Herzig–Hu–Morra–Schraen (2023). §§F.7–F.8 are the weight-one forms and reversed Eisenstein family of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). This rests on the README's sources and the texts I read.

## Not verifiable

- Dasgupta–Darmon–Pollack, Proposition 2.1, (48)–(51), pp. 459–460, and (68), p. 465: Annals of Mathematics, paywalled; no legal copy found through the sources service.
- Deligne–Ribet, §5, (5.1)–(5.7), pp. 259–262: Inventiones, paywalled.
- Dasgupta–Kakde–Ventullo, page numbers 846–849: only arXiv v1 is legally readable; I checked the content by equation, not by journal page.

## Source issues

- none

## For the human reviewers

- Not tested: Dasgupta–Darmon–Pollack has the largest share of the added locators (4 of 16, in §§F.7–F.8) and is behind the Annals paywall, so its wording and its Proposition 2.1 were not compared.
