

<div>
<section>
<h1>NAME</h1>
<p>svdrpsend - sends commands to VDR</p>
</section>
<section>
<h1>SYNOPSIS</h1>
<p>svdrpsend [<i>options</i>] <i>command</i></p>
</section>
<section>
<h1>DESCRIPTION</h1>
<p>This program sends commands to VDR (the Video Disk Recorder) and
    displays the result. A list of available commands can be shown by sending
    the HELP command.</p>
</section>
<section>
<h1>OPTIONS</h1>
<dl>
  <dt><h3>-d</b> <i>hostname</i></h3></dt>
  <dd>Accesses the VDR at the specified <i>hostname</i> (default is
    localhost).</dd>
  <dt><h3>-p</b> <i>port</i></h3></dt>
  <dd>Uses the SVDRP port number <i>port</i> (default is 6419).</dd>
</dl>
</section>
<section>
<h1>EXAMPLES</h1>
<p>To request the available commands from the VDR running on the
    local host:</p>
<p>svdrpsend HELP</p>
</section>
<section>
<h1>AUTHORS</h1>
<p>Written by Tobias Grimm &lt;tg@e-tobi.net&gt;</p>
<p>Permission is granted to copy, distribute and/or modify this
    document under the terms of the GNU General Public License, Version 2 any
    later version published by the Free Software Foundation.</p>
<p>On Debian systems, the complete text of the GNU General Public
    License can be found in /usr/share/common-licenses/GPL.</p>
</section>
<section>
<h1><a class="permalink" href="#SEE_ALSO">SEE
  ALSO</a></h1>
<p><a href="VDR-command-reference">vdr(1)</a>, <a href="VDR-file-formats-and-conventions">vdr(5)</a></p>
</section>
</div>
<table>
  <tr>
    <td>27 Dec 2021</td>
    <td>2.6</td>
  </tr>
</table>

