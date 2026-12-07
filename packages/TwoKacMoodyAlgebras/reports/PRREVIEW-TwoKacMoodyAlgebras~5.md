# Review of TwoKacMoodyAlgebras (pull request #4043 at 924222e)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The degree-zero trace theorem of 6.2 now carries the perfect field and the nonzero `dᵢ`, and the cyclicity morphisms of 0.7 are composable and are claimed invertible only when `F` has a left adjoint, which I recomputed in the roadmap's convention. There is one format note, not blocking, and one question carried over from the previous review; nothing is left for a human to decide.

## N01 — The dependency line of Layer 4 does not list `U̇_𝒜`

The `K₀` bullet of 4.1 (lines 809–814) now lets `Eᵢ^(a)1_λ` and `Fᵢ^(a)1_λ` of `U̇_𝒜` act through the divided powers of §1.6, without passing through 2.4. The layer's dependency line (line 871) lists "4.1, Layer 3; KLRAlgebras §§6.1–6.2"; it would be complete with QuantumEnvelopingAlgebras §5.3 (and §1.6, which it has only through Layer 3).

## Questions for the author

- Carried over, 5.3 is unchanged: which source shows that the image of the Rickard differential is the differential of the crossing complex over `Λ_N`, up to a unit, for all labels? The terms and degrees agree; I could not compare the differentials, since Queffelec–Rose §4.1 defines its crossing complexes as the images.

## Previous findings

- R01 — repaired: 6.2 reads "Let `k` be perfect … If every `dᵢ` is nonzero in `k`, as in 2.4, the Chern character … is an isomorphism", and the Summary "Under the hypotheses of the categorification theorem, with `k` moreover perfect".
- R02 — repaired: 0.7 reads "the cyclicity morphisms `[G ∘ F] → [Σ(F) ∘ G]`, the class of `(F, id)` … an isomorphism when `F` has a left adjoint"; for complexes, "chain maps … chain isomorphisms when every term of `F` has a left adjoint".
- C01 — repaired: 2.1 reads "is spanned by `id_(1_λ)` in degree `0`, and is zero in negative degrees".
- C02 — repaired: the gloss in 3.2 now has the adjoints of `Eᵢ1_λ`, idempotent completeness, finite-dimensional 2-morphism spaces, and "which they call integrability, a condition other than the local nilpotence of 3.1".
- C03 — repaired: the Summary reads "the idempotented current algebra `Ċ_k𝔤` in simply laced finite type, which in characteristic zero is `U̇(𝔤[t])` by Drinfeld's presentation".
- N01 — repaired: the Summary's trace bullet now names Drinfeld's presentation, so the docstring's "(README Summary)" list agrees with it.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| 6.2 degree zero (changed) | `B₂` over `𝔽₂`; `𝔽_p(t)`; source Thm. 8.1, Prop. 2.4 | `d = (1, 2)`, `2 = 0` in `𝔽₂`: excluded; imperfect field: excluded; (8.2)–(8.3) use Prop. 2.4 only, not the `dᵢ` | sound |
| Summary, trace bullet (changed) | against 6.1, 6.2 and the categorification bullet | hypotheses: finite `I`, homogeneous, `dᵢ ≠ 0`, plus perfect; `Ċ_k𝔤` is `U̇(𝔤[t])` only in characteristic 0, as stated | sound |
| 0.7 cyclicity morphism (changed) | types; `L ⊣ F`; `F ⊣ R`; one object with `xⁿ`, `n ∈ ℕ` and `n ∈ ℤ` | `G∘F : a → Σa`, `Σ(F)∘G : b → Σb`, `φ = id`; inverse `(L, Gη ∘ Σ(ε)G)`, both composites slide to triangle identities; `R` gives no map; `ℕ`: `r` not a unit, `x` has no adjoint; `ℤ`: `r⁻¹ = [x⁻¹, id]` | sound |
| 0.7 complexes (changed) | `F`, `G` complexes, terms `Fᵢ`, `Gⱼ` | component `GⱼFᵢ → Σ(Fᵢ′)Gⱼ′` nonzero only for `i = i′`, `j = j′`; degreewise invertible chain map is a chain isomorphism | sound |
| 2.1 endomorphisms of `1_λ` (changed) | Khovanov–Lauda III Prop. 3.6 as read before | `Π_λ` has `k` in degree 0, nothing below; surjection gives spanned by `id`, zero below | sound |
| 3.2 strong 2-representations (changed) | Cautis–Lauda Def. 1.2, conditions (1)–(5) and its convention | `F = E_R⟨shift⟩`; (1) vanishing of `1_(λ+rαᵢ)`; (2) with finite-dimensional Homs, one-dimensional when `1_λ ≠ 0`; (3)–(5): all present | sound |
| 4.1 `K₀` (changed) | `sl₂`, `Λ = 1` | `K₀ = 𝒜²` in weights `−1`, `1`; at `−1`: `EF = 0`, `FE = 1`, `EF − FE = −1 = ⟨h, −1⟩`; relations from §1.6, `K₀` free over `𝒜` | sound (N01) |
| `drinfeld_presentation` (untouched, cited by the changed Summary) | elaborated at this head | `Field`, `CharZero`, `Fintype`, `DecidableEq` in the type; matches "in characteristic zero" of the Summary | sound |

