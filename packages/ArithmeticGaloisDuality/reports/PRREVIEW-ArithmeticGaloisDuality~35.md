# Review of ArithmeticGaloisDuality (pull request #7247 at cf4f0f8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `9bb12c3`: accepted. Both findings of the previous review are repaired and the repairs are mathematically correct: §R02.4.4a now assumes `𝓜 ⊆ 𝓛_S` throughout and carries the counterexample as a Check, and §R02.3.1a asserts continuity of the decomposition groups only for finite `T`, with the exact splitting criterion at `∗` made part of the definition of the free product. No finding and no small correction; one format note in untouched text, not blocking. The text of Neukirch–Schmidt–Wingberg still could not be read, which is left to the human reviewers.

## N01 — Untouched text: `README.md`, Layer D7 and its echoes name `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` without their namespace; at the pin they are `TauCeti.CompactCoefficients.Tower.*`.

## Previous findings

- R01 — repaired: "suppose that `𝓜 ⊆ 𝓛_S`, that is, `𝓜/𝓛` is unramified outside `S`. If `𝓜` is `p`-`S`-closed and `𝓛` is `p`-`S_p`-closed, then `Hⁱ(Gal(𝓜/𝓛), ℤ/p) = 0` for all `i ≥ 2`" (§R02.4.4a, lines 3655–3657); the `p = 3`, `{3, 7}` instance is the last Check.
- R02 — repaired: "so are the decomposition groups `D_{s(𝔓)}(𝓜/𝓛)` when `T` is finite. When `T` is infinite … continuous at `∗` exactly when every finite subextension … completely split at all but finitely many primes of `T(L)`" (§R02.3.1a, lines 1662–1666); the `ℚ(i)/ℚ` Check is added.
- C01 — repaired: "the image under restriction `Gal(K^s/𝓛) → Gal(𝓜/𝓛)` of `D_Q ∩ Gal(K^s/𝓛)` … where `Q` is a prime of `K^s` above `𝔔` …; the image does not depend on `Q`" (lines 1657–1660).
- N01 — repaired: `## Downstream consumers` now has the entry "**StableSetsOfPrimes**: its §3.2 consumes §R02.4.5c …; its §4.1 consumes §R02.3.1a …; its §§4.2–4.3 consume §R02.4.4a" (lines 7643–7645); each matches a `*Needs:*` line of StableSetsOfPrimes at this head.
- N02 — repaired: "Theorem 4.10 (a), pp. 56–57" (§D7.6a, line 6345).
- N03 — not repaired: the three tower names still lack their namespace; written again as N01 above (untouched text, form only).

<details><summary>What was checked</summary>

