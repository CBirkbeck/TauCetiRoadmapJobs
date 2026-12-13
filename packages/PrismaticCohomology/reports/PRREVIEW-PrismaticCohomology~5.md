# Review of PrismaticCohomology (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The two changed lines cite EnhancedDerivedSheaves §E5:spectra-comparison.1 in place of the whole layer E5:spectra-comparison, in the *Needs:* line of §2.24 and in its supplier row. At this head that section states the Eilenberg–Mac Lane ring and the module comparison `Mod_{HR}(Sp) ≃ D(R)` for every commutative ring, which is all that Lurie's construction of `P⁰` uses, so the narrower citation is correct. Accepted with two small corrections, neither blocking: the two AInfCohomology Lean names in the same two lines are declared nowhere (this was already so on `main`), and, in untouched text of §2.24, the vanishing of `P⁰` on positive homotopy is Lurie's Remark 2.2.7, not the construction and warnings cited. There are no format notes, and nothing is left for a human to decide.

The previous review of this roadmap raised no findings, so there is nothing to carry over.

## C01 — The Lean names `AInf.Trace.tateFinite` and `AInf.Trace.tateDiagonal` in the two changed lines are declared nowhere

A reader who looks these names up finds nothing. Neither AInfCohomology's README nor its `Suggested.lean` uses them, at this head or on `main`, and neither does the pinned Tau Ceti or Mathlib. So the reader cannot tell that §2.24 means the finite Tate construction for `C_p` and the spectral Tate diagonal. AInfCohomology §AI.7.2 states both objects, as the units *Circle actions, homotopy fixed points and Tate constructions* and *Spectral Tate diagonal*, and its other consumers cite them by those titles. The only near match at the pin is `RingEquiv.tateDiagonal` (TauCeti/RingTheory/Invariant/TateDiagonal.lean): the algebraic map for a ring automorphism of prime period, which is not the spectral object meant here.

The wording was the same on `main`, but it stands in the two lines this change rewrites: the *Needs:* line of §2.24 (line 2526) and the supplier row (line 2797). The smallest repair is to cite the two units by their titles in both places, as "AInfCohomology §AI.7.2 (*Circle actions, homotopy fixed points and Tate constructions*; *Spectral Tate diagonal*)".

## C02 — Untouched text: §2.24 attributes the vanishing of `P⁰` on positive homotopy to Lurie's Construction 2.2.6 and Warnings 2.2.8, 2.2.10, but it is Remark 2.2.7

In §2.24, the "Prerequisite API" paragraph (line 2528) and the proof route (line 2532) say that `P⁰` kills `π_n` for `n > 0` and is `x ↦ x^p` on discrete algebras. They cite Lur11 Construction 2.2.6 and Warnings 2.2.8 and 2.2.10, pp. 34–35. Construction 2.2.6 only builds the map. Warning 2.2.8 says it is not `k`-linear, and Warning 2.2.10 says it is not a ring map on non-discrete algebras. Both properties used are proved in Remark 2.2.7, p. 35, which is also what BS22 cites in its proof of Lemma 8.4.

