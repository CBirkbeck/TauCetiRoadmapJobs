# Review of ArithmeticGaloisDuality (pull request #7247 at 962a306)
**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `3eab654`: accepted. The rewritten proof sketch of Neumann's theorem in §R02.7.2 now runs the Kummer step over `F(μ_p)` inside `𝓛_S` and returns to `𝓜/𝓛` by Hochschild–Serre; each step was recomputed and holds, including on the real-closed instance that broke the earlier sketch. One small correction and one format note remain, neither blocking. The new NSW locators could not be read against the book, which is left to the human reviewers.

## C01 — The Brauer embedding in the sketch of §R02.7.2 is this roadmap's §R02.4.4, not §R02.3.3.

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, §R02.7.2, lines 7565–7567, the sketch says the `p`-part of `H²(G_S(F'), E_S)` “embeds into the sum of the `p`-parts of the Brauer groups of the completions of `F'` at `S` (§R02.3.3; …)”. §R02.3.3 gives the sequence `0 → E_S → J_S → C_S → 0`, the `P`-class formation and the Kummer sequence, but no Brauer comparison. The identification of `H²(G_{L,S_L}, E_S)(p)` with the kernel of the invariant sum on `⊕_{w∈S} Br(L_w)(p)` is stated in §R02.4.4, in the equivariant S-unit comparisons (lines 3470–3498). An implementer following the pointer finds only half of the input. Writing “(§§R02.3.3 and R02.4.4; …)” there is enough; both sections are already on the `*Needs:*` line, so no dependency changes.

## N01 — Untouched text: the tower comparison names of §D7.1 still omit their namespace.

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4625–4626, 4648, 7859–7860 and 8102, `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` live under `TauCeti.CompactCoefficients` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`). Inherited; it belongs to a separate change.

## Previous findings

- R01 — repaired: §R02.7.2, lines 7558–7560: “`F' ⊆ 𝓛_S`; it need not lie in `𝓜`, so the computation takes place over `F'` inside `𝓛_S`, which contains the compositum `𝓜F'`”; the return to `𝓜/𝓛` is the Hochschild–Serre step of lines 7575–7580.
- N01 — not repaired: untouched; written again above as a format note.
- N02 — repaired: the module docstring of `Suggested.lean`, lines 44–56, names the three results of R02.7 and the carriers each lacks.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.7.2 sketch: `F ⊇ ℚ_{S_p}(p)` for `p`-`S_p`-closed `F` | `F` real closure of `ℚ`, `p=3` | `F·ℚ_{S_3}(3)/F` pro-3, unramified outside 3: trivial | `ℚ_{S_3}(3)` is the cyclotomic `ℤ₃`-extension, totally real, inside `F` | Consistent | None |
| Sketch: local degrees divisible by `p^∞` | cyclotomic `ℤ_p`-tower, `ℓ≠p` and `ℓ=p` | `ℓ` has infinite order in `1+pℤ_p`: decomposition group open | at `p` totally ramified, degree `p^n` | Holds at every finite place | None |
| Sketch: `F' ⊆ 𝓛_S`, need not lie in `𝓜` | `𝓜=𝓛=F` real closed, `p=3` | `[F(μ₃):F]=2`, unramified outside 3 ⊆ `S` | `[𝓜:𝓛]=1` | `F'⊆𝓛_S`, `F'⊄𝓜`; sketch no longer needs inclusion | None |
| Sketch: `H²(G_S(F)) ≅ H²(G_S(F'))^Δ` | `#Δ` divides `p−1`; `p=2` | `Hⁱ(Δ, 𝔽_p-module)=0` for `i≥1` | `p=2`: `Δ=1`, identity | Restriction iso onto invariants | None |
| Sketch: Kummer sequence in degree 2 | `E_S` `p`-divisible since `S⊇S_p` | `H¹(E_S)/p → H²(μ_p) → H²(E_S)[p]` exact | `H¹(G_S(F'),E_S)=Cl_S(F')` | `0→Cl_S/p→H²(μ_p)→H²(E_S)[p]→0` | None |
| Sketch: `((Cl_S(F')/p)(−1))^Δ` is the `ω`-part | `δ` acts on `a⊗ζ^{−1}` by `ω(δ)^{−1}δa` | invariants: `δa=ω(δ)a` | `(Cl(p)/p)^ω = Cl(p)^ω/p` (eigenspaces exact, `p∤#Δ`) | Zero when `Cl(p)^ω=0` | None |
| Sketch: `Cl_{S_p}(F')[p]` has no `ω`-part | source `H¹(G_{S_p}(F'),μ_p)=H¹(ℤ/p)(1)` | `ω`-part of `X(1)` is `X^Δ=H¹(G_{S_p}(F),ℤ/p)` | `0`, as `F` is `p`-`S_p`-closed | `Cl[p]^ω=0`, hence `Cl(p)^ω=0` | None |
| Sketch: return to `𝓜/𝓛` | `E₂^{a,b}=H^a(Gal(𝓜/𝓛),H^b(G_S(𝓜)))` | `H^b(G_S(𝓜))=0` for `b=1` (closed), `b=2` (step 1), `b≥3` (`cd_p≤2`) | only row `b=0` survives | Inflation iso; target `0` for `i≥2` | None |
| R02.7.2 conclusion | `𝓜=𝓛` real closed, `p=3`, `S` all places | `Gal(𝓜/𝓛)=1`, `Hⁱ=0` | `G_S(𝓛)=C₂`, `Hⁱ(C₂,ℤ/3)=0`, `i≥1` | Agrees | None |
| R02.7.2 corollaries | `𝓜=k_S(p)`, `𝓛=k_T(p)`, `T⊇S_p` | `𝓛` is `p`-`T`-closed, hence `p`-`S_p`-closed | pro-`p` with `H²=0`: `cd_p≤1` | Agrees | None |
| R02.7.2 `S` convention | `𝓛=ℚ_S(3)`, `S={3,∞}` (third Check) | `S` pulled back from `ℚ` | `𝓛_S=⋃ k'_S𝓛` over finite `k'⊆𝓛` | Limit arguments defined | None |

