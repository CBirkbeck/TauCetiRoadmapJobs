# Review of TwoKacMoodyAlgebras (pull request #4043 at 4a3384e)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no findings, and the 25 changed lines (the Convention added to 5.3, the extended `(1, 1)` Check, the §3.3 supplier line and one reference) agree with EquivariantGlNLinkHomology §§2.2 and 3.3 at its open head and with Queffelec–Rose (2.42)–(2.43), (4.1)–(4.2) and their shift convention, which I recomputed. There is one small correction (the comparison with Liu–Mazel-Gee–Reutter–Stroppel–Wedrich is stated for all labels and without the signs) and two format notes, one carried over; none blocks, and nothing is left for a human to decide.

## C01 — Definition 2.2.3 of Liu–Mazel-Gee–Reutter–Stroppel–Wedrich has complexes for the labels `(1, 1)` only, and their `F(σᵢ)` has the degrees of the negative complex here

The last sentence of the Convention of 5.3 (line 960) says of the degrees `s − min(aᵢ, aᵢ₊₁)` and `min(aᵢ, aᵢ₊₁) − s`: "These are the cochain degrees of … the Rouquier complexes of Liu–Mazel-Gee–Reutter–Stroppel–Wedrich, Definition 2.2.3." That definition gives two complexes of Soergel bimodules for a generator of the braid group and its inverse, that is for two `1`-labelled strands: `F(σᵢ)` with `Bᵢ` in degree `0` and `R⟨−1⟩` in degree `1`, and `F(σᵢ⁻¹)` with `R⟨1⟩` in degree `−1` and `Bᵢ` in degree `0` (their (2.6)). So the comparison holds at `(aᵢ, aᵢ₊₁) = (1, 1)` and has no content for other labels; and a reader who matches signs by name is misled, since `F(σᵢ)`, from which their Definition 2.2.7 builds the cabled crossings it calls positive, has the degrees `0, 1` of the fork-compatible negative `(1, 1)` complex.

The sentence would be exact as: "… and, for the labels `(1, 1)`, of the Rouquier complexes of Liu–Mazel-Gee–Reutter–Stroppel–Wedrich, Definition 2.2.3: `F(σᵢ⁻¹)` for the positive crossing and `F(σᵢ)` for the negative one." This is what EquivariantGlNLinkHomology §3.3 already says.

## N01 — The dependency line of Layer 4 does not list `U̇_𝒜` (carried over)

The `K₀` bullet of 4.1 lets `Eᵢ^(a)1_λ` and `Fᵢ^(a)1_λ` of `U̇_𝒜` act through the divided powers of §1.6, without passing through 2.4, while the layer's dependency line (line 871) reads "4.1, Layer 3; KLRAlgebras §§6.1–6.2". It would be complete with QuantumEnvelopingAlgebras §5.3.

## N02 — `q^(±min(N − min − 1))` reads as a function applied to an argument

In the Convention of 5.3 (line 958) `min` is first the function and then, in the same formula, a number. Writing `μ = min(aᵢ, aᵢ₊₁)` and `q^(±μ(N − μ − 1))` would remove the ambiguity.

## Questions for the author

- Carried over; the theorem of 5.3 is unchanged: which source shows that the image of the Rickard differential is the differential of the crossing complex over `Λ_N`, up to a unit, for all labels? The terms and degrees agree; I could not compare the differentials, since Queffelec–Rose §4.1 defines its crossing complexes as the images.

## Previous findings

