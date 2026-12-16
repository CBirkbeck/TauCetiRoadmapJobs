# Review of HigherLocalClassFieldTheory (pull request #1813 at 921ff7c)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired in the second form it offered: the class field theory of mixed characteristic with `p = 2` and `n ≥ 2` now has an owner, HigherLocalClassFieldTheoryPartII (Kato's theory, added by this pull request), which states reciprocity, the isomorphism theorem and the existence theorem with no condition on `p`. The new section 3.5 (axiom (A3c), moved out of 3.1 so that 3.1 and 3.2 no longer cite each other) is correct. There is one small correction (the description still calls FunctionFieldArithmetic an open pull request), one question for the author, and no format note. Left for a human: whether it is acceptable that the topological statements at `p = 2`, `n ≥ 2` and the comparison of the two theories are in no roadmap.

## C01 — The description calls FunctionFieldArithmetic an open pull request, and it is on main

The dependency list says "`FunctionFieldArithmetic` (TauCetiProject/TauCetiRoadmap#1474, open): §3.1, Artin–Schreier–Witt theory; §4.2 …". The branch has main merged in, and main has `TauCetiRoadmap/FunctionFieldArithmetic/README.md` with §§3.1, 4.2 and 4.3 as cited, so the roadmap has no supplier outside main and a reader is told to wait for a merge that has happened. Write "`FunctionFieldArithmetic`: §3.1, …" as for the other suppliers.

## Questions for the author

- Scope and ownership now says of Fesenko's statements at `p = 2`, `n ≥ 2` (the bases of 2.7, `Λ_m` of 2.9, existence for `K_n^top`): "No published proof covers `p = 2`". What I could read supports less: that the proofs cited here ([Fesenko 2001, §4.7], through the map of its §3.2) do not. Is there a source for the general negative? If not, "the proofs cited here do not cover `p = 2`" says what is known. Fesenko 1991a is behind a paywall and Beliaeva–Vostokov 1998 was not read, so I could not check further.

## Previous findings

- R01 — repaired: "Their class field theory (reciprocity, the isomorphism theorem and the existence theorem, for open subgroups of `K_n(F)` in Kato's sense) is HigherLocalClassFieldTheoryPartII" (Scope and ownership); the Summary and Conventions say the same. Part II §§2.1, 2.3, 5.4 state them for every `n`-dimensional local field.
- C01 — repaired: the description's dependency line now reads "§3.5, Moore's theorem; §6.10, unique divisibility in degree `≥ 3` (both for `n = 1`)", and its `p = 2` point names "Moore's theorem in degree two".
- The two questions of the earlier reports (Fesenko 1991a, §§3–4 and Proposition 3.3) stand as asked; the text they concern did not change.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| 3.5, (A3c) for `F_d`, prime `d` | `d = ℓ` | Fesenko 2000c §10.1: (A3c) and (A4a) are the same sequence `K(L) →(1−σ) K(L) →(N) K(F)`; `F_ℓ/F` cyclic of prime degree, so 3.2 applies | agrees |
| 3.5, induction step | `d = 4`, `d' = 2`; `d = 6`, `d' = 2, 3` | `N_{L/M}(x − (1−σ)z) = (1−σ)y − (1−σ)N_{L/M}z = 0`; `1−σ² = (1+σ)(1−σ)`, `1−σ³ = (1+σ+σ²)(1−σ)`; `Gal(L/M) = ⟨σ^{d'}⟩` | holds |
| 3.5, correction of `y` | `M = F_{d'}` | `v_M(i_{F/M}{t_1,…,t_n}) = 1` (parameters stay parameters), `(1−σ)` kills it; `v_M(y') = 0 ∈ (d/d')ℤ`, so `y'` is a norm from `L` by 3.1(A3a) | holds |
| 3.5, degenerate | `d = 1`; `n = 1` | `d = 1`: `σ = 1`, `ker N = 0 = im 0`. `n = 1`: `N x = 1 ⇒ x = σy/y`, Hilbert 90 for cyclic `F_d/F` | holds |
| 3.5, hypotheses | `n ≥ 2`, mixed characteristic | uses (A4a) of 3.2, which uses 2.7 and 2.9: `p ≠ 2 ∨ n = 1`, carried by the convention for Layers 3–5 | in scope |
| 3.1 after the move | `𝔽_q((t))`, `d = 2` | `N(t) = t²`, `v = 2`; `N` onto `𝔽_qˣ` and on `1 + t𝒪`; index `2 = d`; no step of 3.1 now uses 3.2 | holds; no cycle |
| 3.4 without 3.5 | `K'_n(F_d) ≅ ℤ ⊕ (ℤ/(q^d−1))^n` | `ker N`: `d·x = 0 ⇒ x = 0`, and `N ζ = 1 ⇒ ζ = ση/η` in `𝔽_{q^d}`; (A3c) for `K'_n` is direct, so `§§3.1–3.2` suffices | holds |
| Scope: owner of `p = 2`, `n ≥ 2` | `ℚ_2{{t}}` | Part II §2.3 "for every `n`-dimensional local field `F` and finite abelian `L/F`", §5.4 likewise; Check of §2.3 at `ℚ_2{{t}}`, `L = F(√t)` | owner exists |
| Summary: "its own notion of an open subgroup" | Part II §3.4, §5.4 | openness defined through morphisms of `F_n`, not through Layer 1 here; both READMEs say the comparison is in no roadmap | agrees |

