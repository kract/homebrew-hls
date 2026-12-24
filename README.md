# homebrew-hls

A command-line tool for converting videos to HLS format

## Installation

```bash
brew tap kract/hls
brew install hls
```

## Usage

### Basic usage

```bash
hls input.mp4
```

This generates `input.m3u8` along with segment files such as `input000.ts`, `input001.ts`, and so on.

### Options

```
Usage: hls [options] INPUT_FILE_OR_DIRECTORY

Options:
  -o, --output OUTPUT              Output m3u8 filename (default: <input name>.m3u8)
  -d, --output-dir DIR             Output directory (for batch processing)
  -b, --batch                      Process all video files in the same directory as the input file
  -r, --recursive                  Also process subdirectories recursively (for batch processing)
  -t, --hls-time SECONDS           Segment length in seconds (default: 1)
  -p, --playlist-type TYPE         Playlist type (vod/event) (default: vod)
  -s, --segment-filename PATTERN   Segment filename pattern (e.g. segment%03d.ts)
  -v, --video-codec CODEC          Video codec (default: copy)
  -a, --audio-codec CODEC          Audio codec (default: copy)
  -h, --help                       Show this help
```

### Examples

#### Specify the output filename

```bash
hls -o output.m3u8 input.mp4
```

#### Change the segment length

```bash
hls -t 10 input.mp4
```

#### Specify the segment filename pattern

```bash
hls -s "segment%03d.ts" -o playlist.m3u8 input.mp4
```

#### Specify the video and audio codecs

```bash
hls -v libx264 -a aac input.mp4
```

#### Combine multiple options

```bash
hls -o output.m3u8 -t 5 -p vod -s "video%03d.ts" -v libx264 -a aac input.mp4
```

### Batch processing

#### Convert all video files in a directory

```bash
hls /path/to/videos
```

When given a directory path, `hls` automatically detects and converts all video files in it (.mp4, .mov, .avi, .mkv, .flv, .wmv, .webm, .m4v).

#### Convert all video files in the same directory as a file

```bash
hls -b /path/to/videos/input.mp4
```

#### Process subdirectories recursively

```bash
hls -r /path/to/videos
```

#### Specify the output directory

```bash
hls -d /path/to/output /path/to/videos
```

#### Use options with batch processing

```bash
hls -r -t 10 -v libx264 -a aac /path/to/videos
```

## Supported video formats

- .mp4
- .mov
- .avi
- .mkv
- .flv
- .wmv
- .webm
- .m4v

## Requirements

- ffmpeg