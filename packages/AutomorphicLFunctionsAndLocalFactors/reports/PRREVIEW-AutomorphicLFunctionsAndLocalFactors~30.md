# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 230 changed lines since `6efc72c`. It checks the ten new units (AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.3.9–AL.3.3.11, AL.3.4.4, AL.3.6.4, AL.3.8.3, AL.3.9.7), the lines they change, and the supplier sections and Tau Ceti record they cite. Every new statement, formula and Check holds on the instances computed. One finding blocks: AL.3.3.9 asserts that the twisted generalized Steinberg representations are exactly the essentially square-integrable representations of `GL_d(F)` (Bernstein's theorem), without a locator or a provider, and AL.3.3.11's finite-place route depends on that classification. There are five small corrections and one format note, none blocking. The human reviewers have two points to settle: a reference that links a third party's copy, and two sources that could not be read.

## R01 (P2) — The classification of essentially square-integrable representations of `GL_d(F)` is asserted in AL.3.3.9 with no locator or provider, and AL.3.3.11's finite-place route needs it

AL.3.3.11's finite-place argument starts from the fact that a tempered representation is an irreducible product of blocks `St(a,ρ)ν^(it)`. AL.3.3.9(iii) applies AL.3.3.1, which requires its blocks to be essentially square-integrable. Both depend on a theorem that nothing in this roadmap's supply states. AL.3.3.9 (line 1499) defines `St(a,ρ)ν^x` and adds "these are the essentially square-integrable representations". AL.3.3.11 (line 1558) cites AL.3.3.9 for "the square-integrable representations of the groups `GL_d(F)` are the `St(a,ρ)ν^(it)`". Neither Needs line (1525, 1569) names a provider.

None of the cited supplier sections states this. In SmoothRepresentationsOfLocalGroups §SR.5.2, *segment-representations* proves only that `L(Δ)` is the unique irreducible quotient and is generic, and *modular-generic-segments* classifies generic representations. §SR.3.3 defines square-integrability and gives Casselman's criterion. AutomorphicFormsOnReductiveGroups §2.6 treats only `ℝ` and `ℂ`. The roadmap on `main` that does state it, RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §4.1(v), consumes this roadmap and so cannot be cited. The smallest repair has two parts. First, add the two-way classification to AL.3.3.9 as a stated clause with its locator: Zelevinsky 1980, §9.3, Theorem (Bernstein), p.198. There the direct implication is derived from Casselman's criterion (SR §SR.3.3 *casselman-criterion*) and the converse is stated without proof. Second, have AL.3.3.11 cite that clause. Alternatively, declare the classification as a supplier gap on SmoothRepresentationsOfLocalGroups §SR.5.2.

## C01 — The Conventions sentence on every local field is now false for AL.3.3.9 and AL.3.3.11

The Conventions (line 37) say "The local statements of AL.0–AL.3 are made for every local field F", and the Summary (line 3) says the same. AL.3.3.9 is stated for "F nonarchimedean of characteristic zero" and AL.3.3.11 for "a local field of characteristic zero". These are the first local statements of AL.0–AL.3 with that restriction, which the characteristic-zero scope of *modular-generic-segments* forces. A reader relying on the Conventions would apply them over `𝔽_p((t))`. Add an exception to the sentence, for example: "except AL.3.3.9 and AL.3.3.11, which are stated in characteristic zero".

## C02 — The generic classification that AL.3.3.9 and AL.3.3.11 use is SR §SR.5.2's *modular-generic-segments*, not *segment-representations*

AL.3.3.9(iii) relies on uniqueness of the blocks of a generic representation. AL.3.3.11 relies on a product of pairwise unlinked blocks being irreducible and generic. In SmoothRepresentationsOfLocalGroups both facts are proved in *modular-generic-segments*, in its characteristic-zero part, which cites [MS] Theorem 9.10. The Needs lines (1525, 1569) name only *segment-representations*, which proves neither. Add *modular-generic-segments* to both lines.

