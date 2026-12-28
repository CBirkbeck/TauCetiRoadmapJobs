# Review of FreeGroupsAndLimitGroups (pull request #2221 at fc2f848)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `3afa773`: accepted, with no finding. The changed passages (the self-dual bases of §7.1 and §7.4, the unreduced words and the *In Tau Ceti* line of §7.2, Merzljakov's theorem with agreement at a tuple and without finite rank in §7.10, the published proof of decidability now cited in §10.9, and the tower argument of §11.4) were checked against the pinned Tau Ceti, IFT and Dahmani's paper, and they hold. There are four small corrections (a page number, a counterexample that IFT's own convention excludes, a description written for the earlier head, and no fingerprint record) and two format notes, none blocking. Whether §11.4 may keep IFT Theorem 10 as a target once its derivation in IFT is known to fail is for a human to decide, with the points carried over.

## C01 — Proposition 4 of IFT is stated on p. 100, not p. 104

The new paragraph of the §11.4 sketch (line 2568) cites "IFT §7.2, Proposition 4, p. 104, for `J = 2`" for the map from `G_{R(S)}` to the tower. A reader who opens p. 104 finds the end of that proposition's proof, the chain of `2K` extensions and the identity `λ_β ξ_p = φ_{2K,p} β`, but not the statement. Proposition 4 is stated on p. 100 (IFT line 4909, between the markers of pp. 100 and 101), and its proof runs to p. 104 (IFT line 5088). Would the citation read "Proposition 4, p. 100, and the chain and the identity `λ_β ξ_p = φ_{2K,p} β` on p. 104"?

## C02 — The example given against IFT's corollary is the case IFT's convention rewrites; a conjugate centralizer gives one that it does not

Line 2570 says that for two successive extensions of the centralizer of one element `u` by `t₁` and `t₂` the element `t₂t₁⁻¹` dies at equal exponents, "So the corollary of IFT §2.5 from which IFT derives Theorem 10 fails for general towers". With `t_i ↦ u^{p_i}` the computation is right (`t₂t₁⁻¹ ↦ u^{p₂−p₁}`), and this is the shape of the roadmap's towers and of the chain on IFT p. 104. But the corollary is stated for chains in which, when one centralizer is extended several times, `u_{i+1} = t_i` (IFT §2.5, p. 7, IFT line 290). There `t₂ ↦ t₁^{p₂}`, so `t₂t₁⁻¹ ↦ u^{p₁(p₂−1)}`, which is nontrivial for `p₁ ≥ 1`, `p₂ ≥ 2`. A reader who checks the example against the corollary as printed will conclude that the roadmap misreads it.

The conclusion stands, by an example the convention does not touch: `G = F(a,b)`, `G₁ = G(a, t₁)`, `G₂ = G₁(b a b⁻¹, t₂)`. The element `w = t₂ · b t₁⁻¹ b⁻¹` is nontrivial (one occurrence of `t₂`), and `ξ_p(w) = b a^{p₂−p₁} b⁻¹ = 1` at every `p = (n, n)`, a set that is unbounded in IFT's sense (IFT line 292). Would the sentence use this example, or say that the corollary's convention `u_{i+1} = t_i` is not that of the chain on p. 104, where `t_i ↦ g_i^{p_i}` for an arbitrary `g_i`?

## C03 — The description was written for the earlier head: it lists as not made, or asks as open, five things this head does

The description says, under "Further corrections not made here", "**§7.10 statement:** \"of finite rank\" is not used; the proof needs only two letters"; §7.10 at this head is stated for `A` any set containing two distinct letters. Its question 3 says "No listed source proves decidability of solvability over a limit group"; §10.9 now cites Dahmani's Theorem 0.1 for exactly that, and the references gain [DAHMANI]. Questions 4, 5 and 6 are answered in the text: §7.10 states the agreement `q_i(g) = f_i(g)` at a tuple, §11.4 names the tower argument and its limit, and §7.1 allows `Δ(μ) = μ` while §7.4 excludes it for ET1, ET4 and D4. The sentence "§§5.12, 7.10 and 9.1 gain *In Tau Ceti:* lines" leaves out §7.2, and the supplier contracts gain two entries (the `TauCeti.GenEq` and `TauCeti.EqIneqSystem` declarations, and the two theorems of `Lift/Twist/Discrimination.lean`) that the description does not mention. The paragraph on eight other pull requests changing this folder may be out of date as well: at the time of this review one open pull request, #6810, changes it, and merges cleanly.

