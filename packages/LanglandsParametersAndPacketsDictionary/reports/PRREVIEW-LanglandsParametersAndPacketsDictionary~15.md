# Review of LanglandsParametersAndPacketsDictionary (pull request #9352 at 9cae974)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 146 changed lines since `4dc9198`. The new Layer 8 (§§8.1–8.6), the changed overview and the added contract lines were read against DeBacker–Reeder §§3.2–4.5 and Fu §5, and every supplier citation of the new `*Needs:*` lines was resolved. One finding: §8.1 asserts for both coefficient fields that the label set S parametrizes the tame inertia maps that extend to Weil cocycles, which fails over `𝔽̄_ℓ` (a unipotent value at the tame generator). Five small corrections and two format notes, none blocking; one fact for the human reviewers (two sections rest on an unpublished preprint).

## R01 (P2) — Over `𝔽̄_ℓ` the set S of §8.1 does not parametrize the tame inertia maps that extend to Weil cocycles: a map with unipotent value at τ extends and has no label

§8.1 defines S "for each coefficient field" and then asks to "Show that S parametrizes the conjugacy classes of tame inertia maps that extend to Weil cocycles" (line 1379), where the layer's convention is that an inertia map has finite image and open kernel. In characteristic zero this is right: a finite-order element is semisimple, semisimple classes are `T̂/W`, and an extension exists exactly when `σ(s)` is W-conjugate to `s^q`. Over `k = 𝔽̄_ℓ` it is false as written. Take `G = GL₂` split, `ℓ ≠ p`, and send τ to `u = [[1,1],[0,1]]` through the quotient `I_E/P_E → ℤ/ℓ`. The image has order ℓ and the kernel is open, and `n = diag(q,1)` gives `n u n⁻¹ = [[1,q],[0,1]] = u^q`, so the map extends to `W_E/P_E`. Its class is no point of S (u is not conjugate into `T̂`), and it is not the class of the trivial map, which is the label `s = 1`. An implementer of the modular case is asked to prove a bijection that does not exist, and SmoothRepresentationsOfLocalGroups §SR.7.2 takes S "for the chosen coefficient field" from this section.

The smallest change is the hypothesis the labels actually carry: in characteristic ℓ, S parametrizes the classes of extendable tame inertia maps whose image has order prime to ℓ (equivalently, whose value at τ is semisimple); or state it for the semisimple part of the value at τ. The unipotent example above is then the negative-control Check.

## C01 — Layer 8 and SmoothRepresentationsOfLocalGroups Layer SR.7 now supply each other

§8.6 needs SmoothRepresentationsOfLocalGroups §§SR.7.5–SR.7.7 (line 1476), and the same pull request makes §§SR.7.2, SR.7.5 and SR.7.6 of that roadmap need §§8.1–8.3 here. Section by section the order is consistent (8.1 → 8.2 → 8.3 → SR.7.5 → SR.7.6 → 8.6), and the dependency check accepts it, so nothing is unschedulable; but until now this roadmap only consumed that one, and a reader of either README can no longer say which is the supplier. The description explains why the three layers travel together; the READMEs do not. Two ways to keep one direction would be: state the label set S where SR.7.2 first uses it (it depends only on `(T̂, W, σ, q)`) and move the parameter-dependent construction SR.7.5–SR.7.7 into Layer 8; or keep the split and say in `## Downstream consumers` (line 1480) that SmoothRepresentationsOfLocalGroups §§SR.7.2, SR.7.5–SR.7.6 use §§8.1–8.3, which that list does not mention.

## C02 — §8.4 gives no locator for its criterion

§8.4 (lines 1427–1437) is the only section of the layer without a source. Its argument is the one in the proof of Lemma 5.1.1 of Fu (pp. 55–56): two points of a finite scheme over a ring of S-integers that agree after reduction at infinitely many primes are equal. Two things differ and are worth one clause each: the source specializes points of `(T̂/W)` fixed by Frobenius, not trace values of a faithful representation, and it takes triviality on wild inertia from the literature, whereas §8.4 derives it from the trace identities on all powers. Cite the lemma as the origin of the route and say that the wild-inertia step is this roadmap's own derivation.

## C03 — The docstring of `Suggested.lean` does not name the Layer 8 statements

The overview now says of the tame regular case that the roadmap "proves that inertia and the connected central character determine the parameter" (lines 12–13), and §8.6 states the packet bijection. `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/Suggested.lean` still lists three headline theorems and says what each lacks; the two new ones are not named. They are not statable for the reason already given there (no dual group `Ĝ` with its pinned Frobenius action at the pins), so one bullet saying so is all that is missing.

