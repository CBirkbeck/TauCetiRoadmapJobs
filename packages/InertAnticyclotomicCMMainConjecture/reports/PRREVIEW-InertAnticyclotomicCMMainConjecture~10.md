# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `9c39f15`. The folder is unchanged since the head the last review read, and so is IntegralIwasawaTheory. The change replaces the declared Leopoldt gap of §4.3 by a citation of IntegralIwasawaTheory §4.6, which this pull request adds; that section states δ(M,p)=0 for every finite abelian extension M of an imaginary quadratic field and every prime p, which covers the finite subextensions of K₀(E[p^∞])/K₀ in Billot's hypothesis (BIL86 p.353), all abelian over K. Every locator of the changed §4.3 was read in the sources and agrees. There is no finding; there is one small correction (three supplier gaps inherited from `main` remain declared) and two format notes on untouched text, none blocking. For the human reviewers: Brumer's paper is cited by locator only.

## C01 — Three supplier gaps inherited from `main` are still declared

While the tokens stand, an implementer of §§2.2, 4.6 and 5.5 is sent to statements no supplier makes. The README still carries `gap:wiles-reciprocity-every-local-unit` (§2.2 route and Needs, lines 286 and 294; Layer 2 Dependencies, line 355; contract, line 815), `gap:restriction-of-scalars-finite-extension` (§4.6 Needs, line 566; Layer 4 Dependencies, line 574, a line this change rewrote; contract, line 857) and `gap:character-prime-multiplicity` (§5.5 route and Needs, lines 652 and 660; Layer 5 Dependencies, line 686; contract, line 859). The pull request did not introduce them. They are still open at this head, on `main` and at the open heads that edit the two suppliers: AnticyclotomicLocalUnits §4.3 states Wiles reciprocity only "for the projected class", its Layer 4 ends at §4.5, and PadicMeasuresIwasawaAlgebras §4.6 states restriction of scalars for the characteristic ideal only "for O finite free over ℤ_p", down to ℤ_p⟦T⟧, with its Layer 4 ending at §4.7.

The repair is the one used here for Leopoldt: state the first as a new section at the end of AnticyclotomicLocalUnits Layer 4, the other two at the end of PadicMeasuresIwasawaAlgebras Layer 4, cite those sections in place of the tokens, and turn the three "must provide" contracts into "Use §…" sentences.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, while the layers are arranged as neither paper is. "The results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It runs six separate arguments together (torsion of X_str, the rank of S_rel, the strict–relaxed sequence, the two-variable ranks, the specialisation along γ⁺−1, torsion-freeness of S_rel). Paragraph breaks at those points would let an implementer find the step a later section cites.

## Questions for the author

- The description's table "Declarations that are not closed" does not name this roadmap's three remaining gaps. Are they among the "Eight further requests, against four suppliers that #4811 also edits"? I could not tell which eight are meant; PadicMeasuresIwasawaAlgebras and AnticyclotomicLocalUnits are both edited at that pull request's head.

## Previous findings

