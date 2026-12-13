# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. Each of the 12 changed lines only narrows a citation of EnhancedDerivedSheaves E5:spectra-comparison to the section that this pull request gives that layer: .1 for the Eilenberg–Mac Lane and module comparison, .2 for the comparison with concrete spectra. Every narrowed citation points at the section that states the object used, with hypotheses that cover the use. No statement, layer, item or declaration changes, and the citations of the other suppliers this pull request re-sections (SuccessiveMinima, IntegralLattices) still resolve to the same content. There are no findings. There is one small correction, in untouched text: the supplier gap inherited from `main` can now be closed by a plain citation. There is also one format note. One licence fact is left for the human reviewers.

## C01 — Untouched text: README overview (line 64), §6.8 *Needs:* (line 2618) and the supplier contracts (lines 3141 and 3176) still carry `gap:finite-quadratic-arf`, although the supplier states the algebra

A reader is told that GeometricTopology still has to provide the finite quadratic Arf algebra over `𝔽₂`, but it already does. GeometricTopology §4.3.1, paragraph **Finite quadratic Arf algebra** (the same on `main` and at this head), states every clause of the "What GeometricTopology must provide" sentence at line 3141:

- the Arf invariant `Σ q(aᵢ)q(bᵢ)` on a symplectic basis, with its basis independence, isometry invariance and additivity;
- the decomposition into hyperbolic and anisotropic planes, and the classification by dimension and Arf invariant;
- the zero count `2^(2m−1) + (−1)^Arf·2^(m−1)` for m ≥ 1;
- Arf 0 if and only if `q` vanishes on a subspace of dimension m.

To repair it, drop the token at the four places. Rewrite the "What GeometricTopology must provide (…)" sentence as "GeometricTopology §4.3.1 (**Finite quadratic Arf algebra**) states: …", keeping the list. This does not block, and it belongs in a separate pull request.

## N01 — The *Needs:* lines of two §6.1a paragraphs still cite the whole layer E5:spectra-comparison

The text of **Spectra and stable equivalences** now uses only E5:spectra-comparison.1 (its Eilenberg–Mac Lane objects), but its *Needs:* (line 1923) still cites the whole layer, which ties it to .2's concrete-spectra comparison. That line could read "E5:spectra-comparison.1". In the same way, the *Needs:* of **C₂ actions** (line 1934) could read ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`".

## Previous findings

