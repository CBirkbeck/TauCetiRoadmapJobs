# Review of BridgelandStability (pull request #3351 at 9f35889)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired and the repairs introduce no new problem. The abelian-slice statement now sits in §2.2 for pre-stability conditions with the `A₂` counterexample as a Check of §1.2, the hypothesis of Bayer's Lemma 2.9 excludes `x = 0`, `Suggested.lean` has no admitted data, and every headline theorem carries `[IsTriangulated C]`. There are no small corrections and one format note, not blocking. For the human reviewers: the relation of `Suggested.lean` to the author's public formalisation was not compared.

## N01 — One changed line of `Suggested.lean` is over 100 characters

The signature line of `isCoveringMap_Z_restrict` (line 202) is 111 characters after `[IsTriangulated C]` was added; break it after the instance binder.

## Previous findings

- R01 — repaired: §1.2 now says "A slice `P(φ)` of a bare slicing need not be abelian: that needs a central charge (§2.2)", with the quiver counterexample as a Check; §2.2 states Bridgeland's Lemma 5.2 for a pre-stability condition.
- R02 — repaired: `exists_tStructure` and `exists_complexAddAction` are theorems stating existence with the characterising equations; the file has no `def` or `instance` with body `sorry` (four `sorry` warnings, all on theorems).
- R03 — repaired: §4.2 reads "for all nonzero `x ∈ Λ` with `Q(x) ≥ 0`".
- R04 — repaired: `[IsTriangulated C]` is in the elaborated type of `exists_tStructure`, `isLocalHomeomorph_Z`, `isCoveringMap_Z_restrict` and `exists_complexAddAction`.
- C01 — repaired: "Already in the library" now says the suppliers are on Tau Ceti's main branch, and the "From Tau Ceti" preamble names the heart file and `TauCeti.RankDegree` as absent at the pin.
- C02 — repaired: §3.4 reads "a division ring (and a division algebra over `k` when `C` is `k`-linear)".
- N01 — repaired: a paragraph after "How to read the build" says that undeclared names in code font are proposed names.
- N02 — repaired: "to a point of the open ray".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `exists_tStructure` (§1.2) | `ge 1`, heart, `C = 0`, `I = ∅` | `ge 1 = P(≤ a)`, so `Hom(le 0, ge 1) = 0` by the slicing axiom; `le 0 ⊓ ge 0 = P((a, a+1])`; zero category: one trivial `t` | true; `le`, `ge` fix `t` | none |
| `exists_complexAddAction` (§6.2) | ray check; `l = 0`; `l₁ + l₂`; kernel of `Z` | `exp(−iπl)·m e^{iπ(φ+Re l)} = m e^{π Im l} e^{iπφ}`; identity; `exp` multiplicative, `Re` additive; kernel unchanged, same `Q` | true; `Z`, `P` fix the point | none |
| `isLocalHomeomorph_Z`, `isCoveringMap_Z_restrict` | elaborated binders | `[Module.Free ℤ Λ] [Module.Finite ℤ Λ] [IsTriangulated C]` all present | matches Convention 1 | N01 (line length) |
| §1.2 Check, `A₂` slicing | all pairs of slices, `0 < ψ < φ ≤ 1` | `φ+n > ψ+m ⇔ n ≥ m`: `Ext^{m−n}(P₁ or S₁, S₂) = 0` for `m ≤ n`; `ψ+m > φ+n ⇔ m > n`: negative Ext; `P₁ → S₁` mono (`Hom(S₁, P₁) = 0`), epi, not iso | true; `Z(S₂) = Z(P₁) − Z(S₁)` lies on the line of phase `φ`, not on ray `ψ` | none |
| §1.2 new bullet, `P(φ)` extension-closed in heart | `P({φ})` | `P({φ}) = P(φ)`, extension-closed by §0.3 | true | none |
| §2.2 Lemma 5.2 | `0 → K → A → I → 0` in `P((φ−1, φ])`, `A ∈ P(φ)` | `Z(K) + Z(I)` on boundary ray `φ` of the half-plane of phases `(φ−1, φ]` forces both on it, so all HN factors have phase `φ` | true for pre-stability conditions | none |
| §4.2 Lemma 2.9 | `x = 0`; nonzero `x` with `Q(x) ≥ 0` | `x = 0` now excluded; nonzero `x ∈ ker Z` has `Q(x) < 0`, so `Z(x) ≠ 0` and the bound equals Bayer's quotient form | hypothesis satisfiable | none |
| §3.4 division ring | Mathlib Schur instance | needs a preadditive category with kernels only | agrees with the reworded sentence | none |

The rows for untouched statements stand as in the previous review, of `27fa8ec`.

- Source locators checked against the text: 2 (Bridgeland 2007, arXiv:math/0212237v3, Lemma 5.2, its text lines 572–580, uses Lemma 3.4 and the central charge as §2.2 says; Bayer 2019, arXiv:1606.02169v3, Lemma 2.9, its text lines 177–181).
- Library declarations opened: `heartAbelian` (line 189), `instAbelianHeartFullSubcategory` (line 194), `shortExact_iff_exists_distTriang` (line 203) in `TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean`, and `TauCeti.RankDegree` in `TauCeti/Order/HarderNarasimhan/Basic.lean`, all on Tau Ceti's main branch and absent at the pin, as the README now says.
- Cross-roadmap citations: unchanged by the diff; none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (4 warnings, all on theorems). `#check @name` on the four theorems compared with the README: `IsTriangulated` now present in each; nothing lost.
- One-tactic probe on the two restated theorems (`simp`, `rfl`, `infer_instance`, anonymous constructor with `rfl`): none closes; nothing is padding.
- Pull request text read against this head: no sentence contradicted; no section, supplier or headline removed since it was written (the two admitted definitions became existence theorems of the same content).
- Files changed outside the folder: none.

Overlap check: read StableInfinityCategories, PrestableInfinityCategories, GrothendieckEulerForms; nothing shared (as in the previous review: their t-structures are on stable ∞-categories; GrothendieckEulerForms owns the `K₀` groups this roadmap cites through Tau Ceti).

Source independence: changed passages only; 3 passages compared with 2 sources (the §2.2 bullet and the §1.2 Check with Bridgeland 2007 lines 572–580, the §4.2 hypothesis with Bayer 2019 lines 177–181), none shared; largest share Bridgeland 2007, about 18 of 29 locators in the layers; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir): no legal copy; untouched by this change, and checked before against Huybrechts, Proposition 1.17.
- Kontsevich–Soibelman, §§1.2 and 2.1: not opened; untouched by this change.
- Ownership against open pull requests was checked through the roadmap search tools at their indexed heads only.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged `sup_{E ≠ 0}` in §4.3 (line 479), which is inside a code span that runs over a line break.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's Provenance section names the author's public repository derived-alg-geo-lean (MIT/Apache-2.0) as formalising Layers 0–5; `Suggested.lean` was not compared with it for adapted declarations.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; one locator (§7.1) rests on Huybrechts' notes instead.
