# Review of HigherLocalClassFieldTheoryKato (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs are mathematically sound. The unramified exact sequence is now restricted to the `p`-part and, away from `p`, to degree at least two, with the tame characters of degree one given their own argument in Proposition 6; the uniqueness of §3.2 has its missing condition; and §1.1 states the extension of the residue field as a target with a source. There are two small corrections, none blocking, and nothing for a human to decide beyond the usual approval.

## C01 — The tame case of Proposition 6 (§4.4) proves the unit symbols only for units of `𝒪_K`, while `Γ_q([X, 𝐊])` needs the units of `[X, 𝒪_K]`

The new argument (lines 781–790) takes `π' = uπ` with `u ∈ 𝒪_Kˣ`, obtains `{u, y_2, …, y_q}` as a difference of two norms, and concludes "every symbol with a unit first entry is in the norm group"; the next sentence then uses the decomposition `[X, 𝐊]ˣ ≅ [X, 𝒪_K]ˣ × Γ(Spec R, ℤ)`, whose first factor is larger than `𝒪_Kˣ` as soon as `X ≠ e` (a norm tree only allows fields `E_j ∈ E(K)`, so `(uπ)^{1/ℓ}` cannot be adjoined for `u ∈ [X, 𝒪_K]ˣ`). For `X = e`, that is for the class `N_{q,K}`, the argument is complete as written (`K = ℚ_3`, `ℓ = 2`, `q = 1`: the norm groups of `ℚ_3(√3)` and `ℚ_3(√−3)` contain `−3` and `3`, so together they contain `−1` and generate `ℚ_3ˣ`). For `N^∞_{q,K}` one more step is needed, and it is available from §3.6: `1 + π[X, 𝒪_K]` is `ℓ`-divisible, `ℓ`-th powers `v^ℓ = N(v)` are norms, and by Proposition 4 applied down the residue tower (as in the proof of [Kato 2000, Lemma 8], with `ℓ` in place of `p`) a unit of `[X, 𝒪_K]` is, modulo `ℓ`-th powers, locally constant on `Spec [X, 𝐅]` with values in `Kˣ` (Lemma 5); a locally constant first entry is handled by the idempotents, `y = eπ'^{1/ℓ} + (1 − e)`. Adding that sentence closes the sketch.

## C02 — In §1.2, "For `q = 1` and `m` prime to `char k` it fails" holds only when `H^0_m(k) ≠ 0`

For `K = ℚ_2`, `m = 3`, `q = 1`: `H^1_3(ℚ_2)` and `H^1_3(𝔽_2)` have order 3 and `H^0_3(𝔽_2) = Hom_G(μ_3, ℤ/3) = 0` (Frobenius inverts `μ_3`), so the sequence is `0 → ℤ/3 → ℤ/3 → 0 → 0`, exact. The clause that follows (line 332, `H^1_{m,ur}(K) = i_K^k(H^1_m(k))`) is the true statement in all cases. Write "it fails whenever `H^0_m(k) ≠ 0`".

## Previous findings

