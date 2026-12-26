# Review of EffectiveDiophantineMethods (pull request #7885 at 5675703)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 133 changed lines since `1fa9a99`. I checked the two new Layer 0 sections (§0.12, the split-prime vanishing criterion, and §0.13, denominator and conjugate bounds with verification by reduction), the reworded Provenance and Scope passages and the new reference, and whether this head repairs the previous review's remarks. All three are repaired: the new source locators are right at the printed pages, the added Mathlib names exist at the pin with the hypotheses the route gives them, and the Provenance sentence about the surveyed formalization is true of the file it names. There is no finding. Accepted with one small correction (the description no longer lists every edit) and one format note on untouched text; nothing is left for a human to decide.

## C01 — The description says the Scope sentence is the only edit outside the two new sections, but this head also changes the Provenance section and the References

The description reads "The only other edit names the new sections under Scope and ownership." At this head the Provenance section also gains a sentence on `Affine/LocalSize/Eval` and now names §0.12 and §0.13 in its closing paragraph (lines 7931–7946), and the References gain J. S. Milne's *Algebraic Number Theory* (line 8412), which §0.12 cites. A reader of the description would not expect either. The sentence would read: "The other edits name the new sections under Scope and ownership, say in Provenance what the surveyed formalization has of them, and add Milne's course notes to the References."

## N01 — Untouched text: README §1.3, proof sketch (line 948): a code span still ends inside "i.e."

The span reads "`…cC·exp(−δX), i.e`. `X < (1/δ)log(cC/μ)`". It would read "`… < cC·exp(−δX)`, i.e. `X < (1/δ)log(cC/μ)`". This repeats N02 of the previous review.

## Previous findings

The previous review, of this pull request at an earlier head, had no finding, two small corrections and two format notes.

- **C01 (no source, Needs lines incomplete) is repaired.** §0.12 now ends "([J. S. Milne] … Proposition 4.1(c) and Proposition 4.2(a), p. 69 … Theorem 3.34, p. 59 … Theorem 3.41, p. 62, with Remark 3.43, p. 63 …)", each read at its locator. Its Needs line adds `NumberField.exists_conjugate_one_le_norm`, `Algebra.discr_mul_isIntegral_mem_adjoin`, `Ideal.sum_ramification_inertia_eq_finrank`, `NumberField.RingOfIntegers.exponent` and the three Kummer–Dedekind declarations; that of §0.13 adds `NumberField.house_add_le`, `NumberField.house_mul_le` and `NumberField.norm_embedding_le_house`. The proof sketch now derives `p ∤ exponent θ` from `p ∤ Δ`, the step the Mathlib hypothesis needs.
- **C02 (Provenance silent on §§0.12–0.13) is repaired.** The paragraph now reads "Sections 0.1–0.9 and 0.12, the parts of §0.13 other than that bound, and Layers 1–6 have no counterpart in these two directories", and the `Height` bullet names the one overlap; I read the file it names.
- **N01 (sizes in §0.13(a)) is repaired.** The sum is now stated on its own: "If `X` and `Y` have the same size, then `(lcm(D, D′), B + B′)` is a pair for `X + Y`."
- **N02 is not repaired.** It lies in untouched text the change does not affect and is carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §0.12(a) norm criterion | `ℚ(i)`, `T = {(3)}`, `α = 3`; `T = ∅` | `N(3) = 9 = 3·3 = ∏B_σ`: hypothesis fails exactly when `α ≠ 0`; empty `T` forces `|N(α)| < 1` | true; sharp at an inert prime |
| §0.12(b) split primes | `ℚ(√2)`, `S = {7, 17}`; `ℚ(i)` at 2 | `√2 ↦ 3, 4 (mod 7)`, `6, 11 (mod 17)`; all four kill `a + b√2` iff `119 ∣ a, b`; `ℤ[i] → 𝔽₂`: one map | true; ramified 2 excluded |
| §0.12(c) comparison | `ℚ`, `α = 1`, `β = −1`, `S = {2}` | `2B = 2 = P`, `1 ≡ −1` | true; strictness needed |
| §0.12(d) denominators | `ℚ(√2)`, `x = (1+√2)/3`, `D = 3`, `S = {7}` | conjugates 0.805, −0.138; `DB ≈ 2.41 < 7`; `φ₃(x) = 4·3⁻¹ ≡ 6 ≠ 0` | consistent with `x ≠ 0` |
| §0.12(e) and its changed proof step (`exponent ∣ Δ`) | `θ = √5`; `θ = 2i`; `X² − 2` at 7 | `Δ = 20`, conductor `2𝓞_K`, exponent 2 ∣ 20; `Δ = −16`, exponent 2 ∣ 16; `f(3) = 7`, `f′(3) = 6` unit | true; non-maximal orders covered |
| §0.12 Checks 1–6 | as stated | `N(3−√2) = 7`; `3+√2 ≈ 4.41 < 7`; image 6 under `√2 ↦ 4`; `2+i ↦ 4, 0 (mod 5)`; `√3 ↦ 0` in `𝔽₃` | all true |
| §0.12 source paragraph | Milne 3.34, 3.41, 3.43, 4.1(c), 4.2(a) | printed pp. 59, 62, 63, 69, 69; 3.43 hypothesis: `D(1,…,α^{m−1}) = 𝔞·disc`, `𝔭 ∤ 𝔞`, met when `p ∤ Δ` | locators and support right |
| §0.13(a) reworded pairs | `X = (1/2)`, `Y = (1/3)`; all-ones `2 × 2` | sum `5/6`: `(6, 5/6)`; Kronecker `1/6`: `(6, 1/6)`; `J² = 2J`: `(1, mBB′) = (1, 2)` attained | true |
| §0.13(b) polynomial values | `x = 1/2`, `g = X² − X` | bound `1/4 + 1/2 = 3/4 ≥ 1/4`; `4g(x) = −1`, `2g(x) = −1/2` | true; `D^k` needed |
| §0.13(c) verification | `ℚ`, `S = {7}`, `x = 1/2`; `g = 2X − 1`, `X² − X` | `2·1 = 2 < 7`, `4·3/4 = 3 < 7`; `2·4 − 1 ≡ 0`, `16 − 4 ≡ 5`; `g(x) = 0`, `−1/4` | both directions hold |
| §0.13(d) invertibility and rank | `(7)`, `(2)` at 2 | 7 unit of `ℤ_(2)`, not of `ℤ`; ranks 0 mod 2, 1 over `ℚ` | true |
| Provenance, `Affine/LocalSize/Eval` sentence | file read at commit `82a30cb` | main theorem: at every place, bound = monomial count^weight · sup coefficient · `∏ max(1, |a_t|_v)^{e_t}`; no denominators | sentence true |
| Scope and ownership sentence | headings at lines 718, 784 | names §§0.12–0.13, the ids those headings carry | true |
| Description (C01) | head against "The only other edit" | Provenance lines 7931–7946 and References line 8412 also changed | C01 |

