# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at 0aacbae)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 106 changed lines since `7bd4391`. All 53 changed lines replace whole-layer citations of AutomorphicLFunctionsAndLocalFactors by section citations (and repoint Fourier analysis to AnalyticNumberTheoryPartII §5.3g); each new citation was opened in the supplier at this head and compared with what the citing section uses. Changes are needed: four narrowed citations name a section that does not state what is used, or drop a section the same passage relies on (§10.1 support uniqueness, §9.5 strip bounds and functional equation, the Needs lines of §§8.2 and 10.3, and Schwartz convolution in the supplier contract). There are also three format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §10.1 cites the local Rankin–Selberg L-factor and functional equation for almost-everywhere support uniqueness, which is the isobaric strong multiplicity one theorem

A reader who follows the citation finds two local statements and no global uniqueness theorem, so the definition's well-posedness claim reads as unsupported. In the statement of 10.1 (README line 1606) the text now says "nongeneric almost-everywhere support uniqueness from AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2". At this head §AL.3.2.3 is "The Rankin–Selberg local L-factor" (the generator of the fractional ideal of local integrals) and §AL.3.3.2 is "The local Rankin–Selberg functional equation" (existence of the local γ). The statement used, that agreement of unramified components almost everywhere determines the cuspidal support of an automorphic constituent, is §AL.3.7.2 "Strong multiplicity one for isobaric sums", which the *Needs:* line of the same section (line 1636) already cites.

Smallest change: in line 1606 write "from AutomorphicLFunctionsAndLocalFactors §AL.3.7.2".

## R02 (P2) — §9.5 takes the vertical-strip bounds from §AL.3.9.2, which only defines the boundedness predicate, and its *Needs:* line omits the functional equation and the standard function its statement cites

§9.5 asserts that `L(s,π×τ)` and `L(s,π∨×τ∨)` are bounded on vertical strips and satisfy a functional equation, importing "continuation, functional equations, pole criterion, nonvanishing on Re(s)=1 and vertical-strip bounds from AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.9.2" (route, line 1574; the same three sections on the *Needs:* line 1576 and in the Dependencies of Layers 9 and 10, lines 1584 and 1774). At this head §AL.3.9.2 defines boundedness on finite vertical strips and proves its closure under products, translations and reflection; it proves no bound for any L-function. The bounds for "the Hecke datum when k=1 and the Rankin–Selberg datum of unequal ranks when k≥2" are the pinned-niceness theorems of §AL.3.9.4 (first and third bullets), which is not cited. The functional equation is §AL.3.6.2, and the statement (line 1562) defines `Λ(s,α×τ)` as "the completed GL₁×GL_k Rankin–Selberg function of … §§AL.2.4.1, AL.3.6.2"; neither section is on the *Needs:* line. Before the change "Layer AL.3" covered §§AL.3.6.2 and AL.3.9.4; the narrowed list does not, so the prerequisite graph schedules §9.5 without the two theorems it imports.

Smallest change: in lines 1574, 1576 and 1584 cite `AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.2 and AL.3.9.4` (§AL.3.9.2 for the predicate, §AL.3.9.4 for the bounds), and add §AL.3.9.4 to the Layer 10 list in line 1774.

## R03 (P2) — The narrowed *Needs:* lines of §8.2 and §10.3 omit sections that their own statements and routes use

The *Needs:* lines are what work is scheduled from, and the purpose of this change is to make them exact; two of them now miss a section the text beside them names.

- §8.2 (line 1423) lists "§§AL.3.6.1, AL.3.6.2". Its statement uses `L(2s+c−1,τ×θ⁻¹τ)` "as a nonzero denominator on its right boundary" and its route says "Use global RS holomorphy/nonvanishing". Nonvanishing of the partial Rankin–Selberg function on `Re(s)≥1` is §AL.3.6.3; §AL.3.6.2 is the global functional equation, which the section does not invoke. Layer 8's Dependencies (line 1463) does list §AL.3.6.3.
- §10.3: the route (line 1692, changed here) says "The analytic inputs are the Rankin–Selberg integral representations and their unfolding (AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1, AL.3.5.3)", but the *Needs:* line (1696) lists §§AL.3.2.3, AL.3.6.1, AL.3.6.2, AL.3.9.2, AL.3.9.5, AL.3.9.6 and neither of those two; the Layer 10 Dependencies (1774) omits §AL.3.5.3 as well.

