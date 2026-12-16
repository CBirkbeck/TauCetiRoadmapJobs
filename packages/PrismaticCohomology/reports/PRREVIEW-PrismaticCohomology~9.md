# Review of PrismaticCohomology (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The change rewrites two *Needs:* lines and nothing else: in §1.18 the universal oriented prism §0.78, which stood after "DerivedDeRhamCohomology §§1.10–1.23" and so read as a section of that roadmap (it has none of that number), now stands with this roadmap's own sections; in §1.23 the same items are regrouped. Both lines were checked item by item against the cited sections and against the proofs in BS22 that the routes follow, and both are correct. Accepted with one small correction, not blocking: the rewritten *Needs:* line of §1.18 still omits PerfectoidSpaces §P4.15.3, which the first sentence of §1.18 consumes. There are no format notes and nothing is left for a human to decide.

## C01 — The *Needs:* line of §1.18 omits PerfectoidSpaces §P4.15.3, which the statement of §1.18 consumes

A reader, or a tool, that takes the dependencies of §1.18 from its *Needs:* line misses the one cross-roadmap input the section names in its own statement. The first sentence of §1.18 (line 1885) reads "Consume the oriented affine-line comparison of PerfectoidSpaces §P4.15.3; descend to bounded invertible `I`", and PerfectoidSpaces §P4.15.3 (*the affine Hodge–Tate input*) does state the oriented affine comparison, including the case `C = (B/d)⟨T⟩`. The rewritten line (line 1891) lists §§0.78 and 0.81, six sections of Layer 1, DerivedModuleAlgebra and DerivedDeRhamCohomology, and not this section; the omission was already on `main`, but it stands in the line this change rewrites. The supplier table lists PerfectoidSpaces §§P4.15.2–P4.15.5, so no supplier is missing, and the dependency check shows no upward edge or cycle with it.

The smallest repair is to append "; PerfectoidSpaces §P4.15.3" to that line. The same pattern (the supplier named in the statement, absent from the *Needs:* line) recurs in untouched sections of Layers 1 and 2, for example §§1.7, 1.8, 1.16, 1.20 and 1.21; those belong to a separate pull request.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| §1.18 *Needs:* now lists §0.78 as its own section | where "§0.78" resolves | DerivedDeRhamCohomology has no §0.78 (0 matches); this README defines §0.78, the universal oriented prism (line 1211) | BS22 proof of Prop. 6.2 uses the universal oriented prism of Example 3.4 (BS22 line 2051) | Correct; none |
| §1.18 *Needs:* §0.81 | general bounded prism, `I` not principal | proof reduces by faithfully flat base change to a bounded oriented prism, Lemma 3.7(4) (BS22 line 2080) | §0.81 states the faithfully flat orienting extension, citing Lemma 3.7 | Correct; none |
| §1.18 statement (affine line) | `I = (p)`, `A = ℤ_p`, `R = ℤ_p⟨X⟩/p = 𝔽_p[X]` | `H⁰ = 𝔽_p[X]`, `H¹ = 𝔽_p[X] dX`, `H^i = 0` for `i > 1` | `Ω⁰ = R`, `Ω¹ = R dX` free of rank 1, `Ω² = 0` | Agrees; none |
| §1.18, `β(f)² = 0` at `p = 2` | `f = X` on the affine line, `p = 2` | `β(X)² ∈ H²(Δ̄){2}` | `H² = 0` by the statement, so the square is 0 without dividing by 2 | True; none |
| §1.23 *Needs:* regrouped | set of items before and after | before: §1.0, E1.9, §5.23, §1.20, §1.21, §1.5, §0.81, then five supplier ranges | after: §§0.81, 1.0, 1.5, 1.20, 1.21, E1.9, §5.23, the same five ranges | Same 12 items; none |
| §1.23 Tor-amplitude `[0, 2 dim]` | `dim = d`, graded pieces `RΓ(X, Ω^i){−i}[−i]`, `0 ≤ i ≤ d` | each `RΓ(X, Ω^i)` has amplitude `[0, d]`; shifted, `[i, i + d]` | union over `i ≤ d` is `[0, 2d]`; `d = 0`: `[0, 0]`, finite étale | Agrees; none |
| §1.23, perfect complex, not perfect modules | `X = Spf(A/I)`, `d = 0` | `RΓ_Δ = A` | perfect, amplitude `[0, 0]`; base change `A ⊗̂ B = B` | True; none |
| C01 | §1.18 line 1885 against line 1891 | statement names PerfectoidSpaces §P4.15.3 | *Needs:* line names 0 PerfectoidSpaces sections; supplier table names §§P4.15.2–P4.15.5 | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.18 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` (unchanged by this pull request) | yes: derived completion, complete flatness, bounded torsion | unchanged item |
| §1.18 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes: flatness criterion, completion exchanges | unchanged item; §0.78 no longer attached to it |
| §1.18 (statement) | PerfectoidSpaces §P4.15.3 | yes, on `main` | yes: oriented affine Hodge–Tate comparison, with the one-variable case | absent from the *Needs:* line (C01) |
| §1.23 | EnhancedDerivedSheaves §E1.9 | yes, on `main` | yes: *perfect_proper_pushforward*, perfectness and arbitrary base change for termwise flat, properly supported complexes | unchanged item |
| §1.23 | DerivedDeRhamCohomology §5.23 | yes, on `main` | yes: proper smooth p-adic tower, compatible perfect systems via its §1.13 | unchanged item |
| §1.23 | DerivedDeRhamCohomology §§5.1–5.7, 5.17 | yes, on `main` | yes: quasisyntomic sites and descent | unchanged item |
| §1.23 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` | yes: complete Nakayama and completion | unchanged item |
| §1.23 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes: §1.13 effectivity of compatible perfect systems | unchanged item |
| §1.23 | SchemeAndStackFoundations §§4.7–4.8 | yes, at this head (this pull request changes that folder elsewhere, in §§1.1a and 1.9a) | yes: formal spectrum, formal completion | unchanged item |
| §1.23 | SchemeAndStackFoundations §§2.1–2.6 | yes, at this head | yes: site cohomology, quasi-coherent cohomology | unchanged item |