There is a second slip in the same section. The locator at line 2524 gives "p. 63" twice, but the step of that proof that uses `P⁰` is on p. 64. The repair is to add "Lur11 Remark 2.2.7" to both places, and to write "BS22, Lemma 8.4 and its proof, pp. 63–64". This is text the change does not touch, so it belongs to a separate pull request.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| Changed citation: §2.24 → EnhancedDerivedSheaves §E5:spectra-comparison.1 | `k = 𝔽_p` as in Lur11 Construction 2.2.6 | `P⁰` is defined on `CAlg_k` in `Mod_{Hk}(Sp) ≃ D(k)`; `π_n H𝔽_p` is `𝔽_p` at `n = 0`, else 0 | §.1 (EDS line 1910) states `eilenbergMacLane` and `moduleSpectra_equiv_derived` for every commutative ring; §.2 (concrete spectra) is not used | Correct and narrower; none |
| EDS §.1, Check on the cited object | `R = ℤ`, `M = N = ℤ/p` | `π₁(M ∧_{Hℤ} N) = Tor₁^ℤ(ℤ/p, ℤ/p)` | `ker(p : ℤ/p → ℤ/p) = ℤ/p` | Agrees; none |
| §2.24, Tate input (class `1 ∈ π₁(k^{tC_p})`) | `k = 𝔽_p` against `k = ℤ` | `Ĥ^{−1}(C_p; 𝔽_p) = ker(norm = p·) = 𝔽_p`, which contains 1 | `Ĥ^{−1}(C_p; ℤ) = ker(p : ℤ → ℤ) = 0`, so there is no class | The characteristic-p hypothesis is needed, and is stated; none |
| §2.24, BS22 Lemma 8.4, discrete input | `(ℤ_p, (p))`, `S = 𝔽_p[x]` | `Δ_perf = W(𝔽_p[x^{1/p^∞}])`, `S_perfd = 𝔽_p[x^{1/p^∞}]`, both in degree 0 | In `D≥0`; `H⁰` is p-torsion-free; `d = p` is regular | True; none |
| §2.24, nonreduced input | `S = 𝔽_p[x]/x²` | Frobenius sends `x` to `x^p = 0`, so `colim_φ S = 𝔽_p` and `Δ_perf = ℤ_p` | In `D≥0`; `p` is regular on `ℤ_p` | True; none |
| §2.24, animated input | `S = 𝔽_p ⊗ᴸ_{𝔽_p[x]} 𝔽_p`, with `π₀ = π₁ = 𝔽_p` | `P⁰` kills the `π₁` class, so the Frobenius colimit is `𝔽_p` in degree 0 | §2.24's Check on `𝔽_p ⊕ 𝔽_p[1]` gives the same | True; none |
| §2.24, degenerate input | `S = 0` | `Δ_perf = 0`, `S_perfd = 0` | In `D≥0`; `d` is a nonzerodivisor on 0, vacuously | True when "regular" means nonzerodivisor; none |
| §2.24, Check that `P⁰` is not linear | `k = 𝔽_{p²}`, `λ ∉ 𝔽_p` | `P⁰(λ·1) = λ^p` | `λ·P⁰(1) = λ ≠ λ^p` (as in Lur11 Warning 2.2.8) | True; none |
| C01 | `AInf.Trace.tateFinite`, `AInf.Trace.tateDiagonal` | 0 hits in the roadmaps' READMEs and `Suggested.lean` files, at head and on main; 0 at the pins | §AI.7.2 states both objects by title (AInfCohomology lines 3529, 3561) | C01 |
| C02 | Lur11 locators for `P⁰` on positive homotopy | Remark 2.2.7: `π_n k[pn]^{hG} = 0` for `n > 0`, so `P⁰ = 0` there (Lur11 line 1570, p. 35) | Construction 2.2.6 and Warnings 2.2.8, 2.2.10 state no vanishing | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.24 (line 2526) | AInfCohomology §AI.7.2 | yes, at this head and on `main` (line 3527) | yes: the `C_p` Tate functor and the spectral Tate diagonal, by title | backticked names are declared nowhere (C01) |
| §2.24 | EnhancedDerivedSheaves §E5:presentability.2 (`spectra`) | yes (line 1625; *spectra* at line 1661) | yes | unchanged |
| §2.24 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head (line 1910), from this pull request's own revision of EnhancedDerivedSheaves | yes: *eilenbergMacLane*, *moduleSpectra_equiv_derived*, for every commutative R | the changed citation |
| §2.24 | EnhancedDerivedSheaves §E5:abstract.2 | yes (line 1457) | yes: operadic algebras and modules | unchanged |
| §2.24 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` | yes: derived completion, complete flatness and descent | unchanged |
| §2.24 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes: completion exchanges and filtered objects | unchanged |
| supplier row (line 2797) | AInfCohomology §AI.7.2; EnhancedDerivedSheaves §§E5:presentability.2, E5:spectra-comparison.1 | yes | yes, as above | same names as C01 |

- The change: 4 changed lines (two citation strings, in README lines 2526 and 2797). No statement, heading, layer or Lean declaration changed, so the README at `66d1f26` is kept layer by layer. The pull request changes 87 READMEs, all in folders it owns, and no other file.
- Source locators opened behind §2.24: BS22 Lemma 8.4 and its proof (BS22 lines 2473–2487, printed pp. 63–64); Lur11 Construction 2.2.6, Remark 2.2.7 and Warnings 2.2.8, 2.2.10 (Lur11 lines 1555–1585, printed p. 35).
- The seeded sample: none of the 15 targets lies in, or is affected by, the two changed lines, so none was reopened.
- Cross-roadmap citations: the 7 in the table were resolved at this head. Every EnhancedDerivedSheaves id the README cites (E5:abstract, .1, .2; E5:animation.1, .2, .4; E5:descent; E5:presentability.2; E5:spectra-comparison.1) exists at this head, and no citation of the bare layer E5:spectra-comparison remains.
- Automatic checks: all passed. The note on `import Mathlib` is about form and is not raised.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings (lines 58, 70, 80, 129) and nothing else. The file is unchanged since `main`, so the earlier signature and padding checks stand. Downstream use was not rerun: this review covers a change only, and no statement, headline or declaration changed.
- The pull request's text: "changes 87 READMEs" matches the 87 files of the three-dot diff, and "E5:spectra-comparison → 2" matches §§.1 and .2 (EnhancedDerivedSheaves lines 1910, 1926). This roadmap's change is covered by the sentence on citations that name a single section. No sentence is contradicted.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV and DerivedDeRhamCohomology (scope sections and every citation of §§2.22–2.25). None states `P⁰` or perfectoidization coconnectivity, so nothing is shared. The module comparison `Mod_{HR}(Sp) ≃ D(R)` is owned by EnhancedDerivedSheaves §E5:spectra-comparison.1. GeneralAlgebraicKTheoryPartII §1.3 states a different, K-theoretic comparison, and the other roadmaps that name the comparison cite EnhancedDerivedSheaves. The other open pull request that changes this roadmap (the one marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only. The two changed lines are citations with no prose. The §2.24 passage they serve was compared with 2 sources (BS22 Lemma 8.4; Lur11 Construction 2.2.6 to Warning 2.2.10), and no run of more than five words is shared. Largest share: BS22, 260 of about 380 source citations. No layer was added, removed or reordered, so the comparison of contents was not reopened.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, and perfectoidization with almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these results. This rests on the README's overview and its sources BS22, ALB23 and BL22.

## Not verifiable

- none within the changed passages.

## Source issues

- none

## For the human reviewers

- none
