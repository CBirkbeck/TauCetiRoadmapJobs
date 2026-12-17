# Review of HigherLocalClassFieldTheoryPartII (pull request #1813 at d1d9cf1)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding, and it is about form in the Lean file, not about the mathematics. The previous finding is repaired: §0.4 now defines corestriction for every finite extension, with the projection formula across purely inseparable steps, and §5.1 uses it; the three small corrections are applied. But the new degree-one statement in `Suggested.lean` is a definition whose body is `sorry`, which the acceptance file may not contain; an existence theorem says the same and elaborates. There are two format notes, neither blocking, and the two points for the human reviewers stand as before.

## R01 (P2) — `katoHpZeroEquiv` is a definition whose body is `sorry`, and `katoHpZeroEquiv_mk` is a statement about that unspecified map.

`Suggested.lean` is the list of theorems the finished roadmap is tested against, and every statement in it has to mean something before any proof exists. A `noncomputable def … := sorry` (line 72) is data with no content: `katoHpZeroEquiv_mk` (line 78) then constrains an object nobody has written, and any later theorem that mentions it inherits the hole. The project's rule is that no `def` has `sorry` as its body.

The mathematics is right: with `r = 0` the first two relation families are empty, the third is `truncate i ((F − 1)w) ⊗ 1`, and truncation is onto and commutes with `F`, so the quotient is `W_i(k)/℘_i W_i(k)` through `w ⊗ 1 ↦ w`. The smallest change keeps the pinned map and removes the data: one theorem,

```lean
theorem exists_katoHp_zero_equiv :
    ∃ e : KatoHp p i 0 k ≃+
        TruncatedWittVector p i k ⧸ (TauCeti.truncatedArtinSchreierWitt p i k).range,
      ∀ w : TruncatedWittVector p i k,
        e (QuotientAddGroup.mk (katoTmul w Fin.elim0)) = QuotientAddGroup.mk w :=
  sorry
```

which elaborates against the pins with the file's header and variables (`sorry` the only warning), in place of the two declarations. Since the classes of `w ⊗ 1` generate, the equivalence is still determined.

## N01 — `Suggested.lean` imports all of Mathlib and the `Suggested` module of HigherLocalClassFieldTheory (for `IsHigherLocalField`), so `nonempty_katoHp_top_equiv` is tested against another roadmap's file and not against the pins alone. The module docstring now says so, which helps; the project's form still asks for Mathlib and `TauCeti.*` modules only. Options as before: name that headline in the docstring as waiting for the predicate, or state it over pinned carriers.

## N02 — The README names `KatoHp` only (Conventions, line 60); the degree-one statement of the Lean file is not named at the second Check of §0.1 that it formalises, so the prose and the formal statement cannot be matched by name. Naming it there, once R01 fixes its name, would do.

## Previous findings

