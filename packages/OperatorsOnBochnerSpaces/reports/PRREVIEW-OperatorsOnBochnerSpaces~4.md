# Review of OperatorsOnBochnerSpaces (pull request #5663 at e63a8a6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `fcc6408`. The change rewrites the Conventions sentence on library versions, gives Peetre's embeddings in §7.3 an open locator (Peetre, Théorème 3.1, p. 22, with (3.1) for the exponents 1 and ∞), and extends the *Needs:* line of §7.3 to NoncommutativeIntegration §§2.3–2.4; each was checked against Peetre's paper, the manifest, the pinned libraries and NoncommutativeIntegration at this head, and the three remarks of the previous review are repaired. Accepted; no finding, no small correction and no format note. The locators into *Analysis in Banach Spaces I*, Appendix C.4, in untouched text, could not be read and are left to the human reviewers.

## Verified sound

Previous review (one small correction, two format notes), remark by remark:

- C01 (the Conventions named Tau Ceti `2fd255d9` as the version `Suggested.lean` is written against): repaired. The sentence now reads "The roadmap manifest records the versions of Tau Ceti and Mathlib used to build the file", and names no revision; the manifest pins Tau Ceti `f98bd9c3`, at which the three modules exist and the file elaborates.
- N01 (the *Needs:* line of Peetre's embeddings omitted the sections owning the two spaces): repaired. It now reads "NoncommutativeIntegration §§2.3–2.4 and §2.7 for the complex space, the K-method space and the strip boundary estimate".
- N02 (an open locator for the statement): repaired. "[Peetre, Théorème 3.1, p. 22]" stands at the statement and the references carry the entry with volume and pages.

Seeded sample: of the fifteen sampled sections only §7.3 lies in changed or affected text; the others are untouched and unaffected. The README flags no locator as unverified. The diff changes no statement and no Lean declaration; the rows below are the statements the changed text cites.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.3 Peetre's embeddings against its new locator | Peetre69 p. 22 (rendered page), display (3.2) | source: `(A₀,A₁)_(θ,p) ⊂ [A₀,A₁]_θ ⊂ (A₀,A₁)_(θ,q)`, `1/p+1/q=1`, `1/p=(1−θ)/p₀+θ/p₁`, A_j of type p_j; README the same with q=p′ | agrees; Théorème 3.1 is on printed p. 22 | none |
| same, direction of the conjugate | couple `(L¹,L²)` on ℝ, types 1 and 2, θ=1/2 | `1/p=1/2+1/4`, p=4/3, p′=4; `L^(4/3,4/3) ⊂ L^(4/3) ⊂ L^(4/3,4)` holds; swapped, `L^(4/3,4) ⊄ L^(4/3)` | true as written | none |
| "Taking `p₀=p₁=1` gives … exponents 1 and ∞ …, as in Peetre's (3.1)" | Peetre69 p. 22, display (3.1) | (3.1): `(A₀,A₁)_(θ,1) ⊂ [A₀,A₁]_θ ⊂ (A₀,A₁)_(θ,∞)`; p₀=p₁=1 gives 1/p=1, p′=∞; every space has type 1 (`TauCeti.fourierBound_one_top`) | true; (3.1) is that display | none |
| Check: constant scalar couple at θ=1/2, K-norm `√2·abs x`, complex norm `abs x` | K(t,x)=min(1,t)·abs x, q=2 | `∫₀¹ t⁻¹t² dt/t + ∫₁^∞ t⁻¹ dt/t = 1+1 = 2`, root √2; pin `kMethodConst_half_two = √2` | true | none |
| Link `[PEETRE]` with `#page=9` | file pages against printed pages | cover is file page 1, printed 15 is file page 2, so printed 22 is file page 9; entry gives pp. 15–26, the cover says p. 15-26 | lands on Théorème 3.1 | none |
| Conventions: "`Suggested.lean` uses Tau Ceti's real and complex interpolation spaces and its Fourier type bound" | the file's header and `peetre_embeddings` | imports `…Interpolation.RealMethod.Basic`, `…ComplexMethod.Basic`, `…FourierType.Basic`; the theorem uses `KMethodSpace`, `ComplexMethodSpace`, `TauCeti.FourierBound` | true | none |
| Route of the first inclusion against the strip estimate as this head states it | u truncated to `[1/n,n]` | traces `f(j+is)=∫ t^(j−θ)t^(is)u dt/t` bounded and continuous in X_j (u integrable there on a compact set), so f is in the bounded-boundary class of NoncommutativeIntegration §2.7; bound used with `q_j=p_j′` | covered | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.3 Peetre's embeddings | NoncommutativeIntegration §2.3 | yes (on main and at this head) | yes: Calderón's lower complex space `[E₀,E₁]_θ` as the image of evaluation with the quotient norm | the carrier of the middle term |
| §7.3 Peetre's embeddings | NoncommutativeIntegration §2.4 | yes (on main and at this head) | yes: `(E₀,E₁)_(θ,q)`, 1≤q≤∞, by the K-functional with `dt/t` | the carrier of the outer terms |
| §7.3 Peetre's embeddings | NoncommutativeIntegration §2.7 | yes, at this head (this pull request revises it) | yes: `‖K₀‖_(q₀′)‖b₀‖_(q₀)+‖K₁‖_(q₁′)‖b₁‖_(q₁)` for 1≤q_j≤∞ on strip functions with bounded continuous traces | heading anchor of `[STRIP]` unchanged |

Downstream use: not repeated (a review of the change; the statement of §7.3 and its Lean form are unchanged since the previous review).

Overlap check: read BanachValuedMartingales, UMDSpaces, HilbertTransformAndLittlewoodPaleyTheory and BochnerSpaces on main, and searched the open heads for the embeddings; nothing shared. The one other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only: 3 passages compared with 1 source (Peetre69, Théorème 3.1, display (3.1) and the opening of §3), none shared; largest share *Analysis in Banach Spaces I*, all 8 rows of the reference table; its text and contents could not be read; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: §7.3 states Peetre's 1969 theorem comparing the real and complex interpolation spaces of a couple under Fourier type, which Peetre applies to Besov and Bessel-potential spaces; the README also takes it from Hytönen–van Neerven–Veraar–Weis (2016), Appendix C. Rests on the README's sources and on Peetre's paper as read.

- Source locators checked against the text: 2 (Peetre69 Théorème 3.1 with (3.2), p. 22; display (3.1), p. 22; `Peetre69` lines 155–163 and the rendered page).
- Library declarations opened at the pin: `kMethodConst_half_two` (`TauCeti/Analysis/Normed/Interpolation/RealMethod/Basic.lean`), `fourierBound_one_top`, `fourierBound_two_two` (`TauCeti/Analysis/Fourier/FourierType/Basic.lean`); the manifest's Tau Ceti revision `f98bd9c3`.
- Cross-roadmap citations resolved: 3 sections of NoncommutativeIntegration (§§2.3, 2.4, 2.7).
- Record of the revision: the merge base has 7 layers; the head keeps all, removes no heading and no declaration.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: `sorry` warnings only (73); the file is unchanged by this pull request.
- The pull request's title and description agree with the head; no file outside the two folders of the pull request is changed.

## Not verifiable

- *Analysis in Banach Spaces I*, Theorem C.4.1 and Corollary C.4.2, pp. 559–562 (the reference table's row for §7.3, untouched): the publisher's pages are paywalled; the numbers and pages were not confirmed. The statement itself was confirmed in Peetre's paper.

## Source issues

- none

## For the human reviewers

- Not tested: *Analysis in Banach Spaces I* carries every row of the README's reference table and could not be read; the changed §7.3 passages were compared with Peetre (1969) only, not with Appendix C.4.