Smallest change: add §AL.3.6.3 to line 1423; add §§AL.3.2.1 and AL.3.5.3 to line 1696 and §AL.3.5.3 to line 1774.

## R04 (P2) — The supplier contract attributes Schwartz convolution to AnalyticNumberTheoryPartII §5.3g, which states none

The contract (line 1838) now reads "Use AnalyticNumberTheoryPartII §5.3g for Schwartz–Bruhat spaces, Fourier inversion and Schwartz convolution". §5.3g ("Local characters, self-dual measures and Fourier inversion") gives the Pontryagin self-duality, the spaces `S(V)`, the self-dual measure, inversion, lattice and Gaussian transforms and partial transforms; the word convolution does not occur in it. The roadmap does use it: the route of §7.2 says "Justify each Fourier exchange with Schwartz convolution and Dixmier–Malliavin", §7.1 absorbs Φ "by Fourier convolution", §7.3 uses "convolution to realize its order at every point", and the only Fourier supplier on their *Needs:* lines is now §5.3g. On `main` the clause pointed at Layer AL.0, whose only convolution statement is §AL.0.3.9 (`S(F)` as a module over `S(F^×)` at a finite place, rank one), so that section does not give the matrix-space statement either.

Smallest change: drop "and Schwartz convolution" from the §5.3g clause and say where the convolution facts of §§7.1–7.3 come from: either state the one used (convolution of `S(Mat_c(F))` against the (k,c)-model vectors along the adjacent unipotent block, with the Dixmier–Malliavin factorization at infinity) as part of §7.1, or cite the section of a supplier that states it.

## N01 — The new supplier has no subsection of its own in the contracts

AnalyticNumberTheoryPartII is now cited on fourteen lines, but its contract is the opening clause of `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1838). A `### From TauCetiRoadmap.AnalyticNumberTheoryPartII` subsection holding that clause would let a reader find it.

## N02 — Wording left by the replacement

Line 268: "Use the AnalyticNumberTheoryPartII §5.3g for … and the AutomorphicLFunctionsAndLocalFactors §AL.2.1.3 for …" (two stray articles). Line 1782: "§§AL.3.7.2, AL.3.9.5 and AL.3.9.6 owns" (plural subject). On *Needs:* lines this change edits, a few ids still stand without a sign: "AutomorphicLFunctionsAndLocalFactors AL.1.3.1" (line 1696) and "AL.3.1.1 …, AL.3.1.2 …, AL.3.2.1 … and AL.3.3.2" (line 1766); `§`/`§§` there would match the rest.

## N03 — Untouched text: README, extraction line numbers as locators throughout

The README cites its sources by "CFK line N", "CPS94 lines …" and the like (about a hundred places, and the References section says line locators refer to numbered extractions). A reader holding the published or arXiv text cannot resolve them; the theorem, equation and printed page beside each one suffice. For a separate change.

## Verified sound

Adversarial table (the diff changes no statement; rows are statements the changed text cites or a finding touches).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §9.5 entireness criterion vs §AL.3.6.1 pole criterion | k=1, `α=τ⁻¹` (so `ατ=1`); k=1, `ατ=\|·\|^(it)` | §AL.3.6.1 at n=m=1: poles at `iσ`, `1+iσ` iff `α⁻¹≅τ\|·\|^(iσ)`, i.e. `ατ=\|·\|^(−iσ)`; ατ=1 gives completed zeta, poles at 0, 1 | agrees | none |
| §9.5 strip bounds | Hecke datum k=1; RS datum k≥2 | §AL.3.9.2: predicate + closure only; §AL.3.9.4 bullets 1, 3: the bounds | cited section lacks the theorem | R02 |
| §10.1 support uniqueness | cited §§AL.3.2.3, AL.3.3.2 vs §AL.3.7.2 | local gcd and local γ vs "equality a.e. determines cuspidal support" | wrong section | R01 |
| §8.2 nonzero denominator | `L(2s+c−1)` at `Re(s)=(2−c)/2`: argument real part 1 | §AL.3.6.3: no zeros on `Re≥1`; §AL.3.6.2: functional equation only | Needs lacks §AL.3.6.3 | R03 |
| §10.3 right convergence from §§AL.4.1.1, AL.3.3.8 | `\|α\|≤q^σ₀`, `\|β\|<q^(1/2)` | `\|αβq^(−s)\|<q^(σ₀+1/2−Re s)`; `Σ_v q_v^(−x)` converges for x>1, so `Re(s)>σ₀+3/2` | agrees with the text; §AL.3.3.8 gives the strict bound | none |
| §10.3 ψ-change at rank one vs §AL.1.3.1 (3.29) | N=k=1, b=2 over ℚ | `\|b\|^(s−1/2)ω(b)` = `ω_Π(b)^k ω_τ(b)^N \|b\|^(Nk(s−1/2))`; `\|2\|_∞\|2\|₂=2·½=1` | agrees | none |
| §7.1 exponent vs §§AL.2.1.2, AL.3.2.1 | k=1; c=1; (k,c)=(1,2), (2,1) | `s−(kc−2c+1)/2`: `s+(c−1)/2` = GJ `s+(n−1)/2`, n=c; `s−(k−1)/2` = RS `s−(n−m)/2`, n=k, m=1; `s+1/2`; `s−1/2` | agrees | none |
| §2.2 denominator vs §AL.1.2.1 | n=1, unramified χ | one factor `L_F(2s+1,χ\|F×)=(1−tq^(−2s−1))⁻¹` with `t=χ(ϖ)`; §AL.1.2.1 `L(s,ω)=(1−tq^(−s))⁻¹` | agrees | none |
| contract: convolution in §5.3g | text of §5.3g | bullets: duality, `S(V)` and self-dual measure, coset/Gaussian transforms, partial transforms; no convolution | not stated | R04 |

