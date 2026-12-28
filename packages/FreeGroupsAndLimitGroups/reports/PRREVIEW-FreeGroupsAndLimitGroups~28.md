# Review of FreeGroupsAndLimitGroups (pull request #2221 at 29c8498)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `acdd3a3`, with the pull request's title and description read against this head: accepted, with no finding. Both §11.4 corrections of the previous review are repaired and were checked against IFT pp. 7, 100–104, and the description now agrees with the head. One small correction remains, introduced by the repair: the fingerprint record still carries the old fingerprints of §11.4, so the check no longer reads it. Two format notes are carried over. The questions for a human are those of the previous review.

## C01 — The fingerprint record was not regenerated after the §11.4 repair, so the check reads most of it as classifying nothing

The repair changed the text of §11.4 and of its labelled paragraph on big powers, and with it their fingerprints, but `goals/fingerprint-changes/FreeGroupsAndLimitGroups-corrections.toml` was last written at `acdd3a3`. Its entries for `FreeGroupsAndLimitGroups.11.4` (to `7694d7b9e3ee`) and `FreeGroupsAndLimitGroups.IFTLemmas42657.27.3` (to `c08f30d18600`) name fingerprints the head no longer has (they are now `4613daa1691c` and `fd62d0771a8d`), and the `[[roadmap]]` entry's digest for 113 sections no longer matches, since those two units now fall among the sections without an entry of their own. On the merge of this head with main the fingerprint check reports three problems with the record and reads 18 units as strengthened, 5 as editorial and 115 as unclassified, where the description says 20 and 118.

The repair is to regenerate the record with `tauceti-roadmap fingerprints --pr 2221 --kinds FILE`, keeping `strengthened` and the existing notes for §11.4 and for its paragraph: against main both still gain the route through the basic tower and the three things the proof must supply, so neither may fall under the roadmap-wide `editorial` entry.

## N01 — About thirty-eight names in code font are declared nowhere

Carried over, unchanged: names such as `SerreGraph.graphPresentation_rank` and `LimitGroup.NTQ.finite_tower_cover` are declarations neither of `Suggested.lean` nor of the pinned libraries. A sentence in the Conventions saying that such names are proposed names would settle it.

## N02 — The overview still states Merzljakov's theorem for finite rank

Carried over: the overview (line 7) says "Let F be a nonabelian free group of finite rank"; §7.10 assumes only two distinct letters, as item 17 of the description says. True as a special case; would the overview follow the section?

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — repaired: line 2570 reads "IFT §7.2, Proposition 4, p. 100, for `J = 2`, and the chain of `2K` extensions and the identity `λ_β ξ_p = φ_{2K,p} β` on p. 104"; both pages checked.
- C02 — repaired: line 2572 gives the retraction `t_i ↦ u^{p_i}`, states IFT's convention `u₂ = t₁` (p. 7) and says the chain on p. 104 need not follow it, with `[x₁, y₁] = d` as the instance; checked below.
- C03 — repaired: §7.10 is now items 6 and 17, §10.9 item 18, §11.4 item 19, §§7.1/7.4 item 15, §7.2 item 16; the record file and the supplier entries are named; three questions remain, none answered in the text.
- N01 — not repaired: the names stand as before; written again as N01.
- N02 — not repaired: the overview's sentence is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §11.4 sketch: locator of Proposition 4 and of the chain | IFT pp. 100, 104 | Proposition 4 stated at IFT line 4909, under the marker and printed number 100; chain of length `2K` and `λ_β ξ_p = φ_{2K,p} β` at IFT lines 5089–5108, printed p. 104 | locator right | none |
| §11.4 sketch: `t₂t₁⁻¹` dies at equal exponents when `t_i ↦ u^{p_i}` | `G(u,t₁)(u,t₂)`, `p = (n, n)` and `p = (1, 2)` | `t₂t₁⁻¹ ↦ u^{p₂−p₁}`: `u⁰ = 1` at `(n, n)`, `u ≠ 1` at `(1, 2)`; `t₂ ≠ t₁` in the tower since `t₂ ∉ G₁` | true | none |
| §11.4 sketch: IFT's convention `u₂ = t₁`, `t₂ ↦ t₁^{p₂}` (p. 7) | the same element under the convention, `p = (n, n)` | `t₂t₁⁻¹ ↦ t₁^{p₂−1} ↦ u^{p₁(p₂−1)}`, `≠ 1` for `p₁ ≥ 1`, `p₂ ≥ 2`; IFT line 290–291 states the convention | the two retractions differ, as the text says | none |
| §11.4 sketch: for `[x₁, y₁] = d` the third and fourth letters extend the centralizer of the same element | IFT's construction for `m = 0`, `n = 1`, `β = (a, b)` (pp. 101–102) | `t₁`: `C(a)`, `y ↦ t₁b`; `t₂`: `C(t₁b)`, `x ↦ t₂a`; `t₃`: `C(t₂a)`, `y ↦ t₃t₁b`; second round `t̄₁`: `C(x^{α₃}) = C(t₂a)`. Then `t̄₁t₃⁻¹ ↦ (t₂a)^{p₄−p₃}` | true; agrees with the Check's moves `y, x, y, y, x, y` | none |
| §11.4 sketch: the two library theorems named | opened at the pin | `exists_bound_forall_eval_phi_ne_one` and `towerRetraction_twistTowerGHom_replicate_basicSeqData`, both in TauCeti/GroupTheory/GroupAlgGeom/Lift/Twist/Discrimination.lean | exist | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `acdd3a3`.

