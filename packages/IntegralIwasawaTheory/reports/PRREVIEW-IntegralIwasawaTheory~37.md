# Review of IntegralIwasawaTheory (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `2eed295`. The two added sections were checked against their sources at every locator: §10.5a (the `Ш` kernels and étale wild kernels as twisted coinvariants of the split Iwasawa module) against Schneider 1979 and Kolster–Movahhedi 2000, and §12.3a (Kolster's special-value formula for characters of order prime to p) against Kolster 2009, Theorem 3.3. The twist directions, the `χ⁻¹` convention, the independence of S and every Check were recomputed, and all of them hold; so do the new sentence on ArithmeticKTheory §6.9 and the two new reference entries. Accepted, with one small correction (§12.3a credits §10.4 with the absence of finite submodules, which §10.4 assumes and §2.6 proves) and two format notes, none of them blocking. One question is left for the human reviewers: the host of the Kolster 2009 notes.

## C01 — §12.3a credits §10.4 with the absence of finite submodules, which §10.4 only assumes and §2.6 proves

A reader who follows the route of §12.3a to find out why `X_ψ(−n)^Γ=0` is sent to a section that takes this fact as a hypothesis. The route (README line 1936) cites "§10.4 for the Euler quotient and the absence of finite submodules". But §10.4 (line 1633) says only that *if* M has no nonzero finite submodule, then its invariants vanish. The absence for `𝔛_S(K_∞)`, for every number field and every finite `S⊇S_p∪S_∞`, is a conclusion of §2.6 (`weakLeopoldt_iff` with `cyclotomic_weakLeopoldt`, line 427). It passes to `X_ψ` because ψ has order prime to p, which makes `X_ψ` a direct summand of `𝔛_S⊗O_ψ`. The sentence would read "§10.4 for the Euler quotient, and §2.6 for the absence of nonzero finite submodules", with §2.6 added to the *Needs:* line.

## N01 — The two new target names are in code font but declared nowhere

`twistedSplit_coinvariants` (§10.5a, line 1676) and `oddPrime_specialValueEuler_abelian` (§12.3a, line 1926) are not declared in `Suggested.lean`. The README already writes its other targets this way (`twistedRamified_coinvariants`, `oddPrime_specialValueEuler`), so writing them in prose, as the house style asks, is the author's call.

## N02 — Two *Needs:* lines omit an input their text uses

