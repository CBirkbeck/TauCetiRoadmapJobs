# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 262 changed lines since `6efc72c`. It checks the ten new units (AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.3.9–AL.3.3.11, AL.3.4.4, AL.3.6.4, AL.3.8.3, AL.3.9.7), the Summary, Conventions, contract and reference lines the change edits, and the supplier sections and Tau Ceti declarations they cite. The previous round's finding is repaired: Bernstein's classification is now a stated clause of AL.3.3.9 with its locator in Zelevinsky §9.3, and AL.3.3.11 cites it. Every new statement, formula and Check holds on the instances computed, and no finding remains. There are four small corrections and no format note, none blocking. One point is left for the human reviewers: Rudnick–Sarnak 1996 could not be read.

## C01 — The converse half of Bernstein's classification has no proof at its locator and no route in AL.3.3.9

AL.3.3.11's finite-place argument uses the converse direction (a square-integrable representation of `GL_d(F)` is some `St(a,ρ)ν^(it)`), and AL.3.3.9 (line 1501) says of it "the converse is Bernstein's theorem, which the source states without proof". That is accurate: Zelevinsky §9.3, p.198, proves only that the segment representations are quasi-square-integrable and omits the converse. An implementer therefore has a statement to prove and no argument to follow.

A route in one sentence would complete the target. One that uses only objects already cited: write an irreducible π as the quotient `L(m)` of a standard module `L(Δ₁)×⋯×L(Δ_r)` with the real parts `c_i` of the segment centres non-increasing; second adjointness (SmoothRepresentationsOfLocalGroups, Layer SR.2a) puts the central exponent of `⊗L(Δ_i)` in the opposite Jacquet module of π; with unitary central character `Σn_ic_i=0`, so every partial sum `Σ_(i≤k)n_ic_i` is `≥0`, against the strict inequality of *casselman-criterion* unless `r=1`. This needs every irreducible representation to be some `L(m)`, which the cited supplier section would have to be named for; or cite a published proof of the converse.

## C02 — AL.3.3.10(ii) rests on a multiplicativity that its one source takes from Jacquet–Piatetski-Shapiro–Shalika without proof

AL.3.3.10(ii) (line 1535) makes the multiplicativity of γ for irreducible principal-series pairs "part of this target", and the section's only source is Luo–Rudnick–Sarnak, Lemma 2.1 (line 1552). In that proof (printed p.393) both the L- and the ε-product over the inducing characters are quoted from the 1983 Rankin–Selberg paper of Jacquet, Piatetski-Shapiro and Shalika, with no argument. The lemma does support (i), (iii) and (iv) as the README states them: its (2.11) is the README's `τ(χ)^(m²)q^(−m²s)` with the factor `χ(f)`. For (ii), add the primary statement in Jacquet–Piatetski-Shapiro–Shalika to the Source line, with its theorem number read from that paper.

## C03 — The description says no existing statement of a supplier is changed, but this head edits the Summary and Conventions of this README

The description says "No existing statement of a supplier is changed, moved or renumbered." At this head the opening Summary (line 3) and the Conventions (line 37) of this README, both on `main`, gain an exception: the statements on generalized Steinberg representations and on tempered regularity (AL.3.3.9, AL.3.3.11) are made in characteristic zero. The edit is right and narrows no statement that `main` has, but a reader of the description does not learn of it. Add a clause, for example: "In AutomorphicLFunctionsAndLocalFactors the Summary and Conventions sentence on every local field gains the exception of the new §§AL.3.3.9 and AL.3.3.11, stated in characteristic zero."

## C04 — The description gives an order against #4629 for this README but none against #3027

