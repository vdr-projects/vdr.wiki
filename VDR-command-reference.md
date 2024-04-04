

<div>
<section>
<h1>NAME</h1>
<p>vdr - the Video Disk Recorder</p>
</section>
<section>
<h1>SYNOPSIS</h1>
<p><b>vdr</b> [options]</p>
</section>
<section>
<h1>DESCRIPTION</h1>
<p><b>vdr</b> implements a complete digital Set-Top Box and Video
    Recorder. It can work with signals received from satellites (DVB-S) as well
    as cable (DVB-C) and terrestrial (DVB-T) signals.</p>
<p>At least one DVB card is required to run <b>vdr</b>. With it you
    can watch live TV while recording one or more other broadcasts from the same
    transponder. It is also possible to start watching a recorded programme
    before the live broadcast has ended (<b>time shifting</b>). In order to
    record from different transponders simultaneously two or more DVB cards are
    necessary. By default <b>vdr</b> can support up to eight DVB cards. The
    primary DVB card (the one your TV set is connected to) can either be a
    &quot;full featured&quot; card, which means it contains an MPEG decoder and
    provides audio and video signal outputs, or you can use some third party
    plugin that implements software decoding of the MPEG data and displays it
    via the system's graphics adapter.</p>
<p><b>vdr</b> uses an On Screen Display (OSD) to display its menus.
    It can be controlled by the PC keyboard, the &quot;Linux Infrared Remote
    Control&quot; (LIRC), or any other means of remote control, implemented by a
    third party plugin.</p>
<p>Remote access is possible via the &quot;Simple Video Disk Recorder
    Protocol&quot; (SVDRP), which can be accessed on port 6419, for instance by
    <b>telnet</b>.</p>
