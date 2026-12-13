# Review of HabiroRings (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line is the *Needs:* paragraph of §2.7, which now cites EnhancedDerivedSheaves §E5:spectra-comparison.2 for `symmetricSpectra_equiv_spectra` in place of the whole layer. That section exists at this head and states what §2.7 uses, §2.7's locators in [Q] Appendix B and [HA] were read again and hold, and the dependency check and the elaboration are clean. Accepted, with one small correction (carried over from the previous review, the folder being unchanged since) and no format notes; nothing is left for a human to decide.

## C01 — §2.7 uses the comparison of Eilenberg–Mac Lane modules with the derived category, but its narrowed *Needs:* line no longer names the section that owns it

The *Needs:* paragraph of §2.7 (README line 399) now names only EnhancedDerivedSheaves §E5:spectra-comparison.2, so a reader who follows section ids from §2.7 no longer reaches §E5:spectra-comparison.1, which the replaced layer citation covered. §2.7 uses that section directly: it says "the comparison with derived modules over an Eilenberg–Mac Lane ring is symmetric monoidal", and it cites [HA] Theorem 7.1.2.13 for it. Both are the statement and the locator of §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`, EnhancedDerivedSheaves README line 1912).

§E5:spectra-comparison.2 reaches that comparison only through the italic name *moduleSpectra_equiv_derived* in its own *Needs:* line (line 1940), not by its id. No stated result becomes false: the statement of .2 composes through .1, and the supplier contract of this README (line 1212) still imports both names from the layer. The fix would be to add "EnhancedDerivedSheaves §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`)" beside the .2 item in §2.7's *Needs:* line.

## Previous findings

- The previous review had no finding. Its one small correction (C01 above) is not repaired: line 399 of the README is as it was at the head that review read, and the folder has not changed since.

## Verified sound

