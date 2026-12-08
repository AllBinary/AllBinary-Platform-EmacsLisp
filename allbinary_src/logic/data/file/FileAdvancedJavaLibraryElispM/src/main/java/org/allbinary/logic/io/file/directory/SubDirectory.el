;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.io.file.directory

(defclass SubDirectory (JObject)
  ((f_directory :initform nil)))

(defvar SubDirectory.jcell_instance :jnone)
(defun SubDirectory.jstatic_instance ()
  (when (eq SubDirectory.jcell_instance :jnone) (setq SubDirectory.jcell_instance nil) (setq SubDirectory.jcell_instance (SubDirectory.jnew_0)))
  SubDirectory.jcell_instance)
(defun SubDirectory.jset_instance (value) (setq SubDirectory.jcell_instance value))
(gv-define-simple-setter SubDirectory.jstatic_instance SubDirectory.jset_instance)

    
(defun SubDirectory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SubDirectory.jstatic_instance)))))

    
(defun SubDirectory.jnew_0 ()
  (let ((this (make-instance 'SubDirectory)))
    (SubDirectory.jinit_0 this)
    this))

(defun SubDirectory.jinit_0 (this)
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_search_2 ((this SubDirectory) l_fileFilter l_file)
  (JR.overload (list
    (list (lambda ( l_fileFilter l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 (JR.lexicalField this 'f_directory) l_fileFilter l_file t))))) (list "L:FileFilter" "L:AbFile"))
    (list (lambda ( l_searchValue l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 (JR.lexicalField this 'f_directory) l_searchValue l_file t))))) (list "S" "L:AbFile"))
    (list (lambda ( l_level l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 (JR.lexicalField this 'f_directory) l_level l_file t))))) (list "I" "L:AbFile"))) l_fileFilter l_file))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this SubDirectory) l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_2 (JR.lexicalField this 'f_directory) l_file t)))))

    
    
    
(defun SubDirectory.jm_toString_1 (l_files)
  (let (l_stringBuffer l_NEW_LINE l_size l_file l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_NEW_LINE (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (setf l_size (jm_size_0 l_files))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_file (jm_get_1 l_files l_index))
            (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
            (jm_append_1 l_stringBuffer l_NEW_LINE))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "SubDirectory" "org.allbinary.logic.io.file.directory")

