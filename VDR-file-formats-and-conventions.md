
<header>
<h1>vdr</h1>
<p>27 Dec 2021</p>
</header>
<h1>NAME</h1>
<p>vdr_files - the Video Disk Recorder Files</p>
<h1>DESCRIPTION</h1>
<p>This page describes the formats of the various files <strong>vdr</strong> uses to store configuration data and recordings.</p>
<h1>SYNTAX</h1>
<h2>CHANNELS</h2>
<p>The file <em>channels.conf</em> contains the channel configuration. Each line defines either a <strong>group delimiter</strong> or a <strong>channel</strong>.</p>
<p>A <strong>group delimiter</strong> is a line starting with a ':' as the very first character, followed by arbitrary text. Example:</p>
<p><strong>:First group</strong></p>
<p>Group delimiters may also be used to specify the number of the next channel. To do this, the character '@' and a number must immediately follow the ':', as in</p>
<p><strong>:@201 First group</strong></p>
<p>The given number must be larger than the number of any previous channel (otherwise it is silently ignored).</p>
<p>A group delimiter can also be used to just set the next channel's number, without an explicit delimiter text, as in</p>
<p><strong>:@201</strong></p>
<p>Such a delimiter will not appear in the Channels menu.</p>
<p>A <strong>channel definition</strong> is a line with channel data, where the fields are separated by ':' characters. Example:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>RTL Television,RTL;RTL World:12187:hC34M2O0S0:S19.2E:27500:163=2:104=deu;106=deu:105:0:12003:1:1089:0</strong></td>
</tr>
</tbody>
</table>
<p>The line number of a channel definition (not counting group separators, and based on a possible previous '@...' parameter) defines the channel's number in OSD menus and the <em>timers.conf</em> file.</p>
<p>The fields in a channel definition have the following meaning (from left to right):</p>
<dl>
<dt><h3><strong>Name</strong></h3></dt>
<dd><p>The channel's name (if the name originally contains a ':' character it has to be replaced by '|'). Some TV stations provide a way of deriving a "short name" from the channel name, which can be used in situations where there is not much space for displaying a long name. If a short name is available for this channel, it follows the full name and is delimited by a comma, as in</p>
</dd>
</dl>
<p><strong>RTL Television,RTL:...</strong></p>
<p>If the short name itself would contain a comma, it is replaced with a '.'. Note that some long channel names may contain a comma, so the delimiting comma is always the rightmost one.</p>
<p>If present, the name of the service provider or "bouquet" is appended to the channel name, separated by a semicolon, as in</p>
<p><strong>RTL Television,RTL;RTL World:...</strong></p>
<dl>
<dt><h3><strong>Frequency</strong></h3></dt>
<dd><p>The transponder frequency (as an integer). For DVB-S this value is in MHz. For DVB-C and DVB-T it can be given either in MHz, kHz or Hz (the actual value given will be multiplied by 1000 until it is larger than 1000000).</p>
</dd>
<dt><h3><strong>Parameters</strong></h3></dt>
<dd><p>Various parameters, depending on whether this is a DVB-S, DVB-C or DVB-T channel. Each parameter consist of a key character, followed by an integer number that represents the actual setting of that parameter. The valid key characters, their meaning (and allowed values) are</p>
</dd>
</dl>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>B</strong></td>
<td style="text-align: left;">Bandwidth (1712, 5, 6, 7, 8, 10, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>C</strong></td>
<td style="text-align: left;">Code rate high priority (0, 12, 23, 34, 35, 45, 56, 67, 78, 89, 910, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>D</strong></td>
<td style="text-align: left;">coDe rate low priority (0, 12, 23, 34, 35, 45, 56, 67, 78, 89, 910, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>G</strong></td>
<td style="text-align: left;">Guard interval (4, 8, 16, 32, 128, 19128, 19256, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>H</strong></td>
<td style="text-align: left;">Horizontal polarization</td>
</tr>
<tr>
<td style="text-align: left;"><strong>I</strong></td>
<td style="text-align: left;">Inversion (0, 1, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>L</strong></td>
<td style="text-align: left;">Left circular polarization</td>
</tr>
<tr>
<td style="text-align: left;"><strong>M</strong></td>
<td style="text-align: left;">Modulation (2, 5, 6, 7, 10, 11, 12, 16, 32, 64, 128, 256, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>N</strong></td>
<td style="text-align: left;">pilot mode (0, 1, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>O</strong></td>
<td style="text-align: left;">rollOff (0, 20, 25, 35)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>P</strong></td>
<td style="text-align: left;">stream id (0-255)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>Q</strong></td>
<td style="text-align: left;">t2 system id (0-65535)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>R</strong></td>
<td style="text-align: left;">Right circular polarization</td>
</tr>
<tr>
<td style="text-align: left;"><strong>S</strong></td>
<td style="text-align: left;">delivery System (0, 1)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>T</strong></td>
<td style="text-align: left;">Transmission mode (1, 2, 4, 8, 16, 32, 999)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>V</strong></td>
<td style="text-align: left;">Vertical polarization</td>
</tr>
<tr>
<td style="text-align: left;"><strong>X</strong></td>
<td style="text-align: left;">siso/miso mode (0, 1)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>Y</strong></td>
<td style="text-align: left;">hierarchY (0, 1, 2, 4, 999)</td>
</tr>
</tbody>
</table>
<p><strong>Bandwidth:</strong> The bandwidth of the channel in MHz (1712 in kHz): (DVB-T/DVB-T2 only).</p>
<p><strong>Code rate high priority:</strong> Forward Error Correction (FEC) of the high priority stream (DVB-T/DVB-T2). For DVB-S/DVB-S2 this parameter specifies the inner FEC scheme. 12 = 1/2, 23 = 2/3, 34 = 3/4, ...</p>
<p><strong>Code rate low priority:</strong> Forward Error Correction (FEC) of the low priority stream (DVB-T/DVB-T2 only). If no hierarchy is used, set to 0.</p>
<p><strong>Guard interval:</strong> The guard interval value (DVB-T only): 4 = 1/4, 8 = 1/8, 16 = 1/16, 32 = 1/32, 128 = 1/128, 19128 = 19/128, 19256 = 19/256.</p>
<p><strong>Inversion:</strong> Specifies whether the DVB frontend needs spectral inversion (DVB-T and DVB-C only). This is frontend specific, if in doubt, omit.</p>
<p><strong>Modulation:</strong> Specifies the modulation/constellation of the channel as follows:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>2</strong></td>
<td style="text-align: left;">QPSK (DVB-S, DVB-S2, DVB-T, DVB-T2, ISDB-T)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>5</strong></td>
<td style="text-align: left;">8PSK (DVB-S, DVB-S2)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>6</strong></td>
<td style="text-align: left;">16APSK (DVB-S2)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>7</strong></td>
<td style="text-align: left;">32APSK (DVB-S2)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>10</strong></td>
<td style="text-align: left;">VSB8 (ATSC aerial)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>11</strong></td>
<td style="text-align: left;">VSB16 (ATSC aerial)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>12</strong></td>
<td style="text-align: left;">DQPSK (ISDB-T)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>16</strong></td>
<td style="text-align: left;">QAM16 (DVB-T, DVB-T2, ISDB-T)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>32</strong></td>
<td style="text-align: left;">QAM32</td>
</tr>
<tr>
<td style="text-align: left;"><strong>64</strong></td>
<td style="text-align: left;">QAM64 (DVB-C, DVB-T, DVB-T2, ISDB-T)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>128</strong></td>
<td style="text-align: left;">QAM128 (DVB-C)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>256</strong></td>
<td style="text-align: left;">QAM256 (DVB-C, DVB-T2)</td>
</tr>
</tbody>
</table>
<p><strong>Pilot mode:</strong> The pilot mode (0 = "off", 1 = "on", 999 = "auto") for DVB-S2 multiplex (DVB-S2 only).</p>
<p><strong>Rolloff:</strong> The Nyquist filter rolloff factor for DVB-S (<strong>35</strong>) and DVB-S2 (<strong>35</strong>, 25, 20), 35 = 0.35, 25 = 0.25, 20 = 0.20, DVB-S/DVB-S2 default value is 0.35</p>
<p><strong>Stream id:</strong> Input Stream Identifier (ISI) (<strong>0</strong>-255) for DVB-S2 multiplex or Physical Layer Pipe (PLP) id (<strong>0</strong>-255) for DVB-T2 multiplex (DVB-S2/DVB-T2 only, with devices that support "multi streaming").</p>
<p><strong>T2 System id:</strong> Unique identifier (<strong>0</strong>-65535) of T2 system within the DVB network (DVB-T2).</p>
<p><strong>Transmission mode:</strong> Number of DVB-T OFDM carriers, 32 = 32k, 16 = 16k, 8 = 8k, 4 = 4k, 2 = 2k, 1 = 1k. If in doubt, try 8k.</p>
<p><strong>SISO/MISO mode:</strong> Specifies the Single-Input/Multiple-Input Single-Output mode (<strong>0</strong> = SISO, 1 = MISO) (DVB-T2).</p>
<p><strong>Hierarchy:</strong> If set to 1, this transponder uses two streams, high priority and low priority. If in doubt, try 0 (off). (DVB-T/DVB-T2 only).</p>
<p><strong>Delivery System:</strong> The delivery system (0 = "first generation" (DVB-S/DVB-T), 1 = "second generation" (DVB-S2/DVB-T2).</p>
<p><strong>Polarization:</strong> Satellite antenna polarization. H = horizontal, V = vertical, R = circular right, L = circular left.</p>
<p>The polarization parameters have no integer numbers following them. This is for compatibility with files from older versions and also to keep the DVB-S entries as simple as possible.</p>
<p>The special value <strong>999</strong> is used for "automatic", which means the driver will automatically determine the proper value (if possible).</p>
<p>An example of a parameter field for a DVB-T channel might look like this: <strong>B8C23D12G8M16T8Y0S0</strong></p>
<p>An example of a parameter field for a DVB-T2 channel might look like this: <strong>B8C23D12G8M16T8Y0P0S1</strong></p>
<p>An example of a parameter field for a DVB-C channel might look like this: <strong>C0M64</strong></p>
<p>An example of a parameter field for a DVB-S channel might look like this: <strong>HC56M2O35S0</strong></p>
<p>An example of a parameter field for a DVB-S2 channel might look like this: <strong>HC910M2O35S1</strong></p>
<p>Plugins that implement devices that need their own set of parameters may store those in the parameters string in arbitrary format (not necessarily the "character/number" format listed above). The only condition is that the string may not contain colons (':') or newline characters.</p>
<dl>
<dt><h3><strong>Source</strong></h3></dt>
<dd><p>The signal source of this channel, as defined in the file <em>sources.conf</em>.</p>
</dd>
<dt><h3><strong>Srate</strong></h3></dt>
<dd><p>The symbol rate of this channel (DVB-S and DVB-C only).</p>
</dd>
<dt><h3><strong>VPID</strong></h3></dt>
<dd><p>The video PID (set to '0' for radio channels). If this channel uses a separate PCR PID, it follows the VPID, separated by a plus sign, as in</p>
</dd>
</dl>
<p><strong>...:164+17:...</strong></p>
<p>If this channel has a video mode other than 0, the mode follows the pids, separated by an '=' sign, as in</p>
<p><strong>...:164+17=27:...</strong></p>
<dl>
<dt><h3><strong>APID</strong></h3></dt>
<dd><p>The audio PID (either one number, or several, separated by commas). If this channel also carries Dolby Digital sound, the Dolby PIDs follow the audio PIDs, separated by a semicolon, as in</p>
</dd>
</dl>
<p><strong>...:101,102;103,104:...</strong></p>
<p>If certain audio PIDs broadcast in specific languages, the language codes for these can be appended to the individual audio or Dolby PID, separated by an '=' sign, as in</p>
<p><strong>...:101=deu,102=eng;103=deu,104=eng:...</strong></p>
<p>Some channels broadcast two different languages in the two stereo channels, which can be indicated by adding a second language code, delimited by a '+' sign, as in</p>
<p><strong>...:101=deu,102=eng+spa;103=deu,104=eng:...</strong></p>
<p>The audio type is appended with a separating '@' character, as in</p>
<p><strong>...:101=deu@4,102=eng+spa@4,105=@4:...</strong></p>
<p>Note that if there is no language code, there still is the separating '=' if there is an audio type.</p>
<dl>
<dt><h3><strong>TPID</strong></h3></dt>
<dd><p>The teletext PID. If this channel also carries DVB subtitles, the DVB subtitling PIDs follow the teletext PID, separated by a semicolon, as in</p>
</dd>
</dl>
<p><strong>...:201;2001,2002:...</strong></p>
<p>If certain subtitling PIDs broadcast in specific languages, the language codes for these can be appended to the individual subtitling PID, separated by an '=' sign, as in</p>
<p><strong>...:201;2001=deu,2002=eng:...</strong></p>
<dl>
<dt><h3><strong>Conditional access</strong></h3></dt>
<dd><p>A hexadecimal integer defining how this channel can be accessed:</p>
</dd>
</dl>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>0000</strong></td>
<td style="text-align: left;">Free To Air</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0001...000F</strong></td>
<td style="text-align: left;">explicitly requires the device with the given number</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0010...00FF</strong></td>
<td style="text-align: left;">reserved for user defined assignments</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0100...FFFF</strong></td>
<td style="text-align: left;">specific decryption methods as broadcast in the data stream</td>
</tr>
</tbody>
</table>
<p>Values in the range 0001...00FF will not be overwritten, all other values will be automatically replaced by the actual CA system identifiers received from the data stream. If there is more than one CA system id broadcast, they will be separated by commas, as in</p>
<p><strong>...:1702,1722,1801:...</strong></p>
<p>The values are in hex because that's the way they are defined in the "ETR 162" document. Leading zeros may be omitted.</p>
<dl>
<dt><h3><strong>SID</strong></h3></dt>
<dd><p>The Service ID of this channel.</p>
</dd>
<dt><h3><strong>NID</strong></h3></dt>
<dd><p>The Network ID of this channel.</p>
</dd>
<dt><h3><strong>TID</strong></h3></dt>
<dd><p>The Transport stream ID of this channel.</p>
</dd>
<dt><h3><strong>RID</strong></h3></dt>
<dd><p>The Radio ID of this channel (typically 0, may be used to distinguish channels where NID, TID and SID are all equal).</p>
</dd>
</dl>
<p>A particular channel can be uniquely identified by its <strong>channel ID</strong>, which is a string that looks like this:</p>
<p><strong>S19.2E-1-1089-12003-0</strong></p>
<p>The components of this string are the <strong>Source</strong> (S19.2E), <strong>NID</strong> (1), <strong>TID</strong> (1089), <strong>SID</strong> (12003) and <strong>RID</strong> (0) as defined above. The last part can be omitted if it is <strong>0</strong>, so the above example could also be written as S19.2E-1-1089-12003).<br />
The <strong>channel ID</strong> is used in the <em>timers.conf</em> and <em>epg.data</em> files to properly identify the channels.</p>
<p>If a channel has both <strong>NID</strong> and <strong>TID</strong> set to 0, the <strong>channel ID</strong> will use the <strong>Frequency</strong> instead of the <strong>TID</strong>. For satellite channels an additional offset of 100000, 200000, 300000 or 400000 is added to that number, depending on the <strong>Polarization</strong> (<strong>H</strong>, <strong>V</strong>, <strong>L</strong> or <strong>R</strong>, respectively). This is necessary because on some satellites the same frequency is used for two different transponders, with opposite polarization.</p>
<h2>TIMERS</h2>
<p>The file <em>timers.conf</em> contains the timer setup. Each line contains one timer definition, with individual fields separated by ':' characters. Example:</p>
<p><strong>1:10:-T-----:2058:2150:50:5:Quarks &amp; Co:</strong></p>
<p>The fields in a timer definition have the following meaning (from left to right):</p>
<dl>
<dt><h3><strong>Flags</strong></h3></dt>
<dd><p>The individual bits in this field have the following meaning:</p>
</dd>
</dl>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>0x0001</strong></td>
<td style="text-align: left;">the timer is active (and will record if it hits)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0x0002</strong></td>
<td style="text-align: left;">this is an instant recording timer</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0x0004</strong></td>
<td style="text-align: left;">this timer uses VPS</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0x0008</strong></td>
<td style="text-align: left;">this timer is currently recording (may only be up-to-date with SVDRP)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0x0010</strong></td>
<td style="text-align: left;">this timer was spawned from a pattern timer</td>
</tr>
<tr>
<td style="text-align: left;"><strong>0x0020</strong></td>
<td style="text-align: left;">this timer will store the recording's name in donerecs.data</td>
</tr>
</tbody>
</table>
<p>All other bits are reserved for future use.</p>
<dl>
<dt><h3><strong>Channel</strong></h3></dt>
<dd><p>The channel to record from. This is either the channel number as shown in the on-screen menus, or a complete channel ID. When reading <em>timers.conf</em> any channel numbers will be mapped to the respective channel ids and when the file is written again, there will only be channel ids. Channel numbers are accepted as input in order to allow easier creation of timers when manually editing <em>timers.conf</em>. Also, when timers are listed via SVDRP commands, the channels are given as numbers.</p>
</dd>
<dt><h3><strong>Day</strong></h3></dt>
<dd><p>The day when this timer shall record.</p>
</dd>
</dl>
<p>If this is a `single-shot' timer, this is the date on which this timer shall record, given in ISO notation (<strong>YYYY-MM-DD</strong>), as in:</p>
<p><strong>2005-03-19</strong></p>
<p>For compatibility with earlier versions of VDR this may also be just the day of month on which this timer shall record (must be in the range <strong>1...31</strong>).</p>
<p>In case of a `repeating' timer this is a string consisting of exactly seven characters, where each character position corresponds to one day of the week (with Monday being the first day). The character '-' at a certain position means that the timer shall not record on that day. Any other character will cause the timer to record on that day. Example:</p>
<p><strong>MTWTF--</strong></p>
<p>will define a timer that records on Monday through Friday and does not record on weekends. Note that only letters may be used here, no digits. For compatibility with timers created with earlier versions of VDR, the same result could be achieved with <strong>ABCDE--</strong> (which was used to allow setting the days with language specific characters). Since version 1.5.3 VDR can use UTF-8 characters to present data to the user, but the weekday encoding in the <em>timers.conf</em> file always uses single byte characters.</p>
<p>The day definition of a `repeating' timer may be followed by the date when that timer shall hit for the first time. The format for this is <strong>@YYYY-MM-DD</strong>, so a complete definition could look like this:</p>
<p><strong>MTWTF--@2002-02-18</strong></p>
<p>which would implement a timer that records Monday through Friday, and will hit for the first time on or after February 18, 2002. This <strong>first day</strong> feature can be used to disable a repeating timer for a couple of days, or for instance to define a new Mon...Fri timer on Wednesday, which actually starts "Monday next week". The <strong>first day</strong> date given need not be that of a day when the timer would actually hit.</p>
<dl>
<dt><h3><strong>Start</strong></h3></dt>
<dd><p>A four digit integer defining when this timer shall <strong>start</strong> recording. The format is <strong>hhmm</strong>, so <strong>1430</strong> would mean "half past two" in the afternoon.</p>
</dd>
<dt><h3><strong>Stop</strong></h3></dt>
<dd><p>A four digit integer defining when this timer shall <strong>stop</strong> recording. The format is the same as for the <strong>start</strong> time.</p>
</dd>
<dt><h3><strong>Priority</strong></h3></dt>
<dd><p>An integer in the range <strong>0...99</strong>, defining the <strong>priority</strong> of this timer and of recordings created by this timer. <strong>0</strong> represents the lowest value, <strong>99</strong> the highest. The priority is used to decide which timer shall be started in case there are two or more timers with the exact same <strong>start</strong> time. The first timer in the list with the highest priority will be used.</p>
</dd>
</dl>
<p>This value is also stored with the recording and is later used to decide which recording to remove from disk in order to free space for a new recording. If the disk runs full and a new recording needs more space, an existing recording with the lowest priority (and which has exceeded its guaranteed <strong>lifetime</strong>) will be removed.</p>
<p>If all available DVB cards are currently occupied, a timer with a higher priority will interrupt the timer with the lowest priority in order to start recording.</p>
<dl>
<dt><h3><strong>Lifetime</strong></h3></dt>
<dd><p>The <strong>guaranteed lifetime</strong> (in days) of a recording created by this timer. <strong>0</strong> means that this recording may be automatically deleted at any time by a new recording with higher priority. <strong>99</strong> means that this recording will never be automatically deleted. Any number in the range <strong>1...98</strong> means that this recording may not be automatically deleted in favour of a new recording, until the given number of days since the <strong>start</strong> time of the recording has passed by.</p>
</dd>
<dt><h3><strong>File</strong></h3></dt>
<dd><p>The <strong>file name</strong> this timer will give to a recording. If the name contains any ':' characters, these have to be replaced by '|'. If the name shall contain subdirectories, these have to be delimited by '~' (since the '/' character may be part of a regular programme name).</p>
</dd>
</dl>
<p>The special keywords <strong>TITLE</strong> and <strong>EPISODE</strong>, if present, will be replaced by the title and episode information from the EPG data at the time of recording (if that data is available). If at the time of recording either of these cannot be determined, <strong>TITLE</strong> will default to the channel name, and <strong>EPISODE</strong> will default to a blank.</p>
<p>The file name can be prepended with a pattern, enclosed in curly braces, as in</p>
<p>{Columbo}Movies~TITLE</p>
<p>which makes this a "pattern timer". A pattern timer records every event on the given channel where the title contains the pattern (case sensitive). The following special characters can be used in a pattern:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>^</strong></td>
<td style="text-align: left;">anchor to the beginning of the event's title</td>
</tr>
<tr>
<td style="text-align: left;"><strong>$</strong></td>
<td style="text-align: left;">anchor to the end of the event's title</td>
</tr>
<tr>
<td style="text-align: left;"><strong>*</strong></td>
<td style="text-align: left;">match every event</td>
</tr>
<tr>
<td style="text-align: left;"><strong>@</strong></td>
<td style="text-align: left;">avoid duplicate recordings</td>
</tr>
</tbody>
</table>
<p>If <strong>@</strong> is used, it must be the very first character of the pattern. If both <strong>@</strong> and <strong>^</strong> are used, <strong>@</strong> must come first. If <strong>*</strong> is used, it must be the only character in the pattern and may only be prepended with <strong>@</strong>.</p>
<p>In addition to TITLE and EPISODE you can use the following macros to compose the file name (the curly braces are part of the macros):</p>
<table>
<tbody>
<tr>
<td style="text-align: left;">{&lt;}</td>
<td style="text-align: left;">everything before the matching pattern</td>
</tr>
<tr>
<td style="text-align: left;">{&gt;}</td>
<td style="text-align: left;">everything after the matching pattern</td>
</tr>
<tr>
<td style="text-align: left;">{=}</td>
<td style="text-align: left;">the matching pattern itself (just for completeness)</td>
</tr>
</tbody>
</table>
<dl>
<dt><h3><strong>Auxiliary data</strong></h3></dt>
<dd><p>An arbitrary string that can be used by external applications to store any kind of data related to this timer. The string must not contain any newline characters. If this field is not empty, its contents will be written into the <em>info</em> file of the recording with the '@' tag.</p>
</dd>
</dl>
<h2>SOURCES</h2>
<p>The file <em>sources.conf</em> defines the codes to be used in the <strong>Source</strong> field of channels in <em>channels.conf</em> and assigns descriptive texts to them. Example:</p>
<p><strong>S19.2E Astra 1</strong></p>
<p>Anything after (and including) a '#' character is comment.</p>
<p>The first character of the <strong>code</strong> must be one of</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>A</strong></td>
<td style="text-align: left;">ATSC</td>
</tr>
<tr>
<td style="text-align: left;"><strong>C</strong></td>
<td style="text-align: left;">Cable</td>
</tr>
<tr>
<td style="text-align: left;"><strong>S</strong></td>
<td style="text-align: left;">Satellite</td>
</tr>
<tr>
<td style="text-align: left;"><strong>T</strong></td>
<td style="text-align: left;">Terrestrial</td>
</tr>
</tbody>
</table>
<p>and is followed by further data pertaining to that particular source. In case of <strong>S</strong>atellite this is the orbital position in degrees, followed by <strong>E</strong> for east or <strong>W</strong> for west. Plugins may define additional sources, using other characters in the range 'A'...'Z'.</p>
<h2>DISEQC</h2>
<p>The file <em>diseqc.conf</em> defines the <strong>DiSEqC</strong> control sequences to be sent to the DVB-S card in order to access a given satellite position and/or band. Example:</p>
<p><strong>S19.2E 11700 V 9750 t v W15 [E0 10 38 F0] W15 A W15 t</strong></p>
<p>Anything after (and including) a '#' character is comment.</p>
<p>The first word in a parameter line must be one of the codes defined in the file <em>sources.conf</em> and tells which satellite this line applies to.</p>
<p>Following is the "switch frequency" of the LNB (slof), which is the transponder frequency up to which this entry shall be used; the first entry with an slof greater than the actual transponder frequency will be used. Typically there is only one slof per LNB, but the syntax allows any number of frequency ranges to be defined. Note that there should be a last entry with the value <strong>99999</strong> for each satellite, which covers the upper frequency range.</p>
<p>The third parameter defines the polarization to which this entry applies. It can be either <strong>H</strong> for horizontal, <strong>V</strong> for vertical, <strong>L</strong> for circular left or <strong>R</strong> for circular right.</p>
<p>The fourth parameter specifies the "local oscillator frequency" (lof) of the LNB to use for the given frequency range. This number will be subtracted from the actual transponder frequency when tuning to the channel.</p>
<p>The rest of the line holds the actual sequence of DiSEqC actions to be taken. The code letters used here are</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>t</strong></td>
<td style="text-align: left;">22kHz tone off</td>
</tr>
<tr>
<td style="text-align: left;"><strong>T</strong></td>
<td style="text-align: left;">22kHz tone on</td>
</tr>
<tr>
<td style="text-align: left;"><strong>v</strong></td>
<td style="text-align: left;">voltage low (13V)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>V</strong></td>
<td style="text-align: left;">voltage high (18V)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>A</strong></td>
<td style="text-align: left;">mini A</td>
</tr>
<tr>
<td style="text-align: left;"><strong>B</strong></td>
<td style="text-align: left;">mini B</td>
</tr>
<tr>
<td style="text-align: left;"><strong>Pn</strong></td>
<td style="text-align: left;">use positioner to move dish to satellite position n (or to the satellite's orbital position, if no position number is given)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>Sn</strong></td>
<td style="text-align: left;">Satellite channel routing code sequence for bank n follows</td>
</tr>
<tr>
<td style="text-align: left;"><strong>Wnn</strong></td>
<td style="text-align: left;">wait nn milliseconds (nn may be any positive integer number)</td>
</tr>
<tr>
<td style="text-align: left;"><strong>[xx ...]</strong></td>
<td style="text-align: left;">hex code sequence (max. 6)</td>
</tr>
</tbody>
</table>
<p>There can be any number of actions in a line, including none at all - in which case the entry would be used only to set the LOF to use for the given frequency range and polarization.</p>
<p>By default it is assumed that every DVB-S device can receive every satellite. If this is not the case in a particular setup, lines of the form</p>
<p><strong>1 2 4:</strong></p>
<p>may be inserted in the <em>diseqc.conf</em> file, defining the devices that are able to receive the satellites following thereafter. In this case, only the devices 1, 2 and 4 would be able to receive any satellites following this line and up to the next such line, or the end of the file. Devices may be listed more than once.</p>
<h2>SATELLITE CHANNEL ROUTING (SCR)</h2>
<p>The file <em>scr.conf</em> contains the channel definitions of the SCR device in use. The format is</p>
<p>channel frequency [pin]</p>
<p>where channel is the SCR device's channel index (0-7), frequency is the user band frequency of the given channel, and pin is an optional pin number (0-255). The actual values are device specific and can be found in the SCR device's manual.</p>
<p>Examples:</p>
<pre><code>0 1284
1 1400
2 1516
3 1632
4 1748
5 1864
6 1980
7 2096</code></pre>
<p>By default it is assumed that the SCR configurations apply to all devices, and each device will pick one. If you have several SCR sat cables connected to one VDR machine, or if you want to explicitly assign the SCR channels to your devices, lines of the form</p>
<p><strong>1 2 4:</strong></p>
<p>may be inserted in the <em>scr.conf</em> file, defining the devices that are allowed to use the SCR channels thereafter. In this case, only the devices 1, 2 and 4 would be allowed to use the SCR channels following this line and up to the next such line, or the end of the file. If a device is listed more than once, only its first appearance counts.</p>
<h2>REMOTE CONTROL KEYS</h2>
<p>The file <em>remote.conf</em> contains the key assignments for all remote control units. Each line consists of one key assignment in the following format:</p>
<p><strong>name.key code</strong></p>
<p>where <strong>name</strong> is the name of the remote control (for instance KBD for the PC keyboard, or LIRC for the "Linux Infrared Remote Control"), <strong>key</strong> is the name of the key that is defined (like Up, Down, Menu etc.), and <strong>code</strong> is a character string that this remote control delivers when the given key is pressed.</p>
<h2>KEY MACROS</h2>
<p>The file <em>keymacros.conf</em> contains user defined macros that will be executed whenever the given key is pressed. The format is</p>
<p><strong>macrokey [@plugin] key1 key2 key3...</strong></p>
<p>where <strong>macrokey</strong> is the key that shall initiate execution of this macro and can be one of <em>Up</em>, <em>Down</em>, <em>Ok</em>, <em>Back</em>, <em>Left</em>, <em>Right</em>, <em>Red</em>, <em>Green</em>, <em>Yellow</em>, <em>Blue</em>, <em>0</em>...<em>9</em> or <em>User1</em>...<em>User9</em>. The rest of the line consists of a set of keys, which will be executed just as if they had been pressed in the given sequence. The optional <strong>@plugin</strong> can be used to automatically select the given plugin. <strong>plugin</strong> is the name of the plugin, exactly as given in the -P option when starting VDR. There can be only one <strong>@plugin</strong> per key macro. For instance</p>
<p><strong>User1 @abc Down Down Ok</strong></p>
<p>would call the main menu function of the "abc" plugin and execute two "Down" key presses, followed by "Ok".<br />
Note that the color keys will only execute their macro function in "normal viewing" mode (i.e. when no other menu or player is active). The <em>User1</em>...<em>User9</em> keys will always execute their macro function. There may be up to 15 keys in such a key sequence.</p>
<h2>FOLDERS</h2>
<p>The file <em>folders.conf</em> contains the definitions of folders that can be used in the "Edit timer" menu. Each line contains one folder definition. Leading whitespace and everything after and including a '#' is ignored. A line ending with '{' defines a sub folder (i.e. a folder that contains other folders), and a line consisting of only '}' ends the definition of a sub folder.</p>
<p>Example:</p>
<pre><code>Daily {
  News
  Soaps
  }
Archive {
  Movies
  Sports
  Sci-Fi {
    Star Trek
    U.F.O.
    }
  }
Comedy
Science</code></pre>
<p>Note that these folder definitions are only used to set the file name under which a timer will store its recording. Changing these definitions in any way has no effect on existing timers or recordings.</p>
<h2>COMMANDS</h2>
<p>The file <em>commands.conf</em> contains the definitions of commands that can be executed from the <strong>vdr</strong> main menu's "Commands" option. Each line contains one command definition in the following format:</p>
<p><strong>title : command</strong></p>
<p>where <strong>title</strong> is the string that will be displayed in the "Commands" menu, and <strong>command</strong> is the actual command string that will be executed when this option is selected. The delimiting ':' may be surrounded by any number of white space characters. If <strong>title</strong> ends with the character '?', there will be a confirmation prompt before actually executing the command. This can be used for commands that might have serious results (like deleting files etc) to make sure they are not executed inadvertently.</p>
<p>Everything following (and including) a '#' character is considered to be comment.</p>
<p>You can have nested layers of command menus by surrounding a sequence of commands with '{'...'}' and giving it a title, as in</p>
<pre><code>My Commands {
  First list {
    Do something: some command
    Do something else: another command
    }
  Second list {
    Even more: yet another command
    So much more: and yet another one
    }
  }</code></pre>
<p>Command lists can be nested to any depth.</p>
<p>By default the menu entries in the "Commands" menu will be numbered '1'...'9' to make them selectable by pressing the corresponding number key. If you want to use your own numbering scheme (maybe to skip certain numbers), just precede the <strong>title</strong>s with the numbers of your choice. <strong>vdr</strong> will suppress its automatic numbering if the first entry in <em>commands.conf</em> starts with a digit in the range '1'...'9', followed by a blank.</p>
<p>In order to avoid error messages to the console, every command should have <em>stderr</em> redirected to <em>stdout</em>. Everything the command prints to <em>stdout</em> will be displayed in a result window, with <strong>title</strong> as its title.</p>
<p>Examples:</p>
<pre><code>Check for new mail?: /usr/local/bin/checkmail 2&gt;&amp;1
CPU status: /usr/local/bin/cpustatus 2&gt;&amp;1
Disk space: df -h | grep &#39;/video&#39; | awk &#39;{ print 100 - $5 &quot;% free&quot;; }&#39;
Calendar: date;echo;cal</code></pre>
<p>Note that the commands 'checkmail' and 'cpustatus' are only <strong>examples</strong>! Don't send emails to the author asking where to find these ;-)<br />
The '?' at the end of the "Check for new mail?" entry will prompt the user whether this command shall really be executed.</p>
<h2>RECORDING COMMANDS</h2>
<p>The file <em>reccmds.conf</em> can be used to define commands that can be applied to the currently highlighted recording in the "Recordings" menu. The syntax is exactly the same as described for the file <em>commands.conf</em>. When executing a command, the directory name of the recording will be appended to the command string, separated by a blank and enclosed in single quotes.</p>
<h2>SVDRP HOSTS</h2>
<p>The file <em>svdrphosts.conf</em> contains the IP numbers of all hosts that are allowed to access the SVDRP port. Each line contains one IP number in the format</p>
<p><strong>IP-Address[/Netmask]</strong></p>
<p>where <strong>IP-Address</strong> is the address of a host or a network in the usual dot separated notation (as in 192.168.100.1). If the optional <strong>Netmask</strong> is given only the given number of bits of <strong>IP-Address</strong> are taken into account. This allows you to grant SVDRP access to all hosts of an entire network. <strong>Netmask</strong> can be any integer from 1 to 32. The special value of 0 is only accepted if the <strong>IP-Address</strong> is 0.0.0.0, because this will give access to any host (<strong>USE THIS WITH CARE!</strong>).</p>
<p>Everything following (and including) a '#' character is considered to be comment.</p>
<p>Examples:</p>
<pre><code>127.0.0.1        # always accept localhost
192.168.100.0/24 # any host on the local net
204.152.189.113  # a specific host
0.0.0.0/0        # any host on any net (USE WITH CARE!)</code></pre>
<h2>SETUP</h2>
<p>The file <em>setup.conf</em> contains the basic configuration options for <strong>vdr</strong>. Each line contains one option in the format "Name = Value". See the MANUAL file for a description of the available options.</p>
<h2>THEMES</h2>
<p>The files <em>themes/&lt;skin&gt;-&lt;theme&gt;.theme</em> in the config directory contain the color theme definitions for the various skins. In the actual file names <em>&lt;skin&gt;</em> will be replaced by the name if the skin this theme belongs to, and <em>&lt;theme&gt;</em> will be the name of this theme. Each line in a theme file contains one option in the format "Name = Value". Anything after (and including) a '#' character is comment.</p>
<p>The definitions in a theme file are either <strong>colors</strong> or a <strong>description</strong>.<br />
<strong>Colors</strong> are in the form</p>
<p><strong>clrTitle = FF123456</strong></p>
<p>where the name (clrTitle) is one of the names defined in the source code of the <strong>skin</strong> that uses this theme, through the <strong>THEME_CLR()</strong> macro. The value (FF123456) is an eight digit hex number that consist of four bytes, representing alpha (transparency), red, green and blue component of the color. An alpha value of 00 means the color will be completely transparent, while FF means it will be opaque. An RGB value of 000000 results in black, while FFFFFF is white.</p>
<p>A <strong>description</strong> can be given as</p>
<p><strong>Description = Shades of blue</strong></p>
<p>and will be used in the Setup/OSD menu to select a theme for a given skin. The description should give the user an idea what this theme will be like (for instance, in the given example it would use various shades of blue), and shouldn't be too long to make sure it fits on the Setup screen. The default description always should be given in English. If you want, you can provide language specific descriptions as</p>
<p><strong>Description.eng = Shades of blue</strong><br />
<strong>Description.ger = Blautöne</strong></p>
<p>where the language code is added to the keyword "Description", separated by a dot. You can enter as many language specific descriptions as you like, but only those that have a corresponding locale messages file will be actually used. If a theme file doesn't contain a Description, the name of the theme (as given in the theme's file name) will be used.</p>
<h2>AUDIO/VIDEO DATA</h2>
<p>The files <em>00001.ts</em>...<em>65535.ts</em> are the actual recorded data files. In order to keep the size of an individual file below a given limit, a recording may be split into several files. The contents of these files is <strong>Transport Stream</strong> (TS) and contains data packets that are each 188 byte long and start with 0x47. Data is stored exactly as it is broadcast, with a generated PAT/PMT inserted right before every independent frame.</p>
<h2>INDEX</h2>
<p>The file <em>index</em> (if present in a recording directory) contains the (binary) index data into each of the the recording files <em>00001.ts</em>...<em>65535.ts</em>. It is used during replay to determine the current position within the recording, and to implement skipping and fast forward/back functions. See the definition of the <strong>cIndexFile</strong> class for details about the actual contents of this file.</p>
<h2>INFO</h2>
<p>The file <em>info</em> (if present in a recording directory) contains a description of the recording, derived from the EPG data at recording time (if such data was available). The <strong>Aux</strong> field of the corresponding timer (if given) is copied into this file, using the '@' tag. This is a plain ASCII file and contains tagged lines like the <strong>EPG DATA</strong> file (see the description of the <em>epg.data</em> file). Note that the lowercase tags ('c' and 'e') will not appear in an <em>info</em> file. Lines tagged with '#' are ignored and can be used by external tools to store arbitrary information.</p>
<p>In addition to the tags used in the <em>epg.data</em> file, the following tag characters are defined:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>F</strong></td>
<td style="text-align: left;">&lt;frame rate&gt; &lt;frame width&gt; &lt;frame height&gt; &lt;scan type&gt; &lt;aspect ratio&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>L</strong></td>
<td style="text-align: left;">&lt;lifetime&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>P</strong></td>
<td style="text-align: left;">&lt;priority&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>O</strong></td>
<td style="text-align: left;">&lt;errors&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>@</strong></td>
<td style="text-align: left;">&lt;auxiliary data&gt;</td>
</tr>
</tbody>
</table>
<p>The 'O' tag contains the number of errors that occurred during recording. If it is zero, the recording can be safely considered error free. The higher the value, the more damaged the recording is. If this is an edited recording, the number of errors is that of the original recording.</p>
<h2>RESUME</h2>
<p>The file <em>resume</em> (if present in a recording directory) contains the position within the recording where the last replay session left off. The file consists of tagged lines that describe the various parameters necessary to pick up replay where it left off.</p>
<p>The following tag characters are defined:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>I</strong></td>
<td style="text-align: left;">&lt;offset into the file <em>index</em>&gt;</td>
</tr>
</tbody>
</table>
<h2>MARKS</h2>
<p>The file <em>marks</em> (if present in a recording directory) contains the editing marks defined for this recording. Each line contains the definition of one mark in the following format:</p>
<p><strong>hh:mm:ss.ff comment</strong></p>
<p>where <strong>hh:mm:ss.ff</strong> is a frame position within the recording, given as "hours, minutes, seconds and (optional) frame number". <strong>comment</strong> can be any string and may be used to describe this mark. If present, <strong>comment</strong> must be separated from the frame position by at least one blank.</p>
<p>The lines in this file need not necessarily appear in the correct temporal sequence, they will be automatically sorted by time index.</p>
<p>If a frame position doesn't point to an I-frame of the corresponding recording, it will be shifted towards the next I-frame (either up or down, whichever is closer).</p>
<p><strong>CURRENT RESTRICTIONS:</strong></p>
<p>- the comment is currently not used by VDR</p>
<h2>SORT MODE</h2>
<p>The file <em>.sort</em> (if present in a directory) contains an integer number defining the mode by which this directory shall be sorted when presented in a menu.</p>
<p>The following values are defined:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>0</strong></td>
<td style="text-align: left;">sort by name</td>
</tr>
<tr>
<td style="text-align: left;"><strong>1</strong></td>
<td style="text-align: left;">sort by time</td>
</tr>
</tbody>
</table>
<h2>RECORDING TIMER</h2>
<p>The file <em>.timer</em> (if present in a recording directory) contains the full id of the timer that is currently recording into this directory. Timer ids are of the form</p>
<p><strong>id@hostname</strong></p>
<p>where <strong>id</strong> is the timer's numerical id on the VDR with the name <strong>hostname</strong>. This file is created when the timer starts recording, and is deleted when it ends.</p>
<h2>EPG DATA</h2>
<p>The file <em>epg.data</em> contains the EPG data in an easily parsable format. The first character of each line defines what kind of data this line contains.</p>
<p>The following tag characters are defined:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;"><strong>C</strong></td>
<td style="text-align: left;">&lt;channel id&gt; &lt;channel name&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>E</strong></td>
<td style="text-align: left;">&lt;event id&gt; &lt;start time&gt; &lt;duration&gt; &lt;table id&gt; &lt;version&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>T</strong></td>
<td style="text-align: left;">&lt;title&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>S</strong></td>
<td style="text-align: left;">&lt;short text&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>D</strong></td>
<td style="text-align: left;">&lt;description&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>G</strong></td>
<td style="text-align: left;">&lt;genre&gt; &lt;genre&gt;...</td>
</tr>
<tr>
<td style="text-align: left;"><strong>R</strong></td>
<td style="text-align: left;">&lt;parental rating&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>X</strong></td>
<td style="text-align: left;">&lt;stream&gt; &lt;type&gt; &lt;language&gt; &lt;descr&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>V</strong></td>
<td style="text-align: left;">&lt;vps time&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>@</strong></td>
<td style="text-align: left;">&lt;auxiliary data&gt;</td>
</tr>
<tr>
<td style="text-align: left;"><strong>e</strong></td>
<td style="text-align: left;"></td>
</tr>
<tr>
<td style="text-align: left;"><strong>c</strong></td>
<td style="text-align: left;"></td>
</tr>
</tbody>
</table>
<p>Lowercase characters mark the end of a sequence that was started by the corresponding uppercase character. The outer frame consists of a sequence of one or more <strong>C</strong>...<strong>c</strong> (Channel) entries. Inside these any number of <strong>E</strong>...<strong>e</strong> (Event) entries are allowed. All other tags are optional (although every event should at least have a <strong>T</strong> entry).</p>
<p>There may be several <strong>X</strong> tags, depending on the number of tracks (video, audio etc.) the event provides.</p>
<table>
<tbody>
<tr>
<td style="text-align: left;">&lt;channel id&gt;</td>
<td style="text-align: left;">is the "channel ID", made up from the parameters defined in '<a href="VDR-file-formats-and-conventions#channels">channels.conf</a>'</td>
</tr>
<tr>
<td style="text-align: left;">&lt;channel name&gt;</td>
<td style="text-align: left;">is the "name" as in '<a href="VDR-file-formats-and-conventions#channels">channels.conf</a>' (for information only, may be left out)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;event id&gt;</td>
<td style="text-align: left;">is a 32 bit unsigned int, uniquely identifying this event (see note)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;start time&gt;</td>
<td style="text-align: left;">is the time (as a time_t integer) in UTC when this event starts</td>
</tr>
<tr>
<td style="text-align: left;">&lt;duration&gt;</td>
<td style="text-align: left;">is the time (in seconds) that this event will take</td>
</tr>
<tr>
<td style="text-align: left;">&lt;table id&gt;</td>
<td style="text-align: left;">is a hex number that indicates the table this event is contained in (if this is left empty it will be set to 0x00; and value less than 0x4E it will be treated as if it were 0x4E)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;version&gt;</td>
<td style="text-align: left;">is a hex number that indicates the event's version number inside its table (optional, ignored when reading EPG data)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;title&gt;</td>
<td style="text-align: left;">is the title of the event</td>
</tr>
<tr>
<td style="text-align: left;">&lt;short text&gt;</td>
<td style="text-align: left;">is the short text of the event (typically the name of the episode etc.)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;description&gt;</td>
<td style="text-align: left;">is the description of the event (any '|' characters will be interpreted as newlines)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;genre&gt;</td>
<td style="text-align: left;">is a two digit hex code, as defined in ETSI EN 300 468, table 28 (up to 4 genre codes are supported)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;parental rating&gt;</td>
<td style="text-align: left;">is the minimum age of the intended audience</td>
</tr>
<tr>
<td style="text-align: left;">&lt;stream&gt;</td>
<td style="text-align: left;">is the stream content (1 = MPEG2 video, 2 = MP2 audio, 3 = subtitles, 4 = AC3 audio, 5 = H.264 video, 6 = HEAAC audio, 0x09=H.265 video, 0x19 = AC4 audio)</td>
</tr>
<tr>
<td style="text-align: left;">&lt;type&gt;</td>
<td style="text-align: left;">is the stream type according to ETSI EN 300 468</td>
</tr>
<tr>
<td style="text-align: left;">&lt;language&gt;</td>
<td style="text-align: left;">is the three letter language code (optionally two codes, separated by '+')</td>
</tr>
<tr>
<td style="text-align: left;">&lt;descr&gt;</td>
<td style="text-align: left;">is the description of this stream component</td>
</tr>
<tr>
<td style="text-align: left;">&lt;vps time&gt;</td>
<td style="text-align: left;">is the Video Programming Service time of this event</td>
</tr>
<tr>
<td style="text-align: left;">&lt;auxiliary data&gt;</td>
<td style="text-align: left;">is an arbitrary string that can be used by external applications to store data; newline characters will be replaced with '|' when writing the <em>epg.data</em> file.</td>
</tr>
</tbody>
</table>
<p>This file will be read at program startup in order to restore the results of previous EPG scans.</p>
<p>Note that the <strong>event id</strong> that comes from the DVB data stream is actually just 16 bit wide. The internal representation in VDR allows for 32 bit to be used, so that external tools can generate EPG data that is guaranteed not to collide with the ids of existing data. Also note that some broadcasters change the <strong>event id</strong> when an event is moved from one table to another.</p>
<p>The <strong>auxiliary data</strong> can be used for plugin specific purposes and has no meaning whatsoever to VDR itself. It will <strong>not</strong> be written into the <em>info</em> file of a recording that is made for such an event.</p>
<h2>CAM DATA</h2>
<p>The file <em>cam.data</em> contains information about which CAM in the system can decrypt a particular channel. Each line in this file contains a channel id, followed by one or more (blank separated) numbers, indicating the CAMs that have successfully decrypted this channel earlier.</p>
<p>When tuning to an encrypted channel, this information is used to select the proper CAM for decrypting this channel. This channel/CAM relationship is not hardcoded, though. If a given channel can't be decrypted with a CAM listed in this file, other CAMs will be tried just as well. The main purpose of this file is to speed up channel switching in systems with more than one CAM.</p>
<p>This file will be read at program startup and saved when the program ends. If the file is read-only, it will not be overwritten.</p>
<h2>CAM AUTO RESPONSE</h2>
<p>If your CAM keeps popping up annoying messages or you want to make sure VDR can record programmes with parental rating without having to enter the PIN (in case you can't turn that off in your CAM), you can set up auto responses in the file <em>camresponses.conf</em>.</p>
<p>Each line in this file specifies one rule to apply to texts received from the CAM. If the CAM's menu text matches the text in one of these rules, the given action is taken and sent to the CAM as an automatic response, without any menu appearing on the screen. The first match wins.</p>
<p>The format of these rules is:</p>
<p>nr text action</p>
<p>where</p>
<table>
<tbody>
<tr>
<td style="text-align: left;">nr</td>
<td style="text-align: left;">is the number of the CAM this action applies to (0 = all CAMs)</td>
</tr>
<tr>
<td style="text-align: left;">text</td>
<td style="text-align: left;">is the text in the CAM menu to react on (must be quoted with '"' if it contains blanks, escape '"' with '\')</td>
</tr>
<tr>
<td style="text-align: left;">action</td>
<td style="text-align: left;">is the action to take if the given text is encountered</td>
</tr>
</tbody>
</table>
<p>Possible actions are:</p>
<table>
<tbody>
<tr>
<td style="text-align: left;">DISCARD</td>
<td style="text-align: left;">simply discard the menu (equivalent to pressing 'Back' on the RC)</td>
</tr>
<tr>
<td style="text-align: left;">CONFIRM</td>
<td style="text-align: left;">confirm the menu (equivalent to pressing 'OK' without selecting a particular item)</td>
</tr>
<tr>
<td style="text-align: left;">SELECT</td>
<td style="text-align: left;">select the menu item containing the text (equivalent to positioning the cursor on the item and pressing 'OK')</td>
</tr>
<tr>
<td style="text-align: left;">&lt;number&gt;</td>
<td style="text-align: left;">the given number is sent to the CAM as if it were tyed in by the user (provided this is an input field).</td>
</tr>
</tbody>
</table>
<p>Note that the text given in a rule must match exactly, including any leading or trailing blanks. If in doubt, you can get the exact text from the log file. Action keywords are case insensitive.</p>
<p>Everything following (and including) a '#' character is considered to be comment.</p>
<h2>COMMANDLINE OPTIONS</h2>
<p>If started without any options, vdr tries to read any files in the directory /etc/vdr/conf.d with names that do not begin with a '.' and that end with '.conf'. These files are read in alphabetical order. The format of these files is</p>
<pre><code># comment
[name]
-a
-b 123
--long
--longarg=123</code></pre>
<p>Any lines that begin with '#' as the first non-whitespace character are considered comments and are ignored. A command line option file consists of one or more sections, indicated by '[name]', where 'name' is either the fixed word 'vdr' (if this section contains options for the main VDR program) or the name of the plugin this section applies to. Each option must be written on a separate line, including the leading '-' (for a short option) or '--' (for a long option). If the option has additional arguments, they have to be written on the same line as the option itself, separated from the option with a blank (short option) or equal sign (long option).</p>
<h1>SEE ALSO</h1>
<p><a href="VDR-command-reference">vdr(1)</a></p>
<h1>AUTHOR</h1>
<p>Written by Klaus Schmidinger.</p>
<h1>REPORTING BUGS</h1>
<p>Report bugs to &lt;vdr-bugs@tvdr.de&gt;.</p>
<h1>COPYRIGHT</h1>
<p>Copyright © 2021 Klaus Schmidinger.</p>
<p>This is free software; see the source for copying conditions. There is NO warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.</p>

