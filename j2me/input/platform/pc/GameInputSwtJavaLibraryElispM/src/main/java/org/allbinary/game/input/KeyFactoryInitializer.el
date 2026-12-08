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
;;;; package org.allbinary.game.input

(defclass KeyFactoryInitializer (Init)
  ((f_logUtil :initform nil)))

(defun KeyFactoryInitializer.jnew_0 ()
  (let ((this (make-instance 'KeyFactoryInitializer)))
    (KeyFactoryInitializer.jinit_0 this)
    this))

(defun KeyFactoryInitializer.jinit_0 (this)
  (JR.superInit "Init" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this KeyFactoryInitializer))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (jm_initWithRange_2 (SmallIntegerSingletonFactory.jm_getInstance_0) #x2D0 6))))
(JR.inheritStatics "KeyFactoryInitializer" "Init")


(JR.classPackage "KeyFactoryInitializer" "org.allbinary.game.input")

