# Review of StableReductionPartII (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 35 changed lines since `88b1f7a`. I checked both gap closures against their suppliers, the new StableReduction §8.8 against Deligne–Mumford, Theorem 1.2, and the overlap with open pull requests; the tricanonical closure is sound. One finding blocks: §§4.4, 6.6 and 6.14 cite FaltingsFinitenessAndIsogenyTheorems §R28.5.14 for the uniqueness of the strong-Torelli data and for faithfulness on the Jacobian, but that section states only injectivity of `C ↦ (J(C), θ_C)`, which §6.14 itself calls insufficient. There are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — FaltingsFinitenessAndIsogenyTheorems §R28.5.14 is cited for results it reaches only inside its proof route; what it states is the injectivity that §6.14 calls insufficient

Sections 4.4, 6.6 and 6.14 now rest on three facts: two strong-Torelli triples `(α, ε, c)` with the same sign are equal; opposite signs occur only on a hyperelliptic curve; and `Aut(C) → Aut(J(C), λ)` is injective. The citation for all three is FaltingsFinitenessAndIsogenyTheorems §R28.5.14 (*Needs* of §4.4, line 5926; §6.6, lines 6599 and 6605; §6.14, lines 6719 and 6725; the Scope bullet at line 7180; the contract at line 7349). At main, §R28.5.14 states rational Torelli: over a perfect field, isomorphic canonically polarized Jacobians give isomorphic curves. It adds "Only injectivity of `C ↦ (J(C), θ_C)` on isomorphism classes is used." The three facts appear only in its *Proof route*, as the *Uniqueness* bullet and the paragraph after *Descent*. A proof route is not binding. Someone who proves rational Torelli another way discharges §R28.5.14 without these facts, and §§4.4, 6.6 and 6.14 are then left with no supplier. The injectivity statement cannot replace them: applied to `C = C′` and `β = [−1]`, it yields only `C ≅ C`. That does not tell `(C, α)` from `(C, −α)`, which is what §6.14 needs (its line 6717: "Use strong Torelli including its ± uniqueness statement, not merely injectivity"). Compare AbelianSchemesAndArithmeticModuliPartII §B4.1: it says "Retain the stronger map statement" for the existence half, so that citation is sound.

The smallest repair is a supplier addition: one new unit stating Milne's Theorem 12.1(b) for genus at least 2 over an algebraically closed field, together with its two consequences (no automorphism of a nonhyperelliptic curve induces −1 on its Jacobian; curve automorphisms act faithfully on the polarized Jacobian). It could go at the end of the JacobianChallengePartII layer that holds §1.4, which is where the gap was declared; the statement needs only Abel maps and linear equivalence. It could also go at the end of FaltingsFinitenessAndIsogenyTheorems Layer R28.5, whose README already gives the argument and the locator. Then cite that unit in §§4.4, 6.6 and 6.14, in Layers 4 and 6 Dependencies, in the Scope bullet and in the contract. The description's sentence listing this gap among those closed by sections `main` already had would then name the new unit.

## C01 — §6.19 now cites AbelianSchemesAndArithmeticModuliPartII §B4.1 in its proof route but lists it nowhere else

The changed proof route of §6.19 (line 6805) derives finite smooth Torelli fibres from "the strong Torelli of AbelianSchemesAndArithmeticModuliPartII §B4.1". Its *Needs* line (line 6815) still names JacobianChallengePartII §§1.1–1.4 and not §B4.1, and the new §B4.1 contract paragraph (line 7383) says "Used by §§6.6 and 6.14". The dependency is visible only through §6.14. Would the author add §B4.1 to the *Needs* of §6.19 and §6.19 to that "Used by" list?

## C02 — Open pull requests #4172 and #4628 rewrite the Layer 6 Dependencies line that this change extends, and no merge order is stated

At its head, #4172 adds SchemeAndStackFoundations §1.14a to the Layer 6 Dependencies line (line 6859 on `main`). The same line is changed at the head of #4628, and this pull request appends FaltingsFinitenessAndIsogenyTheorems §R28.5.14 to it. The overlap computation also lists #4186, #4189, #4349, #4355, #4396 and #4629 as conflicting in this README. The edits are compatible, but whichever merges second must keep both. A sentence in the description saying which is rebased on which would settle it.

## C03 — Twenty-five supplier gaps inherited from `main` remain declared

Twenty-five `gap:` declarations that this README had on `main` remain. One example is `gap:cm-duality-arbitrary-base`, which the changed sentences of §§1.2–1.3 still cite. This pull request did not introduce them and they do not block. The repair is as for any gap: state each one in its supplier as a new unit at the end of the relevant layer and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: `Suggested.lean`, the stable-reflexivity definitions (lines 87–115), use Mathlib's `Ext` functor, which the pinned Mathlib has deprecated

