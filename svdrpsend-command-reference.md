
<header>
<h1>svdrpsend</h1>
<p>27 Dec 2021</p>
</header>
<h1>NAME</h1>
<p>svdrpsend - sends commands to VDR</p>
<h1>SYNOPSIS</h1>
<p>svdrpsend [<em>options</em>] <em>command</em></p>
<h1>DESCRIPTION</h1>
<p>This program sends commands to VDR (the Video Disk Recorder) and displays the result. A list of available commands can be shown by sending the HELP command.</p>
<h1>OPTIONS</h1>
<dl>
<dt><h3><strong>-d</strong> <em>hostname</em></h3></dt>
<dd><p>Accesses the VDR at the specified <em>hostname</em> (default is localhost).</p>
</dd>
<dt><h3><strong>-p</strong> <em>port</em></h3></dt>
<dd><p>Uses the SVDRP port number <em>port</em> (default is 6419).</p>
</dd>
</dl>
<h1>EXAMPLES</h1>
<p>To request the available commands from the VDR running on the local host:</p>
<p>svdrpsend HELP</p>
<h1>AUTHORS</h1>
<p>Written by Tobias Grimm &lt;tg@e-tobi.net&gt;</p>
<p>Permission is granted to copy, distribute and/or modify this document under the terms of the GNU General Public License, Version 2 any later version published by the Free Software Foundation.</p>
<p>On Debian systems, the complete text of the GNU General Public License can be found in /usr/share/common-licenses/GPL.</p>
<h1>SEE ALSO</h1>
<p><a href="VDR-command-reference">vdr(1)</a>, <a href="VDR-file-formats-and-conventions">vdr(5)</a></p>

