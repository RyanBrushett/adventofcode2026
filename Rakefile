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

desc "Bootstrap a new day"
task :new_day, [:dir_name] do |_, args|
  abourt if args[:dir_name].to_s.strip.empty? || args.extras.any?

  dir_name = args[:dir_name]
  mkdir_p dir_name unless Dir.exist?(dir_name)

  files = {
    "#{dir_name}.rb" => day_from_template(dir_name),
    "#{dir_name}.dat" => "",
    "#{dir_name}_test.rb" => day_tests_from_template(dir_name)
  }

  files.each do |filename, content|
    path = File.join(dir_name, filename)
    File.write(path, content)
    puts "Created file at path #{path}"
  end
end

task default: %i[lint test]

def day_from_template(name)
  <<~TMPL
    require_relative "../day"

    class #{name.capitalize} < Day
      def part1
      end

      def part2
      end
    end

    #{name.capitalize}.run if __FILE__ == $PROGRAM_NAME
  TMPL
end

def day_tests_from_template(name)
  <<~RUBY
    require "minitest/autorun"
    require_relative "#{name}"

    class #{name.capitalize}Test < Minitest::Test
      def my_day(test_input) = #{name.capitalize}.new(input: input_for_test)

      def test_part_one
      end

      def test_part_two
      end

      def input_for_test
      end
    end
  RUBY
end
