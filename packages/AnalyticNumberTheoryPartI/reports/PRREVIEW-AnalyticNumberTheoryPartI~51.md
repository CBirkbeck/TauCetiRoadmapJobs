# Review of AnalyticNumberTheoryPartI (pull request #6696 at 7ef63cc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `2eed295`. I checked the four edits the head keeps: the source lines of §0.6 and §0.18, the sign of the norm power in §2.3a's bullet on algebraic characters, and the reference entries [99] and [117]. I read them against Bombieri's text, the arXiv text of Bennett–Siksek, LFunctions Layer 6 on `main`, and the build. The sign correction in §2.3a is right, the locators say what they are cited for, and both findings of the previous review are repaired, because the five sections they concerned are no longer in this part. Accepted, with one small correction (the description still describes those five sections) and one format note on untouched text; nothing is left for a human to decide beyond one unread book.

## C01 — The description still announces five sections, a Lean statement and dropped effectivity that this head does not contain, and does not mention the §2.3a correction

A reader of the description expects §§1.4e, 1.6a, 1.7a, 1.7b and 2.42a and `deuring_heilbronn_repulsion` in this folder. The head adds no heading and no declaration here: `Suggested.lean` is unchanged, and the README changes by nine lines. The sentences the head contradicts are:

- "AnalyticNumberTheoryPartI, 5 sections. The character prime-number estimate with the exceptional-zero term (§1.4e). …" (the whole bullet);
- "§§1.4e, 1.7a and 1.7b leave out the effectivity of the constants, which the sources prove.";
- the title's "in three roadmaps" and the opening "added to three general roadmaps", if they count this roadmap among the three.

The one change of substance to text on `main` is not stated: in §2.3a (line 1283), `χ₀=χ₀,u|·|^σ` becomes `χ₀,u|·|^(−σ)`. AutomorphicPadicLFunctionsPartII and ModularIwasawaMainConjecturesPartII cite that section for algebraic Hecke characters.

Text that would be right for the bullet: "AnalyticNumberTheoryPartI adds no section. It corrects the sign of the norm power in §2.3a's idelic form of an algebraic Hecke character, `χ₀=χ₀,u|·|^(−σ)`, so that it matches the ideal-side shift of LFunctions Layer 6; it cites Bombieri [99] and Iwaniec–Kowalski [117] by number in §§0.6 and 0.18 and adds [117] to the references. The sections §§1.4e, 1.6a, 1.7a, 1.7b and 2.42a of #3027 are not in this part: RieszSumsOverPrimesAndExceptionalZeros and RiemannHypothesisStatementsAndConsequences own those statements on `main`." The effectivity sentence then loses "§§1.4e, 1.7a and 1.7b leave out …".

## N01 — Untouched text: README, §0.7 *Needs* line (line 165) names ImaginaryQuadraticClassNumber's class-number section "§2.2", while lines 159, 185 and 1340 call it "H2.2"

One label throughout would spare the reader the detour. This is carried over from the previous review; the change does not touch it.

## Previous findings

- R01 (§§1.4e and 1.7a, with `deuring_heilbronn_repulsion`, restate RieszSumsOverPrimesAndExceptionalZeros): repaired. The head has no heading 1.4e, 1.7a or 1.7b, and `Suggested.lean` has no `deuring_heilbronn_repulsion`; the Scope paragraph is `main`'s.
- R02 (§§1.6a and 2.42a restate RiemannHypothesisStatementsAndConsequences §§9.4–9.5 and declarations the pinned Tau Ceti proves): repaired. Neither section is in the head.
- C01 (the §0.1 sentence on the source of effectivity): repaired; §0.1 is `main`'s text.
- C02 (§1.7a(ii)'s two unstated inputs) and C04 (§1.6a's Davenport citation without a locator): moot, the sections are gone.
- C03 (the description does not mention the §2.3a sign correction): not repaired; it is part of C01 above.
- N01 ([117] omits Theorem 5.28): repaired. The head cites only Theorems 5.26 (line 150) and 5.27 (line 481), which the entry lists.
- N02 (H2.2 against §2.2): not repaired, untouched text; N01 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.3a, `χ₀=χ₀,u‖·‖^(−σ)` against the ideal character `χ(𝔭_v)=ω_v(ϖ_v)` | prime `𝔭`, `‖ϖ‖=N𝔭^(−1)` | head: `χ₀(𝔭)=χ₀,u(𝔭)N𝔭^σ`, `L(s,χ₀)=L(s−σ,χ₀,u)`; old sign: `N𝔭^(−σ)`, `L(s+σ,χ₀,u)` | head matches `Λ_H(χ₀,u,s+t−σ)` |
| B | §2.3a, same bullet against the twist bullet `Λ_H(ω‖·‖^u,s)=A^(−u/2)Λ_H(ω,s+u)` | `u=−σ` | `Λ_H(χ₀,s)=A^(σ/2)Λ_H(χ₀,u,s−σ)`; old sign `u=σ` gives `s+σ` | the two bullets now agree |
| C | §2.3a against LFunctions Layer 6 | `N^m` over `ℚ` | LFunctions: `N^m=‖·‖^(−m)`, ideal-side shift `m`, `ζ(s−m)`; head: `χ₀,u=1`, `σ=m`, `Λ_H(1,s+t−m)` | agree |
| D | §2.3a Check, `Λ_H(‖·‖^(it),s)=|D_K|^(−it/2)Λ_H(1,s+it)` | local factor at `v` | `(1−Nv^(−it)Nv^(−s))⁻¹=L_v(s+it,1)` | consistent with rows A–B |
| E | §0.6 `landau_page_bounded_height`, Checks | `T=3`; `s=1`; trivial zeros | `(log 3)/2=0.549`; `(γ−log 4π)/2=(0.5772−2.5310)/2=−0.977`; `β≤0≤1−c/log 2` iff `c≤log 2` | Checks true |
| F | §0.6 against [99] §6 p. 39 | Lemme de Landau–Page | primitive `χ` of modulus `q≤T`, `|t|≤T`, width `c₁/log T`, at most one real simple exception, constants effective | the classical form the section says follows |
| G | §0.18 `character_psi_le`, first Check | `N=3` | `(log 3)^4=1.0986^4=1.4567`; `2/1.4567=1.373<1.38`; `√(log X)+log N≥log N` so `e^(−c_LS log X/log N)≤e^(−c log X/(√log X+log N))` for `c≤c_LS` | true |
| H | §0.18 against [47] Theorem 5, (26) | primitive `χ`, conductor `N` | source: `δ_χX−X^β/β+O(X exp(−c log X/(√log X+log N))(log N)^4)`, `c` effective; README: same error, exceptional term removed by §0.34 | as cited |
| I | §1.10's source line against [99] | Théorème 13 | least prime `≤k^(C₀)` for every `k≥2`, `C₀` effectively computable, printed p. 39 | as cited |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3a, changed bullet | LFunctions Layer 6, ideal-side shift | yes, on `main` (Convention 10 and §6.3) | yes: `χ=χ_u N^σ` on ideals, `N^m=‖·‖^(−m)`, completion recentred at `s−σ` | rows A–C |
| §2.3a, changed bullet | LFunctions Layer 5, primitive completion and `eulerCorrection` | yes, on `main` | yes: `RayClassCharacter.eulerCorrection` and the primitive completed series | untouched part of the line |

