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
;;;; package org.allbinary.gui.dialog

(defclass FileJDialogListenerInterface (JObject)
  ())

(defun FileJDialogListenerInterface.jnew_0 ()
  (let ((this (make-instance 'FileJDialogListenerInterface)))
    (FileJDialogListenerInterface.jinit_0 this)
    this))

(defun FileJDialogListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onFiles_1) (cl-defgeneric jm_onFiles_1 (this p1)))
(cl-defmethod jm_onFiles_1 ((this FileJDialogListenerInterface) l_files)
  (JR.throw (JR.newException "AbstractMethodError" "onFiles")))


(JR.classPackage "FileJDialogListenerInterface" "org.allbinary.gui.dialog")