</section>
<section>
<h1>OPTIONS</h1>
<dl>
  <dt><h3>-a&#x00A0;</b><i>cmd</i><b>,&#x00A0;--audio=</b><i>cmd</i></h3></dt>
  <dd>Send Dolby Digital audio to stdin of command <i>cmd</i>.</dd>
  <dt><h3>--cachedir=</b><i>dir</i></h3></dt>
  <dd>Save cache files in <i>dir</i> (default is to save them in the video
      directory).</dd>
  <dt><h3>--chartab=</b><i>character_table</i></h3></dt>
  <dd>Set the character table to use for strings in the DVB data stream that
      don't begin with a character table indicator, but don't use the standard
      default character table (for instance ISO-8859-9).</dd>
  <dt><h3>-c&#x00A0;</b><i>dir</i><b>,&#x00A0;--config=</b><i>dir</i></h3></dt>
  <dd>Read config files from directory <i>dir</i> (default is to read them from
      the video directory).</dd>
  <dt><h3>-d, --daemon</h3></dt>
  <dd>Run in daemon mode (implies --no-kbd).</dd>
  <dt><h3>-D&#x00A0;</b><i>num</i><b>,&#x00A0;--device=</b><i>num</i></h3></dt>
  <dd>Use only the given DVB device (<i>num</i> = 0, 1, 2...). There may be
      several <b>-D</b> options (by default all DVB devices will be used). If
      <b>-D-</b> is given, no DVB devices will be used at all, independent of
      any other -D options.</dd>
  <dt><h3>--dirnames=</b><i>path</i><b>[,</b><i>name</i><b>[,</b><i>enc</i><b>]]</h3></dt>
  <dd>Set the maximum directory path length to <i>path</i> (default is the
      maximum value allowed on the system). If <i>name</i> is also given, it
      defines the maximum directory name length (default is the maximum value
      allowed on the system). The optional <i>enc</i> can be 0 or 1, and
      controls whether special characters in directory names are encoded as hex
      values (default: 0). If <i>path</i> or <i>name</i> are left empty (as in
      &quot;,,1&quot; to only set <i>enc</i>), the defaults apply. The length of
      the video directory name and that of the actual recording directory is
      subtracted from <i>path</i>, to make sure the directory path will never
      become too long.</dd>
  <dt><h3>--edit=</b><i>rec</i></h3></dt>
  <dd>Edit the given recording. <i>rec</i> must be the full path name of an
      existing recording. The program will return immediately after editing the
      recording.</dd>
  <dt><h3>-E&#x00A0;</b><i>file</i><b>,&#x00A0;--epgfile=</b><i>file</i></h3></dt>
  <dd>Write the EPG data into the given <i>file</i> (default is <i>epg.data</i>
      in the cache directory). Use <b>-E-</b> to disable this. If <i>file</i> is
      a directory, the file <i>epg.data</i> will be created in that
    directory.</dd>
  <dt><h3>--filesize=</b><i>size</i></h3></dt>
  <dd>Limit video files to <i>size</i> bytes (default is 2000M). This option is
      only useful in conjunction with --edit, and must precede that option to
      have an effect. <i>size</i> is an integer number and may be followed by
      one of the letters K, M, G or T to abbreviate Kilo-, Mega-, Giga- or
      Terabyte, respectively. The given value is silently limited to the
      program's internal minimum and maximum values.</dd>
  <dt><h3>--genindex=</b><i>rec</i></h3></dt>
  <dd>Generate the index file for the given recording. <i>rec</i> must be the
      full path name of an existing recording. The recording must be in TS
      format. If the recording already has an index file, it will be deleted
      before creating the new one. The program will return immediately after
      generating the index. Note that using this option while another instance
      of VDR is currently replaying the given recording, or if the recording has
      not been finished yet, may lead to unexpected results.</dd>
  <dt><h3>-g,&#x00A0;--grab=</b><i>dir</i></h3></dt>
  <dd>Write images from the SVDRP command GRAB into the given directory
      <i>dir</i>. <i>dir</i> must be the full path name of an existing
      directory, without any &quot;..&quot;, double '/' or symlinks. By default,
      or if <b>-g-</b> is given, grabbing images to disk is disabled.</dd>
  <dt><h3>-h, --help</h3></dt>
  <dd>Print a help message and exit.</dd>
  <dt><h3>-i&#x00A0;</b><i>instance</i><b>,&#x00A0;--instance=</b><i>instance</i></h3></dt>
  <dd>Use <i>instance</i> as the id of this VDR instance (default is 0). In an
      environment where several instances of VDR use the same video directory,
      this parameter can be set to a positive integer value that's unique for
      each instance, so that they won't interfere with each other in case they
      record exactly the same broadcast. The number given here will be part of
      the directory name in which the recordings will be stored.</dd>
  <dt><h3>-l&#x00A0;</b><i>level</i><b>,&#x00A0;--log=</b><i>level</i></h3></dt>
  <dd>Set logging to <i>level</i>. <b>0</b>&#x00A0;=&#x00A0;no logging,
      <b>1</b>&#x00A0;=&#x00A0;errors only, <b>2</b>&#x00A0;=&#x00A0;errors and
      info, <b>3</b>&#x00A0;=&#x00A0;errors, info and debug. The default logging
      level is <b>3</b>. If logging should be done to LOG_LOCAL<i>n</i> instead
      of LOG_USER, add '.n' to LEVEL, as in 3.7 (n=0..7).</dd>
  <dt><h3>-L&#x00A0;</b><i>dir</i><b>,&#x00A0;--lib=</b><i>dir</i></h3></dt>
  <dd>Search for plugins in directory <i>dir</i> (default is ./PLUGINS/lib).
      There can be several <b>-L</b> options with different <i>dir</i> values.
      Each of them will apply to the <b>-P</b> options following it.</dd>
  <dt><h3>--lirc[=</b><i>path</i><b>]</h3></dt>
  <dd>Use a LIRC remote control device. If <i>path</i> is omitted, vdr uses
      <i>/var/run/lirc/lircd</i>.</dd>
  <dt><h3>--localedir=</b><i>dir</i></h3></dt>
  <dd>Search for locale files in <i>dir</i> (default is ./locale).</dd>
  <dt><h3>-m, --mute</h3></dt>
  <dd>Mute audio of the primary DVB device at startup.</dd>
  <dt><h3>--no-kbd</h3></dt>
  <dd>Don't use the keyboard as an input device.</dd>
  <dt><h3>-p&#x00A0;</b><i>port</i><b>,&#x00A0;--port=</b><i>port</i></h3></dt>
  <dd>Use <i>port</i> for SVDRP. A value of <b>0</b> turns off SVDRP. The
      default SVDRP port is <b>6419</b>. You need to edit the file
      <i>svdrphosts.conf</i> in order to enable access to the SVDRP port from
      hosts other than the localhosts. Note that this option only changes the
      TCP port used for SVDRP commands. The UDP port for discovering peer VDRs
      in the same network is always set to 6419 and can't be changed.</dd>
  <dt><h3>-P&#x00A0;</b><i>options</i><b>,&#x00A0;--plugin=</b><i>options</i></h3></dt>
  <dd>Load a plugin, defined by the given <i>options</i>. The first word in
      <i>options</i> must be the name of an existing <b>vdr</b> plugin,
      optionally followed by a blank separated list of command line options for
      that plugin. If <i>options</i> contains any blanks, you need to enclose it
      in quotes, like for example
    <p><b>vdr -P &quot;abc -a -b xyz&quot;</b></p>
    <p>which would load a plugin named <b>abc</b>, giving it the
        command line options <b>-a&#x00A0;-b&#x00A0;xyz</b>. If you want to load
        all available plugins (without any particular options) you can use</p>
    <p><b>vdr -P &quot;*&quot;</b></p>
    <p>(note the quotes around the asterisk to prevent wildcard
        expansion).</p>
  </dd>
  <dt><h3>-r&#x00A0;</b><i>cmd</i><b>,&#x00A0;--record=</b><i>cmd</i></h3></dt>
  <dd>Call <i>cmd</i> before and after a recording. See the file <i>INSTALL</i>
      for more information.</dd>
  <dt><h3>--resdir=</b><i>dir</i></h3></dt>
  <dd>Read resource files from <i>dir</i> (default is to read them from the
      config directory).</dd>
  <dt><h3>--showargs[=</b><i>dir</i><b>]</h3></dt>
  <dd>Read command line arguments from <i>dir</i> (default is
      <i>/etc/vdr/conf.d</i>), display them to the console and exit.</dd>
  <dt><h3>-s&#x00A0;</b><i>cmd</i><b>,&#x00A0;--shutdown=</b><i>cmd</i></h3></dt>
  <dd>Call <i>cmd</i> to shutdown the computer. See the file <i>INSTALL</i> for
      more information.</dd>
  <dt><h3>--split</h3></dt>
  <dd>Split edited files at the editing marks. This option is only useful in
      conjunction with --edit, and must precede that option to have an
    effect.</dd>
  <dt><h3>-t&#x00A0;</b><i>tty</i><b>,&#x00A0;--terminal=</b><i>tty</i></h3></dt>
  <dd>Set the controlling terminal.</dd>
  <dt><h3>-u&#x00A0;</b><i>user</i><b>,&#x00A0;--user=</b><i>user</i></h3></dt>
  <dd>Run as user <i>user</i> in case vdr was started as user 'root'. Starting
      vdr as 'root' is necessary if the system time shall be set from the
      transponder data, but for security reasons vdr can switch to a lesser
      privileged user id during normal operation. <i>user</i> can be a user name
      or a numerical id.</dd>
  <dt><h3>--updindex=</b><i>rec</i></h3></dt>
  <dd>Update the index file for the given recording. <i>rec</i> must be the full
      path name of an existing recording. The recording must be in TS format. If
      the recording already has an index file, it will be checked whether it is
      complete, and will be updated if it isn't. If there is no index file yet,
      a new one will be generated. The program will return immediately after
      updating the index. Note that using this option while another instance of
      VDR is currently replaying the given recording, or if the recording has
      not been finished yet, may lead to unexpected results.</dd>
  <dt><h3>--userdump</h3></dt>
  <dd>Allow coredumps if -u is given (only for debugging).</dd>
  <dt><h3>--vfat</h3></dt>
  <dd>For backwards compatibility (same as --dirnames= 250,40,1).</dd>
  <dt><h3>-v&#x00A0;</b><i>dir</i><b>,&#x00A0;--video=</b><i>dir</i></h3></dt>
  <dd>Use <i>dir</i> as video directory. The default is <i>/video</i>.</dd>
  <dt><h3>-V, --version</h3></dt>
  <dd>Print version information and exit.</dd>
  <dt><h3>-w&#x00A0;</b><i>sec</i><b>,&#x00A0;--watchdog=</b><i>sec</i></h3></dt>
  <dd>Activate the watchdog timer with a timeout of <i>sec</i> seconds. A value
      of <b>0</b> (default) disables the watchdog.</dd>