The first Check of §10.5a uses §3.1, which its *Needs:* line (line 1687) does not list. The passage to `E(μ_p)` in §12.3a uses restriction and corestriction for an extension of degree prime to p (ProfiniteCohomology Layer 6). Neither its *Needs:* line (line 1938) nor Layer 12's Dependencies mention that layer: the Dependencies name it only for §12.7.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.5a, `Ш²(E_m,ℤ_p(i)) ≅ X′(i−1)_{Γ_m}` | p=3,5,7 regular, `E=ℚ(μ_p)`; p=37, `E=ℚ(μ₃₇)` | regular: X′=0, both sides 0. p=37: X′=X, its ω⁵-part is ℤ₃₇ (37∣B₃₂), coinvariants `ℤ₃₇/(αu^{i−1}−1)≠0` for every i≠1 | holds | none |
| §10.5a, direction of the twist | §10.5 at the layer `E_m` with n=1−i | `H¹(ℚ_p/ℤ_p(1−i))=Hom_{Γ_m}(𝔛,ℚ_p/ℤ_p(1−i))=(𝔛(i−1)_{Γ_m})^∨`; −n=i−1, not 1−i | matches the statement | none |
| §10.5a, local step for `Ш¹` | δ generating an open decomposition group in Γ_m; i=1 | `H¹(⟨δ⟩,ℚ_p/ℤ_p(1−i))=ℚ_p/ℤ_p/(κ(δ)^{1−i}−1)=0` for i≠1; at i=1 it is `ℚ_p/ℤ_p≠0` | i≠1 needed and sufficient | none |
| §10.5a, first iso from duality | Schneider §2 Satz 5(i) with n=1−i | `Ш¹(ℚ_p/ℤ_p(1−i))` dual to `Ш²(ℤ_p(i))`; for odd p the infinite places add 0 | holds | none |
| §10.5a, every number field K | K=ℚ, p regular; K=ℚ, p=37 | regular: both sides 0 (`WK₂(ℚ)=0`). p=37: Δ-coinvariants ≠0 iff `ω^{i+4}=1`, i.e. i≡32 mod 36; `v₃₇(B₃₂/32)≥1` | consistent | none |
| §10.5a, `Ш²` is `WK^ét_{2i−2}` for i≥2 | Kolster–Movahhedi §1 p. 41 with `S=S_p∪S_∞` | same kernel; at i=2 the classical `WK₂{p}` (their p. 35) | holds | none |
| §10.5a, Check 1 | p=3,5,7 | one prime above p, totally ramified; `Cl(ℚ(μ_p))(p)=0` ⇒ `X_∞=0` (§3.1) ⇒ X′=0 | true | N02 (§3.1) |
| §10.5a, Check 2 | i=1, `Γ_m≅ℤ_p` | `H¹(Γ_m,ℚ_p/ℤ_p)=Hom(ℤ_p,ℚ_p/ℤ_p)=ℚ_p/ℤ_p` | true | none |
| §12.3a formula, χ=1 | F=ℚ: (p,n)=(3,2), (5,4), (691,12) | (3,2): `v₃(ζ_S(−1))=−1`, `v₃(w₂)=1`, total 0 (K₂(ℤ)=ℤ/2); (5,4): −1+1=0; (691,12): 1+0=1 | matches the known K-groups | none |
| §12.3a formula, χ≠1 | F=ℚ, p=3, `E=ℚ(μ₃)`, χ=ω, n=3 | `L(−2,χ₋₃)=−2/9`, v₃=−2; H⁰ is the ω-part, of order 9; total 0, and `𝔛_S(ℚ_∞)=0` | consistent | none |
| §12.3a, the `χ⁻¹`-part of H² | `E=ℚ(μ_p)`, Herbrand–Ribet with Kummer | `(H²/p)^{(χ)}≅(Cl/p)^{(χω^{1−n})}`, nonzero iff χ=ω^{n−k} with p∣B_k, and then p∣`L(1−n,ω^{k−n})` | H²_{χ⁻¹} goes with L(1−n,χ) | none |
| §12.3a, change of S | v∉S; χ unramified, resp. ramified, at v | the χ⁻¹-part of `⊕_{w∣v}H¹(k_w,ℤ_p(n−1))` has `v_p` equal to `d_χ v_p(1−χ(v)Nv^{n−1})`; if χ is ramified, both sides are unchanged | S need not contain ramified primes | none |
| §12.3a, Check 2 | `E=ℚ(μ₇)`, p=7, n=2, χ=ω⁴ | 2 has f=3, g=2; `Ind(ω|_D)=ω⊕ω⁴`; `1−2χ(2)≡4`, `1−2χ⁻¹(2)≡0` mod 7; `v₇(1−2ω(4))=1` | true | none |
| §12.3a, passage to `E(μ_p)` | `[E(μ_p):E]` prime to p | restriction identifies `H²(O_{E,S})` with the `Gal(E(μ_p)/E)`-invariants; χ is trivial there, so the χ⁻¹-parts agree | holds | N02 |
| ArithmeticKTheory sentence | its §6.9 in degree i−1 | `Sha²_(i−1,p)` uses `ℤ_p(i)`; i=2 gives degree 1; for odd p the archimedean terms drop | holds | none |
| §10.4 as cited by §12.3a | §10.4 against §2.6 | §10.4 assumes the absence (line 1633); §2.6 concludes it (line 427) | the pointer is wrong | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.5a | ProfiniteCohomology Layers 5–12 | yes, on main: §5.4 inflation–restriction, Layer 6 corestriction, Layer 11 cohomological dimension | yes: degree-one inflation–restriction for Γ_m and for decomposition groups; `cd_p ℤ_p=1` | already a supplier (§§2.0, 10.0) |
| §12.3a | LFunctions Layer 5 | yes, on main: finite-order Hecke L-functions, §5.5 continuation | yes: `L_S(1−n,χ)` for a finite-order character of a totally real field | already a supplier (§6.0, Layer 1) |
| Downstream consumers (ArithmeticKTheory paragraph) | ArithmeticKTheory §6.9 `cohomologicalWildKernel` | yes, on main and at this head | yes: the kernel of `H²(O_{F,S},ℤ_ℓ(i+1))` at the places of S; degree i−1 gives `ℤ_p(i)` | a consumer, no supply edge |