## C03 — The Exact supplier contracts do not name the suppliers the new units add

The new units consume the following:

- LFunctions §0.1 and Tau Ceti `TauCeti.LFunctions.AnalyticLFunctionData` with `dual` and its three predicates (AL.3.9.7);
- ZerosOfLFunctions §§0.2–0.3 and 1.2 (AL.3.9.7);
- AdelicAlgebraicGroups §2.4, Weil's volume formula (AL.3.8.3);
- SmoothRepresentationsOfLocalGroups SR.1.3 (AL.0.3.9) and SR.5.2 (AL.3.3.9, AL.3.3.11);
- AlgebraicCurves §3.3 (AL.2.4.2).

The Roadmap contracts list still gives AdelicAlgebraicGroups as §§0.1–0.4 and 2.2–2.3. Its SmoothRepresentationsOfLocalGroups bullet names SR.1.1, SR.2–SR.4, SR.2.3, SR.5.1 and SR.5.3. LFunctions, ZerosOfLFunctions and AlgebraicCurves have no bullet or table row at all. A clause for each of the five would complete the contracts.

## C04 — The Rudnick–Sarnak reference links a third party's copy, and its locators are that copy's manuscript pages

The reference (line 2833) links an "institutional manuscript" on a personal staff page at Exeter that does not belong to either author. The Sources lines of AL.3.3.9 and AL.3.6.4 cite "pp.52–55" and "pp.53–55" of that manuscript, pages a reader of the published article cannot find. Cite the published article instead: Duke Math. J. 81 (1996), 269–322, doi:10.1215/S0012-7094-96-08115-6, which resolves to the article's Project Euclid page. Give its appendix, equation and lemma numbers as they appear in that version, give printed pages only if they are read from it, and drop the link.

## C05 — The description gives no order against the other open pull requests that conflict in this README

The description says the new units "sit at the ends of layers or groups, away from existing text". The change also edits existing lines here: the Needs lines of AL.0.3 and AL.3.3, the AL.0, AL.2 and AL.3 Dependencies lines, and Downstream consumers. A three-way merge against `main` conflicts with #4628's head at the AL.3 Dependencies line (one hunk) and with #3027's head in four hunks. #4186, #4189, #4349, #4355, #4396 and #4629 also edit this README at their heads. Add one sentence saying which is rebased on which for this README.

## N01 — AL.3.9.7 names Tau Ceti declarations without their namespace

AL.3.9.7 writes `AnalyticLFunctionData.dual`, `AnalyticLFunctionData.HasDirichletAgreement`, `AnalyticLFunctionData.HasMeromorphicContinuation` and `AnalyticLFunctionData.HasFunctionalEquation` without the `TauCeti.LFunctions.` prefix that its first mention carries (lines 1918, 1933).

## Questions for the author

