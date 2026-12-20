# Review of AutomorphicSpectralTheory (pull request #7284 at 5d4d636)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 46 changed lines since `7bd4391`. Every citation the change rewrites was opened in the cited roadmap at this head; most now name the section that states what is used, but three do not hold: §3.6a sends the Rankin–Selberg strip bounds, the canonical completed function and the completed tensor realization to sections that state none of them, §3.6d takes the reciprocity of the zeta numerator from a section that does not state it, and the `*Needs:*` line of §4.15d no longer names its supplier roadmap, so that edge is lost. Three findings (P2), four small corrections, no format note; nothing is left for a human to decide.

## R01 (P2) — §3.6a now attributes the strip-bound theorem, the canonical completed function and the completed tensor realization to §AL.3.9.2 and §AL.3.5.3, which state none of them

An implementer who follows the new pointers of §3.6a opens two sections that do not contain what the text says they supply. In the statement (line 1935): "the scalar strip-bound interface is the supplied §AL.3.9.2 theorem, with constants depending on the pair, strip and polar neighborhoods". AutomorphicLFunctionsAndLocalFactors §AL.3.9.2 defines the predicate "bounded on finite vertical strips" for a function `ℂ → ℂ` and proves its closure under products, translations and reflection; it proves no bound for a Rankin–Selberg completion, and it says that a meromorphic function with a pole in the strip does not satisfy the predicate, so it cannot be the theorem "outside polar neighborhoods". That theorem is the Rankin–Selberg item of §AL.3.9.4 ("Prove the needed strip bounds for all ranks …"; "With poles present the bounds hold outside fixed neighborhoods of the polar points"), which the same paragraph already cites for `Λ_AL`.

Likewise line 1939 ("transports their scalar consequence to §AL.3.5.3's canonical function") and the `GL₄×GL₂` Check, line 1950 ("§§AL.3.5.3 and AL.3.9.2's completed tensor realization and single canonical scalar strip-bound interface"): §AL.3.5.3 is the unfolding of the global integral, for pure tensors and `Re(s) ≫ 0`, to `∏_v Ψ_v(s)`. The completed function "fixed by its full Euler product … the canonical scalar endpoint" and the extension to the smooth completed tensor cusp space are both in §AL.3.9.4 (with the archimedean completed projective tensor realization in §AL.3.3.3). The `*Needs:*` line of §3.6a already lists AL.3.9.4, AL.3.3.3 and AL.3.5.3, so only the three pointers need changing: write §AL.3.9.4 in lines 1935 and 1939, and "§§AL.3.3.3 and AL.3.9.4's" in line 1950. The same holds for the last changed sentence of the supplier contracts (line 3899), where "§§AL.2.4.1 and AL.3.5.3 supply standard and cuspidal Rankin–Selberg scalar factors" would be true with §AL.3.9.4 (or §§AL.3.2.3 and AL.3.6.1) in place of §AL.3.5.3.

## R02 (P2) — §3.6d takes the reciprocity of the zeta numerator from §AL.3.10.15, which does not state it

§3.6d asserts that `q^(g(s−1/2))P_X(q^(−s))` is symmetric under `s ↦ 1−s`; that is the identity `P_X(z) = q^g z^(2g) P_X(1/(qz))`. The changed hypothesis sentence (line 1993) says that §AL.3.10.15 "supplies the zeta numerator, reciprocity and root location", and the `*Needs:*` line (line 2003) now cites §AL.3.10.15 alone. §AL.3.10.15 gives the determinant formula, the `H⁰` and `H²` factors (`1−z` and `1−qz` for the constant line), the Euler characteristic and the location of the `H¹` roots; its own summary is "rationality, degree and root location", and the only duality it uses is between `H²` and `H⁰`. The reciprocal identity is §AL.3.12.3 (the self-pair polynomial reflection): for the trivial rank-one self-pair, `n = 1`, `d = 1`, it gives `D = 2g` and `P(z) = q^g z^(2g) P(1/(qz))`, derived from the alternating pairing of similitude `q` on `H¹`. The former citation of all of AL.3 covered it; the narrowed one drops it.

Repair: in line 1993 say that §AL.3.10.15 supplies the numerator and the root location and §AL.3.12.3 the reciprocity, and write the `*Needs:*` line as `§3.6c (…); AutomorphicLFunctionsAndLocalFactors §§AL.3.10.15, AL.3.12.3.`

## R03 (P2) — The `*Needs:*` line of §4.15d no longer names AutomorphicLFunctionsAndLocalFactors, so its supplier edge is lost

