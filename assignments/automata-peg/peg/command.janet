# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      :word-end (if (+ " " -1) 0)

      :kw-due (* "due" :word-end)
      :kw-at  (* "at"  :word-end)
      :kw-for (* "for" :word-end)
      :kw (+ :kw-due :kw-at :kw-for)

      :qchar (+ (* "\\\"" (constant "\""))
                (* "\\\\" (constant "\\"))
                (<- (if-not (+ "\"" "\\") 1)))
      :quoted-title (* "\"" (% (some :qchar)) "\"" :word-end)

      :bare-word (* (not "#") (not :kw) (some (if-not (+ " " "\"") 1)) :word-end)
      :bare-title (<- (* :bare-word (any (* :S :bare-word))))
      :title (* (constant :title) (+ :quoted-title :bare-title))

      :tag-char (+ (range "az") (range "09") "-")
      :tag (* "#" (<- (some :tag-char)) :word-end)
      :tags (* (constant :tags) (group (any (* :S :tag))))

      :year   (number (* :d :d :d :d))
      :month  (number (+ (* "0" (range "19")) (* "1" (range "02"))))
      :day    (number (+ (* "0" (range "19")) (* (range "12") :d) (* "3" (range "01"))))
      :date   (* (constant :date)
                 (/ (* (constant :year) :year "-"
                       (constant :month) :month "-"
                       (constant :day) :day :word-end)
                    ,struct))

      :hour   (number (+ (* (range "01") :d) (* "2" (range "03"))))
      :minute (number (* (range "05") :d))
      :time   (* (constant :time)
                 (/ (* (constant :hour) :hour ":"
                       (constant :minute) :minute :word-end)
                    ,struct))

      :dur-hm (/ (* (number (some :d)) "h" (number (some :d)) "m" :word-end)
                 ,(fn [h m] (+ (* h 60) m)))
      :dur-h  (/ (* (number (some :d)) "h" :word-end)
                 ,(fn [h] (* h 60)))
      :dur-m  (* (number (some :d)) "m" :word-end)
      :duration (* (constant :duration) (+ :dur-hm :dur-h :dur-m))

      :id (* (constant :id) (number (* (range "19") (any :d))) :word-end)

      :at-clause  (* :kw-at :S :time)
      :due-clause (* :kw-due :S :date (opt (* :S :at-clause)))
      :for-clause (* :kw-for :S :duration)

      :range (* (constant :range)
                (+ (* "today" :word-end (constant :today))
                   (* "week"  :word-end (constant :week))
                   (* "all"   :word-end (constant :all))))

      :cmd-add   (/ (* (constant :command) (constant :add)   "add"   :word-end :S :title :tags (opt (* :S :due-clause)) (opt (* :S :for-clause))) ,struct)
      :cmd-start (/ (* (constant :command) (constant :start) "start" :word-end :S :title :tags (opt (* :S :at-clause))) ,struct)
      :cmd-stop  (/ (* (constant :command) (constant :stop)  "stop"  :word-end (opt (* :S :at-clause))) ,struct)
      :cmd-done  (/ (* (constant :command) (constant :done)  "done"  :word-end :S :id) ,struct)
      :cmd-list  (/ (* (constant :command) (constant :list)  "list"  :word-end (opt (* :S :range)) :tags) ,struct)

      :main (* :_ (+ :cmd-add :cmd-start :cmd-stop :cmd-done :cmd-list) :_ -1)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
