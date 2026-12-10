# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `9c39f15`. The change replaces the declared Leopoldt gap of §4.3 with a citation of IntegralIwasawaTheory §4.6, which this pull request adds. That section exists, states δ(M,p)=0 for every finite abelian extension M of an imaginary quadratic field and every prime p, and so covers the finite subextensions of K₀(E[p^∞])/K₀ that Billot's hypothesis (BIL86 p.353) concerns, since they are abelian over K. The rewritten scope, supplier-contract and reference sentences agree with that section and with IntegralIwasawaTheory §§2.2 and 4.4 as they stand. There is no finding. There is one small correction (three supplier gaps inherited from `main` are still declared) and two format notes on untouched text carried over from the last review; none blocks. For the human reviewers: Brumer's paper is cited by locator only.

## C01 — Three supplier gaps inherited from `main` are still declared

As long as the tokens remain, an implementer of §§2.2, 4.6 and 6.x is pointed at statements that no supplier makes. The README still carries `gap:wiles-reciprocity-every-local-unit` (§2.2 route and Needs, lines 286 and 294; Layer 2 Dependencies, line 355; supplier contract, line 815), `gap:restriction-of-scalars-finite-extension` (§4.6 Needs, line 566; Layer 4 Dependencies, line 574; contract, line 857) and `gap:character-prime-multiplicity` (lines 652, 660, 686; contract, line 859). This pull request did not introduce them, though one token stands on the Layer 4 Dependencies line it rewrote. PadicMeasuresIwasawaAlgebras states restriction of scalars for the characteristic ideal only over the base ℤ_p (its §4.6, the paragraph "Restriction of scalars for the characteristic ideal"). AnticyclotomicLocalUnits §4.3 states Wiles reciprocity only for its projected class. So all three are still open. The repair is the one used here for Leopoldt. State the first in AnticyclotomicLocalUnits as a new section at the end of its Layer 4, and the other two in PadicMeasuresIwasawaAlgebras at the end of its Layer 4. Then cite those sections in place of the tokens and turn the three "must provide" contracts into "Use §…" sentences.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, but the layers are not arranged as either paper is. Something like "the results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It carries six separate arguments: torsion of X_str, the rank of S_rel, the strict–relaxed sequence, the two-variable ranks, the specialisation along γ⁺−1, and torsion-freeness of S_rel. Paragraph breaks at those points would help an implementer find the step a later section cites.

## Previous findings

