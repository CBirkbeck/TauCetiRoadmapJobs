# Review of IntegralHeckeAndGaloisDeterminants (pull request #6636 at 56bcacd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `b8ec3cd`. The one finding of the previous review is repaired: the `*Needs:*` lines of the integral GLₙ Hecke polynomial (3a.1) and of the GSp₄ dual-spin polynomial (3a.2) now cite §0.2, where the unit "Characteristic polynomial and trace of a determinant" stands, and the repair introduces no new problem. Accepted; no findings, no small corrections, no format notes, nothing left for a human to decide.

## Previous findings

- R01 — repaired: both lines (1216 and 1339) now read "*Needs:* §0.2 (characteristic polynomial and trace of a determinant)"; the unit's bold label is at line 199, inside §0.2 (lines 173–341).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3a.1 *Needs:* "§0.2 (characteristic polynomial and trace of a determinant)" | locate the named unit | label at README line 199; §0.2 = lines 173–341; §0.5 starts at 455 | citation points at the unit | none |
| 3a.2 *Needs:* same clause | same | same unit, line 199 in §0.2 | citation points at the unit | none |
| 3a.1 Integral GLₙ Hecke polynomial against the §0.2 convention `χ = Σ(−1)^i Λ_i t^{d−i}` | n = 0, 1, 2 | n=0: `T₀`; n=1: `X − T₁`; n=2: `X² − T₁X + qT₂`, signs `(−1)^i` on both sides, constant `q^{1}T₂` | agrees with §0.2 | none |
| 3a.2 scaled reciprocal identity `P(X) = X⁴Q(q³/X)/Q(0)` | q = T₀ = 2 | `Q(0) = q⁶T₀² = 64·4 = 256`; `P(0) = q⁶T₀⁻² = 64/4 = 16`; `X⁴·q¹²/X⁴ / 256 = 4096/256 = 16` | true as stated | none |
| §0.2 Characteristic polynomial and trace of a determinant (the unit cited) | `det` on 2×2 matrices; `x = 1` | `det(t − x) = t² − tr(x)t + det(x)`: `Λ₁ = tr`, `Λ₂ = det`; `χ(1,t) = (t−1)²`, `Tr(1) = 2 = d` | sound; matches Chenevier §1.10 | none |

The rows for the untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3a.1 Integral GLn Hecke polynomial | IntegralHeckeAndGaloisDeterminants §0.2 (own roadmap) | yes, README line 199 | yes: `χ(x, t)`, its sign convention and the trace | repaired |
| 3a.1 Integral GLn Hecke polynomial | SmoothRepresentationsOfLocalGroups SR.4.3, *gln-generators* | yes, README line 2955 on `main` | yes: the spherical generators `T_i` of GLₙ | unchanged part of the line |
| 3a.2 GSp4 dual-spin Hecke polynomial | IntegralHeckeAndGaloisDeterminants §0.2 (own roadmap) | yes, README line 199 | yes: the same unit | repaired |
| 3a.2 GSp4 dual-spin Hecke polynomial | SmoothRepresentationsOfLocalGroups SR.4.5, *gsp4-spin-polynomial*, *gsp4-galois-comparison* | yes, README lines 3197 and 3221 on `main` | yes: the spin polynomial and its monic comparison | unchanged part of the line |

- Source locators checked against the text: 1 (Chenevier §1.10, printed p. 12: the definition of `χ(r,t)`, `Λ_i` and `Tr`; Chenevier lines 451–461). None of the seeded sample's sections lies in the changed text.
- Library declarations opened: none; the change names no declaration and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 3 on the two changed lines (SR.4.3 *gln-generators*, SR.4.5 *gsp4-spin-polynomial*, *gsp4-galois-comparison*), all on `main` at `79390ee`.
- Record of the revision: 8 layers at the merge base, 8 at the head; no heading, item or Lean declaration removed, renamed or added.
- Dependency check: `depcheck: 36 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the head: exit 0, 20 warnings, each "declaration uses `sorry`".
- Pull-request text: "20 roadmaps" is this folder plus the 19 others; "Use the current section identifiers" and "adds no roadmap targets" hold for this folder at this head. The other open pull request that changes this roadmap (#5417) merges cleanly with this head.
- Downstream use: not rerun (incremental re-review; no statement changed).

Overlap check: read LanglandsParameterStacks, DerivedModuleAlgebra, DeformationAndDerivedPatchingAlgebra; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages compared with 1 source (Chenevier §1.10), none shared (the changed text is a section number in a citation clause); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Chenevier's determinants (2008/2014) and their use for Galois representations attached to torsion Hecke classes (Scholze 2015; Allen et al., potential automorphy over CM fields, cited as ACC), for abelian surfaces (BCGP) and for Ribet's method (Dasgupta–Kakde–Silliman–Wang, cited as DKSW); from the README's sources and consumers section.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists generated from the READMEs, which the description says were regenerated; they are not hand edits outside the folder.

## Source issues

- none

## For the human reviewers

- none
