# Review of AutomorphicSpectralTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `a918dfc`. Accepted, with no finding: the change is a merge of `main`, which brings in the reordering of Layer 7 that `main` now has (the unitary and residual-Speh Shintani lift leaves §7.0b for a new §7.3, built after §7.0c and before §7.1) and section numbers in three dependency sentences; the pull request's own change to this folder (§§4.5a and 6.4a) is as it was. The moved statements, their Checks, their source locators and their supplier citations were checked and hold, and the stated needs of Layer 7 no longer form a cycle. The earlier small correction is settled; three format notes remain, none blocking, and nothing is left for a human to decide.

## N01 — In §4.5a (line 2237) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## N02 — In the source lines of §7.0b and §7.3, "Theorem E, pp.19–20" of [BH16] would be "p.20"

In the arXiv text of [BH16] the global results and Theorem E begin on the page numbered 20; page 19 is the end of the global notation. The other locators of the line (Theorem D(a)–(b), pp.14–15; §6.7, pp.37–39) are right. The line is `main`'s text, moved with the section.

## N03 — In the needs line of §7.0a, restriction of scalars is in AdelicAlgebraicGroups §1.4, not in the sections cited

The line cites "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients". Measures and quotients are there; restriction of scalars and its local factors are stated in §1.4 of that roadmap. Adding §1.4 to the citation would make it exact. The line is untouched by this change.

## Previous findings

The previous review (of `a918dfc`) had no finding. Its small correction and its format note:

