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
;;;; package org.allbinary.logic.communication.http.file.upload

(defclass AbFileUpload (FileUpload)
  ())

    
(defun AbFileUpload.jnew_1 (l_fileItemFactory)
  (let ((this (make-instance 'AbFileUpload)))
    (AbFileUpload.jinit_1 this l_fileItemFactory)
    this))

(defun AbFileUpload.jinit_1 (this l_fileItemFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "FileUpload" 1 this l_fileItemFactory) nil)))
  this)

    
(unless (fboundp 'jm_getItemIterator_1) (cl-defgeneric jm_getItemIterator_1 (this p1)))
(cl-defmethod jm_getItemIterator_1 ((this AbFileUpload) l_request)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote FileUpload) (function jm_getItemIterator_1) this (ServletRequestContext.jnew_1 l_request))))))
(JR.inheritStatics "AbFileUpload" "FileUpload")


(JR.classPackage "AbFileUpload" "org.allbinary.logic.communication.http.file.upload")

