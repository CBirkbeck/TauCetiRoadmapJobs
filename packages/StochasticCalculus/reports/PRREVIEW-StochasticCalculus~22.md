# Review of StochasticCalculus (pull request #6683 at 8489aa8)
**Verdict:** accepted

**Summary.** An incremental re-review of 5 changed lines since `09cbac8`. Accepted: the one change in the folder is the `*Needs:*` line of §10.2, which now names §3.3, Layer 5 and §5.5, the sections its route uses by name; this repairs the previous review's one small correction, and each added item was read against the section it cites. No finding, no small correction, no format note; the one source locator of §10.2 (Ethier–Kurtz) still could not be read and is left to the human reviewers.

## Previous findings

- C01 — repaired: "*Needs:* §3.3 for the selected progressive integrals; Layer 5 for Itô's formula, with §5.5 for the vector Lévy characterization and the predictable-version interface; Layers 4.3, 6 and 9; 10.1; …" (README lines 3365–3367).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.2 `*Needs:*` line against the route of §10.2 | every section the route names: S3, S5.5 (twice), S9.1–9.3, S9.5, 10.1, the two outside suppliers | route: S3 integrals, S5.5 vector Lévy and predictable version, Itô (Layer 5), S9, 10.1; line: §3.3, Layer 5, §5.5, Layers 4.3, 6, 9, 10.1, both suppliers | every named section listed | none |
| §10.2 → §3.3 ("selected progressive integrals") | §3.3 as it stands | §3.3: "At time `ℝ≥0`, select the strongly progressive continuous or càdlàg version of the integral" | states what is used | none |
| §10.2 → §5.5 (vector Lévy, predictable-version interface) | `M=(B¹,B¹)`: coordinates Brownian, `[M¹,M²]_t=t≠0` | §5.5 asks `[Mⁱ,Mʲ]_t=δ_ij t`, so this `M` is excluded; §10.2 asks "all matrix brackets" before using it; §5.5 has the bare-locality predictable version | consistent | none |
| §10.2 → Layer 5 (Itô for the local-martingale property) | `b=0, σ=1, f=x²` | §5.1: `B_t²=2∫B dB+t`; `Lf=1`, so `f(B_t)−∫Lf=2∫B dB`, a local martingale | consistent with the Check `L x²=1` | none |
| Order of the new needs | Layers 3 and 5 against Layer 10 | both earlier layers; §§3.3, 5.1 and 5.5 cite nothing of Layer 10; section check reports 0 cycle | no cycle | none |

The rows of the previous review for the untouched statements of §10.2 stand as in that review, of `09cbac8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.2 | OneParameterSemigroups Part A | yes (`Completed/OneParameterSemigroups/README.md`, "Part A — Strongly continuous semigroups") | yes | generator and resolvent of a strongly continuous semigroup; citation unchanged by the diff |
| §10.2 | OperatorTheory/PolarDecomposition PD-C19–PD-C27 | yes (on `main`, Milestone C3: PD-C19 Moore–Penrose equations, PD-C27 invertible case) | yes | citation unchanged by the diff |

- Changed passages: one, the `*Needs:*` line of §10.2; no section, target, source or Lean statement added, removed or changed. `Suggested.lean` is `main`'s.
- Roadmap text opened: this README §§3.3, 5.1, 5.5, 10.2, the Dependencies of Layers 5 and 10, Downstream consumers; PolarDecomposition PD-C19, PD-C27; OneParameterSemigroups Part A.
- Seeded sample (0.0, 0.3, 0.5, 0.6, 1.5, 2.4, 3.1, 4.4, 6.2, 6.5, 7.3, 7.4, 8.1, 8.4, 9.5): none falls in the changed passage; source locators checked in the changed passage: 0 (it has none).
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against e96a68dd2a02 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 41 `sorry` warnings, nothing else.
- Record: merge base and head have the same 11 layers and headings; the folder differs from the merge base by 30 lines of README, all in §10.2, one consumer sentence and one reference. The head merges with `main` without conflict.
- The pull request's text: the StochasticCalculus paragraph of the description read against this head, sentence by sentence; each holds (the change since `09cbac8` adds no section, supplier or declaration to state). Changes outside the folder: only the pull request's own folders (MarkovDiffusionOperators, MarkovProcesses, SkorokhodSpace).
- Overlap check: read GeneralTheoryOfProcesses, SemimartingaleIntegration, FinancialMathematics (on `main`) and MarkovProcesses (this pull request); shared object: the martingale problem — the general theory on `D([0,∞);E)` is MarkovProcesses Layer 6, the diffusion problem on continuous paths is StochasticCalculus §10.2, identified by MarkovProcesses §6.9; one direction of supply. No other open pull request changes this folder.

Source independence: changed passages only; 1 passage (the `*Needs:*` line of §10.2) compared with 0 sources: it holds section numbers only and no source wording; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §10.2 is the Stroock–Varadhan martingale-problem description of diffusions as in Ethier–Kurtz (1986), Chapter 5, and Karatzas–Shreve §5.4; it is the hypothesis of the jump-diffusion and diffusion-approximation theorems of MarkovProcesses §§7.5 and 10.1; this rests on the README's sources and that roadmap's citations.

Scope: mainstream mathematics — stochastic calculus (probability); headline targets in Karatzas–Shreve (Springer, 1998), Revuz–Yor (Springer, 1999), Protter (Springer, 2005), Ethier–Kurtz (Wiley, 1986), Mörters–Peres (Cambridge University Press, 2010); venues from the bibliographic records, publishers' pages not opened; no cited work is the pull request author's; the change adds no target of the contributor's own.

## Not verifiable

- Ethier–Kurtz, Corollary 5.3.4, p. 295 (§10.2 and its References entry, untouched since the previous review): the book is not among the texts held and is behind the publisher's paywall.
- Karatzas–Shreve §5.4 and Revuz–Yor, Chapter VII, §1 (untouched locators of §§10.1–10.2): cited by locator, texts not held.

## Source issues

- none

## For the human reviewers

- **Not tested.** The one source locator this pull request adds to the folder, Ethier–Kurtz (1986), Corollary 5.3.4, p. 295 (`TauCetiRoadmap/StochasticCalculus/README.md`, §10.2 and the References entry), could not be read; number, page and wording were not compared with the book.
