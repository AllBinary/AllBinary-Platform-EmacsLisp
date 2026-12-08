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
;;;; package org.allbinary.content

(defclass CommandUriAction (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_hashtable :initform nil)))

(defvar CommandUriAction.jcell_instance :jnone)
(defun CommandUriAction.jstatic_instance ()
  (when (eq CommandUriAction.jcell_instance :jnone) (setq CommandUriAction.jcell_instance nil) (setq CommandUriAction.jcell_instance (CommandUriAction.jnew_0)))
  CommandUriAction.jcell_instance)
(defun CommandUriAction.jset_instance (value) (setq CommandUriAction.jcell_instance value))
(gv-define-simple-setter CommandUriAction.jstatic_instance CommandUriAction.jset_instance)

(defun CommandUriAction.jnew_0 ()
  (let ((this (make-instance 'CommandUriAction)))
    (CommandUriAction.jinit_0 this)
    this))

(defun CommandUriAction.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  this)

    
(defun CommandUriAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CommandUriAction.jstatic_instance)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this CommandUriAction) l_command l_url)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_command l_url))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this CommandUriAction) l_command)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            nil) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getIntent_1) (cl-defgeneric jm_getIntent_1 (this p1)))
(cl-defmethod jm_getIntent_1 ((this CommandUriAction) l_command)
  (let (l_url)
    (cl-block jreturn
        (setf l_url (jm_get_1 (JR.lexicalField this 'f_hashtable) l_command))
        (cl-return-from jreturn (JR.lexicalField this 'f_intent)))))


(JR.classPackage "CommandUriAction" "org.allbinary.content")