| Statement | Instances tried | Left / constructed value | Right / required value | Result / change |
|---|---|---|---|---|
| §2.7 `L_HM=RHom_ℛ(fib(ℛ→ℛ_r),M)` (sampled; its *Needs:* changed) | M=0; M=ℛ_r | 0; `RHom(ℛ_r,ℛ_r)→ℛ_r` an equivalence (ℛ_r idempotent), so its cofibre L_Hℛ_r=0 | complete objects are those with `RHom(ℛ_r,M)=0` ([Q] B.2(b)); the localized ring completes to 0 | Pass |
| §2.7 formula `lim_n M/P_n` | general M | `RHom(ℛ/P_n,M)=fib(P_n on M)=Σ⁻¹M/P_n`; `RHom(Σ⁻¹colim ℛ/P_n,M)=lim ΣΣ⁻¹M/P_n=lim M/P_n` | [Q] B.2(c), fibre with transitions 1−q^{n+1} | Pass |
| §2.7 `L_H(Hℤ[q^{±1}])` on π₀ | n=1, 2 | P_1=1−q, P_2=1−q−q²+q³: end coefficients ±1, quotients free of rank 1 and 3 | surjective transitions, lim¹=0, limit is the Habiro ring | Pass |
| §2.7 restriction along `ℛ→Hℤ[q^{±1}]` only lax monoidal | M=N=Hℤ[q^{±1}] | ℛ-relative tensor `(Hℤ∧Hℤ)[q^{±1}]`, π₂=𝔽₂[q^{±1}] (H₂(Hℤ;ℤ)=ℤ/2) | tensor over Hℤ[q^{±1}] is Hℤ[q^{±1}], π₂=0 | Pass: not strong monoidal, as stated |
| cited EnhancedDerivedSheaves §E5:spectra-comparison.2 | R=ℤ, M=N=ℤ/p | π_*(Hℤ/p∧_{Hℤ}Hℤ/p): ℤ/p in degrees 0 and 1 | Tor₀^ℤ=ℤ/p, Tor₁^ℤ=ker(p on ℤ/p)=ℤ/p, higher Tor 0 | Pass; agrees with the section's Check |
| §2.7 citation of .2 rather than .1 (C01) | which section states `Mod_HR(Sp)≃D(R)` | .2: concrete HR-modules ≃ `Mod_HR(Sp)` ≃ D∞(R) through *moduleSpectra_equiv_derived* | .1: symmetric monoidal `Mod_HR(Sp)≃D(R)`, HA 7.1.2.13, the locator §2.7 gives | Supported; .1 not named by id (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (README line 1926) | yes: symmetric monoidal `DK(SpΣ,W_st)≃Sp`, concrete HR to `eilenbergMacLane R`, HR-modules to D∞(R) with relative tensor and internal Hom, every commutative R | the changed item; C01 for .1 |
| §2.7 | EnhancedDerivedSheaves §E5:abstract | yes (line 1437; .2 line 1457, .3 line 1495) | yes: algebras and modules, tensor-compatible localization | untouched item |
| §2.7 | EnhancedDerivedSheaves Layer E3 | yes (line 1087) | yes: accessible localizations and adjoint criteria | untouched item |
| §2.7 | BordismFormalGroups §F6.5 | yes (line 3216) | yes, as E5:abstract.3 records: unit-adjoined monoidal localization | untouched item; supplier text is main's |
| §2.7 | GeneralizedCohomology §§G2.1–G2.7 | yes (lines 420–795) | yes: concrete spectra and HR | untouched item; supplier text is main's |
| §2.7 | DerivedModuleAlgebra §§1.1–1.5 | yes (lines 1821–2116) | yes: derived tower limits, completion, ordinary quotient towers | untouched item; supplier text is main's |
| §2.7 | HabiroCohomologyFoundations §0.1 | yes (line 83) | yes: reflection `RHom_B(C,M)`, limits over divisibility and over P_N | untouched item; supplier text is main's |
| §2.7 | HabiroCyclotomicCompletions §1.4 | yes (line 497) | yes: P_N, recursion `P_{N+1}=P_N(1−q^{N+1})`, divisibility | untouched item; supplier text is main's |

- Source locators checked against the text, 3 (§2.7, the only sampled target the change touches): [Q] B.1–B.5 (Q line 3545–3639; footers read 77 and 78, B.5 opens the page after) support the idempotent, completeness as killing it, the fibre with transitions 1−q^{n+1}, B.2(d), B.3 and B.4; [HA] Proposition 2.2.1.9 (HA line 7363, printed p.197); [HA] Theorem 7.1.2.13 (HA line 46530, printed p.1212).
- Cross-roadmap citations resolved at this head: 8 (table above). Against `main`, EnhancedDerivedSheaves differs in headings only by the two ids given to the sections of E5:spectra-comparison; the five other suppliers of §2.7 are not changed by this pull request.
- Automatic checks: the worker's checks all passed; rerun here, every counter is 0 except the count of changes outside the folder (86).
- Dependency check: `depcheck: 31 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `TauCetiRoadmap/HabiroRings/Suggested.lean` gives seven `sorry` warnings (lines 37, 51, 95, 106, 133, 144, 165) and nothing else. The file is identical to `main`'s, so no signature was compared again.
- Headline theorems (unchanged): `exists_lift`, `mapUnique`, `free_resolution`, `laurent_regular`, `height_one`, `etale_localization_away_of_prime_dvd`, `nonempty_linearEquiv_powerSeries_of_fiber`; the change touches none.
- Record: 8 layers at the merge base and at this head; no heading, layer or item removed, retitled or renumbered; no gap token or contract wording in the README.
- Pull request text: the description says citations naming a single section's object now name that section, and that 87 READMEs change against `main`; both agree with this folder's one-line change and with the diff (87 files, all READMEs).

Overlap check: read HabiroCohomologyFoundations, HabiroCohomologyFoundationsPartII, SolidAnalyticRings, QWittVectors; nothing shared. The changed line cites EnhancedDerivedSheaves for a comparison that roadmap owns and restates none of it. The other open pull request that changes this folder, a metadata change, merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 2 sources (Q, HA), none shared (the added text is a dependency clause naming a supplier section); largest share Q; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap builds Wagner's relative Habiro ring and its spectral completion ([Q], 2025, Appendix B, read here) and compares it with the Habiro ring of a number field of Garoufalidis, Scholze, Wheeler and Zagier ([G], 2024). Rests on the README summary and on [Q].

## Not verifiable

- The description's tree-wide counts (unsectioned layers, unresolved citations, cycles) concern the whole repository, not this folder; not checked.
- The sampled targets other than §2.7 lie in untouched text the change does not affect; this review of the change did not verify them again.

Automatic checks set aside as false positives: the rerun counts 86 changes outside the folder; they are the READMEs of the other roadmap folders this pull request itself revises, each with its own review, and nothing else is changed.

## Source issues

- **Misprint** in Q at the proofs of Lemma B.2 and Lemma B.3, printed pp.77–78: the source misspells the Postnikov filtration, "exhaustive" and the Nakayama lemma; it should read Postnikov, exhaustive and Nakayama; affects nothing.

## For the human reviewers

- none
