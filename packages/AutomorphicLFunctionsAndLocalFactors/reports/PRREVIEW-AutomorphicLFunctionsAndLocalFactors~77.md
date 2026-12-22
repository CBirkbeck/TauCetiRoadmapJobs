# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted. The 22 changed lines came in with the merge of main; they make the rank-one local theory use one multiplicative measure, giving the units volume 1 at every finite place. The rewritten zeta integrals, Fourier transforms and epsilon factors are correct and agree with both suppliers. There are no findings, small corrections or format notes, and nothing is left for a human to decide.

## Previous findings

The previous report, of `7ae4c71`, had no findings, small corrections or format notes. The pull request's own changes to this folder are the same as at that head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions; AL.1.1.2: unit volume, and Tate's volume `N𝔡^(−1/2)` | q=3, ν=1: `d^×x=(1−q⁻¹)⁻¹dx/abs(x)`, with vol(O)=1, then self-dual vol(O)=3^(−1/2) | (3/2)(2/3)=1; (3/2)(2/3)3^(−1/2)=0.577=N𝔡^(−1/2) | both volumes correct | none |
| AL.1.2.1: `z(s,ω;1_O)=L(s,ω)` for every ν | q=3; (ω(ϖ),s)=(1,1/4), (i,1/4), (1,1/2) | shell sums 4.1638, 0.6340+0.4817i, 2.3660; L the same | equal | none |
| AL.1.2.1 Check, ν=1: transform `q^(−1/2)1_(P^(−1))`, `ε=ω(ϖ)q^(1/2−s)` | q=3; ω(ϖ)=1, s=1/4 | dual integral 2.3447; ε·L(3/4)=2.3447 | equal | none |
| Same Check, factor `q^(−1/2)` dropped | same data | dual integral 4.0611; `q^(1−s)L(3/4)`=4.0611, not 2.3447 | the wrong variant is told apart | none |
| AL.1.2.3: `f_ω=ω⁻¹1_(O×)` has value 1 | q=3, ν=1, ω ramified, any s | integrand 1 on O×: vol(O×)=1; self-dual-based measure gives 0.577 | correct | none |
| AL.1.3.2 Check: same `1_O` for general ν | q=3, ν=1, ω(ϖ)=i, s=1/4 | dual integral 0.4842+1.1037i; `ε·L(1−s,ω⁻¹)` the same | equal | none |
| AL.3.5.1: Check for the theta-Mellin formula (seeded sample, unchanged) | n=2, abs(det g)=3, θ₀=5, abs(a)=2, s=1 | 3·5·2²=60; without n, 3·5·2=30 | as printed | none |

The rows for other untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AnalyticNumberTheoryPartII §5.3g | yes | yes: standard character, self-dual measure `N(𝔇_v)^(−1/2)dx_v` | number-field completions only, as said |
| Conventions; AL.1.1.2, AL.1.2.1, AL.1.2.3 | AnalyticNumberTheoryPartII §5.3j | yes | yes: `O_v^×` has mass 1; `dx/abs(x)` on ℝ, `2dxdy/abs(z)_ℂ` on ℂ | the archimedean measures agree as well |
| AL.1.2.1 | ArithmeticGaloisRepresentations §2.7, Standard-test-function evaluations | yes | yes: `f_ω=1_O` when c=0, zeta value L, transform `q^(−ν/2)1_(ϖ^(−ν)O)` | its ν=1 Check gives the same ε |
| AL.1.2.3 | ArithmeticGaloisRepresentations §2.7, Standard-test-function evaluations | yes | yes: `f_ω=ω⁻¹` on `O^×` when c≥1, zeta value 1 | same unit-mass measure |
| AL.1.1.2 | AdelicAlgebraicGroups Layer 0 | yes | yes: §0.1 gives normalized additive Haar measure and its character `q^(−v(a))` | any nonarchimedean local field, so positive characteristic is covered |
| AL.1.3.2 | AnalyticNumberTheoryPartII §5.3g | yes | yes: `f̂(y)=∫f(x)ψ_v(xy)dx`, a unique self-dual measure, inversion `f(−x)`; any nontrivial ψ is some `ψ_v(a·)` | number-field completions, as the section says; AL.0.3.1 covers positive characteristic |
| AL.1.3.2 | ArithmeticGaloisRepresentations §2.7, Arithmetic character constants and Standard-test-function evaluations | yes | yes: `ε=ω(ϖ^ν)q^((1/2−s)ν)` for unramified ω; the zeta values of `f_ω` and its transform | finite evaluations are over finite extensions of `ℚ_p`; the ℚ₃ value `−i·3^(1/2−s)` agrees |
| supplier table, standard-function evaluations | ArithmeticGaloisRepresentations §2.7 | yes | yes: finite vectors need no scaling; the complex vector carries `π⁻¹` | "directly" is right for the finite case |

