# Review of IntegralIwasawaTheory (pull request #6704 at c6f779a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `2eed295`. The two added sections were read against their sources at every locator and recomputed: §10.5a (the `Ш` kernels and étale wild kernels as twisted coinvariants of the split Iwasawa module) against Schneider 1979 and Kolster–Movahhedi 2000, and §12.3a (the special-value formula for characters of order prime to p) against Kolster 2009, Theorem 3.3; the twist direction, the `χ⁻¹` convention, the role of `i≠1` and all four Checks hold, as do the new sentence on ArithmeticKTheory §6.9 and the two reference entries. Accepted, with two small corrections (the route of §12.3a credits §10.4 with a fact that §2.6 proves; the description does not say that two family roadmaps on `main` already state what §§10.5a and 12.3a state) and two format notes, none blocking. The previous review had no finding; its small correction and two format notes stand unrepaired and are repeated here. One question is left for the human reviewers: the host of the Kolster 2009 notes.

## C01 — The route of §12.3a credits §10.4 with the absence of finite submodules, which §10.4 assumes and §2.6 proves

A reader who follows the route of §12.3a to see why `X_ψ(−n)^Γ=0` is sent to a section that takes the fact as a hypothesis. The route (README line 1936) cites "§10.4 for the Euler quotient and the absence of finite submodules". §10.4 (line 1637) says only that if M has no nonzero finite submodule then its invariants vanish. That `𝔛_S(K_∞)` has none, for every number field and every finite `S⊇S_p∪S_∞`, is part of the conclusion of §2.6 (`weakLeopoldt_iff` with `cyclotomic_weakLeopoldt`, line 427); it passes to `X_ψ` because ψ has order prime to p, so `X_ψ` is a direct summand of `𝔛_S⊗O_ψ`. The sentence would read "§10.4 for the Euler quotient, and §2.6 for the absence of nonzero finite submodules", with §2.6 added to the *Needs:* line (line 1938).

## C02 — The description does not say that two family roadmaps on `main` already state what §§10.5a and 12.3a state

The description's paragraph "What it leaves for the rest" lists four statements that a family roadmap on `main` and a section added here both make until #3027 merges, and a reader takes the list as complete; it omits the two that concern this folder. UniformWildKernelBounds 1.1 on `main` constructs in its route the isomorphism `Ш¹(L_m, ℓ, e)^∨ ≅ (X′_∞ ⊗ ℤ_ℓ(e))_{Γ_m}` from IntegralIwasawaTheory §10.5, and its ownership paragraph claims "the twisted control"; for odd ℓ and `e=i−1` this is the second isomorphism of §10.5a. BernoulliBoundsForClassGroupEigenspaces 12.1 on `main` states the valuation formula of §12.3a over `E(μ_p)`, for S containing the places ramified there, and says "12.1 is this roadmap's statement". The head of #3027 makes the first a corollary of §10.5a for odd ℓ (keeping `ℓ=2`) and cites §12.3a from the second.

Two sentences in that paragraph would do, in the pattern of the four already there: "UniformWildKernelBounds proves on `main`, in the route of its 1.1, that the dual of `Ш¹` of every layer is the twisted coinvariants of the split Iwasawa module, and claims the twisted control in its ownership paragraph; for odd ℓ this is IntegralIwasawaTheory §10.5a. BernoulliBoundsForClassGroupEigenspaces states on `main`, in its 12.1, the special-value formula for characters of order prime to p of an abelian extension; this is IntegralIwasawaTheory §12.3a. #3027 makes both corollaries of the new sections; until that change merges, both roadmaps state them." The README needs no change.

## N01 — The two new target names are in code font but declared nowhere

`twistedSplit_coinvariants` (§10.5a, line 1676) and `oddPrime_specialValueEuler_abelian` (§12.3a, line 1926) are not declared in `Suggested.lean`. The README writes its neighbouring targets the same way (`twistedRamified_coinvariants`, `oddPrime_specialValueEuler`), so writing them in prose is the author's call.

## N02 — Two *Needs:* lines omit an input their text uses

