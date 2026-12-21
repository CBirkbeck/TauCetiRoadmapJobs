# Review of Polylogarithms (pull request #7287 at 723fdc8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `30b92e5`: accepted, with no finding. The one finding of the previous review is repaired: §5.13 now fixes the curve, the points at which residues are taken and the target cohomology, and the open-curve case rests on Kato's §2.10, which was read at its locator. There are three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The pull request conflicts with the open pull request that rewrites the reference entries, and no order is stated

The new entry **[Kato04]** stands directly above the entries [NEK] and [SCH] in the references. Pull request #2772, which is open, rewrites exactly those two entries (it removes their links), and a trial merge of the two heads gives a content conflict in `TauCetiRoadmap/Polylogarithms/README.md`. Whichever merges second has to be rebased. One sentence in the description saying which goes first would do; the conflict is confined to those three adjacent lines.

## C02 — The ℙ¹ Check lost its closing caution when it was split

On `main` the Check on `f=t`, `g=t−a` ended with the sentence that the rational chain identity must not be presented as the unsigned integral Weil reciprocity theorem. The values are all kept (the tame symbols `(−a)⁻¹, a, −1` in §5.13, the exterior residues `−a, a⁻¹, 1` in the first Check of §5.13a; both recomputed below), but neither half now says what the product `−1` is there to warn against. The sentence would fit at the end of the §5.13a Check, where the unsigned product now stands.

## C03 — The description does not mention the new reference or the corrected Zagier locator

The description's three bullets hold at this head. It leaves unstated that the change adds a source, Kato [Kato04] (Astérisque 295), cited in §5.13 for the regulator on open curves, and that the Zagier locator of §5.13 changes from "§2, pp.6–8" to "Part I, §3, pp.10–11". A fourth bullet would do: "Add Kato's §2.10 as the source of the open-curve regulator and correct the Zagier locator of §5.13."

## N01 — Untouched text: `TauCetiRoadmap/Polylogarithms/README.md`, §3.9 and the supplier contracts

Carried from the previous review: the first Check of §3.9 relies on §3.4, which its *Needs:* line does not list, and the five Mathlib declarations that line names are absent from "From Mathlib and Tau Ceti".

## Previous findings

- R01 — repaired: "Let `X/k` be a smooth geometrically integral algebraic curve with an embedding `k ↪ ℂ`, and let `F=k(X)`"; regulator "from the kernel of `K₂ᴹ(F)⊗ℚ → ⊕_(x∈X⁽¹⁾) k(x)ˣ⊗ℚ` to `H¹_dR(X(ℂ),ℝ)`"; comparison for proper `X` and for two units on an open curve.
- C01 — repaired: "*Needs:* §§3.3 and 5.13." closes the weight-two comparison paragraph of §5.13a; §5.13 does not need §5.13a, so no cycle.
- C02 — repaired: the description's third bullet names K2SymbolsBrauer §9.5, the tame kernel on rational Milnor `K₂` and the new heading.
- C03 — repaired: the old heading anchor stands on its own line before the heading of §5.13.
- C04 — repaired: "Zagier [Z07], Part I, §3, pp.10–11".
- N01 — repaired: a blank line now separates the label, which reads "**Checks.**".
- N02 — repaired: the exterior residues of the ℙ¹ example moved to a Check of §5.13a, which needs §3.3; the layer's Dependencies name K2SymbolsBrauer §9.5.
- N03 — not repaired: §3.9 and the supplier contracts are untouched; carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.13 curveEtaRegulator: kernel of `K₂ᴹ(F)⊗ℚ → ⊕_(x∈X⁽¹⁾) k(x)ˣ⊗ℚ` to `H¹_dR(X(ℂ),ℝ)` | `{z,c}`, `|c|≠1`, on `𝔾ₘ` and on `ℙ¹`; Steinberg `{f,1−f}`; `{f,−f}` | `𝔾ₘ`: no residue on `X`, period `−2π log|c|≠0`; `ℙ¹`: residue `c⁻¹` at 0, not in kernel; `η(f,1−f)=d(D∘f)`, `D∘f` continuous; `η(f,−f)=0` | well defined, open and proper cases now told apart | none |
| §5.13 residues at closed points of `X` against the sum over `X(ℂ)` | closed point `x`, complex point `y` over it | tame at `y` is the image of tame at `x` under `k(x)↪ℂ`; torsion in `k(x)ˣ` has `log|·|=0` | kernel over `k` gives a closed current on `X(ℂ)` | none |
| §5.13 current equation, sum over `x∈X(ℂ)` | punctured disk, `f=z`, `g=c` | `η=−log|c| darg z`, `d=−2π log|c| δ₀`; `2π log|tame₀(z,c)|=2π log|c⁻¹|` | equal | none |
| §5.13 Check on `ℙ¹`, `f=t`, `g=t−a` | `0, a, ∞` with `π=1/t` at ∞ | `1/g(0)=(−a)⁻¹`; `f(a)=a`; at ∞ `v=−1,−1`, `u_f=1`, `u_g→1`, value `(−1)·1=−1`; product `1` | Check true | none |
| §5.13a first Check: unsigned exterior residues | same points, §3.3 convention `res(π∧u)=ū` | `−a`; `−(t−a)∧t ↦ a⁻¹`; at ∞ `π⁻¹∧π⁻¹u=−π∧u ↦ 1`; product `−1` | Check true | C02 |
| §5.13 Beilinson comparison for two units on a smooth open curve | MotivicEtaleKTheory §7.3 hypotheses | supplier: `X,Y` smooth quasi-projective over `k`, `r_D(α×β)=r_D(α)×r_D(β)`; an open curve is covered | supplied | none |
| Kato [Kato04], §2.10, p.130 | text at the locator | printed p.130 (running head "130 K. KATO"): `Y` a smooth algebraic curve over ℂ, regulator `K₂(Y)→H¹(Y(ℂ),ℝ·i)` from `log|f|·dlog(g/|g|)−log|g|·dlog(f/|f|)`, via the tame-symbol sequence | supports the open-curve statement; Kato's form is `iη` | none |