Supplier citations of the changed sections (supplier read at this head; AnalyticNumberTheoryPartII is unchanged by the pull request and on `main`).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3, Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | `det(1−T r(t))⁻¹` |
| 1.2, Layer 1 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | yes | `S(V)` on a matrix space, local |
| 1.2, Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2, AL.2.1.3 | yes | yes | integral and convergence, π a character∘det |
| 2.0 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | |
| 2.2 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes | unramified Tate factor |
| 2.2, 2.3, 6.8, Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.2.2 | yes | yes | |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2, AL.1.4.2; AnalyticNumberTheoryPartII §5.3g | yes | yes | |
| 3.4, Layer 3 Dependencies, 8.5, Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.4.2.2 | yes | yes | |
| 4.10, 5.4, 5.6, Layers 4, 5 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes | yes | Schwartz spaces and partial transforms |
| 6.5, 6.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | GL γ and ε |
| 6.6, 10.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1, AL.3.3.2 | yes | yes | |
| 6.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes | unramified determinant comparison |
| 6.7, 6.11 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | yes | both places types |
| 6.9 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes | yes | tempered regularity on `Re(s)>0` |
| 6.11, 9.5, Layers 6, 9 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2, AL.1.4.2 | yes | yes | |
| 7.1, Layer 7 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4, AL.3.2.1, AL.3.2.3 | yes | yes | exponents recomputed above |
| 7.1, 7.2, 7.3 | AnalyticNumberTheoryPartII §5.3g | yes | partly | no convolution: R04 |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.3.2 | yes | yes | |
| 7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.11 | yes | yes | |
| 8.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2 | yes | partly | nonvanishing is §AL.3.6.3: R03 |
| 8.5 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | yes | yes | |
| 9.2, Layer 9 Dependencies, 10.4 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2 | yes | yes | |
| 9.5 (statement) | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.6.2 | yes | yes | absent from its Needs: R02 |
| 9.5, Layer 9 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.9.2 | yes | partly | bounds are §AL.3.9.4: R02 |
| 10.1 (statement) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | no | R01 |
| 10.1, 10.7 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.7.2 | yes | yes | |
| 10.3 | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2, §AL.3.3.8, §AL.4.1.2 | yes | yes | |
| 10.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.6.1, AL.3.6.2, AL.3.9.2, AL.3.9.5, AL.3.9.6 | yes | yes | lacks §§AL.3.2.1, AL.3.5.3: R03 |
| 10.3 (route) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1, AL.3.5.3 | yes | yes | |
| 10.5 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2, AL.3.7.2 | yes | yes | |
| 10.8, Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 | yes | yes | |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.2, AL.3.9.5, AL.3.9.6 | yes | yes | |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1, AL.1.2.1, AL.1.3.1, AL.1.3.2, AL.2.1.2–AL.2.1.4, AL.3.3.8, AL.4.1.1, AL.4.1.2 | yes | yes | |
| Exact supplier contracts | AnalyticNumberTheoryPartII §5.3g | yes | partly | R04 |
| 0.3 | ReductiveGroups Layer 7 | yes | yes | §7.3 parabolics and Levi decompositions; line carried from the merge base |
| 0.3 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes | yes | dual group with Galois action; L-group |
| 2.0 | MetaplecticAutomorphicForms §§6.10a–6.11 | yes | yes | standard doubling factors; local doubling zeta integral |
| 2.0 | SmoothRepresentationsOfLocalGroups SR.2 | yes | yes | Layer SR.2, induction and Jacquet functors; written without `Layer`, carried from the merge base |
| 2.0 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | real representations, globalization §2.7 |
| 2.2 | MetaplecticAutomorphicForms §6.10a | yes | yes | canonical classical factors |
| 2.3 | SmoothRepresentationsOfLocalGroups Layer SR.4 | yes | yes | Satake transform and spherical parameters |
| 2.3 | MetaplecticAutomorphicForms §6.10a | yes | yes | |
| 3.4 | MetaplecticAutomorphicForms §6.10a | yes | yes | |
| 4.10 | AutomorphicFormsOnReductiveGroups §§5.3–5.4 and 6.1–6.2 | yes | yes | Vogan–Zuckerman modules; Hermitian group datum |
| 5.4 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 and §SR.0.4 | yes | yes | induction, Jacquet functors, pairings; admissible duals |
| 5.4 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 5.6 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 5.6 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | tempered representations, Langlands classification |
| 6.6 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 6.6 | SmoothRepresentationsOfLocalGroups Layer SR.4 | yes | yes | |
| 6.6 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | local intertwiners, normalizing factors, continuation |
| 6.7 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | |
| 6.7 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | analytic factors for segments and Langlands quotients |
| 6.7 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 6.8 | SmoothRepresentationsOfLocalGroups Layer SR.4 | yes | yes | |
| 6.8 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 6.9 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 6.9 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | |
| 6.10 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | |
| 6.11 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | |
| 6.11 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 7.2 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 8.2 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | §2.6 ordered Eisenstein residues |
| 8.5 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | |
| 9.2 | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3 | yes | yes | adeles, measures; rational quotients |
| 10.1 | SmoothRepresentationsOfLocalGroups Layer SR.4 | yes | yes | |
| 10.1 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 10.1 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | |
| 10.2 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | |
| 10.2 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | |
| 10.3 | AutomorphicFormsOnReductiveGroups §§3.4–3.5 | yes | yes | restricted tensor products, Flath factorization |
| 10.3 | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3 | yes | yes | |
| 10.3 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | |
| 10.4 | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3 | yes | yes | |
| 10.4 | GL2AutomorphicRepresentationsAndTransfer R16.1.8 | yes | yes | finite Hecke characters with prescribed full local components; written without `§`, carried from the merge base |
| 10.4 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | |
| 10.5 | GL2AutomorphicRepresentationsAndTransfer R16.1.8 | yes | yes | as for 10.4 |
| 10.5 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | |
| 10.5 | AutomorphicFormsOnReductiveGroups §§4.1–4.3 | yes | yes | cuspidal globalization §4.2 |
| 10.5 | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3 | yes | yes | |
| 10.7 | AutomorphicSpectralTheory §§2.1–2.6, Layer 4 and §5.12 | yes | yes | residual spectrum; Franke–Schwermer cuspidal-support decomposition |
| 10.7 | AutomorphicFormsOnReductiveGroups §§3.4–3.5 | yes | yes | |
| 10.8 | EndoscopicTransferAndUnitaryTraceComparison §§6.1, 10.23, 10.26, 10.27, 10.28, 10.29, 10.30 | yes | yes | each heading matches the use named on the line |
| 10.8 | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes | yes | Rodier heredity |
| 10.8 | SmoothRepresentationsOfLocalGroups §§SR.2.3, SR.3.1, SR.3.3, SR.5.1, SR.5.2 | yes | yes | the named units (Whittaker functionals, cuspidal support, mirabolic derivatives, Schwartz submodule, segments) stand in the cited sections |
| Layer 0 Dependencies | ReductiveGroups Layer 7; ReductiveGroupsPartII §§RG2.5.1–RG2.5.2; AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3; AutomorphicFormsOnReductiveGroups §§2.4–2.5 and 2.7 | yes | yes | |
| Layer 0 Dependencies | OrthogonalSpinGroups Layers 0–1; GeometryOfNumbersAndQuadraticArithmetic §2.9; MetaplecticAutomorphicForms §3.2a | yes | yes | orthogonal and Lipschitz groups; signed hermitian forms; split étale Hermitian spaces |
| Layer 1 Dependencies | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 and §SR.0.4; AutomorphicFormsOnReductiveGroups §§2.1–2.7; AutomorphicSpectralTheory §§1.1–1.4, 2.4 and 2.4a; MetaplecticAutomorphicForms §6.2 | yes | yes | Eisenstein convergence; smooth extension; Siegel–Weil section |
| Layer 2 Dependencies | SmoothRepresentationsOfLocalGroups §SR.3.3, Layer SR.4, §§SR.2.1–SR.2.3 and §SR.0.4; AutomorphicFormsOnReductiveGroups §§2.1–2.7; AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | |
| Layer 3 Dependencies | AutomorphicFormsOnReductiveGroups §§2.1–2.7, 3.4–3.5 and 4.1–4.3; AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3; SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | |
| Layer 4 Dependencies | RepresentationTheory/ClassicalGroups Layers 2 and 3; AutomorphicFormsOnReductiveGroups §§2.1–2.7, 5.3–5.4 and 6.1–6.2 | yes | yes | Weyl construction; highest-weight classification |
| Layer 5 Dependencies | ReductiveGroups Layer 7; SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3, SR.0.4, SR.3.3, SR.5.2 and SR.5.3; EndoscopicTransferAndUnitaryTraceComparison §10.29; AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | highest-derivative adapter is in §SR.5.3 |
| Layer 6 Dependencies | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3; SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3, SR.0.4, SR.3.3 and Layer SR.4; AutomorphicFormsOnReductiveGroups §§2.1–2.7; AutomorphicSpectralTheory §§2.1–2.6; EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | |
| Layer 8 Dependencies | AutomorphicSpectralTheory §§2.1–2.6, 4.14a and Layer 4 | yes | yes | number-field residual blocks |
| Layer 9 Dependencies | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3; AutomorphicFormsOnReductiveGroups §§4.1–4.3; AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | |
| Layer 10 Dependencies | SmoothRepresentationsOfLocalGroups; SmoothRepresentationsOfLocalGroupsPartII §3.7; GL2AutomorphicRepresentationsAndTransfer R16.1.8; AutomorphicFormsOnReductiveGroups; AutomorphicSpectralTheory; EndoscopicTransferAndUnitaryTraceComparison; AdelicAlgebraicGroups | yes | yes | the same sections as the rows of 10.1–10.8 |

