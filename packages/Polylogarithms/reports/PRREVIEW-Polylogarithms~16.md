# Review of Polylogarithms (pull request #7287 at 30b92e5)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 47 changed lines since `d021023`. The split of §5.13 into §5.13 (eta form, tame symbols, eta regulator) and the new §5.13a (curve complexes) was read in full, with the new citation of K2SymbolsBrauer §9.5, the four updated *Needs:* lines, the roadmaps that cite §5.13, the source locators of both sections and the pull request's text. One finding: the sentence that fixed the curve `X` and its function field `F` moved to §5.13a, so §5.13 no longer says on which curve its tame symbols, its regulator and its Beilinson comparison live, and the two possible readings give different domains and targets. There are four small corrections and three format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §5.13 no longer says which curve its regulator is defined on

On `main` the section opened with "Let `X/k` be a smooth proper geometrically integral curve in characteristic zero, with function field `F`", and the eta paragraph that followed ("On a complex curve …") read under it. That sentence now opens §5.13a, which §5.13 is meant not to need. What is left in §5.13 (line 1183) is "On a complex curve", and the regulator (line 1195) goes "from classes in the kernel of the rational weight-two tame residue on Milnor K₂ to real de Rham cohomology": Milnor `K₂` of which field, residues at which points, cohomology of which space, is not stated. An implementer cannot write the signature of curveEtaRegulator from §5.13 alone, and that is the section KatoEulerSystems cites.

The readings differ. Smoothness is needed for the statement to have a meaning: at the node of `y²=x²(x+1)` the local ring is not a discrete valuation ring, so the tame symbol of K2SymbolsBrauer §9.5 (stated for a discrete valuation) is not defined and the sum in the current equation has no term there. Properness changes the map: on `X=ℙ¹∖{0,∞}` the symbol `{z,c}` with `|c|≠1` has trivial tame symbol at every point of `X`, and `η(z,c)=−log|c|·darg z` is closed on `X` with period `−2π·log|c|≠0` around the origin, so it gives a nonzero class in `H¹(X,ℝ)`; on `ℙ¹` the same symbol is ramified at `0` (the punctured-disk Check of this section computes the residue `−2π·log|c|`) and `H¹(ℙ¹,ℝ)=0`. KatoEulerSystems applies the closed form to units on an open curve and cites curveEtaRegulator_beilinson, so both cases are in use.

The smallest repair is one sentence at the head of §5.13 that states the hypotheses for each of its three statements: for instance, the form, its closedness and the current equation on a smooth connected complex curve `X` with function field `F`, the sum running over the points of `X`; curveEtaRegulator from the kernel of the tame residues `K₂ᴹ(F)⊗ℚ → ⊕_{x∈X} ℂˣ⊗ℚ` to `H¹(X(ℂ),ℝ)`; and the Beilinson comparison for `X` proper, as on `main`, or for whichever class of curves is meant.

## C01 — The new paragraph of §5.13a uses §5.13 and has no *Needs:* line

The paragraph at line 1223 compares the exterior residue of §3.3 with "the unit convention in §5.13" and identifies the unramified weight-two classes with "the domain of the regulator in §5.13". It stands after the section's *Needs:* line (line 1221), which lists §§3.2–3.3, 4.1–4.2 only, so the edge from §5.13a to §5.13, and through it to K2SymbolsBrauer §9.5, is recorded nowhere, and the comparison can be scheduled before the tame-symbol convention it compares with. No cycle arises, since §5.13 does not need §5.13a. A line "*Needs:* §§3.3 and 5.13." closing that paragraph would record it.

## C02 — The description does not say that §5.13 gains a supplier section

The description says the pull request keeps the tame-symbol formula, the eta regulator and its Beilinson comparison in §5.13 and moves the curve complexes to §5.13a. It leaves out that §5.13 now needs K2SymbolsBrauer §9.5 (which itself rests on K2SymbolsBrauer §§5.4, 7.2 and 9.4), that the domain of curveEtaRegulator is restated from "unramified weight-two classes" to the kernel of the rational tame residue on Milnor `K₂`, and that the heading of §5.13 changes. A reader who follows the prerequisites of KatoEulerSystems through §5.13 should know of the first. A third bullet would do: "§5.13 now takes its signed tame symbol from K2SymbolsBrauer §9.5 and states the regulator on the kernel of the rational tame residue on Milnor `K₂`; its heading becomes 'Signed tame symbols and the unramified eta regulator'."

## C03 — The old heading anchor of §5.13 is not kept

The heading changes from "5.13 Curve complexes, tame symbols and unramified regulators" to "5.13 Signed tame symbols and the unramified eta regulator" while the id stays, so a link to the old anchor stops resolving. No roadmap on `main` links to it today (the citing roadmaps, KatoEulerSystems and MotivicEtaleKTheory, cite the id). A line `<a id="513-curve-complexes-tame-symbols-and-unramified-regulators"></a>` before the heading keeps it.

## C04 — Untouched text: `TauCetiRoadmap/Polylogarithms/README.md`, §5.13, the locator "Zagier [Z07], §2, pp.6–8"

