# Review of IntegralHeckeAndGaloisDeterminants (pull request #6636 at b8ec3cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The two `*Needs:*` lines the change rewrites (the integral GLₙ Hecke polynomial of 3a.1 and the GSp₄ dual-spin polynomial of 3a.2) were checked against the README, the supplier sections they cite and the dependency graph read from the README. Changes are needed: both lines now give §0.5 as the place of the unit "Characteristic polynomial and trace of a determinant", which stands in §0.2, so the dependency they record is the wrong one (one finding, P2). No small corrections, no format notes, nothing left for a human to decide.

## R01 (P2) — The two rewritten `*Needs:*` lines place "Characteristic polynomial and trace of a determinant" in §0.5; the unit is in §0.2, and §0.5 is not what 3a.1 and 3a.2 use

An implementer of the Hecke polynomials of Layer 3a is sent to §0.5 (Amitsur's formula, the Newton identities, pseudocharacter comparisons, the Cayley–Hamilton identity, continuous determinants: none of it used by either target) and is not sent to §0.2, where the definition of `χ(x, t)` and its sign convention, the only thing either target takes from Layer 0, is stated.

In the README the bold label "Characteristic polynomial and trace of a determinant" opens the second unit of "0.2 Scalar-extension laws and degree one" (line 199); "0.5 Characteristic coefficients and trace comparisons" starts at line 455 and has no unit of that title (its nearest is "The characteristic polynomial law χ : R → R", a different object, whose own `*Needs:*` cites the §0.2 unit). The changed lines are 1216 (3a.1) and 1339 (3a.2): "*Needs:* §0.5 (characteristic polynomial and trace of a determinant)". Reading the dependency graph from the README at both commits: at the merge base 3a.1 and 3a.2 have no edge into Layer 0; at this head each has an edge to §0.5 and none to §0.2, and §0.5 itself has no edge to §0.2, so a goal that reaches 3a.1 or 3a.2 acquires all of §0.5 and never §0.2. The text on `main` ("IHG.0, Characteristic polynomial and trace of a determinant") named the right layer and unit; the change made the citation wrong while making it resolvable. The other citations of the same unit in Layer 3a (the *Needs:* line at 1275 and the layer's Dependencies at 1390) still name it by title under Layer IHG.0 and are right.

The smallest change: write `§0.2` in place of `§0.5` on both lines, keeping the parenthesis.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3a.1 *Needs:* "§0.5 (characteristic polynomial and trace of a determinant)" | locate the named unit; read the dependency graph at base and head | unit label at README line 199, inside §0.2 (173–341); §0.5 = 455–657, no such label; edges 3a.1 → {ClassFieldTheory 7.1} at base, → {ClassFieldTheory 7.1, §0.5} at head | citation points at the wrong section | R01 |
| 3a.2 *Needs:* same clause | same | edges 3a.2 → {} at base, → {§0.5} at head; §0.5 → {} (no route to §0.2) | wrong section | R01 |
| 3a.1 Integral GLₙ Hecke polynomial against the §0.2 convention `χ = Σ(−1)^i Λ_i t^{d−i}` | n = 0, 1, 2; zero ring | n=0: `T₀`; n=1: `X − T₁` (q-power `q⁰`); n=2: `X² − T₁X + qT₂`, constant `q^{1}T₂`; zero ring: monic iff `T₀=1` holds trivially | agrees with the Checks and with §0.2, not §0.5 | none |
| 3a.2 scaled reciprocal identity `P(X) = X⁴Q(q³/X)/Q(0)` | general coefficients; q = T₀ = 2 | `X⁴Q(q³/X) = q¹² − q⁹T₁X + q⁶(qT₂+(q³+q)T₀)X² − q⁶T₀T₁X³ + q⁶T₀²X⁴`; dividing by `q⁶T₀²` gives the displayed `P`; `Q(0)=64·4=256`, `P(0)=64/4=16` | true as stated | none |
| §0.2 Characteristic polynomial and trace of a determinant (the unit cited) | `x = 1`; `det ∘ ρ`, d = 2 | `χ(1,t) = (t−1)^d`; `det(t − ρx) = t² − tr·t + det`, so `Λ₁ = tr`, `Λ₂ = det`; Chenevier line 452–461 gives the same definition | sound; it is the unit 3a uses | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3a.1 Integral GLn Hecke polynomial | IntegralHeckeAndGaloisDeterminants §0.5 (own roadmap) | section exists | no: the named unit is in §0.2 | R01 |
| 3a.1 Integral GLn Hecke polynomial | SmoothRepresentationsOfLocalGroups SR.4.3, *gln-generators* | yes, README line 2955 on `main` | yes: the spherical generators `T_i` of GLₙ | unchanged part of the line |
| 3a.2 GSp4 dual-spin Hecke polynomial | IntegralHeckeAndGaloisDeterminants §0.5 (own roadmap) | section exists | no: the named unit is in §0.2 | R01 |
| 3a.2 GSp4 dual-spin Hecke polynomial | SmoothRepresentationsOfLocalGroups SR.4.5, *gsp4-spin-polynomial*, *gsp4-galois-comparison* | yes, README lines 3197 and 3221 on `main` | yes: the spin polynomial and its monic comparison | unchanged part of the line |

- Source locators checked against the text: 1 (Chenevier §1.10, printed p. 12, the definition of `χ(r,t)`, `Λ_i` and `Tr`; Chenevier lines 451–464). None of the seeded sample's sections lies in the changed or affected text.
- Library declarations opened: none; the change names no declaration and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 3 on the two changed lines (table above), all on `main`.
- Record of the revision: 8 layers at the merge base, 8 at the head; no heading, item or Lean declaration removed, renamed or added.
- Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the head: exit 0, 20 warnings, each "declaration uses `sorry`".
- Pull-request text: "20 roadmaps" matches this folder plus the 19 others; the description's claims about this folder ("current section identifiers") fail only as R01 says. Another open pull request (#5417) changes this roadmap and merges cleanly with this head.
- Downstream use: not rerun (review of a change; no statement changed).

Overlap check: read LanglandsParameterStacks, DerivedModuleAlgebra, DeformationAndDerivedPatchingAlgebra; nothing shared (each cites this roadmap's §0.7 or Layer 2 as a consumer, or Tau Ceti's polynomial laws as its own record; the change adds no object).

Source independence: changed passages only; 2 passages compared with 1 source (Chenevier §1.10), none shared (the changed text is a citation clause); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Chenevier's determinants (2008/2014) and their use for Galois representations attached to torsion Hecke classes (Scholze 2015; Allen et al., potential automorphy over CM fields, cited as ACC), for abelian surfaces (BCGP) and for Ribet's method (Dasgupta–Kakde–Silliman–Wang, cited as DKSW); from the README's sources and consumers section.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists generated from the READMEs, which the repository's own check requires to match them; they are not hand edits outside the folder.

## Source issues

- none

## For the human reviewers

- none