- Change: 9 lines, all in `README.md` (5 insertions, 4 deletions); no heading and no Lean declaration added, removed or restated; 4 layers at the merge base, all kept with their titles. No file outside the pull request's five roadmap folders changes.
- Source locators checked against the text: 5. `bombieri1987` lines 1173–1202: §6, Théorème de Linnik and Lemme de Landau–Page on the page whose foot reads 39 (the scan numbers the theorem 15; Théorème 12 precedes it and Théorème 14 follows on p. 40, so it is 13). `bennettsiksek2020` lines 771–783 (Proposition 7.1 "combines Theorems 5.26 and 5.28" of Iwaniec–Kowalski) and 793–807 (Theorem 5, (26), "is Theorem 5.27").
- Seeded sample: of the fifteen targets only §2.3a lies in changed or affected text; its changed bullet is rows A–D. Its source line (Neukirch [98], Chapter VII §§6–8) is untouched and unread.
- Cross-roadmap citations resolved: 2 (the table above), against LFunctions on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`. The elaborated types of `landau_page_bounded_height` and `character_psi_le` agree with §§0.6 and 0.18 (`2≤T`, `q≤T`, primitive, `|Im ρ|≤T`; primitive, `χ≠1`, threshold `X₀`).
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is about form and is not raised. Dependency check: `depcheck: 38 roadmaps, 138 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Other open pull requests on this folder: #3027 conflicts in this README (it carries the five sections held back); the description states the order (this part first, then `main` merged into #3027). #5417 and #6714 merge cleanly. No id is dropped on either side.

Downstream use: §2.3a's completion of an algebraic character, 3 clauses: unitary part `χ₀,u` → Tau Ceti's `HeckeCharacter` unitary part through LFunctions Layer 6; shift `σ` → LFunctions Layer 6 `idealShift`; completion `Λ_H(χ₀,u,s+t−σ)` → §2.3a `heckeContinuation`. The consumers (AutomorphicPadicLFunctionsPartII line 744, ModularIwasawaMainConjecturesPartII line 939) use the completion and the ideal-side convention, which the correction leaves unchanged.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, ExplicitNumberFields; nothing shared by the change (it adds no statement; the estimate with the exceptional term and the repulsion stay with RieszSumsOverPrimesAndExceptionalZeros 1.4g and 1.7b, as on `main`).

Source independence: changed passages only; 4 passages (the source lines of §§0.6 and 0.18, the §2.3a bullet, the [99] entry) compared with 2 sources (`bombieri1987`, `bennettsiksek2020`), none shared: the changed lines are locators and one formula. Largest share in the changed text: Bombieri [99], 2 of 5 locators. Contents not compared: no layer is added, removed or reordered. Iwaniec–Kowalski [117] could not be read.

Research link: §§0.6 and 0.18 are the Landau–Page theorem and the character prime-number estimate in the forms Bennett–Siksek (2020) use, strengthened by the exclusion of Landau–Siegel zeros of [109]; §2.3a is Hecke's continuation for idele-class characters (Neukirch, Chapter VII), consumed by the roadmaps on automorphic and p-adic L-functions. Rests on the README and `bennettsiksek2020`.

## Not verifiable

- Iwaniec–Kowalski [117], Theorems 5.26 and 5.27: an AMS book, no legal text held. The arXiv text of [47] attributes the exceptional-zero region to 5.26 (with 5.28) and the character estimate to 5.27, as the README does.
- [47], printed pages 374 and 386 of the Annals version: only the arXiv text was read (Theorem 5, (26), is there as cited); the page numbers are untouched text.
- Neukirch [98], Chapter VII §§6–8 and (8.5), the source line of §2.3a: a Springer book, not held; untouched text.

## Source issues

- none

## For the human reviewers

- Not tested: Iwaniec–Kowalski [117], the one source this change adds to the references, is cited by theorem number with no text held (README line 3594); its two locators rest on Bennett–Siksek's attribution.
