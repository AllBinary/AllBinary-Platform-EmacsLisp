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
;;;; package org.allbinary.logic.io.file.filter

(defclass BasicFileFilterUtil (JObject)
  ())

    
(defun BasicFileFilterUtil.jnew_0 ()
  (let ((this (make-instance 'BasicFileFilterUtil)))
    (BasicFileFilterUtil.jinit_0 this)
    this))

(defun BasicFileFilterUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BasicFileFilterUtil.jm_getInstance_1 (l_extension)
  (let (l_vector l_includeFileExtensionsBooleanFileVisitor)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector l_extension)
        (setf l_includeFileExtensionsBooleanFileVisitor (IncludeFileExtensionsBooleanFileVisitor.jnew_1 l_vector))
        (cl-return-from jreturn (VisitorFileFilter.jnew_1 l_includeFileExtensionsBooleanFileVisitor)))))


(JR.classPackage "BasicFileFilterUtil" "org.allbinary.logic.io.file.filter")

