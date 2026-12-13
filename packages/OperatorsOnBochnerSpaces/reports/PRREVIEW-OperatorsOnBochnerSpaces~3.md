# Review of OperatorsOnBochnerSpaces (pull request #5506 at 7886790)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `93b9101`. The added statement of Peetre's embeddings in §7.3, its two proof routes, its corollaries, its Check, the new Lean theorem `peetre_embeddings` and the restated `FourierBound` were checked against Peetre's paper, Bergh–Löfström, the pinned libraries and NoncommutativeIntegration §2.7 at this head; no finding. Accepted; one small correction and two format notes, none blocking. The locators into *Analysis in Banach Spaces I*, Appendix C.4, could not be read and are left to the human reviewers.

## C01 — The Conventions say `Suggested.lean` is written against Tau Ceti `2fd255d9`, where three of the modules it now imports do not exist

A reader who checks the file out at the revision the Conventions name cannot build it. The third paragraph of the Conventions (README line 15) reads "`Suggested.lean` uses the manifest versions of Tau Ceti (`2fd255d9`) and Mathlib (`1b1ccf4b`)". The manifest pins Tau Ceti `f98bd9c3` and Mathlib `9a422c5b`, and with this change the file imports `TauCeti.Analysis.Fourier.FourierType.Basic`, `TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic` and `TauCeti.Analysis.Normed.Interpolation.RealMethod.Basic`. None of the three is in the tree at `2fd255d9`; the two interpolation modules first appear by `e3093e52` and the Fourier-type module is present at `f98bd9c3`. The new links `[ELEMENTARY]` and `[FTBOUND]` already point at `f98bd9c3`.

The smallest change: write `f98bd9c3` and `9a422c5b` in that sentence, and drop "The Lean blocks in §§3.3, 6.2 and 6.3 use … at `e3093e52`" or say that `Suggested.lean` itself now uses the interpolation spaces.

## N01 — The *Needs:* line of Peetre's embeddings omits the sections that own the two spaces in its statement

The statement is about the K-method space and Calderón's complex space of a couple, which are NoncommutativeIntegration §2.4 and §2.3; the line (README line 715) lists only NoncommutativeIntegration §2.7. Adding "NoncommutativeIntegration §§2.3–2.4" would let an implementer see the carriers without going through §3.3.

## N02 — The statement can be given an open locator

The reference table cites only *Analysis in Banach Spaces I*, C.4.1–C.4.2, for the embeddings. J. Peetre, *Sur la transformation de Fourier des fonctions à valeurs vectorielles*, Rend. Sem. Mat. Univ. Padova 42 (1969), Théorème 3.1, p. 22 (open on Numdam) states exactly the two inclusions with `1/p + 1/q = 1`, `1/p = (1−θ)/p₀ + θ/p₁`, and its (3.1) is the case of exponents 1 and ∞. A reference entry for it would be welcome.

## Verified sound

Seeded sample: of the fifteen sampled sections only §7.3 lies in the changed or affected text; the others are untouched and unaffected and were not re-reviewed. The README flags no locator as unverified.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.3 Peetre's embeddings, `(X₀,X₁)_(θ,p) ↪ [X₀,X₁]_θ ↪ (X₀,X₁)_(θ,p′)` | couple `(L¹,L²)` on ℝ, Fourier types 1 and 2, θ=1/2 | `1/p = 1/2 + 1/4`, p=4/3, p′=4; left `L^(4/3,4/3)`, middle `L^(4/3)`, right `L^(4/3,4)`; chain holds; with p, p′ swapped `L^(4/3,4) ⊄ L^(4/3)` | true; direction of conjugate pinned | none |
| same, source | Peetre69 Théorème 3.1, p. 22 (rendered page) | source: `(A₀,A₁)_(θ,p) ⊂ [A₀,A₁]_θ ⊂ (A₀,A₁)_(θ,q)`, `1/p+1/q=1`, `1/p=(1−θ)/p₀+θ/p₁`; README identical | agrees | none |
| "Taking `p₀=p₁=1` gives … exponents 1 and ∞ for every complex Banach couple" | `(L¹,L^∞)`, θ, r=1/(1−θ) | `L^(r,1) ⊂ L^r ⊂ L^(r,∞)`; Bergh–Löfström Thm 4.7.1, p. 102; pin has `TauCeti.fourierBound_one_top` (every space at (1,∞), constant 1) | true | none |
| Hilbert couple: the maps identify `(H₀,H₁)_(θ,2)` with `[H₀,H₁]_θ` | p₀=p₁=2 | `1/p = 1/2`, p = p′ = 2; both inclusions between the same two spaces, mutually inverse on the sum space; pin has `TauCeti.fourierBound_two_two` | true | none |
| Check: constant scalar couple at θ=1/2, K-norm `√2·abs x`, complex norm `abs x` | K(t,x)=min(1,t)·abs x, q=2 | `∫₀¹ t dt/t + ∫₁^∞ t⁻¹ dt/t = 2`, root √2; pin: `kMethodConst_half_two = √2`, `KMethodSpace.norm_refl`, complex `norm_refl` gives `‖u‖ = ‖toSum u‖` | true; shows norms equivalent, not equal | none |
| Route, first inclusion (`f(z)=∫ t^(z−θ)u(t) dt/t`) | u truncated to `[1/n,n]` | `f(θ)=∫u dt/t`; `f(j+is)` is the Fourier transform in `log t` of `t^(j−θ)u ∈ L^(pⱼ)(dt/t;Xⱼ)`, so in `L^(pⱼ′)`; §2.7 bound with `qⱼ=pⱼ′∈[2,∞]`; tails → 0 since pⱼ<∞ | route closes | none |
| Route, second inclusion (multiply by `exp(z²−θ²)`) | elementary strip function | modulus `e^(−s²)` on Re z=θ, `≤ e·e^(−s²)` on the boundary; `t^(j−θ)u` is the transform of an `L^(pⱼ)` function; second mean at `(p₀′,p₁′)` gives K-exponent r, `1/r = 1 − 1/p` | route closes; §3.3 covers `p₀′=p₁′=∞` | none |
| Lean `peetre_embeddings` | p₀=1, p₁=2, θ=1/2; p₀=p₁=1; p₀=p₁=2 | `hp` forces `p⁻¹.toReal ∈ [1/2,1]`, so p∈[1,2] finite and unique (3/4→4/3; 1→1; 1/2→2); q=p′∈[2,∞]; `CompleteSpace` on both endpoints explicit; K-space at p is the source | equals the README statement; not closed by a library lemma (no pinned map between the two spaces) | none |
| Lean `FourierBound` (restated) | body at the merge base against `TauCeti.FourierBound` at `V = Euclid d` | both: `∃ U : Lᵖ →L[ℂ] L^q, ‖U‖ ≤ A ∧ ∀ f, Integrable f → U f =ᵐ 𝓕 f` | same proposition; the abbreviation cites the pin instead of restating | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.3 Peetre's embeddings | NoncommutativeIntegration §2.7 | yes, at this pull request's head (the same pull request adds it) | yes: bound `‖K₀‖_(q₀′)‖b₀‖_(q₀) + ‖K₁‖_(q₁′)‖b₁‖_(q₁)` for `1≤qⱼ≤∞`, bounded continuous boundary traces | used with `qⱼ = pⱼ′` |
| From NoncommutativeIntegration (contracts) | NoncommutativeIntegration §2.7 | yes, same head | yes | describes the same use |