- The change: 4 changed lines, two *Needs:* lines (README lines 1891 and 1963). No statement, heading, layer, section tag or Lean declaration changed; the README at `36dba3e` is kept layer by layer (3 layers, 0 removed, 0 retitled).
- Source locators opened: 4. BS22 Proposition 6.2 and its proof (BS22 lines 2041–2080, printed pp. 51–52); BS22 Lemma 4.10 and the sentence after it (BS22 lines 1581–1584, printed p. 39); BS22 Theorem 1.8, final sentence (BS22 lines 158–159, printed p. 5); BS22 Lemma 3.7(4) as used in that proof.
- The seeded sample: of the 15 targets only §1.23 lies in a changed line; its locator (BS22 Theorem 1.8, final sentence, p. 5) supports perfectness for proper `X`. §§1.7 and 1.8 are cited by the changed line of §1.18 and unchanged. The other 12 are neither changed nor affected and were not reopened.
- Internal citations of the two lines resolved in this README: §§0.78, 0.81, 1.0, 1.5, 1.7, 1.8, 1.10, 1.12, 1.16, 1.17, 1.20, 1.21. Cross-roadmap citations resolved: the 10 of the table.
- Dependency check: `depcheck: 36 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings (lines 58, 70, 80, 129) and nothing else. The file is unchanged since `main`; signature, padding and downstream-use checks were not rerun, as no statement, headline or declaration changed.
- The pull request's text: "20 roadmaps" matches the 20 roadmap folders changed; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder; "The generated GRH and LMFDB lists reflect the repairs" matches the three changed files under `goals/`. No sentence is contradicted.
- Other open pull requests that change this roadmap: the one dividing large layers into sections conflicts with this one only in another roadmap's README, and the one marking core roadmaps merges cleanly; neither touches the two changed lines.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, DerivedDeRhamCohomology; nothing shared in the changed passages. The universal oriented prism is this roadmap's §0.78; the oriented affine Hodge–Tate comparison is owned by PerfectoidSpaces §P4.15.3 and only consumed here; proper smooth de Rham perfectness is DerivedDeRhamCohomology §5.23 and only cited.

Source independence: changed passages only. The two changed lines are lists of citations with no prose; the passages they serve (§1.18 statement and route, §1.23 statement and route) were compared with 1 source (BS22 Proposition 6.2 with proof, Lemma 4.10, Theorem 1.8), none shared beyond forced terms. Largest share: BS22, about 260 of 350 locators. No layer added, removed or reordered, so contents were not compared.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, perfectoidization and almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these. Rests on the README's overview and its sources.

## Not verifiable

- none within the changed passages.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are the repository's generated lists of goal items, regenerated from the corrected READMEs as the description says, and none of their changed lines names a PrismaticCohomology item.

## Source issues

- **Misprint** in BS22 at Proposition 6.2, proof, first paragraph, p. 52: the source says the degree-one module is the differentials of `R` over `A/d`, for a prism not assumed oriented; it should be the differentials of `R` over `A/I`, as in the statement; affects nothing.

## For the human reviewers

- none
