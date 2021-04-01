<pre>
<span class="fsub">function</span> betaCDF(<span class="inp">x</span>, <span class="opt">p</span>, <span class="opt">q</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F(x) = \frac{1}{B(p, q)} \cdot \int_0^x t^{p-1}\cdot (1-t)^{q-1}\ dt \quad \text{with} \quad x \in [0; 1]"></p>
of the beta distribution with shape parameters <img src="https://render.githubusercontent.com/render/math?math=p"> and <img src="https://render.githubusercontent.com/render/math?math=q">. <img src="https://render.githubusercontent.com/render/math?math=B(p, q)"> denotes the beta function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=B(p, q) = \int_0^1 t^{p-1}\cdot (1-t)^{q-1}\ dt."></p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the cumulative distribution function of the beta distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: p</span></code><br />
Shape parameter. If not present, the function uses <code>p = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">real*8 :: q</span></code><br />
Shape parameter. If not present, the function uses <code>q = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span >Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: betaCDF</code><br />
The value of the cumulative distribution function at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>Fortran Code by John Burkardt available as <a href="https://people.sc.fsu.edu/~jburkardt/f_src/asa245/asa245.html" rel="noopener" target="_blank">Algorithm ASA245</a>.</li>
<li>Fortran Code by John Burkardt available as <a href="https://people.sc.fsu.edu/~jburkardt/f_src/asa063/asa063.html" rel="noopener" target="_blank">Algorithm ASA063</a>.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
<li>Majumder, K.L. &#038; Bhattacharjee, G.P. (1973). Algorithm AS 63: The incomplete Beta Integral, <span style="font-style: italic">Applied Statistics</span>, 22(3), 409-411.</li>
<li>Macleod, A.J. (1989). Algorithm AS 245: A Robust and Reliable Algorithm for the Logarithm of the Gamma Function. <span style="font-style: italic">Applied Statistics</span>, 38(2), 397-402.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_15.f90</code></li>
</ul>
</li>
</ul>
