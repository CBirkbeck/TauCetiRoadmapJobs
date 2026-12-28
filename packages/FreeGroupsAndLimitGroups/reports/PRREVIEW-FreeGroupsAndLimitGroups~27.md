# Review of FreeGroupsAndLimitGroups (pull request #2221 at acdd3a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `fc2f848`: accepted, with no finding. The folder's changes since that head are all main's (the §2.1 pointers to §2.1a, the §8.9 sentence, `core = true`, the progress files), brought in by a merge without conflict; the pull request's own addition is its fingerprint record, whose 118 `editorial` classifications were read against the text on main and at this head and hold. Three small corrections (two carried over in §11.4, and the description, still written for an earlier head) and two format notes remain, none blocking. The questions for a human are those of the previous review.

## C01 — Proposition 4 of IFT is stated on p. 100, not p. 104

Carried over, unchanged. The §11.4 sketch (line 2570) cites "IFT §7.2, Proposition 4, p. 104, for `J = 2`" for the map from `G_{R(S)}` to the tower. Page 104 holds the end of that proposition's proof (the chain of `2K` extensions and the identity `λ_β ξ_p = φ_{2K,p} β`); the proposition is stated on p. 100 (IFT line 4909) and its proof runs to p. 104 (IFT line 5088). Would the citation read "Proposition 4, p. 100, and the chain and the identity `λ_β ξ_p = φ_{2K,p} β` on p. 104"?

## C02 — The example given against IFT's corollary is the case IFT's convention rewrites; a conjugate centralizer gives one that it does not

Carried over, unchanged. Line 2572 says that for two successive extensions of the centralizer of one element by `t₁` and `t₂` the element `t₂t₁⁻¹` dies at equal exponents. With `t_i ↦ u^{p_i}` that is right (`t₂t₁⁻¹ ↦ u^{p₂−p₁}`), but the corollary of IFT §2.5 is stated for chains in which a centralizer extended twice has `u_{i+1} = t_i` (p. 7, IFT line 290); there `t₂t₁⁻¹ ↦ u^{p₁(p₂−1)} ≠ 1` for `p₁ ≥ 1`, `p₂ ≥ 2`, so a reader who checks the example against the corollary as printed will think the roadmap misreads it.

The conclusion stands by an example the convention does not touch: `G = F(a,b)`, `G₁ = G(a, t₁)`, `G₂ = G₁(b a b⁻¹, t₂)`, `w = t₂ · b t₁⁻¹ b⁻¹ ≠ 1`, and `ξ_p(w) = b a^{p₂−p₁} b⁻¹ = 1` at every `p = (n, n)`. Would the sentence use this example, or say that the convention `u_{i+1} = t_i` is not that of the chain on IFT p. 104?

## C03 — The description still lists as not made, or asks as open, things this head does, and does not name the record file

The paragraph on what main changed is now right: main's README changed once, by the commit that orders the sections whose needs formed a cycle, and the four passages it names are the ones this head has from main. The rest of the earlier remark stands.

Under "Further corrections not made here" the description says "**§7.10 statement:** \"of finite rank\" is not used; the proof needs only two letters"; §7.10 at this head is stated for `A` any set with two distinct letters, and the pull request's own record now says of §7.10 "finite rank dropped" and that it "gains a conclusion". Item 14's "§§5.12, 7.10 and 9.1 keep their statements" is wrong for §7.10 for the same reason. Question 3 says "No listed source proves decidability of solvability over a limit group"; §10.9 cites Dahmani's Theorem 0.1 for it and the references gain [DAHMANI]. Questions 4, 5 and 6 are answered in §§7.10, 11.4 and 7.1/7.4. "§§5.12, 7.10 and 9.1 gain *In Tau Ceti:* lines" leaves out §7.2, and the two supplier entries for the generalised-equation declarations and for the two theorems of `Lift/Twist/Discrimination.lean` are not mentioned. The pull request now also adds `goals/fingerprint-changes/FreeGroupsAndLimitGroups-corrections.toml` (20 sections strengthened, 118 editorial), which the description does not name.

Would the description move the §7.10 item into the corrections, state items for §§7.1/7.4, 7.2, 7.10 (two letters, agreement at a tuple), 10.9 (Dahmani) and 11.4, add the source, the supplier entries and the record file, and keep as questions only questions 1 and 2 and whether §11.4's assertion for every unbounded `P` should stay?

## N01 — About thirty-eight names in code font are declared nowhere

Carried over, unchanged: names such as `SerreGraph.graphPresentation_rank` and `LimitGroup.NTQ.finite_tower_cover` are declarations neither of `Suggested.lean` nor of the pinned libraries. A sentence in the Conventions saying that such names are proposed names would settle it.

## N02 — The overview still states Merzljakov's theorem for finite rank

