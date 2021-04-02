
<pre>
<span class="fsub">subroutine</span> settol_root(<span class="inp">tol</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Allows to alter the tolerance level <img src="https://latex.codecogs.com/svg.latex?\epsilon"/> of the root-finder <code>fzero</code>. By default, the tolerance level is <img src="https://latex.codecogs.com/svg.latex?10^{-8}"/>. The tolerance level is used by <code>fzero</code> to indicate whether a root of the non-linear equation system <img src="https://latex.codecogs.com/svg.latex?f(x) = 0"/> has been found. The subroutine thereby considers the value <img src="https://latex.codecogs.com/svg.latex?x"/> an (approximate) root of the system, if<br/>
<p align="center"><img src="https://latex.codecogs.com/svg.latex?\max_{i \in \{1, \ldots, n\}} |f_i(x)| < \epsilon."/></p>

<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: tol</span></code><br />
A scalar value indicating the new tolerance level for the root-finder <code>fzero</code>. Note that <code>tol</code> needs to be strictly greater than 0, otherwise the subroutine will throw an error message.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Broydn, C.G. (1967). Quasi-Newton methods and their application to function minimisation. <span style="font-style: italic">Mathematics of Computation</span>, 19, 577-593.</li>
<li>Allen, M.B. &#038; Isaacson, E.L. (1998). <span style="font-style: italic">Numerical Analysis for Applied Science</span>. Wiley Series in Pure and Applied Mathematics, New York: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog09_08.f90</code></li>
<li><code>prog09_08m.f90</code></li>
<li><code>prog09_09.f90</code></li>
<li><code>prog09_09m.f90</code></li>
<li><code>prog09_10.f90</code></li>
<li><code>prog09_10m.f90</code></li>
<li><code>prog10_04.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_06.f90</code></li>
</ul>
</li>
</ul>