- C01 (the description's order for this folder did not name #4172) — repaired: #4172 has merged into `main`, and this head carries its text of the Layer 4 paragraph ("The isometric packet map of §4.2 uses the wave packets of §3.7 and the norm identity of §3.8") together with this pull request's sentence on the polynomial bound.
- N01 ("there is `k`") — not repaired: "Then there is `k` with `Σ_{τ∈K̂_∞}Σ_π m(π)d(π,τ)(1+λ_π²+λ_τ²)^{−k}<∞`". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.3 Speh lifting formula and its first Check | `k=1`; block sizes for general `k`, `δ` on `GL_n`, `r` conjugate blocks | `k=1`: exponent `(k−1)/2=0`, `u(δ,1)=δ`, right side `∏δ′^(σ^i)=δ_E`. Ranks: `nk` on the left, `r·(n/r)·k=nk` on the right | agrees with [BH16] Theorem D(a) (BH16 line 581) | none |
| §7.3 Check, `GL₁` character, `k=2` | `γ` unitary character, `γν^(1/2)×γν^(−1/2)` on `GL₂` | Langlands quotient `γ∘det`, dimension 1: unitary, no Whittaker functional; lift `(γ∘N)∘det=u(γ∘N,2)`, the case `r=1` | consistent with the formula | none |
| §7.0b classification, Check on the endpoint | `δ=1` on `GL₁`, `k=1`, `α=1/2` | `ν^(1/2)×ν^(−1/2)` has two constituents (trivial, Steinberg): reducible; for `0<α<1/2` irreducible | open range is right | none |
| §7.0b, `u(γ,k)` for unitary generic `γ` | `γ=δ₁ν^α×δ₁ν^(−α)`, `0<α<1/2` | quotient is `ν^αu(δ₁,k)×ν^(−α)u(δ₁,k)`, a complementary block of the classification: unitary | holds | none |
| Order of Layer 7 as the needs lines state it | the graph of the `*Needs:*` lines of §§7.0a–7.3 | 7.0b←7.0a; 7.0c←7.0a, 7.0b; 7.3←7.0a, 7.0b, 7.0c; 7.1←7.0a–7.0c, 7.3; 7.1c, 7.1d←7.1; 7.2←7.1–7.1d: no cycle | agrees with "§7.3 after §7.0c and before §7.1" (line 19) and with the route of [BH16] §6.7 | none |
| Layer 1 and Layer 4 dependency sentences | needs lines of §§1.11, 1.12, 4.11, 4.12, 3.8, 4.2, 4.3 | 1.12←4.11, 4.12; 4.11←1.11; 4.12←1.11, 4.11; 4.2←3.7, 3.8; 4.3←4.2, 1.10: no cycle, each number names the section the sentence describes | agree | none |
| §4.5a "In particular" | `k≥0`; trivial `G`, `k=−1` | `k≥0`: count `≤S(1+R²+λ_τ²)^k`; `k=−1`: `1≤(1+R²)^{−1}` fails | holds for `k≥0` | N01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `a918dfc`.

Supplier citations of the changed sections, resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.0a | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes, Layers SR.1–SR.4 (lines 643, 1509, 2163, 2785) | yes: Hecke algebras, induction and Jacquet functors, admissible representations, spherical representations and Satake | on main; untouched needs line |
| §7.0a | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.4 | yes (lines 392, 402, 412, 422) | yes: archimedean Whittaker comparisons and parameters, restricted tensor realizations, isobaric sums | none |
| §7.0a | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes (line 1231) | yes: local Whittaker uniqueness, used for the normalization `Λ∘A_Π=Λ` | none |
| §7.0a | AdelicAlgebraicGroups §§0.1–0.3, 2.1–2.3 | yes (lines 173, 246, 259, 1340, 1549, 1661) | yes for measures (§§0.1–0.3, 2.2) and quotients (§2.3); restriction of scalars is stated in its §1.4 (line 850) | N03 |
| §7.0a | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.7, 3.4–3.5 | yes (lines 277, 323, 368, 396, 473, 575, 594) | yes: admissibility, real induction, Langlands quotients, Fréchet globalization, restricted tensor products, Flath factorization | none |
| §7.0b (local matching) | SmoothRepresentationsOfLocalGroups SR.4 | yes (line 2785; SR.4.1 at line 2792) | yes: the Satake transform and isomorphism, for the spherical fundamental lemma | none |
| §7.0b (local matching) | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes (line 1231) | yes: local Whittaker uniqueness | none |
| §7.0b (local matching) | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.1.5 | yes (lines 1000, 1026) | yes: the standard local L-factor and the Godement–Jacquet functional equation | none |
| §7.0b (unitary induction classification) | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes, Layers SR.2 and SR.3 (lines 1509, 2163) | yes: induction, Jacquet functors, SR.3.3 tempered representations and the conditional Langlands classification | on main; changed by this pull request elsewhere |
| §7.0b (unitary induction classification) | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes (lines 446, 473) | yes: Speh modules and complementary pairs for `GL_m(ℝ)`, `GL_m(ℂ)`, unitarity, irreducible products, exhaustion, block uniqueness; smooth Fréchet globalization and continuous Whittaker functionals | its line 1388 names §§7.0b and 7.3 as the consumers |
| §7.0c | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.2 | yes (lines 1597, 1626, 1665) | yes: continuation and pole criterion, nonvanishing on the boundary, strong multiplicity one for isobaric sums | none |
| §7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes (line 422) | yes: `GLₙ` isobaric sums | none |
| §7.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.2 | yes (lines 1597, 1626, 1665) | yes, as for §7.0c; the change adds only the internal §7.3 | none |
| §7.1 | ClassFieldTheory §4, Layers 11–12 | yes (Layer 4 at line 593, Layers 11 and 12 at lines 1409, 1513) | yes: the abstract Artin map, global Artin reciprocity, the norm index and the global correspondence | on main |
| §7.1a | AutomorphicLFunctionsAndLocalFactors AL.2–AL.3 | yes, Layers AL.2 and AL.3 (lines 953, 1227) | yes: standard factors, Rankin–Selberg continuation (AL.3.6.1), nonvanishing (AL.3.6.3), isobaric sums (AL.R.4, AL.3.7.2) | cited by layer; untouched needs line |
| §7.1b | ArithmeticGaloisDuality §§R02.3.0d, R02.4.5a–R02.4.5b, R02.4.6 | yes (lines 1353, 3741, 3800, 3868) | yes: finite Galois localization and Sha kernels, finite-coefficient Poitou–Tate, Grunwald–Wang with its exceptional class, all-place kernels and character roots | changed by this pull request elsewhere |
| §7.1b | ClassFieldTheory Layers 11–12 | yes (lines 1409, 1513) | yes: characters and cyclic extensions through global reciprocity and the global correspondence | on main |
| §7.1b | Chebotarev Layer 10 | yes, completed roadmap (line 410, Dirichlet-density Chebotarev) | yes: Frobenius conditions of positive Dirichlet density, which is what an auxiliary prime needs | on main |
| §7.1b | GlobalNumberFields; LocalFieldsRamification | yes, both completed roadmaps (GlobalNumberFields Layer 0 at line 241; LocalFieldsRamification Layer 0 at line 299) | yes: places and completions; residue degrees on the native local carriers | cited by roadmap, without a section |
| §7.1c | GlobalNumberFields; LocalFieldsRamification | yes, as for §7.1b | yes: decomposition at places and multiplicativity of residue degrees | cited by roadmap, without a section |
| §7.1d | AutomorphicLFunctionsAndLocalFactors AL.3 | yes (Layer AL.3 at line 1227; AL.3.6.1, AL.3.6.3, AL.3.7.2 at lines 1597, 1626, 1665) | yes: Rankin–Selberg pole and nonvanishing, isobaric multiplicity one | cited by layer |
| §7.1d | Chebotarev Layer 10 | yes (line 410) | yes: Dirichlet-density Chebotarev | on main |
| §7.3 | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes (lines 1509, 2163) | yes: induction, Jacquet functors, tempered representations and Langlands classification | none |
| §7.3 | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.6–2.7, 3.4–3.5 | yes (lines 277–396, 446, 473, 575, 594) | yes: admissibility, real induction, Langlands quotients, the unitary block classification, Fréchet globalization, restricted tensor products | none |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.4 | yes (lines 392–422) | yes: archimedean parameters, restricted tensor realizations, isobaric sums | none |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.6.1 | yes (lines 1330, 1597) | yes: Rankin–Selberg local factor, continuation and pole criterion | none |
| §7.3 | ClassFieldTheory Layers 11–12 | yes (lines 1409, 1513) | yes: global Artin reciprocity, norm index and the global correspondence | on main |

- Change read: `README.md` only, 32 insertions and 17 deletions; its added and removed lines are those of the commit of `main` that orders the sections (apart from this pull request's one sentence in the Layer 4 paragraph). Against `origin/main` the folder's diff is still `README.md`, 43 insertions and 3 deletions, two headings added (§4.5a, §6.4a), none removed; 8 layers before and after. Every sentence the change takes out of §7.0b stands in §7.3 or stays in §7.0b; the four Checks are kept (three in §7.3, the endpoint Check in §7.0b).
- Source locators checked against the text: 4, all of [BH16] (Theorem D, BH16 line 581, pages 14–15; Theorem E, BH16 line 827, page 20; §6.7, BH16 line 1575, pages 37–39; the order of proof in §6.7, BH16 lines 1576–1593). The seeded sample: §§1.12, 3.8 and 4.12 are named by the changed dependency sentences and resolve to the headings the sentences describe; no sampled section is itself changed.
- Cross-roadmap citations resolved: 27 rows above (every needs line of Layer 7; §7.2 cites no other roadmap); the roadmaps that cite §7.0b (EndoscopicTransferAndUnitaryTraceComparison, GL2AutomorphicRepresentationsAndTransfer, two roadmaps of ShortGRH) use the classification, the tempered-support hypothesis or the local matching, all still in §7.0b.
- Automatic checks: all passed; a run by hand reports only the pull request's own other roadmap folders as changes outside the folder. Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 42, 84) and nothing else; the file is unchanged.
- Other changes of the pull request: every changed file lies under `TauCetiRoadmap/`, in a folder named as the pull request's own.
- Other open pull requests: #4628, #4629 and #4856 conflict in this README, #5417 merges cleanly; the description's line for this folder names #4628, #4856 and #5417, and #4629 carries #4628's text. No id cited here is dropped by one, and this pull request drops none. The pull request's live head has moved past `61d121e` without changing this folder.
- Pull request text: the title and the description's sentence on this folder (§§4.5a and 6.4a, two new suppliers, §0.23 of an existing one) agree with the folder's change against `main`; §7.3 is `main`'s and needs no mention.

Overlap check: read AutomorphicSpectralTheoryPartII (main and open), AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison (main and this head); the change adds no object. Shared object as in the previous review: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier); Part II should cite it.

Source independence: changed passages only; 3 passages compared with 1 source ([BH16]: the statement of the Speh lifting formula, the proof route of §7.3, the classification paragraph of §7.0b), none shared beyond the formula; largest share Yu22, 63 of 310 bracketed locators; the change adds one section inside Layer 7 and no layer, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [AC89] (Arthur–Clozel), Chapter I, Lemma 6.5, p.54, and Chapter II, Theorems A and B, cited in §7.3: the text is not among the sources held; read only as [BH16] §6.7 uses it.
- [Mül98] Corollary 0.3: settled as uncertified (paywalled), as in the previous review.

Automatic checks set aside as false positives: the citation resolver reports four Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`, `SpecialFunctions.legendre_q`, `SpecialFunctions.point_pair_invariant`) although `Suggested.lean` declares them inside nested namespaces, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README; all six are in untouched text. A run of the checks by hand counts the pull request's own other roadmap folders as changes outside this folder.

## Source issues

- none

## For the human reviewers

- none