At the pin, `CategoryTheory.Ext` (in `Mathlib/CategoryTheory/Abelian/Ext.lean`) carries "Use `Abelian.Ext`". As a result the file elaborates with four deprecation warnings besides the five `sorry` warnings. The statements are unaffected. When the file is next revised, the Ext-vanishing clauses could be restated through `CategoryTheory.Abelian.Ext`.

<details><summary>What was checked</summary>

- Previous review: the last review of this folder (pull request #1841, head `771fcf1`) had no findings, so there is nothing to carry over.
- Checks: the supplier-order check, which confirms that every supplier this README cites comes earlier in the merge order and that no two roadmaps cite each other, read 28 roadmaps and 137 citation edges and found no upward supplier, no cycle and no move needed. All text scanners pass for this folder. A rerun also reports the changes in this pull request's other roadmap folders, which are reviewed separately; nothing in this folder. Elaboration of `Suggested.lean` exits 0, with the four `Ext` deprecation warnings of N01 and five `sorry` warnings. The file is unchanged by this pull request.
- Seeded sample: none of the fifteen seeded targets is in a changed or affected passage. I also checked Deligne–Mumford §5.14, p. 108, which §4.4 cites.
- Not verifiable: none in the changed passages. The two uncertified books (Bosch–Lütkebohmert–Raynaud, Faltings–Chai) are outside them.

</details>

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | StableReduction §8.8 | head, StableReduction README §8.8 | yes: `H¹(ω^n)=0`, n≥2; `ω³` very ample; any char., reducible, self-nodes | added by this pull request; matches dm Thm 1.2, p. 77 |
| §1.2 | EnhancedDerivedSheaves §E1.9 | head, heading "E1.9 Perfect pushforward with proper support" | exists; item unchanged | accepted on main |
| §1.2 | StableReduction Layers 2, 3 | main, Layer 2 and Layer 3 headings | exists; unchanged | |
| §1.2 | AlgebraicModuliForArithmeticGeometry §§7.2–7.3, 7.6, 1.1–1.7 | main, headings 7.2, 7.3, 7.6, 1.1–1.7 | exists; unchanged | |
| §1.2 | SchemeAndStackFoundations §0.9, §5.4 | main, headings 0.9, 5.4 | exists; unchanged | |
| §1.3 | StableReduction §8.8 | head | yes: very ampleness of `ω³` | |
| §1.3 | StableReduction Layers 2, 3, 8; AlgebraicModuliForArithmeticGeometry §§1.1–1.7 | main | exists; unchanged | |
| §4.4 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main, heading R28.5.14 | no: faithfulness appears only in the proof route's *Uniqueness* bullet | R01 |
| §4.4 | AbelianSchemesAndArithmeticModuli §A6.18; PELModuli §§M6.9–M6.10; StableReduction Layer 3; JacobianChallenge Layer D | main | exists; unchanged | |
| §6.6 | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main, B4.1 | yes: "Retain the stronger map statement" `j′∘α=εβ∘j+c` over algebraically closed k, g≥2 | |
| §6.6 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main | no: sign uniqueness and no −1 automorphism appear only in the proof route | R01 |
| §6.6 | JacobianChallenge Layer D | main | exists; unchanged | |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main | yes | |
| §6.14 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main | no: stated result is injectivity, which §6.14 calls insufficient | R01 |
| §6.14 | JacobianChallengePartII §§1.1–1.4 | main, headings 1.1–1.4 | yes: relative Jacobian, base change, canonical polarization | |
| §6.19 (route) | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main | yes | absent from §6.19's *Needs*: C01 |
| §6.19 | JacobianChallengePartII §§1.1–1.4 | main, headings 1.1–1.4 | yes: polarized relative Jacobian over smooth locus U, giving U→A_g; conventions (noetherian base, smooth projective, g>0) cover U | unchanged *Needs* item |

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.2 / StableReduction §8.8: `ω³` very ample, `H¹(ω^n)=0`, n≥2 | g=2, g=3; n=1; genus-2 curve with rational bridge | g=2: deg 6, h⁰=5, image in ℙ⁴ (README: same). g=3: deg 12, h⁰=10. n=1: `h¹(ω)=h⁰(O)=1`. Bridge: `deg ω|_E=−2+2=0`, contracted | Holds; stability and n≥2 needed |
| §1.3 rank, degree, Hilbert polynomial | general g; g=2 | `χ(ω^{3t})=3t(2g−2)+1−g=(6t−1)(g−1)`; rank `5g−5`; g=2: `6t−1`, rank 5, at t=1 equals 5 | Holds |
| §4.4 rigidity of full level | genus 2, ι; N=2 vs N=3 | ι acts as −1 on J; on J[2], −1=+1, so not rigid; on J[3], −1≠+1. Serre: finite-order polarized σ≡1 mod 3 gives σ=1 | Holds; N≥3 needed |
| §6.6 ι induces −1 (new sentence) | `y²=f(x)`, deg f=6, char≠2; char 2 with `y²+h(x)y=f(x)`; Klein quartic | `D+ι*D=π*π_*D`, and `π_*D` has degree 0 on ℙ¹, hence principal. Klein quartic: `PSL(2,7)` has trivial centre, so −1 is not induced | Holds |
| §6.14 fibres of τ_N | non-hyperelliptic genus 3, N=3; genus 2; char 2, N=3 | `(C,α)≇(C,−α)`: no σ with `σ_*=−1`. Genus 2: ι identifies them, so 1 point. Char 2: −1≠1 on `(ℤ/3)^{2g}` | Holds, given the uniqueness of R01 |
| §B4.1 contract: `j′∘α=εβ∘j+c` | types; Milne Thm 12.1(a), printed p. 38 | Both sides map `C→Jac(C′)`; Milne (a) gives the existence of α, the sign and c over algebraically closed k | Holds |
| §R28.5.14 contract (R01) | `C=C′` non-hyperelliptic, `β=[−1]`, `P=P′` | Injectivity gives `C≅C`, no information on the sign. The uniqueness (route only) gives the single triple `(id,−,0)` | Stated result too weak: R01 |
| §6.19 route (B4.1) | smooth locus; isotrivial family over 𝔸¹ | Torelli gives one point per geometric fibre of `M_g→A_g`. Isotrivial: constant h, not generically finite (README agrees) | Holds; C01 |
| Headline: Noether `λ^{12}≅⟨ω,ω⟩⊗O(Δ)` (unchanged) | (2,3) pencil on ℙ¹×ℙ¹, g=2 | `K²=8−12=−4`, `κ=−4+8=4`, `deg λ=1+1=2`, `δ=16+4=20`; `24=4+20`. Wrong boundary sign: `4−20≠24` | Holds |
| Headline: node section, `ΦΨ=(q(u,v)−q(s,t))I` (Lean, unchanged) | general γ, δ, s, t | `det Φ=(v−t)(δv+δt+γu)+(u+s+γt)(u−s)=u²+γuv+δv²−s²−γst−δt²` | Holds |
| Headline: nef and big Hodge line (not statable, named in docstring) | isotrivial family over a curve | `deg λ=0`, so nef but not big; maximal variation excluded | Consistent |

- Source locators checked against the text: 4 (dm Thm 1.2, p. 77; dm §5.14, p. 108; milne Thm 12.1(a)–(b), printed pp. 38–39; milne Cor. 12.2, p. 39).
- Library declarations opened at the pin: `CategoryTheory.Ext` (deprecated) in `Mathlib/CategoryTheory/Abelian/Ext.lean`; `CategoryTheory.Abelian.Ext` in `Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean`. Neither pinned library has Torelli.
- Cross-roadmap citations resolved: 17 rows above. StableReduction §8.8 at this head; everything else on main.
- Ownership: no roadmap on main states Torelli uniqueness or faithfulness as a result (searched curve, Jacobian and abelian-scheme roadmaps). Tricanonical very ampleness is stated only in StableReduction §8.8; SchemeAndStackFoundations §4.15 `level_structure_cover_ample` uses it and does not restate it.
- Elaboration: exit 0; 4 deprecation and 5 `sorry` warnings. The file is unchanged, and the elaborated signatures of its 13 declarations lose no binder.
- Supplier order: 28 roadmaps and 137 citation edges read; no supplier later in the merge order, no cycle, no move needed.
- Downstream-use check: not required in a review of the change. No headline statement changed.

Overlap check: read SchemeAndStackFoundations, JacobianChallengePartII, FunctionFieldArithmeticPartII, MotivicStructuresInModuliOfCurves; nothing shared with the changed text. MotivicStructuresInModuliOfCurves defers full-level Torelli to this roadmap (§§6.3, 6.12, 6.17). The results-and-headings list is empty. No id this README cites is dropped by an open pull request.

Source independence: changed passages only; 9 passages compared with 2 sources (dm Thm 1.2 and its proof, p. 77; milne Thm 12.1 and its proof, pp. 38–39). Compared: the §§1.2–1.3 route sentences, the §6.6 and §6.14 routes, the §B4.1, §R28.5.14 and §8.8 contracts, the Scope bullet, and StableReduction §8.8 with its Checks. Nothing shared beyond forced formulae. Among the changed passages' locators, dm and milne have 2 each. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layer 6's full-level Torelli fibres and the nefness and bigness of the Hodge line under maximal variation are the inputs that Dimitrov–Gao–Habegger (2020, §6.1) and Yuan (2024, §3.4) use for uniform Mordell–Lang and uniform Bogomolov. Layers 1–5 build the Deligne–Mumford (1969) and Knudsen (1983) foundations of `M̄_{g,n}`. Basis: README summary and sources dgh, yuan-author-http.

## Not verifiable

- None in the changed passages. `blr-relative-picard-LwkQQl` and `mc6-fc1990` are settled as uncertified and lie outside them.

## Source issues

- none

## For the human reviewers

- none