- Source locators checked against the text: 3 (CFK Definition 2.2, p.9, CFK line 356; CFK §3.5, p.18, CFK line 738; CFK §4.3, p.39, CFK line 1710), for the sampled targets 10.1, 10.2 and 9.2 whose citation lines changed; the other sampled targets fall in text the change leaves as it is.
- Library declarations opened: none (the change touches no Lean and names no declaration).
- Cross-roadmap citations resolved: 97 rows above: 30 distinct sections of AutomorphicLFunctionsAndLocalFactors and AnalyticNumberTheoryPartII §5.3g, and the sections of 12 further roadmaps cited by the changed sections, each heading opened on main.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no declaration changed.
- Dependency check: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: no output, no warning (the file states no declaration; unchanged by the pull request).
- Pull request text: the title and the four bullets agree with the folder's change; no change outside the roadmap folders the pull request names.
- `metadata.toml`: `core = true`, unchanged.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (at this head, which the pull request also revises); the change adds no object, so nothing shared; the other open revision of this folder merges cleanly with this head.

Source independence: changed passages only: the 53 changed lines are supplier citations and carry no source wording, 3 locators compared with 1 source, none shared; largest share CFK, 146 of about 290 keyed locators; contents not compared (the diff adds, removes and reorders no layer).

Research link: the roadmap plans the doubling constructions of unitary standard L-functions (Eischen–Harris–Li–Skinner 2020) and the generalized doubling method giving weak functorial transfer of non-generic cuspidal representations to GL_N (Cai–Friedberg–Kaplan 2024); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's references give them: EHLS, Forum of Mathematics Pi 8 (2020); CFK22, Geom. Funct. Anal. 32 (2022); GK, J. Eur. Math. Soc. 25 (2023); CFK read as arXiv:1802.02637v5. Venues not re-verified at the publishers in this review of the change.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
