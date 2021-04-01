<pre>
<span class="fsub">subroutine</span> plot3d(<span class="inp">xin</span>, <span class="inp">yin</span>, <span class="inp">zin</span>, <span class="opt">color</span>, <span class="opt">linewidth</span>, <span class="opt">marker</span>, <span class="opt">markersize</span>, <span class="opt">noline</span>, <span class="opt">xlim</span>, <span class="opt">xticks</span>, <span class="opt">xlabel</span>, 
<span class="opt">ylim</span>, <span class="opt">yticks</span>, <span class="opt">ylabel</span>, <span class="opt">zlim</span>, <span class="opt">zticks</span>, <span class="opt">zlevel</span>, <span class="opt">zlabel</span>, <span class="opt">surf</span>, <span class="opt">surf_color</span>, <span class="opt">transparent</span>, 
<span class="opt">view</span>, <span class="opt">title</span>, <span class="opt">filename</span>, <span class="opt">filetype</span>, <span class="opt">output</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Our toolbox provides a set of routines that can be used for plotting graphs directly out of your Fortran program. Contrary to the plotting process for 2D-graphs, there is only one 3D plotting routine that allows to draw lines or surfaces in 3D in one step. It directly transfers your plotting data to the program <a href="http://gnuplot.info/" target=_blank>GNUplot</a> and starts this program, so that your graph will be displayed in a pop-up window. Note that this routine only allows to draw one line or surface at a time.</p>
<p>A surface in 3D is defined by a function <img src="https://render.githubusercontent.com/render/math?math=z(x, y): \mathbb R^2 \rightarrow \mathbb R"> that maps two points into a real value. As we can not work in function spaces on our computer, we have to define or surface at a discrete set of points. For the sake of simplicity, we restrict the discrete representation to rectilinear grids. Hence, a surface in 3D for us is represented by a discrete set of triplets <img src="https://render.githubusercontent.com/render/math?math=\{(x_i, y_j, z_{i,j})\}_{i=0, j=0}^{n,m}">. The surface-plotting version of the subroutine <code>plot3d</code> receives the sets <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">, <img src="https://render.githubusercontent.com/render/math?math=\{y_j\}_{j=0}^m"> and <img src="https://render.githubusercontent.com/render/math?math=\{z_{i,j}\}_{i=0,j=0}^{n,m}"> as input and plots the respective surface in 3D-space.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: xin(:)</span></code><br />
This is a one-dimensional array of arbitrary length that contains the x-data <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n"> for plotting.</li>
<li><code><span class="inp">real*8 :: yin(:)</span></code><br />
This is a one-dimensional array that contains the y-data <img src="https://render.githubusercontent.com/render/math?math=\{y_j\}_{j=0}^m"> for plotting.</li>
<li><code><span class="inp">real*8 :: zin(:, :)</span></code><br />
This is a two-dimensional array that contains the z-data <img src="https://render.githubusercontent.com/render/math?math=\{z_{i,j}\}_{i=0,j=0}^{n,m}"> for plotting. This array needs to have exactly the same length as the array <code>xin</code> in the first dimension and the same length as the array <code>yin</code> in the second dimension. Otherwise the subroutine throws an error message.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">character(LEN=*) :: color</span></code><br />
This <code>character</code> argument allows to specify the color of the line that should be drawn. You can use both literal color names like <code>'blue'</code> or <code>'red'</code> or hexadecimal color codes like <code>'#0000FF'</code> for blue or <code>'#FF0000'</code> for red. The internet offers multiple sources that allow you to determine the hexadecimal codes of colors. For further information about colors in GNUplot, you can look at its <a href="http://www.gnuplot.info/documentation.html" target=_blank>documentation</a>. If no color value is specified, then the plotting routine will give each line a different color according to a predetermined color scheme.</li>
<li><code><span class="opt">real*8 :: linewidth</span></code><br />
This variable specifies the width of the line that should be drawn. The default linewidth is equal to <code>2d0</code>.</li>
<li><code><span class="opt">integer :: marker</span></code><br />
This variable specifies whether a marker should be placed on each x-y-data-pair and how this marker should look like. If this argument is not present when the subroutine <code>plot</code> is called, then no marker will be placed. If this argument is present in your subroutine call, then you can choose among 13 different markers. Just try out for yourself how they look like. Note that when the <code>nolines</code> option is set to <code>.true.</code>, then markers are placed automatically on this plot.</li>
<li><code><span class="opt">real*8 :: markersize</span></code><br />
This variable specifies the size of the markers set on each x-y-data-pair. The default markersize is equal to <code>1d0</code>.</li>
<li><code><span class="opt">logical :: noline</span></code><br />
If this logical variable is present and set to a value of <code>.true.</code>, then there will be no connecting line between the x-y-data-pairs supplied in <code>xi</code> and <code>yi</code>. Instead, the subroutine will only draw markers for each x-y-data-pair.</li>
<li><code><span class="opt">real*8 :: xlim(2)</span></code><br />
This one-dimensional array of length two defines the plotting range on the x-axis of your plot. The first entry gives the lower bound of the range, the second the upper bound.
</li>
<li><code><span class="opt">real*8 :: xticks</span></code><br />
This argument defines the distance between two successive tick values on the x-axis of the plot.
</li>
<li><code><span class="opt">character(LEN=*) :: xlabel</span></code><br />
This character variable allows to attach a label to the x-axis informing about its content.
</li>
<li><code><span class="opt">real*8 :: ylim(2)</span></code><br />
This one-dimensional array of length two defines the plotting range on the y-axis of your plot. The first entry gives the lower bound of the range, the second the upper bound.
</li>
<li><code><span class="opt">real*8 :: yticks</span></code><br />
This argument defines the distance between two successive tick values on the y-axis of the plot.
</li>
<li><code><span class="opt">character(LEN=*) :: ylabel</span></code><br />
This character variable allows to attach a label to the y-axis informing about its content.</p>
<li><code><span class="opt">real*8 :: zlim(2)</span></code><br />
This one-dimensional array of length two defines the plotting range on the z-axis of your plot. The first entry gives the lower bound of the range, the second the upper bound.
</li>
<li><code><span class="opt">real*8 :: zticks</span></code><br />
This argument defines the distance between two successive tick values on the z-axis of the plot.
</li>
<li><code><span class="opt">real*8 :: zlevel</span></code><br />
By means of this variable, you can alter the level at which the x-y-plane intersects with the z-axis. This input variable needs to have a value in the interval <img src="https://render.githubusercontent.com/render/math?math=[0, 1]">. If <code>zlevel</code> is equal to 0, then the x-y-plane will appear at the bottom of the z-axis range. If <code>zlevel</code> is equal to 1, then the x-y-plane will appear at the top of the z-axis range. For anything in between, the x-y-plane intersects with the z-axis somewhere in the middle.
</li>
<li><code><span class="opt">character(LEN=*) :: zlabel</span></code><br />
This character variable allows to attach a label to the y-axis informing about its content.
</li>
<li><code><span class="opt">logical :: surf</span></code><br />
If this logical variable has a value of <code>.true.</code>, then the surface in between the point combinations <img src="https://render.githubusercontent.com/render/math?math=(x_i, y_j)"> will be colored. If no value is present for this variable, the subroutine will not color the surface.
</li>
<li><code><span class="opt">integer :: surf_color</span></code><br />
With this variable, you can choose one of 6 different color palettes for the coloring of the surface. This will only be effective, if the optional input variable <code>surf</code> is present and equal to <code>.true.</code>. Just try out for yourself how the color palettes look like.
</li>
<li><code><span class="opt">logical :: transparent</span></code><br />
If this logical variable has a value of <code>.false.</code>, then the surface in between the point combinations <img src="https://render.githubusercontent.com/render/math?math=(x_i, y_j)"> will not appear transparent but be fully colored. If no value is present for this variable, the subroutine will use a value of <code>.true.</code>.
</li>
<li><code><span class="opt">real*8 :: view(2)</span></code><br />
This one-dimensional array of length two defines the viewing angle for the 3d plot. Both elements should range in the interval <img src="https://render.githubusercontent.com/render/math?math=[0, 360]"> and define the rotation angles of the graph along the x-axis and the z-axis in degrees, respectively. If no value is present for this variable, GNUplot will try to search for a useful viewing angle. If you set both elements of <code>view</code> to zero, then the plot will appear with the screen horizontal axis being the x-axis and the vertical axis the y-axis. The z-axis is hence perpendicular to the screen.
</li>
<li><code><span class="opt">character(LEN=*) :: title</span></code><br />
This character variable will be displayed as title above the plot.
</li>
<li><code><span class="opt">character(LEN=*) :: filename</span></code><br />
This character variable allows to specify a filename under which the graph should be exported. If no input is present, then the graph is not exported at all.
</li>
<li><code><span class="opt">character(LEN=*) :: filetype</span></code><br />
This character variable allows to specify a file type under which the graph should be exported. You can choose from either <code>'eps'</code> or <code>'png'</code>. Note that this option only takes effect, if the variable <code>filename</code> is specified. If no input is present, then the subroutine exports the graph in <code>'eps'</code> format.
</li>
<li><code><span class="opt">character(LEN=*) :: output</span></code><br />
This character variable allows you to export the actual raw plotting data in GNUplot format. This can be a useful option if you want to manually work on the appearance of your graph. <code>output</code> thereby defines the name of the output files created by this subroutine. Please see the documentation of <a href="http://gnuplot.info/documentation.html" target=_blank>GNUplot</a> for further details.
</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li><a href="http://www.gnuplot.info/documentation.html" rel="noopener" target="_blank">The gnuplot documentation.</a></li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog01_18.f90</code></li>
</ul>
</li>
</ul>
