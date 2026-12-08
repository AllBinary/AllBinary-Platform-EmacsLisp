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
;;;; package org.allbinary.logic.java.help

(defclass JavaHelpSetNotifier (JObject)
  ())

(defvar JavaHelpSetNotifier.jcell_vector :jnone)
(defun JavaHelpSetNotifier.jstatic_vector ()
  (when (eq JavaHelpSetNotifier.jcell_vector :jnone) (setq JavaHelpSetNotifier.jcell_vector nil) (setq JavaHelpSetNotifier.jcell_vector (BasicArrayListD.jnew_0)))
  JavaHelpSetNotifier.jcell_vector)
(defun JavaHelpSetNotifier.jset_vector (value) (setq JavaHelpSetNotifier.jcell_vector value))
(gv-define-simple-setter JavaHelpSetNotifier.jstatic_vector JavaHelpSetNotifier.jset_vector)

    
(defun JavaHelpSetNotifier.jnew_0 ()
  (let ((this (make-instance 'JavaHelpSetNotifier)))
    (JavaHelpSetNotifier.jinit_0 this)
    this))

(defun JavaHelpSetNotifier.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun JavaHelpSetNotifier.jm_get_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JavaHelpSetNotifier.jstatic_vector)))))

    
(defun JavaHelpSetNotifier.jm_isNotified_1 (l_helpSet)
  (let (l_isNotified l_url l_size l_urlArray l_nextURL l_i)
    (cl-block jreturn
        (setf l_isNotified nil)
        (setf l_url (jm_getHelpSetURL_0 l_helpSet))
        (setf l_size (jm_size_0 (JavaHelpSetNotifier.jstatic_vector)))
        (setf l_urlArray (jm_toArray_0 (JavaHelpSetNotifier.jstatic_vector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_nextURL (aref l_urlArray l_i))
            (if (= (JR.compareTo (jm_toString_0 l_url) (jm_toString_0 l_nextURL)) 0)
                (progn
                (setf l_isNotified t))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (jm_add_1 (JavaHelpSetNotifier.jstatic_vector) l_url)
        (cl-return-from jreturn l_isNotified))))


(JR.classPackage "JavaHelpSetNotifier" "org.allbinary.logic.java.help")

