# Review of PrismaticCohomology (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the change against `main`: 80 changed lines since `84083f4`, of which the pull request's own are two citation strings in the README (the *Needs:* line of §2.24 and its supplier row); the rest came in with a merge of `main`. The two lines now cite the two units of AInfCohomology §AI.7.2 by their titles in place of Lean-style names declared nowhere, which repairs the earlier small correction; both units exist at this head and state what §2.24 uses. Accepted with one small correction, not blocking, on text the pull request does not touch (the Lurie locator for the vanishing of `P⁰`); no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: README §2.24 attributes the vanishing of `P⁰` on positive homotopy to Lurie's Construction 2.2.6 and Warnings 2.2.8, 2.2.10, but it is Remark 2.2.7

In §2.24 the "Prerequisite API" paragraph (line 2528) and the proof route say that `P⁰` kills `π_n` for `n > 0` and is `x ↦ x^p` on discrete algebras, citing Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10. The construction only builds the map; the warnings say it is not `k`-linear and not a ring map on non-discrete algebras. Both properties used are proved in Remark 2.2.7 (same page), which is also what BS22 cites in its proof of Lemma 8.4. In the same section the locator at line 2524 gives "p. 63" twice, while the step of the proof that uses `P⁰` is on p. 64.

The repair is to add "Lur11 Remark 2.2.7" in both places and to write "BS22, Lemma 8.4 and its proof, pp. 63–64". The pull request does not touch this text, so it belongs to a separate pull request.

## Previous findings

The previous review raised no findings; its two small corrections are accounted for here.