The rows of the previous review for untouched statements stand as in that review, of `30b92e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.13 | K2SymbolsBrauer §9.5 | yes, on `main` | yes: the homomorphism `K₂ᴹ(F)→kˣ` with value the tame symbol of a discrete valuation | unchanged citation |
| §5.13 | PolylogarithmFunctions §5.4 and `PolylogarithmFunctions.blochWigner_fiveTerm` | yes, on `main` | yes: the Bloch–Wigner one-form | unchanged citation |
| §5.13 | MotivicEtaleKTheory §§7.1–7.4 | yes, on `main` (four headings) | yes: §7.3 is stated for smooth quasi-projective varieties, so it covers the open-curve product symbol the change adds | unchanged citation, new use |
| §5.12 | MotivicEtaleKTheory §§1.1–1.4, 2.1–2.4, 6.1–6.3 and 7.1–7.4 | yes, on `main` (fourteen headings) | yes: §§1.1–1.4 give the cubical cycle complexes and their restriction fibers, §§2.1–2.4 the rational Chern character, §§6.1–6.3 the regulator to `D_log` with supports, §§7.1–7.4 the Deligne character; the pair-fiber sign that §5.12 negates is in its Conventions | unchanged citation, in a section the change does not touch |

- Source locators checked against the text: 2. Kato04 §2.10, p.130 (Kato04 lines 547–579); Z07 Part I §3, pp.10–11 (as the previous review read it, Z07 lines 391–392).
- Cross-roadmap citations resolved: 4 (table above). KatoEulerSystems on `main` cites §5.13 for the closed form, the current equation and curveEtaRegulator_beilinson on units of an open curve, and cites the same Kato locator; the head now states that case.
- Library declarations opened at the pin: none; the change names none and `Suggested.lean` is unchanged.
- Automatic checks: dependency check `depcheck: 55 roadmaps, 202 edges, 0 problem(s)`; section check `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`; citation signs: 0 problems.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` gives 8 `sorry` warnings and nothing else.
- Fingerprint record: §5.13 `strengthened` is right (the regulator and its comparison now cover open curves); the 17 `editorial` units change only through the layer's Dependencies sentence, the kept anchor line, or the ids on the *Needs:* lines of §§5.15, 5.17, 5.18.
- Files changed outside the folder: none. `metadata.toml` has `core = true`. The head merges cleanly with `main`.
- Pull request text: title and three bullets hold at the head; what they leave out is C03.

Overlap check: read ZagierConjecturePolylogarithms, MotivicEtaleKTheory and BorelRegulators (all on main), and K2SymbolsBrauer and KatoEulerSystems for §5.13. Tame symbols: owner K2SymbolsBrauer Layer 9, cited. The eta form and its regulator, open curves included: owner Polylogarithms §5.13, cited by KatoEulerSystems. Nothing has two owners.

Source independence: changed passages only; 3 passages compared with 2 sources (the opening sentence and the regulator sentence of §5.13 and the open-curve comparison sentence, against Kato04 §2.10 and G04 §6.1), none shared; largest share G95 as in the previous review; arrangement not compared, since no layer is added, removed or reordered.

Research link: §§5.13 and 5.13a state the weight-two regulator on curves and the curve complexes `Γ(X,n)` of Goncharov (2005, §6; 1996, §2), which Kato's Euler system (Kato 2004, §2.10; KatoEulerSystems) uses for the regulator of Beilinson elements; the roadmap's headline is Goncharov's weight-three theorem (1995). Rests on the README, G04 §6 and Kato04 §2.10.

Scope: mainstream mathematics — the change adds no target; its one new source is Kato, Astérisque 295 (Société Mathématique de France, 2004), venue read from the text's running heads. Headline sources as before: Goncharov, Advances in Mathematics 114 (1995); Zagier, Birkhäuser (1991); Goncharov, J. Amer. Math. Soc. 18 (2005). No cited work is the pull request author's.

## Not verifiable

- Nekovář [NEK] §7.3–7.4 and Schneider [SCH] §4, p.28, cited in §5.13 for the Chern comparison: recorded as uncertified, no text to read; the citations are unchanged.

Automatic checks set aside as false positives: the scan for anchor tags flags the line that keeps the old heading anchor of §5.13; it is the kept anchor of a renamed heading, which the previous review asked for, although no roadmap links to it yet.

## Source issues

- none

## For the human reviewers

- none
