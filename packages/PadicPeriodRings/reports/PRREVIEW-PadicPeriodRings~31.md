# Review of PadicPeriodRings (pull request #4656 at d71f6a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 81 lines changed since `2a76a4a`: no finding remains, so this folder is ready for a human's final approval. The presentation embedding of the divided-power envelope is back in §4.1, the renumbering is settled by the human reviewers' decision, and the new stable-period-line target of §7.2 and the branch parameter `c∈K` of §5.5 were recomputed and are correct. There are one small correction and two format notes, none blocking; nothing new is left for a human to decide.

## C01 — The crystalline step of §7.2 is not a Frobenius or valuation argument

The proof route of the new stable-period-line target (§7.2, line 743) says that "the Frobenius/valuation argument of Brinon–Conrad Proposition 9.1.6 identifies the normalized factor with a unit in the unramified constants". The proof at that locator (pp. 131–132) uses neither Frobenius nor a valuation estimate: having shown `b=a` algebraic over `P₀`, it puts `L=P₀(a)`, applies the injectivity of `L⊗_{L₀}B_cris→B_dR` over the base `L` (their Theorem 9.1.5, here §5.4 at a base with algebraically closed residue field), and concludes `L=L₀` because `L⊗_{L₀}L` embeds in a domain. An implementer looking for a Frobenius argument at the locator finds none. Replace the phrase by "the tensor-embedding argument of Brinon–Conrad Proposition 9.1.6, which applies §5.4 over the finite extension `P₀(a)`"; the statement and the *Needs:* line (§§5.1–5.6 are listed) are unaffected.

## N01 — One code-maintenance instruction remains in §5.1

(N01 of the previous review, partly repaired: the "Refactor every in-repository use" sentences are gone.) Line 505 still ends "Update affected declarations and consumers together, removing obsolete specialized names rather than retaining compatibility aliases", which describes an edit of the library, not a statement to prove.

## N02 — The sentence on Fontaine–Ouyang editions in §5.5 comments on a source the passage no longer cites

The source line of the semistable tensor embedding (lines 623–624) ends "These locators specify the edition; Fontaine–Ouyang editions use different chapter and proposition numbering." No Fontaine–Ouyang locator stands there any more, so the sentence would read better removed.

## Previous findings