## C04 — Another open pull request adds SmoothRepresentationsOfLocalGroups §§SR.7.1 and SR.7.2 too

Pull request #3027 adds sections with the ids SR.7.1 and SR.7.2 to the same roadmap. The second to merge renumbers its addition and its citations; if that is this one, the citations of §§SR.7.5–SR.7.7 in §8.6, in the scope list and in the supplier contracts follow the new ids.

## C05 — The description does not say which suppliers this roadmap gains

The description lists what each roadmap receives but not that LanglandsParametersAndPacketsDictionary gains two suppliers, DeligneLusztigTheory (§§1.8, 3.1) and ReductiveGroupsPartIII (§§0.3, 0.5), and new uses of ClassFieldTheory §7.1 and EndoscopicTransferAndUnitaryTraceComparison §§1.1–1.2, 1.11. A sentence would do: "Layer 8 adds DeligneLusztigTheory and ReductiveGroupsPartIII as suppliers of this roadmap."

## N01 — §8.1 declares a Lean definition that `Suggested.lean` does not have

The fenced definition `DepthZero.IsTameFrobenius` (lines 1385–1393, in §8.1) elaborates on its own, but "How to read the build" says that proposed names are written in prose and that `Suggested.lean` declares nothing. Either say there that §8.1 carries one illustrative predicate, or give the relation in prose only; the displayed formula above it already states it.

## N02 — Two supplier subsections do not list their Layer 8 uses

`### From TauCetiRoadmap.ClassFieldTheory` and `### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison` received no Layer 8 line, although §8.3 uses ClassFieldTheory §7.1 and §§8.2–8.3 use EndoscopicTransferAndUnitaryTraceComparison §§1.1–1.2 and 1.11; the other five suppliers of the layer did. In the scope list, the new item on compact induction (line 1523) ends with a comma where its neighbours end with a semicolon.

## Previous findings

