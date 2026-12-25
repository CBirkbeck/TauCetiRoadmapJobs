# Review of SchemeAndStackFoundations (pull request #7915 at a2ea18b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `ebd44f1`, all in §§4.26 and 4.27, and of the pull request's title and description. The four small corrections of the previous review are repaired and the repairs are correct: the `m = 2` pointer of §4.26 now says how the two Tau Ceti declarations apply, §4.27(a) names both Stacks lemmas its source rests on, §4.27(b) no longer carries the redundant "projective", and the *Needs:* line of §4.27 lists what both parts use. The description now names all three other pull requests that add a §4.26. Accepted; one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The proof of Lemma 33.48.1 that §4.27(a) now names uses one more input than finiteness of cohomology

§4.27(a) says that Lemmas 33.48.1 and 33.48.2 "both … use the finiteness of coherent cohomology on a proper `k`-scheme, §2.6", and the *Needs:* line follows it. That is true, but the proof of Lemma 33.48.1 (0FD7) also invokes asymptotic Riemann–Roch (Stacks, Proposition 33.45.13 (0BJ8)) at the step where an integral closed subscheme `Z` of positive dimension has `Γ(Z, L^{⊗n}|_Z) = 0` for `n < 0`; no section on the *Needs:* line states it (§5.9 has the numerical polynomial on surfaces only). An implementer who follows the source's proof meets it unannounced.

The route is not mandatory, so a clause would do: either name Proposition 33.45.13 beside the two lemmas, or say that the step needs only that an ample invertible sheaf with a nowhere-vanishing section of a positive power makes `Z` affine, hence finite over `k` (a nonzero section of `L^{⊗−m}|_Z` times a section of `L^{⊗m}|_Z` is a unit or zero in the field `Γ(Z, 𝒪_Z)`).

## N01 — The lists do not yet mention the new sections

As in the previous review: `## Downstream consumers` names nobody for §§4.26–4.27 (TwistedBundlesAndHermitianPencilsPartII uses §4.26 in its 2.1 and §4.27 in its 2.2), and Layer 4's `### Dependencies` could say that §4.26 uses §§0.3 and 0.8 and §4.27 uses §§0.8, 2.6 and 4.13.

## Previous findings

- none: the previous report (of `ebd44f1`) had no finding. Its small corrections and format note stand as follows.
- C01 (three other pull requests add a §4.26; the description named one) — repaired: the description names #7690, #8268 and #8589 and says the second to merge renumbers.
- C02 (*Needs:* of §4.27 incomplete) — repaired: "*Needs:* §§0.8, 2.6 and 4.13; Tau Ceti `…LineBundleClass.IsAmple`, `…LineBundleClass.IsAmple.pullback`", with Lemma 33.48.1 (0FD7) named beside 33.48.2.
- C03 (`m = 2` pointer of §4.26 overclaimed) — repaired: "follows from … (which asks for smoothness of relative dimension 2 on the whole scheme) and …, applied to an open neighbourhood of `x`".
- C04 ("projective" in §4.27(b) implied) — repaired: "(b) if `X` is geometrically normal and geometrically connected over `k`, of dimension at least 2".
- N01 (lists do not mention §§4.26–4.27) — not repaired: written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.26 `m = 2` pointer | the two declarations at the pin; `X` smooth at `x` only, `U ∋ x` open and smooth of relative dimension 2 | first asks `[SmoothOfRelativeDimension 2 f]` globally and an étale residue-field map (`κ(x) = k`: yes); second asks regular stalk of dimension 2 (smooth rational point: yes); `U → X` flat, so blow-up of `U` at `x` is `b⁻¹(U)` | holds as now worded | none |
| §4.27(a) against source | Stacks Lemmas 33.48.1, 33.48.2, 33.48.3 at their tags | 33.48.3: proper, ample, regular section, depth ≥ 2 at closed points, connected ⇒ `Z(s)` connected; proof ends with "33.48.1 or 33.48.2" on `L^{⊗−n}`; depth ≥ 2 ⇒ no closed associated point of `𝒪_X`, so 33.48.1 applies | matches | C01 |
| §4.27(a), sign of `n` | `ℙ²`, `L = 𝒪(1)` | `Γ(𝒪(−n)) = 0` and `H¹(𝒪(−n)) = 0` for `n ≥ 1`; README writes `L^{⊗−n}`, `n ≫ 0`; source writes `n ≪ 0` on `L^{⊗n}` | same statement | none |
| §4.27(b) without "projective" | `X` proper with ample `L`; `ℙ²_k`, `s = x`; `k` imperfect | proper + ample ⇒ projective (Stacks 01VT); `X_k̄` normal connected Noetherian ⇒ integral; closed points have local dimension `dim X ≥ 2`; `(S₂)` ⇒ depth ≥ 2; `Z(s)_k̄ = Z(s_k̄)` | holds | none |
| §4.27(b), ampleness after base change | `IsAmple.pullback` at the pin | hypothesis `[IsAffineHom e]`; `X_k̄ → X` is a base change of `Spec k̄ → Spec k`, affine | applies | none |
| §4.27 Checks against (b) | `ℙ¹`, `𝒪(2)`, `xy`; `ℙ² ⊔ ℙ²` | dimension 1 < 2 and two points; not connected and two lines: both excluded by (b)'s hypotheses | consistent | none |

