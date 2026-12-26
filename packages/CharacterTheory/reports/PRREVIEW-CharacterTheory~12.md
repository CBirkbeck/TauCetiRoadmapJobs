# Review of CharacterTheory (pull request #6792 at 8728263)
Folder: `TauCetiRoadmap/RepresentationTheory/CharacterTheory/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 104 lines changed since `4da4f0b`: both findings of the previous review are repaired and the repairs introduce no new problem, so this folder is accepted. §3.9 now takes the mass of a finite groupoid from WeilConjectures §1.7 instead of building it, and §4.7 names the pinned monomiality theorem, the element of norm `p` and the case `pʳ ≤ 2` that its route uses. Three small corrections and one format note remain, none blocking; nothing new is left for a human to decide.

## C01 — The `*Needs:*` line of §3.10 does not name WeilConjectures §1.7, although the layer's Dependencies and the supplier contract say §§3.9–3.10 both use it.

§3.10 asks for "the centralizer mass formula" (the weights `1/|C_Γ(γF)|` on twisted classes are the mass of the twisted-conjugation action groupoid, which WeilConjectures §1.7 computes as `#Y/#G`), and both the closing line of the Layer 3 Dependencies ("Sections 3.9–3.10 additionally use WeilConjectures §1.7") and `### From WeilConjectures` attribute the use to §3.10. Its `*Needs:*` line (line 609) reads "§§2.2–2.3, 3.1, 3.9; Mathlib semidirect products, …", so the supplier is reached only through §3.9. Add `WeilConjectures §1.7` to that line, or say in the two other places that §3.10 uses it through §3.9.

## C02 — The pull request's description does not say that this folder's change is three sections added to a roadmap on `main`, with a new supplier.

The description's sentence on this folder is "RepresentationTheory/CharacterTheory §§3.9–3.10 and §4.7 reuse finite-groupoid mass and the pinned monomiality API, retain its hypotheses, and specify the norm-p witness and small-exponent case." It is true of the head, but it reads as a repair of existing sections: on `main` CharacterTheory has no §3.9, §3.10 or §4.7. Text that would be right: "This pull request adds §§3.9–3.10 and §4.7 to RepresentationTheory/CharacterTheory (a roadmap on `main`; no section removed or renumbered, `Suggested.lean` unchanged) as supplier sections for UnipotentCharacterSheavesOverFiniteFields, with WeilConjectures §1.7 as a new supplier for finite-groupoid mass."

## C03 — Untouched text: §2.1 line 216 and §2.3 line 246 of the README name two Tau Ceti declarations that do not exist under those names.

`TauCeti.sum_sq_eq_card_of_algEquiv_pi_matrix` and `TauCeti.card_eq_card_conjClasses_of_algEquiv_pi_matrix` occur nowhere in the pinned Tau Ceti; `TauCeti/RepresentationTheory/CharacterTable/Wedderburn.lean` declares `sum_sq_eq_card_of_pi_matrix` and `card_eq_card_conjClasses_of_pi_matrix`. The new §§3.9–3.10 cite §2.3, so a reader arrives there. For a separate pull request: use the names of the file.

## N01 — Untouched text: two signatures of `Suggested.lean` use forms the project avoids.

`exists_ringOfIntegers_equiv_integralPowerBasis` (lines 205–206) has `letI` in its statement, and `simple_GL2PrincipalSeries_iff` (line 316) has `[Fintype F]` beside `[Field F]` where `[Finite F]` is the house form. Neither is changed by this pull request.

## Previous findings

- R01 — repaired: §3.9, "use WeilConjectures §1.7 for mass and its representative, equivalence and disjoint-union invariance … this section does not reconstruct mass"; `*Needs:*` line 584 now has "WeilConjectures §1.7".
- R02 — repaired: §4.7 `*Needs:*` (lines 802–804) names `FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent`, `IsPGroup.isNilpotent`, `gaussSum_mul_gaussSum_eq_card`; the route states `λ·conj(λ)=p` for `pʳ>2` and the abelian case `pʳ≤2`.

Of the earlier small corrections and format notes: the coefficient field of §3.9, the source locators by printed number, the README's own lists (references, consumers, Dependencies, supplier contracts), the placement of the three sections before `### Examples` and the TeX subscripts are all repaired; the two points on untouched text are written again above (C03, N01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | WeilConjectures §1.7 | yes, on `main`: "1.7 Finite groupoid mass" | yes | defines `mass(C) = ∑ 1/#Aut(x)` for finitely many classes and finite automorphism groups; independence of representatives, invariance under equivalence, additivity on disjoint unions, `1/#G` for one object |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.9 orthonormality for the Hermitian product weighted by the mass of WeilConjectures §1.7 | `A = BH` with `H = C₃`, `H = S₃` and the character `(2,0,−1)`; two copies of `BC₂` | `C₃`: `3·(1/3)=1`; `S₃`: `(4+0+2)/6=1`; `mass(BH)=1/|H|` both sides; `BC₂⊔BC₂`: 4 classes of weight `1/2`, 4 simples, each norm `1/2+1/2=1` | holds; hypotheses of §1.7 equal those of §3.9 | none |
| §4.7 element `λ ∈ ℤ[μ_(pʳ)]` with `λ·conj(λ) = p` for `pʳ > 2` | `p=2, r=2`; `p=3`; `p=5`; excluded `pʳ=2` | `(1+i)(1−i)=2`, `1+i ∈ ℤ[μ₄]`; `g=ζ₃−ζ₃²=i√3`, `g·conj(g)=3`; `g=√5`, `5`; `ℤ[1/2]`: `|λ|²=2` has no solution in `ℚ` | holds; the exclusion is needed | none |
| §4.7 use of `gaussSum_mul_gaussSum_eq_card` | quadratic `χ` on `𝔽_p`, primitive `ψ` | pin: `gaussSum χ ψ * gaussSum χ⁻¹ ψ⁻¹ = card R` for `χ ≠ 1`, `ψ` primitive; `conj(g(χ,ψ)) = g(χ⁻¹,ψ⁻¹)` gives `g·conj(g)=p` | hypotheses as the README states them | none |
| §4.7 case `pʳ ≤ 2` and monomiality input | `Γ = 1`; `Γ = C₂`; `Γ = C₂²` | exponent 1 or 2 ⇒ abelian, irreducibles of degree 1, `Ind_H^Γ χ` irreducible forces `H = Γ`; `A = ℤ` or `ℤ[1/2]`, generator of norm 1 | holds | none |

