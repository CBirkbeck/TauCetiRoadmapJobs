# Review of GromovHyperbolicGroups (pull request #7168 at b78d487)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is sound. 10.1 and `gitik_ping_pong` now have Gitik's two layers of subgroups (`A₁ ≤ A`, `B₁ ≤ B` with `A₁ ∩ B₁ = A ∩ B`), the constant chosen before `A₁, B₁`, and Checks that show both the instances and why the one-layer form collapses. The sentence added to 3.4 on the dependence of the constants is what the Lean quantifier order already says. There are no small corrections and one format note. The ownership question with HyperbolicGroups and QuasiIsometries stays with the human reviewers.

## N01 — The second Check of 10.1 uses a section the *Needs* line does not list

The Check on `A₁ = A`, `B₁ = B` rests on CoarseGeometryOfGroupsDictionary §4.2 (generation by elements of length at most `2K + 1`), and the route draws its path in `X_P` (1.3); the *Needs* line of 10.1 (line 1493) lists neither. Both are reached through 8.1 today; the line would say so by listing them, the Dictionary section as used by the Check only.

## Questions for the author

- 11.5 and 11.6 rest on Kapovich 2001 for almost malnormal edge groups and acylindrical graphs of groups. Which statements are meant, and does that paper's acylindricity allow finite (not only trivial) segment stabilizers? The text could not be read legally.
- 11.4 cites "Bestvina–Feighn 1992, the main theorem, with the 1996 addendum" and 11.3 "§1, the annuli flare condition in this form". Is the hallway condition of 11.3 the one the addendum's corrected statement uses? The publisher's server refused the file.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: 10.1 reads "let `A₁ ≤ A`, `B₁ ≤ B` be subgroups with `A₁ ∩ B₁ = L` such that every element of `A₁` or of `B₁` of length `|·|_P` at most `C` lies in `L`"; `gitik_ping_pong` quantifies `A B A₁ B₁` after `C`.
- C01 — repaired: the docstring of `subgroupLimitSet` reads "README 7.3 and 8.2 … README 7.3 proves that it is the Dictionary's `limitSet`"; the comparison is the first item of 7.3.
- C02 — repaired: 5.4 reads "`TauCeti.ripsComplex (fun g : WordMetric P => g) (d / 2)`, taken on the word-metric synonym `WordMetric P` of `G` (Conventions)", as `contractibleSpace_ripsComplex` has it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.1 against Gitik, Theorem 1 | arXiv v1, p. 2 and the proof, pp. 3–4 (Gitik99 lines 53–58, 119–159) | source: `H, K` `μ`-quasiconvex, `H₁ ∩ K₁ = H ∩ K = G₀`, short elements in `G₀`, `C₀(G, δ, μ)`; README and Lean: the same, `≤ C` for "shorter than" | holds | none |
| 10.1, injectivity as "no alternating product in `L`" | product `p = l ∈ L`, length 1 and `≥ 2` | length 1: `x ∉ L`; length `≥ 2`: last factor times `l⁻¹` stays in its factor outside `L`, product `1`: equivalent to injectivity | holds | none |
| `gitik_ping_pong`, alternation clause | `x ∈ A₁ ∩ B₁` | `A₁ ⊓ B₁ = A ⊓ B` and `x ∉ A ⊓ B` put each letter in exactly one of `A₁`, `B₁` | holds | none |
| `gitik_ping_pong`, vacuity of the earlier form | `A₁ = A`, `B₁ = B`, `C ≥ 2K + 1`; `A = ⟨a⟩`, `A₁ = ⟨aⁿ⟩` | first: generators of length `≤ 2K + 1` lie in `L`, so `A = B = L`; second: `K = 0`, shortest nontrivial element `n > C`, hypothesis holds with `A₁ ≠ L` | not vacuous | none |
| `gitik_ping_pong`, degenerate | `K < 0`; `A = B = G`; `G` finite | empty word needs `h` with `\|h\| ≤ K < 0`: no subgroup, vacuous; `A₁ = B₁ = G = L`, no letters; `C` above the diameter | holds | none |
| 10.1 Check 1 | `F₂`, `⟨aⁿ⟩`, `⟨bⁿ⟩`, `n > C` | `L = 1`, `A₁ ∩ B₁ = 1`, lengths `≥ n`; `⟨aⁿ, bⁿ⟩` free of rank 2, finitely generated in a free group | holds | none |
| 10.1 Check 3 | `ℤ`, family `(1)`, `2ℤ`, `3ℤ` | both `1`-quasiconvex; lengths in `2ℤ ∪ 3ℤ` are `0, 2, 3, …`; `2 + 3 − 2 − 3 = 0 ∈ 6ℤ`; hypothesis holds for `C < 2`, fails at `C = 2` | holds | none |
| 10.1 route | Gitik's proof, p. 4 | pieces longer than `C₀`; Lemma 5 bounds fellow-travelling by `4μ·A`; local `(1/3, 4μA + δ, L)` with `L ≤ C₀`; needs 3.4 at every scale `≥ k` | holds | none |
| 3.4 added sentence | Lean order `∃ k L' C', ∀ X …`; `k' ≥ k` | `k, L', C'` bound before `X`, `a b`, `c`; the `k'`-local hypothesis contains the `k`-local one | holds | none |
| 5.4 (changed wording) | elaborated type of `contractibleSpace_ripsComplex` | `toAbstractSimplicialComplex (WordMetric P) (ripsComplex (fun g => g) (d / 2))` | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `760dcf0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | unchanged line |
| 5.4 | FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4, 8.4 | main | yes | unchanged line; headings present |
| 10.1 | FreeGroupsAndLimitGroups §4.5 | main | yes | segment graph of groups as `Monoid.PushoutI` |
| 10.1 (Check) | CoarseGeometryOfGroupsDictionary §4.2 | main | yes | every `h ∈ H` a product of elements of `H` of length at most `2K + 1` (N01) |

- Consumer list (changed): GeometricallyFiniteKleinianGroups at its open head cites §3.4 in its stability and local-to-global items with "`R` larger than the constant of §3.4", §7.3 and §§8.1–8.4; CubulatedHyperbolicGroupsAreVirtuallySpecial cites §§1.2, 1.3, Layers 1 to 3, §§5.5, 6.2, 7.2, Layers 8 and 9, §10.2, §§11.5, 11.6. Each entry of the two changed bullets is found.
- Source locators checked this round: 1 (Gitik, Theorem 1, with its proof and Lemma 5). No target of the seeded sample lies in a changed passage.
- Elaboration: `lake env lean` on `Suggested.lean` gives 50 `sorry` warnings and nothing else. `gitik_ping_pong` tried with `rfl`, `simp`, `infer_instance`: none closes. `#check` of the three touched declarations compared with the README: `[IsHyperbolicGroup G]` and `P : Group.Generators G (Fin n)` are in the type of `gitik_ping_pong`.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- The worker's automatic checks all passed at this head. No change outside the folder. The pull request's title and description read against this head: nothing contradicted, nothing a reader must know left out.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and FreeGroupsAndLimitGroups (main), and RelativelyHyperbolicGroupsAndDehnFilling, HyperbolicGroups, QuasiIsometries, CubicalHierarchiesAndCombination and GeometricallyFiniteKleinianGroups (open). Ownership is as in the previous review: the vocabulary is the Dictionary's, graphs of groups are FreeGroupsAndLimitGroups'; the Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations are shared with HyperbolicGroups and QuasiIsometries (D01). Gitik's combination is stated again in RightAngledArtinGroupsAndSpecialCubeComplexes §7.5; this roadmap, now in the same two-layer form, is the earlier owner.

