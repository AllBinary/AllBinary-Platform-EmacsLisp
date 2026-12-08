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
;;;; package org.allbinary.logic.java.exception

;ActualPlatform
(defclass ExceptionUtil (JObject)
  ((f_PRETEND_EXCEPTION :initform nil)
   (f_NONE :initform nil)))

(defvar ExceptionUtil.jcell_instance :jnone)
(defun ExceptionUtil.jstatic_instance ()
  (when (eq ExceptionUtil.jcell_instance :jnone) (setq ExceptionUtil.jcell_instance nil) (setq ExceptionUtil.jcell_instance (ExceptionUtil.jnew_0)))
  ExceptionUtil.jcell_instance)
(defun ExceptionUtil.jset_instance (value) (setq ExceptionUtil.jcell_instance value))
(gv-define-simple-setter ExceptionUtil.jstatic_instance ExceptionUtil.jset_instance)

    
(defun ExceptionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ExceptionUtil.jstatic_instance)))))

    
(defun ExceptionUtil.jnew_0 ()
  (let ((this (make-instance 'ExceptionUtil)))
    (ExceptionUtil.jinit_0 this)
    this))

(defun ExceptionUtil.jinit_0 (this)
    (setf (slot-value this 'f_PRETEND_EXCEPTION) (JR.newException "Exception" "Not Really An Exception"))
    (setf (slot-value this 'f_NONE) "No Stack Trace")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getStackTrace_1) (cl-defgeneric jm_getStackTrace_1 (this p1)))
(cl-defmethod jm_getStackTrace_1 ((this ExceptionUtil) l_e)
  (let (l_bs l_output)
    (cl-block jreturn
        (setf l_bs (ByteArrayOutputStream.jnew_0))
        (jm_printStackTrace_0 l_e)
        (setf l_output (jm_toString_0 l_bs))
        (if (not (null l_output))
            (progn
            (cl-return-from jreturn (JR.newString l_output))))
        (cl-return-from jreturn (JR.lexicalField this 'f_NONE)))))


(JR.classPackage "ExceptionUtil" "org.allbinary.logic.java.exception")