- AL.3.3.10(ii) makes γ-multiplicativity for principal-series pairs "part of this target", and the section's only source is Luo–Rudnick–Sarnak, Lemma 2.1. Does that lemma cover (i)–(iii), or only the prime-twist formula (iv)? If only (iv), which stated theorem (Jacquet–Piatetski-Shapiro–Shalika's multiplicativity of γ) carries (ii)? I could not read the paper: it is behind Springer's paywall.
- AL.3.8.3 fixes `dg^d` and `du` at `ℝ` and `ℂ` for AL.3.2.1 and AL.3.8.1, while AL.3.8.2 takes its quotient measures from Leslie §8. Do Leslie's archimedean measures agree with `dg^d`? Leslie's text was not among the sources available to me.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.0.3.8 partial transforms | `𝔽₃((t))`, `ν=0`, `f=1_P⊗1_O`; `ν=1`; `F⁴` alternating; hyperbolic form | `F₁f=3⁻¹1_(P⁻¹)⊗1_O`, `F₁F₁f=f`; `F₂F₁(1_O⊗1_O)=3⁻¹1_(P⁻¹)²`; `τ=−1⇒F₁²=id`; lines isotropic | holds | none |
| AL.0.3.9 Θ | `h=1_(ϖ^kO^×)`; difference operator D; μ-type g; torus `(ϖ,1)` | `Θ₀h(x)=Σ_(j≤ord x)h_j ⇒ 1_(P^k)`; `D1_(P^k)=1_(ϖ^kO^×)`; `Σr(ϖ^(−n))g` not constant near 0; `q⁻¹1_O⊗1_(ϖ⁻¹O^×)` | holds | none |
| AL.2.4.2 convergence | local integral; `ℙ¹`, c=1; degree-2 place | `Σ_k(1+…+q^k)q^(−kt)=ζ_v(t)ζ_v(t−1)`; product finite iff `t>2⇔Re s>3/2`; factor `(1−q^(3/2−s))⁻¹` | holds | none |
| AL.3.3.9 block factors | `St₂×1`, `St₂×St₂`, `e=2`, Satake roots `i,2` | `L(s+1/2)`; `((1−T)(1−q⁻¹T))⁻¹`, log coefficient `q⁻¹+1`; `1,0,1`; `Σα_i/α_j=2+i/2−2i` not real | holds; classification unowned | R01, C02 |
| AL.3.3.10 twists | `c=ν=0/1`; `χ_q` on principal ideles; `m=1,2` | `ε=(μχ)(ϖ)q^(1/2−s)𝔤`; `χ_q(q)=1`, `χ_q(a)=χ(a)⁻¹`; `𝔤=q^(−1/2)τ(χ)` (χ even); abs. value 1 at `s=1/2` | holds | question |
| AL.3.3.11 tempered regularity | `St×St`; complementary `β`; `D₂`; quadratic η at ℂ | poles at `Re s=h−(a+a′)/2≤0`; `Re s=0` and `−1`; pole `2β>0`; `Γ_ℂ(s+1/2)`; η trivial at ℂ | holds; finite-place route unowned | R01, C01 |
| AL.3.4.4 multiplicity one | `n=1`; `ω₀∘det` in `A₀(ω₀²)`; non-unitary ω | `A₀(ω)=ℂω`; nonzero constant term, multiplicity 0; `\|ω\|=\|·\|^σ`, σ real (degree onto ℤ) | holds | none |
| AL.3.6.4 positivity | conductor-4 χ; Steinberg at p; residue | factor at 2 `(1−2^(−s))⁻¹`; `b(p)=1+p⁻¹`; `r=lim(σ−1)L_f(σ)≥0`, `r≠0` | holds | none |
| AL.3.8.3 Haar comparison | `n=1,q=2`; `n=2,q=2`; `ν=1,q=3` | `vol O^×=1/2`; `6/16=3/8=(1−1/2)(1−1/4)`; `c₁=3^(−1/2)·2/3=2·3^(−3/2)` | holds | none |
| AL.3.9.7 analytic card | FE vs Tau Ceti `HasFunctionalEquation`; `n=m=1`, even χ; prime twist `m=2` | `ε=W N^(1/2−s)`, `Λ=W·conj Λ(1−conj s)` = `d.dual.completed`; `W=τ(χ)/√q`; conductor `fq⁴`, `\|W\|=1` | holds | N01 |
| Seeded: theta-Mellin Check (AL.3.5.1) | point mass, `n=2`, `\|det g\|=3`, `θ₀=5`, `\|a\|=2`, `s=1` | `3·5·2²=60` vs `3·5·2=30`; Cogdell Columbia §1.1.3, printed p.4: exponent `\|a\|^(ns)`, `Re s>1`, η unitary | holds | none |
| Conventions, line 37 | AL.3.3.9, AL.3.3.11 hypotheses | "every local field" vs "characteristic zero" in both | contradicted | C01 |

