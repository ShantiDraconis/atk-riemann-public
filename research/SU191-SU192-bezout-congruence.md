# SU191–SU192: coefficient Bezout congruence

Let F(z)=sum a_n z^n, a_0=1, G=-F'/F=sum m_n z^n (formal series over R).
The bivariate series H(z,w)=(zG(z)-wG(w))/(z-w) has coefficient m_(i+j) at z^i w^j.
Multiplying by F(z)F(w) gives B(z,w)=(w F'(w)F(z)-z F'(z)F(w))/(z-w).
The numerator vanishes on the diagonal; division is understood degree by degree.
For i,j>=0,
B_ij=sum_(l=0)^j (j-i-1-2l) a_(i+1+l) a_(j-l).
Indeed the numerator coefficient at z^p w^q is (q-p)a_p a_q, and coefficient comparison gives B_ij-B_(i+1,j-1)=(j-i-1)a_(i+1)a_j, with negative indices zero.

For r>=1 define T_r[i,j]=a_(i-j) for i>=j and zero otherwise (0-based).
Coefficient convolution gives B_r=T_r H_r T_r^T. T_r is unit lower triangular.
Consequently B_r is PSD iff H_r is PSD, and det B_r=det H_r.
For the normalized xi cosine transform substitute a_n=(-1)^n M_n/((2n)! M_0).
This removes logarithmic recurrence from the matrix test, but is an equivalent condition, not a proof of positivity. No claim of improved conditioning, novelty or RH proof.
SU191 universal positivity and SU192 independent Gram factorization remain OPEN.
No Lean compilation run.
