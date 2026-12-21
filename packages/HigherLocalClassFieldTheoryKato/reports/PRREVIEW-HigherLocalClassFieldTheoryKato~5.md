# Review of HigherLocalClassFieldTheoryKato (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `ec5c0ab`, and the pull request's title and description, read sentence by sentence against this head, agree with it (layers, suppliers, ownership of the `p = 2`, `n ≥ 2` mixed-characteristic case, and what `Suggested.lean` states). The two small corrections of the previous review, on the tame case of Proposition 6 and on one clause of §1.2, are not yet made and are written again; neither blocks. Nothing is left for a human to decide beyond the usual approval.

## C01 — The tame case of Proposition 6 (§4.4) proves the unit symbols only for units of `𝒪_K`, while `Γ_q([X, 𝐊])` needs the units of `[X, 𝒪_K]`

The argument (lines 781–790) takes `π' = uπ` with `u ∈ 𝒪_Kˣ`, obtains `{u, y_2, …, y_q}` as a difference of two norms, and concludes "every symbol with a unit first entry is in the norm group"; the next sentence uses `[X, 𝐊]ˣ ≅ [X, 𝒪_K]ˣ × Γ(Spec R, ℤ)`, whose first factor is larger than `𝒪_Kˣ` as soon as `X ≠ e`. For `X = e`, that is for `N_{q,K}`, the argument is complete (`K = ℚ_3`, `ℓ = 2`, `q = 1`: the norm groups of `ℚ_3(√3)` and `ℚ_3(√−3)` contain `−3` and `3`, hence `−1`, and generate `ℚ_3ˣ`). For `N^∞_{q,K}` one more step is needed, available from §3.6: `1 + π[X, 𝒪_K]` is `ℓ`-divisible, `ℓ`-th powers `v^ℓ = N(v)` are norms, and by Proposition 4 applied down the residue tower a unit of `[X, 𝒪_K]` is, modulo `ℓ`-th powers, locally constant on `Spec [X, 𝐅]` with values in `Kˣ`; a locally constant first entry is handled by idempotents, `y = eπ'^{1/ℓ} + (1 − e)`. Adding that sentence closes the sketch.

## C02 — In §1.2, "For `q = 1` and `m` prime to `char k` it fails" holds only when `H^0_m(k) ≠ 0`

For `K = ℚ_2`, `m = 3`, `q = 1`: `H^1_3(ℚ_2)` and `H^1_3(𝔽_2)` have order 3 and `H^0_3(𝔽_2) = 0` (Frobenius acts on `ℤ/3(−1)` by `−1`), so the sequence is `0 → ℤ/3 → ℤ/3 → 0 → 0`, exact. The clause that follows (line 332, `H^1_{m,ur}(K) = i_K^k(H^1_m(k))`) is the true statement in all cases. Write "it fails whenever `H^0_m(k) ≠ 0`".

## Previous findings

The previous report (of this same head) had no finding. Its two small corrections:

