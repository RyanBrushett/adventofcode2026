# Advent 2026

[![Ruby](https://github.com/RyanBrushett/adventofcode2026/actions/workflows/ruby.yml/badge.svg?branch=main)](https://github.com/RyanBrushett/adventofcode2026/actions/workflows/ruby.yml)

I finally took the time to make a day class that all the specific days inherit from.

I wanted to use Rake, too, and make the tests better. In previous years, calling the class also ran the tests for that class. I've separated them out for this year and made sure that the day itself can be run stand-alone or `require`ed. Neato!

## Running stuff

`rake` for tests

`rake run` for all days

`rake run[day1]` for a specific day