- Source locators checked against the text: 10. Schneider §2 Satz 5, p. 186 (Schneider1979 line 236); §6 Lemma 1, pp. 199–200 (lines 729–756, read twice); Kolster–Movahhedi §1, p. 41 (line 234) and §3, p. 60 (lines 873–884); Kolster 2009 Corollary 2.2, p. 10; Propositions 3.1–3.2, p. 14; Theorem 3.3, p. 15; and, for §10.4, Lemmas 1.1–1.2, pp. 6–7. Printed pages were read from the running heads.
- Internal citations of the new sections resolved: §§0.3, 2.0, 2.3, 3.5, 10.4, 10.5, 12.1 (`wilesMainConjecture`, strong form for prime-to-p order), 12.3, and §2.6 for C01. Cross-roadmap citations resolved: 3 (table above).
- The record: 0 headings, layers or items removed; 2 headings added; no section tag touched. `Suggested.lean` is byte-identical to the merge base, so no library declaration was opened.
- Automatic checks: all passed. The `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/IntegralIwasawaTheory/Suggested.lean` gives 16 `sorry` warnings and nothing else; the file has no `set_option`.
- Dependency check: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`. The pull request changes nothing outside its own folders.
- Title and description: the sentence on this folder (§§10.5a and 12.3a, with their sources) agrees with the head. The conflict with #3027 in this README has a stated order (this part merges first, then main is merged into #3027).
- Seeded sample: 10.5a was checked in full. The other fourteen targets lie in untouched text that the change does not affect; of them only §10.4 was read, as an input to §12.3a.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; none of the three states either new object. Also read, for the two new objects:
- ArithmeticKTheory §6.9 defines the same kernel. It is a consumer and owns the K-theory comparison; this roadmap owns the Iwasawa description.
- ArithmeticGaloisDuality §D7.6a, added by this pull request and later in the merge order, states the lattice `Ш` duality that §10.5a takes from its own §2.0. The README's consumer paragraph already places §§D7.3–D7.7 on that common domain, so the owner is this roadmap.
- UniformWildKernelBounds §1.1 proves the `Ш¹` identification from §10.5 at the head of #3292, and cites §10.5a for odd ℓ at the head of #3027.
- BernoulliBoundsForClassGroupEigenspaces 12.1 cites §12.3a at the head of #3027.

The owner of both objects is IntegralIwasawaTheory.

Source independence: changed passages only. 10 passages compared with 3 sources (Schneider 1979, Kolster–Movahhedi 2000, Kolster 2009): the definitions, statement, extension paragraph, route and Checks of §10.5a, and the statement, duality clause, route and Check 2 of §12.3a. The longest shared run is five words, in hypothesis lists that the mathematics forces (KolsterMovahhedi2000 line 873; Kolster 2009, Theorem 3.3). Largest share in the README: Dasgupta–Kakde, about 59 of about 300 locator citations. Contents not compared: no layer was added, removed or reordered.

Research link: §10.5a is Schneider's identification (1979, §6 Lemma 1) of étale wild kernels and `Ш` groups with twisted coinvariants of the split Iwasawa module, as used by Kolster and Movahhedi (2000, §3) for capitulation and co-descent. §12.3a is the cohomological Lichtenbaum formula for abelian characters of order prime to p, deduced from Wiles's main conjecture (Kolster 2009, Theorem 3.3). This rests on the README's sources, read at those locators.

## Not verifiable

- none: every locator of the changed passages was read in its source (Schneider 1979 through OCR of the GDZ scan).

## Source issues

- none

## For the human reviewers

- §12.3a rests on Kolster 2009, Theorem 3.3 (p. 15). The README's reference entry calls the file "Author notes", but it is hosted on the Maine–Québec conference site (maine-quebec.mat.ulaval.ca), not on the author's page. Whether that host is a legal place is yours to decide.
