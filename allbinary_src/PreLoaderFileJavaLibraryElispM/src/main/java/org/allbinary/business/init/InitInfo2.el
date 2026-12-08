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
;;;; package org.allbinary.business.init

(defclass InitInfo2 (JObject)
  ((f_directory :initform nil)))

(defvar InitInfo2.jcell_instance :jnone)
(defun InitInfo2.jstatic_instance ()
  (when (eq InitInfo2.jcell_instance :jnone) (setq InitInfo2.jcell_instance nil) (setq InitInfo2.jcell_instance (InitInfo2.jnew_0)))
  InitInfo2.jcell_instance)
(defun InitInfo2.jset_instance (value) (setq InitInfo2.jcell_instance value))
(gv-define-simple-setter InitInfo2.jstatic_instance InitInfo2.jset_instance)

(defun InitInfo2.jnew_0 ()
  (let ((this (make-instance 'InitInfo2)))
    (InitInfo2.jinit_0 this)
    this))

(defun InitInfo2.jinit_0 (this)
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
  this)

    
(defun InitInfo2.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InitInfo2.jstatic_instance)))))

    
(unless (fboundp 'jm_isTestHtmlPathValid_1) (cl-defgeneric jm_isTestHtmlPathValid_1 (this p1)))
(cl-defmethod jm_isTestHtmlPathValid_1 ((this InitInfo2) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_create_1 (JR.lexicalField this 'f_directory) l_value)))))

    
(unless (fboundp 'jm_isMainPathValid_1) (cl-defgeneric jm_isMainPathValid_1 (this p1)))
(cl-defmethod jm_isMainPathValid_1 ((this InitInfo2) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_create_1 (JR.lexicalField this 'f_directory) l_value)))))


(JR.classPackage "InitInfo2" "org.allbinary.business.init")