- Old normalization: a search of the README found no remaining `q^(ν/2)` test-vector scaling and no sentence giving §5.3j's units another volume; the rank-one uses in AL.1.2.4, AL.1.3.5 and AL.1.6 are consistent with the new text.
- Consumers: EndoscopicTransferAndUnitaryTraceComparisonPartII, which cites AL.1.1.2, AL.1.2.1 and AL.1.2.3, already describes the measure as giving the units volume one.
- Library declarations opened: 3 at the pin, `TauCeti.unitsHaar` and `unitsHaar_unitFiltration_zero` (`TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean:70`, `:78`), and `localZetaIntegral_unitsHaar_indicator_integer_of_unramified` (`TauCeti/NumberTheory/LocalField/TateZeta/Nonarchimedean.lean:343`); they agree with the new normalization.
- Source locators: none added or changed. The seeded Check was recomputed; its locator (Cogdell, Columbia lectures, §1.1.3) is unchanged and was not reopened.
- Automatic checks: all passed. Reruns gave `depcheck: 73 roadmaps, 277 edges, 0 problem(s)` and `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` is unchanged and elaborates with 14 `sorry` warnings and nothing else.
- Record, scope and pull request text: no layer, heading, target or declaration is removed or renumbered; all 35 changed files belong to the pull request. The title, description and merge-order paragraph, which covers the overlap with #3027, remain accurate for this folder.
- Filed text: none found.

Overlap check: read AnalyticNumberTheoryPartII §§5.3g and 5.3j and ArithmeticGaloisRepresentations §2.7 for the changed objects; measures and local zeta integrals at number-field completions are owned by the former, standard evaluations by the latter, and normalized distributions and positive characteristic by this roadmap. For the closest roadmaps, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory and GL2AutomorphicRepresentationsAndTransfer, the previous review's reading stands: the change adds no object.

Source independence: changed passages only; the changed sentences are normalization formulas and supplier citations, with no source text introduced; 0 external sources compared. Largest share remains Cogdell's Fields lectures, 21 of 138 source lines, as recorded previously; contents comparison not repeated because no layer is added, removed or reordered.

Research link: the roadmap states Tate's local and global theory, the Godement–Jacquet standard L-functions (Godement–Jacquet 1972), Rankin–Selberg convolutions and converse theorems (Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell 2004) and Lafforgue's function-field realization (2002), used by p-adic L-function and Euler-system roadmaps; from the README's purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headline sources as the README's references give them (venues not re-verified here): Godement–Jacquet, Springer LNM 260 (1972); Jacquet–Piatetski-Shapiro–Shalika, Amer. J. Math. 105 (1983); Lafforgue, Invent. Math. 147 (2002).

## Not verifiable

- Fingerprint changes: the report on them could not be made at this head, so the kinds given in the pull request's record were not checked.
- Kudla, *Tate's Thesis*, §3, p.117 (the measure convention): the text is not among those supplied. The locator is unchanged; the volumes were checked by computation and against the suppliers.

## Source issues

- none

## For the human reviewers

- none
