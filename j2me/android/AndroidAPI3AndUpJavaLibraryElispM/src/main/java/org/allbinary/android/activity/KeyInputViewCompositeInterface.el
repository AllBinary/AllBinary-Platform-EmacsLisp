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
;;;; package org.allbinary.android.activity

(defclass KeyInputViewCompositeInterface (JObject)
  ())

(JR.registerInterfaces (quote KeyInputViewCompositeInterface) (quote (ViewCompositeInterface )))

(defun KeyInputViewCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'KeyInputViewCompositeInterface)))
    (KeyInputViewCompositeInterface.jinit_0 this)
    this))

(defun KeyInputViewCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setKeyInputView_1) (cl-defgeneric jm_setKeyInputView_1 (this p1)))
(cl-defmethod jm_setKeyInputView_1 ((this KeyInputViewCompositeInterface) l_keyInputView)
  (JR.throw (JR.newException "AbstractMethodError" "setKeyInputView")))
(JR.inheritStatics "KeyInputViewCompositeInterface" "ViewCompositeInterface")


(JR.classPackage "KeyInputViewCompositeInterface" "org.allbinary.android.activity")

