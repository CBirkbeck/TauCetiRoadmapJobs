# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `3ada124`, with the title and description read against this head. Accepted: the four contracts kept on AdelicAlgebraicGroups are now citations of its §3.9, and each of the four named targets there states what §§2.1–2.4 use, for the admissible compact of §3.1; the pin line names the repository's pins; the description's paragraph on this roadmap agrees with the head. There is no finding and no small correction; two format notes on untouched text are carried over, and one question asks whether a further inherited contract can now be cited. Nothing is left for the human reviewers.

## N01 — Untouched text: the Summary (line 3) and the route of §2.1 (line 492) say the roadmap follows a source

"it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: Scope and ownership (line 1563) gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

On `main` and at this head that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Questions for the author

- Can the contract real-plancherel-decomposition (README line 1589, used by §§1.2, 1.3 and 1.7) now be a citation of AutomorphicSpectralTheory §2.27, which this pull request added since the last review and which GanGrossPrasadUnitaryGroups cites for the contract of the same name? §2.27 states inversion `f(g)=∫tr(π(g)⁻¹π(f))μ(π)dπ` on the Harish-Chandra Schwartz algebra of `G(k)`, `G` connected reductive over a local field of characteristic zero, which contains the Schwartz algebra used here; vanishing of all tempered transforms then gives `f=0`, as the route of §1.2 wants. What stopped me from asserting it: §1.3 works on a connected linear semisimple real Lie group `G_s`, which may be a proper open subgroup of the real points (`SO(2,1)⁰` in `SO(2,1)(ℝ)`), and §2.27 is stated for the full group `G(k)` only; I did not check whether every use here reduces to that case.

## Previous findings

The review of `3ada124` had no finding (no R-numbered point). Its other remarks:

- C01 (four AdelicAlgebraicGroups contracts described a case §3.9 no longer omits) — repaired: "Consume §3.9 for the parabolic quotients [G]_P and P(F)N_Q(𝔸)∖G(𝔸) … with the admissible maximal compact K of the Conventions, admissible in the sense of §3.1"; *Needs:* of §§2.1–2.4 name the four targets.
- C02 (old pins) — repaired: "The library pin is f98bd9c3c208db35fc8f57a4d28b8c152fb83008, with Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52", the two revisions of `lake-manifest.json`.
- C03 (seven contracts inherited from `main`) — not repaired: deferred (D01).
- N01, N02 — not repaired; written again above.

## Deferred findings

- D01 — stands

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | AdelicAlgebraicGroups §3.9 (parabolic-quotient-height) | yes | yes: `n_P(y)=inf_{x∈M_P(F)N_P(𝔸)}‖xg‖`, attained, ≥1, proper; `n_P([g])≤‖g‖≤Cn_P([g])^N` on P-Siegel sets | same infimum as §2.1 writes |
| §2.1 | AdelicAlgebraicGroups §§3.1, 3.4–3.6 | yes, four headings | yes (admissible K and Iwasawa; adelic Siegel sets; heights; cusps) | unchanged |
| §2.2 | AdelicAlgebraicGroups §3.9 (parabolic-quotient-height, parabolic-quotient-fibres) | yes | yes: height comparison; fibres of `p_P^Q` in `Y_P^Q(ε)` at most `cε^{−r}`, uniform in y and 0<ε≤1; Siegel sets of P cover `[G]_P` | covering is the first, unnamed, target of §3.9 |
| §2.3 | AdelicAlgebraicGroups §3.9 (parabolic-quotient-fibres, parabolic-quotient-deep-separation) | yes | yes, for the regions `Y_P^Q(t)` cut out by the simple roots of `Δ_0^Q∖Δ_0^P`; §2.3's regions `{d_P^Q>C}` lie in `Y_P^Q(c′C)` by §2.2 (row below) | §2.2 is in the *Needs:* line |
| §2.4 | AdelicAlgebraicGroups §3.9 (parabolic-quotient-volumes, parabolic-quotient-fibres) | yes | yes: `c e^{−2ρ_0(H_0(g))}≤vol([g]U)≤C e^{−2ρ_0(H_0(g))}` on P-Siegel sets, any compact neighbourhood U | gives `Ξ_P≍d_{P,ρ₀}` with §2.2 |
| Layer 2 dependencies; Scope and ownership; supplier contract | AdelicAlgebraicGroups §3.9 | yes | yes, the four named targets, each paraphrased as §3.9 states it | AdelicAlgebraicGroups' consumer row names the same four |

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract sentence, height: `n_P([g])≤‖g‖≤Cn_P([g])^N` | G=P=G_m/ℚ, idele (t,1,1,…) | rational translate a/b has height √(a⁴t²+b⁴t⁻²), minimum at a=b=±1: n_G=√(t²+t⁻²)=‖g‖; C=N=1 | agrees with §3.9 and its Check | none |
| Contract sentence, fibres: `cε^(−r)` uniform in 0<ε≤1 and the point | SL₂/ℚ, P=B, Q=G, level SL₂(ℤ̂) | fibre over z: coprime (c,d)/± with \|cz+d\|²<Im z/ε, so c²<1/(ε Im z); count ≪ε⁻¹; P=Q: one point | agrees; BPCZ Lemma 2.4.4.1 (3) has the same range 0<ε≤1 | none |
| Contract sentence, deep separation | same; ε=1/2 | Im z>ε, c≠0: Im γz≤1/(c² Im z)<1/ε, so C=2 works; C=ε fails at z=e^{iθ}, −1/z | agrees | none |
| §2.3 "imported from §3.9" for `ω_P^Q(C)={d_P^Q>C}` | general P⊊Q; GL₂, B⊂G | each β∈Δ_0^Q∖Δ_0^P is a root in n_P/n_Q, so d_P^Q≤d_{P,β}≤c″e^{β(H_0)} on a P-Siegel set: {d_P^Q>C}⊂Y_P^Q(C/c″). GL₂: {y≳C}⊂{Im z>C/c″} | the bounds of §3.9 transfer with ε replaced by ε/c″ | none |
| §2.4 `Ξ_P≍d_{P,ρ₀}` from parabolic-quotient-volumes | SL₂/ℚ, g=diag(y^{1/2},y^{−1/2}) | 2ρ₀(H₀(g))=log y; vol≍y⁻¹; Ξ=vol^{−1/2}≍y^{1/2}=e^{ρ₀(H₀)} | agrees with the Check of §2.4 | none |
| Admissibility clause of the contract ("which makes K∩M_R(𝔸) admissible") | GL₂/ℚ, K_∞=n(x)O(2)n(−x), x≠0 | n(−x)diag(a,b)n(x)=[[a,x(a−b)],[0,b]], orthogonal only for a=b=±1: excluded by §3.1, so no admissible K fails the clause | true as §3.1 states it | none |
| Pin line | manifest | Tau Ceti f98bd9c3…, Mathlib 9a422c5b… on both sides | equal | none |