- R01 — repaired: §4.1 now has "Prove that this quotient presentation embeds into `A[1/p]` by the regular-sequence argument, with image exactly `D(I)`, and prove its p-torsion-freeness", supplying existence for §4.2.
- R02 — repaired: settled by a decision of the human reviewers.
- C01 — repaired: the Fontaine–Ouyang numbers are gone; §5.5 cites Brinon–Conrad, Theorem 9.2.10, p. 143, and Fontaine, Theorem 4.2.4, p. 86, §§4.3.2–4.3.3, pp. 87–89.
- C02 — repaired: "Their associated-graded maps are injective by the definition of the pullback filtration; record this as a consequence."
- C03 — repaired: the links go to Tau Ceti revision `f98bd9c`, where the three files and the named declarations exist; §5.2 says they are "not assertions that those declarations exist at the pin".
- C04 — repaired: "The Ax–Sen valuation estimate is a proof target here for every K of the Conventions; the local-field valuation API supplies its finite-residue specialization only."
- C05 — repaired: both Checks now read "the §2.1 valued-embedding comparison identifies the resulting carriers with Mathlib PadicComplex, BDeRhamPlus and BDeRham".
- C06 — repaired: §2.2 states `e(L′/F̂^un)=e(L/F)` and `d(L′/F̂^un)=d(L/F)` for each field factor; §2.3 states that each upper break `y_m` is unchanged and uses the Herbrand transition for ramified base change.
- C07 — repaired: "Fontaine, Représentations p-adiques semi-stables, §5.1.7, pp.157–158 …; Brinon–Conrad, Proposition 9.1.9, p.133, and Lemmas 9.2.12–9.2.13, p.145, at arbitrary perfect residue field."
- C08 — repaired: §§0.4 and 0.6 cite Brinon–Conrad "§1.3, p. 8".
- C09 — repaired: the description has a table from the numbering of `main` to the head's, and says the regular-sequence presentation theorem remains in §4.1.
- N01 — partly repaired: one instruction remains in §5.1; written again as N01.
- N02 — repaired: the Conventions now say "Names in code font denote the proposed API unless explicitly attributed to a specified implementation revision; they need not be declarations at the dependency pin."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.2 stable lines in `B_dR`: `b=a·t^i`, `a∈Pˣ` | `b=t`; unramified `η`; finite ramified `ψ` | `θ(bt⁻ⁱ)=c≠0`, `g(c)=ηχ⁻ⁱ(g)c`; §2.8(3) gives `ψ(I_K)` finite; `c∈C^{I_L}=L·P₀`; `bt⁻ⁱ/a∈B_dR^{G_K}=K` with `θ=1`, so equals 1 | true | none |
| §7.2 `a∈P₀ˣ` for `b∈B_cris` | `L=P₀(a)`, `L≠L₀` | `a∈L⊗_{L₀}P₀` and `bt⁻ⁱ∈1⊗B_cris` agree in `B_dR`; injectivity of §5.4 over `L` forces `a∈P₀` | true; route misdescribed | C01 |
| §7.2 stable lines in `B_st` have `u`-degree 0 | degree `d=0`, `d≥1` | top coefficient `b_d` spans a stable line with the same character, so `b/b_d∈B_st^{G_K}=K₀` and `b∈K₀·b_d⊂B_cris` | true | none |
| §7.2 Checks | `t` in `B_dR⁺`; `η(Frob)=1+p` | `t∉(B_dR⁺)ˣ`, `t∈B_crisˣ`; period `a∈W(F̄_p)` with `φ(a)=(1+p)a` is not algebraic over `ℚ_p` | true | none |
| §5.5 branch `c∈K`, injectivity | `c=0`; `c∈K₀`; `c∈K∖K₀` | `(K⊗B_cris)[u]→B_dR`, `u↦ℓ_p+c`; `c∈K⊂Frac(K⊗B_cris)`, so `ℓ_p+c` stays transcendental; `g(ℓ_p+c)=ℓ_p+c+c(g)t` | true for every `c∈K` | none |
| §5.5 `ℓ_c(π)=(c+log v)/e`, image of `u_π` | `π=p` (`e=1,v=1`); `e>1`; `log_K(π)=0` | `p^♭=(π^♭)^e(v^♭)⁻¹`, `e·u_π=u_p+log[v^♭]`; image `e·(log_dR([π^♭]/π)+ℓ_c(π))=ℓ_p+c+log_dR([v^♭]/v)+log v`; `π=p` gives `ℓ_p+c`; `N_p(u_π)=−1/e` | consistent; `log_K(π)=0` is `c=−log v∈K` | none |
| §4.1 presentation embedding | `A⟨X⟩/(X−ξ)` | uniqueness from generators `ξⁿ/n!`; existence needs presentation ≅ `D(I)`, now a stated target | restored | none |
| §2.2 base change of `e` and `d` | `L/F` unramified of degree `f`; tame Eisenstein of degree `e` | `f` factors `L′=F̂^un`, `e=1`, `d=0` on both sides; one factor, `e`, `d=e−1` on both sides | true | none |
| §2.3 upper breaks | `ℚ_p` cyclotomic `ℤ_p`-extension, `p` odd; base `ℚ_p(μ_p)` | breaks `1,2,3,…` unchanged over `ℚ̂_p^un`; over `ℚ_p(μ_p)`, `ψ(v)=(p−1)v` gives increment `p−1=ord(p)` | true | none |

The rows for the statements not listed here stand as in the previous review, of `2a76a4a`.

