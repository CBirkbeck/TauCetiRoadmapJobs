# Review of MaassForms (pull request #7284 at 5d4d636)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7bd4391`. The one changed line, the Dependencies paragraph of Layer 6, was checked citation by citation against AutomorphicLFunctionsAndLocalFactors at this head and against the `*Needs:*` lines of §§6.1–6.4; every section it now names exists and states what Layer 6 and the supplier contract take from it, and no cycle or upward edge results. Accepted; one small correction and one format note, none blocking, and nothing new for a human to decide.

## Previous findings

The previous report (an acceptance of the roadmap as first filed) had no finding; nothing to account for or re-raise.

## C01 — The Layer 6 Dependencies paragraph no longer covers two supplier sections that §6.1 needs

The change replaces the whole-layer citation `AL.2` by `AL.2.1.4, AL.2.6.1, AL.2.6.2, AL.3.16.1, AL.3.16.2`. The `*Needs:*` line of §6.1 (line 1144) lists `§AL.3.3.5, AL.2.2.4, AL.3.5.3, AL.3.6.1 and AL.R.1–AL.R.3`. Casselman's newvector theorem (AL.2.2.4) was covered by the old `AL.2` and is covered by nothing on the new line (line 1268); generic finite-place newforms (AL.3.3.5) lies outside the retained range `AL.3.5–AL.3.6` and was not covered before either. A reader who takes the layer's prerequisites from this paragraph, as the description intends, misses the newvector input of the classical-to-adelic comparison. The section-level edge survives through line 1144, so no stated result is affected.

Smallest change: add `AL.2.2.4` and `AL.3.3.5` to the list on line 1268.

## N01 — The changed line lists the supplier's sections without a section sign

Line 1268 reads "AutomorphicLFunctionsAndLocalFactors AL.R.1–AL.R.3, AL.2.1.4, …": a bare list after the roadmap's name. I ran the repository's citation reader on the line: all nine ids are read as sections of AutomorphicLFunctionsAndLocalFactors and none is dropped, since no section of this roadmap can carry an `AL.`-prefixed id; so this is form only. The house form is `AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.3, AL.2.1.4, AL.2.6.1, AL.2.6.2, AL.3.16.1, AL.3.16.2 and AL.3.5–AL.3.6`.

## Verified sound

### Supplier citations of the changed line

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.R.1–AL.R.3 | yes, `### AL.R.1`–`### AL.R.3` | yes | Archimedean Whittaker comparison, `GLₙ` parameters, restricted tensor; used by §6.1's classical-to-adelic comparison (its Needs line names them). Unchanged by the diff. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes, `#### AL.2.1.4 The standard local L-factor` | yes | Finite factor `P_π(q^(−s))⁻¹`, `P_π(0)=1`, for irreducible admissible `π`; §6.1 equates local factors at good and bad places; named in this roadmap's supplier contract. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.2.6.1 | yes, `#### AL.2.6.1` | yes, level one only | Canonical completion `Γ_R(s+ε+ir)Γ_R(s+ε−ir)L_f(s)`; the contract uses it as the level-one comparison and says level and character are done here. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.2.6.2 | yes, `#### AL.2.6.2` | yes, level one only | `Λ(s)=(−1)^ε Λ(1−s)`; agrees with §6.2 at `N=1` (row below). |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.16.1 | yes, `#### AL.3.16.1` | yes | The supplier's own table maps the former AL.2.6.3 to AL.3.16.1; the contract's "AL.2.6.1–AL.2.6.4 … normalization comparisons" means this section. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.16.2 | yes, `#### AL.3.16.2` | yes | Former AL.2.6.4 by the same table; Fourier and Petersson normalization at level one. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.5–AL.3.6 | yes, `### AL.3.5`, `### AL.3.6` | yes | AL.3.5.3 unfolding and AL.3.6.1 pole criterion are what §6.1 transports. Unchanged by the diff. |
| Layer 6 Dependencies | LFunctions Layer 0 | yes, `## Layer 0: completed L-function data` | yes | `AnalyticLFunctionData` and its dual, used by §6.4. Unchanged by the diff. |

