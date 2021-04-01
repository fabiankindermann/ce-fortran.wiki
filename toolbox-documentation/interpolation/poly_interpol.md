<pre>
<span class="fsub">function</span> poly_interpol(<span class="inp">x</span>, <span class="inp">xi</span>, <span class="inp">yi</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Interpolates the (arbitrary) data pairs <img src="https://render.githubusercontent.com/render/math?math=\{(x_i, y_i)\}_{i=0}^n"> by a polynomial of degree <img src="https://render.githubusercontent.com/render/math?math=n">, so that<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=y_i = \sum_{k=0}^n \beta_k\cdot x_i^k \quad \text{for all} \quad i = 0, \ldots, n"></p>
with suitable coefficients <img src="https://render.githubusercontent.com/render/math?math=\beta_k">. The function evaluates the interpolating polynomial at the supplied value(s) <img src="https://render.githubusercontent.com/render/math?math=x">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
The point(s) where to evaluate the interpolating polynomial. This can be either a scalar or a one-dimensional array of arbitrary size. In the latter case, the polynomial is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: xi(:)</span></code><br />
A one-dimensional array containing the nodes at which the interpolation data is supplied.</li>
<li><code><span class="inp">real*8 :: yi(:)</span></code><br />
A one-dimensional array containing the interpolation data at the nodes <code>xi</code>. This input variable needs to have the same length as <code>xi</code>.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span> </h2>
<ul style="list-style: none;">
<li><code>real*8 :: poly_interpol</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: poly_interpol(:)</code><br />
The value of the interpolating polynomial at the point(s) supplied in <code>x</code>. This is a scalar if x is a scalar and a one-dimensional array if x is an array.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Süli, E. &#038; Mayers, D. F. (2003). <span style="font-style: italic">An Introduction to Numerical Analysis</span>. Cambridge: Cambridge University Press.</li>
<li>Powell, M.J.D. (1996). <span style="font-style: italic">Approximation Theory and Methods</span>. Cambridge: Cambridge University Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_17.f90</code></li>
</ul>
</li>
</ul>