- The previous AI review of this folder (round 38) reviewed another pull request, #3027, and had no finding.
- Its C01 asked for a stated order between #3027 and this pull request. This pull request's merge-order block states one for this folder and for each folder it shares with #3027: whichever merges second is rebased onto the first. The point is repaired from this side.
- Its N01 (naming a Tau Ceti theorem in 2.5.7) and its resolved D01 (ReductiveGroups §9D.10) concern text that only #3027 adds. Neither 2.5.7 nor a citation of §9D exists at this head, so they do not apply.
- That review recorded the inherited `gap:finite-quadratic-arf` as repaired at #3027's head. At this head, which carries `main`'s text, the gap stands: C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.1.6 `groupCompletion_pi0`, with the transport now cited as E5:spectra-comparison.2 | finite sets under ⊔; one object with trivial automorphisms; ℕ through G2.8 | iso classes ℕ, Grothendieck group ℤ (Check: ℤ); trivial groupoid: π₀ = 0, ΩBM contractible; G2.8 Check: ℕ special, completion π₀ = ℤ | agree; .2 takes the connective symmetric spectra that G2.8 outputs | none |
| 6.1.6 homology group completion (centrality of π₀) | finite sets | `H_*(⊔BΣ_n)[ℕ⁻¹] = H_*(ℤ×BΣ_∞)`; the Pontryagin ring is commutative for symmetric monoidal M, so π₀ is central | the hypothesis holds for every input of 6.1.6 | none |
| §6.1a Spectra paragraph, Eilenberg–Mac Lane objects now cited as .1 | HZ; ΣHZ; sphere prespectrum `X_j = S^j` | .1: π_n HR = R at n = 0, 0 otherwise, so π₀HZ = ℤ; ΣHZ: π₁ = ℤ, π₀ = 0; π₀ = colim π_j S^j = ℤ | the Checks agree with the supplier | none |
| §6.1a derived two-adic completion, tower comparison now cited as .2 | HZ; H(ℤ/3); H(ℤ/2); fibre of the HZ unit | lim ℤ/2^a = ℤ₂, lim¹ = 0, against π₀HZ_(2) = ℤ_(2); on ℤ/3, 2^a is invertible, cofibres 0; on ℤ/2: H⊕ΣH, transitions (id, 0), limit H(ℤ/2), as in .2's 𝔽_p Check; π₋₁F(S[1/2],HZ) = Ext(ℤ[1/2],ℤ) = ℤ₂/ℤ, which equals G3.8's Check | agree | none |
| §6.8a perfect derived Hom, module comparison now cited as .1 | X = ℚ[0], Y = (ℚ →id ℚ); ℤ/p ⊗ᴸ ℤ/p | Hom⁰ = Hom¹ = ℚ, d(id) = id, so H⁰ = H¹ = 0 = Hom_D(X[j],Y) (Y acyclic); Tor₁(ℤ/p,ℤ/p) = ℤ/p, matching .1's Check | agree | none |
| C₂ contract row, now cited as .2 / `symmetricSpectra_equiv_spectra` | trivial action on ℤ; σ = −1 on ℤ | trivial: norm 2, difference 0, Ĥ^even = ℤ/2, Ĥ^odd = 0; σ = −1: norm 0, difference 2, parity reversed | the Checks agree | none |
| C01: the inherited contract against GeometricTopology §4.3.1 | m = 1: xy and x²+xy+y²; m = 2: two anisotropic planes | zeros: 3 = 2¹+2⁰ and 1 = 2¹−2⁰; Arf 1+1 = 0, zeros 1·1+3·3 = 10 = 2³+2¹ | the supplier states every clause | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes, at this head: "E5:spectra-comparison.2 Comparison with concrete spectra" (the heading is this pull request's) | yes: a symmetric monoidal `DK(SpΣ, W_st) ≃ Sp` preserving `Σ^∞ ⊣ Ω^∞`, shifts and mapping spectra | formerly the bare layer |
| 6.1.6 (*Needs:*) | GeneralizedCohomology G2.8 | yes: "2.8 Multiplicative infinite-loop construction" | yes: Γ-objects, group completion, Ω-spectrum theorem, permutative input | untouched words on a changed line |
| 6.1.1 (text and *Needs:*) | GeneralAlgebraicKTheory §2.1 | yes: "2.1 Exact categories and Quillen's category `Q(A)`" | yes: spans `X ↞ M ↣ Y` modulo isomorphisms of M fixing both legs, composition through `M ×_Y N`, normal form, Q of the opposite | untouched text |
| 6.1.2 (text and *Needs:*) | GeneralAlgebraicKTheory §§2.2–2.6 | yes | yes: §2.4 `π₁(BQ(E),0) ≅ ExactK₀(E)`; §2.5 `K_n = π_{n+1}BQ` with exact-functor maps; §2.6 products, opposites, filtered colimits | untouched text |
| 6.1.3 (text and *Needs:*) | GeneralAlgebraicKTheory §§1.1–1.4 | yes | yes: §1.1 natural-transformation homotopies and contractions; §1.4 Quillen's Theorems A and B, with B's base-change hypothesis | untouched text |
| 6.1.4 (text and *Needs:*) | GeneralAlgebraicKTheory §§5.2–5.11 | yes; the supplier has no §5.5, so the range is 5.2–5.4 and 5.6–5.11 | yes: §5.2 `S₀ = 0`, `S₁ = C`; §5.9 `\|iS_•A\| ≃ BQA`; §5.10 additivity; §5.11 relative S-delooping | untouched text |
| 6.1.5 (text and *Needs:*) | GeneralAlgebraicKTheory §§11.5–11.16 | yes | yes: §11.5 the inflation-sequence envelope with `Hom = lim colim`, swindle `id⊕T ≅ T`, suspension; §11.16 exact-category spectra, degree zero on the idempotent completion | untouched text |
| 6.1.7 (text and *Needs:*) | GeneralAlgebraicKTheory §§1.7, 2.4, 3.1–3.5, 3.12, 8.4, 10.10–10.11, 12.10 | yes | yes: §3.2 `P(R)`; §3.12 `ΩBQA ≃ B(S⁻¹S)`; §10.10 `ΛE = ΩL(E)` with the `[t]` transitions; §10.11 `π_{−n} ≅ LⁿK₀`; §12.10 Bass comparison; §8.4 `α = u⁻¹` | untouched text; the plus/Q comparison the text also invokes is stated in §3.14, outside the cited ranges |
| 6.1.7 (text and *Needs:*) | AlgebraicKTheory A0–A2 | yes: Layers 0–2 (A0–A2) | yes: A0 `Proj(R)` as right projectives, split; A1 stable GL and E; A2 `K₁ = GL∞/E∞` and `K₁ᴮ(Proj R) ≅ K₁(R)` on `[P,u]` | the Check `K₁(𝔽₂) = 0` against `GL₂(𝔽₂) ≅ S₃` is A2.3's own Check |
| 6.1.7 (text and *Needs:*) | AlgebraicKTheory A5 | yes: "5.1 Steinberg groups and the universal central extension", "5.2 K₂, …" | yes: `St∞ → E∞` universal central extension, `K₂` its kernel, `K₂(𝔽_q) = 0` (`kTwo_finiteField`) | agrees with the Check `K₂(𝔽₂) = 0` |
| 6.1.7 (text and *Needs:*) | AlgebraicKTheory A6 | yes: "6.3 The boundary and its matrix formula" | yes: `M(u) = {(a,b) \| uπ₁(a) = π₂(b)}`, `δ([u]) = [M(u)] − [Dⁿ]`, sign change when the legs are swapped | GeneralAlgebraicKTheory §8.4 gives the same `δ_A6([u]) = −∂[u]` |
| 6.1.1 and 6.1.5 (*Needs:*) | GrothendieckEulerForms Layer 0 | yes: "Layer 0: intrinsic exact structures and conflation-exact functors" | yes: `TauCeti.ExactStructure` with E0–E2op, `tfae_isPullback_of_isDeflation`, `conflation_baseChange`, opposite and induced structures | the inflation leg of a composite span is GeneralAlgebraicKTheory §2.1's, also cited |
| 6.1.7 (*Needs:*) | GrothendieckEulerForms Layers 1–2 | yes | yes: §2.1 `TauCeti.SplitK0`, §2.2 `TauCeti.ExactK0` with `ExactK0.fromSplit`, the split/exact comparison the text uses | untouched text |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes: "E5:spectra-comparison.1 Eilenberg–Mac Lane rings and the module comparison" | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | *Needs:* still cites the layer (N01) |
| §6.1a two-adic completion (text and *Needs:*) | E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes, in .2 | yes: G3.8 tower limits with projections; the `E/p^r` tower with (p, id) transitions, the maps from E and the completion unit | |
| §6.1a two-adic completion (*Needs:*) | GeneralizedCohomology G3.8–G3.9; EnhancedDerivedSheaves E5:presentability.2 / `spectra` | yes | yes: Milnor sequence (G3.8), `spectrumDerivedPrimeCompletion` (G3.9), *spectra* | untouched words |
| §6.1a Stable infinity categories (text and *Needs:*) | BordismFormalGroups F6.5, **Coherent model diagrams and stable enhancements** | yes: BordismFormalGroups' ownership list assigns this F6.5 identifier to GeneralizedCohomology G2.11, under the same heading | yes: G2.11 defines stability as a zero object, finite limits and colimits, and pushout squares exactly the pullback squares; functor quasicategories and limits | untouched text; a direct citation of G2.11 would skip the indirection |
| §6.1a Stable Ind completion (text and *Needs:*) | BordismFormalGroups F6.5, quotient/Ind sub-lane | yes: assigned to G2.11 in the same list | yes: G2.11's `Ind_κ(C)`, stable for small stable C, exact Yoneda, filtered-colimit universal property | untouched text |
| §6.1a Spectra paragraph (*Needs:*) | BordismFormalGroups F6.5 (Spaces, pointed-space operations) | yes: through G2.11's categorical model | yes: G2.11's Spaces, pointed ∞-categories and the suspension/loop adjunction | untouched words |
| §6.1a C₂ actions (text and *Needs:*) | BordismFormalGroups F6.5, "Local group actions and completion comparisons" | yes: "6.5 Local group actions and completion comparisons (F6.5)", which F6.5 owns itself | yes: projective BG-diagrams with coherent comparison, homotopy orbits and fixed points, transfer/norm, Tate cofiber, restriction/induction, lax monoidal naturality | its norm on induced objects is the identity, as the `Ind_1^(C₂) X` Check uses |
| §6.8a perfect derived enhancement (text and *Needs:*) | E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes, in .1 | yes: for commutative R, `Mod_{HR}(Sp) ≃ D(R)`, HR ↦ R[0], ⊗ ↦ ⊗ᴸ, shift, mapping spectra ↔ derived Hom | |
| §6.8a (*Needs:*) | EnhancedDerivedSheaves E0.6, E5:abstract.4, E5:presentability.2; BordismFormalGroups F6.5; DGAInfinity Layers 1, 5–7 | yes, each heading present | yes, as on `main` | untouched words |
| Supplier contracts, the two paragraphs at lines 3115 and 3117 | .1 (`eilenbergMacLane`, `moduleSpectra_equiv_derived`); .2 (`symmetricSpectra_equiv_spectra`, `symmetricSpectra_towerComparison`) | yes | yes: units, shifts, derived tensor and mapping spectra are each in .1's statement or Checks | |
| Supplier contracts table, lines 3162–3165 | .1 / three names incl. `moduleSpectra_equiv_derived_unit`; .2 (three rows) | yes | yes: .1's "Provide" list names all three; .2 holds the other two | |

- Changed lines: 12, each changing only an id (E5:spectra-comparison → .1 or .2). 0 headings, 0 layers and 0 declarations changed, and no layer or item removed: the record is kept.
- EnhancedDerivedSheaves at this head: every .1 or .2 citation here points at the section that holds the named object. No other open pull request adds a .1 or .2 to that layer.
- Other suppliers this pull request re-sections:
  - SuccessiveMinima: 1.1, 1.4, 1.5 and 1.8–1.10 are now headings with the same ids and content.
  - IntegralLattices: B2, B4 and B5 keep their ids.
  - ReductiveGroups (9B, Layer 9) and LieHighestWeight (Layers 0 and 5) are cited outside the re-sectioned layers.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by this pull request) gives 21 `sorry` warnings and no error. The 10 signature leads are false positives: the hypotheses are present as unnamed arrows, and the four flagged definitions need no finite-dimensionality.