- The previous report, of `924222e`, had no finding (no R01).
- N01 — not repaired: line 871 still reads "*Needs:* 4.1, Layer 3; KLRAlgebras §§6.1–6.2"; written again above as N01.
- The question on the differentials of 5.3 stands; the change does not bear on it.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| 5.3 Convention, cochain degrees (added) | `(1, 1)`; `(2, 1)`; general `s`, `μ = min` | Supplier §3.3: positive term `k` in `k − μ`, negative in `μ − k`. README: `s − μ`, `μ − s`. `(2, 1)`: `Θ` terms `s = 0, 1` move from `0, −1` to `1, 0` | sound |
| 5.3 Convention, quantum factor (added) | `N = 3`, `(2, 1)`; general | §2.2 positive term `k`: `q^(k − μ(N − μ))`; times `q^(μ(N − μ − 1))` gives `q^(k − μ)`, §3.3's value; `N = 3`, `μ = 1`: `q^(k−2)·q = q^(k−1)` | sound (N02) |
| 5.3 Convention, Queffelec–Rose (4.1)–(4.2) (added) | shift `[k]` with `C[k]^• = C^(•+k)` (their footnote 16) | `T̃ = T[μ]`: term `s` from `s` to `s − μ`; `T̃⁻¹ = T⁻¹[−μ]`: term `s` from `−s` to `μ − s` | sound |
| 5.3 Convention, Liu et al. Def. 2.2.3 (added) | their (2.6) | `F(σ)`: `Bᵢ` in `0`, `R⟨−1⟩` in `1`; `F(σ⁻¹)`: `R⟨1⟩` in `−1`, `Bᵢ` in `0`; labels `(1, 1)` only | true at `(1, 1)`; C01 |
| 5.3 Check `(1, 1)` (changed) | `n = ⟨h₁, (1, 1)⟩ = 0`; Queffelec–Rose (2.43), (4.5) | `Θ`: `FE` in `−1`, `1` in `0`; fork-compatible negative: `0`, `1`. (2.43) at `λ = 0`: `1` in `0`, `FE{1}` in `1`; `[1]` gives `−1`, `0`, their (4.5) `q⁻¹·smoothing → web` | sound |
| 5.3 Theorem (untouched, cited by the Convention) | against supplier §2.2 at its head | negative term `k` in degree `−k`, positive in `k`; README: `Φ(Θ)` term `s` in `−s`, `Φ(Θ⁻¹)` in `s`; rungs `|a − b| + s`, `s` on both sides | sound |

The rows for untouched statements stand as in the previous review, of `924222e`.

- Source locators checked against the text this round: 7, in 3 arXiv texts (Queffelec–Rose (2.42)–(2.43), (4.1)–(4.2), footnote 16, (4.5); Liu–Mazel-Gee–Reutter–Stroppel–Wedrich Def. 2.2.3, Def. 2.2.7; Ehrig–Tubbenhauer–Wedrich Remark 3.8). Of the seeded sample only 5.3 falls in the changed passages.
- Library declarations opened at the pins: none; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 2 (EquivariantGlNLinkHomology §2.2 and §3.3 at its open head; §3.3 has the fork-compatible normalization, the conversion factor and the same comparison with Queffelec–Rose). That roadmap's scope names this one as consumer of §2.2 only; no object changes owner.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `drinfeld_presentation` only.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Pull request text read against this head: no sentence contradicted; EquivariantGlNLinkHomology is already listed as an open supplier.
- Overlap check: read EquivariantGlNLinkHomology (open) for the changed passages; KLRAlgebras, KacMoodyPartII, Foams (main), TensorProductAlgebrasAndKnotHomology, AnnularKhovanovHomology, SpidersAndWebs (open) as in the previous review; nothing shared.
- Source independence: changed passages only; 4 passages compared with 3 sources, none shared; largest share Brundan, about 32 of about 200 locators; the diff adds, removes or reorders no layer, so the contents were not compared again.
- Research link: Layers 1–4 are the categorified quantum groups of Rouquier (2008), Khovanov–Lauda (2010) and Brundan (2016) that Webster (2017) builds knot invariants on; Layers 5–6 are the skew Howe and trace theorems of Queffelec–Rose (2016) and Beliakova–Habiro–Lauda–Webster (2017) used by Queffelec–Rose–Sartori (2018) for annular link homology. Rests on the README and on these texts as read.

## Not verifiable

- Which of Queffelec–Rose's two crossing pictures before (4.5) carries `T̃`: the text extraction does not show the pictures; the comparison was made by terms and degrees, which is all the README claims.
- Queffelec–Rose was read in arXiv v1; the equation numbers (2.42)–(2.43), (4.1)–(4.2) were not compared with the Advances version.

## Source issues

- none

## For the human reviewers

- none
