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
;;;; package org.allbinary.logic.java

(defclass FileExtensionData (JObject)
  ((f_DOT_JAVA_SOURCE :initform nil)
   (f_JAVA_SOURCE :initform nil)))

(defvar FileExtensionData.jcell_instance :jnone)
(defun FileExtensionData.jstatic_instance ()
  (when (eq FileExtensionData.jcell_instance :jnone) (setq FileExtensionData.jcell_instance nil) (setq FileExtensionData.jcell_instance (FileExtensionData.jnew_0)))
  FileExtensionData.jcell_instance)
(defun FileExtensionData.jset_instance (value) (setq FileExtensionData.jcell_instance value))
(gv-define-simple-setter FileExtensionData.jstatic_instance FileExtensionData.jset_instance)

    
(defun FileExtensionData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileExtensionData.jstatic_instance)))))

    
(defun FileExtensionData.jnew_0 ()
  (let ((this (make-instance 'FileExtensionData)))
    (FileExtensionData.jinit_0 this)
    this))

(defun FileExtensionData.jinit_0 (this)
    (setf (slot-value this 'f_DOT_JAVA_SOURCE) ".java")
    (setf (slot-value this 'f_JAVA_SOURCE) "java")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "FileExtensionData" "org.allbinary.logic.java")

