# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 71 lines added since `6844336`: the four new units AL.4.2.5, AL.4.2.6, AL.5.1.3 and AL.5.3.3, their line under Downstream consumers and four reference entries. Three findings block, all in the new units: AL.5.1.3 defines its two functionals by adelic integrals that diverge and asks to prove that they converge; the sign of a conjugate-self-dual representation in AL.4.2.5 is written with `s` where the source has `s²`; and the epsilon identities of AL.4.2.5 use the local constants of higher-dimensional Weil–Deligne representations, which ArtinRepresentations §2.4 owns and this roadmap cannot cite without a cycle. There are five small corrections and four carried format notes; one point stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## R01 (P2) — The two functionals of AL.5.1.3 are defined by adelic integrals that diverge, and the unit asks to prove that they converge

An implementer of AL.5.1.3 (line 2492) is asked to "define the `(−1)^{m+1}`-distinguished mirabolic functional by the integral over `N_m(𝔸_F)\P_m(𝔸_F)`" and the Whittaker norm "by the integral of `|W|²` over `N_m(𝔸_E)\P_m(𝔸_E)`", and to "Prove that both integrals converge". For a pure tensor these integrals are the products over all places of the local integrals, and the unit itself says that the unramified local factors are `L_v(1, …)/Δ_v`, whose product has a pole of order `r_m` in the numerator against a simple pole of `Δ`. Take `m = 2` and `Π₂ = μ₁ ⊞ μ₂` with two distinct Hecke characters of `E` whose restrictions to `𝔸_F^×` are `η` (so each `As⁻(μ_j)` is trivial and has the pole, `r₂ = 2`). The factor of the norm at an unramified place is `ζ_{E,v}(1)·L_v(1, μ₁μ₂⁻¹)·L_v(1, μ₂μ₁⁻¹)/ζ_{E,v}(2)`; the products of the two `L_v(1, ·)` and of `ζ_{E,v}(2)⁻¹` converge, and `∏_v ζ_{E,v}(1)` diverges, so the integral of `|W|²` over `N₂(𝔸_E)\P₂(𝔸_E)` is `+∞` for every nonzero pure tensor. The same count (`ζ_F(s)²` against `Δ_{GL₂/F}`) makes the first integral diverge. The second Check of the unit ("With two distinct constituents the pole order is 2") describes exactly this case.

The source does not integrate over the adelic quotient: Beuzart-Plessis–Chaudouard–Zydor, §8.1.2 (pp. 76–77; bpcz lines 4132–4147) defines both forms as `(Δ^{S,*})⁻¹ L^{S,*}(1, …)` times the integral over `N(F_S)\P(F_S)`, and says that these expressions converge and do not depend on `S` large; Zhang, §§3.1–3.2, works with the local integrals (3.2) and (3.14) in the same way. The smallest change: define the two forms by that regularized expression, "`(Δ_{GL_m/F}^{S,*})⁻¹ L^{S,*}(1, Π_m, As^{(−1)^{m+1}})` times the integral over `N_m(F_S)\P_m(F_S)` of `W_S η^{(m+1)}`", likewise for the norm, and replace "Prove that both integrals converge, that their unramified local factors outside S give …" by "Prove that the integrals over `F_S` converge, that each local integral at an unramified place outside S equals the local factor of that quotient, so that the expression does not depend on S large".

## R02 (P2) — The sign of a conjugate-self-dual representation in AL.4.2.5 is written with `s`, which does not act on M; the source has `s²`

AL.4.2.5 (line 2408) calls M conjugate-self-dual of sign b when there is a pairing with "`B(x, y) = b·B(y, s(x))` for `s ∈ W_F \ W_E`". M is a representation of `W_E` only, so `s(x)` is not defined, and a reader who drops it, or lets it act trivially, gets the wrong sign. Gan–Gross–Prasad, §3, p. 10 (ggp lines 375–382) has `B(τm, sτs⁻¹n) = B(m, n)` and `B(n, m) = b·B(m, s²n)`, with `s² ∈ W_E`. The square decides the sign: for a character `μ` of `E^×` with `μ|F^× = η` and `B(x, y) = xy`, the element `s²` maps to a non-norm of `F^×`, so `b = μ(s²) = η(s²) = −1` (conjugate-symplectic), while the formula without the square gives `b = +1`. Items (2) and (5) and the hypotheses of AL.4.2.6 and AL.5.3.3 all quantify over this sign.

The change: "`B(τx, sτs⁻¹y) = B(x, y)` for `τ ∈ W_E` and `B(y, x) = b·B(x, s²y)`, for one (equivalently every) `s ∈ W_F \ W_E`". The character above would serve as a Check that tells the two formulas apart.