The change deletes the item "AutomorphicLFunctionsAndLocalFactors AL.3, cuspidal pair factors;" from line 2522 and leaves "The function-field pair Euler product (AL.3.12.1)." as the only citation of the supplier, with no roadmap name before it. Read with the content repository's citation reader, the line at the merge base yields one citation of AutomorphicLFunctionsAndLocalFactors and the line at this head yields none, so the section that constructs `n_β(z)` from `L(Π_i×Π_j∨, z)` is scheduled as if it needed nothing outside this roadmap. Every other line the change rewrites keeps its edge (for example §2.16 and §4.14 read as citations of §AL.3.12.1).

Repair: end the line with `AutomorphicLFunctionsAndLocalFactors §AL.3.12.1 (the function-field pair Euler product).`

## C01 — The supplier contracts do not list the two sections the change newly cites, and still credit AL.0 with the local Fourier analysis

§§1.25 and 1.26 now take local Fourier analysis from AnalyticNumberTheoryPartII §§5.3g and 5.3h, and §3.6c takes strict positivity from AnalyticNumberTheoryPartI §0.29c. Under `## Exact supplier contracts` the AnalyticNumberTheoryPartII row lists only §§5.3n and 5.21w, the AnalyticNumberTheoryPartI row has no §0.29c, and the AutomorphicLFunctionsAndLocalFactors row and the paragraph after the table (line 3899) still say that AL.0 "supplies local Fourier analysis … with self-dual measures and Fourier inversion". Add §§5.3g–5.3h and §0.29c to their rows, and narrow the AL.0 clause to what is still taken from it (§AL.0.1.13, §AL.0.6.1 and the Bessel transforms of AL.0.5).

## C02 — The description says whole-layer citations are replaced, but two remain in this folder

"Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses." At this head the paragraph after the supplier table (line 3899) still cites "AutomorphicLFunctionsAndLocalFactors AL.0" and "AL.1" whole, and §1.15b (line 1123) cites "AutomorphicLFunctionsAndLocalFactors AL.1's rank-one local functional equation"; both are read as edges to the whole layer, which is what the pull request sets out to remove. Either narrow them (§AL.1.3.2 in §1.15b; the sections of C01 in the contracts paragraph) or say in the description that the contracts paragraph and §1.15b keep layer-level citations.

## C03 — The text of §2.3a and §3.6a now names §AL.3.2.3, which neither `*Needs:*` line lists

§2.3a compares its factors "with AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3 and AL.3.3.2's integral factors" and §3.6a identifies every local factor "with the supplied §§AL.3.2.3 and AL.3.3.2 integral factor". The `*Needs:*` line of §2.3a lists §AL.3.3.2 only, and that of §3.6a lists AL.3.2.1 and neither of the two. Both sections exist and state what is used (the local L-factor at finite and archimedean places, and the local functional equation with `γ = ε·L(1−s)/L(s)`); add them to the two `*Needs:*` lines so that the lines agree with the text.

## C04 — Another open pull request changes this README and the two heads conflict