The first Check of §10.5a uses §3.1, which its *Needs:* line (line 1687) does not list (it could be marked as used by the Check only). The passage to `E(μ_p)` in §12.3a uses restriction for an extension of degree prime to p (ProfiniteCohomology Layer 6); its *Needs:* line (line 1938) does not name that layer, and Layer 12's Dependencies name it only for §12.7.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.5a, `Ш¹(E_m,ℚ_p/ℤ_p(1−i))^∨ ≅ X′(i−1)_{Γ_m}` | §10.5 at `E_m` with n=1−i; Schneider §6 Lemma 1 with his n=1−i | `Hom_{Γ_m}(𝔛,D(1−i))=(𝔛(i−1)_{Γ_m})^∨`; Schneider: `R_n(k)=H⁰(G,Z(n))`, Z the dual of the split module | twist is i−1, as stated | none |
| §10.5a, local step | open decomposition group ⟨δ⟩⊂Γ_m; i≠1 and i=1 | `H¹(⟨δ⟩,D(1−i))=D/(κ(δ)^{1−i}−1)D=0` for i≠1; `=D≠0` at i=1 | i≠1 necessary and sufficient | none |
| §10.5a, quotient is `X/D_∞` | S=S_p∪S_∞, p odd | quotient of `𝔛_S` by decomposition groups above p ⊇ inertia; unramified and split at p; primes v∤p split automatically (residue field has no p-extension) | equals `X′_{S_p}`, and Schneider's "all primes split" module | none |
| §10.5a, first isomorphism | Schneider §2 Satz 5 i) with n=1−i | kernel of `H¹(D(1−i))→∏_{v∣p}` dual to kernel of `H²(ℤ_p(i))→∏_{v∣p}` | holds | none |
| §10.5a, `WK^ét_{2i−2}` and Kolster–Movahhedi | their §1 p. 41 and §3 p. 60 | same kernel of `H²(o^S,ℤ_p(i))`; `(X′(i−1))_{Γ_n}≅WK^ét_{2i−2}(E_n)` for i≥2 | agrees, same twist | none |
| §10.5a, every number field K | K=ℚ, p regular; `[E:K]∣p−1` | invariants under a group of order prime to p commute with the kernels; regular p: both sides 0 | consistent | none |
| §10.5a, Check 1 | p=3,5,7, `E=ℚ(μ_p)` | one totally ramified prime, `Cl(E)(p)=0` ⇒ `X_∞=0` ⇒ `X′=0`; `E_m=ℚ(μ_{p^{m+1}})` | true | N02 |
| §10.5a, Check 2 | i=1 | `H¹(Γ_m,ℚ_p/ℤ_p)=Hom(ℤ_p,ℚ_p/ℤ_p)=ℚ_p/ℤ_p` | true | none |
| §12.3a formula against Kolster Theorem 3.3 | sign of the H⁰ term | Kolster: `L_S^{d_χ} ∼ #H²_{χ⁻¹}/#H⁰_{χ⁻¹}`; README: `v(H²)=d_χ v(L_S)+v(H⁰)` | same | none |
| §12.3a, pole branch | F=ℚ, `E=ℚ(μ_p)`, χ=ω^{−n}; p=3, n=2 and n=3 | Δ acts on `H⁰(E,D(n))` (order `p^{1+v_p(n)}`) by ω^n, so the `χ⁻¹`-part ≠0 iff ψ=1; `v_p L(1−n,ω^{−n})=−1−v_p(n)`; totals 0 (n=2: `v₃ζ(−1)=−1`, `K₂(ℤ)₃=0`; n=3: −2+2) | consistent | none |
| §12.3a, duality clause | `X_ψ(−n)=X(−n)_χ`, χ=ψω^{−n} | dual is `H¹(O_{E,S},D(n))_{χ⁻¹}`; `H¹(ℤ_p(n))` has rank 0 on the part of parity `(−1)^n` (Kolster Prop. 2.1(5), Cor. 2.2), so the boundary map is an isomorphism there | holds | none |
| §12.3a, change of S | add v∉S, χ unramified resp. ramified at v | `χ⁻¹`-part of `⊕_{w∣v}H¹(k_w,ℤ_p(n−1))` has length `d_χ v_p(1−χ(v)Nv^{n−1})`; 0 if χ ramified (inertia acts trivially on the residue term) | both sides change equally; S need not contain ramified primes | none |
| §12.3a, Check 2 | `E=ℚ(μ₇)`, p=7, n=2, χ=ω⁴ | 2 has order 3 mod 7: f=3, g=2, `H¹(𝔽₈,ℤ₇(1))=ℤ/7`; `Ind_D^Δ(ω∣_D)=ω⊕ω⁴`; `ω(2)≡30`, `ω(4)≡18` mod 49; `1−2χ(2)≡4`, `1−2χ⁻¹(2)≡14` mod 49 (valuation 1) | true | none |
| §12.3a, passage to `E(μ_p)` | `Gal(E(μ_p)/E)` of order prime to p, χ trivial on it | `H²(O_{E,S})=H²(O_{E(μ_p),S})^{Gal}`, likewise H⁰; `χ⁻¹`-parts agree | holds | N02 |
| §12.3a, "ψ is of type S" | order of ψ prime to p | `F_ψ∩F_∞=F` since `[F_ψ:F]` is prime to p; §12.1 gives the strong form for such ψ | holds | none |
| ArithmeticKTheory sentence | its §6.9 in degree i−1, ℓ=p odd | `Sha²_(i−1,p)` is the kernel on `H²(O_{F,S},ℤ_p(i))`; archimedean terms vanish for odd p | same kernel | none |
| §10.4 as cited by §12.3a | §10.4 against §2.6 | §10.4 assumes absence of finite submodules (line 1637); §2.6 concludes it (line 427) | the pointer is misplaced | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.5a | ProfiniteCohomology Layers 5–12 | yes, on main: §5.4 inflation–restriction, Layer 6, Layer 11 | yes: `0→H¹(G/N,M^N)→H¹(G,M)→H¹(N,M)` for closed normal N, discrete coefficients | already a supplier (§2.0) |
| §12.3a | LFunctions Layer 5 | yes, on main: finite-order Hecke L-functions, §5.5 continuation | yes: `L_S(1−n,χ)` for a finite-order character | already a supplier |
| Downstream consumers (ArithmeticKTheory paragraph) | ArithmeticKTheory §6.9 `cohomologicalWildKernel` | yes, on main and at this head | yes: kernel of `H²(O_{F,S},ℤ_ℓ(i+1))` at `S∪S_∞` | a consumer; no supply edge |