## R03 (P2) — The epsilon identities of AL.4.2.5 rest on higher-rank local constants that ArtinRepresentations §2.4 owns, and this roadmap cannot cite that section

Items (2)–(4) of AL.4.2.5 and its factor `ε_F(s, M, As^±, ψ_F)` are about `ε(1/2, M, ψ_E)` for a Weil–Deligne representation M of any dimension. The *Needs:* line names AL.4.2.1, AL.4.2.2, AL.1.3 and AL.1.4.2; none of them defines that constant: AL.1.3 is Tate's constant of a character, AL.4.2.2 is about unramified factors, and AL.4.2.1 takes ramified epsilon equalities "as hypotheses", with ArithmeticGaloisRepresentations §2.7, which is again the constant of a quasi-character. The repository states the constant in one place, ArtinRepresentations §2.4 (*Higher-rank local constants and local root numbers*, on `main`): existence and uniqueness after Deligne, the extension to Weil–Deligne pairs, the law for `ψ(b·)` and `W(ρ,ψ)W(ρ∨,ψ) = det ρ(−1)`, which are items (4) and (3) here for finite-image ρ. So (3) and (4) restate that section, and (2), which Gan–Gross–Prasad (Proposition 5.2(2), p. 17) deduce from Deligne's theorem on orthogonal root numbers, has no stated input at all.

AL.4.2.5 cannot simply add the citation: the *Needs:* line of ArtinRepresentations §2.4 cites this roadmap's AL.3.10.3, so the two roadmaps would cite each other. The repair that keeps one direction of supply: move the epsilon part, that is items (2)–(4) and the factor `ε_F(s, M, As^±, ψ_F)`, to a new section at the end of Layer 2 of ArtinRepresentations, resting on its §2.4 (and naming Deligne's orthogonal theorem as the input of (2)); keep in AL.4.2.5 the signs, the representations `As^±`, their L-factors, the L-part of (1), and (5), with ArithmeticGaloisRepresentations §2.5 cited for the L-factor of a Weil–Deligne representation. GanGrossPrasadUnitaryGroups, which is later than both, then cites the two sections.

## C01 — The description does not state the four new units or the citations of them

The description still reads "85 new units in 26 supplier roadmaps", its table row for this roadmap ends at §AL.3.9.7, and for GanGrossPrasadUnitaryGroups it says "twelve contracts become citations of new sections … Its other 22 contracts stay declared". At this head the folder gains AL.4.2.5, AL.4.2.6, AL.5.1.3 and AL.5.3.3 (15 new headings against `main`, not 11), GanGrossPrasadUnitaryGroups cites them in its §§3.1–3.2, 4.3–4.4, 5.1, 5.1a, 5.3, 6.1, 6.1a, 6.5 and 7.2, and the reference list gains four entries. The row should end "§AL.3.9.7, §§AL.4.2.5–AL.4.2.6, §AL.5.1.3, §AL.5.3.3", and the count of new units, the number of contracts of GanGrossPrasadUnitaryGroups that became citations and the number that stay declared should be those of this head. The body is close to GitHub's length limit, so these are replacements of the existing sentences, not additions.

## C02 — The Summary's list of statements made only in characteristic zero now misses AL.4.2.5 and AL.4.2.6

The Summary (line 3) says the roadmap's "local statements are made for every local field F", "except" three groups of statements in AL.3. AL.4.2.5 opens "Let F be a local field of characteristic zero" and AL.4.2.6 is in its setting, so the exception list is now short by the conjugate-dual parameters and signed Asai factors. A clause naming them would make the sentence true again (the Conventions sentence speaks of AL.0–AL.3 only and needs no change).

## C03 — AL.4.2.5 uses tensor induction and the L-factor of a Weil–Deligne representation without citing the sections that state them

`As⁺(M)` is "the tensor induction of M from `W_E` to `W_F`". ArithmeticGaloisRepresentations §7.1 (*Powers, tensor induction, restriction of scalars*, on `main`) defines tensor induction from an open subgroup of finite index, for any group, and the Asai representation with its quadratic twist; its §2.5 states the local factor. Neither is in the *Needs:* line, which reaches §2.5 only through AL.4.2.1. Adding "ArithmeticGaloisRepresentations §7.1 (tensor induction) and §2.5 (local factors)" lets an implementer find the construction instead of making it again.

## C04 — The *Needs:* lines of AL.5.1.3 and AL.5.3.3 omit sections their statements use