- R01 — repaired: §1.2 "on the `char k`-primary part for every `q ≥ 1` and on the part prime to `char k` for `q ≥ 2`"; Lemma 11 (1) likewise; Proposition 6 treats tame characters (`r = 1`, `m = ℓ ≠ p`) by Kummer extensions `K(π'^{1/ℓ})`. See C01, C02.
- R02 — repaired: §3.2 now requires "`[e, θ] ∘ j` is the projection `A → A/I = R`", condition (a) of [Kato 2000, Proposition 2 (1)]; the triple `(𝔽_4, id, Frob)` is excluded.
- R03 — repaired: §1.1 states "Extension of the residue field" as a target of the section, for every complete discretely valued field and every `k''/k`, with [Matsumura, Theorem 29.1] and completion as route.
- C01 (previous) — repaired: §2.3 reads "`ℓ = p = char k` and `char F = 0`".
- C02 (previous) — repaired: `metadata.toml` has `core = true`.
- C03 (previous) — repaired: "From K2SymbolsBrauer" lists §10.25 with its filtered-colimit compatibility; K2SymbolsBrauer §10.25 on main states it.
- N01 (previous) — repaired: `Suggested.lean` imports Mathlib and one Tau Ceti module; the invariant of §1.4 is named in the module docstring as not statable.
- Question (previous) — answered: §2.2 now cites "Kato 1979, §1; Kato 1980, p. 669", and the References carry the key [Kato 1979].

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 extension of the residue field | `K = ℚ_p`, `k'' = 𝔽_p(t)`; `k = 𝔽_p(t)`, `k'' = k(t^{1/p})`; `char K = p` | `B = ℤ_p[t]_{(p)}`, completion has residue field `𝔽_p(t)`, `e = 1`; `𝒪_K[T]/(T^p − t̃)` is a DVR with maximal ideal `(π)`; `k''((π))` | holds, inseparable `k''/k` included | none |
| §1.2 unramified sequence | `ℚ_3`, `m = 2`, `q = 1` and `q = 2`; `ℚ_2`, `m = 3`, `q = 1` | `q = 1`: `H^1_{ur}` of order 2 `= I^1`, total 4 `= 2·2`; `q = 2`: `0 → 0 → ℤ/2 → ℤ/2 → 0`; `ℚ_2`: `3, 3, 0`, exact | restricted statement holds; "it fails" too broad | C02 |
| §1.2 `H^q_m(K_ur) = 0`, `q ≥ 2`, `ℓ ≠ char k` | inertia `I`, `W` pro-`p`, `I/W ≅ ∏_{ℓ≠p} ℤ_ℓ(1)` | `cd_ℓ I ≤ 1`; LocalFieldsRamificationPartII §2.2 gives `W` and `Gal(Kᵗ/Kᵘ)` | holds | none |
| §3.2 uniqueness | `C` finite sets, `𝐑 = A = 𝔽_4`, `I = 0` | `(id, Frob)`: `[e, θ] ∘ j = Frob ≠` projection, excluded; `(id, id)` remains | unique | none |
| §4.2 Lemma 11 (1) | `ℚ_3`, `m = 2`, `r = 1`; `p`-part `r = 1` in characteristic `p` | `H^1_{2,ur} = I^1_2` of order 2; `J^0_{p^i} = 0`, so `H^1_{p^i,ur} = I^1` | holds | none |
| §4.4 Proposition 6, tame case | `ℚ_3`, `ℓ = 2`, `q = 1`; `N(π'^{1/ℓ})` for `ℓ = 2`, `ℓ` odd; admissibility over a field with pro-`ℓ'` Galois group | norms `−3`, `3`, quotient `−1`: all of `ℚ_3ˣ`; `(−1)^{ℓ−1}π'`: `−π'`, `π'`; `Hom(G_M, ℤ/ℓ) = 0` | `N_{q,K}` complete; `N^∞_{q,K}` needs units of `[X, 𝒪_K]` | C01 |
| §4.4 `U^1Γ_q` is `ℓ`-divisible | [Kato 2000, Lemma 8 (2)] | source: `m` invertible in `R` gives `m`-divisibility; `v^ℓ = N_{L/K}(v)` for `v ∈ [X, 𝐊]ˣ`, `[L : K] = ℓ` | `U^1Γ_q` in the norm group | none |
| §2.3 surjectivity wording | `F = ℚ_p((t))`, `ℓ = p` | `char k = 0`: now under the branch `ℓ ≠ char k` | consistent | none |
| Lean file, six declarations | elaboration; `#check` types against README §§0.1, 0.4 | two `sorry` warnings only; definitions carry `p, i, r, k`, theorems carry `CharP k p` | agrees | none |

The rows for untouched statements stand as in the previous review, of `4936ba9`.

Citations of other roadmaps in the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HigherLocalClassFieldTheoryFoundations §§0.4–0.5, 2.1, 2.3 | yes (this pull request) | yes | headings present at this head |
| 1.1 | KTheoryFiniteLocalFields §3.0 | yes | yes | differential symbol |
| 1.1 | K2SymbolsBrauer §§5.4, 10.25 | yes | yes | §10.25 "Filtered-colimit compatibility" |
| 1.1 | DerivedDeRhamCohomology §0.23 | yes | yes | `p`-bases |
| 1.2, 4.2 | LocalFieldsRamificationPartII §2.2 | yes (this pull request) | yes | `D/I ≅ G_κ`, `W`, `Gal(Kᵗ/Kᵘ)` |
| 1.2 | FunctionFieldArithmetic §3.1; KTheoryFiniteLocalFields §3.0a | yes | yes | |
| Layer 1 Dependencies | HigherLocalClassFieldTheoryFoundations §§0.1, 2.1, 2.3; LocalFieldsRamificationPartII §§1.2, 2.2 | yes | yes | line reflowed only |
| 2.2 | HigherLocalClassFieldTheoryFoundations §0.5; K2SymbolsBrauer §10.24 | yes | yes | |
| 2.3 | HigherLocalClassFieldTheoryFoundations §0.6; K2SymbolsBrauer §§9.11, 9.17; KTheoryFiniteLocalFields §3.0a; FunctionFieldArithmetic §3.1 | yes | yes | |
| 4.2 | K2SymbolsBrauer §9.11 | yes | yes | |
| 4.4 | KTheoryFiniteLocalFields §3.0 | yes | yes | |
| 4.5 | ProfiniteCohomology Layer 10 | yes | yes | |