The changed sections cite no other roadmap on their Needs lines (§0.12 cites §0.6; §0.13 cites §§0.1, 0.4, 0.12; the rest is Mathlib), so the table of supplier citations has no row:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |

- **Source locators.** 5 checked against the text (Milne, *Algebraic Number Theory* v3.08, read from the author's page): Theorem 3.34 (printed p. 59), Theorem 3.41 (p. 62), Remark 3.43 (p. 63), Propositions 4.1(c) and 4.2(a) (p. 69). The version and date in the References match the title page. The seeded sample (§§0.1, 0.3, 1.4, 2.5, 2.22, 3.2, 4.4, 5.1, 5.11, 5.15, 5.21, 6.13, 6.27, 6.30, 6.38) lies in untouched text that no changed passage cites or affects.
- **Library declarations opened at the pin.** The 10 added since the previous head: `NumberField.exists_conjugate_one_le_norm`, `house_add_le`, `house_mul_le`, `norm_embedding_le_house` (`NumberTheory/NumberField/House.lean`); `Algebra.discr_mul_isIntegral_mem_adjoin` (`RingTheory/Discriminant.lean`); `Ideal.sum_ramification_inertia_eq_finrank` (`RingTheory/RamificationInertia/Basic.lean`); `NumberField.RingOfIntegers.exponent`, `ZModXQuotSpanEquivQuotSpan`, `NumberField.Ideal.span_sub_intCast_mem_primesOver`, `inertiaDeg_span_sub_intCast` (`NumberTheory/NumberField/Ideal/KummerDedekind.lean`). `exponent` is `absNorm (under ℤ (conductor ℤ θ))`, as the sketch describes it; the last three take `¬ p ∣ exponent θ`.
- **Cross-roadmap citations.** None in the changed text; no roadmap on `main` cites §0.12 or §0.13.
- **Record.** No layer, item or id removed, renumbered or retitled; §§0.12–0.13 are new ids at the end of Layer 0. Nothing changes outside the folder; no fingerprint changes; `metadata.toml` has `core = true`.
- **Automatic checks.** All passed. Dependency check: `depcheck: 152 roadmaps, 793 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. Elaboration of the unchanged `Suggested.lean`: 12 `declaration uses sorry` warnings and nothing else.
- **Not rerun.** The downstream-use check (a review of a change), the one-tactic probe and the `#check` comparison (`Suggested.lean` is unchanged since the merge base; the change adds no headline theorem).
- Filed text: none found.

Overlap check: read ComputationalNumberTheory, DiophantineApproximationAndTranscendence and HeightsRationalPointsAndObstructions (on main; the open revisions that touch them merge cleanly with this change); nothing shared: the vanishing criterion of §0.12 and the pairs of §0.13 have no other owner, and Kummer–Dedekind, the fundamental identity and the house bounds are Mathlib's, cited by name.

Source independence: changed passages only; 5 passages compared with 1 source (Milne at Theorems 3.34, 3.41, Remark 3.43, Propositions 4.1, 4.2), none shared; largest share of the changed passages' locators Milne, 5 of 5; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap's targets are the exact steps behind the solutions of Thue, Thue–Mahler and S-unit equations by Tzanakis and de Weger (1989, 1992) and de Weger (1989), with Matveev's and Yu's bounds; §§0.12–0.13 add an exact identity test in number fields. Rests on the README's Summary and §0.13(c).

Scope: mainstream mathematics — §§0.12–0.13 rest on classical algebraic number theory (norms of ideals, Σef = n, Kummer–Dedekind): Neukirch, Algebraic Number Theory (Springer, Grundlehren 322, 1999), venue read from Mathlib's bibliography at the pin; Milne's course notes (v3.08, 2020, author's page, read) give the locators.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch was not opened (paywalled); its venue was read from Mathlib's bibliography, and the README cites no locator in it.
- In the Provenance section, the description of the rest of the `Affine` directory as "affine coefficient heights" was not reread; only `Affine/LocalSize/Eval`, the file the new sentence is about, was opened.

## Source issues

- none

## For the human reviewers

- none