- R01 — repaired: "For finite `k'/k`, `cor … is cor_{k_s/k} ∘ cor_{k'/k_s}`"; purely inseparable step by `[k' : k]·res⁻¹` and Kato's norm on logarithmic forms; §5.1 cites "the projection formula of §0.4" and lists §0.4.
- C01 — repaired: "over the completion `K̂_ur` of `K_ur`, whose residue field is separably closed, transported to `K_ur` by §1.3"; §1.3 is in the `*Needs:*` line of §1.2.
- C02 — repaired: "This section owns (4) as an isomorphism, (1)–(3) and (5) in mixed characteristic for every other residue field … [Bloch–Kato 1986, §§4–5]"; the scope says the same in both lists.
- C03 — repaired in substance, with a new problem: the statement is now `KatoHp p i 0 k ≃+ W_i(k) ⧸ range ℘_i` against the pinned operator, but as a `sorry`-bodied definition (R01 above).
- N01 — not repaired: carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.4 Corestriction, purely inseparable, prime to `p` | `k'/k` of degree `p^j`, `ℓ ≠ p` | `cor = p^j·res⁻¹`; `res{w, Na'} = {res w, p^j a'}`, so `{w, Na'} = p^j res⁻¹{res w, a'} = cor{res w, a'}`; `cor∘res = p^j` | sound | none |
| 0.4 Corestriction, purely inseparable, `p`-part | `𝔽_p(t^{1/p})/𝔽_p(t)`, `q = 2`; general `w = Σ{χ, b}` | `k'^sep = k'⊗k^sep` a field; `N∘res = p` on `K_{q−1}(k^sep)`; `cor(res χ ∪ dlog b') = χ ∪ dlog N b'`; `{res χ, res b·a'} ↦ {χ, b·Na'}` | sound | none |
| 0.4 `cor ∘ res = [k' : k]`, every finite `k'/k` | tower `k ⊆ k_s ⊆ k'` | `[k_s : k]·[k' : k_s] = [k' : k]` on both parts; the earlier value `[k' : k]_s` no longer arises | sound | none |
| 0.4 Coprime descent | `ℓ = p`, `ℓ ≠ p`, degree prime to `ℓ` | `cor∘res = [k' : k]` invertible on `ℓ`-primary part, no case split needed | sound | none |
| 1.1 ownership of (1)–(3), (5) | residue field `k^sep`; `[k : k^p]` finite | Bloch–Kato §5 fixes a henselian discrete valuation field, `char 0`, residue characteristic `p`, no condition on the residue field; (5.1)–(5.3) | sound | none |
| 1.2 Top degree, mixed characteristic | `K = ℚ_p`: `K_ur` not complete | §1.1 applied to `K̂_ur` (complete, residue `𝔽̄_p`), then `H^r_m(K_ur) ≅ H^r_m(K̂_ur)` by §1.3; §1.3 needs only §0.3, no cycle | sound | none |
| 5.1 `Φ^r_F(w)` kills `N_{n+1−r}(w)` | `F = 𝔽_p((t_1))((t_2))`, `w = [x, t_1]`, `k' = F(t_1^{1/p})` | `res w = 0`; `{w, Na'} = cor{res w, a'} = cor 0 = 0`; by hand `dlog t_1 ∧ dlog a'^p = 0` | sound | none |
| `katoHpZeroEquiv`, `katoHpZeroEquiv_mk` | `r = 0`; `i = 0`; `k = 𝔽_p`, `i = 1` | families 1, 2 empty over `Fin 0`; quotient `W_i/(F−1)W_i`; both sides trivial at `i = 0`; `𝔽_p/0 = ℤ/p` both sides | true; data with `sorry` | R01 |