The rows for untouched statements stand as in the previous review, of `3ada124`.

- Source locators read: bpcz Lemma 2.4.3.1 (bpcz line 937), (2.4.3.13), Lemma 2.4.3.2, Corollary 2.4.3.3 (lines 976–994), Lemma 2.4.4.1 (3)–(4) (lines 1044–1050, printed p. 207), Lemma 2.4.4.2 (line 1068), (2.4.5.23) (line 1121). Of the seeded sample, §§2.1, 2.2 and 2.3 fall in changed passages and their locators agree; the other twelve targets lie in untouched text.
- Supplier sections read at this head: AdelicAlgebraicGroups §3.9 in full, the admissibility definition, Levi target and Checks of §3.1, the Layer 3 headings and the consumer row for this roadmap (the folder is unchanged since `3ada124`); AutomorphicSpectralTheory §2.27 (new since `3ada124`), for the question above.
- Cross-roadmap citations resolved: the six rows of the citation table; no leftover of the four old labels, and no "must provide" paragraph on AdelicAlgebraicGroups, remains in the README.
- Dependency check: `depcheck: 28 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else; the file is unchanged.
- Against `main`: 96 lines of the README, no heading, layer or Lean declaration removed or renamed; the pull request's changes outside this folder are all in the other roadmap folders it names as its own (54 files in 48 folders).
- Title and description: the paragraph on this roadmap (four contracts become citations of the new §3.9; the archimedean condition of §3.1; §3.9 named in the *Needs:* lines of §§2.1–2.4, the routes of §§2.1–2.3, the Layer 2 dependencies, scope and supplier contract; the pins `f98bd9c` and `9a422c5`) agrees with the head line by line; "README files (48) and six Lean files" agrees with the diff. No sentence about this folder is contradicted.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. #4628 and #4629 do not conflict in this README. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17, PadicHodgeTheory §8.4, ReductiveGroupsPartII §RG2.3.8) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only. Five changed passages (the routes of §§2.1–2.3, the sentence of §2.3, the §3.9 contract sentence) compared with 1 source (bpcz §2.4), none shared beyond the formulas; largest share bplzz, 47 of 91 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- The description beyond what concerns this folder (the counts 94, 82, 88 and 26, the other roadmaps' paragraphs, and whatever follows the cut of the quoted text) was not recounted here.
- Whether AutomorphicSpectralTheory §2.27 covers every use of real-plancherel-decomposition in §§1.2, 1.3 and 1.7: see the question.

## Source issues

- none

## For the human reviewers

- none