- The previous review (at `069a185`, an earlier pull request that added this folder) had no finding and no small correction. Its two format notes lie in text this change does not touch and are not repaired. They are carried as N01 and N02 above.
- The previous review recorded four declared supplier gaps. The Leopoldt gap is now closed by IntegralIwasawaTheory §4.6 (lines 503, 518, 574, 793, 851, 878). The other three are C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| IntegralIwasawaTheory §4.6 (cited by the changed §4.3), trivial case | M=K, G trivial | unit rank #G−1=0; δ(K,p)=0 with empty logarithm matrix; README Check (line 515) says the same | agrees |
| §4.6, class number 3 | K=ℚ(√−23), M=H | [M:ℚ]=6, r₂=3, unit rank 2=#G−1; Gal(M/ℚ)≅S₃ nonabelian, so outside §4.4, inside §4.6 | agrees with line 515 |
| §4.6, anticyclotomic layer | p=5, M=K_1 | [K_1:K]=5; τγτ⁻¹=γ⁴=γ⁻¹, Gal(K_1/ℚ)≅D₅ of order 10; unit rank 4=#G−1; abelian over K | covered by §4.6, not §4.4 |
| §4.6 matrix rank argument | #G=2, x=log_p(ια) | A=[[x,−x],[−x,x]], det 0, rank 1 iff x≠0; nontrivial resolvent 2x, trivial 0 | agrees with its Check |
| §4.6 eigenvector identity | G abelian, χ any | Σ_σ log(ιτσα)χ(σ)=Σ_g log(ιgα)χ(τ⁻¹g)=χ(τ)⁻¹·Σ_g χ(g)log(ιgα) | correct; needs G abelian |
| §4.6 hypothesis "imaginary quadratic" (negative control) | real quadratic k′, M=k′ | unit rank 1 versus dim ℚ[G]/ℚN_G=0 | step fails; consumer uses only k=K imaginary |
| Coverage of the use in §4.3 (line 503) | K=ℚ(i), p=7 inert | Gal(K(E[7^∞])/K)⊆(ℤ[i]⊗ℤ₇)^×≅𝔽₄₉^×·ℤ₇², abelian; [K₀:K] divides 48, prime to 7 | finite subextensions abelian over K; §4.6 applies |
| Billot's hypothesis against the §4.3 statement (line 501) | BIL86 p.353 | source: Leopoldt for every intermediate field of the ℤ_p²-extension F(E_{p^∞}); README: every finite subextension of K₀(E[p^∞])/K₀ | agree, F=K₀ |
| IntegralIwasawaTheory §2.2, δ=0 iff injective (changed contract, line 849) | K=ℚ(i): p=2 and p=3 | p=2: O^×⊗ℤ₂=μ₄, i∈U¹, kernel 0, δ=0; p=3: O^×⊗ℤ₃=0, δ=0 | agree |
| Contract sentence on IntegralIwasawaTheory §4.4 (line 849) | §4.4 text at the head | `abelianLeopoldt`: finite abelian E/ℚ only; D₅ layer above lies outside | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 route and Needs (lines 503, 518) | IntegralIwasawaTheory §4.6 | yes, added by this pull request ("Leopoldt for abelian extensions of imaginary quadratic fields") | yes: δ(M,p)=0, M/k finite abelian, k imaginary quadratic, every p | covers the finite subextensions of K₀(E[p^∞])/K₀ |
| §4.3 Needs | IntegralIwasawaTheory §2.2 | yes | yes: δ(E,p) and its equivalence with injectivity | unchanged item |
| §4.3 Needs | SelmerIwasawaCohomology §3.3 | yes | yes: descent and control for Iwasawa cohomology | not touched by this pull request's additions |
| §4.3 Needs | SelmerIwasawaCohomology §3.11 | yes | yes: inflation–restriction errors H¹(Γ_n,A^G) | used for Γ⁺ |
| §4.3 Needs | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with ι(γ)=γ⁻¹ for Γ≅ℤ_p^d | — |
| §4.3 Needs | ArithmeticGaloisDuality §R02.2.2 | yes | yes: low-degree (inflation–restriction) sequence | — |
| §4.3 Needs | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals and coefficient base change | — |
| Layer 4 Dependencies (line 574) | SelmerIwasawaCohomology §§2.19, 3.1; ArithmeticGaloisDuality §R02.4.3; NonordinaryCMSpecialValues §§2.6, 2.7, 2.10 | yes, all | yes (Poitou–Tate; Iwasawa cohomology; Poitou–Tate duality; Kato reciprocity, normalised class, period change) | unchanged items |
| Scope (line 793) | IntegralIwasawaTheory §§2.2, 4.1e–4.2, 4.4, 4.6 | yes, all | yes: defect; Baker on the disc and Baker–Brumer; Leopoldt over ℚ; over imaginary quadratic k | — |

- Changed lines: 14 in `README.md`; `Suggested.lean` unchanged; no file changed outside the folders the pull request names as its own.
- Source locators checked against the text: 2 (BIL86 Proposition 3.8, BIL86 line 366, and the Leopoldt hypothesis, BIL86 lines 380–381, both on printed p.353). BRU67 is waived and was not read. The seeded sample falls in no changed or affected passage.
- Cross-roadmap citations resolved at this head: 17 (table above). The overlap report shows no id this README cites that an open pull request drops, and no second adder of IntegralIwasawaTheory §4.6.
- Merge base against head: no layer or item removed, retitled or renumbered; no heading or Lean declaration added or removed.
- Supplier order: `depcheck: 31 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing, so there was nothing to probe for padding or compare by `#check`; no `set_option` and no sorry'd data. The worker's automatic checks all passed.
- Overlap check: read ModularIwasawaMainConjecturesPartII, AnticyclotomicLocalUnits, NonordinaryCMSpecialValues (main and open heads) for Leopoldt and Ax–Brumer. None owns field-level Leopoldt over imaginary quadratic fields; the only owner is IntegralIwasawaTheory §4.6. Nothing shared.

Source independence: changed passages only: 7 changed lines compared, with 1 source text read (BIL86 p.353) and none shared, since the lines are citations and statements in the roadmap's notation; BRU67 was not read. No layer was added, removed or reordered, so the arrangement was not compared again. As in the previous review, the largest share is BKO21 with 33 of 96 locators, and the contents were found independent of BKO21 and AHII05.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005), Rubin (1991) and Billot (1986). The input changed here is Brumer's 1967 theorem (Ax–Brumer), which gives Billot's Leopoldt hypothesis. The README's References and BIL86 p.353 support this.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived and not read. The statement of IntegralIwasawaTheory §4.6 and the contract sentence (line 851) were checked against that section's own argument, not against Brumer's text.

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields, now taken from IntegralIwasawaTheory §4.6 (README lines 503, 851, 878), was not compared with Brumer's text.
- Licence, carried over: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page (BKO21 lines 242–244).