In [Z07] the section numbered 2 of Part I is on functional equations of `Li₂` and occupies printed pp.8–10; the Bloch–Wigner function is introduced in §3, from printed p.10 (Z07 lines 249, 391–392: the running heads "8" and "10" and the heading of §3). The pages 6–8 are positions in the file, where the printed pages are 8–10. PolylogarithmFunctions §5.4 cites the same material as "[Z07] Part I §3, p. 10". The citation was already on `main` and the change does not alter it; a separate pull request could correct it to Part I, §3, pp.10–11.

## N01 — In §5.13a the label `**Check.**` is glued to the list above it

Line 1229 follows the last API bullet with no blank line, so the label renders as a continuation of that bullet. A blank line before it separates them.

## N02 — §5.13's ℙ¹ Check uses §3.3, and the layer's Dependencies do not name the new supplier section

The Check on `t` and `t−a` (line 1210) computes "unsigned exterior residues", the map of §3.3, which the *Needs:* line of §5.13 no longer lists; "§3.3 (used by the Checks only)" would record it. The Dependencies paragraph of Layer 5 (line 1460) does not name K2SymbolsBrauer §9.5, which §5.13 now needs.

## N03 — Untouched text: `TauCetiRoadmap/Polylogarithms/README.md`, §3.9 and the supplier contracts

Two notes of the previous review stand as they were: the first Check of §3.9 relies on §3.4, which its *Needs:* line (line 508) does not list; and the five Mathlib declarations that line names are absent from "From Mathlib and Tau Ceti" (line 1543).

## Previous findings

The previous review (of another pull request, at `e68a414`) had no finding and no small correction. Its two format notes, both on §3.9, lie in text this change does not touch and are not repaired; they are carried as N03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.13 tame convention `tameₓ(π,u)=u(x)⁻¹` against K2SymbolsBrauer §9.2/§9.5 | `f=π,g=u`; ℚ at 5, `{5,2}` | README formula: `(−1)⁰·1⁰/u¹=u⁻¹`; supplier: `∂{t,u}=ū⁻¹`, `{5,2}↦2⁻¹=3` in `𝔽₅ˣ` | same convention, sign included | none |
| §5.13 current equation `d[η(f,g)]=2πΣ log|tameₓ|δₓ` | punctured disk `f=z,g=c`; `ℙ¹∖{0,∞}` | `η=−log|c|darg z`, `d=−2π log|c|δ₀`; `2π log|c⁻¹|=−2π log|c|`; on `𝔾ₘ` closed, period `−2π log|c|` | holds; the open and the proper reading differ | R01 |
| §5.13 curveEtaRegulator on the kernel of the rational tame residue | `ℂˣ⊗ℚ`; nodal cubic; `{z,c}` on `ℙ¹` | `log|·|` kills roots of unity only, so it factors through `ℂˣ⊗ℚ`; node: no valuation; on `ℙ¹` residue `−2π log|c|≠0`, class ramified | well defined once `X` is fixed | R01 |
| §5.13 Steinberg identity against PolylogarithmFunctions §5.4 | `z=i`, `v=1` | supplier: `dD(i)[1]=−log√2·Im(1/i)=(log 2)/2`; `η(z,1−z)[v]=log|z|Im(−v/(1−z))−log|1−z|Im(v/z)`, same value | agree | none |
| §5.13 Check on `ℙ¹`, `f=t`, `g=t−a` | points `0,a,∞` | exterior residues `−a, a⁻¹, 1`, product `−1`; tame symbols `−a⁻¹, a, −1`, product `1` | Check true; uses §3.3 | N02 |
| §5.13a new paragraph: exterior residue is the inverse convention, sign omitted | `t∧u`; `t∧t` | §3.3: `res(t∧u)=ū`, `tame(t,u)=ū⁻¹`; `res(t∧t)=0`, `tame(t,t)=−1`, torsion, dies in `⊗ℚ` | true; inverse maps have the same kernel | C01 |
| §5.13a new paragraph: unramified classes in degree two | `Γ(X,2)` with the cone grading | degrees 1, 2, 3: `B₂(F)`, `Λ²Fˣ`, `⊕k(x)ˣ`; `H¹` of the shifted target is 0, so `H²Γ(X,2)=ker(K₂ᴹ(F)_ℚ→⊕k(x)ˣ_ℚ)` | true | none |
| §5.13a Check: fibre of a zero residue map | residue `=0` | cone of zero map splits: `Γ(F,n)⊕(⊕Γ(k(x),n−1)[−1])[−1]`; kernel alone is `Γ(F,n)` | true (moved unchanged) | none |
| Record: §5.13 on `main` against the head | every sentence and bullet of the old section | curve-complex paragraph, its two API bullets and its Check stand in §5.13a word for word; the residue-convention sentence restated there; eta text stays under 5.13 | nothing removed; id 5.13 keeps its eta subject | C03 |
| *Needs:* lines of §§5.15, 5.17, 5.18 | `§§5.13–5.14` → `§§5.13, 5.13a and 5.14`; `§§5.13–5.17` → `§§5.13, 5.13a, 5.14–5.17` | both sections resolve; no need of §5.13a on §5.13; section check: 0 findings | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.13 | K2SymbolsBrauer §9.5 | yes, on `main` | yes: the homomorphism `K₂ᴹ(F)→kˣ` with value `tameSymbol v f g`, `∂{t,u}=ū⁻¹` by §9.2 | new citation; the supplier's README does not cite Polylogarithms, so no cycle |
| §5.13 | PolylogarithmFunctions §5.4 and `PolylogarithmFunctions.blochWigner_fiveTerm` | yes; the theorem is in its `Suggested.lean` | yes: `dD=η(z,1−z)` off `{0,1}` | unchanged citation in a changed section |
| §5.13 | MotivicEtaleKTheory §§7.1–7.4 | yes (7.1–7.4 are headings) | yes: Deligne Chern character, identification on K-groups, multiplicativity, logarithm witness | unchanged citation |
| §5.15 | `PolylogarithmFunctions.blochWigner_fiveTerm` | yes | yes | only the internal ids of the line changed |
| §5.15 | K3BlochGroups Layer 4 | yes, on `main` ("Configuration homology and the Suslin sequence") | yes: §4.20 gives `0→T̃(F)→K₃^ind(F)→B(F)→0` for infinite F and the rational isomorphism `K₃^ind(F)⊗ℚ≃B(F)⊗ℚ` | unchanged citation in untouched text; a whole layer is cited where §4.20 is what is used |
| §5.15 | BorelRegulators §2.3 | yes, on `main` ("Real isomorphism and functoriality") | yes: `r_Bo,ℚ` is injective and its integral kernel is torsion, with the restriction and transfer squares | unchanged citation in untouched text |
| §5.15 | K2SymbolsBrauer §§10.9, 10.12, 10.23, 10.24 and 10.29–10.30 | yes, on `main` (all six are headings or bold labels) | yes: `N∘res=d`, base change of the simple transfer, the splitting-field sum `res N=[E:F]_insep Σσ_*`, Kato's well-defined norm, Suslin and Weil reciprocity | unchanged citation in untouched text |
| §5.17 | PolylogarithmFunctions §4.5 | yes ("The real differential in every weight") | yes | only the internal ids of the line changed |