The previous review of this folder (of another pull request) had no finding, no small correction and no format note; there is nothing to account for.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.1 | ReductiveGroups §§4.2–4.3 | yes | yes | diagonalizable groups and tori: the isogenies `q − wσ` and their kernels |
| 8.1 | ReductiveGroups §7.5 | yes | yes | centralizers of semisimple elements over an algebraically closed field of any characteristic |
| 8.1 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes | yes | dual group with Galois action; L-group |
| 8.2 | ReductiveGroups §§4.2–4.3, 7.5 | yes | yes | as for 8.1 |
| 8.2 | ReductiveGroupsPartII §RG2.1.5 | yes | yes | `π₁(G)` and the Kottwitz homomorphism, for the quotient by coroots and Frobenius coinvariants |
| 8.2 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes | yes | as for 8.1 |
| 8.2 | EndoscopicTransferAndUnitaryTraceComparison §§1.1–1.2 | yes | yes | Tate–Nakayama for tori over a local field of characteristic 0; E is p-adic |
| 8.2 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | Kottwitz's map `H¹(F,G) → π₀(Z(Ĝ)^Γ)^D`, characteristic 0 |
| 8.3 | ClassFieldTheory §7.1 | yes | yes | local reciprocity and its normalizations; the torus formula is this section's own target |
| 8.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | as for 8.2 |
| 8.3 | ReductiveGroupsPartII §RG2.3.2 | yes | yes | lft Néron model of a torus over a discrete valuation ring; opening paragraph read, the congruence quotient is §8.3's own step |
| 8.3 | DeligneLusztigTheory §1.8 | yes | yes | geometric conjugacy of pairs `(T, θ)` |
| 8.3 | DeligneLusztigTheory §3.1 | yes, at this head | yes | `X/(F_w − 1)X ≅ T^{F_w}` with the chosen roots of unity, and the dual-torus point of a character |
| 8.4 | ReductiveGroupsPartIII §0.3 | yes | yes | `C(G) ≅ O(T)^W` over any field, hence a finite generating family |
| 8.4 | ReductiveGroupsPartIII §0.5 | yes | yes | traces of representations separate semisimple classes over an algebraically closed field; used over ℂ |
| 8.5 | ReductiveGroups §§4.2–4.3, 7.5 | yes | yes | surjectivity of an isogeny of tori on points; centralizer of `s^q` |
| 8.6 | SmoothRepresentationsOfLocalGroups §§SR.7.5–SR.7.6 | yes, at this head | yes | `u_λ`, `π_λ`, and `[u_λ,π_λ] = [u_μ,π_μ]` iff `λ − μ ∈ (1−d)X` |
| 8.6 | SmoothRepresentationsOfLocalGroups §SR.7.7 | yes, at this head | yes | reduction of the finite type away from p and the order of the finite quotient |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.1 relation `n σ(s) n⁻¹ = s^q` and the Lean predicate | L-group product `(g,w)(g′,w′) = (g·w(g′), ww′)`, `φ(τ) = (s,1)`, `φ(F) = (n,F)` | `(n,F)(s,1)(n,F)⁻¹ = (nσ(s)n⁻¹, 1)`; relation `FτF⁻¹ = τ^q` gives `s^q`; predicate `n * σ s = s^q * n` is the same after right multiplication by n | holds | none |
| 8.1 finiteness and order prime to p | `G_m`, σ = 1; general `wσ` of order m | `G_m`: S = `μ_{q−1}`, q − 1 points. General: `wσ(s) = s^q` gives `s^{q^m} = s`, order divides `q^m − 1` | holds | none |
| 8.1 "S parametrizes" in characteristic 0 | `GL₂(ℂ)`, s = diag(a,b) | finite order ⇒ semisimple; classes = `T̂/W`; extension iff `{a^q,b^q} = {a,b}` | holds | none |
| 8.1 "S parametrizes" in characteristic ℓ | `GL₂(𝔽̄_ℓ)`, τ ↦ `[[1,1],[0,1]]`, n = diag(q,1) | `n u n⁻¹ = [[1,q],[0,1]] = u^q`; order of image ℓ; u not in any torus | fails | R01 |
| 8.2 conversion `φ(Φ) = σ⁻¹(φ(F)⁻¹)` | `(n,F)⁻¹` | `(σ⁻¹(n⁻¹), F⁻¹)`; DeBacker–Reeder's Frob satisfies `Frob⁻¹ x Frob = x^q`, so it is geometric | holds | none |
| 8.2 `torsion(X/(1−d)X) ≅ Irr(π₀(T̂^d̂))` | `PGL₂` (`Ĝ = SL₂`), X = ℤ, d = −1; `GL₂`, d the swap | `PGL₂`: `X/2X = ℤ/2`, `T̂^d̂ = {±1}`, two characters. `GL₂`: `X/(1−d)X ≅ ℤ` by the sum, torsion 0, `T̂^d̂` = scalars, connected | holds; DeBacker–Reeder (15) | none |
| 8.2 Check (`PGL₂`, diag(−1,1)) | permutation matrix w | `w·diag(−1,1)·w⁻¹ = diag(1,−1) = −diag(−1,1)`, the same class in `PGL₂`; centralizer = normalizer of the torus, two components | holds | none |
| 8.3 isomorphism `T̂/(1−d̂)T̂ ≅ Ĝ_ab/(1−σ⁻¹)Ĝ_ab` (sampled) | `GL₂`, d the swap; `GL₁` | `GL₂`: `(1−d̂)T̂ = {(a,a⁻¹)} = T̂ ∩ SL₂`, quotient `≅ ℂ^×` by det, = `Ĝ_ab` with σ trivial. `GL₁`: both sides `ℂ^×`. DeBacker–Reeder's `ϑ̂` is the transpose of the arithmetic action, i.e. `σ⁻¹` | holds; DeBacker–Reeder (16), p. 828 | none |
| 8.4 criterion (sampled) | ψ wild-ramified candidate; cyclic group of order 2 | differences `χ_i(ψ(g)) − χ_i(φ(g))` divisible by infinitely many primes ⇒ 0; on `P_E` all power traces equal dim ⇒ unipotent of finite order ⇒ 1; then ψ factors through the procyclic tame quotient and `ψ(τ) ~ s`. Check: `1 ≡ −1 mod 2` only | holds | C02 (locator) |
| 8.5 uniqueness | `SL₂` (`Ĝ = PGL₂`), θ = inversion; `GL₁`; non-elliptic `GL₂` | `PGL₂`: `u ↦ u⁻²` surjective on `T̂`, fixed group `{±1}` finite. `GL₁`: `Ĝ_der = 1`, ψ determined by hψ. Centralizer of `s^q` = centralizer of s since `gcd(q, ord s) = 1` | holds; Fu Lemma 5.2.1, pp. 57–58 | none |
| 8.5 Checks | θ = swap, u = diag(1,a); s = diag(a,b), `a ≠ b ∈ μ_{q−1}`, Frobenius 1 and diag(2,1/2) | `u⁻¹θ(u) = diag(1,a⁻¹)·diag(a,1) = diag(a,a⁻¹)`; both Frobenius values commute with s = `s^q`, det 1; a conjugator fixing s lies in `T̂` and fixes both, so not conjugate; needs q > 2 | holds | none |
| 8.6 bijection `Irr(C_φ,ω) → Π(φ,ω)` | split `GL₁`; split `GL₂`, d the swap; `PGL₂` | `GL₁`: `X/(1−d)X = ℤ`, one member. `GL₂`: one member, `H¹ = 1`. `PGL₂`: two classes of λ, one on each pure inner form | holds; DeBacker–Reeder Theorem 4.5.3, p. 833, with Lemma 4.5.2, p. 832 | none |
| Overview, lines 12–13 ("inertia and the connected central character determine the parameter") | against §§8.4–8.5 | §8.5 gives it for elliptic φ with torus centralizer; the non-elliptic Check of §8.5 shows the hypothesis is needed and the overview restricts to that case | holds | none |