- Change since `2a76a4a`: 81 lines of the README (§§0.4, 0.6, 1.2, 2.2, 2.3, 3.2, 4.1, 4.3, 5.1, 5.2, 5.5, 5.6, 7.2, 7.3 and one Conventions sentence); `Suggested.lean` unchanged. Outside the folder: the PadicHodgeTheory README, a roadmap of this pull request, whose §§0.5 and 3.1 now import §§5.5 and 7.2.
- Source locators checked against the text: 6 in Brinon–Conrad (§1.3, p. 8, BrinonConrad line 299; Proposition 9.1.6, pp. 131–132, line 5532; Proposition 9.1.9, p. 133; Theorem 9.2.10, p. 143, line 6044; Proposition 9.2.11, p. 144, line 6077; Lemmas 9.2.12–9.2.13, p. 145), all correct. Of the seeded sample, §§0.4, 1.2, 2.2, 5.4 and 5.5 fall in changed passages; their changed locators are among these.
- Library declarations opened at Tau Ceti revision `f98bd9c` (the revision the README links): `periodPDEnvelope`, `xiIdeal`, `pdIdeal` in `TauCeti/RingTheory/DividedPowers/Padic/PrincipalEnvelope.lean`; `AMaxPre`, `AMax`, `BMaxPlus` in `TauCeti/RingTheory/Perfectoid/AMax.lean`; `toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris`, `frobeniusToBCrisPlus`, `frobeniusToBCrisPlus_algebraMap` in `TauCeti/RingTheory/Perfectoid/AMax/ACris.lean`. All exist there; the revision is dated after the pin.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §0.5 (constructs the full `log_K` and compares it by `log_K(π)=(c+log v)/e`), PadicHodgeTheory §3.1 (imports the §7.2 classification, keeps the abstract theorem), §§2.5 and 2.8 of this README (completed unramified descent; character criterion with the hypothesis that the image is finite or open, which a `ℤ_pˣ`-valued character satisfies).
- Dependency check: `depcheck: 47 roadmaps, 202 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else. The file is unchanged since `2a76a4a`, so the one-tactic probe and the signature comparison were not rerun.
- Pull request text against the head: 42 sections; the stable-line paragraph, the paragraph on this repair, the migration table and the validation lines agree with the head.
- No statement of `main` is lost in the new division: the one missing item (the presentation embedding) is restored in §4.1.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, predicates, the semistable tensor embedding and now the concrete stable-period-line classification are owned here (§§5–7) and imported there; the abstract regular-period-ring theorem stays in PadicHodgeTheory §3.1. Nothing has two owners. Eight other open pull requests change this README and conflict with this head; the description states the order (this one first).

Source independence: changed passages only; 4 passages compared with 1 source (Brinon–Conrad, proofs of 9.1.6, 9.2.10 and 9.2.11, and §1.3), none shared beyond the formula for the series; largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Serre, Local Fields, III §3, Proposition 7 (§1.4) and I §7, IV §4 (§§0.5, 0.6): no legal copy available; cited by locator only.
- Tate 1967, §3.3, and Ax 1970 (§§1.2, 1.9, 2.8): not read; the statements were checked in Brinon–Conrad and Fontaine–Ouyang in an earlier review.
- Fontaine, Le corps des périodes p-adiques, Theorem 4.2.4, p. 86, and Représentations p-adiques semi-stables, §5.1.7, pp. 157–158: not reopened in this round; the new locators are the ones the previous review read and gave.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- **Misprint** in Brinon–Conrad at Theorem 9.2.10, proof, p. 143: the source says the displayed logarithm, and the sentence after it, are of the Teichmüller lift of the uniformizer symbol divided by p; it should be the Teichmüller lift of the chosen compatible system of roots of p, as two lines earlier; affects nothing.

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; every statement of `main` is present at the head, and the description maps old numbers to new.
