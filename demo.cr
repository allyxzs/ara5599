# Command-line demo for ARA 5599 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5599"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5599.summary(lang)
puts Ara5599.privacy_note(lang)
puts
puts "== Ideas =="
Ara5599::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5599.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5599.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5599.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5599::Task.new("venue", true), Ara5599::Task.new("cake")]
guests = [Ara5599::Guest.new("Ana", 1, true), Ara5599::Guest.new("Bob", 1)]
moments = [Ara5599::Moment.new("19:00", "arrival"), Ara5599::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5599.tasks_done(tasks)}/#{tasks.size} (#{Ara5599.progress(Ara5599.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5599.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5599.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5599.budget_share(195.5, guests.size)}"
puts Ara5599.retrospective(moments, lang)
puts Ara5599.welcome("Allyson", lang)