- The previous review (at `329dc8e`) had no finding. Its small correction C01 (three inherited gaps) is not repaired and is C01 above; the folder has not changed since. Its format notes N01 and N02 lie in untouched text, are not repaired, and are carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| IntegralIwasawaTheory §4.6 as cited by §4.3 (line 503): δ(M,p)=0 | M=K, G trivial | unit rank #G−1=0; kernel of localisation is finite torsion, torsion-free by §2.2, so 0; README Check line 515 says the same | agrees |
| §4.6, class number 3 | K=ℚ(√−23), M=H | [M:ℚ]=6, r₂=3, unit rank 2=#G−1; Gal(M/ℚ)≅S₃, outside §4.4 (abelian over ℚ), inside §4.6 | agrees with line 515 |
| §4.6, anticyclotomic layer | p=5, M=K_1 | τγτ⁻¹=γ⁻¹=γ⁴≠γ; Gal(K_1/ℚ)≅D₅, order 10; unit rank 4=#G−1; cyclic over K | §4.6 applies, §4.4 does not |
| §4.6 rank of A=(log_p(ιτσα)) | #G=2, x=log_p(ια) | A=[[x,−x],[−x,x]], det=0, rank 1=#G−1 iff 2x≠0; trivial resolvent x−x=0 | agrees with its Check |
| §4.6 eigenvector step | G abelian, any χ | Σ_σ log(ιτσα)χ(σ)=χ(τ)⁻¹Σ_g χ(g)log(ιgα); nonzero for χ≠1 by Baker–Brumer, 0 for χ=1 by the norm relation | rank #G−1=r |
| §4.6, hypothesis "imaginary quadratic" (negative control) | real quadratic k′, M=k′ | unit rank 1; dim ℚ[G]/ℚN_G=0 | step fails there; the use has k=K imaginary |
| Coverage of the use in §4.3 (line 503) | K=ℚ(i), p=7 | Gal(K(E[7^∞])/K)⊆(ℤ[i]⊗ℤ₇)^×≅𝔽₄₉^××ℤ₇², abelian; prime-to-7 part divides 48 | every finite subextension abelian over K; p≥5 odd, as BIL86 p.350 needs p≠2 |
| §4.3 Leopoldt hypothesis (line 501) against Billot | BIL86 p.353 | source: Leopoldt for all intermediate fields of the ℤ_p²-extension F(E_{p^∞})/F; README: every finite subextension of K₀(E[p^∞])/K₀ | agree with F=K₀ |
| §4.3 statement char((X_rel)_tors)=char(X_str) (line 499) | AHII05 Theorem 4.1 | source p.616 states the same equality of characteristic ideals; Check: Λ/(T) vs Λ/(T²) rank 0 both, ideals (T)≠(T²) | agrees |
| §4.3 involution in the two-variable identity | BIL86 Theorem 3.24, T↦(1+T)⁻¹−1 | (T)↦(T); (T−a)↦(T−a′), a′=(1+a)⁻¹−1=−a+a²−⋯≠a for a≠0 (else a(a+2)=0, p odd) | Check line 512 true; source p.364 carries the same substitution |
| Contract on IntegralIwasawaTheory §2.2 (line 849): δ=0 iff injective | K=ℚ(i), p=2 and p=3 | p=2: O^×⊗ℤ₂=μ₄ embeds, kernel 0; p=3: O^×⊗ℤ₃=0; kernel torsion-free so rank 0 iff kernel 0 | agrees |
| Contract sentence on §4.4 (line 849) | §4.4 at this head | `abelianLeopoldt` is for finite abelian E/ℚ only; the D₅ layer above is outside it | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 route and Needs (lines 503, 518) | IntegralIwasawaTheory §4.6 | yes, added by this pull request; absent on `main` and added by no other open pull request | yes: δ(M,p)=0 for M/k finite abelian, k imaginary quadratic, every p | covers the finite subextensions of K₀(E[p^∞])/K₀ |
| §4.3 Needs | IntegralIwasawaTheory §2.2 | yes | yes: the defect δ(E,p), kernel torsion-free | unchanged item |
| §4.3 Needs | SelmerIwasawaCohomology §3.3 | yes | yes: descent and control for Iwasawa cohomology | id untouched by this pull request's additions there |
| §4.3 Needs | SelmerIwasawaCohomology §3.11 | yes | yes: restriction control with invariants and localisation errors | — |
| §4.3 Needs | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with the involution | — |
| §4.3 Needs | ArithmeticGaloisDuality §R02.2.2 | yes | yes: the low-degree sequence | — |
| §4.3 Needs | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals and coefficient base change | — |
| Layer 4 Dependencies (line 574) | SelmerIwasawaCohomology §§2.19, 3.1; ArithmeticGaloisDuality §R02.4.3; NonordinaryCMSpecialValues §§2.6, 2.7, 2.10 | yes, all | yes (Poitou–Tate for Selmer groups; Iwasawa cohomology; Poitou–Tate duality; Kato reciprocity, normalised class, period changes) | unchanged items of a rewritten line |
| Scope (line 793) | IntegralIwasawaTheory §§2.2, 4.1e–4.2, 4.4, 4.6 | yes, all | yes: defect; Baker on the disc and Baker–Brumer; Leopoldt over ℚ; over imaginary quadratic k | — |

- Changed lines: 14 in `README.md` (7 sentences); `Suggested.lean` unchanged; no layer, heading or item removed, retitled or renumbered against the merge base; the folder on `main` is still the merge base's text.
- Source locators checked against the text: 10, all in the sampled and changed §4.3. BIL86: hypotheses (1)–(4), p.350 (BIL86 lines 284–289); Proposition 3.8 and the Leopoldt hypothesis, p.353 (lines 366, 380–381); Proposition 3.17, p.361 (line 542); Lemmas 3.20–3.21 and Theorem 3.22, pp.363–364 (lines 581–605); Theorem 3.24, p.364 (line 618); the remark, p.365 (line 641); no pseudo-null submodule, p.365 (line 644); Proposition 3.26, p.366 (lines 658–664). AHI06 Lemma 1.2.1, p.1010 (line 415). AHII05 Theorem 4.1, p.616 (line 233). The other sampled targets lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved at this head: 17 (table above).
- Library: no statement of Leopoldt's conjecture or of a Leopoldt defect in the pinned Mathlib or Tau Ceti (searched by object), so §4.6 duplicates nothing at the pins.
- Supplier order: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing (its docstring names four headlines as not statable and why), so there is nothing to probe for padding; no `set_option`, no sorry'd data. The automatic checks all passed.
- The pull request's text: its statements about this folder (IntegralIwasawaTheory §4.6 closes this roadmap's Leopoldt gap; citations in 8 consumer roadmaps; every cited roadmap on `main`) agree with the head.
- Overlap check: read AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues (main and open heads) for Leopoldt and Ax–Brumer; none states field-level Leopoldt over an imaginary quadratic field, whose single owner is IntegralIwasawaTheory §4.6; nothing shared.

Source independence: changed passages only: the 7 changed sentences and the route of §4.3 compared with 3 sources (BIL86 pp.350–366, AHI06 p.1010, AHII05 p.616), none shared (the changed sentences are citations and a statement in the roadmap's notation; the route is in English and reorganises a French proof); BRU67 not read. No layer added, removed or reordered, so the arrangement was not compared again; the earlier full review counted BKO21 as the largest share, 33 of 96 locators, contents independent.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005, 2006), Rubin (1991) and Billot (1986); the input changed here is Brumer's 1967 theorem (Ax–Brumer), which discharges Billot's Leopoldt hypothesis. Rests on the README's References and BIL86 p.353.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived, not read. The contract sentence (line 851) and the reference entry (line 878) were checked against the argument of IntegralIwasawaTheory §4.6, not against Brumer's text.

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields (README lines 503, 851, 878) was checked against IntegralIwasawaTheory §4.6's argument, not Brumer's text.
- Licence, carried over from the earlier reviews: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page.
