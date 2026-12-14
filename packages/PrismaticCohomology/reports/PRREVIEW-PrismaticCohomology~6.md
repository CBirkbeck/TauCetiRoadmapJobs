# Review of PrismaticCohomology (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The two changed lines cite EnhancedDerivedSheaves §E5:spectra-comparison.1 in place of the whole layer E5:spectra-comparison, in the *Needs:* line of §2.24 and in its supplier row; at this head that section states the Eilenberg–Mac Lane ring and the equivalence `Mod_{HR}(Sp) ≃ D(R)` for every commutative ring, which is all that the construction of `P⁰` uses, so the narrower citation is correct. Accepted with two small corrections, neither blocking, both carried over unrepaired from the previous review: the two AInfCohomology Lean names in the changed lines are declared nowhere, and, in untouched text of §2.24, the vanishing of `P⁰` on positive homotopy is Lurie's Remark 2.2.7, not the construction and warnings cited. There are no format notes and nothing is left for a human to decide.

The previous review raised no findings. Its two small corrections are not repaired at this head (the folder's text is unchanged since the head it read); they are C01 and C02 below.

## C01 — The Lean names `AInf.Trace.tateFinite` and `AInf.Trace.tateDiagonal` in the two changed lines are declared nowhere

A reader who looks these names up finds nothing, so cannot tell that §2.24 means the `C_p` Tate construction and the spectral Tate diagonal. Neither AInfCohomology's README nor its `Suggested.lean` uses the names, at this head or on `main`, and neither does the pinned Mathlib or Tau Ceti; the only near match at the pin is `RingEquiv.tateDiagonal` (TauCeti/RingTheory/Invariant/TateDiagonal.lean), the algebraic map for a ring automorphism of prime period, which is not the spectral object. AInfCohomology §AI.7.2 states both objects as the units *Circle actions, homotopy fixed points and Tate constructions* and *Spectral Tate diagonal*.

The wording was the same on `main`, but it stands in the two lines this change rewrites: the *Needs:* line of §2.24 (line 2526) and the supplier row (line 2797). The smallest repair is to cite the two units by their titles in both places: "AInfCohomology §AI.7.2 (*Circle actions, homotopy fixed points and Tate constructions*; *Spectral Tate diagonal*)".

## C02 — Untouched text: README §2.24 attributes the vanishing of `P⁰` on positive homotopy to Lurie's Construction 2.2.6 and Warnings 2.2.8, 2.2.10, but it is Remark 2.2.7

In §2.24 the "Prerequisite API" paragraph (line 2528) and the proof route (line 2532) say that `P⁰` kills `π_n` for `n > 0` and is `x ↦ x^p` on discrete algebras, citing Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10. The construction only builds the map; the warnings say it is not `k`-linear and not a ring map on non-discrete algebras. Both properties used are proved in Remark 2.2.7 (same page), which is also what BS22 cites in its proof of Lemma 8.4. In the same section the locator at line 2524 gives "p. 63" twice, while the step of the proof that uses `P⁰` is on p. 64.

The repair is to add "Lur11 Remark 2.2.7" in both places and to write "BS22, Lemma 8.4 and its proof, pp. 63–64". The change does not touch this text, so it belongs to a separate pull request.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| Changed citation: §2.24 → EnhancedDerivedSheaves §E5:spectra-comparison.1 | `k = 𝔽_p` in Lur11 Construction 2.2.6 | `P⁰` lives on `CAlg_k ⊂ Mod_{Hk}(Sp) ≃ D(k)`; `π_n H𝔽_p = 𝔽_p` at `n = 0`, else 0 | §.1 states the EM ring and the module equivalence for every commutative R; §.2 (concrete spectra) is not used | Correct, narrower; none |
| EDS §.1 Check on the cited object | `R = ℤ`, `M = N = ℤ/p` | `π₁(M ∧_{Hℤ} N) = Tor₁^ℤ(ℤ/p, ℤ/p)` | `ker(p : ℤ/p → ℤ/p) = ℤ/p` | Agrees; none |
| §2.24 Tate class `1 ∈ π₁(k^{tC_p})` | `k = 𝔽_p` against `k = ℤ` | `Ĥ^{−1}(C_p; 𝔽_p) = ker(N = p·) = 𝔽_p ∋ 1` | `Ĥ^{−1}(C_p; ℤ) = ker(p : ℤ → ℤ) = 0` | Characteristic p is needed and stated; none |
| §2.24 vanishing on `π_n`, `n > 0` | `n = 1`, `p = 2` and `p = 3` | `π₁ k[p]^{hG} = H^{1−p}(G; k)`: degree −1, −2 | negative-degree group cohomology is 0 | `P⁰ = 0` on `π₁`; none |
| §2.24 (BS22 Lemma 8.4), discrete input | `(ℤ_p, (p))`, `S = 𝔽_p[x]` | `Δ_perf = W(𝔽_p[x^{1/p^∞}])`, `S_perfd = 𝔽_p[x^{1/p^∞}]` | both in degree 0; `H⁰` p-torsion-free; `d = p` regular | True; none |
| §2.24, nonreduced input | `S = 𝔽_p[x]/x²` | Frobenius kills `x` (`x^p = 0`), so `colim_φ S = 𝔽_p`, `Δ_perf = ℤ_p` | in `D≥0`; `p` regular on `ℤ_p` | True; none |
| §2.24, Check on the square-zero algebra | `𝔽_p ⊕ 𝔽_p[1]` | `P⁰` kills the `π₁` class; Frobenius colimit is `𝔽_p` in degree 0 | the identity operation would keep `π₁ = 𝔽_p` | Check true and discriminating; none |
| §2.24, Check that `P⁰` is not linear | `k = 𝔽₄`, `λ ∉ 𝔽₂` | `P⁰(λ·1) = λ² = λ + 1` | `λ·P⁰(1) = λ` | Differ; Check true; none |
| §2.24, zero ring | `S = 0` | `Δ_perf = 0`, `S_perfd = 0` | in `D≥0`; `d` a nonzerodivisor vacuously | True; none |
| C01 | `AInf.Trace.tateFinite`, `AInf.Trace.tateDiagonal` | 0 declarations in any roadmap `Suggested.lean`, AInfCohomology README, or at the pins | §AI.7.2 states both objects by title (AInfCohomology lines 3529, 3561) | C01 |
| C02 | Lur11 locators for `P⁰` | Remark 2.2.7 proves `P⁰(η) = 0` for `n > 0` and Frobenius for `n = 0` (Lur11 lines 1565–1571) | Construction 2.2.6, Warnings 2.2.8, 2.2.10 state neither; BS22 line 2480 cites Remark 2.2.7 on printed p. 64 | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.24 (line 2526) | AInfCohomology §AI.7.2 | yes, at this head (line 3527) | yes: the `C_p` Tate functor and the spectral Tate diagonal, by title | backticked names declared nowhere (C01) |
| §2.24 | EnhancedDerivedSheaves §E5:presentability.2 | yes (line 1625) | yes: *spectra* | unchanged |
| §2.24 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head (line 1910), from this pull request's own revision of that folder | yes: *eilenbergMacLane*, *moduleSpectra_equiv_derived*, every commutative R | the changed citation |
| §2.24 | EnhancedDerivedSheaves §E5:abstract.2 | yes (line 1457) | yes: operadic algebras and modules | unchanged |
| §2.24 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` | yes: derived completion and flatness | unchanged |
| §2.24 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes: completion exchanges, filtered objects | unchanged |
| supplier row (line 2797) | AInfCohomology §AI.7.2; EnhancedDerivedSheaves §§E5:presentability.2, E5:spectra-comparison.1 | yes | yes, as above | same names as C01 |

- The change: 4 changed lines, two citation strings (README lines 2526, 2797). No statement, heading, layer or Lean declaration changed; the README at `66d1f26` is kept layer by layer (3 layers, 0 removed, 0 retitled). The pull request changes 87 READMEs, all in folders it owns, and no other file.
- Source locators opened: 4 (BS22 Lemma 8.4 and its proof, BS22 lines 2473–2487, printed pp. 63–64; Lur11 Construction 2.2.6, Remark 2.2.7, Warnings 2.2.8, 2.2.10, Lur11 lines 1555–1585).
- The seeded sample: none of the 15 targets lies in, or is affected by, the two changed lines; none was reopened.
- Library declarations opened: `RingEquiv.tateDiagonal` (TauCeti/RingTheory/Invariant/TateDiagonal.lean) at the pin; `tateFinite` occurs nowhere at the pins.
- Cross-roadmap citations resolved at this head: the 7 of the table. No citation of the bare layer E5:spectra-comparison remains in the README (2 occurrences, both `.1`).
- Automatic checks: all passed; the note on `import Mathlib` is about form and is not raised. Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings (lines 58, 70, 80, 129) and nothing else. The file is unchanged since `main`; signature, padding and downstream-use checks were not rerun, as no statement, headline or declaration changed.
- The pull request's text: "changes 87 READMEs" matches the 87 files of the diff against the merge base; "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches §§.1 and .2 there. This roadmap's change is covered by the sentence on citations that name a single section. No sentence is contradicted.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, DerivedDeRhamCohomology; nothing shared in the changed passages. The module comparison `Mod_{HR}(Sp) ≃ D(R)` is owned by EnhancedDerivedSheaves §E5:spectra-comparison.1 and only cited here. The other open pull request that changes this roadmap (the one marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only. The two changed lines are citations with no prose; the §2.24 passage they serve was compared with 2 sources (BS22 Lemma 8.4 and proof; Lur11 Construction 2.2.6 to Warning 2.2.10), none shared beyond forced terms. Largest share: BS22, about 260 of 380 locators. No layer added, removed or reordered, so contents were not compared.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, perfectoidization and almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these. Rests on the README's overview and its sources.

## Not verifiable

- none within the changed passages.

## Source issues

- none

## For the human reviewers

- none