The description now says this pull request is rebased on #4629, which covers this README. It mentions #3027 only for AutomorphicSpectralTheory and AdelicAlgebraicGroups. A test merge of this head with #3027's head (its commit of 25 November) conflicts in `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` as well; that pull request changes 127 lines of this README. Say which of the two is rebased on the other for this README, as the description already does for AdelicAlgebraicGroups. The same sentence can cover the other open revisions that edit this README (#4186, #4189, #4349, #4355, #4396, #4628), whose heads I did not merge myself.

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 (lines 1525, 1757) and the reference (line 2859) now cite the published Duke article, with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1" kept from the manuscript cited before. Are these the section, equation and lemma numbers of the published version? I could not read it: the DOI leads to a landing page without the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.0.3.8 partial transforms | `𝔽₃((t))`, `ν=0`, `1_P⊗1_O`; `ν=1`; general τ with `B(τx,y)=B(y,x)` | `F₁f=3⁻¹1_(P⁻¹)⊗1_O`, `F₁F₁f=3⁻¹·3·f`; `vol(O)=3^(−1/2)`; kernel `ψ(B(x+τz,y))` gives `f(−τz)` | holds | none |
| AL.0.3.9 Θ | `h=1_(ϖ^kO^×)`; difference operator; torus `(ϖ,1)` | `Θ₀h=1_(P^k∖0)`, value 1 at 0; `1_(P^k)−1_(P^(k+1))=1_(ϖ^kO^×)`; `q⁻¹1_O⊗1_(ϖ⁻¹O^×)` | holds | none |
| AL.2.4.2 convergence | local integral; `ℙ¹`; shift by `ϖ^(−k)` | `Σ_k(1+…+q^k)q^(−kt)=ζ_v(t)ζ_v(t−1)`; product finite iff `t>2`; factor `(1−q^(3/2−s))⁻¹`; multiplier `q^(2kt)` | holds | none |
| AL.3.3.9 Bernstein clause | `St(a,ρ)ν^x` central character; Zelevinsky §9.3 | `ω_ρ^a·\|z\|^(rx)`, unitary iff `Re x=0`; source: iff for quasi-square-integrable, direct half by Casselman, converse omitted | holds | C01 |
| AL.3.3.9 (ii), (iii) | `St₂×St₂`; `St₂×1`; Steinberg self-pair | `h=1,2`: `L(s+1)L(s)`; `L(s+1/2)`; log coefficient `q·q⁻²+q²·q⁻²=q⁻¹+1` | holds | none |
| AL.3.3.10 twists | `χ_q` on ideles q and a; `m` general; Luo–Rudnick–Sarnak (2.11), (2.13) | `χ_q(q)=1`, `χ_q(a)=χ(a)⁻¹`; `(q^(−1/2)τ)^(m²)q^(m²(1/2−s))=τ^(m²)q^(−m²s)`; source: same | holds | C02 |
| AL.3.3.11 tempered regularity | two unitary-centred blocks; `St×St`; complementary β | centres both real part 0, so nested, unlinked; poles `Re s=h−(a+a′)/2≤−\|a−a′\|/2`; pole `2β>0` | holds | C01 |
| AL.3.4.4 multiplicity one | `n=1`; `ω₀∘det`, `n=2` | `A₀(ω)=ℂω`; central character `ω₀²`, constant term nonzero, multiplicity 0 | holds | none |
| AL.3.6.4 positivity | conductor-4 χ; archimedean shifts; residue | factor at 2 `(1−2^(−s))⁻¹`; `Re(1+μ)>0`, Γ finite; `r=lim(σ−1)L_f(σ)≥0`, `r≠0` | holds | none |
| AL.3.8.3 Haar comparison, Leslie sentence | `n=2,q=2`; `ℝ`; Leslie §1.5.4 | `6/16=3/8=(1/2)(3/4)`; `Γ_ℝ(1)=1`, `Γ_ℝ(2)=π⁻¹`; source: `λ_GLn=∏L(i,1)`, `λ_N=1`, `vol K_n=1` | holds | none |
| AL.3.9.7 analytic card | `n=m=1`, even χ; prime twist, general m | `ε=τ(χ)q^(−s)=Wq^(1/2−s)`, `W=τ(χ)q^(−1/2)`; `\|W\|=\|τ_π\|f^(−1/2)q^(m²/2)q^(−m²/2)=1` | holds | none |
| Seeded: theta-Mellin Check (AL.3.5.1) | point mass, `n=2`, `\|det g\|=3`, `θ₀=5`, `\|a\|=2`, `s=1` | `3·5·2²=60` vs `3·5·2=30`; Cogdell Columbia §1.1.3, printed pp.4–5: exponent `\|a\|^(ns)`, `Re s>1`, η unitary | holds | none |
| Summary and Conventions exception | AL.3.3.9, AL.3.3.11 hypotheses; AL.3.3.10 | both "characteristic zero"; AL.3.3.10 every nonarchimedean F, not excepted | consistent | C03 |