- Source locators checked against the text: 2 (Cogdell Columbia §1.1.3, pp.4–5, CogdellColumbia lines 251–302; Zelevinsky 1980 §§9.1–9.7, printed pp.197–199, Zelevinsky1980 lines 1282–1338).
- Library declarations opened at the pin: `TauCeti/NumberTheory/LFunctions/Data/Basic.lean`: `AnalyticLFunctionData`, `dual`, `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation`. Gamma shifts are unconstrained `Multiset ℂ` and the conductor is `ℕ+`, so the card of AL.3.9.7 fits.
- Cross-roadmap citations resolved on `main`: 19. These are SR §SR.1.1 (*locally-constant-compact-support*, *convolution-algebra*), SR.1.3 (*locally-unital-algebra*, *hecke-module-equivalence*), SR.3.3 (*square-integrable-tempered*, *harish-chandra-tempered-support*), SR.5.2 (*segment-representations*); AnalyticNumberTheoryPartII §5.3g, including the partial transforms; AdelicAlgebraicGroups §0.3 (factorizable integral), §2.2 and §2.4 (Weil's volume formula); AlgebraicCurves §3.3; ArithmeticGaloisDuality §R02.3.2; AutomorphicFormsOnReductiveGroups §2.6; LFunctions §0.1; ZerosOfLFunctions §§0.2, 0.3 and 1.2. The consumers CongruenceSpectralGap, ExoticMonoidalStructuresAndAbstractAutomorphicity and GanGrossPrasadUnitaryGroups cite the new units at this head, as Downstream consumers says.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`.
- The automatic checks all passed. `lake env lean` on `Suggested.lean` exited with 0 in 23 s, with only the 14 `sorry` warnings. The file is untouched by the change.
- The elaborated types show that `hbesselK` was not dropped from `BesselHalfOrderDerivative` and `BesselLaplaceMellin`: it is the anonymous premise of both (untouched text).
- Wording: 10 new passages were checked for shared 8-word runs against the 10 cached sources. The only overlaps are the Rudnick–Sarnak title and one displayed formula.
- Overlap check: read AutomorphicSpectralTheory (on `main`; its open revisions #4172–#4629 are the vocabulary neighbours), GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII, searching by object. Nothing is shared with the ten new units: Part II's regularity of a quotient of factors is its own object. MetaplecticAutomorphicForms §4.1a's adelic function-field partial transforms consume AL.0.6.1, and the local AL.0.3.8 belongs here. Against the open pull requests' heads: no id this README cites is dropped by any of them, and none drops an id of this README.

Source independence: changed passages only. 10 passages compared with 10 cached sources; none shared. The sources cited in the changed passages are Rudnick–Sarnak 1996 (2 of 3 locators) and Luo–Rudnick–Sarnak 1995 (1 of 3). Neither could be read, so the passages citing them were not compared with them. The arrangement was not compared because no layer was added, removed or reordered.

Research link: AL.3's Rankin–Selberg theory, with the Jacquet–Shalika pole criterion, supplies the self-pair positivity and prime-twist L-function cards that Rudnick–Sarnak (1996) and Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture. This rests on the README (AL.3.6.1 sources and the References) and on CongruenceSpectralGap's citations at this head.

## Not verifiable

- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy. The DOI leads to Project Euclid's landing page with no PDF, and the README's link is a third party's copy, which was not used.
- Luo–Rudnick–Sarnak 1995, Lemma 2.1, pp.392–394 (AL.3.3.10): Springer paywall (doi:10.1007/BF01895672); uncertified.

## Source issues

- none

## For the human reviewers

- Licence: the References (README line 2833) link Rudnick–Sarnak 1996 to a PDF on a personal staff page at the University of Exeter that does not belong to either author, labelled "institutional manuscript". It was not opened.
- Not tested: the two sources of the changed passages' locators, Rudnick–Sarnak 1996 (2 of 3) and Luo–Rudnick–Sarnak 1995 (1 of 3), have no legal copy available here. The wording of AL.3.3.9, AL.3.3.10 and AL.3.6.4 was not compared with them.