The rows for the untouched statements stand as in the previous review, of `f68161a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | (none outside the roadmap) | — | — | `*Needs:* §3.1, §3.2` |
| 2.1, 2.2, 2.3, 2.10, 4.6, 5.1 | K2SymbolsBrauer §§5.4, 9.11, 9.16, 9.17, 10.24, 10.26 | yes, on main | yes | `*Needs:*` lines reformatted only; headings present on main |
| 2.8 | K2SymbolsBrauer §5.4 | yes, on main | yes | Milnor K-groups of a field with symbols, used for `K_q(F)/p` and its symbol filtration; `*Needs:*` line reformatted only |
| 2.9 | K2SymbolsBrauer §10.24 | yes, on main | yes | Milnor norm `N_{L/F}` of a finite extension with transitivity, used for the norm on `K_m^top`; `*Needs:*` line reformatted only |
| 2.7, 2.8, 2.9 | KTheoryFiniteLocalFields §§3.0, 3.0a, 3.5, 6.10 | yes, on main | yes | reformatted only; as verified in the previous review |
| 2.8, 2.9 | ProfiniteCohomology Layers 10, 12 | yes, on main | yes | reformatted only |
| 2.5, 5.2, 5.4 | FunctionFieldArithmetic §§3.1, 4.3 | yes, on main | yes | reformatted only; the roadmap is on main (C01) |
| 2.5 | FormalLaurentPuiseux L2–L3 | yes, on main | yes | reformatted only |
| 4.7 | ClassFieldTheory Layer 7 | yes, on main | yes | "Conventions C.6" left the line; the Conventions and the supplier contract still cite it |
| Scope and ownership | HigherLocalClassFieldTheoryPartII | yes, in this pull request | yes | named as owner of what is outside, not as a supplier; §§2.1, 2.3, 3.4, 5.4 read |

- Source locators checked against the text this round: 3 (Fesenko 2000c §10.1, axioms (A3a–c) and (A4a–c), `fesenko2000explicit` lines 48–58; §10.2 Theorem 1 and its proof note, lines 70–74).
- Library declarations: `Suggested.lean` is unchanged since `f68161a`; the five elaborated signatures agree with README 0.1–0.2 and none lost a binder.
- Cross-roadmap citations resolved: 17 section ids on main plus four sections of Part II at this head (table above).
- Dependency check: `depcheck: 38 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. The merge order lists the roadmap after all its suppliers.
- Automatic checks: all passed on this head; the only changes outside the folder are Part II's, the pull request's own.
- Elaboration of `Suggested.lean` under the defaults: three `sorry` warnings (lines 49, 54, 79) and nothing else.
- Seeded sample: of the sampled targets only 3.1 and 3.5 fall in passages whose content changed (both in the table); for the others only the form of the `*Needs:*` line changed.

Overlap check: read HigherLocalClassFieldTheoryPartII (this head), and FunctionFieldArithmetic, KTheoryFiniteLocalFields, LocalAnabelianGeometryPartII, LocalFieldsRamification as in the previous review; Bloch–Kato's graded quotients are split by stated boundary (below the top and above it in mixed characteristic: here, 2.8; the top piece as an isomorphism and characteristic `p`: Part II §1.1); Kato's reciprocity map and Fesenko's are different objects with one owner each; nothing else shared.

Source independence: changed passages only: 3 passages (3.1, 3.5, the scope paragraph) compared with 1 source (Fesenko 2000c §10), none shared beyond the displayed sequences, which the mathematics forces; largest share Fesenko 2000a, as in the previous review; a section was added inside Layer 3 but no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–5 are the explicit higher local class field theory of Fesenko (1991, 2000, 2001) for the reciprocity map of Parshin (1984) and Kato (1979–82), with Vostokov's (1985) formula and Bloch–Kato (1986); it rests on the README's references and on the texts read.

## Not verifiable

- Fesenko 1991a (2.7: §§3–4; 3.2: Proposition 4.1; 5.4: Proposition 3.3): behind a paywall, no open copy found.
- Kurihara 1998 and Beliaeva–Vostokov 1998 (scope paragraph): not read; known only through Fesenko 2001, §4.7.
- "No published proof covers `p = 2`" (scope paragraph): a negative about the literature; asked as a question.
- Kato's papers behind Part II §§2.3 and 5.4 were not read here; they belong to that folder's review.

## Source issues

- none

## For the human reviewers

- Scope: at `p = 2`, `n ≥ 2`, mixed characteristic, Part II owns the class field theory; the statements for `K_n^top` (2.7, 2.9, existence) and the comparison of Kato's openness and `Ψ_F` with Fesenko's are declared in no roadmap (README Scope and ownership).
- Name: K2SymbolsBrauer and CrystallineCohomology on main name a consumer `HigherLocalFieldsAndHigherClassFieldTheory`; this folder is `HigherLocalClassFieldTheory`. Whether the names are aligned is yours to decide.
- Sources: the README cites sixteen works and four are recorded for it. Fesenko 2001, Bloch–Kato 1986 and Fesenko–Vostokov 2002 (author's page) were read earlier and are unrecorded; Fesenko 1991a, 1991b, Kurihara 1998, Beliaeva–Vostokov 1998 and Serre were not read.