Both units assert that a value at `s = 1` is finite and nonzero for an isobaric sum of distinct constituents. The cross factors `L(1, Π_i × Π_j^c)`, `i ≠ j`, are finite by AL.3.6.1, which is listed, and nonzero by Rankin–Selberg nonvanishing on the boundary (AL.3.6.3), which is not. AL.5.1.3 also needs the continuation of the mirabolic Eisenstein series (AL.3.5.2) for the pole of the Asai function, and lists only AL.3.5.1. Finally the units speak of the global and the completed Asai function `L(s, Π, As^±)` without saying that it is the product over the places of F of the factors of AL.4.2.5 at the parameters of the `Π_v`; one clause, with SmoothRepresentationsOfLocalGroups §SR.5.2 (*classical-llc-normalization*) and AL.R.2 for those parameters, would fix the object.

## C05 — Four locators of the new units point beside the statements they support

In the Source line of AL.4.2.5: "Gan–Gross–Prasad, §3, p. 8" is the page that fixes Weil–Deligne representations and the norm of Frobenius; the conjugate-dual pairings are on pp. 10–11. Item (2) is Proposition 5.2(2) on p. 17, not p. 16. The representations `As^±` and item (5) are §7, pp. 24–25 (Proposition 7.4), which the line does not name; "Theorem 6.1, pp. 20–21" is about characters of component groups, which the unit does not state. In AL.5.3.3, "Gan–Gross–Prasad, Conjecture 24.1, p. 90" is a conjecture on periods and central values and supports none of the three assertions of the unit; Harris, Remark 1.4, and Beuzart-Plessis–Liu–Zhang–Zhu, Definition 1.5, are the locators that do. The reference entry for Gan–Gross–Prasad would change with the Source lines.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations; the description already says that #3027 is rebased on this pull request and takes a free number. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## N04 — One citation of EtaleCohomologyFoundations keeps the range the other six replaced

The prerequisites sentence of AL.3.10.14 (line 2107) still reads "EtaleCohomologyFoundations §§F.0–F.6 and F.10.1–F.10.5", while the *Needs:* lines of AL.3.10.3, AL.3.10.9 and AL.3.10.11–AL.3.10.13 and the Layer AL.3 dependencies list the sections. That supplier has no heading F.0, F.2 or F.4, so the range names its ends only by prefix. The line is the same on `main`; the same list would make the seven citations agree. (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `6844336`) had no finding and no small correction. Its remarks:

- N01, N02, N03, N04 — not changed (the lines they concern are untouched); carried above as format notes.

## Verified sound

Citations of other roadmaps in the changed passages. The *Needs:* lines of the four new units cite sections of this roadmap only (AL.1.3, AL.1.4.2, AL.3.3.11, AL.3.5.1, AL.3.5.3, AL.3.6.1, AL.4.2.1, AL.4.2.2 and each other; all nine headings exist at this head). The added paragraph under Downstream consumers names a consumer:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers, added paragraph (line 2607) | GanGrossPrasadUnitaryGroups Layers 3–6, for AL.4.2.5 | yes: *Needs:* of §§3.1, 3.2, 4.3, 5.1, 5.3, 6.5 | yes | a consumer, not a supplier |
| same | GanGrossPrasadUnitaryGroups Layer 5, for AL.4.2.6 | yes: §§5.1, 5.1a, 5.3 | yes | |
| same | GanGrossPrasadUnitaryGroups §§6.1–6.1a, for AL.5.1.3 | yes: §§6.1, 6.1a | yes | |
| same | GanGrossPrasadUnitaryGroups §§4.4, 5.1, 6.1, 6.1a, 7.2, for AL.5.3.3 | yes: those five *Needs:* lines | yes | |
| AL.4.2.5 (statement) | no citation for the higher-rank local constant | ArtinRepresentations §2.4 states it; it needs AL.3.10.3 | no | R03 |
| AL.4.2.5 (statement) | no citation for tensor induction | ArithmeticGaloisRepresentations §7.1 states it | — | C03 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.2.5, sign of a conjugate-self-dual M | `μ` a character of `E^×` with `μ|F^× = η`, `B(x,y)=xy` | source formula: `b = μ(s²) = η(non-norm) = −1`; README formula without the square: `+1` | definition misstated | R02 |
| AL.4.2.5 (2)–(4) | `M = 0`; `M = μ`; split `E = F×F`, `M = (M₁, M₁^∨)`, `ψ_E = (ψ, ψ⁻¹)` | `1 = 1`; `ε(μ)ε(μ⁻¹) = μ(−1)`; `ε(M₁,ψ)ε(M₁^∨,ψ⁻¹) = 1`, agreeing with (2) | true as identities (ggp lines 596–601, 645–647); the constant itself has no cited owner | R03 |
| AL.4.2.5 (5) and Check 2 | `m = 1`, `μ|F^× = 1` | `As⁺(μ) = μ|F^× = 1`, `As⁻(μ) = η`; adjoint of `U(1)` is `η`; sign `(−1)^1 = −1` selects `As⁻` | true (ggp Proposition 7.4, line 913) | locator, C05 |
| AL.4.2.6, second Check | `M = μ|·|^β ⊕ μ|·|^{−β}`, `μ|F^× = 1`, `0 < β < 1/2` | M conjugate-self-dual (`(μ|·|^β)^{c∨} = μ|·|^{−β}`); `As⁺(μ|·|_E^{−β}) = |·|_F^{−2β}`, factor `ζ_F(s − 2β)`, pole at `s = 2β` | Check true; statement true for bounded M | none |
| AL.5.1.3, definition and convergence | `m = 2`, `Π = μ₁ ⊞ μ₂`, `μ_j|𝔸_F^× = η`, `μ₁ ≠ μ₂` | norm factor at `v ∉ S`: `ζ_{E,v}(1)L_v(1,μ₁/μ₂)L_v(1,μ₂/μ₁)/ζ_{E,v}(2)`; product diverges with `∏ζ_{E,v}(1)`; pole orders 2 against 1 | adelic integrals diverge; source regularizes | R01 |
| AL.5.1.3, pole order and first Check | `m = 1`, `μ|𝔸_F^× = 1`; r distinct constituents | `As⁺ = ζ_F`, pair function `ζ_E`, both simple; `As = ∏As(Π_j)·∏_{i<j}L(Π_i×Π_j^c)`, order r; `L(Π×Π^∨)`, order r | pole orders as stated | C04 (*Needs:*) |
| AL.5.3.3 | `a = 1, b = 0`; `η` of `ℚ(i)/ℚ`, `i = 1, 2` | pair factor 1; `L(1,η) = π/4`, `Γ_ℝ(2) = 1/π`, completed value `1/4`; `η² = 1`, `ζ(2)Γ_ℝ(2) = π/6` | Checks true; opposite-parity value = (simple pole)/(simple pole), finite and nonzero | C04, C05 |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | untouched by the diff | as computed at `6844336`: `3·5·2² = 60` with `|a|^(ns)` against 30 with `|a|^s` | stands | none |

