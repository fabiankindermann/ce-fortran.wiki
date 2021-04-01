
<pre>
<span class="fsub">function</span> binomial_coefficient(<span class="inp">n</span>, <span class="inp">k</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the binomial coefficient<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=\begin{pmatrix}n\\ k\end{pmatrix} = \frac{n!}{k^!\cdot(n-k)!}."></p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: n</span></code><br />
Total number of elements. Note that this input parameter can not be negative.</li>
<li><code><span class="inp">integer :: k</span></code><br />
Size of the subset of elements to draw without replacement. Note that needs to be an element of <img src="https://render.githubusercontent.com/render/math?math=\{0, 1, \ldots, n\}">.</li>
</ul>
<h2><span >Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: binomial_coefficient </code><br />
The value of the binomial coefficient. Note that we use a <code>real*8</code> number, as it has the larger range than an integer. If necessary, you can convert the number back into integer using the intrinsic Fortran function <code>int</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
</ul>