- C01 (previous) — not repaired: §4.4 still reads "so every symbol with a unit first entry is in the norm group … These symbols generate `Γ_q([X, 𝐊])`". Written again as C01.
- C02 (previous) — not repaired: §1.2 still reads "For `q = 1` and `m` prime to `char k` it fails". Written again as C02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 `Ψ_F = artinMap` in dimension one (the description's "§2.4 … through ClassFieldTheory §7.3") | `F = ℚ_p`, `π = p`; hypotheses of ClassFieldTheory §7.3 | `Ψ_F(π)` on `F^pur`: `Frob^{v(π)} = Frob^1`; kernel on `L`: `N_{L/F}Lˣ` by §2.3; both hypotheses of §7.3 met | agrees with the description | none |
| `exists_katoHp_zero_equiv` (the description's "degree-one identification") | `r = 0`; `i = 0` | `r = 0`: first two relation families empty (`Fin 0`), third gives `(F − 1)w`: quotient `W_i(k)/℘W_i(k)`; `i = 0`: both sides `0` | agrees with README §0.1 and the description | none |
| `katoHp_subsingleton_of_rank_lt` (the description's "vanishing above the `p`-dimension") | `k = 𝔽_p`, `d = 0`, `r = 1`, `i = 1` | `W_1(𝔽_p) ⊗_ℤ 𝔽_pˣ = ℤ/p ⊗ ℤ/(p − 1) = 0` (coprime orders), so the quotient is `0` | `0`, as stated | none |
| §4.4 Proposition 6, tame case | `ℚ_3`, `ℓ = 2`, `q = 1` | `N(√3) = −3`, `N(√−3) = 3`, quotient `−1`: all of `ℚ_3ˣ` modulo squares | `N_{q,K}` complete; `N^∞_{q,K}` needs units of `[X, 𝒪_K]` | C01 |
| §1.2 unramified sequence, `q = 1`, `m` prime to `char k` | `ℚ_2`, `m = 3`; `ℚ_3`, `m = 2` | `ℚ_2`: orders `3, 3, 0`, exact; `ℚ_3`: `H^1_{2,ur}` of order 2, `H^0_2(𝔽_3)` of order 2, total 4: sequence fails | "it fails" too broad | C02 |

The rows for untouched statements stand as in the previous review, of `ec5c0ab`.

No section changed, so there is no changed section citing another roadmap and no citation table for this round.

- The pull request's text against this head: title and 14 sentences on this folder compared. Layers 0–5 and their subjects match the headings; the supplier list (Foundations §§0.1, 0.3–0.6, 1.1, 2.1, 2.3; K2SymbolsBrauer; KTheoryFiniteLocalFields; ProfiniteCohomology; CrystallineCohomology §CR.4.8; FunctionFieldArithmetic §3.1; LocalFieldsRamificationPartII; EtaleCohomologyFoundations; SchemeAndStackFoundations; QuadraticFormInvariantsPartII §3.1; DerivedDeRhamCohomology §0.23; AdicSpacesPartII; ClassFieldTheory §§5.1, 7.3) equals the thirteen subsections of the supplier contracts; "neither consumes the other" holds (no supplier citation of HigherLocalClassFieldTheoryFesenko); the Lean paragraph matches the six declarations and the module docstring; it says the roadmap is new, which it is (not on main; 1155 added lines).
- Changes outside the folders the pull request owns: none.
- Dependency check: `depcheck: 66 roadmaps, 240 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.
- Source locators checked this round: none new (no passage changed).

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII, NormResidueIsomorphism, K2SymbolsBrauerPartII, SeveriBrauerVarietiesAndMerkurjevSuslin; as in the previous review, `H₂ⁿ` is owned by QuadraticFormInvariantsPartII §3.1 and the norm residue isomorphism by KTheoryFiniteLocalFields §3.0a, both cited; the target of §1.1 is shared with none.

Source independence: changed passages only; no passage changed since `ec5c0ab`, so 0 passages compared this round; largest share Kato 2000, as before; no layer added, removed or reordered.

Research link: the headline targets are the main theorems of Kato (1979–1982) and Kato, *Existence theorem for higher local fields* (2000), with the isomorphism theorem as in Kurihara (2000); they are the cohomological class field theory of higher local fields used in higher-dimensional class field theory (Kato–Saito). Rests on the README's sources, read for Kato 2000 and Kurihara 2000.

Scope: mainstream mathematics — Kato, J. Fac. Sci. Univ. Tokyo 26, 27, 29 (1979–1982) and Lecture Notes in Math. 967 (Springer, 1982), as cited; Kato and Kurihara in *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), venue read from the papers' headers; the added target is Matsumura, Cambridge University Press 1986, Theorem 29.1; no source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, Theorem 29.1: no legal open copy; as in the previous review, the statement attributed to it was checked as mathematics, not against the page.
- Kato 1979, §1, and Kato 1980, p. 669 (§2.2): not readable from a legal open place, as the previous review recorded.

Automatic checks set aside as false positives: the scanner for TeX-only syntax flagged the pairing formula of §1.5, which is inside a code span that continues over a line break.

## Source issues

- **Error** in Kato 2000 at Lemma 11 (1), p. 181, and the first line of the proof of Proposition 6, p. 184: the source says the unramified part sits in a short exact sequence for all `r ≥ 1` and equals `H^r_m` when `m` is invertible in `k`; it should be restricted to `r ≥ 2` away from `p` (tame characters are ramified classes in `H^1`); affects the proof.
- **Misprint** in Kato 2000 at Definition 8 (iii) (b), p. 180: the source says the degrees of the finite extensions of the union are powers of `p`; it should be powers of the prime `q ≠ p` just introduced; affects nothing.

## For the human reviewers

- none