The rows for the untouched statements stand as in the previous review, of `6844336`.

- Source locators read against the text: 11 (ggp §3 pp. 8–11, §5 pp. 16–17, Theorem 6.1, §7 pp. 24–25, Conjecture 24.1 p. 90; harris Remark 1.4 p. 3; bpcz §§1.1.2–1.1.6, §8.1.2 with Theorem 8.1.2.1, §10.3.5; bplzz Definition 1.5; zhang-period §§3.1–3.2). Printed page numbers agree with the README's except as in C05.
- Cross-roadmap sections opened: ArtinRepresentations §2.4, ArithmeticGaloisRepresentations §§2.5, 2.7 and 7.1, SmoothRepresentationsOfLocalGroups §SR.5.2, GanGrossPrasadUnitaryGroups (the eleven citing *Needs:* lines).
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged) gave 14 `sorry` warnings and no error or other warning. No change outside `TauCetiRoadmap/` against the merge base.
- Placement of the additions: AL.4.2.5–AL.4.2.6 follow AL.4.2.4 at the end of group AL.4.2, AL.5.1.3 follows AL.5.1.2, AL.5.3.3 follows AL.5.3.2; no old line changed (71 insertions, 0 deletions); no record line on a new unit; the four new units have no Lean declaration and none is statable at the pins (no Weil–Deligne or adelic Whittaker carrier).
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII, and for the new units ArtinRepresentations, ArithmeticGaloisRepresentations and EndoscopicTransferAndUnitaryTraceComparison §11.0h; higher-rank local constants: owner ArtinRepresentations §2.4 (R03); tensor induction and the Asai representation of a group: owner ArithmeticGaloisRepresentations §7.1 (C03); the weak Asai identification for `GL₄` of EndoscopicTransferAndUnitaryTraceComparison is another object. No cited id is dropped by an open pull request and this one drops none; #2772 and #5417 merge cleanly; #3027, #4628 and #4629 conflict, and the description states the order for each.

Source independence: changed passages only; 7 passages of the four new units compared with 5 sources (ggp, bpcz, harris, bplzz, zhang-period), none shared beyond formulas; the arrangement was not compared again, since the diff adds, removes or reorders no layer.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- Deligne's article on the constants of orthogonal representations, which Gan–Gross–Prasad cite for Proposition 5.2, was not opened; R03 names it only as the input their proof states.
- The conflicts of this README with the heads of #3027, #4628 and #4629 were not trial-merged again; the list of conflicting files was taken from the index of the open heads.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.

## Source issues

- **Misprint** in ggp at §3, the definition of a symplectic representation, printed p. 9: the source says the invariance of the form reads `B(τm, τn) = B(n, n)`; it should be `B(τm, τn) = B(m, n)`, as in the orthogonal case on p. 8; affects nothing.

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
