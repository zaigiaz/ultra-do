;; main file for the todo app

;; TODO :: add file i/o logic
;; TODO :: add actual defstruct and what I want
;; TODO :: read cmdline and print to console
;; TODO :: colored output for pretty-printing

;; insert a todo into the list
(defun insert_todo()
  (print "insert a todo in the .jsonl file")
  )

;; delete a todo in the list
(defun delete_todo()
  (print "delete a todo from the file")
  )

;; edit the todo struct
(defun edit_todo()
  (print "edit the todo struct here")
 )

;; main function, first to run
(defun main()
  (insert_todo)
  (edit_todo)
  (delete_todo)
)

(main)