Source independence: changed passages only; 4 passages (the statement, route and Checks of 10.1, the sentence of 3.4) compared with 1 source (Gitik), none shared beyond the hypotheses the mathematics forces; largest share DK18, 57 of about 130 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 8–11 are the hyperbolic-group inputs to Agol's proof of the virtual Haken conjecture (Agol 2013, with Groves–Manning): finite height (Gitik–Mitra–Rips–Sageev 1998), the malnormal core (Definition A.5), the ping-pong step of Lemma 4.1 and the Bestvina–Feighn combination theorem (1992). Rests on Agol's text, read, and the README's consumers.

Scope: mainstream mathematics — geometric group theory; headlines stated in Druţu–Kapovich (AMS Colloquium Publications 63, 2018; authors' file read), Gitik (J. Algebra 217, 1999; arXiv text read through its DOI), Agol (Doc. Math. 18, 2013; arXiv read), Bestvina–Feighn (J. Differential Geom. 35, 1992; journal page reached, text refused). No cited author is the pull request's author.

## Not verifiable

- Gitik's published version (J. Algebra 217): only arXiv v1 was read; the README cites that version's numbering.
- Bridson–Haefliger, Bestvina–Feighn 1992 with its addendum, Kapovich 2001, Coornaert–Delzant–Papadopoulos (3.4) and the other texts listed in the previous review: not read, as before; none is cited by a changed statement other than 3.4's unchanged locator.

## Source issues

- none

## For the human reviewers

- Ownership (D01): HyperbolicGroups and QuasiIsometries, open and by another author, still state the Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations; neither cites this roadmap, and CoarseGeometryOfGroupsDictionary on main routes these results to them.
- Licence: 2.4 and the Checks of 1.1 and 1.2 take the `log 24` proof and counterexamples from HyperbolicGroups and QuasiIsometries with credit; whether that reuse needs the other author's agreement is open.
- Not tested: Bridson–Haefliger, the source with the second largest share of locators (about 21), could not be read; its wording and contents were not compared.
- `metadata.toml` holds only `topic = "math.GR"`; a core roadmap carries `core = true` after it (D02).
