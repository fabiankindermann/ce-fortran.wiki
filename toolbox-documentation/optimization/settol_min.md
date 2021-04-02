
<pre>
<span class="fsub">subroutine</span> settol_min(<span class="inp">tol</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Allows to alter the tolerance level <img src="https://latex.codecogs.com/svg.latex?\epsilon"/> of the minimizer <code>fminsearch</code>. By default, the tolerance level is <img src="https://latex.codecogs.com/svg.latex?10^{-8}"/>. The tolerance level is used by <code>fminsearch</code> to indicate whether a minimum of the function <img src="https://latex.codecogs.com/svg.latex?f"/> has been found. The subroutine thereby considers the value <img src="https://latex.codecogs.com/svg.latex?x"/> an (approximate) minimum of the function, if for two successive iterates <img src="https://latex.codecogs.com/svg.latex?x_i"/> and <img src="https://latex.codecogs.com/svg.latex?x_{i-1}"/> of the minimization process<br/>
<p align="center"><img src="https://latex.codecogs.com/svg.latex?\frac{|f(x_i)\ -\ f(x_{i-1})|}{\frac{|f_i(x)|\ +\ |f_{i-1}(x)|}{2}} < \epsilon"/></p>
holds.



<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: tol</span></code><br />
A scalar value indicating the new tolerance level for the minimizer <code>fminsearch</code>. Note that <code>tol</code> needs to be strictly greater than 0, otherwise the subroutine will throw an error message.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Brent, R.P. (2003). <span style="font-style: italic">Algorithms for Minimization without Derivatives</span>. Mineola: Dover Books on Mathematics.</li>
<li>Acton, F.S. (1997). <span style="font-style: italic">Numerical Methods that Work</span>. The Mathematical Association of America.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog05_04.f90</code></li>
<li><code>prog05_05.f90</code></li>
</ul>
</li>
</ul>
