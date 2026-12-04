# SU205 regional certificate

Let F be entire with real coefficients, F(0)=1, F'(0)=-a<0. For r>0 define b=sum_{n>=1}|a_n|r^n, c=sum_{n>=2}n|a_n|r^(n-1), d=sum_{n>=2}n(n-1)|a_n|r^(n-2). Assume b<1. Then |F|>=1-b, |F'+a|<=c, |F''|<=d on the closed disk.

For Q=-zF'/F, differentiation and the triangle inequality give
|Q'-a| <= L := (c+a*b+r*d)/(1-b)+r*(a+c)^2/(1-b)^2.
Indeed -F'/F-a=(-F'-aF)/F. If L<a, integration along the vertical segment from x to x+iy gives Im Q(x+iy)>=(a-L)y for y>=0 and |x+iy|<=r. Hence N>= (a-L)(1-b)^2 y.

This is an unconditional sufficient regional certificate, not a global criterion. For the normalized xi cosine transform the absolute coefficients are M_n/((2n)! M_0), so b=F(-r)-1, c=-F'(-r)-a, d=F''(-r). These quantities can be bounded by positive real integrals. No numerical radius certified here, no Lean compilation, no novelty claim. RH remains OPEN.
