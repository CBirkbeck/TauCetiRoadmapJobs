# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at 5ed94ce)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 5 lines changed since 2aa82be found no false or unsupported statement. The one changed sentence, the isometry of §3.1, now names the form on its target, and the identity was recomputed for general μ and for n = 1, 2. There is one small correction (the sentence does not say that the isometry is on the bi-`H_n`-invariant functions) and no format note. Macdonald's book still could not be read legally, so its locators remain unchecked; that is left to the human reviewers.

## C01 — The isometry of §3.1 holds on the bi-`H_n`-invariant functions only, and the sentence does not name its domain

"Prove that `|H_n|⁻¹ch'` is an isometry from Macdonald’s counting pairing `Σ_g f(g)conj(h(g))` onto degree n" (§3.1, line 157) follows a definition of `ch'(f)` by a sum over all of `S_(2n)` with no domain given, so an implementer may take the domain to be all functions on the group. There the map is not an isometry: for n = 1, `H_1 = S_2`, the function `δ_e − δ_s` has counting norm 2 and `ch'` sends it to `p_1 − p_1 = 0`. On the bi-`H_n`-invariant functions the statement is true (the indicators of the double cosets have counting norm `|D_μ|` and image norm `(|D_μ|/|H_n|)²·2^(ℓ(μ))z_μ = |D_μ|`, and there are as many of them as partitions of n, so the map is onto degree n). Adding "on the bi-`H_n`-invariant functions" after "isometry", or giving that domain where `ch'` is defined, makes the sentence say what is proved.

## Previous findings

The previous review (at 2aa82be) accepted with no finding (no R-numbered remark) and no small correction. Its format note, at this head:

- N01 — repaired: "an isometry from Macdonald’s counting pairing `Σ_g f(g)conj(h(g))` onto degree n with target form `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ` (as in §3.2)". The repair leaves the domain unstated (C01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 isometry of `|H_n|⁻¹ch'` onto degree n with form `2^ℓ z_μ` (changed sentence) | `f=1_(D_μ)`, general μ; n=1; n=2 | `|D_μ|=|H_n|²/(2^ℓ z_μ)`; image norm `(|D_μ|/|H_n|)²·2^ℓ z_μ=|D_μ|`. n=1: 4/2=2=|S_2|. n=2: 64/8=8, 64/4=16 | isometry on bi-invariant functions; p(n) double cosets, so onto | none |
| Same sentence, domain read as all functions | n=1, `f=δ_e−δ_s` | counting norm 2; `ch'(f)=p_1−p_1=0` | fails off the bi-invariant functions | C01 |
| §3.1 target form agrees with §3.2 and the Examples | `Z_(2)=p_1²+2p_2`, `Z_(1,1)=p_1²−p_2`; `ω_(1,1)` = 1 on `H_2`, −1/2 on the other coset | form: 8+4·4=24, 8+4=12; counting norms of ω: 24, 8+16/4=12; `(8p_1²−8p_2)/8=p_1²−p_2` | agree | none |
| §3.1 factor for the probability pairing | general f | `Σ_g|f|² = (2n)!·⟨f,f⟩_G` with `⟨f,f⟩_G=|G|⁻¹Σ|f|²` (Conventions) | correct | none |

Rows for untouched statements stand as in the previous review, of 2aa82be.

- Source locators checked against the text: 0 (see Not verifiable); the seeded sample (§§1.1–3.2) rests on Macdonald's book, and of it only §3.1 has a changed passage.
- Library declarations opened: none needed; the diff touches no Lean statement and `Suggested.lean` is unchanged since 2aa82be.
- Cross-roadmap citations resolved: the changed sentence cites only this roadmap's §3.2, whose first line states the same form `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ`.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Pull request text: the closing paragraph ("§3.1 explicitly names the target degree-n form …; a README-only clarification; Suggested.lean and metadata.toml are byte-identical") agrees with the diff since 2aa82be, which changes the README alone.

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
