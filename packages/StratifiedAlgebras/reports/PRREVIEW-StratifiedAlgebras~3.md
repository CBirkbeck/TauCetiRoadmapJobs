# Review of StratifiedAlgebras (pull request #3393 at 489f689)
Folder: `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 56 lines changed since `3d490e8`: the three small corrections and the format note of the previous review are all repaired, and the new Lean statement of the two finitistic-dimension bounds (S6.2) and the rewritten S4.3 agree with their sources at the cited theorems. Left for the human reviewers, as before: S4.4 and the Artin form of the reciprocity in S1.3 rest on the README's own argument, and [Fri04] could not be read.

## Previous findings

- C01 — repaired: S4.3 now cites "[C, Theorem 2.1.1]", "[C, §1.2.7, (1.1)]" and "[MPW, Theorem 2]", and states the involutive hypothesis of [C] for the quasihereditary case; all three locators were read.
- C02 — repaired: `projectiveDimension_bounds_of_standardlyStratified` states S6.2 on both sides, and the module docstring says what S5.1–S5.4, S6.1, S6.3–S6.4, S7.3, S7.4, S8.1 and S8.2 each lack.
- C03 — repaired: the description now says "`Suggested.lean` has four admitted statements" and that the trace-kernel criteria, the closure bound and its antisymmetry "have proofs"; the file has eight theorems, four with `sorry`.
- N01 — repaired: the file opens with `import Mathlib` and the two `TauCeti.*` modules.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lean `projectiveDimension_bounds_of_standardlyStratified` (S6.2) | `n = 1` local algebra; zero module; dual numbers; left versus right against the source's right-module convention | local: kernel `K(1) = 0`, empty flag, finite pd ⇒ projective, `0 ≤ 2·1 − 2`; zero module: `⊥ ≤ 0`; `Nontrivial A` gives a simple, so `n ≥ 1` and `2n − 2` is not truncated | true: left modules by the mirror of AHLUfd Theorem 2.1 (line 102), right modules by Theorem 3.1 (line 174) | none |
| S6.2 hypothesis versus the source's definition | source: `Δ(i)` largest quotient of `P(i)` without factors `S(j)`, `j > i`; `A_A ∈ 𝓕(Δ)` | Lean kernel is the trace of `P(j)`, `j ≰ i`, i.e. `j > i` for a total order; flag by `Δ(j)`, `j > i` is the refined trace filtration (AHLUfd lines 53–55, 70–76) | same object | none |
| One-tactic probe on the new theorem | `simp`, `rfl`, `infer_instance`, `constructor` then `simp_all` | all fail; the statement stays open | no padding | none |
| S4.3 quasihereditary case | `k × k`; `k(1→2)` with both orders; C §1.2.7 | semisimple: essential order discrete for every order; `k(1→2)`: `Δ(1) = L₁` versus `P₁`, but `P₁ ≇ I₁ = L₁`, so no simple-preserving duality; C line 126 requires `d` involutive, Theorem 2.1.1 line 222 | sound, hypotheses as in the source | none |
| S4.3 standardly stratified case | one label; MPW §2.1–2.3 | one label: all orders equal; MPW line 92 does not require involutivity, partial order on labels line 76, essential order from `Δ` and `∇̄` supports lines 95–99, Theorem 2 line 137 | sound | none |
| Reciprocity (1.1) cited in S4.3 | C §1.2.7 | `(P(λ):Δ(μ)) d_μ = [Δ(μ):L(λ)] d_λ` at C line 130, division-ring dimensions `d_λ` defined at line 100 | locator correct | none |

The rows for the untouched statements stand as in the previous review, of `3d490e8`.

- Source locators checked against the text: 7, in 3 sources (AHLUfd Theorems 2.1, 2.2, 3.1 and Proposition 1.2; C Theorem 2.1.1 and §1.2.7 (1.1); MPW Theorem 2).
- Bibliographic changes checked: the DOIs added to [DRQ89] and [R91] resolve at Crossref to the cited articles (Illinois J. Math. 33 (1989), 280–291; Math. Z. 208 (1991), 209–223).
- Cross-roadmap citation touched by the change: TiltingTheory T0.3 (little finitistic dimension and its Artin-duality comparison), present on main.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else. The elaborated type of the new theorem was compared with S6.2: field, finite-dimensional, nontrivial, total order, both sides; nothing dropped.
- Automatic checks: all pass on this head. Dependency check against the candidate merge order: `depcheck: 35 roadmaps, 262 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes only the two files of the folder.
- Overlap check: read TiltingTheory, ArtinAlgebras, NoncommutativeFlatness, QuiverRepresentations; nothing shared. TiltingTheory T0.3 owns the little finitistic dimension as an invariant and asserts no bound; the stratified bounds of S6.2 are this roadmap's.

Source independence: changed passages only; 3 passages compared with 3 sources (AHLUfd, C, MPW), none shared; largest share KR17 and Fri04, 8 each of about 90 locators; the change adds, removes and reorders no layer, so the arrangement stands as compared before (KR17: independent); Fri04 could not be read.

Research link: The targets are the theory of Cline–Parshall–Scott 1988, Dlab–Ringel 1989/1992 and Ringel 1991, its stratified extensions (Ágoston–Happel–Lukács–Unger 2000, Frisk–Mazorchuk 2006) and current work on essential orders and recollements (Krause 2017, Flores–Kimura–Rognerud 2022, Conde–Külshammer 2026); README references and the texts read.

## Not verifiable

- [Fri04] (S1.2 table, S1.3, S1.4, preorder parts of S5.2 and S5.3): the journal's host is in no licence class for the sources service.
- [MSX], [DRQ89], [R91], [CPS88], [APT], [DR92], [Fri07]: not readable from a legal place; none is cited by a changed passage except in the reference list.

## Source issues

- none

## For the human reviewers

- Scope: S4.4 (least order on fixed strata) and the Artin-algebra reciprocity of S1.3 rest on a proof route of the README's own; the README says [Fri07] and [FKR] do not contain them. The route checked by hand in the previous review.
- Licence: [DRQ89] and [R91] now link the DOI and a Bielefeld University Library record on `noah.nrw`; [Fri04] links the journal's article page; [MSX] links a copy on a coauthor's site. The first two hosts could not be classified.
- Not tested: [Fri04] shares the largest count of locators (8, with KR17) and could not be read; wording and arrangement were not compared with it.
- The description says OpenAI Codex adapted an AI-assisted draft and prepared this revision, and asks for subject-area review of S4.4 and the S8 recognition interfaces.