The automatic checks all passed at this head; their one note is about the form of the import header and is not a remark. The elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean` gives 12 `sorry` warnings and no other message; the file is unchanged against the merge base. The check that every supplier is on main or earlier in the merge order reports 53 roadmaps, 190 edges and no problem; the check of the sections' needs reports no finding. The change adds no section, no target and no source; no layer or item of the README at the merge base is removed or retitled. `metadata.toml` gains `core = true`, which is right for a number-theory roadmap. The pull request changes nothing outside its three roadmap folders. Its description was read against the head: what it says of this folder (the splitting condition as part of the definition in §R02.3.1a, `𝓜 ⊆ 𝓛_S` as a hypothesis of the whole of §R02.4.4a with a Check, §R02.4.5a (2) as the all-places case of §R02.4.5c) agrees with it. The other open pull request that changes this folder's README was merged with `main` and then with this head: no conflict in this folder. The seeded sample of targets lies in text this change does not touch and was not re-read.

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| §R02.4.4a, statement with `𝓜 ⊆ 𝓛_S` | the previous counterexample: `p = 3`, `S = {3, ∞}`, `𝓛 = ℚ_S(3)`, `𝓜` with `e_7 = 3` | `𝓜/𝓛` ramifies at `7 ∉ S`, so `𝓜 ⊄ 𝓛_S` | hypothesis fails; statement no longer applies | excluded |
| §R02.4.4a, the two consequences | `𝓛 = k_T(p)`, `𝓜 = k_S(p)`; `𝓛 = k_S(c)`, `𝓜 = k_S` | both `𝓜/k` unramified outside `S`, so `𝓜 ⊆ 𝓛_S` | `k_T(p)` is `p`-`T`-closed hence `p`-`S_p`-closed (`T ⊇ S_p`) | hypotheses met |
| §R02.4.4a, new Check | compositum of two Galois 3-extensions with `e_7 ∣ 3` | inertia at 7 tame, cyclic, inside a product of groups of order ≤ 3: order ≤ 3 | Galois closure of a `ℤ/3`-extension of `𝓜` unramified outside `S`: pro-3, same `e_7`, lies in `𝓜` | true: `𝓜` 3-`S`-closed; order-3 inertia in `Gal(𝓜/𝓛)`, `cd₃ = ∞`, `H² ≠ 0` |
| §R02.3.1a, `D_𝔔(𝓜/𝓛)` as an image | two primes `Q`, `σQ` of `K^s` above `𝔔`, `σ ∈ Gal(K^s/𝓜)` | `D_{σQ} = σ D_Q σ⁻¹`; `σ` maps to `1` in `Gal(𝓜/𝓛)` | image of `Stab(Q) ∩ Gal(K^s/𝓛)` = stabiliser of `𝔔` | well defined; the usual group |
| §R02.3.1a, criterion at `∗` | open `U`, normal open `V ⊆ U`, fixed field `𝓛′` of `V` | `D_{s(𝔓)} ⊆ V` iff `𝓛′/𝓛` completely split at `𝔓` | neighbourhoods of `∗`: complements of finitely many primes at a finite level `L` | "exactly when" holds in both directions |
| §R02.3.1a, new Check | `K = 𝓛 = ℚ`, `𝓜 = ℚ(i)`, `U = 1` | `D_2 = ℤ/2` (ramified), `D_p = 1` iff `p ≡ 1 mod 4` | set `{p ≡ 1 mod 4} ∪ {∗}` misses infinitely many `p ≡ 3 mod 4`; not cofinite | true; inertia: only `I_2 ≠ 1`, set cofinite, open |
| §R02.3.1a, finite `T` | `T(𝓛)` without `∗`; `𝓛′ = 𝓛L′` | local degree 1 of `s(𝔓)` in `𝓛′` is reached at a finite level | `s(𝔓)` restricted to that level is locally constant in `𝔓` | open condition; continuous |

The rows of the previous review for untouched statements stand as in the previous review, of `9bb12c3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R02.3.1a | ArithmeticGaloisRepresentations §2.1 | yes, on `main` | yes: `GaloisRep.decompositionGroup Q`, `GaloisRep.inertiaGroup Q` for a maximal ideal `Q` of the integers of `F̄`, with `D_{σQ} = σ D_Q σ⁻¹` | the new sentence uses exactly these |
| §R02.3.1a | ProfiniteCohomology §0.3 | yes, on `main` | yes: continuous sections of profinite quotients | |
| §R02.3.1a | ProfiniteCohomology §14.1 | yes, at this head (added by this pull request) | yes: "continuous family" is `{x : G_x ⊆ U}` open for every open `U`; free pro-`c` product | the criterion at `∗` was computed against this definition |
| §R02.4.4a | ClassFieldTheory Layers 5 and 11 | yes, on `main` | yes: local invariant; global class formation | unchanged line |
| §R02.4.4a | ClassFieldTheory §13.1 | yes, on `main` | yes: principal ideal theorem | unchanged line |
| §R02.4.4a | ProfiniteCohomology Layers 9 and 11 | yes, on `main` | yes: Hilbert 90, Kummer theory; `cd_p`, `scd_p` | unchanged line |
| D7.6a | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes: for a complete Noetherian local `R` with finite residue field, `Hom_R(−, E_R(k))` exchanges finitely generated and Artinian modules with biduality; `R = ℤ_p`, `E = ℚ_p/ℤ_p` is the use in (b) | unchanged line; the change in D7.6a is the page locator only |

- Source locators checked against the text: 0 new; the change adds no locator except the corrected "pp. 56–57" for Milne's Theorem 4.10 (a), which the previous review read (`MilneADT`).
- Library declarations opened: none needed by the change.
- Cross-roadmap citations resolved: 8 (table above); the three consumer citations of the new Downstream entry resolved against StableSetsOfPrimes §§3.2, 4.1, 4.2–4.3 at this head.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; three headings added by the pull request, none removed.
- Dependency check: `depcheck: 53 roadmaps, 190 edges, 0 problem(s)`; section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, no other message; unchanged file, no signature compared again.
- Changes outside the folder: only the pull request's own folders ProfiniteCohomology and StableSetsOfPrimes.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, NoncommutativeAndEquivariantIwasawa; nothing shared.

Source independence: changed passages only; 0 passages compared with the source, because the one source of the changed passages (Neukirch–Schmidt–Wingberg) could not be read; the added sentences are hypotheses, a criterion and two worked instances that the book is not cited for. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: the three sections are the tools of Neukirch–Schmidt–Wingberg (2008), Chapters IX–X, behind Riemann's existence theorem and `cd_p G_S = 2`, which Ivanov (2016) extends to stable sets of primes; rests on the README's sections and on StableSetsOfPrimes §§3.2, 4.1–4.3 in this pull request.

Scope: mainstream mathematics — the three added sections state results of Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, Springer Grundlehren 323, 2nd ed. 2008 (publisher and series read on the book's page kept by one of its authors); none is the pull request author's own, and no manuscript of the author is cited.

## Not verifiable

- Neukirch–Schmidt–Wingberg, Defs. 10.1.8, 10.1.9 and 10.4.1, Thm. 10.4.2, Cors. 10.4.4 and 10.4.8, Lemmas 10.4.6 and 9.2.2: the publisher's copy is paywalled and no legal copy was found at the previous review; not looked for again. The repaired statements were checked as mathematics only; whether Thm. 10.4.2 has `𝓜 ⊆ 𝓛_S` as its own hypothesis in both cases, or a weaker condition in its first case, was not read.

## Source issues

- none

## For the human reviewers

- Not tested: every locator the pull request adds to this folder is to Neukirch–Schmidt–Wingberg, whose text could not be read; wording and locators of §§R02.3.1a, R02.4.4a and R02.4.5c (`README.md` lines 1647–1690, 3649–3691, 3965–3989) were not compared with the book.