- C01 — repaired: both lines now read "AInfCohomology §AI.7.2 (*Circle actions, homotopy fixed points and Tate constructions*; *Spectral Tate diagonal*)"; no `AInf.Trace.` name remains in the README.
- C02 — not repaired: untouched text of §2.24, "Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10, pp.34–35"; written again as C01 above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| Changed citation: §2.24 → AInfCohomology §AI.7.2, unit *Circle actions, homotopy fixed points and Tate constructions* | `G = C_p`, `X = H𝔽_p` against `X = Hℤ` | `π₁(H𝔽_p^{tC_p}) = Ĥ^{−1}(C_p; 𝔽_p) = ker(N = p·) = 𝔽_p` | `Ĥ^{−1}(C_p; ℤ) = ker(p : ℤ → ℤ) = 0` | The unit defines the Tate construction for finite groups too; the class §2.24 uses exists in characteristic p; none |
| Changed citation: §2.24 → §AI.7.2, unit *Spectral Tate diagonal* | `p = 2`, `X = 𝕊`; `X = H𝔽_p` | unit states `X → (X^{⊗p})^{tC_p}` for every prime and spectrum; on `π₀(𝕊)`: `ℤ → ℤ_2` (2-completion) | §2.24 composes it with the multiplication `k^{⊗p} → k`; on discrete `k` it gives `x ↦ x^p` in `Ĥ⁰(C_p; k) = k` | States what is used; none |
| Supplier row of §2.24 (changed) | the five objects named | two titles of §AI.7.2; `spectra` in §E5:presentability.2; EM ring and `Mod_{HR}(Sp) ≃ D(R)` in §E5:spectra-comparison.1 | all three sections are headings at this head (AInfCohomology line 3527; EnhancedDerivedSheaves lines 1646, 1931) | Agrees with the *Needs:* line; none |
| C01 | Lur11 locators for `P⁰` | Remark 2.2.7 proves `P⁰(η) = 0` for `n > 0` and Frobenius for `n = 0` (Lur11 lines 1565–1571) | Construction 2.2.6, Warnings 2.2.8, 2.2.10 state neither; README line 2528 unchanged | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.24 (line 2526) | AInfCohomology §AI.7.2 | yes, at this head (line 3527; units at lines 3529 and 3561) | yes: the Tate construction for finite groups and the natural map `X → (X^{⊗p})^{tC_p}` | the changed citation, now by title |
| §2.24 | EnhancedDerivedSheaves §E5:presentability.2 | yes (line 1646) | yes: *spectra* | unchanged |
| §2.24 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes (line 1931), from this pull request's own revision of that folder | yes: the Eilenberg–Mac Lane ring and the module comparison for every commutative R | changed against `main` |
| §2.24 | EnhancedDerivedSheaves §E5:abstract.2 | yes (line 1457) | yes: operadic algebras and modules | unchanged |
| §2.24 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` | yes: derived completion and flatness | unchanged |
| §2.24 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes: completion exchanges, filtered objects | unchanged |
| supplier row (line 2797) | AInfCohomology §AI.7.2; EnhancedDerivedSheaves §§E5:presentability.2, E5:spectra-comparison.1 | yes | yes, as above | the changed row |
| §1.18 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` (§1.1 at line 1821 to §1.9 at line 2394) | yes: derived completion, complete flatness and bounded torsion | *Needs:* line regrouped by the merge of `main`; the citation itself is unchanged |
| §1.18 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` (§1.10 at line 429, §1.23 at line 823) | yes: the flatness and completion statements the descent to bounded `I` uses | as above |
| §1.23 | EnhancedDerivedSheaves §E1.9 | yes (heading at line 895; *perfect_proper_pushforward* at line 1027) | yes: perfect pushforward with proper support, applied to `Ω^i` at each finite level | as above |
| §1.23 | DerivedDeRhamCohomology §5.23 | yes, on `main` (line 4927) | yes: perfectness and base change of `RΓ(X_n, Ω^i)` for a proper p-completely smooth formal scheme over a base with bounded p-torsion | as above |
| §1.23 | DerivedDeRhamCohomology §§5.1–5.7, 5.17 | yes, on `main` (lines 4178, 4392, 4844) | yes: the quasisyntomic sites and the descent of Hodge quotients and of p-completed de Rham | as above |
| §1.23 | DerivedDeRhamCohomology §§1.10–1.23 | yes, on `main` | yes, as for §1.18 | as above |
| §1.23 | DerivedModuleAlgebra §§1.1–1.9 | yes, on `main` | yes: derived completeness and the complete Tor-amplitude of §1.8 | as above |
| §1.23 | SchemeAndStackFoundations §§4.7–4.8 | yes (lines 7706, 7755) | yes: the formal spectrum, adic thickening systems and coherent formal modules | as above |
| §1.23 | SchemeAndStackFoundations §§2.1–2.6 | yes (§2.1 at line 4749 to §2.6 at line 5012) | yes: higher direct images on sites and quasi-coherent cohomology with flat base change | as above |

- The change since `84083f4`: 80 lines in four files. The pull request's own are 2 README lines (2526, 2797); the regrouped *Needs:* lines of §§1.18 and 1.23, the `core = true` key and the generated status and progress files came with the merge of `main` and are not the pull request's. Against the merge base the folder differs by 4 lines, no heading, layer or Lean declaration (3 layers kept, 0 removed, 0 retitled).
- Scope of what the diff adds: no section, target or source; the `Scope:` line is the previous report's check made in full below, as that report had none.
- Source locators opened: Lur11 Construction 2.2.6 to Warning 2.2.10 (Lur11 lines 1555–1585) and BS22 Lemma 8.4 with its proof (BS22 lines 2473–2487), for C01. The seeded sample: none of the 15 targets lies in, or is affected by, the two changed lines.
- Library declarations: none is named by the changed lines any more; `AInf.Trace.` occurs 0 times in the README.
- Cross-roadmap citations resolved at this head: the 16 of the table.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 566 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings (lines 58, 70, 80, 129) and nothing else; the file is unchanged against `main`.
- The pull request's text: "RefinedTraceMethods, RelativeFarguesFontaine and PrismaticCohomology: Lean-style names that no roadmap or library declares are replaced by the titles of the units meant" states this folder's change; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" matches the 107 files of the diff against the merge base (91 + 15 + 1). No sentence is contradicted.
- Filed text: none found.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, DerivedDeRhamCohomology; nothing shared in the changed passages. The Tate construction and the spectral Tate diagonal are owned by AInfCohomology §AI.7.2 and only cited here. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. The two changed lines are citations with no prose of a source; 0 passages shared. Largest share: BS22, about 260 of 380 locators. No layer added, removed or reordered, so contents were not compared.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, perfectoidization and almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these. Rests on the README's overview and its sources.

Scope: mainstream mathematics — the headline targets are theorems of Bhatt–Scholze, Prisms and prismatic cohomology (Annals of Mathematics 196, 2022; read here in its arXiv version 4, whose text is the cited one; the journal reference is the bibliographic record's, not reopened in this re-review). The change adds no target, and no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report was available for this head, so the kinds recorded for this folder's units were not checked.

## Source issues

- none

## For the human reviewers

- none