The rows of the earlier reviews for the untouched statements (the Checks of §3.9, §3.10, the remaining statements of §4.7, §2.3) stand as in the previous review, of `4da4f0b`.

- Source locators checked against the text: 14, all of the three rewritten `Source:` lines (Boyarchenko1006: Definitions 2.1–2.3, 2.5–2.6, Remark 2.7, Example 2.8 on printed pp. 10–11; Remark 1.11 on p. 8; (A.11) in §A.14, pp. 49–50; Propositions A.7–A.9, p. 51; §A.17, Lemma A.10, Proposition A.11, pp. 52–53; §A.18, Proposition A.12, pp. 54–55); all agree. The seeded sample falls in the changed passages only at §3.9, checked there.
- Library declarations opened at the pin: 3 (`FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent` in `TauCeti/RepresentationTheory/Induction/Monomial.lean`: `[IsAlgClosed k] [CharZero k] [Finite G] [Group.IsNilpotent G]`, `W` simple; `IsPGroup.isNilpotent` in `Mathlib/GroupTheory/Nilpotent.lean`; `gaussSum_mul_gaussSum_eq_card` in `Mathlib/NumberTheory/GaussSum.lean`).
- Cross-roadmap citations resolved: 1 new (WeilConjectures §1.7 and its scope paragraph, on `main`); the consumer's citations of §§3.9, 3.10, 4.7 read at this head.
- Record: the README keeps all 12 layers of the merge base and removes no item; against `main` the pull request only adds (108 lines); `Suggested.lean` is unchanged. Nothing outside the pull request's own folders is changed.
- Dependency check: `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Targeted build: completed successfully. Elaboration of `Suggested.lean`: exit 0, 19 warnings, all `declaration uses sorry`.
- Downstream use: not repeated (incremental re-review).
- Filed text: none found.

Overlap check: read WeilConjectures (§1.7 and scope, on `main`), and searched GlaubermanZStar, OddOrderTheorem and InductionRestriction (on `main`) for inertia groupoids, twisted conjugacy and Frobenius-stable representations: nothing shared; finite groupoid mass is owned by WeilConjectures §1.7 and is now cited. No other open pull request changes this roadmap.

Source independence: changed passages only; 5 passages compared with 1 source (Boyarchenko1006: §3.9 against Definitions 2.1–2.6 and Example 2.8, the added route of §4.7 against Remark 1.11 and the proof of Proposition A.12), none shared beyond what the mathematics forces; all 3 source lines of the added sections cite that source; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The roadmap is ordinary character theory after Isaacs (1976) and Serre (1977) with the Dixon (1967)–Schneider (1990) table computation and Steinberg (2014) on Burnside–Brauer (README references); the added sections are the finite-group inputs of Boyarchenko's comparison of character sheaves and characters of unipotent groups over finite fields (arXiv:1006.2476, Appendix A, read).

Scope: mainstream mathematics — the added §§3.9, 3.10, 4.7 are finite-group representation theory stated in M. Boyarchenko, Amer. J. Math. 135 (2013), no. 3, 663–719 (§2.2, Appendix A; venue verified on the publisher's listing, text read as arXiv:1006.2476v3); the author of the pull request is not its author; the consumer is the pull request's own roadmap.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into; the kinds given in the pull request's record file were not checked.
- That the numbering of the published article (Amer. J. Math. 135) agrees with arXiv v3: only the arXiv text was read; the README says its locators are those of arXiv v3.

## Source issues

- **Misprint** in Boyarchenko1006 at Proposition A.8 and the paragraph after it, p. 51: the source says the functions `γ ↦ tr ρ̃(γ·F)` are invariant under `x ↦ F(γ)xγ⁻¹`; it should be `x ↦ γxF(γ)⁻¹`, or the functions `tr(ρ̃(F)⁻¹ρ(γ))` that §A.17 treats; affects nothing.

## For the human reviewers

- The three added sections rest on one source, Boyarchenko, Amer. J. Math. 135 (2013), cited by the numbering of arXiv:1006.2476v3; its §§A.17–A.18 are credited there to V. Drinfeld.