The rows for the untouched statements stand as in the previous review, of `df51fdd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | ProfiniteCohomology §10.5 | yes | yes | corestriction for open subgroups, used on the separable step |
| 0.4 | K2SymbolsBrauer §10.24 | yes | yes | Kato's norm for every finite extension, projection and degree formulas |
| 0.4 | KTheoryFiniteLocalFields §§3.0–3.0a | yes | yes | `K_n/p^ν ≅ W_νΩ^n_log`, natural for field maps; norms through filtered colimits, inseparable included |
| 0.4 | DerivedDeRhamCohomology §0.23 | yes | yes | unchanged use |
| 1.1 | HigherLocalClassFieldTheory §2.8 | yes | yes, for a higher local field | the other residue fields are now owned in §1.1 |
| 1.1 | KTheoryFiniteLocalFields §3.0 | yes | yes | `dlog : K_n(F)/p ≃ ν_F(n)` for every field of characteristic `p`, used for `char K = p` |
| 1.1 | K2SymbolsBrauer §5.4 | yes | yes | Milnor `K`-groups of a field by symbols, multiplicative with the Steinberg relation: the carrier of `k_q(K)` and of the symbols `{1 + π^m x, y_1, …}` |
| 1.1 | DerivedDeRhamCohomology §0.23 | yes | yes | `[k : k^p] = p^d` gives `dim_k Ω¹_k = d`, used in the second Check (`Ω^{d+1}_k = 0`) |
| 1.2 | LocalFieldsRamificationPartII §2.2 | yes | yes | |
| 1.2 | FunctionFieldArithmetic §3.1 | yes | yes | |
| 1.2 | KTheoryFiniteLocalFields §3.0a | yes | yes | |

- Source locators checked against the text: Bloch–Kato 1986 §4 and §5, (5.1)–(5.3), (5.12) (pp. 121–126, 131), for the hypothesis on the residue field; 1 locator, the only one the change adds.
- Library declarations opened at the pin: `TauCeti.truncatedArtinSchreierWitt` and `TauCeti.truncatedArtinSchreierWitt_wittVector_truncate` (TauCeti/RingTheory/WittVector/ArtinSchreier/Quotient.lean).
- Cross-roadmap citations resolved: 11 rows above, all found and stating what is used.
- Dependency check: `depcheck: 41 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: `sorry` the only warning (4 declarations). The existence form of R01 elaborates in a copy of the file. The new declarations mention `p`, `i`, `k` and `[CharP k p]` through the Tau Ceti operator, so no binder is lost.
- Automatic checks: three failed. The `sorry`-bodied definition is R01; the import of a roadmap module is N01; the third is set aside below.
- Pull request text: the Part II section states corestriction for every finite extension and the Artin–Schreier–Witt cokernel in the Lean paragraph, as the head has them; no correction.
- No layer was added, removed or reordered; the overlap facts list nothing for this roadmap.

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII (main) and K2SymbolsBrauerPartII, KTheoryFiniteLocalFields (open and main); Kato's group in characteristic two is QuadraticFormInvariantsPartII §3.1's, cited in §0.3; the Artin–Schreier–Witt character isomorphism is FunctionFieldArithmetic's, cited in §0.3 and no longer restated in Lean; Kato's norm is K2SymbolsBrauer §10.24's, and the corestriction built on it in §0.4 is stated nowhere else; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Bloch–Kato 1986 §5 opening, (5.1), (5.2)), none shared; largest share Kato 2000, 33 of 62 source mentions; the arrangement was not compared again, no layer having changed.

Research link: Layers 0–2 are Kato's class field theory of higher local fields (Kato 1979–1982), Layers 3–5 his existence theorem and duality (Kato 2000, Theorems 1–3); the pull request names higher-dimensional anabelian geometry of local fields as the consumer. Rests on the README's references and on Kato 2000 and Kurihara 2000 as read.

Scope: mainstream mathematics — number theory; headlines in Kato, J. Fac. Sci. Univ. Tokyo 26–29 (1979–1982), and Kato and Kurihara, Geometry & Topology Monographs 3 (2000), venue read on the volume's pages; Bloch–Kato, Publ. Math. IHÉS 63 (1986), read on its Numdam copy. No cited work is the pull request author's. The diff adds only repairs.

## Not verifiable

- Kato 1980 (§1, §2.2, §3, p. 669) and Kato 1982 (§1, Theorem 3, Lemma 2): not read; checked only through what Kato 2000 and Kurihara 2000 cite from them. Whether Kato 1980 defines the trace on `H^q_{p^i}` for inseparable extensions as §0.4 now does was not compared; §0.4's construction was checked on its own terms.
- Graham 1972 Lemma 6, Deligne 1966, Serre *Local Fields* V §3 and XII §3: not opened; untouched by the change.
- The sign in "`{χ, a}` goes to the class of the cyclic algebra `(χ, a)`" under `brauerGroupEquivBr` (§0.3): not computed.

Automatic checks set aside as false positives: the report of TeX syntax outside code at lines 377–378 of the README, where one code span runs over a line break and was read as two pieces of plain text.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Sections 3.2, 3.3, 3.5, 3.6, 4.1–4.4, 5.2, 5.3 of `TauCetiRoadmap/HigherLocalClassFieldTheoryPartII/README.md` pair in order with §§1.1, 1.2, 2, 3, 4.1, 4.2, 5.1, 5.2 of Kato 2000, the only source for these results; the dependency lines force the order.
- **Not tested.** Kato 1980 and Kato 1982, cited for §§0.3, 0.4, 1.1, 1.2, 1.4, 2.2, 2.3, were not read; wording and statements were compared only with Kato 2000, Kurihara 2000 and Bloch–Kato 1986.
