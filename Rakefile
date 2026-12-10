require "rake/testtask"

Rake::TestTask.new(:test) { |t| t.test_files = FileList["**/*_test.rb"] }
task default: :test

desc "Run days in the advent of code project"
task :run, [:dir] do |_, args|
  target_dir = args[:dir] || "day*"
  dir_pattern = "./#{target_dir}/**/day*.rb"
  day_files = Dir.glob(dir_pattern).reject { |f| f.end_with?("_test.rb") }
  abort if day_files.empty?

  day_files.sort.each { |file| ruby file }
end