- Automatic checks: all passed. The one inherited gap is C01.
- Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Changes outside the pull request's own folders: none. All 87 changed files are READMEs of folders the pull request owns.
- The pull request's text agrees with the head for this folder. This folder's change falls under "Citations elsewhere that name a single section's title or object now name that section", and "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory and HermitianFormsAndLattices; the change adds no object.
- HermitianKTheoryOfPoincareCategories consumes §6.8a and §6.10a from here, so this roadmap owns those.
- Quillen's S⁻¹S group completion and its homology theorem belong to StableHomotopyKTheory §§4.3–4.9, consumed by GeneralAlgebraicKTheory §1.6. This roadmap's 6.1.6 owns only the Γ-space adapter, its π₀ and the split-exact hermitian comparison.
- HermitianFormsAndLattices cites §§2.7 and 2.9 from here, so this roadmap owns them.

Source independence: changed passages only. The 12 changed lines carry no source locator and no new prose (ids only), so 0 passages were compared with 0 sources. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture through Ratner's theorems (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988). Layer 6 is Schlichting's hermitian delooping of exact categories (Schlichting 2010), the setting of the homotopy fixed point theorem of Berrick–Karoubi–Schlichting–Østvær 2015, cited in §6.1a. This rests on the README's Summary and References.

## Not verifiable

- The changed lines hold no source locator. None of the fifteen seeded targets has a statement or locator in the changed or affected text, so their locators were not read again.

## Source issues

- none

## For the human reviewers

- README References (Schlichting, *Hermitian K-theory of exact categories*) link the paper to a copy on another author's page. This text is untouched by this change; the open pull request #2772 drops that link.
