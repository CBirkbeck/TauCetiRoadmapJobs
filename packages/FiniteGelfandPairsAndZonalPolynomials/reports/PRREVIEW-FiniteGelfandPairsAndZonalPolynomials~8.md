# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at 784e51d)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 2 lines changed since 5ed94ce found no false or unsupported statement. The one changed sentence, the isometry of §3.1, now names its domain (the bi-`H_n`-invariant functions), which settles the previous small correction; the identity was recomputed on that domain for general μ and for n = 1, 2. There are no small corrections and no format notes. Macdonald's book still could not be read legally, so its locators remain unchecked; that is left to the human reviewers.

## Previous findings

The previous review (at 5ed94ce) accepted with no finding (no R-numbered remark). Its small correction, at this head:

- C01 — repaired: "Prove that `|H_n|⁻¹ch'` is an isometry on the bi-`H_n`-invariant functions from Macdonald’s counting pairing `Σ_g f(g)conj(h(g))` onto degree n with target form `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ`". The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 isometry of `|H_n|⁻¹ch'` on bi-`H_n`-invariant functions, onto degree n with form `2^ℓ z_μ` (changed sentence) | `f=1_(D_μ)`, general μ; n=1; n=2 | `|D_μ|=|H_n|²/(2^ℓ z_μ)`; counting norm `|D_μ|`; image `(|D_μ|/|H_n|)p_μ`, norm `(|D_μ|/|H_n|)²·2^ℓ z_μ=|D_μ|`. n=1: 2=2. n=2: `|D_(2)|=16`, `|D_(1,1)|=8`, 16+8=24 | isometry; distinct double cosets orthogonal on both sides; p(n) cosets, so onto | none |
| Same sentence, the negative control the new domain excludes | n=1, `f=δ_e−δ_s` | not bi-invariant (`f(s)≠f(e)` with `s∈H_1`); counting norm 2, `ch'(f)=0` | excluded by the stated domain | none |
| §3.1 against §3.2 and the Examples on the stated domain | `ω_(2)=1`; `ω_(1,1)` = 1 on `H_2`, −1/2 on the other coset | counting norms 24 and 8+16/4=12; `Z_(2)=p_1²+2p_2`: 8+4·4=24; `Z_(1,1)=p_1²−p_2`: 8+4=12; `(2n)!/dim S^(2λ)` = 24/1, 24/2 | agree | none |

Rows for untouched statements stand as in the previous review, of 5ed94ce.

- Source locators checked against the text: 0 (see Not verifiable); the seeded sample (§§1.1–3.2) rests on Macdonald's book, and of it only §3.1 has a changed passage.
- Library declarations opened: none needed; the diff touches no Lean statement and `Suggested.lean` is unchanged since 5ed94ce.
- Cross-roadmap citations resolved: the changed sentence cites only this roadmap's §3.2 and §2.1; §3.2 opens with the same form `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ`.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Pull request text: the closing paragraph ("§3.1 specifies the isometry domain as bi-`H_n`-invariant functions, with the source counting form and target degree-n form both stated. README.md is the only changed file") agrees with the diff since 5ed94ce; the title and the earlier paragraphs are not contradicted by this head.

Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, SymmetricFunctions as in the previous review; Jack functions and the α-Hall form: MacdonaldPolynomials §3.1; the matching pair, the zonal characteristic and its isometry: this roadmap. The change adds no object. Ownership was checked against the open pull requests whose files were available.

Source independence: changed passages only; 0 passages compared with 0 sources (Macdonald's text could not be read legally); largest share Macdonald 1995, all layer locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The target is Macdonald 1995, Ch. VII §2: the zonal polynomials of (S_2n, H_n) are the Jack functions at α = 2; it consumes the Jack construction of MacdonaldPolynomials §3.1 (Macdonald; Stanley 1989). Rests on the README and the MacdonaldPolynomials README.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: every locator of the sampled sections (VII.1–2 with pages, and the I.5, I.7, I.8 examples of §2.2), including (2.7)–(2.14), pp. 403–405, for the changed sentence. No legal copy is available, as in the previous reviews; the mathematics was computed, the locators were not checked.
- The description's statement that these locators were checked in the author's copy.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator is to Macdonald 1995 (Ch. VII §§1–2, and I.5, I.7, I.8 examples with printed pages 77, 117, 138), unreadable here; wording and arrangement were not compared with the text.
- **Scope.** The roadmap formalises two sections of one textbook chapter; README "References" lists no research article. The link to Jack functions runs through MacdonaldPolynomials, an open pull request by the same author.
- **Licence.** README "Authorship and sources" and the description say the author's own copy of Macdonald was checked; this review could not confirm any locator.
