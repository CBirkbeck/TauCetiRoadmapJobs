# Review of RelativeFarguesFontaine (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: since `5ec944d` the folder changed only by a merge of `main` (the Q-Teichmüller lift of §0.12, and the generated progress and status files); the pull request's own 28 lines are as the previous review read them, and no finding remains. The recomputed §0.12 statements hold. Two earlier small corrections remain, both in text this pull request does not change; there are no format notes and nothing for a human to decide. The fingerprint classifications could not be verified.

## C01 — Untouched text: README.md §§6.5, 6.15, 6.16 and the DerivedModuleAlgebra contract cite undeclared names

A reader who searches for these names finds no declaration. In `TauCetiRoadmap/RelativeFarguesFontaine/README.md` they are `AInf.linear_module_patching` (§6.5, lines 1980 and 2020), `BKF.reconstruct` (§6.15, lines 2288 and 2320), `AInf.punctured_spectrum_triviality` and `AInf.analytic_vector_bundle_extension` (§6.16, lines 2324 and 2352), and `DerivedDeRham.perfectInverseSystemEffectivity` (supplier contracts, line 2686). Neither the supplier roadmaps' Lean files nor the pinned Mathlib and Tau Ceti declare them.

In a separate pull request, cite the existing units by title: AInfCohomology §AI.2.1, *Linear module patching across a principal divisor* and *Kedlaya triviality on the punctured spectrum*; §AI.2.3, *Analytic reconstruction of a finite free BKF module* and *Finite free A_inf modules and bundles on punctured analytic Y*; DerivedModuleAlgebra §1.E.1, *Effectivity of compatible perfect systems*.

## C02 — Untouched text: README.md §6.10 and the Tau Ceti contract give the wrong completeness lemma name

The reference cannot be followed at the pin. `TauCetiRoadmap/RelativeFarguesFontaine/README.md`, lines 2179 (§6.10) and 2668 (From Tau Ceti), names `IsAdicComplete.of_le_of_pow_le`; the pinned declaration is `IsAdicComplete.of_pow_le_of_pow_le`, in `TauCeti/RingTheory/AdicCompletion/Pow.lean`, with hypotheses `J ^ k ≤ I` and a power of `I` inside `J`, which is the comparison §6.10(b) uses. Correct the name in a separate pull request.

## Previous findings

The review of `5ec944d` had no findings. Its two small corrections:

- C01 — not repaired: the five undeclared names stand at README lines 1980/2020, 2288/2320, 2324/2352 and 2686 (shifted by four lines by the merge); written again as C01.
- C02 — not repaired: README lines 2179 and 2668 still say `IsAdicComplete.of_le_of_pow_le`; written again as C02.

## Verified sound

| statement | instances tried | roadmap side (computed) | comparison side (computed) | result | change |
|---|---|---|---|---|---|
| §0.12 formula `w_(n,Q)(a,0,…)=Q_n(a)+Σ_(1≤i≤n−1)π^i Q_(n−i)(0)` | §0.11 ghost `Σ_(i≤n)π^i Q_(n−i)(x_i)` at `x=(a,0,…)`; n=1, 2 | n=1: `Q(a)`; n=2: `Q_2(a)+πQ(0)` | §0.11: terms i=0..n; i=n term is `π^n Q_0(0)=0` | agrees; the omitted i=n term vanishes | none |
| §0.12 Check `Q=X^q+π`, `A=O_E`, `a=0` | n=1, n=2 | `w_1([0]_Q)=Q(0)=π≠0`; transport of `(0,0,…)`: `w_2=Q_2(0)+π·Q(0)=Q_2(0)+π²` | ghost of `0` is `0`; `[0]_Q` has `w_2=Q_2(0)` | `[0]_Q≠0` and differs from the transport by `π²≠0` | none |
| §0.12 bullet: transport equals `[a]_Q` when `Q(0)=0` | `Q=(1+X)^p−1` (`Q(0)=0`); `Q=X^q` | all `Q_m(0)=0`, so `w_(n,Q)(a,0,…)=Q_n(a)` | defining ghosts `Q_n(a)` | equal ghosts over torsion-free `O_E[X]`, hence equal | none |
| §0.12 construction: `Q_(n+1)(X)≡Q_n(X^q)` mod `π^(n+1)` | `Q(X)≡X^q` mod `π`, then §0.11 congruence lemma n times; `Q=X^q+π`, n=1 | n=1: `Q(Q(X))−Q(X^q)=(X^q+π)^q−X^(q²)∈π²` (binomial, `q∈π O_E`) | §0.2 criterion with `σ:X↦X^q`: needs `y_(n+1)−σ(y_n)∈π^(n+1)` | hypothesis of §0.2 met on `O_E[X]`; *Needs:* now lists §0.2 | none |
| §0.12 Checks kept: `Q=(1+X)^p−1` gives `[a]_Q=[1+a]−1`; p=2, a=1 | ghosts of `[1+a]−1` | `(1+a)^(p^n)−1` | `Q_n(a)=(1+a)^(p^n)−1` | equal; `[1]_Q=[0]−1=−1`, `[1·1]_Q=−1≠1=[1]_Q²` | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.11 | PadicHodgeTheory §7.5 | yes, *Relative analytic periods and chartwise curves* | yes | unchanged citation |
| 6.11 | VectorBundlesAndIsocrystals §3.1 | yes, *GAGA for the relative schematic curve* stands in §3.1 | yes | |
| 6.12 | PadicHodgeTheory §7.5; VectorBundlesAndIsocrystals §3.1 | yes | yes | as for 6.11 |
| 6.14 | PadicHodgeTheory §7.5 (relative `B`-pairs) | yes; §7.5 defines relative B-pairs as glued `B_e`, `B_dR⁺` modules | yes | |
| 6.14 | VectorBundlesAndIsocrystals §3.1 | yes | yes | |
| 6.14a | AInfCohomology §AI.2.3 | yes; both titled units stand in §AI.2.3 | yes | |
| 6.14a | VectorBundlesAndIsocrystals §6.5 | yes, *Integral Frobenius and local-system comparison* stands in §6.5 | yes | |
| 6.14a | AdicSpacesPartIII R3.5 | unchanged by this pull request | not reopened | passed by the earlier reviews |
| 6.15 | AInfCohomology §AI.2.3 | yes, *Analytic reconstruction of a finite free BKF module* | yes, including the specified-lattice comparison | |
| 7.0 | PadicHodgeTheory §5.5 | yes, *Finite-type tensor-torsor comparison* is §5.5's labelled unit | yes | |
| 7.0 | VectorBundlesAndIsocrystals §6.7 | yes, *Integral group torsors and Frobenius* stands in §6.7 | yes | |
| 0.12 | (no other roadmap; §0.2 and §0.11 of this roadmap) | yes | yes | the section the merge changed |

