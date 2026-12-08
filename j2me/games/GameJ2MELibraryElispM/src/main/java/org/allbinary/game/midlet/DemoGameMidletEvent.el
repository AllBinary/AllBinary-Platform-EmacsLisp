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
;;;; package org.allbinary.game.midlet

(defclass DemoGameMidletEvent (AllBinaryEventObject)
  ((f_demoGameMidletState :initform nil)))

    
(defun DemoGameMidletEvent.jnew_2 (l_anyType l_demoGameMidletState)
  (let ((this (make-instance 'DemoGameMidletEvent)))
    (DemoGameMidletEvent.jinit_2 this l_anyType l_demoGameMidletState)
    this))

(defun DemoGameMidletEvent.jinit_2 (this l_anyType l_demoGameMidletState)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
     nil)
        (setf (JR.lexicalField this 'f_demoGameMidletState) l_demoGameMidletState)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this DemoGameMidletEvent) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_setSource_1 this l_anyType))))

    
(unless (fboundp 'jm_setDemoGameMidletState_1) (cl-defgeneric jm_setDemoGameMidletState_1 (this p1)))
(cl-defmethod jm_setDemoGameMidletState_1 ((this DemoGameMidletEvent) l_demoGameMidletState)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidletState) l_demoGameMidletState))))

    
(unless (fboundp 'jm_getDemoGameMidletState_0) (cl-defgeneric jm_getDemoGameMidletState_0 (this)))
(cl-defmethod jm_getDemoGameMidletState_0 ((this DemoGameMidletEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_demoGameMidletState)))))
(JR.inheritStatics "DemoGameMidletEvent" "AllBinaryEventObject")


(JR.classPackage "DemoGameMidletEvent" "org.allbinary.game.midlet")