- Source locators read in the text: 8. Schneider §2 Satz 5, p. 186 (Schneider1979 line 236) and §6 Lemma 1, pp. 199–200 (lines 729–756); Kolster–Movahhedi §1, p. 41 (KolsterMovahhedi2000 line 234) and §3, p. 60 (lines 870–884); Kolster 2009 Corollary 2.2, p. 10, Propositions 3.1–3.2, p. 14, Theorem 3.3, p. 15. Printed pages read from the running heads.
- Internal citations of the new sections resolved: §§0.3, 2.0, 2.3, 2.6, 3.5, 10.4, 10.5, 12.1, 12.3. Cross-roadmap citations resolved: 3 (table above).
- The record: no heading, layer or item removed; 2 headings added; no section tag touched. `Suggested.lean` is unchanged from the merge base, so no library declaration was opened; neither new section is a headline of the roadmap.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not a remark.
- Elaboration: `lake env lean TauCetiRoadmap/IntegralIwasawaTheory/Suggested.lean` gives 16 `sorry` warnings and no error; the file has no `set_option`.
- Dependency check: `depcheck: 40 roadmaps, 154 edges, 0 problem(s)`. The pull request changes nothing outside its own folders.
- Title and description: the sentence on this folder (§§10.5a and 12.3a, with their sources) agrees with the head; the folder's text equals that of #3027 apart from what `main` has added since; C02 is the one omission. The shared-folder paragraph states how this pull request and #3027 are ordered.
- Seeded sample: 10.5a was checked in full. The other fourteen targets lie in untouched text the change does not affect; of them only §10.4 was read, as an input to §12.3a.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; none of the three states either new object. Shared with other roadmaps: the dual of `Ш¹` as twisted split coinvariants (UniformWildKernelBounds 1.1, a consumer) and the abelian special-value formula (BernoulliBoundsForClassGroupEigenspaces 12.1, a consumer): owner IntegralIwasawaTheory, the supplier of both, which #3027 makes them cite (C02). The kernel itself is ArithmeticKTheory §6.9's, a consumer that owns the K-theory comparison; the lattice `Ш` duality of ArithmeticGaloisDuality §D7.6a lies on the common domain the README's consumer paragraph already describes, and §10.5a takes it from its own §2.0.

Source independence: changed passages only. 9 passages compared with 3 sources (Schneider 1979, Kolster–Movahhedi 2000, Kolster 2009), none shared: the longest common run is five words in a hypothesis list the mathematics forces (KolsterMovahhedi2000 line 873; Kolster 2009, Theorem 3.3). Largest share in the README: Dasgupta–Kakde, about 58 of about 300 locator citations. Contents not compared: no layer added, removed or reordered.

Research link: §10.5a is Schneider's identification (1979, §6 Lemma 1) of `Ш` groups and étale wild kernels with twisted coinvariants of the split Iwasawa module, used by Kolster–Movahhedi (2000, §3) for capitulation. §12.3a is the cohomological Lichtenbaum formula for abelian characters of order prime to p from Wiles's main conjecture (Kolster 2009, Theorem 3.3). Rests on the README's sources, read there.

## Not verifiable

- none: every locator of the changed passages was read in its source (Schneider 1979 through OCR of the GDZ scan).

## Source issues

- **Misprint** in Kolster 2009 at Lecture 2, §3, the reformulation after Proposition 3.2, p. 14: the source says the reformulated equality holds provided χ differs from ω^n; it should be provided χ differs from ω^{−n}, since χ=ψω^{−n} and the excluded case is ψ=1; affects nothing.

## For the human reviewers

- §12.3a rests on Kolster 2009, Theorem 3.3 (p. 15). The README's reference entry calls the file "Author notes", but it is hosted on the Maine–Québec conference site (maine-quebec.mat.ulaval.ca), not on the author's page. Whether that host is a legal place is yours to decide.