| Earlier remark | Passage at this head | Status |
| --- | --- | --- |
| R01 classification unowned | "Bernstein's classification. An irreducible smooth representation of `GL_r(F)` … if and only if it is isomorphic to some `St(a,ρ)ν^x`"; AL.3.3.11 cites "Bernstein's classification in AL.3.3.9" | repaired |
| C01 every local field | "The exceptions are … (AL.3.3.9) and … (AL.3.3.11), stated in characteristic zero" | repaired |
| C02 *modular-generic-segments* | Needs lines: "§SR.5.2 (*segment-representations* and *modular-generic-segments*)" | repaired |
| C03 contracts | bullets for LFunctions §0.1, ZerosOfLFunctions §§0.2–0.3 and 1.2, AlgebraicCurves §3.3; AdelicAlgebraicGroups "Section 2.4"; SR.1.3, SR.3.3, SR.5.2 | repaired |
| C04 third party's copy | "Duke Mathematical Journal 81 (1996), 269–322, doi:10.1215/S0012-7094-96-08115-6"; manuscript pages dropped | repaired; numbering asked above |
| C05 order against open pull requests | description: "This pull request is rebased on #4629 before either merges" | partly: C04 |
| N01 namespace | "`TauCeti.LFunctions.AnalyticLFunctionData.HasDirichletAgreement`" | repaired |
| Question on Lemma 2.1 | read at LuoRudnickSarnak1995 lines 271–343 | answered: C02 |
| Question on Leslie's measures | new sentence of AL.3.8.3, read against Leslie §1.5.4 (Leslie2019 lines 408–453) | answered, holds |

- Source locators checked against the text: 4 (Zelevinsky1980 lines 1282–1310, §§9.1–9.3, printed pp.197–198; Leslie2019 lines 408–453, §1.5.4, printed pp.11–12; LuoRudnickSarnak1995 lines 235–343, Lemma 2.1, printed pp.392–394; CogdellColumbia lines 251–290, §1.1.3, printed pp.4–5).
- Library declarations opened at the pin: `TauCeti/NumberTheory/LFunctions/Data/Basic.lean`: `AnalyticLFunctionData`, `dual` with `dual_rootNumber`, `dual_completed`, and the structures `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation`.
- Cross-roadmap citations resolved at this head (all on `main`): 17. SmoothRepresentationsOfLocalGroups SR.1.3 (*locally-unital-algebra*, *hecke-module-equivalence*), SR.3.3 (*square-integrable-tempered*, *casselman-criterion*, *harish-chandra-tempered-support*), SR.5.2 (*segment-representations*, *modular-generic-segments*); AdelicAlgebraicGroups §0.3 (factorizable integral) and §2.4 (Weil's volume formula); AlgebraicCurves §3.3; ArithmeticGaloisDuality §R02.3.2; AutomorphicFormsOnReductiveGroups §2.6; LFunctions §0.1; ZerosOfLFunctions §§0.2, 0.3, 1.2.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`.
- The automatic checks all passed. `lake env lean` on `Suggested.lean` gave only the 14 `sorry` warnings; the file is untouched by the change, so no declaration was added, removed or restated and the one-tactic probe was not repeated.
- Record: no layer or item of the README at the merge base is removed or retitled; the eight removed lines are the Summary, Conventions, Needs, Dependencies and consumer lines, each replaced by a longer version of itself.
- No file outside the pull request's own roadmap folders is changed.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared with the ten new units. RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §4.1(v) also states the square-integrable classification, but it consumes this roadmap, so this roadmap states it and is the earlier owner. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only. 6 passages compared with 4 sources (Zelevinsky 1980, Leslie 2019, Luo–Rudnick–Sarnak 1995, Cogdell's Columbia lectures); none shared beyond formulas. Largest share of the changed passages' locators: Rudnick–Sarnak 1996 and Zelevinsky 1980, 2 of 6 each; Rudnick–Sarnak could not be read. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy. The DOI leads to Project Euclid's landing page with no text.
- The conflicts of this README with the heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629: their heads were not available to merge; only #3027 was test-merged.

## Source issues

- **Gap** in Zelevinsky1980 at §9.3, Theorem (I. N. Bernstein), printed p.198: the source says the converse, that a quasi-square-integrable representation is a segment representation, is due to Bernstein and its proof is omitted; it should be proved or cited to a published proof; affects the proof.

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README lines 1525, 1757, 2859), one of the two sources with the largest share of the changed passages' locators, has no legal copy available here; AL.3.3.9 and AL.3.6.4 were not compared with its wording.
