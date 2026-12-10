require "rake/testtask"
require "rubocop/rake_task"

Rake::TestTask.new(:test) { |t| t.test_files = FileList["day*/**/*_test.rb"] }
RuboCop::RakeTask.new(:lint) { |t| t.options = ["--format=simple"] }

desc 'Alias => "lint:autocorrect"'
task "lint:a" => "lint:autocorrect"

desc 'Alias => "lint:autocorrect_all"'
task "lint:aa" => "lint:autocorrect_all"

desc "Run days in the advent of code project"
task :run, [:dir] do |_, args|
  target_dir = args[:dir] || "day*"
  dir_pattern = "./#{target_dir}/**/day*.rb"
  day_files = Dir.glob(dir_pattern).reject { |f| f.end_with?("_test.rb") }
  abort if day_files.empty?

  day_files.sort.each { |file| ruby file }
end

task default: %i[lint test]
