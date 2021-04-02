<pre>
  <span class="fsub">function</span> toc(<span class="opt">file</span>)
</pre>

<h4><span class="fsub2">Description:</span></h4>
This subroutine stops the CPU timer and prints the time that has elapsed since the timer has been started using the subroutine <a href="https://www.ce-fortran.com/tic/">tic</a>. If the optional variable <code><span class="opt">file</span></code> is not present, the subroutine prints the resulting time to the screen. Otherwise, it prints it to the file specified in the file handle.

<h4><span class="opt">Optional arguments:</span></h4>
<ul style="list-style: none;">
  <li><code><span class="opt">integer :: file</span></code>
      If a file handle is supplied through this variable, the resulting time is printed into this file. To create a file handle, you can use the <code>open</code> statement. If you, for example, use the code
<pre>
  open(21, file = "output.out")
  call toc(21)
</pre>
the output time is printed to the file <code>output.out</code>.
</li>
</ul>