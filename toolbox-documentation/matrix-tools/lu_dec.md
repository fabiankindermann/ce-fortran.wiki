
<pre>
<span class="fsub">subroutine</span> lu_dec(<span class="inp">a</span>, <span class="out">l</span>, <span class="out">u</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine decomposes a matrix <img src="https://render.githubusercontent.com/render/math?math=A \in \mathbb{R}^{n \times n}"> into a lower triangular matrix <img src="https://render.githubusercontent.com/render/math?math=L \in \mathbb{R}^{n \times n}"> and an upper triangular matrix <img src="https://render.githubusercontent.com/render/math?math=U \in \mathbb{R}^{n \times n}">, such that <img src="https://render.githubusercontent.com/render/math?math=A = L \cdot U">. Note that the matrices <img src="https://render.githubusercontent.com/render/math?math=A">, <img src="https://render.githubusercontent.com/render/math?math=L"> and <img src="https://render.githubusercontent.com/render/math?math=U"> need to be square matrices and all have the same size.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: a(:, :)</span></code><br />
The square matrix that should be decomposed into a lower and an upper triangular martix.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: l(:, :)</span></code><br />
The lower triangular decomposition matrix. Must have the same size as <code>a</code>.</li>
<li><code><span class="out">real*8 :: u(:, :)</span></code><br />
The upper triangular decomposition matrix. Must have the same size as <code>a</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from the <span style="font-style: italic">Crout&#8217;s method with partial pivoting</span> algorithm in:
<ul style="list-style: circle;">
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Golub, G.H. &#038; Van Loan, C.F. (2013). <span style="font-style: italic">Matrix Computations</span>, 4th ed. Baltimore: Johns Hopkins University Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_02.f90</code></li>
</ul>
</li>
</ul>
