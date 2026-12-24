# Command-line demo for ARA 4096 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4096"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4096.summary(lang)
puts Ara4096.privacy_note(lang)
puts
puts "== Ideas =="
Ara4096::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4096.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4096.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4096.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4096::Task.new("venue", true), Ara4096::Task.new("cake")]
guests = [Ara4096::Guest.new("Ana", 1, true), Ara4096::Guest.new("Bob", 1)]
moments = [Ara4096::Moment.new("19:00", "arrival"), Ara4096::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4096.tasks_done(tasks)}/#{tasks.size} (#{Ara4096.progress(Ara4096.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4096.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4096.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4096.budget_share(195.5, guests.size)}"
puts Ara4096.retrospective(moments, lang)
puts Ara4096.welcome("Allyson", lang)