- Change checked: 93 lines since `5ec944d` (README 12, generated progress and status files 81), all brought by the merge of `main`; against the merge base `47be388` the folder still differs by the same 14 README insertions and 14 deletions. `Suggested.lean` unchanged; no heading, layer or declaration added or removed; `core = true` present.
- Sources and sample: 0 source locators newly opened; no sampled target lies in a changed passage (§0.11, sampled, was read for the ghost formula and congruence lemma that §0.12 now cites).
- Library declarations opened: `IsAdicComplete.of_pow_le_of_pow_le`, `IsAdicComplete.pow` (`TauCeti/RingTheory/AdicCompletion/Pow.lean`).
- Cross-roadmap citations resolved at this head: 11 (table above).
- Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Independent `lake env lean` elaboration: 14 warnings, all `declaration uses sorry`, no error.
- PR text: against `main` the pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the one classification file, as the description says; the record holds 85 roadmap entries summing to 2422 editorial sections and 48 strengthened section entries over 86 roadmaps, as stated; 76 README lines here still cite VectorBundlesAndIsocrystals Layer 0 by title, as the description says. Nothing outside roadmap folders changes but the record.
- Filed text: none found.

Overlap check: read FarguesFontaineDiamonds, RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals and AInfCohomology as in the previous audit; nothing shared changed. The fixed-field diamond belongs to FarguesFontaineDiamonds, absolute function theory to Part II, coefficient and curve carriers and slope theory to VectorBundlesAndIsocrystals, BKF reconstruction to AInfCohomology. No cited id is dropped by an open pull request; two other open pull requests change this folder and merge cleanly with this one, and the description states that order is not fixed.

Source independence: changed passages only; 1 passage (§0.12's new statement and route, text from `main`) read, 0 sources opened for it; the previous count (FS: 43 of 100 source-key lines) stands; arrangement not compared again, since no layer was added, removed or reordered.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze, Geometrization of the local Langlands correspondence, and restate Scholze–Weinstein (2020) Lectures 12 and 19 and Kedlaya–Liu (2015) §8.9 in relative form; rests on the README's sources and SW pp. 103–105, 178–180.

Scope: mainstream mathematics — arithmetic geometry; Scholze–Weinstein, Annals of Mathematics Studies (Princeton UP, 2020, publisher's page); Fargues–Fontaine, Astérisque 406 (2018, SMF page); Kedlaya–Liu, Astérisque (arXiv record: to appear); Fargues–Scholze (arXiv record: accepted version). No cited work is by the pull request's author; Tau Ceti has adic spaces and Witt vectors.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made at this head, so the kinds the pull request's record gives were not assessed.
- Fargues–Fontaine Proposition 1.2.7 and Exemple 1.2.8 (printed pp. 57–58), the locator of §0.12, was not opened: the reworded §0.12 is `main`'s text and its statements were recomputed instead.
- The earlier reviews' unverified journal-volume details for Fargues–Scholze and Kedlaya–Liu were not reopened.

## Source issues

- none

## For the human reviewers

- none
