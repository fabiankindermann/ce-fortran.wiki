<pre>
<span class="fsub">subroutine</span> execplot(<span class="opt">xlim</span>, <span class="opt">xticks</span>, <span class="opt">xlabel</span>, <span class="opt">ylim</span>, <span class="opt">yticks</span>, <span class="opt">ylabel</span>, <span class="opt">title</span>, <span class="opt">legend</span>, <span class="opt">filename</span>, <span class="opt">filetype</span>, 
<span class="opt">output</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Our toolbox provides a set of routines that can be used for plotting graphs directly out of your Fortran program. The plotting process for 2D-graphs thereby consists of two steps. The subroutines <a href="https://www.ce-fortran.com/plot/">plot</a> and <a href="https://www.ce-fortran.com/plot_hist/">plot_hist</a> allow to add plotdata (i.e. lines, dots and histograms) to your plots (almost as many as you want). After you&#8217;ve added all the necessary data to your plot, you can start the plotting process by means of the subroutine <a href="https://www.ce-fortran.com/execplot/">execplot</a>, which will transfer your plot data to the program <a href="http://gnuplot.info/" target=_blank>GNUplot</a> and start this program, so that your graphs will be displayed in a pop-up window. </p>
<p>The subroutine <code>execplot</code> can be used for starting the plot program. It contains several optional input arguments by which you can control the appearance of your plot.</p>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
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
This character variable allows to attach a label to the y-axis informing about its content.
</li>
<li><code><span class="opt">character(LEN=*) :: title</span></code><br />
This character variable will be displayed as title above the plot.
</li>
<li><code><span class="opt">character(LEN=2) :: legend</span></code><br />
This character of length two allows to specify where the legend of the plot should be located. There is a total of 12 options. The first character of the input variable defines whether the legend should be placed on the left, center or right part of the plot. The second character defines whether the legend should be placed on the inside north area of the graph (<code>n</code>), on the inside south area (<code>s</code>), outside of the graph (<code>o</code>) or below the graph (<code>b</code>). If no input is present, then the subroutine places the legend below the graph in the center location. The following graphical representation summarizes your choice options.</p>
<pre>
co 
------------------------------
|ln cn rn|
| |