</dl>
<p>If started without any options, vdr tries to read command line
    options from files named '*.conf' in the directory /etc/vdr/conf.d. Files
    are read in alphabetical order. See <a href="VDR-file-formats-and-conventions">vdr(5)</a> for details.</p>
</section>
<section>
<h1>SIGNALS</h1>
<dl>
  <dt><h3><a class="permalink" href="#SIGINT,"><b>SIGINT,
    SIGTERM</b></a></h3></dt>
  <dd>Program exits with status 0.</dd>
  <dt><h3>SIGHUP</h3></dt>
  <dd>Program exits with status 1. This can be used to force a reload, for
      example if an update has been installed.</dd>
</dl>
</section>
<section>
<h1><a class="permalink" href="#EXIT_STATUS">EXIT
  STATUS</a></h1>
<dl>
  <dt><h3>0</h3></dt>
  <dd>Successful program execution.</dd>
  <dt><h3>1</h3></dt>
  <dd>An error has been detected which requires the DVB driver and <b>vdr</b> to
      be reloaded.</dd>
  <dt><h3>2</h3></dt>
  <dd>An non-recoverable error has been detected, <b>vdr</b> has given up.</dd>
</dl>
</section>
<section>
<h1>FILES</h1>
<dl>
  <dt><h3><i>channels.conf</i></h3></dt>
  <dd>Channel configuration.</dd>
  <dt><h3><i>timers.conf</i></h3></dt>
  <dd>Timer configuration.</dd>
  <dt><h3><i>setup.conf</i></h3></dt>
  <dd>User definable setup.</dd>
  <dt><h3><i>commands.conf</i></h3></dt>
  <dd>User definable commands (executed from the <b>Commands</b> menu).</dd>
  <dt><h3><i>svdrphosts.conf</i></h3></dt>
  <dd>SVDRP host configuration, defining which hosts or networks are given
      access to the SVDRP port.</dd>
  <dt><h3><i>marks</i></h3></dt>
  <dd>Contains the editing marks defined for a recording.</dd>
  <dt><h3><i>info</i></h3></dt>
  <dd>Contains a description of the recording.</dd>
  <dt><h3><i>resume</i></h3></dt>
  <dd>Contains the index into the recording where the last replay session left
      off.</dd>
  <dt><h3><i>index</i></h3></dt>
  <dd>Contains the file number, offset and type of each frame of the
    recording.</dd>
  <dt><h3><i>remote.conf</i></h3></dt>
  <dd>Contains the key assignments for the remote control.</dd>
  <dt><h3><i>keymacros.conf</i></h3></dt>
  <dd>Contains user defined remote control key macros.</dd>
  <dt><h3><i>00001.ts&#x00A0;</i>...&#x00A0;<i>65535.ts</i></h3></dt>
  <dd>The actual data files of a recording.</dd>
  <dt><h3><i>epg.data</i></h3></dt>
  <dd>Contains all current EPG data. Can be used for external processing and
      will also be read at program startup to have the full EPG data available
      immediately.</dd>
  <dt><h3><i>donerecs.data</i></h3></dt>
  <dd>Contains the names of recordings that have been done by pattern timers
      with '@' as the first character of the pattern. File names are appended to
      this file after a recording has finished, and the entire file is read upon
      startup of VDR.</dd>
  <dt><h3><i>.update</i></h3></dt>
  <dd>If this file is present in the video directory, its last modification time
      will be used to trigger an update of the list of recordings in the
      &quot;Recordings&quot; menu.</dd>
</dl>
</section>
<section>
<h1><a class="permalink" href="#SEE_ALSO">SEE
  ALSO</a></h1>
<p><a href="VDR-file-formats-and-conventions">vdr(5)</a>,<a href="svdrpsend-command-reference">svdrpsend(1)</a></p>
</section>
<section>
<h1>AUTHOR</h1>
<p>Written by Klaus Schmidinger, with contributions from many others.
    See the file <i>CONTRIBUTORS</i> in the <b>vdr</b> source distribution.</p>
</section>
<section>
<h1><a class="permalink" href="#REPORTING_BUGS">REPORTING
  BUGS</a></h1>
<p>Report bugs to &lt;vdr-bugs@tvdr.de&gt;.</p>
</section>
<section>
<h1>COPYRIGHT</h1>
<p>Copyright &#x00A9; 2021 Klaus Schmidinger.</p>
<p>This is free software; see the source for copying conditions.
    There is NO warranty; not even for MERCHANTABILITY or FITNESS FOR A
    PARTICULAR PURPOSE.</p>
</section>
</div>
<table>
  <tr>
    <td>27 Dec 2021</td>
    <td>2.6</td>
  </tr>
</table>

