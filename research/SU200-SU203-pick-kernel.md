# SU200–SU203: Pick criterion

Let F be the normalized entire xi transform in the squared Fourier variable, F(0)=1, with real coefficients. Put Q=-zF'/F and N(z)=Im(-zF'(z) conjugate(F(z))).

For Im z>0 and F(z) != 0, Im Q(z)=N(z)/|F(z)|^2. Thus N>=0 throughout the upper half-plane is sufficient for RH: if F had a zero a there of multiplicity d, Q(z)=-da/(z-a)+O(1). On a sufficiently small circle centered at a, contained in the upper half-plane, the imaginary part of this nonzero principal term takes both signs and dominates the bounded remainder. This contradicts N>=0. Conjugation excludes lower half-plane zeros; positivity of the cosine transform on the negative real axis excludes negative zeros.

Conversely under RH, the order-1/2 canonical product (more precisely order <=1/2, genus zero) gives Q(z)=sum_j z/(lambda_j-z), with lambda_j>0 counted with multiplicity and sum 1/lambda_j finite. Hence Im Q(z)=Im(z) sum_j lambda_j/|lambda_j-z|^2 >0.

With F(z)=integral cos(t sqrt(z)) Phi(t) dt / M0, define C(t,z)=cos(t sqrt(z)), S(t,z)=t sqrt(z) sin(t sqrt(z))/2. Then M0^2 N(z)=double integral Phi(t)Phi(u) Im(S(t,z) conjugate(C(u,z))) dt du. The integrals converge by superexponential decay. This identity does not imply pointwise positivity: at u=0 and sqrt(z)=x+iy with x,y>0, t=2pi/x gives Im S=t*x*sinh(t*y)/2>0, whereas t=pi/x gives Im S=-t*x*sinh(t*y)/2<0. Continuity extends the negative sign to u>0 small. Thus naive pointwise positivity fails.

The criterion is equivalent to RH, not a proof. The remaining obligation is an integrated sign estimate exploiting the actual theta kernel. No novelty claim, no Lean build.