All five sections the diff newly names are also on `main` of AutomorphicLFunctionsAndLocalFactors, so the citation does not depend on this pull request's edits to that folder.

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §6.2 gamma factor and functional equation against cited AL.2.6.1–AL.2.6.2 | `N=1`, trivial `χ`, `δ=0,1` | §6.2: `N^{s/2}=1`, `Γ_ℝ(s+δ+ir)Γ_ℝ(s+δ−ir)`, sign `ε_1(−1)^δ=(−1)^δ`. AL.2.6: same two factors, sign `(−1)^ε`. | Agree; no change. |
| AL.2.6.1 Duke completion versus canonical | `ε=0,1` | `Γ_R(s+ε+ir)Γ_R(s+ε−ir)=π^{−(s+ε)}Γ(·)Γ(·)`; Duke has `π^{−s}`; ratio `π^ε`: 1 and π. | Agrees with the supplier's Check; no change. |
| AL.2.6.1 Euler polynomial `1−a(p)T+T²` against §6.1 at `χ(p)=1` | coefficient of `T²` | Expansion gives `a(p)²−1`; Hecke recurrence `a(p)²=a(p²)+1`. §6.1 factor `1−λ(p)p^{−s}+χ(p)p^{−2s}` with `χ(p)=1`: same. | Agree; no change. |
| AL.3.16.1 completed adjoint value at 1 | general real `r`; `r=0` | `Γ_R(1)Γ_R(1+2ir)Γ_R(1−2ir)=1·π⁻¹·|Γ(1/2+ir)|²=π⁻¹·π/cosh(πr)=1/cosh(πr)`; `r=0`: 1. | Agrees; no change. |
| §6.1 Cauchy–Schwarz step (uses AL.3.5.3, AL.3.6.1) | `σ=5/4`, `ε=1/4` | `ε<2σ−2=1/2` holds; second series exponent `−2σ+1+ε=−5/4`, convergent; first `Σ|a|²n^{−5/4}`. Matches the layer's Example. | Pass; no change. |
| §6.4 card degree and dual | two real shifts; trivial `χ` | degree `2+2·0=2`; dual coefficients `conj λ(n)=λ(n)` at trivial `χ`, self-dual. | Pass; no change. |

- Record against the merge base: 9 layers at the base, 9 at the head; no heading, item or Lean declaration removed, renamed or added; the only changed line is line 1268.
- Supplier sections opened at this head: 11 (AL.R.1–AL.R.3, AL.2.1.4, AL.2.2.4, AL.2.6.1, AL.2.6.2, AL.3.3.5, AL.3.16.1, AL.3.16.2, and the headings of AL.3.5–AL.3.6), plus LFunctions Layer 0; the supplier's renumbering table (AL.2.6.3 → AL.3.16.1, AL.2.6.4 → AL.3.16.2) read.
- Dependency check, rerun: `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, rerun: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Citation reader on lines 939, 1144, 1268: 20 citations read, 20 kept, all attributed to the named supplier.
- Automatic checks at this head: all passed, including the targeted build of the roadmap's Lean module; `Suggested.lean` is byte-identical to `main`, so I did not elaborate it again and the 72 signatures were not re-read.
- Outside the folder: the pull request changes 29 README files, all in roadmap folders that are its own; nothing outside `TauCetiRoadmap/`. `metadata.toml` has `core = true`.
- The pull request's text: title and four bullets read against this folder's change; "Replace whole-layer … citations … with the specific results each roadmap uses" holds here for `AL.2` (C01 is the one gap); no sentence is contradicted, no section, headline or supplier is removed.
- Source locators: none opened; the change alters no statement and no locator, and no sampled target lies in a changed or affected passage.

Downstream use: not re-run (a review of a change that alters no statement).

Overlap check: read BianchiModularForms, ModularForms, CongruenceSpectralGap; nothing shared. The level-one completion and Petersson normalization stay owned by AutomorphicLFunctionsAndLocalFactors AL.2.6 and AL.3.16, which need AutomorphicFormsOnReductiveGroups §4.5 and not this roadmap, so the new citations close no loop.

Source independence: changed passages only; 1 passage compared (a list of section ids, no prose), with 0 sources, none shared; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 3–6 state the spectral theory of Hecke–Maass newforms (Selberg 1965, the `3/16` bound; Atkin–Lehner 1970 and Atkin–Li 1978, newforms; Duke–İmamoğlu–Tóth 2016, the level-one completed L-function), feeding the completed-L-function data of LFunctions; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so step 0 passes without more. Headline sources as the README's reference list gives them: Atkin–Lehner, Math. Ann. 185 (1970); Selberg, Proc. Sympos. Pure Math. 8 (AMS, 1965); Iwaniec, Graduate Studies in Mathematics 53 (AMS). Venues not re-verified this round.

## Not verifiable

- The description's sentence "The local section checker reported zero errors" describes the author's own run; my run of the section check on this folder reports none.
- Inherited unchanged: the textbook and journal sources recorded as unreadable in the previous report (Iwaniec's two books, Bump, Iwaniec–Kowalski, Atkin–Lehner, Atkin–Li, Huxley, Elstrodt–Grunewald–Mennicke, Hejhal, Maass, Roelcke, Selberg) were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