The rows of the previous review for untouched statements stand as in that review, of `3eab654`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.7.2 | ClassFieldTheory Layer 5 | yes | yes | Local Brauer group and invariant; restriction multiplies by the local degree. |
| R02.7.2 | ClassFieldTheory Layer 11 | yes | yes | Global class formation behind §R02.3.3. |
| R02.7.2 | ProfiniteCohomology Layer 9 | yes | yes | Hilbert 90 and Kummer theory. |
| R02.7.2 | ProfiniteCohomology Layer 11 | yes | yes | Cohomological dimension; pro-`p` with `H²=0` has `cd_p ≤ 1`. |

- Changed passages: 2 (the statement and sketch of §R02.7.2 with its needs and the layer's Dependencies; the module docstring); 8 proof steps recomputed, 0 failing.
- In-roadmap inputs opened: §R02.2.1 (Hochschild–Serre), §R02.3.3 (Kummer sequence for S-units, `H¹(G_S,E_S)≅Pic`), §R02.4.4 (`cd_ℓ(G_S)≤2`; the `p`-primary Brauer comparison). ClassFieldTheory §13.1 is no longer used and is dropped from both lists consistently.
- Consumers: StableSetsOfPrimes cites §R02.7.2 at 5 places; all take `S` from a number field, as the added convention requires.
- Docstring claims checked: `maxUnramifiedOutside` is declared over `[NumberField K]` from `HeightOneSpectrum (𝓞 K)` (`Suggested.lean`, line 94); `ContinuousCohomology.tateShafarevich` is Mathlib's (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`).
- Automatic checks: the worker reports every check passed. Own runs: `depcheck: 76 roadmaps, 278 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`; `signs: 0 problem(s)`; elaboration of `Suggested.lean` gives `sorry` warnings only; no Lean declaration changed.
- Fingerprints: 243 transitions, all recorded and read as editorial, 0 problems; §R02.7.2 is new in this pull request and has no entry to classify. Nothing changed outside the pull request's three folders and its record. `core = true` is present.
- Pull request text: no sentence contradicted by this head; §R02.7.2 is still described correctly.
- Filed text: none found.

Overlap check: read SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa, EulerSystemsAndKolyvaginSystems; nothing shared (the change adds no object; ownership as in the previous review).

Source independence: changed passages only; 0 passages could be compared, since the one source of the changed text, NSW, is not readable; the sketch's order (Kummer over `F(μ_p)`, class-group eigenspace, Hochschild–Serre) is forced by the argument. No layer added, removed or reordered.

Research link: the added layer provides the prime-space, cohomological and localization inputs used for stable-set Riemann existence and dimension results in StableSetsOfPrimes §§3.2, 4.1–4.3, which cite Ivanov (2016). This connection rests on those README statements; the arithmetic tools are attributed to Neukirch–Schmidt–Wingberg, Chapters IX–X.

Scope: mainstream mathematics — arithmetic Galois cohomology; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323, second edition (2008), verified on the publisher and author pages. The added targets are established number-field theory, with no source owned by `0stellensatz` identified; the existing Galois-cohomology library and cited suppliers provide their foundation.

## Filed text

Filed text: none found.

## Not verifiable

- NSW Thm. 10.4.2 (its case (ii) and the standing convention of §10.4 on `S`), Lemma 10.4.6, Cors. 10.4.3 and 10.4.7, Prop. 8.3.11 (iii) and Thm. 7.1.8 (i): no legal copy of the book could be read (the author's page serves its landing page in place of the PDF). The mathematics of each cited step was recomputed independently; the theorem numbers and the description of NSW's proof were not checked.
- The seeded sample targets lie outside the changed passages and were not reopened.

## Source issues

- none

## For the human reviewers

- Not tested: NSW is the principal source for Layer R02.7. Its publisher and author records are readable, but its text was not; the wording, the exact locators (now also 7.1.8, 8.3.11, 10.4.3, 10.4.7) and the arrangement still require comparison with the book.
