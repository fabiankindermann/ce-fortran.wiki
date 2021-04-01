<pre>
<span class="fsub">subroutine</span> grid_Cons_Cheb(<span class="out">a</span>, <span class="inp">left</span>, <span class="inp">right</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Creates <img src="https://render.githubusercontent.com/render/math?math=n+1"> Chebychev nodes or gridpoints <img src="https://render.githubusercontent.com/render/math?math=\{x_0, x_1, \ldots, x_n\}"> on the interval <img src="https://render.githubusercontent.com/render/math?math=[a, b]"> according to the formula<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=x_i = \frac{a+b}{2} + \frac{b-a}{2} \cdot \cos\left(\frac{2(n-i) + 1}{2n+2}\cdot\pi\right) \quad \text{for} \quad i = 0, 1, \ldots, n."></p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=a">.</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=b">.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: a(:)</span></code><br />
A one-dimensional array of arbitrary length. The subroutine fills up this array with the respective gridpoints.</li>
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