The rows of the previous review for the untouched statements (§4.26's two statements, its gluing step and its Checks; §4.27's Checks) stand as in the previous review, of `ebd44f1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableReduction §4.1 | yes, on main | yes: blow-up as relative Proj of the Rees algebra, `𝒪(1) = 𝒪(−E)` | line unchanged |
| §4.27 | §0.8 (own) | yes | yes: connected, normal, locally Noetherian ⇒ integral (Properties, Lemma 28.7.7), inside *rational_point_component* | |
| §4.27 | §2.6 (own) | yes | yes: `H^q(X, F)` finite over the base for `X` proper over a Noetherian ring, `F` coherent | |
| §4.27 | §4.13 (own) | yes | yes: Serre's conditions, normal ⇒ `(S₂)` | |

- Source locators checked: 3 of 3 in the change (Stacks Lemmas 33.48.1 (0FD7), 33.48.2 (0FD8), 33.48.3 (0FD9), read at their tags; hypotheses, sign of `n` and the lemmas each proof invokes). No locator is flagged unverified. Seeded sample: of the 15 sampled targets only §4.27 lies in the change; checked as above.
- Library declarations opened at the Tau Ceti pin: `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (Blowup/Point/Smooth.lean), `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (Blowup/Point/ExceptionalCurve.lean), `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat` (Blowup/Pullback.lean), `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.pullback` (LineBundle/Ample.lean); each exists under the name the README writes.
- Cross-roadmap citations resolved: 1 (StableReduction §4.1). The consumer's citations of §§4.26–4.27 in TwistedBundlesAndHermitianPencilsPartII still match; its supplier contract keeps "projective" in (b), which stays true.
- Automatic checks: all passed. Dependency check: `depcheck: 131 roadmaps, 652 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8894460201b2`. The new *Needs:* edges §4.27 → §§0.8, 2.6 create no cycle. Sign check of citations: 0 problems.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 66 `sorry` warnings and no other message; the change does not touch the file.
- Record: against the merge base the pull request adds 89 lines and removes none; 0 layers or items removed, 0 ids changed; no fingerprint of an existing unit changes. `core = true` is set. No change outside the four folders of the pull request.
- Pull request text: title and description read against the head; the description's account of this folder (§§4.26–4.27 added at the end of Layer 4, nothing else changed, three other pull requests adding a §4.26, where the consumer cites them) agrees with the head.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII, and StableReduction Layer 4; shared: the blow-up as a relative Proj with `𝒪(1) = 𝒪(−E)`, owned by StableReduction §4.1 and cited, not restated. The change adds no object.

Source independence: changed passages only; 3 passages (the source clause of §4.27(a), the route of §4.27(b), the `m = 2` sentence of §4.26) compared with 2 sources (Stacks Varieties §33.48; the docstrings of the cited Tau Ceti files), none shared; largest share in the change: the Stacks project, 3 of 3 locators; arrangement not compared, the change adding, removing and reordering no layer.

Research link: the roadmap is the scheme-theoretic base of the arithmetic-geometry roadmaps (README Summary). The added classical results (Stacks project, Varieties §33.48; blow-ups as in EGA II) are used by TwistedBundlesAndHermitianPencilsPartII 2.1–2.2 toward the Tate conjecture for divisors on surfaces over finite fields (both READMEs).

Scope: mainstream mathematics — the change adds classical scheme theory to a roadmap on main. §4.27(a) is Stacks Lemma 33.48.3 (0FD9), read at its tag. §4.26 rests on EGA II (Publ. Math. IHÉS 8, 1961; Numdam scan), Prop. 3.1.8(iii) and §8.1, read there, and on Stacks Lemmas 31.33.13 and 54.3.1.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