The rows for untouched statements stand as in the previous review, of `5f01bf7`.

- Source locators checked against the text this round: 9, in 3 arXiv texts (Beliakova–Habiro–Lauda–Webster Prop. 2.4, Thm. 8.1, Cor. 6.3 as used there, Remark 8.3; Beliakova–Putyra–Wehrli Def. 3.1, Def. 3.3, Prop. 3.4; Cautis–Lauda Def. 1.2, Thm. 1.1). Of the seeded sample, 3.2 and 4.1 fall in changed passages; the other targets are untouched.
- Library declarations opened at the pins: none new; `Suggested.lean` is unchanged since `5f01bf7`.
- Cross-roadmap citations resolved: 3 (AnnularKhovanovHomology §5.1 at its open head states the same morphism `[G ∘ F] → [Σ(F) ∘ G]`; KLRAlgebras §§6.1–6.2; QuantumEnvelopingAlgebras §5.3).
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `drinfeld_presentation` only; the 8 elaborated types are as in the previous review, where the one-tactic probe closed nothing.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Pull request text read against this head: no sentence contradicted, no change left unstated.
- Overlap check: read KLRAlgebras, KacMoodyPartII, Foams (main), TensorProductAlgebrasAndKnotHomology, EquivariantGlNLinkHomology, AnnularKhovanovHomology, SpidersAndWebs (open), as in the previous review; the change moves no object between owners; nothing shared.
- Source independence: changed passages only; 5 passages compared with 3 sources, none shared beyond the list of conditions of Cautis–Lauda Def. 1.2, which the mathematics forces and which is reordered and reworded; largest share Brundan, about 32 of about 200 locators; the diff adds, removes or reorders no layer, so the contents were not compared again.
- Research link: Layers 1–4 are the categorified quantum groups of Rouquier (2008), Khovanov–Lauda (2010) and Brundan (2016) that Webster (2017) builds knot invariants on; Layers 5–6 are the skew Howe and trace theorems of Queffelec–Rose (2016) and Beliakova–Habiro–Lauda–Webster (2017) used by Queffelec–Rose–Sartori (2018) for annular link homology. Rests on the README and on these texts as read.

## Not verifiable

- Webster, *Unfurling Khovanov–Lauda–Rouquier algebras*, Theorem A, Kang–Kashiwara Thm. 6.2 and Webster Prop. 3.21 were not reopened this round; their hypotheses are as read in the previous review.
- Lusztig, *Introduction to quantum groups*: no legal copy, as before; cited only as quoted by sources that were read.

## Source issues

- **Gap** in Beliakova–Habiro–Lauda–Webster, *Current algebras and categorified quantum groups* (arXiv:1412.1417) at Thm. 8.1 and the sentence before it: the source says the theorem holds for all symmetrizable data, with no condition on the field; it should assume a perfect field (its Prop. 2.4) and invertible `dᵢ` (Webster's Theorem A, quoted in the proof); affects a stated result.
- **Misprint** in Beliakova–Habiro–Lauda–Webster (arXiv:1412.1417) at the proof of Thm. 8.1: the source says injectivity follows from Lemma 2.4; it should be Proposition 2.4, since Section 2 has no lemma of that number; affects nothing.

## For the human reviewers

- none
