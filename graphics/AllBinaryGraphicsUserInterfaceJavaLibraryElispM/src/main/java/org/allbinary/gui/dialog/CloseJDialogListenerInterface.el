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

(defclass CloseJDialogListenerInterface (JObject)
  ())

(defun CloseJDialogListenerInterface.jnew_0 ()
  (let ((this (make-instance 'CloseJDialogListenerInterface)))
    (CloseJDialogListenerInterface.jinit_0 this)
    this))

(defun CloseJDialogListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onClose_0) (cl-defgeneric jm_onClose_0 (this)))
(cl-defmethod jm_onClose_0 ((this CloseJDialogListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onClose")))


(JR.classPackage "CloseJDialogListenerInterface" "org.allbinary.gui.dialog")

