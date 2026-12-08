;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.logic.io.file

(defclass FileUnamedUtil (JObject)
  ((f_commonSeps :initform nil)))

(defvar FileUnamedUtil.jcell_instance :jnone)
(defun FileUnamedUtil.jstatic_instance ()
  (when (eq FileUnamedUtil.jcell_instance :jnone) (setq FileUnamedUtil.jcell_instance nil) (setq FileUnamedUtil.jcell_instance (FileUnamedUtil.jnew_0)))
  FileUnamedUtil.jcell_instance)
(defun FileUnamedUtil.jset_instance (value) (setq FileUnamedUtil.jcell_instance value))
(gv-define-simple-setter FileUnamedUtil.jstatic_instance FileUnamedUtil.jset_instance)

(defun FileUnamedUtil.jnew_0 ()
  (let ((this (make-instance 'FileUnamedUtil)))
    (FileUnamedUtil.jinit_0 this)
    this))

(defun FileUnamedUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
  this)

    
(defun FileUnamedUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileUnamedUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this FileUnamedUtil) l_string)
  (let (l_simplifiedString)
    (cl-block jreturn
        (setf l_simplifiedString (JR.toLowerCase l_string))
        (setf l_simplifiedString (JR.replace l_simplifiedString (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)))
        (setf l_simplifiedString (JR.replace l_simplifiedString (slot-value (JR.lexicalField this 'f_commonSeps) 'f_DASH) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)))
        (cl-return-from jreturn l_simplifiedString))))


(JR.classPackage "FileUnamedUtil" "org.allbinary.logic.io.file")

