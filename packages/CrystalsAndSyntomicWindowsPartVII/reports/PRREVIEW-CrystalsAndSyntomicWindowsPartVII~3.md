# Review of CrystalsAndSyntomicWindowsPartVII (pull request #9849 at 8baeff7)
**Verdict:** accepted

**Summary.** Possibly out of scope: the headline 2.8(a), Lang's theorem on congruence levels, is carried neither by the OpenAI development nor by a refereed source the README cites. Accepted: the one finding of the previous review is repaired, since the needs lines of 3.4 and 3.7 now name AbelianDualityAndLiftingPartII without ids that read as this roadmap's own, the dependency check takes the supplier from those lines, and Layer 3's Dependencies give the ids with their section signs. The 33 changed lines change no statement; there is no small correction and one format note, not blocking. Whether 2.8(a) is in scope is left to a human.

## N01 — The needs lines of 3.4 and 3.7 name AbelianDualityAndLiftingPartII by subject only

This is the one form that passes while that roadmap has no text in the repository (signed ids on those lines are reported as unresolved). Once AbelianDualityAndLiftingPartII is open as a pull request, the lines would read `AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5` (3.4, lines 978–979) and `AbelianDualityAndLiftingPartII §§1.2 and 3.5` (3.7, lines 1208–1210), and the exception in the Conventions (lines 136–138) would go.

## Previous findings

- R01 — repaired: needs lines of 3.4 and 3.7 read "the sections of AbelianDualityAndLiftingPartII on … that the Dependencies of this layer list"; Dependencies read `AbelianDualityAndLiftingPartII §1.1`, `§1.2`, `§3.5`; the Conventions describe exactly this.
- C01 — not repaired, and not repairable at this head: lines 676 and 828 still cite "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle …)"; `§1.13` on a needs line is reported unresolved until NeronModelsAndHeights is on main. Not raised again.
- C02 — repaired: the description and the Scope section (lines 1306–1308) now say "FunctionFieldLeadingTerms §1.27 cites 1.10 for the notion (its clause (a)) and for the theorem (its clause (b) …)".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 3.4, 3.7 supplier edge (changed needs lines) | merge order with AbelianDualityAndLiftingPartII moved after this roadmap; the order as it is | probe order: one upward edge to AbelianDualityAndLiftingPartII, read at lines 976, 1205, 1249, 1462; real order: 0 problems | edge read from the needs lines | none |
| 3.4(b) fleet ring, citing AbelianDualityAndLiftingPartII §1.1(a) | `A = ℤ[T, T⁻¹]`, `C = ℤ`; `Σ pⁿTⁿ`; `Σ pⁿT^(n²)`; `A = K(W^I)` | `s = {T}`: `Tⁿ` is a product of `n ≤ n + 1` elements, sum exists in `A†`; degree `n²` exceeds `c(n + 1)` for every finite `s`, no sum; definition asks no finite type of `A` | cited clause states what 3.4 uses | none |
| Layer 3 opening, model over `GW → 𝔽_p[T, T⁻¹]`, citing §3.5(e) | fields of a model at `R = GW`, `k = 𝔽_p[T, T⁻¹]` | `GW/p ≅ 𝔽_p[T, T⁻¹]` by §1.1(a)(ii); `k` is a localisation of `𝔽_p[T]`, a principal ideal domain; `p` a nonzerodivisor of `GW ⊆ ℤ_p⟨T, T⁻¹⟩` | the side conditions of a model hold | none |
| Scope sentence on 1.10 and FunctionFieldLeadingTerms §1.27 | that roadmap's open head 8ed44a0, 1.27(a), (b) | (a): "a family over `w` in the sense of CrystalsAndSyntomicWindowsPartVII §1.10"; (b): existence, uniqueness and duality "is the theorem of … §1.10" | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `01b9836`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | CrystalsAndSyntomicWindows §1.1 | open head aac8f86 | yes | (c), (h), (j), (l) |
| 3.4 | CrystalsAndSyntomicWindows §1.2 | open head aac8f86 | yes | (a) |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head 50f0c0d | yes | (e) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head bf1adea | yes | (a), (f) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head bf1adea | yes | (a) |
| 3.4 | AbelianDualityAndLiftingPartII (weak completions, universal vector extensions, models; §§1.1, 1.2, 3.5 in the Dependencies) | design on the board only | yes | (a) weak completion over a subring, any ring; 1.2(c); 3.5(e) |
| 3.7 | CrystalsAndSyntomicWindows §1.1 | open head aac8f86 | yes | (i), (k) |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head 50f0c0d | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head bf1adea | yes | (g) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head bf1adea | yes | (f) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head bf1adea | yes | (a), (c) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | open head bf1adea | yes | `tail(n, j)` |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.7 | open head bf1adea | yes | (a) |
| 3.7 | AbelianDualityAndLiftingPartII (universal vector extensions, models; §§1.2, 3.5 in the Dependencies) | design on the board only | yes | 1.2(c), 3.5(e) |

