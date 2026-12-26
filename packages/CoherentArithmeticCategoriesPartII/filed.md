# Filed text of CoherentArithmeticCategoriesPartII

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-CoherentArithmeticCategoriesPartII (board issue #45713)

Read from the text of board issue #45713 as it stands.

### Statement or topic

> Scope. This entry is Part II of the roadmap CoherentArithmeticCategories. The parts are: I, the definition, the arithmetic of rank and degree, and strictification of the categories and of the functors between them; II, the degree calculus of a coherent category, with supermodularity, domains and pole degrees of rational maps, bands, and slope classes; III, forms, lines and maps of bundles, with the lattice of commensurable forms valued by the degree; IV, charts, that is degree functions on subobjects given frame by frame without a category of bundles, and the echelon retraction of subobjects of a finite direct sum onto homogeneous ones; V, the free extension of a chart to subquotients, and the realization of a lawful monoidal chart by a strict coherent arithmetic category. The headlines are the strictification theorem (Part I §3(3.3)), supermodularity of the degree (Part II §1(1.8)), the lattice of commensurable forms with the degree as valuation (Part III §1(1.5)), the echelon retraction (Part IV §1(c), (d)) and the envelope of a chart (Part V §4(4.8)); the last is the headline of the roadmap. Throughout, W is a coherent arithmetic category (Part I §1(1.2)) with category W.C, generic fibre η : W.C → G, degree d and bundles. §1: saturated and rational cuts and their degree; the leading statement is supermodularity of the degree (1.8). §2: integral generic maps, isometries, the order "lies below", subobject and quotient bundles at a rational cut, full cuts. §3: rational generic maps; the domain is the greatest bundle below the source on which the map is integral, and the pole degree is the drop of degree to it (3.3); pole degrees are subadditive under composition and sums. §4: bands, whose cuts classify the bundles between A below B (4.2), and gap bounds under tensor products. §5: roofs, recognition of projections and inclusions, and the degree law, slope class and semistability of a bundle. The entry closes with the degree calculus; the statements that settle it are supermodularity (1.8), the pole equation (3.3)(d), the bound for composites (3.6)(c), the bound for sums (3.7)(b) and the degree of a band (4.1)(c).
>
> What the statuses mean. T1: the statement is exact and the route is complete from Mathlib, the cited parts and earlier items, with the inequalities the formal proof leaves to tactics written out. Every numbered statement is proved in the collection's Lean development (closed terms); nothing was built. Every section is T1.
>
> Owned elsewhere and not restated. Image calculus, graphs, factorization, induced arrows, charges and gaps (AbelianCategoriesWithLength Part I §§2–4); quotient by the kernel versus image (AbelianCategoriesWithLength Part II §3, closing remark). Rectangle products (TensorAbelianEnvelopes Part I §1(1.6), §2(2.2)), the condition Rect (TensorAbelianEnvelopes Part I §4(4.7), TensorAbelianEnvelopes Part II §1(1.4)), strict maps (TensorAbelianEnvelopes Part I §4(4.7), TensorAbelianEnvelopes Part III §4(4.4)), the exchange of summands on graphs (TensorAbelianEnvelopes Part III §4(4.5)), StrictZero and the test for zero objects (TensorAbelianEnvelopes Part I §1(1.9), TensorAbelianEnvelopes Part V §1(1.3)). Laws and their product (SlopeLawsAndMaximisers Part I §1), degrees, degree laws, slope laws (SlopeLawsAndMaximisers Part II §1(a), (b), §5(a)). Part I §1(1.4)–(1.11), the definitions, and Part I §2(2.1)–(2.9), the facts. Part III §3(3.6), (3.7): rational maps under tensor products; tensoring a rational map with a bundle C multiplies its pole degree by r(C).
>
> Notation and conventions. The notation is Part I's (M(X), 0, f(U), f⁻¹(V), i_U : sub_A(U) → A, p_U : A → A/U, η(U), η(f), r(A), Tor A, sat_A(X), deg_A(X) = d(sat_A(X)), lift_(A,B), incl_(A,B), transport_A, pole, domain, band, bandProj, bandCut, bandForm). A, B, C, D are objects and f, g arrows of W.C, the category of W (the letter C alone is always an object); p, q, k are arrows of G, called generic maps (in (2.6)(b), (4.3)(d) and (5.2), p is an arrow of W.C), while i_U and p_U, with a cut as subscript, are always the chosen inclusion and projection; U, V, Z are cuts in W.C, X, Y cuts in G. "X is rational for A" is the condition of Part I §1(1.5): A is a bundle and X = η(U) for some U ≤ M(A); so X ≤ M(η(A)). Γ_p is the graph, (u, v) and [u, v] the arrows into and out of a sum, u ⊞ v the sum of arrows, pr₁, pr₂, in₁, in₂ the projections and injections; len is the length on G; gap_d(U, V) = d(U) − d(U ∩ V).
>  Rules used without comment. η is exact, so it keeps 0, M(A), +, ∩, images, preimages, kernels and images of arrows (Part I §1(1.1), AbelianCategoriesWithLength Part II §1(b), (d)). The degree d is a charge (AbelianCategoriesWithLength Part I §4): (C1) d(U) + d(V) = d(U ∩ V) + d(U + V); (C2) d(f(U)) = d(U) − d(U ∩ ker f), so d(f(U)) = d(U) for f mono and d(A) = d(ker f) + d(im f); (C3) gap_d(f(U), V) = gap_d(U, f⁻¹(V)) for U ≤ M(A), V ≤ M(B), f : A → B; (C4) d(f⁻¹(V)) = d(im f ∩ V) + d(ker f); (C5) d(U ⊞ V) = d(U) + d(V) and d(Γ_f) = d(A). Monotonicity (Part I §2(2.4)): if U ≤ V ≤ M(A) and η(U) = η(V), then d(U) ≤ d(V), with equality only if U = V. Subobjects of bundles, sums of bundles and objects isomorphic to bundles are bundles (Part I §2(2.6)); an arrow whose source is a bundle is mono exactly when its image under η is (Part I §2(2.7)(d)).
>  Strict. Strictness (Part I §1(1.9)) is data; its fields are not restated. Statements marked [S] assume W strict; the others hold in every coherent arithmetic category. Under strictness η keeps sums, pairs, projections, i_U and p_U on the nose, and a zero object of W.C is 0.
>
> Compare. The classical model is a Hermitian vector bundle Ē over the integers of a number field K, with generic fibre the K-space E_K. SlopesOfHermitianVectorBundles §§1.1, 1.2 attach to every subspace V of E_K the saturated sub-bundle Ē_V and its degree, as sat_A(X) and deg_A(X) here; §1.5 has supermodularity of the degree in V; §1.4 bounds the change of degree along a linear map by its height, where (3.9)(c) has the pole degree; §2.1 has maximal and minimal slopes and semistability; §3.1 has the maximisers of deĝ_n − θ·dim; §4.4 has inequalities for maximal slopes of tensor products, where (5.3)(c) is an equality taken as hypothesis. There every subspace is rational, ranks are integers and degrees come from norms at the places of K; here W.C is abelian with torsion objects, ranks and degrees are real data, and all follows from Part I §1(1.1). For torsion-free quasi-coherent sheaves on an integral scheme, AlgebraicFoliations §§6.1, 6.2 define the saturation of a subsheaf and match the saturated subsheaves with the subspaces of the generic fibre; (1.2) and (1.3)(b) are these statements for the cuts saturated in A and the cuts rational for A. Tau Ceti's TauCeti.RankDegree (TauCeti/Order/HarderNarasimhan/Basic.lean:88) equips a lattice with a strictly monotone modular rank in ℕ and a supermodular degree; by (1.3)(c) and (1.8) the cuts rational for a bundle carry len and deg_A with these properties, len being real. −d + i·r is a stability function on W.C in the sense of BridgelandStability §2.1 (Part I §2(2.1), (2.3), and pos of Part I §1(1.1)); a bundle A that is not a zero object is semistable for it exactly when (5.3)(d) holds with t = d(A)/r(A), by (1.4)(b) and Part I §2(2.1), (2.3). For an isotone valuation the rules (1.7)(a)–(c), (e) are those of ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), (d), (e); d is isotone only between cuts with the same image under η, whence the hypotheses of (1.7).
>
> §1. Saturation and supermodularity.
> (1.1) Saturated cuts. Let A be any object and U a cut saturated in A (Part I §1(1.4)).
>  (a) For V ≤ M(A): V ≤ U if and only if η(V) ≤ η(U). Conversely a cut U ≤ M(A) is saturated if every V ≤ M(A) with η(V) ≤ η(U) lies in U; and it is saturated if it is maximal among the cuts V with U ≤ V ≤ M(A) and η(V) = η(U).
>  (b) Two cuts saturated in A with the same image under η are equal.
>  (c) 0 is saturated in A if and only if A is a bundle. M(A) is saturated in A.
>  (d) Let f : A → B and V be saturated in B. For U′ ≤ M(A), f(U′) ≤ V if and only if η(f)(η(U′)) ≤ η(V). f⁻¹(V) is saturated in A. The intersection of two cuts saturated in A is saturated.
>  (e) If U is saturated in A, im f is saturated in B and ker f ≤ U, then f(U) is saturated in B. This applies when f is epi and ker f ≤ U, when f is mono and im f is saturated, and when f is iso.
>  (f) If B is a bundle, ker f is saturated in A for every f : A → B. If f is epi, ker f is saturated if and only if B is a bundle.
> Route. (a) If η(V) ≤ η(U), then η(p_U(V)) = η(p_U)(η(V)) = 0; A/U is a bundle, so p_U(V) = 0 (Part I §1(1.1): in a bundle a cut with image 0 under η is 0) and V ≤ U. For the criteria, let T ≤ M(A/U) with η(T) = 0 and V = p_U⁻¹(T); then U ≤ V and η(V) = η(p_U)⁻¹(0) = η(U), so V = U under either hypothesis, and T = p_U(V) = 0. (b) (a) both ways. (c) A/0 is isomorphic to A; A/M(A) is a zero object. (d) The arrow A/f⁻¹(V) → B/V induced by f is mono, so A/f⁻¹(V) is a bundle, and (a) for f⁻¹(V) gives U′ ≤ f⁻¹(V) ⇔ η(U′) ≤ η(f)⁻¹(η(V)). A/(U ∩ V) → A/U ⊞ A/V is mono. (e) Criterion (a): let V ≤ M(B) with η(V) ≤ η(f(U)) ≤ η(im f); then V ≤ im f by (a), so V = f(f⁻¹(V)), and η(f⁻¹(V)) = η(f)⁻¹(η(V)) ≤ η(f)⁻¹(η(f)(η(U))) = η(U) + ker η(f) = η(U + ker f) = η(U), so f⁻¹(V) ≤ U by (a), and V ≤ f(U). For f epi, im f = M(B) is saturated by (c); for f mono, ker f = 0. (f) A/ker f is isomorphic to im f (AbelianCategoriesWithLength Part II §3, closing remark), a cut of a bundle; for f epi, A/ker f is isomorphic to B.
> Source: Coh/Saturation.lean:23–124. M3 Definition 5.3. Status: T1.
>
> (1.2) Saturation. Let A be any object.
>  (a) Every U ≤ M(A) lies in a cut saturated in A with the same image under η. Hence for X = η(U) the cut sat_A(X) is saturated in A, η(sat_A(X)) = X and U ≤ sat_A(X).
>  (b) If U is saturated in A and η(U) = X, then sat_A(X) = U. In particular sat_A(M(η(A))) = M(A).
>  (c) sat_A(0) is saturated with image 0 under η, and U ≤ sat_A(0) if and only if η(U) = 0, for U ≤ M(A); sub_A(sat_A(0)) is a torsion object. A is a torsion object if and only if sat_A(0) = M(A), and a bundle if and only if sat_A(0) = 0.
> Route. (a) By Part I §1(1.1) there is T ≤ M(A/U) with η(T) = 0 and (A/U)/T a bundle; V = p_U⁻¹(T) contains U, η(V) = η(U), and V is saturated in A by (1.1)(d), T being saturated in A/U; then (1.1)(a), (b). (b) (1.1)(b), (c). (c) (a) for U = 0 and (1.1)(a); r(sub_A(sat_A(0))) = len 0. Tor A means len M(η(A)) = 0, that is M(η(A)) = 0 (the length of G is strict), that is M(A) ≤ sat_A(0). A is a bundle exactly when 0 is saturated (1.1)(c), that is sat_A(0) = 0.
> Source: Coh/Saturation.lean:127–169. Status: T1.
>
> (1.3) Rational cuts. Let A be a bundle and X, Y rational for A.
>  (a) η(U) is rational for A for every U ≤ M(A); 0 and M(η(A)) are rational for A. For f : A′ → B with B a bundle and A′ any object, im η(f) is rational for B; for f : A → B′ with B′ any object, ker η(f) is rational for A.
>  (b) sat_A(X) is saturated with image X; for U ≤ M(A), U ≤ sat_A(X) if and only if η(U) ≤ X; sat_A(X) ≤ sat_A(Y) if and only if X ≤ Y. So sat_A is injective and monotone on rational cuts.
>  (c) X ∩ Y and X + Y are rational for A, and sat_A(X ∩ Y) = sat_A(X) ∩ sat_A(Y), η(sat_A(X) + sat_A(Y)) = X + Y.
>  (d) Let f : A → B with B a bundle. η(f)(X) is rational for B, and f(sat_A(X)) ≤ sat_B(η(f)(X)). For Y′ rational for B, η(f)⁻¹(Y′) is rational for A; for every object A′ and f′ : A′ → B, sat_A′(η(f′)⁻¹(Y′)) = f′⁻¹(sat_B(Y′)); and f(sat_A(X)) ≤ sat_B(Y′) if and only if η(f)(X) ≤ Y′.
>  (e) For f : A → B (any B): if f is mono and im f is saturated in B, then sat_B(η(f)(X)) = f(sat_A(X)), in particular for f iso; ker f ≤ sat_A(X) if and only if ker η(f) ≤ X; if f is epi and ker η(f) ≤ X, then sat_B(η(f)(X)) = f(sat_A(X)).
>  (f) If B is a bundle and f : A′ → B, A′ any object, then sat_A′(ker η(f)) = ker f.
> Route. (a) Part I §1(1.5); im η(f) = η(im f), ker η(f) = η(ker f). (b) (1.2)(a), (1.1)(a). (c) sat_A(X) ∩ sat_A(Y) is saturated (1.1)(d) with image X ∩ Y; (1.2)(b). (d) η(f)(X) = η(f(sat_A(X))); f′⁻¹(sat_B(Y′)) is saturated (1.1)(d) with image η(f′)⁻¹(Y′); (1.2), (1.1)(d). (e) (1.1)(e), (1.2)(b); ker f ≤ sat_A(X) ⇔ η(ker f) ≤ X by (1.1)(a). (f) (1.1)(f).
> Source: Coh/Saturation.lean:177–292. Status: T1.
>
> (1.4) Degree of a cut. (a) deg_A(M(η(A))) = d(A) for every object A, and deg_A(0) = 0 for a bundle A. (b) Let U ≤ M(A) with η(U) = X, A any object. Then d(U) ≤ deg_A(X). If moreover deg_A(X) ≤ d(U), then sat_A(X) = U. If U is saturated, deg_A(X) = d(U).
> Route. (a) (1.2)(b), (c). (b) U ≤ sat_A(X) with the same image under η (1.2)(a); apply monotonicity in both its parts. The last claim is (1.2)(b).
> Source: Coh/Saturation.lean:298–317. Status: T1.
>
> (1.5) Degree along an arrow. Let f : A → B and X be rational for A.
>  (a) If f is mono, deg_A(X) ≤ deg_B(η(f)(X)), for any B. Equality holds if im f is saturated in B, in particular if f is iso.
>  (b) If f is epi and ker η(f) ≤ X, then deg_B(η(f)(X)) = deg_A(X) − d(ker f).
>  Let Y be rational for B, A any object.
>  (c) If f is mono, im f is saturated in B and Y ≤ im η(f), then deg_A(η(f)⁻¹(Y)) = deg_B(Y).
>  (d) If f is epi, then deg_A(η(f)⁻¹(Y)) = deg_B(Y) + d(ker f).
> Route. (a) d(f(sat_A(X))) = deg_A(X) by (C2) and η(f(sat_A(X))) = η(f)(X): (1.4)(b); equality by (1.3)(e). (b) sat_B(η(f)(X)) = f(sat_A(X)) and ker f ≤ sat_A(X) (1.3)(e); (C2). (c) sat_A(η(f)⁻¹(Y)) = f⁻¹(sat_B(Y)) (1.3)(d); sat_B(Y) ≤ im f by (1.1)(a), as Y ≤ η(im f); by (C4), d(f⁻¹(sat_B(Y))) = d(sat_B(Y)) + d(0). (d) The same with im f = M(B).
> Check. In the curve model of Part I §1 (coherent sheaves on a smooth projective curve, locally free ones as bundles), O(−P) → O at a rational point P is mono with unsaturated image, and (a) is strict at the full cut of the generic fibre: −1 < 0. An illustration, not proved here.
> Source: Coh/Saturation.lean:322–352. M3 Lemma 5.4. Status: T1.
>
> (1.6) Exact sequences. Let f : A → B be mono, g : B → D, (f, g) exact, and X rational for B. Then deg_B(X) ≤ deg_A(η(f)⁻¹(X)) + deg_D(η(g)(X)).
> Route. Put U = sat_B(X). By (C2), d(U) = d(g(U)) + d(U ∩ ker g). Here ker g = im f, so U ∩ im f = f(f⁻¹(U)) and d(U ∩ im f) = d(f⁻¹(U)) as f is mono. As η(f⁻¹(U)) = η(f)⁻¹(X) and η(g(U)) = η(g)(X), (1.4)(b) bounds both terms.
> Source: Coh/Plus.lean:19 (deg_exact). Status: T1.
>
> (1.7) Gaps of degree. Let A be any object, U, V, Z ≤ M(A) with η(U) ≤ η(V).
>  (a) gap_d(U, V) ≥ 0, and gap_d(U, V) = d(U + V) − d(V).
>  (b) If V ≤ Z, then gap_d(U, Z) ≤ gap_d(U, V).
>  (c) If Z ≤ U, then gap_d(Z, V) ≤ gap_d(U, V).
>  (d) For f with source A, gap_d(f(U), f(V)) ≤ gap_d(U, V).
>  (e) If η(V) ≤ η(Z), then gap_d(U, Z) ≤ gap_d(U, V) + gap_d(V, Z).
> Route. (a) U ∩ V ≤ U with η(U ∩ V) = η(U): monotonicity; the identity is (C1). (b) U ∩ V ≤ U ∩ Z, both with image η(U). (c) By (a) compare d(Z + V) and d(U + V): Z + V ≤ U + V, both with image η(V). (d) (C3) gives gap_d(U, f⁻¹(f(V))), and V ≤ f⁻¹(f(V)); (b). (e) gap_d(U, Z) ≤ gap_d(U, V ∩ Z) (b) = gap_d(U, V) + gap_d(U ∩ V, Z) ≤ gap_d(U, V) + gap_d(V, Z) by (c).
> Source: Coh/Gap.lean:29–68; placed here because (3.5) uses (c). Status: T1.
>
> (1.8) Supermodularity, the leading statement. Let A be a bundle and X, Y rational for A. Then
>  deg_A(X) + deg_A(Y) ≤ deg_A(X ∩ Y) + deg_A(X + Y).
> More generally, for f : A → B, X rational for A and Y rational for B:
>  (a) deg_A(X) + deg_B(Y) = deg_A(X ∩ η(f)⁻¹(Y)) + d(sat_B(Y) + f(sat_A(X))), and η(sat_B(Y) + f(sat_A(X))) = Y + η(f)(X);
>  (b) deg_A(X) + deg_B(Y) ≤ deg_A(X ∩ η(f)⁻¹(Y)) + deg_B(Y + η(f)(X));
>  (c) if B is a bundle, then for any object A and f : A → B, d(A) ≤ deg_A(ker η(f)) + deg_B(im η(f)).
> Route. Put U = sat_A(X), V = sat_A(Y). By (C1), d(U) + d(V) = d(U ∩ V) + d(U + V). U ∩ V = sat_A(X ∩ Y) by (1.3)(c), and η(U + V) = X + Y, so d(U + V) ≤ deg_A(X + Y) by (1.4)(b). (a) Put U = sat_A(X), V = sat_B(Y). By (C1) and (C3), d(V + f(U)) − d(V) = gap_d(f(U), V) = gap_d(U, f⁻¹(V)) = d(U) − d(U ∩ f⁻¹(V)); and U ∩ f⁻¹(V) = sat_A(X ∩ η(f)⁻¹(Y)) by (1.3)(c), (d). (b) (a) and (1.4)(b). (c) d(A) = d(ker f) + d(im f) by (C2); ker f = sat_A(ker η(f)) by (1.3)(f), and d(im f) ≤ deg_B(im η(f)) by (1.4)(b).
> The manuscript. M3 Lemma 5.4 states (5.2) and (5.3) as equalities whose right side is the degree of a torsion quotient; the Lean states the inequalities above.
> Source: Coh/Saturation.lean:358 (supermod), 365–389. M3 Lemma 5.4. Status: T1.
>
> (1.9) Sums and graphs. Let A, B be any objects.
>  (a) If U is saturated in A and V in B, then U ⊞ V is saturated in A ⊞ B. If B is a bundle, the graph Γ_f of f : A → B is saturated in A ⊞ B. If some cut is rational for A ⊞ B, then A and B are bundles.
>  Assume [S]. Let A, B be bundles.
>  (b) For X ≤ M(η(A)), Y ≤ M(η(B)): X ⊞ Y is rational for A ⊞ B if and only if X and Y are rational; then sat_(A⊞B)(X ⊞ Y) = sat_A(X) ⊞ sat_B(Y) and deg_(A⊞B)(X ⊞ Y) = deg_A(X) + deg_B(Y).
>  (c) For X rational for A ⊞ B, pr₁(X), in₁⁻¹(X) are rational for A and pr₂(X), in₂⁻¹(X) for B, and deg_(A⊞B)(X) ≤ deg_B(in₂⁻¹(X)) + deg_A(pr₁(X)), deg_(A⊞B)(X) ≤ deg_A(in₁⁻¹(X)) + deg_B(pr₂(X)).
>  (d) For X rational for A: deg_(A⊞B)(in₁(X)) = deg_A(X) and deg_(A⊞B)(pr₁⁻¹(X)) = deg_A(X) + d(B); symmetrically for in₂, pr₂.
>  (e) For p : η(A) → η(B), Γ_p is rational for A ⊞ B if p = η(f); for f : A → B, A here any object, sat_(A⊞B)(Γ_η(f)) = Γ_f and deg_(A⊞B)(Γ_η(f)) = d(A).
> Route. (a) U ⊞ V = pr₁⁻¹(U) ∩ pr₂⁻¹(V) (AbelianCategoriesWithLength Part I §3(b)(i)); (1.1)(d). Γ_f is the kernel of the epi [−f, id] : A ⊞ B → B; (1.1)(f). in₁, in₂ are monos into the bundle A ⊞ B. (b) η(sat_A(X) ⊞ sat_B(Y)) = X ⊞ Y, saturated by (a); conversely X = in₁⁻¹(X ⊞ Y), Y = in₂⁻¹(X ⊞ Y), (1.3)(d); (C5). (c) (1.3)(d); (1.6) for the exact pairs (in₂, pr₁) and (in₁, pr₂). (d) in₁ is mono with saturated image M(A) ⊞ 0, so (1.5)(a); pr₁ is epi with kernel 0 ⊞ M(B), so (1.5)(d) with d(ker pr₁) = d(B). (e) Γ_η(f) = η(Γ_f); (a), (1.2)(b), (C5).
> Source: Coh/Plus.lean:29–42 (no strictness), 46–166 ([S]). Status: T1.
>
> §2. Integral maps and forms below a bundle.
> (2.1) Integral maps. Let A, B, C be bundles and p, q : η(A) → η(B) arrows of G, p being integral A → B (Part I §1(1.6)) except where integrality is the question.
>  (a) lift_(A,B)(p) : A → B is the unique arrow f : A → B with η(f) = p; and p is integral if and only if lift_(A,B)(p) has image p under η.
>  (b) Identities and zero arrows are integral, with lifts id_A and 0. Composites, sums, negatives and differences of integral maps are integral, and lift commutes with these operations.
>  (c) lift_(A,B)(p) is mono if and only if p is mono. If p is iso, d(A) ≤ d(B).
>  (d) An isometry from A to B is an integral p whose lift is iso. If p is integral and iso and d(B) ≤ d(A), p is an isometry. Identities are isometries; isometries preserve d and r, compose, and their inverses are isometries with lift_(B,A)(p⁻¹) = lift_(A,B)(p)⁻¹.
> Route. (a) Part I §2(2.7)(c). (b) η is an additive functor; (a). (c), (d) Part I §2(2.7)(d), (2.7)(e).
> Source: Coh/Integral.lean:28–191. Status: T1.
> (2.2) [S] Isometries and transport. (a) An isometry from A to B over id_(η(A)) forces A = B. Hence two isometries from A over the same p have the same target, and two isometries to B over the same p have the same source. (b) If A is a bundle and p : η(A) → Y is iso, then p is an isometry from A to transport_A(p) (Part I §1(1.7)); transport_A(p) = B for every isometry p from A to B; transport_A(id) = A; transport_A(q ∘ p) = transport_(transport_A(p))(q) for q iso with source Y.
> Route. (a) The lift is an iso over the identity from a bundle, so it is an identity by the comparison rule of Part I §1(1.9); for the targets, compose one isometry with the inverse of the other. (b) The renaming rule of Part I §1(1.9) gives an iso f from A with η(f) = p, so transport_A(p) is the target of such an iso; uniqueness by (a); isometries compose.
> Source: Coh/Integral.lean:198–240. Status: T1.
> (2.3) The order "lies below". Let A, B, C, D be bundles.
>  (a) For i : A → B with η(i) = id_(η(A)), A lies below B and incl_(A,B) = i; incl_(A,A) = id_A; A lies below A if and only if A is a bundle.
>  (b) If A lies below B: η(A) = η(B), r(A) = r(B), η(incl_(A,B)) = id, incl_(A,B) is mono, d(A) ≤ d(B). If B lies below C, A lies below C and incl_(B,C) ∘ incl_(A,B) = incl_(A,C).
>  (c) [S] If A lies below B and d(B) ≤ d(A), then A = B. If A lies below B and B below A, then A = B.
>  (d) If p is integral B → C and A lies below B, p is integral A → C and lift_(B,C)(p) ∘ incl_(A,B) = lift_(A,C)(p). If p is integral A → B and B lies below C, p is integral A → C and incl_(B,C) ∘ lift_(A,B)(p) = lift_(A,C)(p).
>  (e) If p is an isometry from A to B, then B lies below C if and only if p is integral A → C; if p is an isometry from B to C, then A lies below B if and only if p is integral A → C; if p is an isometry from A to B and from C to D, then A lies below C if and only if B lies below D.
> Route. (a), (b), (d): (2.1). (c) incl_(A,B) is integral and iso over id with d(B) ≤ d(A), so an isometry (2.1)(d), and (2.2)(a). (e) Compose with the lift of the isometry or of its inverse, (b) and (d).
> Source: Coh/Integral.lean:251–360. Status: T1.
> (2.4) [S] Sums. Let A, B, C, D be bundles. pr₁, pr₂, in₁, in₂ of η(A) ⊞ η(B) are integral between A ⊞ B and A, B, with lifts the projections and injections of A ⊞ B. If p, q are integral C → A and C → B, then (p, q) is integral C → A ⊞ B with lift (lift p, lift q); dually for [p, q] and for p ⊞ q. Sums of isometries are isometries. If A lies below C and B below D, then A ⊞ B lies below C ⊞ D with incl = incl_(A,C) ⊞ incl_(B,D).
> Route. η keeps sums, projections, injections and pairs; (2.1)(a).
> Source: Coh/IntAdd.lean:14–107. Status: T1.
> (2.5) Subobject and quotient bundles. For any object A and any cut X, with pre_A(X) = sub_A(sat_A(X)): inc_A(X) is mono, proj_A(X) is epi and (inc, proj) is short exact; if A is a bundle, so is pre_A(X). Let X be rational for A.
>  (a) im inc = ker proj = sat_A(X); post_A(X) = A/sat_A(X) is a bundle; d(pre_A(X)) = deg_A(X), d(post_A(X)) = d(A) − deg_A(X), r(pre_A(X)) = len X, r(post_A(X)) = r(A) − len X.
>  Assume [S] for (b)–(e); in (f) only the clause on η(pre(f)), η(post(f)) needs [S].
>  (b) η(pre_A(X)) = sub_η(A)(X), η(post_A(X)) = η(A)/X, η(inc) = i_X and η(proj) = p_X.
>  (c) Lower interval. For Y rational for pre_A(X): i_X(Y) is rational for A, sat_A(i_X(Y)) = inc(sat_pre(Y)), deg_A(i_X(Y)) = deg_pre(Y). For Y rational for A: i_X⁻¹(Y) is rational for pre_A(X), sat_pre(i_X⁻¹(Y)) = inc⁻¹(sat_A(Y)), deg_pre(i_X⁻¹(Y)) = deg_A(X ∩ Y). For Y ≤ M(sub_η(A)(X)): Y rational for pre_A(X) ⇔ i_X(Y) rational for A; for Y ≤ X: i_X⁻¹(Y) rational for pre_A(X) ⇔ Y rational for A.
>  (d) Upper interval. For Y rational for post_A(X): p_X⁻¹(Y) is rational for A, deg_A(p_X⁻¹(Y)) = deg_A(X) + deg_post(Y). For Y rational for A: p_X(Y) is rational for post_A(X), deg_post(p_X(Y)) = deg_A(X + Y) − deg_A(X), and sat_post(p_X(Y)) = proj(sat_A(Y)) if X ≤ Y. For Y ≤ M(η(A)/X): Y rational for post_A(X) ⇔ p_X⁻¹(Y) rational for A; for X ≤ Y ≤ M(η(A)): p_X(Y) rational for post_A(X) ⇔ Y rational for A.
>  (e) Ends. For any object A: pre_A(M(η(A))) = A, post_A(M(η(A))) = 0, inc_A(M(η(A))) = id_A. For a bundle A: pre_A(0) = 0, post_A(0) = A, proj_A(0) = id_A.
>  (f) Induced arrows. Let f : A → B, X rational for A, Y rational for B, η(f)(X) ≤ Y. Then f(sat_A(X)) ≤ sat_B(Y) (1.3)(d), and the induced arrows pre(f) : pre_A(X) → pre_B(Y), post(f) : post_A(X) → post_B(Y) (AbelianCategoriesWithLength Part I §3(e)) satisfy inc ∘ pre(f) = f ∘ inc, post(f) ∘ proj = proj ∘ f; pre(f) is mono and post(f) epi when f is; η(pre(f)), η(post(f)) are the arrows induced by η(f); pre and post keep identities and composites.
> Route. (a) (1.3)(b), Part I §2(2.3), (2.1). (b) η keeps the chosen inclusions and projections, and η(sat_A(X)) = X. (c) inc is mono with saturated image sat_A(X) and η(inc) = i_X: (1.3)(d), (e), (1.5)(a); i_X(i_X⁻¹(Y)) = X ∩ Y. (d) proj is epi with kernel sat_A(X) of degree deg_A(X): (1.3)(d), (e), (1.5)(b), (d), with p_X(Y) = p_X(X + Y) and X ≤ X + Y. (e) sat_A(M(η(A))) = M(A) and, for a bundle, sat_A(0) = 0 ((1.2)(b), (c)); StrictZero (TensorAbelianEnvelopes Part I §1(1.9)) and the test for zero objects (TensorAbelianEnvelopes Part V §1(1.3)). (f) AbelianCategoriesWithLength Part I §3(e); under strictness η keeps the induced arrows (TensorAbelianEnvelopes Part III §4(4.4)).
> Source: Coh/Interval.lean:40–81 (no strictness), 85–238 ([S]), 245–319 ((f); [S] at 290–294 only). M3 Lemma 5.4 ("On a rational interval …", read as (d)). Status: T1.
> (2.6) Integral maps and degrees. Let A, B, C, D be bundles.
>  (a) Let i : B → D be mono with im i saturated, and q : η(A) → η(B). Then η(i) ∘ q is integral A → D if and only if q is integral A → B.
>  (b) Let p : A → B be epi and q : η(B) → η(D). Then q ∘ η(p) is integral A → D if and only if q is integral B → D.
>  (c) If q is integral A → B: q(X) is rational for B for X rational for A, and q⁻¹(Y) is rational for A for Y rational for B; if q is mono, deg_A(X) ≤ deg_B(q(X)); if q is an isometry, equality.
>  (d) If A lies below B, the three conditions of Part I §1(1.5) on a cut (below M(η(A)); rational; in the closure of the cuts rational for A) agree for A and for B, and deg_A(X) ≤ deg_B(X) for X rational for A.
> Route. The "if" parts compose lifts. (a) For j = lift(η(i) ∘ q), η(im j) ≤ η(im i), so im j ≤ im i (1.1)(a) and j = i ∘ h (AbelianCategoriesWithLength Part I §3(d)); η(i) is mono, so η(h) = q. (b) For j = lift(q ∘ η(p)), η(ker p) = ker η(p) ≤ ker η(j), so ker p ≤ ker j (Part I §2(2.7)(a)) and j = h ∘ p (AbelianCategoriesWithLength Part I §3(d)); η(p) is epi, so η(h) = q. (c) (1.3)(d) and (1.5)(a) for the lift, mono or iso with q (2.1)(c). (d) (c) for the identity of η(A) = η(B), integral A → B and mono: images and preimages under it are the cuts themselves; the first and the third condition then agree.
> Source: Coh/IntervalIntegral.lean:18–84. Status: T1.
> (2.7) [S] Integral maps on intervals. Let A, B, C, D be bundles, X rational for A, Y rational for B.
>  (a) i_X is integral pre_A(X) → A with lift inc, and p_X is integral A → post_A(X) with lift proj. For q : η(C) → sub_η(A)(X), i_X ∘ q is integral C → A if and only if q is integral C → pre_A(X); for q : η(A)/X → η(D), q ∘ p_X is integral A → D if and only if q is integral post_A(X) → D.
>  (b) If p is integral A → B and p(X) ≤ Y, the induced arrows p_sub : sub_η(A)(X) → sub_η(B)(Y) and p_quot : η(A)/X → η(B)/Y are integral pre_A(X) → pre_B(Y) and post_A(X) → post_B(Y), with lifts pre(lift p) and post(lift p); if p is an isometry and p(X) = Y, both are isometries.
>  (c) If A lies below B and X is rational for A, then pre_A(X) lies below pre_B(X) and post_A(X) below post_B(X), with inclusions pre(incl_(A,B)) and post(incl_(A,B)); and deg_B(X) − deg_A(X) ≤ d(B) − d(A).
> Route. (a) (2.5)(b), and (2.6)(a), (b) for inc (mono with saturated image) and proj (epi). (b) (2.5)(f) and (2.1)(a); for an isometry with p(X) = Y, lift(p) is iso and carries sat_A(X) onto sat_B(Y) (1.3)(e), so the induced arrows are isos (AbelianCategoriesWithLength Part I §3(e)). (c) (b) for the identity. Then d(post_A(X)) ≤ d(post_B(X)) by (2.3)(b), that is d(A) − deg_A(X) ≤ d(B) − deg_B(X) by (2.5)(a).
> Source: Coh/IntervalIntegral.lean:95–212. Status: T1.
> (2.8) Cuts of full rank. A cut U ≤ M(A) of a bundle A is of full rank, for short full, if η(U) = M(η(A)); "a full cut of A" has this sense, while "the full cut" of an object X is M(X).
>  (a) M(A) is a full cut. A cut V with U ≤ V ≤ M(A) and U full is full; meets and joins of full cuts are full. For f : A → B with A, B bundles: f⁻¹(V) is full if V is; f(U) is full if U is and η(f) is epi; im f is full if η(f) is epi (here A may be any object). A/U is a torsion object for U full.
>  (b) If A lies below B, im incl_(A,B) is a full cut of B with d(im incl_(A,B)) = d(A). If moreover B lies below C, incl_(B,C)(im incl_(A,B)) = im incl_(A,C), incl_(B,C)⁻¹(im incl_(A,C)) = im incl_(A,B), and im incl_(A,C) ≤ im incl_(B,C).
>  (c) Let B lie below C and p be integral A → C. Then p is integral A → B if and only if im lift_(A,C)(p) ≤ im incl_(B,C). For A, B below C: A lies below B if and only if im incl_(A,C) ≤ im incl_(B,C). If A lies below B, C below D and p is integral B → D, then p is integral A → C if and only if lift_(B,D)(p)(im incl_(A,B)) ≤ im incl_(C,D).
>  (d) [S] For U full in A: η(sub_A(U)) = η(A), η(i_U) = id, sub_A(U) lies below A with incl = i_U and image U. For A, B below C: im incl_(A,C) = im incl_(B,C) if and only if A = B. If A lies below B, sub_B(im incl_(A,B)) = A and i_(im incl_(A,B)) = incl_(A,B). For U, V full in C: sub_C(U) lies below sub_C(V) if and only if U ≤ V, and sub_C(U) = sub_C(V) if and only if U = V. For U full in A, V full in B and p integral A → B: p is integral sub_A(U) → sub_B(V) if and only if lift(p)(U) ≤ V. For U full in A and V full in sub_A(U): sub_(sub_A(U))(V) = sub_A(i_U(V)).
> Route. (a) η keeps the operations; r(A/U) = r(A) − len M(η(A)) = 0. (b) η(im incl) = im id = M(η(B)); incl is mono; (2.3)(b). (c) If p is integral A → B, lift_(A,C)(p) = incl_(B,C) ∘ lift_(A,B)(p) (2.3)(d). Conversely the lift factors as incl_(B,C) ∘ h (AbelianCategoriesWithLength Part I §3(d)), and η(h) = p as η(incl) = id. The second claim is the first for p = id, the third the first for lift_(B,D)(p) ∘ incl_(A,B) = lift_(A,D)(p). (d) η keeps i_U, so (2.3)(a); equal images: (c) both ways and (2.3)(c); sub_B(im incl_(A,B)) and A have the same image; the rest by (b), (c).
> Source: Coh/Band.lean:28–175, placed here because §3 uses it. M3, the text after Definition 5.6 (full-rank subobjects). Status: T1.
>
> §3. Domains, rational maps, pole degrees.
> Throughout §3 W is strict [S], except in (3.1), in the first clause of (3.2) (p : η(A) → η(B)) and in (3.9)(e). A rational generic map p from A to B (Part I §1(1.10)) is an arrow p : η(A) → η(B), A and B bundles, whose graph Γ_p is rational for A ⊞ B; pole(A, B, p) = d(A) − deg_(A⊞B)(Γ_p) and domain(A, B, p) = sub_A(pr₁(S)) with S = sat_(A⊞B)(Γ_p). Write A₀ = domain(A, B, p).
> (3.1) Graph test. In any additive category with cuts (AbelianCategoriesWithLength Part I §1(a)), for p : M → N, f : L → M and g : L → N: im (f, g) ≤ Γ_p if and only if p ∘ f = g.
> Route. If im (f, g) ≤ Γ_p, each (f(x), g(x)) lies on the graph, so g(x) = p(f(x)). Conversely (f, g) = (id, p) ∘ f, whose image lies in im (id, p) = Γ_p. This is the rule on squares of AbelianCategoriesWithLength Part I §3(c) for the identity of L, as (f ⊞ g)(Γ_(id_L)) = im (f, g).
> Source: Coh/Domain.lean:31. Status: T1.
> (3.2) Extension from a bundle below. Let C lie below A and p be integral C → B. Then p : η(A) → η(B); η(im (incl_(C,A), lift_(C,B)(p))) = Γ_p; p is rational from A to B; im (incl_(C,A), lift_(C,B)(p)) ≤ S; and pole(A, B, p) ≤ d(A) − d(C). In particular every integral map is rational.
> Route. η((incl, lift)) = (id, p), with image Γ_p; so Γ_p is rational for A ⊞ B, and (1.3)(b). (incl, lift) is mono as incl is, so its image has degree d(C) ≤ deg_(A⊞B)(Γ_p) by (C2), (1.4)(b). For p integral A → B take C = A.
> Source: Coh/Domain.lean:51–75. Status: T1.
> (3.3) The domain. Let p be rational from A to B.
>  (a) pr₁(S) is a full cut of A; so A₀ lies below A and im incl_(A₀,A) = pr₁(S).
>  (b) For f : C → A and g : C → B: im (f, g) ≤ S if and only if p ∘ η(f) = η(g).
>  (c) pr₁ ∘ inc_S : sub_(A⊞B)(S) → A is mono, with image im incl_(A₀,A).
>  (d) The pole equation: pole(A, B, p) = d(A) − d(A₀).
>  (e) Universal property. Let C be a bundle and q integral C → A. Then p ∘ q is integral C → B if and only if q is integral C → A₀.
>  (f) p is integral A₀ → B. For C below A: p is integral C → B if and only if C lies below A₀. So A₀ is the greatest bundle below A on which p is integral.
>  (g) S = im (incl_(A₀,A), lift_(A₀,B)(p)).
> Route. (a) η(pr₁(S)) = pr₁(Γ_p) = M(η(A)) since pr₁ ∘ (id, p) = id; (2.8)(a), (d). (b) By (1.3)(b), im (f, g) ≤ S if and only if η(im (f, g)) = im (η(f), η(g)) ≤ Γ_p; then (3.1). (c) The source is a bundle, so by Part I §2(2.7)(d) it suffices that η(pr₁ ∘ inc_S) be mono. Its source has rank len Γ_p = rk η(A) ((2.5)(a); Γ_p is the image of the mono (id, p)), and its image η(pr₁(S)) = M(η(A)) has the same length; so its kernel has length 0 and is 0. (d) deg_(A⊞B)(Γ_p) = d(S) = d(pr₁(S)) by (c), (C2) and Part I §2(2.3), and d(pr₁(S)) = d(A₀) by (a), (2.8)(b). (e) By (2.8)(c), q is integral C → A₀ if and only if im lift(q) ≤ pr₁(S). If p ∘ q has lift j, then im (lift(q), j) ≤ S by (b); apply pr₁. Conversely lift(q) = pr₁ ∘ inc_S ∘ s for some s (AbelianCategoriesWithLength Part I §3(d)); y = inc_S ∘ s has im y ≤ S and pr₁ ∘ y = lift(q), so by (b) p ∘ q = η(pr₂ ∘ y). (f) (e) with q = incl_(A₀,A) and q = incl_(C,A); (2.3)(a). (g) The image lies in S (3.2) and has degree d(A₀) = d(S) (d); (1.4)(b).
> The manuscript. M3 Definition 5.6 defines the pole degree by the graph, as here, and the text after it says that it is d(A/A′) for the largest full-rank subobject A′ on which the map is integral; the Lean's domain is a bundle below A with the universal property (e), and (d) is that equation.
> Source: Coh/Domain.lean:82–175; (d) is pole_eq (112), (e) integral_comp_iff (119). M3 Definition 5.6. Status: T1.
> (3.4) Pole zero. Let p be rational from A to B.
>  (a) pole(A, B, p) ≥ 0. pole(A, B, p) ≤ 0, pole(A, B, p) = 0 and "p is integral A → B" are equivalent; then A₀ = A.
>  (b) If C lies below A and p is integral C → B: C lies below A₀; A₀ = C if and only if d(A) − d(C) ≤ pole(A, B, p); and A₀ = C if im (incl_(C,A), lift_(C,B)(p)) is saturated in A ⊞ B.
>  (c) p : η(A) → η(B), A, B bundles, is rational from A to B if and only if it is integral C → B for some C below A.
> Route. (a) d(A₀) ≤ d(A) (2.3)(b) and (3.3)(d). If the pole is ≤ 0, A₀ = A by (2.3)(c), and p is integral (3.3)(f). If p is integral, A lies below A₀ (3.3)(f), so A₀ = A. (b) (3.3)(f); with C below A₀, the inequality means d(A₀) ≤ d(C), that is A₀ = C (2.3)(c). If the image is saturated, deg_(A⊞B)(Γ_p) = d(C) by (1.4)(b), (3.2). (c) (3.2), (3.3)(f).
> Source: Coh/Domain.lean:154–206. M3, the text after Definition 5.6 (a map is integral exactly when its pole degree is 0). Status: T1.
> (3.5) Precomposition with an integral map. Let p be rational from A to B, q integral C → A, and I = im incl_(A₀,A).
>  (a) For D below C: p ∘ q is integral D → B if and only if im incl_(D,C) ≤ lift_(C,A)(q)⁻¹(I).
>  (b) p ∘ q is rational from C to B, and im incl_(domain(C,B,p∘q),C) = lift_(C,A)(q)⁻¹(I).
>  (c) pole(C, B, p ∘ q) = gap_d(im lift_(C,A)(q), I).
>  (d) pole(C, B, p ∘ q) ≤ pole(A, B, p).
> Route. (a) By (3.3)(e) for q on D (2.3)(d), and (2.8)(c): lift(q)(im incl_(D,C)) ≤ I. (b) K = lift(q)⁻¹(I) is full in C (2.8)(a); C′ = sub_C(K) lies below C with image K (2.8)(d), p ∘ q is integral on C′ by (a), so (3.2). For the domain C₁: im incl_(C₁,C) ≤ K by (3.3)(f) and (a), and C′ lies below C₁ by (3.3)(f), so (2.8)(c). (c) pole = d(C) − d(K) = gap_d(M(C), K) = gap_d(im lift(q), I) by (3.3)(d), (b) and (C3). (d) (1.7)(c) with Z = im lift(q), U = M(A), V = I, η(I) = M(η(A)): the gap is at most gap_d(M(A), I) = d(A) − d(A₀).
> Source: Coh/Domain.lean:218–251. Status: T1.
> (3.6) Change of source and composition. Let p be rational from A to B.
>  (a) If A lies below C, p is rational from C to B and pole(C, B, p) ≤ pole(A, B, p) + d(C) − d(A).
>  (b) If C lies below A, p is rational from C to B and pole(C, B, p) ≤ pole(A, B, p).
>  (c) If q is rational from C to A, p ∘ q is rational from C to B and pole(C, B, p ∘ q) ≤ pole(A, B, p) + pole(C, A, q).
> Route. (a) A₀ lies below A, hence below C, and p is integral A₀ → B; (3.2) gives pole(C, B, p) ≤ d(C) − d(A₀) = (d(C) − d(A)) + (d(A) − d(A₀)). (b) (3.5) with q = incl_(C,A), whose image under η is id. (c) Let C₀ be the domain of q; q is integral C₀ → A, so p ∘ q is rational from C₀ with pole(C₀, B, p ∘ q) ≤ pole(A, B, p) by (3.5)(d). By (a), pole(C, B, p ∘ q) ≤ pole(C₀, B, p ∘ q) + d(C) − d(C₀), and d(C) − d(C₀) = pole(C, A, q) by (3.3)(d).
> Source: Coh/Domain.lean:256–280; (c) is pole_comp (267). M3, the text after Definition 5.6 (subadditive under composition). Status: T1.
> (3.7) Sums. Let p, q be rational from A to B.
>  (a) −p is rational and pole(A, B, −p) = pole(A, B, p). If q is integral A → B, p + q is rational.
>  (b) p + q and p − q are rational, with pole(A, B, p + q) ≤ pole(A, B, p) + pole(A, B, q) and pole(A, B, p − q) ≤ pole(A, B, p) + pole(A, B, q).
> Route. (a) −p is integral A₀ → B (2.1)(b), so pole(−p) ≤ d(A) − d(A₀) = pole(p) by (3.2); apply this to −p too. If q is integral, p + q is integral A₀ → B (2.3)(d); (3.2). (b) Let A₁ be the domain of q; pole(A₁, B, p) ≤ pole(A, B, p) (3.6)(b); let A₂ be the domain of p on A₁. p + q is integral A₂ → B, so pole(A₁, B, p + q) ≤ d(A₁) − d(A₂) = pole(A₁, B, p) (3.2), and by (3.6)(a) pole(A, B, p + q) ≤ pole(A₁, B, p + q) + d(A) − d(A₁) ≤ pole(A, B, p) + pole(A, B, q). For p − q use −q.
> Source: Coh/Domain.lean:284–316; (b) is pole_add (300). M3, the text after Definition 5.6 (subadditive for sums). Status: T1.
> (3.8) Inverses. Let p be rational from A to B and iso.
>  (a) p⁻¹ is rational from B to A, and deg_(B⊞A)(Γ_(p⁻¹)) = deg_(A⊞B)(Γ_p).
>  (b) pole(B, A, p⁻¹) = pole(A, B, p) + d(B) − d(A), and d(domain(B, A, p⁻¹)) = d(A₀).
>  (c) p is an isometry from A₀ to domain(B, A, p⁻¹).
>  (d) d(A) ≤ d(B) + pole(A, B, p).
> Route. (a) The exchange (pr₂, pr₁) : A ⊞ B → B ⊞ A is an isometry over the exchange of η(A) ⊞ η(B) (2.4), carrying Γ_p to Γ_(p⁻¹) (TensorAbelianEnvelopes Part III §4(4.5)); (2.6)(c). (b) The definitions, (a), (3.3)(d). (c) p⁻¹ ∘ p = id is integral A₀ → A, so p is integral A₀ → domain(B, A, p⁻¹) by (3.3)(e); equal degrees by (b); (2.1)(d). (d) (3.4)(a) for p⁻¹, and (b).
> Source: Coh/Rational.lean:38–63, 98. M3, the text after Definition 5.6 (the inverse of a map of finite pole degree). Status: T1.
> (3.9) Degrees along a rational map. Let p be rational from A to B, X rational for A, Y rational for B.
>  (a) p(X) is rational for B, p⁻¹(Y) for A, im p for B and ker p for A.
>  (b) deg_A(X) + deg_B(Y) ≤ deg_A(X ∩ p⁻¹(Y)) + deg_B(Y + p(X)) + pole(A, B, p).
>  (c) If p is mono, deg_A(X) ≤ deg_B(p(X)) + pole(A, B, p).
>  (d) d(A) ≤ deg_A(ker p) + deg_B(im p) + pole(A, B, p).
>  (e) For p integral A → B, (b) holds without the pole, in every coherent arithmetic category.
> Route. X is rational for A₀ (2.6)(d). (a) (2.6)(c) for p on A₀ and (2.6)(d); im p = p(M(η(A))), ker p = p⁻¹(0). (e) (1.8)(b) for lift(p), whose image under η is p. (b) By (e) on A₀: deg_A₀(X) + deg_B(Y) ≤ deg_A₀(X ∩ p⁻¹(Y)) + deg_B(Y + p(X)). By (2.7)(c), deg_A(X) ≤ deg_A₀(X) + d(A) − d(A₀) = deg_A₀(X) + pole(A, B, p); by (2.6)(d), deg_A₀(X ∩ p⁻¹(Y)) ≤ deg_A(X ∩ p⁻¹(Y)). Add. (c) The same with (2.6)(c) on A₀ in place of (e). (d) (b) with X = M(η(A)), Y = 0: deg_A(M(η(A))) = d(A), deg_B(0) = 0, M(η(A)) ∩ ker p = ker p and 0 + im p = im p.
> The manuscript. M3 Lemma 5.4 states (5.2), for two cuts of one bundle, and (5.3), for a map of bundles, as equalities; (b)–(d) are the Lean's inequalities with the pole degree added.
> Source: Coh/Rational.lean:22 ((e), no strictness), 65–96. M3 Lemma 5.4. Status: T1.
> (3.10) Subquotients. Let p be rational from A to B, X rational for A, Y rational for B, p(X) ≤ Y. The induced maps p_sub : sub_η(A)(X) → sub_η(B)(Y) and p_quot : η(A)/X → η(B)/Y are rational from pre_A(X) to pre_B(Y) and from post_A(X) to post_B(Y), and
>  pole(pre_A(X), pre_B(Y), p_sub) + pole(post_A(X), post_B(Y), p_quot) ≤ pole(A, B, p);
> so each of the two is at most pole(A, B, p).
> Route. pre_A₀(X), post_A₀(X) lie below pre_A(X), post_A(X) (2.7)(c), and p_sub, p_quot are integral on them (2.7)(b). By (3.2), (2.5)(a): pole(p_sub) ≤ deg_A(X) − deg_A₀(X), pole(p_quot) ≤ (d(A) − deg_A(X)) − (d(A₀) − deg_A₀(X)); the sum is d(A) − d(A₀). Poles are ≥ 0 (3.4)(a).
> Source: Coh/Rational.lean:107–134. Status: T1.
> (3.11) Composition with integral maps. Let p be rational from A to B.
>  (a) If k is integral C → A and lift_(C,A)(k) is epi, then pole(C, B, p ∘ k) = pole(A, B, p).
>  (b) If g is integral B → D, then pole(A, D, g ∘ p) ≤ pole(A, B, p), and A₀ lies below domain(A, D, g ∘ p).
>  (c) If moreover g is mono and im lift_(B,D)(g) is saturated in D, then domain(A, D, g ∘ p) = A₀ and pole(A, D, g ∘ p) = pole(A, B, p). This holds for every isometry g from B to D.
> Route. (a) (3.5)(c) with im lift(k) = M(A). (b) (3.6)(c) with pole(B, D, g) = 0 (3.4)(a); g ∘ p is integral on A₀; (3.4)(b). (c) On the domain A₁ of g ∘ p, η(lift(g)) ∘ p is integral, lift(g) is mono (2.1)(c) with saturated image, so p is integral A₁ → B (2.6)(a); A₁ lies below A₀ (3.3)(f); (b), (2.3)(c), (3.3)(d). An iso has saturated image M(D).
> Source: Coh/Rational.lean:141–172. Status: T1.
> (3.12) Sums of objects. Let p be rational from A to B.
>  (a) If q is rational from C to D, then p ⊞ q is rational from A ⊞ C to B ⊞ D, domain(A ⊞ C, B ⊞ D, p ⊞ q) = A₀ ⊞ domain(C, D, q), and pole(A ⊞ C, B ⊞ D, p ⊞ q) = pole(A, B, p) + pole(C, D, q).
>  (b) If q is rational from A to D, then (p, q) is rational from A to B ⊞ D with pole at most pole(A, B, p) + pole(A, D, q).
>  (c) If q is rational from C to B, then [p, q] is rational from A ⊞ C to B with pole at most pole(A, B, p) + pole(C, B, q).
> Route. (a) Let C₀ be the domain of q. p ⊞ q is integral on A₀ ⊞ C₀, which lies below A ⊞ C (2.4); so (3.2), and A₀ ⊞ C₀ lies below the domain E (3.4)(b). Conversely p ∘ pr₁ = pr₁ ∘ (p ⊞ q) is integral E → B, so pr₁ is integral E → A₀ by (3.3)(e); likewise pr₂; so the identity (pr₁, pr₂) is integral E → A₀ ⊞ C₀ (2.4); (2.3)(c). The pole: (3.3)(d), (C5). (b) (p, q) = (p ⊞ q) ∘ (id, id); (2.4), (3.5)(b), (d), (a). (c) [p, q] is integral A₀ ⊞ C₀ → B (2.4); (3.2), (C5), (3.3)(d).
> Source: Coh/Rational.lean:181–231. Status: T1.
> (3.13) Cancellation. Let p be rational from A to B.
>  (a) If p is epi and q : η(B) → η(D), then q ∘ p is rational from A to D if and only if q is rational from B to D.
>  (b) If p is mono and q : η(C) → η(A), then p ∘ q is rational from C to B if and only if q is rational from C to A.
> Route. "If": (3.6)(c). (a) (p, q ∘ p) is rational from A to B ⊞ D (3.12)(b); its image, rational by (3.9)(a), is (id, q)(im p) = Γ_q as p is epi. (b) id ⊞ p is rational from C ⊞ A to C ⊞ B (3.12)(a); the preimage of Γ_(p∘q) under it, rational by (3.9)(a), is Γ_q as p is mono.
> Source: Coh/Rational.lean:235–250. Status: T1.
> Check. In the curve model of Part I §1, multiplication by a nonzero rational function h is a rational map from O to O with domain O(−N), N the divisor of poles of h, and pole degree deg N; (3.6)(c), (3.7)(b) become the subadditivity of deg N under products and sums. An illustration, not proved here.
>
> §4. Bands and gaps under tensor products.
> (4.1) Bands. For any objects A, B, C, band(A, B) = B/im incl_(A,B), q = bandProj(A, B) = p_(im incl_(A,B)) and bandCut(A, B, C) = q(im incl_(C,B)) (Part I §1(1.11)). Always: q is epi with kernel im incl_(A,B), bandCut(A, B, C) ≤ M(band(A, B)), and bandCut(A, B, A) = 0. Let A lie below B.
>  (a) (incl_(A,B), q) is short exact, and band(A, B) is a torsion object.
>  (b) bandCut(A, B, B) = M(band(A, B)). For every U ≤ M(band(A, B)), q⁻¹(U) is a full cut of B.
>  (c) d(band(A, B)) = d(B) − d(A).
>  (d) If C lies below D and D below B, then bandCut(A, B, C) ≤ bandCut(A, B, D), for any object A. If A lies below C and C below B, then q⁻¹(bandCut(A, B, C)) = im incl_(C,B) and d(bandCut(A, B, C)) = d(C) − d(A). If C lies below B, A below D and D below B, then bandCut(A, B, C) ≤ bandCut(A, B, D) if and only if C lies below D.
> Route. bandCut(A, B, A) = q(ker q) = 0. (a) incl is mono (2.3)(b); (2.8)(a), (b). (b) incl_(B,B) = id_B and q is epi; q⁻¹(U) contains the full cut ker q (2.8)(a). (c) (2.8)(b) and Part I §2(2.3). (d) (2.8)(b). For A below C below B, ker q ≤ im incl_(C,B), so q⁻¹(q(im incl_(C,B))) = im incl_(C,B), and by (C2) d(bandCut) = d(C) − d(A). Then bandCut(A, B, C) ≤ bandCut(A, B, D) ⇔ im incl_(C,B) ≤ im incl_(D,B) ⇔ C lies below D (2.8)(c).
> Source: Coh/Band.lean:181–237; (c) is d_band (209). Status: T1.
> (4.2) [S] Bundles between A and B. Let A lie below B, and bandForm(A, B, U) = sub_B(q⁻¹(U)) for U ≤ M(band(A, B)) (Part I §1(1.11)).
>  (a) A lies below bandForm(A, B, U), which lies below B; im incl_(bandForm(A,B,U),B) = q⁻¹(U).
>  (b) bandCut(A, B, bandForm(A, B, U)) = U, and bandForm(A, B, bandCut(A, B, C)) = C for A below C below B. bandForm(A, B, 0) = A and bandForm(A, B, M(band(A, B))) = B.
>  (c) If U ≤ V, bandForm(A, B, U) lies below bandForm(A, B, V).
>  (d) d(bandForm(A, B, U)) = d(A) + d(U).
>  So U ↦ bandForm(A, B, U) and C ↦ bandCut(A, B, C) are inverse order isomorphisms between the cuts of the torsion object band(A, B) and the bundles C with A below C below B, and d(C) − d(A) is the degree of the corresponding cut.
> Route. (a) q⁻¹(U) is full (4.1)(b), so (2.8)(d); A lies below it by (2.8)(c) since im incl_(A,B) = ker q ≤ q⁻¹(U). (b) q(q⁻¹(U)) = U as q is epi; q⁻¹(bandCut(A, B, C)) = im incl_(C,B) (4.1)(d) and sub_B(im incl_(C,B)) = C (2.8)(d). The ends: (b) with C = A and C = B and (4.1). (c) q⁻¹(U) ≤ q⁻¹(V) and (2.8)(d). (d) (4.1)(d) and (b): d(U) = d(bandForm) − d(A).
> Source: Coh/Band.lean:241–273. Status: T1.
> (4.3) Gaps under tensor products. Let A be any object, U, V ≤ M(A) with η(U) ≤ η(V), and U·Z the rectangle product of a cut U of A and a cut Z of B, a cut of A ⊗ B (TensorAbelianEnvelopes Part I §1(1.6)). gap_d is as in (1.7).
>  (a) If B is a bundle, gap_d(U·M(B), V·M(B)) = gap_d(U, V)·r(B) and gap_d(M(B)·U, M(B)·V) = r(B)·gap_d(U, V).
>  (b) For cuts P, Q of B and all U, V ≤ M(A): gap_d(U·P, V·Q) = gap_d(P·U, Q·V). If moreover η(U) ≤ η(V) and η(P) ≤ η(Q), then η(U·P) ≤ η(V·Q).
>  (c) If f : S → B has a bundle S as source, gap_d(U·im f, V·im f) ≤ gap_d(U, V)·r(S).
>  (d) Let p : D → B be epi with D a bundle, and Z ≤ M(B). Then gap_d(U·Z, V·Z) ≤ gap_d(U, V)·r(D) and gap_d(Z·U, Z·V) ≤ r(D)·gap_d(U, V). If η(U) = η(V), the same holds for the distance gap_d(U, V) + gap_d(V, U) on both sides. If η(U) = 0, then d(U·Z) ≤ d(U)·r(D) and d(Z·U) ≤ r(D)·d(U).
> Route. (a) gap_d(U·M(B), V·M(B)) = d((U + V)·M(B)) − d(V·M(B)) by (1.7)(a), as (U + V)·M(B) = U·M(B) + V·M(B). By Part I §2(2.9), d(W′·M(B)) = len η(W′)·d(B) + d(W′)·r(B); as η(U + V) = η(V), the difference is (d(U + V) − d(V))·r(B). The second form by (b). (b) The exchange A ⊗ B → B ⊗ A is iso and carries U·P to P·U; (C3). Under the iso η(A ⊗ B) ≅ η(A) ⊗ η(B), η(U·P) corresponds to η(U)·η(P) (TensorAbelianEnvelopes Part III §4(4.4); its condition Rect holds for η by TensorAbelianEnvelopes Part II §1(1.4), as W.C has chosen subobjects and η is total, so that its domain is closed under subobjects (AbelianCategoriesWithLength Part II §1(g))), monotone in each factor. (c) U·im f = (id ⊗ f)(U·M(S)); (1.7)(d) with (b), then (a). (d) S = sub_D(p⁻¹(Z)) is a bundle and f = p ∘ i_(p⁻¹(Z)) has image Z; (c), r(S) ≤ r(D) (Part I §2(2.1)) and gap_d(U, V) ≥ 0. The left form by (b); the distance by adding; for η(U) = 0 take V = 0.
> Source: Coh/Gap.lean:72–152. Status: T1.
>
> §5. Roofs, forcing, slope classes.
> Under strictness every object A carries its roof ρ_A, an epi from a bundle onto A, with the rules of Part I §1(1.9); the routes use its comparison rule and its rules on the roofs of quotients and of subobjects. In (5.1) and (5.2) W is strict [S], except (5.1)(c).
> (5.1) Roofs. (a) If ρ_A and ρ_B have the same source and the same kernel and η(ρ_A) = η(ρ_B), then A = B. (b) Let P be the source of ρ_A and K = ker ρ_A. If η(p_K) = η(ρ_A), then p_K = ρ_A, so P/K = A. (c) If A is a torsion object, then η(f) is the zero arrow for every arrow f with target A, in every coherent arithmetic category. (d) If A is a torsion object, then p_K = ρ_A and P/K = A.
> Route. (a) Epis with the same source and kernel give an iso h : A → B with h ∘ ρ_A = ρ_B (AbelianCategoriesWithLength Part II §3, closing remark); η(h) = id by cancelling the epi η(ρ_A); the comparison rule gives h = id_A. (b) Likewise with h : A → P/K, h ∘ ρ_A = p_K; if A is not a bundle, neither is P/K, and the rule on quotients gives ρ_(P/K) = p_K ∘ ρ_P = p_K (ρ_P = id for the bundle P); the comparison rule gives h = id. (c) len M(η(A)) = r(A) = 0, so η(A) = 0 (StrictZero for G). (d) P/K ≅ A is torsion, so η(p_K) and η(ρ_A) are zero arrows to 0 by (c); then (b).
> Source: Coh/Roof.lean:71–124. Status: T1.
> (5.2) Forcing. Let p : A → B.
>  (a) If p is epi, ker p = U, η(p) = p_(η(U)), and ρ_B = p ∘ ρ_A whenever B is not a bundle, then p = p_U and B = A/U. If B is a torsion object, the condition on η(p) may be dropped.
>  (b) If p is iso, η(p) = id_(η(B)), and p ∘ ρ_A = ρ_B whenever A is not a bundle, then p = id_B.
>  (c) If p is mono, im p = U, η(p) = i_(η(U)), and p ∘ ρ_A = ρ_B ∘ i_V with V = ρ_B⁻¹(U) whenever A is not a bundle, then p = i_U.
> Route. (a) There is an iso h : B → A/U with h ∘ p = p_U (same kernel); η(h) ∘ η(p) = p_(η(U)) = η(p), so η(h) = id. If B is not a bundle, neither is A/U, and h ∘ ρ_B = p_U ∘ ρ_A = ρ_(A/U) by the rule on quotients; the comparison rule gives h = id. For B torsion, η(p) and p_(η(U)) are zero arrows to 0 (5.1)(c), as η(U) = ker η(p) = M(η(A)). (b) η(A) = η(B); the comparison rule. (c) i_U = p ∘ h for an iso h : sub_B(U) → A (same image); η(h) = id as η(p) is mono. If A is not a bundle, neither is sub_B(U), and p ∘ h ∘ ρ_(sub_B(U)) = ρ_B ∘ i_V = p ∘ ρ_A by the rule on subobjects; cancel p; then (b).
> Source: Coh/Force.lean:24–75. Status: T1.
> (5.3) Degree law and slope class of a bundle. No strictness is used.
>  (a) Definition. For an object A, D_A is the degree on the lattice of cuts of G (SlopeLawsAndMaximisers Part II §1(a), §7(b)) whose regular elements are the cuts rational for A and whose value at a regular X is deg_A(X). The slope class slope(A) is the slope law of D_A (SlopeLawsAndMaximisers Part II §5(a)): a chosen law whose call function is t ↦ sup {deg_A(X) − t·len X : X rational for A}, when such a law exists; the choice means nothing otherwise.
>  (b) For a bundle A, D_A is a degree law (SlopeLawsAndMaximisers Part II §1(b)): 0 is regular with value 0, regular elements are closed under ∩ and +, and the value is supermodular on them. Route: (1.3)(a), (c), (1.4)(a) and (1.8).
>  (c) Tensor compatibility is the condition on W that slope(A ⊗ B) = slope(A)·slope(B), the product of laws, which is their convolution (SlopeLawsAndMaximisers Part I §1(a), (f)), for all bundles A, B. It is a hypothesis: nothing here asserts it of any W, and it is stated for the classes chosen in (a).
>  (d) Semistability. For a real t, A is semistable of slope t if A is a bundle, d(A) = t·r(A), and deg_A(X) ≤ t·len X for every X rational for A. A is neutral if it is semistable of slope 0; that is, A is a bundle with d(A) = 0 and deg_A(X) ≤ 0 for every rational X.
> Check. A zero object is a bundle whose only rational cut is 0, with degree 0 and length 0, so it is semistable of every slope. In the curve model of Part I §1 (illustrations, not proved here), a line bundle L is semistable of slope deg L, its only rational cuts being 0 and the whole fibre; for a rational point P, O ⊞ O(P) is not semistable, the line of O(P) having degree 1 > 1/2.
> The manuscript. M3 Definition 5.8 is the slope transform; Definition 5.12 defines semistability by the slope measure being the rank times a point mass, with an equivalent form by cuts, the one taken in (d): when D_A is full on M(η(A)) the two agree by SlopeLawsAndMaximisers Part II §5(c); Definition 5.13 is tensor compatibility. After Definition 5.12 the manuscript states that, for each slope, the semistable bundles are an abelian category; the general statement, for the semistable objects of one phase of a stability function, is in BridgelandStability §2.1 and is not restated here.
> Source: Slope/CohDefs.lean:16 (D), 21 (slope), 24 (TensorCompat), 32 (Semi), 38–55 (Neutral); Slope/CohLaw.lean:19 ((b)). M3 Definitions 5.8, 5.12, 5.13. Status: T1 (definitions, and (b)).

### Why it matters for the library

> Supplier roadmap. End goal, stated given named inputs: for elliptic curves over ℚ, rank equal to the L-function's order at s = 1 (RankAndOrderOfVanishing). Its headline, constructing a category of bundles with tensor product and degree from degree functions on subobjects, is used to build limits of such categories along ultrafilters; these enter the assembly giving as many independent points on short models as the order of vanishing. This part states the calculus of degrees: saturation and supermodularity, rational and integral maps, bounds under tensor products, and the slope law of a bundle. It also states the domain of a rational generic map with its universal property, the pole degree as the drop of degree to the domain, its subadditivity, and the classification of the bundles between two bundles by cuts of a torsion object. The nearest notions in the tree and in Tau Ceti's library are the supermodular degree of subbundles of a Hermitian vector bundle and the rank and degree of a Harder–Narasimhan setting; here degrees live on rational cuts of a generic fibre.

### Known sources

> - The formal library in the public repository https://github.com/openai/math, folder lean/ (Lean 4 with Mathlib). Machine-written and not refereed; consulted as text; nothing was built. Restated, under lean/OAI/NumberTheory/BSD/RADCOM/C03: §1 Coh/Saturation.lean, Coh/Plus.lean, Coh/Gap.lean:29–68; §2 Coh/Integral.lean, Coh/IntAdd.lean, Coh/Interval.lean, Coh/IntervalIntegral.lean, Coh/Band.lean:28–175; §3 Coh/Domain.lean, Coh/Rational.lean; §4 Coh/Band.lean:177–275, Coh/Gap.lean:72–152; §5 Coh/Roof.lean, Coh/Force.lean, Slope/CohDefs.lean, Slope/CohLaw.lean:19–24.
> - OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, preprint, December 19, 2026 edition, in the same repository, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026; the citation block in that folder calls it an OpenAI Math Release preprint. Not peer reviewed. Cited as M3 for Definitions 5.3, 5.6, 5.8, 5.12, 5.13 and Lemma 5.4, checked in the text of its PDF.
> - Roadmaps cited: Parts I and III of this roadmap; AbelianCategoriesWithLength Parts I and II; TensorAbelianEnvelopes Parts I, II, III and V; SlopeLawsAndMaximisers Parts I and II; compared: RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.1, 1.2, 1.4, 1.5, 2.1, 3.1, 4.4; AlgebraicFoliations §§6.1, 6.2; BridgelandStability §2.1; ContinuousRankLatticesAndFiltrationsPartIII §2.1. RankAndOrderOfVanishing in the description of use. Tau Ceti's library: TauCeti/Order/HarderNarasimhan/Basic.lean, for comparison.
> - No book or paper is cited. Written here: the routes and the checks.

### Suggested name

> CoherentArithmeticCategoriesPartII

### Licence class of the sources

> The repository's LICENSE file is the Apache License, Version 2.0, January 2004, in its standard text, with the copyright placeholder of its appendix not filled in; lean/LICENSE is the same text. The repository's README says that the manuscripts and supporting proof artifacts were produced by an unnamed internal model of the publisher; that the collection holds results at different stages of verification, not all of them with Lean formalizations, and that unformalized results could have issues; that the manuscripts are best understood as raw research data rather than polished academic papers; that the publisher defers to the mathematical community on credit, precedence and concurrent work; and that a manuscript is to be cited through the BibTeX block in its folder, which for this manuscript names OpenAI as author and the year 2026. The Lean files restated here carry no copyright line. This roadmap restates every definition and statement in its own words, quotes no sentence of the manuscript and no line of the formal library, and cites them by printed number, folder and file.