The open pull request "RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps" also changes `TauCetiRoadmap/AutomorphicSpectralTheory/README.md` (and `Suggested.lean`), and a trial merge of its head with this one reports a content conflict in the README. Neither description states an order; say which is rebased on the other.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AnalyticNumberTheoryPartI §0.29c, as cited by §3.6c | `f = cosh z` (δ = 1); `f = sinh z` (δ = −1); `f = 1 + z²` | cosh: zeros `iπ(k+½)`, Taylor coefficients `1/(2j)! > 0`, odd central derivatives 0; sinh: `m = 1`, coefficients `1/(2j+1)! > 0`, central value 0 as §3.6c's Check says; `1+z²`: `f''' = 0`, so strictness needs non-polynomial | supports §3.6c | none |
| §3.6d identity and its suppliers | `g = 0`; constant line in §AL.3.10.15; `n = d = 1` in §AL.3.12.3 | `q^(s−½)·q^((g−1)(s−½)) = q^(g(s−½))`; `g = 0` gives 1; §AL.3.10.15: `H⁰, H²` give `1−z`, `1−qz`, no reflection; §AL.3.12.3: `D = 2g`, `P(z) = q^g z^(2g) P(1/(qz))` | reciprocity not in cited section | R02 |
| §3.6a strip bounds against §AL.3.9.2 and §AL.3.9.4 | `GL₁` trivial self-pair (poles at 0, 1) | §AL.3.9.2 predicate fails on any strip containing a pole (its own Check); §AL.3.9.4 states bounds outside polar neighbourhoods | wrong section cited | R01 |
| §3.6a canonical function against §AL.3.5.3 | `GL₄×GL₂` (rank gap 2) | §AL.3.5.3: pure tensors, `Re(s) ≫ 0`, product of `Ψ_v`; completed tensor and canonical endpoint only in §AL.3.3.3, §AL.3.9.4 | wrong section cited | R01 |
| 4.15d The Rankin–Selberg normalizing scalar (sample) | `g = 1`; [Yu22] (5.1.1) | prefactor `q^((1−g)N_iN_j) = 1` at `g = 1`; source formula `q^((1−g)n_in_j) L(z)/L(q⁻¹z)` at Yu22 line 1548 | agrees with source | none (R03 on its needs line) |
| §AL.3.12.1, as cited by §§2.16, 4.14, 4.15d | `α = 2, β = 3`, degree `d`; rank-one self-pair; `d = 0` | `(1 − (2/3)z^d)⁻¹`; `(1 − z^d)⁻¹`; `d = 0` gives constant 3, excluded | states what is used | none |
| §1.25–1.26 Fourier inputs against AnalyticNumberTheoryPartII §§5.3g, 5.3h | `ψ_ℝ(x) = exp(2πix)`, `ψ_(ℚ_p)(x) = exp(−2πi{x}_p)` | §5.3g: local characters, self-dual measures, inversion; §5.3h: adelic Schwartz–Bruhat space and Poisson summation | states what is used | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.10a | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, §AL.0.1.13, AL.R.3 | yes | yes: curve adeles, residue characters and Poisson; Fourier inversion for a subgroup indicator; restricted tensor realizations | §AL.0.1.13 is the citation the change adds |
| 1.10a | AlgebraicCurves Layers 0–5 and 9 | yes (on main) | yes: places, completions, Riemann–Roch, residues | unchanged by the diff |
| 1.10a | AdelicAlgebraicGroups §§0.1–0.3 | yes (on main) | yes: local normalization, compatible measures, products and transport | unchanged by the diff |
| 1.10a | ReductiveGroups Layer 7 | yes (on main) | yes: structure theory | unchanged by the diff |
| 1.10a | ReductiveGroupsPartII RG2.0 and RG2.4 | yes (on main) | yes: topology on local points; Cartan and Iwasawa decompositions (RG2.4.4) | unchanged by the diff |
| 1.25 | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes (on main) | yes: local characters, self-dual measures, inversion; adelic Schwartz–Bruhat and Poisson | not in supplier contracts (C01) |
| 1.25 | ArithmeticGaloisRepresentations §2.7 | yes (on main) | yes: Standard-test-function evaluations and Root-number product formula stand under §2.7 | unchanged by the diff |
| 1.25 | AnalyticNumberTheoryPartI §2.3a | yes (on main) | yes: Hecke continuation; comparison with LFunctions Layers 5 and 6 | unchanged by the diff |
| 1.25 | LFunctions Layers 5–6 | yes (on main) | yes: finite-order Hecke L-functions; Grossencharacters | unchanged by the diff |
| 1.25 | AutomorphicLFunctionsAndLocalFactors AL.1.3.2, AL.2.4.1, §§AL.1.2.1, AL.1.2.3, AL.1.2.4, AL.1.6.1 | yes | yes: rank-one local zeta integral; global standard L-function; unramified, ramified, archimedean normalisations; epsilon comparison | |
| 1.26 | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes (on main) | yes, as for 1.25 | not in supplier contracts (C01) |
| 1.26 | ArithmeticGaloisRepresentations §2.7 | yes (on main) | yes, as for 1.25 | unchanged by the diff |
| 1.26 | AnalyticNumberTheoryPartI §2.3a | yes (on main) | yes, as for 1.25 | unchanged by the diff |
| 1.26 | LFunctions Layers 5–6 | yes (on main) | yes, as for 1.25 | unchanged by the diff |
| 1.26 | AutomorphicLFunctionsAndLocalFactors AL.1.3.2, AL.2.4.1, §§AL.1.2.1, AL.1.2.3, AL.1.2.4, AL.1.6.1 | yes | yes, as for 1.25 | |
| 2.3a | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2, §AL.R.1; in the text §AL.3.2.3 | yes | yes: local Rankin–Selberg functional equation; archimedean Whittaker comparisons | AL.3.2.3 not on needs line (C03) |
| 2.3a | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes (on main) | yes: induction and Jacquet functors; admissible representations | unchanged by the diff |
| 2.14 | AutomorphicLFunctionsAndLocalFactors AL.R.4, AL.3.7.2, AL.2.1.4 | yes | yes: isobaric sums; strong multiplicity one for isobaric sums; standard local L-factor | source note now cites §AL.3.7.2 |
| 2.14 | SmoothRepresentationsOfLocalGroups SR.2–SR.4 | yes (on main) | yes: induction, admissible representations, Satake | unchanged by the diff |
| 2.16 | AutomorphicLFunctionsAndLocalFactors §AL.3.12.1 | yes | yes: function-field pair Euler product | |
| 2.16 | SmoothRepresentationsOfLocalGroups SR.4 | yes (on main) | yes: spherical representations and Satake | unchanged by the diff |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.3.2.3, AL.3.3.2; §AL.3.12.1 | yes | yes | |
| 3.6a | AutomorphicLFunctionsAndLocalFactors AL.3.9.4, AL.3.9.3, AL.3.6.1, AL.3.6.2, AL.3.2.1, AL.3.3.3, AL.3.5.3, AL.R.1, AL.R.2 (needs line) | yes | yes for the needs line as it stood | needs line unchanged by the diff |
| 3.6a | AutomorphicLFunctionsAndLocalFactors §AL.3.9.2 (text) | yes | no: predicate only | R01 |
| 3.6a | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 (text) | yes | no: unfolding only | R01 |
| 3.6a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2; §§AL.3.10.14–AL.3.10.15 (text) | yes | yes | C03 |
| 3.6a | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes (on main) | yes: automorphic forms, constant terms, rapid decay of cusp forms | unchanged by the diff |
| 3.6c | AnalyticNumberTheoryPartI §0.29c | yes (on main) | yes: strict positivity of derivatives from the paired Hadamard product | not in supplier contracts (C01) |
| 3.6c | AutomorphicLFunctionsAndLocalFactors §AL.2.1.7, §§AL.3.10.14, AL.3.10.15 | yes | yes: real coefficients; pure realization; tensor determinant | |
| 3.6d | AutomorphicLFunctionsAndLocalFactors §AL.3.10.15 | yes | in part: numerator and roots, not reciprocity | R02 |
| 4.14 | AutomorphicLFunctionsAndLocalFactors §§AL.3.12.1, AL.3.12.2 | yes | yes: Euler product; degrees and poles | |
| 4.15d | AutomorphicLFunctionsAndLocalFactors, cited as "The function-field pair Euler product (AL.3.12.1)" | yes | yes | roadmap not named, edge lost (R03) |
| 7.1a | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.6.1, AL.3.6.3, AL.R.4 | yes | yes | |
| 7.1d | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.2 | yes | yes | |
| 7.1d | Chebotarev Layer 10 | yes (on main, completed) | yes: Dirichlet-density Chebotarev | unchanged by the diff |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3, AL.3.6.1, AL.3.6.2; §§AL.2.4.1 and AL.3.5.3; §AL.3.12.1 | yes | yes, except "scalar factors" from §AL.3.5.3 | R01 |

- Source locators checked against the text: 1 ([Yu22] §5.1.2, (5.1.1)–(5.1.3), for the sampled 4.15d, the only sampled target in a changed passage).
- Cross-roadmap citations resolved at this head: 23 distinct section ids in AutomorphicLFunctionsAndLocalFactors (and §§AL.3.3.3, AL.3.9.4, AL.3.12.3 opened for the findings), 2 in AnalyticNumberTheoryPartII, 1 in AnalyticNumberTheoryPartI; all exist; AnalyticNumberTheoryPartI and PartII are on `main` and earlier in the merge order.
- Library declarations opened: none (the change touches no library name and no Lean declaration).
- Record check: no layer or item removed, retitled or renumbered; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 52 roadmaps, 189 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean` (unchanged by the pull request): two `sorry` warnings, nothing else; no `set_option`. The `#check` comparison and the one-tactic probe were not repeated, the file being unchanged.
- Citation reading: every changed `*Needs:*` line parsed with the content repository's reader at the merge base and at the head; only line 2522 loses a citation.
- Changes outside the folder: all in folders that are the pull request's own.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (the cited sections; §AL.3.9.2 owns the strip-boundedness predicate and names this roadmap's `FiniteStripOrder` as downstream, consistent with §3.6a); AutomorphicSpectralTheoryPartII and EndoscopicTransferAndUnitaryTraceComparison not re-read, the change adding no object; nothing shared by the change.

Downstream use: not repeated (a review of a change that adds no statement).

Source independence: changed passages only: 23 changed lines compared, all citations of roadmap sections with no source wording; 1 passage compared with 1 source ([Yu22]), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Not verifiable

- Whether the content repository's section check reads "Title (AL.3.12.1)" without a roadmap name as an edge: its output lists no edges; the finding rests on the citation reader, run on the merge base and on the head.
- The other fourteen sampled targets lie in text the change neither alters nor affects and were not checked in this review.

## Source issues

- none

## For the human reviewers

- none