- Source locators checked: none in the changed passages (no locator added or changed); the seeded sample meets the change only on the needs lines of 3.4 and 3.7.
- Library declarations opened: none needed; the change touches no Lean statement.
- Cross-roadmap citations resolved: 14 rows above, the seven open heads being those the previous review read except AbelianDualityAndLifting (now 323d26a, not cited by the changed lines); FunctionFieldLeadingTerms §1.27 read at 8ed44a0; AbelianDualityAndLiftingPartII §§1.1(a), 1.2(c), 3.5(e) read in its design on the board.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`. Needs check rerun: `sections: 0 finding(s)`, seven suppliers read at their open heads.
- Elaboration: `Suggested.lean` gives only the `sorry` warning (line 92); the file is unchanged since `01b9836`.
- Outside the folder: nothing changed since `01b9836`; the supplier addition §2.11 stands as reviewed.
- Filed text: one paragraph of Conventions, two needs lines, one Dependencies paragraph and one Scope sentence compared (board issue 45407); departures: none. The citations of AbelianDualityAndLiftingPartII keep their roadmap and sections.
- Pull request's text: read against this head; its sentences on AbelianDualityAndLiftingPartII, §1.13, §2.11 and FunctionFieldLeadingTerms §1.27 agree with the README, and "the dependency check reads the supplier from the needs lines" is confirmed by the probe above.

Overlap check: read FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows, NeronModelsAndHeights and FunctionFieldLeadingTerms (no roadmap on main is in the other two lists). Families over a window: this roadmap owns, FunctionFieldLeadingTerms §1.27 cites 1.10. Deep conditions, cells and disks: this roadmap owns, FunctionFieldLeadingTermsPartII cites. Congruence subgroups over `Spec K`: CrystalsAndSyntomicWindowsPartIII owns, cited. Conditions, probes and `Tail`: CrystalsAndSyntomicWindowsPartVI owns, cited. `ℓ`, the Lang property, `L_f`: CrystalsAndSyntomicWindows owns, cited. The Lie bundle of a smooth group scheme: NeronModelsAndHeights adds it as NeronModelsAndSemistableAbelianVarieties §1.13, cited.

Source independence: changed passages only: 4 passages (the Conventions sentence, the two needs lines, the Scope sentence) compared with 2 sources (OAI26lib, OAI26TCD), none shared, as they are bookkeeping with no counterpart in a source; largest share OAI26lib, 41 of 45 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: 3.7(e) is the tail hypothesis of the syntomic window comparison used by the OpenAI collection's formal proof of the function-field Birch–Swinnerton-Dyer input (OAI26lib, closed term `Depth.TailPackage.functionBSD`; README Summary). 2.3(e) and 2.8(a) are forms of Lang's theorem (Lang, 1956, as OAI26TCD §13.2.2 cites it).

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the headline 2.8(a) only (Lang's theorem on congruence levels, the statement of `level_lang`). Deep tails, cells and disks are carried by OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), which decision 1 covers. The README says no declaration there carries 2.8(a) and cites no refereed source stating it; Lang, Amer. J. Math. 78 (1956), read only in OAI26TCD's reference list, treats algebraic groups over a finite field. Field: arithmetic algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- AbelianDualityAndLiftingPartII exists only as a design on the board, so its ids §§1.1, 1.2 and 3.5 may change before it opens as a pull request, and no check reads them until then.

## Source issues

- none

## For the human reviewers

- Scope: 2.8(a), Lang's theorem on congruence levels and the one headline stated in `Suggested.lean`, is not carried by OAI26lib (README Conventions, lines 118–121) and the README cites no refereed source stating it.
- Scope: 3.9 and the supplier section §2.11 are likewise marked "this roadmap's own" in the Conventions (lines 119–121); §2.11 generalises Tau Ceti's affine `congruenceQuotientEquiv`, and no source is cited for either.
