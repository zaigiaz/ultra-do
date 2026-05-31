;; main file for the todo app

;; TODO :: add better selector functions and make callable by command line
;; TODO :: add menu function

;; where we store all the lists
(defvar *db* nil)

(defun make-todo (status desc tag)
  (list :status status :desc desc :tag tag))

(defun add-todo (todo)
  (push todo *db*))

(defun print-all-todos ()
  (dolist (todos *db*)
    (format t  "~{~a:~10t~a~%~}~%" todos)))

(defun print-list-todos (list)
 (dolist (item list) 
   (format t "~{~a:~10t~a~%~}~%" item)))

(defun prompt-read (prompt)
  (format *query-io* "~a: " prompt)
  (force-output *query-io*)
  (read-line *query-io*))

(defun prompt-for-todo ()
  (make-todo (prompt-read "STATUS") (prompt-read "DESC") (prompt-read "TAG")))

(defun add-todos ()
  (loop (add-todo (prompt-for-todo))
      (if (not (y-or-n-p "Another? [y/n]: ")) (return))))

(defun save-db (filename)
  (with-open-file (out filename
                   :direction :output
                   :if-exists :supersede)
    (with-standard-io-syntax
      (print *db* out))))

(defun load-db (filename)
  (with-open-file (in filename)
    (with-standard-io-syntax (setf *db* (read in)))))

(defun select-by-tag (tag_search)
  (remove-if-not
   #'(lambda (db) (equal (getf db :tag) tag_search))
   *db*))

(defun get-tags-by-name (tag_name)
  (print-list-todos (select-by-tag tag_name)))

(load-db "todo.dat")