Would the description move the §7.10 item into the list of corrections, state items for §§7.1/7.4, 7.2, 7.10 (strong form), 10.9 (Dahmani) and 11.4, add the source and the supplier entries, and keep as questions only what is still open (questions 1 and 2, and whether §11.4's assertion for every unbounded `P` should stay)?

## C04 — The pull request has no fingerprint record, so none of the units it changes is classified

The fingerprint check on the merge of this head with main reports 138 changed units of this folder and reads all of them as unclassified, since the pull request carries no record file under `goals/fingerprint-changes/`. Without a record, a completion recorded for a unit whose statement this pull request changes (§§6.5, 7.2, 7.10, 7.11, 11.6, 4.11 among them) cannot be told from one whose wording alone moved. The repair is `tauceti-roadmap fingerprints --pr 2221 --kinds FILE`, with §§2.4, 4.11, 6.5, 7.2, 7.10, 7.11 and 11.6 not marked editorial.

## N01 — About thirty-eight names in code font are declared nowhere

Carried over, unchanged: names such as `SerreGraph.graphPresentation_rank`, `LimitGroup.NTQ.finite_tower_cover` and `FreeGroup.GenEq.exists_bounded_solution` are neither declarations of `Suggested.lean` nor of the pinned libraries. A sentence in the Conventions saying that such names are proposed names would settle it.

## N02 — The overview still states Merzljakov's theorem for finite rank

The overview (line 7) says "Let F be a nonabelian free group of finite rank"; §7.10 now assumes only two distinct letters. The overview's statement is true as a special case; would it follow the section?

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — repaired: the description now says "§11.6 is stated for finite systems `V` as well as single equations, by the conjunction encoding of §7.9, which its *Needs* line now lists", and names the §4.11 description.
- C02 — repaired: the title reads "corrections to Layers 2, 6, 7 and 10 from formalisation, and `Suggested.lean` restated on Tau Ceti's carriers"; the description says the items "correct sections of Layers 2, 6, 7 and 10".
- N01 — not repaired: the names in code font stand as before; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.10, agreement with Skolem functions | `θ(x_j)` at `x ↦ g`, `g_j = g_j′ b a^m b g_j″` | `(g_j′ b a^m)⁻¹ g_j (b g_j″)⁻¹ = b g_j″ (b g_j″)⁻¹ = 1`; `Ũ` at `x = 1` is `U`; `q_i(g) = Q_i(U) = h_i` | holds; IFT p. 27 states `h_i = q_i(g₁,…,g_i)` | none |
| §7.10, inequation consequence | `W(X, q(X))` evaluated at `X ↦ g` | `W(g, q(g)) = W(g, f(g)) ≠ 1`, so `W(X, q(X)) ≠ 1` in `F[X]` | holds | none |
| §7.10 without finite rank; *In Tau Ceti* line | pin: `exists_formalSolution_of_skolem`, `exists_formalSolution_lift_eq_of_skolem` | both take `{A : Type*} {a b : A} (hab : a ≠ b)`, no finiteness; the second is for one block `X`, `Y` and gives `g` with `y j (g) = f g j` | as the README says | none |
| §7.2 bound on the family | pin: `systemSize`, `card_cancellationFamily_le`, `sum_length_toWords` | `n = ∑(l−1)l`; `≤ (2(n+|A|)+1)^n`; `n ≤ N²`; `N` = lengths `+ 3|T| + 2|X|`; empty system, `X = {x}`: `N = 2`, `n = 2` | agrees with the text | none |
| §§7.1, 7.4: `Δ(μ) ≠ μ` for ET1, ET4, D4 | pin: `GenEq` (only `dual_involutive`), `cutBase`, `IsLonely`, `IsEliminable` | `cutBase` takes `hμ : μ ≠ Ω.dual μ`; `IsLonely.dual_ne`; `IsEliminable` opens with `Ω.dual μ ≠ μ` | as the README says | none |
| §6.5: `S.vars = Set.univ` | `hasCompleteLift_of_isRegular`; pin `NTQ.System.IsRegular` | Lean has `(hX : S.vars = Set.univ)`; quadratic level: `S.IsRegular ∧ Q.vars = Set.univ ∧ Q.IsRegular …`; empty level allowed | as the README says | none |
| §11.4: tuples with equal exponents | README's tower, `t_i ↦ u^{p_i}`; IFT's convention `u₂ = t₁`; `u₂ = b a b⁻¹` | `u^{p₂−p₁} = 1` at `p₁ = p₂`; `u^{p₁(p₂−1)} ≠ 1`; `b a^{p₂−p₁} b⁻¹ = 1` at `p₁ = p₂` | conclusion true, witness is the excluded case | C02 |
| §11.4: order of domination | pin `exists_bound_forall_eval_phi_ne_one`; IFT `P_{a,h}` | hypothesis `N (p.take i) ≤ p[i]`; `p_{j+1} = p_j + h(i, j)` | later exponents dominate earlier ones in both | none |
| §10.9: decidability over a limit group | DAHMANI Theorem 0.1 and p. 3 | torsion-free, hyperbolic relative to subgroups with decidable existential theory with parameters ⇒ decidable; applied to limit groups on p. 3; equations and inequations | supports the sentence | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `3afa773`.

- Source locators checked against the text: 7. IFT: proof of Theorem 4, p. 27 (IFT line 1164); §2.5 corollary and definition of unbounded, p. 7 (IFT lines 290–295); Theorem 10, p. 104 (IFT line 5112); `P_{a,h}` and Proposition 6, p. 110 (IFT lines 5382, 5387); Proposition 4, p. 100 (IFT line 4909; C01). DAHMANI: Theorem 0.1, p. 2 (DAHMANI line 82), remark, p. 3 (DAHMANI line 90). Of the seeded sample only §7.2 falls in a changed passage; its Sources line did not change.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 13, in FreeGroup/GenEq/Basic.lean, Elementary/Cut/Basic.lean, Elementary/Lonely/Basic.lean, Kernel.lean, CancellationFamily/Basic.lean (5), PartitionTable.lean, FreeGroup/Merzljakov/OneBlock.lean and FormalSolution.lean, GroupAlgGeom/Lift/Twist/Discrimination.lean (2), LimitGroup/NTQ/Regular.lean. Every name and file path the changed text gives exists as written.
- Cross-roadmap citations: no changed section cites another roadmap on a *Needs* line, so there is no citation table.
- Record against main: no heading added or removed by the change; no file outside the folder changes; `Suggested.lean` unchanged since `3afa773`.
- Elaboration: `sorry` the only warning, twelve times; no `set_option`. Automatic checks: all passed. Dependency check: `depcheck: 179 roadmaps, 1069 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Fingerprints: 138 units changed, none classified, no record file (C04).
- Filed text: none found.
- Overlap check: read GraphsOfSpaces, GeometricTopology, AutomorphismsOfFreeGroups, GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability; nothing shared (each cites this roadmap's Layers 1, 2, 4 or 6 as a supplier and none states Merzljakov's theorem, generalised equations or equations over limit groups). No cited id is dropped; #6810 also changes this folder and merges cleanly.

Source independence: changed passages only; 7 passages compared with 2 sources (IFT, DAHMANI), none shared; largest share IFT, 58 of 266 bracketed citations as counted before; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

Scope: mainstream mathematics — combinatorial and geometric group theory; headlines stated in Kharlampovich–Myasnikov (J. Algebra 2005, 2006), Guirardel–Levitt (Astérisque 2017), Dahmani (Israel J. Math. 2009), as the README's references give them; only Dahmani's venue was read from the source (its arXiv abstract); no cited author is the pull request's author.

## Not verifiable

- The published version of DAHMANI (Israel J. Math. 173 (2009), 91–124) and its DOI: the arXiv version says only "to appear in Israel J. Math."; the page numbers checked are those of arXiv v4, as the reference entry says.
- Whether IFT Theorem 10 holds for every unbounded `P` for the basic tower: neither the roadmap nor a source read here proves or refutes it.
- The description's statements about merged Tau Ceti pull requests and about the eight tree-wide revisions, as in the previous review.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only).

## Source issues

- **Error** in IFT at §2.5, Corollary, p. 7: the source says every unbounded set of exponent tuples discriminates a chain of extensions of centralizers; it should be restricted to sets in which each exponent can dominate a bound depending on the others, since `G(a,t₁)(bab⁻¹,t₂)` fails on equal exponents; affects the proof.

## For the human reviewers

- **Scope.** README §11.4 keeps IFT Theorem 10 (discrimination by every unbounded `P`) as a target while its sketch (line 2570) says IFT's derivation fails and that the assertion "needs a proof for the basic tower itself"; no listed source supplies one.
- **Scope.** README §10.9: decidability now has a published proof (Dahmani, Theorem 0.1), by a route the roadmap does not develop; the `Hom_H`-diagram and the constrained factorization theorem still have no listed proof.
- **Open questions.** The description ends with six questions for the maintainers, four of which this head answers in the text (C03), and lists corrections to §§7.4, 7.5 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
