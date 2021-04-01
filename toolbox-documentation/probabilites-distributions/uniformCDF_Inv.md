<pre>
<span class="fsub">function</span> uniformCDF_Inv(<span class="inp">x</span>, <span class="opt">a</span>, <span class="opt">b</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the inverse of the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F^{-1}(x) = a + x\cdot(b-a) \enspace \text{for } \enspace x \in (0, 1)"></p>
of the uniform distribution on the interval <img src="https://render.githubusercontent.com/render/math?math=[a, b]"> at point <img src="https://render.githubusercontent.com/render/math?math=x">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the inverse of the cumulative distribution function of the uniform distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: a</span></code><br />
The left endpoint of the interval on which the distribution exists. If not present, the function uses <code>a = 0</code>.</li>
<li><code><span class="opt">real*8 :: b</span></code><br />
The right endpoint of the interval on which the distribution exists. If not present, the function uses <code>b = 1</code>. Note that <img src="https://render.githubusercontent.com/render/math?math=b \geq a"> needs to hold, otherwise the function throws an error message.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: uniformCDF_Inv</code><br />
The value of the inverse of the cumulative distribution function at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
</ul>
