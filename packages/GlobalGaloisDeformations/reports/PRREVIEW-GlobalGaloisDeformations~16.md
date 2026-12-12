# Review of GlobalGaloisDeformations (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `61d121e`: the *Needs* line of §4.6 now cites `ModularCurves` Layer 0.3 where it cited the former label Layer 0C. The new citation resolves to the section that states the finite locally free affine quotient, the statement of §4.6 and its three Checks were recomputed, and its three Khare–Wintenberger locators were read at the text; nothing is wrong. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review, of `61d121e`, had no finding, no small correction and no format note. The one line changed since is `main`'s text, taken in by a merge: against `main` the folder's change at this head is the same 93 lines that review read (§3.6a and its matching lines).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.6, citation of `ModularCurves` Layer 0.3 (the changed line) | heading at this head; the former-label table | `### 0.3 Finite quotients and torsors`: item 2, torsor actions of finite locally free group schemes on affine schemes; item 3, finite locally free equivalence relations; table row `Layer 0C → Layer 0.3` | same section as before, under the id its heading carries | none |
| 4.6, quotient by a free action of a formally smooth group | hypotheses against KW final Proposition 2.5 | source: `G` smooth, action free (closed immersion `G × X → X × X`); orbits represented by the invariants, `X → O` smooth, `t_O = t_X/t_G`, `X ≅ O × G` (KW final lines 448–455) | same hypotheses and conclusions; `dim A = dim A^𝒢 + d` follows from `X ≅ O × G` | none |
| 4.6, Check, trivial group | `𝒢 = 1` | `d = 0`, invariants are `A`, `dim A = dim A + 0` | holds | none |
| 4.6, Check, torus on itself | `Ĝ_mᵗ`, translation | `A = 𝒪⟦x₁,…,x_t⟧` of dimension `t + 1`; `A^𝒢 = 𝒪` of dimension 1; `d = t`; `t + 1 = 1 + t`; with `dim A(𝒢) = t + 1` instead: `1 + t + 1 ≠ t + 1` | holds, and tells the two counts apart | none |
| 4.6, Check, `μ_p` on `Sp 𝒪⟦x⟧`, weight one | freeness map on coordinate rings | `x ⊗ 1 ↦ 1 ⊗ x`, `1 ⊗ x ↦ ζ ⊗ x`; image is `𝒪 + (x)`-part only, so `ζ ⊗ 1 − 1` is not reached: not surjective; `𝒪⟦x⟧` has rank `p` over `𝒪⟦x^p⟧` but the fibre at the origin is not a torsor | not free, as stated | none |
| 4.6, finite and mixed diagonalizable groups | `a = ℤ/p`; `a → a′` surjective | KW final Proposition 2.6: free part by 2.5, finite part by the finite locally free quotient, then quotient in stages (lines 518–535) | the README's division between `ModularCurves` 0.3 and the constructions here is the source's | none |

The rows of the previous review for untouched statements stand as in that review, of `61d121e`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.6 | ModularCurves Layer 0.3 | yes (`main` and this head; the pull request does not change that roadmap) | yes | affine fppf quotient by a torsor action of a finite locally free group scheme (item 2) and by a finite locally free equivalence relation (item 3) |
| 4.6 | LocalGaloisDeformationRings §F.0.2 | yes | yes | relative presentations `B⟦x₁,…,x_g⟧ ↠ R` and the dimension count over `B` |
| 4.6 | SchemeAndStackFoundations §§4.3–4.4 | yes | yes | Schlessinger's conditions and theorem, smooth morphisms of functors, used for the representability of the orbit functor |

- Source locators checked against the text: 3 (KW final §2.4, p. 10, line 412; Proposition 2.5 and its proof, pp. 11–12, lines 448–510; Proposition 2.6, pp. 12–13, lines 518–535); printed page numbers read from the running heads.
- Cross-roadmap citations resolved: 3 (table above). Lines 658, 846 and 2506 of the README still write the former label `0C`; it resolves through the table "Labels used by other roadmaps" of ModularCurves, and that text is `main`'s.
- Record: against `main`, 1 heading added (3.6a), none removed or retitled; `Suggested.lean` unchanged.
- Elaboration of `Suggested.lean` at this head: two `sorry` warnings (lines 50 and 65), nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`.
- Seeded sample: 4.6 lies in the changed passage and was checked as above; the other fourteen targets (3.5, 3.6, 3.6a, 4.5, 4.9, 5.2, 5.13, 5.14, 6.1, 6.2, 6.4, 6.7, 7.4, 8.8) are untouched and neither cite nor depend on the changed line; the README flags no locator as unverified.
- Overlaps: no open pull request drops an id this README cites, and this pull request drops none; the listed conflicts are in other folders of the pull request.
- Pull request text: the description lists this folder as its own and covers §3.6a in its count of the sections the general roadmaps receive; no sentence about this folder is contradicted by the head.

Overlap check: read LocalGaloisDeformationRings, PotentialAutomorphyInfrastructurePartII, AutomorphyLiftingBeyondTaylorWiles (as in the previous review; the change touches no owned object); shared: the finite locally free affine quotient, owned by ModularCurves Layer 0.3, which 4.6 cites; the category-cut deformation condition, owned by LocalGaloisDeformationRings §8.6, which 3.6a cites.

Source independence: changed passages only; 1 passage compared with 1 source (KW final §§2.4–2.5: the statement of 4.6 beside Propositions 2.5 and 2.6), none shared beyond what the mathematics forces; largest share of the README's locators KW final (35 citations, against 21 for Gee and 5 for DDT); contents not compared: the change adds, removes or reorders no layer.

Research link: §3.6a is Wiles's description of `℘/℘²` of a deformation ring at an `𝒪`-valued point as a Selmer group (Wiles 1995, in the form of Darmon–Diamond–Taylor 1995, §2.6), the Galois side of the numerical criterion for `R = T`; the roadmap's presentations are those of Khare–Wintenberger (2009) and ACC (2023). Rests on the README's overview and references and on DDT §2.6.

## Not verifiable

- Wiles (1995): the README credits 3.6a to it without a locator; every locator is into DDT, which the previous review read.

## Source issues

- **Error** in DDT at §2.6, the definition before Lemma 2.39, p. 75: the source says the trace-zero group is the intersection of `H¹(G, End⁰M)` with `H¹_D(G, End M)`, as if the first were a subgroup of `H¹(G, End M)`; it should be the intersection with the image of `H¹(G, End⁰M)`, since that map is not injective when `p` divides `d`; affects a stated result.

## For the human reviewers

- none
