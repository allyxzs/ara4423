# Command-line demo for ARA 4423 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4423"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4423.summary(lang)
puts Ara4423.privacy_note(lang)
puts
puts "== Ideas =="
Ara4423::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4423.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4423.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4423.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4423::Task.new("venue", true), Ara4423::Task.new("cake")]
guests = [Ara4423::Guest.new("Ana", 1, true), Ara4423::Guest.new("Bob", 1)]
moments = [Ara4423::Moment.new("19:00", "arrival"), Ara4423::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4423.tasks_done(tasks)}/#{tasks.size} (#{Ara4423.progress(Ara4423.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4423.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4423.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4423.budget_share(195.5, guests.size)}"
puts Ara4423.retrospective(moments, lang)
puts Ara4423.welcome("Allyson", lang)