- Source locators checked against the text: 7. G04 §6.1, (75), p.52 (G04 lines 2266–2292); G04 (85), p.57 (line 2551); G04 Theorem 6.5 p.54, Proposition 6.6 p.55, Proposition 6.8 p.57 (lines 2392, 2422, 2531); D96 §2, printed pp.5–7 with Theorem 2.1 (D96 lines 239–306, file pages 6–8); Z07 §2 pp.6–8 does not hold (C04).
- Cross-roadmap citations resolved: 8 (table above); citing roadmaps read: KatoEulerSystems (10 citations of §5.13, all of the eta form, the current equation or curveEtaRegulator_beilinson) and MotivicEtaleKTheory (its consumer line for §§5.13 and 5.17).
- Library declarations opened at the pin: none; the change names none and `Suggested.lean` is unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` gives 8 `sorry` warnings and nothing else.
- Files changed outside the folder: none. `metadata.toml` has `core = true`.
- Pull request text: title and both bullets hold at the head; what they leave out is C02.
- Overlaps: one other open pull request changes this folder (references only) and merges cleanly with this one; no id this README cites is dropped, none this pull request drops is cited.

Overlap check: read ZagierConjecturePolylogarithms, MotivicEtaleKTheory and BorelRegulators (all on main), and K2SymbolsBrauer for the new citation. Tame symbols: owner K2SymbolsBrauer Layer 9, now cited by §5.13 instead of restated. The eta form, its regulator and the curve complexes: owner Polylogarithms §§5.13 and 5.13a; PolylogarithmFunctions §5.4 owns only the one-variable identity `dD=η(z,1−z)`. Nothing has two owners.

Source independence: changed passages only; 3 passages compared with 2 sources (the new paragraph of §5.13a and the reworded tame-symbol and regulator sentences of §5.13, against G04 §6.1 and D96 §2), none shared; largest share G95 as in the previous review; arrangement not compared, since no layer is added, removed or reordered.

Research link: §§5.13 and 5.13a state the weight-two regulator on curves and the curve complexes `Γ(X,n)` of Goncharov (2005, §6; 1996, §2), which Kato's Euler system (KatoEulerSystems) uses for the regulator of Beilinson elements; the roadmap's headline is Goncharov's weight-three theorem (1995). Rests on the README and G04 §6.

Scope: mainstream mathematics — the change adds no target and no source. Headline sources: Goncharov, Advances in Mathematics 114 (1995); Zagier, in Arithmetic Algebraic Geometry, Birkhäuser (1991); Goncharov, J. Amer. Math. Soc. 18 (2005); venues verified from Crossref metadata. No cited work is the pull request author's.

## Not verifiable

- Nekovář [NEK] §7.3–7.4 and Schneider [SCH] §4, p.28, cited in §5.13 for the Chern comparison: recorded as uncertified, no text to read; the sentences citing them are unchanged.

## Source issues

- none

## For the human reviewers

- none