- Source locators checked against the text: DeBacker–Reeder §§3.2–3.4, 4.1, 4.2, 4.3 with (15), (16) and Lemma 4.3.1, 4.4, 4.5 with Lemmas 4.5.1–4.5.2, Theorem 4.5.3 and Remark 4.5.4 (printed pp. 820–833); Fu abstract, Theorems 1.0.6–1.0.7, §1.7, §5.1 with Lemma 5.1.1, §5.2 with Lemma 5.2.1 and Corollary 5.2.2 (printed pp. 55–58; fu-depth-zero-shtukas lines 2433–2589). Both reference entries of the README agree with the texts.
- Cross-roadmap citations resolved: 18 rows above, 15 on main and 3 at this head; none missing.
- Library declarations: none added; the fenced predicate of §8.1 elaborates alone, with type `{G} → [Mul G] → [Pow G Nat] → Nat → (G → G) → G → G → Prop`.
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 896 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/Suggested.lean`: no error, no warning (the file is unchanged against main).
- The README at the merge base against the head: 8 layers kept with their ids and titles, 0 headings removed, 9 added; the six deleted lines are overview and guide sentences rewritten in place.
- Fingerprints: 41 units of this folder change, each through the opening material only; the record classes them `editorial` in one entry (`sections = 41`), and the texts of Layers 0–7 are identical at the merge base and the head, so `editorial` stands. Outside the folder the pull request changes only DeligneLusztigTheory, SmoothRepresentationsOfLocalGroups and its two record files.
- Overlap check: read KottwitzGerbsAndGlobalIsocrystals, LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, GaloisParametersForLAlgebraicRepresentations; nothing shared. Pull request #6810 also changes this roadmap and the two heads merge cleanly.
- Downstream use: the packet bijection of §8.6, 5 clauses: φ tame regular semisimple elliptic → §8.2; `C_φ`, `ρ_λ`, `r(λ)` → §8.2; torus character → §8.3; `u_λ`, `π_λ` and their equivalence → SmoothRepresentationsOfLocalGroups §§SR.7.5–SR.7.6; the pure twist in the equivalence relation → §5.2. Downstream use: uniqueness of §8.5, 4 clauses: φ → §8.2; `h : Ĝ → Ĝ_ab` → §8.3; conjugate inertia → §8.1 (in characteristic 0); `[hψ] = [hφ]` → §0.3.
- Filed text: none found.

Source independence: 9 passages compared with 2 sources (changed passages only), none shared beyond formulas; largest share among the added locators debacker-reeder, 5 of 10; contents compared with DeBacker–Reeder §§4.1–4.5: independent (§§8.2, 8.3, 8.6 correspond to 4.1, 4.3, 4.5; §§8.1, 8.4, 8.5 have no counterpart there and 4.4 is in another roadmap).

Research link: Layer 8 states the parameter side of DeBacker–Reeder (2009), whose Theorem 4.5.3 is §8.6, and the uniqueness lemma that Fu (2026, preprint) uses to compare Fargues–Scholze and DeBacker–Reeder parameters of depth-zero regular supercuspidals; rests on both sources as read and on the README's §8.6.

Scope: mainstream mathematics — Layer 8 is DeBacker–Reeder, Annals of Mathematics 169 (2009), 795–901, venue read on the journal's page; §§8.4–8.5 follow Lemmas 5.1.1 and 5.2.1 of Fu, arXiv 2610.16445v1 (unpublished), on notions that refereed paper states; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- DeBacker–Reeder §§2.7–2.8 (the map r and Lemma 2.7.2), which §8.2 uses through "Kottwitz duality" and the reference entry names: only their headings and the uses of them in §§4.2–4.5 were read.
- ReductiveGroupsPartII §RG2.3.2 beyond its opening paragraph: that it gives the first congruence subgroup of the bounded subgroup of an unramified torus was not read.

## Source issues

- none

## For the human reviewers

- Licence: §8.5 (and the route of §8.4) rests on C. Fu, arXiv 2610.16445v1, an unpublished preprint of October 2026 whose main theorems are conditional on its Assumptions 2.4.1 and 4.3.1; Lemma 5.2.1 itself uses neither. README References, first list.
