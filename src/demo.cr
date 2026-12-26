# Command-line demo for ARA 4327 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4327"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4327.summary(lang)
puts Ara4327.privacy_note(lang)
puts
puts "== Ideas =="
Ara4327::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4327.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4327.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4327.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4327::Task.new("venue", true), Ara4327::Task.new("cake")]
guests = [Ara4327::Guest.new("Ana", 1, true), Ara4327::Guest.new("Bob", 1)]
moments = [Ara4327::Moment.new("19:00", "arrival"), Ara4327::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4327.tasks_done(tasks)}/#{tasks.size} (#{Ara4327.progress(Ara4327.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4327.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4327.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4327.budget_share(195.5, guests.size)}"
puts Ara4327.retrospective(moments, lang)
puts Ara4327.welcome("Allyson", lang)