- Source locators checked against the text: 3 (IFT p. 7, p. 100, p. 104), with the construction on pp. 101–102 read for the instance.
- The description against the head: Lean declarations (12 theorems, no definition; 4 theorems and 12 definitions removed, 6 theorems added), the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, Lean 4.37.0-rc1), the *In Tau Ceti:* lines of §§2.10, 2.11, 5.8, 5.12, 7.2, 7.10, 8.6 and 9.1, the two supplier entries, [DAHMANI], the seven paragraphs of the overview, no heading added or removed, the record's 20 strengthened and 118 editorial entries as written, and that main has not changed the folder since the merge base: all as the description says.
- Fingerprints: on the merge with main the check reads 18 strengthened, 5 editorial, 115 unclassified and three problems with the record (C01); at `acdd3a3` it read all 138.
- Cross-roadmap citations: §11.4's *Needs* line cites this roadmap's sections only, so there is no citation table. Seeded sample: none of its targets lies in the changed passage.
- Elaboration: `sorry` the only warning, twelve times; no `set_option`. Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 1026 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 986aaf99e266`.
- Outside the folder the pull request adds only its record file.
- Filed text: none found.
- Overlap check: read GraphsOfSpaces, GeometricTopology, AutomorphismsOfFreeGroups, GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability; nothing shared, as in the previous review. No cited id is dropped; #6810 also changes this folder and merges cleanly.

Source independence: changed passages only; 2 passages compared with 1 source (IFT §2.5, p. 7, and §7.2, pp. 100–104), none shared; largest share IFT, 58 of 266 bracketed citations as counted before; no layer added, removed or reordered.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

Scope: mainstream mathematics — combinatorial and geometric group theory; headlines stated in Kharlampovich–Myasnikov (J. Algebra 2005, 2006), Guirardel–Levitt (Astérisque 2017), Dahmani (Israel J. Math. 2009), as the README's references give them; only Dahmani's venue was read from the source (its arXiv abstract); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The part of the description after the cut of the quoted text (the end of its section on AI assistance) was not read.
- The published version of DAHMANI (Israel J. Math. 173 (2009), 91–124) and its DOI, as in the previous review.
- Whether IFT Theorem 10 holds for every unbounded `P` for the basic tower: neither the roadmap nor a source read here proves or refutes it.
- The description's statements about merged Tau Ceti pull requests and about which other tree-wide revisions have merged.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only).

## Source issues

- **Error** in IFT at §2.5, Corollary, p. 7: the source says every unbounded set of exponent tuples discriminates a chain of extensions of centralizers; it should be restricted to sets in which each exponent can dominate a bound depending on the others, since `G(a,t₁)(bab⁻¹,t₂)` fails on equal exponents; affects the proof.
- **Gap** in IFT at §7.2, the paragraph before Theorem 10, p. 104: the source says the corollary of §2.5 applies to the chain of `2K` extensions; it should first show the chain meets that corollary's convention, which fails for `[x₁,y₁] = d` (third and fourth letters); affects the proof.

## For the human reviewers

- **Scope.** README §11.4 keeps IFT Theorem 10 (discrimination by every unbounded `P`) as a target while its sketch (line 2572) says IFT's derivation does not give it and that the assertion "needs a proof for the basic tower itself"; no listed source supplies one.
- **Scope.** README §10.9: decidability has a published proof (Dahmani, Theorem 0.1), by a route the roadmap does not develop; the `Hom_H`-diagram and the constrained factorization theorem still have no listed proof.
- **Open questions.** The description ends with three questions for the maintainers (the encoding of §7.2, spare variables in §6.5, whether §11.4 keeps the assertion for every unbounded `P`) and lists corrections to §§7.4, 7.5 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