Downstream use: Peetre's embeddings, 6 clauses: compatible couple → pinned `TauCeti.CompatibleCouple` (NoncommutativeIntegration §2.2); Fourier type on ℝ → pinned `TauCeti.FourierBound` (§7.1); K-method space → pinned `KMethodSpace` (NoncommutativeIntegration §2.4); complex space → pinned `ComplexMethodSpace` (NoncommutativeIntegration §2.3); exponent relation → hypotheses `hp`, `hq`; identity on the sum space → the two `toSum` maps at the pin.

Overlap check: read BanachValuedMartingales, UMDSpaces, HilbertTransformAndLittlewoodPaleyTheory and BochnerSpaces on main, and searched every open head for the embeddings; nothing shared. The other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only: 4 passages compared with 2 sources (Peetre69 Théorème 3.1 and its proof; Bergh–Löfström Theorem 4.7.1 and its proof), none shared; largest share *Analysis in Banach Spaces I*, all 8 rows of the reference table; its text and contents could not be read; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: §7.3 now states Peetre's 1969 theorem comparing real and complex interpolation under Fourier type, which Peetre applies to inclusions between Besov and Bessel-potential spaces; the README takes it from Hytönen–van Neerven–Veraar–Weis (2016), Appendix C. Rests on the README's sources and on Peetre's paper as read.

- Source locators checked against the text: 2 (Peetre69 Théorème 3.1 with (3.1)–(3.2), p. 22; Bergh–Löfström Theorem 4.7.1, p. 102, `031ce955` line 3096).
- Library declarations opened at the pin: `TauCeti.FourierBound` (`TauCeti/Analysis/Fourier/FourierType/Basic.lean`), `KMethodSpace`, `toSum`, `kMethodConst_half_two`, `norm_refl` (`…/Interpolation/RealMethod/Basic.lean`), `ComplexMethodSpace`, `toSum`, `norm_refl` (`…/ComplexMethod/Basic.lean`), `dense_elementaryStripTraces` (`…/ComplexMethod/Density.lean`), Mathlib `SchwartzMap.instFourierPair` with `[CompleteSpace E]` (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean`).
- Cross-roadmap citations resolved: 1 section (NoncommutativeIntegration §2.7), cited twice.
- Record of the revision: the merge base has 7 layers; the head keeps all, removes no heading and no declaration.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: `sorry` warnings only (73); the elaborated type of `peetre_embeddings` was compared with the README statement, no binder lost.
- No file outside the two folders of the pull request is changed.

## Not verifiable

- *Analysis in Banach Spaces I*, Theorem C.4.1 and Corollary C.4.2, pp. 559–562: the publisher's pages are paywalled and no open copy was found; the numbers and pages were not confirmed. The statement itself was confirmed in Peetre's paper.

## Source issues

- none

## For the human reviewers

- Not tested: *Analysis in Banach Spaces I* carries every row of the README's reference table and could not be read; the wording of the added §7.3 passage was compared with Peetre (1969) and Bergh–Löfström only, not with Appendix C.4.
