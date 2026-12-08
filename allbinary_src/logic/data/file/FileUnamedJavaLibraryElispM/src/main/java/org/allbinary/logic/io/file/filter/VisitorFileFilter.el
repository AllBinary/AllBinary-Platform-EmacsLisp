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

(defclass VisitorFileFilter (JObject)
  ((f_booleanVisitorInterface :initform nil)))

(JR.registerInterfaces (quote VisitorFileFilter) (quote (FileFilter )))

    
(defun VisitorFileFilter.jnew_1 (l_booleanVisitorInterface)
  (let ((this (make-instance 'VisitorFileFilter)))
    (VisitorFileFilter.jinit_1 this l_booleanVisitorInterface)
    this))

(defun VisitorFileFilter.jinit_1 (this l_booleanVisitorInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_booleanVisitorInterface) l_booleanVisitorInterface)))
  this)

    
(JR.defmethod jm_accept_1 ((this VisitorFileFilter) l_file)
  (JR.overload (list
    (list (lambda ( l_file) 
  (let (l_abFile l_isFileAcceptable)
    (cl-block jreturn
        (setf l_abFile (FileWrapperUtil.jm_wrapFile_1 l_file))
        (setf l_isFileAcceptable (jm_booleanValue_0 (jm_visit_1 (JR.lexicalField this 'f_booleanVisitorInterface) l_abFile)))
        (cl-return-from jreturn (or l_isFileAcceptable (jm_isDirectory_0 l_file)))))) (list "L:File"))
    (list (lambda ( l_file) 
  (let (l_isFileAcceptable)
    (cl-block jreturn
        (setf l_isFileAcceptable (jm_booleanValue_0 (jm_visit_1 (JR.lexicalField this 'f_booleanVisitorInterface) l_file)))
        (cl-return-from jreturn (or l_isFileAcceptable (jm_isDirectory_0 l_file)))))) (list "L:AbFile"))) l_file))

    (JR.inheritStatics "VisitorFileFilter" "FileFilter")


(JR.classPackage "VisitorFileFilter" "org.allbinary.logic.io.file.filter")

