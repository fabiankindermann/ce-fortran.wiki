
<pre>
<span class="fsub">subroutine</span> legendre(<span class="inp">x1</span>, <span class="inp">x2</span>, <span class="out">x</span>, <span class="out">w</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates the nodes and weights for a Gauss-Legendre approximation of an integral<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=\int_{a}^b\ f(x)\ dx\ \approx\ \sum_{i=0}^n w_i \cdot f(x_i)."></p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style:none;">
<li><code><span class="inp">real*8 :: x_1</span></code><br />
The left interval endpoint of the integration interval <img src="https://render.githubusercontent.com/render/math?math=a">.</li>
<li><code><span class="inp">real*8 :: x_2</span></code><br />
The right interval endpoint of the integration interval <img src="https://render.githubusercontent.com/render/math?math=b">.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style:none;">
<li><code><span class="out">real*8 :: x(:)</span></code><br />
A one-dimensional array into which the subroutine stores the nodes for the Gauss-Legendre approximation.</li>
<li><code><span class="out">real*8 :: w(:)</span></code><br />
A one-dimensional array into which the subroutine stores the weights for the Gauss-Legendre approximation. Note that <code>w(:)</code> needs to have exactly the same size as <code>x(:)</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Stoer, J. &#038; Bulirsch, R. (2002). <span style="font-style: italic">Introduction to Numerical Analysis</span>. New York: Springer Text in Applied Mathematics.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_13.f90</code></li>
</ul>
</li>
</ul>
