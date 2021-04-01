
<pre>
<span class="fsub">subroutine</span> setiter_root(<span class="inp">iter</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Allows to alter the maximum number of iterations of the root-finder <code>fzero</code>, if you feel that the default number of 200 iterations is not enough for solving your problem.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: iter</span></code><br />
A scalar value indicating the new number of iterations. Note that <code>iter</code> needs to be strictly greater than 0, otherwise the subroutine will throw an error message.</li>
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
<li><code>prog10_06.f90</code></li>
</ul>
</li>
</ul>