- Source locators checked against the text this round: 6, all in Kato 2000 (Proposition 2 (1) (a); Proposition 4; Lemma 8 (2); Definition 8 and Lemma 10 (1); Lemma 11 (1); Proposition 6 and the first line of its proof).
- Library declarations: none new; the file's one Tau Ceti import is unchanged.
- Cross-roadmap citations resolved: 12 rows above, all found; no other roadmap, Mathlib or Tau Ceti states the residue-field extension of §1.1 (searched by object and by the locator).
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else. No statement changed, so the one-tactic probe of the previous review stands.
- The pull request's description agrees with this head: it names Matsumura, Theorem 29.1, the Mathlib-and-Tau-Ceti-only imports and the statement moved to the docstring.

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII, NormResidueIsomorphism, K2SymbolsBrauerPartII, SeveriBrauerVarietiesAndMerkurjevSuslin; as in the previous review, `H₂ⁿ` is owned by QuadraticFormInvariantsPartII §3.1 and the norm residue isomorphism by KTheoryFiniteLocalFields §3.0a, both cited; the new target of §1.1 is shared with none.

Source independence: changed passages only; 5 passages compared with 1 source (Kato 2000), none shared (the tame argument of Proposition 6 and the restriction of Lemma 11 (1) are not in the source); Matsumura could not be read; largest share Kato 2000, as before; no layer added, removed or reordered.

Research link: the headline targets are the main theorems of Kato (1979–1982) and Kato, *Existence theorem for higher local fields* (2000), with the isomorphism theorem as in Kurihara (2000); they are the cohomological class field theory of higher local fields used in higher-dimensional class field theory (Kato–Saito). Rests on the README's sources, read for Kato 2000 and Kurihara 2000.

Scope: mainstream mathematics — Kato, J. Fac. Sci. Univ. Tokyo 26, 27, 29 (1979–1982) and Lecture Notes in Math. 967 (Springer, 1982), as cited; Kato and Kurihara in *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), venue read from the papers' headers; the added target is Matsumura, Cambridge University Press 1986, Theorem 29.1; no source is the author's.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, Theorem 29.1: no legal open copy; the statement the README attributes to it (a discrete valuation ring over a given one with the same uniformizer and prescribed residue field extension) was checked as mathematics on the instances of the table, not against the page.
- Kato 1979, §1, and Kato 1980, p. 669 (§2.2): not readable from a legal open place; the split agrees with how Kato 2000 (proof of Lemma 17) and Kurihara 2000 cite the two parts, as the previous review recorded.

Automatic checks set aside as false positives: the scanner for TeX-only syntax flagged the pairing formula of §1.5, which is inside a code span that continues over a line break; the scanner for changes outside the roadmap folders flagged the pull request's record of fingerprint changes for LocalFieldsRamificationPartII and ProfiniteCohomology, which the repository's own rule requires in the same pull request as an edit to a section on main.

## Source issues

- **Error** in Kato 2000 at Lemma 11 (1), p. 181, and the first line of the proof of Proposition 6, p. 184: the source says the unramified part sits in a short exact sequence for all `r ≥ 1` and equals `H^r_m` when `m` is invertible in `k`; it should be restricted to `r ≥ 2` away from `p` (tame characters are ramified classes in `H^1`); affects the proof.
- **Misprint** in Kato 2000 at Definition 8 (iii) (b), p. 180: the source says the degrees of the finite extensions of the union are powers of `p`; it should be powers of the prime `q ≠ p` just introduced; affects nothing.

## For the human reviewers

- none