Carried over: the overview (line 7) says "Let F be a nonabelian free group of finite rank"; §7.10 assumes only two distinct letters. True as a special case; would the overview follow the section?

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — not repaired: line 2570 still reads "Proposition 4, p. 104, for `J = 2`"; written again as C01.
- C02 — not repaired: line 2572 still gives "`t₂t₁⁻¹` dies at every tuple with equal exponents" as the witness; written again as C02.
- C03 — partly repaired: the paragraph on main's changes is now accurate; the §7.10 item, questions 3–6, §7.2 and the supplier entries stand as before; written again as C03.
- C04 — repaired: `goals/fingerprint-changes/FreeGroupsAndLimitGroups-corrections.toml` classifies all 138 units, with §§2.4, 4.11, 6.5, 7.2, 7.10, 7.11 and 11.6 among the 20 strengthened.
- N01 — not repaired: the names stand as before; written again as N01.
- N02 — not repaired: the overview's sentence is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §9.1, recorded editorial: library `TauCeti.LyndonLength` for the removed local structure | fields compared at the pin; `l = 0`, and nonnegativity | library: `map_one'`, `map_inv'`, `eq_of_lt'`, the same three formulas as main's `l_one`, `l_inv`, `gromov`; `l_nonneg` follows (`map_mul_le_add` at `g⁻¹, g`: `0 ≤ 2 l g`) | same notion | none |
| §9.5, recorded editorial: `exists_free_lyndonLength` on `TauCeti.LyndonLength.IsFree` | (L4) in both forms, `Λ = ℤ`, `l g + l f − l(g⁻¹f) = 3` and `= 4` | old: `∃ c, 2c = 3` false, `2c = 4` true (`c = 2`); library: `c = mk(3, 2)` has no `c ∈ ℤ`, `mk(4, 2) = 2`; (L5) verbatim | equivalent statement | none |
| §5.12, recorded editorial | README (4) on main and at head; Lean copy removed | prose statement identical; added line names `TauCeti.GroupAlgGeom.coordGroup_iso_iff_wordMap_iso` | editorial | none |
| §§7.7, 8.7, recorded editorial (signature only) | `satisfiability_recursive`, `isFinitelyPresented_of_fullyResiduallyFree` in both files | statement lines identical; the file gains `universe u` before the namespace | editorial | none |
| §4.1 Check, recorded strengthened | `ℤ → A` trivial, `ℤ → ℤ` identity; `ℤ → ℤ/2` on both sides | pushout `A ∗ ℤ / ⟨⟨t⟩⟩ = A`, `B` maps to 1; `ℤ/2 ∗_{ℤ/2} ℤ/2 = ℤ/2`, both embed | as the note says | none |
| §4.11 (2), recorded strengthened | `H = 1` | `rank(G ∗ 1) = rank G = rank G + 0` | hypothesis dropped, statement wider | none |
| §§1.2, 5.1, 5.2, 5.6, 5.11, 6.8, 7.9, 8.5, 8.6a, 8.8, 8.9, 9.7, 10.7, 11.4c and the layer units, recorded editorial | every changed span of the text against main | source locators (section or page numbers) and "above" → "below" only | editorial | none |
| §§2.10, 2.11, 5.8, 8.6, recorded editorial | changed spans | declaration names and parenthetical labels added on *In Tau Ceti:* lines; statements identical | editorial | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `fc2f848`.

- Fingerprints: 138 units changed, 20 strengthened and 118 editorial (five with entries of their own, 113 by the entry for the roadmap), none unclassified, and the check reads every entry as the record says. Of the 118, 32 change in their own text or signature and were each read on main and at this head (rows above); the other 86 move only with the opening and the layers' Dependencies. No strengthened entry is a pure rewording.
- Record against main: no heading added or removed; the folder's README differs from main's by the pull request's 178 lines as before; `Suggested.lean` unchanged since `fc2f848`; outside the folder the pull request adds only its record file.
- The passages changed since `fc2f848` (§2.1's two API bullets, two Checks and *Needs* line; §8.9's sentence on §8.7; `metadata.toml`; the progress files) are identical to main's; `core = true` is set.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.LyndonLength`, its `GroupSeminormClass` instance, `gromovProduct`, `IsFree` (TauCeti/GroupTheory/LyndonLength/Basic.lean).
- Cross-roadmap citations: no changed section cites another roadmap on a *Needs* line, so there is no citation table. Seeded sample: none of its targets lies in a changed passage.
- Elaboration: `sorry` the only warning, twelve times; no `set_option`. Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1040 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 986aaf99e266`.
- Filed text: none found.
- Overlap check: read GraphsOfSpaces, GeometricTopology, AutomorphismsOfFreeGroups, GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability; nothing shared, as in the previous review. No cited id is dropped; #6810 also changes this folder and merges cleanly.

Source independence: changed passages only; the pull request changes no passage of the folder since `fc2f848` (the changed lines are main's), so no new passage was compared; largest share IFT, 58 of 266 bracketed citations as counted before; no layer added, removed or reordered.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

Scope: mainstream mathematics — combinatorial and geometric group theory; headlines stated in Kharlampovich–Myasnikov (J. Algebra 2005, 2006), Guirardel–Levitt (Astérisque 2017), Dahmani (Israel J. Math. 2009), as the README's references give them; only Dahmani's venue was read from the source (its arXiv abstract); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of DAHMANI (Israel J. Math. 173 (2009), 91–124) and its DOI, as in the previous review.
- Whether IFT Theorem 10 holds for every unbounded `P` for the basic tower: neither the roadmap nor a source read here proves or refutes it.
- The description's statements about merged Tau Ceti pull requests and about which other tree-wide revisions have merged.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only).

## Source issues

- **Error** in IFT at §2.5, Corollary, p. 7: the source says every unbounded set of exponent tuples discriminates a chain of extensions of centralizers; it should be restricted to sets in which each exponent can dominate a bound depending on the others, since `G(a,t₁)(bab⁻¹,t₂)` fails on equal exponents; affects the proof.

## For the human reviewers

- **Scope.** README §11.4 keeps IFT Theorem 10 (discrimination by every unbounded `P`) as a target while its sketch (line 2572) says IFT's derivation fails and that the assertion "needs a proof for the basic tower itself"; no listed source supplies one.
- **Scope.** README §10.9: decidability has a published proof (Dahmani, Theorem 0.1), by a route the roadmap does not develop; the `Hom_H`-diagram and the constrained factorization theorem still have no listed proof.
- **Open questions.** The description ends with six questions for the maintainers, four of which this head answers in the text (C03), and lists corrections to §§7.4, 7.5 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
